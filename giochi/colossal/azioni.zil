"AZIONI: i verbi, da actions.c. Ogni routine riceve il verbo V e l'oggetto O (INTR se
 manca) e dice al ciclo dei comandi (turno.zil) come proseguire."

<CONSTANT VAI-FINE 1>		;"GO_TERMINATE: NUOVO è già deciso"
<CONSTANT VAI-MOSSA 2>		;"GO_MOVE: si ridescrive il luogo"
<CONSTANT VAI-CIMA 3>		;"GO_TOP"
<CONSTANT FATTO 4>		;"GO_CLEAROBJ"
<CONSTANT VAI-SUGG 5>		;"GO_CHECKHINT"
<CONSTANT PAROLA2 6>		;"GO_WORD2: si riparte dalla seconda parola"
<CONSTANT CHE-COSA 7>		;"GO_UNKNOWN: manca l'oggetto"
<CONSTANT SVEGLI 8>		;"GO_DWARFWAKE: i nani si svegliano"

<ROUTINE E (M) <DICI .M> ,FATTO>				;"messaggio e basta"
<ROUTINE SOLITO (V) <PARLA <GET ,MSG-AZIONI .V>> ,FATTO>	;"la risposta normale del verbo"

<ROUTINE A-ATTACCA (V O "AUX" (N 0) K I)
	<COND (<EQUAL? .O ,INTR>
	       <COND (<G? <NANO-IN ,QUI> 0> <SET O ,N-DWARF> <SET N <+ .N 1>>)>
	       <COND (<QUI? ,N-SNAKE> <SET O ,N-SNAKE> <SET N <+ .N 1>>)>
	       <COND (<AND <STA? ,N-DRAGON> <EQUAL? <GET ,STATO ,N-DRAGON> ,S-DRAGON-BARS>>
		      <SET O ,N-DRAGON> <SET N <+ .N 1>>)>
	       <COND (<STA? ,N-TROLL> <SET O ,N-TROLL> <SET N <+ .N 1>>)>
	       <COND (<STA? ,N-OGRE> <SET O ,N-OGRE> <SET N <+ .N 1>>)>
	       <COND (<AND <QUI? ,N-BEAR> <EQUAL? <GET ,STATO ,N-BEAR> ,S-UNTAMED-BEAR>>
		      <SET O ,N-BEAR> <SET N <+ .N 1>>)>
	       <COND (<EQUAL? .O ,INTR>
		      <COND (<AND <QUI? ,N-BIRD> <NOT <EQUAL? .V ,A-THROW>>>
			     <SET O ,N-BIRD> <SET N <+ .N 1>>)>
		      <COND (<AND <QUI? ,N-VEND> <NOT <EQUAL? .V ,A-THROW>>>
			     <SET O ,N-VEND> <SET N <+ .N 1>>)>
		      <COND (<OR <QUI? ,N-CLAM> <QUI? ,N-OYSTER>>
			     <SET O ,N-CLAM> <SET N <+ .N 1>>)>)>
	       <COND (<G? .N 1> <RETURN ,CHE-COSA>)>)>
	<COND (<EQUAL? .O ,N-BIRD>
	       <COND (,CHIUSA <E ,M-UNHAPPY-BIRD>)
		     (T <VIA ,N-BIRD> <E ,M-BIRD-DEAD>)>)
	      (<EQUAL? .O ,N-VEND>
	       <CAMBIA ,N-VEND <COND (<EQUAL? <GET ,STATO ,N-VEND> ,S-VEND-BLOCKS> ,S-VEND-UNBLOCKS)
				     (T ,S-VEND-BLOCKS)>>
	       ,FATTO)
	      (<EQUAL? .O ,N-BEAR>
	       <SET K <GET ,STATO ,N-BEAR>>
	       <E <COND (<EQUAL? .K ,S-UNTAMED-BEAR> ,M-BEAR-HANDS)
			(<EQUAL? .K ,S-BEAR-DEAD> ,M-ALREADY-DEAD)
			(T ,M-BEAR-CONFUSED)>>)
	      (<AND <EQUAL? .O ,N-DRAGON> <EQUAL? <GET ,STATO ,N-DRAGON> ,S-DRAGON-BARS>>
	       <A-DRAGO>)
	      (<EQUAL? .O ,N-OGRE>
	       <DICI ,M-OGRE-DODGE>
	       <COND (<ZERO? <NANO-IN ,QUI>> <RETURN ,FATTO>)>
	       <DICI ,M-KNIFE-THROWN>
	       <VIA ,N-OGRE>
	       <SET K 0>
	       <SET I 0>
	       <REPEAT ()
		       <COND (<IGRTR? I <- ,N-NANI 1>> <RETURN>)
			     (<EQUAL? <GET ,NANO-LOC .I> ,QUI>
			      <SET K <+ .K 1>>
			      <PUT ,NANO-LOC .I ,Q-LONGWEST>
			      <PUT ,NANO-VISTO .I 0>)>>
	       <E <COND (<G? .K 1> ,M-OGRE-PANIC1) (T ,M-OGRE-PANIC2)>>)
	      (<EQUAL? .O ,INTR> <E ,M-NO-TARGET>)
	      (<EQUAL? .O ,N-CLAM ,N-OYSTER> <E ,M-SHELL-IMPERVIOUS>)
	      (<EQUAL? .O ,N-SNAKE> <E ,M-SNAKE-WARNING>)
	      (<EQUAL? .O ,N-DWARF>
	       <COND (,CHIUSA ,SVEGLI) (T <E ,M-BARE-HANDS-QUERY>)>)
	      (<EQUAL? .O ,N-DRAGON> <E ,M-ALREADY-DEAD>)
	      (<EQUAL? .O ,N-TROLL> <E ,M-ROCKY-TROLL>)
	      (T <SOLITO .V>)>>

<ROUTINE A-DRAGO ("AUX" (I 0))
	<DICI ,M-BARE-HANDS-QUERY>
	<COND (<NOT <SI-NO 0>> <DICI ,M-NASTY-DRAGON> <RETURN ,VAI-MOSSA>)>
	<CAMBIA ,N-DRAGON ,S-DRAGON-DEAD>
	<PUT ,STATO ,N-RUG ,S-RUG-FLOOR>
	<SPOSTA <+ ,N-DRAGON ,NOB> -1>
	<SPOSTA <+ ,N-RUG ,NOB> 0>
	<SPOSTA ,N-DRAGON ,Q-SECRET5>
	<SPOSTA ,N-RUG ,Q-SECRET5>
	<POSA ,N-BLOOD ,Q-SECRET5>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<EQUAL? <GET ,DOVE .I> <GET ,PLAC ,N-DRAGON> <GET ,FIXD ,N-DRAGON>>
		       <SPOSTA .I ,Q-SECRET5>)>>
	<SETG QUI ,Q-SECRET5>
	,VAI-MOSSA>

;"FEE FIE FOE FOO, in ordine: riporta le uova d'oro."
<ROUTINE A-PAROLONE (W "AUX" (F <COND (<L? ,FOOBAR 0> <- 0 ,FOOBAR>) (T ,FOOBAR)>))
	<COND (<AND <ZERO? .F> <NOT <EQUAL? .W ,A-FEE>>> <E ,M-NOTHING-HAPPENS>)
	      (<OR <AND <ZERO? .F> <EQUAL? .W ,A-FEE>>
		   <AND <EQUAL? .F ,A-FEE> <EQUAL? .W ,A-FIE>>
		   <AND <EQUAL? .F ,A-FIE> <EQUAL? .W ,A-FOE>>
		   <AND <EQUAL? .F ,A-FOE> <EQUAL? .W ,A-FOO>>>
	       <SETG FOOBAR .W>
	       <COND (<NOT <EQUAL? .W ,A-FOO>> <RETURN <E ,M-OK-MAN>>)>
	       <SETG FOOBAR 0>
	       <COND (<OR <EQUAL? <GET ,DOVE ,N-EGGS> <GET ,PLAC ,N-EGGS>>
			  <AND <HA? ,N-EGGS> <EQUAL? ,QUI <GET ,PLAC ,N-EGGS>>>>
		      <RETURN <E ,M-NOTHING-HAPPENS>>)>
	       <COND (<AND <ZERO? <GET ,DOVE ,N-EGGS>>
			   <ZERO? <GET ,DOVE ,N-TROLL>>
			   <EQUAL? <GET ,STATO ,N-TROLL> ,S-TROLL-UNPAID>>
		      <PUT ,STATO ,N-TROLL ,S-TROLL-PAIDONCE>)>
	       <PARLA-DI ,DESCRIZIONI ,N-EGGS
			 <COND (<QUI? ,N-EGGS> ,S-EGGS-VANISHED)
			       (<EQUAL? ,QUI <GET ,PLAC ,N-EGGS>> ,S-EGGS-HERE)
			       (T ,S-EGGS-DONE)>>
	       <SPOSTA ,N-EGGS <GET ,PLAC ,N-EGGS>>
	       ,FATTO)
	      (T
	       <SETG FOOBAR 0>
	       <E <COND (,GRANDI-PAROLE ,M-START-OVER) (T ,M-WELL-POINTLESS)>>)>>

<ROUTINE A-ESPLODI ()
	<COND (<OR <MAI-VISTO? ,N-ROD2> <NOT ,CHIUSA>>
	       <RETURN <E ,M-REQUIRES-DYNAMITE>>)
	      (<QUI? ,N-ROD2> <SETG ESITO 1> <DICI ,M-SPLATTER-MESSAGE>)
	      (<EQUAL? ,QUI ,Q-NE> <SETG ESITO 2> <DICI ,M-DEFEAT-MESSAGE>)
	      (T <SETG ESITO 3> <DICI ,M-VICTORY-MESSAGE>)>
	<FINE T>
	,FATTO>

<ROUTINE A-ROMPI (V O)
	<COND (<EQUAL? .O ,N-MIRROR>
	       <COND (,CHIUSA <CAMBIA ,N-MIRROR ,S-MIRROR-BROKEN> ,SVEGLI)
		     (T <E ,M-TOO-FAR>)>)
	      (<AND <EQUAL? .O ,N-VASE> <EQUAL? <GET ,STATO ,N-VASE> ,S-VASE-WHOLE>>
	       <COND (<HA? ,N-VASE> <POSA ,N-VASE ,QUI>)>
	       <CAMBIA ,N-VASE ,S-VASE-BROKEN>
	       <PUT ,FISSO ,N-VASE -1>
	       ,FATTO)
	      (T <SOLITO .V>)>>

<ROUTINE A-PRENDI (V O "AUX" K)
	<COND (<EQUAL? .O ,INTR>
	       <SET O <GET ,ATLOC ,QUI>>
	       <COND (<OR <ZERO? .O> <GET ,LINK .O> <G? <NANO-IN ,QUI> 0>>
		      <RETURN ,CHE-COSA>)>
	       <COND (<NOT <L? .O ,NOB>> <SET O <- .O ,NOB>>)>)>
	<COND (<HA? .O> <RETURN <SOLITO .V>>)
	      (<EQUAL? .O ,N-MESSAG>
	       <DICI ,M-REMOVE-MESSAGE>
	       <VIA ,N-MESSAG>
	       <RETURN ,FATTO>)
	      (<GET ,FISSO .O>
	       <RETURN
		<E <COND (<AND <EQUAL? .O ,N-PLANT>
			       <OR <EQUAL? <GET ,STATO ,N-PLANT> ,S-PLANT-THIRSTY>
				   <RIPOSTO? ,N-PLANT>>>
			  ,M-DEEP-ROOTS)
			 (<AND <EQUAL? .O ,N-BEAR> <EQUAL? <GET ,STATO ,N-BEAR> ,S-SITTING-BEAR>>
			  ,M-BEAR-CHAINED)
			 (<AND <EQUAL? .O ,N-CHAIN>
			       <NOT <EQUAL? <GET ,STATO ,N-BEAR> ,S-UNTAMED-BEAR>>>
			  ,M-STILL-LOCKED)
			 (<AND <EQUAL? .O ,N-RUG> <EQUAL? <GET ,STATO ,N-RUG> ,S-RUG-HOVER>>
			  ,M-RUG-HOVERS)
			 (<EQUAL? .O ,N-URN> ,M-URN-NOBUDGE)
			 (<EQUAL? .O ,N-CAVITY> ,M-DOUGHNUT-HOLES)
			 (<EQUAL? .O ,N-BLOOD> ,M-FEW-DROPS)
			 (<EQUAL? .O ,N-SIGN> ,M-HAND-PASSTHROUGH)
			 (T ,M-YOU-JOKING)>>>)>
	<COND (<EQUAL? .O ,N-WATER ,N-OIL>
	       <COND (<OR <NOT <QUI? ,N-BOTTLE>> <NOT <EQUAL? <LIQUIDO> .O>>>
		      <COND (<NOT <HA? ,N-BOTTLE>> <RETURN <E ,M-NO-CONTAINER>>)
			    (<EQUAL? <GET ,STATO ,N-BOTTLE> ,S-EMPTY-BOTTLE>
			     <RETURN <A-RIEMPI .V ,N-BOTTLE>>)
			    (T <RETURN <E ,M-BOTTLE-FULL>>)>)>
	       <SET O ,N-BOTTLE>)>
	<COND (<NOT <L? ,CARICO 7>> <RETURN <E ,M-CARRY-LIMIT>>)>
	<SET K <GET ,STATO ,N-BIRD>>
	<COND (<AND <EQUAL? .O ,N-BIRD>
		    <NOT <EQUAL? .K ,S-BIRD-CAGED>>
		    <NOT <RIPOSTO? ,N-BIRD>>>
	       <COND (<EQUAL? .K ,S-BIRD-FOREST-UNCAGED>
		      <VIA ,N-BIRD>
		      <RETURN <E ,M-BIRD-CRAP>>)
		     (<NOT <HA? ,N-CAGE>> <RETURN <E ,M-CANNOT-CARRY>>)
		     (<HA? ,N-ROD> <RETURN <E ,M-BIRD-EVADES>>)>
	       <PUT ,STATO ,N-BIRD ,S-BIRD-CAGED>)>
	<COND (<AND <EQUAL? .O ,N-BIRD ,N-CAGE> <STATO? ,N-BIRD ,S-BIRD-CAGED>>
	       <PRENDI <- <+ ,N-BIRD ,N-CAGE> .O> ,QUI>)>
	<PRENDI .O ,QUI>
	<COND (<AND <EQUAL? .O ,N-BOTTLE> <LIQUIDO>>
	       <PUT ,DOVE <LIQUIDO> ,IN-MANO>)>
	<COND (<AND <GEMMA? .O> <GET ,STATO .O>>
	       <PUT ,STATO .O 0>
	       <PUT ,STATO ,N-CAVITY ,S-CAVITY-EMPTY>)>
	<E ,M-OK-MAN>>

<ROUTINE A-CATENA (V "AUX" (B <GET ,STATO ,N-BEAR>))
	<COND (<NOT <EQUAL? .V ,A-LOCK>>
	       <COND (<EQUAL? .B ,S-UNTAMED-BEAR> <E ,M-BEAR-BLOCKS>)
		     (<EQUAL? <GET ,STATO ,N-CHAIN> ,S-CHAIN-HEAP> <E ,M-ALREADY-UNLOCKED>)
		     (T
		      <PUT ,STATO ,N-CHAIN ,S-CHAIN-HEAP>
		      <PUT ,FISSO ,N-CHAIN 0>
		      <COND (<EQUAL? .B ,S-BEAR-DEAD> <PUT ,FISSO ,N-BEAR -1>)
			    (T
			     <PUT ,STATO ,N-BEAR ,S-CONTENTED-BEAR>
			     <PUT ,FISSO ,N-BEAR 0>)>
		      <E ,M-CHAIN-UNLOCKED>)>)
	      (<NOT <EQUAL? <GET ,STATO ,N-CHAIN> ,S-CHAIN-HEAP>> <E ,M-ALREADY-LOCKED>)
	      (<NOT <EQUAL? ,QUI <GET ,PLAC ,N-CHAIN>>> <E ,M-NO-LOCKSITE>)
	      (T
	       <PUT ,STATO ,N-CHAIN ,S-CHAIN-FIXED>
	       <COND (<HA? ,N-CHAIN> <POSA ,N-CHAIN ,QUI>)>
	       <PUT ,FISSO ,N-CHAIN -1>
	       <E ,M-CHAIN-LOCKED>)>>

<ROUTINE A-POSA (V O "AUX" K)
	<COND (<AND <EQUAL? .O ,N-ROD> <NOT <HA? ,N-ROD>> <HA? ,N-ROD2>>
	       <SET O ,N-ROD2>)>
	<COND (<NOT <HA? .O>> <RETURN <SOLITO .V>>)
	      (<AND <GEMMA? .O>
		    <STA? ,N-CAVITY>
		    <NOT <EQUAL? <GET ,STATO ,N-CAVITY> ,S-CAVITY-FULL>>>
	       <RETURN <A-INCASTONA .O>>)
	      (<AND <EQUAL? .O ,N-COINS> <QUI? ,N-VEND>>
	       <VIA ,N-COINS>
	       <POSA ,N-BATTERY ,QUI>
	       <PARLA-DI ,DESCRIZIONI ,N-BATTERY ,S-FRESH-BATTERIES>
	       <RETURN ,FATTO>)>
	<COND (<EQUAL? <LIQUIDO> .O> <SET O ,N-BOTTLE>)>
	<COND (<AND <EQUAL? .O ,N-BOTTLE> <LIQUIDO>> <PUT ,DOVE <LIQUIDO> 0>)>
	<COND (<AND <EQUAL? .O ,N-BEAR> <STA? ,N-TROLL>>
	       <CAMBIA ,N-TROLL ,S-TROLL-GONE>
	       <SPOSTA ,N-TROLL 0>
	       <SPOSTA <+ ,N-TROLL ,NOB> 0>
	       <TROLL-AL-PONTE ,N-TROLL2>
	       <RIMESCOLA ,N-CHASM>
	       <POSA .O ,QUI>
	       <RETURN ,FATTO>)
	      (<AND <EQUAL? .O ,N-VASE> <NOT <EQUAL? ,QUI <GET ,PLAC ,N-PILLOW>>>>
	       <CAMBIA ,N-VASE <COND (<STA? ,N-PILLOW> ,S-VASE-WHOLE) (T ,S-VASE-DROPPED)>>
	       <COND (<NOT <EQUAL? <GET ,STATO ,N-VASE> ,S-VASE-WHOLE>>
		      <PUT ,FISSO ,N-VASE -1>)>
	       <POSA .O ,QUI>
	       <RETURN ,FATTO>)>
	<COND (<AND <EQUAL? .O ,N-CAGE> <EQUAL? <GET ,STATO ,N-BIRD> ,S-BIRD-CAGED>>
	       <POSA ,N-BIRD ,QUI>)>
	<COND (<EQUAL? .O ,N-BIRD>
	       <COND (<AND <STA? ,N-DRAGON> <EQUAL? <GET ,STATO ,N-DRAGON> ,S-DRAGON-BARS>>
		      <DICI ,M-BIRD-BURNT>
		      <VIA ,N-BIRD>
		      <RETURN ,FATTO>)
		     (<QUI? ,N-SNAKE>
		      <DICI ,M-BIRD-ATTACKS>
		      <COND (,CHIUSA <RETURN ,SVEGLI>)>
		      <VIA ,N-SNAKE>
		      <PUT ,STATO ,N-SNAKE ,S-SNAKE-CHASED>)
		     (T <DICI ,M-OK-MAN>)>
	       <PUT ,STATO ,N-BIRD <COND (<COND? ,QUI ,B-FOREST> ,S-BIRD-FOREST-UNCAGED)
					 (T ,S-BIRD-UNCAGED)>>
	       <POSA .O ,QUI>
	       <RETURN ,FATTO>)>
	<DICI ,M-OK-MAN>
	<POSA .O ,QUI>
	,FATTO>

;"Una gemma nella cavità: smeraldo e rubino comandano il tappeto."
<ROUTINE A-INCASTONA (O "AUX" K (R <GET ,STATO ,N-RUG>))
	<DICI ,M-GEM-FITS>
	<PUT ,STATO .O 1>
	<PUT ,STATO ,N-CAVITY ,S-CAVITY-FULL>
	<COND (<AND <QUI? ,N-RUG>
		    <OR <AND <EQUAL? .O ,N-EMERALD> <NOT <EQUAL? .R ,S-RUG-HOVER>>>
			<AND <EQUAL? .O ,N-RUBY> <EQUAL? .R ,S-RUG-HOVER>>>>
	       <DICI <COND (<EQUAL? .O ,N-RUBY> ,M-RUG-SETTLES)
			   (<HA? ,N-RUG> ,M-RUG-WIGGLES)
			   (T ,M-RUG-RISES)>>
	       <COND (<OR <NOT <HA? ,N-RUG>> <EQUAL? .O ,N-RUBY>>
		      <SET K <COND (<EQUAL? .R ,S-RUG-HOVER> ,S-RUG-FLOOR) (T ,S-RUG-HOVER)>>
		      <PUT ,STATO ,N-RUG .K>
		      <COND (<EQUAL? .K ,S-RUG-HOVER> <SET K <GET ,PLAC ,N-SAPPH>>)>
		      <SPOSTA <+ ,N-RUG ,NOB> .K>)>)>
	<POSA .O ,QUI>
	,FATTO>

<ROUTINE A-BEVI (V O)
	<COND (<AND <EQUAL? .O ,INTR>
		    <NOT <EQUAL? <LIQUIDO-QUI> ,N-WATER>>
		    <OR <NOT <EQUAL? <LIQUIDO> ,N-WATER>> <NOT <QUI? ,N-BOTTLE>>>>
	       ,CHE-COSA)
	      (<EQUAL? .O ,N-BLOOD>
	       <VIA ,N-BLOOD>
	       <CAMBIA ,N-DRAGON ,S-DRAGON-BLOODLESS>
	       <SETG SANGUE T>
	       ,FATTO)
	      (<NOT <EQUAL? .O ,INTR ,N-WATER>> <E ,M-RIDICULOUS-ATTEMPT>)
	      (<AND <EQUAL? <LIQUIDO> ,N-WATER> <QUI? ,N-BOTTLE>>
	       <PUT ,DOVE ,N-WATER 0>
	       <CAMBIA ,N-BOTTLE ,S-EMPTY-BOTTLE>
	       ,FATTO)
	      (T <SOLITO .V>)>>

<ROUTINE A-MANGIA (V O)
	<COND (<AND <EQUAL? .O ,INTR> <NOT <QUI? ,N-FOOD>>> ,CHE-COSA)
	      (<EQUAL? .O ,INTR ,N-FOOD> <VIA ,N-FOOD> <E ,M-THANKS-DELICIOUS>)
	      (<OR <EQUAL? .O ,N-BIRD ,N-SNAKE ,N-CLAM>
		   <EQUAL? .O ,N-OYSTER ,N-DWARF ,N-DRAGON>
		   <EQUAL? .O ,N-TROLL ,N-BEAR ,N-OGRE>>
	       <E ,M-LOST-APPETITE>)
	      (T <SOLITO .V>)>>

<ROUTINE A-SPEGNI (V O)
	<COND (<EQUAL? .O ,INTR>
	       <COND (<AND <QUI? ,N-LAMP> <EQUAL? <GET ,STATO ,N-LAMP> ,S-LAMP-BRIGHT>>
		      <SET O ,N-LAMP>)>
	       <COND (<AND <QUI? ,N-URN> <EQUAL? <GET ,STATO ,N-URN> ,S-URN-LIT>>
		      <SET O ,N-URN>)>
	       <COND (<EQUAL? .O ,INTR> <RETURN ,CHE-COSA>)>)>
	<COND (<EQUAL? .O ,N-URN>
	       <COND (<EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY>
		      <PARLA-DI ,CAMBI ,N-URN ,S-URN-DARK>)
		     (T <CAMBIA ,N-URN ,S-URN-DARK>)>
	       ,FATTO)
	      (<EQUAL? .O ,N-LAMP>
	       <CAMBIA ,N-LAMP ,S-LAMP-DARK>
	       <COND (<BUIO?> <DICI ,M-PITCH-DARK>)>
	       ,FATTO)
	      (<EQUAL? .O ,N-DRAGON ,N-VOLCANO> <E ,M-BEYOND-POWER>)
	      (T <SOLITO .V>)>>

<ROUTINE A-NUTRI (V O "AUX" (B <GET ,STATO ,N-BEAR>))
	<COND (<EQUAL? .O ,N-BIRD> <E ,M-BIRD-PINING>)
	      (<EQUAL? .O ,N-DRAGON>
	       <E <COND (<EQUAL? <GET ,STATO ,N-DRAGON> ,S-DRAGON-BARS> ,M-NOTHING-EDIBLE)
			(T ,M-RIDICULOUS-ATTEMPT)>>)
	      (<EQUAL? .O ,N-SNAKE>
	       <COND (<AND <NOT ,CHIUSA> <QUI? ,N-BIRD>>
		      <VIA ,N-BIRD>
		      <E ,M-BIRD-DEVOURED>)
		     (T <E ,M-NOTHING-EDIBLE>)>)
	      (<EQUAL? .O ,N-TROLL> <E ,M-TROLL-VICES>)
	      (<EQUAL? .O ,N-DWARF>
	       <COND (<QUI? ,N-FOOD> <SETG DFLAG <+ ,DFLAG 2>> <E ,M-REALLY-MAD>)
		     (T <SOLITO .V>)>)
	      (<EQUAL? .O ,N-BEAR>
	       <COND (<EQUAL? .B ,S-BEAR-DEAD> <E ,M-RIDICULOUS-ATTEMPT>)
		     (<EQUAL? .B ,S-UNTAMED-BEAR>
		      <COND (<QUI? ,N-FOOD>
			     <VIA ,N-FOOD>
			     <PUT ,FISSO ,N-AXE 0>
			     <PUT ,STATO ,N-AXE ,S-AXE-HERE>
			     <CAMBIA ,N-BEAR ,S-SITTING-BEAR>
			     ,FATTO)
			    (T <E ,M-NOTHING-EDIBLE>)>)
		     (T <SOLITO .V>)>)
	      (<EQUAL? .O ,N-OGRE>
	       <COND (<QUI? ,N-FOOD> <E ,M-OGRE-FULL>) (T <SOLITO .V>)>)
	      (T <E ,M-AM-GAME>)>>

<ROUTINE A-RIEMPI (V O "AUX" K)
	<COND (<EQUAL? .O ,N-VASE>
	       <COND (<ZERO? <LIQUIDO-QUI>> <E ,M-FILL-INVALID>)
		     (<NOT <HA? ,N-VASE>> <E ,M-ARENT-CARRYING>)
		     (T
		      <DICI ,M-SHATTER-VASE>
		      <PUT ,STATO ,N-VASE ,S-VASE-BROKEN>
		      <PUT ,FISSO ,N-VASE -1>
		      <POSA ,N-VASE ,QUI>
		      ,FATTO)>)
	      (<EQUAL? .O ,N-URN>
	       <SET K <LIQUIDO>>
	       <COND (<NOT <EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY>> <E ,M-FULL-URN>)
		     (<OR <NOT <QUI? ,N-BOTTLE>> <ZERO? .K>> <E ,M-FILL-INVALID>)
		     (T
		      <PUT ,STATO ,N-BOTTLE ,S-EMPTY-BOTTLE>
		      <COND (<EQUAL? .K ,N-OIL> <PUT ,STATO ,N-URN ,S-URN-DARK>)>
		      <PUT ,DOVE .K 0>
		      <E <COND (<EQUAL? .K ,N-OIL> ,M-OIL-URN) (T ,M-WATER-URN)>>)>)
	      (<NOT <EQUAL? .O ,INTR ,N-BOTTLE>> <SOLITO .V>)
	      (<AND <EQUAL? .O ,INTR> <NOT <QUI? ,N-BOTTLE>>> ,CHE-COSA)
	      (<AND <QUI? ,N-URN> <NOT <EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY>>>
	       <E ,M-URN-NOPOUR>)
	      (<LIQUIDO> <E ,M-BOTTLE-FULL>)
	      (<ZERO? <LIQUIDO-QUI>> <E ,M-NO-LIQUID>)
	      (T
	       <CAMBIA ,N-BOTTLE <COND (<EQUAL? <LIQUIDO-QUI> ,N-OIL> ,S-OIL-BOTTLE)
				       (T ,S-WATER-BOTTLE)>>
	       <COND (<HA? ,N-BOTTLE> <PUT ,DOVE <LIQUIDO> ,IN-MANO>)>
	       ,FATTO)>>

<ROUTINE A-TROVA (V O)
	<COND (<HA? .O> <E ,M-ALREADY-CARRYING>)
	      (,CHIUSA <E ,M-NEEDED-NEARBY>)
	      (<OR <STA? .O>
		   <AND <EQUAL? <LIQUIDO> .O> <STA? ,N-BOTTLE>>
		   <EQUAL? .O <LIQUIDO-QUI>>
		   <AND <EQUAL? .O ,N-DWARF> <G? <NANO-IN ,QUI> 0>>>
	       <E ,M-YOU-HAVEIT>)
	      (T <SOLITO .V>)>>

<ROUTINE A-VOLA (V O "AUX" (R <EQUAL? <GET ,STATO ,N-RUG> ,S-RUG-HOVER>))
	<COND (<EQUAL? .O ,INTR>
	       <COND (<NOT <QUI? ,N-RUG>> <RETURN <E ,M-FLAP-ARMS>>)
		     (<NOT .R> <RETURN <E ,M-RUG-NOTHING2>>)>
	       <SET O ,N-RUG>)>
	<COND (<NOT <EQUAL? .O ,N-RUG>> <RETURN <SOLITO .V>>)
	      (<NOT .R> <RETURN <E ,M-RUG-NOTHING1>>)
	      (<EQUAL? ,QUI ,Q-CLIFF ,Q-LEDGE>
	       <SETG PRIMA2 ,PRIMA>
	       <SETG PRIMA ,QUI>
	       <COND (<EQUAL? ,QUI ,Q-CLIFF> <SETG NUOVO ,Q-LEDGE> <DICI ,M-RUG-GOES>)
		     (T <SETG NUOVO ,Q-CLIFF> <DICI ,M-RUG-RETURNS>)>)
	      (T <DICI ,M-NOTHING-HAPPENS>)>
	,VAI-FINE>

<ROUTINE A-INVENTARIO ("AUX" (I 0) (VUOTO T))
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<AND <NOT <EQUAL? .I ,N-BEAR>> <HA? .I>>
		       <COND (.VUOTO <DICI ,M-NOW-HOLDING> <SET VUOTO <>>)>
		       <PARLA <GET ,INVENTARI .I> 0 0 0 <>>)>>
	<COND (<HA? ,N-BEAR> <DICI ,M-TAME-BEAR>)>
	<COND (.VUOTO <DICI ,M-NO-CARRY>)>
	,FATTO>

<ROUTINE A-ACCENDI (V O "AUX" (N 0))
	<COND (<EQUAL? .O ,INTR>
	       <COND (<AND <QUI? ,N-LAMP>
			   <EQUAL? <GET ,STATO ,N-LAMP> ,S-LAMP-DARK>
			   <NOT <L? ,LIMITE 0>>>
		      <SET O ,N-LAMP> <SET N 1>)>
	       <COND (<AND <QUI? ,N-URN> <EQUAL? <GET ,STATO ,N-URN> ,S-URN-DARK>>
		      <SET O ,N-URN> <SET N <+ .N 1>>)>
	       <COND (<NOT <EQUAL? .N 1>> <RETURN ,CHE-COSA>)>)>
	<COND (<EQUAL? .O ,N-URN>
	       <CAMBIA ,N-URN <COND (<EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY> ,S-URN-EMPTY)
				    (T ,S-URN-LIT)>>
	       ,FATTO)
	      (<EQUAL? .O ,N-LAMP>
	       <COND (<L? ,LIMITE 0> <RETURN <E ,M-LAMP-OUT>>)>
	       <CAMBIA ,N-LAMP ,S-LAMP-BRIGHT>
	       <COND (,ERA-BUIO ,VAI-CIMA) (T ,FATTO)>)
	      (T <SOLITO .V>)>>

<ROUTINE A-ASCOLTA ("AUX" (I 0) (S <GETB ,SUONI-L ,QUI>) (SENTITO <>) K)
	<COND (.S <DICI .S> <SET SENTITO T>)>
	<REPEAT ()
		<COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
		      (<AND <GET ,SUONI .I> <QUI? .I> <NOT <L? <GET ,STATO .I> 0>>>
		       <SET K <GET ,STATO .I>>
		       <COND (<AND <EQUAL? .I ,N-BIRD> ,SANGUE> <SET K <+ .K 3>>)>
		       <SETG S-OGG <>>
		       <SETG S-DOVE ,ZZWORD>
		       <SETG S-LUNGO 5>
		       <PARLA-DI ,SUONI .I .K>
		       <COND (<AND <EQUAL? .I ,N-BIRD> <EQUAL? .K 5>> <VIA ,N-BIRD>)>
		       <SET SENTITO T>)>>
	<COND (<NOT .SENTITO> <DICI ,M-ALL-SILENT>)>
	,FATTO>

<ROUTINE A-SERRA (V O)
	<COND (<EQUAL? .O ,INTR>
	       <COND (<QUI? ,N-CLAM> <SET O ,N-CLAM>)>
	       <COND (<QUI? ,N-OYSTER> <SET O ,N-OYSTER>)>
	       <COND (<STA? ,N-DOOR> <SET O ,N-DOOR>)>
	       <COND (<STA? ,N-GRATE> <SET O ,N-GRATE>)>
	       <COND (<QUI? ,N-CHAIN> <SET O ,N-CHAIN>)>
	       <COND (<EQUAL? .O ,INTR> <RETURN <E ,M-NOTHING-LOCKED>>)>)>
	<COND (<EQUAL? .O ,N-CHAIN ,N-GRATE>
	       <COND (<NOT <QUI? ,N-KEYS>> <E ,M-NO-KEYS>)
		     (<EQUAL? .O ,N-CHAIN> <A-CATENA .V>)
		     (,CHIUDE <PANICO-USCITA> ,FATTO)
		     (T
		      <CAMBIA ,N-GRATE <COND (<EQUAL? .V ,A-LOCK> ,S-GRATE-CLOSED)
					     (T ,S-GRATE-OPEN)>>
		      ,FATTO)>)
	      (<EQUAL? .O ,N-CLAM>
	       <COND (<EQUAL? .V ,A-LOCK> <E ,M-HUH-MAN>)
		     (<HA? ,N-CLAM> <E ,M-DROP-CLAM>)
		     (<NOT <HA? ,N-TRIDENT>> <E ,M-CLAM-OPENER>)
		     (T
		      <VIA ,N-CLAM>
		      <POSA ,N-OYSTER ,QUI>
		      <POSA ,N-PEARL ,Q-CULDESAC>
		      <E ,M-PEARL-FALLS>)>)
	      (<EQUAL? .O ,N-OYSTER>
	       <E <COND (<EQUAL? .V ,A-LOCK> ,M-HUH-MAN)
			(<HA? ,N-OYSTER> ,M-DROP-OYSTER)
			(<NOT <HA? ,N-TRIDENT>> ,M-OYSTER-OPENER)
			(T ,M-OYSTER-OPENS)>>)
	      (<EQUAL? .O ,N-DOOR>
	       <E <COND (<EQUAL? <GET ,STATO ,N-DOOR> ,S-DOOR-UNRUSTED> ,M-OK-MAN)
			(T ,M-RUSTY-DOOR)>>)
	      (<EQUAL? .O ,N-CAGE> <E ,M-NO-LOCK>)
	      (<EQUAL? .O ,N-KEYS> <E ,M-CANNOT-UNLOCK>)
	      (T <SOLITO .V>)>>

;"Uscite chiuse: il primo tentativo accorcia il tempo."
<ROUTINE PANICO-USCITA ()
	<DICI ,M-EXIT-CLOSED>
	<COND (<NOT ,PANICO> <SETG CLOCK2 ,PANICTIME>)>
	<SETG PANICO T>>

<ROUTINE A-VERSA (V O)
	<COND (<EQUAL? .O ,N-BOTTLE ,INTR> <SET O <LIQUIDO>>)>
	<COND (<ZERO? .O> <RETURN ,CHE-COSA>)
	      (<NOT <HA? .O>> <RETURN <SOLITO .V>>)
	      (<NOT <EQUAL? .O ,N-OIL ,N-WATER>> <RETURN <E ,M-CANT-POUR>>)
	      (<AND <QUI? ,N-URN> <EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY>>
	       <RETURN <A-RIEMPI .V ,N-URN>>)>
	<PUT ,STATO ,N-BOTTLE ,S-EMPTY-BOTTLE>
	<PUT ,DOVE .O 0>
	<COND (<STA? ,N-DOOR>
	       <CAMBIA ,N-DOOR <COND (<EQUAL? .O ,N-OIL> ,S-DOOR-UNRUSTED) (T ,S-DOOR-RUSTED)>>
	       ,FATTO)
	      (<NOT <STA? ,N-PLANT>> <E ,M-GROUND-WET>)
	      (<EQUAL? .O ,N-WATER>
	       <CAMBIA ,N-PLANT <MOD <+ <GET ,STATO ,N-PLANT> 1> 3>>
	       <PUT ,STATO ,N-PLANT2 <GET ,STATO ,N-PLANT>>
	       ,VAI-MOSSA)
	      (T <E ,M-SHAKING-LEAVES>)>>

<ROUTINE A-LEGGI (V O "AUX" (I 0) (N 0))
	<COND (<EQUAL? .O ,INTR>
	       <REPEAT ()
		       <COND (<IGRTR? I ,N-OGGETTI> <RETURN>)
			     (<AND <GET ,SCRITTE .I> <QUI? .I> <NOT <RIPOSTO? .I>>>
			      <COND (<ZERO? .N> <SET O .I>)>
			      <SET N <+ .N 1>>)>>
	       <COND (<OR <NOT <EQUAL? .N 1>> <BUIO?>> <RETURN ,CHE-COSA>)>)>
	<COND (<BUIO?> <NON-VEDO>)
	      (<EQUAL? .O ,N-OYSTER>
	       <COND (<OR <NOT <HA? ,N-OYSTER>> <NOT ,CHIUSA>> <E ,M-DONT-UNDERSTAND>)
		     (<NOT ,CLSHNT>
		      <SETG CLSHNT <SI-NO <GET ,MESSAGGI ,M-CLUE-QUERY>
					  <GET ,MESSAGGI ,M-WAYOUT-CLUE>
					  <GET ,MESSAGGI ,M-OK-MAN>>>
		      ,FATTO)
		     (T <PARLA-DI ,SUONI ,N-OYSTER 1> ,FATTO)>)
	      (<OR <ZERO? <GET ,SCRITTE .O>> <MAI-VISTO? .O>> <SOLITO .V>)
	      (T <PARLA-DI ,SCRITTE .O <GET ,STATO .O>> ,FATTO)>>

;"La parola magica dell'uccellino divide le acque del bacino."
<ROUTINE A-BACINO ()
	<COND (<AND <NOT <STA? ,N-RESER>> <NOT <EQUAL? ,QUI ,Q-RESBOTTOM>>>
	       <RETURN <E ,M-NOTHING-HAPPENS>>)>
	<CAMBIA ,N-RESER <COND (<EQUAL? <GET ,STATO ,N-RESER> ,S-WATERS-PARTED> ,S-WATERS-UNPARTED)
			       (T ,S-WATERS-PARTED)>>
	<COND (<STA? ,N-RESER> <RETURN ,FATTO>)>
	<SETG PRIMA2 ,QUI>
	<SETG NUOVO 0>
	<DICI ,M-NOT-BRIGHT>
	,VAI-FINE>

<ROUTINE A-STROFINA (V O)
	<COND (<AND <EQUAL? .O ,N-URN> <EQUAL? <GET ,STATO ,N-URN> ,S-URN-LIT>>
	       <VIA ,N-URN>
	       <POSA ,N-AMBER ,QUI>
	       <PUT ,STATO ,N-AMBER ,S-AMBER-IN-ROCK>
	       <SETG TALLY <- ,TALLY 1>>
	       <POSA ,N-CAVITY ,QUI>
	       <E ,M-URN-GENIES>)
	      (<NOT <EQUAL? .O ,N-LAMP>> <E ,M-PECULIAR-NOTHING>)
	      (T <SOLITO .V>)>>

<ROUTINE A-DI ()
	<COND (<AND <EQUAL? ,W2-TIPO 1> <EQUAL? ,W2 ,MOTO-XYZZY ,MOTO-PLUGH ,MOTO-PLOVER>>
	       ,PAROLA2)
	      (<AND <EQUAL? ,W2-TIPO 3> <EQUAL? ,W2 ,A-PART>> <A-BACINO>)
	      (<AND <EQUAL? ,W2-TIPO 3> <G? ,W2 <- ,A-FEE 1>> <L? ,W2 <+ ,A-FUM 1>>>
	       <A-PAROLONE ,W2>)
	      (T <PAROLA-2> <E ,M-OKEY-DOKEY>)>>

<ROUTINE A-ASCIA (M) <DICI .M> <POSA ,N-AXE ,QUI> ,VAI-MOSSA>

<ROUTINE A-LANCIA (V O "AUX" I)
	<COND (<NOT <HA? .O>> <RETURN <SOLITO .V>>)
	      (<AND <GETB ,TESORO .O> <STA? ,N-TROLL>>
	       <POSA .O 0>
	       <SPOSTA ,N-TROLL 0>
	       <SPOSTA <+ ,N-TROLL ,NOB> 0>
	       <POSA ,N-TROLL2 <GET ,PLAC ,N-TROLL>>
	       <POSA <+ ,N-TROLL2 ,NOB> <GET ,FIXD ,N-TROLL>>
	       <RIMESCOLA ,N-CHASM>
	       <RETURN <E ,M-TROLL-SATISFIED>>)
	      (<AND <EQUAL? .O ,N-FOOD> <QUI? ,N-BEAR>> <RETURN <A-NUTRI .V ,N-BEAR>>)
	      (<NOT <EQUAL? .O ,N-AXE>> <RETURN <A-POSA .V .O>>)>
	<SET I <NANO-IN ,QUI>>
	<COND (<G? .I 0>
	       <COND (<L? <CASO <+ ,N-NANI 1>> ,DFLAG> <RETURN <A-ASCIA ,M-DWARF-DODGES>>)>
	       <PUT ,NANO-VISTO .I 0>
	       <PUT ,NANO-LOC .I 0>
	       <SETG DKILL <+ ,DKILL 1>>
	       <A-ASCIA <COND (<EQUAL? ,DKILL 1> ,M-DWARF-SMOKE) (T ,M-KILLED-DWARF)>>)
	      (<AND <STA? ,N-DRAGON> <EQUAL? <GET ,STATO ,N-DRAGON> ,S-DRAGON-BARS>>
	       <A-ASCIA ,M-DRAGON-SCALES>)
	      (<STA? ,N-TROLL> <A-ASCIA ,M-TROLL-RETURNS>)
	      (<STA? ,N-OGRE> <A-ASCIA ,M-OGRE-DODGE>)
	      (<AND <QUI? ,N-BEAR> <EQUAL? <GET ,STATO ,N-BEAR> ,S-UNTAMED-BEAR>>
	       <POSA ,N-AXE ,QUI>
	       <PUT ,FISSO ,N-AXE -1>
	       <RIMESCOLA ,N-BEAR>
	       <CAMBIA ,N-AXE ,S-AXE-LOST>
	       ,FATTO)
	      (T <A-ATTACCA .V ,INTR>)>>

<ROUTINE A-AGITA (V O "AUX" M)
	<COND (<OR <NOT <EQUAL? .O ,N-ROD>>
		   <NOT <HA? .O>>
		   <AND <NOT <QUI? ,N-BIRD>> <OR ,CHIUDE <NOT <STA? ,N-FISSURE>>>>>
	       <COND (<AND <NOT <HA? .O>>
			   <OR <NOT <EQUAL? .O ,N-ROD>> <NOT <HA? ,N-ROD2>>>>
		      <RETURN <E ,M-ARENT-CARRYING>>)>
	       <RETURN <SOLITO .V>>)
	      (<AND <EQUAL? <GET ,STATO ,N-BIRD> ,S-BIRD-UNCAGED>
		    <EQUAL? ,QUI <GET ,DOVE ,N-STEPS>>
		    <MAI-VISTO? ,N-JADE>>
	       <POSA ,N-JADE ,QUI>
	       <PUT ,STATO ,N-JADE 0>
	       <SETG TALLY <- ,TALLY 1>>
	       <RETURN <E ,M-NECKLACE-FLY>>)>
	<SET M <COND (<EQUAL? <GET ,STATO ,N-BIRD> ,S-BIRD-CAGED> ,M-CAGE-FLY) (T ,M-FREE-FLY)>>
	<COND (,CHIUSA <DICI .M> <RETURN ,SVEGLI>)
	      (<OR ,CHIUDE <NOT <STA? ,N-FISSURE>>> <RETURN <E .M>>)
	      (<QUI? ,N-BIRD> <DICI .M>)>
	<CAMBIA ,N-FISSURE <COND (<EQUAL? <GET ,STATO ,N-FISSURE> ,S-BRIDGED> ,S-UNBRIDGED)
				 (T ,S-BRIDGED)>>
	,FATTO>

<ROUTINE A-SVEGLIA (V O)
	<COND (<AND <EQUAL? .O ,N-DWARF> ,CHIUSA> <DICI ,M-PROD-DWARF> ,SVEGLI)
	      (T <SOLITO .V>)>>

<ROUTINE NON-VEDO () <PAROLA-1> <E ,M-NO-SEE>>

"Smistamento: action() di actions.c. PARTE: 0 solo un oggetto, 1 solo un verbo, 2 tutt'e due."

<ROUTINE PRESENTE? (O)
	<OR <QUI? .O>
	    <AND <EQUAL? .O ,N-DWARF> <G? <NANO-IN ,QUI> 0>>
	    <AND <NOT ,CHIUSA>
		 <OR <AND <EQUAL? <LIQUIDO> .O> <QUI? ,N-BOTTLE>>
		     <EQUAL? .O <LIQUIDO-QUI>>>>>>

<ROUTINE AGISCI ("AUX" (V ,VERBO) (O ,OGGETTO))
	<COND (<GETB ,SOLO-MSG .V> <RETURN <SOLITO .V>>)>
	<COND (<ZERO? ,PARTE>
	       <COND (<PRESENTE? .O>)
		     (<AND <EQUAL? .O ,N-OIL>
			   <QUI? ,N-URN>
			   <NOT <EQUAL? <GET ,STATO ,N-URN> ,S-URN-EMPTY>>>
		      <SET O ,N-URN>)
		     (<AND <EQUAL? .O ,N-PLANT>
			   <STA? ,N-PLANT2>
			   <NOT <EQUAL? <GET ,STATO ,N-PLANT2> ,S-PLANT-THIRSTY>>>
		      <SET O ,N-PLANT2>)
		     (<AND <EQUAL? .O ,N-KNIFE> <EQUAL? ,KNFLOC ,QUI>>
		      <SETG KNFLOC -1>
		      <RETURN <E ,M-KNIVES-VANISH>>)
		     (<AND <EQUAL? .O ,N-ROD> <QUI? ,N-ROD2>> <SET O ,N-ROD2>)
		     (<AND <EQUAL? .V ,A-FIND ,A-INVENTORY> <EQUAL? ,W2 0 -1>>)
		     (T <RETURN <NON-VEDO>>)>
	       <COND (<ZERO? .V> <PAROLA-1> <DICI ,M-WHAT-DO> <RETURN ,VAI-SUGG>)>
	       <SETG PARTE 2>)>
	<COND (<EQUAL? ,PARTE 1>
	       <COND (<AND ,W2-LUNGA <NOT <EQUAL? .V ,A-SAY>>> <RETURN ,PAROLA2>)>
	       <COND (<EQUAL? .V ,A-SAY> <SET O <COND (,W2-LUNGA ,N-KEYS) (T 0)>>)>
	       <COND (<EQUAL? .O 0 ,INTR> <RETURN <SENZA-OGGETTO .V>>)>)>
	<CON-OGGETTO .V .O>>

<ROUTINE SENZA-OGGETTO (V)
	<COND (<EQUAL? .V ,A-CARRY> <A-PRENDI .V ,INTR>)
	      (<EQUAL? .V ,A-UNLOCK ,A-LOCK> <A-SERRA .V ,INTR>)
	      (<EQUAL? .V ,A-NOTHING> <E ,M-OK-MAN>)
	      (<EQUAL? .V ,A-LIGHT> <A-ACCENDI .V ,INTR>)
	      (<EQUAL? .V ,A-EXTINGUISH> <A-SPEGNI .V ,INTR>)
	      (<EQUAL? .V ,A-GO> <SOLITO .V>)
	      (<EQUAL? .V ,A-ATTACK> <A-ATTACCA .V ,INTR>)
	      (<EQUAL? .V ,A-POUR> <A-VERSA .V ,INTR>)
	      (<EQUAL? .V ,A-EAT> <A-MANGIA .V ,INTR>)
	      (<EQUAL? .V ,A-DRINK> <A-BEVI .V ,INTR>)
	      (<EQUAL? .V ,A-QUIT>
	       <COND (<SI-NO <GET ,MESSAGGI ,M-REALLY-QUIT> <GET ,MESSAGGI ,M-OK-MAN>
			     <GET ,MESSAGGI ,M-OK-MAN>>
		      <FINE <>>)>
	       ,FATTO)
	      (<EQUAL? .V ,A-INVENTORY> <A-INVENTARIO>)
	      (<EQUAL? .V ,A-FILL> <A-RIEMPI .V ,INTR>)
	      (<EQUAL? .V ,A-BLAST> <A-ESPLODI>)
	      (<EQUAL? .V ,A-SCORE> <PUNTI 0 T> ,FATTO)
	      (<AND <G? .V <- ,A-FEE 1>> <L? .V <+ ,A-FUM 1>>> <A-PAROLONE .V>)
	      (<EQUAL? .V ,A-BRIEF>
	       <SETG ABBNUM 10000>
	       <SETG DETTAGLI 3>
	       <E ,M-BRIEF-CONFIRM>)
	      (<EQUAL? .V ,A-READ> <A-LEGGI .V ,INTR>)
	      (<EQUAL? .V ,A-SAVE> <A-SALVA>)
	      (<EQUAL? .V ,A-RESUME> <A-RIPRENDI>)
	      (<EQUAL? .V ,A-FLY> <A-VOLA .V ,INTR>)
	      (<EQUAL? .V ,A-LISTEN> <A-ASCOLTA>)
	      (<EQUAL? .V ,A-PART> <A-BACINO>)
	      (<EQUAL? .V ,A-SEED ,A-WASTE> <DICI ,M-NUMERIC-REQUIRED> ,VAI-CIMA)
	      (T ,CHE-COSA)>>

<ROUTINE CON-OGGETTO (V O)
	<COND (<EQUAL? .V ,A-CARRY> <A-PRENDI .V .O>)
	      (<EQUAL? .V ,A-DROP> <A-POSA .V .O>)
	      (<EQUAL? .V ,A-SAY> <A-DI>)
	      (<EQUAL? .V ,A-UNLOCK ,A-LOCK> <A-SERRA .V .O>)
	      (<EQUAL? .V ,A-NOTHING> <E ,M-OK-MAN>)
	      (<EQUAL? .V ,A-LIGHT> <A-ACCENDI .V .O>)
	      (<EQUAL? .V ,A-EXTINGUISH> <A-SPEGNI .V .O>)
	      (<EQUAL? .V ,A-WAVE> <A-AGITA .V .O>)
	      (<EQUAL? .V ,A-ATTACK> <A-ATTACCA .V .O>)
	      (<EQUAL? .V ,A-POUR> <A-VERSA .V .O>)
	      (<EQUAL? .V ,A-EAT> <A-MANGIA .V .O>)
	      (<EQUAL? .V ,A-DRINK> <A-BEVI .V .O>)
	      (<EQUAL? .V ,A-RUB> <A-STROFINA .V .O>)
	      (<EQUAL? .V ,A-THROW> <A-LANCIA .V .O>)
	      (<EQUAL? .V ,A-FIND ,A-INVENTORY> <A-TROVA .V .O>)
	      (<EQUAL? .V ,A-FEED> <A-NUTRI .V .O>)
	      (<EQUAL? .V ,A-FILL> <A-RIEMPI .V .O>)
	      (<EQUAL? .V ,A-BLAST> <A-ESPLODI>)
	      (<EQUAL? .V ,A-READ> <A-LEGGI .V .O>)
	      (<EQUAL? .V ,A-BREAK> <A-ROMPI .V .O>)
	      (<EQUAL? .V ,A-WAKE> <A-SVEGLIA .V .O>)
	      (<EQUAL? .V ,A-FLY> <A-VOLA .V .O>)
	      (<EQUAL? .V ,A-PART> <A-BACINO>)
	      (<EQUAL? .V ,A-SEED> <A-SEME .V>)
	      (<EQUAL? .V ,A-WASTE>
	       <SETG LIMITE <- ,LIMITE <NUMERO-2>>>
	       <PARLA <GET ,MSG-AZIONI .V> ,LIMITE>
	       ,VAI-CIMA)
	      (T <SOLITO .V>)>>

"Salvataggi: quelli della Z-machine, senza la penalità dell'originale (5 punti)."

<ROUTINE A-SALVA ("AUX" R)
	<SET R <SAVE>>
	<COND (<EQUAL? .R 2> <TELL CR "Fatto." CR> ,VAI-CIMA)
	      (<EQUAL? .R 1> <E ,M-OK-MAN>)
	      (T <TELL CR "Non riuscito." CR> ,FATTO)>>

<ROUTINE A-RIPRENDI () <RESTORE> <TELL CR "Non riuscito." CR> ,FATTO>
