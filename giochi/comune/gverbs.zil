 			"Generic VERBS file for
			    The ZORK Trilogy
		       started on 7/25/83 by SEM"

^L

"Verb Functions for Game Commands"

<GLOBAL VERBOSE <>>
<GLOBAL SUPER-BRIEF <>>
<GDECL (VERBOSE SUPER-BRIEF) <OR ATOM FALSE>>

<ROUTINE V-VERBOSE ()
	 <SETG VERBOSE T>
	 <SETG SUPER-BRIEF <>>
	 <TELL %<TRAD "Descrizioni complete." "Maximum verbosity."> CR>>

<ROUTINE V-BRIEF ()
	 <SETG VERBOSE <>>
	 <SETG SUPER-BRIEF <>>
	 <TELL %<TRAD "Descrizioni brevi." "Brief descriptions."> CR>>

<ROUTINE V-SUPER-BRIEF ()
	 <SETG SUPER-BRIEF T>
	 <TELL %<TRAD "Descrizioni brevissime." "Superbrief descriptions."> CR>>

;"V-DIAGNOSE is in ACTIONS.ZIL"

<ROUTINE V-INVENTORY ()
	 <COND (<FIRST? ,WINNER> <PRINT-CONT ,WINNER>)
	       (T <TELL %<TRAD "Non porti niente." "You are empty-handed."> CR>)>>

<ROUTINE FINISH ("AUX" WRD)
	 <V-SCORE>
	 <REPEAT ()
		 <CRLF>
		 <TELL
%<TRAD "Vuoi ricominciare dall'inizio, caricare una partita salvata o
finire qui?|
(Scrivi RICOMINCIA, CARICA o FINE):|
>" "Would you like to restart the game from the beginning, restore a saved
game position, or end this session of the game?|
(Type RESTART, RESTORE, or QUIT):|
>">>
		 %<TRAD '<READ-INPUT ,P-INBUF ,P-LEXV> '<READ ,P-INBUF ,P-LEXV>>
		 <SET WRD <GET ,P-LEXV 1>>
		 <COND (<EQUAL? .WRD ,W?RESTART %<ITA ,W?RICOMINCIA>>
			<RESTART>
			<TELL %<TRAD "Non è riuscito." "Failed."> CR>)
		       (<EQUAL? .WRD ,W?RESTORE %<ITA ,W?CARICA ,W?RIPRISTINA>>
			<COND (<RESTORE>
			       <TELL "Ok." CR>)
			      (T
			       <TELL %<TRAD "Non è riuscito." "Failed."> CR>)>)
		       (<EQUAL? .WRD ,W?QUIT ,W?Q %<ITA ,W?FINE>>
			<QUIT>)>>>

<ROUTINE V-QUIT ("AUX" SCOR)
	 <V-SCORE>
	 <TELL 
%<TRAD "Vuoi davvero smettere di giocare? (S per sì): " "Do you wish to leave the game? (Y is affirmative): ">>
	 <COND (<YES?>
		<QUIT>)
	       (ELSE <TELL "Ok." CR>)>>

<ROUTINE V-RESTART ()
	 <V-SCORE T>
	 <TELL %<TRAD "Vuoi davvero ricominciare? (S per sì): " "Do you wish to restart? (Y is affirmative): ">>
	 <COND (<YES?>
		<TELL %<TRAD "Si ricomincia." "Restarting."> CR>
		<RESTART>
		<TELL %<TRAD "Non è riuscito." "Failed."> CR>)>>

<ROUTINE V-RESTORE ()
	 <COND (<RESTORE>
		<TELL "Ok." CR>
		<V-FIRST-LOOK>)
	       (T
		<TELL %<TRAD "Non è riuscito." "Failed."> CR>)>>

<ROUTINE V-SAVE ()
	 <COND (<SAVE>
	        <TELL "Ok." CR>)
	       (T
		<TELL %<TRAD "Non è riuscito." "Failed."> CR>)>>

;"V-SCORE is in ACTIONS.ZIL"

<ROUTINE V-SCRIPT ()
	<PUT 0 8 <BOR <GET 0 8> 1>>
	<TELL %<TRAD "Comincia la trascrizione della partita a" "Here begins a transcript of interaction with"> CR>
	<V-VERSION>
	<RTRUE>>

<ROUTINE V-UNSCRIPT ()
	<TELL %<TRAD "Finisce la trascrizione della partita a" "Here ends a transcript of interaction with"> CR>
	<V-VERSION>
	<PUT 0 8 <BAND <GET 0 8> -2>>
	<RTRUE>>

<ROUTINE V-VERSION ("AUX" (CNT 17))
	%<COND (<AND <==? ,ZORK-NUMBER 1> <N==? <TRAD 1 0> 0>>
		'<TELL "ZORK I: Il Grande Impero Sotterraneo|
Un'avventura fantasy interattiva di Infocom|
Traduzione italiana di Cristian Castellari per il Progetto Lanterna|
Copyright (c) 1981, 1982, 1983, 1984, 1985, 1986">)
	       (<AND <==? ,ZORK-NUMBER 2> <N==? <TRAD 1 0> 0>>
		'<TELL "ZORK II: Lo Stregone di Frobozz|
Un'avventura fantasy interattiva di Infocom|
Traduzione italiana di Cristian Castellari per il Progetto Lanterna|
Copyright (c) 1981, 1982, 1983, 1986">)
	       (<AND <==? ,ZORK-NUMBER 3> <N==? <TRAD 1 0> 0>>
		'<TELL "ZORK III: Il Signore del Sotterraneo|
Un'avventura fantasy interattiva di Infocom|
Traduzione italiana di Cristian Castellari per il Progetto Lanterna|
Copyright 1982, 1983, 1984, 1986">)
	       (<==? ,ZORK-NUMBER 1>
		'<TELL "ZORK I: The Great Underground Empire|
Infocom interactive fiction - a fantasy story|
Copyright (c) 1981, 1982, 1983, 1984, 1985, 1986">)
	       (<==? ,ZORK-NUMBER 2>
		'<TELL "ZORK II: The Wizard of Frobozz|
Infocom interactive fiction - a fantasy story|
Copyright (c) 1981, 1982, 1983, 1986">)
	       (<==? ,ZORK-NUMBER 3>
		'<TELL "ZORK III: The Dungeon Master|
Infocom interactive fiction - a fantasy story|
Copyright 1982, 1983, 1984, 1986">)>
	<TELL %<TRAD " Infocom, Inc. Tutti i diritti riservati." " Infocom, Inc. All rights reserved."> CR>
	<TELL %<TRAD "ZORK è un marchio registrato di Infocom, Inc.|
Traduzione amatoriale non ufficiale.|
Versione " "ZORK is a registered trademark of Infocom, Inc.|
Release ">>
	<PRINTN <BAND <GET 0 1> *3777*>>
	<TELL %<TRAD " / Numero di serie " " / Serial number ">>
	<REPEAT ()
		<COND (<G? <SET CNT <+ .CNT 1>> 23>
		       <RETURN>)
		      (T
		       <PRINTC <GETB 0 .CNT>>)>>
	<CRLF>>

<ROUTINE V-VERIFY ()
	 <TELL %<TRAD "Verifica del disco..." "Verifying disk..."> CR>
	 <COND (<VERIFY>
		<TELL %<TRAD "Il disco è a posto." "The disk is correct."> CR>)
	       (T
		<TELL CR %<TRAD "** Disco danneggiato **" "** Disk Failure **"> CR>)>>

<ROUTINE V-COMMAND-FILE ()
	 <DIRIN 1>
	 <RTRUE>>

<ROUTINE V-RANDOM ()
	 <COND (<NOT <EQUAL? ,PRSO ,INTNUM>>
		<TELL %<TRAD "Chiamata non valida a #RND." "Illegal call to #RND."> CR>)
	       (T
		<RANDOM <- 0 ,P-NUMBER>>
		<RTRUE>)>>

<ROUTINE V-RECORD ()
	 <DIROUT 4>
	 <RTRUE>>

<ROUTINE V-UNRECORD ()
	 <DIROUT -4>
	 <RTRUE>>

^L

"Real Verb Functions"

<ROUTINE V-ADVENT ()
	 <TELL %<TRAD "Una voce cavernosa dice: \"Sciocco.\"" "A hollow voice says \"Fool.\""> CR>>

<ROUTINE V-ALARM ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<COND %<COND (<==? ,ZORK-NUMBER 1>
			      '(<L? <GETP ,PRSO ,P?STRENGTH> 0>
		                %<TRAD '<TELL CTHE ,PRSO " si " <SP ,PRSO "sveglia" "svegliano"> " di soprassalto." CR>
				      '<TELL "The " D ,PRSO " is rudely awakened." CR>>
		                <AWAKEN ,PRSO>))
			     (T
			      '(<NULL-F> <RTRUE>))>
		      (T
		       <TELL
%<TRAD "È sveglissimo, o non te ne sei accorto..." "He's wide awake, or haven't you noticed..."> CR>)>)
	       (T
		%<TRAD '<TELL CTHE ,PRSO " non " <SP ,PRSO "dorme" "dormono"> "." CR>
		      '<TELL "The " D ,PRSO " isn't sleeping." CR>>)>>

<ROUTINE V-ANSWER ()
	 <TELL %<TRAD "Nessuno sembra aspettare una tua risposta." "Nobody seems to be awaiting your answer."> CR>
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <RTRUE>>

<ROUTINE V-ATTACK ()
	 <COND (<NOT <FSET? ,PRSO ,ACTORBIT>>
		%<TRAD '<TELL "Ho conosciuto gente strana, ma combattere contro " A ,PRSO "?" CR>
		'<TELL
"I've known strange people, but fighting a " D ,PRSO "?" CR>>)
	       (<OR <NOT ,PRSI>
		    <EQUAL? ,PRSI ,HANDS>>
		%<TRAD '<TELL "Attaccare " A ,PRSO " a mani nude è un suicidio." CR> '<TELL
"Trying to attack a " D ,PRSO " with your bare hands is suicidal." CR>>)
	       (<NOT <IN? ,PRSI ,WINNER>>
		%<TRAD '<TELL "Non hai neanche in mano " THE ,PRSI "." CR> '<TELL "You aren't even holding the " D ,PRSI "." CR>>)
	       (<NOT <FSET? ,PRSI ,WEAPONBIT>>
		%<TRAD '<TELL "Attaccare " THE ,PRSO " con " A ,PRSI " è un suicidio." CR> '<TELL
"Trying to attack the " D ,PRSO " with a " D ,PRSI " is suicidal." CR>>)
	       (T
	        %<COND (<==? ,ZORK-NUMBER 1>
			'<HERO-BLOW>)
		       (T
			'<TELL %<TRAD "Non puoi." "You can't."> CR>)>)>>

<ROUTINE V-BACK ()
	 <TELL %<TRAD "Mi dispiace, ho poca memoria. Indica una direzione." "Sorry, my memory is poor. Please give a direction."> CR>>

<ROUTINE V-BLAST ()
	 <TELL %<TRAD "Non puoi far saltare niente a parole." "You can't blast anything by using words."> CR>>

<ROUTINE PRE-BOARD ("AUX" AV)
	 <SET AV <LOC ,WINNER>>
	 <COND %<COND (<==? ,ZORK-NUMBER 3>
		       '(<EQUAL? ,PRSO ,WATER-CHANNEL ,TM-SEAT ,LAKE>
		         <RFALSE>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (<FSET? ,PRSO ,VEHBIT>
		<COND (<NOT <IN? ,PRSO ,HERE>>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "deve" "devono"> " essere a terra per salirci." CR> '<TELL
"The " D ,PRSO " must be on the ground to be boarded." CR>>)
		      (<FSET? .AV ,VEHBIT>
		       %<TRAD '<TELL "Sei già " NEL .AV "!" CR> '<TELL "You are already in the " D .AV "!" CR>>)
		      (T
		       <RFALSE>)>)
	       (<EQUAL? ,PRSO ,WATER ,GLOBAL-WATER>
		<PERFORM ,V?SWIM ,PRSO>
		<RTRUE>)
	       (T
		%<TRAD '<TELL "Hai forse una teoria su come salire su " A ,PRSO "?" CR> '<TELL
"You have a theory on how to board a " D ,PRSO ", perhaps?" CR>>)>
	 <RFATAL>>

<ROUTINE V-BOARD ("AUX" AV)
	 %<TRAD '<TELL "Ora sei " NEL ,PRSO "." CR> '<TELL "You are now in the " D ,PRSO "." CR>>
	 <MOVE ,WINNER ,PRSO>
	 <APPLY <GETP ,PRSO ,P?ACTION> ,M-ENTER>
	 <RTRUE>>

<ROUTINE V-BREATHE ()
	 <PERFORM ,V?INFLATE ,PRSO ,LUNGS>>

<ROUTINE V-BRUSH ()
	 <TELL %<TRAD "Se proprio vuoi, ma solo il cielo sa perché." "If you wish, but heaven only knows why."> CR>>

<ROUTINE V-BUG ()
	 <TELL
%<TRAD "Un bug? In un programma perfetto come questo? (Coff, coff)." "Bug? Not in a flawless program like this! (Cough, cough)."> CR>>

<ROUTINE TELL-NO-PRSI ()
	 <TELL %<TRAD "Non hai detto con cosa!" "You didn't say with what!"> CR>>

<ROUTINE PRE-BURN ()
	 <COND (<NOT ,PRSI>
		<TELL-NO-PRSI>)
	       (<FLAMING? ,PRSI>
	        <RFALSE>)
	       (T
	        %<TRAD '<TELL "Con " A ,PRSI "??!?" CR> '<TELL "With a " D ,PRSI "??!?" CR>>)>>

<ROUTINE V-BURN ()
	 <COND %<COND (<==? ,ZORK-NUMBER 2>
		       '(<EQUAL? <LOC ,PRSO> ,RECEPTACLE>
		         <BALLOON-BURN>
		         <RTRUE>))
		      (T
		       '(<NULL-F> <RFALSE>))>
	       (<FSET? ,PRSO ,BURNBIT>
		<COND (<OR <IN? ,PRSO ,WINNER>
			   <IN? ,WINNER ,PRSO>>
		       <REMOVE-CAREFULLY ,PRSO>
		       %<TRAD '<PROG ()
				     <TELL CTHE ,PRSO " " <SP ,PRSO "prende" "prendono">
					   " fuoco. Purtroppo ">
				     <COND (<IN? ,WINNER ,PRSO>
					    <TELL "ci eri dentro">)
					   (T <TELL "ce l'avevi in mano">)>
				     <JIGS-UP " proprio in quel momento.">>
			      '<PROG ()
		       <TELL "The " D ,PRSO>
		       <TELL
" catches fire. Unfortunately, you were ">
		       <COND (<IN? ,WINNER ,PRSO>
			      <TELL "in">)
			     (T <TELL "holding">)>
		       <JIGS-UP " it at the time.">>>)
		      (T
		       <REMOVE-CAREFULLY ,PRSO>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "prende fuoco e brucia" "prendono fuoco e bruciano"> " completamente." CR> '<TELL
"The " D ,PRSO " catches fire and is consumed." CR>>)>)
	       (T
		%<TRAD '<TELL "Non puoi bruciare " A ,PRSO "." CR> '<TELL "You can't burn a " D ,PRSO "." CR>>)>>

<ROUTINE V-CHOMP ()
	 <TELL %<TRAD "Assurdo!" "Preposterous!"> CR>>

<ROUTINE V-CLIMB-DOWN () <V-CLIMB-UP ,P?DOWN ,PRSO>>

<ROUTINE V-CLIMB-FOO ()
	 %<COND (<==? ,ZORK-NUMBER 3>
		 '<V-CLIMB-UP <COND (<EQUAL? ,PRSO ,ROPE ,GLOBAL-ROPE>
				     ,P?DOWN)
				    (T ,P?UP)>
			      T>)
		(ELSE
		 '<V-CLIMB-UP ,P?UP ,PRSO>)>>

<ROUTINE V-CLIMB-ON ()
	 <COND (<FSET? ,PRSO ,VEHBIT>
		%<COND (<==? ,ZORK-NUMBER 3>
			'<V-CLIMB-UP ,P?UP T>)
		       (ELSE
			'<PERFORM ,V?BOARD ,PRSO>)>
		<RTRUE>)
	       (T
		%<TRAD '<TELL "Non puoi salire " SUL ,PRSO "." CR> '<TELL "You can't climb onto the " D ,PRSO "." CR>>)>>

<ROUTINE V-CLIMB-UP ("OPTIONAL" (DIR ,P?UP) (OBJ <>) "AUX" X TX)
	 <COND (<AND .OBJ <NOT <EQUAL? ,PRSO ,ROOMS>>>
		<SET OBJ ,PRSO>)>
	 <COND (<SET TX <GETPT ,HERE .DIR>>
		<COND (.OBJ
		       <SET X <PTSIZE .TX>>
		       <COND (<OR <EQUAL? .X ,NEXIT>
				  <AND <EQUAL? .X ,CEXIT ,DEXIT ,UEXIT>
				       <NOT <GLOBAL-IN? ,PRSO <GET/B .TX ,REXIT>>>>>
			      %<TRAD '<TELL CTHE .OBJ " non " <SP .OBJ "porta" "portano">
					    <COND (<==? .DIR ,P?UP> " verso l'alto.")
						  (T " verso il basso.")> CR>
				     '<PROG ()
			      <TELL "The " D .OBJ " do">
			      <COND (<NOT <EQUAL? .OBJ ,STAIRS>>
				     <TELL "es">)>
			      <TELL "n't lead ">
			      <COND (<==? .DIR ,P?UP>
				     <TELL "up">)
				    (T <TELL "down">)>
			      <TELL "ward." CR>>>
			      <RTRUE>)>)>
		<DO-WALK .DIR>
		<RTRUE>)
	       (<AND .OBJ
		     <ZMEMQ ,W?WALL
			    <SET X <GETPT ,PRSO ,P?SYNONYM>> <PTSIZE .X>>>
		<TELL %<TRAD "Arrampicarsi sui muri non serve a niente." "Climbing the walls is to no avail."> CR>)
	       (%<COND (<==? ,ZORK-NUMBER 1>
			'<AND <NOT <EQUAL? ,HERE ,PATH>>
			      <EQUAL? .OBJ <> ,TREE>
			      <GLOBAL-IN? ,TREE ,HERE>>)
		       (ELSE '<NULL-F>)>
		<TELL %<TRAD "Qui non ci sono alberi su cui arrampicarsi." "There are no climbable trees here."> CR>
		<RTRUE>)
	       (<EQUAL? .OBJ <> ,ROOMS>
		<TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>)
	       (T
	        <TELL %<TRAD "Non puoi farlo!" "You can't do that!"> CR>)>>

<ROUTINE V-CLOSE ()
	 <COND (<AND <NOT <FSET? ,PRSO ,CONTBIT>>
		     <NOT <FSET? ,PRSO ,DOORBIT>>>
		%<TRAD '<TELL "Dovrai spiegarmi come si fa con " A ,PRSO "." CR> '<TELL "You must tell me how to do that to a " D ,PRSO "." CR>>)
	       (<AND <NOT <FSET? ,PRSO ,SURFACEBIT>>
		     <NOT <EQUAL? <GETP ,PRSO ,P?CAPACITY> 0>>>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <FCLEAR ,PRSO ,OPENBIT>
		       %<TRAD '<TELL "Chius" FIN ,PRSO "." CR> '<TELL "Closed." CR>>
		       <COND (<AND ,LIT <NOT <SETG LIT <LIT? ,HERE>>>>
			      <TELL %<TRAD "Ora è buio pesto." "It is now pitch black."> CR>)>
		       <RTRUE>)
		      (T
	 	       %<TRAD '<TELL <SP ,PRSO "È già chius" "Sono già chius"> FIN ,PRSO "." CR> '<TELL "It is already closed." CR>>)>)
	       (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <FCLEAR ,PRSO ,OPENBIT>
		       %<TRAD '<TELL CTHE ,PRSO " ora " IS ,PRSO " chius" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is now closed." CR>>)
		      (T
	 	       %<TRAD '<TELL <SP ,PRSO "È già chius" "Sono già chius"> FIN ,PRSO "." CR> '<TELL "It is already closed." CR>>)>)
	       (T
		<TELL %<TRAD "Non si può chiudere." "You cannot close that."> CR>)>>

<ROUTINE V-COMMAND ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		%<TRAD '<TELL CTHE ,PRSO " non ti " <SP ,PRSO "dà" "danno"> " retta." CR> '<TELL "The " D ,PRSO " pays no attention." CR>>)
	       (T
		<TELL %<TRAD "Non puoi parlare con una cosa!" "You cannot talk to that!"> CR>)>>

<ROUTINE V-COUNT ()
	 <COND (<EQUAL? ,PRSO ,BLESSINGS>
	 	<TELL %<TRAD "Be', per cominciare, stai giocando a Zork..." "Well, for one, you are playing Zork..."> CR>)
	       (T
		<TELL %<TRAD "Hai perso la testa." "You have lost your mind."> CR>)>>

<ROUTINE V-CROSS ()
	 %<COND (<AND <==? ,ZORK-NUMBER 2> <VERSION? (ZIP <>) (T T)>>
		 ;"v5: attraversa la cortina/la parete = passaci attraverso"
		 '<COND (<EQUAL? ,PRSO ,CURTAIN ,SNWL ,SSWL>
			 <PERFORM ,V?THROUGH ,PRSO>
			 <RTRUE>)
			(<EQUAL? ,PRSO ,SEWL ,SWWL>
			 <PERFORM ,V?THROUGH ,PRSO>
			 <RTRUE>)>)
		(T #SPLICE ())>
	 <TELL %<TRAD "Non si può attraversare!" "You can't cross that!"> CR>>

<ROUTINE V-CURSES ()
	 <COND (,PRSO
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       <TELL %<TRAD "Insulti del genere non ti aiuteranno." "Insults of this nature won't help you."> CR>)
		      (T
		       <TELL %<TRAD "Che matto!" "What a loony!"> CR>)>)
	       (T
		<TELL
%<TRAD "Che linguaggio, in un posto così raffinato!" "Such language in a high-class establishment like this!"> CR>)>>

<ROUTINE V-CUT ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<PERFORM ,V?ATTACK ,PRSO ,PRSI>)
	       (<AND <FSET? ,PRSO ,BURNBIT>
		     <FSET? ,PRSI ,WEAPONBIT>>
		<COND (<IN? ,WINNER ,PRSO>
		       <TELL
%<TRAD "Non è una grande idea, soprattutto visto che ci sei dentro." "Not a bright idea, especially since you're in it."> CR>
		       <RTRUE>)>
		<REMOVE-CAREFULLY ,PRSO>
		%<TRAD '<TELL "Con grande abilità nell'uso " DEL ,PRSI ", riduci " THE ,PRSO
" in mille scaglie che volano via." CR> '<TELL "Your skillful " D ,PRSI "smanship slices the " D ,PRSO
" into innumerable slivers which blow away." CR>>)
	       (<NOT <FSET? ,PRSI ,WEAPONBIT>>
		%<TRAD '<TELL "Il \"filo\" di " A ,PRSI " non è proprio adatto." CR> '<TELL
"The \"cutting edge\" of a " D ,PRSI " is hardly adequate." CR>>)
	       (T
		%<TRAD '<TELL "Strana idea, tagliare " THE ,PRSO "..." CR> '<TELL "Strange concept, cutting the " D ,PRSO "...." CR>>)>>

<ROUTINE V-DEFLATE ()
	 <TELL %<TRAD "Ma dai!" "Come on, now!"> CR>>

<ROUTINE V-DIG ()
	 <COND (<NOT ,PRSI>
		<SETG PRSI ,HANDS>)>
	 %<COND (<==? ,ZORK-NUMBER 1>
		 '<COND (<EQUAL? ,PRSI ,SHOVEL>
			 <TELL %<TRAD "Non c'è motivo di scavare qui." "There's no reason to be digging here."> CR>
			 <RTRUE>)>)
		(ELSE T)>
	 <COND (<FSET? ,PRSI ,TOOLBIT>
		%<TRAD '<TELL "Scavare con " THE ,PRSI " è lento e noioso." CR> '<TELL "Digging with the " D ,PRSI " is slow and tedious." CR>>)
	       (T
		%<TRAD '<TELL "Scavare con " A ,PRSI " è ridicolo." CR> '<TELL "Digging with a " D ,PRSI " is silly." CR>>)>>

<ROUTINE V-DISEMBARK ()
	 <COND (<AND <EQUAL? ,PRSO ,ROOMS>
		     <FSET? <LOC ,WINNER> ,VEHBIT>>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (<NOT <EQUAL? <LOC ,WINNER> ,PRSO>>
		<TELL %<TRAD "Non ci sei dentro!" "You're not in that!"> CR>
		<RFATAL>)
	       (<FSET? ,HERE ,RLANDBIT>
		<TELL %<TRAD "Sei di nuovo con i piedi per terra." "You are on your own feet again."> CR>
		<MOVE ,WINNER ,HERE>)
	       (T
		<TELL
%<TRAD "Ti rendi conto che scendere qui sarebbe fatale." "You realize that getting out here would be fatal."> CR>
		<RFATAL>)>>

<ROUTINE V-DISENCHANT ()
	 %<COND (<==? ,ZORK-NUMBER 2>
		 '<COND (<NOT <IN? ,PRSO ,HERE>>
		         <RTRUE>)
	                (<OR <EQUAL? ,SPELL-USED ,W?FEEBLE ,W?FUMBLE ,W?FEAR>
		          <EQUAL? ,SPELL-USED ,W?FREEZE ,W?FALL ,W?FERMENT>
		          <EQUAL? ,SPELL-USED ,W?FIERCE ,W?FENCE ,W?FANTASIZE>>
		          <COND (<FSET? ,PRSO ,ACTORBIT>
		                 <COND (<EQUAL? ,SPELL-USED ,W?FEEBLE>
			                %<TRAD '<TELL CTHE ,PRSO " ora " <SP ,PRSO "sembra più forte" "sembrano più forti"> "." CR> '<TELL
"The " D ,PRSO " seems stronger now." CR>>)
			               (<EQUAL? ,SPELL-USED ,W?FUMBLE>
			                %<TRAD '<TELL CTHE ,PRSO " non " <SP ,PRSO "sembra" "sembrano"> " più goff" FIN ,PRSO "." CR> '<TELL
"The " D ,PRSO " no longer appears clumsy." CR>>)
			               (<EQUAL? ,SPELL-USED ,W?FEAR>
			                %<TRAD '<TELL CTHE ,PRSO " non " <SP ,PRSO "sembra" "sembrano"> " più spaventat" FIN ,PRSO "." CR> '<TELL
"The " D ,PRSO " no longer appears afraid." CR>>)
			               (<EQUAL? ,SPELL-USED ,W?FREEZE>
			                %<TRAD '<TELL CTHE ,PRSO " si " <SP ,PRSO "muove" "muovono"> " di nuovo." CR> '<TELL
"The " D ,PRSO " moves again." CR>>)
			               (<EQUAL? ,SPELL-USED ,W?FERMENT>
			                %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "smette" "smettono"> " di barcollare." CR> '<TELL
"The " D ,PRSO " stops swaying." CR>>)
			               (<EQUAL? ,SPELL-USED ,W?FIERCE>
			                %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "sembra" "sembrano"> " più tranquill" FIN ,PRSO "." CR> '<TELL
"The " D ,PRSO " appears more peaceful." CR>>)>)>)
	                        (<EQUAL? ,SPELL-USED ,W?FLOAT>
		                 %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "scende" "scendono"> " lentamente a terra." CR> '<TELL
"The " D ,PRSO " sinks to the ground." CR>>)
	                        (<EQUAL? ,SPELL-USED ,W?FUDGE>
		                 <TELL %<TRAD "Il dolce profumo si è dissolto." "The sweet smell has dispersed."> CR>)>)
		(T
		 '<TELL %<TRAD "Non succede niente." "Nothing happens."> CR>)>>

<ROUTINE V-DRINK ()
	 <V-EAT>>

<ROUTINE V-DRINK-FROM ()
	 <TELL %<TRAD "Che strano!" "How peculiar!"> CR>>

<ROUTINE PRE-DROP ()
	 <COND (<EQUAL? ,PRSO <LOC ,WINNER>>
		<PERFORM ,V?DISEMBARK ,PRSO>
		<RTRUE>)>>

<ROUTINE V-DROP ()
	 <COND (<IDROP>
		%<TRAD '<TELL "Lasciat" FIN ,PRSO "." CR> '<TELL "Dropped." CR>>)>>

<ROUTINE V-EAT ("AUX" (EAT? <>) (DRINK? <>) (NOBJ <>))
	 <COND (<SET EAT? <FSET? ,PRSO ,FOODBIT>>
		<COND (<AND <NOT <IN? ,PRSO ,WINNER>>
			    <NOT <IN? <LOC ,PRSO> ,WINNER>>>
		       <TELL %<TRAD "Non ce l'hai in mano." "You're not holding that."> CR>)
		      (<VERB? DRINK>
		       %<TRAD '<TELL "E come faresti a berl" FIN ,PRSO "?"> '<TELL "How can you drink that?">>)
		      (T
		       <TELL %<TRAD "Grazie mille. Proprio quello che ci voleva." "Thank you very much. It really hit the spot.">>
		       <REMOVE-CAREFULLY ,PRSO>)>
		<CRLF>)
	       (<FSET? ,PRSO ,DRINKBIT>
		<SET DRINK? T>
		<SET NOBJ <LOC ,PRSO>>
		<COND (<OR <IN? ,PRSO ,GLOBAL-OBJECTS>
			   <GLOBAL-IN? ,GLOBAL-WATER ,HERE>
			   <EQUAL? ,PRSO ,PSEUDO-OBJECT>>
		       <HIT-SPOT>)
		      (<OR <NOT .NOBJ>
			   <NOT <ACCESSIBLE? .NOBJ>>>
		       <TELL
%<TRAD "Qui non c'è acqua." "There isn't any water here."> CR>)
		      (<AND <ACCESSIBLE? .NOBJ>
			    <NOT <IN? .NOBJ ,WINNER>>>
		       %<TRAD '<TELL "Prima devi prendere in mano " THE .NOBJ "." CR> '<TELL
"You have to be holding the " D .NOBJ " first." CR>>)
		      (<NOT <FSET? .NOBJ ,OPENBIT>>
		       %<TRAD '<TELL "Prima dovrai aprire " THE .NOBJ "." CR> '<TELL
"You'll have to open the " D .NOBJ " first." CR>>)
		      (T
		       <HIT-SPOT>)>)
	       (<NOT <OR .EAT? .DRINK?>>
		%<TRAD '<TELL "Non credo che " THE ,PRSO " ti " <SP ,PRSO "farebbe" "farebbero"> " bene." CR> '<TELL
"I don't think that the " D ,PRSO " would agree with you." CR>>)>>

<ROUTINE HIT-SPOT ()
	 <COND (<AND <EQUAL? ,PRSO ,WATER>
		     <NOT <GLOBAL-IN? ,GLOBAL-WATER ,HERE>>>
		<REMOVE-CAREFULLY ,PRSO>)>
	 <TELL
%<TRAD "Grazie mille. Avevo proprio sete (sarà per tutte queste chiacchiere)." "Thank you very much. I was rather thirsty (from all this talking,
probably)."> CR>>

<ROUTINE V-ECHO ("AUX" LST MAX (ECH 0) CNT) 
	 #DECL ((LST) <PRIMTYPE VECTOR> (MAX CNT ECH) FIX)
	 %<COND (<==? ,ZORK-NUMBER 1>
		 '<COND (<G? <GETB ,P-LEXV ,P-LEXWORDS> 0>
	                 <SET LST <REST 
				   ,P-LEXV
				   <* <GETB ,P-LEXV ,P-LEXWORDS> ,P-WORDLEN>>>
	                 <SET MAX <- <+ <GETB .LST 0> <GETB .LST 1>> 1>>
	                 <REPEAT ()
		            <COND (<G? <SET ECH <+ .ECH 1>> 2>
			           <TELL "..." CR>
				   <RETURN>)
			          (T
			           <SET CNT <- <GETB .LST 1> 1>>
			           <REPEAT ()
				      <COND (<G? <SET CNT <+ .CNT 1>> .MAX>
					     <RETURN>)
					    (T
					     <PRINTC <GETB ,P-INBUF .CNT>>)>>
			           <TELL " ">)>>)
			(T <TELL %<TRAD "eco eco ..." "echo echo ..."> CR>)>)
		(T
		 '<TELL %<TRAD "eco eco ..." "echo echo ..."> CR>)>>

<ROUTINE V-ENCHANT ()
%<COND (<==? ,ZORK-NUMBER 2>
	'<COND (,WAND-ON <SETG SPELL-VICTIM ,WAND-ON>)>)
       (T
	'<NULL-F>)>
%<COND (<==? ,ZORK-NUMBER 2>
	'<COND (,SPELL-VICTIM
		<COND (<NOT ,SPELL-USED>
		       <TELL %<TRAD "Devi essere più preciso." "You must be more specific."> CR>
		       <RTRUE>)>
		<COND (<OR <EQUAL? ,SPELL-USED ,W?FEEBLE ,W?FUMBLE ,W?FEAR>
			   <EQUAL? ,SPELL-USED ,W?FREEZE ,W?FALL ,W?FERMENT>
			   <EQUAL? ,SPELL-USED ,W?FIERCE ,W?FENCE ,W?FANTASIZE>>
		       <COND (<FSET? ,PRSO ,ACTORBIT>
			      <TELL
%<TRAD "La bacchetta smette di brillare, ma non c'è nessun altro effetto evidente." "The wand stops glowing, but there is no other obvious effect."> CR>)
			     (T
			      %<TRAD '<TELL "Forse è successo qualcosa, ma con " A ,PRSO " è difficile capirlo." CR> '<TELL
"That might have done something, but it's hard to tell with a " D ,PRSO "." CR>>)>)
		      ;(<EQUAL? ,SPELL-USED ,W?FIREPROOF>
		       <RTRUE>)
		      (<EQUAL? ,SPELL-USED ,W?FUDGE>
		       <TELL
%<TRAD "Un forte odore di cioccolato riempie la stanza." "A strong odor of chocolate permeates the room."> CR>)
		      (<EQUAL? ,SPELL-USED ,W?FLUORESCE>
		       <FSET ,PRSO ,LIGHTBIT>
		       <FSET ,PRSO ,ONBIT>
		       <SETG LIT T>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "comincia" "cominciano"> " a brillare." CR> '<TELL
"The " D ,PRSO " begins to glow." CR>>)
		      (<EQUAL? ,SPELL-USED ,W?FILCH>
		       <SETG SPELL-HANDLED? T>
		       <COND (<FSET? ,PRSO ,TAKEBIT>
			      <MOVE ,PRSO ,WINNER>
			      <SCORE-OBJ ,PRSO>
			      %<TRAD '<TELL "Sgraffignat" FIN ,PRSO "!" CR> '<TELL "Filched!" CR>>)
			     (ELSE
			      %<TRAD '<TELL "Non puoi sgraffignare " THE ,PRSO "!" CR> '<TELL "You can't filch the " D ,PRSO "!" CR>>)>)
		      (<AND <EQUAL? ,SPELL-USED ,W?FLOAT>
			    <FSET? ,PRSO ,TAKEBIT>>
		       <COND (<AND <EQUAL? ,SPELL-VICTIM ,COLLAR>
				   <IN? ,COLLAR ,CERBERUS>>
			      <SETG SPELL-VICTIM ,CERBERUS>)>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "fluttua" "fluttuano"> " serenamente a mezz'aria." CR> '<TELL
"The " D ,PRSO " floats serenely in midair." CR>>)
		      (<AND <EQUAL? ,SPELL-USED ,W?FRY>
			    <FSET? ,PRSO ,TAKEBIT>>
		       <SETG SPELL-HANDLED? T>
		       <REMOVE-CAREFULLY ,PRSO>
		       %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "svanisce" "svaniscono"> " in uno sbuffo di fumo." CR> '<TELL "The " D ,PRSO " goes up in a puff of smoke." CR>>)
		      (ELSE
		       <SETG SPELL-VICTIM <>>
		       <TELL
%<TRAD "La bacchetta smette di brillare, ma non si vede nessun altro effetto." "The wand stops glowing, but there is no other apparent effect."> CR>)>)
	       (ELSE
		<SETG SPELL-VICTIM <>>
		<TELL %<TRAD "Non succede niente." "Nothing happens."> CR>)>)
       (T
	'<V-DISENCHANT>)>>

<ROUTINE REMOVE-CAREFULLY (OBJ "AUX" OLIT)
	 <COND (<EQUAL? .OBJ ,P-IT-OBJECT>
		<SETG P-IT-OBJECT <>>)>
	 <SET OLIT ,LIT>
	 <REMOVE .OBJ>
	 <SETG LIT <LIT? ,HERE>>
	 <COND (<AND .OLIT <NOT <EQUAL? .OLIT ,LIT>>>
		<TELL %<TRAD "Rimani al buio..." "You are left in the dark..."> CR>)>
	 T>

<ROUTINE V-ENTER ()
	<DO-WALK ,P?IN>>

<ROUTINE V-EXAMINE ()
	 <COND (<GETP ,PRSO ,P?TEXT>
		<TELL <GETP ,PRSO ,P?TEXT> CR>)
	       (<OR <FSET? ,PRSO ,CONTBIT>
		    <FSET? ,PRSO ,DOORBIT>>
		<V-LOOK-INSIDE>)
	       (T
		%<TRAD '<TELL "Non noti niente di particolare " NEL ,PRSO "." CR> '<TELL "There's nothing special about the " D ,PRSO "." CR>>)>>

<ROUTINE V-EXIT ()
	 <COND (<AND <EQUAL? ,PRSO <> ,ROOMS>
		     <FSET? <LOC ,WINNER> ,VEHBIT>>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (<AND ,PRSO <IN? ,WINNER ,PRSO>>
		<PERFORM ,V?DISEMBARK ,PRSO>
		<RTRUE>)
	       (ELSE
		<DO-WALK ,P?OUT>)>>

<ROUTINE V-EXORCISE ()
	 <TELL %<TRAD "Che idea bizzarra!" "What a bizarre concept!"> CR>>

<ROUTINE PRE-FILL ("AUX" TX)
	 <COND (<NOT ,PRSI>
		<SET TX <GETPT ,HERE ,P?GLOBAL>>
		<COND (<AND .TX <OBJLIST-MEMQ ,GLOBAL-WATER .TX>>
		       <PERFORM ,V?FILL ,PRSO ,GLOBAL-WATER>
		       <RTRUE>)
		      (<IN? ,WATER <LOC ,WINNER>>
		       <PERFORM ,V?FILL ,PRSO ,WATER>
		       <RTRUE>)
		      (T
		       %<TRAD '<TELL "Non c'è niente con cui riempirl" FIN ,PRSO "." CR> '<TELL "There is nothing to fill it with." CR>>
		       <RTRUE>)>)>
	 <COND (<EQUAL? ,PRSI ,WATER>
		<RFALSE>)
	       (<NOT <EQUAL? ,PRSI ,GLOBAL-WATER>>
		<PERFORM ,V?PUT ,PRSI ,PRSO>
		<RTRUE>)>>

<ROUTINE V-FILL ()
	 <COND (<NOT ,PRSI>
		<COND (<GLOBAL-IN? ,GLOBAL-WATER ,HERE>
		       <PERFORM ,V?FILL ,PRSO ,GLOBAL-WATER>
		       <RTRUE>)
		      (<IN? ,WATER <LOC ,WINNER>>
		       <PERFORM ,V?FILL ,PRSO ,WATER>
		       <RTRUE>)
		      (T
		       %<TRAD '<TELL "Non c'è niente con cui riempirl" FIN ,PRSO "." CR> '<TELL "There's nothing to fill it with." CR>>)>)
	       (T
		<TELL %<TRAD "Forse tu sai come si fa, ma io no." "You may know how to do that, but I don't."> CR>)>>

<ROUTINE V-FIND ("AUX" (L <LOC ,PRSO>))
	 <COND (<EQUAL? ,PRSO ,HANDS ,LUNGS>
		<TELL
%<TRAD "A meno di due metri dalla tua testa, sempre che tu non l'abbia lasciata
da qualche parte." "Within six feet of your head, assuming you haven't left that
somewhere."> CR>)
	       (<EQUAL? ,PRSO ,ME>
		<TELL %<TRAD "Sei qui da qualche parte..." "You're around here somewhere..."> CR>)
	       (<EQUAL? .L ,GLOBAL-OBJECTS>
		%<TRAD '<TELL "Trovat" FIN ,PRSO "." CR> '<TELL "You find it." CR>>)
	       (<IN? ,PRSO ,WINNER>
		<TELL %<TRAD "Ce l'hai tu." "You have it."> CR>)
	       (<OR <IN? ,PRSO ,HERE>
		    <GLOBAL-IN? ,PRSO ,HERE>
		    <EQUAL? ,PRSO ,PSEUDO-OBJECT>>
		%<TRAD '<TELL <SP ,PRSO "È" "Sono"> " proprio qui." CR> '<TELL "It's right here." CR>>)
	       (<FSET? .L ,ACTORBIT>
		%<TRAD '<TELL "Ce l'ha " THE .L "." CR> '<TELL "The " D .L " has it." CR>>)
	       (<FSET? .L ,SURFACEBIT>
		%<TRAD '<TELL <SP ,PRSO "È " "Sono "> SUL .L "." CR> '<TELL "It's on the " D .L "." CR>>)
	       (<FSET? .L ,CONTBIT>
		%<TRAD '<TELL <SP ,PRSO "È " "Sono "> NEL .L "." CR> '<TELL "It's in the " D .L "." CR>>)
	       (T
		<TELL %<TRAD "Non ne ho idea." "Beats me."> CR>)>>

<ROUTINE V-FOLLOW ()
	 <TELL %<TRAD "Sei matto!" "You're nuts!"> CR>>

<ROUTINE V-FROBOZZ ()
	 <TELL
%<TRAD "La FROBOZZ Corporation ha creato questo sotterraneo, ne è la proprietaria
e lo gestisce." "The FROBOZZ Corporation created, owns, and operates this dungeon."> CR>>

<ROUTINE PRE-GIVE ()
	 <COND (<NOT <HELD? ,PRSO>>
		%<TRAD '<TELL "Facile a dirsi, visto che non hai nemmeno " THE ,PRSO "." CR> '<TELL 
"That's easy for you to say since you don't even have the " D ,PRSO "." CR>>)>>

<ROUTINE V-GIVE ()
	 <COND (<NOT <FSET? ,PRSI ,ACTORBIT>>
		%<TRAD '<TELL "Non puoi dare " A ,PRSO " a " A ,PRSI "!" CR> '<TELL "You can't give a " D ,PRSO " to a " D ,PRSI "!" CR>>)
	       (T
		%<TRAD '<TELL CTHE ,PRSI " l" FIN ,PRSO " " <SP ,PRSI "rifiuta" "rifiutano"> " gentilmente." CR> '<TELL "The " D ,PRSI " refuses it politely." CR>>)>>

<ROUTINE V-HATCH ()
	 <TELL %<TRAD "Bizzarro!" "Bizarre!"> CR>>

<GLOBAL HS 0> ;"counts occurences of HELLO, SAILOR"

<ROUTINE V-HELLO ()
	 <COND (,PRSO
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       %<TRAD '<TELL CTHE ,PRSO " ti " <SP ,PRSO "saluta" "salutano"> " con un inchino." CR> '<TELL
"The " D ,PRSO " bows his head to you in greeting." CR>>)
		      (T
		       %<TRAD '<TELL "È risaputo che solo gli schizofrenici dicono \"Ciao\" a " A ,PRSO "." CR> '<TELL
"It's a well known fact that only schizophrenics say \"Hello\" to a "
D ,PRSO "." CR>>)>)
	       (T
		<TELL <PICK-ONE ,HELLOS> CR>)>>

<ROUTINE V-INCANT (%<ITA "AUX" W>)
%<COND (<==? ,ZORK-NUMBER 2>
	'<COND (,SPELL-USED
		<TELL %<TRAD "Non succede niente." "Nothing happens."> CR>)
	       (,WAND-ON
		<SETG SPELL-VICTIM ,WAND-ON>
		<SETG SPELL-USED <GET ,P-LEXV ,P-CONT>>
		%<ITA <COND (<NOT ,P-CONT>
			     ;"senza virgolette (di' fluttua): cerca nella frase una
			       parola d'incantesimo, italiana o inglese"
			     <SET W <- <* <GETB ,P-LEXV ,P-LEXWORDS> ,P-LEXELEN> 1>>
			     <REPEAT ()
				     <COND (<L? .W ,P-LEXSTART> <RETURN>)
					   (<OR <INTBL? <GET ,P-LEXV .W> ,INCANTESIMI-IT 15>
						<INTBL? <GET ,P-LEXV .W> ,INCANTESIMI-EN 15>>
					    <SETG SPELL-USED <GET ,P-LEXV .W>>
					    <RETURN>)>
				     <SET W <- .W ,P-LEXELEN>>>)>
		      <COND (<INTBL? ,SPELL-USED ,INCANTESIMI-IT 15>
			     ;"l'incantesimo detto in italiano diventa quello inglese"
			     <SETG SPELL-USED
				   <GET ,INCANTESIMI-EN
					</ <- <INTBL? ,SPELL-USED ,INCANTESIMI-IT 15>
					      ,INCANTESIMI-IT> 2>>>)>>
		<TELL %<TRAD "Per un attimo la bacchetta brilla intensamente." "The wand glows very brightly for a moment."> CR>
		<ENABLE <QUEUE I-SPELL <+ 10 <RANDOM 10>>>>
		<SETG WAND-ON <>>
		<PERFORM ,V?ENCHANT ,SPELL-VICTIM>)
	       (T
		<TELL
%<TRAD "L'incantesimo risuona debolmente, ma non succede nient'altro." "The incantation echoes back faintly, but nothing else happens."> CR>)>)
       (T
	'<TELL
%<TRAD "L'incantesimo risuona debolmente, ma non succede nient'altro." "The incantation echoes back faintly, but nothing else happens."> CR>)>
	 <SETG QUOTE-FLAG <>>
	 <SETG P-CONT <>>
	 <RTRUE>>

<ROUTINE V-INFLATE ()
	 <TELL %<TRAD "E come si gonfia?" "How can you inflate that?"> CR>>

<ROUTINE V-KICK () <HACK-HACK %<TRAD "Prendere a calci " "Kicking the ">>>

<ROUTINE V-KISS ()
	 <TELL %<TRAD "Piuttosto bacerei un maiale." "I'd sooner kiss a pig."> CR>>

<ROUTINE V-KNOCK ()
	 <COND (<FSET? ,PRSO ,DOORBIT>
		<TELL %<TRAD "Non c'è nessuno in casa." "Nobody's home."> CR>)
	       (T
		%<TRAD '<TELL "Perché mai bussare su " A ,PRSO "?" CR> '<TELL "Why knock on a " D ,PRSO "?" CR>>)>>

<ROUTINE V-LAMP-OFF ()
	 <COND (<FSET? ,PRSO ,LIGHTBIT>
		<COND (<NOT <FSET? ,PRSO ,ONBIT>>
		       %<TRAD '<TELL <SP ,PRSO "È già spent" "Sono già spent"> FIN ,PRSO "." CR> '<TELL "It is already off." CR>>)
		      (T
		       <FCLEAR ,PRSO ,ONBIT>
		       <COND (,LIT
			      <SETG LIT <LIT? ,HERE>>)>
		       %<TRAD '<TELL CTHE ,PRSO " ora " IS ,PRSO " spent" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is now off." CR>>
		       <COND (<NOT ,LIT>
			      <TELL %<TRAD "Ora è buio pesto." "It is now pitch black."> CR>)>)>)
	       (T
		<TELL %<TRAD "Non si può spegnere." "You can't turn that off."> CR>)>
	 <RTRUE>>

<ROUTINE V-LAMP-ON ()
	 <COND (<FSET? ,PRSO ,LIGHTBIT>
		<COND (<FSET? ,PRSO ,ONBIT>
		       %<TRAD '<TELL <SP ,PRSO "È già acces" "Sono già acces"> FIN ,PRSO "." CR> '<TELL "It is already on." CR>>)
		      (T
		       <FSET ,PRSO ,ONBIT>
		       %<TRAD '<TELL CTHE ,PRSO " ora " IS ,PRSO " acces" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is now on." CR>>
		       <COND (<NOT ,LIT>
			      <SETG LIT <LIT? ,HERE>>
			      <CRLF>
			      <V-LOOK>)>)>)
	       (<FSET? ,PRSO ,BURNBIT>
		%<TRAD '<TELL "Se vuoi bruciare " THE ,PRSO ", devi dirlo." CR> '<TELL
"If you wish to burn the " D ,PRSO ", you should say so." CR>>)
	       (T
		<TELL %<TRAD "Non si può accendere." "You can't turn that on."> CR>)>
	 <RTRUE>>

<ROUTINE V-LAUNCH ()
	 <COND (<FSET? ,PRSO ,VEHBIT>
		<TELL %<TRAD "Non basta dire \"vara\" per varare qualcosa!" "You can't launch that by saying \"launch\"!"> CR>)
	       (T
		<TELL %<TRAD "È piuttosto strano." "That's pretty weird."> CR>)>>

<ROUTINE V-LEAN-ON ()
	 <TELL %<TRAD "Sei stanco?" "Getting tired?"> CR>>

<ROUTINE V-LEAP ("AUX" TX S)
	 <COND (,PRSO
		<COND (<IN? ,PRSO ,HERE>
		       <COND (<FSET? ,PRSO ,ACTORBIT>
			      %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "è troppo grande" "sono troppo grandi"> " per saltarci sopra." CR> '<TELL
"The " D ,PRSO " is too big to jump over." CR>>)
			     (T
			      <V-SKIP>)>)
		      (T
		       <TELL %<TRAD "Sarebbe un bel trucco." "That would be a good trick."> CR>)>)
	       (<SET TX <GETPT ,HERE ,P?DOWN>>
		<SET S <PTSIZE .TX>>
		<COND (<OR <EQUAL? .S ,NEXIT>
       			   <AND <EQUAL? .S ,CEXIT>
				<NOT <VALUE <GETB .TX ,CEXITFLAG>>>>>
		       <TELL
%<TRAD "Non era un posto molto sicuro per provare a saltare." "This was not a very safe place to try jumping."> CR>
		       <JIGS-UP <PICK-ONE ,JUMPLOSS>>)
		      %<COND (<==? ,ZORK-NUMBER 1>
			      '(<EQUAL? ,HERE ,UP-A-TREE>
		                <TELL
%<TRAD "Con un'audacia insolita, riesci ad atterrare in piedi senza ammazzarti." "In a feat of unaccustomed daring, you manage to land on your feet without
killing yourself."> CR CR>
		                <DO-WALK ,P?DOWN>
		                <RTRUE>))
			     (T '(<NULL-F> T))>
		      (T
		       <V-SKIP>)>)
	       (T
		<V-SKIP>)>>

<GLOBAL JUMPLOSS
	<LTABLE 0
	       %<TRAD "Avresti dovuto guardare prima di saltare." "You should have looked before you leaped.">
	       %<TRAD "In un film, ora vedresti tutta la tua vita scorrerti davanti agli occhi." "In the movies, your life would be passing before your eyes.">
	       "Geronimo...">>

<ROUTINE V-LEAVE () <DO-WALK ,P?OUT>>

<ROUTINE V-LISTEN ()
	 %<TRAD '<TELL CTHE ,PRSO " non " <SP ,PRSO "fa" "fanno"> " alcun rumore." CR> '<TELL "The " D ,PRSO " makes no sound." CR>>>

<ROUTINE V-LOCK ()
	 <TELL %<TRAD "Non sembra funzionare." "It doesn't seem to work."> CR>>

<ROUTINE V-LOOK ()
	 <COND (<DESCRIBE-ROOM T>
		<DESCRIBE-OBJECTS T>)>>

<ROUTINE V-LOOK-BEHIND ()
	 %<TRAD '<TELL "Dietro " THE ,PRSO " non c'è niente." CR> '<TELL "There is nothing behind the " D ,PRSO "." CR>>>

<ROUTINE V-LOOK-INSIDE ()
	 <COND (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       %<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " apert" FIN ,PRSO ", ma non so dire cosa ci sia dall'altra parte."> '<TELL
"The " D ,PRSO " is open, but I can't tell what's beyond it.">>)
		      (T
		       %<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " chius" FIN ,PRSO "."> '<TELL "The " D ,PRSO " is closed.">>)>
		<CRLF>)
	       (<FSET? ,PRSO ,CONTBIT>
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       <TELL %<TRAD "Non c'è niente di speciale da vedere." "There is nothing special to be seen."> CR>)
		      (<SEE-INSIDE? ,PRSO>
		       <COND (<AND <FIRST? ,PRSO>
				   <PRINT-CONT ,PRSO>>
			      <RTRUE>)
			     %<COND (<==? ,ZORK-NUMBER 3>
				     '(<FSET? ,PRSO ,SURFACEBIT>
				       %<TRAD '<TELL "Non c'è niente " SUL ,PRSO "." CR> '<TELL
"There is nothing on the " D ,PRSO "." CR>>))
				    (ELSE '(<NULL-F> <RTRUE>))>
			     (T
			      %<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " vuot" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is empty." CR>>)>)
		      (T
		       %<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " chius" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is closed." CR>>)>)
	       (T
		%<TRAD '<TELL "Non puoi guardare dentro " A ,PRSO "." CR> '<TELL "You can't look inside a " D ,PRSO "." CR>>)>>

<ROUTINE V-LOOK-ON ()
	 <COND (<FSET? ,PRSO ,SURFACEBIT>
		<PERFORM ,V?LOOK-INSIDE ,PRSO>
		<RTRUE>)
	       (T
		%<TRAD '<TELL "Guardare sopra " A ,PRSO "???" CR> '<TELL "Look on a " D ,PRSO "???" CR>>)>>

<ROUTINE V-LOOK-UNDER ()
	 <TELL %<TRAD "Lì c'è solo polvere." "There is nothing but dust there."> CR>>

<ROUTINE V-LOWER () <HACK-HACK %<TRAD "Giocherellare così con " "Playing in this way with the ">>>

<ROUTINE V-MAKE ()
    	<TELL %<TRAD "Non puoi farlo." "You can't do that."> CR>>

<ROUTINE V-MELT ()
	 %<TRAD '<TELL "Non è detto che " A ,PRSO " si possa sciogliere." CR> '<TELL "It's not clear that a " D ,PRSO " can be melted." CR>>>

<ROUTINE PRE-MOVE ()
	 <COND (<HELD? ,PRSO>
		<TELL %<TRAD "Non sei un giocoliere così abile." "You aren't an accomplished enough juggler."> CR>)>>

<ROUTINE V-MOVE ()
	 <COND (<FSET? ,PRSO ,TAKEBIT>
		%<TRAD '<TELL "Spostando " THE ,PRSO " non trovi niente." CR> '<TELL "Moving the " D ,PRSO " reveals nothing." CR>>)
	       (T
		%<TRAD '<TELL "Non puoi spostare " THE ,PRSO "." CR> '<TELL "You can't move the " D ,PRSO "." CR>>)>>

<ROUTINE V-MUMBLE ()
	 <TELL %<TRAD "Dovrai parlare più forte, se vuoi che ti senta!" "You'll have to speak up if you expect me to hear you!"> CR>>

<ROUTINE PRE-MUNG ()
	 <COND %<COND (<==? ,ZORK-NUMBER 3>
		       '(<EQUAL? ,PRSO ,BEAM>
		         <RFALSE>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (<OR <NOT ,PRSI>
		    <NOT <FSET? ,PRSI ,WEAPONBIT>>>
		%<TRAD '<PROG ()
			       <TELL "Cercare di distruggere " THE ,PRSO>
			       <COND (<NOT ,PRSI> <TELL " a mani nude">)
				     (T <TELL " con " A ,PRSI>)>
			       <TELL " è inutile." CR>>
		       '<PROG ()
		<TELL "Trying to destroy the " D ,PRSO " with ">
		<COND (<NOT ,PRSI>
		       <TELL "your bare hands">)
		      (T
		       <TELL "a " D ,PRSI>)>
		<TELL " is futile." CR>>>)>>

<ROUTINE V-MUNG ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<PERFORM ,V?ATTACK ,PRSO>
		<RTRUE>)
	       (T
		<TELL %<TRAD "Bel tentativo." "Nice try."> CR>)>>

<ROUTINE V-ODYSSEUS ()
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<AND <EQUAL? ,HERE ,CYCLOPS-ROOM>
			      <IN? ,CYCLOPS ,HERE>
			      <NOT ,CYCLOPS-FLAG>>
		         <DISABLE <INT I-CYCLOPS>>
		         <SETG CYCLOPS-FLAG T>
		         <TELL 
%<TRAD "Il ciclope, sentendo il nome del nemico giurato di suo padre, fugge dalla
stanza sfondando il muro a est." "The cyclops, hearing the name of his father's deadly nemesis, flees the room
by knocking down the wall on the east of the room."> CR>
		        <SETG MAGIC-FLAG T>
		        <FCLEAR ,CYCLOPS ,FIGHTBIT>
		        <REMOVE-CAREFULLY ,CYCLOPS>))
		      (T
		       '(<NULL-F> T))>
	       (T
		<TELL %<TRAD "Non era un marinaio?" "Wasn't he a sailor?"> CR>)>>

<ROUTINE V-OIL ()
	 <TELL %<TRAD "Scommetto che metti anche gli spinaci nel serbatoio della macchina." "You probably put spinach in your gas tank, too."> CR>>

<ROUTINE V-OPEN ("AUX" F STR)
	 <COND (<AND <FSET? ,PRSO ,CONTBIT>
		     <NOT <EQUAL? <GETP ,PRSO ,P?CAPACITY> 0>>>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       %<TRAD '<TELL <SP ,PRSO "È già apert" "Sono già apert"> FIN ,PRSO "." CR> '<TELL "It is already open." CR>>)
		      (T
		       <FSET ,PRSO ,OPENBIT>
		       <FSET ,PRSO ,TOUCHBIT>
		       <COND (<OR <NOT <FIRST? ,PRSO>> <FSET? ,PRSO ,TRANSBIT>>
			      %<TRAD '<TELL "Apert" FIN ,PRSO "." CR> '<TELL "Opened." CR>>)
			     (<AND <SET F <FIRST? ,PRSO>>
				   <NOT <NEXT? .F>>
				   <NOT <FSET? .F ,TOUCHBIT>>
				   <SET STR <GETP .F ,P?FDESC>>>
			      %<TRAD '<TELL CTHE ,PRSO " si " <SP ,PRSO "apre" "aprono"> "." CR> '<TELL "The " D ,PRSO " opens." CR>>
			      <TELL .STR CR>)
			     (T
			      %<TRAD '<TELL "Apri " THE ,PRSO " e trovi "> '<TELL "Opening the " D ,PRSO " reveals ">>
			      <PRINT-CONTENTS ,PRSO>
			      <TELL "." CR>)>)>)
	       (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       %<TRAD '<TELL <SP ,PRSO "È già apert" "Sono già apert"> FIN ,PRSO "." CR> '<TELL "It is already open." CR>>)
		      (T
		       %<TRAD '<TELL CTHE ,PRSO " si " <SP ,PRSO "apre" "aprono"> "." CR> '<TELL "The " D ,PRSO " opens." CR>>
		       <FSET ,PRSO ,OPENBIT>)>)
	       (T
		%<TRAD '<TELL "Dovrai spiegarmi come si fa con " A ,PRSO "." CR> '<TELL
"You must tell me how to do that to a " D ,PRSO "." CR>>)>>

<ROUTINE V-OVERBOARD ("AUX" LOCN)
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,PRSI ,TEETH>
			 <COND (<FSET? <SET LOCN <LOC ,WINNER>> ,VEHBIT>
				<MOVE ,PRSO <LOC .LOCN>>
				%<TRAD '<TELL "Ohè! " CTHE ,PRSO " fuori bordo!" CR> '<TELL "Ahoy -- " D ,PRSO " overboard!" CR>>)
			       (T
				<TELL %<TRAD "Non sei dentro niente!" "You're not in anything!"> CR>)>))
		      (T '(<NULL-F> T))>
	       (<FSET? <LOC ,WINNER> ,VEHBIT>
		<PERFORM ,V?THROW ,PRSO>
		<RTRUE>)
	       (T
		<TELL %<TRAD "Eh?" "Huh?"> CR>)>>

<ROUTINE V-PICK () <TELL %<TRAD "Non si può scassinare." "You can't pick that."> CR>>

<ROUTINE V-PLAY ()
    <COND (<FSET? ,PRSO ,ACTORBIT>
	   %<TRAD '<TELL "Ti immedesimi così tanto nel ruolo " DEL ,PRSO " che ti uccidi,
proprio come avrebbe fatto lui!" CR> '<TELL
"You become so engrossed in the role of the " D ,PRSO " that
you kill yourself, just as he might have done!" CR>>
	   <JIGS-UP "">)
	  (ELSE <TELL %<TRAD "Che sciocchezza!" "That's silly!"> CR>)>>

<ROUTINE V-PLUG ()
	 <TELL %<TRAD "Non ha alcun effetto." "This has no effect."> CR>>

<ROUTINE V-POUR-ON ()
	 <COND (<EQUAL? ,PRSO ,WATER>
		<REMOVE-CAREFULLY ,PRSO>
	        <COND (<FLAMING? ,PRSI>
		       %<TRAD '<TELL CTHE ,PRSI " si " <SP ,PRSI "spegne" "spengono"> "." CR> '<TELL "The " D ,PRSI " is extinguished." CR>>
		       %<COND (<==? ,ZORK-NUMBER 2>
			       '<COND (<EQUAL? ,PRSI ,BINF-FLAG>
				       <SETG BINF-FLAG <>>)>)
			      (ELSE '<NULL-F>)>
		       <FCLEAR ,PRSI ,ONBIT>
		       <FCLEAR ,PRSI ,FLAMEBIT>)
	              (T
		       %<TRAD '<TELL "L'acqua scorre " SUL ,PRSI ", cade a terra ed evapora." CR> '<TELL
"The water spills over the " D ,PRSI ", to the floor, and evaporates." CR>>)>)
	       %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,PRSO ,PUTTY>
			 <PERFORM ,V?PUT ,PUTTY ,PRSI>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (T
		<TELL %<TRAD "Non si può versare." "You can't pour that."> CR>)>>

<ROUTINE V-PRAY ()
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,HERE ,SOUTH-TEMPLE>
		         <GOTO ,FOREST-1>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (T
		<TELL
%<TRAD "Se preghi abbastanza, forse le tue preghiere saranno esaudite." "If you pray enough, your prayers may be answered."> CR>)>>

<ROUTINE V-PUMP ()
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<AND ,PRSI <NOT <EQUAL? ,PRSI ,PUMP>>>
		         %<TRAD '<TELL "Gonfiarl" FIN ,PRSO " con " A ,PRSI "?" CR> '<TELL "Pump it up with a " D ,PRSI "?" CR>>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       %<COND (<==? ,ZORK-NUMBER 1>
		       '(<IN? ,PUMP ,WINNER>
		         <PERFORM ,V?INFLATE ,PRSO ,PUMP>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (T
		<TELL %<TRAD "Non è affatto chiaro come." "It's really not clear how."> CR>)>>

<ROUTINE V-PUSH () <HACK-HACK %<TRAD "Spingere " "Pushing the ">>>

<ROUTINE V-PUSH-TO ()
	 <TELL %<TRAD "Non puoi spingere le cose fin lì." "You can't push things to that."> CR>>

<ROUTINE PRE-PUT ()
	 <COND %<COND (<==? ,ZORK-NUMBER 3>
		       '(<EQUAL? ,PRSO ,SHORT-POLE>
		         <RFALSE>))
		      (T
		       '(<NULL-F>
			 <RFALSE>))>
	       (T
		<PRE-GIVE>)>> ;"That's easy for you to say..."

<ROUTINE V-PUT ()
	 <COND (<OR <FSET? ,PRSI ,OPENBIT>
		    <OPENABLE? ,PRSI>
		    <FSET? ,PRSI ,VEHBIT>>)
	       (T
		<TELL %<TRAD "Non puoi farlo." "You can't do that."> CR>
		<RTRUE>)>
	 <COND (<NOT <FSET? ,PRSI ,OPENBIT>>
		%<TRAD '<TELL CTHE ,PRSI " non " IS ,PRSI " apert" FIN ,PRSI "." CR> '<TELL "The " D ,PRSI " isn't open." CR>>
		<THIS-IS-IT ,PRSI>)
	       (<EQUAL? ,PRSI ,PRSO>
		<TELL %<TRAD "E come potresti farlo?" "How can you do that?"> CR>)
	       (<IN? ,PRSO ,PRSI>
		%<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " già " NEL ,PRSI "." CR> '<TELL "The " D ,PRSO " is already in the " D ,PRSI "." CR>>)
	       (<G? <- <+ <WEIGHT ,PRSI> <WEIGHT ,PRSO>>
		       <GETP ,PRSI ,P?SIZE>>
		    <GETP ,PRSI ,P?CAPACITY>>
		<TELL %<TRAD "Non c'è spazio." "There's no room."> CR>)
	       (<AND <NOT <HELD? ,PRSO>>
		     <FSET? ,PRSO ,TRYTAKEBIT>>
		%<TRAD '<TELL "Non hai " THE ,PRSO "." CR> '<TELL "You don't have the " D ,PRSO "." CR>>
		<RTRUE>)
	       (<AND <NOT <HELD? ,PRSO>>
		     <NOT <ITAKE>>>
		<RTRUE>)
	       (T
		<MOVE ,PRSO ,PRSI>
		<FSET ,PRSO ,TOUCHBIT>
		<SCORE-OBJ ,PRSO>
		<TELL %<TRAD "Fatto." "Done."> CR>)>>

<ROUTINE V-PUT-BEHIND ()
	 <TELL %<TRAD "È un nascondiglio troppo ovvio." "That hiding place is too obvious."> CR>>

<ROUTINE V-PUT-ON ()
	 <COND (<EQUAL? ,PRSI ,GROUND>
		<PERFORM ,V?DROP ,PRSO>
		<RTRUE>)
	       (<FSET? ,PRSI ,SURFACEBIT>
		<V-PUT>)
	       (T
		%<TRAD '<TELL "Non c'è una superficie adatta " SUL ,PRSI "." CR> '<TELL "There's no good surface on the " D ,PRSI "." CR>>)>>

<ROUTINE V-PUT-UNDER ()
	 <TELL %<TRAD "Non puoi farlo." "You can't do that."> CR>>

<ROUTINE V-RAISE ()
	 <V-LOWER>>

<ROUTINE V-RAPE ()
	 <TELL %<TRAD "Che idea (ehm!) strana." "What a (ahem!) strange idea."> CR>>

<ROUTINE PRE-READ ()
	 <COND (<NOT ,LIT>
		<TELL %<TRAD "È impossibile leggere al buio." "It is impossible to read in the dark."> CR>)
	       (<AND ,PRSI <NOT <FSET? ,PRSI ,TRANSBIT>>>
		%<TRAD '<TELL "Come si fa a guardare attraverso " A ,PRSI "?" CR> '<TELL "How does one look through a " D ,PRSI "?" CR>>)>>

<ROUTINE V-READ ()
	 <COND (<NOT <FSET? ,PRSO ,READBIT>>
		%<TRAD '<TELL "Come si fa a leggere " A ,PRSO "?" CR> '<TELL "How does one read a " D ,PRSO "?" CR>>)
	       (T
		<TELL <GETP ,PRSO ,P?TEXT> CR>)>>

<ROUTINE V-READ-PAGE ()
	 <PERFORM ,V?READ ,PRSO>
	 <RTRUE>>

<ROUTINE V-REPENT ()
	 <TELL %<TRAD "Potrebbe essere ormai troppo tardi!" "It could very well be too late!"> CR>>

<ROUTINE V-REPLY ()
	 %<TRAD '<TELL "È poco probabile che " THE ,PRSO " " <SP ,PRSO "sia" "siano"> " interessat" FIN ,PRSO "." CR> '<TELL "It is hardly likely that the " D ,PRSO " is interested." CR>>
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <RTRUE>>

<ROUTINE V-RING ()
	 <TELL %<TRAD "E come, di preciso, pensi di suonarlo?" "How, exactly, can you ring that?"> CR>>

<ROUTINE V-RUB () <HACK-HACK %<TRAD "Toccare " "Fiddling with the ">>>

<ROUTINE V-SAY ("AUX" V)
	 %<COND (<==? ,ZORK-NUMBER 2>
		 '<COND (<OR ,SPELL-USED ,WAND-ON>
		         <PERFORM ,V?INCANT>
		         <RTRUE>)>)
		(<==? ,ZORK-NUMBER 3>
		 '<COND (<AND <FSET? ,FRONT-DOOR ,TOUCHBIT>
		              <EQUAL? <GET ,P-LEXV ,P-CONT> ,W?FROTZ>
		              <EQUAL? <GET ,P-LEXV <+ ,P-CONT 2>> ,W?OZMOO>>
		         <SETG P-CONT <>>
		         <COND (<EQUAL? ,HERE ,MSTAIRS>
		                <CRLF>
		                <GOTO ,FRONT-DOOR>)
		               (T
		                <TELL %<TRAD "Non succede niente." "Nothing happens."> CR>)>
		                <RTRUE>)>)
		(T
		 '<COND (<NOT ,P-CONT>
			 <TELL %<TRAD "Dire cosa?" "Say what?"> CR>
			 <RTRUE>)>)>
	 <SETG QUOTE-FLAG <>>
	 <COND (<SET V <FIND-IN ,HERE ,ACTORBIT>>
		%<TRAD '<TELL "Devi rivolgerti direttamente " AL .V "." CR> '<TELL "You must address the " D .V " directly." CR>>
		<SETG P-CONT <>>)
	       (<NOT <EQUAL? <GET ,P-LEXV ,P-CONT> ,W?HELLO>>
	        <SETG P-CONT <>>
		<TELL
%<TRAD "Parlare da soli è segno di un imminente crollo mentale." "Talking to yourself is a sign of impending mental collapse."> CR>)>
	 <RTRUE>>

<ROUTINE V-SEARCH ()
	 <TELL %<TRAD "Non trovi niente di strano." "You find nothing unusual."> CR>>

<ROUTINE V-SEND ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		%<TRAD '<TELL "Perché mai dovresti mandare a chiamare " THE ,PRSO "?" CR> '<TELL "Why would you send for the " D ,PRSO "?" CR>>)
	       (T
		<TELL %<TRAD "Non ha alcun senso." "That doesn't make sends."> CR>)>>

<ROUTINE PRE-SGIVE ()
	 <PERFORM ,V?GIVE ,PRSI ,PRSO>
	 <RTRUE>>

<ROUTINE V-SGIVE ()
	 <TELL "Foo!" CR>>

<ROUTINE V-SHAKE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL %<TRAD "Non sembra avere alcun effetto." "This seems to have no effect."> CR>)
	       (<NOT <FSET? ,PRSO ,TAKEBIT>>
		%<TRAD '<TELL "Non puoi prenderl" FIN ,PRSO ", quindi non puoi scuoterl" FIN ,PRSO "!" CR> '<TELL "You can't take it; thus, you can't shake it!" CR>>)
	       (<FSET? ,PRSO ,CONTBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <COND (<FIRST? ,PRSO>
			      <SHAKE-LOOP>
			      %<TRAD '<TELL "Il contenuto " DEL ,PRSO " si rovescia "> '<TELL "The contents of the " D, PRSO " spill ">>
	                      <COND (%<COND (<==? ,ZORK-NUMBER 3>
					     '<FSET? ,HERE ,NONLANDBIT>)
					    (ELSE
					     '<NOT <FSET? ,HERE ,RLANDBIT>>)>
		                     <TELL %<TRAD "fuori e scompare" "out and disappears">>)
	                            (T
		                     <TELL %<TRAD "a terra" "to the ground">>)>
	                      <TELL "." CR>)
			     (T
			      %<TRAD '<TELL "Scoss" FIN ,PRSO "." CR> '<TELL "Shaken." CR>>)>)
		      (T
		       <COND (<FIRST? ,PRSO>
			      %<TRAD '<TELL "Sembra che ci sia qualcosa dentro " THE ,PRSO "." CR> '<TELL
"It sounds like there is something inside the " D ,PRSO "." CR>>)
			     (T
			      %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "sembra" "sembrano"> " vuot" FIN ,PRSO "." CR> '<TELL "The " D, PRSO " sounds empty." CR>>)>)>)
	       (T
		%<TRAD '<TELL "Scoss" FIN ,PRSO "." CR> '<TELL "Shaken." CR>>)>>

<ROUTINE SHAKE-LOOP ("AUX" X)
	 <REPEAT ()
		 <COND (<SET X <FIRST? ,PRSO>>
			<FSET .X ,TOUCHBIT>
			<MOVE .X
			      %<COND (<==? ,ZORK-NUMBER 1>
				      '<COND (<EQUAL? ,HERE ,UP-A-TREE>
				              ,PATH)
				             (<NOT <FSET? ,HERE ,RLANDBIT>>
				              ,PSEUDO-OBJECT)
				             (T
				              ,HERE)>)
				     (<==? ,ZORK-NUMBER 2>
				      '<COND (<EQUAL? .X ,WATER>
				              ,PSEUDO-OBJECT)
				             (<NOT <FSET? ,HERE ,RLANDBIT>>
				              ,PSEUDO-OBJECT)
				             (T
				              ,HERE)>)
				     (T
				      '<COND (<EQUAL? ,HERE ,ON-LAKE>
					      ,IN-LAKE)
					     (T
					      ,HERE)>)>>)
		       (T
			<RETURN>)>>>

<ROUTINE V-SKIP ()
	 <TELL <PICK-ONE ,WHEEEEE> CR>>

<GLOBAL WHEEEEE
	<LTABLE 0 %<TRAD "Bravo. Ora puoi passare in seconda elementare." "Very good. Now you can go to the second grade.">
	       %<TRAD "Ti stai divertendo?" "Are you enjoying yourself?">
	       %<TRAD "Uiiiiiiiiiii!!!!!" "Wheeeeeeeeee!!!!!">
	       %<TRAD "Ti aspetti un applauso?" "Do you expect me to applaud?">>>

<ROUTINE V-SMELL ()
	 %<TRAD '<TELL <SP ,PRSO "Ha" "Hanno"> " l'odore " DEL ,PRSO "." CR> '<TELL "It smells like a " D ,PRSO "." CR>>>

<ROUTINE V-SPIN ()
	 <TELL %<TRAD "Non puoi far girare una cosa del genere!" "You can't spin that!"> CR>>

<ROUTINE V-SPRAY ()
	 <V-SQUEEZE>>

<ROUTINE V-SQUEEZE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		%<TRAD '<TELL CTHE ,PRSO " non " <SP ,PRSO "capisce" "capiscono"> " cosa vuoi fare."> '<TELL "The " D ,PRSO " does not understand this.">>)
	       (T
		<TELL %<TRAD "Perfettamente inutile." "How singularly useless.">>)>
	 <CRLF>>

<ROUTINE V-SSPRAY ()
	 <PERFORM ,V?SPRAY ,PRSI ,PRSO>>

<ROUTINE V-STAB ("AUX" W)
	 <COND (<SET W <FIND-WEAPON ,WINNER>>
		<PERFORM ,V?ATTACK ,PRSO .W>
		<RTRUE>)
	       (T
		%<TRAD '<TELL "Immagino tu voglia pugnalare " THE ,PRSO " col mignolo?" CR> '<TELL
"No doubt you propose to stab the " D ,PRSO " with your pinky?" CR>>)>>

<ROUTINE V-STAND ()
	 <COND (<FSET? <LOC ,WINNER> ,VEHBIT>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (T
		<TELL %<TRAD "Sei già in piedi, mi pare." "You are already standing, I think."> CR>)>>

<ROUTINE V-STAY ()
	 <TELL %<TRAD "Senza di me ti perderai!" "You will be lost without me!"> CR>>

<ROUTINE V-STRIKE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		%<TRAD '<TELL "Il corpo a corpo non è il tuo forte: meglio attaccare " THE ,PRSO " con un'arma." CR> '<TELL
"Since you aren't versed in hand-to-hand combat, you'd better attack the "
D ,PRSO " with a weapon." CR>>)
	       (T
		<PERFORM ,V?LAMP-ON ,PRSO>
		<RTRUE>)>>

<ROUTINE V-SWIM ()
	 <COND %<COND (<OR <==? ,ZORK-NUMBER 1>
			   <==? ,ZORK-NUMBER 2>>
		       '(<GLOBAL-IN? ,GLOBAL-WATER ,HERE>
		         <TELL %<TRAD "Di solito non è permesso nuotare " "Swimming isn't usually allowed in the ">>
		         <COND (<NOT <EQUAL? ,PRSO ,WATER ,GLOBAL-WATER>>
	                        %<TRAD '<TELL NEL ,PRSO "."> '<TELL D ,PRSO ".">>)
		               (T
		                <TELL %<TRAD "nel sotterraneo." "dungeon.">>)>
		         <CRLF>))
		      (T
		       '(<EQUAL? ,HERE ,ON-LAKE ,IN-LAKE>
		         <TELL %<TRAD "Cosa credi di fare?" "What do you think you're doing?"> CR>))>
	       %<COND (<==? ,ZORK-NUMBER 3>
		       '(<EQUAL? ,HERE ,FLATHEAD-OCEAN>
		         <TELL
%<TRAD "Fra scogli e onde non dureresti un minuto!" "Between the rocks and waves, you wouldn't last a minute!"> CR>))
		      (T
		       '(<NULL-F>
			 <RFALSE>))>
	       (T
		<TELL %<TRAD "Va' a buttarti in un lago!" "Go jump in a lake!"> CR>)>>

<ROUTINE V-SWING ()
	 <COND (<NOT ,PRSI>
		<TELL %<TRAD "Swish!" "Whoosh!"> CR>)
	       (T
		<PERFORM ,V?ATTACK ,PRSI ,PRSO>)>>

<ROUTINE PRE-TAKE ()
	 <COND (<IN? ,PRSO ,WINNER>
		<COND (<FSET? ,PRSO ,WEARBIT>
		       <TELL %<TRAD "Ce l'hai già addosso." "You are already wearing it."> CR>)
		      (T
		       <TELL %<TRAD "Ce l'hai già!" "You already have that!"> CR>)>)
	       (<AND <FSET? <LOC ,PRSO> ,CONTBIT>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		<TELL
%<TRAD "Non puoi raggiungere qualcosa che è dentro un contenitore chiuso." "You can't reach something that's inside a closed container."> CR>
		<RTRUE>)
	       (,PRSI
		<COND (<EQUAL? ,PRSI ,GROUND>
		       <SETG PRSI <>>
		       <RFALSE>)>
		%<COND (<==? ,ZORK-NUMBER 2>
			'<COND (<EQUAL? ,PRSO ,DOOR-KEEPER>
				<SETG PRSI <>>
				<RFALSE>)>)
		       (ELSE
			'<NULL-F>)>
		<COND (<NOT <EQUAL? ,PRSI <LOC ,PRSO>>>
		       %<TRAD '<TELL CTHE ,PRSO " non " IS ,PRSO " " NEL ,PRSI "." CR> '<TELL "The " D ,PRSO " isn't in the " D ,PRSI "." CR>>)
		      (T
		       <SETG PRSI <>>
		       <RFALSE>)>)
	       (<EQUAL? ,PRSO <LOC ,WINNER>>
		<TELL %<TRAD "Ci sei dentro!" "You're inside of it!"> CR>)>>

<ROUTINE V-TAKE ()
	 <COND (<EQUAL? <ITAKE> T>
		<COND (<FSET? ,PRSO ,WEARBIT>
		       %<TRAD '<TELL "Ora indossi " THE ,PRSO "." CR> '<TELL "You are now wearing the " D ,PRSO "." CR>>)
		      (T
		       %<TRAD '<TELL "Pres" FIN ,PRSO "." CR> '<TELL "Taken." CR>>)>)>>

<ROUTINE V-TELL ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<COND (,P-CONT
		       <SETG WINNER ,PRSO>
		       <SETG HERE <LOC ,WINNER>>)
		      (T
		       %<TRAD '<TELL CTHE ,PRSO " si " <SP ,PRSO "ferma" "fermano"> " un momento, forse pensando che dovresti rileggere il manuale." CR> '<TELL "The " D ,PRSO
" pauses for a moment, perhaps thinking that you should reread
the manual." CR>>)>)
	       (T
		%<TRAD '<TELL "Non puoi parlare con " THE ,PRSO "!" CR> '<TELL "You can't talk to the " D ,PRSO "!" CR>>
		<SETG QUOTE-FLAG <>>
		<SETG P-CONT <>>
		<RFATAL>)>>

<ROUTINE V-THROUGH ("OPTIONAL" (OBJ <>) "AUX" M)
	#DECL ((OBJ) <OR OBJECT FALSE> (M) <PRIMTYPE VECTOR>)
	<COND (<AND <FSET? ,PRSO ,DOORBIT>
		    <SET M <OTHER-SIDE ,PRSO>>>
	       <DO-WALK .M>
	       <RTRUE>)
	      (<AND <NOT .OBJ> <FSET? ,PRSO ,VEHBIT>>
	       <PERFORM ,V?BOARD ,PRSO>
	       <RTRUE>)
	      (<OR .OBJ <NOT <FSET? ,PRSO ,TAKEBIT>>>
	       %<COND (<==? ,ZORK-NUMBER 2>
		       '<COND (<AND ,SCOL-ROOM
				   <OR .OBJ <EQUAL? ,PRSO ,CURTAIN>>>
			      <SCOL-GO .OBJ>
			      <RTRUE>)
			     (<AND <EQUAL? ,HERE ,DEPOSITORY>
				   <EQUAL? ,PRSO ,SNWL>
				   ,SCOL-ROOM>
			      <SCOL-GO .OBJ>
			      <RTRUE>)
			     (<AND <EQUAL? ,HERE ,SCOL-ACTIVE>
				   <EQUAL? ,PRSO 
					   <GET <SET M <GET-WALL ,HERE>> 1>>>
			      <SETG SCOL-ROOM <GET .M 2>>
			      <SETG PRSO <GETP ,PRSO ,P?SIZE>>
			      <COND (.OBJ <SCOL-OBJ .OBJ 0 ,DEPOSITORY>)
				    (T
				     <SCOL-THROUGH 0 ,DEPOSITORY>)>
			      <RTRUE>)
			     (<EQUAL? ,PRSO ,CURTAIN>
			      <TELL
%<TRAD "Puoi attraversare la tenda solo in parte." "You can't go more than part way through the curtain."> CR>
			      <RTRUE>)>)
		      (ELSE '<NULL-F>)>
	       %<TRAD '<TELL "Tentando l'impresa, sbatti la testa contro " THE ,PRSO "." CR> '<TELL
"You hit your head against the " D ,PRSO " as you attempt this feat." CR>>)
	      (<IN? ,PRSO ,WINNER>
	       <TELL %<TRAD "Servirebbe un bel contorsionismo!" "That would involve quite a contortion!"> CR>)
	      (T
	       <TELL <PICK-ONE ,YUKS> CR>)>>

<ROUTINE V-THROW ()
	 <COND (<IDROP>
		<COND (<EQUAL? ,PRSI ,ME>
		       %<TRAD '<TELL "Un lancio formidabile! " CTHE ,PRSO> '<TELL
"A terrific throw! The " D ,PRSO>>
		       <SETG WINNER ,PLAYER>
		       %<TRAD '<JIGS-UP " ti colpisce in piena testa. Di solito non farebbe gran danno, ma per un'incredibile sfortuna, cercando di schivare il colpo cadi all'indietro e ti rompi l'osso del collo: nel Grande Impero Sotterraneo la giustizia è rapida e misericordiosa."> '<JIGS-UP " hits you squarely in the head. Normally,
this wouldn't do much damage, but by incredible mischance, you fall over
backwards trying to duck, and break your neck, justice being swift and
merciful in the Great Underground Empire.">>)
		      (<AND ,PRSI <FSET? ,PRSI ,ACTORBIT>>
		       %<TRAD '<TELL CTHE ,PRSI " si " <SP ,PRSI "abbassa" "abbassano"> " e " THE ,PRSO " " <SP ,PRSO "vola" "volano"> " oltre, schiantandosi a terra." CR> '<TELL
"The " D ,PRSI " ducks as the " D ,PRSO " flies by and crashes to the ground."
CR>>)
		      (T %<TRAD '<TELL "Lanciat" FIN ,PRSO "." CR> '<TELL "Thrown." CR>>)>)
	       (ELSE <TELL %<TRAD "Eh?" "Huh?"> CR>)>>

<ROUTINE V-THROW-OFF ()
	 <TELL %<TRAD "Da lì non puoi buttare giù niente!" "You can't throw anything off of that!"> CR>>

<ROUTINE V-TIE ()
	 <COND (<EQUAL? ,PRSI ,WINNER>
		<TELL %<TRAD "Non puoi legare niente a te stesso." "You can't tie anything to yourself."> CR>)
	       (T
		%<TRAD '<TELL "Non puoi legare " THE ,PRSO " a una cosa del genere." CR> '<TELL "You can't tie the " D ,PRSO " to that." CR>>)>>

<ROUTINE V-TIE-UP ()
	 <TELL %<TRAD "Con quello non ci riusciresti mai!" "You could certainly never tie it with that!"> CR>>

<ROUTINE V-TREASURE ()
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,HERE ,NORTH-TEMPLE>
		         <GOTO ,TREASURE-ROOM>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? ,HERE ,TREASURE-ROOM>
		         <GOTO ,NORTH-TEMPLE>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (T
		<TELL %<TRAD "Non succede niente." "Nothing happens."> CR>)>>

<ROUTINE PRE-TURN ()
	 %<COND (<==? ,ZORK-NUMBER 3>
		 '<COND (<AND <EQUAL? ,PRSI <> ,ROOMS>
			      <EQUAL? ,PRSO ,DIAL ,TM-DIAL ,T-BAR>>
			 %<TRAD '<TELL "Dovresti girare " THE ,PRSO " su qualcosa." CR> '<TELL
"You should turn the " D ,PRSO " to something." CR>>
			 <RTRUE>)>)
		(ELSE T)>
	 <COND (%<COND (<==? ,ZORK-NUMBER 1>
			'<AND <EQUAL? ,PRSI <> ,ROOMS>
			      <NOT <EQUAL? ,PRSO ,BOOK>>>)
		       (ELSE
			'<EQUAL? ,PRSI <> ,ROOMS>)>
		<TELL %<TRAD "A mani nude non sembra possibile." "Your bare hands don't appear to be enough."> CR>)
	       (<NOT <FSET? ,PRSO ,TURNBIT>>
		<TELL %<TRAD "Non puoi girare una cosa del genere!" "You can't turn that!"> CR>)>>

<ROUTINE V-TURN ()
	 <TELL %<TRAD "Non ha alcun effetto." "This has no effect."> CR>>

<ROUTINE V-UNLOCK ()
	 <V-LOCK>>

<ROUTINE V-UNTIE ()
	 <TELL %<TRAD "Non si può legare, quindi non si può nemmeno slegare!" "This cannot be tied, so it cannot be untied!"> CR>>

<ROUTINE V-WAIT ("OPTIONAL" (NUM 3))
	 <TELL %<TRAD "Il tempo passa..." "Time passes..."> CR>
	 <REPEAT ()
		 <COND (<L? <SET NUM <- .NUM 1>> 0> <RETURN>)
		       (<CLOCKER> <RETURN>)>>
	 <SETG CLOCK-WAIT T>>

<ROUTINE V-WALK ("AUX" PT PTS STR OBJ RM)
	 <COND (<NOT ,P-WALK-DIR>
		<PERFORM ,V?WALK-TO ,PRSO>
		<RTRUE>)
	       (<SET PT <GETPT ,HERE ,PRSO>>
		<COND (<EQUAL? <SET PTS <PTSIZE .PT>> ,UEXIT>
		       <GOTO <GET/B .PT ,REXIT>>)
		      (<EQUAL? .PTS ,NEXIT>
		       <TELL <GET .PT ,NEXITSTR> CR>
		       <RFATAL>)
		      (<EQUAL? .PTS ,FEXIT>
		       <COND (<SET RM <APPLY <GET .PT ,FEXITFCN>>>
			      <GOTO .RM>)
			     %<COND (<==? ,ZORK-NUMBER 3>
				     '(<AND <EQUAL? ,HERE ,CP> ,CP-MOVED>
		                       <RTRUE>))
				    (T
				     '(<NULL-F> <RFALSE>))>
			     (T
			      <RFATAL>)>)
		      (<EQUAL? .PTS ,CEXIT>
		       <COND (<VALUE <GETB .PT ,CEXITFLAG>>
			      <GOTO <GET/B .PT ,REXIT>>)
			     (<SET STR <GET .PT ,CEXITSTR>>
			      <TELL .STR CR>
			      <RFATAL>)
			     (T
			      <TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>
			      <RFATAL>)>)
		      (<EQUAL? .PTS ,DEXIT>
		       <COND (<FSET? <SET OBJ <GET/B .PT ,DEXITOBJ>> ,OPENBIT>
			      <GOTO <GET/B .PT ,REXIT>>)
			     (<SET STR <GET .PT ,DEXITSTR>>
			      <TELL .STR CR>
			      <RFATAL>)
			     (T
			      %<TRAD '<TELL CTHE .OBJ " " IS .OBJ " chius" FIN .OBJ "." CR> '<TELL "The " D .OBJ " is closed." CR>>
			      <THIS-IS-IT .OBJ>
			      <RFATAL>)>)>)
	       (<AND <NOT ,LIT>
		     <PROB 80>
		     <EQUAL? ,WINNER ,ADVENTURER>
		     <NOT <FSET? ,HERE ,NONLANDBIT>>>
		<COND (,SPRAYED?
		       <TELL
%<TRAD "Si sentono strani rumori nel buio, e da quella parte non c'è uscita." "There are odd noises in the darkness, and there is no exit in that
direction."> CR>
		       <RFATAL>)
		      %<COND (<==? ,ZORK-NUMBER 3>
			      '(<EQUAL? ,HERE ,DARK-1 ,DARK-2>
		                <JIGS-UP
%<TRAD "Oh, no! Sei entrato dritto in una tana di grue affamati, ed è ora di cena!" "Oh, no! You have walked into a den of hungry grues and it's dinner time!">>))
			     (T
			      '(<NULL-F>
				<RFALSE>))>
		      (T
		       <JIGS-UP
%<TRAD "Oh, no! Sei finito dritto fra le fauci bavose di un grue in agguato!" "Oh, no! You have walked into the slavering fangs of a lurking grue!">>)>)
	       (T
		<TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>
		<RFATAL>)>>

<ROUTINE V-WALK-AROUND ()
	 <TELL %<TRAD "Per muoverti usa i punti cardinali." "Use compass directions for movement."> CR>>

<ROUTINE V-WALK-TO ()
	 <COND (<AND ,PRSO
		     <OR <IN? ,PRSO ,HERE>
			 <GLOBAL-IN? ,PRSO ,HERE>>>
		<TELL %<TRAD "È qui!" "It's here!"> CR>)
	       (T
		<TELL %<TRAD "Dovresti indicare una direzione!" "You should supply a direction!"> CR>)>>

<ROUTINE V-WAVE ()
	 <HACK-HACK %<TRAD "Agitare " "Waving the ">>>

<ROUTINE V-WEAR ()
	 <COND (<NOT <FSET? ,PRSO ,WEARBIT>>
		%<TRAD '<TELL "Non puoi indossare " THE ,PRSO "." CR> '<TELL "You can't wear the " D ,PRSO "." CR>>)
	       (T
		<PERFORM ,V?TAKE ,PRSO>
		<RTRUE>)>>

<ROUTINE V-WIN ()
	 <TELL %<TRAD "Naturalmente!" "Naturally!"> CR>>

<ROUTINE V-WIND ()
	 %<TRAD '<TELL "Non puoi caricare " A ,PRSO "." CR> '<TELL "You cannot wind up a " D ,PRSO "." CR>>>

<ROUTINE V-WISH ()
	 %<COND (<==? ,ZORK-NUMBER 2>
		 '<PERFORM ,V?MAKE ,WISH>)
		(T
		 '<TELL %<TRAD "Con un po' di fortuna, il tuo desiderio si avvererà." "With luck, your wish will come true."> CR>)>>

<ROUTINE V-YELL () <TELL "Aaaarrrrgggghhhh!" CR>>

<ROUTINE V-ZORK () <TELL %<TRAD "Al tuo servizio!" "At your service!"> CR>>

^L

"Verb-Associated Routines"

"Descriptions"

<GLOBAL LIT <>>

<GLOBAL SPRAYED? <>>

<ROUTINE V-FIRST-LOOK ()
	 <COND (<DESCRIBE-ROOM>
		<COND (<NOT ,SUPER-BRIEF>
		       <DESCRIBE-OBJECTS>)>)>>

<ROUTINE DESCRIBE-ROOM ("OPTIONAL" (LOOK? <>) "AUX" V? STR AV)
	 <SET V? <OR .LOOK? ,VERBOSE>>
	 <COND (<NOT ,LIT>
		<TELL %<TRAD "È buio pesto." "It is pitch black.">>
		<COND (<NOT ,SPRAYED?>
		       <TELL %<TRAD " Rischi di essere divorato da un grue." " You are likely to be eaten by a grue.">>)>
		<CRLF>
		%<COND (<==? ,ZORK-NUMBER 3>
			'<COND (<EQUAL? ,HERE ,DARK-2>
		                <TELL
%<TRAD "Il terreno continua a salire, allontanandosi dal lago. A est riesci appena a scorgere una luce fioca." "The ground continues to slope upwards away from the lake. You can barely
detect a dim light from the east."> CR>)>)
		       (T
			'<NULL-F>)>
		<RFALSE>)>
	 <COND (<NOT <FSET? ,HERE ,TOUCHBIT>>
		<FSET ,HERE ,TOUCHBIT>
		<SET V? T>)>
	 %<COND (<==? ,ZORK-NUMBER 1>
		 '<COND (<FSET? ,HERE ,MAZEBIT>
		         <FCLEAR ,HERE ,TOUCHBIT>)>)
		(T
		 '<NULL-F>)>
	 <COND (<IN? ,HERE ,ROOMS>
		;"Was <TELL D ,HERE CR>"
		;"In v5 il nome del luogo è in grassetto."
		%<ITA <HLIGHT 2>>
		<TELL D ,HERE>
		<COND (<FSET? <SET AV <LOC ,WINNER>> ,VEHBIT>
		       %<TRAD '<TELL ", " NEL .AV> '<TELL ", in the " D .AV>>)>
		%<ITA <HLIGHT 0>>
		<CRLF>)>
	 <COND (%<COND (<==? ,ZORK-NUMBER 2>
			'<OR .LOOK? <NOT ,SUPER-BRIEF> <EQUAL? ,HERE ,ZORK3>>)
		       (ELSE
			'<OR .LOOK? <NOT ,SUPER-BRIEF>>)>
		<SET AV <LOC ,WINNER>>
		;<COND (<FSET? .AV ,VEHBIT>
		       <TELL "(You are in the " D .AV ".)" CR>)>
		<COND (<AND .V? <APPLY <GETP ,HERE ,P?ACTION> ,M-LOOK>>
		       <RTRUE>)
		      (<AND .V? <SET STR <GETP ,HERE ,P?LDESC>>>
		       <TELL .STR CR>)
		      (T
		       <APPLY <GETP ,HERE ,P?ACTION> ,M-FLASH>)>
		<COND (<AND <NOT <EQUAL? ,HERE .AV>> <FSET? .AV ,VEHBIT>>
		       <APPLY <GETP .AV ,P?ACTION> ,M-LOOK>)>)>
	 T>

<ROUTINE DESCRIBE-OBJECTS ("OPTIONAL" (V? <>))
	 <COND (,LIT
		<COND (<FIRST? ,HERE>
		       <PRINT-CONT ,HERE <SET V? <OR .V? ,VERBOSE>> -1>)>)
	       (T
		<TELL %<TRAD "Solo i pipistrelli vedono al buio. E tu non sei un pipistrello." "Only bats can see in the dark. And you're not one."> CR>)>>

"DESCRIBE-OBJECT -- takes object and flag.  if flag is true will print a
long description (fdesc or ldesc), otherwise will print short."

<GLOBAL DESC-OBJECT <>>

<ROUTINE DESCRIBE-OBJECT (OBJ V? LEVEL "AUX" (STR <>) AV)
	 <SETG DESC-OBJECT .OBJ>
	 <COND (<AND <0? .LEVEL>
		     <APPLY <GETP .OBJ ,P?DESCFCN> ,M-OBJDESC>>
		<RTRUE>)
	       (<AND <0? .LEVEL>
		     <OR <AND <NOT <FSET? .OBJ ,TOUCHBIT>>
			      <SET STR <GETP .OBJ ,P?FDESC>>>
			 <SET STR <GETP .OBJ ,P?LDESC>>>>
		<TELL .STR>)
	       (<0? .LEVEL>
		%<TRAD '<PROG () <TELL <SP .OBJ "C'è " "Ci sono "> A .OBJ> <NOME-ORIGINALE .OBJ> <TELL " qui">> '<TELL %<TRAD "Qui c'è " "There is a "> D .OBJ " here">>
		<COND (<FSET? .OBJ ,ONBIT>
		       %<TRAD '<TELL " (acces" FIN .OBJ ")"> '<TELL " (providing light)">>)>
		<TELL ".">)
	       (T
		<TELL <GET ,INDENTS .LEVEL>>
		%<TRAD '<PROG () <TELL CA .OBJ> <NOME-ORIGINALE .OBJ>> '<TELL "A " D .OBJ>>
		<COND (<FSET? .OBJ ,ONBIT>
		       %<TRAD '<TELL " (acces" FIN .OBJ ")"> '<TELL " (providing light)">>)
		      (<AND <FSET? .OBJ ,WEARBIT>
			    <IN? .OBJ ,WINNER>>
		       %<TRAD '<TELL " (indossat" FIN .OBJ ")"> '<TELL " (being worn)">>)>)>
	 %<COND (<==? ,ZORK-NUMBER 2>
		 '<COND (<AND <EQUAL? .OBJ ,SPELL-VICTIM>
		              <EQUAL? ,SPELL-USED ,W?FLOAT>>
		         %<TRAD '<TELL " (sospes" FIN .OBJ " a mezz'aria)"> '<TELL " (floating in midair)">>)>)
		(T
		 '<NULL-F>)>
	 <COND (<AND <0? .LEVEL>
		     <SET AV <LOC ,WINNER>>
		     <FSET? .AV ,VEHBIT>>
		%<TRAD '<TELL " (fuori " DAL .AV ")"> '<TELL " (outside the " D .AV ")">>)>
	 <CRLF>
	 <COND (<AND <SEE-INSIDE? .OBJ> <FIRST? .OBJ>>
		<PRINT-CONT .OBJ .V? .LEVEL>)>>

<ROUTINE PRINT-CONTENTS (OBJ "AUX" F N (1ST? T) (IT? <>) (TWO? <>))
	 <COND (<SET F <FIRST? .OBJ>>
		<REPEAT ()
			<SET N <NEXT? .F>>
			%<TRAD '<COND (.1ST? <SET 1ST? <>>)
			      (<NOT .N> <TELL " e ">)
			      (ELSE <TELL ", ">)> '<COND (.1ST? <SET 1ST? <>>)
			      (ELSE
			       <TELL ", ">
			       <COND (<NOT .N> <TELL "and ">)>)>>
			%<TRAD '<TELL A .F> '<TELL "a " D .F>>
			<COND (<AND <NOT .IT?> <NOT .TWO?>>
			       <SET IT? .F>)
			      (ELSE
			       <SET TWO? T>
			       <SET IT? <>>)>
			<SET F .N>
			<COND (<NOT .F>
			       <COND (<AND .IT? <NOT .TWO?>>
				      <THIS-IS-IT .IT?>)>
			       <RTRUE>)>>)>>

<ROUTINE PRINT-CONT (OBJ "OPTIONAL" (V? <>) (LEVEL 0)
		     "AUX" Y 1ST? SHIT AV STR (PV? <>) (INV? <>))
	 <COND (<NOT <SET Y <FIRST? .OBJ>>> <RTRUE>)>
	 <COND (<AND <SET AV <LOC ,WINNER>> <FSET? .AV ,VEHBIT>>
		T)
	       (ELSE <SET AV <>>)>
	 <SET 1ST? T>
	 <SET SHIT T>
	 <COND (<EQUAL? ,WINNER .OBJ <LOC .OBJ>>
		<SET INV? T>)
	       (ELSE
		<REPEAT ()
			<COND %<COND (<==? ,ZORK-NUMBER 2>
				      '(<NOT .Y>
					<COND (<AND <0? .LEVEL>
						    <==? ,SPELL? ,S-FANTASIZE>
						    <PROB 20>>
					       <TELL %<TRAD "Qui c'è " "There is a ">
						     <PICK-ONE ,FANTASIES>
						     %<TRAD "." " here."> CR>
					       <SET 1ST? <>>)>
					<RETURN>))
				     (ELSE
				      '(<NOT .Y>
					<RETURN>))>
			      (<EQUAL? .Y .AV> <SET PV? T>)
			      (<EQUAL? .Y ,WINNER>)
			      (<AND <NOT <FSET? .Y ,INVISIBLE>>
				    <NOT <FSET? .Y ,TOUCHBIT>>
				    <SET STR <GETP .Y ,P?FDESC>>>
			       <COND (<NOT <FSET? .Y ,NDESCBIT>>
				      <TELL .STR CR>
				      <SET SHIT <>>
				      ;<SET 1ST? <>>)>
			       <COND (<AND <SEE-INSIDE? .Y>
					   <NOT <GETP <LOC .Y> ,P?DESCFCN>>
					   <FIRST? .Y>>
				      <COND (<PRINT-CONT .Y .V? 0>
					     <SET 1ST? <>>)>)>)>
			<SET Y <NEXT? .Y>>>)>
	 <SET Y <FIRST? .OBJ>>
	 <REPEAT ()
		 <COND (<NOT .Y>
			<COND (<AND .PV? .AV <FIRST? .AV>>
			       <SET LEVEL <+ .LEVEL 1>> ;"not in Zork III"
			       <PRINT-CONT .AV .V? .LEVEL>)>
			<RETURN>)
		       (<EQUAL? .Y .AV ,ADVENTURER>)
		       (<AND <NOT <FSET? .Y ,INVISIBLE>>
			     <OR .INV?
				 <FSET? .Y ,TOUCHBIT>
				 <NOT <GETP .Y ,P?FDESC>>>>
			<COND (<NOT <FSET? .Y ,NDESCBIT>>
			       <COND (.1ST?
				      <COND (<FIRSTER .OBJ .LEVEL>
					     <COND (<L? .LEVEL 0>
						    <SET LEVEL 0>)>)>
				      <SET LEVEL <+ 1 .LEVEL>>
				      <SET 1ST? <>>)>
			       <COND (<L? .LEVEL 0> <SET LEVEL 0>)>
			       <DESCRIBE-OBJECT .Y .V? .LEVEL>)
			      (<AND <FIRST? .Y> <SEE-INSIDE? .Y>>
			       <SET LEVEL <+ .LEVEL 1>> ;"not in Zork III"
			       <PRINT-CONT .Y .V? .LEVEL>
			       <SET LEVEL <- .LEVEL 1>> ;"not in Zork III")>)>
		 <SET Y <NEXT? .Y>>>
	 <COND (<AND .1ST? .SHIT> <RFALSE>) (T <RTRUE>)>>

<ROUTINE FIRSTER (OBJ LEVEL)
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(<EQUAL? .OBJ ,TROPHY-CASE>
		         <TELL
%<TRAD "La tua collezione di tesori comprende:" "Your collection of treasures consists of:"> CR>))
		      (T
		       '(<NULL-F> <RTRUE>))>
	       (<EQUAL? .OBJ ,WINNER>
		<TELL %<TRAD "Porti con te:" "You are carrying:"> CR>)
	       (<NOT <IN? .OBJ ,ROOMS>>
		<COND (<G? .LEVEL 0>
		       <TELL <GET ,INDENTS .LEVEL>>)>
		<COND (<FSET? .OBJ ,SURFACEBIT>
		       %<TRAD '<TELL "Sopra " THE .OBJ " c'è:" CR> '<TELL "Sitting on the " D .OBJ " is: " CR>>)
		      (<FSET? .OBJ ,ACTORBIT>
		       %<TRAD '<TELL CTHE .OBJ " " <SP .OBJ "ha" "hanno"> " con sé:" CR> '<TELL "The " D .OBJ " is holding: " CR>>)
		      (T
		       %<TRAD '<TELL CTHE .OBJ " " <SP .OBJ "contiene" "contengono"> ":" CR> '<TELL "The " D .OBJ " contains:" CR>>)>)>>

<ROUTINE SEE-INSIDE? (OBJ)
	 <AND <NOT <FSET? .OBJ ,INVISIBLE>>
	      <OR <FSET? .OBJ ,TRANSBIT> <FSET? .OBJ ,OPENBIT>>>>

"Scoring"

<GLOBAL MOVES 0>

<GLOBAL SCORE 0>

<GLOBAL BASE-SCORE 0>

<GLOBAL WON-FLAG <>>

<ROUTINE SCORE-UPD (NUM)
	 <SETG BASE-SCORE <+ ,BASE-SCORE .NUM>>
	 <SETG SCORE <+ ,SCORE .NUM>>
	 %<COND (<==? ,ZORK-NUMBER 1>
		 '<COND (<AND <EQUAL? ,SCORE 350>
		              <NOT ,WON-FLAG>>
		         <SETG WON-FLAG T>
		         <FCLEAR ,MAP ,INVISIBLE>
		         <FCLEAR ,WEST-OF-HOUSE ,TOUCHBIT>
		         %<TRAD '<TELL "Una voce quasi impercettibile ti sussurra all'orecchio: \"Cerca fra i tuoi tesori l'ultimo segreto.\"" CR> '<TELL
"An almost inaudible voice whispers in your ear, \"Look to your treasures
for the final secret.\"" CR>>)>)
		(T
		 '<NULL-F>)>
	 T>

<ROUTINE SCORE-OBJ (OBJ "AUX" TEMP)
	 <COND (<G? <SET TEMP <GETP .OBJ ,P?VALUE>> 0>
		<SCORE-UPD .TEMP>
		<PUTP .OBJ ,P?VALUE 0>)>>

<ROUTINE YES? ()
	 <PRINTI ">">
	 %<TRAD '<READ-INPUT ,P-INBUF ,P-LEXV> '<READ ,P-INBUF ,P-LEXV>>
	 <COND (<EQUAL? <GET ,P-LEXV 1> ,W?YES ,W?Y %<ITA ,W?SI ,W?S>>
		<RTRUE>)
	       (T
		<RFALSE>)>>

"Death"

<GLOBAL DEAD <>>

<GLOBAL DEATHS 0>

<GLOBAL LUCKY 1>

;"JIGS-UP is in ACTIONS.ZIL"

;"RANDOMIZE-OBJECTS is in ACTIONS.ZIL"

;"KILL-INTERRUPTS is in ACTIONS.ZIL"

"Object Manipulation"

<GLOBAL FUMBLE-NUMBER 7>

<GLOBAL FUMBLE-PROB 8>

<ROUTINE ITAKE ("OPTIONAL" (VB T) "AUX" CNT OBJ)
	 #DECL ((VB) <OR ATOM FALSE> (CNT) FIX (OBJ) OBJECT)
	 <COND %<COND (<==? ,ZORK-NUMBER 1>
		       '(,DEAD
		         <COND (.VB
				<TELL
%<TRAD "La tua mano passa attraverso l'oggetto." "Your hand passes through its object."> CR>)>
		         <RFALSE>))
		      (T
		       '(<NULL-F>
			 <RFALSE>))>
	       (<NOT <FSET? ,PRSO ,TAKEBIT>>
		<COND (.VB
		       <TELL <PICK-ONE ,YUKS> CR>)>
		<RFALSE>)
	       %<COND (<==? ,ZORK-NUMBER 2>
		       '(<AND <EQUAL? ,PRSO ,SPELL-VICTIM>
		              <EQUAL? ,SPELL-USED ,W?FLOAT ,W?FREEZE>>
		         <COND (<EQUAL? ,SPELL-USED ,W?FLOAT>
		                <TELL
%<TRAD "Non ci arrivi: fluttua sopra la tua testa." "You can't reach that. It's floating above your head."> CR>)
		               (T
		                <TELL %<TRAD "Sembra inchiodato al suo posto." "It seems rooted to the spot."> CR>)>
		         <RFALSE>))
		      (T
		       '(<NULL-F>
			 <RFALSE>))>
	       (<AND <FSET? <LOC ,PRSO> ,CONTBIT>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		;"Kludge for parser calling itake"
		<RFALSE>)
	       (<AND <NOT <IN? <LOC ,PRSO> ,WINNER>>
		     <G? <+ <WEIGHT ,PRSO> <WEIGHT ,WINNER>> ,LOAD-ALLOWED>>
		<COND (.VB
		       <TELL %<TRAD "Hai un carico troppo pesante" "Your load is too heavy">>
		       <COND (<L? ,LOAD-ALLOWED ,LOAD-MAX>
			      <TELL%<TRAD ", soprattutto nelle tue condizioni." ", especially in light of your condition.">>)
			     (T
			      <TELL ".">)>
		       <CRLF>)>
		<RFATAL>)
	       (<AND <VERB? TAKE>
		     <G? <SET CNT <CCOUNT ,WINNER>> ,FUMBLE-NUMBER>
		     <PROB <* .CNT ,FUMBLE-PROB>>>
		<TELL
%<TRAD "Hai già troppe cose in mano!" "You're holding too many things already!"> CR>
		<RFALSE>)
	       (T
		<MOVE ,PRSO ,WINNER>
		<FCLEAR ,PRSO ,NDESCBIT>
		<FSET ,PRSO ,TOUCHBIT>
		%<COND (<==? ,ZORK-NUMBER 2>
			'<COND (<EQUAL? ,SPELL? ,S-FILCH>
		                <COND (<RIPOFF ,PRSO ,WIZARD-CASE>
			               %<TRAD '<TELL "Appena tocchi " THE ,PRSO ", " <SP ,PRSO "scompare" "scompaiono"> "!" CR> '<TELL
"When you touch the " D ,PRSO " it immediately disappears!" CR>>
			               <RFALSE>)>)>)
		       (T
			'<NULL-F>)>
		%<COND (<OR <==? ,ZORK-NUMBER 1>
			    <==? ,ZORK-NUMBER 2>>
			'<SCORE-OBJ ,PRSO>)
		       (T
			'<NULL-F>)>
		<RTRUE>)>>

<ROUTINE IDROP ()
	 <COND (<AND <NOT <IN? ,PRSO ,WINNER>>
		     <NOT <IN? <LOC ,PRSO> ,WINNER>>>
		%<TRAD '<TELL "Non hai " THE ,PRSO "." CR> '<TELL "You're not carrying the " D ,PRSO "." CR>>
		<RFALSE>)
	       (<AND <NOT <IN? ,PRSO ,WINNER>>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		%<TRAD '<TELL CTHE ,PRSO " " IS ,PRSO " chius" FIN ,PRSO "." CR> '<TELL "The " D ,PRSO " is closed." CR>>
		<RFALSE>)
	       (T
		<MOVE ,PRSO <LOC ,WINNER>>
		<RTRUE>)>>

<ROUTINE CCOUNT (OBJ "AUX" (CNT 0) X)
	 <COND (<SET X <FIRST? .OBJ>>
		<REPEAT ()
			<COND (<NOT <FSET? .X ,WEARBIT>>
			       <SET CNT <+ .CNT 1>>)>
			<COND (<NOT <SET X <NEXT? .X>>>
			       <RETURN>)>>)>
	 .CNT>

<ROUTINE WEIGHT (OBJ "AUX" CONT (WT 0))
	 <COND (<SET CONT <FIRST? .OBJ>>
		<REPEAT ()
			<COND (<AND <EQUAL? .OBJ ,PLAYER>
				    <FSET? .CONT ,WEARBIT>>
			       <SET WT <+ .WT 1>>)
			      (T
			       <SET WT <+ .WT <WEIGHT .CONT>>>)>
			<COND (<NOT <SET CONT <NEXT? .CONT>>> <RETURN>)>>)>
	 <+ .WT <GETP .OBJ ,P?SIZE>>>

"Miscellaneous"

<CONSTANT REXIT 0>

;"Lanterna: in v5 stanze e porte nelle uscite sono word (vedi GET/B)."
<VERSION?
 (ZIP
  <CONSTANT UEXIT 1>
  <CONSTANT NEXIT 2>
  <CONSTANT FEXIT 3>
  <CONSTANT CEXIT 4>
  <CONSTANT DEXIT 5>

  <CONSTANT NEXITSTR 0>
  <CONSTANT FEXITFCN 0>
  <CONSTANT CEXITFLAG 1>
  <CONSTANT CEXITSTR 1>
  <CONSTANT DEXITOBJ 1>
  <CONSTANT DEXITSTR 1>)
 (T
  <CONSTANT UEXIT 2>
  <CONSTANT NEXIT 3>
  <CONSTANT FEXIT 4>
  <CONSTANT CEXIT 5>
  <CONSTANT DEXIT 6>

  <CONSTANT NEXITSTR 0>
  <CONSTANT FEXITFCN 0>
  <CONSTANT CEXITFLAG 4>
  <CONSTANT CEXITSTR 1>
  <CONSTANT DEXITOBJ 1>
  <CONSTANT DEXITSTR 2>)>

<GLOBAL INDENTS
	<TABLE (PURE)
	       ""
	       "  "
	       "    "
	       "      "
	       "        "
	       "          ">>

<ROUTINE HACK-HACK (STR)
	 <COND (<AND <IN? ,PRSO ,GLOBAL-OBJECTS>
		     <VERB? WAVE RAISE LOWER>>
		%<TRAD '<TELL CTHE ,PRSO " qui non " <SP ,PRSO "c'è" "ci sono"> "!" CR> '<TELL "The " D ,PRSO " isn't here!" CR>>)
	       (T
		%<TRAD '<TELL .STR THE ,PRSO <PICK-ONE ,HO-HUM> CR> '<TELL .STR D ,PRSO <PICK-ONE ,HO-HUM> CR>>)>>

<GLOBAL HO-HUM
	<LTABLE
	 0
	 %<TRAD " non sembra servire." " doesn't seem to work.">
	 %<TRAD " non è di grande aiuto." " isn't notably helpful.">
	 %<TRAD " non ha alcun effetto." " has no effect.">>>

<ROUTINE NO-GO-TELL (AV WLOC)
	 <COND (.AV
		%<TRAD '<TELL "Non puoi andarci a bordo di " A .WLOC "."> '<TELL "You can't go there in a " D .WLOC ".">>)
	       (T
		<TELL %<TRAD "Non puoi andarci senza un mezzo." "You can't go there without a vehicle.">>)>
	 <CRLF>>

<ROUTINE GOTO (RM "OPTIONAL" (V? T)
	       "AUX" (LB <FSET? .RM ,RLANDBIT>) (WLOC <LOC ,WINNER>)
	             (AV <>) OLIT OHERE)
	 <SET OLIT ,LIT>
	 <SET OHERE ,HERE>
	 <COND (<FSET? .WLOC ,VEHBIT>
		<SET AV <GETP .WLOC ,P?VTYPE>>)>
	 <COND (<AND <NOT .LB>
		     <NOT .AV>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<AND <NOT .LB>
		     <NOT <FSET? .RM .AV>>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<AND <FSET? ,HERE ,RLANDBIT>
		     .LB
		     .AV
		     <NOT <EQUAL? .AV ,RLANDBIT>>
		     <NOT <FSET? .RM .AV>>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<FSET? .RM ,RMUNGBIT>
		<TELL <GETP .RM ,P?LDESC> CR>
		<RFALSE>)
	       (T
		<COND (<AND .LB
			    <NOT <FSET? ,HERE ,RLANDBIT>>
			    <NOT ,DEAD>
			    <FSET? .WLOC ,VEHBIT>>
		       %<COND (<==? ,ZORK-NUMBER 1>
			       '%<TRAD '<TELL CTHE .WLOC " si " <SP .WLOC "arena" "arenano"> " sulla riva." CR CR> '<TELL
"The " D .WLOC " comes to a rest on the shore." CR CR>>)
			      (<==? ,ZORK-NUMBER 2>
			       '<COND (<EQUAL? .WLOC ,BALLOON>
				       %<TRAD '<TELL CTHE .WLOC " atterra." CR> '<TELL
"The balloon lands." CR>>)
				      (<FSET? .WLOC ,VEHBIT>
				       %<TRAD '<TELL CTHE .WLOC " si ferma." CR CR> '<TELL
"The " D .WLOC " comes to a stop." CR CR>>)>)
			      (<==? ,ZORK-NUMBER 3>
			       '<COND (<FSET? .WLOC ,VEHBIT>
				       %<TRAD '<TELL CTHE .WLOC " si ferma." CR CR> '<TELL
"The " D .WLOC " comes to a stop." CR CR>>)>)>)>
		<COND (.AV
		       <MOVE .WLOC .RM>)
		      (T
		       <MOVE ,WINNER .RM>)>
		<SETG HERE .RM>
		<SETG LIT <LIT? ,HERE>>
		<COND (<AND <NOT .OLIT>
			    <NOT ,LIT>
			    <PROB 80>>
		       <COND (,SPRAYED?
			      <TELL
%<TRAD "Tutto intorno a te, nel buio, si sentono sinistri gorgoglii!" "There are sinister gurgling noises in the darkness all around you!"> CR>)
			     %<COND (<==? ,ZORK-NUMBER 3>
				     '(<EQUAL? ,HERE ,DARK-1 ,DARK-2>
		                       <JIGS-UP
%<TRAD "Oh, no! Decine di grue in agguato ti assalgono e ti divorano! Questa doveva essere un'autentica tana di grue!" "Oh, no! Dozen of lurking grues attack and devour you! You must have
stumbled into an authentic grue lair!">>))
				    (T
				     '(<NULL-F>
				       <RFALSE>))>
			     (T
			      %<TRAD '<TELL "Oh, no! Un grue in agguato è strisciato "> '<TELL
"Oh, no! A lurking grue slithered into the ">>
			      <COND (<FSET? <LOC ,WINNER> ,VEHBIT>
				     %<TRAD '<TELL NEL <LOC ,WINNER>> '<TELL D <LOC ,WINNER>>>)
				    (T <TELL %<TRAD "nella stanza" "room">>)>
			      <JIGS-UP %<TRAD " e ti ha divorato!" " and devoured you!">>
			      <RTRUE>)>)>
		<COND (<AND <NOT ,LIT>
			    <EQUAL? ,WINNER ,ADVENTURER>>
		       <TELL %<TRAD "Ti ritrovi in un luogo buio." "You have moved into a dark place."> CR>
		       <SETG P-CONT <>>)>
		<APPLY <GETP ,HERE ,P?ACTION> ,M-ENTER>
		<SCORE-OBJ .RM>
		<COND (<NOT <EQUAL? ,HERE .RM>> <RTRUE>)
		      (<AND <NOT <EQUAL? ,ADVENTURER ,WINNER>>
			    <IN? ,ADVENTURER .OHERE>>
		       %<TRAD '<TELL CTHE ,WINNER " " <SP ,WINNER "esce" "escono"> " dalla stanza." CR> '<TELL "The " D ,WINNER " leaves the room." CR>>)
		      %<COND (<==? ,ZORK-NUMBER 1>
			      '(<AND <EQUAL? ,HERE .OHERE>
				      ;"no double description"
				     <EQUAL? ,HERE ,ENTRANCE-TO-HADES>>
				<RTRUE>))
			     (ELSE
			      '(<NULL-F> <RTRUE>))>
		      (<AND .V?
			    <EQUAL? ,WINNER ,ADVENTURER>>
		       <V-FIRST-LOOK>)>
		<RTRUE>)>>

<ROUTINE LKP (ITM TBL "AUX" (CNT 0) (LEN <GET .TBL 0>))
	 <REPEAT ()
		 <COND (<G? <SET CNT <+ .CNT 1>> .LEN>
			<RFALSE>)
		       (<EQUAL? <GET .TBL .CNT> .ITM>
			<COND (<EQUAL? .CNT .LEN> <RFALSE>)
			      (T
			       <RETURN <GET .TBL <+ .CNT 1>>>)>)>>>

<ROUTINE DO-WALK (DIR)
	 <SETG P-WALK-DIR .DIR>
	 <PERFORM ,V?WALK .DIR>>

<ROUTINE GLOBAL-IN? (OBJ1 OBJ2 "AUX" TX)
	 <COND (<SET TX <GETPT .OBJ2 ,P?GLOBAL>>
		<OBJLIST-MEMQ .OBJ1 .TX>)>> 

<ROUTINE FIND-IN (WHERE WHAT "AUX" W)
	 <SET W <FIRST? .WHERE>>
	 <COND (<NOT .W>
		<RFALSE>)>
	 <REPEAT ()
		 <COND (<AND <FSET? .W .WHAT>
			     <NOT <EQUAL? .W ,ADVENTURER>>>
			<RETURN .W>)
		       (<NOT <SET W <NEXT? .W>>>
			<RETURN <>>)>>>

<ROUTINE HELD? (CAN)
	 <REPEAT ()
		 <SET CAN <LOC .CAN>>
		 <COND (<NOT .CAN> <RFALSE>)
		       (<EQUAL? .CAN ,WINNER> <RTRUE>)>>>

<ROUTINE OTHER-SIDE (DOBJ "AUX" (P 0) TX) ;"finds room beyond given door"
	 <REPEAT ()
		 <COND (<L? <SET P <NEXTP ,HERE .P>> ,LOW-DIRECTION>
			<RETURN <>>)
		       (ELSE
			<SET TX <GETPT ,HERE .P>>
			<COND (<AND <EQUAL? <PTSIZE .TX> ,DEXIT>
				    <EQUAL? <GET/B .TX ,DEXITOBJ> .DOBJ>>
			       <RETURN .P>)>)>>>

<ROUTINE MUNG-ROOM (RM STR)
	 %<COND (<==? ,ZORK-NUMBER 2>
		 '<COND (<EQUAL? .RM ,INSIDE-BARROW>
			 <RFALSE>)>)
		(ELSE T)>
	 <FSET .RM ,RMUNGBIT>
	 <PUTP .RM ,P?LDESC .STR>>

<ROUTINE THIS-IS-IT (OBJ)
	 <SETG P-IT-OBJECT .OBJ>>

<COND (<N==? ,ZORK-NUMBER 3>
       <GLOBAL SWIMYUKS
	       <LTABLE 0 %<TRAD "Non puoi nuotare nel sotterraneo." "You can't swim in the dungeon.">>>)>

<GLOBAL HELLOS
	<LTABLE 0 %<TRAD "Ciao." "Hello.">
	       %<TRAD "Buongiorno." "Good day.">
	       %<TRAD "Bel tempo, ultimamente, eh?" "Nice weather we've been having lately.">
	       %<TRAD "Arrivederci." "Goodbye.">>>

<GLOBAL YUKS
	<LTABLE
	 0
	 %<TRAD "Un tentativo coraggioso." "A valiant attempt.">
	 %<TRAD "Non dirai sul serio." "You can't be serious.">
	 ;"Not bloody likely."
	 %<TRAD "Un'idea interessante..." "An interesting idea...">
	 %<TRAD "Che idea geniale!" "What a concept!">>>

<GLOBAL DUMMY
	<LTABLE 0 
		%<TRAD "Guardati intorno." "Look around.">
	        %<TRAD "Ormai è troppo tardi." "Too late for that.">
	        %<TRAD "Fatti controllare la vista." "Have your eyes checked.">>>