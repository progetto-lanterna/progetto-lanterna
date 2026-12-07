			"Generic GLOBALS file for
			    The ZORK Trilogy
		       started on 7/28/83 by MARC"

"SUBTITLE GLOBAL OBJECTS"

<OBJECT GLOBAL-OBJECTS
	(FLAGS RMUNGBIT INVISIBLE TOUCHBIT SURFACEBIT TRYTAKEBIT
	       OPENBIT SEARCHBIT TRANSBIT ONBIT RLANDBIT FIGHTBIT
	       STAGGERED WEARBIT)>

<OBJECT LOCAL-GLOBALS
	(IN GLOBAL-OBJECTS)
	(SYNONYM ZZMGCK)
	(DESCFCN PATH-OBJECT)
        (GLOBAL GLOBAL-OBJECTS)
	(ADVFCN 0)
	(FDESC "F")
	(LDESC "F")
	(PSEUDO "FOOBAR" V-WALK)
	(CONTFCN 0)
	(VTYPE 1)
	(SIZE 0)
	(CAPACITY 0)>

;"Yes, this synonym for LOCAL-GLOBALS needs to exist... sigh"

<OBJECT ROOMS
	(IN TO ROOMS)>

<OBJECT INTNUM
	(IN GLOBAL-OBJECTS)
	(SYNONYM INTNUM)
	(FLAGS TOOLBIT)
	(DESC %<TRAD "numero" "number">)>

<OBJECT PSEUDO-OBJECT
	(IN LOCAL-GLOBALS)
	(DESC "pseudo")
	(ACTION CRETIN-FCN)>

<OBJECT IT
	(IN GLOBAL-OBJECTS)
	(SYNONYM IT THEM HER HIM)
	(DESC %<TRAD "oggetto qualsiasi" "random object">)
	(FLAGS NDESCBIT TOUCHBIT)>

<OBJECT NOT-HERE-OBJECT
	(DESC %<TRAD "cosa del genere" "such thing"> ;"[not here]")
	%<ITA (FLAGS FEMBIT)>
	(ACTION NOT-HERE-OBJECT-F)>

<ROUTINE NOT-HERE-OBJECT-F ("AUX" TBL (PRSO? T) OBJ)
	 ;"This COND is game independent (except the TELL)"
	 <COND (<AND <EQUAL? ,PRSO ,NOT-HERE-OBJECT>
		     <EQUAL? ,PRSI ,NOT-HERE-OBJECT>>
		<TELL %<TRAD "Quelle cose qui non ci sono!" "Those things aren't here!"> CR>
		<RTRUE>)
	       (<EQUAL? ,PRSO ,NOT-HERE-OBJECT>
		<SET TBL ,P-PRSO>)
	       (T
		<SET TBL ,P-PRSI>
		<SET PRSO? <>>)>
	 ;"Here is the default 'cant see any' printer"
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <COND (<EQUAL? ,WINNER ,PLAYER>
		%<TRAD '<TELL "Qui non c'è traccia di «"> '<TELL "You can't see any ">>
		<NOT-HERE-PRINT .PRSO?>
		%<TRAD '<TELL "»!" CR> '<TELL " here!" CR>>)
	       (T
		%<TRAD '<TELL CTHE ,WINNER " " <SP ,WINNER "sembra" "sembrano"> " confus" FIN ,WINNER ". \"Qui non vedo traccia di «"> '<TELL "The " D ,WINNER " seems confused. \"I don't see any ">>
		<NOT-HERE-PRINT .PRSO?>
		%<TRAD '<TELL "»!\"" CR> '<TELL " here!\"" CR>>)>
	 <RTRUE>>

<ROUTINE NOT-HERE-PRINT (PRSO?)
 <COND (,P-OFLAG
	<COND (,P-XADJ <PRINTB ,P-XADJN>)>
	<COND (,P-XNAM <PRINTB ,P-XNAM>)>)
       (.PRSO?
	<BUFFER-PRINT <GET ,P-ITBL ,P-NC1> <GET ,P-ITBL ,P-NC1L> <>>)
       (T
	<BUFFER-PRINT <GET ,P-ITBL ,P-NC2> <GET ,P-ITBL ,P-NC2L> <>>)>>

<ROUTINE NULL-F ("OPTIONAL" A1 A2)
	 <RFALSE>>

/^L

"Objects shared by all three Zorks go here"

<GLOBAL LOAD-MAX 100>

<GLOBAL LOAD-ALLOWED 100>

<OBJECT BLESSINGS
	(IN GLOBAL-OBJECTS)
	(SYNONYM BLESSINGS GRACES %<ITA BENEDIZIONI GRAZIE>)
	(DESC %<TRAD "benedizioni" "blessings">)
	(FLAGS NDESCBIT %<ITA FEMBIT PLURALBIT>)>

<OBJECT STAIRS
	(IN LOCAL-GLOBALS)
	(SYNONYM STAIRS STEPS STAIRCASE STAIRWAY %<ITA SCALE SCALA SCALINATA GRADINI SCALINI>)
	(ADJECTIVE STONE DARK MARBLE FORBIDDING STEEP %<ITA PIETRA BUIE MARMO MINACCIOSE RIPIDE>)
	(DESC %<TRAD "scale" "stairs">)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION STAIRS-F)>

<ROUTINE STAIRS-F ()
	 <COND (<VERB? THROUGH>
		<TELL
%<TRAD "Devi dire se vuoi salire o scendere." "You should say whether you want to go up or down."> CR>)>>

<OBJECT SAILOR
	(IN GLOBAL-OBJECTS)
	(SYNONYM SAILOR FOOTPAD AVIATOR %<ITA MARINAIO>)
	(DESC %<TRAD "marinaio" "sailor">)
	(FLAGS NDESCBIT)
	(ACTION SAILOR-FCN)>

<ROUTINE SAILOR-FCN ()
	  <COND (<VERB? TELL>
		 <SETG P-CONT <>>
		 <SETG QUOTE-FLAG <>>
		 <TELL %<TRAD "Non puoi parlare al marinaio in quel modo." "You can't talk to the sailor that way."> CR>)
		(<VERB? EXAMINE>
		 %<COND (<==? ,ZORK-NUMBER 3>
			 '<COND (<NOT <FSET? ,VIKING-SHIP ,INVISIBLE>>
				 <TELL
%<TRAD "Ha l'aria di un marinaio." "He looks like a sailor."> CR>
				 <RTRUE>)>)
			(ELSE T)>
		 <TELL
%<TRAD "Di marinai non se ne vedono." "There is no sailor to be seen."> CR>)
		(<VERB? HELLO>
		 <SETG HS <+ ,HS 1>>
		 %<COND (<==? ,ZORK-NUMBER 3>
			 '<COND (<NOT <FSET? ,VIKING-SHIP ,INVISIBLE>>
		                 <TELL
%<TRAD "Il marinaio alza lo sguardo e manovra la barca verso riva. Grida: \"Ho aspettato tre ere che qualcuno dicesse queste parole e mi salvasse dal navigare questo oceano infinito. Ti prego, accetta questo dono. Potrebbe esserti utile!\" Lancia qualcosa che cade vicino a te sulla sabbia, poi fa vela verso ovest, cantando un'allegra, anche se un po' sguaiata, canzone marinaresca." "The seaman looks up and maneuvers the boat toward shore. He cries out \"I
have waited three ages for someone to say those words and save me from
sailing this endless ocean. Please accept this gift. You may find it
useful!\" He throws something which falls near you in the sand, then sails
off toward the west, singing a lively, but somewhat uncouth, sailor song."> CR>
		                 <FSET ,VIKING-SHIP ,INVISIBLE>
		                 <MOVE ,VIAL ,HERE>)
		                (<==? ,HERE ,FLATHEAD-OCEAN>
		                 <COND (,SHIP-GONE
			                <TELL %<TRAD "Non succede più niente." "Nothing happens anymore."> CR>)
			               (T
				        <TELL %<TRAD "Per ora non succede niente." "Nothing happens yet."> CR>)>)
				(T <TELL %<TRAD "Qui non succede niente." "Nothing happens here."> CR>)>)
			(T
			 '<COND (<0? <MOD ,HS 20>>
				 <TELL
%<TRAD "Mi sembra che tu ti stia ripetendo." "You seem to be repeating yourself."> CR>)
				(<0? <MOD ,HS 10>>
				 <TELL
%<TRAD "Credo che questa frase cominci a essere un po' logora." "I think that phrase is getting a bit worn out."> CR>)
				(T
				 <TELL %<TRAD "Qui non succede niente." "Nothing happens here."> CR>)>)>)>>

<OBJECT GROUND
	(IN GLOBAL-OBJECTS)
	(SYNONYM GROUND SAND DIRT FLOOR %<ITA TERRA TERRENO SUOLO PAVIMENTO>)
	(DESC %<TRAD "terreno" "ground">)
	(ACTION GROUND-FUNCTION)>

<ROUTINE GROUND-FUNCTION ()
	 <COND (<AND <VERB? PUT PUT-ON>
		     <EQUAL? ,PRSI ,GROUND>>
		<PERFORM ,V?DROP ,PRSO>
		<RTRUE>)
	       %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,HERE ,SANDY-CAVE>
			 <SAND-FUNCTION>))
		      (T
		       '(<NULL-F>
			 <RFALSE>))>
	       (<VERB? DIG>
		<TELL %<TRAD "Qui il terreno è troppo duro per scavare." "The ground is too hard for digging here."> CR>)>>

<OBJECT GRUE
	(IN GLOBAL-OBJECTS)
	(SYNONYM GRUE %<ITA GRUE>)
	(ADJECTIVE LURKING SINISTER HUNGRY SILENT %<ITA SINISTRO AFFAMATO SILENZIOSO>)
	(DESC %<TRAD "grue in agguato" "lurking grue">)
	(ACTION GRUE-FUNCTION)>

<ROUTINE GRUE-FUNCTION ()
    <COND (<VERB? EXAMINE>
	   <TELL
%<TRAD "Il grue è una presenza sinistra in agguato nei luoghi bui della terra. Il suo cibo preferito sono gli avventurieri, ma il suo appetito insaziabile è frenato dalla paura della luce. Nessun grue è mai stato visto alla luce del giorno, e pochi sono sopravvissuti alle sue terribili fauci per raccontarlo." "The grue is a sinister, lurking presence in the dark places of the
earth. Its favorite diet is adventurers, but its insatiable
appetite is tempered by its fear of light. No grue has ever been
seen by the light of day, and few have survived its fearsome jaws
to tell the tale."> CR>)
	  (<VERB? FIND>
	   <TELL
%<TRAD "Qui non c'è nessun grue, ma sono sicuro che almeno uno è in agguato nel buio qui vicino. Se fossi in te non lascerei spegnere la luce!" "There is no grue here, but I'm sure there is at least one lurking
in the darkness nearby. I wouldn't let my light go out if I were
you!"> CR>)
	  (<VERB? LISTEN>
	   <TELL
%<TRAD "Non fa alcun rumore, ma è sempre in agguato nel buio qui vicino." "It makes no sound but is always lurking in the darkness nearby."> CR>)>>

<OBJECT LUNGS
	(IN GLOBAL-OBJECTS)
	(SYNONYM LUNGS AIR MOUTH BREATH %<ITA POLMONI ARIA BOCCA FIATO>)
	(DESC %<TRAD "soffio d'aria" "blast of air">)
	(FLAGS NDESCBIT)>

<OBJECT ME
	(IN GLOBAL-OBJECTS)
	(SYNONYM ME MYSELF SELF CRETIN %<ITA STESSO>)
	(DESC %<TRAD "te stesso" "you">)
	%<ITA (ARTICOLO 8)>		;"nessun articolo"
	(FLAGS ACTORBIT)
	(ACTION CRETIN-FCN)>

<ROUTINE CRETIN-FCN ()
	 <COND (<VERB? TELL>
		<SETG P-CONT <>>
		<SETG QUOTE-FLAG <>>
		<TELL
%<TRAD "Si dice che parlare da soli sia segno di un imminente crollo mentale." "Talking to yourself is said to be a sign of impending mental collapse."> CR>)
	       (<AND <VERB? GIVE>
		     <EQUAL? ,PRSI ,ME>>
		<PERFORM ,V?TAKE ,PRSO>
		<RTRUE>)
	       (<VERB? MAKE>
		<TELL %<TRAD "Solo tu puoi farlo." "Only you can do that."> CR>)
	       (<VERB? DISEMBARK>
		<TELL %<TRAD "Dovrai cavartela da te." "You'll have to do that on your own."> CR>)
	       (<VERB? EAT>
		<TELL %<TRAD "L'autocannibalismo non è la soluzione." "Auto-cannibalism is not the answer."> CR>)
	       (<VERB? ATTACK MUNG>
		<COND (<AND ,PRSI <FSET? ,PRSI ,WEAPONBIT>>
		       <JIGS-UP %<TRAD "Se proprio insisti... Puf, sei morto!" "If you insist.... Poof, you're dead!">>)
		      (T
		       <TELL %<TRAD "Il suicidio non è la soluzione." "Suicide is not the answer."> CR>)>)
	       (<VERB? THROW>
		<COND (<==? ,PRSO ,ME>
		       <TELL
%<TRAD "Perché non cammini come la gente normale?" "Why don't you just walk like normal people?"> CR>)>)
	       (<VERB? TAKE>
		<TELL %<TRAD "Che romantico!" "How romantic!"> CR>)
	       (<VERB? EXAMINE>
		<COND %<COND (<==? ,ZORK-NUMBER 1>
			      '(<EQUAL? ,HERE <LOC ,MIRROR-1> <LOC ,MIRROR-2>>
		                <TELL
%<TRAD "La tua immagine nello specchio ha l'aria stanca." "Your image in the mirror looks tired."> CR>))
			     (<==? ,ZORK-NUMBER 3>
			      '(,INVIS
				<TELL
%<TRAD "Bel trucco, visto che al momento sei invisibile." "A good trick, as you are currently invisible."> CR>))
			     (T
			      '(<NULL-F> <RTRUE>))>
		      (T
		       %<COND (<==? ,ZORK-NUMBER 3>
			       '<TELL
%<TRAD "Quello che riesci a vedere è più o meno come al solito, mi spiace." "What you can see looks pretty much as usual, sorry to say."> CR>)
			      (ELSE
			       '<TELL
%<TRAD "Difficile, a meno che tu non abbia gli occhi prensili." "That's difficult unless your eyes are prehensile."> CR>)>)>)>>

<OBJECT ADVENTURER
	(SYNONYM ADVENTURER %<ITA AVVENTURIERO>)
	(DESC %<TRAD "cretino" "cretin">)
	(FLAGS NDESCBIT INVISIBLE SACREDBIT ACTORBIT)
	(STRENGTH 0)
	(ACTION 0)>

<OBJECT PATHOBJ
	(IN GLOBAL-OBJECTS)
	(SYNONYM TRAIL PATH %<ITA SENTIERO PASSAGGIO PISTA>)
        (ADJECTIVE FOREST NARROW LONG WINDING %<ITA FORESTA STRETTO LUNGO TORTUOSO>)
	(DESC %<TRAD "passaggio" "passage">)
	(FLAGS NDESCBIT)
	(ACTION PATH-OBJECT)>

<ROUTINE PATH-OBJECT ()
	 <COND (<VERB? TAKE FOLLOW>
		<TELL %<TRAD "Devi indicare in che direzione andare." "You must specify a direction to go."> CR>)
	       (<VERB? FIND>
		<TELL %<TRAD "Qui non posso aiutarti...." "I can't help you there...."> CR>)
	       (<VERB? DIG>
		<TELL %<TRAD "Neanche per sogno." "Not a chance."> CR>)>>

<OBJECT ZORKMID
	(IN GLOBAL-OBJECTS)
	(SYNONYM ZORKMID)
	(DESC %<TRAD "zorkmid" "zorkmid">)
	(ACTION ZORKMID-FUNCTION)>

<ROUTINE ZORKMID-FUNCTION ()
    <COND (<VERB? EXAMINE>
	   <TELL
%<TRAD "Lo zorkmid è l'unità monetaria del Grande Impero Sotterraneo." "The zorkmid is the unit of currency of the Great Underground Empire."> CR>)
	  (<VERB? FIND>
	   <TELL
%<TRAD "Il modo migliore per trovare degli zorkmid è andare a cercarli." "The best way to find zorkmids is to go out and look for them."> CR>)>>

<OBJECT HANDS
	(IN GLOBAL-OBJECTS)
	(SYNONYM PAIR HANDS HAND %<ITA MANI MANO PAIO>)
	(ADJECTIVE BARE %<ITA NUDE>)
	(DESC %<TRAD "mani" "pair of hands">)
	(FLAGS NDESCBIT TOOLBIT %<ITA FEMBIT PLURALBIT>)>