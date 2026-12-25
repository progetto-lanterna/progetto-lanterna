"ACTIONS2 for
		      Zork II: The Wizard of Frobozz
	(c) Copyright 1981, 1983 Infocom, Inc.  All Rights Reserved."

<ROUTINE SWORD-FCN ()
	 <COND (<AND <VERB? TAKE>
		     <EQUAL? ,WINNER ,ADVENTURER>>
		<ENABLE <QUEUE I-SWORD -1>>
		<RFALSE>)>>

"SWORD demon"

<GLOBAL SWORD-GLOW 0>

<ROUTINE I-SWORD ("AUX" (DEM <INT I-SWORD>) (NG 0) G P TX L)
	 <SET G ,SWORD-GLOW>
	 <COND (<IN? ,SWORD ,ADVENTURER>
		<COND (<INFESTED? ,HERE> <SET NG 2>)
		      (T
		       <SET P 0>
		       <REPEAT ()
			       <COND (<0? <SET P <NEXTP ,HERE .P>>>
				      <RETURN>)
				     (<NOT <L? .P ,LOW-DIRECTION>>
				      <SET TX <GETPT ,HERE .P>>
				      <SET L <PTSIZE .TX>>
				      <COND (<EQUAL? .L ,UEXIT ,CEXIT ,DEXIT>
					     <COND (<INFESTED? <GET/B .TX ,REXIT>>
						    <SET NG 1>
						    <RETURN>)>)>)>>)>
		<COND (<EQUAL? .NG .G> <RFALSE>)
		      (<EQUAL? .NG 2>
		       <TELL %<TRAD "La tua spada ha cominciato a brillare intensamente." "Your sword has begun to glow very brightly."> CR>)
		      (<1? .NG>
		       <TELL %<TRAD "La tua spada emana un debole bagliore azzurro." "Your sword is glowing with a faint blue glow.">
			     CR>)
		      (<0? .NG>
		       <TELL %<TRAD "La tua spada non brilla più." "Your sword is no longer glowing."> CR>)>
		<SETG SWORD-GLOW .NG>
		<RTRUE>)
	       (T
		<PUT .DEM ,C-ENABLED? 0>
		<RFALSE>)>>

<ROUTINE INFESTED? (R "AUX" (F <FIRST? .R>))
	 <REPEAT ()
		 <COND (<NOT .F> <RFALSE>)
		       (<AND <FSET? .F ,ACTORBIT>
			     <NOT <FSET? .F ,INVISIBLE>>
			     <NOT <EQUAL? .F ,ROBOT>>>
			<RETURN .F>)
		       (<NOT <SET F <NEXT? .F>>> <RFALSE>)>>>

<ROUTINE CAROUSEL-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in una grande stanza circolare, con un soffitto altissimo che si perde nell'oscurità. Dalla stanza partono otto passaggi identici." "You are in a large circular room whose high ceiling is lost in gloom. Eight
identical passages leave the room."> CR>
		<COND (<NOT ,CAROUSEL-FLIP-FLAG>
		       <TELL
%<TRAD "Da tutt'intorno arriva un forte ronzio, e qui dentro ti senti un po' disorientato." "A loud whirring sound comes from all around, and you feel
sort of disoriented in here."> CR>)>
		<RTRUE>)
	       (<AND <NOT ,CAROUSEL-FLIP-FLAG>
		     <EQUAL? .RARG ,M-BEG>
		     <VERB? WALK>>
		<COND (<EQUAL? ,PRSO ,P?UP ,P?DOWN>
		       <RFALSE>)>
		<COND (<EQUAL? ,PRSO ,P?OUT>
		       <TELL
%<TRAD "Ti gira la testa: scegli una direzione a caso." "Feeling dizzy, you pick a direction at random."> CR CR>
		       <SETG PRSO ,P?EAST>)
		      (T
		       <TELL
%<TRAD "Non sai più quale direzione sia quale. Questa stanza fa proprio perdere l'orientamento." "You're not sure which direction is which. This
room is very disorienting."> CR CR>)>
		<COND (<OR <EQUAL? ,PRSO ,P?WEST> <PROB 80>>
		       <SETG PRSO <GET ,EIGHT-DIRECTIONS <- <RANDOM 7> 1>>>)>
		<V-WALK>
		<RTRUE>)>>

<ROUTINE VIOLIN-FCN ()
	 <COND (<AND <VERB? PLAY>
		     <EQUAL? ,PRSO ,VIOLIN>>
	        <TELL
%<TRAD "Dal violino esce un suono incredibilmente sgradevole." "An amazingly offensive noise issues from the violin."> CR>)>>

<GLOBAL EIGHT-DIRECTIONS
	<TABLE P?NORTH P?EAST P?SOUTH P?NE P?SE P?SW P?NW>>

<GLOBAL MUNGED-ROOM <>>

<ROUTINE OPEN-CLOSE (OBJ STROPN STRCLS)
	 #DECL ((OBJ) OBJECT (STROPN STRCLS) STRING)
	 <COND (<VERB? OPEN>
		<COND (<FSET? .OBJ ,OPENBIT>
		       <TELL <RANDOM-ELEMENT ,DUMMY>>)
		      (T
		       <TELL .STROPN>
		       <FSET .OBJ ,OPENBIT>)>
		<CRLF>)
	       (<VERB? CLOSE>
		<COND (<FSET? .OBJ ,OPENBIT>
		       <TELL .STRCLS>
		       <FCLEAR .OBJ ,OPENBIT>
		       T)
		      (T <TELL <RANDOM-ELEMENT ,DUMMY> CR>)>
		<CRLF>)>>

;"SUBTITLE THE VOLCANO"

<GLOBAL BTIE-FLAG <>>
<GLOBAL BINF-FLAG <>>
<GLOBAL BLAB-FLAG <>>
<GLOBAL SAFE-FLAG <>>

<ROUTINE BALLOON-FCN ("OPTIONAL" (RARG <>) "AUX" M R RC)
	 #DECL ((RARG) <OR FIX FALSE> (M) <OR FALSE TABLE> (R) OBJECT)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<COND (,BINF-FLAG
		       <TELL %<TRAD "Il sacco di stoffa è gonfio e " "The cloth bag is inflated and ">>
		       <COND (<FSET? ,RECEPTACLE ,OPENBIT>
			      %<TRAD '<TELL "nel recipiente brucia " A ,BINF-FLAG "."> '<TELL
"there is a " D ,BINF-FLAG " burning in the receptacle.">>)
			     (T
			      <TELL
%<TRAD "dal recipiente chiuso esce un po' di fumo." "some smoke is leaking out of the closed receptacle.">>)>)
		      (T
		       <TELL %<TRAD "Il sacco di stoffa pende da un lato della cesta. Proprio al centro della cesta c'è un recipiente di metallo, che è " "The cloth bag is draped over the side
of the basket. Directly in the middle of the basket is a metal receptacle
which is ">>
		       <COND (<FSET? ,RECEPTACLE ,OPENBIT>
			      <TELL %<TRAD "aperto" "open">>
			      <SET RC <FIRST? ,RECEPTACLE>>
			      <COND (.RC
				     %<TRAD '<TELL ". Dentro c'è " A .RC <COND (<EQUAL? ,BINF-FLAG .RC> " che brucia") (T "")>> '<TELL ". A "
					   D .RC
					   " is "
					   <COND (<EQUAL? ,BINF-FLAG .RC>
						  "burning")
						 (T
						  "nestled")>
					   " inside">>)>)
			     (T <TELL %<TRAD "chiuso" "closed">>)>
		       <TELL ".">)>
		<COND (,BTIE-FLAG
		       <TELL
%<TRAD " La mongolfiera è legata a un gancio con il cavo intrecciato." " The balloon is tied to a hook by the braided wire."> CR>)
		      (T
		       <TELL
%<TRAD " Un cavo intrecciato penzola da un lato della cesta." " A braided wire is dangling over the side of the basket."> CR>)>
		<RTRUE>)
	       (<EQUAL? .RARG ,M-OBJDESC>
		<TELL
%<TRAD "Qui c'è una grande cesta di vimini, pesantissima. Un enorme sacco di stoffa " "There is a large and extremely heavy wicker basket here. An
enormous cloth bag ">>
		<COND (,BINF-FLAG
		       <TELL
%<TRAD "legato alla cesta è gonfio. Al centro della cesta è fissato un recipiente di metallo. " "attached to the basket is inflated. A metal receptacle is fastened to
the center of the basket. ">>
		       <COND (<FSET? ,RECEPTACLE ,OPENBIT>
			      %<TRAD '<TELL "Dentro brucia " A ,BINF-FLAG> '<TELL "In it is a burning " D ,BINF-FLAG>>)
			     (T
			      <TELL
%<TRAD "Dai bordi del coperchio chiuso esce un po' di fumo" "Some smoke leaks out around its closed lid">>)>)
		      (T
		       <TELL
%<TRAD "pende da un lato ed è legato saldamente alla cesta. Al centro della cesta è fissato un recipiente di metallo" "is draped over the side and is firmly attached to the basket. A metal
receptacle is fastened to the center of the basket">>)>
		<COND (,BTIE-FLAG
		       <TELL
%<TRAD ". Un pezzo di cavo legato a un gancio tiene ferma la mongolfiera." ". A piece of wire tied to a hook holds the balloon in place."> CR>)
		      (T
		       <TELL
%<TRAD ". Dalla cesta penzola un pezzo di cavo intrecciato." ". Dangling from the basket is a piece of braided wire."> CR>)>)
	       (<EQUAL? .RARG ,M-BEG>
		<COND (<VERB? WALK>
		       <COND (<SET M <GETPT ,HERE ,PRSO>>
			      <COND (,BTIE-FLAG
				     <TELL %<TRAD "Sei legato alla sporgenza." "You are tied to the ledge."> CR>
				     <RTRUE>)
				    (T
				     <AND <EQUAL? <PTSIZE .M> ,UEXIT>
					  <NOT <FSET? <SET R <GET/B .M ,REXIT>>
						      ,RMUNGBIT>>
					  <SETG BLOC .R>>
				     <ENABLE <QUEUE I-BALLOON 3>>
				     <RFALSE>)>)
			     (T
			      <TELL
%<TRAD "Così non puoi guidare la mongolfiera." "You can't control the balloon this way."> CR>
			      <RTRUE>)>)
		      (<AND <VERB? OPEN>
			    ,BINF-FLAG
			    <EQUAL? ,PRSO ,RECEPTACLE>
			    <FIRST? ,RECEPTACLE>>
		       %<TRAD '<TELL "Aprendolo scopri che dentro brucia " A ,BINF-FLAG "." CR> '<TELL "Opening it reveals a burning "
			     D ,BINF-FLAG "." CR>>
		       <FSET ,RECEPTACLE ,OPENBIT>
		       <RTRUE>)
		      (<AND <VERB? TAKE>
			    <EQUAL? ,BINF-FLAG ,PRSO>>
		       %<TRAD '<TELL "Non vuoi davvero tenere in mano " A ,PRSO " che brucia." CR> '<TELL "You don't really want to hold a burning "
			     D ,PRSO "." CR>>
		       <RTRUE>)
		      (<AND <VERB? PUT>
			    <EQUAL? ,PRSI ,RECEPTACLE>
			    <FIRST? ,RECEPTACLE>>
		       <TELL %<TRAD "Il recipiente è già occupato." "The receptacle is already occupied."> CR>
		       <RTRUE>)
		      (<AND <VERB? PUT>
			    <EQUAL? ,PRSI ,RECEPTACLE>>
		       <FSET ,PRSO ,NDESCBIT>
		       <RFALSE>)
		      (<VERB? INFLATE>
		       <TELL
%<TRAD "Per gonfiare una mongolfiera non bastano le parole." "It takes more than words to inflate a balloon."> CR>)>)>>

<ROUTINE I-BALLOON ()
	 <COND (<AND <FSET? ,RECEPTACLE ,OPENBIT> ,BINF-FLAG>
		<RISE-AND-SHINE>)
	       (<EQUAL? ,HERE ,LEDGE-1 ,LEDGE-2>
		<RISE-AND-SHINE>)
	       (T
		<DECLINE-AND-FALL>)>>

<ROUTINE BALLOON-BURN ()
 	%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "brucia" "bruciano"> " nel recipiente." CR> '<TELL "The " D ,PRSO " burns inside the receptacle." CR>>
	<ENABLE <QUEUE I-BURNUP <* <GETP ,PRSO ,P?SIZE> 20>>>
	<FSET ,PRSO ,FLAMEBIT>
	<FSET ,PRSO ,ONBIT>
	<FCLEAR ,PRSO ,TAKEBIT>
	<FCLEAR ,PRSO ,READBIT>
	<COND (,BINF-FLAG <RTRUE>)
	      (T
	       <TELL
		%<TRAD "Il sacco di stoffa si gonfia riempiendosi di aria calda." "The cloth bag inflates as it fills with hot air."> CR>
	       <COND (<NOT ,BLAB-FLAG>
		      <TELL
%<TRAD "Dal sacco cade nella cesta una piccola etichetta." "A small label drops from the bag into the basket."> CR>
		      <MOVE ,BALLOON-LABEL ,BALLOON>)>
	       <SETG BLAB-FLAG T>
	       <SETG BINF-FLAG ,PRSO>
	       <ENABLE <QUEUE I-BALLOON 3>>)>>

<ROUTINE PUT-BALLOON (THERE STR)
	#DECL ((THERE) OBJECT (STR) STRING)
	<COND (<EQUAL? ,HERE ,LEDGE-1 ,LEDGE-2 ,VOLCANO-BOTTOM>
	       <TELL %<TRAD "Guardi la mongolfiera che lentamente " "You watch as the balloon slowly "> .STR CR>)>
	<MOVE ,BALLOON .THERE>
	<SETG BLOC .THERE>>

<GLOBAL BALLOON-UPS
	<LTABLE VAIR-1 VAIR-2 VAIR-3 VAIR-4>>

<GLOBAL BALLOON-FLOATS
	<LTABLE LEDGE-1 VAIR-2 LEDGE-2 VAIR-4>>

<GLOBAL BALLOON-DOWNS
	<LTABLE VAIR-4 VAIR-3 VAIR-2 VAIR-1>>

<ROUTINE RISE-AND-SHINE ("AUX" (IN <IN? ,WINNER ,BALLOON>) R)
	#DECL ((IN) <OR ATOM FALSE> (R) <OR FALSE OBJECT>)
	<ENABLE <QUEUE I-BALLOON 3>>
	<COND (<EQUAL? ,BLOC ,VAIR-4>
	       <DISABLE <INT I-BURNUP>>
	       <DISABLE <INT I-BALLOON>>
	       <REMOVE ,BALLOON>
	       <COND (.IN
		      <JIGS-UP
%<TRAD "La mongolfiera esce maestosa dal vulcano, rivelando una vista mozzafiato: una valle fluviale coperta di boschi, circondata da montagne invalicabili. In una radura sorge una casa bianca. Finisci in mezzo a forti venti, che ti trascinano verso le vette innevate. Oh, no! Ti schianti contro le scogliere frastagliate dei Monti Testapiatta!" "The balloon floats majestically out of the volcano, revealing a
breathtaking view of a wooded river valley surrounded by impassable
mountains. In a clearing stands a white house. You drift into high winds,
which carry you towards the snow-capped peaks. Oh, no! You crash into the
jagged cliffs of the Flathead Mountains!">>)
		     (<EQUAL? ,HERE ,LEDGE-1 ,LEDGE-2 ,VOLCANO-BOTTOM>
		      <TELL
%<TRAD "Guardi la mongolfiera che supera l'orlo del cratere e si allontana trasportata dal vento." "You watch the balloon drift out over the rim and away on the wind."> CR>)>
	       <SETG BLOC ,VOLCANO-BOTTOM>)
	      (<SET R <LKP ,BLOC ,BALLOON-UPS>>
	       <COND (.IN
		      <TELL %<TRAD "La mongolfiera sale." "The balloon ascends."> CR CR>
		      <SETG BLOC .R>
		      <GOTO .R>)
		     (T
		      <PUT-BALLOON .R %<TRAD "sale." "ascends.">>)>)
	      (<SET R <LKP ,BLOC ,BALLOON-FLOATS>>
	       <COND (.IN
		      <TELL %<TRAD "La mongolfiera si stacca dalla sporgenza." "The balloon leaves the ledge."> CR CR>
		      <SETG BLOC .R>
		      <GOTO .R>)
		     (T
		      <ENABLE <QUEUE I-GNOME 10>>
		      <PUT-BALLOON .R
%<TRAD "si allontana fluttuando. Sembra che stia salendo, visto il carico leggero." "floats away. It seems to be ascending, due to its light load.">>
		      <FSET ,RECEPTACLE ,OPENBIT>)>)
	      (.IN
	       <SETG BLOC ,VAIR-1>
	       <TELL %<TRAD "La mongolfiera si alza lentamente da terra." "The balloon rises slowly from the ground."> CR CR>
	       <GOTO ,VAIR-1>)
	      (T
	       <PUT-BALLOON ,VAIR-1 %<TRAD "si alza in volo." "lifts off.">>)>>

<ROUTINE DECLINE-AND-FALL ("AUX" (IN <IN? ,WINNER ,BALLOON>) R)
    #DECL ((IN) <OR ATOM FALSE> (R) <OR FALSE OBJECT>)
    <ENABLE <QUEUE I-BALLOON 3>>
    <COND (<EQUAL? ,BLOC ,VAIR-1>
	   <COND (.IN
		  <SETG BLOC ,VOLCANO-BOTTOM>
		  <COND (,BINF-FLAG
			 <TELL %<TRAD "La mongolfiera è atterrata." "The balloon has landed."> CR CR>
			 <GOTO ,VOLCANO-BOTTOM>
			 ;<QUEUE I-BALLOON 0>)
			(T
			 <REMOVE ,BALLOON>
			 <MOVE ,DEAD-BALLOON ,BLOC>
			 <MOVE ,WINNER ,HERE>
			 <DISABLE <INT I-BALLOON>>
			 <TELL
			  %<TRAD "Sei atterrato, ma la mongolfiera non è sopravvissuta." "You have landed, but the balloon did not survive.">
			  CR CR>
			 <GOTO ,VOLCANO-BOTTOM>)>)
		 (T <PUT-BALLOON ,VOLCANO-BOTTOM %<TRAD "atterra." "lands.">>)>)
	   (<SET R <LKP ,BLOC ,BALLOON-DOWNS>>
	    <COND (.IN
		   <TELL %<TRAD "La mongolfiera scende." "The balloon descends."> CR CR>
		   <SETG BLOC .R>
		   <GOTO .R>)
		  (T <PUT-BALLOON .R %<TRAD "scende." "descends.">>)>)>>

<ROUTINE BCONTENTS ()
	 <COND (<VERB? TAKE>
		%<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "fa" "fanno"> " parte integrante della cesta e non si " <SP ,PRSO "può" "possono"> " togliere."> '<TELL
"The " D ,PRSO " is an integral part of the basket and cannot
be removed.">>
		<COND (<EQUAL? ,PRSO ,BRAIDED-WIRE>
		       <TELL %<TRAD " Il cavo, però, forse si può legare." " The wire might possibly be tied, though.">>)>
		<CRLF>)
	       (<AND <EQUAL? ,PRSO ,CLOTH-BAG>
		     <VERB? LOOK-INSIDE OPEN>>
		<COND (<VERB? OPEN>
		       <TELL
%<TRAD "Il sacco è enorme. L'idea di aprirlo qui è ridicola." "The bag is enormous. The concept of opening it here is ludicrous."> CR>)
		      (T
		       <TELL
%<TRAD "Dentro non sembra esserci niente." "It doesn't appear that there's anything inside."> CR>)>)
	       (<AND <VERB? EXAMINE> <EQUAL? ,PRSO ,RECEPTACLE>>
		<TELL %<TRAD "Il recipiente è " "The receptacle is ">>
		<COND (<FSET? ,PRSO ,OPENBIT> <TELL %<TRAD "aperto." "open."> CR>)
		      (T <TELL %<TRAD "chiuso." "closed."> CR>)>)
	       (<VERB? FIND EXAMINE>
	        %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "fa" "fanno"> " parte della cesta: puoi spostarl" FIN ,PRSO " dentro la cesta, ma non toglierl" FIN ,PRSO "." CR> '<TELL
"The " D ,PRSO " is part of the basket. It may be manipulated
within the basket but cannot be removed." CR>>)>>

<ROUTINE WIRE-FCN ()
        <COND (<VERB? TAKE FIND EXAMINE>
	       <BCONTENTS>)
	      (<VERB? TIE>
	       <COND (<AND <EQUAL? ,PRSO ,BRAIDED-WIRE>
			   <EQUAL? ,PRSI ,HOOK-1 ,HOOK-2>>
		      <SETG BTIE-FLAG ,PRSI>
		      <FSET ,PRSI ,NDESCBIT>
		      <DISABLE <INT I-BALLOON>>
		      <TELL %<TRAD "La mongolfiera è legata al gancio." "The balloon is fastened to the hook."> CR>)>)
	      (<AND <VERB? UNTIE>
	            <EQUAL? ,PRSO ,BRAIDED-WIRE>>
	       <COND (,BTIE-FLAG
		      <ENABLE <QUEUE I-BALLOON 3>>
	       	      <FCLEAR ,BTIE-FLAG ,NDESCBIT>
		      <SETG BTIE-FLAG <>>
	              <TELL %<TRAD "Il cavo si sfila dal gancio." "The wire falls off of the hook."> CR>)
		     (T <TELL %<TRAD "Il cavo non è legato a niente." "The wire is not tied to anything."> CR>)>)>>

<ROUTINE I-BURNUP ("AUX" (OBJ <FIRST? ,RECEPTACLE>))
    #DECL ((OBJ) OBJECT)
    <COND (<EQUAL? ,HERE ,BLOC>
	   %<TRAD '<TELL CTHE .OBJ " " <SP .OBJ "si è consumat" "si sono consumat"> FIN .OBJ " e il sacco di stoffa comincia a sgonfiarsi." CR> '<TELL
"The " D .OBJ " has now burned out, and the cloth bag starts to deflate." CR>>)>
    <REMOVE .OBJ>
    <SETG BINF-FLAG <>>
    T>

<ROUTINE SAFE-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei in una vecchia stanza polverosa e spoglia, con un'unica uscita sul lato nord." "You are in a dusty old room which is featureless, except
for an exit on the north side."> CR>
		<COND (<NOT ,SAFE-FLAG>
		       <TELL
%<TRAD "Nella parete di fondo è incassata una scatola arrugginita. Sembra un po' danneggiata: nella parte anteriore è stato scavato un buco oblungo." "Imbedded in the far wall is a rusty box. It appears to be somewhat
damaged, since an oblong hole has been chipped out of the front of it."> CR>)
		      (T
		       <TELL
%<TRAD "Sulla parete di fondo c'è una scatola arrugginita, con lo sportello divelto da un'esplosione." "On the far wall is a rusty box, whose door has been blown off."> CR>)>)>>

<ROUTINE SAFE-FCN ()
	<COND (<AND <VERB? TAKE> <EQUAL? ,PRSO ,SAFE>>
	       <TELL %<TRAD "La scatola è incassata nella parete." "The box is imbedded in the wall."> CR>)
	      (<VERB? OPEN>
	       <COND (,SAFE-FLAG <TELL %<TRAD "La scatola non ha lo sportello!" "The box has no door!"> CR>)
		     (T <TELL %<TRAD "La scatola è arrugginita e non si apre." "The box is rusted and will not open."> CR>)>)
	      (<VERB? CLOSE>
	       <COND (,SAFE-FLAG <TELL %<TRAD "La scatola non ha lo sportello!" "The box has no door!"> CR>)
		     (T <TELL %<TRAD "La scatola non è aperta!" "The box isn't open!"> CR>)>)>>

<ROUTINE BRICK-FCN ()
	 <COND (<VERB? BURN>
		<REMOVE ,BRICK>
		<JIGS-UP ,OTHER-PROPERTIES>)>>

<GLOBAL OTHER-PROPERTIES
%<TRAD "Bravo, ora l'hai fatta grossa. A quanto pare il mattone ha altre proprietà oltre al peso: per esempio quella di farti saltare in mille pezzi." "Now you've done it. It seems that the brick has other properties
than weight, namely the ability to blow you to smithereens.">>

<ROUTINE FUSE-FCN ()
	<COND (<OR <VERB? BURN>
		   <AND <VERB? LAMP-ON>
			<IN? ,MATCH ,WINNER>
			<FSET? ,MATCH ,ONBIT>>>
	       <TELL %<TRAD "Lo spago comincia a bruciare." "The string starts to burn."> CR>
	       <ENABLE <QUEUE I-FUSE 2>>)>>

<ROUTINE I-FUSE ("AUX" (BRICK-ROOM <LOC ,BRICK>) F)
	 <COND (<IN? ,FUSE ,BRICK>
		<REPEAT ()
			<COND (<NOT .BRICK-ROOM> <RFALSE>)
			      (<IN? .BRICK-ROOM ,ROOMS>
			       <RETURN>)
			      (T
			       <SET BRICK-ROOM <LOC .BRICK-ROOM>>)>>
		<MOVE ,EXPLOSION .BRICK-ROOM>
		<FCLEAR .BRICK-ROOM ,TOUCHBIT>
		<COND (<EQUAL? .BRICK-ROOM ,HERE>
		       <MUNG-ROOM .BRICK-ROOM
			  %<TRAD "Il passaggio è bloccato dai detriti di un'esplosione." "The way is blocked by debris from an explosion.">>
		       <JIGS-UP ,OTHER-PROPERTIES>)
		      (<EQUAL? .BRICK-ROOM ,SAFE-ROOM>
		       <ENABLE <QUEUE I-SAFE 5>>
		       <SETG MUNGED-ROOM ,SAFE-ROOM>
		       <TELL %<TRAD "Qui vicino c'è un'esplosione." "There is an explosion nearby."> CR>
		       <COND (<IN? ,BRICK ,SLOT>
			      <FSET ,SLOT ,INVISIBLE>
			      <FSET ,SAFE ,OPENBIT>
			      <FCLEAR ,SAFE-ROOM ,TOUCHBIT>
			      <SETG SAFE-FLAG T>)>)
		      (T
		       <TELL %<TRAD "Qui vicino c'è un'esplosione." "There is an explosion nearby."> CR>
		       <ENABLE <QUEUE I-SAFE 5>>
		       <SETG MUNGED-ROOM .BRICK-ROOM>
		       <COND (<SET F <FIRST? .BRICK-ROOM>>
			      <REPEAT ()
				      <COND (<FSET? .F ,TAKEBIT>
					     <FSET .F ,INVISIBLE>)>
				      <COND (<NOT <SET F <NEXT? .F>>>
					     <RETURN>)>>)>)>
		<REMOVE ,BRICK>)
	       (<EQUAL? <LOC ,FUSE> ,WINNER ,HERE>
		<TELL %<TRAD "Lo spago brucia rapidamente fino a sparire." "The string rapidly burns into nothingness."> CR>)>
	 <REMOVE ,FUSE>>

<ROUTINE I-SAFE ()
	<COND (<EQUAL? ,HERE ,MUNGED-ROOM>
	       <JIGS-UP
%<TRAD "La stanza trema e 5000 tonnellate di roccia ti cadono addosso, riducendoti a una frittella." "The room trembles and 5000 tons of rock fall on you, turning you
into a pancake.">>)
	      (<NOT ,DEAD>
	       <TELL
%<TRAD "Ti ricordi quell'esplosione di poco fa? Probabilmente per colpa sua, senti un rombo minaccioso, come se una stanza qui vicino fosse crollata." "You may recall that recent explosion. Probably as a result of it, you
hear an ominous rumbling, as if a nearby room had collapsed."> CR>
	       <COND (<EQUAL? ,MUNGED-ROOM ,SAFE-ROOM>
		      <ENABLE <QUEUE I-LEDGE 8>>)>)>
	<MUNG-ROOM ,MUNGED-ROOM
		   %<TRAD "Il passaggio è bloccato dai detriti di un'esplosione." "The way is blocked by debris from an explosion.">>>

<ROUTINE I-LEDGE ("AUX" (RM ,LEDGE-2))
    <COND (<EQUAL? ,HERE ,LEDGE-2>
	   <COND (<IN? ,WINNER ,BALLOON>
		  <COND (,BTIE-FLAG
			 <SETG BLOC ,VOLCANO-BOTTOM>
			 <REMOVE ,BALLOON>
			 <MOVE ,DEAD-BALLOON ,VOLCANO-BOTTOM>
			 <SETG BTIE-FLAG <>>
			 <SETG BINF-FLAG <>>
			 <DISABLE <INT I-BALLOON>>
			 <DISABLE <INT I-BURNUP>>
			 <JIGS-UP
%<TRAD "La sporgenza crolla, probabilmente per colpa dell'esplosione, e precipita fino al fondo, molto più in basso. Purtroppo eri ancora legato alla sporgenza." "The ledge collapses, probably as a result of the explosion, and plummets
to the ground far below. Sadly, you were still attached to the ledge.">>)
			(T
			 <TELL
%<TRAD "La sporgenza crolla, e non ti resta nessun posto dove atterrare." "The ledge collapses, leaving you with no place to land."> CR>)>)
		 (T
		  <JIGS-UP
%<TRAD "La forza dell'esplosione di poco fa ha fatto crollare la sporgenza." "The force of the recent explosion has caused the ledge to collapse.">>)>)
	  (<NOT ,DEAD>
	   <TELL %<TRAD "La sporgenza crolla. (C'è mancato poco!)" "The ledge collapses. (That was a narrow escape!)"> CR>)>
    <MUNG-ROOM .RM %<TRAD "La sporgenza è crollata e non ci si può più atterrare." "The ledge has collapsed and cannot be landed on.">>>

<ROUTINE LEDGE-FCN (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
	   <TELL
%<TRAD "Sei su un'ampia sporgenza in alto nel vulcano. L'orlo del cratere è una sessantina di metri più su, e sotto c'è un salto a strapiombo fino al fondo." "You are on a wide ledge high in the volcano. The rim of the volcano is
about 200 feet above and there is a precipitous drop to the bottom.">>
	   <COND (<FSET? ,SAFE-ROOM ,RMUNGBIT>
		  <TELL %<TRAD " La strada a sud è bloccata dalle macerie." " The way to the south is blocked by rubble."> CR>)
		 (T <TELL %<TRAD " A sud c'è una porticina." " There is a small door to the south."> CR>)>)>>

;<ROUTINE BLAST () ;"APPARENTLY UNUSED?"
    <COND (<EQUAL? ,HERE ,SAFE-ROOM>)
	  (T
	   <TELL "You must explain how to do that." CR>)>>

<ROUTINE I-GNOME ()
    <COND (<EQUAL? ,HERE ,LEDGE-1 ,LEDGE-2>
	   <TELL
%<TRAD "Uno gnomo del vulcano sembra uscire dritto dalla parete e " "A volcano gnome seems to walk straight out of the wall and ">>
	   <COND (<IN? ,WAND ,WINNER>
		  <TELL
%<TRAD "appena vede la bacchetta ci rientra subito." "noticing the wand, straight back in."> CR>)
		 (T
		  <TELL
%<TRAD "dice: «Ho un'agenda piena di impegni e poco tempo da perdere con gli intrusi, ma per un piccolo compenso ti mostrerò l'uscita.» Noti che lo gnomo continua a guardare nervosamente l'orologio." "says
\"I have a busy appointment schedule and little time to waste on
trespassers, but for a small fee I'll show you the way out.\" You
notice the gnome nervously glancing at his watch."> CR>
		  <MOVE ,GNOME ,HERE>)>)
	  (T
	   <ENABLE <QUEUE I-GNOME 1>>
	   <RFALSE>)>>

<GLOBAL GNOME-FLAG <>>

<ROUTINE GNOME-FCN ()
    <COND (<VERB? TELL>
	   <SETG P-CONT <>>
	   <SETG QUOTE-FLAG <>>
	   <COND (<NOT ,GNOME-FLAG>
		  <ENABLE <QUEUE I-NERVOUS 5>>)>
	   <SETG GNOME-FLAG T>
	   <TELL
%<TRAD "Lo gnomo sembra sempre più nervoso." "The gnome appears increasingly nervous."> CR>)
	  (<AND <VERB? GIVE THROW> <EQUAL? ,PRSI ,GNOME>>
	   <COND (<GETPT ,PRSO ,P?VALUE>
		  %<TRAD '<TELL "«Grazie mille per " THE ,PRSO ". Non credo di aver mai visto niente di così bello. Seguimi», dice, e all'estremità ovest della sporgenza compare una porta. Oltre la porta vedi uno stretto camino che scende ripido. Lo gnomo si muove in fretta e sparisce alla vista." CR> '<TELL
"\"Thank you very much for the " D ,PRSO ". I don't believe
I've ever seen one as beautiful. Follow me,\" he says, and a door
appears on the west end of the ledge. Through the door, you can see
a narrow chimney sloping steeply downward. The gnome moves quickly,
and disappears from sight." CR>>
		  <REMOVE ,PRSO>
		  <REMOVE ,GNOME>
		  <SETG GNOME-DOOR-FLAG T>)
		 (<BOMB? ,PRSO>
		  <MOVE ,BRICK ,HERE>
		  <REMOVE ,GNOME>
		  <DISABLE <INT I-GNOME>>
		  <DISABLE <INT I-NERVOUS>>
		  <TELL
%<TRAD "«Non era certo questo che avevo in mente», dice, e sparisce." "\"That certainly wasn't what I had in mind,\" he says, and disappears."> CR>)
		 (T
		  <REMOVE-CAREFULLY ,PRSO>
		  %<TRAD '<TELL "«Non era proprio quello che avevo in mente», dice, sbriciolando " THE ,PRSO " fra le mani dure come la roccia." CR> '<TELL
"\"That wasn't quite what I had in mind,\" he says, crunching the
" D ,PRSO " in his rock-hard hands." CR>>)>)
	  (T
	   <TELL
%<TRAD "Lo gnomo sembra sempre più nervoso." "The gnome appears increasingly nervous."> CR>
	   <COND (<NOT ,GNOME-FLAG>
		  <ENABLE <QUEUE I-NERVOUS 5>>)>
	   <SETG GNOME-FLAG T>)>>

<ROUTINE I-NERVOUS ()
	 <COND (<IN? ,GNOME ,HERE>
		<TELL
%<TRAD "Lo gnomo dà un'occhiata all'orologio. «Ops. Sono in ritardo per un appuntamento!» E sparisce, lasciandoti da solo sulla sporgenza." "The gnome glances at his watch. \"Oops. I'm late for an
appointment!\" He disappears, leaving you alone on the ledge."> CR>)>
	 <REMOVE ,GNOME>>

<ROUTINE PURPLE-BOOK-FCN ()
	 <COND (<AND <VERB? READ>
		     <IN? ,STAMP ,PURPLE-BOOK>
		     <NOT <FSET? ,PURPLE-BOOK ,OPENBIT>>>
		<TELL <GETP ,PURPLE-BOOK ,P?TEXT> CR>
		<PERFORM ,V?OPEN ,PURPLE-BOOK>
		<RTRUE>)
	       (T <RANDOM-BOOK>)>>

<ROUTINE RANDOM-BOOK ()
	 <COND (<VERB? TAKE MOVE PUT>
		<FSET ,WHITE-BOOK ,TOUCHBIT>
		<FSET ,PURPLE-BOOK ,TOUCHBIT>
		<FSET ,GREEN-BOOK ,TOUCHBIT>
		<FSET ,BLUE-BOOK ,TOUCHBIT>
		<RFALSE>)>>

; "SUBTITLE TOMB OF THE FLATHEADS"

<ROUTINE HEAD-FCN ()
  <COND (<VERB? HELLO>
	 <TELL %<TRAD "I Testapiatta sono morti, quindi non rispondono." "The Flatheads are dead; therefore they do not respond."> CR>)
	(<VERB? KICK ATTACK RUB OPEN TAKE BURN>
	 <JIGS-UP
%<TRAD "Anche se i Testapiatta sono morti, avevano previsto che qualche cretino avrebbe potuto profanare i loro resti. E così hanno preso provvedimenti per punire chi lo fa." "Although the Flatheads are dead, they foresaw that some cretin
might tamper with their remains. Therefore, they took steps to
punish such actions.">>)>>

<ROUTINE CRYPT-ANTEROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "L'anticamera è grande e vuota. Bassorilievi di marmo raffigurano i tempi gloriosi e l'aldilà dei Testapiatta (quest'ultimo con un certo ottimismo). L'uscita è a ovest. A sud c'è un'enorme porta di marmo. " "The anteroom is large and empty. Marble bas reliefs depict the stirring
times and afterlife of the Flatheads (the latter a bit optimistically).
The exit is to the west. A huge marble door stands to the south. ">>
		<TELL %<TRAD "La porta è " "The door is ">>
		<COND (<FSET? ,CRYPT-DOOR ,OPENBIT>
		       <TELL %<TRAD "aperta." "open.">>)
		      (T <TELL %<TRAD "chiusa." "closed.">>)>
		<TELL
%<TRAD " Sopra la porta c'è un'enigmatica iscrizione: «Fai pure»." " Above the door is the cryptic inscription: \"Feel Free\"."> CR>)>>

<ROUTINE CRYPT-ROOM-FCN (RARG "AUX" CLIT?)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<FCLEAR ,HERE ,ONBIT>
		<COND (<LIT? ,HERE>
		       <TELL
%<TRAD "La stanza contiene le spoglie mortali dei potenti Testapiatta: dodici teste piuttosto piatte, ben fissate su dei pali. Ci si aspetterebbe di trovarci urne funerarie o altre testimonianze dei riti degli antichi zorkiani, ma non c'è niente del genere. Sulla cripta è scolpita una scritta. L'unica uscita visibile è a nord, attraverso la porta dell'anticamera. La porta è " "The room contains the earthly remains of the mighty Flatheads, twelve
somewhat flat heads mounted securely on poles. While the room might be
expected to contain funerary urns or other evidence of the ritual
practices of the ancient Zorkers, it is empty of all such objects. There
is writing carved on the crypt. The only apparent exit is to the north
through the door to the anteroom. The door is ">>
		       <COND (<FSET? ,CRYPT-DOOR ,OPENBIT>
			      <TELL %<TRAD "aperta." "open.">>)
			     (T <TELL %<TRAD "chiusa." "closed.">>)>
		       <CRLF>
		       <COND (<NOT <FSET? ,DIM-DOOR ,INVISIBLE>>
			      <TELL
%<TRAD "Guardando bene la parete sud, distingui il contorno appena visibile di una porta segreta, contrassegnata dalla lettera «F»." "Looking closely at the south wall, you can see the dim outline of
a secret door labelled with the letter \"F\"."> CR>)>)
		      (T
		       <DIM-DOOR-APPEARS>)>
		<FSET ,HERE ,ONBIT>
		<RTRUE>)
	       (<EQUAL? .RARG ,M-END>
		<SET CLIT? ,CRYPT-LIT?>
		<FCLEAR ,CRYPT-ROOM ,ONBIT>
		<SETG CRYPT-LIT? <LIT? ,CRYPT-ROOM>>
		<COND (<AND .CLIT?
			    <NOT ,CRYPT-LIT?>>
		       <DIM-DOOR-APPEARS>)>
		<FSET ,CRYPT-ROOM ,ONBIT>)>>

<GLOBAL CRYPT-LIT? T>

<ROUTINE DIM-DOOR-APPEARS ()
	 <TELL
%<TRAD "È buio, ma sulla parete sud si vede il debole contorno di un rettangolo, come se una luce filtrasse attorno a una porta. Al centro distingui anche una lettera che brilla debolmente. Potrebbe essere una «F»." "It is dark, but on the south wall is a faint outline of a rectangle, as
though light were shining around a doorway. You can also make out a faintly
glowing letter in the center of this area. It might be an \"F\"."> CR>
	 <FCLEAR ,DIM-DOOR ,INVISIBLE>>

<ROUTINE CRYPT-OBJECT ()
	 <COND (<VERB? OPEN> <TELL %<TRAD "La cripta è sigillata per l'eternità." "The crypt is sealed for all time."> CR>)
	       (<VERB? RUB> <TELL %<TRAD "Il marmo è freddo." "The marble is cool."> CR>)>>

<ROUTINE CRYPT-DOOR-FCN ()
	 <COND (<VERB? OPEN CLOSE>
		<OPEN-CLOSE ,PRSO
			    %<TRAD "La porta della cripta si apre cigolando." "The crypt door squeaks open.">
			    %<TRAD "La porta della cripta si chiude cigolando." "The crypt door squeaks closed.">>)>>

<ROUTINE TOMB-PSEUDO ()
	 <COND (<VERB? THROUGH>
		<DO-WALK ,P?EAST>
		T)>>

<GLOBAL DIM-DOOR-FLAG <>>

<ROUTINE DIM-DOOR-FCN ()
	 <COND (<VERB? KNOCK> <TELL %<TRAD "Risponde un'eco sorda." "A hollow echo responds."> CR>)
	       (<VERB? OPEN CLOSE>
		<COND (<VERB? OPEN> <SETG DIM-DOOR-FLAG T>)
		      (T <SETG DIM-DOOR-FLAG <>>)>
		<OPEN-CLOSE ,PRSO
			    %<TRAD "La porta segreta si apre senza far rumore." "The secret door opens noiselessly.">
			    %<TRAD "La porta segreta si chiude senza far rumore." "The secret door closes noiselessly.">>)>>

<ROUTINE REPELLENT-FCN ()
	 <COND (<VERB? SHAKE>
		<COND (,SPRAY-USED? <TELL %<TRAD "La bomboletta sembra vuota." "The can seems empty."> CR>)
		      (T <TELL %<TRAD "Dentro si sente qualcosa che sciaborda." "There is a sloshing sound from inside."> CR>)>)
	       (<AND <VERB? SPRAY PUT> <EQUAL? ,PRSO ,REPELLENT>>
		<COND (,SPRAY-USED?
		       <TELL
%<TRAD "Il repellente è finito." "The repellent is all gone."> CR>)
		      (<NOT ,PRSI>
		       <SETG SPRAY-USED? T>
		       <TELL
%<TRAD "Lo spray puzza in modo incredibile per qualche istante, poi si disperde." "The spray stinks amazingly for a few moments, then drifts away."> CR>)
		      (T
		       <COND (<EQUAL? ,PRSI ,ME>
			      <ENABLE <QUEUE I-SPRAY 8>>
			      <SETG SPRAYED? T>)>
		       <SETG SPRAY-USED? T>
		       <TELL
%<TRAD "Lo spray sa di calzini vecchi e gomma bruciata. Se fossi un grue, starei ben alla larga!" "The spray smells like a mixture of old socks and burning rubber. If
I were a grue I'd sure stay clear!"> CR>)>)>>

<GLOBAL SPRAY-USED? <>>

<ROUTINE I-SPRAY ()
	 <SETG SPRAYED? <>>
	 <TELL %<TRAD "Quell'odore orribile ora è molto meno pungente." "That horrible smell is much less pungent now."> CR>>

<ROUTINE ZORK3-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Oltre la porta c'è una scala scavata rozzamente nella roccia, che scende nel buio. Il pianerottolo su cui ti trovi è coperto di rune magiche disegnate con cura, come quelle tracciate sul banco da lavoro dello Stregone di Frobozz. Sopra le rune si snodano ampie linee verdi di enorme potenza, che ondeggiano avanti e indietro sul pianerottolo. " "Beyond the door is a roughly hewn staircase leading down into darkness.
The landing on which you stand is covered with carefully drawn magical runes
like those sketched upon the workbench of the Wizard of Frobozz.
These have been overlaid with sweeping green lines of enormous power, which
undulate back and forth across the landing. ">>
		<COND (<IN? ,WAND ,WINNER>
		       <TELL
%<TRAD "La bacchetta comincia a vibrare in sintonia con il movimento delle linee. Ti senti spinto verso il basso e ti lasci andare, mettendo piede sulla scala. Mentre attraversi le linee verdi, queste divampano e scompaiono in un lampo di luce, e tu ruzzoli giù per le scale!| | In fondo, un immenso salone illuminato di rosso si stende in lontananza. Statue sinistre sorvegliano l'ingresso di una stanza che si intravede appena, molto più avanti. Con coraggio e astuzia hai sconfitto lo Stregone di Frobozz e sei diventato il padrone del suo regno, ma la sfida finale ti aspetta!| | (L'avventura si conclude in «Zork III: Il Signore del Sotterraneo».)| |" "The wand begins to vibrate in harmony with the motion of the lines.
You feel yourself compelled downward, and you yield, stepping onto the
staircase. As you pass the green lines, they flare and disappear with a
burst of light, and you tumble down the staircase!|
|
At the bottom, a vast red-lit hall stretches off into the distance.
Sinister statues guard the entrance to a dimly visible room far ahead.
With courage and cunning you have conquered the Wizard of Frobozz and
become the master of his domain, but the final challenge awaits!|
|
(The ultimate adventure concludes in \"Zork III: The Dungeon Master\".)|
|
"> CR>
		<SETG WON-FLAG T>
		<FINISH>)
		      (T
		       <JIGS-UP
%<TRAD "Le curve verdi cominciano a vibrare verso di te, come se cercassero qualcosa. Uno dopo l'altro, i tuoi averi si illuminano di un verde brillante. Alla fine questi guardiani magici ti attaccano e ti distruggono!" "The green curves begin to vibrate toward you, as if searching for
something. One by one your possessions glow bright green. Finally, you
are attacked by these magical wardens, and destroyed!">>)>)>>

\

;"SUBTITLE A DROP IN THE BUCKET"

<GLOBAL BUCKET-TOP-FLAG <>>

<GLOBAL EVAPORATED <>>

<ROUTINE I-BUCKET ()
	 <COND (<IN? ,WATER ,BUCKET>
		<SETG EVAPORATED T>
		<REMOVE ,WATER>)>
	 <RFALSE>>

<ROUTINE WATER-FCN ("AUX" AV W PI?)
	 #DECL ((AV) <OR OBJECT FALSE> (W) OBJECT (PI?) <OR ATOM FALSE>)
	 <COND (<VERB? SGIVE> <RFALSE>)
	       (<VERB? THROUGH>
		<PERFORM ,V?SWIM ,PRSO>
		<RTRUE>)
	       (<VERB? FILL>	;"fill bottle with water =>"
		<SET W ,PRSI>	   ;"put water in bottle"
		<SETG PRSA ,V?PUT>
		<SETG PRSI ,PRSO>
		<SETG PRSO .W>
		<SET PI? <>>)
	       (<EQUAL? ,PRSO ,GLOBAL-WATER ,WATER>
		<SET W ,PRSO>
		<SET PI? <>>)
	       (,PRSI
		<SET W ,PRSI>
		<SET PI? T>)>
	 <COND (<EQUAL? .W ,GLOBAL-WATER>
		<SET W ,WATER>
		<COND (<VERB? TAKE PUT> <REMOVE .W>)>)>
	 <COND (.PI? <SETG PRSI .W>)
	       (T <SETG PRSO .W>)>
	 <SET AV <LOC ,WINNER>>
	 <COND (<NOT <FSET? .AV ,VEHBIT>> <SET AV <>>)>
	 <COND (<AND <VERB? TAKE PUT> <NOT .PI?>>
		<COND (<AND .AV <EQUAL? .AV ,PRSI>>
		       <PUDDLE .AV>)
		      (<AND .AV <NOT ,PRSI> <NOT <IN? .W .AV>>>
		       <PUDDLE .AV>)
		      (<AND ,PRSI <NOT <EQUAL? ,PRSI ,TEAPOT>>>
		       %<TRAD '<TELL "L'acqua cola fuori " DAL ,PRSI " ed evapora all'istante." CR> '<TELL "The water leaks out of the " D ,PRSI
			     " and evaporates immediately." CR>>
		       <REMOVE .W>)
		      (<IN? ,TEAPOT ,WINNER>
		       <COND (<NOT <FIRST? ,TEAPOT>>
			      <COND (<EQUAL? ,HERE ,POOL-ROOM>
				     <MOVE ,SALTY-WATER ,TEAPOT>)
				    (T 
				     <MOVE ,WATER ,TEAPOT>)>
			      <TELL %<TRAD "Ora la teiera è piena d'acqua." "The teapot is now full of water."> CR>)
			     (T
			      <TELL %<TRAD "Al momento la teiera non è vuota." "The teapot isn't currently empty."> CR>
			      <RTRUE>)>)
		      (<AND <IN? ,PRSO ,TEAPOT>
			    <VERB? TAKE>
			    <NOT ,PRSI>>
		       <SETG PRSO ,TEAPOT>
		       <ITAKE>
		       <SETG PRSO .W>)
		      (T
		       <TELL %<TRAD "L'acqua ti scivola fra le dita." "The water slips through your fingers."> CR>)>)
	       (.PI? <TELL %<TRAD "Bel tentativo." "Nice try."> CR>)
	       (<VERB? DROP GIVE>
		<COND (<AND <EQUAL? ,PRSO ,WATER>
			    <NOT <HELD? ,WATER>>>
		       <TELL %<TRAD "Non hai dell'acqua." "You don't have any water."> CR>
		       <RTRUE>)>
		<REMOVE ,WATER>
		<COND (.AV
		       <PUDDLE .AV>)
		      (T
		       <TELL
%<TRAD "L'acqua si rovescia sul pavimento ed evapora." "The water spills to the floor and evaporates."> CR>
		       <REMOVE ,WATER>)>)
	       (<VERB? THROW>
		<TELL
%<TRAD "L'acqua schizza sulle pareti ed evapora." "The water splashes on the walls and evaporates."> CR>
		<REMOVE ,WATER>)>>

<ROUTINE PUDDLE (AV)
	%<TRAD '<TELL "Ora sul fondo " DEL .AV " c'è una pozzanghera." CR> '<TELL "There is now a puddle in the bottom of the " D .AV "." CR>>
	<MOVE ,PRSO .AV>>

<ROUTINE BUCKET-FCN ("OPTIONAL" (RARG ,M-BEG))
	<COND (<EQUAL? .RARG ,M-BEG>
	       <COND (<AND <VERB? BURN>
			   <EQUAL? ,PRSO ,BUCKET>>
		      <TELL
		       %<TRAD "Il secchio è ignifugo e non brucia." "The bucket is fireproof, and won't burn."> CR>)
		     (<AND <VERB? DROP PUT>
			   <EQUAL? ,PRSO ,WATER>
			   <EQUAL? ,PRSI ,BUCKET>
			   <IN? ,BUCKET ,WELL-BOTTOM>
			   <NOT <IN? ,WINNER ,BUCKET>>>
		      <TELL %<TRAD "Il secchio sale rapidamente e sparisce." "The bucket swiftly rises up, and is gone."> CR>
		      <MOVE ,BUCKET ,WELL-TOP>
		      <MOVE ,WATER ,BUCKET>
		      <SETG BUCKET-TOP-FLAG T>
		      <ENABLE <QUEUE I-BUCKET 100>>
		      <RTRUE>)
		     (<VERB? KICK>
		      <JIGS-UP %<TRAD "Se proprio insisti." "If you insist.">>)>)
	      (<EQUAL? .RARG ,M-END>
	       <COND (<AND <IN? ,WATER ,BUCKET>
			   <NOT ,BUCKET-TOP-FLAG>>
		      <TELL %<TRAD "Il secchio sale e si ferma." "The bucket rises and comes to a stop."> CR CR>
		      <SETG BUCKET-TOP-FLAG T>
		      <SETG EVAPORATED <>>
		      <PASS-THE-BUCKET ,WELL-TOP>
		      <ENABLE <QUEUE I-BUCKET 100>>
		      <RTRUE>)
		     (<AND ,BUCKET-TOP-FLAG
			   <NOT <IN? ,WATER ,BUCKET>>>
		      <COND (,EVAPORATED
			     <TELL
%<TRAD "Le ultime gocce d'acqua evaporano e il secchio scende." "The last of the water evaporates, and the bucket descends."> CR CR>)
			    (T
			     <TELL
%<TRAD "Il secchio scende e si ferma." "The bucket descends and comes to a stop."> CR CR>)>
		      <SETG BUCKET-TOP-FLAG <>>
		      <PASS-THE-BUCKET ,WELL-BOTTOM>)>)
	      (<VERB? CLIMB-ON>
	       <PERFORM ,V?BOARD ,PRSO>
	       <RTRUE>)>>

<ROUTINE PASS-THE-BUCKET (R)
    #DECL ((R) OBJECT)
    <MOVE ,BUCKET .R>
    <COND (<IN? ,WINNER ,BUCKET>
	   <GOTO .R>)>>

\

;"SUBTITLE CHOMPERS IN WONDERLAND"

<ROUTINE POSTS-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-BEG>
		<COND (<AND <VERB? TAKE> <FSET? ,PRSO ,NONLANDBIT>>
		       %<TRAD '<TELL CTHE ,PRSO " ora " <SP ,PRSO "è" "sono"> " molto più grand" <SP ,PRSO "e" "i"> " di te. Non hai nessuna speranza di prenderl" FIN ,PRSO "." CR> '<TELL
"The " D ,PRSO " is now much larger than you are. You have no hope of
taking it." CR>>)>)>>

<ROUTINE EATME-FCN ("AUX" F N)
    <COND (<AND <VERB? EAT>
		<EQUAL? ,PRSO ,EAT-ME-CAKE>
		<EQUAL? ,HERE ,TEA-ROOM>>
	   <TELL
%<TRAD "All'improvviso la stanza sembra diventata enorme (anche se tutto quello che porti con te sembra avere le sue dimensioni normali)." "Suddenly, the room appears to have become very large (although
everything you are carrying seems to be its normal size)."> CR CR>
	   <REMOVE ,EAT-ME-CAKE>
	   <FSET ,ROBOT ,INVISIBLE>
	   <FSET ,ALICE-TABLE ,INVISIBLE>
	   <SET F <FIRST? ,HERE>>
	   <REPEAT ()
		   <COND (<NOT .F> <RETURN>)
			 (T
			  <SET N <NEXT? .F>>
			  <COND (<AND <NOT <EQUAL? .F ,ADVENTURER>>
				      <FSET? .F ,TAKEBIT>>
				 <FSET .F ,NONLANDBIT>
				 <FSET .F ,TRYTAKEBIT>
				 <MOVE .F ,POSTS-ROOM>)>)>
		   <SET F .N>>
	   <GOTO ,POSTS-ROOM>)
	  (T <CAKE-CRUMBLE>)>>

<ROUTINE CAKE-CRUMBLE ("AUX" CAKE)
	 <COND (<FSET? ,PRSO ,FOODBIT> <SET CAKE ,PRSO>)
	       (T <SET CAKE ,PRSI>)>
	 <COND (<OR <EQUAL? ,HERE ,TEA-ROOM ,POSTS-ROOM ,POOL-ROOM>
		    <EQUAL? ,HERE ,MACHINE-ROOM ,MAGNET-ROOM ,CAGE-ROOM>
		    <EQUAL? ,HERE ,WELL-TOP ,IN-CAGE>>
	        <RFALSE>)
	       (T
	        <REMOVE .CAKE>
	        %<TRAD '<TELL CTHE .CAKE " si è sbriciolata in polvere." CR> '<TELL
"The " D .CAKE " has crumbled to dust." CR>>)>>

<ROUTINE CAKE-FCN ("AUX" F N)
	<COND (<VERB? READ>
	       <COND (<FSET? ,PRSO ,NONLANDBIT>
		      <TELL
%<TRAD "Ora la torta è troppo alta perché tu possa leggere la scritta." "The cake is much too tall now for you to read the lettering."> CR>)
		     (,PRSI
		      <COND (<EQUAL? ,PRSI ,PALANTIR-1 ,PALANTIR-2 ,PALANTIR-3>
			     <PERFORM ,V?LOOK-INSIDE ,PRSI>)
			    (<EQUAL? ,PRSI ,FLASK>
			     <TELL %<TRAD "Le lettere, ora visibili, dicono «" "The letters, now visible, say \"">>
			     <COND (<EQUAL? ,PRSO ,RED-ICING>
				    <TELL %<TRAD "Evapora" "Evaporate">>)
				   (<EQUAL? ,PRSO ,ORANGE-ICING>
				    <TELL %<TRAD "Esplodi" "Explode">>)
				   (T <TELL %<TRAD "Espandi" "Enlarge">>)>
			     <TELL %<TRAD "»." "\"."> CR>)
			    (T <TELL %<TRAD "Attraverso quello non si vede!" "You can't see through that!"> CR>)>)
		     (T
		      <TELL
%<TRAD "La prima lettera è una E maiuscola. Il resto è troppo piccolo per leggerlo." "The first letter is a capital E. The rest is too small to read."> CR>)>)
	      (<AND <VERB? EAT>
		    <EQUAL? ,HERE ,TEA-ROOM ,POSTS-ROOM ,POOL-ROOM>>
	       <COND (<EQUAL? ,PRSO ,ORANGE-ICING>
		      <REMOVE ,PRSO>
		      <ICEBOOM>)
		     (<EQUAL? ,PRSO ,RED-ICING>
		      <REMOVE ,PRSO>
		      <JIGS-UP
%<TRAD "Era squisita, ma il tuo ultimo ricordo prima di morire è una sete tremenda, come se fossi completamente disidratato." "That was delicious, but your dying memory is of feeling horribly dehydrated
and thirsty.">>)
		     (<EQUAL? ,PRSO ,BLUE-ICING>
		      <REMOVE ,PRSO>
		      <TELL %<TRAD "La stanza intorno a te sembra rimpicciolire." "The room around you seems to be getting smaller.">
			    CR CR>
		      <COND (<EQUAL? ,HERE ,POSTS-ROOM>
			     <FCLEAR ,ROBOT ,INVISIBLE>
			     <FCLEAR ,ALICE-TABLE ,INVISIBLE>
			     <FSET ,POSTS ,INVISIBLE>
			     <SET F <FIRST? ,HERE>>
	   		     <REPEAT ()
				<COND (<NOT .F> <RETURN>)
				      (T
				       <SET N <NEXT? .F>>
				       <COND (<AND <NOT <EQUAL? .F ,ADVENTURER>>
						   <FSET? .F ,TAKEBIT>>
					      <FCLEAR .F ,NONLANDBIT>
					      <FCLEAR .F ,TRYTAKEBIT>
					      <MOVE .F ,TEA-ROOM>)>)>
				<SET F .N>>
			     <GOTO ,TEA-ROOM>)
			    (T <JIGS-UP
%<TRAD "La stanza sembra diventata troppo piccola per contenerti. Le pareti non sono comprimibili quanto il tuo corpo, che viene schiacciato." "The room seems to have become too small to hold you. The walls are not as
compressible as your body, which is demolished."> >)>)>)
	      (<AND <VERB? THROW PUT>
		    <EQUAL? ,PRSO ,ORANGE-ICING>
		    <EQUAL? ,HERE ,TEA-ROOM ,POSTS-ROOM ,POOL-ROOM>>
	       <REMOVE ,PRSO>
	       <ICEBOOM>)
	      (<AND <VERB? THROW PUT>
		    <EQUAL? ,PRSO ,RED-ICING ,BLUE-ICING ,ORANGE-ICING>
		    <EQUAL? ,PRSI ,POOL>>
	       <COND (<EQUAL? ,PRSO ,BLUE-ICING ,ORANGE-ICING>
		      <TELL %<TRAD "La torta affonda maestosamente nella pozza." "The cake sinks majestically into the pool."> CR>
		      <REMOVE ,PRSO>
		      <RTRUE>)>
	       <MOVE ,PRSO ,HERE>
	       <REMOVE ,PRSI>
	       <TELL
%<TRAD "Quasi tutta la pozza evapora, rivelando un pacchetto di dolci rari (un po' umido, ma ancora prezioso). La torta rossa dev'essere roba forte, visto che è rimasta intatta!" "Most of the pool evaporates, revealing a (slightly damp but
still valuable) package of rare candies. The red cake must be
pretty strong stuff, since it remains intact!"> CR>
	       <FCLEAR ,CANDY ,INVISIBLE>)
	      (T <CAKE-CRUMBLE>)>>

<ROUTINE CANDY-FCN ()
	 <COND (<VERB? EXAMINE READ>
		<FIXED-FONT-ON>
		<TELL
%<TRAD "       Società Magica Dolciumi Frobozz|          >>Assortimento Speciale<<|           Cavallette Candite|           Formiche al Cioccolato|              Vermi Glassati|(Fornitori Ufficiali di Sua Maestà Stoltonio I)|" "       Frobozz Magic Candy Company|
         >>Special Assortment<<|
          Candied Grasshoppers|
             Chocolated Ants|
              Worms Glacee|
(By Appointment to His Majesty, Dimwit I)|
">>
		<FIXED-FONT-OFF>
		<RTRUE>)
	       (<VERB? EAT OPEN>
		<TELL
%<TRAD "Un cibo così pesante probabilmente ti farebbe male." "Such rich food would probably not be good for you."> CR>)>>

<ROUTINE TOP-ETCHINGS-F ()
	<COND (<VERB? EXAMINE READ>
	       <FIXED-FONT-ON>
	       <TELL
%<TRAD "       o  b  o|   r             z|f   P  O  Z  Z  O   z|c  M  A  G  I  C  O y|   o             n|       m  p  a|" "       o  b  o|
   r             z|
f   M  A  G  I  C   z|
c    W  E   L  L    y|
   o             n|
       m  p  a|
">>
	       <FIXED-FONT-OFF>
	       <RTRUE>)>>

<ROUTINE BOTTOM-ETCHINGS-F ()
	<COND (<VERB? EXAMINE READ>
	       <FIXED-FONT-ON>
	       <TELL
%<TRAD "       o  b  o||       O  Z  Z|      A  G  I||       m  p  a|" "       o  b  o|
|
       A  G  I|
        E   L|
|
       m  p  a|
">>
	       <FIXED-FONT-OFF>
	       <RTRUE>)>>

<ROUTINE CUBE-F ()
	<COND (<VERB? EXAMINE READ>
	       <FIXED-FONT-ON>
	       <TELL	
%<TRAD "              Banca di Zork|                   CAVEAU|                 *722 GIS*|      Società Magica Caveau Frobozz|" "              Bank of Zork|
                   VAULT|
                 *722 GUE*|
        Frobozz Magic Vault Company|
">>
	       <FIXED-FONT-OFF>
	       <RTRUE>)>>

<ROUTINE FIXED-FONT-ON () <PUT 0 8 <BOR <GET 0 8> 2>>>

<ROUTINE FIXED-FONT-OFF() <PUT 0 8 <BAND <GET 0 8> -3>>>

<ROUTINE POOL-FCN ()
	 <COND (<VERB? DRINK>
		<TELL
%<TRAD "L'acqua è salatissima." "The water is extremely salty."> CR>)
	       (<VERB? LOOK-UNDER>
		<TELL
%<TRAD "Per vedere cosa c'è sotto la superficie probabilmente dovresti entrare nella pozza." "You'd probably have to enter the pool to see what's below the surface."> CR>)
	       (<VERB? THROUGH>
		<JIGS-UP
%<TRAD "Entri nella pozza, ti dibatti per un bel po' e poi anneghi. Triste, ma vero." "You enter the pool, thrash around for a good while, and then drown.
Sad, but true.">>)>>

<ROUTINE FLASK-FCN ()
	 <COND (<VERB? LOOK-INSIDE>
		<TELL
%<TRAD "Ti accorgi che gli oggetti dietro l'ampolla sembrano ingranditi. Potresti provare a guardare qualcosa attraverso l'ampolla." "You notice that objects behind the flask appear to be magnified.
You might try looking at something through the flask."> CR>)
	       (<AND <VERB? READ> <EQUAL? ,PRSI ,FLASK>>
		%<TRAD '<TELL "L'ampolla deforma e ingrandisce " THE ,PRSO ", mostrando dettagli che prima non avevi notato." CR> '<TELL
"The flask distorts and magnifies the " D ,PRSO ", showing details
not noticed earlier." CR>>
		<RFALSE>)
	       (<VERB? OPEN>
		<MUNG-ROOM ,HERE %<TRAD "Dei vapori nocivi ti impediscono di entrare." "Noxious vapors prevent your entry.">>
		<JIGS-UP ,FATAL-VAPORS>)
	       (<VERB? MUNG THROW>
		<TELL %<TRAD "L'ampolla va in pezzi." "The flask breaks into pieces."> CR>
		<REMOVE ,PRSO>
		<JIGS-UP ,FATAL-VAPORS>)>>

<GLOBAL FATAL-VAPORS
%<TRAD "Mentre perdi i sensi, ti rendi conto che i vapori del contenuto dell'ampolla sono letali." "As you pass out, you realize that the vapors from the
flask's contents are fatal.">>

<ROUTINE PLEAK ()
    <COND (<VERB? TAKE>
	   <TELL <PICK-ONE ,YUKS> CR>)
	  (<VERB? PLUG>
	   <TELL %<TRAD "La falla è troppo in alto per arrivarci." "The leak is too high above you to reach."> CR>)>>

<ROUTINE ICEBOOM ()
    <MUNG-ROOM ,HERE
%<TRAD "L'ingresso è bloccato da macerie arancioni appiccicose. Probabilmente qualche avventuriero sbadato giocava con le torte esplosive." "The entrance is blocked by sticky orange rubble. Probably some careless
adventurer was playing with blasting cakes.">>
    <JIGS-UP
%<TRAD "Sei saltato in mille pezzi (ovunque siano finiti)." "You have been blasted to smithereens (wherever they are).">>>

<ROUTINE MAGNET-ROOM-FCN (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL
%<TRAD "Sei in una stanza circolare dal soffitto basso. Ci sono uscite a est e a sud-est." "You are in a circular room with a low ceiling. There are exits to
the east and southeast."> CR>)
	      (<AND <EQUAL? .RARG ,M-ENTER>
		    ,CAROUSEL-FLIP-FLAG>
	       <COND (,CAROUSEL-ZOOM-FLAG
		      <JIGS-UP <COND (<EQUAL? ,ADVENTURER ,WINNER>
%<TRAD "Secondo il prof. TAA del Politecnico GIS, i campi magnetici che cambiano rapidamente in questa stanza sono abbastanza intensi da fulminarti. Io non ne so niente, ma in ogni caso qualcosa ti ha appena ucciso." "According to Prof. TAA of GUE Tech, the rapidly changing magnetic
fields in the room are intense enough to electrocute you.
I really don't know, but in any event, something just killed you."> )
				     (T
%<TRAD "Secondo il prof. TAA del Politecnico GIS, i campi magnetici in questa stanza sono abbastanza intensi da friggere i delicati circuiti del robot. Io non ne so niente, ma in ogni caso dalle sue orecchie esce fumo e il robot si è fermato." "According to Prof. TAA of GUE Tech, the magnetic fields in the room are
intense enough to fry the delicate innards of the robot. I really don't
know, but in any event, smoke pours from its ears and it has stopped moving.">)>>)
		     (<EQUAL? ,WINNER ,ADVENTURER>
		      <TELL
%<TRAD "Appena entri, la tua bussola comincia a girare all'impazzata." "As you enter, your compass starts spinning wildly."> CR>
		      <COND (<NOT ,COMPASS-KLUDGE>
			     <TELL
%<TRAD "Quale bussola, chiedi? Quella che ti permette di indicare le direzioni per muoverti." "What compass, you ask? The one which allows you to specify compass directions
for movement.">>
			     <SETG COMPASS-KLUDGE T>)>
		      <CRLF>)>)>>

<GLOBAL COMPASS-KLUDGE <>>

<ROUTINE MAGNET-ROOM-EXIT ()
	<COND (<AND ,CAROUSEL-FLIP-FLAG <EQUAL? ,WINNER ,ADVENTURER>>
	       <TELL %<TRAD "Non riesci a orientarti..." "You cannot get your bearings..."> CR CR>
	       <COND (<PROB 50>
		      ,MACHINE-ROOM)
		     (T
		      ,TEA-ROOM)>)
	      (<EQUAL? ,PRSO ,P?EAST>
	       ,MACHINE-ROOM)
	      (<OR <EQUAL? ,PRSO ,P?SE>
		   <EQUAL? ,PRSO ,P?OUT>>
	       ,TEA-ROOM)
	      (T
	       <TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR>
	       <RFALSE>)>>

<GLOBAL CAROUSEL-ZOOM-FLAG <>>

<GLOBAL CAROUSEL-FLIP-FLAG <>>

<ROUTINE BUTTONS ()
	<COND (<VERB? PUSH>
	       <COND (<EQUAL? ,WINNER ,ADVENTURER>
		      <JIGS-UP
%<TRAD "Scocca una scintilla gigantesca e resti fritto e croccante." "There is a giant spark and you are fried to a crisp.">>)
		     (<EQUAL? ,PRSO ,SQUARE-BUTTON>
		      <COND (,CAROUSEL-ZOOM-FLAG
			     <TELL %<TRAD "Non sembra succedere niente." "Nothing seems to happen."> CR>)
			    (ELSE
			     <SETG CAROUSEL-ZOOM-FLAG T>
		      	     <TELL %<TRAD "Il ronzio si fa più intenso." "The whirring increases in intensity."> CR>)>)
		     (<EQUAL? ,PRSO ,ROUND-BUTTON>
		      <COND (,CAROUSEL-ZOOM-FLAG
			     <SETG CAROUSEL-ZOOM-FLAG <>>
		      	     <TELL %<TRAD "Il ronzio si fa meno intenso." "The whirring decreases in intensity."> CR>)
			    (T
			     <TELL %<TRAD "Non sembra succedere niente." "Nothing seems to happen."> CR>)>)
		     (<EQUAL? ,PRSO ,TRIANGULAR-BUTTON>
		      <SETG CAROUSEL-FLIP-FLAG <NOT ,CAROUSEL-FLIP-FLAG>>
		      <COND (<IN? ,IRON-BOX ,CAROUSEL-ROOM>
			     <TELL
%<TRAD "In lontananza si sente un tonfo sordo." "A dull thump is heard in the distance."> CR>
			     <COND (<FSET? ,IRON-BOX ,INVISIBLE>
				    <FCLEAR ,IRON-BOX ,INVISIBLE>)
				   (T
				    <FSET ,IRON-BOX ,INVISIBLE>)>
			     <COND (<NOT <FSET? ,IRON-BOX ,INVISIBLE>>
				    <FCLEAR ,CAROUSEL-ROOM ,TOUCHBIT>)>
			     T)
			    (T <TELL %<TRAD "Clic." "Click."> CR>)>)>)>>

<GLOBAL CAGE-SOLVE-FLAG <>>

<ROUTINE SPHERE-FCN ("AUX" FL)
	#DECL ((FL) <OR ATOM FALSE>)
	<COND (<AND <NOT ,CAGE-SOLVE-FLAG> <VERB? TAKE MOVE PUT>>
	       <SET FL T>)
	      (T <SET FL <>>)>
	<COND (<AND .FL <EQUAL? ,ADVENTURER ,WINNER>>
	       <TELL
%<TRAD "Appena allunghi la mano verso il palantir, dal soffitto cade una solida gabbia d'acciaio che ti imprigiona. Come se non bastasse, nella stanza comincia a entrare un gas velenoso." "As you reach for the sphere, a solid steel cage falls from the ceiling
to entrap you. To make matters worse, poisonous gas starts coming
into the room."> CR CR>
	       <COND (<IN? ,ROBOT ,HERE>
		      <MOVE ,ROBOT ,IN-CAGE>
		      <FSET ,ROBOT ,NDESCBIT>)>
	       <GOTO ,IN-CAGE>
	       <MOVE ,CAGE ,HERE>
	       <FSET ,CAGE ,NDESCBIT>
	       <FCLEAR ,CAGE ,INVISIBLE>
	       <ENABLE <QUEUE I-SPHERE 6>>
	       T)
	      (.FL
	       <FSET ,PALANTIR-1 ,INVISIBLE>
	       <REMOVE ,ROBOT>
	       <FSET ,PRSO ,INVISIBLE>
	       <MOVE ,CAGE ,CAGE-ROOM>
	       <FCLEAR ,CAGE ,INVISIBLE>
	       <JIGS-UP
%<TRAD "Appena il robot allunga la mano verso il palantir, dal soffitto cade una solida gabbia d'acciaio che lo intrappola. Senti appena le sue ultime parole: «Bzz, ronz, clic!» Una nuvola di fumo che sale da sotto la gabbia conferma i tuoi timori sulla sorte del tuo coraggioso amico meccanico." "As the robot reaches for the sphere, a solid steel cage falls from the
ceiling, trapping him. You can faintly hear his last words: \"Whirr,
buzz, click!\" A cloud of smoke rising from beneath the cage confirms
your fears about the fate of your brave mechanical friend.">>
	       T)
	      (<VERB? LOOK-INSIDE EXAMINE>
	       <PALANTIR>)>>

<ROUTINE I-SPHERE ()
	 <COND (<EQUAL? ,HERE ,CAGE-ROOM ,IN-CAGE>
		<FSET ,PALANTIR-1 ,INVISIBLE>
		<MUNG-ROOM ,CAGE-ROOM
%<TRAD "Ti ferma una nuvola di gas velenoso." "You are stopped by a cloud of poisonous gas.">>
		<JIGS-UP
%<TRAD "Il tempo passa... e muori per un oscuro avvelenamento." "Time passes...and you die from some obscure poisoning.">>)>>

<ROUTINE IN-CAGE-FCN (RARG)
    <COND (,CAGE-SOLVE-FLAG <SETG HERE ,CAGE-ROOM>)>>

<ROUTINE ROBOT-FCN ("OPTIONAL" (RARG ,M-OBJECT))
	<COND (<EQUAL? ,WINNER ,ROBOT>
	       <COND (<VERB? SGIVE> <RFALSE>)
		     (<VERB? FOLLOW>
		      <TELL
%<TRAD "«I miei circuiti di memoria non sono così avanzati. Però posso muovermi dove mi dici.»" "\"My memory circuits are not that advanced. I can move as directed,
though.\""> CR>)
		     (<AND <VERB? RAISE TAKE MOVE> <EQUAL? ,PRSO ,CAGE>>
		      <TELL
%<TRAD "La gabbia trema e viene scagliata dall'altra parte della stanza. È difficile dirlo, ma il robot sembra sorridere." "The cage shakes and is hurled across the room. It's hard to
say, but the robot appears to be smiling."> CR CR>
		      <DISABLE <INT I-SPHERE>>
		      <SETG WINNER ,ADVENTURER>
		      <GOTO ,CAGE-ROOM>
		      <MOVE ,MANGLED-CAGE ,CAGE-ROOM>
		      <FCLEAR ,ROBOT ,NDESCBIT>
		      <FSET ,PALANTIR-1 ,TAKEBIT>
		      <MOVE ,ROBOT ,CAGE-ROOM>
		      <SETG CAGE-SOLVE-FLAG T>)
		     (<VERB? EAT DRINK>
		      <COND (<IN? ,ADVENTURER ,HERE>
			     <TELL
%<TRAD "«Mi dispiace, ma è difficile per un essere senza bocca.»" "\"I am sorry but that is difficult for a being with no mouth.\""> CR>)>
		      <RTRUE>)
		     (<AND <PROB 2>
			   <EQUAL? <META-LOC ,ADVENTURER> ,HERE>>
		      <TELL
%<TRAD "«Bzz! Bzz! Bzz! I miei circuiti si stanno arrugginendo. Riprova.»" "\"Buzz! Buzz! Buzz! My circuits are getting rusty. Try again.\""> CR>)
		     (<VERB? READ EXAMINE>
		      <COND (<EQUAL? <META-LOC ,ADVENTURER> ,HERE>
			     <TELL
%<TRAD "«La mia vista non è abbastanza acuta per farlo.»" "\"My vision is not sufficiently acute to do that.\""> CR>)>
		      <RTRUE>)
		     (<VERB? DROP PUT THROW>
		      <COND (<NOT <EQUAL? <META-LOC ,ADVENTURER> ,HERE>>
			     <RFALSE>)
			    (<IN? ,PRSO ,ROBOT>
			     <TELL %<TRAD "«Ronz, bzz, clic!»" "\"Whirr, buzz, click!\""> CR>
			     <RFALSE>)
			    (T
			     <TELL
%<TRAD "«Clic! Non ce l'ho. Bzz! Ronz!»" "\"Click! I don't have that. Buzz! Whirr!\""> CR>)>)
		     (<OR <VERB? WALK>
			  <AND <VERB? TAKE PUSH TURN>
			       <NOT <FSET? ,PRSO ,ACTORBIT>>>>
		      <COND (<NOT <EQUAL? <META-LOC ,ADVENTURER> ,HERE>>
			     <RFALSE>)
			    (<PROB 80>
			     <TELL %<TRAD "«Ronz, bzz, clic!»" "\"Whirr, buzz, click!\""> CR>)
			    (T
			     <TELL %<TRAD "«Bzz, clic, ronz!»" "\"Buzz, click, whirr!\""> CR>)>
		      <RFALSE>)
		     (T
		      <COND (<EQUAL? <META-LOC ,ADVENTURER> ,HERE>
			     <TELL
%<TRAD "«La mia programmazione non è sufficiente per svolgere questo compito.»" "\"My programming is insufficient to allow me to perform that task.\""> CR>)>
		      <RTRUE>)>)
	      (<VERB? OPEN LOOK-INSIDE CLOSE>
	       <TELL %<TRAD "Il robot non ha né pannelli d'accesso né sportelli." "There's no access panel or door on the robot."> CR>)
	      (<AND <VERB? GIVE>
		    <EQUAL? ,PRSI ,ROBOT>>
	       <MOVE ,PRSO ,ROBOT>
	       %<TRAD '<TELL "Il robot prende volentieri " THE ,PRSO " e ringrazia con un cenno della sua appendice a forma di testa." CR> '<TELL "The robot gladly takes the "
		     D ,PRSO
		     " and nods his head-like appendage in thanks." CR>>)
	      (<VERB? THROW MUNG>
	       <TELL
%<TRAD "Il robot cade a terra e (essendo costruito con materiali scadenti) si disintegra sotto i tuoi occhi." "The robot falls to the ground and (being of shoddy construction)
disintegrates before your eyes."> CR>
	       <REMOVE <COND (<VERB? THROW> ,PRSI) (,PRSO)>>)>>

\

;"SUBTITLE BANK OF ZORK"

<GLOBAL BANK-SOLVE-FLAG <>>

<ROUTINE BILLS-OBJECT ()
	<SETG BANK-SOLVE-FLAG T>
	<COND (<VERB? BURN>
	       <TELL %<TRAD "Niente di meglio che avere soldi da bruciare!" "Nothing like having money to burn!"> CR>
	       <RFALSE>)
	      (<VERB? EAT>
	       <TELL %<TRAD "Altro che pasti da ricchi!" "Talk about eating rich foods!"> CR>)>>
	
<ROUTINE BKLEAVEE ("OPTIONAL" (RM ,TELLER-EAST))
    #DECL ((RM) OBJECT)
    <COND (<OR <HELD? ,BILLS> <HELD? ,PORTRAIT>>
	   <TELL
%<TRAD "Un allarme suona per un istante, e una forza invisibile ti sbarra la strada." "An alarm rings briefly, and an invisible force bars your way."> CR>
	   <RFALSE>)
	  (T .RM)>>

<ROUTINE BKLEAVEW ()
    <BKLEAVEE ,TELLER-WEST>>

<GLOBAL SCOL-ROOMS <LTABLE
       P?EAST
       VIEWING-EAST
       P?WEST
       VIEWING-WEST
       P?NORTH
       SMALL-ROOM
       P?SOUTH
       VAULT>>

<GLOBAL SCOL-WALLS <TABLE
       VIEWING-WEST
       SEWL
       VIEWING-WEST
       VIEWING-EAST
       SWWL
       VIEWING-EAST
       SMALL-ROOM
       SSWL
       VAULT
       VAULT
       SNWL
       SMALL-ROOM>>

<GLOBAL SCOL-ROOM VIEWING-WEST>

<ROUTINE DEPOSITORY-FCN (RARG)
	<COND (<EQUAL? .RARG ,M-ENTER>
	       <SETG SCOL-ROOM <LKP ,PRSO ,SCOL-ROOMS>>)>>

<ROUTINE TELLER-ROOM (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
	   <TELL
%<TRAD "Sei in una stanzetta che usava un impiegato della banca per andare a prendere le cassette di sicurezza dei clienti. Sulla parete nord c'è un cartello con la scritta «Sala consultazione». Sul lato " "You are in a small room, which was used by a bank officer who retrieved
safety deposit boxes for the customer. On the north side of the room is a
sign which reads  \"Viewing Room\". On the ">>
	   <COND (<EQUAL? ,HERE ,TELLER-WEST> <TELL %<TRAD "ovest" "west">>)
		 (T <TELL %<TRAD "est" "east">>)>
	   <TELL %<TRAD " della stanza, sopra una porta aperta, c'è un cartello che dice:| |          RISERVATO AL PERSONALE|" " side of the room, above an open door, is a sign reading:|
|
          BANK PERSONNEL ONLY|
"> CR>)>>

<ROUTINE SCOL-OBJECT ("OPTIONAL" (OBJ <>))
    <COND (<VERB? PUSH MOVE TAKE RUB>
	   <TELL %<TRAD "Mentre ci provi, la tua mano sembra attraversarlo." "As you try, your hand seems to go through it."> CR>)
	  (<AND <VERB? ATTACK> ,PRSI>
	   %<TRAD '<TELL CTHE ,PRSI " ci passa attraverso." CR> '<TELL "The " D ,PRSI " goes through it." CR>>)
	  (<AND <VERB? THROW OVERBOARD> <EQUAL? ,PRSI ,CURTAIN .OBJ>>
	   <COND (<IN? ,PRSO ,WINNER>
		  <V-THROUGH ,PRSO>)
		 (T <TELL %<TRAD "Non ce l'hai!" "You don't have that!"> CR>)>)>>

<ROUTINE GET-WALL (RM "AUX" W)
    #DECL ((RM) OBJECT)
    <SET W ,SCOL-WALLS>
    <REPEAT ()
	<COND (<EQUAL? <GET .W 0> .RM>
	       <RETURN .W>)
	      (T <SET W <REST .W 6>>)>>>

<ROUTINE SCOLWALL ()
    <COND (<AND <VERB? THROW OVERBOARD PUT>
		<EQUAL? ,HERE ,SCOL-ACTIVE>
		<EQUAL? ,PRSI <GET <GET-WALL ,HERE> 1>>>
	   <SCOL-OBJECT ,PRSI>)>>

<ROUTINE SCOL-GO (OBJ)
	 #DECL ((OBJ) OBJECT)
	 <SETG SCOL-ACTIVE ,SCOL-ROOM>
	 <COND (.OBJ <SCOL-OBJ .OBJ 0 ,SCOL-ROOM>)
	       (T
	        <SCOL-THROUGH 12 ,SCOL-ROOM>)>>

<ROUTINE SCOL-OBJ (OBJ CINT RM)
    #DECL ((OBJ) OBJECT (CINT) FIX (RM) OBJECT)
    <ENABLE <QUEUE I-CURTAIN .CINT>>
    <MOVE .OBJ .RM>
    <COND (<EQUAL? .RM ,DEPOSITORY>
	   %<TRAD '<TELL CTHE .OBJ " " <SP .OBJ "attraversa" "attraversano"> " la parete e " <SP .OBJ "svanisce" "svaniscono"> "." CR> '<TELL "The " D .OBJ " passes through the wall and vanishes." CR>>)
	  (T
	   %<TRAD '<TELL "La cortina si affievolisce un poco mentre " THE .OBJ " ci " <SP .OBJ "passa" "passano"> " attraverso." CR> '<TELL "The curtain dims slightly as the "
		 D .OBJ " passes through." CR>>
	   <SETG SCOL-ROOM <>>
	   T)>>

<ROUTINE SCOL-THROUGH (CINT RM)
    #DECL ((CINT) FIX (RM) OBJECT)
    <ENABLE <QUEUE I-CURTAIN .CINT>>
    <TELL %<TRAD "Mentre la attraversi ti senti un po' disorientato..." "You feel somewhat disoriented as you pass through..."> CR CR>
    <GOTO .RM>>

<GLOBAL SCOL-ACTIVE <>>

<ROUTINE I-CURTAIN ()
    <SETG SCOL-ACTIVE <>>
    <COND (<EQUAL? ,HERE ,VAULT>
	   <JIGS-UP
%<TRAD "Una voce metallica dice: «Salve, intruso! La tua presenza non autorizzata nel caveau della Banca di Zork ha fatto scattare ogni sorta di brutte sorprese, quasi tutte letali. Questo messaggio vi è stato offerto dalla Società Magica Caveau Frobozz.»" "A metallic voice says \"Hello, Intruder! Your unauthorized presence
in the vault of the Bank of Zork has set off all sorts of nasty surprises,
most of which are fatal. This message brought to you by the Frobozz Magic
Vault Company.\"">>)
	  (<EQUAL? ,HERE ,VIEWING-EAST ,VIEWING-WEST ,SMALL-ROOM>
	   <TELL %<TRAD "Senti una voce debole che dice: «Porta a cortina chiusa.»" "You hear a faint voice say \"Curtain Door Closed.\""> CR>
	   <COND (<EQUAL? ,HERE ,SMALL-ROOM>
	          <COND (,ZGNOME-FLAG <RTRUE>)
		        (T
		         <ENABLE <QUEUE I-ZGNOME 3>>
		         <SETG ZGNOME-FLAG T>)>)>)>>

<GLOBAL ZGNOME-FLAG <>>

<ROUTINE I-ZGNOME ()
         <COND (<EQUAL? ,HERE ,SMALL-ROOM>
		<ENABLE <QUEUE I-ZGNOME-OUT 12>>
		<TELL
%<TRAD "Nella stanza si materializza un effeminato gnomo di Zurigo, in completo con gilet, che porta una cassetta di sicurezza." "An epicene gnome of Zurich wearing a three-piece suit and carrying a
safety deposit box materializes in the room.">>
		<COND (<IN? ,WAND ,WINNER>
		       <TELL
%<TRAD " Vede la bacchetta e si smaterializza in tutta fretta." " He notices the wand and dematerializes speedily."> CR>)
		      (T
		       <TELL %<TRAD " «Sembra che lei abbia dimenticato di depositare i suoi oggetti di valore», dice, tamburellando impaziente sul coperchio della cassetta. «Di solito non permettiamo ai clienti di usare le cassette qui, ma suppongo che per UNA volta possiamo fare un'eccezione...» E ti guarda di traverso da sopra gli occhiali bifocali con la montatura di metallo." " \"You seem to have
forgotten to deposit your valuables,\" he says, tapping the lid of the
box impatiently. \"We don't usually allow customers to use the boxes
here, but we can make this ONE exception, I suppose...\" He looks
askance at you over his wire-rimmed bifocals."> CR>
		       <MOVE ,GNOME-OF-ZURICH ,HERE>)>)>>

<ROUTINE BOX-F ()
	 <TELL %<TRAD "Lo gnomo la stringe a sé con fare possessivo." "The gnome clutches it possessively."> CR>>

<ROUTINE ZGNOME-FCN ()
    <COND (<VERB? TELL>
	   <SETG P-CONT <>>
	   <SETG QUOTE-FLAG <>>
	   <TELL
%<TRAD "Lo gnomo sembra sempre più impaziente." "The gnome appears increasingly impatient."> CR>)
	  (<AND <VERB? GIVE THROW> <EQUAL? ,PRSI ,GNOME-OF-ZURICH>>
	   <COND (<GETPT ,PRSO ,P?VALUE>
		  %<TRAD '<TELL "Lo gnomo ripone con cura " THE ,PRSO " nella cassetta di sicurezza. «Lasci che le mostri l'uscita», dice, facendo capire che sarà felice di vederti andar via. Poi per un attimo ti senti disorientato, e quando ti riprendi sei di nuovo all'ingresso della banca." CR> '<TELL
"The gnome carefully places the " D ,PRSO  " in the
deposit box. \"Let me show you the way out,\" he says, making it clear
he will be pleased to see the last of you. Then, you are momentarily
disoriented, and when you recover you are back at the Bank Entrance." CR>>
		  <REMOVE ,GNOME-OF-ZURICH>
		  <REMOVE ,PRSO>
		  <DISABLE <INT I-ZGNOME-OUT>>
		  <GOTO ,BANK-ENTRANCE>
		  <RTRUE>)
		 (<BOMB? ,PRSO>
		  <REMOVE ,GNOME-OF-ZURICH>
		  <MOVE ,PRSO ,HERE>
		  <DISABLE <INT I-ZGNOME>>
		  <DISABLE <INT I-ZGNOME-OUT>>
		  <TELL
%<TRAD "«Lei è davvero gentile. Ma non posso proprio accettare», dice. E sparisce, con un sorrisetto ironico sulle labbra." "\"You are so very gracious. I really cannot accept.\" he says. He
disappears, a wry smile on his lips."> CR>)
		 (T
		  <TELL
%<TRAD "«QUESTO in una cassetta di sicurezza non ce lo metterei», osserva lo gnomo con disprezzo, gettandolo alle sue spalle, dove sparisce con un discreto «pop»." "\"I wouldn't put THAT in a safety deposit box,\" remarks the gnome with
disdain, tossing it over his shoulder, where it disappears with an
understated \"pop\"."> CR>
		  <REMOVE-CAREFULLY ,PRSO>
		  <RTRUE>)>)
	  (<VERB? ATTACK>
	   <TELL
%<TRAD "Lo gnomo dice «Ma questa poi...» e sparisce con uno schiocco di dita, lasciandoti solo." "The gnome says \"Well, I never...\" and disappears with a snap of his
fingers, leaving you alone."> CR>
	   <REMOVE ,GNOME-OF-ZURICH>
	   <DISABLE <INT I-ZGNOME-OUT>>)
	  (T
	   <TELL
%<TRAD "Lo gnomo sembra sempre più impaziente." "The gnome appears increasingly impatient."> CR>)>>

<ROUTINE I-ZGNOME-OUT ()
         <REMOVE ,GNOME-OF-ZURICH>
	 <COND (<EQUAL? ,HERE ,SMALL-ROOM>
		<TELL
%<TRAD "Lo gnomo sembra impaziente: «Forse ho un altro cliente che mi aspetta; temo che dovrà arrangiarsi da solo.» E sparisce, lasciandoti solo." "The gnome looks impatient: \"I may have another customer waiting;
you'll just have to fend for yourself, I'm afraid.\" He disappears,
leaving you alone."> CR>)>>

<ROUTINE BOMB? (O)
	<COND (<AND <EQUAL? .O ,BRICK>
	            <IN? ,FUSE ,BRICK>
		    <NOT <0? <GET <INT I-FUSE> ,C-ENABLED?>>>>
	       <RTRUE>)
	      (T <RFALSE>)>>

\

"PALANTIRS, ETC."

<ROUTINE GO&LOOK (RM "AUX" OHERE OLIT (OSEEN <>))
	 #DECL ((RM) OBJECT)
	 <SET OHERE ,HERE>
	 <COND (<FSET? .OHERE ,TOUCHBIT>
		<SET OSEEN T>)>
	 <SET OLIT ,LIT>
	 <SETG HERE .RM>
	 <SETG LIT <LIT? .RM>>
	 <PERFORM ,V?LOOK>
	 <COND (<NOT .OSEEN> <FCLEAR .OHERE ,TOUCHBIT>)>
	 <SETG HERE .OHERE>
	 <SETG LIT .OLIT>
	 T>

<ROUTINE TINY-ROOM-FCN (RARG)
    #DECL ((RARG) <OR FIX FALSE>)
    <COND (<EQUAL? .RARG ,M-LOOK>
	   <TELL
%<TRAD "Questo è uno stanzino scavato nella parete della gola. Si esce scendendo con un'arrampicata rischiosa. " "This is a tiny room carved out of the wall of the ravine. There is
an exit down a precarious climb. ">>
	   <P-DOOR %<TRAD "nord" "north"> ,LID-1 ,KEYHOLE-1>
	   <RTRUE>)
	  (<NOT <VERB? LOOK>> <PCHECK> <RFALSE>)>>

<ROUTINE DREARY-ROOM-FCN (RARG)
    #DECL ((RARG) <OR FIX FALSE>)
    <COND (<EQUAL? .RARG ,M-LOOK>
	   <TELL
%<TRAD "Questa è una stanzetta piuttosto tetra, illuminata in modo inquietante da un bagliore rosso che esce da una crepa in una parete. La luce cade su un tavolo di legno polveroso al centro della stanza. " "This is a small and rather dreary room, eerily illuminated by a red glow
emanating from a crack in one wall. The light falls upon a dusty wooden table
in the center of the room. ">>
	   <P-DOOR %<TRAD "sud" "south"> ,LID-2 ,KEYHOLE-2>
	   <RTRUE>)
	  (T <PCHECK> <RFALSE>)>>

<ROUTINE PCHECK ("AUX" (LID <PLID>))
	#DECL ((LID) OBJECT)
	<SETG PLOOK-FLAG <>>
	<COND (<OR <IN? ,KEY ,KEYHOLE-1>
		   <IN? ,KEY ,KEYHOLE-2>>
	       <FSET ,KEY ,NDESCBIT>)
	      (T
	       <FCLEAR ,KEY ,NDESCBIT>)>
	<COND (<HELD? ,PLACE-MAT>
	       <SETG MUD-FLAG <>>)> ;"HUH?"
	<COND (,MUD-FLAG
	       <MOVE ,PLACE-MAT ,HERE>
	       <FSET ,PLACE-MAT ,NDESCBIT>)
	      (T
	       <FCLEAR ,PLACE-MAT ,NDESCBIT>)>>

<ROUTINE P-DOOR (STR LID KEYHOLE "AUX" F)
	#DECL ((STR) STRING (LID KEYHOLE) OBJECT)
	<COND (,PLOOK-FLAG <SETG PLOOK-FLAG <>> <RFALSE>)>
	<TELL %<TRAD "Sul lato " "On the ">
	      .STR
	      %<TRAD " della stanza c'è una massiccia porta di legno con una finestrella sbarrata col ferro. Nello stipite è incassata una robusta serratura a catenaccio. Al centro c'è il buco della serratura" " side of the room is a massive wooden door, which has a
small window barred with iron. A formidable bolt lock is set within the
door frame. A keyhole ">>
	<COND (<NOT <FSET? .LID ,OPENBIT>>
	       <TELL %<TRAD ", coperto da un sottile coperchio di metallo" "covered by a thin metal lid ">>)>
	<TELL %<TRAD "." "lies within the lock.">>
	<COND (<SET F <FIRST? .KEYHOLE>>
	       %<TRAD '<TELL " Nel buco della serratura è infilat" FIN .F " " A .F "."> '<TELL " A " D .F
		     " is in place within the keyhole.">>)>
	<COND (,MUD-FLAG
	       <TELL %<TRAD " Da sotto la porta spunta il bordo di una tovaglietta." " The edge of a place mat is visible under the door.">>
	       <COND (,MATOBJ
		      %<TRAD '<TELL " Sulla tovaglietta c'è " A ,MATOBJ "."> '<TELL " Lying on the place mat is a " D ,MATOBJ ".">>)>)>
	<CRLF>>

<ROUTINE PLID ("OPTIONAL" (OBJ1 ,LID-1) (OBJ2 ,LID-2))
    #DECL ((OBJ1 OBJ2) OBJECT)
    <COND (<IN? .OBJ1 ,HERE>
	   .OBJ1)
	  (T .OBJ2)>>

<ROUTINE PKH (KEYHOLE "OPTIONAL" (THIS <>))
    #DECL ((KEYHOLE) OBJECT (THIS) <OR ATOM FALSE>)
    <COND (<AND <EQUAL? .KEYHOLE ,KEYHOLE-1> <NOT .THIS>>
	   ,KEYHOLE-2)
	  (<AND <NOT <EQUAL? .KEYHOLE ,KEYHOLE-1>> .THIS>
	   ,KEYHOLE-2)
	  (T ,KEYHOLE-1)>>

<ROUTINE PKH-FCN ("AUX" OBJ KH)
    #DECL ((OBJ) OBJECT)
    <COND (<VERB? LOOK-INSIDE>
	   <COND (<AND <FSET? ,LID-1 ,OPENBIT>
		       <FSET? ,LID-2 ,OPENBIT>
		       <NOT <FIRST? ,KEYHOLE-1>>
		       <NOT <FIRST? ,KEYHOLE-2>>
		       <LIT? <COND (<EQUAL? ,HERE ,DREARY-ROOM>
				    ,TINY-ROOM)
				   (T ,DREARY-ROOM)>>>
		  <TELL
%<TRAD "Dall'altra parte vedi una stanza illuminata." "You can see a lighted room at the other end."> CR>)
		 (T
		  <TELL
%<TRAD "Attraverso il buco della serratura non si vede luce." "No light can be seen through the keyhole."> CR>)>)
	  (<VERB? PUT>
	   <COND (<FSET? <PLID> ,OPENBIT>
		  <COND (<FIRST? <PKH ,PRSI T>>
			 <TELL %<TRAD "Il buco della serratura è ostruito." "The keyhole is blocked."> CR>)
			(<EQUAL? ,PRSO ,LETTER-OPENER ,KEY>
			 <COND (<FIRST? <SET KH <PKH ,PRSI>>>
				<TELL
%<TRAD "Da dietro la porta arriva un rumore leggero e da sotto si alza una nuvoletta di polvere." "There is a faint noise from behind the door and a small cloud of
dust rises from beneath it."> CR>
				<SET OBJ <FIRST? .KH>>
				<REMOVE .OBJ>
				<COND (,MUD-FLAG
				       <SETG MATOBJ .OBJ>)>
				<RFALSE>)>)
			(T %<TRAD '<TELL CTHE ,PRSO " non c'entra." CR> '<TELL "The " D ,PRSO " doesn't fit." CR>>)>)
		 (T <TELL %<TRAD "C'è di mezzo il coperchio." "The lid is in the way."> CR>)>)>>

<ROUTINE PLID-FCN ()
    <COND (<VERB? OPEN RAISE MOVE>
	   <COND (<FSET? ,PRSO ,OPENBIT>
		  <TELL <RANDOM-ELEMENT ,DUMMY> CR>)
		 (T <TELL %<TRAD "Ora il coperchio è aperto." "The lid is now open."> CR>)>
	   <FSET ,PRSO ,OPENBIT>)
	  (<VERB? CLOSE LOWER>
	   <COND (<FIRST? <COND (<EQUAL? ,HERE ,DREARY-ROOM>
				 ,KEYHOLE-2)
				(T ,KEYHOLE-1)>>
		  <TELL %<TRAD "Il buco della serratura è occupato." "The keyhole is occupied."> CR>)
		 (T
		  <TELL %<TRAD "Il coperchio copre il buco della serratura." "The lid covers the keyhole."> CR>
		  <FCLEAR ,PRSO ,OPENBIT>)>)
	  (<VERB? LOOK-BEHIND>
	   <TELL %<TRAD "Dietro il coperchio c'è un buco della serratura." "There's a keyhole behind the lid."> CR>)>>
	
<GLOBAL MUD-FLAG <>>

<GLOBAL MATOBJ <>>

<GLOBAL PUNLOCK-FLAG <>>

<GLOBAL PLOOK-FLAG <>>

<ROUTINE ROOM? (OBJ "AUX" NOBJ)
	 <REPEAT ()
		 <SET NOBJ <LOC .OBJ>>
		 <COND (<NOT .NOBJ> <RFALSE>)
		       (<EQUAL? .NOBJ ,WINNER> <RFALSE>)
		       (<EQUAL? .NOBJ ,ROOMS> <RETURN .OBJ>)>
		 <SET OBJ .NOBJ>>>

<ROUTINE PALANTIR ()
	 <COND (<VERB? LOOK-INSIDE>
		<PALANTIR-LOOK <COND (<EQUAL? ,PRSO ,PALANTIR-1>
				      ,PALANTIR-2)
				     (<EQUAL? ,PRSO ,PALANTIR-2>
				      ,PALANTIR-3)
				     (<EQUAL? ,PRSO ,PALANTIR-3>
				      ,PALANTIR-1)
				     (T ,PALANTIR-4)>>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Nel palantir c'è qualcosa di nebbioso. Forse se ci guardassi dentro..." "There is something misty in the sphere. Perhaps if you were to look
into it..."> CR>)
	       (<AND <VERB? TAKE> <==? ,PRSO ,PALANTIR-3>>
		<PUTP ,PRSO ,P?LDESC <>>
		<RFALSE>)>>

<ROUTINE DEAD-PALANTIR (RARG "AUX" P)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei dentro un'enorme sfera di cristallo piena di una sottile nebbia " "You are inside a huge crystalline sphere filled with thin ">
		<COND (<EQUAL? ,HERE ,DEAD-PALANTIR-1>
		       <SET P ,PALANTIR-1>
		       %<TRAD "rossa" "red">)
		      (<EQUAL? ,HERE ,DEAD-PALANTIR-2>
		       <SET P ,PALANTIR-2>
		       %<TRAD "blu" "blue">)
		      (T <SET P ,PALANTIR-3> %<TRAD "bianca" "white">)>
%<TRAD ". Verso ovest la nebbia diventa " " mist. The mist becomes ">
		<COND (<EQUAL? ,HERE ,DEAD-PALANTIR-1> %<TRAD "blu" "blue">)
		      (<EQUAL? ,HERE ,DEAD-PALANTIR-2> %<TRAD "bianca" "white">)
		      (T %<TRAD "nera" "black">)>
%<TRAD "." " to the west."> CR>
		<TELL %<TRAD "Ti sforzi di guardare fuori attraverso la nebbia... " "You strain to look out through the mist... "> CR>
		<COND (<FSET? .P ,TOUCHBIT>
		       <PALANTIR-LOOK .P T>)
		      (<EQUAL? .P ,PALANTIR-1>
		       <TELL
%<TRAD "Vedi una stanzetta con un cartello sulla parete, ma è troppo sfocato per leggerlo." "You see a small room with a sign on the wall, but it is too blurry to
read."> CR>)
		      (<EQUAL? .P ,PALANTIR-2>
		       <TELL
%<TRAD "Vedi una stanza grande e tetra, con una grande porta e un tavolo enorme. La nebbia ha uno strano bagliore." "You look out into a large, dreary room with a great door and a huge table.
There is an odd glow to the mist."> CR>)
		      (<EQUAL? .P ,PALANTIR-3>
		       <TELL
%<TRAD "Si intravede appena una strana stanza sfocata." "A strange blurry room is barely visible.">>
		       <COND (<AND <IN? ,SERPENT ,AQUARIUM> <PROB 25>>
			      <TELL
%<TRAD " Mentre guardi, una strana ombra sinuosa attraversa la nebbia." " An odd sinuous shadow crosses the mist as you look.">>)>
		       <CRLF>)>
		<RTRUE>)
	       (<AND <EQUAL? .RARG ,M-ENTER> <EQUAL? ,HERE ,DEAD-PALANTIR-4>>
		<TELL
%<TRAD "Segui un corridoio di nebbia nera fino a una stanza sferica dalle pareti nere." "You follow a corridor of black mist into a black walled spherical
room.">>
		<COND (<IN? ,GENIE ,PENTAGRAM-ROOM>
		       <TELL
%<TRAD " La stanza è vuota. Da fuori un volto enorme ti guarda dall'alto e ride sarcastico. Non sembra proprio che tu possa cavartela, stavolta!" " The room is empty. A huge face looks down on you from outside and
laughs sardonically. It doesn't look like you're getting out of this
predicament!"> CR>
		       <FINISH>)>
		<TELL
%<TRAD " Appena entri, dalla nebbia si materializza un volto enorme e orribile.| | «Cosa ti porta qui a disturbare la mia prigionia, viandante?» chiede. Non sentendo risposta, ti studia per un momento." " As you enter, a huge and horrible face materializes out of the
mist.|
|
\"What brings you here to trouble my imprisonment, wanderer?\"
it asks. Hearing no immediate answer, it studies you for a moment."> CR>

		<COND (<NOT <L? ,DEATHS 3>>
		       <TELL
%<TRAD "«Ancora tu! Comincia a diventare noioso. È chiaro che non mi sarai mai di grande aiuto. Più fortuna la prossima volta, o mirabile avventuriero.» Il volto sparisce e tutto diventa nero." "\"Not you again! This is getting tedious. You'll obviously never
be much help to me. Better luck next time, oh wondrous
adventurer.\" The face disappears and everything goes black."> CR>
		       <FINISH>)
		      (T
		       <TELL
%<TRAD "«Forse potrai essermi utile per riconquistare la libertà e andarmene da qui. Torna alla tua stolta impresa! Per questa volta non ti distruggerò. Chissà, magari un giorno mi ricambierai il favore.» Il volto svanisce e la nebbia comincia a vorticare. Quando si dirada, sei tornato nel mondo dei vivi." "\"Perhaps you may be of some use to me in gaining my freedom from
this place. Return to your foolish quest! I shall not destroy you
this time. Mayhap you will repay this favor in kind someday.\" The
face vanishes and the mist begins to swirl. When it clears you are
returned to the world of life."> CR>
		<SETG DEAD <>>
		<GOTO ,INSIDE-BARROW>
		;<GOTO ,INSIDE-BARROW <>>
		;<TELL CR "Inside the Barrow" CR>
		<RTRUE>)>)>>

<ROUTINE GLOBAL-PALANTIRS ()
	 <COND (<VERB? LOOK-INSIDE EXAMINE>
		<DEAD-PALANTIR ,M-LOOK>)
	       (<VERB? MUNG> <TELL %<TRAD "Il palantir è indistruttibile." "The sphere is unbreakable."> CR>)>>

<ROUTINE PALANTIR-LOOK (OBJ "OPTIONAL" (INSIDE? <>) "AUX" RM OHERE)
	 <COND (<EQUAL? .OBJ ,PALANTIR-4>
		<TELL
%<TRAD "Mentre scruti nel palantir, prende forma una strana visione... un volto enorme e spaventoso dagli occhi gialli. Il volto ti guarda come se aspettasse qualcosa." "As you peer into the sphere, a strange vision takes shape...a huge and
fearful face with yellow eyes. The face peers out at you expectantly."> CR>
		<RTRUE>)>
	 <SET RM <ROOM? .OBJ>>
	 <COND (<OR <NOT .RM> <NOT <LIT? .RM>>>
		<TELL %<TRAD "Vedi solo oscurità." "You see only darkness."> CR>)
	       (<OR <IN? .OBJ .RM> <SEE-INSIDE? <LOC .OBJ>>>
		<SET OHERE ,HERE>
		<COND (.INSIDE?
		       <TELL
%<TRAD "Mentre scruti attraverso la nebbia, prende forma la visione di una stanza enorme, dai colori strani..." "As you peer through the mist, a strangely colored vision of a
huge room takes shape..."> CR CR>)
		      (T
		       <TELL
%<TRAD "Mentre scruti nel palantir, prende forma la strana visione di una stanza lontana, che si vede con chiarezza...." "As you peer into the sphere, a strange vision takes shape of
a distant room, which can be described clearly...."> CR CR>)>
		<FSET .OBJ ,INVISIBLE>
		<GO&LOOK .RM>
		<COND (<EQUAL? .OHERE .RM>
		       <TELL
%<TRAD "Un avventuriero sbalordito sta fissando un palantir." "An astonished adventurer is staring into a crystal sphere."> CR>)>
		<FCLEAR .OBJ ,INVISIBLE>
		<COND (<NOT .INSIDE?>
		       <TELL
%<TRAD "La visione svanisce, e resta solo un comune palantir." "The vision fades, revealing only an ordinary crystal sphere."> CR>)>)
	       (T
		<TELL %<TRAD "Vedi solo oscurità." "You see only darkness."> CR>)>
	 T>

<ROUTINE PWINDOW-FCN ()
    <COND (<VERB? LOOK-INSIDE>
	   <SETG PLOOK-FLAG T>
	   <COND (<FSET? ,PDOOR ,OPENBIT>
		  <TELL %<TRAD "La porta è aperta, testone." "The door is open, dummy."> CR>)
		 (<EQUAL? ,HERE ,DREARY-ROOM>
		  <GO&LOOK ,TINY-ROOM>)
		 (T <GO&LOOK ,DREARY-ROOM>)>)
	  (<VERB? THROUGH>
	   <TELL %<TRAD "Forse se ti tagliassero a dadini...." "Perhaps if you were diced...."> CR>)>>

<ROUTINE PDOOR-FCN ("AUX" K)
    <COND (<AND <VERB? LOOK-UNDER> ,MUD-FLAG>
	   <TELL %<TRAD "La tovaglietta è sotto la porta." "The place mat is under the door."> CR>)
	  (<VERB? UNLOCK>
	   <COND (<EQUAL? ,PRSI ,KEY>
		  <COND (<AND <SET K <FIRST? <PLID ,KEYHOLE-1 ,KEYHOLE-2>>>
			      <NOT <EQUAL? .K ,KEY>>>
			 <TELL %<TRAD "Il buco della serratura è ostruito." "The keyhole is blocked."> CR>)
			(T
			 <TELL %<TRAD "Ora la porta non è più chiusa a chiave." "The door is now unlocked."> CR>
			 <SETG PUNLOCK-FLAG T>)>)
		 (<EQUAL? ,PRSI ,GOLD-KEY>
		  <TELL %<TRAD "Non entra nella serratura." "It doesn't fit the lock."> CR>)
		 (T <TELL %<TRAD "Con quello non si apre." "It can't be unlocked with that."> CR>)>)
	  (<VERB? LOCK>
	   <COND (<EQUAL? ,PRSI ,KEY>
		  <TELL %<TRAD "La porta è chiusa a chiave." "The door is locked."> CR>
		  <SETG PUNLOCK-FLAG <>>
		  T)
		 (<EQUAL? ,PRSI ,GOLD-KEY>
		  <TELL %<TRAD "Non entra nella serratura." "It doesn't fit the lock."> CR>)
		 (T <TELL %<TRAD "Con quello non si chiude a chiave." "It can't be locked with that."> CR>)>)
	  (<VERB? PUT-UNDER>
	   <COND (<EQUAL? ,PRSO ,ROBOT-LABEL>
		  <TELL
%<TRAD "Il foglio è piccolissimo e sparisce sotto la porta." "The paper is very small and vanishes under the door."> CR>
		  <MOVE ,PRSO <COND (<EQUAL? ,HERE ,TINY-ROOM> ,DREARY-ROOM)
				    (T ,TINY-ROOM)>>)
		 (<EQUAL? ,PRSO ,NEWSPAPER>
		  <TELL
%<TRAD "Il giornale si accartoccia e non passa sotto la porta." "The newspaper crumples up and won't go under the door."> CR>)>)
	  (<VERB? OPEN CLOSE>
	   <COND (,PUNLOCK-FLAG
		  <OPEN-CLOSE ,PRSO
		       %<TRAD "Ora la porta è aperta." "The door is now open.">
		       %<TRAD "Ora la porta è chiusa." "The door is now closed.">>)
		 (T <TELL %<TRAD "La porta è chiusa a chiave." "The door is locked."> CR>)>)>>
	
<ROUTINE PKEY-FCN ()
    <COND (<VERB? TURN>
	   <COND (,PUNLOCK-FLAG
		  <PERFORM ,V?LOCK ,PDOOR ,PRSO>)
		 (T
		  <PERFORM ,V?UNLOCK ,PDOOR ,PRSO>)>)>>
		
<ROUTINE PLACE-MAT-FCN ()
    <COND (<VERB? PUT-UNDER>
	   <COND (<EQUAL? ,PRSI ,PDOOR>
	          <TELL %<TRAD "La tovaglietta passa facilmente sotto la porta." "The place mat fits easily under the door."> CR>
	          <MOVE ,PRSO ,HERE>
	          <SETG MUD-FLAG T>)
		 (<EQUAL? ,PRSI ,WIZ-DOOR ,RIDDLE-DOOR ,CRYPT-DOOR>
	          <TELL %<TRAD "Sotto questa porta non c'è abbastanza spazio." "There's not enough room under this door."> CR>)>)
	  (<AND <VERB? TAKE MOVE> ,MATOBJ>
 	   <MOVE ,MATOBJ ,HERE>
	   %<TRAD '<TELL "Appena sposti la tovaglietta, " A ,MATOBJ " ne " <SP ,MATOBJ "cade" "cadono"> " sul pavimento." CR> '<TELL "As the place mat is moved, a "
		 D
		 ,MATOBJ
		 " falls from it and onto the floor." CR>>
	   <SETG MATOBJ <>>
	   <SETG MUD-FLAG <>>
	   <RTRUE>)>>

<ROUTINE WISH-FCN ()
	 <COND (<VERB? MAKE>
	        <COND (<AND <EQUAL? ,HERE ,WELL-BOTTOM>
			    <IN? ,COIN ,HERE>>
		       <TELL
%<TRAD "Una voce sussurra: «L'acqua fa andare il secchio.» Purtroppo esprimere desideri fa andare via la moneta...." "A whispering voice replies: \"Water makes the bucket go.\"
Unfortunately, wishing makes the coin go...."> CR>
		      <REMOVE ,COIN>)
		      (T
		       <TELL %<TRAD "Nessuno ti ascolta." "No one is listening."> CR>)>)>>

<ROUTINE WELL-FCN ()
    	<COND (<AND <FSET? ,PRSO ,TAKEBIT> <VERB? THROW PUT DROP>>
	       %<TRAD '<TELL CTHE ,PRSO " ora " <SP ,PRSO "si trova" "si trovano"> " sul fondo del pozzo." CR> '<TELL "The " D ,PRSO
		     " is now sitting at the bottom of the well." CR>>
	       <MOVE ,PRSO ,WELL-BOTTOM>)
	      (<VERB? CLIMB-UP CLIMB-DOWN CLIMB-FOO>
	       <TELL %<TRAD "Sul pozzo non ci si arrampica." "You can't climb the well."> CR>)>>

<GLOBAL MATCH-COUNT 6>

<ROUTINE MATCH-FCN ( "AUX" CNT)
	 <COND (<AND <VERB? LAMP-ON BURN> <EQUAL? ,PRSO ,MATCH>>
		<COND (<G? ,MATCH-COUNT 0>
		       <SETG MATCH-COUNT <- ,MATCH-COUNT 1>>)>
		<COND (<NOT <G? ,MATCH-COUNT 0>>
		       <TELL
			%<TRAD "Temo che tu abbia finito i fiammiferi." "I'm afraid you have run out of matches."> CR>)
		      (T
		       <FSET ,MATCH ,FLAMEBIT>
		       <FSET ,MATCH ,ONBIT>
		       <ENABLE <QUEUE I-MATCH 2>>
		       <TELL %<TRAD "Uno dei fiammiferi si accende." "One of the matches starts to burn."> CR>)>)
	       (<AND <VERB? LAMP-OFF> <FSET? ,MATCH ,FLAMEBIT>>
		<TELL %<TRAD "Il fiammifero è spento." "The match is out."> CR>
		<FCLEAR ,MATCH ,FLAMEBIT>
		<FCLEAR ,MATCH ,ONBIT>
		<QUEUE I-MATCH 0>
		T)
	       (<VERB? COUNT>
		<TELL %<TRAD "Hai " "You have ">>
		<SET CNT <- ,MATCH-COUNT 1>>
		<TELL N .CNT %<TRAD " fiammifer" " match">>
		<COND (<NOT <1? .CNT>> <TELL %<TRAD "i." "es.">>) (T <TELL %<TRAD "o." ".">>)>
		<CRLF>)
	       (<VERB? EXAMINE>
		<COND (<FSET? ,MATCH ,ONBIT>
		       <TELL %<TRAD "Un fiammifero è acceso." "A match is burning.">>)
		      (T
		       <TELL %<TRAD "Nessun fiammifero è acceso." "No match is burning.">>)>
		<CRLF>)>>

<ROUTINE I-MATCH ()
	 <TELL %<TRAD "Il fiammifero si è spento." "The match has gone out."> CR>
	 <FCLEAR ,MATCH ,FLAMEBIT>
	 <FCLEAR ,MATCH ,ONBIT>>


<GLOBAL LAMP-TABLE
	<TABLE 300
	       %<TRAD "La lanterna sembra un po' più fioca." "The lamp appears a bit dimmer.">
	       100
	       %<TRAD "Ora la lanterna è decisamente più fioca." "The lamp is definitely dimmer now.">
	       50
	       %<TRAD "La lanterna è quasi spenta." "The lamp is nearly out.">
	       0>>

<ROUTINE LANTERN ()
	 <COND (<AND <VERB? THROW> <==? ,PRSO ,LAMP>>
		<TELL
%<TRAD "La lanterna si è sfasciata sul pavimento e la luce si è spenta." "The lamp has smashed into the floor, and the light has gone out."> CR>
		<DISABLE <INT I-LANTERN>>
		<REMOVE ,LAMP>
		<MOVE ,BROKEN-LAMP ,HERE>)
	       (<VERB? LAMP-ON>
		<COND (<FSET? ,LAMP ,RMUNGBIT>
		       <TELL %<TRAD "Una lanterna esaurita non si accende." "A burned-out lamp won't light."> CR>)
		      (T
		       <ENABLE <INT I-LANTERN>>
		       <>)>)
	       (<VERB? LAMP-OFF>
		<COND (<FSET? ,LAMP ,RMUNGBIT>
		       <TELL %<TRAD "La lanterna è già esaurita." "The lamp has already burned out."> CR>)
		      (T
		       <DISABLE <INT I-LANTERN>>
		       <>)>)
	       (<VERB? EXAMINE>
		<COND (<FSET? ,LAMP ,RMUNGBIT>
		       <TELL %<TRAD "La lanterna è esaurita." "The lamp has burned out.">>)
		      (<FSET? ,LAMP ,ONBIT>
		       <TELL %<TRAD "La lanterna è accesa." "The lamp is on.">>)
		      (T
		       <TELL %<TRAD "La lanterna è spenta." "The lamp is turned off.">>)>
		<CRLF>)>>

<ROUTINE I-LANTERN ("AUX" TICK (TBL <VALUE LAMP-TABLE>))
	 <ENABLE <QUEUE I-LANTERN <SET TICK <GET .TBL 0>>>>
	 <LIGHT-INT ,LAMP .TBL .TICK>
	 <COND (<NOT <0? .TICK>>
		<SETG LAMP-TABLE <REST .TBL 4>>)>>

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

;<ROUTINE LIGHT-INT (OBJ INTNAM TBLNAM "AUX" (TBL <VALUE .TBLNAM>) TICK)
	 #DECL ((OBJ) OBJECT (TBLNAM INTNAM) ATOM (TBL) <PRIMTYPE VECTOR>
		(TICK) FIX)
	 <ENABLE <QUEUE .INTNAM <SET TICK <GET .TBL 0>>>>
	 <COND (<0? .TICK>
		<FSET .OBJ ,RMUNGBIT>
		<FCLEAR .OBJ ,ONBIT>)>
	 <COND (<OR <HELD? .OBJ> <IN? .OBJ ,HERE>>
		<COND (<0? .TICK>
		       <TELL
"I hope you have more light than from the " D .OBJ "." CR>)
		      (T
		       <TELL <GET .TBL 1> CR>)>)>
	 <COND (<NOT <0? .TICK>>
		<SETG .TBLNAM <REST .TBL 4>>)>
	 <RTRUE>>

;"Riddles"

<ROUTINE RIDDLE-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una stanza completamente spoglia. Nell'angolo nord-ovest c'è un'uscita verso il basso. A est c'è una grande porta di pietra " "This is a room which is bare on all sides. There is an exit down in
the northwest corner of the room. To the east is a great ">>
		<COND (<FSET? ,RIDDLE-DOOR ,OPENBIT>
		       <TELL %<TRAD "aperta" "open">>)
		      (T
		       <TELL %<TRAD "chiusa" "closed">>)>
		<TELL %<TRAD ". Sopra la porta sono scritte queste parole: «Nessuno passerà da questa porta senza risolvere questo indovinello:| |  Alto come una casa,|    tondo come una tazza,|      e tutti i cavalli del re|        non lo tirano su?»|" " door made of
stone. Above the stone, the following words are written: \"No man shall
pass this door without solving this riddle:|
|
  What is tall as a house,|
    round as a cup,|
      and all the king's horses|
        can't draw it up?\"|
">>)
	       (<EQUAL? .RARG ,M-BEG>
		<COND (<VERB? ANSWER SAY>
		       <COND (<FSET? ,RIDDLE-DOOR ,OPENBIT>
			      <RFALSE>)
			     (<OR <EQUAL? <GET ,P-LEXV ,P-CONT> ,W?WELL %<ITA ,W?POZZO>>
				  <EQUAL? <GET ,P-LEXV <+ ,P-CONT 2>> ,W?WELL %<ITA ,W?POZZO>>
				  %<ITA <EQUAL? <GET ,P-LEXV <+ ,P-CONT 4>> ,W?POZZO>>>	;"è un pozzo"
			      <TELL
%<TRAD "Si sente un tuono assordante e la porta di pietra si apre silenziosa, rivelando un passaggio." "There is a deafening clap of thunder and the stone door
quietly swings open to reveal a passageway beyond."> CR>
			      <SCORE-UPD 5>
			      <FSET ,RIDDLE-DOOR ,OPENBIT>)
			     (T
			      <TELL
%<TRAD "Dalla porta di pietra sembra arrivare una risata cupa." "A hollow laugh seems to come from the stone door."> CR>)>
		      <SETG P-CONT <>>
		      <SETG QUOTE-FLAG <>>
		      <RTRUE>)>)>>

<ROUTINE RIDDLE-DOOR-FCN ()
	 <COND (<VERB? OPEN>
		<COND (<FSET? ,RIDDLE-DOOR ,OPENBIT>
		       <TELL %<TRAD "È aperta!" "It is open!"> CR>)
		      (T
		       <TELL
%<TRAD "La porta si apre solo rispondendo all'indovinello." "The door can only be opened by answering the riddle."> CR>)>)
	       (<VERB? CLOSE>
		<COND (<FSET? ,RIDDLE-DOOR ,OPENBIT>
		       <TELL %<TRAD "Non se ne parla. La porta pesa parecchie tonnellate." "Not a chance. The door weighs many tons."> CR>)
		      (T
		       <TELL %<TRAD "È chiusa!" "It is closed!"> CR>)>)>>

<GLOBAL DUMMY
	<LTABLE %<TRAD "Guardati intorno." "Look around.">
	       %<TRAD "Pensi che non lo sia?" "You think it isn't?">
	       %<TRAD "Mi sa che l'hai già fatto." "I think you've already done that.">>>

<ROUTINE RIDDLE-PSEUDO ()
	 <COND (<VERB? EXAMINE>
		<TELL %<TRAD "Usa il comando «Guarda»." "Use the \"Look\" command."> CR>)>>

<ROUTINE MAGIC-ACTOR ("AUX" V)
	 <COND (,SPELL?
		<COND (<EQUAL? ,SPELL? ,S-FALL>
		       <COND (<OR <VERB? CLIMB-UP CLIMB-DOWN CROSS>
				  <AND <VERB? WALK>
				       <GETPT ,HERE ,P?DOWN>>>
			      <SET V <GETPT ,HERE ,P?GLOBAL>>
			      <COND (%<VERSION? (ZIP '<ZMEMQB ,BRIDGE .V <PTSIZE .V>>)
						 (T '<OBJLIST-MEMQ ,BRIDGE .V>)>
				     <JIGS-UP
%<TRAD "Ti senti attirato verso il bordo del ponte. Ti affacci di sotto. Ops, che goffo! Sei inciampato in qualcosa e sei caduto giù. Peccato." "You find yourself drawn toward the edge of the bridge. You peer over
the side. Oops, that was clumsy of you! You tripped on something and
fell in. Too bad.">>)
				    (<PROB 25>
				     <JIGS-UP
%<TRAD "Per qualche strana ragione sei inciampato nei tuoi stessi piedi, o forse in una corda invisibile tesa sul sentiero. La caduta sembra esserti stata fatale." "For some odd reason you have tripped on your own feet, or perhaps an
invisible cord stretched across the path. The resulting fall seems to
have done you in.">>)
				   (T
				    <TELL
%<TRAD "Sei appena inciampato in una corda invisibile, o forse nei tuoi stessi piedi. Ma oggi dev'essere il tuo giorno fortunato: sei riuscito a ritrovare l'equilibrio prima di una caduta che poteva essere fatale." "You just tripped on an invisible cord, or perhaps your own feet. But
this must be your lucky day, as you managed to regain your balance
before what could have been a fatal fall."> CR>)>)
			     (<VERB? BOARD>
			      %<TRAD '<TELL "Entri " NEL ,PRSO ", ma ne ricadi subito fuori, come se una mano invisibile avesse voluto rovesciarl" FIN ,PRSO "." CR> '<TELL
"You get in the " D ,PRSO " but you fall out again, almost as though
an invisible hand had tipped it over." CR>>)>)
		      (<EQUAL? ,SPELL? ,S-FLOAT>
		       <COND (<VERB? DIAGNOSE WAIT> <RFALSE>)
			     (<VERB? WALK>
<TELL %<TRAD "Immagino che tu voglia farlo sbattendo le braccia?" "I suppose you plan to do that by flapping your arms?"> CR>)
			     (<VERB? DROP>
			      <MOVE ,PRSO ,HERE>
			      %<TRAD '<TELL CTHE ,PRSO " " <SP ,PRSO "cade" "cadono"> " a terra." CR> '<TELL
"The " D ,PRSO " drops to the ground." CR>>)
			     (<AND <VERB? TAKE> <IN? ,PRSO ,HERE>>
			      <TELL
%<TRAD "Non ci arrivi! È per terra." "You can't reach that! It's on the ground."> CR>)>)
		      (<EQUAL? ,SPELL? ,S-FREEZE>
		       <COND (<VERB? DIAGNOSE WAIT> <RFALSE>)
			     (T
			      <TELL
%<TRAD "Sei congelato. Tanto vale aspettare che passi, perché in questo stato non puoi fare nient'altro." "You are frozen solid. You might as well wait it out, because you
can't do anything else in this state."> CR>)>)
		      (<AND <EQUAL? ,SPELL? ,S-FENCE>
			    <VERB? WALK>>
		       <TELL
%<TRAD "Un recinto invisibile di energia magica ti sbarra la strada." "An invisible fence of magical force bars your way."> CR>
		       <RTRUE>)
		      (<AND <EQUAL? ,SPELL? ,S-FIERCE>
			    <SET V <INFESTED? ,HERE>>>
		       <COND (<VERB? ATTACK MUNG> <RFALSE>)
			     (T
			      <FORCE-FIGHT .V>
			      <RTRUE>)>)
		      (<AND <EQUAL? ,SPELL? ,S-FERMENT>
			    <VERB? WALK>
			    <IN? ,WINNER ,HERE>>
		       <TELL
%<TRAD "Ops, sembri un po' malfermo sulle gambe... Non sono sicuro che tu sia arrivato dove volevi." "Oops, you seem a little unsteady... I'm not sure you got where
you intended going."> CR CR>
		       <RANDOM-WALK>)
		      (<AND <EQUAL? ,SPELL? ,S-FEAR>
			    <SET V <INFESTED? ,HERE>>>
		       %<TRAD '<TELL "All'improvviso ti assale la paura! Qui dentro c'è " A .V "! Forse ce l'ha con te! "> '<TELL
"All at once, you are overcome by fear! There's is a " D .V " in here!
Maybe it's after you! ">>
		       <COND (<FSET? <LOC ,WINNER> ,VEHBIT>
			      <TELL
%<TRAD "Ti rannicchi in un angolo, terrorizzato." "You huddle in the corner, terrified."> CR>)
			     (T
			      <TELL
%<TRAD "Scappi dalla stanza urlando di terrore!" "You run from the room screaming in terror!"> CR CR>
			      <RANDOM-WALK>)>)>)>>

<ROUTINE RANDOM-WALK ("AUX" P TX L S (D <>))
	 <SET P 0>
	 <REPEAT ()
		 <COND (<L? <SET P <NEXTP ,HERE .P>> ,LOW-DIRECTION>
			<COND (.D
			       <SET S ,SPELL?>
			       <SETG SPELL? <>>
			       <SETG WINNER ,ADVENTURER>
			       <MOVE ,WINNER ,HERE>
			       <DO-WALK .D>
			       <SETG SPELL? .S>)>
			<RETURN>)
		       (T
			<SET TX <GETPT ,HERE .P>>
			<SET L <PTSIZE .TX>>
			<COND (<OR <EQUAL? .L ,UEXIT>
				   <AND <EQUAL? .L ,CEXIT>
					<VALUE <GETB .TX ,CEXITFLAG>>>
				   <AND <EQUAL? .L ,DEXIT>
					<FSET? <GET/B .TX ,DEXITOBJ> ,OPENBIT>>>
			       <COND (<NOT .D> <SET D .P>)
				     (<PROB 50> <SET D .P>)>)>)>>>

<ROUTINE FORCE-FIGHT (V "AUX" W)
	 <COND (<NOT <SET W <FIND-IN ,ADVENTURER ,WEAPONBIT>>>
		<SET W ,HANDS>)>
	 %<TRAD '<TELL "Ti prende una furia irresistibile e attacchi invece " THE .V "." CR> '<TELL
"You are maddened by an overwhelming ferocity, and attack the "
D .V " instead." CR>>
	 <PERFORM ,V?ATTACK .V .W>>

\

"SUBTITLE DIAMOND MAZE"

<GLOBAL DIAMOND-SOLVE <>> ;"T if solved"

<GLOBAL DIAMOND-COUNT 0>  ;"count of current progress"
<GLOBAL DIAMOND-MOVES 0>  ;"count of moves since progressed"
<GLOBAL DIAMOND-BASE 0>	  ;"count of maximum progress ever"

<GLOBAL DWDESCS
	<TABLE %<TRAD "buia" "dark">
	       %<TRAD "fioca e tremolante" "flickering dimly">
	       %<TRAD "debolmente luminosa" "dimly glowing">
	       %<TRAD "luminosa" "glowing">
	       %<TRAD "molto luminosa" "glowing brightly">>>

<ROUTINE DWINDOW-DESC ()
	 <TELL
%<TRAD "Sul pavimento c'è una minuscola finestra a forma di diamante, " "On the floor is a very small diamond shaped window which is ">>
	 <COND (,DIAMOND-SOLVE <TELL %<TRAD "serenamente luminosa" "glowing serenely">>)
	       (T <TELL <GET ,DWDESCS ,DIAMOND-COUNT>>)>
	 <TELL %<TRAD "." "."> CR>>

<ROUTINE DWINDOW-FCN ()
	 <COND (<VERB? TAKE>
		<TELL
%<TRAD "La finestra fa parte integrante del pavimento." "The window is an integral part of the floor."> CR>)
	       (<VERB? MUNG>
		<TELL
%<TRAD "La finestra è dura come il diamante e non si può rompere." "The window is diamond-hard and cannot be broken."> CR>)
	       (<VERB? EXAMINE LOOK-INSIDE>
		<DWINDOW-DESC>)>>

<ROUTINE DIAMOND-MOTION (RARG "AUX" DC DIR RM)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una stanza con pareti dagli angoli strani e passaggi in tutte le direzioni. Le pareti sono fatte di una sostanza vetrosa." "This is a room with oddly angled walls and passages in all directions.
The walls are made of some glassy substance."> CR>
		<COND (<EQUAL? ,HERE ,DIAMOND-5>
		       <TELL
%<TRAD "Una scalinata di marmo sale verso l'alto." "A marble stairway leads upward.">>
		       <COND (,DIAMOND-SOLVE
			      <TELL
%<TRAD " In fondo alla scalinata il pavimento si è abbassato, rivelando un passaggio segreto che scende in un buio assoluto." " The floor has swung down at the end of the stairway to reveal a secret
passage leading down into unrelieved darkness.">>)>
		       <CRLF>)
		      (T <DWINDOW-DESC>)>
		<RTRUE>)
	       (<EQUAL? .RARG ,M-FLASH> <DWINDOW-DESC> <RTRUE>)
	       (<AND <EQUAL? .RARG ,M-BEG>
		     <VERB? WALK>
		     <NOT ,DIAMOND-SOLVE>>
		<COND (<OR <EQUAL? ,HERE ,DIAMOND-2 ,DIAMOND-4>
			   <EQUAL? ,HERE ,DIAMOND-6 ,DIAMOND-8>>
		       <SET DIR <GET ,DIDIRS <- ,DIAMOND-COUNT 1>>>
		       <COND (<EQUAL? ,PRSO .DIR>
			      <SETG DIAMOND-COUNT <+ ,DIAMOND-COUNT 1>>
			      <COND (<G? ,DIAMOND-COUNT ,DIAMOND-BASE>
				     <SETG DIAMOND-BASE ,DIAMOND-COUNT>
				     <SETG DIAMOND-MOVES 0>)>
			      <COND (<EQUAL? ,DIAMOND-COUNT 5>
				     <TELL
%<TRAD "Senti uno strano cigolio arrugginito che riecheggia in lontananza." "You hear a strange rusty squeal echoing in the distance."> CR>
				     <FCLEAR ,DIAMOND-5 ,TOUCHBIT>
				     <SCORE-UPD 5>
				     <SETG DIAMOND-SOLVE T>)>
			      <COND (<EQUAL? ,HERE ,DIAMOND-2>
				     <SET DIR ,DIAMOND-4>)
				    (<EQUAL? ,HERE ,DIAMOND-4>
				     <SET DIR ,DIAMOND-8>)
				    (<EQUAL? ,HERE ,DIAMOND-8>
				     <SET DIR ,DIAMOND-6>)
				    (<EQUAL? ,HERE ,DIAMOND-6>
				     <SET DIR ,DIAMOND-2>)>
			      <GOTO .DIR>)
			     (T
			      <DIAMOND-LOSS>)>
		       <RTRUE>)
		      (<AND <EQUAL? ,HERE ,DIAMOND-5>
			    <EQUAL? ,PRSO ,P?UP>>
		       <RFALSE>)
		      (T
		       <SETG DIAMOND-COUNT 0>
		       <COND (<PROB 33>
			      <TELL
%<TRAD "Da quella parte non si può andare." "There is no way to go in that direction."> CR>
			      <RTRUE>)
			     (<PROB 25>
			      <DIAMOND-LOSS>
			      <RTRUE>)
			     (T
			      <SETG DIAMOND-COUNT 1>
			      <COND (<G? ,DIAMOND-COUNT ,DIAMOND-BASE>
				     <SETG DIAMOND-BASE ,DIAMOND-COUNT>
				     <SETG DIAMOND-MOVES 0>)>
			      <SET RM <GET ,DIAMOND-ROOMS
					   <- <RANDOM 4> 1>>>
			      <COND (<FSET? ,BAT ,INVISIBLE>
				     <FCLEAR ,BAT ,INVISIBLE>
				     <MOVE ,BAT .RM>)>
			      <GOTO .RM>
			      <RTRUE>)>)>)>>

<ROUTINE DIAMOND-LOSS ()
	 <SETG DIAMOND-MOVES <+ ,DIAMOND-MOVES 1>>
	 <COND (<EQUAL? ,DIAMOND-MOVES 20>
		<TELL
%<TRAD "Mentre ti agiti nel labirinto, la voce divertita dello Stregone ti schernisce: «Sciocco! Di questo passo non arriverai mai oltre " "As you thrash about in the maze, the mirthful voice of the Wizard
taunts you: \"Fool! You'll never get past ">>
		<TELL <GET ,BASES ,DIAMOND-BASE>>
		<TELL %<TRAD " base!»" " base at this rate!\""> CR>)>
	 <GOTO <GET ,DIAMOND-ROOMS <+ 3 <RANDOM 5>>>>>

<GLOBAL BASES <TABLE %<TRAD "la prima" "first"> %<TRAD "la prima" "first"> %<TRAD "la prima" "first"> %<TRAD "la seconda" "second"> %<TRAD "la terza" "third"> %<TRAD "la casa" "home">>>

<GLOBAL DIAMOND-ROOMS
	<TABLE DIAMOND-2 DIAMOND-4 DIAMOND-6 DIAMOND-8
	       DIAMOND-1 DIAMOND-3 DIAMOND-5 DIAMOND-7 DIAMOND-9>>

<GLOBAL DIDIRS <TABLE P?SE P?NE P?NW P?SW>>

\

"SUBTITLE CERBERUS"

<GLOBAL CERBERUS-LEASHED <>>

<ROUTINE CERBERUS-FCN ()
	 <COND (<AND <VERB? WAVE RUB RAISE> <EQUAL? ,PRSO ,WAND>>
		<TELL %<TRAD "Il cane sembra perplesso." "The dog looks puzzled."> CR>
		<RFALSE>)
	       (<AND ,WAND-ON <VERB? SAY INCANT>> <RFALSE>)
	       (<HELLO? ,CERBERUS>
		<COND (,CERBERUS-LEASHED <TELL %<TRAD "«Bau! Bau! Bau!»" "\"Arf! Arf! Arf!\""> CR>)
		      (T <TELL %<TRAD "«Grrrr!»" "\"Grrrr!\""> CR>)>)
	       (<VERB? ATTACK MUNG STAB>
		<COND (,CERBERUS-LEASHED
		       <REMOVE ,CERBERUS>
		       <TELL
%<TRAD "Con un sommesso latrato deluso, la creatura spira. I suoi sei occhi ti guardano con rimprovero. Morendo, si dissolve in un mucchietto di polvere che il vento disperde nel nulla." "With a quiet bark of disappointment, the creature expires.
Its six eyes look at you reproachfully. As it dies, it collapses
into a small pile of dust which blows away into nothing."> CR>)
		      (<PROB 50>
		       <JIGS-UP
%<TRAD "La creatura canina cerca di morderti con ferocia, e ci riesce. La tua testa, a quanto pare, è solo un bocconcino per la povera bestia, che dopo ha fame esattamente come prima." "The dog-thing snaps at you viciously, and succeeds. Your head, it seems,
is only a small mouthful for the poor animal, who is just as hungry
afterward.">>)
		      (T
		       <TELL
%<TRAD "La creatura canina, impazzita, cerca di morderti con ferocia." "The maddened dog-thing snaps viciously at you."> CR>)>)
	       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,COLLAR>>
		<MOVE ,COLLAR ,CERBERUS>
		<FSET ,COLLAR ,NDESCBIT>
		<FSET ,COLLAR ,TRYTAKEBIT>
		<PUTP ,CERBERUS ,P?LDESC
%<TRAD "Qui c'è un cane a tre teste che sorride con aria ebete e scodinzola. Porta un enorme collare da cane." "An insipidly grinning three-headed dog is wagging its tail here.
It is wearing a huge dog collar.">>
		<SETG CERBERUS-LEASHED T>
		<TELL
%<TRAD "La creatura uggiola felice, poi la testa centrale ti lecca la faccia (più o meno come essere lavati con una spugna di carta vetrata). Le altre due teste si guardano intorno, come se al mostro fosse venuto un improvviso bisogno di trovare un paio di pantofole. La sua enorme coda scodinzola entusiasta, spazzando via i sassi e quasi buttandoti per terra con lo spostamento d'aria." "The creature whines happily, then the center head
licks your face (which is roughly like experiencing a sandpaper
washcloth). The other two heads look about, as though the
monster felt a sudden need to find a pair of slippers somewhere.
Its huge tail wags enthusiastically, knocking small rocks
around and almost blowing you over from the breeze it creates."> CR>)
	       (<VERB? ENCHANT>
		<COND (<EQUAL? ,SPELL-USED ,W?FLOAT>
		       <SETG SPELL-HANDLED? T>
		       <TELL
%<TRAD "Per un attimo l'enorme cane si solleva di un paio di centimetri da terra." "The huge dog rises about an inch off the ground, for a moment."> CR>)
		      (<EQUAL? ,SPELL-USED ,W?FIERCE>
		       <SETG SPELL-HANDLED? T>
		       <JIGS-UP
%<TRAD "Cerbero ti fa a brandelli! Che ferocia!" "Cerberus tears you limb from limb! What ferocity!">>)
		      (<EQUAL? ,SPELL-USED ,W?FEEBLE>
		       <TELL
%<TRAD "Che effetto! Ora ha la forza di un solo elefante, invece che di dieci!" "What an effect! He now has the strength of just one elephant, rather
than ten!"> CR>)>)
	       (<NOT ,CERBERUS-LEASHED>
		<TELL %<TRAD "Il cane a tre teste cerca di morderti con ferocia!" "The three-headed dog snaps at you viciously!"> CR>)
	       (<AND ,CERBERUS-LEASHED <VERB? RUB>>
		<TELL
%<TRAD "Ora il cane è pazzo di gioia: sbava dappertutto e uggiola con incontenibile felicità canina." "The dog is now insanely happy, slobbering all over the place and
whining with uncontained doggish joy."> CR>)>>

<ROUTINE COLLAR-FCN ()
	 <COND (<AND <VERB? TAKE> ,CERBERUS-LEASHED>
		<JIGS-UP
%<TRAD "Non è stata una grande idea. La creatura si divertiva a fare il tuo animale da compagnia. Appena slacci il collare, il mostro deluso comincia a ringhiare, e poi le sue tre bocche irte di zanne ti riducono in tanti piccoli croccantini per cani." "That wasn't such a good idea. The creature was enjoying being your pet.
As you unfasten the collar, the disappointed monster hound begins to growl,
and then its three fang-crammed mouths rend you into little doggy biscuits.">>)
	       (<AND <VERB? ENCHANT> <EQUAL? ,SPELL-USED ,W?FLOAT>>
		<PERFORM ,V?ENCHANT ,CERBERUS>
		<RTRUE>)>>

\

"SUBTITLE DRAGON AND GLACIER"

<GLOBAL ICE-MELTED <>>

<ROUTINE GLACIER-FCN ()
	 <COND (<VERB? MELT>
		<TELL
%<TRAD "È un grosso ghiacciaio: ti servirà un bel po' di calore." "This is a big glacier; you'll need a lot of heat."> CR>)>>

<ROUTINE GLACIER-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una grande sala di lava antica, levigata nel tempo dal movimento di un ghiacciaio. Un ampio passaggio esce a est e un condotto lavico che sale si apre in cima a un ammasso di rocce crollate." "This is a large hall of ancient lava, since worn smooth by the movement
of a glacier. A large passage exits to the east and an upward lava tube
is at the top of a jumble of fallen rocks."> CR>
		<COND (,ICE-MELTED
		       <TELL
%<TRAD "Un passaggio umido e bruciacchiato porta a ovest. È ancora in parte pieno di vapore." "A damp and scorched passage leads west. It is still partly full of
steam."> CR>)>
		<RTRUE>)>>

<ROUTINE DRAGON-FCN ()
	 <ENABLE <QUEUE I-DRAGON -1>>
	 <COND (<HELLO? ,DRAGON>
		<TELL
%<TRAD "Il drago sembra divertito. Parla con una voce così profonda che la senti più che udirla, ma la lingua ti è sconosciuta. Ti senti quasi ipnotizzato." "The dragon looks amused. He speaks in a voice so deep you feel it
rather than hear it, but the tongue is unknown to you. You find
yourself almost hypnotized."> CR>
		<SETG DRAGON-ANGER <+ ,DRAGON-ANGER 2>>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Si gira e ti guarda a sua volta, con i suoi occhi da gatto che brillano gialli nella penombra. Cominci a sentirti debole e distogli subito lo sguardo." "He turns and looks back at you, his cat's eyes yellow in the gloom.
You start to feel weak, and quickly turn away."> CR>
		<SETG DRAGON-ANGER <+ ,DRAGON-ANGER 1>>)
	       (<VERB? ATTACK MUNG KICK LAMP-ON>
		<COND (<OR <VERB? LAMP-ON>
			   <AND <VERB? ATTACK> <NOT ,PRSI>>>
		       <TELL
%<TRAD "A mani nude? Dubito che il drago se ne sia anche solo accorto." "With your bare hands? I doubt the dragon even noticed."> CR>)
		      (T
		<TELL <RANDOM-ELEMENT ,DRAGON-ATTACKS> CR>)>
		<SETG DRAGON-ANGER <+ ,DRAGON-ANGER 4>>)
	       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,DRAGON>>
		<SETG DRAGON-ANGER <+ ,DRAGON-ANGER 1>>
		<COND (<GETPT ,PRSO ,P?VALUE>
		       <MOVE ,PRSO ,CHEST>
		       <TELL
%<TRAD "Il drago apprezza il tuo regalo, si scusa per un momento e torna senza." "The dragon is pleased by your gift, excuses himself for a moment,
and returns without it."> CR>)
		      (<BOMB? ,PRSO>
		       <SETG DRAGON-ANGER <+ ,DRAGON-ANGER 2>>
		       <REMOVE ,BRICK>
		       <TELL
%<TRAD "Il drago avvolge la bomba con la sua lunga lingua rossa e la inghiotte educatamente. Qualche istante dopo fa un rutto e dalle narici gli escono volute di fumo." "The dragon snakes his long red tongue around the bomb and politely
swallows it. A few moments later he belches and smoke curls out of
his nostrils."> CR>)
		      (T
		       <TELL %<TRAD "Il drago rifiuta il tuo regalo." "The dragon refuses your gift."> CR>)>)
	       (<AND <VERB? WALK>
		     <EQUAL? ,HERE ,DRAGON-ROOM>
		     <EQUAL? ,PRSO ,P?NORTH>>
		<SETG DRAGON-ANGER <+ ,DRAGON-ANGER 3>>
		<TELL
%<TRAD "Il drago allunga un artiglio, sorride (tutti i suoi denti affilati come spade luccicano nella luce) e ti sbarra la strada." "The dragon puts out a claw, grins (all of his sword-sharp teeth
glinting in the light), and blocks your way."> CR>)>>

<GLOBAL DRAGON-ANGER 0>

<GLOBAL DRAGON-ATTACKS
        <LTABLE
%<TRAD "La pelle del drago è dura come l'acciaio, ma sei riuscito a infastidirlo un po'. Ti guarda come se stesse decidendo se mangiarti o no." "Dragon hide is tough as steel, but you have succeeded in annoying him
a bit. He looks at you as if deciding whether or not to eat you.">
%<TRAD "Questo ha attirato la sua attenzione. Ti fissa con aria minacciosa." "That captured his interest. He stares at you balefully.">
%<TRAD "Il drago è sorpreso e incuriosito (per il momento)." "The dragon is surprised and interested (for the moment).">
%<TRAD "L'hai fatto arrabbiare parecchio. Ora faresti bene a stare molto attento." "You've made him rather angry. You had better be very careful now.">
%<TRAD "Non gli hai fatto niente, ma volge verso di te i suoi occhi gialli e fumosi, e sospira." "That did no damage, but he turns his smoky yellow eyes in your direction
and sighs.">>>

<ROUTINE HELLO? (WHO)
	 <COND (<OR <EQUAL? ,WINNER .WHO>
		    <VERB? TELL ANSWER REPLY SAY HELLO INCANT>>
		<COND (<VERB? TELL ANSWER SAY INCANT REPLY>
		       <SETG P-CONT <>>
		       <SETG QUOTE-FLAG <>>)>
		<RTRUE>)>>

<ROUTINE FIND-TARGET (TARGET "AUX" P TX L ROOM)
	 <COND (<IN? .TARGET ,HERE> ,HERE)
	       (T
		<SET P 0>
		<REPEAT ()
			<COND (<0? <SET P <NEXTP ,HERE .P>>>
			       <RETURN <>>)
			      (<NOT <L? .P ,LOW-DIRECTION>>
			       <SET TX <GETPT ,HERE .P>>
			       <SET L <PTSIZE .TX>>
			       <COND (<EQUAL? .L ,UEXIT ,CEXIT ,DEXIT>
				      <SET ROOM <GET/B .TX ,REXIT>>
				      <COND (<IN? .TARGET .ROOM>
					     <RETURN .ROOM>)>)>)>>)>>

<GLOBAL OLD-HERE DRAGON-ROOM>

<ROUTINE I-DRAGON ("AUX" ROOM)
	 <COND (<G? ,DRAGON-ANGER 6>
		<TELL
%<TRAD "Il drago si stanca di questo gioco. Con uno sbadiglio quasi annoiato, apre la bocca e " "The dragon tires of this game. With an almost bored yawn, he opens his
mouth and ">>
		<COND (<EQUAL? ,SPELL? ,S-FIREPROOF>
		       <TELL
%<TRAD "ti investe con un gran getto di fuoco, che però ti scivola addosso senza farti niente." "blasts you with a great gout of fire, but it washes over you
harmlessly."> CR>)
		      (T
		       <DRAGON-LEAVES>
		       <JIGS-UP
%<TRAD "ti incenerisce con una vampata di fuoco di drago incandescente." "incinerates you in a blast of white-hot dragon fire.">>)>)
	       (<AND <IN? ,WINNER ,DRAGON-ROOM>
		     <NOT <IN? ,DRAGON ,DRAGON-ROOM>>>
		<MOVE ,DRAGON ,DRAGON-ROOM>
		<TELL
%<TRAD "Il drago torna sui suoi passi e si lancia nella stanza, furioso per il tuo tentativo di sgattaiolargli davanti. I suoi occhi brillano di una rabbia incandescente." "The dragon doubles back and charges into the room, maddened by your
attempt to sneak past him. His eyes glow with a white heat of anger."> CR>
		<COND (<EQUAL? ,SPELL? ,S-FIREPROOF>
		       <JIGS-UP
%<TRAD "Un'enorme palla di fuoco ti avvolge, ma non senti nemmeno il calore. Il drago è perplesso, ma non tanto da non stritolarti fra le fauci." "A huge ball of flame envelops you, but you don't even feel the heat.
The dragon is puzzled, but not too puzzled to crush you in his jaws.">>)
		      (T
		       <JIGS-UP
%<TRAD "Peggio per te: apre la bocca, ne esce un gran getto di fiamme e ti consuma all'istante." "Worse for you, his mouth opens and a great gout of flame puffs out
and consumes you on the spot.">>)>)
	       (<NOT <G? ,DRAGON-ANGER 0>>
		<COND (<AND <PROB 50>
			    <IN? ,DRAGON ,HERE>>
		       <TELL %<TRAD "Il drago sembra annoiato." "The dragon looks bored."> CR>)
		      (T
		       <DRAGON-LEAVES>
		       <COND (<EQUAL? ,HERE ,GLACIER-ROOM>
			      <TELL
%<TRAD "Il drago non c'è più. Dev'essersi stancato di te." "The dragon is no longer around. He must have become bored with you."> CR>)
			     (<EQUAL? ,HERE ,OLD-HERE>
			      <TELL
%<TRAD "Il drago sembra aver perso interesse per te." "The dragon seems to have lost interest in you.">>
			      <COND (<EQUAL? ,OLD-HERE ,DRAGON-ROOM> <CRLF>)
				    (T <TELL %<TRAD " Se ne va gironzolando." " He wanders off."> CR>)>)>)>)
	       (T
		<SET ROOM <FIND-TARGET ,WINNER>>
		<COND (<NOT .ROOM>
		       <COND (<PROB 25> <DRAGON-LEAVES>)>)
		      (<OR <EQUAL? .ROOM ,CAROUSEL-ROOM ,TINY-ROOM>
			   <EQUAL? .ROOM ,RAVINE-LEDGE ,FRESCO-ROOM>>
		       <COND (<PROB 25> <DRAGON-LEAVES>)>
		       <TELL %<TRAD "Il drago non ti seguirà oltre." "The dragon will follow no further."> CR>)
		      (<EQUAL? .ROOM ,GLACIER-ROOM>
		       <TELL CR
%<TRAD "Appena entra, il drago vede il suo riflesso sulla superficie gelata del ghiacciaio, in fondo verso ovest. Si infuria: c'è un altro drago lì, dietro quel vetro, pensa! I draghi sono intelligenti ma a volte ingenui, e questo non ha mai visto il ghiaccio. Si alza in tutta la sua altezza per sfidare l'intruso nel suo territorio. Lancia un ruggito di sfida! L'intruso risponde! Il drago prende un gran respiro e dalla bocca gli esce un'enorme fiammata. Le fiamme investono il ghiaccio, che si scioglie rapidamente, liberando torrenti d'acqua e un'enorme nuvola di vapore! Riesci ad arrampicarti su una piccola cengia, ma il drago è terrorizzato! Un'ondata gli finisce dritta in gola! Si sente un'esplosione soffocata e il drago, con un'espressione perplessa sul muso, muore. L'acqua lo trascina via.| | Quando la piena si ritira, scendi con cautela. Del drago non c'è più traccia, ma lo scioglimento del ghiaccio ha rivelato un passaggio verso ovest." "As the dragon enters, he sees his reflection on the icy surface of the
glacier at its western end. He becomes enraged: There is another dragon here,
behind that glass, he thinks! Dragons are smart, but sometimes naive, and
this one has never seen ice before. He rears up to his full height to
challenge this intruder into his territory. He roars a challenge! The
intruder responds! The dragon takes a deep breath, and out of his mouth
pours a massive gout of flame. It washes over the ice, which melts rapidly,
sending out torrents of water and a huge cloud of steam! You manage to clamber
up to a small shelf, but the dragon is terrified! A huge splash goes down his
throat! There is a muffled explosion and the dragon, a puzzled expression on
his face, dies. He is carried away by the water.|
|
When the flood recedes you climb gingerly down. While no trace of
the dragon can be found, the melting of the ice has revealed a passage
leading west."> CR>
		       <REMOVE ,DRAGON>
		       <REMOVE ,ICE>
		       <MOVE ,DEAD-DRAGON ,DEEP-FORD>
		       <DISABLE <INT I-DRAGON>>
		       <SCORE-UPD 5>
		       <SETG ICE-MELTED T>)
		      (T
		       <COND (<NOT <EQUAL? .ROOM ,OLD-HERE>>
			      <MOVE ,DRAGON .ROOM>
			      <TELL
%<TRAD "Il drago ti segue, un po' per curiosità e un po' per rabbia." "The dragon follows you, out of mingled curiosity and anger."> CR>)
			     (T
			      <TELL
%<TRAD "Il drago continua a osservarti attentamente." "The dragon continues to watch you carefully."> CR>)>
		       <COND (<NOT <G? ,DRAGON-ANGER 0>>
			      <SETG DRAGON-ANGER 0>
			      <DISABLE <INT I-DRAGON>>)>)>)>
	 <SETG OLD-HERE <LOC ,DRAGON>>
	 <SETG DRAGON-ANGER <- ,DRAGON-ANGER 2>>
	 <COND (<L? ,DRAGON-ANGER 0> <SETG DRAGON-ANGER 0>)>
	 T>

<ROUTINE DRAGON-LEAVES ()
	 <COND (<NOT <LOC ,DEAD-DRAGON>>
		<MOVE ,DRAGON ,DRAGON-ROOM>
		<SETG DRAGON-ANGER 0>
		<DISABLE <INT I-DRAGON>>)>>

<ROUTINE I-GARDEN ()
	 <COND (<OR <EQUAL? ,HERE ,GARDEN-NORTH ,GAZEBO-ROOM>
		    <EQUAL? ,HERE ,TOPIARY-ROOM ,FORMAL-GARDEN>>
		<COND (<AND <IN? ,UNICORN ,GARDEN-NORTH>
			    <PROB 33>>
		       <REMOVE ,UNICORN>
		       <COND (<NOT <EQUAL? ,HERE ,TOPIARY-ROOM>>
			      <TELL %<TRAD "L'unicorno si allontana con un balzo leggero." "The unicorn bounds lightly away."> CR>)>)
		      (<AND <IN? ,PRINCESS ,DRAGON-LAIR>
			    <NOT <IN? ,UNICORN ,GARDEN-NORTH>>
			    <PROB 25>
			    <NOT <EQUAL? ,HERE ,TOPIARY-ROOM>>>
		       <COND (,UNICORN-FRIGHTENED
			      <SETG UNICORN-FRIGHTENED <>>
			      <RFALSE>)>
		       <MOVE ,UNICORN ,GARDEN-NORTH>
		       <COND (<EQUAL? ,HERE ,GARDEN-NORTH>
			      <TELL <RANDOM-ELEMENT ,UNICORN-MSGS> CR>)
			     (T <TELL
%<TRAD "All'estremità nord del giardino un unicorno bruca tranquillo l'erba. Ha qualcosa appeso al collo." "A unicorn is peacefully cropping grass at the north end of the garden.
There is something hanging around its neck."> CR>)>)
		      (<EQUAL? ,HERE ,TOPIARY-ROOM>
		       <COND (<AND <NOT ,TOPIARY-MOVED> <PROB 12>>
			      <SETG TOPIARY-MOVED T>
			      <TELL
%<TRAD "Ti guardi intorno e, stranamente, gli animali delle siepi sembrano aver cambiato leggermente posizione." "You look around, and strangely, the topiary animals seem to have
changed position slightly."> CR>)
			     (<AND ,TOPIARY-MOVED
				   <NOT ,TOPIARY-NEAR>
				   <PROB 8>>
			      <SETG TOPIARY-NEAR T>
			      <TELL
%<TRAD "Gli animali delle siepi sembrano stringersi intorno a te. Ti giri e sono vicinissimi. Sembra che ti guardino con un ghigno." "The topiary animals seem to close in on you. You turn and they are
very close. They seem to be leering at you."> CR>)
			     (<AND ,TOPIARY-NEAR <PROB 4>>
			      <SETG TOPIARY-MOVED <>>
			      <SETG TOPIARY-NEAR <>>
			      <JIGS-UP
%<TRAD "Gli animali delle siepi attaccano! Vieni schiacciato dai loro rami e graffiato dalle loro spine." "The topiary animals attack! You are crushed by their branches and
clawed by their thorns.">>)>)>)
	       (T
		<REMOVE ,UNICORN>
		<DISABLE <INT I-GARDEN>>
		<RFALSE>)>>

<GLOBAL TOPIARY-MOVED <>>
<GLOBAL TOPIARY-NEAR <>>

<GLOBAL UNICORN-MSGS
	<LTABLE
	 %<TRAD "C'è un grande animale bianco, in parte nascosto dietro qualche albero." "There is a large, white animal partly hidden behind some trees.">
	 %<TRAD "Intravedi qualcosa di bianco fra due siepi." "You catch a glimpse of something white between two hedges.">
	 %<TRAD "Dall'altra parte della stanza un unicorno bruca l'erba. Al collo ha un nastro da cui pende una chiave d'oro." "A unicorn is cropping grass on the other side of the room.
A gold key hangs from a ribbon around its neck.">
	 %<TRAD "Qui c'è un bellissimo unicorno che mangia le rose. Al collo ha un nastro di raso rosso a cui è infilata una chiavetta." "There is a beautiful unicorn eating roses here. Around his
neck is a red satin ribbon on which is strung a tiny key.">>>

<ROUTINE GARDEN-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-ENTER>
		<ENABLE <QUEUE I-GARDEN -1>>)>>

<ROUTINE GLOBAL-UNICORN-FCN ()
	 <COND (<IN? ,UNICORN ,GARDEN-NORTH>
		<TELL
%<TRAD "L'unicorno è lontano, all'estremità nord del giardino." "The unicorn is way up at the north end of the garden."> CR>)
	       (<VERB? FIND FOLLOW>
		<COND (<FSET? ,UNICORN ,TOUCHBIT>
		       <TELL %<TRAD "Non so dove sia adesso." "I don't know where it is now."> CR>)
		      (T <TELL
%<TRAD "L'unicorno è un animale mitologico." "The unicorn is a mythical beast."> CR>)>)
	       (T
		<TELL
%<TRAD "Unicorno? Quale unicorno?" "Unicorn? What unicorn?"> CR>)>>

<ROUTINE UNICORN-FCN ()
	 <COND (<HELLO? ,UNICORN>
		<TELL
%<TRAD "L'unicorno ascolta distratto, poi torna a brucare l'erba." "The unicorn listens distractedly, then goes back to cropping grass."> CR>)
	       (<VERB? FOLLOW>
		<TELL
%<TRAD "L'unicorno si scansa appena ti avvicini." "The unicorn shies away as you approach."> CR>)
	       (<AND <VERB? EXAMINE> <EQUAL? ,PRSO ,UNICORN>>
		<TELL
%<TRAD "L'unicorno si scansa appena ti avvicini per guardarlo meglio, ma fai in tempo a notare una chiavetta d'oro appesa a un nastro di raso rosso legato al collo dell'animale." "The unicorn shies away as you approach for a closer look, but you do
notice a tiny gold key hanging from a red satin ribbon looped around
the animal's neck."> CR>)
	       (<VERB? EXAMINE>
		<TELL %<TRAD "L'unicorno si scansa appena ti avvicini." "The unicorn shies away as you approach."> CR>)
	       (<VERB? TAKE PUT RUB MUNG ATTACK>
		<REMOVE ,UNICORN>
		<SETG UNICORN-FRIGHTENED T>
		<TELL
%<TRAD "L'unicorno, per niente sorpreso da questa prova che sei proprio il vagabondo rozzo che sospettava, si dissolve fra le siepi e sparisce." "The unicorn, unsurprised by this evidence that you are indeed the
uncouth sort of vagabond it suspected you were, melts into the hedges
and is gone."> CR>)>>

<GLOBAL UNICORN-FRIGHTENED <>>

<ROUTINE GAZEBO-FCN ()
	 <COND (<AND <EQUAL? ,HERE ,GARDEN-NORTH> <VERB? THROUGH>>
		<DO-WALK ,P?IN> <RTRUE>)
	       (<AND <EQUAL? ,HERE ,GAZEBO-ROOM>
		     <VERB? THROUGH>>
		<TELL %<TRAD "Ci sei già dentro." "You're already in it."> CR>)
	       (<AND <EQUAL? ,HERE ,GAZEBO-ROOM> <VERB? LEAVE EXIT>>
		<DO-WALK ,P?OUT> <RTRUE>)>>

<ROUTINE CHEST-FCN ()
	 <COND (<VERB? OPEN>
		<COND (<PROB 25>
		       <V-OPEN>
		       <COND (<AND <IN? ,PRINCESS ,HERE>
				   <NOT ,PRINCESS-AWAKE>>
			      <TELL
%<TRAD "Il cigolio del coperchio che si apre fa trasalire la ragazza." "The opening of the squeaky lid startles the young woman."> CR>)>)
		      (T
		       <TELL
%<TRAD "I cardini sono molto arrugginiti, ma sembrano cominciare a cedere. Se ci riprovi, probabilmente riesci ad aprirlo. Dentro c'è qualcosa che sbatacchia." "The hinges are very rusty, but they seem to be starting to give.
You can probably open it if you try again. There is something
bumping around inside.">>
		       <COND (<AND <IN? ,PRINCESS ,HERE>
				   <NOT ,PRINCESS-AWAKE>>
			      <TELL
%<TRAD " Tutto questo trafficare ha fatto trasalire la ragazza." " All this rummaging around has startled
the young woman.">>)>
		       <CRLF>)>
		<PUTP ,CHEST ,P?ACTION 0>
		<COND (<AND <IN? ,PRINCESS ,HERE>
			    <NOT ,PRINCESS-AWAKE>>
		       <PERFORM ,V?ALARM ,PRINCESS>)>
		T)>>

<GLOBAL PRINCESS-AWAKE <>>

<ROUTINE PRINCESS-FCN ("AUX" (DEM <INT I-PRINCESS>))
	 <COND (<VERB? FOLLOW>
		<COND (<IN? ,PRINCESS ,HERE>
		       <TELL
%<TRAD "Non puoi seguirla finché non se ne va..." "You can't follow her until she leaves..."> CR>)
		      (,PRFOLLOW
		       <DO-WALK ,PRFOLLOW>)
		      (T
		       <TELL %<TRAD "Mi sa che l'ho persa di vista." "I seem to have lost track of her."> CR>)>
		<RTRUE>)
	       (<NOT <IN? ,PRINCESS ,HERE>>
		<TELL %<TRAD "Qui non c'è nessuna principessa." "There is no princess here."> CR>)
	       (<VERB? ATTACK MUNG RAPE>
		<REMOVE ,PRINCESS>
		<TELL
%<TRAD "La principessa urla appena ti avvicini. «Nessuno mi libererà da questa orribile sorte?» grida. " "The princess screams as you approach. \"Won't someone deliver
me from this awful fate?\" she cries. ">>
		<COND (<IN? ,WIZARD ,HERE>
		       <TELL
%<TRAD "Sconvolto, lo Stregone di Frobozz si volta verso di te." "Shocked, the Wizard of Frobozz turns toward you.">>)
		      (ELSE
		       <TELL %<TRAD "Appena in tempo compare lo Stregone di Frobozz, che sembra srotolarsi dal nulla come una tenda avvolgibile." "Just in time, the Wizard of Frobozz
appears, seeming to unroll himself out of nothing like a window shade.">>)>
		<TELL
%<TRAD " «Friggi!» intona, e un fulmine possente ti riduce in un mucchietto di cenere fumante. (E ti sta bene, se vuoi la mia opinione.)" " \"Fry!\" he intones, and a massive bolt of lightning reduces you to a pile
of smoking ashes. (Serves you right, too, if you ask me.)">>
		<JIGS-UP>)
	       (<OR <HELLO? ,PRINCESS> <VERB? ALARM KISS EXAMINE RUB>>
		<COND (<AND <IN? ,PRINCESS ,DRAGON-LAIR>
			    <EQUAL? <GET .DEM ,C-ENABLED?> 0>>
		       <PUTP ,PRINCESS ,P?LDESC
%<TRAD "Qui c'è una principessa spettinata e un po' trasandata." "There is a dishevelled and slightly unkempt princess here.">>
		       <ENABLE <QUEUE I-PRINCESS 2>>
		       <SETG PRINCESS-AWAKE T>
		       <TELL
%<TRAD "La principessa (perché è evidente che lo è) si scuote dal torpore e solo ora si accorge di te. Sorride. «Grazie per avermi salvata da quell'orribile serpe», dice. «Devo andare. I miei genitori saranno in pensiero.» Detto questo si alza e guarda decisa verso l'uscita della tana." "The princess (for she is obviously one) shakes herself awake, then
notices you for the first time. She smiles. \"Thank you for rescuing
me from that horrid worm,\" she says. \"I must depart. My parents will
be worried about me.\" With that, she arises, looking purposefully out
of the lair."> CR>)
		      (T
		       <TELL
%<TRAD "La principessa ti ignora. Si guarda intorno, ma il suo sguardo va " "The princess ignores you. She looks about the room, but her eyes
fix on the ">>
		       <COND (<EQUAL? ,HERE ,GAZEBO-ROOM>
			      <TELL %<TRAD "al giardino là fuori" "garden outside">>)
			     (<EQUAL? ,HERE ,GARDEN-NORTH>
			      <TELL %<TRAD "al gazebo" "gazebo">>)
			     (<EQUAL? ,HERE ,RAVINE-LEDGE>
			      <TELL %<TRAD "alla sporgenza" "ledge">>)
			     (T
			      <TELL <GET ,PRDIRS <* ,PRCOUNT 4>>>)>
		       <TELL %<TRAD "." "."> CR>)>)
	       (<NOT ,PRINCESS-AWAKE>
		<TELL %<TRAD "È in trance!" "She's in a trance!"> CR>)>>

<GLOBAL PRCOUNT 0>

<GLOBAL PRFOLLOW <>>

<GLOBAL PRDIRS
	<TABLE %<TRAD "verso sud" "south"> DRAGON-ROOM %<TRAD "da nord" "north"> P?SOUTH
	       %<TRAD "verso est" "east"> LEDGE-TUNNEL %<TRAD "da ovest" "west"> P?EAST
	       %<TRAD "verso est" "east"> RAVINE-LEDGE %<TRAD "da ovest" "west"> P?EAST
	       %<TRAD "verso il basso" "down"> DEEP-FORD %<TRAD "dall'alto" "up"> P?DOWN
	       %<TRAD "verso sud" "south"> MARBLE-HALL %<TRAD "da nord" "north"> P?SOUTH
	       %<TRAD "verso est" "east"> STREAM-PATH %<TRAD "da ovest" "west"> P?EAST
	       %<TRAD "verso est" "east"> FORMAL-GARDEN %<TRAD "da ovest" "west"> P?EAST
	       %<TRAD "verso nord" "north"> GARDEN-NORTH %<TRAD "da sud" "south"> P?NORTH
	       %<TRAD "verso l'interno" "in"> GAZEBO-ROOM %<TRAD "da fuori" "out"> P?IN>>

<ROUTINE I-PRINCESS ("AUX" (DEM <INT I-PRINCESS>) (OLDP <LOC ,PRINCESS>)
		     (PC <* ,PRCOUNT 4>))
	 <MOVE ,PRINCESS <GET ,PRDIRS <+ .PC 1>>>
	 <SETG PRFOLLOW <>>
	 <COND (<AND <IN? ,PRINCESS ,STREAM-PATH>
		     <IN? ,WINNER ,MARBLE-HALL>>
		<TELL
%<TRAD "La principessa preme un pezzo di marmo smosso nella parete e un'ampia sezione del muro scorre via, rivelando un passaggio verso est. Lei ci entra." "The princess presses a loose piece of marble in the wall and a large
section of the wall slides away, revealing a passage to the east. She
enters it."> CR>
		<COND (<IN? ,WINNER .OLDP>
		       <SETG PRFOLLOW <GET ,PRDIRS <+ .PC 3>>>)>
		<SETG SECRET-DOOR T>)
	       (<AND <IN? ,PRINCESS ,STREAM-PATH>
		     <IN? ,WINNER ,STREAM-PATH>>
		<SETG SECRET-DOOR T>
		<TELL
%<TRAD "La principessa sbuca da dietro alcune rocce, come se avesse attraversato una parete." "The princess appears from behind some rocks, as though she had walked
through a wall."> CR>)
	       (<IN? ,WINNER .OLDP>
		<SETG PRFOLLOW <GET ,PRDIRS <+ .PC 3>>>
	        <COND (<EQUAL? .OLDP ,GARDEN-NORTH>
		       <TELL %<TRAD "La principessa entra nel gazebo" "The princess enters the gazebo">>
		       <COND (<FSET? ,GAZEBO-ROOM ,RMUNGBIT>
			      <TELL %<TRAD ", anche se tu non riusciresti mai a superare le macerie. Dev'essere protetta da qualche magia." ", although you would never get past
the debris. She must be magically protected.">>)>
		       <TELL %<TRAD "." "."> CR>)
		      (<EQUAL? .OLDP ,RAVINE-LEDGE>
		       <TELL
%<TRAD "La principessa scende con grazia lungo la parete di roccia." "The princess climbs daintily down the rock face."> CR>)
		      (T
		       <TELL %<TRAD "La principessa si avvia " "The princess walks ">>
		       <TELL <GET ,PRDIRS .PC>>
		       <TELL %<TRAD ". Mentre se ne va, si volta a guardarti." ". She glances back at you as she goes."> CR>)>)
	       (<IN? ,PRINCESS ,HERE>
		<COND (<EQUAL? ,HERE ,GAZEBO-ROOM>
		       <TELL %<TRAD "La principessa ti raggiunge nel gazebo." "The princess joins you in the gazebo."> CR>)
		      (<EQUAL? ,HERE ,DEEP-FORD>
		       <TELL %<TRAD "La principessa scende lungo la parete di roccia fino alla riva." "The princess climbs down the rock wall onto the beach."> CR>)
		      (T
		       <TELL %<TRAD "La principessa arriva " "The princess enters from the ">>
		       <TELL <GET ,PRDIRS <+ 2 .PC>>>
		       <TELL %<TRAD ". Sembra sorpresa di vederti." ". She seems surprised to see you."> CR>)>)>
	 <COND (<IN? ,PRINCESS ,GAZEBO-ROOM>
		<DISABLE .DEM>
		<ENABLE <QUEUE I-UNICORN 6>>)
	       (T
		<SETG PRCOUNT <+ ,PRCOUNT 1>>
		<ENABLE <QUEUE I-PRINCESS
			       <COND (<PROB 75> 1)(T 2)>>>)>
	 <RTRUE>>

<ROUTINE I-UNICORN ()
	 <COND (<EQUAL? ,HERE ,GAZEBO-ROOM ,GARDEN-NORTH>
		<MOVE ,ROSE ,WINNER>
		<FCLEAR ,GOLD-KEY ,NDESCBIT>
		<MOVE ,GOLD-KEY ,WINNER>
		<SCORE-OBJ ,GOLD-KEY>
		<PUTP ,GOLD-KEY ,P?ACTION 0>
		<TELL
%<TRAD "Timidamente, un unicorno sbuca dalle siepi. Vede la principessa e sembra incantato. Le si avvicina e china la testa come in un inchino. Al collo ha un nastro di raso rosso a cui è infilata una delicata chiave d'oro. La principessa prende il nastro e lo usa per legarsi i capelli. Ti guarda e poi, sorridendo, ti porge la chiave e una rosa fresca che coglie dal pergolato. «Forse queste ti saranno utili», dice. «È il minimo che io possa fare per chi mi ha salvata da una sorte che non oso nemmeno immaginare.» Detto questo, monta sull'unicorno (all'amazzone, naturalmente) e si allontana nell'oscurità." "Shyly, a unicorn peeks out of the hedges. It notices the princess and
seems captivated. It approaches her and bows its head as though curtseying
to her. Around its neck is a red satin ribbon on which is strung a delicate
gold key. The princess takes the ribbon and uses it to tie up her hair. She
looks at you and then, smiling, hands you the key and a fresh rose which she
plucks from the arbor. \"You may have use of such a thing,\" she says. \"It
is the least I can do for one who rescued me from a fate I dare not
contemplate.\" With that, she mounts the unicorn (side-saddle, of course)
and rides off into the gloom."> CR>
		<REMOVE ,PRINCESS>)
	       (T
		<REMOVE ,PRINCESS>
		<MOVE ,ROSE ,GAZEBO-ROOM>
		<RFALSE>)>>

\

"SUBTITLE WIZARD WORKSHOP AND ENVIRONS"

<ROUTINE MENHIR-ROOM-FCN (RARG)
	 <COND (<AND <EQUAL? .RARG ,M-FLASH> ,MENHIR-POSITION>
		<DESCRIBE-MENHIR>)
	       (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa è una grande stanza che un tempo doveva essere una cava. Grossi blocchi di calcare sono sparsi alla rinfusa per la stanza. Alcuni sono grezzi e non lavorati, altri lisci e ben rifiniti. Un lato della stanza sembra essere servito a cavare blocchi da costruzione, l'altro a produrre menhir (pietre erette). Ci sono passaggi evidenti verso nord e verso sud." "This is a large room which was evidently used once as a quarry. Many
large limestone chunks lie helter-skelter around the room. Some are
rough-hewn and unworked, others smooth and well-finished. One side of
the room appears to have been used to quarry building blocks, the other
to produce menhirs (standing stones). Obvious passages lead north and
south."> CR>
		<COND (<IN? ,MENHIR ,LOCAL-GLOBALS>
		       <DESCRIBE-MENHIR>)>
		T)>>

<ROUTINE DESCRIBE-MENHIR ()
	 <COND (<EQUAL? ,HERE ,MENHIR-ROOM>
		<COND (<EQUAL? ,MENHIR-POSITION <>>
		       <TELL
%<TRAD "Un menhir particolarmente grande, alto almeno sei metri e spesso due e mezzo, è appoggiato alla parete e blocca un'apertura buia che porta a sud-ovest. Su questo lato del menhir è scolpita un'elaborata lettera «F»." "One particularly large menhir, at least twenty feet tall and eight feet
thick, is leaning against the wall blocking a dark opening leading
southwest. On this side of the menhir is carved an ornate letter \"F\"."> CR>)
		      (<EQUAL? ,MENHIR-POSITION 1>
		       <TELL
%<TRAD "Vicino a un passaggio verso sud-ovest c'è un enorme menhir sdraiato sul pavimento." "There is a huge menhir lying on the floor near a southwest passage."> CR>)
		      (<EQUAL? ,MENHIR-POSITION 2>
		       <TELL
%<TRAD "Un'apertura buia porta a sud-ovest." "A dark opening leads southwest."> CR>)
		      (<EQUAL? ,MENHIR-POSITION 3>
		       <TELL %<TRAD "Qui c'è un enorme menhir." "There is a huge menhir here."> CR>)
		      (T
		       <TELL
%<TRAD "Qui c'è un enorme menhir che fluttua a mezz'aria come una piuma. Sotto di esso si apre un passaggio verso sud-ovest." "There is a huge menhir floating like a feather in midair here. A
passage to the southwest opens beneath it."> CR>)>
		<COND (<EQUAL? ,HERE ,MUNGED-ROOM>
		       <TELL
%<TRAD "L'esplosione sembra non aver avuto nessun effetto sul menhir." "The explosion appears to have had no effect on the menhir."> CR>)>
		<RTRUE>)
	       (T <TELL %<TRAD "Un'apertura buia porta a sud-ovest." "A dark opening leads southwest."> CR>)>>

<GLOBAL MENHIR-POSITION <>>

<ROUTINE MENHIR-FCN ()
	 <COND (<VERB? LOOK-UNDER LOOK-BEHIND>
		<COND (,MENHIR-POSITION
		       <TELL
%<TRAD "Dietro il menhir c'è un po' d'aria e poi una parete." "Behind the menhir is some air and then a wall."> CR>)
		      (T
		       <TELL
%<TRAD "Lo spazio fra il menhir e la parete è strettissimo, ma è chiaro che lì dietro c'è una stanza piuttosto grande. La tua luce illumina solo una parte della parete di fondo." "The gap between the menhir and the wall is very narrow, but it is clear
that there is a sizeable room in there. Your light only reveals a part of
the far wall."> CR>)>)
	       (<VERB? TAKE MOVE TURN>
		<TELL
%<TRAD "Il menhir pesa parecchie tonnellate ed è largo due metri e mezzo. Non riesci neanche ad afferrarlo, figuriamoci spostarlo." "The menhir weighs many tons and is eight feet wide. You can't even get
a grip on it, much less move it."> CR>)
	       (<VERB? READ> <TELL %<TRAD "«F»" "\"F\""> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "È rifinito con cura, e la lettera «F» è scolpita particolarmente bene." "It is nicely finished, and the letter \"F\" on it is particularly well
carved."> CR>)
	       (<AND <VERB? ENCHANT> <EQUAL? ,SPELL-USED ,W?FLOAT>>
		<TELL
%<TRAD "Il menhir si solleva maestoso a mezz'aria, salendo di circa tre metri. Il passaggio sotto di esso è un invito irresistibile." "The menhir floats majestically into the air, rising about ten feet.
The passage beneath it beckons invitingly."> CR>
		<SETG MENHIR-POSITION 3>)
	       (<AND <VERB? DISENCHANT>
		     <EQUAL? ,SPELL-USED ,W?FLOAT>>
		<SETG MENHIR-POSITION <>>
		<COND (<EQUAL? ,HERE ,MENHIR-ROOM ,KENNEL>
		       <TELL
%<TRAD "Il menhir si posa a terra." "The menhir sinks to the ground."> CR>)>)>>

<GLOBAL GUARDIAN-FED <>>

<ROUTINE DOOR-KEEPER-FCN ()
	 <COND (<AND <VERB? ALARM> ,GUARDIAN-FED>
		<TELL %<TRAD "Per quanto ci provi, non riesci a svegliarla." "Try as you may, you can't wake it."> CR>)
	       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,DOOR-KEEPER>>
		<COND (,GUARDIAN-FED
		       <TELL
%<TRAD "Dorme, almeno per il momento." "He is asleep, at least for the moment."> CR>)
		      (<EQUAL? ,PRSO ,CANDY>
		       <SETG GUARDIAN-FED T>
		       <REMOVE ,CANDY>
		       <TELL
%<TRAD "Il guardiano divora avidamente i dolci, confezione compresa. (Le cavallette sembrano piacergli in modo particolare.) Poi si calma e chiude gli occhi. (È noto che le lucertole dormono a lungo mentre digeriscono.)" "The guardian greedily wolfs down the candy, including the package. (It
seemed to enjoy the grasshoppers particularly.) It then becomes
quiet and its eyes close. (Lizards are known to sleep a long time while
digesting their meals.)"> CR>)
		      (<EQUAL? ,PRSO ,FLASK>
		       <TELL
%<TRAD "La lucertola l'annusa con aria sperimentale, poi ti guarda arrabbiata, soffiando e cercando di morderti." "The lizard sniffs it experimentally, then looks at you angrily, hissing
and snapping."> CR>)
		      (<BOMB? ,PRSO>
		       <REMOVE ,PRSO>
		       <TELL
%<TRAD "Il guardiano lo divora avidamente. Dopo un po' senti un piccolissimo «pop» e al guardiano escono gli occhi dalle orbite. Ti soffia contro con cattiveria." "The guardian greedily wolfs it down. After a while, you hear a
very small pop and the guardian's eyes bulge out. It hisses nastily
at you."> CR>)
		      (<EQUAL? ,PRSO ,PALANTIR-1 ,PALANTIR-2 ,PALANTIR-3>
		       <TELL
%<TRAD "Il guardiano addenta avidamente il palantir, ma non riesce a masticarlo. Allora prova più volte a inghiottirlo intero, con risultati deludenti. Alla fine lo sputa per terra." "The guardian greedily gobbles the sphere, but finds it unchewable. He
then tries repeatedly to swallow it whole, with disappointing results.
Finally, he spits it on the ground."> CR>
		       <MOVE ,PRSO ,HERE>)
		      (T
		       <REMOVE ,PRSO>
		       %<TRAD '<TELL "La lucertola divora " THE ,PRSO ", sgranocchiando avidamente." CR> '<TELL
"The lizard wolfs down the " D ,PRSO ", crunching greedily." CR>>)>)
	       (<VERB? ATTACK MUNG>
		<TELL
%<TRAD "Il guardiano sembra immune al tuo attacco. Anzi, i tuoi colpi non sembrano nemmeno andare a segno." "The guardian seems impervious to your attack. In fact, your blows
don't even seem to be landing."> CR>)>>

<GLOBAL WIZ-DOOR-FLAG <>>

<ROUTINE WIZ-DOOR-FCN ()
	 <COND (<NOT ,GUARDIAN-FED>
		<COND (<VERB? OPEN>
		       <TELL
%<TRAD "La lucertola si anima e cerca di morderti mentre allunghi la mano verso la maniglia." "The lizard comes to life and snaps at you as you reach for the
handle."> CR>)
		      (<VERB? UNLOCK>
		       <TELL
%<TRAD "La lucertola guardiana della porta si sveglia e cerca di morderti la mano. La ritrai appena in tempo." "The lizard door keeper comes awake and bites at your hand. You
jerk away just in time.">>
		       <COND (<AND <EQUAL? ,PRSI ,GOLD-KEY> <PROB 5>>
			      <REMOVE ,GOLD-KEY>
			      <TELL %<TRAD " Però il guardiano riesce a prendere la chiave. Sogghigna come un pazzo." " The guardian does get the
key, though. It grins maniacally."> CR>)
			     (<PROB 20>
			      <MOVE ,GOLD-KEY ,HERE>
			      <TELL %<TRAD " Però ti cade la chiave." " You drop the key, though."> CR>)
			     (T <CRLF>)>)>)
	       (<VERB? UNLOCK>
		<COND (,WIZ-DOOR-FLAG
		       <TELL %<TRAD "Lo è già!" "It is already!"> CR>)
		      (<EQUAL? ,PRSI ,GOLD-KEY>
		       <SETG WIZ-DOOR-FLAG T>
		       <TELL
%<TRAD "La chiave gira e il catenaccio scatta. Ora la porta non è più chiusa a chiave." "The key turns and the bolt clicks. The door is unlocked."> CR>)
		      (T
		       <SETG WIZ-DOOR-FLAG <>>
		       <TELL %<TRAD "Con quello non si apre." "That won't unlock it."> CR>)>)
	       (<VERB? LOCK>
		<COND (<NOT ,WIZ-DOOR-FLAG>
		       <TELL %<TRAD "È già chiusa a chiave." "It is locked already."> CR>)
		      (<EQUAL? ,PRSI ,GOLD-KEY>
		       <TELL %<TRAD "Ora la porta è chiusa a chiave." "The door is now locked."> CR>
		       <SETG WIZ-DOOR-FLAG <>>
		       <RTRUE>)
		      (T <TELL %<TRAD "Con quello non si chiude a chiave." "That won't lock it."> CR>)>)
	       (<VERB? OPEN CLOSE>
		<COND (,WIZ-DOOR-FLAG
		       <OPEN-CLOSE ,PRSO
				   %<TRAD "La porta si apre scricchiolando." "The door creaks open.">
				   %<TRAD "La porta si chiude a malincuore." "The door reluctantly closes.">>)
		      (<VERB? OPEN>
		       <TELL %<TRAD "La porta è chiusa a chiave!" "The door is locked!"> CR>)>)>>

<ROUTINE GUARDIAN-ROOM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Questa stanza è piena di ragnatele e puzza di chiuso, ma le impronte nella polvere dicono che di recente ha avuto visite. All'estremità sud c'è una porta macchiata e malconcia (ma dall'aria molto robusta). A nord esce un corridoio." "This room is cobwebby and musty, but tracks in the dust show that it has
seen visitors recently. At the south end of the room is a stained and
battered (but very strong-looking) door. To the north, a corridor exits."> CR>
		<COND (<FSET? ,WIZ-DOOR ,OPENBIT>
		       <TELL %<TRAD "La porta è aperta." "The door is open."> CR>)>
		<COND (<NOT ,GUARDIAN-FED>
		       <TELL
%<TRAD "Nella porta è incastonata una testa di lucertola dall'aria cattiva, con denti aguzzi e occhietti luccicanti. " "Imbedded in the door is a nasty-looking lizard head, with sharp
teeth and beady eyes. ">>
		       <COND (<IN? ,CANDY ,WINNER>
			      <TELL %<TRAD "La lucertola ti annusa." "The lizard is sniffing at you."> CR>)
			     (T
			      <TELL
%<TRAD "Gli occhi si muovono per guardarti mentre ti avvicini." "The eyes move to watch you approach."> CR>)>)
		      (T
		       <TELL
%<TRAD "Sulla porta è montata una testa di lucertola dall'aria assonnata." "A sleepy-looking lizard head is mounted on the door."> CR>)>)>>

<ROUTINE WORKSHOP-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Sei nell'atrio del laboratorio dello Stregone. Da qui partono corridoi bui verso ovest e verso sud. Il corridoio a ovest sa leggermente di incenso, o di fumo di candela." "You are standing in the entry hall of the Wizard's Workshop. Dark
corridors lead west and south from here. The corridor to the west
smells slightly of incense or candle smoke.">>
		<COND (<FSET? ,WIZ-DOOR ,OPENBIT>
		       <TELL %<TRAD " La porta del laboratorio è aperta." " The workshop door is open.">>)>
		<CRLF>
		<RTRUE>)>>

<ROUTINE ARCANA-PSEUDO ()
	 <COND (<VERB? TAKE>
		<TELL
%<TRAD "La roba sul banco sembra un mucchio di cianfrusaglie, e decidi che se la prendessi ti darebbe solo impiccio." "The stuff on the bench appears to be so much junk, and you decide that
it would only get in your way if you took it."> CR>)>>

<ROUTINE TROPHY-PSEUDO ()
	 <COND (<VERB? READ> <RFALSE>)
	       (<VERB? TAKE RUB>
		<TELL
%<TRAD "Appena ci avvicini le dita prendi una brutta scossa (ma per fortuna non mortale)." "As your fingers near it, you get a nasty shock (but fortunately not a fatal
one)."> CR>)>>

<ROUTINE STAND-FCN ()
	 <COND (<VERB? TAKE>
		%<TRAD '<TELL CTHE ,PRSO " è fissato saldamente al banco." CR> '<TELL "The " D ,PRSO " is firmly attached to the bench." CR>>)
	       (<AND <VERB? PUT PUT-ON>
		     <EQUAL? ,PRSO ,PALANTIR-1 ,PALANTIR-2 ,PALANTIR-3>
		     <EQUAL? ,PRSI ,STAND-1 ,STAND-2 ,STAND-3>>
		<V-PUT>
		<COND (<AND <IN? ,PALANTIR-1 ,STAND-1>
			    <IN? ,PALANTIR-2 ,STAND-2>
			    <IN? ,PALANTIR-3 ,STAND-3>>
		       <REMOVE ,PALANTIR-1>
		       <REMOVE ,PALANTIR-2>
		       <REMOVE ,PALANTIR-3>
		       <MOVE ,STAND-4 ,WORKBENCH>
		       %<TRAD '<TELL "Appena metti " THE ,PRSO " " SUL ,PRSI ", comincia un ronzio sommesso, e senti rizzarsi i peli sulla nuca. I tre palantir cominciano a vibrare, sempre più in fretta, mentre il ronzio si fa sempre più acuto. Dai supporti vuoti si alzano tre sbuffi di fumo, uno rosso, uno blu e uno bianco. I palantir sono spariti! Ma al centro del triangolo formato dai supporti ora c'è un supporto nero di ossidiana, su cui poggia uno strano palantir nero." CR> '<TELL
"As you place the " D ,PRSO " in the " D ,PRSI ", a low humming noise
begins, and you can feel the hairs on the back of your neck begin to
stand up. The three spheres begin to vibrate, faster and faster, as
the noise becomes higher and higher pitched. Three puffs of smoke, one
red, one blue, one white, rise up from empty stands. The spheres are gone!
But in the center of the triangle formed by the stands is now a black stand
of obsidian in which rests a strange black sphere." CR>>)>
		T)>>

<ROUTINE IN-AQUARIUM-FCN (RARG)
	 <COND (<EQUAL? .RARG ,M-LOOK>
		<TELL
%<TRAD "Qui il pavimento è di sabbia, e la vista ti sembra torbida e sfocata. La parete che stai guardando è di pietra ben squadrata." "There is a sandy floor here, and your vision seems murky and blurred.
The wall you are looking at is nicely dressed stone."> CR>
		<COND (<IN? ,SERPENT ,AQUARIUM>
		       <COND (<PROB 25>
			      <TELL
%<TRAD "Mentre guardi, un'ombra sembra passarti sopra la testa." "While you watch a shadow seems to pass overhead."> CR>)
			     (<PROB 5>
			      <TELL
%<TRAD "Spunta la testa di un serpente orribile, con occhietti verdi che sembrano quasi vederti." "The head of some horrible serpent pokes into view, its beady green eyes
almost seeming to see you."> CR>)>)>
		<RTRUE>)
	       (<EQUAL? .RARG ,M-ENTER>
		<COND (<IN? ,SERPENT ,AQUARIUM>
		       <JIGS-UP
%<TRAD "Cadi nell'acquario con un tonfo (che attira il serpente). Ti mangia avidamente. Dopotutto è solo un cucciolo, e ha bisogno di tutto il cibo che riesce a trovare." "You drop into the aquarium with a splash (which attracts the serpent).
He greedily eats you. He's just a baby, after all, and needs all the
food he can get.">>)
		      (T <JIGS-UP
%<TRAD "Accidenti, ti sei tagliato gravemente con i vetri rotti. Temo che tu sia morto dissanguato." "Oh dear, you have cut yourself severely on the broken glass. I'm afraid
you've bled to death.">>)>)>>

<ROUTINE AQUARIUM-FCN ("AUX" OBJ)
	 <COND (<VERB? BOARD THROUGH> <DO-WALK ,P?IN> <RTRUE>)
	       (<AND <VERB? LOOK-INSIDE>
		     <IN? ,SERPENT ,AQUARIUM>>
		<TELL
%<TRAD "Nell'acquario c'è un piccolo serpente marino che ti guarda con sospetto. Il suo corpo squamoso si contorce nell'enorme vasca." "In the aquarium is a baby sea-serpent who eyes you suspiciously. His
scaly body writhes about in the huge tank."> CR>)
	       (<OR <AND <VERB? MUNG ATTACK> <EQUAL? ,PRSO ,AQUARIUM>>
		    <AND <VERB? THROW> <EQUAL? ,PRSI ,AQUARIUM>>>
		<COND (<EQUAL? ,PRSO ,AQUARIUM>
		       <COND (<NOT ,PRSI> <RFALSE>)
			     (T <SET OBJ ,PRSI>)>)
		      (T <SET OBJ ,PRSO>)>
		<MOVE .OBJ ,HERE>
		<COND (<IN? ,DEAD-SERPENT ,HERE>
		       <TELL
%<TRAD "L'acquario è già rotto!" "The aquarium is already broken!"> CR>
		       <RTRUE>)
		      (<EQUAL? .OBJ ,FLASK>
		       <JIGS-UP
%<TRAD "L'ampolla va in pezzi e un gas velenoso riempie la stanza!" "The flask shatters, and poison gas fills the room!">>
		       <RTRUE>)
		      (<BOMB? .OBJ>
		       <DISABLE <INT I-FUSE>>)
		      (<OR <FSET? .OBJ ,WEAPONBIT>
			   <G? <GETP .OBJ ,P?SIZE> 10>>
		<REMOVE ,SERPENT>
		<MOVE ,PALANTIR-3 ,AQUARIUM>
		<FCLEAR ,PALANTIR-3 ,NDESCBIT>
		<PUTP ,AQUARIUM ,P?LDESC
%<TRAD "Un acquario in frantumi occupa la metà nord della stanza." "A shattered aquarium fills the northern half of the room.">>
		<MOVE ,DEAD-SERPENT ,HERE>
		%<TRAD '<TELL CTHE .OBJ " manda in frantumi la parete di vetro dell'acquario, rovesciando fuori una quantità impressionante di acqua salata e sabbia bagnata. Ne esce anche un serpente marino molto seccato, che morde furioso " THE .OBJ " e poi te. Fa fatica a respirare, e sembra ritenerti responsabile del suo problema."> '<TELL
"The " D .OBJ " shatters the glass wall of the aquarium, spilling out
an impressive amount of salt water and wet sand. It also spills out an
extremely annoyed sea serpent who bites angrily at the " D .OBJ ", and
then at you. He is having difficulty breathing, and he seems to hold you
responsible for his current problem.">>
		<COND (<VERB? MUNG>
		       <TELL
%<TRAD " Riesce a farti a brandelli prima di affogare nell'aria." " He manages to rend you limb from limb before he drowns in the
air."> CR>
		       <JIGS-UP %<TRAD "Direi che sei stato troppo sbadato." "I guess you were too careless.">>)
		      (T
		       <TELL
%<TRAD " Cerca di strisciare verso di te sul pavimento di pietra. Per fortuna spira a pochi centimetri dal tuo piede, prima di riuscire a staccartelo. Fra la sabbia e i vetri rotti, sul fondo dell'acquario, c'è un palantir trasparente." " He tries to slither across the stone floor towards you. Fortunately,
he expires mere inches away from biting off your foot. A clear crystal
sphere sits amid the sand and broken glass on the bottom of the
aquarium."> CR>)>)
		      (T
		       %<TRAD '<TELL CTHE .OBJ " rimbalz" <SP .OBJ "a" "ano"> " sul vetro senza fare danni." CR> '<TELL
"The " D .OBJ " bounces harmlessly off the glass." CR>>)>)>>

<ROUTINE SERPENT-FCN ()
	 <COND (<EQUAL? ,SERPENT ,WINNER>
		<TELL
%<TRAD "Il serpente si limita a fissarti con aria affamata." "The serpent only stares hungrily at you."> CR>)
	       (<VERB? ATTACK MUNG>
		<TELL
%<TRAD "Nuota verso di te con un colpo possente delle pinne, i denti come pugnali gocciolanti. Per fortuna non vuole sbattere contro la parete dell'acquario, e si accontenta di schizzarti d'acqua." "He swims towards you with a powerful stroke of his flippers, dagger-like
teeth dripping. Fortunately, he doesn't want to crash into the aquarium
wall, and contents himself with splashing you with water."> CR>)
	       (<AND <VERB? PUT>
		     <EQUAL? ,PRSO ,SERPENT>>
		<TELL %<TRAD "Impossibile, per molte ragioni." "Impossible for many reasons."> CR>)
	       (<VERB? TAKE GIVE>
		<JIGS-UP
%<TRAD "Invece prende te. *Burp!*" "He takes you instead. *Uurrp!*">>)>>

<ROUTINE DEAD-SERPENT-FCN ()
	 <COND (<VERB? TAKE>
		<TELL
%<TRAD "Sarà anche solo un cucciolo di serpente marino, ma è grande come una piccola balena." "This may only be a baby sea serpent, but it's as big as a small whale."> CR>)>>

<ROUTINE GENIE-FCN ("OPTIONAL" (RARG ,M-OBJECT) "AUX" V HOARD)
	<COND (<VERB? HELLO>
	       <TELL
%<TRAD "Il genio sogghigna diabolico, ma non dice niente." "The genie grins demonically, but says nothing."> CR>)
	      (<EQUAL? ,WINNER ,GENIE>
	       <COND (<NOT ,GENIE-READY?>
		      <TELL
%<TRAD "«Il mio compenso non è stato pagato! Non svolgo nessun compito gratis! Noi demoni, oggi, abbiamo un sindacato forte.»" "\"My fee is not paid! I perform no tasks for free! We demons have a
strong union these days.\""> CR>
		      <RFATAL>)
		     (<VERB? SGIVE> <RFALSE>)
		     (<OR <G? <GET ,P-PRSO 0> 1>
			  <G? <GET ,P-PRSI 0> 1>>
		      <TELL
%<TRAD "«Farò una cosa sola, o generoso padrone!»" "\"I will do one thing only, oh gracious master!\""> CR>
		      <RFATAL>)
		     (<AND <VERB? MOVE> <EQUAL? ,PRSO ,GLOBAL-MENHIR>>
		      <SETG MENHIR-POSITION 1>
		      <TELL
%<TRAD "Il demone sparisce per un momento. «Una bazzecola... Mi è bastato il mignolo.»" "The demon is gone for a moment. \"A trifle... My little finger alone
was enough.\""> CR>
		      <GENIE-LEAVES>)
		     (<VERB? TAKE>
		      <COND (<EQUAL? ,PRSO ,GLOBAL-MENHIR>
			     <REMOVE ,MENHIR>
			     <SETG MENHIR-POSITION 2>
			     <TELL
%<TRAD "Il demone svanisce in un lampo per un secondo. «Non so bene che farmene, ma forse come fermaporta...»" "The demon flashes away for a second. \"I have little use for such a
thing, but perhaps as a doorstop...\""> CR>
			     <GENIE-LEAVES>)
			    (<EQUAL? ,PRSO ,WAND>
			     <TELL
%<TRAD "«Questo lo faccio volentieri, o sciocco!» ghigna il demone tutto contento. Allunga un'enorme mano verso la bacchetta e, prendendola come uno stuzzicadenti (è un demone grosso), la punta verso se stesso. «Fuori!» ordina, e il demone e la sua bacchetta svaniscono per sempre." "\"This I do gladly, oh fool!\" cackles the demon gleefully. He stretches
out an enormous hand towards the wand and taking it like a toothpick (this
is a large demon), points it at himself. \"Free!\" he commands, and the
demon and his wand vanish forever."> CR>
			     <GENIE-LEAVES <>>
			     <REMOVE ,WAND>)
			    (<FSET? ,PRSO ,TAKEBIT>
			     <GENIE-LEAVES <>>
			     <REMOVE ,PRSO>
			     %<TRAD '<TELL "Il demone schiocca le dita, " THE ,PRSO " " <SP ,PRSO "gira" "girano"> " vorticosamente a mezz'aria davanti a lui, poi se ne vanno insieme." CR> '<TELL
"The demon snaps his fingers, the " D ,PRSO " spins wildly in the air in
front of him, then he and it depart." CR>>)
			    (T
			     <TELL
%<TRAD "«Temo di non poter prendere una cosa del genere.»" "\"I fear that I cannot take such a thing.\""> CR>)>)
		     (<AND <VERB? GIVE> <EQUAL? ,PRSI ,ME>>
		      <COND (<EQUAL? ,PRSO ,WAND>
			     <TELL
%<TRAD "«Sento e obbedisco!» dice il demone. Allunga un'enorme mano verso la bacchetta. Lo Stregone non sa cosa fare: la punta minaccioso verso il demone, poi verso di te. «Fondente!» grida, ma a parte un forte odore di cioccolato nell'aria non succede niente. Il demone gli strappa di mano la bacchetta (per lui ha le dimensioni di uno stuzzicadenti) e la posa con delicatezza davanti a te. Poi svanisce nel fumo, che si disperde. Lo Stregone scappa dalla stanza terrorizzato." "\"I hear and obey!\" says the demon. He stretches out an enormous hand
towards the wand. The Wizard is unsure what to do, pointing it threateningly
at the demon, then at you. \"Fudge!\" he cries, but aside from a strong
odor of chocolate in the air, there is no effect. The demon plucks the
wand out of his hand (it's about toothpick-size to him) and gingerly lays
it before you. He fades into the smoke, which disperses.
The wizard runs from the room in terror."> CR>
			     <REMOVE ,WIZARD>
			     <GENIE-LEAVES <>>
			     <FCLEAR ,WAND ,NDESCBIT>
			     <MOVE ,WAND ,HERE>)
			    (<EQUAL? ,PRSO ,GLOBAL-MENHIR>
			     <MOVE ,MENHIR ,PENTAGRAM-ROOM>
			     <FCLEAR ,MENHIR ,NDESCBIT>
			     <FCLEAR ,MENHIR ,TAKEBIT>
			     <SETG MENHIR-POSITION 3>
			     <TELL
%<TRAD "Agita le mani, e il menhir si posa dolcemente ai tuoi piedi." "He waves his hands, and the menhir drops softly at your feet."> CR>
			     <GENIE-LEAVES>)
			    (<FSET? ,PRSO ,TAKEBIT>
			     <MOVE ,PRSO ,PENTAGRAM-ROOM>
			     %<TRAD '<TELL CTHE ,PRSO " compare davanti a te e si posa a terra." CR> '<TELL
"The " D ,PRSO " appears before you and settles to the ground." CR>>
			     <GENIE-LEAVES>)
			    (T
			     <TELL
%<TRAD "«Se fosse possibile, sarebbe il mio desiderio più caro, ma ahimè...»" "\"Were it possible, this would be my fondest wish, but alas...\""> CR>)>)
		     (<VERB? ATTACK>
		      <COND (<EQUAL? ,PRSO ,GLOBAL-CERBERUS>
			     <TELL
%<TRAD "«Sarà faticoso, ma vedremo. Magari invece lo addomestico e lo tengo come cucciolo.» Il demone sparisce per un istante, poi ricompare. Sembra parecchio morsicato e graffiato. Fa una smorfia. «Troppo, per me. Altro che cucciolo. Te lo lascio volentieri. I cani non mi sono mai piaciuti... Altri ordini, o benefico padrone?»" "\"This may prove taxing, but we'll see. Perhaps I'll tame him for a
pup instead.\" The demon disappears for an instant, then reappears. He
looks rather gnawed and scratched. He winces. \"Too much for me. Puppy
dog, indeed. You're welcome to him. Never did like dogs anyway... Any
other orders, oh beneficent one?\""> CR>)
			    (<EQUAL? ,PRSO ,WIZARD>
			     <TELL
%<TRAD "Il demone sogghigna orribilmente. «È quello che desidero da quando questo ciarlatano mi ha piegato al suo servizio. Lo faccio con piacere!» Il demone torna a essere una nuvola di fumo unto. La nuvola avvolge lo Stregone, che agita inutilmente la bacchetta borbottando varie frasi che cominciano con la «F». Si sente un urlo orribile e il fumo comincia a diradarsi. Dello Stregone non resta altro che la bacchetta." "The demon grins hideously. \"This has been my desire e'er since this
charlatan bent me to his service. I perform this deed with pleasure!\"
The demon forms himself back into a cloud of greasy smoke. The cloud
envelops the Wizard, who waves his wand fruitlessly, mumbling various
phrases which begin with \"F\". A horrible scream is heard, and the smoke
begins to clear. Nothing remains of the Wizard but his wand."> CR>
			     <REMOVE ,WIZARD>
			     <FCLEAR ,WAND ,NDESCBIT>
			     <MOVE ,WAND ,HERE>
			     <GENIE-LEAVES>)
			    (<EQUAL? ,PRSO ,ME>
			     <GENIE-LEAVES <>>
			     <SETG WINNER ,ADVENTURER>
			     <JIGS-UP
%<TRAD "«Stolto mortale, se proprio insisti...» Il demone ti schiaccia con un solo colpo della sua enorme mano." "\"Foolish mortal, if you insist...\" The demon crushes you with one
blow of his enormous hand.">>)
			    (T
			     %<TRAD '<TELL "«Non conosco nessun modo per uccidere " A ,PRSO ".»" CR> '<TELL 
"\"I know no way to kill a " D ,PRSO ".\"" CR>>)>)
		     (<VERB? FIND EXAMINE>
		      <TELL
%<TRAD "«Non mi è permesso " "\"I am not permitted to ">>
		      <COND (<VERB? FIND>
			     <TELL %<TRAD "rispondere alle domande" "answer questions">>)
			    (T <TELL %<TRAD "svolgere compiti così umili" "perform such menial tasks">>)>
		      <TELL %<TRAD ". Le condizioni del mio contratto sono esplicite al riguardo, o sapiente. Di certo non vorrai violare il mio contratto?» Si lecca le labbra con una lingua biforcuta da serpente. «Le penali sono... ehm... diaboliche.»" ". The terms of my contract
are explicit on this matter, learned one. Surely you would not wish to
violate my contract?\" He licks his lips with a forked tongue like a
snake's. \"The penalty clauses are ... hmm ... devilish.\""> CR>)
		     (T
		      <TELL
%<TRAD "«Chiedo scusa, o padrone, ma nemmeno per uno come me questo è possibile.» Sembra un po' mortificato di doverlo ammettere." "\"Apologies, oh master, but even for such a one as I this is not possible.\"
He seems somewhat chagrined to have to admit this."> CR>
		      <RTRUE>)>)
	      (<VERB? EXORCISE ATTACK MUNG>
	       <TELL
%<TRAD "Il demone scoppia in una risata fragorosa." "The demon laughs uproariously."> CR>)
	      (<AND <VERB? GIVE> <EQUAL? ,PRSI ,GENIE>>
	       <COND (<AND <EQUAL? ,PRSO ,IRON-BOX>
			   <IN? ,VIOLIN ,PRSO>>
		      <TELL
%<TRAD "Il genio aggrotta la fronte per un attimo, poi " "The genie frowns briefly, then ">>
		      <COND (<FSET? ,PRSO ,OPENBIT> <TELL %<TRAD "guarda dentro" "looks inside">>)
			    (ELSE <TELL %<TRAD "apre" "opens">>)>
		      <TELL %<TRAD " la scatola. Sorride orribilmente." " the box. He smiles horribly."> CR>
		      <REMOVE-CAREFULLY ,IRON-BOX>
		      <SETG PRSO ,VIOLIN>)>
	       <COND (<AND <GETPT ,PRSO ,P?VALUE>
			   <NOT <EQUAL? ,PRSO ,SWORD>>>
		      <REMOVE-CAREFULLY ,PRSO>
		      <SETG GENIE-HOARD <+ ,GENIE-HOARD 1>>
		      <SCORE-UPD 2>
		      <SET HOARD <+ ,GENIE-HOARD <CASE-WORTH>>>
		      <COND (<NOT <L? .HOARD ,TREASURES-MAX>>
			     <SETG GENIE-READY? T>
			     <PUTP ,WIZARD ,P?LDESC
%<TRAD "Da un angolo uno Stregone abbattuto e impaurito ti osserva." "A dejected and fearful Wizard watches from the corner.">>
			     <TELL
%<TRAD "«Questo basterà come compenso. È un tesoretto misero, ma visto che mi hai reso un piccolo servizio liberandomi da questo stregone, andrà bene.»" "\"This will do for my fee. 'Tis a paltry hoard, but as you have done
me a small service by loosing me from this wizard, it will suffice.\""> CR>)
			    (T
			     %<TRAD '<TELL "«" <GET ,GENIE-THANKS .HOARD> "»" CR> '<TELL
"\"" <GET ,GENIE-THANKS .HOARD> "\"" CR>>
			     <COND (<EQUAL? .HOARD 8>
				    <TELL
%<TRAD "Lo Stregone ti guarda come se fossi pazzo. Si strappa la barba e ti fissa impaurito." "The Wizard looks at you as if you are a madman. He tears his beard and
stares at you fearfully."> CR>)>
			     <RTRUE>)>)
		     (<BOMB? ,PRSO>
		      <GENIE-LEAVES <>>
		      <TELL
%<TRAD "«Temo che questo violi il mio contratto, o sciocco. Perciò sono libero di andarmene.»" "\"I fear that this violates my contract, oh foolish one. Thus, I am
free to depart.\""> CR>)
		     (T
		      <REMOVE-CAREFULLY ,PRSO>
		      %<TRAD '<TELL "Il demone prende volentieri " THE ,PRSO " e sorride minaccioso, mostrando zanne enormi." CR> '<TELL
"The demon gladly takes the " D ,PRSO " and smiles balefully,
revealing enormous fangs." CR>>)>)>>

<ROUTINE GENIE-LEAVES ("OPTIONAL" (NOISY? T))
	 <FSET ,GENIE ,INVISIBLE>
	 <COND (.NOISY?
		<TELL %<TRAD "Il genio se ne va: il patto è adempiuto." "The genie departs, his agreement fulfilled."> CR>)>
	 <SETG P-CONT <>>
	 <RFATAL>>

<GLOBAL GENIE-READY? <>>
<GLOBAL GENIE-HOARD 0>
<CONSTANT TREASURES-MAX 10>	;"all treasures but palantirs(4),
				  candy, collar, wand."

<GLOBAL GENIE-THANKS <LTABLE
%<TRAD "Ottimo, padrone! Ma non basta. Ti renderò un grande servigio, e i grandi servigi non si comprano forse a caro prezzo?" "Most fine, master! But 'tis not enough. I will do a great service,
and are not great services bought at great price?">
%<TRAD "Molto bello, ma non basta!" "Very nice, but not enough!">
%<TRAD "Ah, davvero magnifico! Continua così." "Ah, truly magnificent! Keep them coming.">
%<TRAD "Sei quasi a metà strada, o degno avventuriero!" "Almost halfway there, oh worthy one!">
%<TRAD "Oh, quanta bellezza! La tua generosità quasi mi travolge!" "Oh, such beauty! Your generosity almost overwhelms me!">
%<TRAD "In verità ti renderò un servigio meraviglioso, quando avrai finito!" "Truly I shall do thee a wonderful service when thou hast finished!">
%<TRAD "Davvero sei generosissimo! Eppure non basta ancora." "Truly you are most generous! But still, this is yet not enough.">
%<TRAD "Un bel dono, o potente: hai quasi raggiunto il mio compenso." "A fine gift, mighty one, you have almost reached my fee.">
%<TRAD "Splendido, padrone! Ma manca ancora un tesoro!" "Wondrous fine, master! But one treasure is yet to be given!">>>

<ROUTINE CASE-WORTH ("AUX" F (W 0))
	 <SET F <FIRST? ,WIZARD-CASE>>
	 <REPEAT ()
		 <COND (<NOT .F> <RETURN .W>)>
		 <COND (<GETPT .F ,P?VALUE>
			<SET W <+ .W 1>>)>
		 <SET F <NEXT? .F>>>>

<ROUTINE PENTAGRAM-FCN ("OPTIONAL" (RARG ,M-BEG))
	 <COND (<EQUAL? .RARG ,M-BEG>
		<COND (<VERB? THROUGH BOARD>
		       <TELL
%<TRAD "Provi a entrare nel pentacolo, ma una forza invisibile ti respinge." "You try to enter the pentagram, but are forced back by an invisible
power."> CR>)
	              (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,PALANTIR-4>>
		       <REMOVE ,PALANTIR-4>
		       <FCLEAR ,GENIE ,INVISIBLE>
		       <MOVE ,GENIE ,PENTAGRAM-ROOM>
		       <TELL
%<TRAD "Dal palantir soffia verso l'esterno un vento gelido. Le candele tremolano e si sente un lamento sommesso, quasi impercettibile, che cresce di volume e di tono fino a diventare un gemito acutissimo. Nell'aria sopra il palantir diventa visibile una forma indistinta, che prende l'aspetto di un demone grosso e dall'aria piuttosto temibile. Si guarda intorno, saggia con prudenza le pareti del pentacolo, poi ti vede! «Mmm, un nuovo padrone...» dice sottovoce. «Salute a te, o padrone! Desideri forse un servigio, come recita il nostro patto? Per una miseria, una bazzecola, esaudirò i tuoi desideri fino al limite estremo dei miei poteri, che non sono pochi.» Fa un gesto con le sue braccia massicce e le pareti cominciano a tremare un poco. Un altro gesto e il tremore cessa. «Bell'effetto, eh... Trovo che una dimostrazione all'inizio aiuti ad avere un rapporto migliore.» Sogghigna in modo ripugnante." "A cold wind blows outward from the sphere. The candles flicker, and a
low moan, almost inaudible, is heard. It rises in volume and pitch
until it becomes a high-pitched keening. A dim shape becomes visible in
the air above the sphere. The shape resolves into a large and somewhat
formidable looking demon. He looks around, tests the walls of the
pentagram experimentally, then sees you! \"Hmm, a new master...\" he
says under his breath. \"Greetings, oh master! Wouldst desire a
service, as our contract stateth? For some pittance of wealth, some
trifle, I will gratify thy desires to the utmost limit of my powers, and
they are not inconsiderable.\" He makes a pass with his massive arms and
the walls begin to shake a little. Another pass and the shaking stops.
\"A nice effect... I find it makes for a better relationship to give
such a demonstration early on.\" He grins vilely."> CR>)>)>>

<ROUTINE WIZARD-FCN ("OPTIONAL" (RARG ,M-OBJECT) "AUX" OLIT)
	 <COND (<EQUAL? ,WINNER ,WIZARD>
		<COND (<VERB? GIVE> <TELL
%<TRAD "Lo Stregone risponde: «Follie!»" "The Wizard replies \"Foolishment!\""> CR>)
		      (T
		       <TELL
%<TRAD "Lo Stregone valuta attentamente le tue parole. Dalla sua espressione si capisce che le considera pura fantasia." "The Wizard considers your statement carefully. His expression indicates
he regards it as fanciful."> CR>)>)
	       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,WIZARD>>
		<SET OLIT ,LIT>
		<REMOVE-CAREFULLY ,PRSO>
		<COND (<BOMB? ,PRSO>
		       <COND (<IN? ,GENIE ,PENTAGRAM-ROOM>
			      <MOVE ,PRSO ,HERE>
			      <TELL
%<TRAD "Lo Stregone accetta rassegnato quest'ultima follia." "The wizard accepts this final folly resignedly."> CR>)
			     (T
			      <REMOVE ,WIZARD>
			      <TELL
%<TRAD "«Mmm...» Lo Stregone borbotta qualcosa, poi agita la bacchetta sopra la bomba, che si trasforma in un mazzo di fiori. Lo Stregone e i fiori scompaiono." "\"Hmm...\" The Wizard mutters something, then waves his wand over the
bomb. It transforms into a bouquet of flowers. Both Wizard and
flowers disappear."> CR>)>)
		      (<AND .OLIT <NOT ,LIT>>
		       %<TRAD '<TELL "«Grazie.» Appena lo Stregone si mette " THE ,PRSO " sotto la tunica, la stanza diventa buia." CR> '<TELL
"\"Thank you.\" As the Wizard places the " D ,PRSO " under his robe, the
room becomes dark." CR>>)
		      (T
		       <TELL %<TRAD "«Grazie.»" "\"Thank you.\""> CR>)>)
	       (<HELLO? ,WIZARD>
		<TELL
%<TRAD "Lo Stregone sembra sorpreso, più o meno come lo saresti tu se un cane si mettesse a parlare." "The Wizard seems surprised, much as you might be if a dog talked."> CR>)
	       (<VERB? ATTACK MUNG>
		<REMOVE ,WIZARD>
		<COND (<IN? ,WAND ,WIZARD>
		       <TELL
%<TRAD "Lo Stregone indietreggia, agitando la bacchetta e salmodiando. Dice: «Fifa!»" "The Wizard retreats, waving his wand and chanting. He says \"Fear!\"
">>)
		      (T
		       <TELL
%<TRAD "Lo Stregone prova a lanciare l'incantesimo «Fifa!», ma senza la sua bacchetta!" "The Wizard tries to cast the \"Fear!\" spell, but without his wand!
">>)>
		<COND (<NOT <FSET? ,GENIE ,INVISIBLE>>
		       <TELL
%<TRAD "Non succede niente! Con un'occhiata terrorizzata al demone, lo Stregone ti corre accanto ed esce dalla stanza." "Nothing happens! With a terrified glance at the demon, the wizard
runs past you and out of the room."> CR>)
		      (T
		       <TELL
%<TRAD "All'improvviso sei terrorizzato. Lo Stregone sembra enorme e terribile, incombe su di te. Fuggi in preda al terrore. Lui ridacchia, schiocca le dita e sparisce." "You are suddenly terrified. The Wizard seems huge and terrible,
looming over you. You flee, terrified. He chuckles, snaps his fingers, and
disappears."> CR CR>
		       <SETG SPELL? ,S-FEAR>
		       <PUTP ,ADVENTURER ,P?ACTION MAGIC-ACTOR>
		       <ENABLE <QUEUE I-WIZARD 10>>
		       <RANDOM-WALK>)>)>>

<ROUTINE I-WIZARD ("AUX" CAST-PROB (PCNT 0) F (WLOC <LOC ,WINNER>))
	 <ENABLE <QUEUE I-WIZARD 4>>
	 <COND (,DEAD <RFALSE>)
	       (,SPELL?
		<COND (<EQUAL? ,SPELL? ,S-FLOAT>
		       <COND (<EQUAL? ,HERE ,WELL-TOP>
			      <JIGS-UP
%<TRAD "L'incantesimo svanisce e precipiti fino in fondo al pozzo." "You plunge to the bottom of the shaft as the spell wears off.">>
			      <RTRUE>)
			     (<AND <FSET? ,HERE ,NONLANDBIT>
				   <NOT <EQUAL? ,HERE ,WELL-BOTTOM
						,VOLCANO-BOTTOM>>>
			      <JIGS-UP
%<TRAD "Quando l'incantesimo svanisce, ti ritrovi a fare un tuffo carpiato verso il fondo del vulcano." "As the spell wears off, you find yourself making a half-gainer
towards the bottom of the volcano.">>
			      <RTRUE>)>)
		      (<EQUAL? ,SPELL? ,S-FEEBLE>
		       <SETG LOAD-ALLOWED ,LOAD-MAX>)
		      (<EQUAL? ,SPELL? ,S-FIERCE>
		       <SETG SWORD-GLOW 0>)
		      (<EQUAL? ,SPELL? ,S-FUMBLE>
		       <SETG FUMBLE-NUMBER 7>
		       <SETG FUMBLE-PROB 8>)>
		<COND (<GET ,SPELL-STOPS ,SPELL?>
		       <TELL <GET ,SPELL-STOPS ,SPELL?> CR>)>
		<PUTP ,ADVENTURER ,P?ACTION 0>
		<SETG SPELL? <>>
		<RTRUE>)>
	 <COND (<IN? ,GENIE ,PENTAGRAM-ROOM>
		<DISABLE <INT I-WIZARD>> 
		<COND (<NOT <IN? ,WIZARD ,PENTAGRAM-ROOM>>
		       <MOVE ,WIZARD ,PENTAGRAM-ROOM>
		       <COND (<IN? ,WINNER ,PENTAGRAM-ROOM>
			      <TELL

%<TRAD "All'improvviso lo Stregone si materializza nella stanza. È sbalordito da quello che vede: il suo servitore in fitta conversazione con un avventuriero qualunque! Sfodera la bacchetta, la agita freneticamente e intona: «Frobizz! Frobozzle! Frobnoid!» Il demone ride di gusto. «Non controlli più il Cristallo Nero, stregone da strapazzo! La tua bacchetta è impotente! Il tuo destino è segnato!» Il demone si volta verso di te, in attesa." "Suddenly the Wizard materializes in the room. He is astonished by what
he sees: his servant in deep conversation with a common adventurer! He
draws forth his wand, waves it frantically, and incants \"Frobizz!
Frobozzle! Frobnoid!\" The demon laughs heartily. \"You no longer
control the Black Crystal, hedge-wizard! Your wand is powerless! Your
doom is sealed!\" The demon turns to you, expectantly."> CR>)>)>
		<RTRUE>)>
	 <COND (<AND <NOT ,LIT>
		     <FSET? ,LAMP ,RMUNGBIT>
		     <G? ,SCORE 200>>
		<SETG ALWAYS-LIT T>
		<SETG LIT T>
		<TELL
%<TRAD "Nel buio senti la voce dello Stregone. «Povero me, sembra che tu ti sia cacciato in un bel pasticcio.» Ridacchia. «Fluoresci!» intona. Non è più buio." "In the darkness you hear the voice of the Wizard. \"Dear me, you seem
to have gotten into quite a pickle.\" He chuckles. \"Fluoresce!\" he
incants. It is no longer dark."> CR>
		<RTRUE>)>
	 <COND (<AND <LOC ,WIZARD> <PROB 80>>
		<COND (<AND ,LIT <IN? ,WIZARD ,HERE>>
		       <TELL %<TRAD "Lo Stregone svanisce." "The Wizard vanishes."> CR>)>
		<REMOVE ,WIZARD>
		<RTRUE>)>
	 <COND (<PROB 10>
		<COND (<NOT ,LIT>
		       <TELL
%<TRAD "Senti un leggero spostamento d'aria, come se qualcosa si muovesse lì vicino." "You feel a slight outrush of air as something moves nearby."> CR>)
		      (<EQUAL? ,HERE ,POSTS-ROOM ,POOL-ROOM>
		       <TELL
%<TRAD "Davanti a te compare uno stregone enorme e terribile, grande come l'albero più grande! Ti guarda dall'alto come tu guarderesti un moscerino!" "A huge and terrible wizard appears before you, as large as the largest
tree! He looks down on you as you would look upon a gnat!"> CR>)
		      (<FSET? ,HERE ,NONLANDBIT>
		       <TELL
%<TRAD "Compare lo Stregone, che fluttua con disinvoltura a mezz'aria accanto a te. Ti fa un sorrisetto di sbieco." "The Wizard appears, floating nonchalantly in the air beside you. He
grins sideways at you."> CR>)
		      (T
		       <TELL
%<TRAD "Nella stanza compare all'improvviso uno strano ometto con un lungo mantello. Porta un alto cappello a punta ricamato con segni astrologici. Ha una barba lunga, stopposa e incolta." "A strange little man in a long cloak appears suddenly in the room.
He is wearing a high pointed hat embroidered with astrological signs.
He has a long, stringy, and unkempt beard."> CR>)>
		<COND (<IN? ,PALANTIR-4 ,ADVENTURER>
		       <COND (,LIT
			      <TELL
%<TRAD "Lo Stregone si accorge che porti con te il Cristallo Nero e, con una fretta poco dignitosa, sparisce." "The Wizard notices that you carry the Black Crystal, and with an
unseemly haste, he disappears."> CR>)
			     (ELSE
			      <TELL
%<TRAD "Senti un improvviso risucchio d'aria, come se qualcosa fosse sparito." "You feel a sudden inrush of air as though something disappeared."> CR>)>
		       <REMOVE ,WIZARD>
		       <RTRUE>)
		      (<PROB 20>
		       <COND (,LIT
			      <TELL
%<TRAD "Borbotta qualcosa (soffocato dalla barba) e sparisce all'improvviso così come è venuto." "He mutters something (muffled by his beard) and disappears as suddenly
as he came."> CR>)
			     (ELSE
			      <TELL
%<TRAD "Senti un borbottio sommesso e confuso." "You hear low, confused muttering."> CR>)>
		       <REMOVE ,WIZARD>
		       <RTRUE>)>
		<COND (<IN? ,PALANTIR-1 ,ADVENTURER>
		       <SET PCNT <+ .PCNT 1>>)>
		<COND (<IN? ,PALANTIR-2 ,ADVENTURER>
		       <SET PCNT <+ .PCNT 1>>)>
		<COND (<IN? ,PALANTIR-3 ,ADVENTURER>
		       <SET PCNT <+ .PCNT 1>>)>
		<SET CAST-PROB <- 80 <* .PCNT 20>>>
		<COND (,LIT
		       <TELL
%<TRAD "Lo Stregone sfodera la bacchetta e la agita verso di te. La bacchetta comincia a emanare un debole bagliore azzurro." "The Wizard draws forth his wand and waves it in your direction. It
begins to glow with a faint blue glow."> CR>)
		      (ELSE
		       <TELL
%<TRAD "All'improvviso, illuminato dal debole bagliore azzurro di una bacchetta magica puntata verso di te, vedi lo Stregone!" "Suddenly, illuminated by the faint blue glow of a magic wand pointed
in your direction, you see the Wizard!"> CR>)>
		<COND (<PROB .CAST-PROB>
		       <MOVE ,WIZARD ,HERE>
		       <SETG SPELL? <RANDOM ,SPELLS>>
		       <PUTP ,ADVENTURER ,P?ACTION MAGIC-ACTOR>
		       <ENABLE <QUEUE I-WIZARD 
				      <+ 5
					 <RANDOM <- 30 <* 5 .PCNT>>>>>>
		       <COND (<PROB 75>
			      <TELL
%<TRAD "Lo Stregone, con voce profonda e risonante, pronuncia la parola «" "The Wizard, in a deep and resonant voice, speaks the word \"">
<GET ,SPELL-NAMES ,SPELL?> %<TRAD "!» Poi svanisce, ridacchiando tutto contento." "!\" He then vanishes, cackling gleefully."> CR>)
			     (T
			      <TELL
%<TRAD "Lo Stregone sussurra, quasi senza voce, una parola che comincia con la «F», poi sparisce ridacchiando con cattiveria." "The Wizard, almost inaudibly, whispers a word beginning with \"F,\"
and then disappears, chuckling nastily."> CR>)>
		       <REMOVE ,WIZARD>
		       <COND (<GET ,SPELL-HINTS ,SPELL?>
			      <TELL <GET ,SPELL-HINTS ,SPELL?> CR>)>
		       <COND (<EQUAL? ,SPELL? ,S-FALL>
			      <COND (<FSET? .WLOC ,VEHBIT>
				     %<TRAD '<TELL "All'improvviso cadi a capofitto fuori " DAL .WLOC ", come se qualcuno avesse voluto rovesciarl" FIN .WLOC "." CR> '<TELL
"You suddenly fall headlong out of the " D .WLOC " as though
someone had flipped it over." CR>>
				     <COND (<EQUAL? ,HERE ,WELL-TOP>
					    <JIGS-UP
%<TRAD "Precipiti fino in fondo al pozzo." "You plummet to the bottom of the shaft.">>)
					   (<AND <FSET? ,HERE ,NONLANDBIT>
						 <NOT <EQUAL? ,HERE
							      ,VOLCANO-BOTTOM
							      ,WELL-BOTTOM>>>
					    <JIGS-UP
%<TRAD "Fai un tuffo ad angelo piuttosto disordinato fino al fondo del vulcano." "You make a rather messy swan dive to the bottom of the volcano.">>)
					   (ELSE <MOVE ,WINNER ,HERE>)>)>)
			     (<EQUAL? ,SPELL? ,S-FLOAT>
			      <COND (<FSET? .WLOC ,VEHBIT>
				     %<TRAD '<TELL " Ti sollevi maestosamente " DAL .WLOC ", fermandoti un metro e mezzo più in alto, di lato." CR> '<TELL
" You rise majestically out of the " D .WLOC ", coming to a stop about five
feet above it and to one side." CR>>
				     <MOVE ,WINNER ,HERE>)
				    (T
				     <TELL
%<TRAD "Lentamente tu e tutte le tue cose vi sollevate in aria, fermandovi a un metro e mezzo da terra." "Slowly, you and all your belongings rise into the air, stopping after
about five feet."> CR>)>)
			     (<EQUAL? ,SPELL? ,S-FEEBLE>
			      <SETG LOAD-ALLOWED 50>
			      <COND (<SET F <FIRST? ,WINNER>>
				     %<TRAD '<TELL "Anzi, ti senti così debole che ti cade " THE .F "." CR> '<TELL
"In fact, you feel so weak that you drop the " D .F "." CR>>
				     <MOVE .F .WLOC>)>)
			     (<EQUAL? ,SPELL? ,S-FEAR>
			      <COND (<FSET? .WLOC ,VEHBIT>
				     %<TRAD '<TELL "Ti rannicchi in un angolo " DEL .WLOC ", sperando che lo Stregone non ti veda." CR> '<TELL
"You cower in the corner of the " D .WLOC ", hoping the wizard
won't see you." CR>>)
				    (T
				     <CRLF>
				     <RANDOM-WALK>)>)
			     (<EQUAL? ,SPELL? ,S-FUMBLE>
			      <SETG FUMBLE-NUMBER 3>
			      <SETG FUMBLE-PROB 25>
			      <COND (<SET F <FIRST? ,ADVENTURER>>
				     %<TRAD '<TELL "Ops! Ti è cadut" FIN .F " " THE .F "." CR> '<TELL
"Ooops! You dropped the " D .F "." CR>>
				     <MOVE .F .WLOC>)>)
			     (<EQUAL? ,SPELL? ,S-FILCH>
			      <COND (<ROB ,WINNER ,WIZARD-CASE>
				     <TELL
%<TRAD "Qualcosa che portavi con te è sparito!" "Something you are carrying has disappeared!"> CR>)>)
			     (<EQUAL? ,SPELL? ,S-FIERCE>
			      <TELL
%<TRAD "Lo Stregone borbotta qualcosa fra sé e, un attimo prima che tu lo raggiunga, svanisce." "The Wizard mumbles something under his breath, and just before you
reach him, he vanishes."> CR>)>
		       <RTRUE>)
		      (<PROB 50>
		       <REMOVE ,WIZARD>
		       <TELL
%<TRAD "Si sente un forte crepitio. Dalla manica dello Stregone esce fumo azzurro. Lui sospira e sparisce." "There is a loud crackling noise. Blue smoke rises from out of the
Wizard's sleeve. He sighs and disappears."> CR>)
		      (<PROB 50>
		       <REMOVE ,WIZARD>
		       <TELL
%<TRAD "Lo Stregone intona «" "The Wizard incants \""> <RANDOM-ELEMENT ,SPELL-NAMES> %<TRAD "!» ma non succede niente. Scuote la bacchetta. Non succede niente. Con un'occhiata un po' imbarazzata nella tua direzione, svanisce." "!\" but nothing
happens. He shakes the wand. Nothing happens. With a slightly
embarrassed glance in your direction, he vanishes."> CR>)
		      (T
		       <MOVE ,WIZARD ,HERE>
		       <TELL
%<TRAD "Lo Stregone sembra sul punto di dire qualcosa, ma ci ripensa, e ti scruta da sotto le sopracciglia folte." "The Wizard seems about to say something, but thinks better of it,
and peers at you from under his bushy eyebrows."> CR>)>)>>

<GLOBAL SPELL? <>>

<CONSTANT SPELLS 12>
<CONSTANT S-FEEBLE 1>
<CONSTANT S-FUMBLE 2>
<CONSTANT S-FEAR 3>
<CONSTANT S-FILCH 4>
<CONSTANT S-FREEZE 5>
<CONSTANT S-FALL 6>
<CONSTANT S-FERMENT 7>
<CONSTANT S-FIERCE 8>
<CONSTANT S-FLOAT 9>
<CONSTANT S-FIREPROOF 10>
<CONSTANT S-FENCE 11>
<CONSTANT S-FANTASIZE 12>

<GLOBAL SPELL-NAMES
	<LTABLE %<TRAD "Fiacca" "Feeble"> %<TRAD "Frolla" "Fumble">
		%<TRAD "Fifa" "Fear"> %<TRAD "Frega" "Filch">
		%<TRAD "Fermo" "Freeze"> %<TRAD "Frana" "Fall">
		%<TRAD "Fiasco" "Ferment"> %<TRAD "Feroce" "Fierce">
		%<TRAD "Fluttua" "Float"> %<TRAD "Fiammifugo" "Fireproof">
		%<TRAD "Fossato" "Fence"> %<TRAD "Fantastica" "Fantasize">>>

;"Solo v5: gli incantesimi detti in italiano (Fiacca, Frolla...) e le parole
  inglesi corrispondenti, che usa il resto del codice (W?FEEBLE...)."
%<ITA <GLOBAL INCANTESIMI-IT
	<TABLE <VOC "FIACCA" BUZZ> <VOC "FROLLA" BUZZ> <VOC "FIFA" BUZZ> <VOC "FREGA" BUZZ> <VOC "FERMO" BUZZ> <VOC "FRANA" BUZZ>
	       <VOC "FIASCO" BUZZ> <VOC "FEROCE" BUZZ> <VOC "FLUTTUA" BUZZ> <VOC "FIAMMIFUGO" BUZZ> <VOC "FOSSATO" BUZZ>
	       <VOC "FANTASTICA" BUZZ> <VOC "FRIGGI" BUZZ> <VOC "FLUORESCI" BUZZ> <VOC "FONDENTE" BUZZ>>>
      <GLOBAL INCANTESIMI-EN
	<TABLE <VOC "FEEBLE" BUZZ> <VOC "FUMBLE" BUZZ> <VOC "FEAR" BUZZ> <VOC "FILCH" BUZZ> <VOC "FREEZE" BUZZ> <VOC "FALL" BUZZ>
	       <VOC "FERMENT" BUZZ> <VOC "FIERCE" BUZZ> <VOC "FLOAT" BUZZ> <VOC "FIREPROOF" BUZZ> <VOC "FENCE" BUZZ>
	       <VOC "FANTASIZE" BUZZ> <VOC "FRY" BUZZ> <VOC "FLUORESCE" BUZZ> <VOC "FUDGE" BUZZ>>>>

<GLOBAL SPELL-HINTS
	<LTABLE
%<TRAD "All'improvviso ti senti stanchissimo." "All at once you feel very tired.">
<>
%<TRAD "Guardi lo Stregone terrorizzato. Scappi via, cercando di allontanarti il più possibile da lui." "You look at the Wizard in terror. You scramble away,
trying to get as far as possible from him.">
<>
%<TRAD "All'improvviso ti sembra che le tue membra si siano trasformate in pietra. Non riesci a muovere un muscolo." "Your limbs suddenly feel like they have turned to stone. You can't
move a muscle.">
<>
%<TRAD "Cominci a sentirti la testa leggera." "You begin to feel lightheaded.">
%<TRAD "Ti lanci contro lo Stregone, deciso a farlo a pezzi." "You rush at the Wizard, intending to tear him limb from limb.">
<>
<>
<>
<>>>

<GLOBAL SPELL-STOPS
	<LTABLE
%<TRAD "Ora ti senti più in forze." "You feel more energetic now.">
<>
%<TRAD "All'improvviso decidi che lo Stregone non è poi così terrificante..." "You suddenly decide that the Wizard isn't that terrifying...">
<>
%<TRAD "Il tuo mignolo comincia a muoversi, e poi tutto il corpo torna libero." "Your little finger begins to twitch, and then your whole body is free
again.">
<>
%<TRAD "Ora hai la testa più lucida." "Your head is clearer now.">
%<TRAD "Ora ti senti più calmo e meno arrabbiato." "You feel cooler and less angry now.">
%<TRAD "Ridiscendi piano a terra." "You sink quietly down again.">
<>
<>
<>>>

<ROUTINE ROB (WHO WHERE "AUX" N X (ROBBED? <>))
	 <SET X <FIRST? .WHO>>
	 <REPEAT ()
		 <COND (<NOT .X> <RETURN .ROBBED?>)>
		 <SET N <NEXT? .X>>
		 <COND (<RIPOFF .X .WHERE> <SET ROBBED? T>)>
		 <SET X .N>>>

<ROUTINE RIPOFF (X WHERE)
	 <COND (<AND <NOT <FSET? .X ,INVISIBLE>>
		     <GETPT .X ,P?VALUE>
		     <NOT <EQUAL? .X ,PALANTIR-1>>
		     <NOT <EQUAL? .X ,PALANTIR-2>>
		     <NOT <EQUAL? .X ,PALANTIR-3>>
		     <NOT <EQUAL? .X ,GOLD-KEY>>
		     <NOT <EQUAL? .X ,CANDY>>>
		<MOVE .X .WHERE>
		<FSET .X ,TOUCHBIT>
		<RTRUE>)>>

<ROUTINE WIZARD-CASE-FCN ()
	 <COND (<EQUAL? ,WINNER ,GENIE>
		<COND (<VERB? MUNG OPEN>
		       <REMOVE ,WIZARD-CASE>
		       <MOVE ,BROKEN-CASE ,TROPHY-ROOM>
		       <TELL
%<TRAD "Il demone riduce la teca in mille pezzi. Anche tutto quello che contiene va in frantumi." "The demon smashes the case into smithereens. Everything in it smashes
as well."> CR>)>)
	       (<AND <VERB? ENCHANT> <EQUAL? ,SPELL-USED ,W?FILCH>>
		<ROB ,WIZARD-CASE ,HERE>
		<SETG SPELL-HANDLED? T>
		<TELL
%<TRAD "Il contenuto della teca è disposto ai tuoi piedi." "The contents of the case are arrayed at your feet."> CR>)
	       (<VERB? OPEN MUNG CLOSE TAKE>
		<TELL
%<TRAD "La teca è protetta da un incantesimo terribile. Non puoi toccarla in nessun modo." "The case is protected by a fearful spell. You cannot touch it in any
way."> CR>)>>

<GLOBAL SPELL-HANDLED? <>>	;"T if handled before I-SPELL runs"
<GLOBAL WAND-ON <>>
<GLOBAL SPELL-USED <>>
<GLOBAL SPELL-VICTIM <>>

<ROUTINE WAND-FCN ()
	 <COND (<AND <VERB? TAKE PUT GIVE> <IN? ,WAND ,WIZARD>>
		<COND (<EQUAL? ,WINNER ,ADVENTURER>
		       <TELL %<TRAD "Lo Stregone te la strappa di mano." "The Wizard snatches it away."> CR>)
		      (<EQUAL? ,WINNER ,ROBOT>
		       <JIGS-UP
%<TRAD "Lo Stregone strappa via la bacchetta e mormora al robot la parola «Fluttua». Purtroppo il robot non ha un processore a virgola fluttuante e muore nel vano tentativo di dividere 4,85 per 3,62." "The Wizard snatches the wand away, muttering the word \"Float\" at the
robot. Unfortunately he has no floating-point processor and dies in a
vain attempt to divide 4.85 by 3.62.">>)>)
	       (<AND <VERB? WAVE>
		     <EQUAL? ,PRSI ,GRUE>>
	        <TELL
%<TRAD "Non si vede nessun grue, ma dal buio si leva un sibilo." "There is no grue in sight, but a hissing sound issues forth from the
darkness."> CR>)
	       (<VERB? WAVE RUB RAISE>
		<COND (<AND <EQUAL? ,PRSO ,WAND>
			    <NOT <IN? ,WAND ,WINNER>>>
		       <TELL %<TRAD "Non hai la bacchetta!" "You don't have the wand!"> CR>
		       <RTRUE>)
		      (<OR ,WAND-ON ,SPELL-USED ,SPELL-VICTIM>
		       <COND (<PROB 5>
			      <JIGS-UP
%<TRAD "La bacchetta si stava ancora ricaricando dall'ultimo uso. Scarica magia dappertutto. Ti trasformi in un rospo, la stanza si riempie di un odore fetido e succedono ogni sorta di altre cose schifose. Poi la bacchetta esplode!" "The wand was still recharging from its last use. It discharges magic all
over everything. You turn into a toad, the room fills with a fetid smell,
and all sorts of other grubby things happen. Then the wand explodes!">>)
			     (T
			      <TELL
%<TRAD "Ne sai proprio tanto di magia! Una bacchetta magica ha bisogno di tempo per ricaricarsi dopo l'uso! Rischi di mandarla in cortocircuito!" "A lot you know about magic! A magic wand takes a while to recharge
after use! You might cause it to short-circuit!"> CR>)>
		       <RTRUE>)
		      (<VERB? WAVE>
		       <COND (<AND <EQUAL? ,PRSO ,WAND> ,PRSI>
			      <SETG WAND-ON ,PRSI>
			      <SETG WAND-ON-LOC ,HERE>)
			     (T <TELL %<TRAD "Verso cosa?" "At what?"> CR> <RTRUE>)>)
		      (<VERB? RUB>
		       <COND (<AND <EQUAL? ,PRSI ,WAND> ,PRSO>
			      <SETG WAND-ON ,PRSO>)
			     (T <TELL %<TRAD "Toccare cosa?" "Touch what?"> CR> <RTRUE>)>)
		      (<VERB? RAISE>
		       <TELL %<TRAD "La bacchetta si scalda e sembra vibrare." "The wand grows warm and seems to vibrate."> CR>
		       <RTRUE>)>
		<COND (,WAND-ON
		       <SETG SPELL-USED <>>
		       <SETG SPELL-VICTIM <>>
		       <COND (<EQUAL? ,WAND-ON ,ME ,WAND>
			      <SETG WAND-ON <>>
			      <TELL
%<TRAD "Per fortuna un blocco di sicurezza impedisce il circolo vizioso fatale che ne deriverebbe." "Fortunately a safety interlock prevents the fatal feedback loop that
this would cause."> CR>)
			     (T
			      %<TRAD '<TELL "La bacchetta si scalda, " THE ,WAND-ON " sembra emanare un debole bagliore di essenze magiche e ti senti pervaso di potere." CR> '<TELL
"The wand grows warm, the " D ,WAND-ON " seems to glow dimly with
magical essences, and you feel suffused with power." CR>>)>
		       <ENABLE <QUEUE I-WAND 2>>)>
		T)>>

<GLOBAL WAND-ON-LOC <>>

<ROUTINE I-WAND ()
	 <COND (<AND ,WAND-ON
		     <OR <EQUAL? ,WAND-ON-LOC ,HERE>
			 <IN? ,WAND-ON ,WINNER>>>
		%<TRAD '<TELL CTHE ,WAND-ON " smette di brillare e il potere dentro di te si affievolisce." CR> '<TELL
"The " D ,WAND-ON " stops glowing and the power within you weakens." CR>>
		<SETG WAND-ON <>>
		<RTRUE>)
	       (T
		<SETG WAND-ON <>>
		<RFALSE>)>>

<ROUTINE WIZARD-QUARTERS-FCN (RARG "AUX" PICK L)
	 <COND (<EQUAL? .RARG ,M-LOOK ,M-FLASH>
		<TELL
%<TRAD "Qui vive lo Stregone di Frobozz. La stanza è " "This is where the Wizard of Frobozz lives. The room is ">>
		<SET L <GET ,WIZQDESCS 0>>
		<SET PICK <RANDOM .L>>
		<COND (<EQUAL? .PICK ,WIZQLAST>
		       <COND (<EQUAL? .PICK .L>
			      <SET PICK <- .PICK 1>>)
			     (T
			      <SET PICK <+ .PICK 1>>)>)>
		<SETG WIZQLAST .PICK>
		<TELL <GET ,WIZQDESCS .PICK> CR>)>>

<GLOBAL WIZQLAST 0>

<GLOBAL WIZQDESCS
	<LTABLE
%<TRAD "arredata con pochi mobili e di un'austerità quasi monacale." "sparsely furnished and almost monkish in its austerity.">
%<TRAD "un serraglio sfarzoso uscito da una fiaba araba." "an opulently furnished seraglio out of an Arabian folktale.">
%<TRAD "arredata in stile Luigi XIV." "decorated in the Louis XIV style.">
%<TRAD "sovrastata da palme e liane. L'unico mobile è un'amaca." "overhung with palm-trees and lianas. The only furniture is a hammock.">
%<TRAD "fatta di una delicata e sottile materia di nuvole." "constructed of delicate and wispy cloud-stuffs.">
%<TRAD "arredata in plastica e metallo e sembra la plancia di comando di un'astronave." "furnished in plastic and metal and looks like the control deck of a
spaceship.">
%<TRAD "una camera da letto di periferia degli anni '50, completa di letti a castello." "a suburban bedroom out of the 1950's, complete with bunk beds.">
%<TRAD "una grotta umida e poco illuminata, con il pavimento coperto di pellicce e vecchie ossa." "a dank and dimly lighted cave, its floor piled with furs and old bones.">>>

<ROUTINE BRIDGE-FCN ()
	 <COND (<VERB? CROSS>
		<DO-WALK ,P?CROSS>)
	       (<VERB? LEAP>
		<JIGS-UP
%<TRAD "Esegui un perfetto tuffo ad angelo nell'abisso sottostante." "You execute a perfect swan-dive into the depths below.">>)>>

;"misc. routines"

<ROUTINE STREAM-FCN ()
	 <COND (<VERB? SWIM THROUGH>
		<TELL %<TRAD "Non puoi nuotare nel torrente." "You can't swim in the stream."> CR>)
	       (<VERB? CROSS>
		<TELL %<TRAD "Dovrai trovare un guado o un ponte." "You'll have to find a ford or a bridge."> CR>)>>

<ROUTINE CHASM-FCN ()
	 <COND (<OR <VERB? LEAP>
		    <AND <VERB? PUT> <EQUAL? ,PRSO ,ME>>>
		<TELL
%<TRAD "Per una volta, guardi prima di saltare. Ti rendi conto che non sopravvivresti mai." "For a change, you look before leaping. You realize you would
never survive."> CR>)
	       (<VERB? CROSS>
		<TELL %<TRAD "Dovrai trovare un ponte." "You'll have to find a bridge."> CR>)
	       (<AND <VERB? PUT> <EQUAL? ,PRSI ,PSEUDO-OBJECT>>
		%<TRAD '<TELL CTHE ,PRSO " precipita nel baratro e scompare alla vista." CR> '<TELL
"The " D ,PRSO " drops out of sight into the chasm." CR>>
		<REMOVE ,PRSO>)>>

<ROUTINE TUNNEL-OBJECT ()
	 <COND (<AND <VERB? THROUGH> <GETPT ,HERE ,P?IN>>
		<DO-WALK ,P?IN> <RTRUE>)
	       (T <PATH-OBJECT>)>>

<ROUTINE STALA-PSEUDO ()
	 <COND (<VERB? TAKE MUNG>
		<TELL
%<TRAD "Quelle che riesci a raggiungere sono troppo grosse per staccarle." "The only ones you can reach are too large to successfully break off."> CR>)>>

<ROUTINE MOSS-FCN ()
	 <COND (<VERB? TAKE RUB>
		<TELL
%<TRAD "Un po' di muschio ti resta addosso, ma smette subito di brillare una volta strappato dal suo ambiente." "Some of the moss rubs off on you, but it stops glowing very quickly
once plucked from its environment."> CR>)>>

<ROUTINE ROSE-BUSH-FCN ()
	 <COND (<VERB? TAKE>
		<TELL
%<TRAD "Ti pungi un dito cercando di prendere una rosa e ti ritrai seccato. Sembrava quasi che la rosa avesse spostato le spine sulla tua strada." "You prick your finger trying to take a rose, and jump back annoyed.
The rose almost seemed to move its thorns into your path."> CR>)>>

<ROUTINE I-SPELL ()
	 <COND (<AND <NOT ,SPELL-HANDLED?> ,SPELL-VICTIM>
		<PERFORM ,V?DISENCHANT ,SPELL-VICTIM>)>
	 <SETG SPELL-HANDLED? <>>
	 <SETG WAND-ON <>>
	 <SETG SPELL-USED <>>
	 <SETG SPELL-VICTIM <>>>

<GLOBAL FANTASIES
	<LTABLE %<TRAD "un mucchio di gioielli" "pile of jewels"> %<TRAD "un lingotto d'oro" "gold ingot"> %<TRAD "un basilisco" "basilisk">
		%<TRAD "un forziere rigonfio" "bulging chest"> %<TRAD "una sfera gialla" "yellow sphere"> %<TRAD "un grue" "grue">
		%<TRAD "un congresso di stregoni" "convention of wizards"> %<TRAD "una copia di ZORK I" "copy of ZORK I">>>

^/L

;"special-cased routines"

<ROUTINE V-DIAGNOSE ()
	 <COND (,DEAD <TELL %<TRAD "Sei morto." "You are dead.">>)
	       (<EQUAL? ,SPELL? ,S-FERMENT>
		<TELL %<TRAD "Sei ubriaco." "You are drunk.">>)
	       (<EQUAL? ,SPELL? ,S-FEEBLE>
		<TELL %<TRAD "Al momento sembri insolitamente debole." "You seem unusually weak right now.">>)
	       (<EQUAL? ,SPELL? ,S-FLOAT>
		<TELL %<TRAD "Ti senti piuttosto leggero." "You seem somewhat light.">>)
	       (<EQUAL? ,SPELL? ,S-FREEZE>
		<TELL %<TRAD "Sei congelato." "You are frozen stiff.">>)
	       (ELSE <TELL %<TRAD "Sei in perfetta salute." "You are in perfect health.">>)>
	 <CRLF>
	 <COND (<NOT <0? ,DEATHS>>
		<TELL %<TRAD "Sei stato ucciso " "You have been killed ">>
		<COND (<1? ,DEATHS> <TELL %<TRAD "una volta." "once.">>)
		      (<EQUAL? ,DEATHS 2> <TELL %<TRAD "due volte." "twice.">>)
		      (T <TELL %<TRAD "un'infinità di volte." "an awful lot.">>)>
		<CRLF>)>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	 #DECL ((ASK?) <OR ATOM FALSE>)
	 <TELL %<TRAD "Il tuo punteggio " "Your score ">>
	 <COND (.ASK? <TELL %<TRAD "sarebbe " "would be ">>) (ELSE <TELL %<TRAD "è " "is ">>)>
	 <TELL N ,SCORE>
	 <TELL %<TRAD " (su un totale di 400 punti), in " " (total of 400 points), in ">>
	 <TELL N ,MOVES>
	 <COND (<1? ,MOVES> <TELL %<TRAD " mossa." " move.">>) (ELSE <TELL %<TRAD " mosse." " moves.">>)>
	 <CRLF>
	 <TELL %<TRAD "Questo punteggio ti vale il grado di " "This score gives you the rank of ">>
	 <COND (<EQUAL? ,SCORE 400> <TELL %<TRAD "Maestro Avventuriero" "Master Adventurer">>
		<COND (<NOT ,WON-FLAG>
		       <TELL %<TRAD ", eppure senti che non hai ancora finito" ", but somehow you don't feel done">>)>)
	       (<G? ,SCORE 360> <TELL %<TRAD "Mago" "Wizard">>)
	       (<G? ,SCORE 320> <TELL %<TRAD "Maestro" "Master">>)
	       (<G? ,SCORE 240> <TELL %<TRAD "Avventuriero" "Adventurer">>)
	       (<G? ,SCORE 160> <TELL %<TRAD "Giovane Avventuriero" "Junior Adventurer">>)
	       (<G? ,SCORE 80> <TELL %<TRAD "Avventuriero Novizio" "Novice Adventurer">>)
	       (<G? ,SCORE 40> <TELL %<TRAD "Avventuriero Dilettante" "Amateur Adventurer">>)
	       (T <TELL %<TRAD "Principiante" "Beginner">>)>
	 <TELL "." CR>
	 ,SCORE>

<ROUTINE JIGS-UP ("OPTIONAL" (DESC <>) (PLAYER? <>))
 	 #DECL ((PLAYER?) <OR ATOM FALSE>)
 	 <COND (.DESC <TELL .DESC CR>)>
	 <COND (<NOT <EQUAL? ,ADVENTURER ,WINNER>>
		%<TRAD '<TELL "
|    ****  " CTHE ,WINNER " è mort" FIN ,WINNER "  ****
|
|"> '<TELL "
|    ****  The " D ,WINNER " has died  ****
|
|">>
		<REMOVE ,WINNER>
		<SETG WINNER ,ADVENTURER>
		<SETG HERE <LOC ,WINNER>>
		<RFATAL>)>
	 <PROG ()
	       <SCORE-UPD -10>
	       <TELL %<TRAD "
|    ****  Sei morto  ****
|
|" "
|    ****  You have died  ****
|
|">>
	       <SETG DEAD T>
		 <SETG SPELL? <>>
		 <PUTP ,ADVENTURER ,P?ACTION 0>
		 <SETG DEATHS <+ ,DEATHS 1>>
		 <MOVE ,WINNER ,HERE>
		 <TELL
%<TRAD "Vediamo un po'... Be', probabilmente ti meriti un'altra possibilità. Non riesco a rimetterti del tutto in sesto, ma non si può avere tutto." "Now, let's take a look here...
Well, you probably deserve another chance. I can't quite fix you
up completely, but you can't have everything."> CR CR>
		 <FCLEAR ,DEAD-PALANTIR-1 ,TOUCHBIT>
		 <FCLEAR ,DEAD-PALANTIR-2 ,TOUCHBIT>
		 <FCLEAR ,DEAD-PALANTIR-3 ,TOUCHBIT>
		 <RANDOMIZE-OBJECTS>
		 <GOTO ,DEAD-PALANTIR-1>
		 <SETG P-CONT <>>
		 <KILL-INTERRUPTS>
		 <RFATAL>>>

<ROUTINE RANDOMIZE-OBJECTS ("AUX" (R <>) F N L)
	 <COND (<IN? ,LAMP ,WINNER>
		<MOVE ,LAMP ,INSIDE-BARROW>)>
	 <SET N <FIRST? ,WINNER>>
	 <REPEAT ()
		 <SET F .N>
		 <COND (<NOT .F> <RETURN>)>
		 <SET N <NEXT? .F>>
		 <COND (<AND <EQUAL? .F ,BILLS ,PORTRAIT>
			     <OR <EQUAL? ,HERE ,VAULT ,DEPOSITORY ,OFFICE>
				 <EQUAL? ,HERE ,SMALL-ROOM>>>
			<MOVE .F ,HERE>)
		       (<OR <EQUAL? .F ,GOLD-KEY>
			    <EQUAL? .F ,CANDY>
			    <EQUAL? .F ,PALANTIR-1>
			    <EQUAL? .F ,PALANTIR-2>
			    <EQUAL? .F ,PALANTIR-3>>
			<MOVE .F ,CAROUSEL-ROOM>)
		       (<FSET? .F ,STAGGERED>
			<MOVE .F ,WIZARD-CASE>)
		       (ELSE
			<MOVE .F ,GAZEBO-ROOM>)>>>

<ROUTINE KILL-INTERRUPTS ()
	 <DISABLE <INT I-GNOME>>
	 <DISABLE <INT I-LEDGE>>
	 <DISABLE <INT I-NERVOUS>>
	 <DISABLE <INT I-ZGNOME-OUT>>
	 <DISABLE <INT I-ZGNOME>>
	 <DRAGON-LEAVES>
	 <DISABLE <INT I-MATCH>>
	 <RTRUE>>

<ROUTINE FIND-WEAPON (O "AUX" W)
	 <SET W <FIRST? .O>>
	 <COND (<NOT .W>
		<RFALSE>)>
	 <REPEAT ()
		 <COND (<EQUAL? .W ,SWORD>
			<RETURN .W>)
		       (<NOT <SET W <NEXT? .W>>> <RFALSE>)>>>

<ROUTINE BUCKET-CONT ()
	 <COND (<AND <VERB? TAKE> <NOT <IN? ,WINNER ,BUCKET>>>
	        <TELL %<TRAD "Per arrivarci dovrai entrare nel secchio." "You'll need to get in the bucket to reach it."> CR>)>>
;"Lanterna, solo v5: il titolo in caratteri grandi all'avvio (scritta nuova,
  niente grafica originale). HLIGHT 8 = carattere a spaziatura fissa.
  Il sito lo sostituisce con il titolo in pixel art (web/grafica/zork2.svg)."
<VERSION? (ZIP)
 (T
  <ROUTINE TITOLO-ZORK ()
	<HLIGHT 8>
	<TELL CR
" #######   ######   ######   ##   ##      ####  ####" CR
"     ##   ##    ##  ##   ##  ##  ##        ##    ##" CR
"   ##     ##    ##  ######   #####         ##    ##" CR
" ##       ##    ##  ##  ##   ##  ##        ##    ##" CR
" #######   ######   ##   ##  ##   ##      ####  ####" CR CR>
	<HLIGHT 0>>)>
