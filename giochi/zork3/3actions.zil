"ACTIONS3 for
		     ZORK III: The Dungeon Master
		 The Great Underground Empire (Part 3)
	(c) Copyright 1982 Infocom, Inc.  All Rights Reserved.
"

"SWORD demon"

<ROUTINE I-SWORD ("AUX" (DEM <INT I-SWORD>) (NG 0) P T L)
	 <COND (<IN? ,SWORD ,ADVENTURER>
		<COND (<AND <==? ,HERE ,CLIFF> <NOT ,MAN-GONE>> <SET NG 1>)
		      (<AND <==? ,HERE ,CLIFF-LEDGE> ,MAN-FLAG> <SET NG 1>)
		      (<INFESTED? ,HERE> <SET NG 2>)
		      (<OR <AND <==? ,MLOC ,MRG> <==? ,HERE ,IN-MIRROR>>
			   <EQUAL? ,HERE ,MRGE ,MRG ,MRGW>>
		       <SET NG 1>)
		      (ELSE
		       <SET P 0>
		       <REPEAT ()
			       <COND (<0? <SET P <NEXTP ,HERE .P>>>
				      <RETURN>)
				     (<NOT <L? .P ,LOW-DIRECTION>>
				      <SET T <GETPT ,HERE .P>>
				      <SET L <PTSIZE .T>>
				      <COND (<EQUAL? .L ,UEXIT ,CEXIT ,DEXIT>
					     <COND (<INFESTED? <GET/B .T ,REXIT>>
						    <SET NG 1>
						    <RETURN>)>)>)>>)>
		<COND (<==? .NG ,SWORD-STATE> <RFALSE>)
		      (<==? .NG 2>
		       <TELL %<TRAD "La tua spada ha cominciato a brillare intensamente." "Your sword has begun to glow very brightly."> CR>)
		      (<1? .NG>
		       <TELL %<TRAD "La tua spada emana un debole bagliore azzurro." "Your sword is glowing with a faint blue glow.">
			     CR>)
		      (<0? .NG>
		       <TELL %<TRAD "La tua spada non brilla più." "Your sword is no longer glowing."> CR>)>
		<SETG SWORD-STATE .NG>
		<RTRUE>)
	       (ELSE <DISABLE .DEM> <RFALSE>)>>

<GLOBAL SWORD-STATE 0>

<ROUTINE INFESTED? (R "AUX" (F <FIRST? .R>)) 
	 <REPEAT ()
		 <COND (<NOT .F> <RETURN <>>)
		       (<AND <FSET? .F ,ACTORBIT> <NOT <FSET? .F ,INVISIBLE>>>
			<RETURN .F>)
		       (<NOT <SET F <NEXT? .F>>> <RETURN <>>)>>>

"old ACTIONS.ZIL"

<GLOBAL YUKS
	<LTABLE
	 %<TRAD "Un tentativo coraggioso." "A valiant attempt.">
	 %<TRAD "Non puoi dire sul serio." "You can't be serious.">
	 %<TRAD "Un'idea interessante..." "An interesting idea...">
	 %<TRAD "Che pensata!" "What a concept!">>>

<ROUTINE FIND-WEAPON (O "AUX" W)
	 <SET W <FIRST? .O>>
	 <COND (<NOT .W>
		<RFALSE>)>
	 <REPEAT ()
		 <COND (<EQUAL? .W ,SWORD>
			<RETURN .W>)
		       (<NOT <SET W <NEXT? .W>>> <RFALSE>)>>>

<ROUTINE SWORD-FCN ()
	 <COND (,SWORD-IN-STONE?
		<COND (<VERB? TAKE MOVE>
		       <COND (<PROB 10>
			      <TELL
%<TRAD "Chi credi di essere? Artù?" "Who do you think you are? Arthur?"> CR>)
			     (T <TELL
%<TRAD "La spada è conficcata a fondo nella roccia. Non riesci a smuoverla." "The sword is deeply imbedded in the rock. You can't budge it."> CR>)>)>)
	       (<AND <VERB? TAKE> <==? ,WINNER ,ADVENTURER>>
		<ENABLE <QUEUE I-SWORD -1>>
		<>)>>

<GLOBAL LAMP-TABLE
	<TABLE 300
	       %<TRAD "La lanterna sembra un po' più fioca." "The lamp appears a bit dimmer.">
	       100
	       %<TRAD "La lanterna ora è decisamente più fioca." "The lamp is definitely dimmer now.">
	       50
	       %<TRAD "La lanterna è quasi esaurita." "The lamp is nearly out.">
	       0>>

<ROUTINE LANTERN ()
	 <COND (<VERB? THROW>
		<TELL %<TRAD "La lanterna va in frantumi. Ora la luce è spenta." "The lamp smashes. The light is now out."> CR>
		<DISABLE <INT I-LANTERN>>
		<REMOVE ,LAMP>
		<SETG CURRENT-LAMP ,BROKEN-LAMP>
		<MOVE ,BROKEN-LAMP ,HERE>)
	       (<VERB? LAMP-ON>
		<COND (<NOT <FSET? ,LAMP ,LIGHTBIT>>
		       <TELL %<TRAD "Una lanterna esaurita non si accende." "A burned-out lamp won't light."> CR>)
		      (ELSE
		       <ENABLE <INT I-LANTERN>>
		       <>)>)
	       (<VERB? LAMP-OFF>
		<COND (<NOT <FSET? ,LAMP ,LIGHTBIT>>
		       <TELL %<TRAD "La lanterna si è già esaurita." "The lamp has already burned out."> CR>)
		      (ELSE
		       <DISABLE <INT I-LANTERN>>
		       <>)>)
	       (<VERB? EXAMINE>
		<COND (<NOT <FSET? ,LAMP ,LIGHTBIT>>
		       <TELL %<TRAD "La lanterna è esaurita." "The lamp has burned out.">>)
		      (<FSET? ,LAMP ,ONBIT>
		       <TELL %<TRAD "La lanterna è accesa." "The lamp is on.">>)
		      (ELSE
		       <TELL %<TRAD "La lanterna è spenta." "The lamp is turned off.">>)>
		<CRLF>)>>

<ROUTINE LIGHT-INT (OBJ TBL TICK)
	 <COND (<0? .TICK>
		<FCLEAR .OBJ ,ONBIT>
		<FSET .OBJ ,RMUNGBIT>)>
	 <COND (<OR <HELD? .OBJ> <IN? .OBJ ,HERE>>
		<COND (<0? .TICK>
		       %<TRAD '<TELL "Ti conviene avere un'altra luce oltre " AL .OBJ "." CR> '<TELL
"You'd better have more light than from the " D .OBJ "." CR>>)
		      (T
		       <TELL <GET .TBL 1> CR>)>)>>

<ROUTINE I-LANTERN ("AUX" TICK (TBL <VALUE LAMP-TABLE>))
	 <ENABLE <QUEUE I-LANTERN <SET TICK <GET .TBL 0>>>>
	 <LIGHT-INT ,LAMP .TBL .TICK>
	 <COND (<NOT <0? .TICK>>
		<SETG LAMP-TABLE <REST .TBL 4>>)>>

;<ROUTINE LIGHT-INT (OBJ INTNAM TBLNAM "AUX" (TBL <VALUE .TBLNAM>) TICK)
	 #DECL ((OBJ) OBJECT (TBLNAM INTNAM) ATOM (TBL) <PRIMTYPE VECTOR>
		(TICK) FIX)
	 <ENABLE <QUEUE .INTNAM <SET TICK <GET .TBL 0>>>>
	 <COND (<0? .TICK>
		<FCLEAR .OBJ ,LIGHTBIT>
		<FCLEAR .OBJ ,ONBIT>)>
	 <COND (<OR <HELD? .OBJ> <IN? .OBJ ,HERE>>
		<COND (<0? .TICK>
		       <TELL
"I hope you have more light than from the " D .OBJ "." CR>)
		      (T
		       <TELL <GET .TBL 1> CR>)>)>
	 <COND (<NOT <0? .TICK>>
		<SETG .TBLNAM <REST .TBL 4>>)>>

<ROUTINE CHASM-FCN ()
	 <COND (<OR <VERB? LEAP>
		    <AND <VERB? PUT> <==? ,PRSO ,ME>>>
		<TELL
%<TRAD "Guardi prima di saltare, e capisci che non sopravviveresti mai." "You look before leaping and realize you would never survive."> CR>)
	       (<VERB? CROSS>
		<TELL %<TRAD "Dovrai trovare un ponte." "You'll have to find a bridge."> CR>)
	       (<AND <VERB? PUT> <==? ,PRSI ,PSEUDO-OBJECT>>
		%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "precipita" "precipitano"> " nel baratro e " <SP ,PRSO "scompare" "scompaiono"> " alla vista." CR> '<TELL
"The " D ,PRSO " drops out of sight into the chasm." CR>>
		<REMOVE ,PRSO>)>>

<ROUTINE TUNNEL-OBJECT ()
	 <COND (<AND <VERB? THROUGH> <GETP ,HERE ,P?IN>>
		<DO-WALK ,P?IN>
		<RTRUE>)
	       (T <PATH-OBJECT>)>>

\

"SUBTITLE CHINESE PUZZLE SECTION (COURTESY OF WILL WENG)"

<GLOBAL CPHERE 1>

<GLOBAL CPOBJS <ITABLE NONE <* 8 2 36>>>

<GLOBAL CPTABLE
      <TABLE   1
	       0
	       -1
	       0
	       0
	       -1
	       0
	       -1
	       0
	       1
	       0
	       -2
	       0
	       0
	       0
	       0
	       0
	       1
	       0
	       -3
	       0
	       0
	       -1
	       -1
	       0
	       0
	       0
	       -1
	       0
	       0
	       0
	       1
	       1
	       0
	       0
	       0
	       1>>

;" 0 is no wall
    1 is fixed wall
   -1 is movable wall (-2 is good ladder, -3 bad ladder)"

<GLOBAL CPWALLS <LTABLE CPSWL 6 CPNWL -6 CPEWL 1 CPWWL -1>>

<GLOBAL CPEXITS <LTABLE
       P?NORTH
       -6
       P?SOUTH
       6
       P?EAST
       1
       P?WEST
       -1
       P?NE
       -5
       P?NW
       -7
       P?SE
       7
       P?SW
       5>>

<GLOBAL CP-MOVED <>>

<ROUTINE CPEXIT ("AUX" FX NFX)
	#DECL ((FX NFX) FIX)
	<SETG CP-MOVED <>>
	<COND (<==? ,PRSO ,P?UP>
	       <COND (<==? ,CPHERE 1>
		      <COND (<==? <GET ,CPTABLE 2> -2>
			     <TELL
%<TRAD "Con l'aiuto della scala esci dal puzzle." "With the help of the ladder, you exit the puzzle."> CR>
			     ,CP-ANTE)
			    (T
			     <TELL
			      %<TRAD "L'uscita è troppo in alto sopra la tua testa." "The exit is too far above your head."> CR>
			     <RFALSE>)>)
		     (T
		      <TELL %<TRAD "Non c'è modo di salire." "There is no way up."> CR>
		      <RFALSE>)>)
	      (<AND <==? ,CPHERE 33>
		    <==? ,PRSO ,P?WEST>
		    ,CP-FLAG>
	       <FCLEAR ,CP ,TOUCHBIT>
	       ,CP-OUT)
	      (<==? ,PRSO ,P?DOWN>
	       <TELL %<TRAD "Di qui non si scende." "There's no way down here."> CR>
	       <RFALSE>)
	      (<AND <==? ,CPHERE 33>
		    <==? ,PRSO ,P?WEST>>
	       <TELL %<TRAD "La porta di metallo sbarra il passaggio." "The metal door bars the way."> CR>
	       <RFALSE>)
	      (T
	       <SET FX <LKP ,PRSO ,CPEXITS>>
	       <COND (<OR <G? <SET NFX <+ .FX ,CPHERE>> 36>
			  <L? .NFX 0>
			  <ILLCP ,CPHERE .FX>>
		      <TELL %<TRAD "Lì c'è una parete." "There is a wall there."> CR>
		      <RFALSE>)
		     (<EQUAL? <ABS .FX> 1 6>
		      <CPMOVE .FX>)
		     (<AND <G? .FX 0> ; "SW AND SE"
			   <EQUAL? 0
				   <GET ,CPTABLE <+ ,CPHERE 6>>
				   <GET ,CPTABLE <+ ,CPHERE <- .FX 6>>>>>
		      <CPMOVE .FX>)
		     (<AND <L? .FX 0>
			   <EQUAL? 0
				   <GET ,CPTABLE <- ,CPHERE 6>>
				   <GET ,CPTABLE <+ <+ ,CPHERE 6> .FX>>>>
		      <CPMOVE .FX>)
		     (T
		      <TELL %<TRAD "Lì c'è una parete." "There is a wall there."> CR>)>
	       <RFALSE>)>>

<GLOBAL MINUS-SEVEN -7>
<GLOBAL MINUS-FIVE -5>
<GLOBAL MINUS-FOUR -4>
<GLOBAL MINUS-ONE -1>

<ROUTINE ILLCP (ONE TWO)
	 <COND (<AND <==? <MOD .ONE 6> 0>
		     <EQUAL? .TWO ,MINUS-FIVE 1 7>> <RTRUE>)
	       (<AND <==? <MOD .ONE 6> 1>
		     <EQUAL? .TWO ,MINUS-SEVEN ,MINUS-ONE 5>> <RTRUE>)
	       (<AND <L? .ONE 7> <L? .TWO ,MINUS-FOUR>> <RTRUE>)
	       (<AND <G? .ONE 30> <G? .TWO 4>> <RTRUE>)>>

<ROUTINE CPMOVE (FX)
	 <COND (<0? <GET ,CPTABLE <SET FX <+ ,CPHERE .FX>>>>
	        <CPGOTO .FX>)
	       (T
	        <TELL %<TRAD "Lì c'è una parete." "There is a wall there."> CR>)>>

<ROUTINE CPENTER ()
	<COND (<OR <NOT <==? ,YEAR ,YEAR-PRESENT>> ,CPBLOCK-FLAG>
	       <TELL %<TRAD "Il buco è bloccato dall'arenaria." "The hole is blocked by sandstone."> CR>
	       <RFALSE>)
	      (T
	       <SETG CPHERE 1>
	       ,CP)>>

<ROUTINE CPANT-ROOM (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una piccola stanza quadrata, al centro della quale c'è un buco rotondo" "This is a small square room, in the middle of which is a round hole">>
		<COND (<OR ,CPBLOCK-FLAG <NOT <==? ,YEAR ,YEAR-PRESENT>>>
		       <TELL
			%<TRAD " bloccato da una lastra liscia di arenaria." " which is blocked by smooth sandstone."> CR>)
		      (T
		       <TELL
%<TRAD " attraverso cui si intravede il pavimento, circa tre metri più in basso. La zona sotto il buco è buia, ma sembra completamente circondata dalla roccia. In ogni caso, non pare probabile che da lì si possa risalire. Le uscite sono a ovest e, su per qualche gradino, a nord." " through which you can discern the floor some ten feet below.
The area under the hole is dark, but it appears to be completely enclosed
in rock. In any event, it doesn't seem likely that you could climb back up.
Exits are west and, up a few steps, north."> CR>)>)>>

<GLOBAL CPPUSH-FLAG <>>  

<GLOBAL CPSOLVE-FLAG <>>

<ROUTINE CPLADDER-OBJECT ()
	 <COND (<==? <GET ,CPTABLE <- ,CPHERE 1>> -3>
		<CPLADDER-JUNK <>>)
	       (<==? <GET ,CPTABLE <+ ,CPHERE 1>> -2>
		<CPLADDER-JUNK T>)
	       (T <TELL %<TRAD "Qui non vedi nessuna scala." "You can't see any ladder here."> CR>)>>

<ROUTINE CPLADDER-JUNK (FLG)
	 <COND (<VERB? CLIMB-UP CLIMB-FOO>
		<COND (<AND .FLG <==? ,CPHERE 1>>
		       <SETG CPSOLVE-FLAG T>
		       <GOTO ,CP-ANTE>)
		      (T
		       <TELL
%<TRAD "Sbatti la testa contro il soffitto e cadi dalla scala." "You hit your head on the ceiling and fall off the ladder."> CR>)>)
	       (T <TELL %<TRAD "Suvvia!" "Come, come!"> CR>)>> 

<ROUTINE CPWALL-OBJECT ("AUX" WL NWL NXT NNXT CNT TOP (SNAP <>))
	#DECL ((NXT WL NNXT NWL) FIX (UVEC) <UVECTOR [REST FIX]>)
	<COND (<VERB? MOVE> <TELL %<TRAD "Non riesci ad afferrare la parete per tirarla." "You can't grab the wall to pull it."> CR>)
	      (<VERB? PUSH>
	       <SET NXT <CPNEXT ,CPHERE ,PRSO>>
	       <COND (<0? .NXT>
		      <TELL %<TRAD "La parete non si muove." "The wall doesn't budge."> CR>
		      <RTRUE>)>
	       <SET WL <GET ,CPTABLE .NXT>>
	       <COND (<0? .WL>
		      <TELL %<TRAD "In quella direzione c'è solo un passaggio." "There is only a passage in that direction."> CR>)
		     (<1? .WL>
		      <TELL %<TRAD "La parete non si muove." "The wall doesn't budge."> CR>)
		     (<0? <SET NNXT <CPNEXT .NXT ,PRSO>>>
		      <TELL %<TRAD "La parete cede appena." "The wall barely gives."> CR>)
		     (<NOT <0? <SET NWL <GET ,CPTABLE .NNXT>>>>
		      <TELL %<TRAD "La parete cede appena." "The wall barely gives."> CR>)
		     (T
		      <TELL
%<TRAD "La parete scivola in avanti e tu la segui" "The wall slides forward and you follow it">>
	   	      <COND (,CPPUSH-FLAG <TELL %<TRAD " fino a questa posizione:" " to this position:"> CR>)
			    (T
			     <SETG SCORE <+ ,SCORE 1>>
			     <TELL
%<TRAD "....|L'architettura di questa zona si fa complessa, perciò d'ora in poi le descrizioni saranno schemi delle immediate vicinanze, in una griglia 3x3. Qui le pareti sono di roccia, ma di due tipi diversi: arenaria e marmo. Si useranno questi simboli:|" "....|
The architecture of this region is getting complex, so that further
descriptions will be diagrams of the immediate vicinity in a 3x3
grid. The walls here are rock, but of two different types - sandstone
and marble. The following notations will be used:|
">>
			     <FIXED-FONT-ON>
			     <TELL
%<TRAD "|  .. = la tua posizione (centro della griglia)|  MM = parete di marmo|  AA = parete di arenaria|  ?? = ignoto (nascosto dalle pareti)||" "|
  .. = your position (middle of grid)|
  MM = marble wall|
  SS = sandstone wall|
  ?? = unknown (blocked by walls)|
|
">>
			     <FIXED-FONT-OFF>)>
		      <SETG CPPUSH-FLAG T>
		      <PUT ,CPTABLE .NXT 0>
		      <PUT ,CPTABLE .NNXT .WL>
		      <COND (<NOT <EQUAL? .NNXT 0>>
			     <SET TOP <* 8 <- .NNXT 1>>>
			     <SET CNT <GET ,CPOBJS .TOP>>
			     <REPEAT ()
				     <COND (<0? .CNT> <RETURN>)
					   (T
					    <SET TOP <+ .TOP 1>>
					    <MOVE <GET ,CPOBJS .TOP> ,CP-OUT>
					    <COND (<NOT .SNAP>
						   <SET SNAP T>
						   <TELL
%<TRAD "Da dietro la parete che stavi spingendo senti un leggero \"crac\"." "You hear a soft \"snap\" from behind the wall you were pushing."> CR>)>
					    <SET CNT <- .CNT 1>>)>>)>
		      <COND (<==? .NNXT 1>
			     <SETG CPBLOCK-FLAG T>)>
		      <CPGOTO .NXT>)>)>>

"In v5 la larghezza fissa si chiede con HLIGHT 8 (la piantina del puzzle)."
<ROUTINE FIXED-FONT-ON () %<ITA <HLIGHT 8>> <PUT 0 8 <BOR <GET 0 8> 2>>>

<ROUTINE FIXED-FONT-OFF() %<ITA <HLIGHT 0>> <PUT 0 8 <BAND <GET 0 8> -3>>>

"Flag for blocking of main entrance"

<GLOBAL CPBLOCK-FLAG <>>

<CONSTANT GCARDLOC 168>	;"8*(22-1)"

<ROUTINE CPGOTO (FX "AUX" F X CNT TOP)
	#DECL ((FX CNT TOP) FIX (F X) <OR FALSE OBJECT>)
	<SETG CP-MOVED T>
	<FCLEAR ,HERE ,TOUCHBIT>
	<SET TOP <* 8 <- ,CPHERE 1>>>
	<SET CNT <+ .TOP 1>>
	<SET F <FIRST? ,CP>>
	<REPEAT ()
		<SET X <NEXT? .F>>
		<COND (<NOT .F> <RETURN>)
		      (<==? .F ,ADVENTURER> T)
		      (T
		       <PUT ,CPOBJS .CNT .F>
		       <REMOVE .F>
		       <SET CNT <+ .CNT 1>>)>
		<COND (<NOT .X> <RETURN>)
		      (T <SET F .X>)>>
	<PUT ,CPOBJS .TOP <- <- .CNT .TOP> 1>>
	<SETG CPHERE .FX>
	<SET TOP <* 8 <- ,CPHERE 1>>>
	<SET CNT <GET ,CPOBJS .TOP>>
	<REPEAT ()
		<COND (<0? .CNT> <RETURN>)
		      (T
		       <SET TOP <+ .TOP 1>>
		       <MOVE <GET ,CPOBJS .TOP> ,CP>
		       <SET CNT <- .CNT 1>>)>>
	<PERFORM ,V?LOOK>
	<RTRUE>> 

<ROUTINE CPNEXT (RM OBJ "AUX" FX)
	#DECL ((RM) FIX (OBJ) OBJECT)
	<SET FX <LKP .OBJ ,CPWALLS>>
	<COND (<ILLCP .RM .FX> 0)
	      (T <+ .RM .FX>)>>

<ROUTINE CPDOOR-F ()
	 <COND (<AND <==? ,HERE ,CP> <NOT <==? ,CPHERE 33>>>
		<TELL %<TRAD "Qui non vedi nessuna porta d'acciaio." "You can't see any steel door here."> CR>)
	       (<VERB? OPEN>
		<COND (,CP-FLAG <TELL %<TRAD "La porta d'acciaio si è già aperta." "The steel door has already opened."> CR>)
		      (T <TELL %<TRAD "Non riesci a forzarla." "You can't force it open."> CR>)>)
	       (<VERB? CLOSE>
		<COND (,CP-FLAG <TELL
%<TRAD "Non sembra esserci modo di chiuderla." "There doesn't seem to be any way to close it."> CR>)
		      (T <TELL %<TRAD "Perché, non ti sembra già chiusa?" "Do you think it isn't already?"> CR>)>)
	       (<VERB? MUNG>
		<TELL
%<TRAD "La porta è, in prima approssimazione, indistruttibile." "The door is, to a first approximation, indestructible."> CR>)
	       (<VERB? KNOCK>
		<TELL
%<TRAD "A parte un gran rimbombo, non succede niente." "Besides a great amount of reverberation, nothing happens."> CR>)>>

<ROUTINE CP-ROOM (RARG)
	<COND (<==? .RARG ,M-ENTER>
	       <SETG CPHERE
		     <COND (<==? ,PRSO ,P?DOWN> 1)
		     	   (T 33)>>)
	      (<==? .RARG ,M-LOOK>
	       <COND (,CPPUSH-FLAG <CPWHERE>)
		     (T
		      <TELL
%<TRAD "Sei in una piccola stanza quadrata, delimitata a nord e a ovest da pareti di marmo e a est e a sud da pareti di arenaria." "You are in a small square room bounded to the north and west with
marble walls and to the east and south with sandstone walls."> CR>)>)>>   

<ROUTINE CPNS (NUM)
	 #DECL ((NUM) FIX)
	 <COND (<OR <G? .NUM 36> <L? .NUM 1>> 1)
	       (T <GET ,CPTABLE .NUM>)>>

<ROUTINE CPEW (NUM FOO)
	 #DECL ((NUM FOO) FIX)
	 <COND (<==? <MOD .NUM 6> .FOO> 1)
	       (T <GET ,CPTABLE .NUM>)>>

<ROUTINE CPWHERE ("AUX"  (N <CPNS <+ ,CPHERE -6>>)
			 (S <CPNS <+ ,CPHERE 6>>)
			 (E <CPEW <+ ,CPHERE 1> 1>)
			 (W <CPEW <+ ,CPHERE -1> 0>))
	#DECL ((N S E W) FIX)
	<FIXED-FONT-ON>
	<TELL "      +">			      ;"Top Row"
	<CP-CORNER ,MINUS-SEVEN .N .W>
	<TELL " ">
	<CP-ORTHO .N>
	<TELL " ">
	<CP-CORNER ,MINUS-FIVE .N .E>
	<TELL "+" CR>
	<TELL %<TRAD "Ovest +" "West  +">>			   ;"Middle Row"
	<CP-ORTHO .W>
	<TELL " .. ">
	<CP-ORTHO .E>
	<TELL %<TRAD "+  Est" "+  East"> CR>
	<TELL "      +">			   ;"Bottom Row"
	<CP-CORNER 5 .S .W>
	<TELL " ">
	<CP-ORTHO .S>
	<TELL " ">
	<CP-CORNER 7 .S .E>
	<TELL "+" CR>
	<FIXED-FONT-OFF>
	<COND (<==? ,CPHERE 1>
	       <TELL
%<TRAD "Nel soffitto sopra di te c'è una grande apertura circolare." "In the ceiling above you is a large circular opening."> CR>)
	      (<==? ,CPHERE 22>
	       <TELL
%<TRAD "Qui il centro del pavimento è visibilmente incavato." "The center of the floor here is noticeably depressed."> CR>)
	      (<==? ,CPHERE 33>
	       <TELL
%<TRAD "Al centro della parete ovest c'è una porta d'acciaio, che è " "In the center of the west wall is a steel door which is ">>
	       <COND (,CP-FLAG <TELL %<TRAD "aperta" "open">>)
		     (T <TELL %<TRAD "chiusa" "closed">>)>
	       <TELL
%<TRAD ".|Su un lato della porta c'è una fessura stretta." ".
On one side of the door is a narrow slot."> CR>)>
	<COND (<==? .E -2>
	       <TELL
%<TRAD "Qui c'è una scala a pioli, fissata saldamente alla parete est." "There is a ladder here, firmly attached to the east wall."> CR>)>
	<COND (<==? .W -3>
	       <TELL
%<TRAD "Qui c'è una scala a pioli, fissata saldamente alla parete ovest." "There is a ladder here, firmly attached to the west wall."> CR>)>>

"Show where the eight nearest neighbors are located" 

<ROUTINE CP-ORTHO (CONTENTS)
	#DECL ((CONTENTS) FIX)
	<COND (<0? .CONTENTS> <TELL "  ">)
	      (<1? .CONTENTS> <TELL "MM">)
	      (T <TELL %<TRAD "AA" "SS">>)>>

;"Show an orthogonal neighbor"

<ROUTINE CP-CORNER (DIR COL ROW "AUX" LOCN)
	#DECL ((DIR COL ROW) FIX)
	<SET LOCN <+ ,CPHERE .DIR>>
	<COND (<AND <NOT <==? .COL 0>> <NOT <==? .ROW 0>>> <TELL "??">)
	      (<ILLCP ,CPHERE .DIR> <TELL "MM">)
	      (<0? <SET COL
			<COND (<OR <L? .LOCN 1> <G? .LOCN 36>> 1)
			      (T <GET ,CPTABLE .LOCN>)>>>
	       <TELL "  ">)
	      (<1? .COL> <TELL "MM">)
	      (T <TELL %<TRAD "AA" "SS">>)>>

<ROUTINE CP-SLOT-FCN ()
	<COND (<VERB? PUT>
	       <COND (<G? <GETP ,PRSO ,P?SIZE> 10>
		      <TELL %<TRAD "Non ci entra." "It doesn't fit."> CR>
		      <RTRUE>)>
	       <REMOVE ,PRSO>
	       <COND (<==? ,PRSO ,LORE-BOOK>
	       	      <SETG CP-FLAG T>
	              <TELL
%<TRAD "Il libro cade nella fessura e svanisce. La porta di metallo si apre scorrendo e rivela un passaggio a ovest, mentre lampeggia una scritta:|    \"Pedaggio d'uscita del Puzzle Reale pagato|          Oggetto confiscato\"" "The book drops into the slot and vanishes. The metal door slides
open, revealing a passageway to the west, and a sign flashes:|
    \"Royal Puzzle Exit Fee Paid|
          Item Confiscated\""> CR>)
		     (<FSET? ,PRSO ,ACTORBIT>
		      <TELL <PICK-ONE ,YUKS> CR>)
		     (T
		      %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "svanisce" "svaniscono"> " nella fessura. Un attimo dopo una scritta che non avevi notato lampeggia \"Spazzatura dentro, spazzatura fuori\", e la fessura sputa fuori " THE ,PRSO " (ora atomizzat" FIN ,PRSO ")." CR> '<TELL
"The item vanishes into the slot. A moment later, a previously
unseen sign flashes \"Garbage In, Garbage Out\" and spews out
the " D ,PRSO " (now atomized)." CR>>)>)>>
	     
<ROUTINE CPOUT-ROOM (RARG)
	<COND (<==? .RARG ,M-LOOK>
	       <TELL
%<TRAD "Sei in una stanza stretta, illuminata dall'alto. Una rampa di scale sale verso nord; a est c'è " "You are in a narrow room, lit from above. A flight of steps leads up
to the north, and a ">>
	       <COND (,CP-FLAG <TELL %<TRAD "un passaggio" "passage">>)
		     (T <TELL %<TRAD "una porta di metallo" "metal door">>)>
	       <TELL %<TRAD "." " leads to the east."> CR>)>>

"Old end-game stuff"

;"SUBTITLE It's All Done with Mirrors"

<GLOBAL MLOC <>>

<GLOBAL MR1-FLAG T>

<GLOBAL MR2-FLAG T>

<GLOBAL MIRROR-OPEN-FLAG <>>

<GLOBAL WOOD-OPEN-FLAG <>>

<GLOBAL MRSWPUSH-FLAG <>>

<GLOBAL R-SOUTHS <LTABLE FRONT-DOOR MRD MRG MRC MRB MRA MREYE>>
<GLOBAL R-NORTHS <LTABLE MREYE MRA MRB MRC MRG MRD>>

<ROUTINE MRGO ("AUX" TORM)
	 <COND (<EQUAL? ,PRSO ,P?NORTH ,P?NW ,P?NE>
		<SET TORM <LKP ,HERE ,R-NORTHS>>)
	       (T <SET TORM <LKP ,HERE ,R-SOUTHS>>)>
	 <COND (<EQUAL? ,PRSO ,P?NORTH ,P?SOUTH>
	        <COND (<==? ,MLOC .TORM>
		       <COND (<0? <MOD ,MDIR 180>>
			      <TELL
 %<TRAD "Una parete di legno ti sbarra la strada." "There is a wooden wall blocking your way."> CR>
			      <RFALSE>)
			     (<MIRIN <>> ,IN-MIRROR)
			     (T <MIRBLOCK> <RFALSE>)>)
		     (T .TORM)>)
	       (<==? ,MLOC .TORM>
	        <COND (<0? <MOD ,MDIR 180>> <GO-E-W .TORM>)
		      (T <MIRBLOCK> <RFALSE>)>)
	       (T .TORM)>>

<ROUTINE MIRBLOCK ("AUX" MD)
	 <SET MD ,MDIR>
	 <COND (<==? ,PRSO ,P?SOUTH>
	        <SET MD <MOD <+ ,MDIR 180> 360>>)>
	 <COND (<OR <AND <==? .MD 270> <NOT ,MR1-FLAG>>
		    <AND <==? .MD 90> <NOT ,MR2-FLAG>>>
	        <TELL %<TRAD "Un grande specchio rotto ti sbarra la strada." "There is a large broken mirror blocking your way."> CR>)
	       (T
	        <TELL %<TRAD "Un grande specchio ti sbarra la strada." "There is a large mirror blocking your way."> CR>)>>

<ROUTINE GO-E-W (RM)
	<COND (<EQUAL? ,PRSO ,P?NE ,P?SE>
	       <LKP .RM ,R-EASTS>)
	      (T <LKP .RM ,R-WESTS>)>>

<GLOBAL R-EASTS <LTABLE MRA MRAE MRB MRBE MRC MRCE MRG MRGE MRD MRDE>>
<GLOBAL R-WESTS <LTABLE MRA MRAW MRB MRBW MRC MRCW MRG MRGW MRD MRDW>>

<DEFMAC N-S () '<0? <MOD ,MDIR 180>>>

<DEFMAC E-W ('FX) <FORM OR <FORM ==? .FX 90> <FORM ==? .FX 270>>>

<ROUTINE EWTELL (RM "AUX" (EAST? <>) (M1? <>) MWIN)
	 <COND (<OR <EQUAL? .RM ,MRAE ,MRBE ,MRCE>
		    <EQUAL? .RM ,MRGE ,MRCE>>
		<SET EAST? T>)>
	 <COND (<==? <+ ,MDIR <COND (.EAST? 0) (T 180)>> 180>
		<SET M1? T>)>
	 <COND (.M1? <SET MWIN ,MR1-FLAG>) (T <SET MWIN ,MR2-FLAG>)>
	 <TELL %<TRAD "Sei in una stanza stretta. La parete " "You are in a narrow room, whose ">
	       <COND (.EAST? %<TRAD "ovest" "west">) (T %<TRAD "est" "east">)>
	       %<TRAD " è occupata da un grande " " wall is a large ">
	       <COND (.MWIN %<TRAD "specchio." "mirror.">)
		     (T %<TRAD "pannello di legno, che un tempo reggeva uno specchio." "wooden panel
which once contained a mirror.">)>
	       CR>
	 <COND (<AND .M1? ,MIRROR-OPEN-FLAG>
		<TELL <COND (.MWIN
%<TRAD "Lo specchio è montato su un pannello che è stato aperto verso l'esterno." "The mirror is mounted on a panel which has been opened outward.">)
			    (T %<TRAD "Il pannello è stato aperto verso l'esterno." "The panel has been opened outward.">)>
		      CR>)>
	 <TELL %<TRAD "La parete opposta è di roccia compatta." "The opposite wall is solid rock."> CR>>

<GLOBAL GUARDIANS-SEEN <>>

<ROUTINE MRDEW ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <EWTELL ,HERE>
	        <SETG GUARDIANS-SEEN T>
		<TELL %<TRAD "Un po' più a sud" "Somewhat to the south"> ,GUARDSTR CR>)>>

<ROUTINE MRCEW ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <EWTELL ,HERE>
	        <SETG GUARDIANS-SEEN T>
		<TELL %<TRAD "Un po' più a nord" "Somewhat to the north"> ,GUARDSTR CR>)>>

<ROUTINE MRBEW ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <EWTELL ,HERE>
	        <TELL %<TRAD "A nord e a sud ci sono dei grandi corridoi." "To the north and south are large hallways."> CR>)>>

<ROUTINE MRAEW ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <EWTELL ,HERE>
	        <TELL %<TRAD "A nord c'è un grande corridoio." "To the north is a large hallway."> CR>)>>

<GLOBAL GUARDSTR
%<TRAD ", statue di pietra identiche si fronteggiano dai piedistalli ai due lati del corridoio. Le statue rappresentano i Guardiani di Zork, un ordine militare di antico lignaggio. Sono raffigurati come guerrieri in armatura pesante che stringono mazze formidabili." ", identical stone statues face each other from
pedestals on opposite sides of the corridor. The statues represent
Guardians of Zork, a military order of ancient lineage. They are
portrayed as heavily armored warriors clasping formidable bludgeons.">>

<ROUTINE LOOK-TO (RMN RMS "AUX" (NORTH? <>) (NTELL <>) (STELL <>)
		  		MIR? (M1? <>) DIR)
	 <COND (<NOT <EQUAL? ,HERE ,MREYE ,FRONT-DOOR>>
		<TELL
%<TRAD "Questa è una parte del lungo corridoio. Le pareti est e ovest sono di pietra squadrata. Al centro del corridoio c'è un basso canale di pietra. Al centro della stanza il canale si allarga in un grande foro, intorno al quale è incisa una rosa dei venti." "This is a part of the long hallway. The east and west walls are
dressed stone. In the center of the hall is a shallow stone channel.
In the center of the room the channel widens into a large hole around
which is engraved a compass rose."> CR>)>
	 <COND (<==? ,HERE ,MRG>
		<SETG GUARDIANS-SEEN T>
		<TELL
%<TRAD "Ai tuoi lati ci sono statue di pietra identiche, armate di mazze. Sembrano pronte a colpire, ma per il momento restano impassibili." "On either side of you are identical stone statues holding bludgeons. They
appear ready to strike, though, for the moment, they remain impassive."> CR>)
	       (<==? ,HERE ,MRC>
	        <SETG GUARDIANS-SEEN T>
		<TELL %<TRAD "Un po' più a nord" "Somewhat to the north"> ,GUARDSTR CR>
		<SET NTELL T>)
	       (<==? ,HERE ,FRONT-DOOR>
		<TELL
%<TRAD "Sei in un corridoio nord-sud che finisce, a nord, davanti a una grande porta di legno." "You are in a north-south hallway which ends, to the north, at a large wooden
door."> CR>
		<SET NTELL T>)
	       (<==? ,HERE ,MRD>
	        <SETG GUARDIANS-SEEN T>
		<TELL %<TRAD "Un po' più a sud" "Somewhat to the south"> ,GUARDSTR CR>
		<SET STELL T>)
	       (<==? ,HERE ,MRA>
		<TELL %<TRAD "Il corridoio prosegue verso sud." "The hallway continues to the south."> CR>
		<SET STELL T>)>
	 <COND (<EQUAL? ,MLOC .RMN .RMS>
	        <COND (<==? ,MLOC .RMN>
		       <SET NORTH? T>
		       <SET NTELL T>
		       <SET DIR %<TRAD "nord" "nor">>)
		      (T
		       <SET STELL T>
		       <SET DIR %<TRAD "sud" "sou">>)>
	        <SET MIR?
		    <COND (<AND .NORTH? <G? ,MDIR 180> <L? ,MDIR 359>>
			   <SET M1? T>
			   ,MR1-FLAG)
			  (<AND <NOT .NORTH?> <G? ,MDIR 0> <L? ,MDIR 179>>
			   <SET M1? T>
			   ,MR1-FLAG)
			  (T ,MR2-FLAG)>>
	        <COND (<0? <MOD ,MDIR 180>>
		       <TELL %<TRAD "Il lato " "The ">
			     .DIR
%<TRAD " della stanza è diviso da una parete di legno, che lascia due piccoli corridoi a " "th side of the room is divided by a wooden wall into small
hallways to the ">>
		       <TELL .DIR %<TRAD "-est e a " "theast and ">>
		       <TELL .DIR %<TRAD "-ovest." "thwest."> CR>)
		      (T
		       <TELL <COND (.MIR? %<TRAD "Un grande specchio occupa il lato " "A large mirror fills the ">)
				   (T %<TRAD "Un grande pannello occupa il lato " "A large panel fills the ">)>
			     .DIR
			     %<TRAD " del corridoio." "th side of the hallway."> CR>
		       <COND (<AND .M1? ,MIRROR-OPEN-FLAG>
			      <TELL <COND (.MIR?
%<TRAD "Lo specchio è montato su un pannello che è stato aperto verso l'esterno." "The mirror is mounted on a panel which has been opened outward.">)
					  (T
%<TRAD "Il pannello è stato aperto verso l'esterno." "The panel has been opened outward.">)> CR>)>)>)>
	 <COND (<AND <NOT .NTELL> <NOT .STELL>>
		<TELL %<TRAD "Il corridoio prosegue verso nord e verso sud." "The corridor continues north and south."> CR>)
	       (<NOT .NTELL>
		<TELL %<TRAD "Il corridoio prosegue verso nord." "The corridor continues north."> CR>)
	       (<NOT .STELL>
		<TELL %<TRAD "Il corridoio prosegue verso sud." "The corridor continues south."> CR>)>
	 <RTRUE>>

<ROUTINE MRDF ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <LOOK-TO ,FRONT-DOOR ,MRG>)>>

<ROUTINE MRCF ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <LOOK-TO ,MRG ,MRB>)>>

<ROUTINE MRBF ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <LOOK-TO ,MRC ,MRA>)>>

<ROUTINE MRAF ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <LOOK-TO ,MRB <>>)>>

<ROUTINE GUARDIANS ("OPTIONAL" (RARG <>))
   	 <COND (<==? .RARG ,M-LOOK>
		<COND (<==? ,HERE ,MRG>
		       <LOOK-TO ,MRD ,MRC>)
		      (T
		       <EWTELL ,HERE>
		       <TELL
%<TRAD "A est e a ovest ci sono i Guardiani di Zork, in perfetta simmetria. Da qui è difficile dire quale dei due sia un riflesso!" "To the east and west are the Guardians of Zork, in perfect symmetry.
From here, it's hard to tell which of the two is a reflection!"> CR>)>)
	       (<AND <==? .RARG ,M-ENTER> <NOT ,INVIS>>
	        <JIGS-UP
%<TRAD "I Guardiani si destano e, all'unisono, ti polverizzano con le loro mazze. Soddisfatti, tornano ai loro posti." "The Guardians awake, and in perfect unison, pulverize you with
their bludgeons. Satisfied, they resume their posts.">>)
	       (<NOT <==? .RARG ,M-END>> <RFALSE>)
	       (<VERB? EXAMINE>
		<COND (<==? ,HERE ,IN-MIRROR>
		       <TELL %<TRAD "Da qui non li vedi." "You can't see them from here."> CR>)
		      (T <TELL
%<TRAD "I Guardiani fanno una certa impressione. Se fossi in te non li intralcerei!" "The Guardians are quite impressive. I wouldn't get in their way if
I were you!"> CR>)>)
	       (<AND <VERB? THROW> <==? ,PRSI ,GUARDIAN>>
		<COND (<EQUAL? ,PRSO ,ME>
		       <TELL %<TRAD "Ti metti" "You step">>)
		      (T
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "cade" "cadono">> '<TELL "The " D ,PRSO " falls">>
		       <REMOVE ,PRSO>)>
		<TELL
%<TRAD " davanti ai Guardiani, che " " in front of the Guardians, who ">>
		<COND (<EQUAL? ,PRSO ,ME>
		       <TELL %<TRAD "ti fanno a pezzi" "decimate you">>)
		      (T %<TRAD '<TELL "l" FIN ,PRSO " distruggono"> '<TELL "destroy it">>)>
		<TELL %<TRAD " all'unisono. Soddisfatti, tornano ai loro posti." " in perfect
unison. Satisfied, they resume their posts."> CR>)
	       (<VERB? ATTACK>
	        <TELL
%<TRAD "Non sei abbastanza vicino, e anche se lo fossi lo scontro sarebbe un po' impari." "You aren't close enough, and even if you were, the fight
would be a bit one-sided."> CR>)
	       (<VERB? HELLO>
	        <TELL %<TRAD "Le statue restano impassibili." "The statues are impassive."> CR>)>>

<ROUTINE MIRROR-DIR? (DIR RM "AUX" TBL)
         <SET TBL <COND (<==? .DIR ,P?NORTH> ,R-NORTHS) (T ,R-SOUTHS)>>
	 <COND (<AND <GETPT .RM .DIR>
		     <==? ,MLOC <LKP .RM .TBL>>>
		<COND (<AND <==? .DIR ,P?NORTH>
			    <G? ,MDIR 180>
			    <L? ,MDIR 360>>
		       1)
		      (<AND <==? .DIR ,P?SOUTH>
			    <G? ,MDIR 0>
			    <L? ,MDIR 180>>
		       1)
		      (T 2)>)>>

<ROUTINE WOODEN-WALL-F ()
	 <COND (<AND <0? <MOD ,MDIR 180>>
		     <OR <MIRROR-DIR? ,P?NORTH ,HERE>
			 <MIRROR-DIR? ,P?SOUTH ,HERE>>>
		<COND (<VERB? PUSH>
		       <TELL %<TRAD "La struttura non si muove." "The structure won't budge."> CR>)>)
	       (T <TELL %<TRAD "Qui non vedi nessuna parete di legno." "You can't see any wooden wall here."> CR>)>>

<ROUTINE MIRROR-HERE? (RM "AUX" TMP)
	 <COND (<OR <EQUAL? ,HERE ,MRAE ,MRAW ,MRBE>
		    <EQUAL? ,HERE ,MRBW ,MRCE ,MRCW>
		    <EQUAL? ,HERE ,MRGE ,MRGW ,MRDE>
		    <EQUAL? ,HERE ,MRDW>>
		<COND (<==? 180
			    <+ ,MDIR <COND (<OR <EQUAL? .RM ,MRAE ,MRBE ,MRCE>
						<EQUAL? .RM ,MRGE ,MRDE>> 0)
					   (T 180)>>>
		       1)
		      (T 2)>)
	       (<0? <MOD ,MDIR 180>> <RFALSE>)
	       (<SET TMP <MIRROR-DIR? ,P?NORTH .RM>> .TMP)
	       (<SET TMP <MIRROR-DIR? ,P?SOUTH .RM>> .TMP)
	       (T <RFALSE>)>>

<ROUTINE MIRROR-FUNCTION ("AUX" MIRROR)
 	 <COND (<NOT <SET MIRROR <MIRROR-HERE? ,HERE>>>
	        <TELL %<TRAD "Qui non vedi nessuno specchio." "You can't see any mirror here."> CR>)
	       (<VERB? OPEN MOVE>
	        <TELL
%<TRAD "Qui non vedi modo di aprire lo specchio." "You don't see a way to open the mirror here."> CR>)
	       (<VERB? LOOK-INSIDE>
	        <COND (<OR <AND <==? .MIRROR 1> ,MR1-FLAG> ,MR2-FLAG>
		       <COND (,INVIS
			      <TELL
%<TRAD "Incredibile: non hai alcun riflesso!" "Amazingly, you have no reflection!"> CR>)
			     (T
			      <TELL
%<TRAD "Un avventuriero scarmigliato ricambia il tuo sguardo." "A disheveled adventurer stares back at you."> CR>)>)
		      (T
		       <TELL
%<TRAD "Lo specchio l'hai distrutto, o te ne sei dimenticato?" "You have destroyed the mirror, or have you forgotten?"> CR>)>)
	       (<VERB? MUNG>
	        <COND (<1? .MIRROR>
		       <COND (,MR1-FLAG
			      <SETG MR1-FLAG <>>
			      <TELL
%<TRAD "Lo specchio si rompe e rivela un pannello di legno. I frammenti scintillanti dello specchio luccicano in silenzio, fino a svanire nel nulla." "The mirror breaks, revealing a wooden panel behind it. The glistening
fragments of mirror quietly sparkle into nonexistance."> CR>)
			     (T <TELL %<TRAD "Lo specchio è già rotto." "The mirror has already been broken.">
				      CR>)>)
		      (,MR2-FLAG
		       <SETG MR2-FLAG <>>
		       <TELL
%<TRAD "Lo specchio si rompe e rivela un pannello di legno. I frammenti scintillanti dello specchio luccicano in silenzio, fino a svanire nel nulla." "The mirror breaks, revealing a wooden panel behind it. The glistening
fragments of mirror quietly sparkle into nonexistance."> CR>)
		      (T <TELL %<TRAD "Lo specchio è già rotto." "The mirror has already been broken."> CR>)>)
	       (<OR <AND <==? .MIRROR 1> <NOT ,MR1-FLAG>> <NOT ,MR2-FLAG>>
	        <TELL
%<TRAD "Dello specchio non è rimasto niente." "There's no mirror left."> CR>)
	       (<VERB? PUSH>
	        <TELL <COND (<==? .MIRROR 1>
%<TRAD "Lo specchio è montato su un pannello di legno, che quando spingi rientra leggermente e quando lo lasci torna indietro. Al tatto sembra fragile." "The mirror is mounted on a wooden panel which moves slightly inward
as you push, and back out when you let go. It feels fragile.">)
			    (T
%<TRAD "Lo specchio non cede, ma sembra fragile." "The mirror is unyielding, but seems fragile.">)> CR>)>>

<ROUTINE PANEL-FUNCTION ("AUX" MIRROR)
 	 <COND (<NOT <SET MIRROR <MIRROR-HERE? ,HERE>>>
	        <TELL %<TRAD "Qui non vedi nessun pannello." "You can't see any panel here."> CR>)
	       (<VERB? OPEN MOVE>
	        <TELL %<TRAD "Qui non vedi modo di aprire il pannello." "You don't see a way to open the panel here."> CR>)
	       (<VERB? MUNG>
	        <COND (<==? .MIRROR 1>
		       <COND (,MR1-FLAG
			      <TELL ,MIRROR-FIRST CR>)
			     (T <TELL
%<TRAD "Il pannello non si distrugge così facilmente." "The panel is not that easily destroyed."> CR>)>)
		      (,MR2-FLAG
		       <TELL ,MIRROR-FIRST CR>)
		      (T <TELL %<TRAD "Il pannello non si distrugge così facilmente." "The panel is not that easily destroyed."> CR>)>)
	       (<VERB? PUSH>
	        <TELL <COND (<==? .MIRROR 1>
%<TRAD "Il pannello di legno rientra leggermente quando spingi, e torna indietro quando lo lasci." "The wooden panel moves slightly inward as you push, and back out
when you let go.">)
			    (T
%<TRAD "Il pannello non cede." "The panel is unyielding.">)> CR>)>>

<GLOBAL MIRROR-FIRST
%<TRAD "Per rompere il pannello dovresti prima rompere lo specchio." "To break the panel you would have to break the mirror first.">>

<GLOBAL DIRVEC <LTABLE P?NORTH 0 P?NE 45 P?EAST 90 P?SE 135
		       P?SOUTH 180 P?SW 225 P?WEST 270 P?NW 315>>

<ROUTINE MIROUT ("AUX" DIR RM)
	 <COND (<==? ,PRSO ,P?OUT> <SET DIR 1>)
	       (T <SET DIR <LKP ,PRSO ,DIRVEC>>)>
	 <COND (,MIRROR-OPEN-FLAG
	        <COND (<OR <==? .DIR 1>
			   <==? <MOD <+ ,MDIR 270> 360> .DIR>>
		       <COND (<0? <MOD ,MDIR 180>>
			      <MIREW>)
			     (T <MIRNS <L? ,MDIR 180> T>)>)
		      (T
		       <TELL %<TRAD "Lì c'è una parete." "There's a wall there."> CR>
		       <RFALSE>)>)
	       (,WOOD-OPEN-FLAG
	        <COND (<OR <==? .DIR 1>
			   <==? <MOD <+ ,MDIR 180> 360> .DIR>>
		       <COND (<0? ,MDIR> <SET RM <>>) (T <SET RM T>)>
		       <COND (<SET RM <MIRNS .RM T>>
		              <TELL %<TRAD "Mentre esci, la porta si richiude." "As you leave, the door swings shut."> CR>
			      <SETG WOOD-OPEN-FLAG <>>
			      .RM)
			     (T
			      <TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>
			      <RFALSE>)>)
		      (T
		       <TELL %<TRAD "Sbatteresti contro uno dei pannelli." "You would hit one of the panels."> CR>
		       <RFALSE>)>)
	       (T
		<TELL %<TRAD "Sei dentro una scatola chiusa!" "You are inside a closed box!"> CR>
		<RFALSE>)>>

"MIRNS -- returns room in a given direction from the mirror (north or
south as indicated by first argument).  If second arg is T, then we
are exiting, not moving the mirror, so don't worry about ends."

<ROUTINE MIRNS (NORTH? "OPTIONAL" (EXIT? <>) "AUX" S T)
	 <COND (<NOT .EXIT?>
		<COND (<AND .NORTH? <==? ,MLOC ,MRD>>
	               <RFALSE>)
		      (<AND <NOT .NORTH?> <==? ,MLOC ,MRA>>
		       <RFALSE>)>)>
	 <COND (<SET T <GETPT ,MLOC <COND (.NORTH? ,P?NORTH)
					  (T ,P?SOUTH)>>>
		<COND (<==? <SET S <PTSIZE .T>> ,UEXIT>
		       <GET/B .T ,REXIT>)
		      (.NORTH?
		       <LKP ,MLOC ,R-NORTHS>)
		      (T
		       <LKP ,MLOC ,R-SOUTHS>)>)>>

<ROUTINE MIREW ()
    	 <COND (<0? ,MDIR> <LKP ,MLOC ,R-WESTS>)
	       (T <LKP ,MLOC ,R-EASTS>)>>

<ROUTINE MIRIN ("OPTIONAL" (VRB T))
         <COND (<AND <==? <MIRROR-HERE? ,HERE> 1> ,MIRROR-OPEN-FLAG>
		,IN-MIRROR)
	       (<NOT .VRB> <RFALSE>)
	       (<==? <MIRROR-HERE? ,HERE> 1>
	        <COND (<AND <NOT ,MIRROR-OPENED> ,MR1-FLAG>
		       <TELL %<TRAD "Uno specchio ti sbarra la strada." "A mirror blocks your way."> CR>
		       <RFALSE>)
		      (T <TELL %<TRAD "Il pannello è chiuso." "The panel is closed."> CR> <RFALSE>)>)
	       (T <TELL %<TRAD "La struttura ti sbarra la strada." "The structure blocks your way."> CR> <RFALSE>)>>

<ROUTINE MREYE-ROOM ("OPTIONAL" (RARG <>) "AUX" O)
         <COND (<AND <==? .RARG ,M-BEG>
		     <VERB? DROP>
		     <IN? ,PRSO ,WINNER>
		     <NOT <BEAM-STOPPED?>>>
		<MOVE ,PRSO ,HERE>
		%<TRAD '<TELL "Lasci " THE ,PRSO " proprio nel punto giusto per interrompere il raggio di luce." CR> '<TELL
"You conveniently drop the " D ,PRSO " in position to block the
beam of light." CR>>)
	       (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei a metà di un lungo corridoio nord-sud dalle pareti di pietra levigata. All'estremità nord uno stretto raggio di luce rossa attraversa la stanza, a pochi centimetri dal pavimento." "You are in the middle of a long north-south corridor whose walls are
polished stone. A narrow red beam of light crosses the room at the north
end, inches above the floor."> CR>
	        <COND (<SET O <BEAM-STOPPED?>>
		       %<TRAD '<TELL "Il raggio è interrotto da " A .O ", a terra." CR> '<TELL
"The beam is blocked by a " D .O " lying on the floor." CR>>)>
		<LOOK-TO ,MRA <>>)>>

<ROUTINE BEAM-STOPPED? ("AUX" N)
	 <SET N <FIRST? ,MREYE>>
	 <REPEAT ()
		 <COND (<NOT <EQUAL? .N ,PLAYER ,BEAM>>
			<SETG BEAM-BREAKER .N>
			<RETURN .N>)
		       (<NOT <SET N <NEXT? .N>>> <RFALSE>)>>>

; "This function cannot have its .PRSI and .PRSO's changed to ,PRSI etc!!"

<GLOBAL BEAM-BREAKER <>>

<ROUTINE BEAM-FUNCTION ("AUX" PRO PRI)
	 <COND (<VERB? LEAP>
		<TELL
%<TRAD "Salti oltre il raggio ed entri nel corridoio." "You jump over the beam and into the hallway."> CR>
		<GOTO ,MRA>
		<RTRUE>)
	       (<VERB? FOLLOW>
		<TELL 
%<TRAD "Attraversa semplicemente l'estremità nord della stanza, quindi non c'è un posto dove seguirlo." "It simply crosses the northern end of the room, so there's nowhere to
follow it."> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Il raggio di luce rossa attraversa l'estremità nord della stanza, a pochi centimetri appena dal pavimento." "The red beam of light crosses the north end of the room only an inch or so
above the floor.">>
		<COND (<BEAM-STOPPED?>
		       %<TRAD '<TELL " Il raggio è interrotto da " A ,BEAM-BREAKER ", a terra."> '<TELL " The beam is broken by a " D ,BEAM-BREAKER
			     " lying on the ground.">>)>
		<CRLF>)
	       (<VERB? PUT MUNG>
	        <COND (<VERB? PUT>
		       <SET PRI ,PRSO>
		       <SET PRO ,PRSI>)
		      (T
		       <SET PRI ,PRSI>
		       <SET PRO ,PRSO>)>
	        <COND (<OR <NOT .PRI> <NOT <==? .PRO ,BEAM>>> <RFALSE>)
		      (<IN? .PRI ,WINNER>
		       <MOVE .PRI ,HERE>
		       <SETG BEAM-BREAKER .PRI>
		       %<TRAD '<TELL "Ora il raggio è interrotto da " A .PRI ", a terra." CR> '<TELL
"The beam is now interrupted by a " D .PRI " lying on the floor." CR>>)
		      (<IN? .PRI ,HERE>
		       %<TRAD '<TELL CTHE .PRI " già " <SP .PRI "interrompe" "interrompono"> " il raggio." CR> '<TELL
"The " D .PRI " already breaks the beam." CR>>)
		      (<==? .PRI ,HANDS>
		       <TELL
%<TRAD "Il raggio si interrompe per un attimo mentre lo attraversi." "The beam is broken briefly as it passes through."> CR>)
		      (T %<TRAD '<TELL "Non hai " THE .PRI " con te." CR> '<TELL
"You're not holding the " D .PRI "." CR>>)>)
	       (<AND <VERB? TAKE> <==? ,PRSO ,BEAM>>
	        <TELL
%<TRAD "Scommetto che hai anche una bottiglia di raggi di luna." "No doubt you have a bottle of moonbeams as well."> CR>)>>

<GLOBAL MIRROR-OPENED <>>

<ROUTINE MRSWITCH ()
	 <COND (<VERB? PUSH>
	        <COND (,MRSWPUSH-FLAG
		       <TELL %<TRAD "Clic." "Click."> CR>)
		      (T
		       <COND (<BEAM-STOPPED?>
			      <TELL %<TRAD "Clic. Clac!" "Click. Snap!"> CR>
			      <ENABLE <QUEUE I-MRINT 7>>
			      <SETG MRSWPUSH-FLAG T>
			      <SETG MIRROR-OPEN-FLAG T>
			      <SETG MIRROR-OPENED T>
			      <FCLEAR ,MRA ,TOUCHBIT>)
			     (T <TELL %<TRAD "Clic." "Click."> CR>)>)>)>>

<ROUTINE I-MRINT ()
	 <SETG MRSWPUSH-FLAG <>>
	 <SETG MIRROR-OPEN-FLAG <>>
	 <COND (<OR <==? <MIRROR-HERE? ,HERE> 1>
		    <==? ,HERE ,IN-MIRROR>>
		<TELL %<TRAD "Lo specchio si richiude silenziosamente." "The mirror quietly swings shut."> CR>)
	       (<==? ,HERE ,MR-ANTE>
		<TELL %<TRAD "Il pulsante scatta di nuovo in fuori." "The button pops back to its original position."> CR>)>>

<GLOBAL MDIR 270>

;"mirror points... 0 = north"

<GLOBAL POLEUP-FLAG 0>

;"pole raised?: 0 -- in hole or channel, 1 -- foor level, 2 -- in air"

<ROUTINE MAGIC-MIRROR ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei dentro una scatola rettangolare di legno dalla struttura piuttosto complicata. I quattro lati e il tetto sono chiusi, il pavimento è aperto.||Guardando il lato opposto all'entrata, a sinistra e a destra hai due pareti corte di legno intagliato e lucidato: il pannello di sinistra è di mogano, quello di destra di pino. La parete che hai di fronte è rossa nella metà sinistra e nera nella destra. Dal lato dell'entrata, la parete è bianca di fronte alla parte rossa e gialla di fronte a quella nera. Le pareti dipinte sono lunghe almeno il doppio di quelle non dipinte. Il soffitto è dipinto di azzurro.||Nel pavimento c'è un canale di pietra largo una quindicina di centimetri e profondo una trentina, orientato in direzione nord-sud. Esattamente al centro della stanza il canale si allarga in una cavità circolare di una sessantina di centimetri. Nella pietra, tutt'intorno, è incisa una rosa dei venti.||Da una parete corta all'altra, all'altezza della vita, corre una barra di legno, intagliata e forata con cura. La barra ha due fori: il primo al centro (e quindi al centro della stanza), il secondo all'estremità sinistra della stanza (guardando il lato opposto all'entrata). In ogni foro passa un palo di legno.||Il palo all'estremità sinistra della barra è corto: sporge di una trentina di centimetri sopra la barra e finisce con un'impugnatura. Il palo " "You are inside a rectangular box of wood whose structure is rather
complicated. Four sides and the roof are filled in, and the floor is
open.|
|
As you face the side opposite the entrance, two short sides of
carved and polished wood are to your left and right. The left panel
is mahogany, the right pine. The wall you face is red on its left
half and black on its right. On the entrance side, the wall is white
opposite the red part of the wall it faces, and yellow opposite the
black section. The painted walls are at least twice the length of
the unpainted ones. The ceiling is painted blue.|
|
In the floor is a stone channel about six inches wide and a foot
deep. The channel is oriented in a north-south direction. In the
exact center of the room the channel widens into a circular
depression perhaps two feet wide. Incised in the stone around this
area is a compass rose.|
|
Running from one short wall to the other at about waist height
is a wooden bar, carefully carved and drilled. This bar is pierced
in two places. The first hole is in the center of the bar (and thus
the center of the room). The second is at the left end of the room
(as you face opposite the entrance). Through each hole runs a wooden
pole.|
|
The pole at the left end of the bar is short, extending about a foot
above the bar, and ends in a hand grip. The pole ">>
	        <COND (<AND <==? ,MLOC ,MRB> <==? ,MDIR 270>>
		       <COND (<NOT <0? ,POLEUP-FLAG>>
			      <TELL
%<TRAD "è stato sollevato da un buco scavato nel pavimento di pietra. A quanto pare c'è abbastanza attrito da impedirgli di ricadere giù." "has been lifted out
of a hole carved in the stone floor. There is evidently enough
friction to keep the pole from dropping back down.">>)
			     (T
			      <TELL %<TRAD "è stato calato in un buco scavato nel pavimento di pietra." "has been dropped
into a hole carved in the stone floor.">>)>)
		      (<EQUAL? ,MDIR 0 180>
		       <COND (<NOT <0? ,POLEUP-FLAG>>
			      <TELL %<TRAD "si trova sopra il canale di pietra nel pavimento." "is positioned above
the stone channel in the floor.">>)
			     (T
			      <TELL %<TRAD "è stato calato nel canale di pietra scavato nel pavimento." "has been dropped
into the stone channel incised in the floor.">>)>)
		      (T
		       <TELL %<TRAD "poggia sul pavimento di pietra." "is resting on the
stone floor.">>)>
	       <TELL
%<TRAD "||Il palo lungo al centro della barra scende dal soffitto, passa per la barra e arriva alla zona circolare del canale di pietra. L'estremità inferiore ha una barra a T lunga un po' meno di sessanta centimetri, su cui è incisa una freccia. La freccia e la barra a T puntano a " "|
|
The long pole at the center of the bar extends from the ceiling
through the bar to the circular area in the stone channel. This
bottom end of the pole has a T-bar a bit less than two feet long
attached to it, and on the T-bar is carved an arrow. The arrow and
T-bar are pointing ">
		     <GET ,LONGDIRS </ ,MDIR 45>>
		     ".">
	       <COND (,WOOD-OPEN-FLAG
		      <TELL
%<TRAD "|Il pannello di pino è stato aperto verso l'esterno." "|
The pine panel has been opened outward.">>)>
	       <CRLF>)>>

<GLOBAL LONGDIRS <TABLE %<TRAD "nord" "north"> %<TRAD "nord-est" "northeast"> %<TRAD "est" "east"> %<TRAD "sud-est" "southeast">
			%<TRAD "sud" "south"> %<TRAD "sud-ovest" "southwest"> %<TRAD "ovest" "west"> %<TRAD "nord-ovest" "northwest">>>

;"MOVEMENT"

<ROUTINE MPANELS ("AUX" MD)
         <COND (<VERB? PUSH>
	        <COND (<NOT <0? ,POLEUP-FLAG>>
		       <COND (<==? ,MLOC ,MRG>
			      <COND (,GUARDIANS-SEEN
				     <JIGS-UP
%<TRAD "I Guardiani si destano e, all'unisono, ti annientano con le loro mazze di pietra. Soddisfatti, tornano ai loro posti." "The Guardians awake, and in perfect unison, utterly destroy you with
their stone bludgeons. Satisfied, they resume their posts.">>
				     <RTRUE>)
				    (T
				     <JIGS-UP
%<TRAD "Di colpo due immense mazze di pietra sfondano il tetto della struttura e ti schiacciano." "All at once, two immense stone bludgeons come through the top of the
structure, crushing you.">>
				     <RTRUE>)>)>
		       <COND (<EQUAL? ,PRSO ,RED-PANEL ,YELLOW-PANEL>
			      <SET MD <MOD <+ ,MDIR 45> 360>>
			      <TELL %<TRAD "La struttura ruota in senso orario." "The structure rotates clockwise."> CR>)
			     (T
			      <SET MD <MOD <+ ,MDIR 315> 360>>
			      <TELL
%<TRAD "La struttura ruota in senso antiorario." "The structure rotates counterclockwise."> CR>)>
		       <TELL %<TRAD "Ora la freccia sulla rosa dei venti indica " "The arrow on the compass rose now indicates ">
			     <GET ,LONGDIRS </ .MD 45>>
			     "." CR>
		       <COND (,WOOD-OPEN-FLAG
			      <SETG WOOD-OPEN-FLAG <>>
			      <TELL %<TRAD "La parete di pino si chiude silenziosamente." "The pine wall closes quietly."> CR>)>
		       <SETG MDIR .MD>
		       <RTRUE>)
		      (<0? <MOD ,MDIR 180>>
		       <TELL
 %<TRAD "Il palo corto impedisce alla struttura di ruotare." "The short pole prevents the structure from rotating."> CR>)
		      (T
		       <TELL
 %<TRAD "La struttura trema leggermente, ma non si muove." "The structure shakes slightly but doesn't move."> CR>)>)>>

<ROUTINE MENDS ("AUX" RM)
	 <COND (<VERB? CLOSE> <TELL %<TRAD "Con il pannello non puoi farlo." "You can't do that to the panel."> CR>)
	       (<OR <VERB? PUSH>
		    <AND <VERB? OPEN> <==? ,PRSO ,PINE-PANEL>>>
	        <COND (<NOT <0? <MOD ,MDIR 180>>>
		       <TELL
%<TRAD "La struttura oscilla leggermente avanti e indietro, ma non si muove." "The structure rocks back and forth slightly but doesn't move."> CR>)
		      (<==? ,PRSO ,MAHOGANY-PANEL>
		       <COND (<SET RM <MIRNS <L? ,MDIR 180>>>
			      <MIRMOVE <0? ,MDIR> .RM>)
			     (T
			      <TELL
%<TRAD "La struttura è arrivata in fondo al canale di pietra e non si muove più." "The structure has reached the end of the stone channel and won't
budge."> CR>)>)
		      (T
		       <TELL %<TRAD "La parete di pino si spalanca." "The pine wall swings open."> CR>
		       <COND (<OR <AND <==? ,MLOC ,MRD>
				       <==? ,MDIR 0>>
				  <AND <==? ,MLOC ,MRC>
				       <==? ,MDIR 180>>
				  <==? ,MLOC ,MRG>>
			      <COND (,GUARDIANS-SEEN
				     <TELL
%<TRAD "La porta di pino si apre proprio davanti agli occhi dei Guardiani." "The pine door opens into the field of view of the Guardians."> CR>)
				    (T
				     <TELL
%<TRAD "La porta di pino si apre proprio davanti agli occhi dei Guardiani di Zork, due statue di pietra identiche armate di mazze." "The pine door opens into the field of view of the Guardians of
Zork, represented by two identical stone statues carrying bludgeons."> CR>)>
			      <JIGS-UP
%<TRAD "I Guardiani si destano e, all'unisono, ti annientano con le loro mazze di pietra. Soddisfatti, tornano ai loro posti." "The Guardians awake, and in perfect unison, utterly destroy you with
their stone bludgeons. Satisfied, they resume their posts.">>
			      <RTRUE>)>
		       <SETG WOOD-OPEN-FLAG T>
		       <ENABLE <QUEUE I-PININ 5>>)>)>>

<ROUTINE I-PININ ()
	 <COND (,WOOD-OPEN-FLAG
		<SETG WOOD-OPEN-FLAG <>>
		<TELL %<TRAD "La parete di pino si chiude silenziosamente." "The pine wall closes quietly."> CR>)>>

<ROUTINE MIRMOVE (NORTH? RM "AUX" (PU? <>) (LOSE <>))
	 <COND (<NOT <0? ,POLEUP-FLAG>> <SET PU? T>)>
	 <TELL <COND (.PU? %<TRAD "La struttura ondeggia malferma verso " "The structure sways unsteadily ">)
		     (T %<TRAD "La struttura scivola verso " "The structure slides ">)>
	       <COND (.NORTH? %<TRAD "nord" "north">) (T %<TRAD "sud" "south">)>
	       %<TRAD " e si ferma sopra un'altra rosa dei venti." " and stops over another compass rose."> CR>
	 <SETG MLOC .RM>
	 <COND (<AND <==? .RM ,MRG> <==? ,HERE ,IN-MIRROR>>
	        <COND (.PU?
		       <SET LOSE T>)
		      (<OR <NOT ,MR1-FLAG> <NOT ,MR2-FLAG>>
		       <SET LOSE T>)
		      (<OR ,MIRROR-OPEN-FLAG ,WOOD-OPEN-FLAG>
		       <SET LOSE T>)>
	        <COND (.LOSE
		       <COND (,GUARDIANS-SEEN
			      <JIGS-UP
%<TRAD "All'improvviso i Guardiani si accorgono che qualcuno sta cercando di passare di nascosto nella struttura. Si destano e, all'unisono, riducono in poltiglia a mazzate il contenuto della scatola (cioè te). Poi tornano ai loro posti, soddisfatti." "Suddenly the Guardians realize someone is trying to sneak by them in
the structure. They awake and, in perfect unison, hammer the contents
of the box (in other words you) to pulp. They then resume their posts,
satisfied.">>)
			     (T
			      <JIGS-UP
%<TRAD "All'improvviso due mazze di pietra identiche sfondano il tetto e riducono in poltiglia il contenuto della scatola. Te compreso." "Suddenly, two identical stone bludgeons come through the roof and
hammer the contents of the box to pulp. That includes you.">>)>)>
		<RTRUE>)>
	 T>	

<ROUTINE SHORT-POLE-F ()
         <COND (<VERB? RAISE MOVE>
	        <COND (<==? ,POLEUP-FLAG 2>
		       <TELL %<TRAD "Il palo non si può alzare di più." "The pole cannot be raised further."> CR>)
		      (T
		       <SETG POLEUP-FLAG 2>
		       <TELL %<TRAD "Ora il palo è un po' sollevato dal pavimento." "The pole is now slightly above the floor."> CR>)>)
	       (<OR <AND <VERB? PUT> <==? ,PRSI ,CHANNEL>>
		    <VERB? PUSH LOWER>>
	        <COND (<0? ,POLEUP-FLAG>
		       <TELL %<TRAD "Il palo non si può abbassare di più." "The pole cannot be lowered further."> CR>)
		      (<0? <MOD ,MDIR 180>>
		       <TELL %<TRAD "Il palo viene calato nel canale." "The pole is lowered into the channel."> CR>
		       <SETG POLEUP-FLAG 0>
		       T)
		      (<AND <==? ,MDIR 270> <==? ,MLOC ,MRB>>
		       <SETG POLEUP-FLAG 0>
		       <TELL %<TRAD "Il palo viene calato nel buco nella pietra." "The pole is lowered into the stone hole."> CR>)
		      (<==? ,POLEUP-FLAG 1>
		       <TELL %<TRAD "Il palo poggia già sul pavimento." "The pole is already resting on the floor."> CR>)
		      (T
		       <SETG POLEUP-FLAG 1>
		       <TELL %<TRAD "Ora il palo poggia sul pavimento di pietra." "The pole now rests on the stone floor."> CR>)>)>>

\

<ROUTINE DUNGEON-MASTER-F ("OPTIONAL" (RARG <>)) 
	 <COND (<==? .RARG ,M-OBJDESC> <RFALSE>)
	       (<==? ,WINNER ,DUNGEON-MASTER>
		<COND (<VERB? FOLLOW>
		       <COND (<IN? ,DUNGEON-MASTER <LOC ,PLAYER>>
			      <ENABLE <QUEUE I-FOLIN -1>>
			      <TELL
%<TRAD "Il Signore del Sotterraneo risponde: \"Ti seguirò.\"" "The dungeon master answers, \"I will follow.\""> CR>)
			     (T
			      <TELL
%<TRAD "La voce del Signore del Sotterraneo risponde: \"Prima devi venire qui!\"" "The dungeon master's voice replies, \"You must come here first!\""> CR>)>)
		      (<VERB? STAY WAIT>
		       <QUEUE I-FOLIN 0>
		       <TELL
%<TRAD "Il Signore del Sotterraneo risponde: \"Resterò qui.\"" "The dungeon master answers, \"I will stay.\""> CR>)
		      (<VERB? WALK>
		       <COND (<AND <EQUAL? ,PRSO ,P?SOUTH ,P?ENTER>
				   <==? ,HERE ,NORTH-CORRIDOR>>
			      <TELL
%<TRAD "\"Non mi è permesso entrare nella cella.\"" "\"I am not permitted to enter the prison cell.\""> CR>)
			     (<AND <==? ,PRSO ,P?NORTH>
				   <==? ,HERE ,NORTH-CORRIDOR>>
			      <MOVE ,DUNGEON-MASTER ,PARAPET>
			      <SETG HERE ,PARAPET>
			      <TELL
%<TRAD "\"Molto bene. Sono al parapetto!\"" "\"Very well. I am at the parapet!\""> CR>
			      <QUEUE I-FOLIN 0>)
			     (<AND <EQUAL? ,PRSO ,P?NORTH ,P?ENTER>
				   <==? ,HERE ,SOUTH-CORRIDOR>>
			      <TELL
%<TRAD "\"Non mi è permesso entrare nella cella.\"" "\"I am not permitted to enter the prison cell.\""> CR>)
			     (T
			      <TELL
%<TRAD "\"Preferisco restare dove sono, grazie.\"" "\"I prefer to stay where I am, thank you.\""> CR>)>)
		      (<AND <VERB? WALK-TO> <==? ,PRSO ,PARAPET-OBJ>>
		       <MOVE ,DUNGEON-MASTER ,PARAPET>
		       <SETG HERE ,PARAPET>
		       <QUEUE I-FOLIN 0>
		       <TELL
%<TRAD "\"Molto bene!\"" "\"Very well!\""> CR>)
		      (<VERB? TAKE>
		       <TELL
%<TRAD "\"Temo che non mi servirebbe a niente.\"" "\"I will have no use for that, I am afraid.\""> CR>)
		      (<AND <VERB? OPEN>
			    <==? ,PRSO ,DUNGEON-DOOR>
			    ,IN-DUNGEON>
		       <TELL
%<TRAD "Il Signore del Sotterraneo sembra adirato. \"Non fuggire dalla tua impresa: sei quasi alla fine!\"" "The dungeon master appears angered. \"Do not run from your quest: you are
nearing the end!\""> CR>)
		      (<VERB? PUSH TURN SPIN FOLLOW STAY OPEN CLOSE WAIT
			      ATTACK WALK-TO>
		       <COND (<VERB? STAY FOLLOW WAIT> T)
			     (T <TELL %<TRAD "\"Se così desideri\" risponde." "\"If you wish,\" he replies."> CR>)>
		       <RFALSE>)
		      (T <TELL
%<TRAD "\"Non essere sciocco! Pensa alla fine della tua impresa!\"" "\"Do not be foolish! Consider the end of your quest!\""> CR>)>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Indossa semplicemente un cappuccio e un mantello, porta un amuleto e un anello, tiene sotto il braccio un vecchio libro e si appoggia a un bastone di legno. Dalla cintura gli pende una sola chiave, come quella di una cella." "He is dressed simply in a hood and cloak, wearing an amulet and ring,
carrying an old book under one arm, and leaning on a wooden staff. A single
key, as if to a prison cell, hangs from his belt."> CR>)
	       (<VERB? ATTACK MUNG>
		<REALLY-DEAD
%<TRAD "Il Signore del Sotterraneo è colto di sorpresa. Schiva il colpo e, con un'espressione delusa sul volto, traccia con il bastone un disegno complicato nell'aria. Ti sbricioli in polvere." "The dungeon master is taken by surprise. He dodges your blow, and
with a disappointed expression on his face, traces a complicated
pattern in the air with his staff. You crumble into dust.">>)
	       (<VERB? TAKE>
		<TELL
%<TRAD "\"Sono disposto ad accompagnarti, ma non a viaggiare nella tua tasca!\"" "\"I'm willing to accompany you, but not ride in your pocket!\""> CR>)
	       (<AND <VERB? GIVE> <==? ,PRSI ,DUNGEON-MASTER>>
		<TELL
%<TRAD "\"Non ho bisogno di quelle cose.\"" "\"I have no need for those things.\""> CR>)>>

<ROUTINE MASTER-F () 
	 <COND (<EQUAL? ,HERE ,PRISON-CELL ,GOOD-CELL>
		<COND (<HELLO? ,MASTER>
		       <TELL %<TRAD "Non può sentirti." "He can't hear you."> CR>)
		      (T <TELL %<TRAD "Qui non c'è." "He is not here."> CR>)>)
	       (<VERB? TELL>
		<COND (,IN-DUNGEON
		       <SETG PRSO ,DUNGEON-MASTER>
		       <RFALSE>)
		      (ELSE
		       <SETG P-CONT <>>
		       <SETG QUOTE-FLAG <>>
		       <TELL %<TRAD "Il Signore del Sotterraneo non è qui." "The dungeon master isn't here."> CR>)>)
	       (<AND <VERB? GIVE SGIVE> <IN? ,DUNGEON-MASTER ,HERE>>
		<TELL
%<TRAD "Rifiuta cortesemente la tua offerta." "He politely refuses your offer."> CR>)
	       (<AND <VERB? EXAMINE>
		     <EQUAL? ,HERE ,CELL ,NORTH-CORRIDOR>
		     <IN? ,DUNGEON-MASTER ,PARAPET>>
		<TELL %<TRAD "Il Signore del Sotterraneo è in piedi sul parapetto." "The dungeon master is standing on the parapet."> CR>)
	       (T <TELL %<TRAD "Il Signore del Sotterraneo non è qui." "The dungeon master isn't here."> CR>)>>

<GLOBAL DM-SEEN <>>

<ROUTINE BEHIND-DOOR-F ("OPTIONAL" (RARG <>))
         <COND (<AND <==? .RARG ,M-ENTER> <NOT ,DM-SEEN>>
		<ENABLE <QUEUE I-FOLIN -1>>
		<SETG DM-SEEN T>)
	       (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in uno stretto corridoio nord-sud. All'estremità sud c'è una porta e a quella nord un corridoio est-ovest. La porta è " "You are in a narrow north-south corridor. At the south end is a door
and at the north end is an east-west corridor. The door is ">>
		<DPR ,DUNGEON-DOOR>)>>

<ROUTINE FRONT-DOOR-F ("OPTIONAL" (RARG <>))
    	 <COND (<==? .RARG ,M-ENTER>
		<QUEUE I-FOLIN 0>)
	       (<==? .RARG ,M-LOOK>
		<LOOK-TO <> ,MRD>
		<TELL
%<TRAD "La porta di legno ha uno spioncino con le sbarre più o meno all'altezza della testa. La porta è " "The wooden door has a barred panel in it at about head height. The
door itself is ">>
	        <DPR ,DUNGEON-DOOR>)>>

<ROUTINE LOOK-LIKE-DM? ()
	 <AND <IN? ,CLOAK ,WINNER>
	      <IN? ,HOOD ,WINNER>
	      <IN? ,AMULET ,WINNER>
	      <IN? ,STAFF ,WINNER>
	      <IN? ,RING ,WINNER>
	      <IN? ,LORE-BOOK ,WINNER>
	      <IN? ,KEY ,WINNER>>>

<ROUTINE DUNGEON-PANEL-F ()
	 <COND (<VERB? OPEN>
		<TELL %<TRAD "Lo spioncino non si può aprire: fa parte della porta." "You can't open the panel. It's set into the door."> CR>)
	       (<VERB? LOOK-INSIDE>
		<TELL %<TRAD "Non c'è molto da vedere." "There's not much to be seen."> CR>)>>

<ROUTINE DUNGEON-DOOR-F ()
    	 <COND (<VERB? OPEN CLOSE>
		<TELL %<TRAD "La porta non si muove." "The door won't budge."> CR>)
	       (<AND <VERB? KNOCK> <EQUAL? ,HERE ,FRONT-DOOR>>
		<TELL
%<TRAD "I colpi rimbombano nel corridoio. Per un po' sembra che non risponderà nessuno. Poi senti qualcuno che toglie il chiavistello allo spioncino. Attraverso le sbarre della grande porta compare il volto rugoso di un vecchio." "The knock reverberates along the hall. For a time it seems there
will be no answer. Then you hear someone unlatching the small
panel. Through the bars of the great door, the wrinkled
face of an old man appears.">>
		<COND (,INVIS
		       <TELL %<TRAD " Per un attimo sembra non accorgersi di te, poi si riprende." " He seems not to notice you
for a brief moment, then recovers.">>)>
		<COND (<LOOK-LIKE-DM?>
		       <TELL %<TRAD " Il vecchio si apre in un largo sorriso e spalanca la porta massiccia senza un rumore. Ti fa un cenno, e ti senti attirare verso di lui.|\"Io sono il Signore del Sotterraneo!\" tuona. \"Ti ho osservato attentamente durante il tuo viaggio nel Grande Impero Sotterraneo. Sì!\" dice, come ricordando un tempo quasi dimenticato, \"ci siamo già incontrati, anche se forse non ho lo stesso aspetto di allora.\" Guardi da vicino quel viso segnato da rughe profonde e ci vedi i volti del vecchio accanto alla porta segreta, del tuo \"amico\" sulla scogliera e della figura incappucciata. \"Hai mostrato gentilezza verso il vecchio e compassione verso l'incappucciato. Hai dato prova di pazienza nel puzzle e di fiducia alla scogliera. Hai dimostrato forza, ingegno e valore. Ma un'ultima prova ti attende. Ora comandami come vuoi, e porta a termine la tua impresa!\"|" " He starts to smile broadly and opens the
massive door without a sound. The old man motions and you feel yourself
drawn toward him.|
\"I am the Master of the Dungeon!\" he booms. \"I have been watching
you closely during your journey through the Great Underground Empire.
Yes!,\" he says, as if recalling some almost forgotten time, \"we have
met before, although I may not appear as I did then.\" You look
closely into his deeply lined face and see the faces of the old man by the
secret door, your \"friend\" at the cliff, and the hooded figure. \"You have
shown kindness to the old man, and compassion toward the hooded one. You
displayed patience in the puzzle and trust at the cliff. You have
demonstrated strength, ingenuity, and valor. However, one final test awaits
you. Now! Command me as you will, and complete your quest!\"|"> CR>
		       <GOTO ,BEHIND-DOOR>
		       <SETG IN-DUNGEON T>)
		      (T
		       <TELL %<TRAD " Ti squadra con uno sguardo penetrante, poi parla con voce grave. \"Ti aspetto da tanto tempo, " " He looks you over with a piercing gaze
and then speaks gravely. \"I have been waiting a long time for you, ">>
		       <TELL <GET ,DM-REASONS <DMISH>>>
		       <TELL %<TRAD " Io resterò qui. Quando ti sentirai pronto, vai alla porta segreta e 'DICI \"FROTZ OZMOO\"'! Vai, ora!\" Agita un dito in segno di avvertimento. \"Non dimenticare le virgolette doppie!\" Un attimo dopo ti ritrovi nella Stanza del pulsante." "
I will remain here. When you feel you are ready, go to the
secret door and 'SAY \"FROTZ OZMOO\"'! Go, now!\" He wags his finger
in warning. \"Do not forget the double
quotes!\" A moment later, you find yourself in the Button Room."> CR>
		       <GOTO ,MR-ANTE <>>
		       <RTRUE>)>)>>

<GLOBAL IN-DUNGEON <>>

<GLOBAL DM-REASONS <TABLE
%<TRAD "ma temo di aver aspettato invano." "but I fear my waiting may be in vain.">
%<TRAD "ma hai ancora molta strada da fare prima di essere pronto." "but you have far to go before you are ready.">
%<TRAD "e sembra che tu abbia fatto qualche piccolo progresso." "and you seem to have made slight some progress.">
%<TRAD "e il tuo viaggio è a metà. Fatti animo!" "and your journey is half complete. Be of good cheer!">
%<TRAD "e ti avvicini alla fine della tua lunga impresa!" "and you are nearing the end of your long quest!">
%<TRAD "e non ci vorrà molto prima che tu sia pronto!" "and it will not be long before you are ready!">
%<TRAD "e sei quasi pronto per l'ultima prova!" "and you are nearly ready for the last test!">>>

<ROUTINE DMISH ("AUX" (CNT 0))
	 <COND (<IN? ,AMULET ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,LORE-BOOK ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,HOOD ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,CLOAK ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,RING ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,KEY ,WINNER> <SET CNT <+ .CNT 1>>)>
	 <COND (<IN? ,STAFF ,WINNER> <SET CNT <+ .CNT 1>>)>
	 .CNT>
	
<GLOBAL FOLFLAG T>	;"Following?"

<ROUTINE I-FOLIN ()
	 <COND (<IN? ,DUNGEON-MASTER ,HERE> <RFALSE>)
	       (<AND <EQUAL? ,HERE ,PRISON-CELL ,CELL> ,FOLFLAG>
		<TELL
%<TRAD "Ti accorgi che il Signore del Sotterraneo non ti segue." "You notice that the dungeon master doesn't follow you."> CR>
		<SETG FOLFLAG <>>
		<RTRUE>)
	       (<EQUAL? <LOC ,PLAYER> ,PRISON-CELL ,CELL> <RFALSE>)
	       (<NOT ,FOLFLAG>
		<SETG FOLFLAG T>
		<TELL %<TRAD "Il Signore del Sotterraneo ti raggiunge di nuovo." "The dungeon master rejoins you."> CR>
		<MOVE ,DUNGEON-MASTER ,HERE>
		<RTRUE>)
	       (T
		<TELL %<TRAD "Il Signore del Sotterraneo ti segue." "The dungeon master follows you."> CR>
		<MOVE ,DUNGEON-MASTER ,HERE>
		<RTRUE>)>>

\

;"SUBTITLE
 'The end had come, and this was it; he dropped her in the Flaming Pit.'"

<GLOBAL LCELL 1> ;"cell in slot"

<GLOBAL PNUMB 1> ;"cell pointed at"

<GLOBAL CELLOBJS <ITABLE NONE <* 8 2 8>>>

<ROUTINE MOVE-CELL-OBJECTS ("AUX" TOP CNT F X)
	 <SET TOP <* 8 <- ,LCELL 1>>>
	 <SET CNT <+ .TOP 1>>
	 <SET F <FIRST? ,CELL>>
	 <COND (.F
		<REPEAT ()
			<SET X <NEXT? .F>>
			<COND (<NOT .F> <RETURN>)
			      (T
			       <PUT ,CELLOBJS .CNT .F>
			       <REMOVE .F>
			       <SET CNT <+ .CNT 1>>)>
			<COND (<NOT .X> <RETURN>)
			      (T <SET F .X>)>>)>
	 <PUT ,CELLOBJS .TOP <- <- .CNT .TOP> 1>>
	 <SET TOP <* 8 <- ,PNUMB 1>>>
	 <SET CNT <GET ,CELLOBJS .TOP>>
	 <REPEAT ()
		 <COND (<0? .CNT> <RETURN>)
		       (T
			<SET TOP <+ .TOP 1>>
			<MOVE <GET ,CELLOBJS .TOP> ,CELL>
			<SET CNT <- .CNT 1>>)>>>

<ROUTINE CELL-MOVE ("AUX" F X)
	 <FCLEAR ,CELL-DOOR ,OPENBIT>
	 <FCLEAR ,BRONZE-DOOR ,OPENBIT>
	 <COND (<NOT <==? ,PNUMB ,LCELL>>
	        <COND (<==? ,PNUMB 4> <FCLEAR ,BRONZE-DOOR ,INVISIBLE>)
		      (ELSE <FSET ,BRONZE-DOOR ,INVISIBLE>)>
	        <COND (<IN? ,PLAYER ,CELL>
		       <SETG WINNER ,PLAYER>
		       <FCLEAR ,GOOD-CELL ,TOUCHBIT>
		       <FCLEAR ,PRISON-CELL ,TOUCHBIT>
		       <GOTO <COND (<==? ,LCELL 4>
				    <FCLEAR ,BRONZE-DOOR ,INVISIBLE>
				    ,GOOD-CELL)
				   (ELSE ,PRISON-CELL)>>
		       <SET F <FIRST? ,CELL>>
		       <COND (.F
			      <REPEAT ()
				      <SET X <NEXT? .F>>
				      <COND (<NOT .F> <RETURN>)
					    (T <MOVE .F ,HERE>)>
				      <COND (<NOT .X> <RETURN>)
					    (T <SET F .X>)>>)>)
		      (T <MOVE-CELL-OBJECTS>)>
	        <SETG LCELL ,PNUMB>)>>

<ROUTINE PARAPET-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei dietro un muretto di pietra che orla un parapetto affacciato su una voragine infuocata. È difficile vedere attraverso il fumo e le fiamme che la riempiono, ma sembra senza fondo. La voragine è circolare, ha un diametro di una sessantina di metri ed è di pietra grezza. Le fiamme sprigionano un gran calore, e stare qui è piuttosto spiacevole.|C'è un oggetto che somiglia a una meridiana, con una freccia che gira intorno a un grosso pulsante. Sul quadrante ci sono i numeri da 1 a 8. La freccia indica il numero " "You are standing behind a stone retaining wall which rims a parapet
overlooking a fiery pit. It is difficult to see through the
smoke and flame which fills the pit, but it seems to be bottomless.
The pit itself is circular, about two hundred feet in diameter,
and is fashioned of roughly hewn stone. The flames generate considerable
heat, so it is rather uncomfortable standing here.|
There is an object here which looks like a sundial. On it are an
indicator arrow surrounding a large button. On the face of
the dial are numbers 1 through 8. The indicator points to the number ">
N ,PNUMB "." CR>
		<TELL
%<TRAD "A sud, al di là di uno stretto corridoio, c'è una cella." "To the south, across a narrow corridor, is a prison cell."> CR>)>>

<ROUTINE DIAL ("AUX" N)
	 <COND (<VERB? EXAMINE>
		<TELL %<TRAD "La freccia indica il numero " "The dial points to "> N ,PNUMB "." CR>)
	       (<VERB? TURN>
	        <COND (<==? ,PRSI ,INTNUM>
		       <COND (<OR <0? ,P-NUMBER>
				  <G? ,P-NUMBER 8>>
			      <TELL %<TRAD "Quel numero sul quadrante non c'è." "There is no such setting."> CR>
			      <RTRUE>)>
		       <SETG PNUMB ,P-NUMBER>
		       <COND (<==? ,WINNER ,PLAYER>
			      <TELL
%<TRAD "Ora la freccia indica il numero " "The dial now points to "> N ,PNUMB "." CR>)>
		       <RTRUE>)
		      (<NOT ,PRSI>
		       <TELL %<TRAD "Devi dire su quale numero metterla." "You must specify what to set the dial to."> CR>)
		      (T <TELL %<TRAD "Sul quadrante ci sono solo numeri." "The dial face only contains numbers."> CR>)>)
	       (<VERB? SPIN>
	        <SETG PNUMB <RANDOM 8>>
	        <COND (<==? ,WINNER ,PLAYER>
		       <TELL
%<TRAD "La freccia gira e si ferma sul numero " "The dial spins and comes to a stop pointing at "> N ,PNUMB ".">)>
		<RTRUE>)>>

<ROUTINE DIALBUTTON ("AUX" C)
	 <SET C <FSET? ,CELL-DOOR ,OPENBIT>>
	 <FCLEAR ,CELL ,TOUCHBIT>
	 <COND (<VERB? PUSH>
	        <COND (<==? ,WINNER ,PLAYER>
		       <TELL
%<TRAD "Il pulsante si abbassa con un lieve scatto e torna su." "The button depresses with a slight click, and pops back."> CR>)>
		<CELL-MOVE>
		<COND (.C <TELL
%<TRAD "Ti accorgi che ora la porta della cella è chiusa." "You notice that the cell door is now closed."> CR>)>
		<RTRUE>)>>

<ROUTINE CELL-ROOM (RARG)
         <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei in una cella senza nulla di particolare. " "You are in a featureless prison cell. You can see ">>
		<COND (<FSET? ,CELL-DOOR ,OPENBIT>
		       <TELL %<TRAD "Fuori dalla porta vedi un corridoio est-ovest, e più in là il parapetto e una grande voragine infuocata." "an east-west
corridor outside the cell door. Your view also takes in the parapet and
a large, fiery pit."> CR>)
		      (T
		       <TELL %<TRAD "Dalla finestrella della porta chiusa vedi il parapetto e, più dietro, il fumo e le fiamme che salgono da una voragine infuocata." "through the small window
in the closed door the parapet, and, behind that,
smoke and flames rising from a fiery pit."> CR>)>
		<COND (<IN? ,DUNGEON-MASTER ,PARAPET>
		       <TELL
%<TRAD "Il Signore del Sotterraneo è al parapetto, appoggiato al suo bastone. Il suo sguardo acuto è fisso su di te e sembra teso, come se aspettasse che succeda qualcosa." "The dungeon master is at the parapet, leaning on his
staff. His keen gaze is fixed on you and he looks tense,
as if waiting for something to happen."> CR>)> 
	        <COND (<==? ,LCELL 4>
		       <TELL
%<TRAD "Dietro di te, a sud, c'è una porta di bronzo, che è " "Behind you, to the south, is a bronze door which is ">>
		       <DPR ,BRONZE-DOOR>)>
		<RTRUE>)>>
		
<ROUTINE NCELL-ROOM (RARG)
         <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei in una cella spoglia. La porta di legno è ben chiusa, e dalla finestrella si vedono solo fiamme e fumo. Sulla parete sud c'è una porta di bronzo, che sembra " "You are in a bare prison cell. Its wooden door is securely fastened,
and you can see only flames and smoke through its small window. On the
south wall is a bronze door which seems to be ">>
	        <DPR ,BRONZE-DOOR>)>>

<ROUTINE DPR (OBJ)
	 <COND (<FSET? .OBJ ,OPENBIT> <TELL %<TRAD "aperta." "open."> CR>)
	       (T <TELL %<TRAD "chiusa." "closed."> CR>)>>

<ROUTINE NORTH-CORRIDOR-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Questo è un ampio corridoio est-ovest che al centro si apre a nord su un parapetto. Guardando verso il parapetto vedi fiamme e fumo. Il corridoio piega a sud a entrambe le estremità, e al centro della parete sud c'è una pesante porta di legno con una finestrella a sbarre. La porta è " "This is a wide east-west corridor which opens onto a northern
parapet at its center. You can see flames and smoke as you peer
towards the parapet. The corridor turns south at either end, and in
the center of the south wall is a heavy wooden door with a small
barred window. The door is ">>
		<DPR ,CELL-DOOR>)>>

<ROUTINE SOUTH-CORRIDOR-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
	        <TELL
%<TRAD "Sei in un corridoio est-ovest che piega a nord alle estremità est e ovest. Le pareti sono del marmo più pregiato. Al centro del corridoio, un altro passaggio porta a sud." "You are in an east-west corridor which turns north at its eastern
and western ends. The walls are made of the finest marble. Another
hall leads south at the center of the corridor."> CR>
	       <COND (<==? ,LCELL 4>
		      <TELL
%<TRAD "Al centro della parete nord c'è una porta di bronzo, che è " "In the center of the north wall is a bronze door which is ">>
		      <DPR ,BRONZE-DOOR>)>
	       <RTRUE>)>>

<GLOBAL BRONZE-DOOR-LOCKED T>

<ROUTINE BRONZE-DOOR-F ()
	 <COND (<AND <VERB? OPEN>
		     <NOT <FSET? ,BRONZE-DOOR ,OPENBIT>>
		     <==? ,HERE ,GOOD-CELL>
		     <NOT ,BRONZE-DOOR-LOCKED>>
		<TELL
%<TRAD "Dall'altra parte della porta di bronzo c'è uno stretto passaggio, che si apre su un locale più grande." "On the other side of the bronze door is a narrow passage which opens out
into a larger area."> CR>
		<FSET ,BRONZE-DOOR ,OPENBIT>)
	       (<AND <VERB? OPEN> ,BRONZE-DOOR-LOCKED>
		<TELL
%<TRAD "La porta di bronzo è chiusa a chiave." "The bronze door is locked."> CR>)>>

<ROUTINE LOCKED-DOOR-F ()
	 <COND (<VERB? OPEN UNLOCK>
	        <TELL %<TRAD "La porta è ben chiusa." "The door is securely fastened."> CR>)>>

\

"========== The Ultimate Winnage =========="

<ROUTINE NIRVANA-F (RARG)
	 <COND (<==? .RARG ,M-END>
	        <TELL
%<TRAD "Mentre esamini le tue nuove ricchezze, il Signore del Sotterraneo si materializza accanto a te e dice: \"Ora che hai risolto tutti i misteri del Sotterraneo, è tempo che tu prenda il posto che ti sei meritato nell'ordine delle cose. A lungo ho atteso qualcuno capace di liberarmi dal mio fardello!\" Ti tocca leggermente la testa con il bastone, mormorando qualche incantesimo ben scelto, e senti che stai cambiando: diventi più vecchio e più curvo. Per un attimo ci sono due maghi identici in mezzo al tesoro, poi il tuo doppio si dissolve in una nebbia e scompare, con un ghigno sardonico sul volto.||Per un attimo provi sollievo, sicuro di aver finalmente portato a termine la tua impresa in ZORK. Cominci a sentire ai tuoi ordini un potere e un sapere immensi, e brami un'occasione per usarli.||" "As you examine your new-found riches, the Dungeon Master
materializes beside you, and says, \"Now that you have solved all the
mysteries of the Dungeon, it is time for you to assume your rightly earned
place in the scheme of things. Long have I waited for one capable of
releasing me from my burden!\" He taps you lightly on the head with his
staff, mumbling a few well-chosen spells, and you feel yourself changing,
growing older and more stooped. For a moment there are two identical mages
standing among the treasure, then your counterpart dissolves into a
mist and disappears, a sardonic grin on his face.|
|
For a moment you are relieved, safe in the knowledge that you have
at last completed your quest in ZORK. You begin to feel the vast powers
and lore at your command and thirst for an opportunity to use them.|
|
">>
	       <FINISH>)>>

<ROUTINE BRONZE-DOOR-EXIT ()
	 <COND (<FSET? ,BRONZE-DOOR ,INVISIBLE>
		<TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>
		<RFALSE>)
	       (<FSET? ,BRONZE-DOOR ,OPENBIT>
		,CELL)
	       (T
		<TELL %<TRAD "La porta di bronzo è chiusa." "The bronze door is closed."> CR>
		<RFALSE>)>>

;<ROUTINE MASTER-F ()
	 <PERFORM ,PRSA ,DUNGEON-MASTER>
	 <RTRUE>>

<GLOBAL OLD-MAN-GONE <>>
<GLOBAL OLD-MAN-FED <>>

<GLOBAL SECRET-DOOR-DESC
%<TRAD "Oltre la porta segreta, scale buie e minacciose scendono verso un passaggio illuminato dalla luce tremolante delle torce." "Beyond the secret door are dark, forbidding stairs leading down to
a passage below. Flickering torchlight illuminates the passage.">>

<ROUTINE SECRET-DOOR-F ()
	 <COND (<AND <VERB? OPEN> <NOT <FSET? ,SECRET-DOOR ,OPENBIT>>>
		<TELL %<TRAD "La massiccia porta di pietra si apre senza rumore. " "The massive stone door opens noiselessly. ">
		      ,SECRET-DOOR-DESC CR>
		<FSET ,SECRET-DOOR ,OPENBIT>)>>

<ROUTINE MSTAIRS-F (RARG)
	 <COND (<AND <==? .RARG ,M-ENTER>
		     <PROB 30>
		     <NOT ,OLD-MAN-FED>
		     <NOT ,OLD-MAN-GONE>>
		<MOVE ,OLD-MAN ,HERE>)
	       (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in una stanza da cui partono passaggi verso sud-ovest e sud-est. La parete nord è riccamente scolpita e coperta di strane rune e di scritte in una lingua sconosciuta." "You are in a room with passages heading southwest and southeast. The
north wall is ornately carved, filled with strange runes and writing in
an unfamiliar language."> CR>
		<COND (<FSET? ,SECRET-DOOR ,OPENBIT>
		       <TELL ,SECRET-DOOR-DESC CR>)
		      (<NOT <FSET? ,SECRET-DOOR ,INVISIBLE>>
		       <TELL
%<TRAD "Fra le rune si distingue appena la sagoma di una porta." "The outline of a door is barely visible among the runes."> CR>)>)>>

<ROUTINE HELLO? (WHO)
	 <COND (<OR <==? ,WINNER .WHO>
		    <VERB? TELL ANSWER REPLY SAY HELLO INCANT>>
		<COND (<VERB? TELL ANSWER SAY INCANT REPLY>
		       <SETG P-CONT <>>
		       <SETG QUOTE-FLAG <>>)>
		<RTRUE>)>>

<ROUTINE OLD-MAN-F ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-OBJDESC>
		<COND (,OLD-MAN-AWAKE
		       <TELL
%<TRAD "Rannicchiato nell'angolo c'è un vecchio che ti guarda con diffidenza. Sembra debole e stanco." "There is an old man huddled in the corner, eyeing you cautiously.
He looks weak and tired."> CR>)
		      (T
		       <TELL
%<TRAD "Rannicchiato nell'angolo dorme un vecchio tutto raggrinzito. Russa forte e sembra molto debole e fragile." "An old and wizened man is huddled, asleep, in the corner. He is snoring
loudly, and looks quite weak and frail."> CR>)>)
	       (<AND <VERB? GIVE> <==? ,PRSI ,OLD-MAN>>
		<COND (,OLD-MAN-AWAKE
		       <COND (<==? ,PRSO ,WAYBREAD>
			      <REMOVE ,WAYBREAD>
			      <TELL
%<TRAD "Alza lo sguardo e prende il pan di via. Lo mangia lentamente e, quando ha finito, si ferma un momento. Poi comincia a parlare: \"Forse quello che cerchi è di là!\" Indica la parete scolpita a nord, dove ora noti la sagoma appena visibile di una porta segreta. Quando ti volti, il vecchio non c'è più!" "He looks up at you and takes the waybread. Slowly, he eats the
bread and pauses when he is finished. He starts to speak: \"Perhaps what you
seek is through there!\" He points at the carved wall to the north, where you
now notice the bare outline of a secret door. When you turn back, the old
man is gone!"> CR>
			      <FCLEAR ,SECRET-DOOR ,INVISIBLE>
			      <SETG OLD-MAN-GONE T>
			      <REMOVE ,OLD-MAN>)
			     (<IN? ,WAYBREAD ,WINNER>
			      <TELL
%<TRAD "Rifiuta la tua offerta, ma con il braccio indica il pan di via che hai in mano." "He refuses your offer but motions with his arm to the waybread in your
hand."> CR>)
			     (T
			      %<TRAD '<TELL "Il vecchio rifiuta " THE ,PRSO " con un gesto della mano." CR> '<TELL
"The old man refuses the " D ,PRSO " with a wave of his hand." CR>>)>)
		      (T <TELL %<TRAD "Sta dormendo!" "He is asleep!"> CR>)>)
	       (<VERB? EXAMINE>
		<COND (,OLD-MAN-AWAKE
		       <TELL
%<TRAD "Il vecchio è appena sveglio e sembra appisolarsi ogni pochi istanti. Ha occhi luminosi, che sembrano guardarti attraverso." "The old man is barely awake and appears to nod off every few moments.
He has bright eyes, which appear to see right through your body."> CR>)
		      (T
		       <TELL
%<TRAD "L'uomo è vecchissimo e tutto raggrinzito. Ha una barba lunga e ispida e russa piuttosto forte." "The man is very, very old and wizened. He has a long, stringy
beard and is snoring quite loudly."> CR>)>)
	       (<VERB? LISTEN>
		<COND (,OLD-MAN-AWAKE <TELL %<TRAD "Non sta parlando." "He isn't talking."> CR>)
		      (T
		       <TELL
%<TRAD "Russa come una segheria." "He is snoring like a buzz saw."> CR>)>)
	       (<HELLO? ,OLD-MAN>
		<COND (,OLD-MAN-AWAKE
		       <TELL
%<TRAD "Ti fa un cenno con la testa, ma non sembra aver capito." "He nods at you without seeming to have understood."> CR>)
		      (T
		       <TELL
%<TRAD "Dorme profondamente e non risponde." "He is sleeping soundly and does not respond."> CR>)>)
	       (<VERB? SHAKE ALARM>
		<TELL
%<TRAD "Il vecchio si ridesta. Ti scruta con occhi che sembrano molto più giovani e forti del suo corpo fragile, e resta in attesa, come se dovesse succedere qualcosa." "The old man is roused to consciousness. He peers at you through eyes which
appear much younger and stronger than his frail body and waits, as if expecting
something to happen."> CR>
		<SETG OLD-MAN-AWAKE T>
		<ENABLE <QUEUE I-OLD-MAN-SLEEPS 3>>)
	       (<VERB? ATTACK MUNG>
		<TELL
%<TRAD "L'attacco non sembra aver fatto alcun male al vecchio! Lo guardi sbigottito mentre si alza in piedi e sembra torreggiare su di te. Ti guarda dall'alto, prima minaccioso, poi triste e stanco. \"Non ancora\" si lamenta, e svanisce in una nuvola di fumo." "The attack seems to have left the old man unharmed! You watch in awe as he
rises to his feet and seems to tower above you. He peers down menacingly,
then sadly and wearily. \"Not yet,\" he mourns, and vanishes in a puff of
smoke."> CR>
		<SETG OLD-MAN-GONE T>
		<REMOVE ,OLD-MAN>)>>

<GLOBAL OLD-MAN-AWAKE <>>

<ROUTINE I-OLD-MAN-SLEEPS ()
	 <SETG OLD-MAN-AWAKE <>>
	 <COND (<IN? ,OLD-MAN ,HERE>
		<TELL %<TRAD "Ti accorgi che il vecchio si è addormentato." "You notice that the old man has fallen asleep."> CR>)>>

<ROUTINE RUNES-F ()
	 <COND (<VERB? EXAMINE READ>
		<TELL
%<TRAD "Le rune sono in una lingua antica. Alcune figure in mezzo alle rune rappresentano fiamme, statue di pietra e un vecchio." "The runes are in an ancient language. Some pictures among the runes depict
flames, stone statues, and an old man."> CR>)>>

<ROUTINE T-BAR-F ()
	 <COND (<VERB? TURN>
		<TELL
%<TRAD "Non hai abbastanza leva per girare la barra a T. Però potresti riuscire a girare tutta la struttura." "You don't have enough leverage to turn the T-bar. You might be able
to turn the whole structure, however."> CR>)>>

<ROUTINE FLAMING-PIT-F ()
	 <COND (<VERB? EXAMINE>
		<TELL
%<TRAD "La voragine infuocata è un abisso apparentemente senza fondo, pieno di fumo e di fiamme." "The flaming pit is a seemingly bottomless abyss filled with smoke and
flame."> CR>)
	       (<AND <VERB? PUT> <==? ,PRSI ,FLAMING-PIT>>
		<COND (<EQUAL? ,HERE ,PARAPET ,NORTH-CORRIDOR>
		       <COND (<==? ,PRSO ,ME>
			      <TELL
%<TRAD "Sarebbe un peccato finire i tuoi giorni proprio ora che sei quasi alla fine della tua impresa!" "It would be a pity to end your life so near the end of your quest!"> CR>)
			     (T
			      %<TRAD '<TELL "Getti " THE ,PRSO " nella voragine, dove " <SP ,PRSO "si perde" "si perdono"> " per sempre." CR> '<TELL
"You cast the " D ,PRSO " into the pit, where it is lost forever." CR>>
			      <REMOVE ,PRSO>)>)
		      (T <TELL %<TRAD "Non sei abbastanza vicino." "You're not close enough."> CR>)>)>>

<ROUTINE PARAPET-OBJ-F ()
	 <COND (<VERB? EXAMINE>
		<COND (<EQUAL? ,HERE ,CELL ,NORTH-CORRIDOR>
		       <TELL
%<TRAD "Da qui vedi il parapetto e la meridiana." "You can see the parapet and sundial from here.">>
		       <COND (<IN? ,DUNGEON-MASTER ,PARAPET>
			      <TELL %<TRAD " C'è anche il Signore del Sotterraneo, appoggiato al suo bastone." " The dungeon master is there
also, leaning on his staff.">>)>
		       <CRLF>)
		      (T <V-LOOK>)>)>>

<ROUTINE ROSE-F ()
	  <COND (<VERB? TURN MOVE>
		 <TELL
%<TRAD "La rosa dei venti è di pietra ed è incastonata nel terreno. Non potresti mai girarla o spostarla." "The compass rose is made of stone and is imbedded in the ground.
You could not possibly turn it or move it."> CR>)>>

<ROUTINE CELL-DOOR-F ()
	 <COND (<AND <VERB? PUT> <==? ,PRSI ,CELL-DOOR>>
		<TELL %<TRAD "Prima dovrai entrare nella cella." "You will have to enter the cell first."> CR>)
	       (<VERB? THROUGH>
		<COND (<==? ,HERE ,CELL>
		       <TELL %<TRAD "Guardati intorno." "Look around."> CR>)
		      (T
		       <DO-WALK ,P?SOUTH>
		       <RTRUE>)>)>>

<ROUTINE LORE-BOOK-F ()
	 <COND (<AND <VERB? BURN> <NOT <IN? ,LORE-BOOK ,WINNER>>>
		<TELL
%<TRAD "Il libro si consuma in un abbagliante spettacolo di colori." "The book is consumed in a dazzling display of color."> CR>
		<REMOVE ,PRSO>
		<RTRUE>)
	       (<AND ,IN-DUNGEON <VERB? OPEN EXAMINE READ>>
		<TELL
%<TRAD "Il libro sembra aprirsi da solo a una certa pagina. Mostra un disegno con otto piccole stanze disposte intorno a un grande cerchio di fuoco. Sono tutte identiche tranne una, che ha una porta di bronzo che dà su una stanza immersa in una luce dorata. Sotto il disegno, una didascalia dice: \"Le Segrete e la Tesoreria di Zork\"." "The book seems to will itself open to a specific page. It shows a picture of
eight small rooms located around a great circle of flame. All are identical
save one, which has a bronze door leading to a room bathed in golden light.
A legend beneath the picture says \"The Dungeon and Treasury of Zork.\""> CR>)
	       (<VERB? OPEN>
		<TELL
%<TRAD "Il libro si può sfogliare, ma non resta aperto." "The book can be perused but not left open."> CR>)>>

<ROUTINE CP-HOLE-F ()
	 <COND (<VERB? THROUGH>
		<DO-WALK ,P?DOWN>
		<RTRUE>)>>

<ROUTINE TORCH-PSEUDO ()
	 <TELL %<TRAD "Le torce sono fuori portata." "The torches are out of reach."> CR>>

<ROUTINE WATER-FCN ("AUX" AV PI?)
	 #DECL ((AV) <OR OBJECT FALSE> (PI?) <OR ATOM FALSE>)
	 <COND (<VERB? SGIVE> <RFALSE>)
	       (<VERB? THROUGH>
		<PERFORM ,V?SWIM ,PRSO>
		<RTRUE>)
	       (<VERB? FILL>	;"fill bottle with water =>"
		<SETG PRSA ,V?PUT>
		<SETG PRSI ,PRSO>
		<SETG PRSO ,GLOBAL-WATER>
		<SET PI? <>>)
	       (<EQUAL? ,PRSO ,GLOBAL-WATER>
		<SET PI? <>>)
	       (,PRSI
		<SET PI? T>)>
	 <COND (.PI? <SETG PRSI ,GLOBAL-WATER>)
	       (T <SETG PRSO ,GLOBAL-WATER>)>
	 <COND (<AND <VERB? TAKE PUT> <NOT .PI?>>
		<TELL %<TRAD "L'acqua ti scivola tra le dita." "The water slips through your fingers."> CR>)
	       (.PI? <TELL %<TRAD "Non puoi farlo." "You can't do that."> CR>)
	       (<VERB? DROP GIVE THROW>
		<TELL %<TRAD "Non hai acqua con te." "You don't have any water."> CR>)>>

<ROUTINE RANDOM-WALL ()
	 <COND (<VERB? PUSH>
		<COND (<==? ,HERE ,IN-MIRROR>
		       <TELL
%<TRAD "Devi dire quale pannello vuoi spingere." "You should specify which panel you want to push."> CR>)
		      (T <TELL
%<TRAD "Non riesci a smuoverla, almeno da qui." "You can't budge it; at least from here."> CR>)>)>>

^/L

;"special-cased routines"

;"put GO here, eventually"

<ROUTINE V-DIAGNOSE ()
	 <TELL <GET ,DIAG ,P-STRENGTH> CR>>

<GLOBAL DIAG <TABLE
%<TRAD "Sei morto." "You are dead.">
%<TRAD "Sei ferito molto gravemente. Un'altra ferita, e con ogni probabilità sarebbe finita." "You are very seriously wounded. One more wound would very likely do you in.">
%<TRAD "Sei ferito piuttosto male. Una ferita seria probabilmente ti ucciderebbe." "You are hurt quite badly. One major wound would probably kill you.">
%<TRAD "Hai qualche ferita, che non riduce granché le tue forze." "You have a few wounds, which do not seriously impair your strength.">
%<TRAD "Sei ferito leggermente. Hai ancora parecchie forze di riserva." "You are wounded lightly. You have a good deal of strength in reserve.">
%<TRAD "Sei in perfetta salute." "You are in perfect health.">>>

<ROUTINE JIGS-UP (DESC "OPTIONAL" (PLAYER? <>))
 	 #DECL ((DESC) STRING (PLAYER?) <OR ATOM FALSE>)
 	 <SETG SWORD-STATE 0>
	 <SETG P-STRENGTH 5>
	 <SETG S-STRENGTH 5>
	 <TELL .DESC CR>
	 <COND (<NOT <==? ,YEAR ,YEAR-PRESENT>> <QUIT>)>
	 <COND (<NOT <==? ,ADVENTURER ,WINNER>>
		%<TRAD '<TELL "|    ****  " CTHE ,WINNER " è mort" FIN ,WINNER "  ****||"> '<TELL "
|    ****  The " D ,WINNER " has died  ****
|
|">>
		<REMOVE ,WINNER>
		<SETG WINNER ,ADVENTURER>
		<SETG HERE <LOC ,WINNER>>
		<RFATAL>)>
	 <TELL %<TRAD "|    ****  Sei morto  ****||" "|
    ****  You have died  ****|
|
">>
	 <COND (<G? <SETG DEATHS <+ ,DEATHS 1>> 3>
		<TELL
%<TRAD "Ti senti un'anima senza corpo in un'oscurità profonda. Dal vuoto una voce parla: \"Ho atteso te per lunghe ere, amico mio, ma forse era un altro quello che cercavo. Buonanotte, o degno avventuriero!\" Sono le ultime parole che senti." "You feel yourself disembodied in a deep blackness. A voice from the void
speaks:  \"I have waited a long age for you, my friend, but perhaps it has been
another that I have been seeking. Good night, oh worthy adventurer!\" It is
the last you hear."> CR>
		<QUIT>)
	       (T
		<TELL
%<TRAD "Ti ritrovi nelle profondità della terra, in una cella spoglia. Dalla finestra con le sbarre di ferro vedi una grande voragine infuocata. Le fiamme si levano alte e quasi ti scottano la pelle. Dopo un po' si sentono dei passi in lontananza, poi più vicini, sempre più vicini.... La porta si spalanca ed entra un vecchio.||Indossa semplicemente un cappuccio e un mantello, porta un amuleto e un anello, tiene sotto il braccio un vecchio libro e si appoggia a un bastone di legno. Dalla cintura gli pende una sola chiave, come quella di una cella massiccia.||Alza il bastone verso di te e lo senti parlare, come in un sogno: \"Ti attendo, anche se il tuo viaggio sarà lungo e pieno di pericoli. Va', dunque, e non farmi aspettare a lungo!\" Senti crescere dentro di te un grande potere e cadi a terra. Un attimo dopo ti risvegli, come da un sonno profondo." "You find yourself deep within the earth in a barren prison cell.
Outside the iron-barred window, you can see a great, fiery pit. Flames
leap up and very nearly sear your flesh. After a while, footfalls can
be heard in the distance, then closer and closer.... The door swings
open, and in walks an old man.|
|
He is dressed simply in a hood and cloak, wearing an amulet and ring,
carrying an old book under one arm, and leaning on a wooden staff. A single
key, as if to a massive prison cell, hangs from his belt.|
|
He raises the staff toward you and you hear
him speak, as if in a dream: \"I await you, though your journey be long
and full of peril. Go then, and let me not wait long!\" You feel some
great power well up inside you and you fall to the floor. The next
moment, you are awakening, as if from a deep slumber."> CR>)>
	 <MOVE ,CURRENT-LAMP ,ZORK2-STAIR>
	 <COND (<AND <IN? ,KEY ,WINNER>
		     <OR <EQUAL? ,HERE ,DARK-1 ,DARK-2 ,KEY-ROOM>
			 <EQUAL? ,HERE ,AQ-1 ,AQ-2>>>
		<MOVE ,KEY ,KEY-ROOM>)>
	 <CRLF>
	 <GOTO ,ZORK2-STAIR>
	 <SETG P-CONT <>>
	 <RANDOMIZE-OBJECTS>
	 <KILL-INTERRUPTS>
	 <RFATAL>>

<ROUTINE RANDOMIZE-OBJECTS ("AUX" (R <>) F N L)
	 <SET N <FIRST? ,WINNER>>
	 <REPEAT ()
		 <SET F .N>
		 <COND (<NOT .F> <RETURN>)>
		 <SET N <NEXT? .F>>
		 <MOVE .F <RANDOM-ELEMENT ,DEAD-OBJ-LOCS>>>>

<GLOBAL DEAD-OBJ-LOCS
	<LTABLE JUNCTION CLEARING DAMP-PASSAGE CREEPY-CRAWL TIGHT-SQUEEZE
		FOGGY-ROOM DEAD-END>>

<ROUTINE KILL-INTERRUPTS ()
	 <DISABLE <INT I-MAN-LEAVES>>
	 <DISABLE <INT I-MAN-RETURNS>>
	 <DISABLE <INT I-VIEW-SNAP>>
	 <DISABLE <INT I-FOLIN>>
	 <RTRUE>>

<GLOBAL SCORE-MAX 7>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	 #DECL ((ASK?) <OR ATOM FALSE>)
	 <TELL %<TRAD "Il tuo potenziale è " "Your potential is "> N ,SCORE>
	 <TELL %<TRAD " su un massimo di " " of a possible "> N ,SCORE-MAX %<TRAD ", in " ", in ">>
	 <TELL N ,MOVES>
	 <COND (<1? ,MOVES> <TELL %<TRAD " mossa." " move.">>) (ELSE <TELL %<TRAD " mosse." " moves.">>)>
	 <CRLF>
	 ,SCORE>

\

"old TM.ZIL"

"Incredibly bizarre Time Machine Problem"

<OBJECT VOICES
	(IN GLOBAL-OBJECTS)
	(DESC %<TRAD "voci" "voices">)
	(SYNONYM VOICE VOICES GUARDS %<VERSION? (ZIP OFFICI) (T OFFICIALS)> %<ITA VOCE VOCI GUARDIE FUNZIONARI>)
	(ADJECTIVE ARMED %<ITA ARMATE ARMATI>)
	(FLAGS NDESCBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION VOICES-F)>

<ROOM TIGHT-SQUEEZE
      (IN ROOMS)
      (DESC %<TRAD "Strettoia" "Tight Squeeze">)
      (LDESC
%<TRAD "Questo è un passaggio molto basso e stretto che va da est a ovest." "This is a very low and narrow passage leading east to west.">)
      (WEST TO CREEPY-CRAWL)
      (EAST TO ROCKY-ROOM)
      (FLAGS RLANDBIT)>

<ROOM ROCKY-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Grotta di cristallo" "Crystal Grotto">)
      (LDESC
%<TRAD "Questa è una sala di una bellezza mozzafiato. Possenti stalagmiti formano rocce incrostate di cristalli. Muschi fosforescenti, nutriti da un rivolo d'acqua che cade dall'alto, fanno brillare e scintillare i cristalli di tutti i colori dell'arcobaleno. A ovest c'è un'apertura, e verso sud parte un passaggio scavato dall'uomo." "This is a chamber of breathtaking beauty. Mighty stalagmites form
crystalline-encrusted rock formations. Phosphorescent mosses, fed by
a trickle of water from above, make the crystals glow and sparkle with
every color of the rainbow. There is an opening to the west, and a
man-made passage heads south.">)
      (SOUTH TO WIDE-HALL)
      (WEST TO TIGHT-SQUEEZE)
      (GLOBAL MOSS CRYSTALS)
      (FLAGS ONBIT RLANDBIT)>

<OBJECT CRYSTALS
	(IN ROCKY-ROOM)
	(DESC %<TRAD "formazione rocciosa" "rock structure">)
	(SYNONYM CRYSTAL %<VERSION? (ZIP STALAG) (T STALAGMITE)> %<ITA CRISTALLI CRISTALLO FORMAZIONE FORMAZIONI>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<ROOM WIDE-HALL
      (IN ROOMS)
      (DESC %<TRAD "Sala reale" "Royal Hall">)
      (LDESC
%<TRAD "Questa è l'estremità nord di una grande sala dal soffitto a volta. Un lungo corridoio piastrellato porta a nord attraverso un alto arco. Non è chiaro a cosa servisse la sala, ma sulla parete è scolpita una grande riproduzione del Sigillo Reale di Lord Stoltonio Testapiatta." "This is the north end of a large hall with a vaulted ceiling. A long, tiled
hallway leads north through a tall arch. Although the purpose of
this room is unclear, there is a large rendering of the Royal Seal of Lord
Dimwit Flathead carved on the wall.">)
      (NORTH TO ROCKY-ROOM)
      (SOUTH TO MUSEUM-ANTE)
      (FLAGS RLANDBIT)>     

<OBJECT ROYAL-SEAL
	(IN WIDE-HALL)
	(DESC %<TRAD "Sigillo Reale di Stoltonio Testapiatta" "Royal Seal of Dimwit Flathead">)
	(SYNONYM SEAL %<VERSION? (ZIP CARVIN) (T CARVING)> %<VERSION? (ZIP RENDER) (T RENDERING)> %<ITA SIGILLO STEMMA INCISIONE>)
	(ADJECTIVE LARGE ROYAL %<ITA GRANDE REALE>)
	(FLAGS NDESCBIT READBIT)
	(TEXT
%<TRAD "Il Sigillo è un classico dei Testapiatta, con segni di eccesso quasi ovunque. Mostra una figura dalla testa curiosamente piatta che porta una corona pacchiana, circondata dai Gioielli della Corona dell'Impero." "The Seal is vintage Flathead, with signs of excess nearly everywhere.
It shows a curiously flat-headed figure wearing a gaudy crown,
surrounded by the Crown Jewels of the Empire.">)> 

<ROOM MUSEUM-ANTE
      (IN ROOMS)
      (DESC %<TRAD "Grande porta" "Great Door">)
      (NORTH TO WIDE-HALL)
      (EAST TO MUSEUM-ENTRANCE
       	    IF CLEFT-FLAG ELSE %<TRAD "La grande porta di ferro è bloccata dalla ruggine." "The great iron door is rusted shut.">)
      (FLAGS RLANDBIT)
      (ACTION MUSEUM-ANTE-F)
      (GLOBAL IRON-DOOR CLEFT)>

<ROOM MUSEUM-ENTRANCE
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del museo" "Museum Entrance">)
      (EAST TO JEWEL-ROOM IF JEWEL-DOOR IS OPEN)
      (WEST TO MUSEUM-ANTE IF CLEFT-FLAG ELSE %<TRAD "La porta di ferro è bloccata dalla ruggine." "The iron door is rusted shut.">)
      (SOUTH TO CP-ANTE)
      (DOWN TO CP-ANTE)
      (NORTH TO TECH-MUSEUM IF WOODEN-DOOR IS OPEN)
      (FLAGS ONBIT RLANDBIT)
      (ACTION MUSEUM-ENTRANCE-F)
      (GLOBAL IRON-DOOR JEWEL-DOOR WOODEN-DOOR STAIRS CLEFT)>

<OBJECT CLEFT
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "fenditura" "cleft">)
	(SYNONYM CLEFT %<ITA FENDITURA SPACCATURA CREPA>)
	(ACTION CLEFT-F)
	(FLAGS DOORBIT OPENBIT INVISIBLE %<ITA FEMBIT>)>

<ROOM JEWEL-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Sala dei gioielli" "Jewel Room">)
      (WEST TO MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (OUT TO MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (FLAGS ONBIT RLANDBIT)
      (ACTION JEWEL-ROOM-F)
      (GLOBAL JEWEL-DOOR)>

<ROOM TECH-MUSEUM
      (IN ROOMS)
      (DESC %<TRAD "Museo della Tecnologia" "Technology Museum">)
      (SOUTH TO MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (OUT TO MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (FLAGS RLANDBIT ONBIT)
      (ACTION TECH-MUSEUM-F)
      (GLOBAL WOODEN-DOOR)>

<ROOM MID-CP-ANTE
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del Puzzle Reale" "Royal Puzzle Entrance">)
      (WEST TO MID-CP-OUT)
      (NORTH TO MID-MUSEUM-ENTRANCE)
      (UP TO MID-MUSEUM-ENTRANCE)
      (DOWN PER CPENTER)
      (FLAGS RLANDBIT ONBIT)
      (ACTION CPANT-ROOM)
      (GLOBAL STAIRS)>

<ROOM MID-CP-OUT
      (IN ROOMS)
      (DESC %<TRAD "Stanza laterale" "Side Room">)
      (NORTH TO MID-CP-ANTE)
      (EAST %<TRAD "La porta d'acciaio è chiusa." "The steel door is closed.">)
      (FLAGS RLANDBIT ONBIT)
      (ACTION CPOUT-ROOM)
      (GLOBAL CPDOOR STAIRS)>

<ROOM MID-MUSEUM-ENTRANCE
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del museo" "Museum Entrance">)
      (EAST TO MID-JEWEL-ROOM IF JEWEL-DOOR IS OPEN)
      (WEST %<TRAD "La porta di ferro è bloccata dalla ruggine." "The iron door is rusted shut.">)
      (SOUTH TO MID-CP-ANTE)
      (DOWN TO MID-CP-ANTE)
      (NORTH TO MID-TECH-MUSEUM IF WOODEN-DOOR IS OPEN)
      (FLAGS ONBIT RLANDBIT)
      (ACTION MUSEUM-ENTRANCE-F)
      (GLOBAL IRON-DOOR JEWEL-DOOR WOODEN-DOOR STAIRS)>

<ROOM MID-JEWEL-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Sala dei gioielli" "Jewel Room">)
      (WEST TO MID-MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (OUT TO MID-MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (FLAGS ONBIT RLANDBIT)
      (ACTION JEWEL-ROOM-F)
      (GLOBAL JEWEL-DOOR)>

<ROOM MID-TECH-MUSEUM
      (IN ROOMS)
      (DESC %<TRAD "Museo della Tecnologia" "Technology Museum">)
      (SOUTH TO MID-MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (OUT TO MID-MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (FLAGS RLANDBIT ONBIT)
      (ACTION TECH-MUSEUM-F)
      (GLOBAL WOODEN-DOOR)>

<ROOM OLD-TECH-MUSEUM
      (IN ROOMS)
      (DESC %<TRAD "Museo della Tecnologia" "Technology Museum">)
      (FLAGS ONBIT RLANDBIT)
      (ACTION OLD-TECH-MUSEUM-F)
      (SOUTH TO OLD-MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (OUT TO OLD-MUSEUM-ENTRANCE IF WOODEN-DOOR IS OPEN)
      (GLOBAL WOODEN-DOOR ROBOT)>

<ROOM OLD-JEWEL-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Sala dei gioielli" "Jewel Room">)
      (FLAGS ONBIT RLANDBIT)
      (ACTION OLD-TECH-MUSEUM-F)
      (WEST TO OLD-MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (OUT TO OLD-MUSEUM-ENTRANCE IF JEWEL-DOOR IS OPEN)
      (GLOBAL JEWEL-DOOR ROBOT)>

<ROOM OLD-MUSEUM-ENTRANCE
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del museo" "Museum Entrance">)
      (FLAGS ONBIT RLANDBIT)
      (ACTION OLD-TECH-MUSEUM-F)
      (EAST TO OLD-JEWEL-ROOM IF JEWEL-DOOR IS OPEN)
      (WEST %<TRAD "Le guardie hanno chiuso a chiave la porta di ferro dietro di sé." "The guards locked the iron door behind them.">)
      (NORTH TO OLD-TECH-MUSEUM IF WOODEN-DOOR IS OPEN)
      (SOUTH %<TRAD "A sud le scale non portano da nessuna parte." "The stairs end blindly to the south.">)
      (GLOBAL WOODEN-DOOR JEWEL-DOOR IRON-DOOR ROBOT)>
     
<OBJECT TIME-MACHINE
	(IN TECH-MUSEUM)
	(DESC %<TRAD "macchina d'oro" "gold machine">)
	(SYNONYM MACHINE TEMPORIZER %<ITA MACCHINA TEMPORIZZATORE>)
	(ADJECTIVE TIME GOLD GOLDEN %<ITA TEMPO ORO DORATA>)
	(FLAGS VEHBIT OPENBIT CONTBIT %<ITA FEMBIT>)
	(CAPACITY 100)
	(DESCFCN TIME-MACHINE-F)
	(ACTION TIME-MACHINE-F)>

<OBJECT PRESSURIZER
	(IN TECH-MUSEUM)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "macchina grigia" "grey machine">)
	(SYNONYM MACHINE DRYER PRESSURIZER %<ITA MACCHINA ASCIUGATRICE>)
	(ADJECTIVE GRAY GREY WASHING %<ITA GRIGIA>)
	(ACTION MUSEUM-PIECES)
	(DESCFCN MUSEUM-PIECES)>

<OBJECT SPINNER
	(IN TECH-MUSEUM)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "macchina nera" "black machine">)
	(SYNONYM MACHINE PIPES WIRES MOTORS %<ITA MACCHINA TUBI FILI MOTORI>)
	(ADJECTIVE BLACK %<ITA NERA>)
	(DESCFCN MUSEUM-PIECES)
	(ACTION MUSEUM-PIECES)>

<OBJECT TM-BUTTON
	(IN TIME-MACHINE)
	(DESC %<TRAD "pulsante" "button">)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE TASTO>)
	(FLAGS NDESCBIT)
	(ACTION TM-BUTTON-F)>

<OBJECT TM-HOLLOW
	(IN TIME-MACHINE)
	(DESC %<TRAD "sedile" "seat">)
	(SYNONYM AREA %<ITA CAVITÀ SPAZIO>)
	(ADJECTIVE SMALL HOLLOW %<ITA PICCOLA PICCOLO CAVO>)
	(FLAGS NDESCBIT OPENBIT CONTBIT)
	(CAPACITY 20)
	(ACTION TM-HOLLOW-F)>

<ROUTINE TM-HOLLOW-F ()
	 <COND (<AND <VERB? PUT>
		     <EQUAL? ,PRSI ,TM-HOLLOW>>
		<PERFORM ,V?PUT-UNDER ,PRSO ,TM-SEAT>
		<RTRUE>)
	       (<VERB? LOOK-INSIDE>
		<PERFORM ,V?LOOK-UNDER ,TM-SEAT>
		<RTRUE>)
	       (<EQUAL? ,PRSO ,TM-HOLLOW>
		<PERFORM ,PRSA ,TM-SEAT ,PRSI>
		<RTRUE>)
	       (<EQUAL? ,PRSI ,TM-HOLLOW>
		<PERFORM ,PRSA ,PRSO ,TM-SEAT>
		<RTRUE>)>>

<OBJECT TM-SEAT
	(IN TIME-MACHINE)
	(DESC %<TRAD "sedile" "seat">)
	(SYNONYM SEAT CHAIR %<ITA SEDILE SEDIA POLTRONA>)
	(FLAGS NDESCBIT OPENBIT CONTBIT SURFACEBIT)
	(CAPACITY 20)
	(ACTION TM-SEAT-F)>

<OBJECT TM-DIAL
	(IN TIME-MACHINE)
	(DESC %<TRAD "manopola" "dial">)
	(SYNONYM DIAL CONSOLE DISPLAY %<ITA MANOPOLA QUADRANTE>)
	(FLAGS NDESCBIT TURNBIT %<ITA FEMBIT>)
	(ACTION TM-DIAL-F)>

<OBJECT IRON-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta di ferro" "iron door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE IRON %<ITA FERRO>)
	(FLAGS DOORBIT CONTBIT %<ITA FEMBIT>)
	(ACTION IRON-DOOR-F)>

<OBJECT JEWEL-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta di pietra" "stone door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE STONE EAST %<ITA PIETRA EST>)
	(ACTION JEWEL-DOOR-F)
	(FLAGS DOORBIT CONTBIT %<ITA FEMBIT>)>

<OBJECT WOODEN-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta di legno" "wooden door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE WOODEN WOOD NORTH %<ITA LEGNO NORD>)
	(FLAGS DOORBIT CONTBIT OPENBIT %<ITA FEMBIT>)
	(ACTION WOODEN-DOOR-F)>

<OBJECT SCEPTRE
	(IN PEDESTAL)
	(DESC %<TRAD "scettro" "sceptre">)
	(SYNONYM SCEPTRE JEWELS %<ITA SCETTRO GIOIELLI>)
	(ADJECTIVE CROWN %<ITA CORONA REALE>)
	(FLAGS TAKEBIT NDESCBIT TRYTAKEBIT)
	(SIZE 30)
	(ACTION CROWN-JEWELS-F)>

<OBJECT JEWELLED-KNIFE
	(IN PEDESTAL)
	(DESC %<TRAD "pugnale ingioiellato" "jewelled knife">)
	(SYNONYM KNIFE JEWELS %<ITA PUGNALE COLTELLO GIOIELLI>)
	(ADJECTIVE JEWELLED CROWN %<ITA INGIOIELLATO CORONA>)
	(FLAGS TAKEBIT NDESCBIT TRYTAKEBIT)
	(SIZE 20)
	(ACTION CROWN-JEWELS-F)>

<OBJECT RING
	(IN PEDESTAL)
	(DESC %<TRAD "anello d'oro" "golden ring">)
	(SYNONYM RING JEWELS %<ITA ANELLO GIOIELLI>)
	(ADJECTIVE GOLDEN CROWN %<ITA ORO CORONA>)
	(FLAGS TAKEBIT NDESCBIT TRYTAKEBIT WEARBIT)
	(SIZE 5)
	(ACTION CROWN-JEWELS-F)>

<OBJECT PEDESTAL
	(IN JEWEL-ROOM)
	(DESC %<TRAD "piedistallo" "pedestal">)
	(SYNONYM PEDESTAL %<ITA PIEDISTALLO>)
	(FLAGS NDESCBIT OPENBIT CONTBIT SURFACEBIT)
	(CAPACITY 50)
	(ACTION PEDESTAL-F)>

<OBJECT CAGE
	(IN JEWEL-ROOM)
	(DESC %<TRAD "gabbia d'acciaio" "steel cage">)
	(SYNONYM CAGE %<ITA GABBIA>)
	(ADJECTIVE STEEL %<ITA ACCIAIO>)
	(FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT %<ITA FEMBIT>)
	(CAPACITY 5)
	(ACTION CAGE-F)>

<OBJECT TECH-PLAQUE
	(IN TECH-MUSEUM)
	(DESC %<TRAD "targa" "plaque">)
	(SYNONYM PLAQUE TEXT %<ITA TARGA TESTO SCRITTA>)
	(FLAGS NDESCBIT READBIT %<ITA FEMBIT>)
	(ACTION TECH-PLAQUE-F)>

<OBJECT PLAQUE
	(IN CAGE)
	(DESC %<TRAD "targa di bronzo" "bronze plaque">)
	(SYNONYM PLAQUE TEXT %<ITA TARGA TESTO SCRITTA>)
	(ADJECTIVE BRONZE %<ITA BRONZO>)
	(FLAGS NDESCBIT READBIT %<ITA FEMBIT>)
	(ACTION PLAQUE-F)>

;"The present year using the GUE calendar."

<GLOBAL MACHINE-DAMAGED <>>

<GLOBAL YEAR 948>

<CONSTANT YEAR-BUILT 776>

<CONSTANT YEAR-CAGED 777>

<GLOBAL YEAR-CLOSED 883>

<CONSTANT REAL-YEAR-CLOSED 883>

<CONSTANT YEAR-PRESENT 948>

<ROUTINE IRON-DOOR-F ()
	 <COND (<VERB? OPEN UNLOCK THROUGH>
	        <COND (<L? ,YEAR ,YEAR-PRESENT>
		       <TELL
%<TRAD "La porta di ferro è chiusa a chiave dall'esterno." "The iron door is locked from the outside."> CR>)
		      (T
		       <TELL
%<TRAD "La porta di ferro è bloccata dalla ruggine e non si può aprire." "The iron door is rusted shut and cannot be opened."> CR>)>)>>

<GLOBAL CLEFT-FLAG <>>

<ROUTINE I-CLEFT ()
	 <COND (<OR <EQUAL? ,HERE ,ZORK-IV ,ROOM-8 ,TIMBER-ROOM>
		    <EQUAL? ,HERE ,LOWER-SHAFT ,LADDER-BOTTOM ,LADDER-TOP>>
		<TELL
%<TRAD "Senti un leggero tremito venire dalle viscere della terra, ma passa in fretta." "You feel a mild tremor from within the earth which passes quickly."> CR>)
	       (T
		<TELL
%<TRAD "Dalle viscere della terra viene una scossa tremenda. L'intero sotterraneo trema con violenza e dall'alto ti piovono intorno dei detriti." "There is a great tremor from within the earth. The entire dungeon shakes
violently and loose debris falls from above you."> CR>)>
	 <COND (<==? ,HERE ,MUSEUM-ANTE>
		<TELL
%<TRAD "A est, accanto alla grande porta di ferro, si apre una fenditura che rivela uno spazio aperto!" "To the east, next to the great iron door, a cleft opens up,
revealing an open area behind!"> CR>)
	       (<==? ,HERE ,AQ-VIEW>
		<TELL
%<TRAD "Uno dei giganteschi pilastri che reggono l'acquedotto crolla in una nuvola di polvere e di macerie!" "One of the giant pillars supporting the aqueduct collapses in a pile
of smoke and rubble!"> CR>)
	       (<EQUAL? ,HERE ,AQ-2 ,AQ-3>
		<TELL
%<TRAD "Il canale sotto i tuoi piedi trema. Poi il tratto subito a " "The channel beneath your feet trembles. Then the channel just to the ">>
		<COND (<==? ,HERE ,AQ-2> <TELL %<TRAD "nord" "north">>)
		      (T <TELL %<TRAD "sud" "south">>)>
		<TELL %<TRAD " crolla e precipita nel baratro!" " collapses and falls into the chasm!"> CR>)>
	 <SETG CLEFT-FLAG T>
	 <FCLEAR ,CLEFT ,INVISIBLE>
	 <SETG AQ-FLAG <>>
	 <RTRUE>>

<ROUTINE CLEFT-F ()
	 <COND (<NOT <==? ,YEAR ,YEAR-PRESENT>>
		<TELL %<TRAD "Qui non c'è nessuna fenditura." "There is no cleft here."> CR>)>>

<ROUTINE MUSEUM-ANTE-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<COND (,CLEFT-FLAG
		       <TELL
%<TRAD "Questa è l'estremità sud di una sala monumentale, piena di detriti per un terremoto recente. A est c'è una grande porta di ferro, bloccata dalla ruggine. Alla sua destra, però, la roccia è squarciata da una fenditura, dietro la quale c'è uno spazio sgombro." "This is the south end of a monumental hall, full of debris from
a recent earthquake. To the east is a great iron door, rusted shut. To its
right, however, is a gaping cleft in the rock and behind, a cleared area."> CR>)
		      (T
		       <TELL
%<TRAD "Sei nella metà sud di una sala monumentale. A est c'è un'enorme porta di ferro, che sembra bloccata dalla ruggine." "You are in the southern half of a monumental hall. To the east lies
a tremendous iron door which appears to be rusted shut."> CR>)>)>>
		
<ROUTINE DDESC (STR1 DOOR STR2)
	 #DECL ((STR1) STRING (DOOR) OBJECT (STR2) <OR FALSE STRING>)
	 <TELL .STR1>
	 <COND (<FSET? .DOOR ,OPENBIT> <TELL %<TRAD "aperta" "open">>)
	       (T <TELL %<TRAD "chiusa" "closed">>)>
	 <TELL .STR2 CR>>

<ROUTINE MUSEUM-ENTRANCE-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<COND (<FSET? ,CAGE ,INVISIBLE>
		       <TELL
%<TRAD "Questo dev'essere una specie di atrio, a giudicare dalla grandiosa porta di ferro a ovest e dalle porte ornate, una di pietra e una di legno, che portano rispettivamente a est e a nord. Pochi gradini larghi scendono a sud." "This is an entrance hall of some sort, judging by the grand iron
door to the west, and the ornate stone and wooden doors which lead to the east
and north, respectively. A few wide steps lead south."> CR>)
		      (T
		       <TELL
%<TRAD "Questo è l'ingresso del Museo Reale, il più bello e il più grandioso del Grande Impero Sotterraneo. A sud, giù per qualche gradino, c'è l'ingresso del Puzzle Reale e a est, oltre una porta di pietra, la Collezione Reale di Gioielli. A nord una porta di legno " "This is the entrance to the Royal Museum, the finest and grandest in the
Great Underground Empire. To the south, down a few steps, is the entrance
to the Royal Puzzle and to the east, through a stone door, is the Royal
Jewel Collection. A wooden door to the north is ">>
		      <TELL <COND (<FSET? ,WOODEN-DOOR ,OPENBIT> %<TRAD "aperta" "open">)
		                  (T %<TRAD "chiusa" "closed">)> %<TRAD " conduce al Museo della Tecnologia. " "
and leads to the Museum of Technology. ">>
		      <COND (<==? ,YEAR ,YEAR-PRESENT>
			     <TELL
%<TRAD "A ovest c'è una grande porta di ferro, bloccata dalla ruggine. Alla sua sinistra, però, una fenditura nella roccia permette di uscire dal museo." "To the west is a great iron door, rusted shut. To its left, however, is a
cleft in the rock providing an exit from the museum."> CR>)
			    (<L? ,YEAR ,YEAR-PRESENT>
			     <TELL
%<TRAD "A ovest c'è una grande porta di ferro, bloccata dalla ruggine." "To the west is a great iron door, rusted shut."> CR>)
			    (T
			     <TELL
%<TRAD "A ovest c'è una grande porta di ferro, bloccata dalla ruggine. La fenditura nella roccia, che c'era quando sei partito, si è riempita di macerie." "To the west is a great iron door, rusted shut. The cleft in the rock,
present when you started, has filled in with rubble."> CR>)>)>)>>

<GLOBAL TM-YEAR 948>

<ROUTINE TIME-MACHINE-F ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-OBJDESC>
		<TELL
%<TRAD "Proprio davanti a te c'è una grande macchina dorata, con un sedile e un quadro di comando di fronte. Sul quadro ci sono un solo pulsante e una manopola collegata a un display a tre cifre, che segna " "Directly in front of you is a large golden machine, which has a seat with a
console in front. On the console is a single button and a dial connected to
a three-digit display which reads "> N ,TM-YEAR
%<TRAD ". La macchina è sorprendentemente lucida e mostra pochi segni del tempo." ". The machine is surprisingly shiny and shows few signs of age."> CR>)
	       (<==? .RARG ,M-BEG>
		<COND (<VERB? MOVE>
		       <TELL
%<TRAD "Forse riusciresti a spostare la macchina spingendola." "You might be able to move the machine by pushing it."> CR>)
		      (<AND <VERB? PUSH-TO>
			    <==? ,PRSO ,TIME-MACHINE>>
		       <TELL
%<TRAD "Bel trucco, standoci dentro." "That would be a good trick from inside it."> CR>)
		      (<VERB? WALK>
		       <TELL
%<TRAD "Con questo catorcio non vai da nessuna parte." "You're not going anywhere in this heap."> CR>)
		      (<AND <VERB? TAKE PUT MOVE PUSH OPEN CLOSE>
			    <NOT <HELD? ,PRSO>>
			    <NOT <IN? ,PRSO ,TIME-MACHINE>>>
		       <TELL
%<TRAD "Da dentro la macchina non puoi farlo." "You can't do that from inside the machine."> CR>)>)
	       (<NOT .RARG>
		<COND (<AND <VERB? PUT> <==? ,PRSI ,TIME-MACHINE>>
		       <TELL
%<TRAD "Non puoi mettere niente sopra o dentro la macchina." "You can't put anything on or inside the machine itself."> CR>)
		      (<==? ,PRSO ,TIME-MACHINE>
		       <COND (<VERB? OPEN CLOSE>
			      <TELL %<TRAD "È una macchina, non una scatola." "This is a machine, not a box."> CR>)
			     (<VERB? EXAMINE>
			      <TELL
%<TRAD "La macchina è composta da un sedile e da un quadro di comando, con un piccolo pulsante e una manopola collegata a un display che segna " "The machine consists of a seat and a console containing one small button
and a dial connected to a display which reads "> N ,TM-YEAR "." CR>)
			     (<AND <VERB? BOARD> <FIRST? ,TM-SEAT>>
			      <TELL
%<TRAD "Sarà un po' scomodo!" "That will be somewhat uncomfortable!"> CR>)
			     (<VERB? TAKE RAISE>
			      <TELL
%<TRAD "La macchina peserà qualche quintale: non la si può portare via." "The machine must weigh hundreds of pounds and cannot be carried."> CR>)
			     (<VERB? PUSH MOVE>
			      <TELL
%<TRAD "Devi dire in quale direzione vuoi spingere la macchina." "You should specify in which direction to push the machine."> CR>)
			     (<VERB? PUSH-TO>
			      <COND (<NOT <==? <DO-WALK ,P-DIRECTION>
					       ,M-FATAL>>
				     <TELL
%<TRAD "Con un certo sforzo, spingi la macchina nella stanza insieme a te." "With some effort, you push the machine into the room with you."> CR>
				     <COND (<EQUAL? ,HERE
						    ,CP-ANTE ,MID-CP-ANTE>
					    <TELL
%<TRAD "Però, scendendo i gradini, la macchina sembra essersi un po' danneggiata." "However, the machine seems to have sustained some damage as a result
of going over the stairs."> CR>
					    <SETG MACHINE-DAMAGED T>)
					   (<==? ,HERE ,MUSEUM-ANTE>
					    <TELL
%<TRAD "Passando dalla fenditura la macchina sembra essersi danneggiata." "Pushing the machine through the cleft seems to have damaged it."> CR>
					    <SETG MACHINE-DAMAGED T>)>
				     <MOVE ,TIME-MACHINE ,HERE>)>
			      <RTRUE>)>)>)>>

<GLOBAL RING-CONCEALED <>>

<ROUTINE TM-SEAT-F ()
	 <COND (<VERB? CLIMB-ON BOARD>
		<PERFORM ,V?BOARD ,TIME-MACHINE>
		<RTRUE>)
	       (<AND <VERB? PUT-UNDER PUT-BEHIND> <==? ,PRSI ,TM-SEAT>>
		<COND (<==? ,PRSO ,RING>
		       <TELL %<TRAD "L'anello è nascosto sotto il sedile." "The ring is concealed underneath the seat."> CR>
		       <SETG RING-CONCEALED T>
		       <REMOVE ,RING>)
		      (T
		       <TELL
%<TRAD "È troppo grande per nasconderlo sotto il sedile." "It's too big to hide under the seat."> CR>)>)
	       (<VERB? RUB>
		<TELL %<TRAD "Al tatto il sedile non ha niente di strano." "There's nothing odd about the feel of the seat."> CR>)
	       (<VERB? LOOK-UNDER RAISE MOVE>
		<COND (,RING-CONCEALED
		       <TELL
%<TRAD "Trovi l'anello sotto il sedile e te lo metti al dito." "You find the ring under the seat and put it on your finger."> CR>
		       <MOVE ,RING ,WINNER>
		       <SETG RING-CONCEALED <>>
		       <RTRUE>)
		      (T <TELL
%<TRAD "Sotto il sedile noti una piccola cavità." "You notice a small hollow area under the seat."> CR>)>)>>

<ROUTINE TM-DIAL-F ()
	 <COND (<VERB? EXAMINE>
		<TELL %<TRAD "La manopola è impostata su " "The dial is set to "> N ,TM-YEAR "." CR>)
	       (<VERB? TURN>
		<COND (<==? ,PRSI ,INTNUM>
		       <COND (<G? ,P-NUMBER 999>
			      <TELL %<TRAD "Non si può andare oltre 999." "You can't set it beyond 999."> CR>)
			     (T
			      <SETG TM-YEAR ,P-NUMBER>
			      <TELL %<TRAD "La manopola è impostata su " "The dial is set to "> N ,TM-YEAR "." CR>)>)
		      (<NOT ,PRSI>
		       <TELL %<TRAD "Devi dire su quale numero girarla!" "You have to say what to turn it to!"> CR>)
		      (T <TELL %<TRAD "Non puoi farlo!" "You can't do that!"> CR>)>)>>

<GLOBAL TM-POINT <>>

<ROUTINE TM-BUTTON-F ()
	 <COND (<VERB? PUSH>
		<COND (<AND <==? ,TM-YEAR ,YEAR-BUILT> <NOT ,TM-POINT>>
		       <SETG SCORE <+ ,SCORE 1>>
		       <SETG TM-POINT T>)>
		<COND (<OR ,MACHINE-DAMAGED
		           <NOT <IN? ,WINNER ,TIME-MACHINE>>>
		       <TELL %<TRAD "Non sembra essere successo niente." "Nothing seems to have happened."> CR>)
		      (<L? ,TM-YEAR ,YEAR-BUILT>
		       <REALLY-DEAD
%<TRAD "Per un po' ti senti disorientato. Lo spazio intorno a te sembra solidificarsi! Le rocce ti si chiudono addosso e resti inghiottito nella pietra!" "You experience a period of disorientation. The area around you seems
to be solidifying! Rock formations close in on you and you become
engulfed in stone!">>)
		      (<==? ,YEAR ,TM-YEAR>
		       <TELL %<TRAD "Non sembra essere successo niente." "Nothing seems to have happened."> CR>)
		      (<L? ,TM-YEAR ,YEAR-CLOSED>
		       <TELL
%<TRAD "Per un attimo ti senti disorientato. Quando ti torna la vista, " "You experience a brief period of disorientation. When your vision returns, ">>
		       <COND (<EQUAL? ,HERE ,MUSEUM-ENTRANCE
				      ,MID-MUSEUM-ENTRANCE
				      ,OLD-MUSEUM-ENTRANCE>
			      <COND (<==? ,TM-YEAR ,YEAR-CAGED>
				     <TELL
%<TRAD "ti ritrovi circondato da un gruppo di guardie armate fino ai denti, dagli abiti e dalla parlata strani e sconosciuti. Vicino a una porta a est scoppia un trambusto, e nella stanza irrompe un tizio dalla testa piatta, con una corona pacchiana e un mantello viola." "you are surrounded by a number of heavily armed guards, the dress and
speech of which seem strange and unfamiliar. A commotion starts at a door
to the east and a person with a flat head, wearing a gaudy crown and a purple
robe, bursts into the room."> CR>
				     <FLATHEAD-SENTENCE>)
				    (T
				     <GUARDS-KILL>)>)
			     (<EQUAL? ,HERE ,JEWEL-ROOM ,MID-JEWEL-ROOM
				            ,OLD-JEWEL-ROOM>
			      <COND (<==? ,TM-YEAR ,YEAR-CAGED>
				     <TELL
%<TRAD "ti ritrovi nel bel mezzo di una specie di cerimonia: uno strano uomo dalla testa piatta, in abiti regali, sta per rompere una bottiglia sulle sbarre di una gabbia di ferro che contiene dei gioielli magnifici. Sembra contento di vederti. " "you find yourself in the middle of some kind of ceremony, with a strange
flat-headed man wearing royal vestments about to break a bottle on the bars
of an iron cage containing magnificent jewels. He appears pleased
by your presence. ">>
				     <FLATHEAD-SENTENCE>)
				    (<G? ,TM-YEAR ,YEAR-CAGED>
				     <GUARDS-KILL>)
				    (T
				     <TELL ,SURROUNDINGS-CHANGED CR>
				     <TGOTO ,OLD-JEWEL-ROOM>)>)
			     (<EQUAL? ,HERE ,TECH-MUSEUM ,MID-TECH-MUSEUM
				            ,OLD-TECH-MUSEUM>
			      <COND (<NOT <==? ,TM-YEAR ,YEAR-BUILT>>
				     <GUARDS-KILL>)
				    (T
				     <TELL ,SURROUNDINGS-CHANGED CR>
				     <TGOTO ,OLD-TECH-MUSEUM>)>)>)
		      (T
		       <HAPPY-NEW-YEAR>)>)>>

<GLOBAL SURROUNDINGS-CHANGED
%<TRAD "quello che ti circonda sembra cambiato. Da fuori della porta senti le voci delle guardie che parlano." "your surroundings appear to have changed. From outside the door
you hear the sounds of guards talking.">>

<ROUTINE HAPPY-NEW-YEAR ()
	 <TELL
%<TRAD "Per un attimo ti senti disorientato. Quando ti torna la vista, quello che ti circonda sembra un po' diverso." "You experience a brief period of disorientation. When your vision returns,
your surroundings appear somewhat altered."> CR>
	 <COND (<EQUAL? ,HERE ,OLD-JEWEL-ROOM ,MID-JEWEL-ROOM ,JEWEL-ROOM>
		<COND (<L? ,TM-YEAR ,YEAR-PRESENT> <TGOTO ,MID-JEWEL-ROOM>)
		      (T <TGOTO ,JEWEL-ROOM>)>)
	       (<EQUAL? ,HERE ,OLD-TECH-MUSEUM ,MID-TECH-MUSEUM
			      ,TECH-MUSEUM>
		<COND (<L? ,TM-YEAR ,YEAR-PRESENT> <TGOTO ,MID-TECH-MUSEUM>)
		      (T <TGOTO ,TECH-MUSEUM>)>)
	       (<L? ,TM-YEAR ,YEAR-PRESENT> <TGOTO ,MID-MUSEUM-ENTRANCE>)
	       (T <TGOTO ,MUSEUM-ENTRANCE>)>>

<GLOBAL SNAP-LOC <>>

<ROUTINE I-SNAP ()
	 <COND (<==? ,YEAR ,YEAR-PRESENT>
		<RFALSE>)>
	 <SETG TM-YEAR ,YEAR-PRESENT>
	 <TELL
%<TRAD "Cominci a sentirti la testa leggera e in un attimo perdi del tutto l'orientamento. Quando la mente ti si schiarisce, ti accorgi che quello che ti circonda è cambiato." "You start to feel light-headed and quickly become completely disoriented.
When your head clears, you realize that your surroundings have changed."> CR>
	 <TGOTO ,SNAP-LOC T>>

<ROUTINE MOVE-JEWELS ()
	 <COND (<==? ,TM-YEAR ,YEAR-BUILT>
		<MOVE ,PEDESTAL ,OLD-JEWEL-ROOM>)
	       (<L? ,TM-YEAR ,YEAR-PRESENT>
		<MOVE ,PEDESTAL ,MID-JEWEL-ROOM>)
	       (T
		<MOVE ,PEDESTAL ,JEWEL-ROOM>)>
	 <COND (,RING-STOLEN <RTRUE>)>
	 <MOVE ,SCEPTRE ,PEDESTAL>
	 <FSET ,SCEPTRE ,NDESCBIT>
	 <MOVE ,JEWELLED-KNIFE ,PEDESTAL>
	 <FSET ,JEWELLED-KNIFE ,NDESCBIT>
	 <COND (<NOT ,RING-CONCEALED>
		<MOVE ,RING ,PEDESTAL>
		<FSET ,RING ,NDESCBIT>)>>

<ROUTINE TGOTO ("OPTIONAL" (RM <>) (SNAP <>))
	 <SETG MOVES <+ ,MOVES 1>>
	 <QUEUE I-GUARDS-LEAVE 0>
	 <SETG INVIS <>>
	 <COND (<G? ,YEAR ,YEAR-BUILT>
		<SETG GUARDS-PRESENT T>)>
	 <COND (<==? ,YEAR ,YEAR-PRESENT>
		<SETG SNAP-LOC ,HERE>
		<ENABLE <QUEUE I-SNAP 40>>)>
	 <COND (<==? ,TM-YEAR ,YEAR-PRESENT>
		<SETG CLEFT-FLAG T>)
	       (T <SETG CLEFT-FLAG <>>)>
	 <FCLEAR ,JEWEL-DOOR ,OPENBIT>
	 <FCLEAR ,WOODEN-DOOR ,OPENBIT>
	 <FCLEAR ,IRON-DOOR ,OPENBIT>
	 <COND (<==? ,YEAR ,YEAR-BUILT>
		<COND (<AND ,RING-CONCEALED
			    <IN? ,TIME-MACHINE ,OLD-TECH-MUSEUM>
			    <IN? ,SCEPTRE ,PEDESTAL>
			    <IN? ,JEWELLED-KNIFE ,PEDESTAL>>
		       <SETG RING-STOLEN T>
		       <FSET ,CAGE ,INVISIBLE>
		       ;<FSET ,PEDESTAL ,INVISIBLE>
		       <REMOVE ,SCEPTRE>
		       <REMOVE ,JEWELLED-KNIFE>)
		      (<OR <NOT <IN? ,TIME-MACHINE ,OLD-TECH-MUSEUM>>
			   ,RING-CONCEALED>
		       <SETG CLUMSY-ROBBERY T>
		       <REMOVE ,TIME-MACHINE>)
		      (<OR <NOT <IN? ,RING ,PEDESTAL>>
			   <NOT <IN? ,SCEPTRE ,PEDESTAL>>
			   <NOT <IN? ,JEWELLED-KNIFE ,PEDESTAL>>>
		       <SETG MYSTERY T>)>)>
	 <COND (<==? ,TM-YEAR ,YEAR-BUILT>
		<SETG MYSTERY <>>
		<SETG CLUMSY-ROBBERY <>>)>
	 <SETG YEAR ,TM-YEAR>
	 <MOVE-TM-OBJECTS>
	 <MOVE-JEWELS>
	 <MOVE ,WINNER ,HERE>
	 <GOTO .RM <>>
	 <COND (<==? ,YEAR ,YEAR-BUILT>
		<MOVE ,TIME-MACHINE ,OLD-TECH-MUSEUM>
		<MOVE ,SPINNER ,OLD-TECH-MUSEUM>
		<MOVE ,PRESSURIZER ,OLD-TECH-MUSEUM>
		<MOVE ,TECH-PLAQUE ,OLD-TECH-MUSEUM>)
	       (<L? ,YEAR ,YEAR-PRESENT>
		<COND (<NOT ,CLUMSY-ROBBERY>
		       <MOVE ,TIME-MACHINE ,MID-TECH-MUSEUM>)>
		<MOVE ,SPINNER ,MID-TECH-MUSEUM>
		<MOVE ,PRESSURIZER ,MID-TECH-MUSEUM>
		<MOVE ,TECH-PLAQUE ,MID-TECH-MUSEUM>
		<MOVE ,CAGE ,MID-JEWEL-ROOM>)
	       (T
		<MOVE ,TIME-MACHINE ,TECH-MUSEUM>
		<MOVE ,SPINNER ,TECH-MUSEUM>
		<MOVE ,PRESSURIZER ,TECH-MUSEUM>
		<MOVE ,TECH-PLAQUE ,TECH-MUSEUM>
		<MOVE ,CAGE ,JEWEL-ROOM>)>
	 <COND (<OR ,CLUMSY-ROBBERY
		    <NOT <EQUAL? ,HERE ,TECH-MUSEUM
				 ,MID-TECH-MUSEUM
				 ,OLD-TECH-MUSEUM>>>
		<COND (<NOT .SNAP>
		       <TELL
%<TRAD "Ti accorgi che la macchina d'oro è scomparsa!" "You notice that the golden machine has disappeared!"> CR>)>)
	       (T <MOVE ,WINNER ,TIME-MACHINE>)>
	 <COND (,CLUMSY-ROBBERY <REMOVE ,TIME-MACHINE>)>
	 <RTRUE>>

<ROUTINE MOVE-TM-OBJECTS ("AUX" F (MFLG <>) (WFLG <>) N)
	 <SET F <FIRST? ,TIME-MACHINE>>
	 <COND (.F
	        <REPEAT ()
			<COND (<OR <EQUAL? .F ,TM-DIAL ,TM-SEAT ,TM-BUTTON>
				   <EQUAL? .F ,PLAYER>> T)
			      (<NOT .MFLG>
			       <SET MFLG T>
			       <TELL
%<TRAD "Ti accorgi che tutto quello che c'era nella macchina è sparito" "You notice that everything in the machine is gone">>)>
			<SET N <NEXT? .F>>
			<COND (<NOT <EQUAL? .F ,TM-DIAL ,TM-SEAT ,TM-BUTTON>>
			       <MOVE .F ,HERE>)>
			<SET F .N>
			<COND (<NOT .F> <RETURN>)>>)>
	 <SET F <FIRST? ,WINNER>>
	 <COND (.F
		<REPEAT ()
			<COND (<NOT .WFLG>
			       <SET WFLG T>
			       <COND (.MFLG
				      <TELL %<TRAD ": anzi, a pensarci bene, è svanito anche tutto quello che avevi in mano" ": come to mention
it, everything you were holding has vanished too">>)
				     (T <TELL
%<TRAD "Ti accorgi che tutto quello che avevi con te è sparito" "You notice that everything you were holding is gone">>)>)>
			<SET N <NEXT? .F>>
			<MOVE .F ,HERE>
			<SET F .N>
			<COND (<NOT .F> <RETURN>)>>)>
	 <COND (<OR .MFLG .WFLG> <TELL "!" CR>)>>

<ROUTINE GUARDS-KILL ()
	 <TELL <PICK-ONE ,GUARD-KILLERS> CR>
	 <REALLY-DEAD " ">>

<GLOBAL GUARD-KILLERS <LTABLE 0
%<TRAD "ti ritrovi circondato da guardie armate fino ai denti, che sembrano sgomente per la tua presenza. Una di loro, dal quoziente d'intelligenza di forse 15, punta verso di te uno strano arnese simile a una cialda, e tutto diventa nero." "you are surrounded by heavily armed guards who seem awed by your presence.
One, whose IQ might be 15, aims a strange waffle-like
instrument in your direction and all goes black.">
%<TRAD "ti trovi davanti un mucchio di gente dall'aria particolarmente stupida, vestita con uniformi bizzarre, che ti punta contro degli oggetti simili a cialde. Uno gira la sua cialda e tu ti accasci a terra, morto." "you are confronted with many particularly stupid-looking
people dressed in peculiar uniforms and pointing waffle-like objects in
your direction. One twists his waffle and you slump
to the ground, dead.">
%<TRAD "vedi una fila di militari che, se l'apparenza non inganna, hanno l'intelligenza complessiva di un pompelmo acerbo. Uno di loro ti punta contro un arnese a forma di cialda e tu ti senti intorpidito, poi paralizzato, poi morto." "you see a row of military people who, if appearances do not
deceive, have the cumulative intelligence of an unripe grapefruit. One
of them aims a waffle-shaped implement in your direction and you become numb
and then paralyzed and then dead.">>>

<ROUTINE FLATHEAD-SENTENCE ()
	 <REALLY-DEAD %<TRAD "Parla a voce altissima, assordando quasi il povero funzionario che ha il compito di far eseguire i suoi ordini. \"Aha! Un ladro! Non vi avevo detto che ci voleva più sorveglianza? E invece no! Tutti a dire che la mia idea di costruire il museo sotto tre chilometri di montagna e circondarlo con centocinquanta metri d'acciaio era poco pratica! E ora, che ne facciamo di questo... intruso? Ci sono! Costruiremo una fortezza colossale sulla cima della montagna più alta, con una sola scala a pioli, stretta, che sale per migliaia di metri fino in vetta. E lì resterà per il resto dei suoi giorni!\" Il suo assistente, ormai rassegnato, esita. \"Vostra Signoria non trova che il piano sia un po', ecco, un po' esagerato?\" Testapiatta ci riflette per un secondo. \"No, non direi\" risponde, e ti portano via. Qualche anno dopo la tua prigione è pronta. Ti ci rinchiudono, e passi il resto della tua vita nell'infelicità." "He speaks loudly, nearly deafening the poor civil
servant whose duty it is to see that his wishes are carried out. \"Aha! A
thief! Didn't I tell you that we needed more security! But, no! You all
said my idea to build the museum under two miles of mountain and surrounded
by five hundred feet of steel was impractical! Now, what to do with this ...
intruder? I have it! We'll build a tremendous fortress on the highest mountain
peak, with one narrow ladder stretching thousands of feet to the pinnacle.
There he will stay for the rest of his life!\" His brow-beaten assistant
hesitates. \"Don't you think, Your Lordship, that your plan is a bit, well,
a bit much?\" Flathead gives it a second's thought. \"No, not really.\" he
says, and you are led away. A few years later, your prison is finished. You
are taken there, and spend the rest of your life in misery.">>>

<ROUTINE REALLY-DEAD (STR)
	 <TELL .STR %<TRAD "||****  Sei morto  ****||" "|
|
****  You have died  ****|
|
">>
	 <FINISH>>

<GLOBAL FLATHEAD-HEARD <>>

<GLOBAL RING-STOLEN <>>
<GLOBAL CLUMSY-ROBBERY <>>
<GLOBAL MYSTERY <>>

<GLOBAL GUARDS-PRESENT T>

<ROUTINE HEAR-FLATHEAD ()
	 <SETG FLATHEAD-HEARD T>
	 <TELL
%<TRAD "Fra le altre, fuori dalla stanza, si distingue una voce particolarmente forte e sgradevole. \"Bello! Molto bello! Poca sorveglianza, ma molto bello! Ora, Lord Feepness, stammi a sentire! Stavo pensando che quello che ci serve è una diga, una diga immensa per controllare il Fiume Frigido, con migliaia di paratoie. La chiameremo... Diga di Contenimento n. 2. No, non va bene. Aha! Diga di Contenimento n. 3.\" \"Perdonate, mio Signore, ma non sarebbe un tantino eccessivo?\" \"Sciocchezze! E ora lascia che ti racconti la mia idea di svuotare i vulcani...\" Con queste parole le voci si perdono nel nulla." "One particularly loud and grating voice can be heard above the
others outside the room. \"Very nice! Very nice! Not enough security, but
very nice! Now, Lord Feepness, pay attention! I've been thinking that what
we need is a dam, a tremendous dam to control the Frigid River, with
thousands of gates. We shall call it ... Flood Control Dam #2. No, not
quite right. Aha! Flood Control Dam #3.\" \"Pardon me, my Lord, but wouldn't
that be just a tad excessive?\" \"Nonsense! Now, let me tell you my idea for
hollowing out volcanoes...\" With that, the voices trail out nothingness."> CR>>

<ROUTINE OLD-TECH-MUSEUM-F (RARG)
	 <COND (<AND <==? .RARG ,M-LOOK> <==? ,HERE ,OLD-JEWEL-ROOM>>
		<TELL
%<TRAD "Sei in una sala dal soffitto alto, al centro della quale c'è un piedistallo che " "You are in a high-ceilinged chamber, in the center of which
is a pedestal which ">>
		<COND (<NOT ,RING-STOLEN>
		       <TELL %<TRAD "è destinato a ospitare i Gioielli della Corona del Grande Impero Sotterraneo: un pugnale ingioiellato, un anello d'oro e lo scettro reale." "is the intended home of the Crown
Jewels of the Great Underground Empire: a jewelled knife, a golden ring, and
the royal sceptre.">>
		       <COND (<OR <NOT <IN? ,SCEPTRE ,PEDESTAL>>
				  <NOT <IN? ,RING ,PEDESTAL>>
				  <NOT <IN? ,JEWELLED-KNIFE ,PEDESTAL>>>
			      <TELL
%<TRAD " Non tutti i gioielli, però, sono al loro posto." " Not all of the jewels are in place, however.">>)>)
		      (T <TELL %<TRAD "è vuoto." "is bare.">>)>
		<TELL %<TRAD " A quanto pare, la stanza non è ancora finita." "
The room is, by appearances, unfinished."> CR>
		<COND (,GUARDS-PRESENT
		       <TELL ,HEAR-VOICES CR>)>
		<RTRUE>)
	       (<==? .RARG ,M-LOOK>
		<COND (<==? ,HERE ,OLD-TECH-MUSEUM>
		       <TELL
%<TRAD "Sei in una grande stanza non ancora finita, probabilmente destinata a far parte del Museo Reale." "You are in a large, unfinished room, probably intended to be a
part of the Royal Museum."> CR>)
		      (T
		       <TELL
%<TRAD "Questo sembra un ingresso non ancora finito del Museo Reale. Ci sono porte a est e a nord, e a sud una scala che non porta da nessuna parte. A ovest una pesante porta di ferro è chiusa a chiave." "This appears to be an unfinished entranceway to the Royal Museum. There are
doors to the east and north, and a blind stairway to the south. A heavy iron
door to the west is closed and locked."> CR>)>
		<COND (,GUARDS-PRESENT
		       <TELL ,HEAR-VOICES CR>)>
		<RTRUE>)
	       (<AND <==? .RARG ,M-END>
		     <NOT ,FLATHEAD-HEARD>
		     ,GUARDS-PRESENT
		     <PROB 6>>
		<HEAR-FLATHEAD>)
	       (<AND <==? .RARG ,M-ENTER> ,GUARDS-PRESENT>
		<ENABLE <QUEUE I-GUARDS-LEAVE <+ 3 <RANDOM 12>>>>)
	       (<AND <==? .RARG ,M-BEG>
		     <VERB? OPEN>
		     <EQUAL? ,PRSO ,WOODEN-DOOR ,JEWEL-DOOR>
		     ,GUARDS-PRESENT>
		<TELL
%<TRAD "Apri la porta appena uno spiraglio e vedi decine di funzionari armati. La richiudi in fretta: ti ucciderebbero all'istante se uscissi dalla stanza." "You open the door ever so slightly and see dozens of armed officials.
You shut the door quickly, realizing that you would be killed
in an instant if you left the room."> CR>)
	       (<AND <==? .RARG ,M-BEG> ,GUARDS-PRESENT <PROB 3>>
		<GUARD-CAUGHT>)>>

<GLOBAL HEAR-VOICES
%<TRAD "Attraverso la porta senti delle voci che, dal suono, appartengono a militari o poliziotti." "Through the door you can hear voices which, from their
sound, belong to military or police personnel.">>

<ROUTINE I-GUARDS-LEAVE ()
	 <SETG GUARDS-PRESENT <>>
	 <TELL
%<TRAD "Da fuori della porta senti le guardie che si allontanano a passo di marcia, e le voci che svaniscono. Dopo qualche istante, uno schianto fragoroso segnala la chiusura di quella che dev'essere una porta enorme. Poi, silenzio." "You hear, from outside the door, guards marching away, their voices fading.
After a few moments, a booming crash signals the close of what must be a
tremendous door. Then there is silence."> CR>>

<ROUTINE GUARD-CAUGHT ()
	 <REALLY-DEAD
%<TRAD "Una guardia dall'aria particolarmente malvagia entra nella stanza e ti vede. Digrigna i denti in modo sgradevole, tira fuori una cialda dall'uniforme e ti vaporizza con un gesto del dito." "A particularly vicious-looking guard enters the room and sees you.
He grinds his teeth unpleasantly, pulls a waffle out of his
garment, and vaporizes you with a flick of his finger.">>>

<OBJECT ROBOT
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "robot" "robot">)
	(SYNONYM ROBOT DEVICE %<ITA DISPOSITIVO>)
	(ACTION ROBOT-F)>

<ROUTINE ROBOT-F ()
	 <COND (<VERB? FOLLOW>
		<TELL %<TRAD "È stato svelto, e si è chiuso la porta alle spalle." "It moved quickly and left the door closed."> CR>)
	       (T <TELL %<TRAD "Qui non c'è nessun robot." "There is no robot here."> CR>)>>

<ROUTINE JEWEL-ROOM-F (RARG)
	 <COND (<AND <==? .RARG ,M-END>
		     <IN? ,TIME-MACHINE ,HERE>
		     <PROB 4>>
		<TELL
%<TRAD "Uno strano congegno simile a un robot entra scivolando, spolverando il pavimento al suo passaggio. La testa ruota per un momento mentre esamina la macchina. \"Vergogna. Vergogna\" dice con voce metallica. \"Qualcuno ha di nuovo toccato le macchine.\" Sei occhietti meccanici si fissano su di te, mentre il robot solleva la macchina d'oro. \"Giù le mani, avventuriero!\" dice uscendo dalla stanza, e si chiude la porta alle spalle." "An odd robot-like device glides in, dusting the floor as it moves. Its
head gyrates briefly as it scans the machine. \"Shame. Shame,\"
it says, rather tinnily. \"Someone has been tampering with the machines
again.\" Six beady mechanical eyes focus on you as the robot picks up the
gold machine. \"Hands off, adventurer!\" it says as it leaves the
room, closing the door behind it."> CR>
		<FCLEAR ,JEWEL-DOOR ,OPENBIT>
		<FCLEAR ,WOODEN-DOOR ,OPENBIT>
		<MOVE ,TIME-MACHINE ,TECH-MUSEUM>)
	       (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in una sala dal soffitto alto" "You are in a high-ceilinged chamber">>
		<COND (<NOT <FSET? ,CAGE ,INVISIBLE>>
		       <TELL %<TRAD ", al centro della quale c'è un'alta gabbia rotonda d'acciaio, ben chiusa a chiave. Al centro della gabbia, su un piedistallo, sono posati i Gioielli della Corona del Grande Impero Sotterraneo: uno scettro, un pugnale ingioiellato e un anello d'oro. Sulla gabbia c'è una piccola targa di bronzo, ormai annerita." " in the middle of which
sits a tall, round steel cage, which is securely locked. In the
middle of the cage is a pedestal on which sit the Crown Jewels
of the Great Underground Empire: a sceptre, a jewelled knife, and a golden
ring. A small bronze plaque, now tarnished, is on the cage."> CR>)
		      (T
		       <TELL %<TRAD ", al centro della quale c'è un piedistallo vuoto. La stanza non è finita e niente indica a cosa dovesse servire. A una parete è fissata una piccola targa." " in the middle of which is a bare
pedestal. The room is unfinished with no
indication of its purpose. A small plaque is fastened to a wall."> CR>)>)>>

;"You can take the jewels in YEAR-BUILT; otherwise, it is enclosed.
  If you take it, YEAR-CLOSED is updated to YEAR-CAGED (history changes)"

<ROUTINE CROWN-JEWELS-F ()
	 <COND (<VERB? TAKE>
		<COND (<HELD? ,PRSO> <RFALSE>)
		      (<OR <==? ,YEAR ,YEAR-BUILT>
			   <FSET? ,CAGE ,INVISIBLE>>
		       <FCLEAR ,PRSO ,NDESCBIT>
		       <RFALSE>)
		      (T
		       <TELL
%<TRAD "I gioielli sono dentro una gabbia chiusa a chiave." "The jewels are inside a locked cage."> CR>)>)
	       (<AND <VERB? PUT>
		     <==? ,PRSI ,PEDESTAL>
		     <IN? ,PRSO ,WINNER>>
		%<TRAD '<TELL "Ora " THE ,PRSO " " <SP ,PRSO "è" "sono"> " sul piedistallo." CR> '<TELL "The " D ,PRSO " is now resting on the pedestal." CR>>
		<MOVE ,PRSO ,PEDESTAL>
		<FSET ,PRSO ,NDESCBIT>
		<RTRUE>)
	       (<AND <VERB? PUT> <NOT <HELD? ,PRSO>>>
		%<TRAD '<TELL "Non hai " THE ,PRSO " con te." CR> '<TELL "You don't have the " D ,PRSO "." CR>>)>>
		
<ROUTINE TECH-MUSEUM-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<COND (<FSET? ,CAGE ,INVISIBLE>
		       <DDESC
%<TRAD "Questa è un'esposizione della tecnologia dell'Impero. A sud una porta di legno è " "This is an exhibit of Empire technology. A wooden door to the
south is "> ,WOODEN-DOOR ".">)
		      (T
		       <DDESC
%<TRAD "Questa è una grande sala che ospitava le collezioni tecnologiche del Grande Impero Sotterraneo. A sud una porta è " "This is a large hall which hosted the technological exhibits of the
Great Underground Empire. A door to the south is ">
,WOODEN-DOOR ".">)>)>>
		      
<ROUTINE PLAQUE-F ()
	 <COND (<VERB? EXAMINE READ>
		<COND (,RING-STOLEN
		       <TELL
%<TRAD "La targa spiega che questa stanza avrebbe dovuto ospitare i Gioielli della Corona dell'Impero. Tuttavia, dopo la misteriosa scomparsa di un anello di valore inestimabile durante le ultime fasi della costruzione, Lord Testapiatta decise di sistemare gli altri gioielli in un luogo più sicuro. È interessante notare che il suo bene più prezioso, una corona incredibilmente pacchiana, lo mise in una cassaforte chiusa a chiave, dentro un vulcano svuotato apposta." "The plaque explains that this room was to be the home of the Crown Jewels
of the Empire. However, following the unexplained disappearance of a
priceless ring during the final stages of construction, Lord Flathead
decided to place the remaining jewels in a safer location.
Interestingly, he placed his most prized possesion, an incredibly gaudy
crown, in a locked safe in a volcano specifically hollowed out for that
purpose."> CR>
		       <RTRUE>)>
		<FIXED-FONT-ON>
		<TELL
%<TRAD "|     Gioielli della Corona||     Donati al Museo Reale|      dal Benevolo Signore||     STOLTONIO TESTAPIATTA||          Inaugurato|         * 777 GIS *" "|
         Crown Jewels|
|
  Presented To The Royal Museum|
      By His Gracious Lord|
|
        DIMWIT FLATHEAD|
|
          Dedicated|
         * 777 GUE *">>
		<FIXED-FONT-OFF>
		<COND (,CLUMSY-ROBBERY
		       <TELL CR CR
%<TRAD "Sotto la targa, in caratteri piccoli, si racconta di un maldestro tentativo di rubare i gioielli con una macchina del tempo del Museo della Tecnologia, che con sorpresa dei curatori non era affatto un modello non funzionante. Dopo il tentativo, la macchina fu tolta dall'esposizione." "Underneath the plaque, in small lettering, is a description of a clumsy
attempt to steal the jewels using a time machine from the Technological
Museum which the curators were surprised to discover was not a nonworking
model. After the attempt, the machine was removed from the exhibit.">>)
		      (,MYSTERY
		       <TELL CR CR
%<TRAD "Sotto la targa, in caratteri piccoli, si racconta di un fatto misterioso avvenuto durante le ultime fasi della costruzione del Museo: alcuni dei gioielli della corona furono trovati fuori posto. Per fortuna non mancava niente. Il mistero non fu mai risolto e il museo venne inaugurato, nonostante le proteste di Lord Testapiatta, secondo cui la sorveglianza era troppo scarsa." "Underneath the plaque, in small lettering, is a description of
a mysterious happening during the final stages of construction of
the Museum, in which some of the crown jewels were found displaced
from their proper positions. Fortunately, nothing was missing.
The mystery was never solved and the museum was opened despite the objections
of Lord Flathead that security was too lax.">>)>
		<CRLF>
		<RTRUE>)>>

<ROUTINE WOODEN-DOOR-F ()
	 <COND (<AND <VERB? LISTEN> ,GUARDS-PRESENT>
		<PERFORM ,V?LISTEN ,VOICES>
		<RTRUE>)
	       (<AND <VERB? KNOCK> ,GUARDS-PRESENT>
		<TELL
%<TRAD "Ti rendi conto che attirare l'attenzione su di te sarebbe fatale." "You realize that calling attention to yourself would be fatal."> CR>)>>

<ROUTINE JEWEL-DOOR-F ()
	 <COND (<AND <VERB? KNOCK> ,GUARDS-PRESENT>
	        <PERFORM ,V?KNOCK ,WOODEN-DOOR>
		<RTRUE>)
	       (<VERB? OPEN UNLOCK>
		<COND (<FSET? ,JEWEL-DOOR ,OPENBIT>
		       <TELL %<TRAD "È già aperta." "It is already open."> CR>)
		      (<AND <==? ,YEAR ,YEAR-BUILT>
			    <==? ,HERE ,OLD-MUSEUM-ENTRANCE>>
		       <TELL
%<TRAD "La porta è chiusa a chiave, probabilmente dalle guardie mentre uscivano." "The door is locked, probably by the guards on their way out."> CR>)
		      (T
		       <TELL %<TRAD "Ora la porta è aperta." "The door is now open."> CR>
		       <FSET ,JEWEL-DOOR ,OPENBIT>)>)>>
		

<ROUTINE CAGE-F ()
	 <COND (<VERB? OPEN> <TELL %<TRAD "La gabbia è chiusa a chiave." "The cage is locked."> CR>)
	       (<VERB? CLOSE> <TELL %<TRAD "La gabbia è già chiusa." "The cage is already closed."> CR>)>>

<ROUTINE VOICES-F ()
	 <COND (<AND ,GUARDS-PRESENT <==? ,YEAR ,YEAR-BUILT>>
		<TELL
%<TRAD "Le voci arrivano smorzate dalla porta, che (per tua fortuna) vi separa. Sembrano prese da un'accesa discussione. L'argomento: " "The voices are muffled by the door which (fortunately for you) separates
you. They seem to be in heated debate on the topic of
">>
		<TELL <PICK-ONE ,BLATHER> "." CR>)
	       (T <TELL %<TRAD "Adesso senti anche le voci?" "Are you hearing things now?"> CR>)>>

<GLOBAL BLATHER
	<LTABLE 0
		%<TRAD "le paghe delle guardie" "wage scales for guards">
		%<TRAD "la natura eccessiva del Governo Reale" "the excessive nature of the Royal Government">
		%<TRAD "il Puzzle Reale di prossima costruzione" "the soon to be constructed Royal Puzzle">
		%<TRAD "il modo corretto di giustiziare gli intrusi" "the proper way to execute trespassers">
		%<TRAD "la tortura dei ladri" "torturing thieves">
		%<TRAD "la messa al bando dello Stregone di Frobozz" "the banishment of the Wizard of Frobozz">>>

<ROUTINE MUSEUM-PIECES ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-OBJDESC>
		<COND (<==? ,DESC-OBJECT ,SPINNER>
		       <RTRUE>)>
		<TELL
%<TRAD "Da un lato della stanza c'è una strana macchina grigia, che ricorda un po' un'asciugatrice. Dall'altro lato c'è una macchina nera dall'aria potente, un groviglio fitto di fili, tubi e motori.|Vicino alla porta è appesa una targa." "A strange grey machine, shaped somewhat like a clothes dryer, is on one side
of the room. On the other side of the hall is a powerful-looking black
machine, a tight tangle of wires, pipes, and motors.|
A plaque is mounted near the door.">>
		<COND (<L? ,YEAR ,YEAR-CLOSED>
		       <TELL
%<TRAD " La macchina grigia, a quanto pare, è un Pressurizzatore Magico Frobozz, usato nelle miniere di carbone dell'Impero. La macchina nera è un Girastanze Magico Frobozz. La macchina d'oro è chiamata Temporizzatore. Sono tutti modelli non funzionanti donati dal presidente della Frobozzco, John D. Testapiatta." " The grey machine, it turns out, is a Frobozz
Magic Pressurizer, used in the coal mines of the Empire. The black machine is
a Frobozz Magic Room Spinner. The golden machine is referred to as a
Temporizer. All are nonworking models donated by Frobozzco president John
D. Flathead."> CR>)
		      (T <TELL
%<TRAD " La scritta però è sbiadita e non si riesce a leggere. Le due macchine sembrano in cattivo stato, con parecchie chiazze di ruggine." " The writing is faded, however, and cannot be
made out clearly. The two machines seem to be in bad shape, rusting in many
spots."> CR>)>)
	       (<VERB? TAKE MOVE>
		<TELL %<TRAD "È massiccia, e non si riesce nemmeno a spostarla." "It's massive and cannot even be moved."> CR>)
	       (<VERB? PUSH PUSH-TO>
		<TELL %<TRAD "È troppo pesante da spingere." "It's too heavy to be pushed."> CR>)
	       (<VERB? MUNG>
		<TELL %<TRAD "Sembra del tutto indistruttibile." "It seems quite indestructible."> CR>)
	       (<AND <VERB? PUT>
		     <EQUAL? ,PRSI ,SPINNER ,PRESSURIZER>>
		<TELL %<TRAD "Lì non c'è un posto adatto per metterci qualcosa." "There's no good place to put anything there."> CR>)>>

<ROUTINE TECH-PLAQUE-F ()
	 <COND (<VERB? TAKE>
		<TELL %<TRAD "È imbullonata alla parete." "It's bolted to the wall."> CR>)
	       (<VERB? EXAMINE READ>
		<COND (<L? ,YEAR ,YEAR-CLOSED>
		       <TELL
%<TRAD "La targa si limita a dire che macchine sono e chi le ha donate. Sono modelli non funzionanti di macchinari d'avanguardia già esistenti." "The plaque merely identifies the machines and names their donor. They are
nonworking models of existing state-of-the-art machinery."> CR>)
		      (T <TELL %<TRAD "Le parole non si riescono a leggere." "The words cannot be made out."> CR>)>)>>

<ROUTINE PEDESTAL-F ()
	 <COND (<VERB? EXAMINE LOOK-ON>
		<COND (<FIRST? ,PEDESTAL>
		       <TELL
%<TRAD "Sul piedistallo ci sono i Gioielli Reali." "The Royal Jewels are on the pedestal."> CR>)>)
	       (<AND <VERB? PUT PUT-ON TAKE> <NOT <FSET? ,CAGE ,INVISIBLE>>>
		<TELL %<TRAD "Attraverso la gabbia non ci arrivi." "You can't reach it through the cage."> CR>)>>

\

"old SHADOW.ZIL"

<ROOM CREEPY-CRAWL
      (IN ROOMS)
      (DESC %<TRAD "Cunicolo sinistro" "Creepy Crawl">)
      (LDESC
%<TRAD "Sei in un cunicolo buio e piuttosto sinistro, da cui partono passaggi verso nord, est, sud e sud-ovest." "You are in a dark and quite creepy crawlway with passages leaving to the
north, east, south, and southwest.">)
      (FLAGS RLANDBIT)
      (NORTH TO JUNCTION)
      (SOUTH TO FOGGY-ROOM)
      (SW TO SHADOW-1)
      (EAST TO TIGHT-SQUEEZE)
      (ACTION CREEPY-CRAWL-F)>

<ROOM SHADOW-1
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei all'estremità est di un paesaggio buio e monotono di basse colline. A est e a sud-est dei sentieri rientrano nella roccia." "You are at the eastern end of a dark, featureless landscape of shallow
hills. Paths to the east and southeast reenter the rock.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (NE %<TRAD "Imponenti pareti di roccia ti sbarrano la strada." "Towering walls of rock bar your way.">)
      (NORTH %<TRAD "Imponenti pareti di roccia ti sbarrano la strada." "Towering walls of rock bar your way.">)
      (SOUTH TO SHADOW-5)
      (EAST TO CREEPY-CRAWL)
      (NW TO SHADOW-2)
      (WEST TO SHADOW-3)
      (SW TO SHADOW-4)
      (SE TO FOGGY-ROOM)>

<ROOM SHADOW-2
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei in una terra d'ombra fatta di basse colline ondulate che si estendono a ovest e a sud. A nord la terra è delimitata da un massiccio muro di pietra. Antico e consumato dalle intemperie, in un punto il muro si è sgretolato abbastanza da lasciar passare." "You are in a shadowy land of low, rolling hills stretching out to the west
and south. The land is bordered to the north by a massive stone wall.
Ancient and weathered, the wall has crumbled enough at one point to permit
passage.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (NE %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks the way.">)
      (NORTH TO CLEARING)
      (NW %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks the way.">)
      (SE TO SHADOW-1)
      (SW TO SHADOW-7)
      (SOUTH TO SHADOW-3)
      (WEST TO SHADOW-8)
      (EAST TO SHADOW-1)
      (GLOBAL RUBBLE STONE-WALL)>

<ROOM SHADOW-3
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei in una terra buia e piena d'ombre. Tutt'intorno ci sono dolci colline e ombre inquietanti. In alto, molto lontano, avvolto nella nebbia, distingui appena il soffitto dell'enorme caverna che sovrasta tutta questa terra." "You are in a dark and shadowy land. All around you are gentle hills and
eerie shadows. Far above, shrouded in mist, you can barely make out the
ceiling of the enormous cavern that spans this entire land.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (PSEUDO "MIST" MIST-PSEUDO %<ITA "NEBBIA" MIST-PSEUDO "FOSCHIA" MIST-PSEUDO>)
      (NW TO SHADOW-8)
      (NE TO SHADOW-1)
      (SE TO SHADOW-1)
      (SW TO SHADOW-6)
      (NORTH TO SHADOW-2)
      (SOUTH TO SHADOW-4)
      (WEST TO SHADOW-7)
      (EAST TO SHADOW-1)>

<ROOM SHADOW-4
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei in una terra di colline ondulate, di un buio minaccioso. Verso sud il terreno si fa più molle." "You are in an ominously dark land of rolling hills. The ground becomes
softer to the south.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (NORTH TO SHADOW-3)
      (EAST TO SHADOW-1)
      (NE TO SHADOW-1)
      (SE TO SHADOW-5)
      (SOUTH TO SHADOW-5)
      (SW %<TRAD "In quella direzione il terreno è troppo molle per camminarci." "The ground becomes too soft to walk on in that direction.">)
      (WEST TO SHADOW-6)
      (NW TO SHADOW-7)>

<ROOM SHADOW-5
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei all'estremità sud di una terra d'ombra. Qui il terreno è molto molle, e la zona è circondata quasi da ogni lato dalle sabbie mobili. A nord ci sono delle basse colline." "You are at the southern end of a shadowy land. The ground here is quite
soft, and the area is surrounded by quicksand on most sides. North of here
is a terrain of shallow hills.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (PSEUDO %<VERSION? (ZIP "QUICKS") (T "QUICKSAND")> QUICKSAND-PSEUDO %<ITA "SABBIE" QUICKSAND-PSEUDO "SABBIA" QUICKSAND-PSEUDO>)
      (NORTH TO SHADOW-4)
      (NW TO SHADOW-6)
      (NE TO SHADOW-1)
      (SE %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (WEST %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (SOUTH %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (SW %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (EAST %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)>

<ROOM SHADOW-6
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei vicino all'estremità sud della terra delle ombre. Qui il terreno è molle e spugnoso, e verso sud diventa sabbie mobili. A nord e a est ci sono dolci colline ondulate. Una leggera brezza di mare sale da un sentiero ripido a ovest." "You are near the southern end of the land of shadow. The ground here is
soft and spongy, and it becomes quicksand to the south. North and east of here
are gentle, rolling hills. A gentle sea breeze wafts over a steeply sloping
path to the west.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (NORTH TO SHADOW-7)
      (NW TO FLATHEAD-OCEAN)
      (WEST TO FLATHEAD-OCEAN)
      (DOWN TO FLATHEAD-OCEAN)
      (SE TO SHADOW-5)
      (EAST TO SHADOW-4)
      (NE TO SHADOW-3)
      (SOUTH %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (SW %<TRAD "In quella direzione le sabbie mobili impediscono di passare." "The quicksand prevents movement in that direction.">)
      (PSEUDO %<VERSION? (ZIP "QUICKS") (T "QUICKSAND")> QUICKSAND-PSEUDO %<ITA "SABBIE" QUICKSAND-PSEUDO "SABBIA" QUICKSAND-PSEUDO>)>

<ROOM SHADOW-7
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei in una terra di ombre scure e basse colline, che si estendono in ogni direzione. A ovest il terreno scende bruscamente." "You are in a land of dark shadows and shallow hills, which stretch out in all
directions. To the west, the land dips sharply.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (NE TO SHADOW-2)
      (EAST TO SHADOW-3)
      (SE TO SHADOW-4)
      (SOUTH TO SHADOW-6)
      (NORTH TO SHADOW-8)
      (DOWN TO FLATHEAD-OCEAN)
      (NW TO FLATHEAD-OCEAN)
      (WEST TO FLATHEAD-OCEAN)
      (SW TO FLATHEAD-OCEAN)>

<ROOM SHADOW-8
      (IN ROOMS)
      (DESC %<TRAD "Terra delle Ombre" "Land of Shadow">)
      (LDESC
%<TRAD "Sei in cima a una ripida scogliera, e guardi verso ovest su un vasto oceano. Molto più in basso, la risacca batte su una spiaggia sabbiosa. A sud e a est ci sono colline ondulate piene di ombre inquietanti. Un sentiero scavato nella parete della scogliera scende verso la spiaggia. A nord c'è un alto muro di pietra, che finisce sull'orlo della scogliera. È evidente che fu costruito molto tempo fa, e proprio a nord c'è un punto in cui si potrebbero scavalcare le macerie del muro in rovina." "You are standing atop a steep cliff, looking west over a vast ocean.
Far below, the surf pounds at a sandy beach. To the south and east are
rolling hills filled with eerie shadows. A path cut into the face of the
cliff descends toward the beach. To the north is a tall stone wall,
which ends at the cliff edge. It was obviously built long ago, and
directly north is a spot where you could climb over the rubble of the
decaying wall.">)
      (FLAGS RLANDBIT)
      (ACTION SHADOW-ROOMS)
      (SOUTH TO SHADOW-7)
      (EAST TO SHADOW-2)
      (SE TO SHADOW-3)
      (SW TO FLATHEAD-OCEAN)
      (WEST TO FLATHEAD-OCEAN)
      (NE %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks the way.">)
      (NW %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks the way.">)
      (DOWN TO FLATHEAD-OCEAN)
      (NORTH TO CLIFF)
      (GLOBAL RUBBLE STONE-WALL)>

<ROOM FLATHEAD-OCEAN
      (IN ROOMS)
      (DESC %<TRAD "Oceano Testapiatta" "Flathead Ocean">)
      (FLAGS RLANDBIT ONBIT)
      (NORTH TO CLIFF-BASE)
      (ENTER %<TRAD "Tra scogli, vento e onde, non dureresti un minuto." "Between the rocks, wind, and waves, you wouldn't last a minute.">)
      (WEST %<TRAD "Tra scogli, vento e onde, non dureresti un minuto." "Between the rocks, wind, and waves, you wouldn't last a minute.">)
      (SW %<TRAD "Tra scogli, vento e onde, non dureresti un minuto." "Between the rocks, wind, and waves, you wouldn't last a minute.">)
      (NW %<TRAD "Tra scogli, vento e onde, non dureresti un minuto." "Between the rocks, wind, and waves, you wouldn't last a minute.">)
      (ACTION FLATHEAD-OCEAN-F)
      (SE TO SHADOW-6)
      (NE TO SHADOW-8)
      (EAST TO SHADOW-7)
      (SOUTH %<TRAD "Qui le sabbie mobili impediscono di passare." "The quicksand prevents movement here.">)
      (PSEUDO %<VERSION? (ZIP "QUICKS") (T "QUICKSAND")> QUICKSAND-PSEUDO "MIST" MIST-PSEUDO %<ITA "SABBIE" QUICKSAND-PSEUDO "SABBIA" QUICKSAND-PSEUDO "NEBBIA" MIST-PSEUDO "FOSCHIA" MIST-PSEUDO>)>

<OBJECT SHADOW
	(DESC %<TRAD "figura incappucciata" "hooded figure">)
	(SYNONYM SHADOW FIGURE MAN WOMAN %<ITA FIGURA OMBRA PERSONA UOMO DONNA>)
	(ADJECTIVE HOODED CLOAKED %<ITA INCAPPUCCIATA>)
	(FLAGS ACTORBIT TRANSBIT CONTBIT OPENBIT %<ITA FEMBIT>)
	(ACTION SHADOW-F)
	(DESCFCN SHADOW-F)>

<OBJECT HOOD
	(IN SHADOW)
	(DESC %<TRAD "cappuccio" "hood">)
	(SYNONYM HOOD %<ITA CAPPUCCIO>)
	(FLAGS NDESCBIT TRYTAKEBIT TAKEBIT WEARBIT)
	(ACTION HOOD-F)>

<OBJECT CLOAK
	(IN SHADOW)
	(DESC %<TRAD "mantello" "cloak">)
	(SYNONYM CLOAK %<ITA MANTELLO>)
	(FLAGS NDESCBIT TRYTAKEBIT TAKEBIT WEARBIT)
	(ACTION CLOAK-F)>
	
<GLOBAL DIRS
	<LTABLE P?NORTH %<TRAD "nord" "north"> P?SOUTH %<TRAD "sud" "south"> P?EAST %<TRAD "est" "east"> P?WEST %<TRAD "ovest" "west">
		P?NW %<TRAD "nord-ovest" "northwest"> P?NE %<TRAD "nord-est" "northeast"> P?SE %<TRAD "sud-est" "southeast">
		P?SW %<TRAD "sud-ovest" "southwest"> P?UP %<TRAD "le scale" "stairs"> P?DOWN %<TRAD "le scale" "stairs">>>

<GLOBAL DIR-TBL <TABLE 0 0 0 0 0 0 0 0 0 0 0 0>>

<ROUTINE PICK-DIRECTION (RM "AUX" (NXT 0) (CNT 0) (OFFS 0))
	 <REPEAT ()
		 <COND (<==? <SET NXT <NEXTP .RM .NXT>> 0>
			<RETURN>)
		       (<NOT <L? .NXT ,LOW-DIRECTION>>
			<COND (<NOT <EQUAL? .NXT ,P?UP ,P?DOWN>>
			       <SET OFFS <+ .OFFS 1>>
			       <PUT ,DIR-TBL .OFFS .NXT>
			       <SET CNT <+ .CNT 1>>)>)>>
	 <GET ,DIR-TBL <RANDOM .CNT>>>
	
<ROUTINE SHADOW-F ("OPTIONAL" (RARG <>))
	 <COND (<==? .RARG ,M-OBJDESC>
		<COND (<NOT ,BLOCKED-DIR>
		       <SETG BLOCKED-DIR <PICK-DIRECTION ,HERE>>)>
		<TELL
%<TRAD "Una persona con mantello e cappuccio, armata di una spada non diversa dalla tua," "A cloaked and hooded person, carrying a sword not unlike your own,">>
		<COND (<G? ,S-STRENGTH 3>
		       <TELL %<TRAD " sbarra la strada verso " "
is standing blocking the way to the ">>
		       <TELL <LKP ,BLOCKED-DIR ,DIRS> "." CR>)
		      (T <TELL %<TRAD " è qui." "
is here."> CR>)>
		<TELL %<TRAD "La figura incappucciata" "The hooded figure"> <GET ,SHADOW-DIAG ,S-STRENGTH> CR>)
	       (<AND <VERB? GIVE> <==? ,PRSI ,SHADOW>>
		<TELL
%<TRAD "La figura incappucciata non è interessata ai tuoi doni." "The hooded figure isn't interested in your gifts."> CR>)
	       (<HELLO? ,SHADOW>
		<TELL
%<TRAD "La figura incappucciata non risponde alle tue parole." "The hooded figure does not respond to your words."> CR>)
	       (<AND <VERB? ATTACK> <==? ,PRSI ,SWORD>>
		<COND (<NOT ,SHADOW-POINT-2>
		       <SETG SCORE <+ ,SCORE 1>>
		       <SETG SHADOW-POINT-2 T>)>
		<SHADOW-ATTACK>)
	       (<VERB? ATTACK>
		<TELL
%<TRAD "La figura incappucciata ignora il tuo debole attacco." "The hooded figure ignores your feeble attack."> CR>
		<SETG ATTACK-MODE T>
		<ENABLE <QUEUE I-CURE 10>>
		<ENABLE <QUEUE I-SHADOW-REPLY -1>>)>>

<GLOBAL SHADOW-DIAG
	<TABLE
"?"
%<TRAD " sembra gravemente ferita e indifesa." " appears to be badly hurt and defenseless.">
%<TRAD " è ferita, e le forze sembrano venirle meno." " is hurt, and its strength appears to be fading.">
%<TRAD " ha qualche ferita e probabilmente non è in grado di fermarti." " has some wounds and is probably not capable of hindering your movement.">
%<TRAD " ha una ferita leggera, che non ha intaccato la sua forza, all'apparenza grande." " has a light wound which hasn't affected its seemingly great strength.">
%<TRAD " ha una grande forza, forse pari alla tua." " has a great deal of strength, perhaps matching your own.">>>

<GLOBAL P-STRENGTH 5>
<GLOBAL S-STRENGTH 5>

<GLOBAL ATTACK-MODE <>>
<GLOBAL SHADOW-GONE <>>

<ROUTINE I-CURE ()
	 <COND (<NOT <==? ,P-STRENGTH 5>>
		<SETG P-STRENGTH <+ ,P-STRENGTH 1>>)>
	 <COND (<NOT <==? ,S-STRENGTH 5>>
		<SETG S-STRENGTH <+ ,S-STRENGTH 1>>)>
	 <COND (<NOT <==? <+ ,P-STRENGTH ,S-STRENGTH> 10>>
		<QUEUE I-CURE 10>)>
	 <RFALSE>>
		      
<ROUTINE SHADOW-ATTACK ()
	 <COND (<NOT ,ATTACK-MODE>
		<ENABLE <QUEUE I-CURE 10>>
		<SETG ATTACK-MODE T>
		<ENABLE <QUEUE I-SHADOW-REPLY -1>>)>
	 <COND (<PROB <+ <* ,P-STRENGTH 10> 10>>
		<COND (<PROB 85>
		       <SETG S-STRENGTH <- ,S-STRENGTH 1>>
		       <COND (<0? ,S-STRENGTH>
			      <SHADOW-DIES>
			      <RTRUE>)>
		       <TELL <PICK-ONE ,P-HITS> CR>
		       <TELL %<TRAD "La figura" "The figure"> <GET ,SHADOW-DIAG ,S-STRENGTH> CR>)
		      (T
		       <SETG S-STRENGTH <- ,S-STRENGTH 2>>
		       <COND (<0? ,S-STRENGTH> <SETG S-STRENGTH 1>)
			     (<L? ,S-STRENGTH 1>
			      <SHADOW-DIES>
			      <RTRUE>)>
		       <TELL
%<TRAD "Un affondo preciso, e la figura incappucciata è gravemente ferita!" "A sharp thrust and the hooded figure is badly wounded!"> CR>
		       <TELL %<TRAD "La figura" "The figure"> <GET ,SHADOW-DIAG ,S-STRENGTH> CR>)>)
	       (T
		<COND (<L? ,S-STRENGTH 2>
		       <TELL
%<TRAD "La tua avversaria para il colpo con la spada." "Your opponent blocks your attack with its sword."> CR>)
		      (T <TELL <PICK-ONE ,P-MISSES> CR>)>)>>

<GLOBAL P-HITS <LTABLE 0
%<TRAD "Bella parata! La tua spada ferisce la figura incappucciata!" "A good parry! Your sword wounds the hooded figure!">
%<TRAD "Un colpo veloce coglie di sorpresa la figura incappucciata! Il sangue le cola lungo il braccio!" "A quick stroke catches the hooded figure off guard! Blood trickles
down the figure's arm!">
%<TRAD "La figura incappucciata è colpita da un rapido fendente!" "The hooded figure is hit with a quick slash!">>>

<GLOBAL P-MISSES <LTABLE 0
%<TRAD "Non sei stato abbastanza veloce, e manchi il bersaglio." "Your move was not quick enough and misses the mark.">
%<TRAD "Un colpo veloce, ma la figura incappucciata è in guardia." "A quick stroke, but the hooded figure is on guard.">
%<TRAD "Un buon colpo, ma troppo lento." "A good stroke, but it's too slow.">
%<TRAD "Un bel fendente, ma manca il bersaglio di un chilometro." "A good slash, but it misses by a mile.">
%<TRAD "Ti lanci alla carica, ma la figura incappucciata si scansa con agilità." "You charge, but the hooded figure jumps nimbly aside.">>>

<GLOBAL S-HITS <LTABLE 0
%<TRAD "La figura incappucciata ti coglie di sorpresa e ti ferisce!" "The hooded figure catches you off guard and wounds you!">
%<TRAD "Un affondo fulmineo ti ferisce!" "You are wounded by a lightning thrust!">
%<TRAD "I tuoi riflessi pronti non bastano a fermare il colpo della figura incappucciata! Sei ferito!" "Your quick reflexes cannot stop the hooded figure's stroke! You are hit!">>>

<ROUTINE I-SHADOW-REPLY ()
	 <COND (<OR <NOT ,ATTACK-MODE> <NOT <IN? ,SHADOW ,HERE>>>
                <QUEUE I-SHADOW-REPLY 0>
		<SETG ATTACK-MODE <>>
		<RFALSE>)>
	 <COND (<NOT <IN? ,SWORD ,WINNER>>
		<MOVE ,SWORD ,WINNER>
		<TELL
%<TRAD "La tua spada, che brilla all'impazzata, ti balza in mano!" "Your sword, glowing wildly, leaps into your hand!"> CR>)>
	 <COND (<AND <PROB <+ <* ,S-STRENGTH 10> 10>> <G? ,S-STRENGTH 1>>
		<COND (<PROB 90>
		       <COND (<L? <SETG P-STRENGTH <- ,P-STRENGTH 1>> 1>
			      <SETG P-STRENGTH 1>
			      <TELL
%<TRAD "La figura incappucciata mena un colpo e fa volare a terra la tua spada. Sei indifeso, ma la figura raccoglie la tua arma e te la restituisce, con un cenno cupo del capo." "The hooded figure swings its sword and sends yours flying to the ground.
Although you are defenseless, the figure reaches for your sword and hands it
back to you, nodding grimly."> CR>)
			     (T
			      <TELL <PICK-ONE ,S-HITS> CR>)>)
		      (T
		       <COND (<L? <SETG P-STRENGTH <- ,P-STRENGTH 2>> 1>
			      <JIGS-UP
%<TRAD "Ferito come sei, non riesci a difenderti da un'avversaria ancora veloce. Con lentezza e cautela, la figura comincia a togliersi il cappuccio mentre tu cadi a terra, morto." "In your wounded state, you cannot defend yourself against your still-quick
opponent. Slowly and carefully, the figure starts to remove its hood as you
fall to the ground, dead.">>)
			     (T
			      <TELL
%<TRAD "Una finta brillante ti fa abbassare la guardia, e la figura incappucciata ti infila la spada tra le costole. Sei ferito molto male." "A brilliant feint puts you off guard, and the hooded figure slips its
sword between your ribs. You are hurt very badly."> CR>)>)>)
	       (<L? ,S-STRENGTH 3>
		<TELL
%<TRAD "La figura incappucciata tenta un affondo, ma è troppo indebolita per colpirti." "The hooded figure attempts a thrust, but its weakened state prevents
hitting you."> CR>)
	       (T
		<TELL <PICK-ONE ,S-MISSES> CR>)>>

<GLOBAL S-MISSES <LTABLE 0
%<TRAD "La figura incappucciata tira un colpo svogliato e ti manca." "The hooded figure stabs nonchalantly with its sword and misses.">
%<TRAD "Schivi la figura incappucciata, che attacca dal basso." "You dodge as the hooded figure comes in low.">
%<TRAD "La figura incappucciata cerca di superare la tua guardia, ma ti scansi." "The hooded figure tries to sneak past your guard, but you twist away.">
%<TRAD "La figura incappucciata affonda, ma tu reagisci e la mandi a gambe all'aria!" "The hooded figure thrusts, but you fight back and send it
flying to the ground!">>>

<ROUTINE SHADOW-DIES ()
	 <TELL
%<TRAD "La figura incappucciata, ferita a morte, si accascia a terra. Alza una sola volta lo sguardo verso di te, e intravedi degli occhi profondi e pieni di dolore. Prima che tu possa reagire, la figura svanisce in una nuvola di vapore fetido." "The hooded figure, fatally wounded, slumps to the ground. It gazes up at
you once, and you catch a brief glimpse of deep and sorrowful eyes. Before
you can react, the figure vanishes in a cloud of fetid vapor."> CR>
	 <REMOVE ,SHADOW>
	 <SETG SHADOW-GONE T>
	 <SETG BLOCKED-DIR <>>>

<ROUTINE HOOD-F ()
	 <COND (<AND <VERB? LOOK-UNDER> <IN? ,HOOD ,SHADOW>>
		<TELL
%<TRAD "Il cappuccio getta un'ombra scura sul volto della figura. Da dove sei non c'è modo di guardarci sotto." "The figure's hood casts a dark shadow over its face. There is no way from
where you stand to look beneath it."> CR>)
	       (<AND <VERB? TAKE PUT> <IN? ,HOOD ,SHADOW>>
		<COND (<==? ,S-STRENGTH 1>
		       <TELL
%<TRAD "Togli lentamente il cappuccio alla tua avversaria, gravemente ferita, e indietreggi inorridito: il volto che vedi è il tuo, stanco e ferito. Sulle labbra affiora un debole sorriso, poi il volto comincia a cambiare, molto lentamente, in quello di una persona vecchia e raggrinzita. L'immagine svanisce, e con lei il corpo della tua avversaria. A terra resta il mantello." "You slowly remove the hood from your badly wounded opponent and recoil
in horror at the sight of your own face, weary and wounded. A faint
smile comes to the lips and then the face starts to change, very slowly,
into that of an old, wizened person. The image fades and with it the body
of your hooded opponent. The cloak remains on the ground."> CR>
		       <REMOVE ,SHADOW>
		       <SETG SHADOW-GONE T>
		       <MOVE ,HOOD ,WINNER>
		       <FCLEAR ,HOOD ,NDESCBIT>
		       <MOVE ,CLOAK ,HERE>
		       <FCLEAR ,CLOAK ,NDESCBIT>)
		      (<==? ,S-STRENGTH 2>
		       <TELL
%<TRAD "La figura incappucciata, anche se si sta riprendendo dalle ferite, è abbastanza forte da respingerti." "The hooded figure, though recovering from wounds, is strong enough to
force you back."> CR>)
		      (T
		       <TELL
%<TRAD "Non riesci ad avvicinarti abbastanza alla figura incappucciata per toglierle il cappuccio." "You cannot get close enough to the hooded figure to remove the hood."> CR>)>)>>

<ROUTINE CLOAK-F ()
	 <COND (<AND <VERB? LOOK-UNDER> <IN? ,CLOAK ,SHADOW>>
		<TELL
%<TRAD "Non riesci ad avvicinarti abbastanza per guardare sotto il mantello." "You cannot get close enough to look underneath the cloak."> CR>)
	       (<AND <VERB? TAKE> <IN? ,CLOAK ,SHADOW>>
		<TELL
%<TRAD "Il mantello è allacciato al collo della figura incappucciata. Sarebbe difficile toglierlo." "The cloak is fastened around the neck of the hooded figure. It would be
difficult to remove."> CR>)>>

<GLOBAL BLOCKED-DIR <>>

<ROUTINE SHADOW-ROOMS (RARG)
	 <COND (<AND <==? .RARG ,M-BEG>
		     <VERB? WALK>
		     <==? ,PRSO ,BLOCKED-DIR>>
		<TELL %<TRAD "La figura incappucciata ti sbarra la strada." "Your way is blocked by the hooded figure."> CR>)
	       (<==? .RARG ,M-END>
		<COND (<NOT <IN? ,SHADOW ,HERE>>
		       <SETG BLOCKED-DIR <>>
		       <REMOVE ,SHADOW>)>
		<COND (,SHADOW-GONE <RFALSE>)
		      (<IN? ,SHADOW ,HERE>
		       <COND (<AND <PROB 30> <NOT ,ATTACK-MODE>>
			      <SETG ATTACK-MODE T>
			      <ENABLE <QUEUE I-CURE 10>>
			      <ENABLE <QUEUE I-SHADOW-REPLY -1>>)>)
		      (<PROB 30>
		       <TELL
%<TRAD "Senti dei passi leggeri qui vicino." "You can hear quiet footsteps nearby."> CR>)
		      (<AND <PROB 30> ,LIT <G? ,S-STRENGTH 3>>
		       <SETG BLOCKED-DIR <PICK-DIRECTION ,HERE>>
		       <TELL
%<TRAD "Dalle ombre appare davanti a te una figura con mantello e cappuccio, che sbarra l'uscita verso " "Through the shadows, a cloaked and hooded figure appears before you,
blocking the ">>
		       <TELL <LKP ,BLOCKED-DIR ,DIRS>
			     %<TRAD " e impugna una spada che brilla intensamente." "ern exit from the room and carrying a
brightly glowing sword."> CR>
		       <SHADOW-ARRIVAL>
		       <RTRUE>)>)>>

<ROUTINE SHADOW-ARRIVAL ()
	 <MOVE ,SHADOW ,HERE>
	 <COND (<NOT ,SHADOW-POINT-1>
		<SETG SCORE <+ ,SCORE 1>>
		<SETG SHADOW-POINT-1 T>)>
	 <COND (<NOT <IN? ,SWORD ,WINNER>>
		<MOVE ,SWORD ,WINNER>
		<COND (,SWORD-IN-STONE?
		       <TELL
%<TRAD "Dal nulla, la spada dell'incrocio ti compare in mano, brillando all'impazzata!" "From nowhere, the sword from the junction appears in your hand, wildly
glowing!"> CR>)
		      (T
		       <TELL
%<TRAD "La tua spada, che brilla all'impazzata, ti compare in mano!" "Your sword, glowing wildly, appears in your hand!"> CR>)>
		<SETG SWORD-IN-STONE? <>>)>>

<GLOBAL SHADOW-POINT-1 <>>
<GLOBAL SHADOW-POINT-2 <>>

<ROUTINE CREEPY-CRAWL-F (RARG)
	 <COND (<==? .RARG ,M-END>
		<SETG BLOCKED-DIR <>>
		<RTRUE>)>>

;" Cooperative Problem"

<ROOM ZORK2-STAIR
      (IN ROOMS)
      (DESC %<TRAD "Scala Infinita" "Endless Stair">)
      (LDESC
%<TRAD "Sei ai piedi di una scala che sembra infinita e si perde tortuosa verso l'alto, oltre la tua vista. Una luce misteriosa, che arriva da ogni parte, getta strane ombre sulle pareti. A sud c'è un sentiero buio e tortuoso." "You are at the bottom of a seemingly endless stair, winding its way
upward beyond your vision. An eerie light, coming from all around you,
casts strange shadows on the walls. To the south is a dark and winding
trail.">)
      (FLAGS ONBIT RLANDBIT)
      (NORTH %<TRAD "Le scale sono infinite." "The stairs are endless.">)
      (UP %<TRAD "Le scale sono infinite." "The stairs are endless.">)
      (SOUTH TO JUNCTION)
      (GLOBAL STAIRS)>

<ROOM JUNCTION
      (IN ROOMS)
      (DESC %<TRAD "Incrocio" "Junction">)
      (LDESC
%<TRAD "Sei all'incrocio fra un passaggio nord-sud e uno est-ovest. A nord distingui i piedi di una scala. Le vie a est e a sud sono piuttosto anguste, ma un sentiero più largo porta a ovest." "You are at the junction of a north-south passage and an east-west
passage. To the north, you can make out the bottom of a stairway. The
ways to the east and south are relatively cramped, but a wider trail
leads to the west.">)
      (FLAGS RLANDBIT)
      (WEST TO CLEARING)
      (NORTH TO ZORK2-STAIR)
      (SOUTH TO CREEPY-CRAWL)
      (EAST TO DAMP-PASSAGE)>

<ROOM CLEARING
      (IN ROOMS)
      (DESC %<TRAD "Landa desolata" "Barren Area">)
      (LDESC
%<TRAD "Sei a ovest dell'incrocio, dove il passaggio nella roccia si allarga in una grande zona pianeggiante. Qui la terra è brulla, ma a ovest si vede della vegetazione. A sud c'è un possente muro di pietra, antico e cadente. A sud-ovest il muro si è sgretolato abbastanza da formare un'apertura, da cui filtra una nebbia sottile. A nord-ovest un sentiero scende bruscamente su un terreno roccioso." "You are west of the junction, where the rock-bound passage widens out
into a large, flat area. Although the land here is barren, you can see
vegetation to the west. South of here is a mighty wall of stone, ancient
and crumbling. To the southwest the wall has decayed enough to form an
opening, through which seeps a thin mist. A trail dips sharply into
rocky terrain to the northwest.">)
      (FLAGS RLANDBIT)
      (SW TO SHADOW-2)
      (NW TO SLOPE)
      (SOUTH %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks your way.">)
      (SE %<TRAD "Un muro di pietra ti sbarra la strada." "A stone wall blocks your way.">)
      (WEST TO CLIFF)
      (EAST TO JUNCTION)
      (GLOBAL RUBBLE STONE-WALL)
      (PSEUDO "MIST" MIST-PSEUDO %<ITA "NEBBIA" MIST-PSEUDO "FOSCHIA" MIST-PSEUDO>)>

<ROOM SLOPE
      (IN ROOMS)
      (DESC %<TRAD "Tornante" "Hairpin Loop">)
      (LDESC
%<TRAD "Sei a una curva stretta di un sentiero angusto e molto ripido, cosparso di massi di varie dimensioni. Il sentiero sale bruscamente a sud-est verso una pianura desolata. A sud-ovest scende tortuoso fino alla base di una scogliera." "You are at a sharp turn on a narrow and steeply sloping path, strewn
with boulders of various sizes. The path climbs sharply toward a
desolate plain to the southeast. Southwest of here the path winds down
to the base of a cliff.">)
      (SE TO CLEARING)
      (UP TO CLEARING)
      (SW TO CLIFF-BASE)
      (DOWN TO CLIFF-BASE)
      (GLOBAL RUBBLE)
      (FLAGS RLANDBIT)>

<ROOM CLIFF-BASE
      (IN ROOMS)
      (DESC %<TRAD "Base della scogliera" "Cliff Base">)
      (LDESC
%<TRAD "Sei alla base di una ripida scogliera. Proprio sopra di te c'è un'ampia sporgenza, e molto più in alto si vede un po' di luce del sole. A nord-est c'è un sentiero che sale ripido, mentre verso sud il terreno si fa sabbioso." "You are at the base of a steep cliff. Directly above you is a wide
ledge and far above that some natural sunlight can be seen. To the
northeast is a steeply climbing path and the ground becomes sandy toward
the south.">)
      (FLAGS ONBIT RLANDBIT)
      (UP %<TRAD "Non riesci a salire lungo la parete di roccia." "You can't get up the rock face.">)
      (SOUTH TO FLATHEAD-OCEAN)
      (NE TO SLOPE)
      (ACTION CLIFF-BASE-F)
      (GLOBAL LEDGE)>

<ROOM CLIFF
      (IN ROOMS)
      (DESC %<TRAD "Scogliera" "Cliff">)
      (FLAGS ONBIT RLANDBIT)
      (DOWN TO CLIFF-LEDGE IF ROPE-FLAG ELSE %<TRAD "Il salto ti ucciderebbe." "The drop would kill you.">)
      (UP %<TRAD "Qui non c'è nessun albero adatto per arrampicarsi." "There's no tree here suitable for climbing.">)
      (SW TO SHADOW-8)
      (EAST TO CLEARING)
      (ACTION CLIFF-F)
      (GLOBAL GLOBAL-MAN RUBBLE STONE-WALL CLIFF-OBJECT)
      (PSEUDO "MIST" MIST-PSEUDO %<ITA "NEBBIA" MIST-PSEUDO "FOSCHIA" MIST-PSEUDO>)>

<ROOM CLIFF-LEDGE
      (IN ROOMS)
      (DESC %<TRAD "Sporgenza della scogliera" "Cliff Ledge">)
      (FLAGS ONBIT RLANDBIT)
      (UP %<TRAD "Provi ad arrampicarti, ma scivoli di nuovo giù." "You attempt the climb but slide back down.">)
      (DOWN TO CLIFF-BASE)
      (ACTION CLIFF-LEDGE-F)
      (GLOBAL RUBBLE GLOBAL-ROPE GLOBAL-MAN LEDGE CLIFF-OBJECT)>

<ROOM FOGGY-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza nebbiosa" "Foggy Room">)
      (LDESC
%<TRAD "Sei in un passaggio umido, pieno di una nebbia leggera. Un passaggio spettrale porta a nord e un sentiero più largo va verso sud. A ovest il sentiero lascia la roccia ed entra in una terra sinistra e piena d'ombre." "You are in a dank passage filled with a wispy fog. A spooky passageway
leads north and a wider path heads off to the south. To the west, the
path leaves the rock and enters an eerie, shadowy land.">)
      (NORTH TO CREEPY-CRAWL)
      (SOUTH TO LAKE-SHORE)
      (WEST TO SHADOW-1)
      (FLAGS RLANDBIT)>

<ROOM LAKE-SHORE
      (IN ROOMS)
      (DESC %<TRAD "Riva del lago" "Lake Shore">)
      (LDESC
%<TRAD "Sei in un'ampia caverna, sulla riva nord di un laghetto. Dei gradini di pietra levigata scendono a sud-est, e una parete di roccia a picco impedisce di girare intorno al lago verso sud-ovest. Dall'alto arriva una luce fioca." "You are in a wide cavern on the north shore of a small lake. Some
polished stone steps lead to the southeast and a sheer rock face
prevents any movement around the lake to the southwest. The cavern is
dimly lit from above.">)
      (SE TO AQ-VIEW)
      (DOWN TO AQ-VIEW)
      (SOUTH %<TRAD "Se vuoi davvero entrare nel lago, devi dirlo." "If you really want to enter the lake, you should say so.">)
      (SW %<TRAD "La parete a picco impedisce di seguire la riva del lago." "The sheer rock face prevents movement along the lake shore.">)
      (NORTH TO FOGGY-ROOM)
      (FLAGS ONBIT RLANDBIT)
      (GLOBAL LAKE STAIRS)
      (PSEUDO "SHORE" SHORE-PSEUDO "BEACH" SHORE-PSEUDO %<ITA "RIVA" SHORE-PSEUDO "SPIAGGIA" SHORE-PSEUDO>)>

<ROOM AQ-VIEW
      (IN ROOMS)
      (DESC %<TRAD "Vista sull'acquedotto" "Aqueduct View">)
      (LDESC
%<TRAD "Questo è un piccolo balcone scavato in una scogliera quasi verticale. A est, da nord a sud, si erge un acquedotto monumentale, sorretto da possenti pilastri di pietra, alcuni dei quali cominciano a sgretolarsi per l'età. Provi un senso di perdita e di tristezza pensando a questa costruzione un tempo superba, e alla caduta dell'Impero che creò questa e altre meraviglie dell'ingegneria. Dei gradini di pietra salgono a nord-ovest." "This is a small balcony carved into a near-vertical cliff. To the east,
stretching from north to south, stands a monumental aqueduct supported by
mighty stone pillars, some of which are starting to crumble from age. You
feel a sense of loss and sadness as you ponder this once-proud structure and
the failure of the Empire which created this and other engineering marvels.
Some stone steps lead up to the northwest.">)
      (NW TO LAKE-SHORE)
      (UP TO LAKE-SHORE)
      (DOWN %<TRAD "Il salto sarebbe mortale." "The drop would be fatal.">)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL AQUEDUCT STAIRS)>
     
<ROOM ON-LAKE
      (IN ROOMS)
      (DESC %<TRAD "Nel lago" "On the Lake">)
      (LDESC
%<TRAD "Galleggi sulla superficie del lago. L'acqua è gelida ed è molto dubbio che tu possa resistere a lungo. Nuotando verso nord torni al punto di partenza. A est la situazione è brutta: il lago diventa palude. Sulle rive ovest e sud, invece, si può camminare." "You are floating on the surface of the lake. The water is ice cold and
your ability to survive here for long is very questionable. A swim north
puts you at your starting point. Conditions to the east are poor where
the lake turns into swamp. The west and south shores are suitable for
walking, however.">)
      (NORTH TO LAKE-SHORE)
      (SOUTH TO SOUTH-SHORE)
      (PSEUDO "SWAMP" SWAMP-PSEUDO %<ITA "PALUDE" SWAMP-PSEUDO>)
      (SE %<TRAD "La palude è impraticabile." "The swamp is impassable.">)
      (EAST %<TRAD "La palude è impraticabile." "The swamp is impassable.">)
      (NE %<TRAD "La palude è impraticabile." "The swamp is impassable.">)
      (WEST TO FAR-SHORE)
      (NW TO FAR-SHORE)
      (SW TO SOUTH-SHORE)
      (DOWN TO IN-LAKE)
      (FLAGS RLANDBIT NONLANDBIT ONBIT)
      (ACTION ON-LAKE-F)
      (GLOBAL LAKE FISH)>

<ROOM IN-LAKE
      (IN ROOMS)
      (DESC %<TRAD "Sott'acqua" "Underwater">)
      (LDESC
%<TRAD "Sei sotto la superficie del lago. A quanto pare il lago è piuttosto basso, e il fondo è appena un metro più giù. Vista la temperatura gelida dell'acqua, è meglio non pensare a un lungo soggiorno. Il fondo del lago è sabbioso, e ci vivono alcune piante e alghe resistenti." "You are below the surface of the lake. It turns out that the lake is quite
shallow and the bottom is only a few feet below you. Considering the frigid
temperature of the water, you should probably not plan an extended stay.
The lake bottom is sandy and a few hearty plants and algae live there.">)
      (UP TO ON-LAKE)
      (DOWN %<TRAD "Sei già sul fondo del lago." "You are already at the bottom of the lake.">)
      (NORTH TO IN-LAKE)
      (SOUTH TO IN-LAKE)
      (EAST TO IN-LAKE)
      (WEST TO IN-LAKE)
      (NE TO IN-LAKE)
      (NW TO IN-LAKE)
      (SE TO IN-LAKE)
      (SW TO IN-LAKE)
      (FLAGS RLANDBIT NONLANDBIT ONBIT)
      (ACTION IN-LAKE-F)
      (GLOBAL LAKE FISH)>

<ROOM FAR-SHORE
      (IN ROOMS)
      (DESC %<TRAD "Riva ovest" "Western Shore">)
      (LDESC
%<TRAD "Sei sulla riva ovest del lago. Qui il terreno è piuttosto duro, ma vicino all'acqua riescono a crescere delle canne malaticce. L'unico sentiero entra nella roccia a sud." "You are on the western shore of the lake. The ground here is quite
hard, but a few sickly reeds manage to grow near the water's edge. The
only path leads into the rock to the south.">)
      (EAST %<TRAD "Se vuoi entrare nel lago, devi dirlo." "If you want to enter the lake, you should say so.">)
      (SOUTH TO VIEW-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL LAKE)
      (PSEUDO "SHORE" SHORE-PSEUDO "BEACH" SHORE-PSEUDO %<ITA "RIVA" SHORE-PSEUDO "SPIAGGIA" SHORE-PSEUDO>)>

<OBJECT REEDS
      (IN FAR-SHORE)
      (SYNONYM REEDS %<ITA CANNE CANNA>)
      (ADJECTIVE SICKLY %<ITA MALATICCE>)
      (DESC %<TRAD "canne" "reeds">)
      (FLAGS NDESCBIT %<ITA FEMBIT PLURALBIT>)>

<ROOM VIEW-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Vista Panoramica" "Scenic Vista">)
      (LDESC "")
      (FLAGS ONBIT RLANDBIT)
      (NORTH TO FAR-SHORE)
      (ACTION VIEW-ROOM-F)>

<OBJECT VIEWING-TABLE
	(IN VIEW-ROOM)
	(DESC %<TRAD "tavolo panoramico" "viewing table">)
	(SYNONYM TABLE SURFACE %<ITA TAVOLO SUPERFICIE>)
	(ADJECTIVE VIEWING %<ITA PANORAMICO>)
	(FLAGS NDESCBIT)
	(ACTION VIEWING-TABLE-F)>

<OBJECT TORCH
	(IN VIEW-ROOM)
	(DESC %<TRAD "torcia" "torch">)
	(FDESC
%<TRAD "A una parete è fissata una torcia accesa, che riempie la stanza di una luce tremolante." "Mounted on one wall is a flaming torch, which fills the room with a flickering
light.">)
	(SYNONYM TORCH %<ITA TORCIA FIACCOLA>)
	(FLAGS LIGHTBIT TAKEBIT ONBIT FLAMEBIT %<ITA FEMBIT>)
	(ACTION TORCH-F)>

<OBJECT FRIED-TORCH
	(DESC %<TRAD "torcia spenta" "burned-out torch">)
	(SYNONYM TORCH %<ITA TORCIA FIACCOLA>)
	(ADJECTIVE BURNED DEAD %<ITA SPENTA BAGNATA>)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(ACTION FRIED-TORCH-F)>

<OBJECT CLIFF-OBJECT
	(IN LOCAL-GLOBALS)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "scogliera" "cliff">)
	(SYNONYM CLIFF %<ITA SCOGLIERA PRECIPIZIO RUPE>)
	(ACTION CLIFF-OBJECT-F)>

<OBJECT STONE-WALL
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "muro di pietra" "stone wall">)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE STONE MASSIVE %<ITA PIETRA MASSICCIO>)
	(FLAGS NDESCBIT)>

<OBJECT LAKE
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "lago" "lake">)
	(SYNONYM LAKE WATER SURFACE %<ITA LAGO ACQUA SUPERFICIE>)
	(ACTION LAKE-F)>

<OBJECT AMULET
	(DESC %<TRAD "amuleto d'oro" "golden amulet">)
	(SYNONYM AMULET OBJECT %<ITA AMULETO OGGETTO>)
	(ADJECTIVE GOLD GOLDEN SHINY %<ITA ORO LUCCICANTE>)
	(FLAGS TAKEBIT WEARBIT NDESCBIT)>

<OBJECT SAND
	(IN IN-LAKE)
	(DESC %<TRAD "sabbia" "sand">)
	(SYNONYM SAND FLOOR BOTTOM %<ITA SABBIA FONDO FONDALE>)
	(FLAGS NDESCBIT %<ITA FEMBIT MASSABIT>)
	(ACTION SAND-F)>

<OBJECT FRIED-LAMP
	(DESC %<TRAD "lanterna" "lamp">)
	(SYNONYM LAMP LANTERN %<ITA LANTERNA LAMPADA>)
	(ADJECTIVE BRASS %<ITA OTTONE>)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 10)
	(ACTION FRIED-LAMP-F)>

<OBJECT ALGAE
	(IN IN-LAKE)
	(DESC %<TRAD "piante e alghe" "plants and algae">)
	(SYNONYM PLANT PLANTS ALGAE %<ITA PIANTA PIANTE ALGHE ALGA>)
	(FLAGS NDESCBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION ALGAE-F)>

<OBJECT SHINY-OBJECT
	(IN IN-LAKE)
	(DESC %<TRAD "oggetto luccicante" "shiny object">)
	(SYNONYM OBJECT AMULET %<ITA OGGETTO AMULETO>)
	(ADJECTIVE SHINY %<ITA LUCCICANTE>)
	(FLAGS TRYTAKEBIT NDESCBIT)
	(ACTION SHINY-OBJECT-F)>

<OBJECT LEDGE
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "sporgenza" "ledge">)
	(SYNONYM LEDGE %<ITA SPORGENZA CORNICE>)
	(ADJECTIVE WIDE %<ITA LARGA>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION LEDGE-F)>

<ROUTINE LEDGE-F ()
	 <COND (<AND <==? ,HERE ,CLIFF-LEDGE>
		     <VERB? THROW-OFF>
		     <==? ,PRSI ,LEDGE>>
		<COND (<NOT <IN? ,PRSO ,WINNER>>
		       <TELL %<TRAD "Non ce l'hai con te!" "You're not holding that!"> CR>
		       <RTRUE>)>
		<MOVE ,PRSO ,CLIFF-BASE>
		%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "cade" "cadono"> " alla base della scogliera, più in basso." CR> '<TELL
"The " D ,PRSO " falls to the base of the cliff below." CR>>)>> 

<OBJECT WAYBREAD
	(IN CLIFF)
	(DESC %<TRAD "pezzo di pan di via" "piece of waybread">)
	(LDESC %<TRAD "Per terra c'è un pezzo di pane." "A piece of bread is on the ground here.">)
	(FDESC
%<TRAD "Sembra che qualcuno sia stato qui di recente: sotto uno degli altri alberi c'è del pane fresco." "It seems as if somebody has been here recently, as there is some fresh
bread lying beneath one of the other trees.">)
	(SYNONYM BREAD WAYBREAD PIECE %<ITA PANE PAN PEZZO>)
	(ADJECTIVE WAY FRESH %<ITA VIA FRESCO>)
	(FLAGS TAKEBIT FOODBIT)
	(SIZE 3)
	(ACTION WAYBREAD-F)>

<ROUTINE WAYBREAD-F ()
	 <COND (<AND <VERB? CUT> <==? ,PRSI ,SWORD>>
		<TELL
%<TRAD "Più che tagliarlo, la spada schiaccia il pane, e le briciole si disperdono al vento." "The bread is crushed rather than cut by your sword, and the crumbs scatter to
the wind."> CR>
		<REMOVE ,WAYBREAD>)>>

<OBJECT ROPE
	(IN CLIFF)
	(DESC %<TRAD "corda" "rope">)
	(SYNONYM ROPE %<ITA CORDA FUNE>)
	(ADJECTIVE LONG %<ITA LUNGA>)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION ROPE-F)>

<OBJECT GLOBAL-ROPE
	(IN LOCAL-GLOBALS)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "corda" "rope">)
	(SYNONYM ROPE %<ITA CORDA FUNE>)
	(ADJECTIVE DANGLING %<ITA PENZOLANTE LUNGA>)
	(ACTION GLOBAL-ROPE-F)>

<OBJECT TREE
	(IN CLIFF)
	(DESC %<TRAD "albero" "tree">)
	(SYNONYM TREE TREES %<ITA ALBERO ALBERI>)
	(ADJECTIVE LARGE TALL %<ITA GRANDE>)
	(FLAGS NDESCBIT)
	(ACTION TREE-F)>
	
<OBJECT STAFF
	(DESC %<TRAD "bastone di legno" "wooden staff">)
	(SYNONYM STAFF %<ITA BASTONE>)
	(ADJECTIVE WOODEN %<ITA LEGNO>)
	(FLAGS TAKEBIT)
	(SIZE 10)
	(ACTION STAFF-F)>
	
<OBJECT BROKEN-STAFF
	(DESC %<TRAD "bastone spezzato" "broken staff">)
	(SYNONYM STAFF %<ITA BASTONE>)
	(ADJECTIVE BROKEN %<ITA SPEZZATO ROTTO>)
	(FLAGS TAKEBIT)
	(SIZE 10)
	(ACTION STAFF-F)>
	
<ROUTINE STAFF-F ()
	 <COND (<AND <VERB? BURN> <==? ,PRSI ,TORCH>>
		<REMOVE ,PRSO>
		<JIGS-UP
%<TRAD "Il bastone si consuma all'istante in una palla di fuoco. E tu con lui." "The staff is instantly consumed in a ball of flame. You along with it.">>)>>

<OBJECT CHEST
	(IN CLIFF-LEDGE)
	(DESC %<TRAD "forziere" "chest">)
	(FDESC
%<TRAD "In mezzo ai massi c'è un grande forziere, chiuso a chiave." "A large chest, closed and locked, is lying among the boulders.">)
	(SYNONYM CHEST %<ITA FORZIERE BAULE CASSA>)
	(ADJECTIVE LOCKED %<ITA CHIUSO GRANDE>)
	(FLAGS TAKEBIT CONTBIT)
	(SIZE 40)
	(CAPACITY 20)
	(ACTION CHEST-F)>

<OBJECT GLOBAL-MAN
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "uomo" "man">)
	(SYNONYM MAN FRIEND %<ITA UOMO AMICO>)
	(FLAGS ACTORBIT)
	(ACTION GLOBAL-MAN-F)>
	
<OBJECT VALUABLES
	(IN MAN)
	(DESC %<TRAD "mucchio di oggetti preziosi" "pile of assorted valuables">)
       	(SYNONYM VALUABLES TREASURE PILE %<ITA PREZIOSI TESORO MUCCHIO OGGETTI>)
	(ADJECTIVE ASSORTED %<ITA PREZIOSI>)
	(FLAGS NDESCBIT TAKEBIT)
	(ACTION VALUABLES-F)>

<OBJECT MAN
	(SYNONYM MAN FRIEND %<ITA UOMO AMICO>)
	(DESC %<TRAD "uomo" "man">)
	(FLAGS ACTORBIT OPENBIT CONTBIT)
	(ACTION MAN-F)>

<GLOBAL CHEST-LIFTED <>>

<ROUTINE I-MAN-APPEARS ()
	 <COND (<OR <NOT <==? ,HERE ,CLIFF-LEDGE>>
		    <NOT <EQUAL? <LOC ,CHEST> ,CLIFF-LEDGE ,WINNER>>>
		<RFALSE>)
	       (,CHEST-TIED
		<SETG MAN-SEEN T>
		<TELL
%<TRAD "All'improvviso il forziere ti viene sollevato via. Guardando in alto vedi un uomo in cima alla scogliera, tutto intento a tirare la corda. \"È straordinariamente gentile da parte tua, davvero!\" Ridacchia in modo sgradevole. \"Oh, sei rimasto bloccato, vero? Be', torno subito a prenderti!\" Scompare alla vista." "All at once, the chest is lifted from you. Looking up, you see a
man at the top of the cliff, pulling intently at the rope. \"That is
uncommonly good of you, I do say!\" He chuckles unpleasantly. \"Oh,
you are stuck, aren't you. Well, I'll be right back to get you!\"
He leaves your sight."> CR>
		<SETG CHEST-LIFTED T>
		<MOVE ,CHEST ,MAN>
		<FSET ,CHEST ,TOUCHBIT>
		<SETG ROPE-FLAG <>>
		<SETG CHEST-TIED <>>
		<ENABLE <QUEUE I-MAN-RETURNS 10>>
		<RTRUE>)
	       (T
		<TELL
%<TRAD "Sull'orlo della scogliera, sopra di te, compare un uomo. Guarda giù e parla. \"Ehi, laggiù! Mi sa che hai un problema. Forse posso aiutarti.\" Ridacchia in modo inquietante. \"Se tu legassi quel forziere al capo della corda, magari potrei tirarlo su per te. Poi sarò più che felice di aiutarti a salire!\" Ride di nuovo." "At the edge of the cliff above you, a man appears. He looks down at
you and speaks. \"Hello, down there! You seem to have a problem. Maybe I
can help you.\" He chuckles in an unsettling sort of way. \"Perhaps if you
tied that chest to the end of the rope I might be able to drag it up for you.
Then, I'll be more than happy to help you up!\" He laughs again."> CR>
		<SETG MAN-FLAG T>
		<SETG MAN-SEEN T>
		<ENABLE <QUEUE I-MAN-PRESENT -1>>)>>

<GLOBAL MAN-SEEN <>>

<ROUTINE I-MAN-PRESENT ()
	 <COND (<OR <NOT <==? ,HERE ,CLIFF-LEDGE>>
		    <NOT ,MAN-FLAG>
		    <IN? ,CHEST ,MAN>>
		<QUEUE I-MAN-PRESENT 0>
		<SETG MAN-FLAG <>>
		<RFALSE>)
	       (<G? <SETG MAN-WAITING <+ ,MAN-WAITING 1>> 10>
		<TELL
%<TRAD "L'uomo sembra molto contrariato. \"E va bene. Vorrà dire che qualcun altro mi aiuterà! Ci si vede, campione!\" Scompare." "The man looks quite displeased. \"All right, then. I guess someone else
can always help me! See you around, sport!\" He disappears."> CR>
		<QUEUE I-MAN-PRESENT 0>
		<SETG MAN-FLAG <>>
		<RTRUE>)
	       (T <TELL <PICK-ONE ,MAN-WAITS> CR>)>>

<ROUTINE CLIFF-BASE-F (RARG)
	 <COND (<AND <==? .RARG ,M-ENTER>
		     ,CHEST-TIED>
		<SETG CHEST-TIED <>>
		<SETG ROPE-FLAG <>>
		<QUEUE I-MAN-APPEARS 0>)>>

<GLOBAL MAN-WAITS <LTABLE 0
%<TRAD "L'uomo sembra diventare un po' impaziente." "The man appears to be getting somewhat impatient.">
%<TRAD "Il tuo amico in cima alla scogliera ha cominciato a camminare nervosamente avanti e indietro." "Your friend at the cliff top has started pacing nervously around.">
%<TRAD "\"Iuuu-uuu!\" chiama l'uomo dall'orlo della scogliera. \"Ti ricordi di me?\"" "\"Yoo hoo!\" calls the man at the brink of the cliff. \"Remember me?\"">
%<TRAD "L'uomo sulla scogliera ti fa un cenno con la mano. \"Ci vorrebbe solo un attimo a legare quella corda al forziere. Te ne sarei molto grato, e potrebbe scapparci anche qualcosa per te!\"" "The man on the cliff waves at you. \"It would just take a moment to tie that
rope to the chest. I'd be much obliged, and there might even be something in
it for you!\"">
%<TRAD "Qualche sassolino cade vicino ai tuoi piedi. Alzi lo sguardo e vedi il tuo amico che fa cenni con la mano. \"Non ho mica tutto il giorno, bello. Fai il bravo e passami il forziere!\"" "A few small stones fall near your feet. You look up and see your friend
waving. \"I haven't got all day, fella. Be a pal and pass up the chest!\"">
%<TRAD "L'uomo sulla scogliera si schiarisce la gola rumorosamente. \"Non vorrei metterti fretta, ma avrei degli impegni urgenti....\"" "The man on the cliff clears his throat loudly. \"I don't mean to be rushing
you, but I do have some pressing engagements....\"">>>

<GLOBAL MAN-WAITING 0>
<GLOBAL MAN-FLAG <>>
<GLOBAL MAN-POINT <>>
<GLOBAL MAN-GONE <>>

<ROUTINE CLIFF-LEDGE-F (RARG)
	 <COND (<AND <==? .RARG ,M-BEG>
		     <VERB? WALK>
		     <IN? ,CHEST ,WINNER>
		     ,CHEST-TIED>
		<TELL
%<TRAD "Con quel forziere in mano non puoi andare da nessuna parte. È legato alla corda!" "You can't go anywhere holding that chest. The rope is tied around it!"> CR>)
	       (<AND <==? .RARG ,M-ENTER>
		     <NOT ,MAN-SEEN>
		     <NOT ,MAN-FLAG>
		     <NOT ,MAN-GONE>>
		<COND (<NOT ,MAN-POINT>
		       <SETG SCORE <+ ,SCORE 1>>
		       <SETG MAN-POINT T>)>
		<ENABLE <QUEUE I-MAN-APPEARS 5>>)
	       (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una sporgenza cosparsa di rocce, vicino alla base di un'alta scogliera. Il fondo è ancora quattro o cinque metri più giù. Hai poche speranze di arrampicarti sulla parete, ma da qui potresti riuscire a calarti (anche se è dubbio che tu possa tornare)." "This is a rock-strewn ledge near the base of a tall cliff. The bottom of the
cliff is another fifteen feet below. You have little hope of climbing up the
cliff face, but you might be able to scramble down from here (though it's
doubtful you could return)."> CR>
		<COND (,ROPE-FLAG
		       <TELL
%<TRAD "Dalla cima della scogliera penzola una lunga corda, a portata di mano." "A long piece of rope is dangling down from the top of the cliff and
is within your reach."> CR>)>
		<RTRUE>)>>

<ROUTINE CLIFF-F (RARG)
	 <COND (<AND <==? .RARG ,M-ENTER> <IN? ,CHEST ,MAN>>
		<QUEUE I-MAN-RETURNS 0>
		<MOVE ,CHEST ,HERE>
		<FSET ,CHEST ,OPENBIT>
		<SETG ROPE-FLAG T>
		<SETG CHEST-TIED <>>
		<SETG CHEST-OPENED T>
		<RFALSE>)
	       (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questo è un posto straordinario per un sotterraneo. A una sessantina di metri sopra di te c'è una voragine nella superficie della terra, da cui entra a fiotti la luce del sole! Alcuni germogli del mondo di sopra, nutriti dal sole e da qualche pioggia, sono diventati alberi giganteschi, e hanno fatto di questo posto una vera oasi nel deserto dell'Impero Sotterraneo. A ovest c'è un precipizio a picco, che scende per una quindicina di metri fino a rocce aguzze. La via a sud è sbarrata da un minaccioso muro di pietra, che si sgretola per l'età. A sud-ovest nel muro c'è un'apertura frastagliata, da cui filtra una nebbia sottile. A est la terra sembra brulla e senza vita." "This is a remarkable spot in the dungeon. Perhaps two hundred feet above
you is a gaping hole in the earth's surface through which pours bright
sunshine! A few seedlings from the world above, nurtured by the sunlight
and occasional rains, have grown into giant trees, making this a virtual oasis
in the desert of the Underground Empire. To the west is a sheer precipice,
dropping nearly fifty feet to jagged rocks below. The way south is barred by
a forbidding stone wall, crumbling from age. There is a jagged opening in the
wall to the southwest, through which leaks a fine mist. The land to the east
looks lifeless and barren."> CR>
		<COND (,ROPE-FLAG
		       <TELL
%<TRAD "A uno dei grandi alberi è legata una corda, che penzola oltre l'orlo della scogliera e arriva fino alla sporgenza sottostante." "A rope is tied to one of the large trees here and is dangling over
the side of the cliff, reaching down to the shelf below."> CR>)>
		<RTRUE>)
	       (<AND <==? .RARG ,M-END>
		     <PROB 15>
		     <NOT <FSET? ,CLIFF-LEDGE ,TOUCHBIT>>>
		<TELL
%<TRAD "Con la coda dell'occhio cogli un movimento fra gli alberi." "You catch, out of the corner of your eye, some movement among the
trees."> CR>)
	       (<AND <==? .RARG ,M-END>
		     <PROB 20>>
		<TELL
%<TRAD "Da sud-ovest ti sembra di sentire il rumore del mare." "You seem to hear, from the southwest, the sounds of the sea."> CR>)>>

<ROUTINE GLOBAL-ROPE-F ()
	 <COND (<NOT ,ROPE-FLAG>
		<TELL %<TRAD "Qui non vedi nessuna corda." "You can't see any rope here."> CR>)
	       (<VERB? CLIMB-FOO>
		<V-CLIMB-UP ,P?DOWN T>)
	       (<VERB? TAKE MOVE CLIMB-ON>
		<COND (<NOT ,MAN-FLAG>
		       <TELL
%<TRAD "Una breve tirata ti convince che la corda è ben fissata in alto." "A short tug on the rope convinces you that it is securely fastened
from above."> CR>)
		      (<IN? ,CHEST ,MAN>
		       <SETG HOLDING-ROPE T>
		       <TELL
%<TRAD "Ti aggrappi saldamente alla corda." "You grab securely on to the rope."> CR>)
		      (T
		       <TELL
%<TRAD "L'uomo aggrotta la fronte. \"Può darsi che ti aiuti a salire, ma non prima di avere quel forziere.\" Indica il forziere vicino a te sulla sporgenza." "The man scowls. \"I may help you up, but not before I have that chest.\" He
points to the chest near you on the ledge."> CR>)>)
	       (<VERB? CLIMB-UP>
		<TELL
%<TRAD "Provi ad arrampicarti sulla corda, ma per quanto ti sforzi non riesci ad arrivare in cima." "You try to climb the rope, but you cannot reach the top even with your best
effort."> CR>)
	       (<VERB? TIE>
		<COND (<EQUAL? ,CHEST ,PRSO ,PRSI>
		       <TELL
%<TRAD "Ora il forziere è legato alla corda." "The chest is now tied to the rope."> CR>
		       <SETG CHEST-TIED T>
		       <COND (<AND ,MAN-FLAG <NOT ,MAN-GONE>>
			      <TELL
%<TRAD "L'uomo sopra di te sembra contento. \"Ecco un vero amico! Grazie infinite, davvero!\" Tira la corda, e il forziere sale fino in cima alla scogliera e scompare alla vista. Con una breve risata, scompare anche lui. \"Torno fra poco!\" sono le sue ultime parole." "The man above you looks pleased. \"Now there's a good friend! Thank
you very much, indeed!\" He pulls on the rope and the chest is lifted
to the top of the cliff and out of sight. With a short laugh, he
disappears. \"I'll be back in a short while!\" are his last words."> CR>
			      <MOVE ,CHEST ,MAN>
			      <FSET ,CHEST ,TOUCHBIT>
			      <SETG CHEST-TIED <>>
			      <SETG ROPE-FLAG <>>
			      <ENABLE <QUEUE I-MAN-RETURNS 10>>
			      <SETG MAN-FLAG <>>
			      <RTRUE>)>
		       <RTRUE>)
		      (<EQUAL? ,ME ,PRSI ,PRSO>
		       <COND (<AND ,MAN-FLAG <IN? ,CHEST ,MAN>>
			      <TELL
%<TRAD "\"Aggrappati e basta!\" urla l'uomo." "\"Just grab onto it!\", the man bellows."> CR>)
			     (,MAN-FLAG
			      <TELL
%<TRAD "L'uomo sembra seccato. \"Voglio il forziere, non te!\" sbotta. \"Smettila di fare lo stupido e passamelo!\"" "The man looks cross. \"I want the chest, not you!\" he snaps. \"Now stop
fooling around and pass it up!\""> CR>)
			     (T
			      <TELL
%<TRAD "Non riesci a legarti la corda addosso." "You're unable to tie the rope around yourself."> CR>)>)
		      (T
		       <TELL
%<TRAD "Lì non riesci a legare la corda." "You're unable to tie the rope to that."> CR>)>)
	       (<VERB? UNTIE>
		<COND (,CHEST-TIED
		       <SETG CHEST-TIED <>>
		       <TELL
%<TRAD "Ora il forziere è slegato dalla corda." "The chest is now disconnected from the rope."> CR>)
		      (T
		       <TELL
%<TRAD "La corda non è legata a niente." "The rope isn't tied to anything."> CR>)>)>>

<GLOBAL CHEST-TIED <>>
<GLOBAL HOLDING-ROPE <>>

<ROUTINE I-MAN-RETURNS ()
	 <SETG ROPE-FLAG T>
	 <COND (<==? ,HERE ,CLIFF-LEDGE>
		<TELL
%<TRAD "Una voce familiare ti chiama dall'alto. \"Sei ancora lì?\" tuona con una risata volgare. \"Be', allora aggrappati alla corda e vediamo che si può fare.\" La corda cade a portata di mano." "A familiar voice calls down to you. \"Are you still there?\" he bellows with a
coarse laugh. \"Well, then, grab onto the rope and we'll see what we can do.\"
The rope drops to within your reach."> CR>
		<SETG MAN-FLAG T>
		<ENABLE <QUEUE I-MAN-LIFT -1>>
		<RTRUE>)>>

<GLOBAL LIFT-WAIT 0>

<ROUTINE I-MAN-LIFT ()
	 <COND (<NOT <==? ,HERE ,CLIFF-LEDGE>>
		<QUEUE I-MAN-LIFT 0>
		<MOVE ,CHEST ,CLIFF>
		<FSET ,CHEST ,OPENBIT>
		<SETG CHEST-OPENED T>
		<REMOVE ,MAN>
		<RFALSE>)
	       (,HOLDING-ROPE
		<TELL
%<TRAD "L'uomo comincia a tirare la corda, e in pochi istanti arrivi in cima alla scogliera. L'uomo toglie dal forziere gli ultimi oggetti preziosi e si prepara ad andarsene. \"Sei stato di parola! Ecco, prendi questo, per quello che vale! Io non credo che ne avrò bisogno!\" Ti porge un semplice bastone di legno preso dal fondo del forziere e si mette a esaminare i suoi tesori." "The man starts to heave on the rope and within a few moments you arrive at
the top of the cliff. The man removes the last few valuables from the chest
and prepares to leave. \"You've been a good sport! Here, take this, for
whatever good it is! I can't see that I'll be needing one!\" He hands you a
plain wooden staff from the bottom of the chest and begins examining his
valuables."> CR>
		<QUEUE I-MAN-LIFT 0>
		<MOVE ,STAFF ,WINNER>
		<SETG HOLDING-ROPE <>>
		<SETG ROPE-FLAG T>
		<MOVE ,WINNER ,CLIFF>
		<MOVE ,CHEST ,CLIFF>
		<FSET ,CHEST ,OPENBIT>
		<TELL
%<TRAD "Il forziere, aperto e vuoto, è ai tuoi piedi." "The chest, open and empty, is at your feet."> CR>
		<SETG CHEST-OPENED T>
		<MOVE ,MAN ,CLIFF>
		<ENABLE <QUEUE I-MAN-LEAVES -1>>
		<RTRUE>)
	       (<G? <SETG LIFT-WAIT <+ ,LIFT-WAIT 1>> 4>
		<TELL
%<TRAD "\"Be', non ho tutto il giorno. Ci si vede.\" Facendoti piovere addosso della ghiaia, scompare alla vista." "\"Well, I don't have all day. See you around sometime.\" Showering you with
gravel, he disappears from sight."> CR>
		<SETG MAN-FLAG <>>
		<MOVE ,CHEST ,CLIFF>
		<FSET ,CHEST ,OPENBIT>
		<SETG CHEST-OPENED T>
		<QUEUE I-MAN-LIFT 0>)
	       (T
		<TELL
%<TRAD "L'uomo sembra impaziente. \"Allora, sali o no?\"" "The man appears impatient. \"Are you coming up then, or not?\""> CR>)>>

<GLOBAL CHEST-OPENED <>>

<ROUTINE CHEST-F ()
	 <COND (,CHEST-OPENED
		<COND (<AND <VERB? TIE> <==? ,ROPE ,PRSO ,PRSI>>
		       <TELL %<TRAD "E a che servirebbe?" "What's the point?"> CR>)
		      (<AND <VERB? PUT> <EQUAL? ,PRSO ,STAFF ,LAMP ,TORCH>>
		       <TELL %<TRAD "Non ci entra." "It doesn't fit.">>
		       <COND (<EQUAL? ,PRSO ,STAFF>
			      <TELL
%<TRAD " È davvero strano, però, visto che il bastone viene proprio da lì." " Awfully peculiar, though, since it's where the staff came from.">>)>
		       <CRLF>)
		      (T <RFALSE>)>)
	       (<VERB? OPEN UNLOCK>
		<COND (,MAN-FLAG
		       <TELL
%<TRAD "L'uomo ti chiama dall'alto. \"È questa che cerchi?\" ridacchia, agitando una piccola chiave sopra la testa. Provi ad aprire il forziere, ma è chiuso a chiave." "The man calls down to you. \"Is this what you're looking for?\" he cackles,
waving a small key over his head. You try to open the chest, but it is
locked."> CR>)
		      (T
		       <TELL
%<TRAD "Il forziere è chiuso a chiave e non si può aprire." "The chest is locked and cannot be opened."> CR>)>)>>

<GLOBAL ROPE-FLAG T>

<ROUTINE I-MAN-LEAVES ()
	 <COND (<NOT <==? ,HERE ,CLIFF>>
		<REMOVE ,MAN>
		<SETG MAN-GONE T>
		<SETG MAN-FLAG <>>
		<SETG ROPE-FLAG T>
		<QUEUE I-MAN-LEAVES 0>
		<RFALSE>)
	       (<PROB 40>
		<TELL
%<TRAD "Il tuo \"amico\", con mossa rapida, si infila dietro qualche albero e scompare alla vista." "Your \"friend\", moving quickly, dodges behind some trees and is lost from
sight."> CR>
		<REMOVE ,MAN>
		<SETG MAN-FLAG <>>
		<SETG MAN-GONE T>
		<SETG ROPE-FLAG T>
		<QUEUE I-MAN-LEAVES 0>
		<RTRUE>)
	       (T
		<TELL
%<TRAD "Il tuo \"amico\" esamina i suoi tesori con grande orgoglio." "Your \"friend\" examines his valuables with great pride."> CR>)>>

<ROUTINE MAN-F ()
	 <COND (<VERB? HELLO>
		<TELL
%<TRAD "Risponde allegramente. \"È una splendida giornata, vero?\"" "He responds cheerfully. \"It is a wonderful day, isn't it?\""> CR>)
	       (<HELLO? ,MAN>
		<TELL
%<TRAD "L'uomo è tutto preso a esaminare il suo bottino e non sembra sentirti." "The man is thoroughly engrossed in the examination of his booty and
doesn't seem to hear you."> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "L'uomo è tarchiato e di media statura, con la barba di qualche giorno. Sotto il braccio tiene un bel po' di oggetti preziosi, presumibilmente presi dal forziere, ora aperto." "The man is stocky and of medium height, with several days' growth of stubble
on his face. He is carrying a number of valuables under his arm, presumably
from the now-open chest."> CR>)
	       (<VERB? ATTACK>
		<COND (<==? ,PRSI ,SWORD>
		       <TELL
%<TRAD "L'uomo è colto di sorpresa e la spada lo colpisce. Ti afferra e ti butta a terra" "The man is taken by surprise and is hit with the sword. He grabs you
and throws you to the ground">>
		       <COND (<EQUAL? <LOC ,STAFF> ,WINNER ,HERE>
			      <TELL %<TRAD ", spezzando il bastone," ", breaking the staff in the process">>
			      <REMOVE ,STAFF>
			      <MOVE ,BROKEN-STAFF ,HERE>)>
		       <TELL %<TRAD " ma tu lo finisci con un rapido affondo al petto. Muore, e scompare senza cerimonie, nel solito stile del Grande Impero Sotterraneo. Restano i suoi oggetti preziosi." ", but you
finish him off with a quick thrust to the chest. He dies, and disappears
without ceremony in the usual style of the Great Underground Empire.
His assorted valuables remain behind."> CR>
		       <REMOVE ,MAN>
		       <MOVE ,VALUABLES ,HERE>
		       <FCLEAR ,VALUABLES ,NDESCBIT>
		       <QUEUE I-MAN-LEAVES 0>
		       <SETG MAN-GONE T>)
		      (T <TELL %<TRAD "Con quello non gli faresti alcun male!" "You wouldn't hurt him with that!"> CR>)>)>>

<ROUTINE VALUABLES-F ()
	 <COND (<AND <VERB? TAKE PUT MOVE> <IN? ,MAN ,CLIFF>>
		<TELL
%<TRAD "L'uomo si ritrae di scatto. \"Questa è roba mia. Il forziere è mio e i preziosi sono miei. Ne hai di faccia tosta, a cercare di portarmeli via dopo che ti ho salvato così!\"" "The man recoils sharply. \"These here things are mine. It's my chest and
they're my valuables. You've a lot of nerve trying to take them from me
after me saving you like that!\""> CR>)
	       (<AND ,MAN-GONE <IN? ,VALUABLES ,MAN>>
		<TELL
%<TRAD "Quali oggetti preziosi?" "What valuables?"> CR>)>>

<ROUTINE ROPE-F ()
	 <COND (<VERB? TAKE MOVE>
		<COND (,ROPE-FLAG
		       <TELL
%<TRAD "La corda è legata a un albero." "The rope is tied to a tree."> CR>)>)
	       (<VERB? CLIMB-FOO>
		<V-CLIMB-UP ,P?DOWN T>)
	       (<VERB? BURN>
		<TELL
%<TRAD "La corda non prende fuoco." "The rope won't catch fire."> CR>)
	       (<VERB? UNTIE>
		<TELL
%<TRAD "La corda è legata molto stretta e non si può sciogliere." "The rope is very securely tied and cannot be undone."> CR>)
	       (<AND <VERB? CUT> <==? ,PRSI ,SWORD>>
		<TELL
%<TRAD "La corda è fatta di roba piuttosto robusta e non si taglia." "The rope is made of pretty tough stuff and won't cut."> CR>)>>
		     
<ROUTINE GLOBAL-MAN-F ()
	 <COND (<==? ,HERE ,CLIFF>
		<COND (,MAN-GONE
		       <TELL
%<TRAD "L'hai perso di vista fra gli alberi." "You've lost him among the trees."> CR>)
		      (T
		       <TELL
%<TRAD "Qui non vedi nessun uomo." "You can't see any man here."> CR>)>)
	       (<NOT ,MAN-FLAG>
		<TELL
%<TRAD "Qui non vedi nessun uomo." "You can't see any man here."> CR>)
	       (<VERB? GIVE>
		<TELL
%<TRAD "Non gli sei nemmeno vicino!" "You aren't even close to him!"> CR>)
	       (<VERB? HELLO>
		<TELL
%<TRAD "L'uomo ricambia il saluto con un cenno amichevole." "The man waves back in a friendly way."> CR>)
	       (<HELLO? ,GLOBAL-MAN>
		<TELL
%<TRAD "Ti risponde urlando: \"Cosa hai detto? Non ti sento bene." "He yells back, \"What's that you say? I can't hear you very well.">>
		<COND (<NOT ,CHEST-LIFTED>
		       <TELL
%<TRAD " Lega la corda al forziere e basta, poi potremo chiacchierare!\" Fa un gran sorriso." " Just tie the rope to the chest and we can chat afterwards!\" He smiles
broadly.">>)
		      (T <TELL "\"">)>
		<CRLF>)
	       (<VERB? ATTACK MUNG>
		<TELL
%<TRAD "A questa distanza è difficile che tu ci riesca." "It's unlikely you'll succeed at this distance."> CR>)
	       (<AND <VERB? THROW> <==? ,PRSI ,GLOBAL-MAN> <IN? ,PRSO ,WINNER>>
		%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "vola" "volano"> " verso l'alto, ma non abbastanza da colpire l'uomo. A lui però sembra divertente, soprattutto quando " <SP ,PRSO "ripassa" "ripassano"> " a pochi centimetri dalla tua testa. \"Stiamo perdendo tempo. Fai il bravo e lega la corda!\"" CR> '<TELL
"The " D ,PRSO " flies upward, but not nearly far enough to hit the man. It
does seem to amuse him, however, especially as it passes within inches of
your head. \"We're wasting time now. Be a good fellow and tie the rope!\"" CR>>
		<MOVE ,PRSO ,HERE>)>>

<ROUTINE LAKE-F ()
	 <COND (<VERB? THROUGH LEAP BOARD>
		<COND (<EQUAL? ,HERE ,LAKE-SHORE ,FAR-SHORE ,SOUTH-SHORE>
		       <GO-ON-LAKE>)
		      (<==? ,HERE ,ON-LAKE>
		       <GOTO ,IN-LAKE>)
		      (T
		       <TELL %<TRAD "Ma dove credi di essere?" "Just where do you think you are?"> CR>)>)
	       (<VERB? LOOK-UNDER>
		<COND (<==? ,HERE ,ON-LAKE>
		       <TELL
%<TRAD "Da qui non riesci a distinguere bene il fondo del lago..." "You can't quite make out the bottom of the lake from here..."> CR>)
		      (T <TELL
%<TRAD "Da qui non riesci a vedere sotto la superficie." "You can't see under the surface from here."> CR>)>)>>

<ROUTINE IN-LAKE-F (RARG)
	 <COND (<==? .RARG ,M-ENTER>
		<ENABLE <QUEUE I-IN-LAKE 3>>)
	       (<AND <==? .RARG ,M-BEG>
		     <VERB? TAKE>
		     <NOT <EQUAL? ,PRSO ,SHINY-OBJECT>>>
		<COND (<G? <WEIGHT ,WINNER> 25>
		       <TELL %<TRAD "Non puoi portare così tanta roba sott'acqua." "You can't carry that much underwater."> CR>)
		      (<NOT <FSET? ,PRSO ,TAKEBIT>>
		       <TELL %<TRAD "Quello non puoi prenderlo!" "You can't take that!"> CR>)
		      (<PROB 30>
		       %<TRAD '<TELL "Per un attimo " THE ,PRSO " " <SP ,PRSO "è" "sono"> " in mano tua, ma poi ti " <SP ,PRSO "sfugge" "sfuggono"> "." CR> '<TELL "The " D ,PRSO
" is yours for a moment, but drops from your grasp." CR>>)>)
	       (<==? .RARG ,M-END>
		<COND (<PROB 10>
		       <TELL
%<TRAD "Nei paraggi nuota un pesce grosso e dall'aria affamata." "A large and hungry-looking fish is swimming in the neighborhood."> CR>)
		      (<AND <PROB 4> <NOT ,INVIS>>
		       <QUEUE I-ROC 0>
		       <QUEUE I-ON-LAKE 0>
		       <JIGS-UP
%<TRAD "Oh, no! Un pesce enorme ti ha appena inghiottito in un boccone!" "Oh, no! A tremendous fish just swallowed you whole!">>)
		      (<IN? ,SHINY-OBJECT ,HERE>
		       <COND (<==? ,MOVES ,LAST-MOVES> <RTRUE>)
			     (<PROB 40>
			      <TELL
%<TRAD "Con la coda dell'occhio vedi comparire nella sabbia un piccolo oggetto luccicante. Un attimo dopo non c'è più!" "Out of the corner of your eye, a small, shiny object appears in the
sand. A moment later, it is gone!"> CR>)
			     (<PROB 70>
			      <TELL
%<TRAD "Per un istante intravedi qualcosa che luccica nella sabbia." "You catch a brief glimpse of something shiny in the sand."> CR>)
			     (T
			      <TELL
%<TRAD "Per un momento qualcosa che scintilla nella sabbia attira la tua attenzione." "Something sparkling in the sand catches your eye for a moment."> CR>)>
		       <SETG LAST-MOVES ,MOVES>)>)>>

<GLOBAL LAST-MOVES 0>

<ROUTINE I-IN-LAKE ()
	 <COND (<==? ,HERE ,IN-LAKE>
		<TELL
%<TRAD "Resti senz'aria e torni in superficie." "You run out of air and return to the surface."> CR>
		<GOTO ,ON-LAKE>)>>

<GLOBAL LAKE-POINT <>>

<ROUTINE ON-LAKE-F (RARG)
	 <COND (<==? .RARG ,M-ENTER>
		<QUEUE I-IN-LAKE 0>
		<COND (<NOT ,LAKE-POINT>
		       <SETG SCORE <+ ,SCORE 1>>
		       <SETG LAKE-POINT T>)>)
	       (<AND <==? .RARG ,M-BEG> <VERB? LEAP> <NOT ,PRSO>>
		<DO-WALK ,P?DOWN>
		<RTRUE>)>>

<GLOBAL CURRENT-LAMP LAMP>

<ROUTINE GO-ON-LAKE ("AUX" F N (TOLD <>))
	 <COND (<SET F <FIRST? ,WINNER>>
		<REPEAT ()
			<SET N <NEXT? .F>>
			<COND (<NOT <FSET? .F ,WEARBIT>>
			       <MOVE .F ,IN-LAKE>
			       <COND (<==? .F ,TORCH>
				      <REMOVE ,TORCH>
				      <MOVE ,FRIED-TORCH ,IN-LAKE>)
				     (<EQUAL? .F ,LAMP>
				      <MOVE ,LAMP ,LOCAL-GLOBALS>
				      <MOVE ,FRIED-LAMP ,IN-LAKE>
				      <SETG CURRENT-LAMP ,FRIED-LAMP>)
				     (<==? .F ,WAYBREAD>
				      <REMOVE ,WAYBREAD>)>
			       <COND (<NOT .TOLD>
				      <SET TOLD T>
				      <TELL
%<TRAD "Lo shock dell'acqua gelida ti ha fatto cadere nel lago tutto quello che avevi!" "The shock of entering the frigid water has made you drop all your
possessions into the lake!"> CR>)>)>
			<COND (<NOT .N> <RETURN>)
			      (T <SET F .N>)>>)>
	 <COND (<NOT .TOLD>
		<TELL
%<TRAD "Sei quasi paralizzato dall'acqua gelida mentre nuoti verso il centro del lago." "You are nearly paralyzed by the icy waters as you swim into the
center of the lake."> CR>)>
	 <CRLF>
	 <GOTO ,ON-LAKE>
	 <SETG LAKE-TIME 0>
	 <ENABLE <QUEUE I-ON-LAKE -1>>>

<GLOBAL LAKE-TIME <>>

<ROUTINE I-ON-LAKE ()
	 <SETG LAKE-TIME <+ ,LAKE-TIME 1>>
	 <COND (<AND <PROB 10> <==? ,HERE ,ON-LAKE> <NOT ,INVIS>>
		<TELL
%<TRAD "Un roc gigantesco, che era nascosto tra le rocce, punta dritto verso di te con le fauci spalancate!" "A giant roc, previously hidden among the rocks, is heading right toward you,
its mouth gaping wide!"> CR>
		<ENABLE <QUEUE I-ROC 2>>)
	       (<NOT <EQUAL? ,HERE ,ON-LAKE ,IN-LAKE>>
		<QUEUE I-ON-LAKE 0>
		<QUEUE I-IN-LAKE 0>
		<QUEUE I-ROC 0>
		<RFALSE>)
	       (<==? ,LAKE-TIME 4>
		<TELL
%<TRAD "L'acqua gelida comincia a farsi sentire. Non potrai resistere ancora a lungo." "The icy waters are taking their toll. You will not be able to hold out
much longer."> CR>)
	       (<==? ,LAKE-TIME 6>
		<TELL
%<TRAD "Stai diventando molto debole. Faresti meglio a uscire dall'acqua prima di annegare!" "You are becoming very weak. You had better leave the water before you
drown!"> CR>)
	       (<==? ,LAKE-TIME 8>
		<QUEUE I-ON-LAKE 0>
		<QUEUE I-IN-LAKE 0>
		<QUEUE I-ROC 0>
		<JIGS-UP
%<TRAD "Le forze ti abbandonano, e anneghi nell'acqua gelida." "Your strength gives out, and you drown in the frigid waters.">>)>>

<ROUTINE I-ROC ()
	 <COND (<AND <==? ,HERE ,ON-LAKE> <NOT ,INVIS>>
		<QUEUE I-ON-LAKE 0>
		<QUEUE I-IN-LAKE 0>
		<JIGS-UP
%<TRAD "Il roc ti afferra fra le fauci e ti mangia per pranzo." "The roc snatches you in its jaws and has you for lunch.">>)>>

<ROUTINE SHINY-OBJECT-F ()
	 <COND (<AND <VERB? TAKE FIND> <NOT <IN? ,AMULET ,WINNER>>>
		<COND (<PROB 50>
		       <REMOVE ,SHINY-OBJECT>
		       <MOVE ,AMULET ,WINNER>
		       <THIS-IS-IT ,AMULET>
		       <FCLEAR ,AMULET ,NDESCBIT>
		       <TELL
%<TRAD "Raggiungi l'oggetto luccicante. È un semplice amuleto d'oro!" "You reach the shiny object. It is a simple golden amulet!"> CR>)
		      (T
		       <TELL
%<TRAD "L'oggetto luccicante ti sfugge di mano e ricade sul fondo del lago, dove la sabbia lo ricopre." "The shiny object slips from your grasp and back onto the floor of
the lake, where it is covered in sand."> CR>)>)>>

<ROUTINE SAND-F ()
	 <COND (<VERB? DIG>
		<TELL %<TRAD "Non trovi niente di insolito." "You don't come across anything unusual."> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Sul fondo del lago non c'è niente di notevole, a parte qualche pianta e un po' di alghe." "There is nothing notable on the floor of the lake, except some plants
and algae."> CR>)
	       (<VERB? TAKE>
		<TELL %<TRAD "Ti scivola tra le dita." "It slips through your fingers."> CR>)>>

<ROUTINE ALGAE-F ()
	 <COND (<VERB? EAT> <TELL %<TRAD "Bleeeah!" "Yeecchhhh!"> CR>)>>

<ROUTINE FRIED-LAMP-F ()
	 <COND (<VERB? LAMP-ON>
		<TELL
%<TRAD "La lanterna non funziona (probabilmente perché si è bagnata)." "The lamp isn't functioning (probably from having gotten wet)."> CR>)>>

<GLOBAL VIEW-POINT 1>

<ROUTINE I-VIEW-SNAP ()
	 <TELL %<TRAD "All'improvviso ti ritrovi di nuovo nella stanza del tavolo panoramico!" "You suddenly find yourself back in the viewing room!"> CR>
	 <GOTO ,VIEW-ROOM <>>
	 <RTRUE>>

<ROUTINE VIEWING-TABLE-F ("AUX" L)
	 <COND (<VERB? RUB>
		<SETG SCORE <+ ,SCORE ,VIEW-POINT>>
		<SETG VIEW-POINT 0>
		<TELL
%<TRAD "Tocchi il tavolo e all'istante vieni trasportato in un altro posto!" "You touch the table and are instantly transported to another place!"> CR>
		<CRLF>
		<ENABLE <QUEUE I-VIEW-SNAP 3>>
		<GOTO <GET ,VIEW-ROOMS ,ACTIVE-VIEW>>
		<RTRUE>)
	       (<VERB? EXAMINE LOOK-INSIDE>
		<TELL
%<TRAD "La superficie è pallida e uniforme, ma lentamente prende forma un'immagine!" "The surface is pale and featureless, but slowly, an image takes shape!"> CR>
	        <TELL <GET ,VIEWS ,ACTIVE-VIEW> CR>
		<TELL
%<TRAD "L'immagine svanisce lentamente." "The image slowly fades."> CR>)>>

<ROUTINE I-VIEW-CHANGE ()
	 <SETG ACTIVE-VIEW <+ ,ACTIVE-VIEW 1>>
	 <COND (<==? ,ACTIVE-VIEW 5> <SETG ACTIVE-VIEW 1>)>
	 <QUEUE I-VIEW-CHANGE 4>
	 <COND (<==? ,HERE ,VIEW-ROOM>
		<TELL
%<TRAD "L'indicatore sopra il tavolo lampeggia per un attimo, poi passa a \"" "The indicator above the table flickers briefly, then changes to \"">>
		<TELL <GET ,VIEW-ROMANS ,ACTIVE-VIEW> "\"." CR>)>>

<ROUTINE VIEW-ROOM-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in una piccola camera scavata nella roccia, con l'unica uscita a nord. A una parete è fissato un tavolo con la scritta \"Vista Panoramica\", la cui superficie uniforme è inclinata verso di te. Si direbbe che il tavolo servisse a indicare i punti interessanti del panorama, come quelli che si trovano in molti parchi. D'altra parte, il posto è tutt'altro che spazioso e nemmeno con la più fervida fantasia lo si potrebbe definire panoramico. Un indicatore sopra il tavolo segna \"" "You are in a small chamber carved in the rock, with the sole exit to the
north. Mounted on one wall is a table labelled \"Scenic Vista,\" whose
featureless surface is angled toward you. One might believe that the table
was used to indicate points of interest in the view from this spot, like those
found in many parks. On the other hand, your surroundings are far from
spacious and by no stretch of the imagination could this spot be considered
scenic. An indicator above the table reads \"">>
		<TELL <GET ,VIEW-ROMANS ,ACTIVE-VIEW> "\"." CR>)>>
		
<GLOBAL VIEW-ROMANS <TABLE 0 "I" "II" "III" "IV">>

<GLOBAL ACTIVE-VIEW 1>

<GLOBAL VIEW-ROOMS <LTABLE TIMBER-ROOM ROOM-8 DAMP-PASSAGE ZORK-IV>>

<GLOBAL VIEWS <LTABLE
%<TRAD "Vedi un passaggio ingombro di travi spezzate. In fondo alla stanza si intravede un'apertura strettissima." "You see a passage cluttered with broken timbers. An extremely narrow opening
can be seen at the end of the room.">
%<TRAD "Vedi una stanzetta dalle pareti grezze. Su una parete è rozzamente scalpellato il numero \"8\". L'unica uscita visibile sembra una macchia sfocata." "You see a tiny room with rough walls. Chiseled crudely on one wall is the
number \"8\". The only apparent exit seems to be a blur.">
%<TRAD "Vedi un'ampia stanza da cui partono due passaggi quasi identici, verso est e verso nord-est. Un largo canale scende ripido nella stanza e sembra bloccato dalle macerie." "You see a wide room with two nearly identical passages leading east and
northeast. A wide channel descends steeply into the room and seems to be
blocked by rubble.">
%<TRAD "Vedi l'interno di un enorme tempio, rozzamente costruito con blocchi di basalto. Torce tremolanti gettano una luce giallastra su un altare ancora bagnato del sangue di sacrifici umani, coperto di velluti macchiati e incrostati di sangue." "You see the interior of a huge temple rudely constructed of basalt blocks.
Flickering torches cast a sallow illumination over an altar still wet with the
blood of human sacrifice, its velvet covers stained and encrusted with gore.">>>

<ROUTINE CLIFF-OBJECT-F ()
	 <COND (<==? ,HERE ,CLIFF>
		<COND (<VERB? LEAP>
		       <JIGS-UP
%<TRAD "Avresti dovuto guardare, prima di saltare." "You should have looked before you leaped.">>)
		      (<VERB? CLIMB-DOWN>
		       <COND (,ROPE-FLAG
			      <GOTO ,CLIFF-LEDGE>
			      <RTRUE>)
			     (T <TELL %<TRAD "La caduta ti ucciderebbe." "The fall would kill you."> CR>)>)
		      (<AND <VERB? THROW-OFF> <==? ,PRSI ,CLIFF-OBJECT>>
		       <COND (<==? ,PRSO ,ROPE>
			      <TELL
%<TRAD "La corda penzola già oltre l'orlo della scogliera." "The rope is dangling over the side of the cliff already."> CR>
			      <RTRUE>)
			     (<NOT <IN? ,PRSO ,WINNER>>
			      %<TRAD '<TELL "Non hai " THE ,PRSO " con te." CR> '<TELL
"You aren't holding the " D ,PRSO "." CR>>
			      <RTRUE>)>
		       <MOVE ,PRSO ,CLIFF-LEDGE>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "vola" "volano"> " giù dalla scogliera e " <SP ,PRSO "atterra" "atterrano"> " fra le rocce più in basso." CR> '<TELL
"The " D ,PRSO " goes over the cliff and lands among the rocks below." CR>>
		       <COND (<==? ,PRSO ,LAMP>
			      <REMOVE ,PRSO>
			      <MOVE ,BROKEN-LAMP ,CLIFF-LEDGE>
			      <SETG CURRENT-LAMP ,BROKEN-LAMP>)
			     (<==? ,PRSO ,STAFF>
			      <REMOVE ,PRSO>
			      <MOVE ,BROKEN-STAFF ,CLIFF-LEDGE>)>
		       <RTRUE>)>)
	       (<VERB? CLIMB-UP>
		<TELL %<TRAD "Non hai abbastanza forza per scalare la scogliera." "You haven't enough strength to climb the cliff."> CR>)
	       (T <TELL %<TRAD "La scogliera è sopra di te!" "The cliff is above you!"> CR>)>>

<ROUTINE TREE-F ()
	 <COND (<VERB? CLIMB-UP CLIMB-FOO>
		<TELL %<TRAD "I tronchi sono troppo grossi per arrampicarsi." "The trunks are too large for you to climb them."> CR>)
	       (<AND <VERB? EXAMINE LOOK-INSIDE> <NOT ,MAN-SEEN>>
		<TELL
%<TRAD "Non sembra esserci nessuno, ma è difficile dirlo." "There seems to be nobody there, but it's hard to tell."> CR>)
	       (<VERB? BURN>
		<JIGS-UP
%<TRAD "Accorre la Forestale, che spegne sia l'incendio sia te." "Smokey the Bear puts out both the fire and you.">>)>>

<ROUTINE FRIED-TORCH-F ()
	 <COND (<VERB? LAMP-ON>
		<TELL %<TRAD "Non c'è speranza. La torcia è bagnata." "It's hopeless. The torch is wet."> CR>)>>

<ROUTINE TORCH-F ()
	 <COND (<VERB? LAMP-ON>
		<COND (<FSET? ,TORCH ,ONBIT> <TELL %<TRAD "È già accesa." "It's already lit."> CR>)
		      (T <TELL %<TRAD "Non hai niente per accenderla." "You have nothing to light it with."> CR>)>)
	       (<VERB? LAMP-OFF>
		<COND (<FSET? ,TORCH ,ONBIT>
		       <TELL %<TRAD "Riesci a spegnere la fiamma." "You manage to extinguish the flame."> CR>
		       <FCLEAR ,TORCH ,ONBIT>)
		      (T <TELL %<TRAD "È già spenta." "It has already been extinguished."> CR>)>)>>

;"Here's some ZORK I"

<OBJECT TIMBERS	;"was OTIMB"
	(IN TIMBER-ROOM)
	(SYNONYM TIMBERS PILE %<ITA TRAVI TRAVE MUCCHIO LEGNAME>)
	(ADJECTIVE WOODEN BROKEN %<ITA LEGNO SPEZZATA SPEZZATE>)
	(DESC %<TRAD "trave spezzata" "broken timber">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 50)>

<ROOM LADDER-TOP	;"was TLADD"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza molto piccola. In un angolo c'è una scala a pioli di legno, traballante, che scende. Forse si può scendere senza pericolo. C'è anche una scalinata che sale." "This is a very small room. In the corner is a rickety wooden
ladder, leading downward. It might be safe to descend. There is
also a staircase leading upward.">)
      (DESC %<TRAD "Cima della scala" "Ladder Top">)
      (DOWN TO LADDER-BOTTOM)
      (FLAGS RLANDBIT)
      (GLOBAL LADDER STAIRS)>

<OBJECT LADDER
	(IN LOCAL-GLOBALS)
	(SYNONYM LADDER %<ITA SCALA>)
	(ADJECTIVE WOODEN RICKETY NARROW %<ITA LEGNO TRABALLANTE STRETTA>)
	(DESC %<TRAD "scala di legno" "wooden ladder">)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT>)>

<ROOM LADDER-BOTTOM	;"was BLADD"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza piuttosto ampia. Da un lato c'è il fondo di una stretta scala a pioli di legno. A ovest e a sud ci sono passaggi che escono dalla stanza." "This is a rather wide room. On one side is the bottom of a
narrow wooden ladder. To the west and the south are passages
leaving the room.">)
      (DESC %<TRAD "Fondo della scala" "Ladder Bottom">)
      (SOUTH TO DEAD-END-5)
      (WEST TO TIMBER-ROOM)
      (UP TO LADDER-TOP)
      (FLAGS RLANDBIT)
      (GLOBAL LADDER)>

<ROOM DEAD-END-5	;"was DEAD7"
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC %<TRAD "Sei arrivato a un vicolo cieco nella miniera.|Qui c'è un mucchietto di carbone." "You have come to a dead end in the mine.|
There is a small pile of coal here.">)
      (NORTH TO LADDER-BOTTOM)
      (FLAGS RLANDBIT)>

<ROOM TIMBER-ROOM	;"was TIMBE"
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio lungo e stretto, ingombro di travi spezzate. Un passaggio largo arriva da est e, all'estremità ovest della stanza, diventa un passaggio strettissimo. Da ovest arriva una forte corrente d'aria." "This is a long and narrow passage, which is cluttered with broken
timbers. A wide passage comes from the east and turns at the
west end of the room into a very narrow passageway. From the west
comes a strong draft.">)
      (DESC %<TRAD "Stanza delle travi" "Timber Room">)
      (EAST TO LADDER-BOTTOM)
      (WEST TO LOWER-SHAFT
       IF EMPTY-HANDED
       ELSE %<TRAD "Con quel carico non puoi entrare in questo passaggio." "You cannot fit through this passage with that load.">)
      (ACTION NO-OBJS)
      (FLAGS RLANDBIT)>

<ROOM LOWER-SHAFT	;"was BSHAF"
      (IN ROOMS)
      (DESC %<TRAD "Stanza degli spifferi" "Drafty Room">)
      (SOUTH TO MACHINE-ROOM)
      (OUT TO TIMBER-ROOM)
      (EAST TO TIMBER-ROOM)
      (ACTION NO-OBJS)
      (FLAGS RLANDBIT)>

<ROOM MACHINE-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Sala macchine" "Machine Room">)
      (FLAGS RLANDBIT)>

<GLOBAL EMPTY-HANDED <>>

<ROUTINE NO-OBJS (RARG "AUX" F)
	 <COND (<==? .RARG ,M-BEG>
		<SET F <FIRST? ,WINNER>>
		<SETG EMPTY-HANDED T>
		<REPEAT ()
			<COND (<NOT .F> <RETURN>)
			      (<G? <WEIGHT .F> 4>
			       <SETG EMPTY-HANDED <>>
			       <RETURN>)>
			<SET F <NEXT? .F>>>
		<RFALSE>)>>

;"Stuff from ZORK II"

<ROOM ROOM-8
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola camera scavata nella roccia, alla fine di un breve cunicolo. Su una parete è rozzamente scalpellato il numero \"8\". L'unica uscita visibile, a est, sembra una macchia sfocata, e nella roccia risuona un ronzio fortissimo." "This is a small chamber carved out of the rock at the end of a short crawl.
On the wall is crudely chiseled the number \"8\". The only apparent exit,
to the east, seems to be a blur and a loud, whirring sound resounds through
the rock.">)
      (DESC %<TRAD "Stanza 8" "Room 8">)
      (FLAGS RLANDBIT)
      (EAST %<TRAD "Un vento feroce ti respinge dall'uscita." "You are repelled from the exit by a fierce wind.">)>

<OBJECT REPELLENT
	(IN ROOM-8)
	(SYNONYM REPELLENT CAN %<ITA BOMBOLETTA SPRAY>)
	(ADJECTIVE GRUE MAGIC %<ITA MAGICO>)
	(DESC %<TRAD "Repellente Magico per Grue Frobozz" "Frobozz Magic Grue Repellent">)
	(FLAGS TAKEBIT READBIT)
	(ACTION REPELLENT-FCN)
	(FDESC
%<TRAD "In un angolo c'è una bomboletta spray. A grandi lettere c'è scritto «Repellente Magico per Grue Frobozz»." "A spray can is in the corner. In large type is the legend \"Frobozz Magic
Grue Repellent.\"">)
	(TEXT
%<TRAD "!!! REPELLENTE MAGICO PER GRUE FROBOZZ !!!||Istruzioni per l'uso: applicare abbondantemente sulla creatura da proteggere. La durata dell'effetto è imprevedibile. Da usare solo al posto della morte!||(Nessuna garanzia, né esplicita né implicita)" "!!! FROBOZZ MAGIC GRUE REPELLENT !!!|
|
Instructions for use: Apply liberally to creature to be protected.
Duration of effect is unpredictable. Use only in place of death!|
|
(No warranty expressed or implied)">)>

<ROUTINE REPELLENT-FCN ()
	 <COND (<VERB? SHAKE>
		<COND (,SPRAY-USED? <TELL %<TRAD "La bomboletta sembra vuota." "The can seems empty."> CR>)
		      (T <TELL %<TRAD "Da dentro viene uno sciacquio." "There is a sloshing sound from inside."> CR>)>)
	       (<VERB? BURN>
		<JIGS-UP
%<TRAD "La bomboletta esplode e tu fai una morte orribilmente puzzolente." "The can explodes and you die a horribly smelly death.">>)
	       (<AND <VERB? SPRAY PUT-ON> <==? ,PRSO ,REPELLENT>>
		<COND (,SPRAY-USED?
		       <TELL
%<TRAD "Il repellente è finito." "The repellent is all gone."> CR>)
		      (<NOT ,PRSI>
		       <SETG SPRAY-USED? T>
		       <TELL
%<TRAD "Per qualche istante lo spray puzza in modo incredibile, poi si disperde." "The spray stinks amazingly for a few moments, then drifts away."> CR>)
		      (ELSE
		       <COND (<==? ,PRSI ,ME>
			      <ENABLE <QUEUE I-SPRAY 5>>
			      <SETG SPRAYED? T>)>
		       <SETG SPRAY-USED? T>
		       <TELL
%<TRAD "Lo spray puzza di un misto di calzini vecchi e gomma bruciata. Se fossi un grue, starei di sicuro alla larga!" "The spray smells like a mixture of old socks and burning rubber. If
I were a grue I'd sure stay clear!"> CR>)>)>>

<GLOBAL SPRAY-USED? <>>

<ROUTINE I-SPRAY ()
	 <SETG SPRAYED? <>>
	 <TELL %<TRAD "Ora quell'odore orribile è molto meno pungente." "That horrible smell is much less pungent now."> CR>>

;"Stuff from ZORK IV"

<ROOM ZORK-IV
      (IN ROOMS)
      (DESC %<TRAD "Altare sacrificale" "Sacrificial Altar">)
      (FLAGS ONBIT RLANDBIT)
      (ACTION ZORK-IV-F)>

<ROUTINE ZORK-IV-F (RARG)
	 <COND (<==? .RARG ,M-ENTER>
		<JIGS-UP
%<TRAD "Altare sacrificale|Questo è l'interno di un enorme tempio dalla costruzione primitiva. Poche torce tremolanti gettano una luce giallastra sull'altare, ancora intriso del sangue di sacrifici umani. Dietro l'altare c'è un'enorme statua di un demone, che sembra protendersi verso di te con zanne grondanti e artigli affilati come rasoi. Alle tue spalle si leva un brusio, e voltandoti vedi centinaia di sagome curve e pelose. Dalle loro gole esce un canto gutturale. Vicino a te c'è una figura avvolta in una veste nerissima, che brandisce una spada enorme. Il canto si fa più forte mentre la figura si avvicina all'altare. La grande figura ti vede e avanza minacciosa. Infila una mano nel mantello e ne estrae un grande pugnale lucente. Ti trascina sull'altare e, fra i mormorii di approvazione della folla, ti squarcia l'addome con un taglio netto." "Sacrificial Altar|
This is the interior of a huge temple of primitive construction. A few
flickering torches cast a sallow illumination over the altar, which is
still drenched with the blood of human sacrifice. Behind the altar is an
enormous statue of a demon which seems to reach towards you with
dripping fangs and razor-sharp talons. A low noise begins behind you,
and you turn to see hundreds of hunched and hairy shapes. A guttural
chant issues from their throats. Near you stands a figure draped in a
robe of deepest black, brandishing a huge sword. The chant grows louder
as the robed figure approaches the altar. The large figure spots you and
approaches menacingly. It reaches into its cloak and pulls out a great,
glowing dagger. It pulls you onto the altar and, with a murmur of
approval from the throng, slices you neatly across your abdomen.">>)>>

;"Last Section"

<ROOM SOUTH-SHORE
      (IN ROOMS)
      (DESC %<TRAD "Riva sud" "Southern Shore">)
      (LDESC
%<TRAD "Sei sulla riva sud del lago. A ovest le rocce impediscono di passare, e a est la palude sempre più fitta rende quasi impossibile proseguire. A sud, dove la spiaggia incontra le rocce, distingui un passaggio buio che sale ripido nella roccia." "You are on the south shore of the lake. Rock formations prevent
movement to the west and thickening swamp to the east makes the going
all but impossible. To the south, where the beach meets a rock
formation, you can make out a dark passage sloping steeply upward into the
rock.">)
      (EAST %<TRAD "La palude è troppo fitta." "The swamp is too thick.">)
      (UP TO DARK-1)
      (NORTH %<TRAD "Se vuoi entrare nel lago, devi dirlo." "If you want to go into the lake, you should say so.">)
      (SOUTH TO DARK-1)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL LAKE)
      (PSEUDO "BEACH" SHORE-PSEUDO "SWAMP" SWAMP-PSEUDO %<ITA "RIVA" SHORE-PSEUDO "SPIAGGIA" SHORE-PSEUDO "PALUDE" SWAMP-PSEUDO>)>

<ROOM DARK-1
      (IN ROOMS)
      (DESC %<TRAD "Luogo buio" "Dark Place">)
      (NORTH TO SOUTH-SHORE)
      (SOUTH TO DARK-2)
      (UP TO DARK-2)
      (DOWN TO SOUTH-SHORE)
      (FLAGS RLANDBIT)>

<ROOM DARK-2
      (IN ROOMS)
      (DESC %<TRAD "Luogo buio" "Dark Place">)
      (NORTH TO DARK-1)
      (EAST TO KEY-ROOM)
      (UP TO KEY-ROOM)
      (DOWN TO DARK-1)
      (FLAGS RLANDBIT)>

<ROOM KEY-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza della chiave" "Key Room">)
      (WEST TO DARK-2)
      (DOWN TO AQ-1 IF COVER-MOVED
       		    ELSE %<TRAD "Non puoi passare attraverso un pezzo di metallo." "You can't walk through a piece of metal.">)
      (ACTION KEY-ROOM-F)
      (FLAGS RLANDBIT ONBIT)>

<ROOM AQ-1
      (IN ROOMS)
      (DESC %<TRAD "Acquedotto" "Aqueduct">)
      (UP %<TRAD "Il buco è troppo in alto sopra la tua testa." "The hole is too far above your head.">)
      (LDESC
%<TRAD "Sei in un largo canale di pietra, che faceva parte della rete idrica del Grande Impero Sotterraneo. L'acqua veniva da una cascata a sud, ormai prosciugata da tempo, e scorreva lungo l'acquedotto verso nord. Questa zona è illuminata dall'alto, anche se non si capisce da dove venga la luce." "You are in a wide stone channel, part of the water supply system for the
Great Underground Empire. The source of water was a waterfall to the south,
which has long since dried up. Water flowed along the aqueduct to the north.
This region is lit from above, although the source of light is not apparent.">)
      (SOUTH %<TRAD "Non puoi arrampicarti sulla cascata prosciugata." "You can't climb the dried-up waterfall.">)
      (NORTH TO AQ-2)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL AQUEDUCT WATER-CHANNEL MOSS)
      (PSEUDO %<VERSION? (ZIP "WATERF") (T "WATERFALL")> WATERFALL-PSEUDO %<ITA "CASCATA" WATERFALL-PSEUDO>)>

<ROOM AQ-2
      (IN ROOMS)
      (DESC %<TRAD "Arcata alta" "High Arch">)
      (NORTH TO AQ-3 IF AQ-FLAG ELSE %<TRAD "L'arcata davanti a te è crollata." "The arch before you is broken.">)
      (SOUTH TO AQ-1)
      (DOWN %<TRAD "È una bella caduta...." "It's a long way down....">)
      (FLAGS RLANDBIT ONBIT)
      (ACTION AQ-2-F)
      (GLOBAL AQUEDUCT WATER-CHANNEL MOSS)
      (PSEUDO "ARCH" ARCH-PSEUDO %<ITA "ARCO" ARCH-PSEUDO "ARCATA" ARCH-PSEUDO "ARCATE" ARCH-PSEUDO>)>

<ROOM AQ-3
      (IN ROOMS)
      (DESC %<TRAD "Scivolo d'acqua" "Water Slide">)
      (NORTH TO DAMP-PASSAGE)
      (DOWN TO DAMP-PASSAGE)
      (SOUTH TO AQ-2 IF AQ-FLAG ELSE %<TRAD "L'arcata a sud è crollata." "The arch to the south is broken.">)
      (FLAGS RLANDBIT ONBIT)
      (ACTION AQ-3-F)
      (GLOBAL AQUEDUCT WATER-CHANNEL MOSS)
      (PSEUDO "ARCH" ARCH-PSEUDO %<ITA "ARCO" ARCH-PSEUDO "ARCATA" ARCH-PSEUDO "ARCATE" ARCH-PSEUDO>)>

<OBJECT AQUEDUCT
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "acquedotto" "aqueduct">)
	(SYNONYM AQUEDUCT DUCT CHASM %<ITA ACQUEDOTTO BARATRO>)
	(ADJECTIVE STONE %<ITA PIETRA>)
	(ACTION AQUEDUCT-F)>

<OBJECT WATER-CHANNEL
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "canale" "channel">)
	(SYNONYM CHANNEL %<ITA CANALE>)
	(ADJECTIVE WATER %<ITA ACQUA>)
	(ACTION WATER-CHANNEL-F)>

<OBJECT MOSS
	(IN LOCAL-GLOBALS)
	%<ITA (FLAGS PLURALBIT)>
	(DESC %<TRAD "muschi e licheni" "moss and lichen">)
	(SYNONYM MOSS LICHEN %<ITA MUSCHIO MUSCHI LICHENE LICHENI>)
	(ACTION MOSS-F)>

<ROUTINE AQUEDUCT-F ()
	 <COND (<VERB? EXAMINE>
		<TELL
%<TRAD "L'acquedotto è grande e imponente. Probabilmente era il principale mezzo di trasporto dell'acqua nell'Impero." "The aqueduct is large and impressive. It was probably the major method
of water transport in the Empire."> CR>)
	       (<VERB? LEAP>
		<JIGS-UP
%<TRAD "Ti esibisci in un perfetto tuffo ad angelo sulle rocce sottostanti!" "You execute a perfect swan dive into the rocks below!">>)>>

<ROUTINE WATER-CHANNEL-F ()
	 <COND (<VERB? EXAMINE>
		<TELL
%<TRAD "Il canale è profondo circa un metro e largo tre, con il fondo arrotondato." "The channel is a few feet deep and ten feet wide, rounded on the bottom."> CR>)
	       (<VERB? BOARD>
		<COND (<==? ,HERE ,DAMP-PASSAGE>
		       <TELL
%<TRAD "Entrare nel canale non servirebbe a molto." "Getting into the channel wouldn't be of much use."> CR>)
		      (T
		       <TELL
%<TRAD "Ci sei già dentro. Altrimenti galleggeresti a mezz'aria sopra delle rocce molto cattive." "You're standing in it. Otherwise, you would be floating in midair above some
very nasty rocks."> CR>)>)>>

<ROUTINE MOSS-F ()
	 <COND (<VERB? TAKE MOVE>
		<TELL %<TRAD "Non essere sciocco." "Don't be silly."> CR>)>>

<ROUTINE AQ-2-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Ora sei su una delle arcate più alte dell'acquedotto, decine e decine di metri sopra un baratro roccioso. Da qui si capisce quanto fosse colossale l'opera. Sostegni di pietra si alzano dal fondo roccioso e formano arcate massicce, che attraversano la regione da nord a sud. Qui il canale che portava l'acqua è largo e profondo. A ovest, molto più in basso, distingui un balcone che deve avere un'ampia vista sull'acquedotto." "You are now on one of the tallest arches of the aqueduct, hundreds of feet
above a rocky chasm. The immensity of the aqueduct project is apparent from
here. Stone supports rise from the rock floor to form massive arches, which
traverse the region from north to south. The water-carrying channel here is
wide and deep. To the west and far below, you can make out a balcony which
must command a wide view of the aqueduct."> CR>
		<COND (<NOT ,AQ-FLAG>
		       <TELL
%<TRAD "A nord il canale si interrompe di colpo: un pilastro di sostegno si è sbriciolato, facendo precipitare l'arcata nel baratro." "The channel ends abruptly to your north where a supporting pillar has
crumbled, casting the arch into the chasm."> CR>)>)>> 

<ROUTINE AQ-3-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei vicino all'estremità nord di questo tratto dell'acquedotto. A sud, un po' in salita, il grosso dell'acquedotto si staglia minaccioso, torreggiando sopra una gola. A nord il canale precipita ripidissimo ed entra in un buco nella roccia. Con quei muschi e licheni umidi, sarebbe di sicuro un viaggio di sola andata." "You are near the northern end of this segment of the aqueduct system. To the
south and slightly uphill, the bulk of the aqueduct looms ominously, towering
above a gorge. To the north, the water channel drops precipitously and enters
a rocky hole. The damp moss and lichen would certainly make that a one-way
trip."> CR>
		<COND (<NOT ,AQ-FLAG>
		       <TELL
%<TRAD "La parte sud dell'acquedotto è irraggiungibile, perché una delle arcate che portavano l'acqua è crollata." "The southern part of the aqueduct system is inaccessable due to the
collapse of one of the water-bearing arches."> CR>)>)>>

<GLOBAL AQ-FLAG T>

<GLOBAL COVER-MOVED <>>

<OBJECT COVER
	(IN KEY-ROOM)
	(DESC %<TRAD "tombino" "manhole cover">)
	(SYNONYM COVER %<ITA TOMBINO COPERCHIO>)
	(ADJECTIVE MANHOLE LARGE %<ITA GRANDE TOMBINO>)
	(FLAGS NDESCBIT)
	(ACTION COVER-F)>

<ROUTINE COVER-F ()
	 <COND (<VERB? MOVE RAISE OPEN>
		<TELL
%<TRAD "Il tombino si sposta un po' di lato, rivelando un piccolo buco che scende nel buio." "The cover is moved a bit to one side, revealing a small hole leading into
darkness."> CR>
		<SETG COVER-MOVED T>)
	       (<VERB? TAKE>
		<TELL
%<TRAD "Il tombino è decisamente troppo pesante da prendere." "The cover is far too heavy to take."> CR>)>>

<ROUTINE KEY-ROOM-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei fra la roccia e il buio: come dire, fra l'incudine e il martello. Dall'alto una luce fioca illumina la stanza e rivela un solo sentiero buio, che scende a ovest." "You are between some rock and a dark place. The room is lit dimly from
above, revealing a lone, dark path sloping down to the west."> CR>
		<COND (,COVER-MOVED
		       <TELL
%<TRAD "Un pesante tombino è stato spostato, rivelando un passaggio buio qui sotto." "A heavy manhole cover has been moved to reveal a dark passage below."> CR>)
		      (T
		       <TELL
%<TRAD "Da un lato della stanza c'è un grande tombino." "To one side of the room is a large manhole cover."> CR>)>)>>

<OBJECT KEY
	(IN KEY-ROOM)
	(DESC %<TRAD "strana chiave" "strange key">)
	(FDESC
%<TRAD "La luce dall'alto sembra concentrarsi al centro della stanza, dove nella polvere c'è una sola chiave." "The light from above seems to be focused in the center of the room, where
a single key is lying in the dust.">)
	(SYNONYM KEY %<ITA CHIAVE>)
	(ADJECTIVE STRANGE RUSTY LONG SHORT HEAVY THIN SHARP POINTED %<ITA STRANA ARRUGGINITA LUNGA CORTA PESANTE SOTTILE APPUNTITA>)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 10)
	(ACTION KEY-F)>

<ROUTINE KEY-F ()
	 <COND (<AND <VERB? UNLOCK> <==? ,PRSI ,KEY>>
		<COND (<AND <==? ,PRSO ,BRONZE-DOOR> <==? ,HERE ,GOOD-CELL>>
		       <COND (,BRONZE-DOOR-LOCKED
			      <TELL
%<TRAD "La chiave sembra adattarsi alla forma della serratura. Basta un piccolo giro della mano, e il massiccio chiavistello cede." "The key seems to mold itself to the shape of the lock. With a mere
twist of your hand, the massive bolt gives way."> CR>)
			     (T <TELL %<TRAD "Lo è già." "It already is."> CR>)>
		       <SETG BRONZE-DOOR-LOCKED <>>
		       <RTRUE>)
		      (<==? ,PRSO ,BRONZE-DOOR>
		       <TELL
%<TRAD "La chiave si adatta alla serratura, ma non gira." "The key molds itself to the lock but will not turn."> CR>)
		      (<OR <EQUAL? ,PRSO ,CHEST>
			   <FSET? ,PRSO ,DOORBIT>>
		       <TELL
%<TRAD "La chiave, che all'inizio sembrava perfetta per la serratura, pare cambiare forma e non entra nel buco." "The key, which initially seemed certain to fit the lock, seems to change
shape and will not enter the keyhole."> CR>)>)
	       (<VERB? EXAMINE>
		<TELL <PICK-ONE ,KEY-DESCS> CR>
		<TELL
%<TRAD "È strano, però: la chiave sembra cambiare forma in continuazione." "Strange, though. The key seems to change shape constantly."> CR>)>>

<GLOBAL KEY-DESCS <LTABLE 0
%<TRAD "La chiave è lunga e pesante, un passe-partout." "The key is a long and heavy skeleton key.">
%<TRAD "La chiave è corta e tozza, di una forma che non va bene per nessuna serratura che tu abbia mai visto." "The key is short and stubby, shaped like no lock you have ever seen.">
%<TRAD "La chiave è rotonda e sottile, più simile a una matita che a una chiave." "The key is round and thin, more like a pencil than a key.">
%<TRAD "La chiave è lucida e ha molti denti." "The key is shiny with many prongs.">
%<TRAD "La chiave è affilata come una lesina, e molto arrugginita." "The key is sharp as an awl, and rusted badly.">>>

<OBJECT VIEW-INDICATOR
	(IN VIEW-ROOM)
	(DESC %<TRAD "indicatore" "indicator">)
	(SYNONYM INDICATOR DIAL %<ITA INDICATORE QUADRANTE>)
	(FLAGS NDESCBIT READBIT)
	(ACTION VIEW-INDICATOR-F)>

<ROUTINE VIEW-INDICATOR-F ()
	 <COND (<VERB? EXAMINE READ>
		<TELL %<TRAD "L'indicatore segna \"" "The indicator reads \"">
		      <GET ,VIEW-ROMANS ,ACTIVE-VIEW>
		      "\"." CR>)>>

<GLOBAL BOAT-SEEN <>>

<ROUTINE FLATHEAD-OCEAN-F (RARG)
	 <COND (<==? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei sulla riva di uno straordinario mare sotterraneo, protagonista di molte leggende fra gli avventurieri. Si sa che pochi sono arrivati fin qui, e ancora meno sono tornati. La risacca è forte e verso terra soffia una brezza. A est la costa sale ripida, e a sud le sabbie mobili impediscono di passare. Una nebbia fitta copre l'oceano e si estende sulle colline a est. Un sentiero va a nord lungo la spiaggia." "You are at the shore of an amazing underground sea, the topic of many a
legend among adventurers. Few were known to have arrived at this spot, and
fewer to return. There is a heavy surf and a breeze is blowing onshore.
The land rises steeply to the east and quicksand prevents movement to the
south. A thick mist covers the ocean and extends over the hills to the east.
A path heads north along the beach."> CR>
		<COND (<NOT <FSET? ,VIKING-SHIP ,INVISIBLE>>
		       <TELL
%<TRAD "Un'antica nave vichinga sta passando lungo la costa, con un vecchio marinaio incartapecorito al timone." "An ancient Viking ship is passing along the shore, an old and crusty
sailor at the helm."> CR>)>
		<RTRUE>)
	       (<AND <==? .RARG ,M-END>
		     <PROB 20>
		     <NOT ,BOAT-SEEN>
		     ,LIT>
		<SETG BOAT-SEEN T>
		<ENABLE <QUEUE I-BOAT-DISAPPEAR 2>>
		<TELL
%<TRAD "Lungo la costa ora passa una vecchia imbarcazione, che ricorda un'antica nave vichinga. In piedi sulla prua c'è un vecchio marinaio incartapecorito, che scruta l'oceano nella nebbia." "Passing alongside the shore now is an old boat, reminiscent of an ancient
Viking ship. Standing on the prow of the ship is an old and crusty sailor,
peering out over the misty ocean."> CR>
		<FCLEAR ,VIKING-SHIP ,INVISIBLE>)>>

<GLOBAL SHIP-GONE <>>

<ROUTINE I-BOAT-DISAPPEAR ()
	 <FSET ,VIKING-SHIP ,INVISIBLE>
	 <SETG SHIP-GONE T>
	 <COND (<==? ,HERE ,FLATHEAD-OCEAN>
		<TELL
%<TRAD "La nave scivola silenziosa nella nebbia e scompare alla vista." "The boat sails silently through the mist and out of sight."> CR>)>>

<OBJECT VIKING-SHIP
	(IN FLATHEAD-OCEAN)
	(DESC %<TRAD "nave vichinga" "Viking Ship">)
	(FLAGS NDESCBIT INVISIBLE %<ITA FEMBIT>)
	(ADJECTIVE VIKING %<ITA VICHINGA>)
	(SYNONYM BOAT SHIP CRAFT %<ITA NAVE BARCA>)>

<OBJECT VIAL
	(DESC %<TRAD "fiala" "vial">)
	(SYNONYM VIAL ODOR GIFT %<ITA FIALA BOCCETTA ODORE DONO>)
	(FLAGS TAKEBIT CONTBIT %<ITA FEMBIT>)
	(SIZE 3)
	(CAPACITY 3)
	(ACTION VIAL-F)>

<OBJECT POTION
	(IN VIAL)
	(DESC %<TRAD "liquido pesante ma invisibile" "heavy but invisible liquid">)
	(SYNONYM POTION LIQUID CONTENTS FLUID %<ITA LIQUIDO POZIONE CONTENUTO FLUIDO>)
	(ADJECTIVE HEAVY SWEET INVISIBLE SMELLING %<ITA PESANTE DOLCE INVISIBILE PROFUMATO>)
	(SIZE 2)
	(FLAGS)
	(ACTION POTION-F)>

<ROUTINE I-VISIBLE ()
	 <SETG INVIS <>>
	 <COND (<EQUAL? ,HERE ,MRG ,MRGE ,MRGW>
		<JIGS-UP
%<TRAD "Una delle figure di pietra (o forse tutte e due, è difficile dirlo) si anima di colpo e ti schiaccia con la sua mazza di pietra." "One of the stone figures (or maybe both, it's hard to tell) suddenly springs
to life and crushes you with his stone bludgeon.">>)>
	 <RFALSE>>

<ROUTINE POTION-F ()
	 <COND (<VERB? DRINK>
		<REMOVE ,POTION>
		<SETG INVIS T>
		<ENABLE <QUEUE I-VISIBLE 3>>
		<TELL
%<TRAD "\"Bevi\" il contenuto in un sorso, ma non sembra succedere niente di insolito." "You \"drink\" the contents in one gulp, but nothing unusual seems to have
happened as a result."> CR>)
	       (<AND <VERB? POUR-ON> <==? ,PRSO ,POTION>>
		<REMOVE ,POTION>
		%<TRAD '<TELL "Si versa " SUL ,PRSI " e svanisce." CR> '<TELL "It spills onto the " D ,PRSI " and vanishes." CR>>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Sembra che dentro ci sia qualcosa, ma non vedi niente, anche se la fiala è trasparente." "It feels like there's something inside, but you can't see anything even
though the vial is transparent."> CR>)
	       (<VERB? SMELL>
		<TELL
%<TRAD "La fiala (o qualcosa al suo interno) ha un odore dolce." "The vial (or something in it) smells sweet."> CR>)
	       (<VERB? DROP TAKE>
		<TELL
%<TRAD "Non sembra uscire niente, ma l'odore dolce lascia la fiala: per un momento sembra riempire l'aria, poi svanisce del tutto." "Nothing seems to come out, although the sweet smell disappears from
the vial, seeming to permeate the air briefly before fading entirely."> CR>
		<REMOVE ,POTION>)>>

<GLOBAL INVIS <>>

<ROUTINE VIAL-F ()
	 <COND (<VERB? FILL> <TELL %<TRAD "Non riesci a metterci dentro niente." "You can't seem to put anything in it."> CR>)
	       (<AND <VERB? DRINK-FROM> <IN? ,POTION ,VIAL>>
		<PERFORM ,V?DRINK ,POTION>
		<RTRUE>)
	       (<AND <VERB? SMELL> <IN? ,POTION ,VIAL>>
		<PERFORM ,V?SMELL ,POTION>
		<RTRUE>)
	       (<AND <VERB? SHAKE> <IN? ,POTION ,VIAL> <FSET? ,VIAL ,OPENBIT>>
		<TELL
%<TRAD "Non sembra uscire niente, ma ora la fiala è più leggera." "Nothing seems to come out, although the vial is lighter now."> CR>
		<REMOVE ,POTION>)
	       (<VERB? OPEN>
		<FSET ,VIAL ,OPENBIT>
		<TELL
%<TRAD "La fiala è aperta." "The vial is open.">>
		<COND (<IN? ,POTION ,VIAL>
		       <TELL
%<TRAD " Dall'interno viene un odore dolce, a quanto pare di un liquido pesante ma invisibile." " There is a sweet odor from within the vial, apparently coming from a heavy
but invisible liquid.">>)>
		<CRLF>)
	       (<VERB? EXAMINE>
		<TELL %<TRAD "È una piccola fiala trasparente, " "It is a small, transparent vial ">>
		<COND (<IN? ,POTION ,VIAL>
		       <TELL
%<TRAD "che sembra vuota ma è stranamente pesante." "which looks empty but is strangely heavy."> CR>)
		      (T
		       <TELL
%<TRAD "leggera e vuota." "which is light and empty."> CR>)>)>>

<OBJECT OCEAN
	(IN GLOBAL-OBJECTS)
	(DESC %<TRAD "Oceano Testapiatta" "Flathead Ocean">)
	(SYNONYM OCEAN WATER %<ITA OCEANO MARE ACQUA>)
	(ADJECTIVE FLATHEAD %<ITA TESTAPIATTA>)
	(FLAGS NDESCBIT)
	(ACTION OCEAN-F)>

<ROUTINE OCEAN-F ()
	 <COND (<NOT <==? ,HERE ,FLATHEAD-OCEAN>>
		<TELL %<TRAD "Qui non c'è nessun oceano." "There is no ocean here."> CR>)
	       (<VERB? THROUGH BOARD>
		<TELL %<TRAD "I colpi della risacca ti ucciderebbero!" "You would be killed by the pounding surf!"> CR>)
	       (<AND <VERB? PUT THROW> <==? ,PRSI ,OCEAN>>
		%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "cade" "cadono"> " nell'oceano e " <SP ,PRSO "si perde" "si perdono"> " per sempre." CR> '<TELL
"The " D ,PRSO " falls into the ocean and is lost forever." CR>>
		<REMOVE ,PRSO>)>>

<OBJECT STONE
	(DESC %<TRAD "grande roccia" "great rock">)
	(SYNONYM ROCK STONE %<ITA ROCCIA PIETRA>)
	(ADJECTIVE GREAT %<ITA GRANDE>)
	(IN JUNCTION)
	(DESCFCN STONE-DESC)
	(FLAGS CONTBIT OPENBIT %<ITA FEMBIT>)
	(CAPACITY 30)
	(ACTION STONE-F)>

<GLOBAL SWORD-IN-STONE? T>

<ROUTINE STONE-DESC (FOO)
	 <TELL
%<TRAD "Davanti a te c'è una grande roccia." "Standing before you is a great rock.">>
	 <COND (,SWORD-IN-STONE?
		<TELL %<TRAD " Conficcata nella roccia c'è una spada elfica." " Imbedded within it is an Elvish sword.">>)>
	 <CRLF>>

<ROUTINE STONE-F ()
	 <COND (<VERB? OPEN CLOSE>
		<TELL %<TRAD "Non puoi dire sul serio." "You can't be serious."> CR>)
	       (<AND <VERB? PUT> <==? ,PRSI ,STONE>>
		<TELL %<TRAD "Nella roccia non riesci a infilare niente." "You can't force anything into the stone."> CR>)
	       (<AND <VERB? MOVE TAKE PUSH> <==? ,PRSO ,STONE>>
		<TELL
%<TRAD "La roccia è decisamente troppo massiccia per spostarla." "The stone is far too massive to be moved."> CR>)
	       (<VERB? LOOK-UNDER>
		<TELL
%<TRAD "Visto che non si può spostare, è difficile sapere cosa ci sia sotto." "Since it can't be moved, it's hard to know what's there."> CR>)>>

<OBJECT FISH
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "pesce" "fish">)
	(SYNONYM FISH %<ITA PESCE>)
	(FLAGS NDESCBIT)
	(ACTION FISH-F)>

<ROUTINE FISH-F ()
	 <TELL %<TRAD "Ora non si vedono pesci." "There is no fish visible now."> CR>>
	 
<ROUTINE QUICKSAND-PSEUDO ()
	 <COND (<VERB? THROUGH LEAP>
		<JIGS-UP
%<TRAD "Entri nelle sabbie mobili e sprofondi lentamente: mai un avventuriero era caduto così in basso." "You enter the quicksand and slowly sink to a new low in adventuring.">>)
	       (<VERB? RUB>
		<TELL %<TRAD "Sabbie mobili, non c'è dubbio!" "It's quicksand all right!"> CR>)
	       (<VERB? LOOK-INSIDE>
		<TELL %<TRAD "È difficile dire cosa ci sia là dentro." "It's hard to tell what's in there."> CR>)>>

<ROUTINE SWAMP-PSEUDO ()
	 <COND (<VERB? THROUGH>
		<TELL %<TRAD "Puah." "Yucko."> CR>)>>

<ROUTINE MIST-PSEUDO ()
	 <COND (<VERB? LOOK-INSIDE>
		<TELL %<TRAD "Attraverso la nebbia non distingui niente." "You can't make anything out through the mist."> CR>)
	       (<VERB? SMELL>
		<TELL %<TRAD "Ha un vago odore di sale." "It smells vaguely salty."> CR>)>>

<ROUTINE SHORE-PSEUDO ()
	 <COND (<VERB? DIG>
		<TELL %<TRAD "Lì non c'è niente." "There's nothing there."> CR>)>>
	       

<ROUTINE WATERFALL-PSEUDO ()
	 <COND (<VERB? CLIMB-UP>
		<TELL %<TRAD "È decisamente troppo scivoloso." "It's much too slippery."> CR>)>>

<ROUTINE ARCH-PSEUDO ()
	 <COND (<VERB? EXAMINE>
		<COND (,AQ-FLAG
		       <TELL
%<TRAD "Le arcate mostrano tutte qualche segno di cedimento." "The arches all show some signs of decay."> CR>)
		      (T
		       <TELL
%<TRAD "L'arcata davanti a te è crollata. Le altre mostrano segni di cedimento." "The arch before you is broken. The others show signs of decay."> CR>)>)>>

;"Lanterna, solo v5: il titolo in caratteri grandi all'avvio (scritta nuova,
  niente grafica originale). HLIGHT 8 = carattere a spaziatura fissa.
  Il sito lo sostituisce con il titolo in pixel art (web/grafica/zork3.svg)."
<VERSION? (ZIP)
 (T
  ;"Dopo il sogno iniziale: si legge con calma, poi schermo pulito e titolo."
  <ROUTINE ATTENDI-TASTO ()
	<TELL "[Premi un tasto per continuare]" CR>
	<INPUT 1>
	<CLEAR 0>
	<RTRUE>>

  <ROUTINE TITOLO-ZORK ()
	<HLIGHT 8>
	<TELL CR
" #######   ######   ######   ##   ##      ####  ####  ####" CR
"     ##   ##    ##  ##   ##  ##  ##        ##    ##    ##" CR
"   ##     ##    ##  ######   #####         ##    ##    ##" CR
" ##       ##    ##  ##  ##   ##  ##        ##    ##    ##" CR
" #######   ######   ##   ##  ##   ##      ####  ####  ####" CR CR>
	<HLIGHT 0>>)>

"Frasi italiane che servono solo a Zork III: gira la manopola su 776,
 imposta la manopola su 776; di' al Signore del Sotterraneo '...'."
%<ITA <SYNTAX TURN OBJECT (FIND TURNBIT) ON OBJECT = V-TURN PRE-TURN>>
%<ITA <SYNONYM TURN IMPOSTA IMPOSTARE IMPOSTO>>
%<ITA <SYNTAX SAY TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-TELL>>
%<ITA <SYNONYM TAKE TOGLI TOGLIERE>>
%<ITA <SYNTAX TAKE OBJECT (ON-GROUND IN-ROOM) TO OBJECT = V-TAKE PRE-TAKE>>
