"1DUNGEON for
	        Zork I: The Great Underground Empire
	(c) Copyright 1983 Infocom, Inc. All Rights Reserved."

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL SCORE-MAX 350>

<GLOBAL FALSE-FLAG <>>

"SUBTITLE OBJECTS"

<OBJECT BOARD
	(IN LOCAL-GLOBALS)
	(SYNONYM BOARDS BOARD %<ITA ASSE ASSI TAVOLA TAVOLE>)
	(DESC %<TRAD "asse" "board">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION BOARD-F)>

<OBJECT TEETH
	(IN GLOBAL-OBJECTS)
	(SYNONYM OVERBOARD TEETH %<ITA DENTI DENTIERA>)
	(DESC %<TRAD "denti" "set of teeth">)
	(FLAGS NDESCBIT %<ITA PLURALBIT>)
	(ACTION TEETH-F)>

<OBJECT WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL WALLS %<ITA MURO MURI MURA PARETE PARETI>)
	(ADJECTIVE SURROUNDING %<ITA CIRCOSTANTE CIRCOSTANTI>)
	(DESC %<TRAD "muro circostante" "surrounding wall">)>

<OBJECT GRANITE-WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE GRANITE %<ITA GRANITO>)
	(DESC %<TRAD "parete di granito" "granite wall">)
	%<ITA (FLAGS FEMBIT)>
	(ACTION GRANITE-WALL-F)>

<OBJECT SONGBIRD
	(IN LOCAL-GLOBALS)
	(SYNONYM BIRD SONGBIRD %<ITA PETTIROSSO UCCELLO UCCELLINO>)
	(ADJECTIVE SONG)
	(DESC %<TRAD "pettirosso" "songbird">)
	(FLAGS NDESCBIT)
	(ACTION SONGBIRD-F)>

<OBJECT WHITE-HOUSE	
	(IN LOCAL-GLOBALS)
	(SYNONYM HOUSE %<ITA CASA>)
	(ADJECTIVE WHITE BEAUTIFUL COLONIAL %<ITA BIANCA BELLA COLONIALE>)
	(DESC %<TRAD "casa bianca" "white house">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION WHITE-HOUSE-F)>

<OBJECT FOREST
	(IN LOCAL-GLOBALS)
	(SYNONYM FOREST TREES PINES HEMLOCKS %<ITA FORESTA BOSCO ALBERI PINI ABETI>)
	(DESC %<TRAD "foresta" "forest">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION FOREST-F)>

<OBJECT TREE
	(IN LOCAL-GLOBALS)
	(SYNONYM TREE BRANCH %<ITA ALBERO RAMO RAMI>)
	(ADJECTIVE LARGE STORM ;"-TOSSED" %<ITA GRANDE>)
	(DESC %<TRAD "albero" "tree">)
	(FLAGS NDESCBIT CLIMBBIT)>

<OBJECT MOUNTAIN-RANGE
	(IN MOUNTAINS)
	(DESC %<TRAD "catena montuosa" "mountain range">)
	(SYNONYM MOUNTAIN RANGE %<ITA MONTAGNE MONTAGNA MONTI CATENA>)
	(ADJECTIVE IMPASSABLE FLATHEAD %<ITA INVALICABILE INVALICABILI TESTAPIATTA>)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT>)
	(ACTION MOUNTAIN-RANGE-F)>

<OBJECT GLOBAL-WATER
	(IN LOCAL-GLOBALS)
	(SYNONYM WATER QUANTITY %<ITA ACQUA>)
	(DESC %<TRAD "acqua" "water">)
	(FLAGS DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-F)>

<OBJECT WATER
	(IN BOTTLE)
	(SYNONYM WATER QUANTITY LIQUID H2O %<ITA ACQUA LIQUIDO>)
	(DESC %<TRAD "acqua" "quantity of water">)
	(FLAGS TRYTAKEBIT TAKEBIT DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-F)
	(SIZE 4)>

<OBJECT KITCHEN-WINDOW
	(IN LOCAL-GLOBALS)
	(SYNONYM WINDOW %<ITA FINESTRA FINESTRELLA>)
	(ADJECTIVE KITCHEN SMALL %<ITA CUCINA PICCOLA>)
	(DESC %<TRAD "finestra della cucina" "kitchen window">)
	(FLAGS DOORBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION KITCHEN-WINDOW-F)>

<OBJECT CHIMNEY
	(IN LOCAL-GLOBALS)
	(SYNONYM CHIMNEY %<ITA CAMINO CANNA>)
	(ADJECTIVE DARK NARROW %<ITA BUIO STRETTO>)
	(DESC %<TRAD "camino" "chimney">)
	(ACTION CHIMNEY-F)
	(FLAGS CLIMBBIT NDESCBIT)>

<OBJECT GHOSTS
	(IN ENTRANCE-TO-HADES)
	(SYNONYM GHOSTS SPIRITS FIENDS FORCE %<ITA FANTASMI SPIRITI DEMONI>)
	(ADJECTIVE INVISIBLE EVIL %<ITA INVISIBILI MALVAGI>)
	(DESC %<TRAD "spiriti" "number of ghosts">)
	(FLAGS ACTORBIT NDESCBIT %<ITA PLURALBIT>)
	(ACTION GHOSTS-F)>

<OBJECT SKULL
	(IN LAND-OF-LIVING-DEAD)
	(SYNONYM SKULL HEAD TREASURE %<ITA TESCHIO CRANIO TESORO>)
	(ADJECTIVE CRYSTAL %<ITA CRISTALLO>)
	(DESC %<TRAD "teschio di cristallo" "crystal skull">)
	(FDESC
%<TRAD "In un angolo della stanza giace un teschio di cristallo finemente intagliato.
Sembra che ti sorrida in modo piuttosto maligno." "Lying in one corner of the room is a beautifully carved crystal skull.
It appears to be grinning at you rather nastily.">)
	(FLAGS TAKEBIT)
	(VALUE 10)
	(TVALUE 10)>

<OBJECT LOWERED-BASKET
	(IN LOWER-SHAFT)
	(SYNONYM CAGE DUMBWAITER BASKET %<ITA CESTO CESTELLO MONTAVIVANDE GABBIA>)
	(ADJECTIVE LOWERED %<ITA CALATO>)
	(LDESC %<TRAD "Alla catena è appeso un cesto." "From the chain is suspended a basket.">)
	(DESC %<TRAD "cesto" "basket">)
	(FLAGS TRYTAKEBIT)
	(ACTION BASKET-F)>

<OBJECT RAISED-BASKET
	(IN SHAFT-ROOM)
	(SYNONYM CAGE DUMBWAITER BASKET %<ITA CESTO CESTELLO MONTAVIVANDE GABBIA>)
	(DESC %<TRAD "cesto" "basket">)
	(FLAGS TRANSBIT TRYTAKEBIT CONTBIT OPENBIT)
	(ACTION BASKET-F)
	(LDESC %<TRAD "All'estremità della catena c'è un cesto." "At the end of the chain is a basket.">)
	(CAPACITY 50)>

<OBJECT LUNCH
	(IN SANDWICH-BAG)
	(SYNONYM FOOD SANDWICH LUNCH DINNER %<ITA PRANZO CIBO PANINO CENA>)
	(ADJECTIVE HOT PEPPER %<ITA PICCANTE PEPERONCINO>)
	(DESC %<TRAD "pranzo" "lunch">)
	(FLAGS TAKEBIT FOODBIT)
	(LDESC %<TRAD "Qui c'è un panino al peperoncino piccante." "A hot pepper sandwich is here.">)>

<OBJECT BAT
	(IN BAT-ROOM)
	(SYNONYM BAT VAMPIRE %<ITA PIPISTRELLO VAMPIRO>)
	(ADJECTIVE VAMPIRE DERANGED %<ITA VAMPIRO SQUILIBRATO>)
	(DESC %<TRAD "pipistrello" "bat">)
	(FLAGS ACTORBIT TRYTAKEBIT)
	(DESCFCN BAT-D)
	(ACTION BAT-F)>

<OBJECT BELL
	(IN NORTH-TEMPLE)
	(SYNONYM BELL %<ITA CAMPANA CAMPANELLA>)
	(ADJECTIVE SMALL BRASS %<ITA PICCOLA OTTONE>)
	(DESC %<TRAD "campanella d'ottone" "brass bell">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(ACTION BELL-F)>

<OBJECT HOT-BELL
	(SYNONYM BELL %<ITA CAMPANA CAMPANELLA>)
	(ADJECTIVE BRASS HOT RED SMALL %<ITA OTTONE ROVENTE ROSSA PICCOLA>)
	(DESC %<TRAD "campanella d'ottone rovente" "red hot brass bell">)
	(FLAGS TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION HOT-BELL-F)
	(LDESC %<TRAD "Per terra c'è una campana rovente." "On the ground is a red hot bell.">)>

<OBJECT AXE
	(IN TROLL)
	(SYNONYM AXE AX %<ITA ASCIA SCURE>)
	(ADJECTIVE BLOODY %<ITA INSANGUINATA>)
	(DESC %<TRAD "ascia insanguinata" "bloody axe">)
	(FLAGS WEAPONBIT TRYTAKEBIT TAKEBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION AXE-F)
	(SIZE 25)>

<OBJECT BOLT
	(IN DAM-ROOM)
	(SYNONYM BOLT NUT %<ITA BULLONE DADO>)
	(ADJECTIVE METAL LARGE %<ITA METALLO GRANDE>)
	(DESC %<TRAD "bullone" "bolt">)
	(FLAGS NDESCBIT TURNBIT TRYTAKEBIT)
	(ACTION BOLT-F)>

<OBJECT BUBBLE
	(IN DAM-ROOM)
	(SYNONYM BUBBLE %<ITA BOLLA>)
	(ADJECTIVE SMALL GREEN PLASTIC %<ITA PICCOLA VERDE PLASTICA>)
	(DESC %<TRAD "bolla verde" "green bubble">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION BUBBLE-F)>

<OBJECT ALTAR
	(IN SOUTH-TEMPLE)
	(SYNONYM ALTAR %<ITA ALTARE>)
	(DESC %<TRAD "altare" "altar">)
	(FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
	(CAPACITY 50)>

<OBJECT BOOK
	(IN ALTAR)
	(SYNONYM BOOK PRAYER PAGE BOOKS %<ITA LIBRO PREGHIERA PAGINA LIBRI>)
	(ADJECTIVE LARGE BLACK %<ITA GRANDE NERO>)
	(DESC %<TRAD "libro nero" "black book">)
	(FLAGS READBIT TAKEBIT CONTBIT BURNBIT TURNBIT)
	(ACTION BLACK-BOOK)
	(FDESC %<TRAD "Sull'altare c'è un grosso libro nero, aperto a pagina 569." "On the altar is a large black book, open to page 569.">)
	(SIZE 10)
	(TEXT
%<TRAD "Comandamento n. 12592|
|
O voi che andate dicendo a ciascuno: \"Ciao, marinaio\":|
Conoscete forse la grandezza del vostro peccato davanti agli dèi?|
Sì, in verità, sarete macinati fra due pietre.|
Getteranno forse gli dèi adirati i vostri corpi nel gorgo?|
Certo, i vostri occhi saranno cavati con un bastone appuntito!|
Fino ai confini della terra vagherete, e|
Nella terra dei morti sarete infine mandati.|
Certo vi pentirete della vostra astuzia." "Commandment #12592|
|
Oh ye who go about saying unto each:  \"Hello sailor\":|
Dost thou know the magnitude of thy sin before the gods?|
Yea, verily, thou shalt be ground between two stones.|
Shall the angry gods cast thy body into the whirlpool?|
Surely, thy eye shall be put out with a sharp stick!|
Even unto the ends of the earth shalt thou wander and|
Unto the land of the dead shalt thou be sent at last.|
Surely thou shalt repent of thy cunning."> )>

<OBJECT BROKEN-LAMP
	(SYNONYM LAMP LANTERN %<ITA LAMPADA LANTERNA>)
	(ADJECTIVE BROKEN %<ITA ROTTA>)
	(DESC %<TRAD "lanterna rotta" "broken lantern">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)>

<OBJECT SCEPTRE
	(IN COFFIN)
	(SYNONYM SCEPTRE SCEPTER TREASURE %<ITA SCETTRO TESORO>)
	(ADJECTIVE SHARP EGYPTIAN ANCIENT ENAMELED %<ITA APPUNTITO EGIZIO ANTICO SMALTATO>)
	(DESC %<TRAD "scettro" "sceptre">)
	(FLAGS TAKEBIT WEAPONBIT)
	(ACTION SCEPTRE-FUNCTION)
	(LDESC
%<TRAD "Qui c'è uno scettro ornato, che termina con una punta acuminata." "An ornamented sceptre, tapering to a sharp point, is here.">)
	(FDESC
%<TRAD "Nella bara c'è uno scettro, forse appartenuto all'antico Egitto in persona.
Lo scettro è decorato con smalti colorati e termina con una punta acuminata." "A sceptre, possibly that of ancient Egypt itself, is in the coffin. The
sceptre is ornamented with colored enamel, and tapers to a sharp point.">)
	(SIZE 3)
	(VALUE 4)
	(TVALUE 6)>

<OBJECT TIMBERS
	(IN TIMBER-ROOM)
	(SYNONYM TIMBERS PILE %<ITA TRAVI TRAVE MUCCHIO LEGNAME>)
	(ADJECTIVE WOODEN BROKEN %<ITA LEGNO ROTTE ROTTA>)
	(DESC %<TRAD "trave spezzata" "broken timber">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 50)>

<OBJECT SLIDE
	(IN LOCAL-GLOBALS)
	(SYNONYM CHUTE RAMP SLIDE %<ITA SCIVOLO RAMPA>)
	(ADJECTIVE STEEP METAL TWISTING %<ITA RIPIDO METALLO TORTUOSO>)
	(DESC %<TRAD "scivolo" "chute">)
	(FLAGS CLIMBBIT)
	(ACTION SLIDE-FUNCTION)>

<OBJECT KITCHEN-TABLE
	(IN KITCHEN)
	(SYNONYM TABLE %<ITA TAVOLO TAVOLA>)
	(ADJECTIVE KITCHEN %<ITA CUCINA>)
	(DESC %<TRAD "tavolo della cucina" "kitchen table">)
	(FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
	(CAPACITY 50)>

<OBJECT ATTIC-TABLE
	(IN ATTIC)
	(SYNONYM TABLE %<ITA TAVOLO TAVOLA>)
	(DESC %<TRAD "tavolo" "table">)
	(FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
	(CAPACITY 40)>

<OBJECT SANDWICH-BAG
	(IN KITCHEN-TABLE)
	(SYNONYM BAG SACK %<ITA SACCO SACCHETTO>)
	(ADJECTIVE BROWN ELONGATED SMELLY %<ITA MARRONE ALLUNGATO PUZZOLENTE>)
	(DESC %<TRAD "sacchetto marrone" "brown sack">)
	(FLAGS TAKEBIT CONTBIT BURNBIT)
	(FDESC
%<TRAD "Sul tavolo c'è un sacchetto marrone allungato, che profuma di peperoncino." "On the table is an elongated brown sack, smelling of hot peppers.">)
	(CAPACITY 9)
	(SIZE 9)
	(ACTION SANDWICH-BAG-FCN)>

<OBJECT TOOL-CHEST
	(IN MAINTENANCE-ROOM)
	(SYNONYM CHEST CHESTS GROUP TOOLCHESTS %<ITA CASSETTA CASSETTE CASSE GRUPPO>)
	(ADJECTIVE TOOL %<ITA ATTREZZI>)
	(DESC %<TRAD "gruppo di cassette degli attrezzi" "group of tool chests">)
	(FLAGS CONTBIT OPENBIT TRYTAKEBIT SACREDBIT)
	(ACTION TOOL-CHEST-FCN)>

<OBJECT YELLOW-BUTTON
	(IN MAINTENANCE-ROOM)
	(SYNONYM BUTTON SWITCH %<ITA PULSANTE BOTTONE INTERRUTTORE>)
	(ADJECTIVE YELLOW %<ITA GIALLO>)
	(DESC %<TRAD "pulsante giallo" "yellow button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTON-F)>

<OBJECT BROWN-BUTTON
	(IN MAINTENANCE-ROOM)
	(SYNONYM BUTTON SWITCH %<ITA PULSANTE BOTTONE INTERRUTTORE>)
	(ADJECTIVE BROWN %<ITA MARRONE>)
	(DESC %<TRAD "pulsante marrone" "brown button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTON-F)>

<OBJECT RED-BUTTON
	(IN MAINTENANCE-ROOM)
	(SYNONYM BUTTON SWITCH %<ITA PULSANTE BOTTONE INTERRUTTORE>)
	(ADJECTIVE RED %<ITA ROSSO>)
	(DESC %<TRAD "pulsante rosso" "red button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTON-F)>

<OBJECT BLUE-BUTTON
	(IN MAINTENANCE-ROOM)
	(SYNONYM BUTTON SWITCH %<ITA PULSANTE BOTTONE INTERRUTTORE>)
	(ADJECTIVE BLUE %<ITA BLU>)
	(DESC %<TRAD "pulsante blu" "blue button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTON-F)>

<OBJECT TROPHY-CASE	;"first obj so L.R. desc looks right."
	(IN LIVING-ROOM)
	(SYNONYM CASE %<ITA TECA VETRINA>)
	(ADJECTIVE TROPHY %<ITA TROFEI>)
	(DESC %<TRAD "teca dei trofei" "trophy case">)
	(FLAGS TRANSBIT CONTBIT NDESCBIT TRYTAKEBIT SEARCHBIT %<ITA FEMBIT>)
	(ACTION TROPHY-CASE-FCN)
	(CAPACITY 10000)>

<OBJECT RUG
	(IN LIVING-ROOM)
	(SYNONYM RUG CARPET %<ITA TAPPETO>)
	(ADJECTIVE LARGE ORIENTAL %<ITA GRANDE ORIENTALE>)
	(DESC %<TRAD "tappeto" "carpet">)
	(FLAGS NDESCBIT TRYTAKEBIT)
	(ACTION RUG-FCN)>

<OBJECT CHALICE
	(IN TREASURE-ROOM)
	(SYNONYM CHALICE CUP SILVER TREASURE %<ITA CALICE COPPA ARGENTO TESORO>)
	(ADJECTIVE SILVER ENGRAVINGS %<ITA ARGENTO INCISO>) ;"engravings exists..."
	(DESC %<TRAD "calice" "chalice">)
	(FLAGS TAKEBIT TRYTAKEBIT CONTBIT)
	(ACTION CHALICE-FCN)
	(LDESC %<TRAD "Qui c'è un calice d'argento, finemente cesellato." "There is a silver chalice, intricately engraved, here.">)
	(CAPACITY 5)
	(SIZE 10)
	(VALUE 10)
	(TVALUE 5)>

<OBJECT GARLIC
	(IN SANDWICH-BAG)
	(SYNONYM GARLIC CLOVE %<ITA AGLIO SPICCHIO>)
	(DESC %<TRAD "spicchio d'aglio" "clove of garlic">)
	(FLAGS TAKEBIT FOODBIT)
	(ACTION GARLIC-F)
	(SIZE 4)>

<OBJECT TRIDENT
	(IN ATLANTIS-ROOM)
	(SYNONYM TRIDENT FORK TREASURE %<ITA TRIDENTE FORCONE TESORO>)
	(ADJECTIVE POSEIDON OWN CRYSTAL %<ITA POSEIDONE CRISTALLO>)
	(DESC %<TRAD "tridente di cristallo" "crystal trident">)
	(FLAGS TAKEBIT)
	(FDESC %<TRAD "Sulla riva giace il tridente di cristallo di Poseidone in persona." "On the shore lies Poseidon's own crystal trident.">)
	(SIZE 20)
	(VALUE 4)
	(TVALUE 11)>

<OBJECT CYCLOPS
	(IN CYCLOPS-ROOM)
	(SYNONYM CYCLOPS MONSTER EYE %<ITA CICLOPE MOSTRO OCCHIO>)
	(ADJECTIVE HUNGRY GIANT %<ITA AFFAMATO GIGANTE>)
	(DESC %<TRAD "ciclope" "cyclops">)
	(FLAGS ACTORBIT NDESCBIT TRYTAKEBIT)
	(ACTION CYCLOPS-FCN)
	(STRENGTH 10000)>

<OBJECT DAM
	(IN DAM-ROOM)
	(SYNONYM DAM GATE GATES FCD\#3 %<ITA DIGA CHIUSA CHIUSE PARATOIA PARATOIE>)
	(DESC %<TRAD "diga" "dam">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION DAM-FUNCTION)>

<OBJECT TRAP-DOOR
	(IN LIVING-ROOM)
	(SYNONYM DOOR TRAPDOOR TRAP-DOOR COVER %<ITA BOTOLA PORTA COPERCHIO>)
	(ADJECTIVE TRAP DUSTY %<ITA POLVEROSA>)
	(DESC %<TRAD "botola" "trap door">)
	(FLAGS DOORBIT NDESCBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION TRAP-DOOR-FCN)>

<OBJECT BOARDED-WINDOW
	(IN LOCAL-GLOBALS)
        (SYNONYM WINDOW %<ITA FINESTRA>)
	(ADJECTIVE BOARDED %<ITA SBARRATA INCHIODATA>)
	(DESC %<TRAD "finestra sbarrata" "boarded window">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION BOARDED-WINDOW-FCN)>

<OBJECT FRONT-DOOR
	(IN WEST-OF-HOUSE)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE FRONT BOARDED %<ITA PRINCIPALE INGRESSO SBARRATA INCHIODATA>)
	(DESC %<TRAD "porta" "door">)
	(FLAGS DOORBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION FRONT-DOOR-FCN)>

<OBJECT BARROW-DOOR	
	(IN STONE-BARROW)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE HUGE STONE %<ITA ENORME PIETRA>)
	(DESC %<TRAD "porta di pietra" "stone door">)
	(FLAGS DOORBIT NDESCBIT OPENBIT %<ITA FEMBIT>)
	(ACTION BARROW-DOOR-FCN)>

<OBJECT BARROW
	(IN STONE-BARROW)
	(SYNONYM BARROW TOMB %<ITA TUMULO TOMBA>)
	(ADJECTIVE MASSIVE STONE %<ITA MASSICCIO PIETRA>)
	(DESC %<TRAD "tumulo di pietra" "stone barrow">)
	(FLAGS NDESCBIT)
	(ACTION BARROW-FCN)>

<OBJECT BOTTLE
	(IN KITCHEN-TABLE)
	(SYNONYM BOTTLE CONTAINER %<ITA BOTTIGLIA CONTENITORE>)
	(ADJECTIVE CLEAR GLASS %<ITA TRASPARENTE VETRO>)
	(DESC %<TRAD "bottiglia di vetro" "glass bottle">)
	(FLAGS TAKEBIT TRANSBIT CONTBIT %<ITA FEMBIT>)
	(ACTION BOTTLE-FUNCTION)
	(FDESC %<TRAD "Sul tavolo c'è una bottiglia." "A bottle is sitting on the table.">)
	(CAPACITY 4)>

<OBJECT CRACK
	(IN LOCAL-GLOBALS)
	(SYNONYM CRACK %<ITA CREPA FESSURA>)
	(ADJECTIVE NARROW %<ITA STRETTA>)
	(DESC %<TRAD "crepa" "crack">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION CRACK-FCN)>

<OBJECT COFFIN
	(IN EGYPT-ROOM)
	(SYNONYM COFFIN CASKET TREASURE %<ITA BARA SARCOFAGO TESORO>)
	(ADJECTIVE SOLID GOLD %<ITA ORO MASSICCIA>)
	(DESC %<TRAD "bara d'oro" "gold coffin">)
	(FLAGS TAKEBIT CONTBIT SACREDBIT SEARCHBIT %<ITA FEMBIT>)
	(LDESC
%<TRAD "Qui c'è la bara d'oro massiccio usata per la sepoltura di Ramses II." "The solid-gold coffin used for the burial of Ramses II is here.">)
	(CAPACITY 35)
	(SIZE 55)
	(VALUE 10)
	(TVALUE 15)>

<OBJECT GRATE
	(IN LOCAL-GLOBALS)
	(SYNONYM GRATE GRATING %<ITA GRATA GRIGLIA>)
	(DESC %<TRAD "grata" "grating">)
	(FLAGS DOORBIT NDESCBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION GRATE-FUNCTION)>

<OBJECT PUMP
	(IN RESERVOIR-NORTH)
	(SYNONYM PUMP AIR-PUMP TOOL TOOLS %<ITA POMPA>)
	(ADJECTIVE SMALL HAND-HELD %<ITA PICCOLA MANO ARIA>)
	(DESC %<TRAD "pompa ad aria manuale" "hand-held air pump">)
	(FLAGS TAKEBIT TOOLBIT %<ITA FEMBIT>)>

<OBJECT DIAMOND
	(SYNONYM DIAMOND TREASURE %<ITA DIAMANTE TESORO>)
	(ADJECTIVE HUGE ENORMOUS %<ITA ENORME>)
	(DESC %<TRAD "diamante enorme" "huge diamond">)
	(FLAGS TAKEBIT)
	(LDESC %<TRAD "Qui c'è un diamante enorme (dal taglio perfetto)." "There is an enormous diamond (perfectly cut) here.">)
	(VALUE 10)
	(TVALUE 10)>

<OBJECT JADE
	(IN BAT-ROOM)
	(SYNONYM FIGURINE TREASURE %<ITA STATUETTA FIGURINA TESORO>)
	(ADJECTIVE EXQUISITE JADE %<ITA SQUISITA GIADA>)
	(DESC %<TRAD "statuetta di giada" "jade figurine">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è una squisita statuetta di giada." "There is an exquisite jade figurine here.">)
	(SIZE 10)
	(VALUE 5)
	(TVALUE 5)>

<OBJECT KNIFE
	(IN ATTIC-TABLE)
	(SYNONYM KNIVES KNIFE BLADE %<ITA COLTELLO COLTELLI COLTELLACCIO LAMA>)
	(ADJECTIVE NASTY UNRUSTY %<ITA CATTIVO AFFILATO>)
	(DESC %<TRAD "coltellaccio" "nasty knife">)
	(FLAGS TAKEBIT WEAPONBIT TRYTAKEBIT)
	(FDESC %<TRAD "Su un tavolo c'è un coltello dall'aria minacciosa." "On a table is a nasty-looking knife.">)
	(ACTION KNIFE-F)>

<OBJECT BONES
	(IN MAZE-5)
	(SYNONYM BONES SKELETON BODY %<ITA OSSA SCHELETRO CORPO>)
	(DESC %<TRAD "scheletro" "skeleton">)
	(FLAGS TRYTAKEBIT NDESCBIT)
	(ACTION SKELETON)>

<OBJECT BURNED-OUT-LANTERN
	(IN MAZE-5)
	(SYNONYM LANTERN LAMP %<ITA LANTERNA LAMPADA>)
	(ADJECTIVE RUSTY BURNED DEAD USELESS %<ITA ARRUGGINITA BRUCIATA ESAURITA INUTILE>)
	(DESC %<TRAD "lanterna esaurita" "burned-out lantern">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(FDESC %<TRAD "Qui c'è l'inutile lanterna dell'avventuriero defunto." "The deceased adventurer's useless lantern is here.">)
	(SIZE 20)>

<OBJECT BAG-OF-COINS
	(IN MAZE-5)
	(SYNONYM BAG COINS TREASURE %<ITA BORSA SACCHETTO MONETE TESORO>)
	(ADJECTIVE OLD LEATHER %<ITA VECCHIA CUOIO>)
	(DESC %<TRAD "borsa di cuoio piena di monete" "leather bag of coins">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è una vecchia borsa di cuoio, piena di monete." "An old leather bag, bulging with coins, is here.">)
	(ACTION BAG-OF-COINS-F)
	(SIZE 15)
	(VALUE 10)
	(TVALUE 5)>

<OBJECT LAMP
	(IN LIVING-ROOM)
	(SYNONYM LAMP LANTERN LIGHT %<ITA LANTERNA LAMPADA LUCE>)
	(ADJECTIVE BRASS %<ITA OTTONE>)
	(DESC %<TRAD "lanterna d'ottone" "brass lantern">)
	(FLAGS TAKEBIT LIGHTBIT %<ITA FEMBIT>)
	(ACTION LANTERN)
	(FDESC %<TRAD "Sulla teca dei trofei c'è una lanterna d'ottone a batterie." "A battery-powered brass lantern is on the trophy case.">)
	(LDESC %<TRAD "Qui c'è una lanterna d'ottone (a batterie)." "There is a brass lantern (battery-powered) here.">)
	(SIZE 15)>

<OBJECT EMERALD
	(IN BUOY)
	(SYNONYM EMERALD TREASURE %<ITA SMERALDO TESORO>)
	(ADJECTIVE LARGE %<ITA GRANDE>)
	(DESC %<TRAD "grosso smeraldo" "large emerald">)
	(FLAGS TAKEBIT)
	(VALUE 5)
	(TVALUE 10)>

<OBJECT ADVERTISEMENT
	(IN MAILBOX)
	(SYNONYM ADVERTISEMENT LEAFLET BOOKLET MAIL %<ITA VOLANTINO OPUSCOLO PUBBLICITA POSTA>)
	(ADJECTIVE SMALL %<ITA PICCOLO>)
	(DESC %<TRAD "volantino" "leaflet">)
	(FLAGS READBIT TAKEBIT BURNBIT)
	(LDESC %<TRAD "Per terra c'è un piccolo volantino." "A small leaflet is on the ground.">)
	(TEXT
%<TRAD "\"BENVENUTO IN ZORK!|
|
ZORK è un gioco di avventura, pericolo e astuzia meschina. Esplorerai
alcuni dei territori più straordinari mai visti da occhio mortale.
Nessun computer dovrebbe esserne privo!\"" "\"WELCOME TO ZORK!|
|
ZORK is a game of adventure, danger, and low cunning. In it you
will explore some of the most amazing territory ever seen by mortals.
No computer should be without one!\"">)
	(SIZE 2)>

<OBJECT LEAK
	(IN MAINTENANCE-ROOM)
	(SYNONYM LEAK DRIP PIPE %<ITA PERDITA FALLA TUBO GOCCIOLIO>)
	(DESC %<TRAD "perdita" "leak">)
	(FLAGS NDESCBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION LEAK-FUNCTION)>

<OBJECT MACHINE
	(IN MACHINE-ROOM)
	(SYNONYM MACHINE PDP10 DRYER LID %<ITA MACCHINA COPERCHIO ASCIUGATRICE>)
	(DESC %<TRAD "macchina" "machine">)
	(FLAGS CONTBIT NDESCBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION MACHINE-F)
	(CAPACITY 50)>

<OBJECT INFLATED-BOAT
	(SYNONYM BOAT RAFT %<ITA BARCA GOMMONE CANOTTO ZATTERA>)
	(ADJECTIVE INFLATED MAGIC PLASTIC SEAWORTHY %<ITA GONFIATA GONFIATO MAGICA MAGICO PLASTICA>)
	(DESC %<TRAD "canotto magico" "magic boat">)
	(FLAGS TAKEBIT BURNBIT VEHBIT OPENBIT SEARCHBIT)
	(ACTION RBOAT-FUNCTION)
	(CAPACITY 100)
	(SIZE 20)
	(VTYPE NONLANDBIT)>

<OBJECT MAILBOX
	(IN WEST-OF-HOUSE)
	(SYNONYM MAILBOX BOX %<ITA CASSETTA BUCA>)
	(ADJECTIVE SMALL %<ITA PICCOLA LETTERE POSTA>)
	(DESC %<TRAD "piccola cassetta delle lettere" "small mailbox">)
	(FLAGS CONTBIT TRYTAKEBIT %<ITA FEMBIT>)
	(CAPACITY 10)
	(ACTION MAILBOX-F)>

<OBJECT MATCH
	(IN DAM-LOBBY)
	(SYNONYM MATCH MATCHES MATCHBOOK %<ITA FIAMMIFERI FIAMMIFERO BUSTINA>)
	(ADJECTIVE MATCH %<ITA FIAMMIFERI>)
	(DESC %<TRAD "bustina di fiammiferi" "matchbook">)
	(FLAGS READBIT TAKEBIT %<ITA FEMBIT>)
	(ACTION MATCH-FUNCTION)
	(LDESC
%<TRAD "Qui c'è una bustina di fiammiferi con scritto sulla copertina \"Visitate la splendida DC#3\"." "There is a matchbook whose cover says \"Visit Beautiful FCD#3\" here.">)
	(SIZE 2)
	(TEXT
%<TRAD "|
(Chiudere la copertina prima di accendere)|
|
Anche TU puoi fare un MUCCHIO DI SOLDI nell'appassionante campo del RIMESCOLAMENTO DI SCARTOFFIE!|
|
Il signor Anderson di Muddle, Mass., racconta: \"Prima di questo corso ero
un umile smanettone di bit. Ora, con quello che ho imparato alla GUE Tech,
mi sento davvero importante e so offuscare e confondere come i migliori.\"|
|
Il dottor Blank ci ha detto: \"Appena dieci giorni fa, l'unica prospettiva
che avevo era un lavoro senza futuro come medico. Ora ho un futuro promettente
e guadagno zorkmid a palate.\"|
|
La GUE Tech non può promettere a tutti questi risultati fantastici. Ma
quando avrai la tua laurea della GUE Tech, il tuo futuro sarà più luminoso." "|
(Close cover before striking)|
|
YOU too can make BIG MONEY in the exciting field of PAPER SHUFFLING!|
|
Mr. Anderson of Muddle, Mass. says: \"Before I took this course I
was a lowly bit twiddler. Now with what I learned at GUE Tech
I feel really important and can obfuscate and confuse with the best.\"|
|
Dr. Blank had this to say: \"Ten short days ago all I could look
forward to was a dead-end job as a doctor. Now I have a promising
future and make really big Zorkmids.\"|
|
GUE Tech can't promise these fantastic results to everyone. But when
you earn your degree from GUE Tech, your future will be brighter."> )>

<OBJECT MIRROR-2
	(IN MIRROR-ROOM-2)
	(SYNONYM REFLECTION MIRROR ENORMOUS %<ITA SPECCHIO RIFLESSO>)
	(DESC %<TRAD "specchio" "mirror">)
	%<ITA (ADJECTIVE ENORME)>
	(FLAGS TRYTAKEBIT NDESCBIT)
	(ACTION MIRROR-MIRROR)>

<OBJECT MIRROR-1
	(IN MIRROR-ROOM-1)
	(SYNONYM REFLECTION MIRROR ENORMOUS %<ITA SPECCHIO RIFLESSO>)
	(DESC %<TRAD "specchio" "mirror">)
	%<ITA (ADJECTIVE ENORME)>
	(FLAGS TRYTAKEBIT NDESCBIT)
	(ACTION MIRROR-MIRROR)>

<OBJECT PAINTING
	(IN GALLERY)
	(SYNONYM PAINTING ART CANVAS TREASURE %<ITA QUADRO DIPINTO TELA TESORO>)
	(ADJECTIVE BEAUTIFUL %<ITA BELLO BELLISSIMO>)
	(DESC %<TRAD "quadro" "painting">)
	(FLAGS TAKEBIT BURNBIT)
	(ACTION PAINTING-FCN)
	(FDESC
%<TRAD "Per fortuna ti resta ancora un'occasione per fare il vandalo: sulla parete
di fondo c'è un quadro di bellezza ineguagliabile." "Fortunately, there is still one chance for you to be a vandal, for on
the far wall is a painting of unparalleled beauty.">)
	(LDESC %<TRAD "Qui c'è un quadro di un genio incompreso." "A painting by a neglected genius is here.">)
	(SIZE 15)
	(VALUE 4)
	(TVALUE 6)>

<OBJECT CANDLES
	(IN SOUTH-TEMPLE)
	(SYNONYM CANDLES PAIR %<ITA CANDELE PAIO COPPIA>)
	(ADJECTIVE BURNING %<ITA ACCESE>)
	(DESC %<TRAD "candele" "pair of candles">)
	(FLAGS TAKEBIT FLAMEBIT ONBIT LIGHTBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION CANDLES-FCN)
	(FDESC %<TRAD "Alle due estremità dell'altare ardono delle candele." "On the two ends of the altar are burning candles.">)
	(SIZE 10)>

<OBJECT GUNK
	(SYNONYM GUNK PIECE SLAG %<ITA SCORIA PEZZO PEZZETTO>)
	(ADJECTIVE SMALL VITREOUS %<ITA PICCOLO VETROSA VETROSO>)
	(DESC %<TRAD "pezzetto di scoria vetrosa" "small piece of vitreous slag">)
	(FLAGS TAKEBIT TRYTAKEBIT)
	(ACTION GUNK-FUNCTION)
	(SIZE 10)>

<OBJECT BODIES
	(IN LOCAL-GLOBALS)
	(SYNONYM BODIES BODY REMAINS PILE %<ITA CORPI CORPO RESTI CADAVERI MUCCHIO>)
	(ADJECTIVE MANGLED %<ITA STRAZIATI>)
	(DESC %<TRAD "mucchio di cadaveri" "pile of bodies">)
	(FLAGS NDESCBIT TRYTAKEBIT)
	(ACTION BODY-FUNCTION)>

<OBJECT LEAVES
	(IN GRATING-CLEARING)
	(SYNONYM LEAVES LEAF PILE %<ITA FOGLIE FOGLIA MUCCHIO>)
	(DESC %<TRAD "mucchio di foglie" "pile of leaves">)
	(FLAGS TAKEBIT BURNBIT TRYTAKEBIT)
	(ACTION LEAF-PILE)
	(LDESC %<TRAD "Per terra c'è un mucchio di foglie." "On the ground is a pile of leaves.">)
	(SIZE 25)>

<OBJECT PUNCTURED-BOAT
	(SYNONYM BOAT PILE PLASTIC %<ITA BARCA GOMMONE CANOTTO MUCCHIO PLASTICA>)
	(ADJECTIVE PLASTIC PUNCTURE LARGE %<ITA PLASTICA FORATA FORATO BUCATA BUCATO GRANDE>)
	(DESC %<TRAD "canotto bucato" "punctured boat">)
	(FLAGS TAKEBIT BURNBIT)
	(ACTION DBOAT-FUNCTION)
	(SIZE 20)>

<OBJECT INFLATABLE-BOAT
	(IN DAM-BASE)
	(SYNONYM BOAT PILE PLASTIC VALVE %<ITA BARCA GOMMONE CANOTTO MUCCHIO PLASTICA VALVOLA>)
	(ADJECTIVE PLASTIC INFLATABLE %<ITA PLASTICA GONFIABILE>)
	(DESC %<TRAD "mucchio di plastica" "pile of plastic">)
	(FLAGS TAKEBIT BURNBIT)
	(ACTION IBOAT-FUNCTION)
	(LDESC
%<TRAD "Qui c'è un fagotto di plastica ripiegata, con una piccola valvola attaccata." "There is a folded pile of plastic here which has a small valve
attached.">)
	(SIZE 20)>

<OBJECT BAR
	(IN LOUD-ROOM)
	(SYNONYM BAR PLATINUM TREASURE %<ITA LINGOTTO BARRA PLATINO TESORO>)
	(ADJECTIVE PLATINUM LARGE %<ITA PLATINO GRANDE>)
	(DESC %<TRAD "lingotto di platino" "platinum bar">)
	(FLAGS TAKEBIT SACREDBIT)
	(LDESC %<TRAD "Per terra c'è un grosso lingotto di platino." "On the ground is a large platinum bar.">)
	(SIZE 20)
	(VALUE 10)
	(TVALUE 5)>

<OBJECT POT-OF-GOLD
	(IN END-OF-RAINBOW)
	(SYNONYM POT GOLD TREASURE %<ITA PENTOLA ORO TESORO>)
	(ADJECTIVE GOLD %<ITA ORO>)
	(DESC %<TRAD "pentola d'oro" "pot of gold">)
	(FLAGS TAKEBIT INVISIBLE %<ITA FEMBIT>)
	(FDESC %<TRAD "Alla fine dell'arcobaleno c'è una pentola d'oro." "At the end of the rainbow is a pot of gold.">)
	(SIZE 15)
	(VALUE 10)
	(TVALUE 10)>

<OBJECT PRAYER
	(IN NORTH-TEMPLE)
	(SYNONYM PRAYER INSCRIPTION %<ITA PREGHIERA ISCRIZIONE>)
	(ADJECTIVE ANCIENT OLD %<ITA ANTICA VECCHIA>)
	(DESC %<TRAD "preghiera" "prayer">)
	(FLAGS READBIT SACREDBIT NDESCBIT %<ITA FEMBIT>)
	(TEXT
%<TRAD "La preghiera è incisa in un'antica scrittura, oggi usata di rado. Sembra
un'invettiva contro gli insetti, la distrazione e il raccogliere e posare
piccoli oggetti. L'ultimo versetto condanna gli intrusi alla terra dei
morti. Tutto fa pensare che le credenze degli antichi Zorkiani fossero oscure." "The prayer is inscribed in an ancient script, rarely used today. It seems
to be a philippic against small insects, absent-mindedness, and the picking
up and dropping of small objects. The final verse consigns trespassers to
the land of the dead. All evidence indicates that the beliefs of the ancient
Zorkers were obscure."> )>

<OBJECT RAILING
	(IN DOME-ROOM)
	(SYNONYM RAILING RAIL %<ITA RINGHIERA PARAPETTO>)
	(ADJECTIVE WOODEN %<ITA LEGNO>)
	(DESC %<TRAD "ringhiera di legno" "wooden railing">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT RAINBOW
	(IN LOCAL-GLOBALS)
	(SYNONYM RAINBOW %<ITA ARCOBALENO>)
	(DESC %<TRAD "arcobaleno" "rainbow">)
	(FLAGS NDESCBIT CLIMBBIT)
	(ACTION RAINBOW-FCN)>

;"Scenario del canyon: l'originale lo descrive ma non ne conosce i nomi.
  Solo in v5, perché la v3 resta identica all'originale."
<VERSION?
 (ZIP)
 (T
  <OBJECT CANYON
	(IN LOCAL-GLOBALS)
	(SYNONYM CANYON GORGE GOLA)
	(ADJECTIVE GREAT GRANDE)
	(DESC "canyon")
	(FLAGS NDESCBIT CLIMBBIT)
	(ACTION CANYON-F)>
  <OBJECT FALLS
	(IN LOCAL-GLOBALS)
	(SYNONYM FALLS WATERFALL CASCATE CASCATA)
	(ADJECTIVE ARAGAIN)
	(DESC "cascate")
	(FLAGS NDESCBIT FEMBIT PLURALBIT)
	(ACTION FALLS-F)>
  <OBJECT RIVER-CAVERN
	(IN LOCAL-GLOBALS)
	(SYNONYM CAVERN CAVE CAVERNA GROTTA)
	(ADJECTIVE GREAT DARK GRANDE BUIA)
	(DESC "caverna")
	(FLAGS NDESCBIT FEMBIT)
	(ACTION RIVER-CAVERN-F)>)>

<OBJECT RIVER
	(IN LOCAL-GLOBALS)
	(DESC %<TRAD "fiume" "river">)
	(SYNONYM RIVER %<ITA FIUME>)
	(ADJECTIVE FRIGID %<ITA GELIDO FRIGIDO>)
	(ACTION RIVER-FUNCTION)
	(FLAGS NDESCBIT)>

<OBJECT BUOY
	(IN RIVER-4)
	(SYNONYM BUOY %<ITA BOA>)
	(ADJECTIVE RED %<ITA ROSSA>)
	(DESC %<TRAD "boa rossa" "red buoy">)
	(FLAGS TAKEBIT CONTBIT %<ITA FEMBIT>)
	(FDESC %<TRAD "Qui c'è una boa rossa (probabilmente un avvertimento)." "There is a red buoy here (probably a warning).">)
	(CAPACITY 20)
	(SIZE 10)
	(ACTION TREASURE-INSIDE)>

<ROUTINE TREASURE-INSIDE ()
	 <COND (<VERB? OPEN>
		<SCORE-OBJ ,EMERALD>
		<RFALSE>)>>
<OBJECT ROPE
	(IN ATTIC)
	(SYNONYM ROPE HEMP COIL %<ITA CORDA FUNE ROTOLO>)
	(ADJECTIVE LARGE %<ITA GRANDE CANAPA>)
	(DESC %<TRAD "corda" "rope">)
	(FLAGS TAKEBIT SACREDBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION ROPE-FUNCTION)
	(FDESC %<TRAD "In un angolo giace un grosso rotolo di corda." "A large coil of rope is lying in the corner.">)
	(SIZE 10)>

<OBJECT RUSTY-KNIFE
	(IN MAZE-5)
	(SYNONYM KNIVES KNIFE %<ITA COLTELLO COLTELLI>)
	(ADJECTIVE RUSTY %<ITA ARRUGGINITO>)
	(DESC %<TRAD "coltello arrugginito" "rusty knife">)
	(FLAGS TAKEBIT TRYTAKEBIT WEAPONBIT TOOLBIT)
	(ACTION RUSTY-KNIFE-FCN)
	(FDESC %<TRAD "Accanto allo scheletro c'è un coltello arrugginito." "Beside the skeleton is a rusty knife.">)
	(SIZE 20)>

<OBJECT SAND
	(IN SANDY-CAVE)
	(SYNONYM SAND %<ITA SABBIA>)
	(DESC %<TRAD "sabbia" "sand">)
	(FLAGS NDESCBIT %<ITA FEMBIT MASSABIT>)
	(ACTION SAND-FUNCTION)>

<OBJECT BRACELET
	(IN GAS-ROOM)
	(SYNONYM BRACELET JEWEL SAPPHIRE TREASURE %<ITA BRACCIALE BRACCIALETTO GIOIELLO ZAFFIRO ZAFFIRI TESORO>)
	(ADJECTIVE SAPPHIRE %<ITA ZAFFIRI>)
	(DESC %<TRAD "braccialetto di zaffiri" "sapphire-encrusted bracelet">)
	(FLAGS TAKEBIT)
	(SIZE 10)
	(VALUE 5)
	(TVALUE 5)>

<OBJECT SCREWDRIVER
	(IN MAINTENANCE-ROOM)
	(SYNONYM SCREWDRIVER TOOL TOOLS DRIVER %<ITA CACCIAVITE ATTREZZO ATTREZZI>)
	(ADJECTIVE SCREW)
	(DESC %<TRAD "cacciavite" "screwdriver">)
	(FLAGS TAKEBIT TOOLBIT)>

<OBJECT KEYS
	(IN MAZE-5)
	(SYNONYM KEY %<ITA CHIAVE>)
	(ADJECTIVE SKELETON %<ITA SCHELETRO>)
	(DESC %<TRAD "chiave scheletro" "skeleton key">)
	%<ITA (ORIGINALE "Skeleton Key")>
	(FLAGS TAKEBIT TOOLBIT %<ITA FEMBIT>)
	(SIZE 10)>

<OBJECT SHOVEL
	(IN SANDY-BEACH)
	(SYNONYM SHOVEL TOOL TOOLS %<ITA PALA ATTREZZO ATTREZZI>)
	(DESC %<TRAD "pala" "shovel">)
	(FLAGS TAKEBIT TOOLBIT %<ITA FEMBIT>)
	(SIZE 15)>

<OBJECT COAL
	(IN DEAD-END-5)
	(SYNONYM COAL PILE HEAP %<ITA CARBONE MUCCHIO MUCCHIETTO>)
	(ADJECTIVE SMALL %<ITA PICCOLO>)
	(DESC %<TRAD "mucchietto di carbone" "small pile of coal">)
	(FLAGS TAKEBIT BURNBIT)
	(SIZE 20)>

<OBJECT LADDER
	(IN LOCAL-GLOBALS)
	(SYNONYM LADDER %<ITA SCALA>)
	(ADJECTIVE WOODEN RICKETY NARROW %<ITA LEGNO TRABALLANTE STRETTA>)
	(DESC %<TRAD "scala di legno" "wooden ladder">)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT>)>

<OBJECT SCARAB
	(IN SANDY-CAVE)
	(SYNONYM SCARAB BUG BEETLE TREASURE %<ITA SCARABEO INSETTO TESORO>)
	(ADJECTIVE BEAUTIFUL CARVED JEWELED %<ITA BELLO BELLISSIMO SCOLPITO INGIOIELLATO>)
	(DESC %<TRAD "splendido scarabeo ingioiellato" "beautiful jeweled scarab">)
	(FLAGS TAKEBIT INVISIBLE)
	(SIZE 8)
	(VALUE 5)
	(TVALUE 5)>

<OBJECT LARGE-BAG
	(IN THIEF)
	(SYNONYM BAG %<ITA SACCO BORSA>)
	(ADJECTIVE LARGE THIEFS %<ITA GRANDE LADRO>)
	(DESC %<TRAD "grosso sacco" "large bag">)
	(ACTION LARGE-BAG-F)
	(FLAGS TRYTAKEBIT NDESCBIT)>  

<OBJECT STILETTO
	(IN THIEF)
	(SYNONYM STILETTO %<ITA STILETTO PUGNALE>)
	(ADJECTIVE VICIOUS %<ITA CRUDELE MALVAGIO>)
	(DESC %<TRAD "stiletto" "stiletto">)
	(ACTION STILETTO-FUNCTION)
	(FLAGS WEAPONBIT TRYTAKEBIT TAKEBIT NDESCBIT)
	(SIZE 10)>

<OBJECT MACHINE-SWITCH
	(IN MACHINE-ROOM)
	(SYNONYM SWITCH %<ITA INTERRUTTORE>)
	(DESC %<TRAD "interruttore" "switch">)
	(FLAGS NDESCBIT TURNBIT)
	(ACTION MSWITCH-FUNCTION)>

<OBJECT WOODEN-DOOR
	(IN LIVING-ROOM)
	(SYNONYM DOOR LETTERING WRITING %<ITA PORTA SCRITTA ISCRIZIONE>)
	(ADJECTIVE WOODEN GOTHIC STRANGE WEST %<ITA LEGNO GOTICA STRANA OVEST>)
	(DESC %<TRAD "porta di legno" "wooden door">)
	(FLAGS READBIT DOORBIT NDESCBIT TRANSBIT %<ITA FEMBIT>)
	(ACTION FRONT-DOOR-FCN)
	(TEXT
%<TRAD "Le incisioni dicono: \"Questo spazio è stato lasciato intenzionalmente vuoto.\"" "The engravings translate to \"This space intentionally left blank.\"">)>

<OBJECT SWORD
	(IN LIVING-ROOM)
	(SYNONYM SWORD ORCRIST GLAMDRING BLADE %<ITA SPADA LAMA>)
	(ADJECTIVE ELVISH OLD ANTIQUE %<ITA ELFICA VECCHIA ANTICA>)
	(DESC %<TRAD "spada" "sword">)
	(FLAGS TAKEBIT WEAPONBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION SWORD-FCN)
	(FDESC
%<TRAD "Sopra la teca dei trofei è appesa una spada elfica di grande antichità." "Above the trophy case hangs an elvish sword of great antiquity.">)
	(SIZE 30)
	(TVALUE 0)>

<OBJECT MAP
	(IN TROPHY-CASE)
	(SYNONYM PARCHMENT MAP %<ITA PERGAMENA MAPPA CARTA>)
	(ADJECTIVE ANTIQUE OLD ANCIENT %<ITA ANTICA VECCHIA>)
	(DESC %<TRAD "mappa antica" "ancient map">)
	(FLAGS INVISIBLE READBIT TAKEBIT %<ITA FEMBIT>)
	(FDESC
%<TRAD "Nella teca dei trofei c'è un'antica pergamena che sembra una mappa." "In the trophy case is an ancient parchment which appears to be a map.">)
	(SIZE 2)
	(TEXT
%<TRAD "La mappa mostra una foresta con tre radure. Nella radura più grande c'è una
casa. Dalla radura grande partono tre sentieri. Su uno di questi, diretto a
sud-ovest, c'è scritto \"Al Tumulo di pietra\"." "The map shows a forest with three clearings. The largest clearing contains
a house. Three paths leave the large clearing. One of these paths, leading
southwest, is marked \"To Stone Barrow\".">)>

<OBJECT BOAT-LABEL
	(IN INFLATED-BOAT)
	(SYNONYM LABEL FINEPRINT PRINT %<ITA ETICHETTA SCRITTE CLAUSOLE>)
	(ADJECTIVE TAN FINE %<ITA MARRONCINA BEIGE PICCOLE>)
	(DESC %<TRAD "etichetta marroncina" "tan label">)
	(FLAGS READBIT TAKEBIT BURNBIT %<ITA FEMBIT>)
	(SIZE 2)
	(TEXT
%<TRAD " !!!!COMPAGNIA FROBOZZ BARCHE MAGICHE!!!!|
|
Ciao, marinaio!|
|
Istruzioni per l'uso:|
|
   Per entrare in uno specchio d'acqua, di' \"Vara\".|
   Per raggiungere la riva, di' \"Approda\" o la direzione in cui vuoi
manovrare la barca.|
|
Garanzia:|
|
  Questa barca è garantita contro tutti i difetti per un periodo di 76
millisecondi dalla data di acquisto o fino al primo utilizzo, a seconda di
quale evento si verifichi prima.|
|
Attenzione:|
   Questa barca è fatta di plastica sottile.|
   Buona fortuna!" "  !!!!FROBOZZ MAGIC BOAT COMPANY!!!!|
|
Hello, Sailor!|
|
Instructions for use:|
|
   To get into a body of water, say \"Launch\".|
   To get to shore, say \"Land\" or the direction in which you want
to maneuver the boat.|
|
Warranty:|
|
  This boat is guaranteed against all defects for a period of 76
milliseconds from date of purchase or until first used, whichever comes first.|
|
Warning:|
   This boat is made of thin plastic.|
   Good Luck!"> )>

<OBJECT THIEF
	(IN ROUND-ROOM)
	(SYNONYM THIEF ROBBER MAN PERSON %<ITA LADRO BRIGANTE UOMO PERSONA>)
	(ADJECTIVE SHADY SUSPICIOUS SEEDY %<ITA LOSCO SOSPETTO>)
	(DESC %<TRAD "ladro" "thief">)
	(FLAGS ACTORBIT INVISIBLE CONTBIT OPENBIT TRYTAKEBIT)
	(ACTION ROBBER-FUNCTION)
	(LDESC
%<TRAD "Appoggiato a una parete c'è un individuo dall'aria sospetta, con in mano un
grosso sacco. È armato di uno stiletto micidiale." "There is a suspicious-looking individual, holding a large bag, leaning
against one wall. He is armed with a deadly stiletto.">)
	(STRENGTH 5)>

<OBJECT PEDESTAL
	(IN TORCH-ROOM)
	(SYNONYM PEDESTAL %<ITA PIEDISTALLO>)
	(ADJECTIVE WHITE MARBLE %<ITA BIANCO MARMO>)
	(DESC %<TRAD "piedistallo" "pedestal">)
	(FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
	(ACTION DUMB-CONTAINER)
	(CAPACITY 30)>

<OBJECT TORCH
	(IN PEDESTAL)
	(SYNONYM TORCH IVORY TREASURE %<ITA TORCIA FIACCOLA AVORIO TESORO>)
	(ADJECTIVE FLAMING IVORY %<ITA ACCESA FIAMMEGGIANTE AVORIO>)
	(DESC %<TRAD "torcia" "torch">)
	(FLAGS TAKEBIT FLAMEBIT ONBIT LIGHTBIT %<ITA FEMBIT>)
	(ACTION TORCH-OBJECT)
	(FDESC %<TRAD "Sul piedistallo c'è una torcia d'avorio accesa." "Sitting on the pedestal is a flaming torch, made of ivory.">)
	(SIZE 20)
	(VALUE 14)
	(TVALUE 6)>

<OBJECT GUIDE
	(IN DAM-LOBBY)
	(SYNONYM GUIDE BOOK BOOKS GUIDEBOOKS %<ITA GUIDA LIBRO LIBRETTO LIBRI>)
	(ADJECTIVE TOUR GUIDE %<ITA TURISTICA>)
	(DESC %<TRAD "guida turistica" "tour guidebook">)
	(FLAGS READBIT TAKEBIT BURNBIT %<ITA FEMBIT>)
	(FDESC
%<TRAD "Sul banco della reception ci sono alcune guide intitolate \"Diga di
Contenimento n. 3\"." "Some guidebooks entitled \"Flood Control Dam #3\" are on the reception
desk.">)
	(TEXT
%<TRAD "\"	Diga di Contenimento n. 3|
|
La DC#3 fu costruita nell'anno 783 del Grande Impero Sotterraneo per
imbrigliare il possente Fiume Frigido. L'opera fu finanziata con un
contributo di 37 milioni di zorkmid dal vostro onnipotente tiranno locale,
Lord Stoltonio Testapiatta l'Eccessivo. Questa imponente struttura è composta da
370.000 piedi cubi di calcestruzzo, è alta 256 piedi al centro e larga 193
piedi in cima. Il lago creato dietro la diga ha un volume di 1,7 miliardi di
piedi cubi, una superficie di 12 milioni di piedi quadrati e una linea di
costa di 36 mila piedi.|
|
La costruzione della DC#3 richiese 112 giorni dalla posa della prima pietra
all'inaugurazione. Servì una forza lavoro di 384 schiavi, 34 aguzzini, 12
ingegneri, 2 tortorelle e una pernice su un pero. I lavori furono diretti da
una squadra di comando composta da 2345 burocrati, 2347 segretarie (almeno
due delle quali sapevano scrivere a macchina), 12.256 passacarte, 52.469
timbratori, 245.193 addetti alle lungaggini burocratiche e quasi un milione
di alberi morti.|
|
Ora vi mostreremo alcune delle caratteristiche più interessanti della DC#3,
nel corso di una visita guidata degli impianti:|
|
        1) La visita comincia qui, nell'Atrio della diga. Noterete alla
vostra destra che...." "\"	Flood Control Dam #3|
|
FCD#3 was constructed in year 783 of the Great Underground Empire to
harness the mighty Frigid River. This work was supported by a grant of
37 million zorkmids from your omnipotent local tyrant Lord Dimwit
Flathead the Excessive. This impressive structure is composed of
370,000 cubic feet of concrete, is 256 feet tall at the center, and 193
feet wide at the top. The lake created behind the dam has a volume
of 1.7 billion cubic feet, an area of 12 million square feet, and a
shore line of 36 thousand feet.|
|
The construction of FCD#3 took 112 days from ground breaking to
the dedication. It required a work force of 384 slaves, 34 slave
drivers, 12 engineers, 2 turtle doves, and a partridge in a pear
tree. The work was managed by a command team composed of 2345
bureaucrats, 2347 secretaries (at least two of whom could type),
12,256 paper shufflers, 52,469 rubber stampers, 245,193 red tape
processors, and nearly one million dead trees.|
|
We will now point out some of the more interesting features
of FCD#3 as we conduct you on a guided tour of the facilities:|
|
        1) You start your tour here in the Dam Lobby. You will notice
on your right that...."> )>

<OBJECT TROLL
	(IN TROLL-ROOM)
	(SYNONYM TROLL %<ITA TROLL>)
	(ADJECTIVE NASTY %<ITA CATTIVO>)
	(DESC %<TRAD "troll" "troll">)
	(FLAGS ACTORBIT OPENBIT TRYTAKEBIT)
	(ACTION TROLL-FCN)
	(LDESC
%<TRAD "Un troll dall'aria feroce, brandendo un'ascia insanguinata, blocca tutte
le uscite della stanza." "A nasty-looking troll, brandishing a bloody axe, blocks all passages
out of the room.">)
	(STRENGTH 2)>

<OBJECT TRUNK
	(IN RESERVOIR)
	(SYNONYM TRUNK CHEST JEWELS TREASURE %<ITA BAULE FORZIERE GIOIELLI TESORO>)
	(ADJECTIVE OLD %<ITA VECCHIO>)
	(DESC %<TRAD "baule di gioielli" "trunk of jewels">)
	(FLAGS TAKEBIT INVISIBLE)
	(FDESC
%<TRAD "Mezzo sepolto nel fango c'è un vecchio baule, pieno di gioielli." "Lying half buried in the mud is an old trunk, bulging with jewels.">)
	(LDESC %<TRAD "Qui c'è un vecchio baule, pieno di gioielli assortiti." "There is an old trunk here, bulging with assorted jewels.">)
	(ACTION TRUNK-F)
	(SIZE 35)
	(VALUE 15)
	(TVALUE 5)>

<OBJECT TUBE
	(IN MAINTENANCE-ROOM)
	(SYNONYM TUBE TOOTH PASTE %<ITA TUBETTO DENTIFRICIO PASTA>)
	(DESC %<TRAD "tubetto" "tube">)
	(FLAGS TAKEBIT CONTBIT READBIT)
	(ACTION TUBE-FUNCTION)
	(LDESC
	 %<TRAD "Qui c'è un oggetto che sembra un tubetto di dentifricio." "There is an object which looks like a tube of toothpaste here.">)
	(CAPACITY 7)
	(SIZE 5)
	(TEXT
%<TRAD "---> Frobozz Magic Gunk Company <---|
	  Poltiglia multiuso" "---> Frobozz Magic Gunk Company <---|
	  All-Purpose Gunk">)>

<OBJECT PUTTY
	(IN TUBE)
	(SYNONYM MATERIAL GUNK %<ITA MATERIALE SOSTANZA POLTIGLIA>)
	(ADJECTIVE VISCOUS %<ITA VISCOSO VISCOSA>)
	(DESC %<TRAD "materiale viscoso" "viscous material">)
	(FLAGS TAKEBIT TOOLBIT)
	(SIZE 6)
	(ACTION PUTTY-FCN)>

<OBJECT ENGRAVINGS
	(IN ENGRAVINGS-CAVE)
	(SYNONYM WALL ENGRAVINGS INSCRIPTION %<ITA PARETE MURO INCISIONI ISCRIZIONE>)
	(ADJECTIVE OLD ANCIENT %<ITA VECCHIE ANTICHE>)
	(DESC %<TRAD "parete incisa" "wall with engravings">)
	(FLAGS READBIT SACREDBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui sulle pareti ci sono antiche incisioni." "There are old engravings on the walls here.">)
	(TEXT
%<TRAD "Le incisioni furono scolpite nella roccia viva della parete della grotta da
una mano sconosciuta. Raffigurano, in forma simbolica, le credenze degli
antichi Zorkiani. Abilmente intrecciati ai bassorilievi ci sono passi che
illustrano i principali dogmi religiosi dell'epoca. Purtroppo un'epoca
successiva sembra averli considerati blasfemi, e li ha cancellati con
altrettanta abilità." "The engravings were incised in the living rock of the cave wall by
an unknown hand. They depict, in symbolic form, the beliefs of the
ancient Zorkers. Skillfully interwoven with the bas reliefs are excerpts
illustrating the major religious tenets of that time. Unfortunately, a
later age seems to have considered them blasphemous and just as skillfully
excised them.">)>

<OBJECT OWNERS-MANUAL
	(IN STUDIO)
	(SYNONYM MANUAL PIECE PAPER %<ITA MANUALE FOGLIO CARTA>)
	(ADJECTIVE ZORK OWNERS SMALL %<ITA ZORK PROPRIETARIO PICCOLO>)
	(DESC %<TRAD "manuale d'uso di ZORK" "ZORK owner's manual">)
	(FLAGS READBIT TAKEBIT)
	(FDESC %<TRAD "Debolmente attaccato a una parete c'è un foglietto di carta." "Loosely attached to a wall is a small piece of paper.">)
	(TEXT
%<TRAD "Congratulazioni!|
|
Sei il fortunato proprietario di ZORK I: Il Grande Impero Sotterraneo,
un universo autonomo e autosufficiente. Se usato e mantenuto secondo le
normali procedure operative per piccoli universi, ZORK garantirà molti
mesi di funzionamento senza problemi." "Congratulations!|
|
You are the privileged owner of ZORK I: The Great Underground Empire,
a self-contained and self-maintaining universe. If used and maintained
in accordance with normal operating practices for small universes, ZORK
will provide many months of trouble-free operation.">)>

<OBJECT CLIMBABLE-CLIFF
	(IN LOCAL-GLOBALS)
	(SYNONYM WALL CLIFF WALLS LEDGE %<ITA PARETE PARETI SCOGLIERA SPORGENZA CORNICIONE>)
	(ADJECTIVE ROCKY SHEER %<ITA ROCCIOSA SCOSCESA>)
	(DESC %<TRAD "parete rocciosa" "cliff">)
	(ACTION CLIFF-OBJECT)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT>)>

<OBJECT WHITE-CLIFF
	(IN LOCAL-GLOBALS)
	(SYNONYM CLIFF CLIFFS %<ITA SCOGLIERA SCOGLIERE>)
	(ADJECTIVE WHITE %<ITA BIANCA BIANCHE>)
	(DESC %<TRAD "bianche scogliere" "white cliffs">)
	(FLAGS NDESCBIT CLIMBBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION WCLIF-OBJECT)>

<OBJECT WRENCH
	(IN MAINTENANCE-ROOM)
	(SYNONYM WRENCH TOOL TOOLS %<ITA CHIAVE ATTREZZO ATTREZZI>)
	(DESC %<TRAD "chiave inglese" "wrench">)
	%<ITA (FLAGS FEMBIT)>
	%<ITA (ADJECTIVE INGLESE)>
	(FLAGS TAKEBIT TOOLBIT)
	(SIZE 10)>

<OBJECT CONTROL-PANEL
	(IN DAM-ROOM)
	(SYNONYM PANEL %<ITA PANNELLO>)
	(ADJECTIVE CONTROL %<ITA CONTROLLO COMANDI>)
	(DESC %<TRAD "pannello di controllo" "control panel">)
	(FLAGS NDESCBIT)>

<OBJECT NEST
	(IN UP-A-TREE)
	(SYNONYM NEST %<ITA NIDO>)
	(ADJECTIVE BIRDS %<ITA UCCELLO>)
	(DESC %<TRAD "nido" "bird's nest">)
	(FLAGS TAKEBIT BURNBIT CONTBIT OPENBIT SEARCHBIT)
	(FDESC %<TRAD "Accanto a te, sul ramo, c'è un piccolo nido." "Beside you on the branch is a small bird's nest.">)
	(CAPACITY 20)>

<OBJECT EGG
	(IN NEST)
	(SYNONYM EGG TREASURE %<ITA UOVO TESORO>)
	(ADJECTIVE BIRDS ENCRUSTED JEWELED %<ITA UCCELLO INGIOIELLATO TEMPESTATO>)
	(DESC %<TRAD "uovo tempestato di gioielli" "jewel-encrusted egg">)
	(FLAGS TAKEBIT CONTBIT SEARCHBIT)
	(ACTION EGG-OBJECT)
	(VALUE 5)
	(TVALUE 5)
	(CAPACITY 6)
	(FDESC
%<TRAD "Nel nido c'è un grosso uovo tempestato di pietre preziose, a quanto pare
raccolto da un pettirosso senza figli. L'uovo è ricoperto di fini intarsi
d'oro e decorato con lapislazzuli e madreperla. A differenza della maggior
parte delle uova, questo ha una cerniera ed è chiuso da un fermaglio
dall'aria delicata. L'uovo sembra estremamente fragile." "In the bird's nest is a large egg encrusted with precious jewels,
apparently scavenged by a childless songbird. The egg is covered with
fine gold inlay, and ornamented in lapis lazuli and mother-of-pearl.
Unlike most eggs, this one is hinged and closed with a delicate looking
clasp. The egg appears extremely fragile.">)>

<OBJECT BROKEN-EGG
	(SYNONYM EGG TREASURE %<ITA UOVO TESORO>)
	(ADJECTIVE BROKEN BIRDS ENCRUSTED JEWEL %<ITA ROTTO UCCELLO INGIOIELLATO TEMPESTATO>)
	(DESC %<TRAD "uovo ingioiellato rotto" "broken jewel-encrusted egg">)
	(FLAGS TAKEBIT CONTBIT OPENBIT)
	(CAPACITY 6)
	(TVALUE 2)
	(LDESC %<TRAD "Qui c'è un uovo piuttosto malconcio." "There is a somewhat ruined egg here.">)>

<OBJECT BAUBLE
	(SYNONYM BAUBLE TREASURE %<ITA NINNOLO GINGILLO TESORO>)
	(ADJECTIVE BRASS BEAUTIFUL %<ITA OTTONE BELLO>)
	(DESC %<TRAD "bel ninnolo d'ottone" "beautiful brass bauble">)
	(FLAGS TAKEBIT)
	(VALUE 1)
	(TVALUE 1)>

<OBJECT CANARY
	(IN EGG)
	(SYNONYM CANARY TREASURE %<ITA CANARINO TESORO>)
	(ADJECTIVE CLOCKWORK GOLD GOLDEN %<ITA MECCANICO ORO DORATO CARILLON>)
	(DESC %<TRAD "canarino meccanico d'oro" "golden clockwork canary">)
	(FLAGS TAKEBIT SEARCHBIT)
	(ACTION CANARY-OBJECT)
	(VALUE 6)
	(TVALUE 4)
	(FDESC
%<TRAD "Nell'uovo è annidato un canarino meccanico d'oro. Ha gli occhi di rubino e
il becco d'argento. Attraverso una finestrella di cristallo sotto l'ala
sinistra si intravede un congegno complesso. Sembra che la carica sia esaurita." "There is a golden clockwork canary nestled in the egg. It has ruby
eyes and a silver beak. Through a crystal window below its left
wing you can see intricate machinery inside. It appears to have
wound down.">)>

<OBJECT BROKEN-CANARY
	(IN BROKEN-EGG)
	(SYNONYM CANARY TREASURE %<ITA CANARINO TESORO>)
	(ADJECTIVE BROKEN CLOCKWORK GOLD GOLDEN %<ITA ROTTO MECCANICO ORO DORATO CARILLON>)
	(DESC %<TRAD "canarino meccanico rotto" "broken clockwork canary">)
	(FLAGS TAKEBIT)
	(ACTION CANARY-OBJECT)
	(TVALUE 1)
	(FDESC
%<TRAD "Nell'uovo è annidato un canarino meccanico d'oro. Sembra che di recente abbia
avuto una brutta esperienza. Le incastonature degli occhi, simili a gioielli,
sono vuote, e il becco d'argento è accartocciato. Attraverso una finestrella
di cristallo incrinata sotto l'ala sinistra si vedono i resti di un congegno
complesso. Non è chiaro cosa succederebbe a caricarlo, dato che la molla
principale sembra saltata." "There is a golden clockwork canary nestled in the egg. It seems to
have recently had a bad experience. The mountings for its jewel-like
eyes are empty, and its silver beak is crumpled. Through a cracked
crystal window below its left wing you can see the remains of
intricate machinery. It is not clear what result winding it would
have, as the mainspring seems sprung.">)>

\

"SUBTITLE ROOMS"

"SUBTITLE CONDITIONAL EXIT FLAGS"

<GLOBAL CYCLOPS-FLAG <>>
<GLOBAL DEFLATE <>>
<GLOBAL DOME-FLAG <>>
<GLOBAL EMPTY-HANDED <>>
<GLOBAL LLD-FLAG <>>
<GLOBAL LOW-TIDE <>>
<GLOBAL MAGIC-FLAG <>>
<GLOBAL RAINBOW-FLAG <>>
<GLOBAL TROLL-FLAG <>>
<GLOBAL WON-FLAG <>>
<GLOBAL COFFIN-CURE <>>

"SUBTITLE FOREST AND OUTSIDE OF HOUSE"

<ROOM WEST-OF-HOUSE
      (IN ROOMS)
      (DESC %<TRAD "A ovest della casa" "West of House">)
      (NORTH TO NORTH-OF-HOUSE)
      (SOUTH TO SOUTH-OF-HOUSE)
      (NE TO NORTH-OF-HOUSE)
      (SE TO SOUTH-OF-HOUSE)
      (WEST TO FOREST-1)
      (EAST %<TRAD "La porta è sbarrata da assi e non riesci a toglierle." "The door is boarded and you can't remove the boards.">)
      (SW TO STONE-BARROW IF WON-FLAG)
      (IN TO STONE-BARROW IF WON-FLAG)
      (ACTION WEST-HOUSE)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL WHITE-HOUSE BOARD FOREST)>

<ROOM STONE-BARROW
      (IN ROOMS)
      (LDESC
%<TRAD "Ti trovi davanti a un massiccio tumulo di pietra. Sul lato est c'è un'enorme
porta di pietra, aperta. Non riesci a vedere nel buio della tomba." "You are standing in front of a massive barrow of stone. In the east face
is a huge stone door which is open. You cannot see into the dark of the tomb.">)
      (DESC %<TRAD "Tumulo di pietra" "Stone Barrow">)
      (NE TO WEST-OF-HOUSE)
      (ACTION STONE-BARROW-FCN)
      (FLAGS RLANDBIT ONBIT SACREDBIT)>

<ROOM NORTH-OF-HOUSE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei davanti al lato nord di una casa bianca. Qui non ci sono porte, e tutte le
finestre sono sbarrate da assi. A nord un sentiero stretto si snoda fra gli alberi." "You are facing the north side of a white house. There is no door here,
and all the windows are boarded up. To the north a narrow path winds through
the trees.">)
      (DESC %<TRAD "A nord della casa" "North of House">)
      (SW TO WEST-OF-HOUSE)
      (SE TO EAST-OF-HOUSE)
      (WEST TO WEST-OF-HOUSE)
      (EAST TO EAST-OF-HOUSE)
      (NORTH TO PATH)
      (SOUTH %<TRAD "Le finestre sono tutte sbarrate da assi." "The windows are all boarded.">)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL BOARDED-WINDOW BOARD WHITE-HOUSE FOREST)>

<ROOM SOUTH-OF-HOUSE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei davanti al lato sud di una casa bianca. Qui non ci sono porte, e tutte le
finestre sono sbarrate da assi." "You are facing the south side of a white house. There is no door here,
and all the windows are boarded.">)
      (DESC %<TRAD "A sud della casa" "South of House">)
      (WEST TO WEST-OF-HOUSE)
      (EAST TO EAST-OF-HOUSE)
      (NE TO EAST-OF-HOUSE)
      (NW TO WEST-OF-HOUSE)
      (SOUTH TO FOREST-3)
      (NORTH %<TRAD "Le finestre sono tutte sbarrate da assi." "The windows are all boarded.">)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL BOARDED-WINDOW BOARD WHITE-HOUSE FOREST)>

<ROOM EAST-OF-HOUSE
      (IN ROOMS)
      (DESC %<TRAD "Dietro la casa" "Behind House">)
      (NORTH TO NORTH-OF-HOUSE)
      (SOUTH TO SOUTH-OF-HOUSE)
      (SW TO SOUTH-OF-HOUSE)
      (NW TO NORTH-OF-HOUSE)
      (EAST TO CLEARING)
      (WEST TO KITCHEN IF KITCHEN-WINDOW IS OPEN)
      (IN TO KITCHEN IF KITCHEN-WINDOW IS OPEN)
      (ACTION EAST-HOUSE)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL WHITE-HOUSE KITCHEN-WINDOW FOREST)>

<ROOM FOREST-1
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una foresta, con alberi in tutte le direzioni. A est sembra di
vedere la luce del sole." "This is a forest, with trees in all directions. To the east,
there appears to be sunlight.">)
      (DESC %<TRAD "Foresta" "Forest">)
      (UP %<TRAD "Qui non c'è un albero adatto per arrampicarsi." "There is no tree here suitable for climbing.">)
      (NORTH TO GRATING-CLEARING)
      (EAST TO PATH)
      (SOUTH TO FOREST-3)
      (WEST %<TRAD "Per andare più a ovest ti servirebbe un machete." "You would need a machete to go further west.">)
      (ACTION FOREST-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE SONGBIRD WHITE-HOUSE FOREST)>

<ROOM FOREST-2
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una foresta poco illuminata, circondata da grandi alberi." "This is a dimly lit forest, with large trees all around.">)
      (DESC %<TRAD "Foresta" "Forest">)
      (UP %<TRAD "Qui non c'è un albero adatto per arrampicarsi." "There is no tree here suitable for climbing.">)
      (NORTH %<TRAD "A nord la foresta diventa impenetrabile." "The forest becomes impenetrable to the north.">)
      (EAST TO MOUNTAINS)
      (SOUTH TO CLEARING)
      (WEST TO PATH)
      (ACTION FOREST-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE SONGBIRD WHITE-HOUSE FOREST)>

<ROOM MOUNTAINS
      (IN ROOMS)
      (LDESC %<TRAD "La foresta si dirada, e lascia vedere montagne invalicabili." "The forest thins out, revealing impassable mountains.">)
      (DESC %<TRAD "Foresta" "Forest">)
      (UP %<TRAD "Le montagne sono invalicabili." "The mountains are impassable.">)
      (NORTH TO FOREST-2)
      (EAST %<TRAD "Le montagne sono invalicabili." "The mountains are impassable.">)
      (SOUTH TO FOREST-2)
      (WEST TO FOREST-2)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE WHITE-HOUSE)>

<ROOM FOREST-3
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una foresta poco illuminata, circondata da grandi alberi." "This is a dimly lit forest, with large trees all around.">)
      (DESC %<TRAD "Foresta" "Forest">)
      (UP %<TRAD "Qui non c'è un albero adatto per arrampicarsi." "There is no tree here suitable for climbing.">)
      (NORTH TO CLEARING)
      (EAST %<TRAD "La fitta boscaglia impedisce di andare verso est." "The rank undergrowth prevents eastward movement.">)
      (SOUTH %<TRAD "Gli alberi sradicati dalla tempesta ti sbarrano la strada." "Storm-tossed trees block your way.">)
      (WEST TO FOREST-1)
      (NW TO SOUTH-OF-HOUSE)
      (ACTION FOREST-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE SONGBIRD WHITE-HOUSE FOREST)>

<ROOM PATH
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un sentiero che si snoda in una foresta poco illuminata. Qui il
sentiero va da nord a sud. Sul bordo del sentiero c'è un albero
particolarmente grande, con alcuni rami bassi." "This is a path winding through a dimly lit forest. The path heads
north-south here. One particularly large tree with some low branches
stands at the edge of the path.">)
      (DESC %<TRAD "Sentiero nella foresta" "Forest Path">)
      (UP TO UP-A-TREE)
      (NORTH TO GRATING-CLEARING)
      (EAST TO FOREST-2)
      (SOUTH TO NORTH-OF-HOUSE)
      (WEST TO FOREST-1)
      (ACTION FOREST-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE SONGBIRD WHITE-HOUSE FOREST)>

<ROOM UP-A-TREE
      (IN ROOMS)
      (DESC %<TRAD "Su un albero" "Up a Tree">)
      (DOWN TO PATH)
      (UP %<TRAD "Più in alto non riesci ad arrampicarti." "You cannot climb any higher.">)
      (ACTION TREE-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE FOREST SONGBIRD WHITE-HOUSE)>

<ROOM GRATING-CLEARING
      (IN ROOMS)
      (DESC %<TRAD "Radura" "Clearing">)
      (NORTH %<TRAD "A nord la foresta diventa impenetrabile." "The forest becomes impenetrable to the north.">)
      (EAST TO FOREST-2)
      (WEST TO FOREST-1)
      (SOUTH TO PATH)
      (DOWN PER GRATING-EXIT)
      (ACTION CLEARING-FCN)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL WHITE-HOUSE GRATE)>

<ROUTINE GRATING-EXIT ()
	 <COND (,GRATE-REVEALED
		<COND (<FSET? ,GRATE ,OPENBIT>
		       ,GRATING-ROOM)
		      (T
		       <TELL %<TRAD "La grata è chiusa!" "The grating is closed!"> CR>
		       <THIS-IS-IT ,GRATE>
		       <RFALSE>)>)
	       (T <TELL %<TRAD "Di lì non si passa." "You can't go that way."> CR> <RFALSE>)>>

<ROOM CLEARING
      (IN ROOMS)
      (LDESC
%<TRAD "Sei in una piccola radura, lungo un sentiero ben tracciato che attraversa
la foresta da est a ovest." "You are in a small clearing in a well marked forest path that
extends to the east and west.">)
      (DESC %<TRAD "Radura" "Clearing">)
      (UP %<TRAD "Qui non c'è un albero adatto per arrampicarsi." "There is no tree here suitable for climbing.">)
      (EAST TO CANYON-VIEW)
      (NORTH TO FOREST-2)
      (SOUTH TO FOREST-3)
      (WEST TO EAST-OF-HOUSE)
      (ACTION FOREST-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL TREE SONGBIRD WHITE-HOUSE FOREST)>

\

"SUBTITLE HOUSE"

<ROOM KITCHEN
      (IN ROOMS)
      (DESC %<TRAD "Cucina" "Kitchen">)
      (EAST TO EAST-OF-HOUSE IF KITCHEN-WINDOW IS OPEN)
      (WEST TO LIVING-ROOM)
      (OUT TO EAST-OF-HOUSE IF KITCHEN-WINDOW IS OPEN)
      (UP TO ATTIC)
      (DOWN TO STUDIO IF FALSE-FLAG ELSE
	 %<TRAD "Solo Babbo Natale scende dai camini." "Only Santa Claus climbs down chimneys.">)
      (ACTION KITCHEN-FCN)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (VALUE 10)
      (GLOBAL KITCHEN-WINDOW CHIMNEY STAIRS)>

<ROOM ATTIC
      (IN ROOMS)
      (LDESC %<TRAD "Questa è la soffitta. L'unica uscita è una scala che scende." "This is the attic. The only exit is a stairway leading down.">)
      (DESC %<TRAD "Soffitta" "Attic">)
      (DOWN TO KITCHEN)
      (FLAGS RLANDBIT SACREDBIT)
      (GLOBAL STAIRS)>

<ROOM LIVING-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Soggiorno" "Living Room">)
      (EAST TO KITCHEN)
      (WEST TO STRANGE-PASSAGE IF MAGIC-FLAG ELSE %<TRAD "La porta è inchiodata." "The door is nailed shut.">)
      (DOWN PER TRAP-DOOR-EXIT)
      (ACTION LIVING-ROOM-FCN)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL STAIRS)
      (PSEUDO "NAILS" NAILS-PSEUDO "NAIL" NAILS-PSEUDO)>

\

"SUBTITLE CELLAR AND VICINITY"

<ROOM CELLAR
      (IN ROOMS)
      (DESC %<TRAD "Cantina" "Cellar">)
      (NORTH TO TROLL-ROOM)
      (SOUTH TO EAST-OF-CHASM)
      (UP TO LIVING-ROOM IF TRAP-DOOR IS OPEN)
      (WEST
%<TRAD "Provi a risalire la rampa, ma è impossibile, e scivoli di nuovo giù." "You try to ascend the ramp, but it is impossible, and you slide back down.">)
      (ACTION CELLAR-FCN)
      (FLAGS RLANDBIT)
      (VALUE 25)
      (GLOBAL TRAP-DOOR SLIDE STAIRS)>

<ROOM TROLL-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola stanza con passaggi a est e a sud e un buco dall'aria
minacciosa verso ovest. Macchie di sangue e graffi profondi (forse fatti da
un'ascia) sfregiano le pareti." "This is a small room with passages to the east and south and a
forbidding hole leading west. Bloodstains and deep scratches
(perhaps made by an axe) mar the walls.">)
      (DESC %<TRAD "La stanza del troll" "The Troll Room">)
      (SOUTH TO CELLAR)
      (EAST TO EW-PASSAGE
       IF TROLL-FLAG ELSE %<TRAD "Il troll ti respinge con un gesto minaccioso." "The troll fends you off with a menacing gesture.">)
      (WEST TO MAZE-1
       IF TROLL-FLAG ELSE %<TRAD "Il troll ti respinge con un gesto minaccioso." "The troll fends you off with a menacing gesture.">)
      (FLAGS RLANDBIT)
      (ACTION TROLL-ROOM-F)>

<ROOM EAST-OF-CHASM
      (IN ROOMS)
      (LDESC
%<TRAD "Sei sul bordo est di un baratro, di cui non si vede il fondo. Un passaggio
stretto va verso nord, e il sentiero su cui ti trovi prosegue verso est." "You are on the east edge of a chasm, the bottom of which cannot be
seen. A narrow passage goes north, and the path you are on continues
to the east.">)
      (DESC %<TRAD "A est del baratro" "East of Chasm">)
      (NORTH TO CELLAR)
      (EAST TO GALLERY)
      (DOWN %<TRAD "Il baratro probabilmente porta dritto alle regioni infernali." "The chasm probably leads straight to the infernal regions.">)
      (FLAGS RLANDBIT)
      (PSEUDO "CHASM" CHASM-PSEUDO)>

<ROOM GALLERY
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una galleria d'arte. Quasi tutti i quadri sono stati rubati da
vandali dal gusto eccezionale. I vandali se ne sono andati dall'uscita
nord o da quella ovest." "This is an art gallery. Most of the paintings have been stolen by
vandals with exceptional taste. The vandals left through either the
north or west exits.">)
      (DESC %<TRAD "Galleria" "Gallery">)
      (WEST TO EAST-OF-CHASM)
      (NORTH TO STUDIO)
      (FLAGS RLANDBIT ONBIT)>

<ROOM STUDIO
      (IN ROOMS)
      (LDESC
%<TRAD "Questo sembra essere stato lo studio di un artista. Pareti e pavimenti sono
schizzati di vernici di 69 colori diversi. Stranamente, qui non è appeso
niente di valore. All'estremità sud della stanza c'è una porta aperta (anche
lei coperta di vernice). Da un camino sale una canna fumaria buia e stretta:
forse riusciresti a risalirla, ma difficilmente potresti poi tornare giù." "This appears to have been an artist's studio. The walls and floors are
splattered with paints of 69 different colors. Strangely enough, nothing
of value is hanging here. At the south end of the room is an open door
(also covered with paint). A dark and narrow chimney leads up from a
fireplace; although you might be able to get up it, it seems unlikely
you could get back down.">)
      (DESC %<TRAD "Studio" "Studio">)
      (SOUTH TO GALLERY)
      (UP PER UP-CHIMNEY-FUNCTION)
      (FLAGS RLANDBIT)
      (GLOBAL CHIMNEY)
      (PSEUDO "DOOR" DOOR-PSEUDO "PAINT" PAINT-PSEUDO)>

\

"SUBTITLE MAZE"

<ROOM MAZE-1
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (EAST TO TROLL-ROOM)
      (NORTH TO MAZE-1)
      (SOUTH TO MAZE-2)
      (WEST TO MAZE-4)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-2
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (SOUTH TO MAZE-1)
      (DOWN PER MAZE-DIODES) ;"to MAZE-4"
      (EAST TO MAZE-3)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-3
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (WEST TO MAZE-2)
      (NORTH TO MAZE-4)
      (UP TO MAZE-5)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-4
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (WEST TO MAZE-3)
      (NORTH TO MAZE-1)
      (EAST TO DEAD-END-1)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM DEAD-END-1
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC %<TRAD "Sei finito in un vicolo cieco del labirinto." "You have come to a dead end in the maze.">)
      (SOUTH TO MAZE-4)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-5
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali. Qui giace
uno scheletro, probabilmente i resti di uno sfortunato avventuriero." "This is part of a maze of twisty little passages, all alike.
A skeleton, probably the remains of a luckless adventurer, lies here.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (EAST TO DEAD-END-2)
      (NORTH TO MAZE-3)
      (SW TO MAZE-6)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM DEAD-END-2
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC %<TRAD "Sei finito in un vicolo cieco del labirinto." "You have come to a dead end in the maze.">)
      (WEST TO MAZE-5)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-6
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (DOWN TO MAZE-5)
      (EAST TO MAZE-7)
      (WEST TO MAZE-6)
      (UP TO MAZE-9)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-7
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (UP TO MAZE-14)
      (WEST TO MAZE-6)
      (DOWN PER MAZE-DIODES) ;"to DEAD-END-1"
      (EAST TO MAZE-8)
      (SOUTH TO MAZE-15)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-8
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (NE TO MAZE-7)
      (WEST TO MAZE-8)
      (SE TO DEAD-END-3)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM DEAD-END-3
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC %<TRAD "Sei finito in un vicolo cieco del labirinto." "You have come to a dead end in the maze.">)
      (NORTH TO MAZE-8)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-9
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (NORTH TO MAZE-6)
      (DOWN PER MAZE-DIODES) ;"to MAZE-11"
      (EAST TO MAZE-10)
      (SOUTH TO MAZE-13)
      (WEST TO MAZE-12)
      (NW TO MAZE-9)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-10
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (EAST TO MAZE-9)
      (WEST TO MAZE-13)
      (UP TO MAZE-11)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-11
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
       (NE TO GRATING-ROOM)
      (DOWN TO MAZE-10)
      (NW TO MAZE-13)
      (SW TO MAZE-12)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM GRATING-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza della grata" "Grating Room">)
      (SW TO MAZE-11)
      (UP TO GRATING-CLEARING
       IF GRATE IS OPEN ELSE %<TRAD "La grata è chiusa." "The grating is closed.">)
      (ACTION MAZE-11-FCN)
      (GLOBAL GRATE)
      (FLAGS RLANDBIT)>

<ROOM MAZE-12
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (DOWN PER MAZE-DIODES) ;"to MAZE-5"
      (SW TO MAZE-11)
      (EAST TO MAZE-13)
      (UP TO MAZE-9)
      (NORTH TO DEAD-END-4)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM DEAD-END-4
      (IN ROOMS)
      (DESC %<TRAD "Vicolo cieco" "Dead End">)
      (LDESC %<TRAD "Sei finito in un vicolo cieco del labirinto." "You have come to a dead end in the maze.">)
      (SOUTH TO MAZE-12)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-13
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (EAST TO MAZE-9)
      (DOWN TO MAZE-12)
      (SOUTH TO MAZE-10)
      (WEST TO MAZE-11)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-14
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
       (WEST TO MAZE-15)
      (NW TO MAZE-14)
      (NE TO MAZE-7)
      (SOUTH TO MAZE-7)
      (FLAGS RLANDBIT MAZEBIT)>

<ROOM MAZE-15
      (IN ROOMS)
      (LDESC %<TRAD "Sei in un labirinto di piccoli passaggi tortuosi, tutti uguali." "This is part of a maze of twisty little passages, all alike.">)
      (DESC %<TRAD "Labirinto" "Maze">)
      (WEST TO MAZE-14)
      (SOUTH TO MAZE-7)
      (SE TO CYCLOPS-ROOM)
      (FLAGS RLANDBIT MAZEBIT)>

\

"SUBTITLE CYCLOPS AND HIDEAWAY"

<ROOM CYCLOPS-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza del ciclope" "Cyclops Room">)
      (NW TO MAZE-15)
      (EAST TO STRANGE-PASSAGE
       IF MAGIC-FLAG ELSE %<TRAD "La parete est è di roccia compatta." "The east wall is solid rock.">)
      (UP TO TREASURE-ROOM IF CYCLOPS-FLAG
        ELSE %<TRAD "Il ciclope non ha l'aria di volerti lasciar passare." "The cyclops doesn't look like he'll let you past.">)
      (ACTION CYCLOPS-ROOM-FCN)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

<ROOM STRANGE-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un lungo passaggio. A ovest c'è un ingresso. A est c'è una vecchia
porta di legno, con una grossa apertura (più o meno della taglia di un ciclope)." "This is a long passage. To the west is one entrance. On the
east there is an old wooden door, with a large opening in it (about
cyclops sized).">)
      (DESC %<TRAD "Passaggio strano" "Strange Passage">)
      (WEST TO CYCLOPS-ROOM)
      (IN TO CYCLOPS-ROOM)
      (EAST TO LIVING-ROOM)
      (FLAGS RLANDBIT)>

<ROOM TREASURE-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una grande stanza, la cui parete est è di granito compatto. Sul
pavimento sono sparsi alcuni sacchi abbandonati, che si sbriciolano al
tocco. C'è un'uscita lungo una scala che scende." "This is a large room, whose east wall is solid granite. A number
of discarded bags, which crumble at your touch, are scattered about
on the floor. There is an exit down a staircase.">)
      (DESC %<TRAD "Stanza del tesoro" "Treasure Room">)
      (DOWN TO CYCLOPS-ROOM)
      (ACTION TREASURE-ROOM-FCN)
      (FLAGS RLANDBIT ;"CANT-HAVE-ONBIT")
      (VALUE 25)
      (GLOBAL STAIRS)>

\

"SUBTITLE RESERVOIR AREA"

<ROOM RESERVOIR-SOUTH
      (IN ROOMS)
      (DESC %<TRAD "Bacino, lato sud" "Reservoir South">)
      (SE TO DEEP-CANYON)
      (SW TO CHASM-ROOM)
      (EAST TO DAM-ROOM)
      (WEST TO STREAM-VIEW)
      (NORTH TO RESERVOIR
       IF LOW-TIDE ELSE %<TRAD "Affogheresti." "You would drown.">)
      (ACTION RESERVOIR-SOUTH-FCN)
      (FLAGS RLANDBIT)
      (GLOBAL GLOBAL-WATER)
      (PSEUDO "LAKE" LAKE-PSEUDO "CHASM" CHASM-PSEUDO)>

<ROOM RESERVOIR
      (IN ROOMS)
      (DESC %<TRAD "Bacino" "Reservoir">)
      (NORTH TO RESERVOIR-NORTH)
      (SOUTH TO RESERVOIR-SOUTH)
      (UP TO IN-STREAM)
      (WEST TO IN-STREAM)
      (DOWN %<TRAD "La diga ti sbarra la strada." "The dam blocks your way.">)
      (ACTION RESERVOIR-FCN)
      (FLAGS NONLANDBIT )
      (PSEUDO "STREAM" STREAM-PSEUDO)
      (GLOBAL GLOBAL-WATER)>

<ROOM RESERVOIR-NORTH
      (IN ROOMS)
      (DESC %<TRAD "Bacino, lato nord" "Reservoir North">)
      (NORTH TO ATLANTIS-ROOM)
      (SOUTH TO RESERVOIR
       IF LOW-TIDE ELSE %<TRAD "Affogheresti." "You would drown.">)
      (ACTION RESERVOIR-NORTH-FCN)
      (FLAGS RLANDBIT)
      (GLOBAL GLOBAL-WATER STAIRS)
      (PSEUDO "LAKE" LAKE-PSEUDO)>

<ROOM STREAM-VIEW
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su un sentiero accanto a un torrente che scorre placido. Il sentiero
segue il torrente, che scorre da ovest a est." "You are standing on a path beside a gently flowing stream. The path
follows the stream, which flows from west to east.">)
      (DESC %<TRAD "Vista sul torrente" "Stream View">)
      (EAST TO RESERVOIR-SOUTH)
      (WEST %<TRAD "Il torrente sgorga da un punto troppo piccolo per entrarci." "The stream emerges from a spot too small for you to enter.">)
      (FLAGS RLANDBIT)
      (GLOBAL GLOBAL-WATER)
      (PSEUDO "STREAM" STREAM-PSEUDO)>

<ROOM IN-STREAM
      (IN ROOMS)
      (LDESC
%<TRAD "Sei sul torrente che scorre placido. Risalendo la corrente il percorso è
troppo stretto per navigare, e a valle non si vede niente per via delle
pareti tortuose. C'è una spiaggetta stretta dove approdare." "You are on the gently flowing stream. The upstream route is too narrow
to navigate, and the downstream route is invisible due to twisting
walls. There is a narrow beach to land on.">)
      (DESC %<TRAD "Torrente" "Stream">)
      (UP %<TRAD "Il canale è troppo stretto." "The channel is too narrow.">)
      (WEST %<TRAD "Il canale è troppo stretto." "The channel is too narrow.">)
      (LAND TO STREAM-VIEW)
      (DOWN TO RESERVOIR)
      (EAST TO RESERVOIR)
      (FLAGS NONLANDBIT )
      (GLOBAL GLOBAL-WATER)
      (PSEUDO "STREAM" STREAM-PSEUDO)>

\

"SUBTITLE MIRROR ROOMS AND VICINITY"

<ROOM MIRROR-ROOM-1
      (IN ROOMS)
      (DESC %<TRAD "Stanza dello specchio" "Mirror Room">)
      (NORTH TO COLD-PASSAGE)
      (WEST TO TWISTING-PASSAGE)
      (EAST TO SMALL-CAVE)
      (ACTION MIRROR-ROOM)
      (FLAGS RLANDBIT)>

<ROOM MIRROR-ROOM-2
      (IN ROOMS)
      (DESC %<TRAD "Stanza dello specchio" "Mirror Room">)
      (WEST TO WINDING-PASSAGE)
      (NORTH TO NARROW-PASSAGE)
      (EAST TO TINY-CAVE)
      (ACTION MIRROR-ROOM)
      (FLAGS RLANDBIT ONBIT)>

<ROOM SMALL-CAVE
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una minuscola grotta con ingressi a ovest e a nord, e una scala che scende." "This is a tiny cave with entrances west and north, and a staircase
leading down.">)
      (DESC %<TRAD "Grotta" "Cave">)
      (NORTH TO MIRROR-ROOM-1)
      (DOWN TO ATLANTIS-ROOM)
      (SOUTH TO ATLANTIS-ROOM)
      (WEST TO TWISTING-PASSAGE)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

<ROOM TINY-CAVE
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una minuscola grotta con ingressi a ovest e a nord, e una scala
buia e minacciosa che scende." "This is a tiny cave with entrances west and north, and a dark,
forbidding staircase leading down.">)
      (DESC %<TRAD "Grotta" "Cave">)
      (NORTH TO MIRROR-ROOM-2)
      (WEST TO WINDING-PASSAGE)
      (DOWN TO ENTRANCE-TO-HADES)
      (ACTION CAVE2-ROOM)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

<ROOM COLD-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un corridoio freddo e umido, dove un lungo passaggio est-ovest
diventa un sentiero verso sud." "This is a cold and damp corridor where a long east-west passageway
turns into a southward path.">)
      (DESC %<TRAD "Passaggio freddo" "Cold Passage">)
      (SOUTH TO MIRROR-ROOM-1)
      (WEST TO SLIDE-ROOM)
      (FLAGS RLANDBIT)>

<ROOM NARROW-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un corridoio lungo e stretto, dove un lungo passaggio nord-sud si
restringe ancora di più per un breve tratto." "This is a long and narrow corridor where a long north-south passageway
briefly narrows even further.">)
      (DESC %<TRAD "Passaggio stretto" "Narrow Passage">)
      (NORTH TO ROUND-ROOM)
      (SOUTH TO MIRROR-ROOM-2)
      (FLAGS RLANDBIT)>

<ROOM WINDING-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio tortuoso. Sembra che ci siano uscite solo a est e a nord." "This is a winding passage. It seems that there are only exits
on the east and north.">)
      (DESC %<TRAD "Passaggio tortuoso" "Winding Passage">)
      (NORTH TO MIRROR-ROOM-2)
      (EAST TO TINY-CAVE)
      (FLAGS RLANDBIT)>

<ROOM TWISTING-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio tortuoso. Sembra che ci siano uscite solo a est e a nord." "This is a winding passage. It seems that there are only exits
on the east and north.">)
      (DESC %<TRAD "Passaggio sinuoso" "Twisting Passage">)
      (NORTH TO MIRROR-ROOM-1)
      (EAST TO SMALL-CAVE)
      (FLAGS RLANDBIT)>

<ROOM ATLANTIS-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza antica, rimasta a lungo sott'acqua. C'è un'uscita a sud
e una scala che sale." "This is an ancient room, long under water. There is an exit to
the south and a staircase leading up.">)
      (DESC %<TRAD "Stanza di Atlantide" "Atlantis Room">)
      (UP TO SMALL-CAVE)
      (SOUTH TO RESERVOIR-NORTH)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

\

"SUBTITLE ROUND ROOM AND VICINITY"

<ROOM EW-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio stretto che va da est a ovest. All'estremità nord
della stanza c'è una scala stretta che scende." "This is a narrow east-west passageway. There is a narrow stairway
leading down at the north end of the room.">)
      (DESC %<TRAD "Passaggio est-ovest" "East-West Passage">)
      (EAST TO ROUND-ROOM)
      (WEST TO TROLL-ROOM)
      (DOWN TO CHASM-ROOM)
      (NORTH TO CHASM-ROOM)
      (FLAGS RLANDBIT)
      (VALUE 5)
      (GLOBAL STAIRS)>

<ROOM ROUND-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza circolare di pietra, con passaggi in tutte le
direzioni. Purtroppo parecchi sono stati bloccati da crolli." "This is a circular stone room with passages in all directions. Several
of them have unfortunately been blocked by cave-ins.">)
      (DESC %<TRAD "Stanza rotonda" "Round Room">)
      (EAST TO LOUD-ROOM)
      (WEST TO EW-PASSAGE)
      (NORTH TO NS-PASSAGE)
      (SOUTH TO NARROW-PASSAGE)
      (SE TO ENGRAVINGS-CAVE)
      (FLAGS RLANDBIT)>

<ROOM DEEP-CANYON
      (IN ROOMS)
      (DESC %<TRAD "Canyon profondo" "Deep Canyon">)
      (NW TO RESERVOIR-SOUTH) ;COFFIN-CURE
      (EAST TO DAM-ROOM)
      (SW TO NS-PASSAGE)
      (DOWN TO LOUD-ROOM)
      (FLAGS RLANDBIT)
      (ACTION DEEP-CANYON-F)
      (GLOBAL STAIRS)>

<ROOM DAMP-CAVE
      (IN ROOMS)
      (LDESC
%<TRAD "Questa grotta ha uscite a ovest e a est, e verso sud si restringe fino a
diventare una fessura. Qui la terra è particolarmente umida." "This cave has exits to the west and east, and narrows to a crack toward
the south. The earth is particularly damp here.">)
      (DESC %<TRAD "Grotta umida" "Damp Cave">)
      (WEST TO LOUD-ROOM)
      (EAST TO WHITE-CLIFFS-NORTH)
      (SOUTH %<TRAD "È troppo stretta perfino per gran parte degli insetti." "It is too narrow for most insects.">)
      (FLAGS RLANDBIT)
      (GLOBAL CRACK)>

<ROOM LOUD-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza del frastuono" "Loud Room">)
      (EAST TO DAMP-CAVE)
      (WEST TO ROUND-ROOM)
      (UP TO DEEP-CANYON)
      (ACTION LOUD-ROOM-FCN)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

<ROOM NS-PASSAGE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio alto che va da nord a sud, e si biforca verso nord-est." "This is a high north-south passage, which forks to the northeast.">)
      (DESC %<TRAD "Passaggio nord-sud" "North-South Passage">)
      (NORTH TO CHASM-ROOM)
      (NE TO DEEP-CANYON)
      (SOUTH TO ROUND-ROOM)
      (FLAGS RLANDBIT)>

<ROOM CHASM-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Un baratro corre da sud-ovest a nord-est, e il sentiero lo segue. Sei sul
lato sud del baratro, dove una fessura si apre in un passaggio." "A chasm runs southwest to northeast and the path follows it. You are
on the south side of the chasm, where a crack opens into a passage.">)
      (DESC %<TRAD "Baratro" "Chasm">)
      (NE TO RESERVOIR-SOUTH)
      (SW TO EW-PASSAGE)
      (UP TO EW-PASSAGE)
      (SOUTH TO NS-PASSAGE)
      (DOWN %<TRAD "Sei fuori di testa?" "Are you out of your mind?">)
      (FLAGS RLANDBIT)
      (GLOBAL CRACK STAIRS)
      (PSEUDO "CHASM" CHASM-PSEUDO)>

\

"SUBTITLE HADES ET AL"

<ROOM ENTRANCE-TO-HADES
      (IN ROOMS)
      (DESC %<TRAD "Ingresso dell'Ade" "Entrance to Hades">)
      (UP TO TINY-CAVE)
      (IN TO LAND-OF-LIVING-DEAD IF LLD-FLAG
       ELSE %<TRAD "Una forza invisibile ti impedisce di attraversare il cancello." "Some invisible force prevents you from passing through the gate.">)
      (SOUTH TO LAND-OF-LIVING-DEAD IF LLD-FLAG
       ELSE %<TRAD "Una forza invisibile ti impedisce di attraversare il cancello." "Some invisible force prevents you from passing through the gate.">)
      (ACTION LLD-ROOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BODIES)
      (PSEUDO "GATE" GATE-PSEUDO "GATES" GATE-PSEUDO)>

<ROOM LAND-OF-LIVING-DEAD
      (IN ROOMS)
      (LDESC
%<TRAD "Sei entrato nella Terra dei Morti Viventi. Si sentono migliaia di anime
perdute piangere e lamentarsi. In un angolo sono ammucchiati i resti di
decine di avventurieri meno fortunati di te. Un passaggio esce verso nord." "You have entered the Land of the Living Dead. Thousands of lost souls
can be heard weeping and moaning. In the corner are stacked the remains
of dozens of previous adventurers less fortunate than yourself.
A passage exits to the north.">)
      (DESC %<TRAD "Terra dei morti" "Land of the Dead">)
      (OUT TO ENTRANCE-TO-HADES)
      (NORTH TO ENTRANCE-TO-HADES)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL BODIES)>

\

"SUBTITLE DOME, TEMPLE, EGYPT"

<ROOM ENGRAVINGS-CAVE	;"was CAVE4"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei entrato in una grotta bassa, con passaggi verso nord-ovest ed est." "You have entered a low cave with passages leading northwest and east.">)
      (DESC %<TRAD "Grotta delle incisioni" "Engravings Cave">)
      (NW TO ROUND-ROOM)
      (EAST TO DOME-ROOM)
      (FLAGS RLANDBIT)>

<ROOM EGYPT-ROOM	;"was EGYPT"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza sembra una tomba egizia. A ovest c'è una scala che sale." "This is a room which looks like an Egyptian tomb. There is an
ascending staircase to the west.">)
      (DESC %<TRAD "Stanza egizia" "Egyptian Room">)
      (WEST TO NORTH-TEMPLE)
      (UP TO NORTH-TEMPLE)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)>

<ROOM DOME-ROOM	;"was DOME"
      (IN ROOMS)
      (DESC %<TRAD "Stanza della cupola" "Dome Room">)
      (WEST TO ENGRAVINGS-CAVE)
      (DOWN TO TORCH-ROOM
       IF DOME-FLAG ELSE %<TRAD "Non puoi scendere senza romperti parecchie ossa." "You cannot go down without fracturing many bones.">)
      (ACTION DOME-ROOM-FCN)
      (FLAGS RLANDBIT)
      (PSEUDO "DOME" DOME-PSEUDO)>

<ROOM TORCH-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza della torcia" "Torch Room">)
      (UP %<TRAD "Non arrivi alla corda." "You cannot reach the rope.">)
      (SOUTH TO NORTH-TEMPLE)
      (DOWN TO NORTH-TEMPLE)
      (ACTION TORCH-ROOM-FCN)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)
      (PSEUDO "DOME" DOME-PSEUDO)>

<ROOM NORTH-TEMPLE	;"was TEMP1"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è l'estremità nord di un grande tempio. Sulla parete est c'è
un'antica iscrizione, probabilmente una preghiera in una lingua dimenticata
da tempo. Sotto la preghiera c'è una scala che scende. La parete ovest è di
granito compatto. L'uscita a nord della stanza passa fra enormi colonne di marmo." "This is the north end of a large temple. On the east wall is an
ancient inscription, probably a prayer in a long-forgotten language.
Below the prayer is a staircase leading down. The west wall is solid
granite. The exit to the north end of the room is through huge
marble pillars.">)
      (DESC %<TRAD "Tempio" "Temple">)
      (DOWN TO EGYPT-ROOM)
      (EAST TO EGYPT-ROOM)
      (NORTH TO TORCH-ROOM)
      (OUT TO TORCH-ROOM)
      (UP TO TORCH-ROOM)
      (SOUTH TO SOUTH-TEMPLE)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL STAIRS)>

<ROOM SOUTH-TEMPLE	;"was TEMP2"
      (IN ROOMS)
      (LDESC

%<TRAD "Questa è l'estremità sud di un grande tempio. Davanti a te c'è quello che
sembra un altare. In un angolo c'è un piccolo buco nel pavimento che porta
nell'oscurità. Probabilmente non riusciresti a risalirlo." "This is the south end of a large temple. In front of you is what
appears to be an altar. In one corner is a small hole in the floor
which leads into darkness. You probably could not get back up it.">)
      (DESC %<TRAD "Altare" "Altar">)
      (NORTH TO NORTH-TEMPLE)
      (DOWN TO TINY-CAVE
       IF COFFIN-CURE
       ELSE %<TRAD "Non hai la minima speranza di far passare la bara là sotto." "You haven't a prayer of getting the coffin down there.">)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (ACTION SOUTH-TEMPLE-FCN)>

\

"SUBTITLE FLOOD CONTROL DAM #3"

<ROOM DAM-ROOM	;"was DAM"
      (IN ROOMS)
      (DESC %<TRAD "Diga" "Dam">)
      (SOUTH TO DEEP-CANYON)
      (DOWN TO DAM-BASE)
      (EAST TO DAM-BASE)
      (NORTH TO DAM-LOBBY)
      (WEST TO RESERVOIR-SOUTH)
      (ACTION DAM-ROOM-FCN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL GLOBAL-WATER)>

<ROOM DAM-LOBBY	;"was LOBBY"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza sembra essere stata la sala d'attesa per i gruppi in visita
alla diga. A nord e a est ci sono due porte aperte con la scritta
\"Privato\", e un sentiero porta verso sud passando sopra la diga." "This room appears to have been the waiting room for groups touring
the dam. There are open doorways here to the north and east marked
\"Private\", and there is a path leading south over the top of the dam.">)
      (DESC %<TRAD "Atrio della diga" "Dam Lobby">)
      (SOUTH TO DAM-ROOM)
      (NORTH TO MAINTENANCE-ROOM)
      (EAST TO MAINTENANCE-ROOM)
      (FLAGS RLANDBIT ONBIT)>

<ROOM MAINTENANCE-ROOM	;"was MAINT"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa sembra essere stata la sala manutenzione della Diga di Contenimento
n. 3. A quanto pare la stanza è stata saccheggiata di recente, perché quasi
tutta l'attrezzatura di valore è sparita. Sulla parete davanti a te c'è una
fila di pulsanti: blu, giallo, marrone e rosso. Ci sono porte a ovest e a sud." "This is what appears to have been the maintenance room for Flood
Control Dam #3. Apparently, this room has been ransacked recently, for
most of the valuable equipment is gone. On the wall in front of you is a
group of buttons colored blue, yellow, brown, and red. There are doorways to
the west and south.">)
      (DESC %<TRAD "Sala manutenzione" "Maintenance Room">)
      (SOUTH TO DAM-LOBBY)
      (WEST TO DAM-LOBBY)
      (FLAGS RLANDBIT)>

\

"SUBTITLE RIVER AREA"

<ROOM DAM-BASE	;"was DOCK"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei alla base della Diga di Contenimento n. 3, che incombe sopra di te, a
nord. Qui scorre il Fiume Frigido. Lungo il fiume ci sono le Bianche
Scogliere, che sembrano formare pareti giganti da nord a sud lungo le rive
del fiume, mentre si snoda verso valle." "You are at the base of Flood Control Dam #3, which looms above you
and to the north. The river Frigid is flowing by here. Along the
river are the White Cliffs which seem to form giant walls stretching
from north to south along the shores of the river as it winds its
way downstream.">)
      (DESC %<TRAD "Base della diga" "Dam Base">)
      (NORTH TO DAM-ROOM)
      (UP TO DAM-ROOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM RIVER-1	;"was RIVR1"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei sul Fiume Frigido, vicino alla diga. Qui il fiume scorre tranquillo.
Sulla riva ovest c'è un approdo." "You are on the Frigid River in the vicinity of the Dam. The river
flows quietly here. There is a landing on the west shore.">)
      (DESC %<TRAD "Fiume Frigido" "Frigid River">)
      (UP %<TRAD "Non puoi risalire il fiume per via delle forti correnti." "You cannot go upstream due to strong currents.">)
      (WEST TO DAM-BASE)
      (LAND TO DAM-BASE)
      (DOWN TO RIVER-2)
      (EAST %<TRAD "Le Bianche Scogliere ti impediscono di approdare qui." "The White Cliffs prevent your landing here.">)
      (FLAGS NONLANDBIT SACREDBIT ONBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM RIVER-2	;"was RIVR2"
      (IN ROOMS)
      (LDESC
%<TRAD "Qui il fiume fa una curva e non si vede più la diga. Sulla riva est
incombono le Bianche Scogliere, e a ovest dei grossi massi impediscono di
approdare." "The river turns a corner here making it impossible to see the
Dam. The White Cliffs loom on the east bank and large rocks prevent
landing on the west.">)
      (DESC %<TRAD "Fiume Frigido" "Frigid River">)
      (UP %<TRAD "Non puoi risalire il fiume per via delle forti correnti." "You cannot go upstream due to strong currents.">)
      (DOWN TO RIVER-3)
      (LAND %<TRAD "Qui non c'è un punto sicuro dove approdare." "There is no safe landing spot here.">)
      (EAST %<TRAD "Le Bianche Scogliere ti impediscono di approdare qui." "The White Cliffs prevent your landing here.">)
      (WEST %<TRAD "Appena in tempo, ti allontani dagli scogli." "Just in time you steer away from the rocks.">)
      (FLAGS NONLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM RIVER-3	;"was RIVR3"
      (IN ROOMS)
      (LDESC
%<TRAD "Qui il fiume scende in una valle. Sulla riva ovest, sotto le scogliere, c'è
una spiaggia stretta. In lontananza si sente un debole rombo." "The river descends here into a valley. There is a narrow beach on the
west shore below the cliffs. In the distance a faint rumbling can be
heard.">)
      (DESC %<TRAD "Fiume Frigido" "Frigid River">)
      (UP %<TRAD "Non puoi risalire il fiume per via delle forti correnti." "You cannot go upstream due to strong currents.">)
      (DOWN TO RIVER-4)
      (LAND TO WHITE-CLIFFS-NORTH)
      (WEST TO WHITE-CLIFFS-NORTH)
      (FLAGS NONLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM WHITE-CLIFFS-NORTH	;"was WCLF1"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una stretta striscia di spiaggia che corre ai piedi delle Bianche
Scogliere. Un sentiero stretto va verso sud lungo le scogliere, e un
passaggio angusto porta a ovest dentro le scogliere stesse." "You are on a narrow strip of beach which runs along the base of the
White Cliffs. There is a narrow path heading south along the Cliffs
and a tight passage leading west into the cliffs themselves.">)
      (DESC %<TRAD "Spiaggia delle Bianche Scogliere" "White Cliffs Beach">)
      (SOUTH TO WHITE-CLIFFS-SOUTH IF DEFLATE ELSE %<TRAD "Il sentiero è troppo stretto." "The path is too narrow.">)
      (WEST TO DAMP-CAVE IF DEFLATE ELSE %<TRAD "Il sentiero è troppo stretto." "The path is too narrow.">)
      (ACTION WHITE-CLIFFS-FUNCTION)
      (FLAGS RLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER WHITE-CLIFF RIVER)>

<ROOM WHITE-CLIFFS-SOUTH	;"was WCLF2"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una stretta striscia di spiaggia rocciosa accanto alle scogliere. Un
sentiero stretto va verso nord lungo la riva." "You are on a rocky, narrow strip of beach beside the Cliffs. A
narrow path leads north along the shore.">)
      (DESC %<TRAD "Spiaggia delle Bianche Scogliere" "White Cliffs Beach">)
      (NORTH TO WHITE-CLIFFS-NORTH
       IF DEFLATE ELSE %<TRAD "Il sentiero è troppo stretto." "The path is too narrow.">)
      (ACTION WHITE-CLIFFS-FUNCTION)
      (FLAGS RLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER WHITE-CLIFF RIVER)>

<ROOM RIVER-4	;"was RIVR4"
      (IN ROOMS)
      (LDESC
%<TRAD "Qui il fiume scorre più veloce, e il rumore più avanti sembra quello di
acqua impetuosa. Sulla riva est c'è una spiaggia sabbiosa. Si vede anche un
piccolo tratto di spiaggia sotto le scogliere, sulla riva ovest." "The river is running faster here and the sound ahead appears to be
that of rushing water. On the east shore is a sandy beach. A small
area of beach can also be seen below the cliffs on the west shore.">)
      (DESC %<TRAD "Fiume Frigido" "Frigid River">)
      (UP %<TRAD "Non puoi risalire il fiume per via delle forti correnti." "You cannot go upstream due to strong currents.">)
      (DOWN TO RIVER-5)
      (LAND %<TRAD "Puoi approdare a est o a ovest." "You can land either to the east or the west.">)
      (WEST TO WHITE-CLIFFS-SOUTH)
      (EAST TO SANDY-BEACH)
      (ACTION RIVR4-ROOM)
      (FLAGS NONLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM RIVER-5	;"was RIVR5"
      (IN ROOMS)
      (LDESC
%<TRAD "Qui il fragore dell'acqua è quasi insopportabile. Sulla riva est c'è un
ampio approdo." "The sound of rushing water is nearly unbearable here. On the east
shore is a large landing area.">)
      (DESC %<TRAD "Fiume Frigido" "Frigid River">)
      (UP %<TRAD "Non puoi risalire il fiume per via delle forti correnti." "You cannot go upstream due to strong currents.">)
      (EAST TO SHORE)
      (LAND TO SHORE)
      (FLAGS NONLANDBIT SACREDBIT ONBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM SHORE	;"was FANTE"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei sulla riva est del fiume. Qui l'acqua sembra piuttosto infida. Un
sentiero va da nord a sud, e la sua estremità sud gira subito dietro una
curva stretta." "You are on the east shore of the river. The water here seems somewhat
treacherous. A path travels from north to south here, the south end
quickly turning around a sharp corner.">)
      (DESC %<TRAD "Riva" "Shore">)
      (NORTH TO SANDY-BEACH)
      (SOUTH TO ARAGAIN-FALLS)
      (FLAGS RLANDBIT SACREDBIT ONBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM SANDY-BEACH	;"was BEACH"
      (IN ROOMS)
      (LDESC

%<TRAD "Sei su un'ampia spiaggia sabbiosa sulla riva est del fiume, che scorre
veloce. Un sentiero costeggia il fiume verso sud, e a nord-est c'è un
passaggio in parte sepolto dalla sabbia." "You are on a large sandy beach on the east shore of the river, which is
flowing quickly by. A path runs beside the river to the south here, and
a passage is partially buried in sand to the northeast.">)
      (DESC %<TRAD "Spiaggia sabbiosa" "Sandy Beach">)
      (NE TO SANDY-CAVE)
      (SOUTH TO SHORE)
      (FLAGS RLANDBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER RIVER)>

<ROOM SANDY-CAVE	;"was TCAVE"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una grotta piena di sabbia, con l'uscita a sud-ovest." "This is a sand-filled cave whose exit is to the southwest.">)
      (DESC %<TRAD "Grotta sabbiosa" "Sandy Cave">)
      (SW TO SANDY-BEACH)
      (FLAGS RLANDBIT)>

<ROOM ARAGAIN-FALLS	;"was FALLS"
      (IN ROOMS)
      (DESC %<TRAD "Cascate Aragain" "Aragain Falls">)
      (WEST TO ON-RAINBOW IF RAINBOW-FLAG)
      (DOWN %<TRAD "È un bel salto..." "It's a long way...">)
      (NORTH TO SHORE)
      (UP TO ON-RAINBOW IF RAINBOW-FLAG)
      (ACTION FALLS-ROOM)
      (FLAGS RLANDBIT SACREDBIT ONBIT)
      (GLOBAL GLOBAL-WATER RIVER RAINBOW %<ITA FALLS>)>

<ROOM ON-RAINBOW	;"was RAINB"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei in cima a un arcobaleno (scommetto che non avresti mai pensato di
camminare su un arcobaleno), con una vista magnifica sulle cascate. Qui
l'arcobaleno va da est a ovest." "You are on top of a rainbow (I bet you never thought you would walk
on a rainbow), with a magnificent view of the Falls. The rainbow
travels east-west here.">)
      (DESC %<TRAD "Sull'arcobaleno" "On the Rainbow">)
      (WEST TO END-OF-RAINBOW)
      (EAST TO ARAGAIN-FALLS)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL RAINBOW %<ITA FALLS>)>

<ROOM END-OF-RAINBOW	;"was POG"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una piccola spiaggia rocciosa, dove il Fiume Frigido prosegue oltre
le cascate. La spiaggia è stretta per via delle Bianche Scogliere. Qui il
canyon del fiume si apre e dall'alto entra la luce del sole. A est un
arcobaleno passa sopra le cascate, e un sentiero stretto prosegue verso
sud-ovest." "You are on a small, rocky beach on the continuation of the Frigid
River past the Falls. The beach is narrow due to the presence of the
White Cliffs. The river canyon opens here and sunlight shines in
from above. A rainbow crosses over the falls to the east and a narrow
path continues to the southwest.">)
      (DESC %<TRAD "Fine dell'arcobaleno" "End of Rainbow">)
      (UP TO ON-RAINBOW IF RAINBOW-FLAG)
      (NE TO ON-RAINBOW IF RAINBOW-FLAG)
      (EAST TO ON-RAINBOW IF RAINBOW-FLAG)
      (SW TO CANYON-BOTTOM)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL GLOBAL-WATER RAINBOW RIVER %<ITA FALLS>)>

<ROOM CANYON-BOTTOM	;"was CLBOT"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei ai piedi delle pareti del canyon del fiume, che qui forse si possono
scalare. Più in basso scorre la parte minore delle acque delle Cascate
Aragain. A nord c'è un sentiero stretto." "You are beneath the walls of the river canyon which may be climbable
here. The lesser part of the runoff of Aragain Falls flows by below.
To the north is a narrow path.">)
      (DESC %<TRAD "Fondo del canyon" "Canyon Bottom">)
      (UP TO CLIFF-MIDDLE)
      (NORTH TO END-OF-RAINBOW)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL GLOBAL-WATER CLIMBABLE-CLIFF RIVER %<ITA CANYON FALLS>)>

<ROOM CLIFF-MIDDLE	;"was CLMID"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una sporgenza a metà circa della parete del canyon. Da qui vedi che
il flusso principale delle Cascate Aragain si snoda in un passaggio in cui
non puoi entrare. Sotto di te c'è il fondo del canyon. Sopra di te la parete
continua, e sembra scalabile." "You are on a ledge about halfway up the wall of the river canyon.
You can see from here that the main flow from Aragain Falls twists
along a passage which it is impossible for you to enter. Below you is the
canyon bottom. Above you is more cliff, which appears
climbable.">)
      (DESC %<TRAD "Sporgenza rocciosa" "Rocky Ledge">)
      (UP TO CANYON-VIEW)
      (DOWN TO CANYON-BOTTOM)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL CLIMBABLE-CLIFF RIVER %<ITA CANYON FALLS>)>

<ROOM CANYON-VIEW	;"was CLTOP"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei in cima al Grande Canyon, sulla sua parete ovest. Da qui c'è una vista
meravigliosa sul canyon e su parte del Fiume Frigido, a monte. Dall'altra
parte del canyon, le pareti delle Bianche Scogliere si uniscono ai possenti
bastioni dei Monti Testapiatta, a est. Seguendo il canyon verso nord, a monte,
si vedono le Cascate Aragain, arcobaleno compreso. Il possente Fiume Frigido
sgorga da una grande caverna buia. A ovest e a sud si vede un'immensa
foresta, che si estende per miglia e miglia. Un sentiero va verso nord-ovest.
Da qui è possibile scendere nel canyon." "You are at the top of the Great Canyon on its west wall. From here
there is a marvelous view of the canyon and parts of the Frigid River
upstream. Across the canyon, the walls of the White Cliffs join the
mighty ramparts of the Flathead Mountains to the east. Following the
Canyon upstream to the north, Aragain Falls may be seen, complete with
rainbow. The mighty Frigid River flows out from a great dark cavern. To
the west and south can be seen an immense forest, stretching for miles
around. A path leads northwest. It is possible to climb down into
the canyon from here.">)
      (DESC %<TRAD "Vista sul canyon" "Canyon View">)
      (EAST TO CLIFF-MIDDLE)
      (DOWN TO CLIFF-MIDDLE)
      (NW TO CLEARING)
      (WEST TO FOREST-3)
      (SOUTH %<TRAD "Gli alberi sradicati dalla tempesta ti sbarrano la strada." "Storm-tossed trees block your way.">)
      (FLAGS RLANDBIT ONBIT SACREDBIT)
      (GLOBAL CLIMBABLE-CLIFF RIVER RAINBOW
	      %<ITA CANYON FALLS RIVER-CAVERN FOREST MOUNTAIN-RANGE>)
      (ACTION CANYON-VIEW-F)>

<ROUTINE CANYON-VIEW-F (RARG)
	 <COND (<AND <==? .RARG ,M-BEG>
		     <VERB? LEAP>
		     <NOT ,PRSO>>
		<JIGS-UP %<TRAD "Bel panorama, pessimo posto per saltare." "Nice view, lousy place to jump.">>
		<RTRUE>)>>
	       

\

"SUBTITLE COAL MINE AREA"

<ROOM MINE-ENTRANCE	;"was ENTRA"
      (IN ROOMS)
      (LDESC

%<TRAD "Sei all'ingresso di quella che forse era una miniera di carbone. Il pozzo
entra nella parete ovest, e c'è un'altra uscita all'estremità sud della stanza." "You are standing at the entrance of what might have been a coal mine.
The shaft enters the west wall, and there is another exit on the south
end of the room.">)
      (DESC %<TRAD "Ingresso della miniera" "Mine Entrance">)
      (SOUTH TO SLIDE-ROOM)
      (IN TO SQUEEKY-ROOM)
      (WEST TO SQUEEKY-ROOM)
      (FLAGS RLANDBIT)>

<ROOM SQUEEKY-ROOM	;"was SQUEE"
      (IN ROOMS)
      (LDESC
%<TRAD "Sei in una piccola stanza. Dal passaggio all'estremità nord arrivano strani
squittii. Puoi anche scappare verso est." "You are in a small room. Strange squeaky sounds may be heard coming
from the passage at the north end. You may also escape to the east.">)
      (DESC %<TRAD "Stanza degli squittii" "Squeaky Room">)
      (NORTH TO BAT-ROOM)
      (EAST TO MINE-ENTRANCE)
      (FLAGS RLANDBIT)>

<ROOM BAT-ROOM	;"was BATS"
      (IN ROOMS)
      (DESC %<TRAD "Stanza dei pipistrelli" "Bat Room">)
      (SOUTH TO SQUEEKY-ROOM)
      (EAST TO SHAFT-ROOM)
      (ACTION BATS-ROOM)
      (FLAGS RLANDBIT SACREDBIT)>

<ROOM SHAFT-ROOM	;"was TSHAF"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una grande stanza, in mezzo alla quale un piccolo pozzo scende
nel buio attraverso il pavimento. Le uscite sono a ovest e a nord. Sopra il
pozzo è costruita un'impalcatura di metallo, a cui è fissata una pesante
catena di ferro." "This is a large room, in the middle of which is a small shaft
descending through the floor into darkness below. To the west and
the north are exits from this room. Constructed over the top of the
shaft is a metal framework to which a heavy iron chain is attached.">)
      (DESC %<TRAD "Stanza del pozzo" "Shaft Room">)
      (DOWN %<TRAD "Non ci entreresti, e se ci entrassi moriresti." "You wouldn't fit and would die if you could.">)
      (WEST TO BAT-ROOM)
      (NORTH TO SMELLY-ROOM)
      (FLAGS RLANDBIT)
      (PSEUDO "CHAIN" CHAIN-PSEUDO)>

<ROOM SMELLY-ROOM	;"was SMELL"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola stanza anonima. Però, dalla direzione di una piccola
scala che scende, si sente un odore nauseabondo. A sud c'è un tunnel stretto." "This is a small nondescript room. However, from the direction
of a small descending staircase a foul odor can be detected. To the
south is a narrow tunnel.">)
      (DESC %<TRAD "Stanza maleodorante" "Smelly Room">)
      (DOWN TO GAS-ROOM)
      (SOUTH TO SHAFT-ROOM)
      (FLAGS RLANDBIT)
      (GLOBAL STAIRS)
      (PSEUDO "ODOR" GAS-PSEUDO "GAS" GAS-PSEUDO)>

<ROOM GAS-ROOM	;"was BOOM"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola stanza che puzza fortemente di gas di carbone. Una
breve scala sale, e un tunnel stretto porta verso est." "This is a small room which smells strongly of coal gas. There is a
short climb up some stairs and a narrow tunnel leading east.">)
      (DESC %<TRAD "Stanza del gas" "Gas Room">)
      (UP TO SMELLY-ROOM)
      (EAST TO MINE-1)
      (ACTION BOOM-ROOM)
      (FLAGS RLANDBIT SACREDBIT)
      (GLOBAL STAIRS)
      (PSEUDO "GAS" GAS-PSEUDO "ODOR" GAS-PSEUDO)>

<ROOM LADDER-TOP	;"was TLADD"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza molto piccola. In un angolo c'è una traballante scala a
pioli di legno, che scende. Forse è sicuro scendere. C'è anche una scala che sale." "This is a very small room. In the corner is a rickety wooden
ladder, leading downward. It might be safe to descend. There is
also a staircase leading upward.">)
      (DESC %<TRAD "Cima della scala" "Ladder Top">)
      (DOWN TO LADDER-BOTTOM)
      (UP TO MINE-4)
      (FLAGS RLANDBIT)
      (GLOBAL LADDER STAIRS)>

<ROOM LADDER-BOTTOM	;"was BLADD"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanza piuttosto ampia. Da un lato c'è il fondo di una stretta
scala a pioli di legno. A ovest e a sud ci sono passaggi che escono dalla stanza." "This is a rather wide room. On one side is the bottom of a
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
      (LDESC %<TRAD "Sei finito in un vicolo cieco della miniera." "You have come to a dead end in the mine.">)
      (NORTH TO LADDER-BOTTOM)
      (FLAGS RLANDBIT)>

<ROOM TIMBER-ROOM	;"was TIMBE"
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un passaggio lungo e stretto, ingombro di travi spezzate. Un
passaggio largo arriva da est e, all'estremità ovest della stanza, diventa un
passaggio strettissimo. Da ovest arriva una forte corrente d'aria." "This is a long and narrow passage, which is cluttered with broken
timbers. A wide passage comes from the east and turns at the
west end of the room into a very narrow passageway. From the west
comes a strong draft.">)
      (DESC %<TRAD "Stanza delle travi" "Timber Room">)
      (EAST TO LADDER-BOTTOM)
      (WEST TO LOWER-SHAFT
       IF EMPTY-HANDED
       ELSE %<TRAD "Con quel carico non riesci a passare da questo passaggio." "You cannot fit through this passage with that load.">)
      (ACTION NO-OBJS)
      (FLAGS RLANDBIT SACREDBIT)>

<ROOM LOWER-SHAFT	;"was BSHAF"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola stanza piena di spifferi, dove si trova il fondo di un
lungo pozzo. A sud c'è un passaggio e a est un passaggio strettissimo. Nel
pozzo si vede una pesante catena di ferro." "This is a small drafty room in which is the bottom of a long
shaft. To the south is a passageway and to the east a very narrow
passage. In the shaft can be seen a heavy iron chain.">)
      (DESC %<TRAD "Stanza degli spifferi" "Drafty Room">)
      (SOUTH TO MACHINE-ROOM)
      (OUT TO TIMBER-ROOM
       IF EMPTY-HANDED
       ELSE %<TRAD "Con quel carico non riesci a passare da questo passaggio." "You cannot fit through this passage with that load.">)
      (EAST TO TIMBER-ROOM
       IF EMPTY-HANDED
       ELSE %<TRAD "Con quel carico non riesci a passare da questo passaggio." "You cannot fit through this passage with that load.">)
      (ACTION NO-OBJS)
      (FLAGS RLANDBIT SACREDBIT)
      (PSEUDO "CHAIN" CHAIN-PSEUDO)>

<ROOM MACHINE-ROOM	;"was MACHI"
      (IN ROOMS)
      (DESC %<TRAD "Sala macchine" "Machine Room">)
      (NORTH TO LOWER-SHAFT)
      (ACTION MACHINE-ROOM-FCN)
      (FLAGS RLANDBIT)>

\

"SUBTITLE COAL MINE"

<ROOM MINE-1	;"was MINE1"
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una parte anonima di una miniera di carbone." "This is a nondescript part of a coal mine.">)
      (DESC %<TRAD "Miniera di carbone" "Coal Mine">)
      (NORTH TO GAS-ROOM)
      (EAST TO MINE-1)
      (NE TO MINE-2)
      (FLAGS RLANDBIT)>

<ROOM MINE-2	;"was MINE2"
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una parte anonima di una miniera di carbone." "This is a nondescript part of a coal mine.">)
      (DESC %<TRAD "Miniera di carbone" "Coal Mine">)
      (NORTH TO MINE-2)
      (SOUTH TO MINE-1)
      (SE TO MINE-3)
      (FLAGS RLANDBIT)>

<ROOM MINE-3	;"was MINE3"
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una parte anonima di una miniera di carbone." "This is a nondescript part of a coal mine.">)
      (DESC %<TRAD "Miniera di carbone" "Coal Mine">)
      (SOUTH TO MINE-3)
      (SW TO MINE-4)
      (EAST TO MINE-2)
      (FLAGS RLANDBIT)>

<ROOM MINE-4	;"was MINE4"
      (IN ROOMS)
      (LDESC %<TRAD "Questa è una parte anonima di una miniera di carbone." "This is a nondescript part of a coal mine.">)
      (DESC %<TRAD "Miniera di carbone" "Coal Mine">)
      (NORTH TO MINE-3)
      (WEST TO MINE-4)
      (DOWN TO LADDER-TOP)
      (FLAGS RLANDBIT)>

<ROOM SLIDE-ROOM	;"was SLIDE"
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola camera, che sembra aver fatto parte di una miniera di
carbone. Sulla parete sud sono incise nella roccia le parole \"Muro di
granito\". A est c'è un lungo passaggio, e uno scivolo di metallo ripido
scende tortuoso. A nord c'è una piccola apertura." "This is a small chamber, which appears to have been part of a
coal mine. On the south wall of the chamber the letters \"Granite
Wall\" are etched in the rock. To the east is a long passage, and
there is a steep metal slide twisting downward. To the north is
a small opening.">)
      (DESC %<TRAD "Stanza dello scivolo" "Slide Room">)
      (EAST TO COLD-PASSAGE)
      (NORTH TO MINE-ENTRANCE)
      (DOWN TO CELLAR)
      (FLAGS RLANDBIT)
      (GLOBAL SLIDE)>

\

;"RANDOM TABLES FOR WALK-AROUND"

<GLOBAL HOUSE-AROUND
  <LTABLE (PURE) WEST-OF-HOUSE NORTH-OF-HOUSE EAST-OF-HOUSE SOUTH-OF-HOUSE
	  WEST-OF-HOUSE>>

<GLOBAL FOREST-AROUND
  <LTABLE (PURE) FOREST-1 FOREST-2 FOREST-3 PATH CLEARING FOREST-1>>

<GLOBAL IN-HOUSE-AROUND
  <LTABLE (PURE) LIVING-ROOM KITCHEN ATTIC KITCHEN>>

<GLOBAL ABOVE-GROUND
  <LTABLE (PURE) WEST-OF-HOUSE NORTH-OF-HOUSE EAST-OF-HOUSE SOUTH-OF-HOUSE
	  FOREST-1 FOREST-2 FOREST-3 PATH CLEARING GRATING-CLEARING
	  CANYON-VIEW>>

;"The GO routine must live here."

<ROUTINE GO ()
	<ENABLE <QUEUE I-FIGHT -1>>
	<QUEUE I-SWORD -1>
	<ENABLE <QUEUE I-THIEF -1>>
	<QUEUE I-CANDLES 40>
	<QUEUE I-LANTERN 200>
	<PUTP ,INFLATED-BOAT ,P?VTYPE ,NONLANDBIT>
	<PUT ,DEF1-RES 1 <REST ,DEF1 2>>
	<PUT ,DEF1-RES 2 <REST ,DEF1 4>>
	<PUT ,DEF2-RES 2 <REST ,DEF2B 2>>
	<PUT ,DEF2-RES 3 <REST ,DEF2B 4>>
	<PUT ,DEF3-RES 1 <REST ,DEF3A 2>>
	<PUT ,DEF3-RES 3 <REST ,DEF3B 2>>
	<SETG HERE ,WEST-OF-HOUSE>
	<THIS-IS-IT ,MAILBOX>
	<COND (<NOT <FSET? ,HERE ,TOUCHBIT>>
	       %<ITA <TITOLO-ZORK>>
	       <V-VERSION>
	       <CRLF>)>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<V-LOOK>
	<MAIN-LOOP>
	<AGAIN>>