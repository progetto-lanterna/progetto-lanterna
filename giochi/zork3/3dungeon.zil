"DUNGEON3 for
		     ZORK III: The Dungeon Master
		 The Great Underground Empire (Part 3)
	(c) Copyright 1982 Infocom, Inc.  All Rights Reserved.
"

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND CROSS>

"SUBTITLE GLOBAL OBJECTS"

<OBJECT RUBBLE
	(IN LOCAL-GLOBALS)
	(SYNONYM ROCK ROCKS BOULDER RUBBLE %<ITA MACERIE ROCCE ROCCIA MASSI MASSO>)
	(DESC %<TRAD "macerie" "rubble">)
	(FLAGS NDESCBIT %<ITA FEMBIT PLURALBIT>)>

<OBJECT DEBRIS
	(IN GLOBAL-OBJECTS)
	(SYNONYM DUST DEBRIS %<ITA POLVERE DETRITI>)
	(DESC %<TRAD "detriti polverosi" "dust and debris">)
	(FLAGS NDESCBIT %<ITA PLURALBIT>)>

<OBJECT CHASM
	(IN LOCAL-GLOBALS)
	(SYNONYM CHASM GORGE RAVINE %<ITA BARATRO GOLA BURRONE>)
	(ADJECTIVE ROCKY DEEP %<ITA ROCCIOSO PROFONDO>)
	(DESC %<TRAD "baratro" "chasm">)
	(ACTION CHASM-FCN)
	(FLAGS NDESCBIT)>

<OBJECT TUNNEL
	(IN GLOBAL-OBJECTS)
	(SYNONYM PASSAGE CRAWLWAY %<ITA GALLERIA CUNICOLO PASSAGGIO>)
        (ADJECTIVE DARK SMOKY %<ITA BUIO BUIA FUMOSO FUMOSA>)
	(DESC %<TRAD "tunnel" "tunnel">)
	(FLAGS NDESCBIT)
	(ACTION TUNNEL-OBJECT)>

<OBJECT EAST-WALL	;"was EAST-WALL"
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE EAST EASTERN %<ITA EST ORIENTALE>)
	(DESC %<TRAD "parete est" "eastern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION RANDOM-WALL)>

<OBJECT SOUTH-WALL	;"was SOUTH-WALL"
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE SOUTH %<VERSION? (ZIP SOUTHE) (T SOUTHERN)> %<ITA SUD MERIDIONALE>) ;"only 6 chars count and southeast exists"
	(DESC %<TRAD "parete sud" "southern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION RANDOM-WALL)>

<OBJECT WEST-WALL	;"was WEST-WALL"
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE WEST WESTERN %<ITA OVEST OCCIDENTALE>)
	(DESC %<TRAD "parete ovest" "western wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION RANDOM-WALL)>

<OBJECT NORTH-WALL	;"was NORTH-WALL"
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE NORTH %<VERSION? (ZIP NORTHE) (T NORTHERN)> %<ITA NORD SETTENTRIONALE>)	;"only six chars used..."
	(DESC %<TRAD "parete nord" "northern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION RANDOM-WALL)>

<OBJECT GLOBAL-WATER	;"was GLOBAL-WATER"
	(IN LOCAL-GLOBALS)
	(SYNONYM WATER QUANTITY %<ITA ACQUA>)
	(DESC %<TRAD "acqua" "water">)
	(FLAGS DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-FCN)>

<OBJECT WATER
	(SYNONYM WATER QUANTITY LIQUID H2O %<ITA ACQUA LIQUIDO>)
	(DESC %<TRAD "acqua" "quantity of water">)
	(FLAGS TAKEBIT DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-FCN)
	(LDESC %<TRAD "Qui c'è un po' d'acqua." "There is some water here.">)
	(SIZE 4)>

<OBJECT BROKEN-LAMP	;"was BLAMP"
	(SYNONYM LAMP LANTERN %<ITA LAMPADA LANTERNA>)
	(ADJECTIVE BROKEN BRASS %<ITA ROTTA OTTONE>)
	(DESC %<TRAD "lanterna rotta" "broken lantern">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 15)>

<OBJECT LAMP	;"was LAMP"
	(IN CP-ANTE)
	(SYNONYM LAMP LANTERN %<ITA LANTERNA LAMPADA LUCE>)
	(ADJECTIVE BRASS %<ITA OTTONE>)
	(DESC %<TRAD "lanterna d'ottone" "lamp">)
	(FLAGS TAKEBIT LIGHTBIT %<ITA FEMBIT>)
	(FDESC %<TRAD "Ai tuoi piedi c'è la tua vecchia amica, la lanterna d'ottone." "Your old friend, the brass lantern, is at your feet.">)
	(ACTION LANTERN)
	(SIZE 15)>

<OBJECT SWORD	;"was SWORD"
	(IN STONE)
	(SYNONYM SWORD ORCRIST GLAMDRING BLADE %<ITA SPADA LAMA>)
	(ADJECTIVE ELVISH OLD ANTIQUE %<ITA ELFICA VECCHIA ANTICA>)
	(DESC %<TRAD "spada elfica" "sword">)
	(FLAGS TAKEBIT WEAPONBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION SWORD-FCN)
	(SIZE 25)
	(VALUE 0)>

"CHINESE PUZZLE ROOMS/OBJECTS"

<ROOM CP-ANTE
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del Puzzle Reale" "Royal Puzzle Entrance">)
      (WEST TO CP-OUT)
      (NORTH TO MUSEUM-ENTRANCE)
      (UP TO MUSEUM-ENTRANCE)
      (DOWN PER CPENTER)
      (FLAGS RLANDBIT ONBIT)
      (ACTION CPANT-ROOM)
      (GLOBAL STAIRS)>

<ROOM CP-OUT
      (IN ROOMS)
      (DESC %<TRAD "Stanza laterale" "Side Room">)
      (NORTH TO CP-ANTE)
      (UP TO CP-ANTE)
      (EAST TO CP IF CP-FLAG ELSE %<TRAD "La porta d'acciaio è chiusa." "The steel door is closed.">)
      (FLAGS RLANDBIT ONBIT)
      (ACTION CPOUT-ROOM)
      (GLOBAL CPDOOR STAIRS)>

<ROOM CP
      (IN ROOMS)
      (DESC %<TRAD "Stanza nel puzzle" "Room in a Puzzle">)
      (NORTH PER CPEXIT)
      (SOUTH PER CPEXIT)
      (EAST PER CPEXIT)
      (WEST PER CPEXIT)
      (NE PER CPEXIT)
      (NW PER CPEXIT)
      (SE PER CPEXIT)
      (UP PER CPEXIT)
      (SW PER CPEXIT)
      (ACTION CP-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL CPLADDER CPDOOR CPEWL CPWWL CPNWL CPSWL)>

;"SUBTITLE CHINESE PUZZLE OBJECTS"

<OBJECT WARNING-NOTE
	(IN CP-ANTE)
	(DESC %<TRAD "foglietto d'avviso" "warning note">)
	(SYNONYM NOTE WARNING TEXT %<ITA FOGLIETTO FOGLIO BIGLIETTO AVVISO TESTO>)
	(ADJECTIVE WARNING SMALL %<ITA PICCOLO AVVISO>)
	(FDESC %<TRAD "Per terra c'è un foglietto con qualcosa scritto sopra." "Lying on the ground is a small note of some kind.">)
	(FLAGS TAKEBIT READBIT BURNBIT)
	(SIZE 2)
	(TEXT
%<TRAD "Attenzione:|    Il Puzzle Reale è pericoloso, ed è possibile restare intrappolati al suo interno. Si prega di non entrare nel puzzle fuori orario, quando il personale del museo non è presente.|              La Direzione" "Warning:|
    The Royal Puzzle is dangerous and it is possible to become
trapped within its confines. Please do not enter the puzzle after hours
when museum personnel are not present.|
              The Management">)>

<OBJECT CP-SLOT
	(SYNONYM CPSLT SLIT SLOT %<ITA FESSURA FERITOIA>)
	(ADJECTIVE SMALL %<ITA PICCOLA>)
	(DESC %<TRAD "piccola fessura" "small slot">)
	(FLAGS NDESCBIT OPENBIT %<ITA FEMBIT>)
	(ACTION CP-SLOT-FCN)
	(CAPACITY 4)>

<OBJECT CPDOOR
	(IN LOCAL-GLOBALS)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE STEEL METAL %<ITA ACCIAIO METALLO>)
	(DESC %<TRAD "porta d'acciaio" "steel door">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CPDOOR-F)>

<OBJECT LORE-BOOK
	(SYNONYM BOOK LORE TEXT %<ITA LIBRO VOLUME TESTO>)
	(ADJECTIVE LORE OLD STRANGE %<ITA VECCHIO ANTICO STRANO ANTICHISSIMO>)
	(DESC %<TRAD "libro antichissimo" "very ancient book">)
	(FLAGS TAKEBIT READBIT)
	(LDESC
	 %<TRAD "Qui c'è un vecchio libro." "There is an old book here.">)
	(FDESC
	 %<TRAD "Nella nicchia è riposto un libro vecchio e polveroso." "Nestled inside the niche is an old and dusty book.">)
	(TEXT
%<TRAD "Il libro è scritto con mano ferma ed elegante ed è pieno di figure strane e meravigliose. Il testo, vergato in molti colori, è in una lingua che non conosci. Le parole sembrano cambiare colore mentre le leggi. Il libro in sé è molto vecchio e le pagine sono secche e fragili." "The book is written in a strong and elegant hand and is full of strange,
wondrous pictures. The text, penned in many colours, is in a tongue unknown
to you. The words seem to change colour as you read them.
The book itself is very old and the pages dry and brittle.">)
	(SIZE 4)
	(ACTION LORE-BOOK-F)>

<GLOBAL CP-FLAG <>>

<OBJECT CPEWL		;"defined CPWALL"
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE EAST EASTERN %<ITA EST ORIENTALE>)
	(DESC %<TRAD "parete est" "eastern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CPWALL-OBJECT)>

<OBJECT CPWWL		;"defined CPWALL"
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE WEST WESTERN %<ITA OVEST OCCIDENTALE>)
	(DESC %<TRAD "parete ovest" "western wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CPWALL-OBJECT)>

<OBJECT CPSWL		;"defined CPWALL"
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE SOUTH %<ITA SUD MERIDIONALE>)
	(DESC %<TRAD "parete sud" "southern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CPWALL-OBJECT)>

<OBJECT CPNWL		;"defined CPWALL"
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE NORTH %<ITA NORD SETTENTRIONALE>)
	(DESC %<TRAD "parete nord" "northern wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CPWALL-OBJECT)>

<OBJECT CPLADDER		;"defined CPLADDER"
        (IN GLOBAL-OBJECTS)
	(SYNONYM LADDER %<ITA SCALA>)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "scala a pioli" "ladder">)
	(ACTION CPLADDER-OBJECT)>

;"Objects/rooms for old end-game"

<OBJECT INTDIR
	(IN GLOBAL-OBJECTS)
	(SYNONYM INTDIR %<ITA DIREZIONE>)
	(FLAGS TOOLBIT %<ITA FEMBIT>)
	(DESC %<TRAD "direzione" "direction">)>

<OBJECT GUARDIAN
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "Guardiani di Zork" "Guardians of Zork">)
	(SYNONYM STATUE GUARDIAN GUARD GUARDS %<ITA STATUA GUARDIANO GUARDIANI GUARDIE>)
	(FLAGS ACTORBIT %<ITA PLURALBIT>)
	(ACTION GUARDIANS)>

<OBJECT ROSE
	(IN LOCAL-GLOBALS)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "rosa dei venti" "compass rose">)
	(SYNONYM ROSE %<ITA ROSA>)
	(ADJECTIVE COMPASS %<ITA VENTI BUSSOLA>)
	(ACTION ROSE-F)>

<OBJECT MASTER
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "Signore del Sotterraneo" "dungeon master">)
	(SYNONYM MASTER MAN %<ITA SIGNORE MAESTRO UOMO SOTTERRANEO>)
	(ADJECTIVE DUNGEON %<ITA SOTTERRANEO>)
	(FLAGS ACTORBIT)
	(ACTION MASTER-F)>

<OBJECT DUNGEON-MASTER
	(IN BEHIND-DOOR)
	(DESC %<TRAD "Signore del Sotterraneo" "dungeon master">)
	(LDESC
%<TRAD "Il Signore del Sotterraneo è qui, silenzioso, appoggiato al suo bastone." "The dungeon master is quietly leaning on his staff here.">)
	(SYNONYM MASTER DUNGEON MAN %<ITA SIGNORE MAESTRO UOMO SOTTERRANEO>)
	(ADJECTIVE DUNGEON %<ITA SOTTERRANEO>)
	(FLAGS ACTORBIT)
	(ACTION DUNGEON-MASTER-F)>

<OBJECT MIRROR
	(IN LOCAL-GLOBALS)
	%<ITA (ADJECTIVE GRANDE)>
	(DESC %<TRAD "specchio" "mirror">)
	(SYNONYM MIRROR STRUCTURE %<ITA SPECCHIO STRUTTURA>)
	(ACTION MIRROR-FUNCTION)>

<OBJECT PANEL
	(IN LOCAL-GLOBALS)
	%<ITA (ADJECTIVE GRANDE LEGNO)>
	(DESC %<TRAD "pannello" "panel">)
	(SYNONYM PANEL %<ITA PANNELLO>)
	(ACTION PANEL-FUNCTION)>

<OBJECT CHANNEL
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "canale di pietra" "stone channel">)
	(SYNONYM CHANNEL HOLE %<ITA CANALE BUCO FORO>)
	(ADJECTIVE STONE %<ITA PIETRA>)>

<ROOM MRD
      (IN ROOMS)
      (DESC %<TRAD "Corridoio" "Hallway">)
      (LDESC " ")
      (NORTH TO FRONT-DOOR)
      (NE TO FRONT-DOOR)
      (NW TO FRONT-DOOR)
      (SOUTH PER MRGO)
      (SE PER MRGO)
      (SW PER MRGO)
      (ACTION MRDF)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL ROSE CHANNEL GUARDIAN WOODEN-WALL)>

<ROOM MRG
      (IN ROOMS)
      (DESC %<TRAD "Corridoio" "Hallway">)
      (LDESC " ")
      (NORTH PER MRGO)
      (NW PER MRGO)
      (NE PER MRGO)
      (ENTER PER MIRIN)
      (SOUTH PER MRGO)
      (SW PER MRGO)
      (SE PER MRGO)
      (ACTION GUARDIANS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL GUARDIAN)>

<ROOM MRC
      (IN ROOMS)
      (DESC %<TRAD "Corridoio" "Hallway">)
      (LDESC " ")
      (NORTH PER MRGO)
      (NW PER MRGO)
      (NE PER MRGO)
      (ENTER PER MIRIN)
      (SOUTH PER MRGO)
      (SW PER MRGO)
      (SE PER MRGO)
      (ACTION MRCF)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL ROSE CHANNEL GUARDIAN WOODEN-WALL)>

<ROOM MRB
      (IN ROOMS)
      (DESC %<TRAD "Corridoio" "Hallway">)
      (LDESC " ")
      (NORTH PER MRGO)
      (NW PER MRGO)
      (NE PER MRGO)
      (ENTER PER MIRIN)
      (SOUTH PER MRGO)
      (SW PER MRGO)
      (SE PER MRGO)
      (ACTION MRBF)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL ROSE CHANNEL WOODEN-WALL)>

<ROOM MRA
      (IN ROOMS)
      (DESC %<TRAD "Corridoio" "Hallway">)
      (LDESC " ")
      (NORTH PER MRGO)
      (NW PER MRGO)
      (NE PER MRGO)
      (ENTER PER MIRIN)
      (SOUTH TO MREYE)
      (ACTION MRAF)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL ROSE CHANNEL WOODEN-WALL)>

<ROOM MRDE
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO FRONT-DOOR)
      (SOUTH TO MRG)
      (ACTION MRDEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRDW
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO FRONT-DOOR)
      (SOUTH TO MRG)
      (ACTION MRDEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRGE
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO MRD)
      (SOUTH TO MRC)
      (ACTION GUARDIANS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRGW
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (EAST PER MIRIN)
      (NORTH TO MRD)
      (SOUTH TO MRC)
      (ACTION GUARDIANS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRCE
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO MRG)
      (SOUTH TO MRB)
      (ACTION MRCEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRCW
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (EAST PER MIRIN)
      (NORTH TO MRG)
      (SOUTH TO MRB)
      (ACTION MRCEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRBE
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO MRC)
      (SOUTH TO MRA)
      (ACTION MRBEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRBW
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (EAST PER MIRIN)
      (NORTH TO MRC)
      (SOUTH TO MRA)
      (ACTION MRBEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRAE
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (WEST PER MIRIN)
      (NORTH TO MRB)
      (SOUTH TO MREYE)
      (ACTION MRAEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM MRAW
      (IN ROOMS)
      (DESC %<TRAD "Stanza stretta" "Narrow Room">)
      (LDESC " ")
      (ENTER PER MIRIN)
      (EAST PER MIRIN)
      (NORTH TO MRB)
      (SOUTH TO MREYE)
      (ACTION MRAEW)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MIRROR PANEL GUARDIAN)>

<ROOM IN-MIRROR
      (IN ROOMS)
      (DESC %<TRAD "Dentro lo specchio" "Inside Mirror">)
      (LDESC " ")
      (OUT PER MIROUT)
      (NORTH PER MIROUT)
      (SOUTH PER MIROUT)
      (NW PER MIROUT)
      (NE PER MIROUT)
      (SE PER MIROUT)
      (SW PER MIROUT)
      (WEST PER MIROUT)
      (EAST PER MIROUT)
      (ACTION MAGIC-MIRROR)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL ROSE CHANNEL GUARDIAN)>

<ROOM MR-ANTE
      (IN ROOMS)
      (DESC %<TRAD "Stanza del pulsante" "Button Room">)
      (LDESC
%<TRAD "Sei all'estremità sud di un lungo corridoio. A sud, delle scale salgono nel buio. A nord il corridoio è illuminato da torce fissate in alto sulle pareti, fuori portata. Su una parete c'è un pulsante rosso." "You are at the southern end of a long hall. To the south, stairs ascend
into darkness. To the north the corridor is illuminated by torches set
high in the walls, out of reach. On one wall is a red button.">)
       (SOUTH TO MSTAIRS IF SECRET-DOOR IS OPEN)
       (UP TO MSTAIRS IF SECRET-DOOR IS OPEN)
       (NORTH TO MREYE)
       (FLAGS RLANDBIT ONBIT)
       (GLOBAL SECRET-DOOR STAIRS)
       (PSEUDO "TORCH" TORCH-PSEUDO %<VERSION? (ZIP "TORCHE") (T "TORCHES")> TORCH-PSEUDO %<ITA "TORCIA" TORCH-PSEUDO "TORCE" TORCH-PSEUDO>)>

<ROOM MREYE
      (IN ROOMS)
      (DESC %<TRAD "Stanza del raggio" "Beam Room">)
      (LDESC " ")
      (NORTH PER MRGO)
      (NW PER MRGO)
      (NE PER MRGO)
      (SOUTH TO MR-ANTE)
      (ACTION MREYE-ROOM)
      (FLAGS RLANDBIT ONBIT)>

<ROOM MSTAIRS
      (IN ROOMS)
      (DESC %<TRAD "Stanza delle incisioni" "Engravings Room">)
      (NORTH TO MR-ANTE IF SECRET-DOOR IS OPEN ELSE %<TRAD "Di lì non si passa." "You can't go that way.">)
      (DOWN TO MR-ANTE IF SECRET-DOOR IS OPEN ELSE %<TRAD "Di lì non si passa." "You can't go that way.">)
      (SW TO DAMP-PASSAGE)
      (SE TO DEAD-END)
      (FLAGS RLANDBIT)
      (ACTION MSTAIRS-F)
      (GLOBAL SECRET-DOOR STAIRS)>

<ROOM DEAD-END
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC
%<TRAD "Sei arrivato in fondo a due passaggi adiacenti, che vanno a ovest e a nord-ovest." "You have come to the end of two adjoining passages to the west and the
northwest.">)
      (WEST TO DAMP-PASSAGE)
      (NW TO MSTAIRS)
      (FLAGS RLANDBIT)>

<ROOM DAMP-PASSAGE
      (IN ROOMS)
      (DESC %<TRAD "Passaggio umido" "Damp Passage">)
      (LDESC
%<TRAD "Questo posto è particolarmente umido, perfino per un sotterraneo. A ovest vedi l'incrocio, mentre a est e a nord-est ci sono due passaggi simili. Da sud un largo canale di pietra scende ripido nella stanza. È coperto di muschi e licheni scivolosi. Il canale attraversa la stanza, ma l'apertura da cui un tempo proseguiva verso nord ora è bloccata dalle macerie." "This is a particularly damp spot even by dungeon standards. You can see
the junction to the west, and two similar passages to the east and northeast.
A wide stone channel steeply descends into the room from the south. It is
covered with slippery moss and lichen. The channel crosses the room, but the
opening where it once continued north is now blocked by rubble.">)
      (WEST TO JUNCTION)
      (EAST TO DEAD-END)
      (NE TO MSTAIRS)
      (NORTH %<TRAD "L'apertura è bloccata da tonnellate di detriti." "The opening is blocked by tons of debris.">)
      (UP %<TRAD "Il canale è troppo ripido e il muschio troppo scivoloso." "The channel is too steep and the moss too slippery.">)
      (SOUTH %<TRAD "Il canale è troppo ripido e il muschio troppo scivoloso." "The channel is too steep and the moss too slippery.">)
      (FLAGS RLANDBIT)
      (GLOBAL MOSS RUBBLE WATER-CHANNEL)>

<ROOM EAST-CORRIDOR
      (IN ROOMS)
      (DESC %<TRAD "Corridoio est" "East Corridor">)
      (LDESC
%<TRAD "Questo è un corridoio dalle pareti di marmo lucido. Si allarga leggermente dove piega a ovest, alle estremità nord e sud." "This is a hall with polished marble walls. It widens slightly as it turns
west at its northern and southern ends.">)
      (NORTH TO NORTH-CORRIDOR)
      (SOUTH TO SOUTH-CORRIDOR)
      (FLAGS RLANDBIT ONBIT)>

<ROOM WEST-CORRIDOR
      (IN ROOMS)
      (DESC %<TRAD "Corridoio ovest" "West Corridor">)
      (LDESC
%<TRAD "Questo è un corridoio dalle pareti di marmo lucido. Si allarga leggermente dove piega a est, alle estremità nord e sud." "This is a hall with polished marble walls. It widens slightly as it turns
east at its northern and southern ends.">)
      (NORTH TO NORTH-CORRIDOR)
      (SOUTH TO SOUTH-CORRIDOR)
      (FLAGS RLANDBIT ONBIT)>

<ROOM SOUTH-CORRIDOR
      (IN ROOMS)
      (DESC %<TRAD "Corridoio sud" "South Corridor">)
      (EAST TO EAST-CORRIDOR)
      (WEST TO WEST-CORRIDOR)
      (NORTH PER BRONZE-DOOR-EXIT)
      (SOUTH TO BEHIND-DOOR)
      (ACTION SOUTH-CORRIDOR-F)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BRONZE-DOOR)>

<ROOM BEHIND-DOOR
      (IN ROOMS)
      (DESC %<TRAD "Corridoio stretto" "Narrow Corridor">)
      (NORTH TO SOUTH-CORRIDOR)
      (SOUTH TO FRONT-DOOR IF DUNGEON-DOOR IS OPEN)
      (ACTION BEHIND-DOOR-F)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL DUNGEON-DOOR DUNGEON-PANEL)>

<ROOM FRONT-DOOR
      (IN ROOMS)
      (DESC %<TRAD "Ingresso del Sotterraneo" "Dungeon Entrance">)
      (LDESC " ")
      (NORTH TO BEHIND-DOOR IF DUNGEON-DOOR IS OPEN)
      (ENTER TO BEHIND-DOOR IF DUNGEON-DOOR IS OPEN)
      (SOUTH PER MRGO)
      (SE TO MRDE)
      (SW TO MRDW)
      (ACTION FRONT-DOOR-F)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MASTER DUNGEON-DOOR DUNGEON-PANEL WOODEN-WALL)>

<OBJECT WOODEN-WALL
	(IN LOCAL-GLOBALS)
	%<ITA (FLAGS FEMBIT)>
	(DESC %<TRAD "parete di legno" "wooden wall">)
	(SYNONYM WALL %<ITA PARETE MURO>)
	(ADJECTIVE WOOD WOODEN %<ITA LEGNO>)
	(ACTION WOODEN-WALL-F)>

<ROOM NORTH-CORRIDOR
      (IN ROOMS)
      (DESC %<TRAD "Corridoio nord" "North Corridor">)
      (LDESC " ")
      (EAST TO EAST-CORRIDOR)
      (WEST TO WEST-CORRIDOR)
      (NORTH TO PARAPET)
      (SOUTH TO CELL IF CELL-DOOR IS OPEN)
      (ENTER TO CELL IF CELL-DOOR IS OPEN)
      (ACTION NORTH-CORRIDOR-F)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MASTER CELL-DOOR PARAPET-OBJ FLAMING-PIT)>

<ROOM PARAPET
      (IN ROOMS)
      (DESC %<TRAD "Parapetto" "Parapet">)
      (LDESC " ")
      (SOUTH TO NORTH-CORRIDOR)
      (NORTH %<TRAD "Finiresti arrostito in men che non si dica." "You would be burned to a crisp in no time.">)
      (ACTION PARAPET-F)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MASTER PARAPET-OBJ FLAMING-PIT)>

<ROOM CELL
      (IN ROOMS)
      (DESC %<TRAD "Cella" "Prison Cell">)
      (LDESC " ")
      (OUT TO NORTH-CORRIDOR IF CELL-DOOR IS OPEN)
      (NORTH TO NORTH-CORRIDOR IF CELL-DOOR IS OPEN)
      (ACTION CELL-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MASTER BRONZE-DOOR CELL-DOOR PARAPET-OBJ FLAMING-PIT)>

<ROOM PRISON-CELL
      (IN ROOMS)
      (DESC %<TRAD "Cella" "Prison Cell">)
      (LDESC
%<TRAD "Sei in una cella spoglia. La porta di legno è ben chiusa, e dalla finestrella si vedono solo fiamme e fumo." "You are in a bare prison cell. Its wooden door is securely fastened, and
you can see only flames and smoke through its small window.">)
      (OUT %<TRAD "La porta è ben chiusa." "The door is securely fastened.">)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL LOCKED-DOOR MASTER FLAMING-PIT)>

<ROOM GOOD-CELL
      (IN ROOMS)
      (DESC %<TRAD "Cella" "Prison Cell">)
      (LDESC " ")
      (OUT TO NIRVANA IF BRONZE-DOOR IS OPEN)
      (SOUTH TO NIRVANA IF BRONZE-DOOR IS OPEN)
      (ACTION NCELL-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL GOOD-LOCKED-DOOR MASTER BRONZE-DOOR FLAMING-PIT)>

<ROOM NIRVANA
      (IN ROOMS)
      (DESC %<TRAD "Tesoreria di Zork" "Treasury of Zork">)
      (LDESC
%<TRAD "Questa è una grande stanza, arredata con uno sfarzo che rivela un gusto squisito. A giudicare da quello che contiene, è il deposito supremo delle ricchezze del Grande Impero Sotterraneo.||Ci sono forzieri di gioielli preziosi, montagne di zorkmid, dipinti rari, statue antiche e curiosità affascinanti.||Su una parete c'è una mappa commentata dell'Impero, che mostra dove si trovano i vari tesori e molte vedute panoramiche di prim'ordine.||Su una scrivania in fondo alla stanza ci sono i certificati azionari che danno il controllo della FrobozzCo International, il conglomerato multinazionale a cui fanno capo la Compagnia Frobozz Barche Magiche e così via.|" "This is a large room, richly appointed in a style that bespeaks exquisite
taste. To judge from its contents, it is the ultimate storehouse of the
wealth of the Great Underground Empire.|
|
There are chests containing precious jewels, mountains of
zorkmids, rare paintings, ancient statuary, and beguiling curios.|
|
On one wall is an annotated map of the Empire, showing the locations of
various troves of treasure, and of many superior scenic views.|
|
On a desk at the far end of the room are stock certificates
representing a controlling interest in FrobozzCo International, the
multinational conglomerate and parent company of
the Frobozz Magic Boat Co., etc.|
">)
      (ACTION NIRVANA-F)
      (FLAGS RLANDBIT ONBIT)>

\

<OBJECT RUNES
	(IN MSTAIRS)
	(DESC %<TRAD "rune" "runes">)
	(SYNONYM %<VERSION? (ZIP ENGRAV) (T ENGRAVINGS)> TEXT WALL RUNES %<ITA RUNE INCISIONI TESTO PARETE MURO>)
	(ADJECTIVE CARVED %<ITA SCOLPITE SCOLPITA>)
	(FLAGS NDESCBIT READBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION RUNES-F)>

<OBJECT T-BAR
	(IN IN-MIRROR)
	(DESC %<TRAD "barra a T" "T-bar">)
	(SYNONYM T-BAR BAR %<ITA BARRA>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION T-BAR-F)>

<OBJECT BLACK-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello nero" "black panel">)
	(SYNONYM WALL PANEL %<ITA PANNELLO PARETE>)
	(ADJECTIVE BLACK %<ITA NERO NERA>)
	(FLAGS NDESCBIT)
	(ACTION MPANELS)>

<OBJECT BRONZE-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta di bronzo" "bronze door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE BRONZE %<ITA BRONZO>)
	(FLAGS CONTBIT DOORBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION BRONZE-DOOR-F)>

<OBJECT CELL-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta della cella" "cell door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE WOOD WOODEN CELL %<ITA LEGNO CELLA>)
	(FLAGS CONTBIT DOORBIT %<ITA FEMBIT>)
	(ACTION CELL-DOOR-F)>

<OBJECT COMPASS-ARROW
	(IN IN-MIRROR)
	(DESC %<TRAD "freccia della bussola" "compass arrow">)
	(SYNONYM ARROW %<ITA FRECCIA>)
	(ADJECTIVE COMPASS %<ITA BUSSOLA>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT DIAL-BUTTON
	(IN PARAPET)
	(DESC %<TRAD "grosso pulsante" "large button">)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE TASTO>)
	(ADJECTIVE LARGE %<ITA GROSSO GRANDE>)
	(FLAGS NDESCBIT)
	(ACTION DIALBUTTON)>

<OBJECT GOOD-LOCKED-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta della cella" "cell door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE LOCKED WOOD WOODEN CELL %<ITA CHIUSA LEGNO CELLA>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION LOCKED-DOOR-F)>

<OBJECT LOCKED-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta della cella" "cell door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE LOCKED WOOD WOODEN CELL %<ITA CHIUSA LEGNO CELLA>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION LOCKED-DOOR-F)>

<OBJECT LONG-POLE
	(IN IN-MIRROR)
	(DESC %<TRAD "palo lungo" "long pole">)
	(SYNONYM POLE %<ITA PALO ASTA>)
	(ADJECTIVE LONG CENTER %<ITA LUNGO LUNGA CENTRALE>)
	(FLAGS NDESCBIT)>

<OBJECT MAHOGANY-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello di mogano" "mahogany panel">)
	(SYNONYM WALL PANEL %<ITA PANNELLO PARETE>)
	(ADJECTIVE MAHOGANY %<ITA MOGANO>)
	(FLAGS NDESCBIT)
	(ACTION MENDS)>

<OBJECT FLAMING-PIT
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "voragine infuocata" "flaming pit">)
	(SYNONYM PIT ABYSS %<ITA VORAGINE FOSSA ABISSO>)
	(ADJECTIVE FIERY FLAMING %<ITA INFUOCATA FUOCO>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION FLAMING-PIT-F)>

<OBJECT PARAPET-OBJ
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "parapetto" "parapet">)
	(SYNONYM PARAPET %<ITA PARAPETTO>)
	(FLAGS NDESCBIT)
	(ACTION PARAPET-OBJ-F)>

<OBJECT PINE-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello di pino" "pine panel">)
	(SYNONYM PANEL WALL %<ITA PANNELLO PARETE>)
	(ADJECTIVE PINE %<ITA PINO>)
	(FLAGS NDESCBIT)
	(ACTION MENDS)>

<OBJECT BEAM
	(IN MREYE)
	(DESC %<TRAD "raggio di luce rossa" "red beam of light">)
	(SYNONYM BEAM LIGHT %<ITA RAGGIO LUCE FASCIO>)
	(ADJECTIVE RED %<ITA ROSSO ROSSA LUCE>)
	(FLAGS NDESCBIT OPENBIT CONTBIT)
	(CAPACITY 100)
	(ACTION BEAM-FUNCTION)>

<OBJECT RED-BUTTON
	(IN MR-ANTE)
	(DESC %<TRAD "pulsante rosso" "red button">)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE TASTO>)
	(ADJECTIVE RED %<ITA ROSSO>)
	(FLAGS NDESCBIT)
	(ACTION MRSWITCH)>

<OBJECT RED-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello rosso" "red panel">)
	(SYNONYM PANEL WALL %<ITA PANNELLO PARETE>)
	(ADJECTIVE RED %<ITA ROSSO ROSSA>)
	(FLAGS NDESCBIT)
	(ACTION MPANELS)>

<OBJECT SHORT-POLE
	(IN IN-MIRROR)
	(DESC %<TRAD "palo corto" "short pole">)
	(SYNONYM POLE POST HANDGRIP GRIP %<ITA PALO ASTA IMPUGNATURA>)
	(ADJECTIVE SHORT SMALL HAND %<ITA CORTO CORTA PICCOLO>)
	(FLAGS NDESCBIT)
	(ACTION SHORT-POLE-F)>

<OBJECT SUNDIAL
	(IN PARAPET)
	(DESC %<TRAD "meridiana" "sundial">)
	(SYNONYM DIAL INDICATOR ARROW SUNDIAL %<ITA MERIDIANA QUADRANTE INDICATORE FRECCIA MANOPOLA>)
	(ADJECTIVE INDICATOR SUN)
	(FLAGS NDESCBIT TURNBIT %<ITA FEMBIT>)
	(ACTION DIAL)>

<OBJECT YELLOW-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello giallo" "yellow panel">)
	(SYNONYM PANEL WALL %<ITA PANNELLO PARETE>)
	(ADJECTIVE YELLOW %<ITA GIALLO GIALLA>)
	(FLAGS NDESCBIT)
	(ACTION MPANELS)>

<OBJECT WHITE-PANEL
	(IN IN-MIRROR)
	(DESC %<TRAD "pannello bianco" "white panel">)
	(SYNONYM PANEL WALL %<ITA PANNELLO PARETE>)
	(ADJECTIVE WHITE %<ITA BIANCO BIANCA>)
	(FLAGS NDESCBIT)
	(ACTION MPANELS)>

<OBJECT WOODEN-BAR
	(IN IN-MIRROR)
	(DESC %<TRAD "barra di legno" "wooden bar">)
	(SYNONYM BAR %<ITA BARRA>)
	(ADJECTIVE WOOD WOODEN %<ITA LEGNO>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT DUNGEON-PANEL
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "spioncino" "panel">)
	(SYNONYM PANEL %<ITA SPIONCINO SPORTELLO PANNELLO>)
	(FLAGS NDESCBIT)
	(ACTION DUNGEON-PANEL-F)>

<OBJECT DUNGEON-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta di legno" "wooden door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE WOOD WOODEN %<ITA LEGNO>)
	(FLAGS NDESCBIT DOORBIT CONTBIT %<ITA FEMBIT>)
	(ACTION DUNGEON-DOOR-F)>

<OBJECT SECRET-DOOR
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "porta segreta" "secret door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE SECRET %<ITA SEGRETA PIETRA>)
	(FLAGS DOORBIT CONTBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION SECRET-DOOR-F)>

<OBJECT OLD-MAN
	(DESC %<TRAD "vecchio" "old man">)
	(SYNONYM MAN %<ITA VECCHIO UOMO ANZIANO>)
	(ADJECTIVE OLD %<ITA VECCHIO ANZIANO>)
	(FLAGS ACTORBIT)
	(ACTION OLD-MAN-F)
	(DESCFCN OLD-MAN-F)>

<OBJECT CP-HOLE
	(IN CP-ANTE)
	(DESC %<TRAD "buco" "hole">)
	(SYNONYM HOLE %<ITA BUCO FORO>)
	(ADJECTIVE ROUND %<ITA ROTONDO>)
	(FLAGS NDESCBIT)
	(ACTION CP-HOLE-F)>

<ROUTINE GO () 
	 ;"put interrupts on clock chain"
	 <QUEUE I-LANTERN 200>
;"clean up junk compiler can't do"
	 <SETG CURRENT-LAMP ,LAMP>
	 <PUT ,CPOBJS <* 8 21> 1>
	 <PUT ,CPOBJS <+ <* 8 21> 1> ,LORE-BOOK>
	 <PUT ,CPOBJS <* 8 32> 1>
	 <PUT ,CPOBJS <+ <* 8 32> 1> ,CP-SLOT>
 ;"set up and go"
	 <SETG LIT T>
	 <SETG WINNER ,ADVENTURER>
	 <SETG PLAYER ,WINNER>
	 <SETG MLOC ,MRB>
	 <SETG HERE ,ZORK2-STAIR>
	 <MOVE ,WINNER ,HERE>
	 ;<ENABLE <QUEUE I-CLEFT <+ 70 <RANDOM 70>>>>
	 <ENABLE <QUEUE I-VIEW-CHANGE 4>>
	 <SETG P-IT-OBJECT <>>
	 <COND (<NOT <FSET? ,HERE ,TOUCHBIT>>
		<TELL
%<TRAD "Come in un sogno, ti vedi ruzzolare giù per una grande scala buia. Tutt'intorno, ombre di lotte contro nemici feroci e trappole diaboliche. Poi arrivano altre immagini: imponenti figure di pietra, un lago limpido e fresco e infine un uomo vecchio, eppure stranamente giovane. Si volta lentamente verso di te, i lunghi capelli d'argento che danzano in una brezza leggera. \"Sei giunto alla prova finale, amico mio! Hai dimostrato di essere astuto e potente, ma questo non basta ancora! Cercami quando te ne sentirai degno!\" Il sogno si dissolve intorno a te, mentre le sue ultime parole riecheggiano nel vuoto...." "As in a dream, you see yourself tumbling down a great, dark staircase.
All about you are shadowy images of struggles against fierce opponents
and diabolical traps. These give way to another round of images: of
imposing stone figures, a cool, clear lake, and, now, of an old, yet
oddly youthful man. He turns toward you slowly, his long, silver hair
dancing about him in a fresh breeze. \"You have reached the final test,
my friend! You are proved clever and powerful, but this is not yet
enough! Seek me when you feel yourself worthy!\" The dream dissolves
around you as his last words echo through the void...."> CR>
		<CRLF>
		%<ITA <ATTENDI-TASTO>>
		%<ITA <TITOLO-ZORK>>
		<V-VERSION>
		<CRLF>)>
	 <MOVE ,WINNER ,HERE>
	 <MOVE ,LAMP ,HERE>
	 <V-LOOK>
	 <MAIN-LOOP>
	 <AGAIN>>

<GLOBAL CLEFT-QUEUED? <>>
