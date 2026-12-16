"2DUNGEON for
		      Zork II: The Wizard of Frobozz
	(c) Copyright 1981, 1983 Infocom, Inc.  All Rights Reserved."

<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND CROSS>

<ROUTINE GO () 
	 <PUTB ,P-LEXV 0 59>
;"put interrupts on clock chain"
	 <ENABLE <QUEUE I-WIZARD 4>>
	 <QUEUE I-LANTERN 200>
;"clean up junk compiler can't do"
	 <PUTP ,BALLOON ,P?VTYPE ,NONLANDBIT>
	 <PUTP ,BUCKET ,P?VTYPE ,NONLANDBIT>
	 <PUTP ,SEWL ,P?SIZE ,P?EAST>
	 <PUTP ,SWWL ,P?SIZE ,P?WEST>
	 <PUTP ,SSWL ,P?SIZE ,P?SOUTH>
	 <PUTP ,SNWL ,P?SIZE ,P?NORTH>
;"set up and go"
	 <SETG LIT T>
	 <SETG WINNER ,ADVENTURER>
	 <SETG PLAYER ,ADVENTURER>
	 <SETG HERE ,INSIDE-BARROW>
	 <SETG P-IT-OBJECT <>>
	 <COND (<NOT <FSET? ,HERE ,TOUCHBIT>>
		%<ITA <TITOLO-ZORK>>
		<V-VERSION>
		<CRLF>)>
	 <MOVE ,WINNER ,HERE>
	 <V-LOOK>
	 <MAIN-LOOP>
	 <AGAIN>>

"SUBTITLE CONDITIONAL EXITS"

<GLOBAL SECRET-DOOR <>>
<GLOBAL GNOME-DOOR-FLAG <>>

"SUBTITLE GLOBAL OBJECTS"

<OBJECT STREAM
	(IN LOCAL-GLOBALS)
	(SYNONYM STREAM %<ITA TORRENTE RUSCELLO>)
	(ADJECTIVE FLOWING SMALL %<ITA PICCOLO>)
	(DESC %<TRAD "torrente" "stream">)
	(ACTION STREAM-FCN)
	(FLAGS NDESCBIT)>

<OBJECT CHASM
	(IN LOCAL-GLOBALS)
	(SYNONYM CHASM RAVINE %<ITA BARATRO ABISSO BURRONE>)
	(ADJECTIVE DEEP %<ITA PROFONDO>)
	(DESC %<TRAD "baratro" "chasm">)
	(ACTION CHASM-FCN)
	(FLAGS NDESCBIT)>

<OBJECT MOSS
	(IN LOCAL-GLOBALS)
	(SYNONYM MOSS MOSSES %<ITA MUSCHIO MUSCHI>)
	(ADJECTIVE GLOWING PHOSPHORESCENT %<ITA LUMINOSO LUMINOSI FOSFORESCENTE FOSFORESCENTI>)
	(DESC %<TRAD "muschi" "mosses">)
	(ACTION MOSS-FCN)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA PLURALBIT>)>

<OBJECT ROSE-BUSH
	(IN LOCAL-GLOBALS)
	(SYNONYM ROSES BUSH ARBOR %<ITA ROSE ROSETO CESPUGLIO PERGOLATO>)
	(ADJECTIVE ROSE)
	(DESC %<TRAD "rose" "roses">)
	(ACTION ROSE-BUSH-FCN)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT PLURALBIT>)>

<OBJECT BRIDGE
	(IN LOCAL-GLOBALS)
	(SYNONYM BRIDGE %<ITA PONTE>)
	(ADJECTIVE STONE WOODEN RICKETY %<ITA PIETRA LEGNO TRABALLANTE>)
	(DESC %<TRAD "ponte" "bridge">)
	(ACTION BRIDGE-FCN)
	(FLAGS NDESCBIT)>

<OBJECT TUNNEL
	(IN GLOBAL-OBJECTS)
	(SYNONYM PASSAGE TUNNEL CRAWLWAY %<ITA GALLERIA CUNICOLO PASSAGGIO>)
        (ADJECTIVE DARK SMOKY %<ITA BUIO BUIA FUMOSO FUMOSA>)
	(DESC "tunnel")
	(FLAGS NDESCBIT)
	(ACTION TUNNEL-OBJECT)>

<OBJECT EAST-WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE EAST EASTERN %<ITA EST ORIENTALE>)
	(DESC %<TRAD "parete est" "east wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT SOUTH-WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE SOUTH %<VERSION? (ZIP SOUTHE) (T SOUTHERN)> %<ITA SUD MERIDIONALE>) ;"only 6 chars count and southeast exists"
	(DESC %<TRAD "parete sud" "south wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT WEST-WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE WEST WESTERN %<ITA OVEST OCCIDENTALE>)
	(DESC %<TRAD "parete ovest" "west wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT NORTH-WALL
	(IN GLOBAL-OBJECTS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE NORTH %<VERSION? (ZIP NORTHE) (T NORTHERN)> %<ITA NORD SETTENTRIONALE>)	;"only six chars used..."
	(DESC %<TRAD "parete nord" "north wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT GLOBAL-WATER
	(IN LOCAL-GLOBALS)
	(SYNONYM WATER QUANTITY %<ITA ACQUA>)
	(DESC %<TRAD "acqua" "water">)
	(FLAGS DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-FCN)>

<OBJECT WISH
	(IN GLOBAL-OBJECTS)
	(SYNONYM WISH BLESS %<ITA DESIDERIO BENEDIZIONE>)
	(DESC %<TRAD "desiderio" "wish">)
	(FLAGS NDESCBIT)
	(ACTION WISH-FCN)>

<OBJECT WELL
        (IN LOCAL-GLOBALS)
	(SYNONYM WELL %<ITA POZZO>)
	(ADJECTIVE MAGIC %<ITA MAGICO>)
	(DESC %<TRAD "pozzo" "well">)
	(FLAGS NDESCBIT)
	(ACTION WELL-FCN)>

<OBJECT SEWL		
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE EAST EASTERN %<ITA EST ORIENTALE>)
	(DESC %<TRAD "parete est" "east wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(SIZE 0) ;",P?EAST"
	(ACTION SCOLWALL)>

<OBJECT SWWL
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE WEST WESTERN %<ITA OVEST OCCIDENTALE>)
	(DESC %<TRAD "parete ovest" "west wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(SIZE 0) ;"P?WEST"
	(ACTION SCOLWALL)>

<OBJECT SSWL
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE SOUTH %<VERSION? (ZIP SOUTHE) (T SOUTHERN)> %<ITA SUD MERIDIONALE>)
	(DESC %<TRAD "parete sud" "south wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(SIZE 0) ;"P?SOUTH"
	(ACTION SCOLWALL)>

<OBJECT SNWL
        (IN LOCAL-GLOBALS)
	(SYNONYM WALL %<ITA MURO PARETE>)
	(ADJECTIVE NORTH %<VERSION? (ZIP NORTHE) (T NORTHERN)> %<ITA NORD SETTENTRIONALE>)
	(DESC %<TRAD "parete nord" "north wall">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(SIZE 0) ;"P?NORTH"
	(ACTION SCOLWALL)>

\

"SUBTITLE ROOMS"

<ROOM INSIDE-BARROW
      (IN ROOMS)
      (LDESC
%<TRAD "Sei dentro un antico tumulo, nascosto nel cuore di una foresta oscura. All'estremità sud il tumulo si apre in una stretta galleria. In fondo si intravede un debole bagliore." "You are inside an ancient barrow hidden deep within a dark forest.
The barrow opens into a narrow tunnel at its southern end. You can
see a faint glow at the far end.">)
      (DESC %<TRAD "Dentro il tumulo" "Inside the Barrow">)
      (FLAGS RLANDBIT ONBIT)
      (SOUTH TO NARROW-TUNNEL)
      (OUT
%<TRAD "Forse non te lo ricordi, ma quando sei entrato la porta del tumulo si è chiusa alle tue spalle. Non c'è modo di uscire." "You may not recall, but when you entered, the door of the barrow
shut behind you. There is no way out.">)>

<ROOM NARROW-TUNNEL
      (IN ROOMS)
      (LDESC
%<TRAD "Sei all'estremità sud di una stretta galleria, dove questa si apre in un'ampia caverna. La caverna è debolmente illuminata dai muschi fosforescenti attaccati all'alto soffitto. Una gola profonda serpeggia attraverso la caverna, con un piccolo torrente sul fondo. Le pareti della gola sono ripide e friabili. Una passerella attraversa la gola verso sud." "You are standing at the southern end of a narrow tunnel where it opens
into a wide cavern. The cavern is dimly illuminated by phosphorescent
mosses clinging to its high ceiling. A deep ravine winds through the
cavern, with a small stream at the bottom. The walls of the ravine are
steep and crumbly. A foot bridge crosses the ravine to the south.">)
      (DESC %<TRAD "Galleria stretta" "Narrow Tunnel">)
      (FLAGS RLANDBIT ONBIT)
      (NORTH TO INSIDE-BARROW)
      (SOUTH TO FOOT-BRIDGE)
      (CROSS TO FOOT-BRIDGE)
      (DOWN %<TRAD "Appena cominci a scendere scivoli sulle rocce friabili e ti tiri indietro, evitando per un pelo una caduta fatale." "As you start down, you slip on the crumbling
rocks and pull back, narrowly averting a fatal fall.">)
      (GLOBAL BRIDGE CHASM STREAM MOSS)>

<ROOM FOOT-BRIDGE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una passerella di legno, rozza ma robusta, che attraversa una gola profonda. Il sentiero prosegue a nord e a sud." "You are standing on a crude but sturdy wooden foot bridge crossing a
deep ravine. The path runs north and south from here.">)
      (DESC %<TRAD "Passerella" "Foot Bridge">)
      (FLAGS RLANDBIT ONBIT)
      (NORTH TO NARROW-TUNNEL)
      (SOUTH TO GREAT-CAVERN)
      (DOWN %<TRAD "Il salto sarebbe fatale." "The drop would be fatal.">)
      (CROSS %<TRAD "Devi dire in che direzione." "You'll have to specify a direction.">)
      (GLOBAL BRIDGE CHASM)>

<ROOM GREAT-CAVERN
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è il centro della grande caverna, scavata nel calcare. Stalattiti e stalagmiti di ogni dimensione sono dappertutto. La stanza brilla della luce fioca dei muschi fosforescenti, e strane ombre si muovono tutt'intorno. Uno stretto sentiero serpeggia verso sud-ovest fra le stalagmiti, e un altro porta a nord-est." "This is the center of the great cavern, carved out of the limestone.
Stalactites and stalagmites of many sizes are everywhere. The room glows
with dim light provided by phosphorescent moss, and weird shadows move all
around you. A narrow path winds southwest among the stalagmites, and another
leads northeast.">)
      (DESC %<TRAD "Grande caverna" "Great Cavern">)
      (FLAGS RLANDBIT ONBIT)
      (NE TO FOOT-BRIDGE)
      (SW TO SHALLOW-FORD)
      (GLOBAL MOSS)
      (PSEUDO "STALAGMITE" STALA-PSEUDO "STALACTITE" STALA-PSEUDO %<ITA "STALATTITE" STALA-PSEUDO "STALAGMITI" STALA-PSEUDO "STALATTITI" STALA-PSEUDO>)>

<ROOM SHALLOW-FORD
      (IN ROOMS)
      (LDESC
%<TRAD "Sei al margine sud di una grande caverna. A sud, oltre un guado poco profondo, c'è una galleria buia che sembra essere stata un tempo allargata e levigata. A nord uno stretto sentiero serpeggia fra le stalagmiti. Una luce fioca rischiara la caverna." "You are at the southern edge of a great cavern. To the south across a
shallow ford is a dark tunnel which looks like it was once
enlarged and smoothed. To the north a narrow path winds among
stalagmites. Dim light illuminates the cavern.">)
      (DESC %<TRAD "Guado basso" "Shallow Ford">)
      (FLAGS RLANDBIT ONBIT)
      (NORTH TO GREAT-CAVERN)
      (SOUTH TO DARK-TUNNEL)
      (CROSS TO DARK-TUNNEL)
      (GLOBAL GLOBAL-WATER)>

<ROOM DARK-TUNNEL
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una galleria buia, con una luce fioca verso nord-est. La galleria è liscia ma polverosa, piena di ramoscelli e foglie: detriti che si fanno più fitti dove la galleria si divide in un ampio corridoio verso sud-ovest e in uno più stretto verso sud-est." "This is a dark tunnel with dim light to the northeast. The
tunnel is smooth but dusty and filled with twigs and leaves, debris
which becomes deeper as the tunnel branches into a wide corridor leading
southwest and a narrower one leading southeast.">)
      (DESC %<TRAD "Galleria buia" "Dark Tunnel">)
      (FLAGS RLANDBIT)
      (NE TO SHALLOW-FORD)
      (SE TO GARDEN-NORTH)
      (SW TO STREAM-PATH)>

"SUBTITLE GARDEN AREA"

<OBJECT GLOBAL-UNICORN
	(IN LOCAL-GLOBALS)
	(SYNONYM UNICORN %<ITA UNICORNO>)
	(DESC %<TRAD "unicorno" "unicorn">)
	(ADJECTIVE BEAUTIFUL WHITE %<ITA BELLO BIANCO>)
	(FLAGS ACTORBIT)
	(ACTION GLOBAL-UNICORN-FCN)>

<OBJECT UNICORN
	(SYNONYM UNICORN ANIMAL %<ITA UNICORNO ANIMALE>)
	(ADJECTIVE BEAUTIFUL WHITE %<ITA BELLO BIANCO>)
	(DESC %<TRAD "unicorno" "unicorn">)
	(LDESC %<TRAD "Qui c'è un bellissimo unicorno che bruca l'erba." "There is a beautiful unicorn here cropping grass.">)
	(FLAGS ACTORBIT TRYTAKEBIT OPENBIT CONTBIT)
	(ACTION UNICORN-FCN)>

<ROOM GARDEN-NORTH
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è l'estremità nord di un giardino all'italiana. Le siepi nascondono le pareti della caverna e, se non guardi in alto, sembra di essere all'aperto in una giornata nuvolosa. La luce viene da una grande distesa di muschi luminosi sulla volta della grotta. A nord c'è un varco nella siepe, quasi coperto dalla vegetazione. Un sentiero curatissimo porta a sud. Al centro di un'aiuola di rose c'è una piccola struttura aperta, dipinta di bianco. Sembra un gazebo." "This is the northern end of a formal garden. Hedges hide
the cavern walls, and if you don't look up, the illusion is of a cloudy
day outside. The light comes from a large growth of glowing mosses on the
roof of the cave. A break in the hedge is almost overgrown to the north.
A carefully manicured path leads south. In the center of a rosebed is a
small open structure, painted white. It appears to be a gazebo.">)
      (DESC %<TRAD "Giardino, lato nord" "North End of Garden">)
      (FLAGS RLANDBIT ONBIT)
      (IN TO GAZEBO-ROOM)
      (NORTH TO DARK-TUNNEL)
      (SOUTH TO FORMAL-GARDEN)
      (ACTION GARDEN-ROOM-FCN)
      (GLOBAL GLOBAL-UNICORN GAZEBO MOSS ROSE-BUSH)>

<ROOM GAZEBO-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un gazebo in mezzo a un giardino all'italiana. Qui è fresco e riposante. Al centro del gazebo c'è un tavolino da tè." "This is a gazebo in the midst of a formal garden. It is cool and
restful here. A tea table adorns the center of the gazebo.">)
      (DESC %<TRAD "Gazebo" "Gazebo">)
      (FLAGS RLANDBIT ONBIT)
      (OUT TO GARDEN-NORTH)
      (GLOBAL GLOBAL-UNICORN GAZEBO)>

<ROOM FORMAL-GARDEN
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è la parte centrale di un giardino all'italiana. Le siepi nascondono le pareti della caverna e una luce fioca arriva dai muschi, molto in alto. Il sentiero è di piccoli sassi bianchi frantumati e serpeggia da sud a nord fra cespugli e aiuole. A nord si vede una piccola struttura. A sud ci sono cespugli dalle forme bizzarre. A ovest c'è un piccolo varco nelle siepi." "This is the middle part of a formal garden. Hedges hide the cavern
walls and a dim illumination comes from mosses far above.
The path is of small crushed white stones. It winds among bushes and
flower beds from south to north. To the north a small structure
can be seen. To the south are peculiarly shaped bushes.
There is a small gap in the hedges to the west.">)
      (DESC %<TRAD "Giardino all'italiana" "Formal Garden">)
      (FLAGS RLANDBIT ONBIT)
      (WEST TO STREAM-PATH)
      (NORTH TO GARDEN-NORTH)
      (SOUTH TO TOPIARY-ROOM)
      (ACTION GARDEN-ROOM-FCN)
      (GLOBAL GLOBAL-UNICORN MOSS)>

<ROOM TOPIARY-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è l'estremità sud di un giardino all'italiana. Le siepi nascondono le pareti della caverna e i muschi danno una luce fioca. Siepi e cespugli dalle forme fantastiche sono disposti con precisione geometrica. Non vengono potati da un pezzo, ma nelle loro forme si distinguono delle creature: un drago, un unicorno, un grande serpente, un enorme cane deforme e diverse figure umane. Sul lato ovest del giardino il sentiero passa sotto un pergolato di rose ed entra in una galleria." "This is the southern end of a formal garden. Hedges hide the cavern
walls and mosses provide dim illumination. Fantastically shaped hedges
and bushes are arrayed with geometric precision. They have not recently
been clipped, but you can discern creatures in the shapes of the bushes:
There is a dragon, a unicorn, a great serpent, a huge misshapen dog, and
several human figures. On the west side of the garden the path
leads through a rose arbor into a tunnel.">)
      (DESC %<TRAD "Siepi scolpite" "Topiary">)
      (FLAGS RLANDBIT ONBIT)
      (WEST TO CAROUSEL-ROOM)
      (NORTH TO FORMAL-GARDEN)
      (ACTION GARDEN-ROOM-FCN)
      (GLOBAL GLOBAL-UNICORN MOSS ROSE-BUSH)>

<OBJECT HEDGES
	(IN TOPIARY-ROOM)
	(DESC %<TRAD "siepe" "hedge">)
	(SYNONYM HEDGE HEDGES %<ITA SIEPE SIEPI>)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION HEDGES-F)>

<ROUTINE HEDGES-F ()
	 <COND (<VERB? EXAMINE>
		<TELL
%<TRAD "Le siepi hanno la forma di vari animali: cani, serpenti, draghi e simili, e guardarle mette un vago disagio." "The hedges are shaped like various animals: dogs, serpents, dragons, and
the like, and they are vaguely troubling to look at."> CR>)>>

<ROOM STREAM-PATH
      (IN ROOMS)
      (LDESC
%<TRAD "Il sentiero segue il bordo sud di una gola profonda e va verso nord-est. Una galleria va a sud-ovest, restringendosi fino a diventare un cunicolo piuttosto angusto. Da quella parte si sente un debole ronzio. A est c'è un arco in rovina soffocato dalla vegetazione." "The path follows the south edge of a deep ravine and heads northeast.
A tunnel heads southwest, narrowing to a rather tight crawl. A
faint whirring sound can be heard in that direction. On the east is a
ruined archway choked with vegetation.">)
	(DESC %<TRAD "Sentiero lungo il torrente" "Path Near Stream">)
	(FLAGS RLANDBIT)
	(EAST TO FORMAL-GARDEN)
	(NE TO DARK-TUNNEL)
	(SW TO CAROUSEL-ROOM)
	(WEST TO MARBLE-HALL IF SECRET-DOOR)
	(DOWN %<TRAD "La gola è profondissima. Non ce la faresti mai." "The ravine is extremely deep. You would never make it.">)
	(GLOBAL BRIDGE CHASM STREAM)>

<ROOM MARBLE-HALL
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è un salone a volta di marmo pregiato. A nord il salone finisce di colpo su un guado del torrente, dove il marmo è crepato e spezzato: forse è stata un'alluvione, o un crollo della grotta. A sud il salone si apre su una grande stanza, da cui arriva un ronzio piuttosto fastidioso." "This is an arched hall of fine marble. The hall stops abruptly
to the north at a ford across a stream, where the marble is cracked and
broken. Perhaps a flood or collapse of the cave was responsible. To
the south the hall opens into a large room. There is rather annoying
whirring sound coming from that room.">)
      (DESC %<TRAD "Salone di marmo" "Marble Hall">)
      (FLAGS RLANDBIT)
      (EAST TO STREAM-PATH IF SECRET-DOOR ELSE %<TRAD "Lì c'è un muro." "That's a wall there.">)
      (NORTH TO DEEP-FORD)
      (SOUTH TO CAROUSEL-ROOM)
      (GLOBAL STREAM)>

<ROOM DEEP-FORD
      (IN ROOMS)
      (LDESC
%<TRAD "Stai guadando il torrente in un punto profondo ma non impossibile. L'acqua è gelida. Le pareti della gola salgono a est e a ovest. Lungo la parete nord della gola corre una piccola sporgenza. A sud c'è l'ingresso di un salone ben costruito, anche se un po' in rovina." "You are fording the stream at a deep but not impossible spot. The
water is very cold. The walls of the ravine rise to east and west.
There is a small ledge along the north wall of the ravine. To the south
is the entrance to a well-constructed but somewhat ruined hall.">)
      (DESC %<TRAD "Guado profondo" "Deep Ford">)
      (FLAGS RLANDBIT)
      (NORTH TO RAVINE-LEDGE)
      (UP TO RAVINE-LEDGE)
      (SOUTH TO MARBLE-HALL)
      (EAST
%<TRAD "Il torrente si fa subito più profondo, e saggiamente torni indietro prima di annegare." "The stream deepens rapidly, and you wisely return before drowning.">)
      (WEST
%<TRAD "Ti accorgi che la sporgenza qui sopra sarebbe una strada più asciutta per andare a ovest." "You notice that the ledge above would be a drier route west.">)
      (GLOBAL GLOBAL-WATER CHASM STREAM)>

<ROOM RAVINE-LEDGE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei su una stretta sporgenza vicino al fondo di una gola profonda. La sporgenza prosegue verso ovest. Si può tentare un'arrampicata rischiosa fino a un'altra minuscola sporgenza più in alto. Scendendo un breve tratto di parete si arriva al torrente." "You are on a narrow ledge near the bottom of a deep ravine. The ledge
continues to the west. A precarious climb up to another tiny ledge is
possible. A short scramble down the rock face leads
to a stream.">)
      (DESC %<TRAD "Sporgenza nella gola" "Ledge in Ravine">)
      (FLAGS RLANDBIT)
      (UP TO TINY-ROOM)
      (SOUTH TO DEEP-FORD)
      (WEST TO LEDGE-TUNNEL)
      (DOWN TO DEEP-FORD)
      (GLOBAL CHASM)>

<ROOM LEDGE-TUNNEL
      (IN ROOMS)
      (LDESC
%<TRAD "Qui finisce una sporgenza che arriva da est, e una galleria si inoltra a nord nella parete. Nell'aria tiepida della galleria c'è uno strano odore di fumo." "A ledge from the east ends here, and a tunnel leads north into the wall.
There is a rather odd smokey odor in the warm air of the tunnel.">)
      (DESC %<TRAD "Fine della sporgenza" "End of Ledge">)
      (FLAGS RLANDBIT)
      (EAST TO RAVINE-LEDGE)
      (IN TO DRAGON-ROOM)
      (NORTH TO DRAGON-ROOM)
      (DOWN %<TRAD "Laggiù ci sono un sacco di rocce appuntite." "There are a lot of sharp rocks down there.">)>

<ROOM DRAGON-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "La stanza è una grande caverna piena di pietre spezzate. Le pareti sono annerite dal fuoco e sul pavimento ci sono graffi profondi. C'è un forte odore secco di fuliggine. Un sentiero lastricato arriva da un ampio passaggio a ovest, attraversa la stanza e prosegue a sud su un enorme ponte di pietra. A est si vede una piccola crepa. Una galleria buia e fumosa porta a nord." "The room is a large cavern full of broken stone. The walls are
scorched and there are deep scratches on the floor. A sooty dry smell
is very strong here. A paved path winds from a large passage to the
west, through the room, and across a huge stone bridge
to the south. To the east a small crack is visible. A dark and
smokey tunnel leads north.">)
      (DESC %<TRAD "Stanza del drago" "Dragon Room">)
      (FLAGS RLANDBIT)
      (EAST TO LEDGE-TUNNEL)
      (NORTH TO DRAGON-LAIR
	IF ICE-MELTED ELSE %<TRAD "Il drago ti soffia contro e ti sbarra la strada." "The dragon hisses at you and blocks your way.">)
      (IN TO DRAGON-LAIR
        IF ICE-MELTED ELSE %<TRAD "Il drago ti soffia contro e ti sbarra la strada." "The dragon hisses at you and blocks your way.">)
      (WEST TO FRESCO-ROOM)
      (SOUTH TO STONE-BRIDGE)
      (CROSS TO STONE-BRIDGE)
      (GLOBAL BRIDGE)>

<ROOM DRAGON-LAIR
      (IN ROOMS)
      (LDESC
%<TRAD "Sei nella tana del drago, dove le pareti di roccia sono segnate dalle fiamme. Una porta annerita dà a sud." "You are in the dragon's lair, where the rock walls are scarred by flame.
A blackened doorway leads to the south.">)
      (DESC %<TRAD "Tana del drago" "Dragon's Lair">)
      (FLAGS RLANDBIT)
      (SOUTH TO DRAGON-ROOM)
      (OUT TO DRAGON-ROOM)>

<OBJECT CHEST
	(IN DRAGON-LAIR)
	(SYNONYM CHEST TRUNK %<ITA BAULE CASSA FORZIERE>)
	(ADJECTIVE WOODEN OLD ROTTEN %<ITA LEGNO VECCHIO MARCIO>)
	(DESC %<TRAD "baule di legno marcio" "rotten wooden chest">)
	(FDESC
%<TRAD "In un angolo, fra i detriti, c'è un vecchio baule di legno marcio." "A rotten old wooden chest is in one corner among the debris.">)
	(FLAGS CONTBIT TAKEBIT)
	(ACTION CHEST-FCN)
	(CAPACITY 40)
	(SIZE 40)>

<OBJECT STATUETTE
	(IN CHEST)
	(SYNONYM TREASURE STATUETTE DRAGON %<ITA STATUETTA DRAGO TESORO>)
	(ADJECTIVE GOLD %<ITA ORO>)
	(DESC %<TRAD "statuetta di drago d'oro" "golden dragon statuette">)
	(FDESC
%<TRAD "Adagiata nel baule c'è una statuetta di drago in oro lavorato." "Nestled in the chest is a wrought gold statuette of a dragon.">)
	(FLAGS STAGGERED TAKEBIT %<ITA FEMBIT>)
	(VALUE 20)>

<OBJECT DRAGON
	(IN DRAGON-ROOM)
	(SYNONYM DRAGON SMAUG WORM %<ITA DRAGO>)
	(ADJECTIVE RED HUGE %<ITA ROSSO ENORME>)
	(DESC %<TRAD "enorme drago rosso" "huge red dragon">)
	(LDESC
%<TRAD "Un enorme drago rosso è sdraiato sulle rocce e ti osserva." "A huge red dragon is lying on the rocks here, watching.">)
	(FDESC
%<TRAD "Un enorme drago rosso è sdraiato qui e blocca l'ingresso di una galleria che porta a nord. Dalle narici e fra i denti gli escono volute di fumo." "A huge red dragon is lying here, blocking the entrance to a tunnel
leading north. Smoke curls from his nostrils and out between his
teeth.">)
	(FLAGS ACTORBIT)
	(ACTION DRAGON-FCN)>

<OBJECT DEAD-DRAGON
	(SYNONYM DRAGON SMAUG WORM %<ITA DRAGO CARCASSA>)
	(ADJECTIVE RED HUGE DEAD %<ITA ROSSO ENORME MORTO>)
	(DESC %<TRAD "enorme drago morto" "huge dead dragon">)
	(LDESC
%<TRAD "Un enorme drago morto giace qui e sbarra per metà il torrente." "A huge dead dragon is lying half blocking the stream.">)
	(SIZE 400)>

<OBJECT GLOBAL-PRINCESS
	(IN GLOBAL-OBJECTS)
	(SYNONYM PRINCESS WOMAN LADY %<ITA PRINCIPESSA DONNA DAMA RAGAZZA>)
	(ADJECTIVE BEAUTIFUL YOUNG %<ITA BELLA GIOVANE>)
	(DESC %<TRAD "bella principessa" "beautiful princess">)
	(FLAGS ACTORBIT %<ITA FEMBIT>)
	(ACTION PRINCESS-FCN)>

<OBJECT PRINCESS
	(IN DRAGON-LAIR)
	(SYNONYM PRINCESS WOMAN LADY %<ITA PRINCIPESSA DONNA DAMA RAGAZZA>)
	(ADJECTIVE BEAUTIFUL YOUNG %<ITA BELLA GIOVANE>)
	(DESC %<TRAD "bella principessa" "beautiful princess">)
	(LDESC
%<TRAD "Una bella ragazza, con un abito sporco e sbrindellato, siede su una roccia nell'angolo. Ha i capelli arruffati e non si accorge di te: sembra quasi in trance." "A beautiful young woman, wearing a dirty and bedraggled gown, sits
on a rock in the corner. Her hair is unkempt and she is oblivious to
your presence, almost in a trance.">)
	(FLAGS ACTORBIT %<ITA FEMBIT>)
	(ACTION PRINCESS-FCN)>

<ROOM FRESCO-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Un sentiero attraversa da est a ovest una stanza decorata con splendidi affreschi: qualcuno combatte draghi e salva fanciulle. Chi sia, è difficile dirlo: proprio quelle parti degli affreschi sono annerite e crepate da un calore intenso." "A path leads east-west through a room decorated with beautiful frescoes
of someone battling dragons and rescuing fair maidens. It is hard
to tell who is doing this as those parts of the
frescoes have been blackened and cracked by intense heat.">)
      (DESC %<TRAD "Stanza degli affreschi" "Fresco Room">)
      (FLAGS RLANDBIT)
      (EAST TO DRAGON-ROOM)
      (WEST TO BANK-ENTRANCE)>

<ROOM STONE-BRIDGE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei a metà di un ponte di pietra in rovina, ma ancora imponente, sopra un baratro profondo. Molto più in basso scorre l'acqua. Un sentiero lastricato porta a nord in un grande spazio aperto. A sud il sentiero entra in una galleria piena di nebbia." "This is the middle of a ruined but still impressive stone bridge
spanning a deep chasm. Water flows far beneath. A paved path leads
north into a large open space. To the south, the path leads into a misty
tunnel.">)
      (DESC %<TRAD "Ponte di pietra" "Stone Bridge">)
      (FLAGS RLANDBIT)
      (NORTH TO DRAGON-ROOM)
      (SOUTH TO COOL-ROOM)
      (DOWN %<TRAD "È un bel salto." "It's a long way down.">)
      (CROSS %<TRAD "Devi dire in che direzione." "You'll have to specify a direction.">)
      (GLOBAL BRIDGE CHASM)>

<ROOM COOL-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "La stanza è fresca e umida. L'aria è nebbiosa. Un sentiero tortuoso che arriva da sud-est qui si divide: verso un ampio ponte di pietra a nord e verso una stretta galleria a ovest. È proprio da quest'ultima che sembrano venire la nebbia e il freddo." "The room is cool and damp. The air is misty. A twisty path from the
southeast splits here toward a wide northerly stone bridge, and a narrow
westerly tunnel. It is from the latter
that the mist and chill seem to originate.">)
      (DESC %<TRAD "Stanza fresca" "Cool Room">)
      (FLAGS RLANDBIT)
      (SE TO CAROUSEL-ROOM)
      (NORTH TO STONE-BRIDGE)
      (WEST TO GLACIER-ROOM)
      (CROSS TO STONE-BRIDGE)
      (GLOBAL BRIDGE)>

<ROOM GLACIER-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Stanza del ghiaccio" "Ice Room">)
      (FLAGS RLANDBIT)
      (EAST TO COOL-ROOM)
      (WEST TO LAVA-ROOM
       IF ICE-MELTED ELSE %<TRAD "Non hai nemmeno una piccozza." "You don't even have an ice-pick.">)
      (UP TO LAVA-TUBE)
      (ACTION GLACIER-ROOM-FCN)>

<ROOM LAVA-TUBE
      (IN ROOMS)
      (LDESC
%<TRAD "Sei in uno stretto camino di lava solidificata. Sale per almeno un'altra trentina di metri e scende fino a una grande stanza molto più in basso. A sud si apre una grande crepa, probabilmente dovuta a uno spostamento degli strati di roccia." "You are in a tight chimney of solidified lava. It extends up at
least another hundred feet and down to a large room far below. A large
crack opens to the south, probably the result of a shift
in the rock strata.">)
      (DESC %<TRAD "Condotto lavico" "Lava Tube">)
      (FLAGS RLANDBIT)
      (DOWN TO GLACIER-ROOM)
      (UP TO VOLCANO-VIEW)
      (SOUTH TO COBWEBBY-CORRIDOR)
      (PSEUDO "CRACK" LT-CRACK-PSEUDO %<ITA "CREPA" LT-CRACK-PSEUDO "FESSURA" LT-CRACK-PSEUDO>)>

<ROUTINE LT-CRACK-PSEUDO ()
	 <COND (<VERB? BOARD THROUGH>
		<DO-WALK ,P?SOUTH>
		<RTRUE>)
	       (T <CC-CRACK-PSEUDO>)>>

<ROOM COBWEBBY-CORRIDOR
      (IN ROOMS)
      (LDESC
%<TRAD "Un corridoio tortuoso è pieno di ragnatele. Alcune sono rotte e la polvere sul pavimento è smossa. Le curve vanno, nel complesso, da nord-est a sud-ovest. Sul lato nord di una curva, in alto, c'è una stretta crepa." "A winding corridor is filled with cobwebs. Some
are broken and the dust on the floor is disturbed. The trend of the
twists and turns is northeast to southwest. On the north side of one
twist, high up, is a narrow crack.">)
      (DESC %<TRAD "Corridoio delle ragnatele" "Cobwebby Corridor">)
      (FLAGS RLANDBIT)
      (IN TO LAVA-TUBE)
      (UP TO LAVA-TUBE)
      (NORTH TO LAVA-TUBE)
      (NE TO CAROUSEL-ROOM)
      (SW TO GUARDIAN-ROOM)
      (DOWN TO GUARDIAN-ROOM)
      (PSEUDO "CRACK" CC-CRACK-PSEUDO %<ITA "CREPA" CC-CRACK-PSEUDO "FESSURA" CC-CRACK-PSEUDO>)>

<ROUTINE CC-CRACK-PSEUDO ()
	 <COND (<VERB? THROUGH BOARD>
		<DO-WALK ,P?NORTH>
		<RTRUE>)
	       (T
		<TELL
%<TRAD "La crepa è abbastanza larga. Dovresti riuscire a entrarci." "The crack is fairly wide. You should be able to get into it."> CR>)>>

<OBJECT WIZ-DOOR
	(IN LOCAL-GLOBALS)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE COBWEBBED WOODEN OAK %<ITA RAGNATELE QUERCIA LEGNO>)
	(DESC %<TRAD "porta coperta di ragnatele" "door partly covered in cobwebs">)
	(FLAGS DOORBIT CONTBIT %<ITA FEMBIT>)
	(ACTION WIZ-DOOR-FCN)>

<ROOM ROOM-8
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è una piccola camera scavata nella roccia, in fondo a un breve cunicolo. Sulla parete è inciso rozzamente il numero «8»." "This is a small chamber carved out of the rock at the end of a short crawl.
On the wall is crudely chiseled the number \"8\".">)
      (DESC %<TRAD "Stanza 8" "Room 8">)
      (FLAGS RLANDBIT)
      (EAST TO CAROUSEL-ROOM)>

<ROOM MENHIR-ROOM
      (IN ROOMS)
      (DESC %<TRAD "Stanza del menhir" "Menhir Room">)
      (LDESC " ")
      (FLAGS RLANDBIT)
      (NORTH TO CAROUSEL-ROOM)
      (SW TO KENNEL
       IF MENHIR-POSITION
        ELSE %<TRAD "Stai cercando di attraversare un'enorme roccia." "You are trying to walk through an enormous rock.">)
      (SOUTH TO STAIRWAY-TOP)
      (ACTION MENHIR-ROOM-FCN)
      (GLOBAL MENHIR)>

<OBJECT GLOBAL-MENHIR
	(IN LOCAL-GLOBALS)
	(SYNONYM MENHIR ROCK STONE %<ITA MENHIR MASSO PIETRA ROCCIA MONOLITE>)
	(ADJECTIVE HUGE HEAVY ENORMOUS %<ITA ENORME PESANTE GIGANTESCO>)
	(FLAGS NDESCBIT READBIT)
	(ACTION GLOBAL-MENHIR-F)
	(DESC %<TRAD "enorme menhir" "enormous menhir">)>

<ROUTINE GLOBAL-MENHIR-F ()
	 <TELL %<TRAD "Non è qui." "It's not here."> CR>>

<OBJECT MENHIR
	(IN LOCAL-GLOBALS)
	(SYNONYM MENHIR ROCK STONE F %<ITA MENHIR MASSO PIETRA ROCCIA MONOLITE>)
	(ADJECTIVE HUGE HEAVY ENORMOUS %<ITA ENORME PESANTE GIGANTESCO>)
	(FLAGS NDESCBIT READBIT TURNBIT)
	(DESC %<TRAD "enorme menhir" "enormous menhir">)
	(ACTION MENHIR-FCN)>

<ROOM KENNEL
      (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza sembra un vecchio canile per un cane molto grosso (alcune delle ossa andrebbero bene per un dinosauro). A quanto pare non viene usata da molto tempo: la polvere è piuttosto spessa dappertutto. L'unica uscita è a nord-est." "This room looks like it was once a kennel for a very large dog (some of
the bones would fit a dinosaur). It apparently hasn't been used for a
long time, as the dust is fairly thick all over. The only
exit is northeast.">)
      (DESC %<TRAD "Canile" "Kennel">)
      (FLAGS RLANDBIT)
      (NE TO MENHIR-ROOM
       IF MENHIR-POSITION
        ELSE %<TRAD "Stai cercando di attraversare un'enorme roccia." "You are trying to walk through an enormous rock.">)
      (OUT TO MENHIR-ROOM
       IF MENHIR-POSITION
        ELSE %<TRAD "Stai cercando di attraversare un'enorme roccia." "You are trying to walk through an enormous rock.">)
      (GLOBAL MENHIR)>

<OBJECT COLLAR
	(IN KENNEL)
	(SYNONYM COLLAR TREASURE %<ITA COLLARE TESORO>)
	(ADJECTIVE HUGE GIANT DOG %<ITA ENORME GIGANTE GIGANTESCO CANE>)
	(FDESC
%<TRAD "Fra i detriti c'è un gigantesco collare da cane, grande abbastanza per tre cani della taglia di un rinoceronte." "A gigantic dog collar, large enough for three rhinoceros-sized dogs, is
lying amidst the debris.">)
	(DESC %<TRAD "gigantesco collare da cane" "gigantic dog collar">)
	(FLAGS STAGGERED TAKEBIT)
	(ACTION COLLAR-FCN)
	(VALUE 15)>

\

"SUBTITLE DIAMOND MAZE"

<OBJECT BAT
	(SYNONYM CLUB BAT %<ITA CLAVA MAZZA BASTONE>)
	(ADJECTIVE WOODEN BASEBALL %<ITA LEGNO BASEBALL>)
	(FDESC
%<TRAD "Per terra, vicino alla finestra a forma di diamante, c'è una lunga clava di legno. Stranamente, l'estremità più grossa è bruciacchiata." "A long wooden club lies on the ground near the diamond-shaped window.
The club is curiously burned at the thick end.">)
	(DESC %<TRAD "clava di legno" "wooden club">)
	(FLAGS INVISIBLE TAKEBIT WEAPONBIT READBIT BURNBIT %<ITA FEMBIT>)
	(TEXT
%<TRAD "Nel legno è marchiata a fuoco la scritta «Babe Testapiatta»." "The words \"Babe Flathead\" are burned into the wood.">)>

<ROOM STAIRWAY-TOP
      (IN ROOMS)
      (LDESC
%<TRAD "Una scalinata di marmo scende nell'oscurità e un passaggio porta a nord." "A marble stairway leads down into the gloom and a passage leads north.">)
      (DESC %<TRAD "Scalinata" "Stairway">)
      (FLAGS RLANDBIT)
      (DOWN TO DIAMOND-5)
      (NORTH TO MENHIR-ROOM)
      (GLOBAL STAIRS)>

<ROOM DIAMOND-1
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (SE TO DIAMOND-5)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-2
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (SOUTH TO DIAMOND-5)
      (SE TO DIAMOND-6)
      (SW TO DIAMOND-4)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-3
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (SW TO DIAMOND-5)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-4
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (NE TO DIAMOND-2)
      (SE TO DIAMOND-8)
      (EAST TO DIAMOND-5)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-5
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (NW TO DIAMOND-1)
      (NORTH TO DIAMOND-2)
      (NE TO DIAMOND-3)
      (WEST TO DIAMOND-4)
      (EAST TO DIAMOND-6)
      (SW TO DIAMOND-7)
      (SOUTH TO DIAMOND-8)
      (SE TO DIAMOND-9)
      (DOWN TO CERBERUS-ROOM)
      (UP TO STAIRWAY-TOP)
      (ACTION DIAMOND-MOTION)
      (GLOBAL STAIRS DWINDOW)>

<ROOM DIAMOND-6
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (WEST TO DIAMOND-5)
      (NW TO DIAMOND-2)
      (SW TO DIAMOND-8)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-7
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (NE TO DIAMOND-5)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-8
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (NORTH TO DIAMOND-5)
      (NW TO DIAMOND-4)
      (NE TO DIAMOND-6)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<ROOM DIAMOND-9
      (IN ROOMS)
      (DESC
%<TRAD "Stanza dagli angoli strani" "Oddly-angled Room">)
      (LDESC
%<TRAD "Una piccola stanza con pareti dagli angoli strani e passaggi in tutte le direzioni." "A small room with oddly angled walls and passages in all directions.">)
      (FLAGS RLANDBIT)
      (NW TO DIAMOND-5)
      (ACTION DIAMOND-MOTION)
      (GLOBAL DWINDOW)>

<OBJECT DWINDOW
	(IN LOCAL-GLOBALS)
	(SYNONYM WINDOW %<ITA FINESTRA>)
	(ADJECTIVE GLOWING DIAMOND %<ITA LUMINOSA DIAMANTE ROMBO>)
	(DESC %<TRAD "finestra a forma di diamante" "diamond shaped window">)
	(ACTION DWINDOW-FCN)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT>)>

<ROOM CERBERUS-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è l'ingresso di un'enorme cripta, o tomba. Una scalinata di marmo sale da un arco d'ingresso." "This is the entrance to a huge crypt or tomb. A marble stairway leads
up from a gateway arch.">)
      (DESC %<TRAD "Stanza di Cerbero" "Cerberus Room">)
      (FLAGS RLANDBIT)
      (EAST TO CRYPT-ANTEROOM
       IF CERBERUS-LEASHED ELSE %<TRAD "L'enorme cane cerca di morderti, ringhiando." "The huge dog snaps nastily at you.">)
      (IN TO CRYPT-ANTEROOM
       IF CERBERUS-LEASHED ELSE %<TRAD "L'enorme cane cerca di morderti, ringhiando." "The huge dog snaps nastily at you.">)
      (UP TO DIAMOND-5)
      (VALUE 10)
      (GLOBAL STAIRS)
      (PSEUDO "TOMB" TOMB-PSEUDO "CRYPT" TOMB-PSEUDO %<ITA "TOMBA" TOMB-PSEUDO "CRIPTA" TOMB-PSEUDO>)>

<OBJECT GLOBAL-CERBERUS
	(IN LOCAL-GLOBALS)
	(SYNONYM CERBERUS DOG HOUND MONSTER %<ITA CERBERO CANE MASTINO MOSTRO>)
	(ADJECTIVE HUGE GIANT THREE HEADED %<ITA ENORME GIGANTE TRE TRICEFALO>)
	(ACTION GLOBAL-CERBERUS-F)
	(DESC %<TRAD "cane a tre teste" "three-headed dog">)>

<ROUTINE GLOBAL-CERBERUS-F ()
	 <TELL %<TRAD "Non è qui." "He's not here."> CR>>

<OBJECT CERBERUS
	(IN CERBERUS-ROOM)
	(SYNONYM CERBERUS DOG HOUND MONSTER %<ITA CERBERO CANE MASTINO MOSTRO>)
	(ADJECTIVE HUGE GIANT THREE HEADED %<ITA ENORME GIGANTE TRE TRICEFALO>)
	(DESC %<TRAD "cane a tre teste" "three-headed dog">)
	(LDESC
%<TRAD "All'ingresso c'è di guardia un cane dall'aria feroce. È più o meno un cane come tutti gli altri, solo che ha tre teste ed è grande come un elefante." "There is a vicious-looking dog guarding the entrance. It is more or
less your usual dog, except that it has three heads and is the size of
an elephant.">)
	(FLAGS ACTORBIT OPENBIT CONTBIT)
	(ACTION CERBERUS-FCN)>

<ROOM CRYPT-ANTEROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Anticamera della cripta" "Crypt Anteroom">)
      (FLAGS RLANDBIT)
      (IN TO CRYPT-ROOM IF CRYPT-DOOR IS OPEN)
      (SOUTH TO CRYPT-ROOM IF CRYPT-DOOR IS OPEN)
      (WEST TO CERBERUS-ROOM)
      (ACTION CRYPT-ANTEROOM-FCN)
      (GLOBAL CRYPT-DOOR)
      (VALUE 3)>

<ROOM CRYPT-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Cripta" "Crypt">)
      (FLAGS RLANDBIT)
      (NORTH TO CRYPT-ANTEROOM IF CRYPT-DOOR IS OPEN)
      (SOUTH TO ZORK3 IF DIM-DOOR-FLAG)
      (GLOBAL CRYPT-DOOR DIM-DOOR)
      (ACTION CRYPT-ROOM-FCN)
      (VALUE 2)>

<OBJECT HEADS
	(IN CRYPT-ROOM)
	(SYNONYM HEADS HEAD POLE POLES %<ITA TESTE TESTA PALI PALO>)
        (DESC %<TRAD "teste sui pali" "set of poled heads">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION HEAD-FCN)>

<OBJECT CRYPT
	(IN CRYPT-ROOM)
	(SYNONYM TOMB CRYPT GRAVE %<ITA CRIPTA TOMBA SEPOLCRO>)
	(ADJECTIVE MARBLE %<ITA MARMO>)
	(DESC %<TRAD "cripta di marmo" "marble crypt">)
	(FLAGS NDESCBIT READBIT %<ITA FEMBIT>)
	(ACTION CRYPT-OBJECT)
	(TEXT
%<TRAD "«Qui giacciono i Testapiatta, le cui teste furono infilzate sui pali dal Signore del Sotterraneo per la loro sorprendente mancanza di gusto.»" "\"Here lie the Flatheads, whose heads were placed on poles by the
Keeper of the Dungeon for amazing untastefulness.\"">)>

<OBJECT CRYPT-DOOR
	(IN LOCAL-GLOBALS)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE CRYPT NORTH %<ITA CRIPTA NORD>)
	(DESC %<TRAD "porta della cripta" "crypt door">)
	(FLAGS DOORBIT CONTBIT %<ITA FEMBIT>)
	(ACTION CRYPT-DOOR-FCN)>

<OBJECT DIM-DOOR
	(IN LOCAL-GLOBALS)
	(SYNONYM DOOR LETTER %<ITA PORTA LETTERA>)
	(ADJECTIVE F DIMLY SOUTH SECRET %<ITA SUD SEGRETA>)
	(DESC %<TRAD "porta segreta" "secret door">)
	(FLAGS DOORBIT CONTBIT INVISIBLE %<ITA FEMBIT>)
	(ACTION DIM-DOOR-FCN)>

<ROOM ZORK3
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Pianerottolo" "Landing">)
      (FLAGS RLANDBIT ONBIT)
      (ACTION ZORK3-FCN)>

\

"SUBTITLE WIZARD'S WORKSHOP"

<ROOM GUARDIAN-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Stanza sorvegliata" "Guarded Room">)
      (FLAGS RLANDBIT)
      (NORTH TO COBWEBBY-CORRIDOR)
      (SOUTH TO WIZARDS-WORKSHOP
       IF WIZ-DOOR IS OPEN)
      (IN TO WIZARDS-WORKSHOP
       IF WIZ-DOOR IS OPEN)
      (ACTION GUARDIAN-ROOM-FCN)
      (GLOBAL WIZ-DOOR)>

<OBJECT DOOR-KEEPER
	(IN GUARDIAN-ROOM)
	(SYNONYM KEEPER GUARDIAN LIZARD HEAD %<ITA LUCERTOLA GUARDIANO CUSTODE TESTA>)
	(ADJECTIVE NASTY %<ITA BRUTTA CATTIVA>)
	(DESC %<TRAD "lucertola" "lizard">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION DOOR-KEEPER-FCN)>

<ROOM WIZARDS-WORKSHOP
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è il laboratorio dello Stregone di Frobozz." "This is the workshop of the Wizard of Frobozz.">)
      (DESC %<TRAD "Laboratorio dello Stregone" "Wizard's Workshop">)
      (FLAGS RLANDBIT)
      (NORTH TO GUARDIAN-ROOM IF WIZ-DOOR IS OPEN)
      (OUT TO GUARDIAN-ROOM IF WIZ-DOOR IS OPEN)
      (WEST TO WORKBENCH-ROOM)
      (SOUTH TO TROPHY-ROOM)
      (ACTION WORKSHOP-FCN)
      (VALUE 10)
      (GLOBAL WIZ-DOOR)>

<ROOM WORKBENCH-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è la stanza di lavoro dello Stregone. Un corridoio prosegue a est e a ovest, e a sud c'è una stanza più grande. Alle pareti ci sono molti scaffali e rastrelliere, ma a dominare la stanza è il banco da lavoro dello Stregone, di legno scuro e pesante rinforzato col ferro. Il banco è macchiato da anni di uso e solcato da tagli profondi, come se ci fosse stato imprigionato sopra un enorme animale con gli artigli. Ci sono bruciature e perfino appunti scritti con una calligrafia minuta e contorta. Sul banco sono sparsi molti oggetti arcani: alambicchi, mortaio e pestello, coltellini di varie misure, strani ritagli di pergamena, candele di cera e molto altro. Al centro di uno spazio relativamente sgombro sono fissati tre supporti, di rubino, di zaffiro e di diamante, disposti a triangolo." "This room is the Wizard's workroom. A hall continues east and west,
and a larger room lies to the south. There are many shelves and racks
on the walls, but the Wizard's workbench dominates the room. It is made
of dark, heavy wood bound with iron. The workbench is stained from many
years of use, and is deeply gouged as though some huge clawed animal was
imprisoned on it. There are burn marks and even notes written in a crabbed
hand. Many arcane items are scattered about the bench; alembics, mortar
and pestle, small knives of various sizes, odd scraps of vellum, wax
candles, and much more. In the center of a relatively clear area of the
bench are affixed three stands - ruby, sapphire, and diamond - which form
a triangle.">)
      (DESC %<TRAD "Stanza di lavoro dello Stregone" "Wizard's Workroom">)
      (FLAGS RLANDBIT ONBIT)
      (EAST TO WIZARDS-WORKSHOP)
      (SOUTH TO PENTAGRAM-ROOM)
      (WEST TO AQUARIUM-ROOM)
      (PSEUDO "MORTAR" ARCANA-PSEUDO "PESTLE" ARCANA-PSEUDO %<ITA "MORTAIO" ARCANA-PSEUDO "PESTELLO" ARCANA-PSEUDO>)>

<OBJECT ARCANA
	(IN WORKBENCH-ROOM)
	(SYNONYM ALEMBIC VELLUM CANDLES KNIVES %<ITA ALAMBICCO PERGAMENA PERGAMENE CANDELE COLTELLI>)
        (ADJECTIVE WAX SMALL %<ITA CERA PICCOLI PICCOLE>)
	(DESC %<TRAD "oggetto arcano" "arcane item">)
	(FLAGS NDESCBIT TRYTAKEBIT)
	(ACTION ARCANA-PSEUDO)>

<OBJECT WORKBENCH
	(IN WORKBENCH-ROOM)
	(SYNONYM WORKBENCH BENCH TABLE %<ITA BANCO TAVOLO>)
	(ADJECTIVE WORK HEAVY WOODEN WIZARD %<ITA LAVORO PESANTE LEGNO STREGONE>)
	(DESC %<TRAD "banco da lavoro dello Stregone" "Wizard's workbench">)
	(CAPACITY 200)
	(FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)>

<OBJECT STAND-1
	(IN WORKBENCH)
	(SYNONYM STAND STANDS %<ITA SUPPORTO SUPPORTI>)
	(ADJECTIVE CRYSTAL RUBY %<ITA CRISTALLO RUBINO>)
	(DESC %<TRAD "supporto di rubino" "ruby stand">)
	(FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
	(CAPACITY 10)
	(ACTION STAND-FCN)>

<OBJECT STAND-2
	(IN WORKBENCH)
	(SYNONYM STAND STANDS %<ITA SUPPORTO SUPPORTI>)
	(ADJECTIVE CRYSTAL SAPPHIRE %<ITA CRISTALLO ZAFFIRO>)
	(DESC %<TRAD "supporto di zaffiro" "sapphire stand">)
	(FLAGS NDESCBIT SURFACEBIT OPENBIT CONTBIT)
	(CAPACITY 10)
	(ACTION STAND-FCN)>

<OBJECT STAND-3
	(IN WORKBENCH)
	(SYNONYM STAND STANDS %<ITA SUPPORTO SUPPORTI>)
	(ADJECTIVE DIAMOND CRYSTAL %<ITA DIAMANTE CRISTALLO>)
	(DESC %<TRAD "supporto di diamante" "diamond stand">)
	(FLAGS NDESCBIT SURFACEBIT OPENBIT CONTBIT)
	(CAPACITY 10)
	(ACTION STAND-FCN)>

<OBJECT STAND-4
	(SYNONYM STAND STANDS %<ITA SUPPORTO SUPPORTI>)
	(ADJECTIVE OBSIDIAN BLACK CRYSTAL STRANGE %<ITA OSSIDIANA NERO CRISTALLO STRANO>)
	(DESC %<TRAD "supporto di ossidiana nera" "black obsidian stand">)
	(FLAGS SURFACEBIT CONTBIT OPENBIT)
	(SIZE 5)
	(CAPACITY 10)
	(ACTION STAND-FCN)>

<OBJECT PALANTIR-4
	(IN STAND-4)
	(SYNONYM SPHERE BALL PALANTIR %<ITA SFERA PALLA>)
	(ADJECTIVE CRYSTAL STRANGE BLACK %<ITA CRISTALLO STRANO STRANA NERO NERA>)
	(DESC %<TRAD "palantir nero" "black crystal sphere">)
	(FLAGS STAGGERED TAKEBIT TRANSBIT)
	(ACTION PALANTIR)
	(LDESC %<TRAD "Qui c'è uno strano palantir nero." "There is a strange black sphere here.">)
	(VALUE 30)
	(SIZE 10)>

<ROOM TROPHY-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Questa è la sala dei trofei dello Stregone, piena di cimeli di ogni genere. Su una parete è appeso il diploma di D. T. (Dottore in Taumaturgia) dello Stregone, conseguito al Politecnico GIS. Diverse vecchie bacchette magiche sono appese a una rastrelliera. Una raccolta di spade spuntate e scheggiate testimonia la fine di molti avventurieri temerari. Piccole bottiglie contengono homunculi scartati (alcuni conservati sotto spirito). Su un trespolo c'è un gufo impagliato." "This is the Wizard's trophy room, filled with memorabilia of various
sorts. On one wall is the Wizard's D. T. (Doctor of Thaumaturgy) degree
from GUE Tech. Several old magic wands are mounted on a wand rack. A
collection of dull and nicked swords testify to the fate of many
foolhardy adventurers. Small bottles contain discarded homunculi (a few
preserved in alcohol). There is a stuffed owl on a perch.">)
      (DESC %<TRAD "Sala dei trofei" "Trophy Room">)
      (FLAGS RLANDBIT)
      (NORTH TO WIZARDS-WORKSHOP)
      (PSEUDO
       "OWL" TROPHY-PSEUDO
       "HOMUNCULI" TROPHY-PSEUDO %<ITA "GUFO" TROPHY-PSEUDO "CIVETTA" TROPHY-PSEUDO>)>

<OBJECT DEGREE
	(IN TROPHY-ROOM)
	(SYNONYM DEGREE DIPLOMA %<ITA DIPLOMA LAUREA>)
	(DESC %<TRAD "diploma" "degree">)
	(FLAGS NDESCBIT TRYTAKEBIT READBIT)
	(ACTION TROPHY-PSEUDO)
	(TEXT
%<TRAD "Il testo è in una lingua sconosciuta. L'unica cosa che si capisce è un riferimento a «spedire la copertina di una bustina di fiammiferi»." "The text is in some obscure tongue. All that can be made out is
a reference to \"sending in a matchbook cover.\"">)>

<OBJECT WANDS
	(IN TROPHY-ROOM)
	(SYNONYM WANDS WAND RACK SET %<ITA BACCHETTE BACCHETTA RASTRELLIERA SERIE>)
        (ADJECTIVE WORN USED %<ITA CONSUMATE USATE>)
	(DESC %<TRAD "bacchette usate" "set of used wands">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION TROPHY-PSEUDO)>

<OBJECT TROPHY-SWORD
	(IN TROPHY-ROOM)
	(SYNONYM SWORD SWORDS %<ITA SPADA SPADE>)
        (ADJECTIVE DULL NICKED %<ITA SPUNTATE SCHEGGIATE>)
	(DESC %<TRAD "spade scheggiate" "nicked swords">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION TROPHY-PSEUDO)>

<OBJECT TROPHY-BOTTLES
	(IN TROPHY-ROOM)
	(SYNONYM BOTTLE %<ITA BOTTIGLIA BOTTIGLIE BOTTIGLIETTE>)
        (ADJECTIVE SMALL %<ITA PICCOLE>)
	(DESC %<TRAD "bottigliette" "small bottles">)
	(FLAGS NDESCBIT TRYTAKEBIT %<ITA FEMBIT PLURALBIT>)
	(ACTION TROPHY-PSEUDO)>

<OBJECT WARNING-LABEL
	(IN TROPHY-ROOM)
	(SYNONYM LABEL %<ITA ETICHETTA AVVISO>)
	(ADJECTIVE WARNING %<ITA AVVERTENZA>)
	(DESC %<TRAD "etichetta di avvertenza" "warning label">)
	(LDESC %<TRAD "Alla parete è attaccata un'etichetta scritta a mano." "A hand-lettered label is affixed to the wall.">)
	(FLAGS READBIT %<ITA FEMBIT>)
	(TEXT
%<TRAD "Attenzione!| | Gli oggetti esposti in questa stanza sono proprietà del potente Stregone di Frobozz (io) e sono il frutto di molti anni di diligente lavoro e studio. Chi tocca qualcosa se ne pentirà.| | (firmato)| Frobozz|" "Warning!|
|
The exhibits in this room are the property of the mighty Wizard of
Frobozz (me), and are the fruits of diligent labor and study over
many years. He who touches anything will regret it.|
|
(signed)|
Frobozz|">)>

<OBJECT GLOBAL-WIZARD-CASE
	%<ITA (FLAGS FEMBIT)>
	(IN LOCAL-GLOBALS)
	(SYNONYM CASE CABINET %<ITA TECA VETRINA ARMADIO>)
	(ADJECTIVE TROPHY WIZARD %<ITA TROFEI STREGONE>)
	(DESC %<TRAD "teca dei trofei dello Stregone" "Wizard's trophy cabinet">)
	(ACTION WIZARD-CASE-FCN)>

<OBJECT WIZARD-CASE
	(IN TROPHY-ROOM)
	(SYNONYM CASE CABINET %<ITA TECA VETRINA ARMADIO>)
	(ADJECTIVE TROPHY WIZARD %<ITA TROFEI STREGONE>)
	(DESC %<TRAD "teca dei trofei dello Stregone" "Wizard's trophy cabinet">)
	(FLAGS CONTBIT TRANSBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Nella parete è incassata una teca dei trofei riccamente decorata." "Imbedded in the wall is an ornate trophy cabinet.">)
	(ACTION WIZARD-CASE-FCN)
	(CAPACITY 1000)>

<OBJECT BROKEN-CASE
	(SYNONYM CASE CABINET %<ITA TECA VETRINA ARMADIO>)
	(ADJECTIVE BROKEN TROPHY WIZARD %<ITA ROTTA FRANTUMATA TROFEI STREGONE>)
	(DESC %<TRAD "teca dei trofei in frantumi" "smashed trophy cabinet">)
	(FLAGS CONTBIT OPENBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "I frammenti di una teca dei trofei in frantumi sono sparsi per la stanza." "Shards of a smashed trophy case litter the room.">)>

<ROOM PENTAGRAM-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "In questa stanza, tracciato sul pavimento col gesso nero, c'è un grande pentacolo. Al centro c'è un cerchio nero." "In this room, inscribed on the floor, is a great pentagram drawn with
black chalk. In its center is a black circle.">)
      (DESC %<TRAD "Stanza del pentacolo" "Pentagram Room">)
      (FLAGS RLANDBIT ONBIT)
      (NORTH TO WORKBENCH-ROOM)
      (GLOBAL GLOBAL-MENHIR GLOBAL-CERBERUS GLOBAL-WIZARD-CASE)>

<OBJECT PENTAGRAM
	(IN PENTAGRAM-ROOM)
	(SYNONYM PENTAGRAM STAR CIRCLE %<ITA PENTACOLO PENTAGRAMMA STELLA CERCHIO>)
	(ADJECTIVE GREAT CHALK BLACK %<ITA GRANDE GESSO NERO>)
	(DESC %<TRAD "pentacolo" "pentagram">)
	(FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
	(CAPACITY 200)
	(ACTION PENTAGRAM-FCN)>

<ROOM AQUARIUM-ROOM
      (IN ROOMS)
      (LDESC
%<TRAD "Qui un corridoio buio svolta. A sud c'è una stanza buia, a est una luce intermittente." "Here a dark hallway turns a corner. To the south is a dark room, to
the east is fitful light.">)
      (DESC %<TRAD "Stanza dell'acquario" "Aquarium Room">)
      (FLAGS RLANDBIT ONBIT)
      (EAST TO WORKBENCH-ROOM)
      (IN TO IN-AQUARIUM)
      (SOUTH TO WIZARDS-QUARTERS)>

<OBJECT AQUARIUM
	(IN AQUARIUM-ROOM)
	(SYNONYM AQUARIUM GLASS %<ITA ACQUARIO VETRO VASCA>)
	(ADJECTIVE HUGE %<ITA ENORME>)
	(DESC %<TRAD "acquario" "aquarium">)
	(LDESC %<TRAD "Un enorme acquario occupa la metà nord della stanza." "Filling the northern half of the room is a huge aquarium.">)
	(FLAGS OPENBIT CONTBIT)
	(CAPACITY 200)
	(ACTION AQUARIUM-FCN)>

<OBJECT PALANTIR-3
	(IN IN-AQUARIUM)
	(SYNONYM PALANTIR SPHERE %<ITA SFERA PALLA>)
	(ADJECTIVE CRYSTAL WHITE CLEAR %<ITA CRISTALLO BIANCO BIANCA TRASPARENTE LIMPIDO LIMPIDA>)
	(DESC %<TRAD "palantir trasparente" "clear crystal sphere">)
	(LDESC %<TRAD "Nella sabbia c'è un palantir trasparente." "There is a clear crystal sphere lying in the sand.">)
	(FLAGS STAGGERED TAKEBIT NDESCBIT TRANSBIT)
	(ACTION PALANTIR)
	(VALUE 20)>

<OBJECT SERPENT
	(IN AQUARIUM)
	(SYNONYM SERPENT SNAKE %<ITA SERPENTE SERPENTELLO>)
	(ADJECTIVE BABY SEA %<ITA PICCOLO CUCCIOLO MARINO>)
	(DESC %<TRAD "piccolo serpente marino" "baby sea serpent">)
	(LDESC %<TRAD "Nell'acquario nuota un piccolo serpente marino." "There is a baby sea serpent swimming in the aquarium.">)
	(FLAGS ACTORBIT)
	(ACTION SERPENT-FCN)>

<OBJECT DEAD-SERPENT
	(SYNONYM SERPENT SNAKE %<ITA SERPENTE SERPENTELLO>)
	(ADJECTIVE DEAD BABY SEA %<ITA MORTO PICCOLO MARINO>)
	(DESC %<TRAD "serpente marino morto" "dead sea serpent">)
	(LDESC %<TRAD "Qui c'è un serpente marino morto, tutto raggomitolato." "There is a dead sea serpent in a heap here.">)
	(FLAGS TAKEBIT)
	(ACTION DEAD-SERPENT-FCN)
	(SIZE 400)>

<ROOM IN-AQUARIUM
      (IN ROOMS)
      (LDESC
%<TRAD "Il pavimento sembra di sabbia, ma è difficile vedere altro." "The floor here seems to be made of sand, but it is hard to see anything
else.">)
      (DESC %<TRAD "Stanza torbida" "Murky Room">)
      (FLAGS RLANDBIT ONBIT)
      (OUT TO AQUARIUM-ROOM)
      (ACTION IN-AQUARIUM-FCN)>

<ROOM WIZARDS-QUARTERS
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Alloggi dello Stregone" "Wizard's Quarters">)
      (FLAGS RLANDBIT)
      (NORTH TO AQUARIUM-ROOM)
      (ACTION WIZARD-QUARTERS-FCN)>

<ROOM CAROUSEL-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Stanza della giostra" "Carousel Room">)
      (FLAGS RLANDBIT)
      (NORTH TO MARBLE-HALL)
      (NE TO STREAM-PATH)
      (EAST TO TOPIARY-ROOM)
      (SE TO RIDDLE-ROOM)
      (SOUTH TO MENHIR-ROOM)
      (SW TO COBWEBBY-CORRIDOR)
      (WEST TO ROOM-8)
      (NW TO COOL-ROOM)
      (ACTION CAROUSEL-ROOM-FCN)>

; "SUBTITLE ROOMS FROM OLD ZORK"

<ROOM RIDDLE-ROOM
       (IN ROOMS)
       (LDESC " ")
       (DESC %<TRAD "Stanza dell'indovinello" "Riddle Room">)
       (DOWN TO CAROUSEL-ROOM)
       (NW TO CAROUSEL-ROOM)
       (EAST TO PEARL-ROOM IF RIDDLE-DOOR IS OPEN)
       (FLAGS RLANDBIT)
       (ACTION RIDDLE-ROOM-FCN)
       (PSEUDO "RIDDLE" RIDDLE-PSEUDO %<ITA "INDOVINELLO" RIDDLE-PSEUDO>)>

<OBJECT RIDDLE-DOOR
	(IN RIDDLE-ROOM)
	(DESC %<TRAD "porta di pietra" "stone door">)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE GREAT STONE %<ITA GRANDE PIETRA>)
	(FLAGS DOORBIT CONTBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION RIDDLE-DOOR-FCN)>

<ROOM PEARL-ROOM
        (IN ROOMS)
	(LDESC
%<TRAD "Questo era un ripostiglio delle scope. Le uscite sono a est e a ovest." "This is a former broom closet. The exits are to the east and west.">)
        (DESC %<TRAD "Stanza della perla" "Pearl Room">)
       	(EAST TO WELL-BOTTOM)
	(WEST TO RIDDLE-ROOM)
	(FLAGS RLANDBIT)>

\

;"SUBTITLE VOLCANO AREA"

<ROOM VOLCANO-BOTTOM
        (IN ROOMS)
       (LDESC
%<TRAD "Sei sul fondo di un grande vulcano spento. In alto, molto sopra di te, la luce entra dal cono del vulcano. L'unica uscita è a nord." "You are at the bottom of a large dormant volcano. High above you
light enters from the cone of the volcano. The only exit is to the north.">)
       (DESC %<TRAD "Fondo del vulcano" "Volcano Bottom">)
       (NORTH TO LAVA-ROOM)
       (FLAGS RLANDBIT NONLANDBIT)>

<ROOM VAIR-1
        (IN ROOMS)
       (LDESC
%<TRAD "Sei una trentina di metri sopra il fondo del vulcano. Da qui si vede bene la cima." "You are about one hundred feet above the bottom of the volcano. The
top of the volcano is clearly visible here.">)
       (DESC %<TRAD "Cuore del vulcano" "Volcano Core">)
       (FLAGS NONLANDBIT NWALLBIT )>

<ROOM VAIR-2
        (IN ROOMS)
       (LDESC
%<TRAD "Sei una sessantina di metri sopra il fondo del vulcano. In alto incombe l'orlo del cratere. Sul lato ovest c'è una piccola sporgenza." "You are about two hundred feet above the volcano floor. Looming
above is the rim of the volcano. There is a small ledge on the west
side.">)
       (DESC %<TRAD "Vulcano presso la sporgenza piccola" "Volcano Near Small Ledge">)
       (WEST TO LEDGE-1)
       (LAND TO LEDGE-1)
       (FLAGS NONLANDBIT NWALLBIT )>

<ROOM VAIR-3
        (IN ROOMS)
       (LDESC
%<TRAD "Sei molto in alto sopra il fondo del vulcano. L'orlo del cratere sembra molto stretto e ci sei vicinissimo. A est c'è quello che sembra un belvedere, troppo stretto per atterrarci." "You are high above the floor of the volcano. The rim of the volcano
looks very narrow and you are very near it. To the
east is what appears to be a viewing ledge, too thin to land on.">)
       (DESC %<TRAD "Vulcano presso il belvedere" "Volcano by Viewing Ledge">)
       (FLAGS NONLANDBIT NWALLBIT )>

<ROOM VAIR-4
       (IN ROOMS)
       (LDESC
%<TRAD "Sei vicino all'orlo del vulcano. Sopra di te c'è il cielo aperto. A ovest c'è un punto dove atterrare, su un'ampia sporgenza." "You are near the rim of the volcano. Above you it is open to the sky.
To the west, there is a place to land on a wide ledge.">)
       (DESC %<TRAD "Vulcano presso la sporgenza larga" "Volcano Near Wide Ledge">)
       (LAND TO LEDGE-2)
       (WEST TO LEDGE-2)
       (FLAGS NONLANDBIT NWALLBIT )>

<ROOM LEDGE-1
       (IN ROOMS)
       (LDESC
%<TRAD "Sei su una stretta sporgenza dentro un vecchio vulcano spento, più o meno a metà strada fra il fondo e l'orlo. C'è un'uscita a sud." "You are on a narrow ledge within an old dormant volcano. This ledge is
about halfway between the floor below and the rim above. There is an exit
to the south.">)
       (DESC %<TRAD "Sporgenza stretta" "Narrow Ledge">)
       (DOWN %<TRAD "Io da qui non salterei." "I wouldn't jump from here.">)
       (WEST TO VOLCANO-BOTTOM IF GNOME-DOOR-FLAG)
       (SOUTH TO LIBRARY)
       (FLAGS RLANDBIT NONLANDBIT)>

<ROOM LIBRARY
       (IN ROOMS)
       (LDESC
%<TRAD "Questa doveva essere una grande biblioteca, probabilmente della famiglia reale. Tutti gli scaffali sono stati rosicchiati e ridotti a pezzi da gnomi poco amichevoli. A nord c'è un'uscita." "This must have been a large library, probably for the royal family. All
of the shelves have been gnawed to pieces by unfriendly gnomes. To the
north is an exit.">)
       (DESC %<TRAD "Biblioteca" "Library">)
       (NORTH TO LEDGE-1)
       (OUT TO LEDGE-1)
       (FLAGS RLANDBIT)>

<ROOM VOLCANO-VIEW
       (IN ROOMS)
       (LDESC
%<TRAD "Sei su una sporgenza a metà di un grande vulcano. Sotto di te si vede il fondo del vulcano, sopra l'orlo del cratere. Sull'altro lato del vulcano si vedono un paio di sporgenze; sembra che questa si trovi a un'altezza intermedia fra quelle. L'uscita da questa stanza è a est." "You are on a ledge in the middle of a large volcano. Below you
the volcano bottom can be seen and above is the rim of the volcano.
A couple of ledges can be seen on the other side of the volcano;
it appears that this ledge is intermediate in elevation between
those on the other side. The exit from this room is to the east.">)
       (DESC %<TRAD "Vista sul vulcano" "Volcano View">)
       (DOWN %<TRAD "Io non ci proverei." "I wouldn't try that.">)
       (CROSS %<TRAD "È impossibile coprire questa distanza." "It is impossible to cross this distance.">)
       (EAST TO LAVA-TUBE)
       (FLAGS RLANDBIT)>

<ROOM LEDGE-2
       (IN ROOMS)
       (LDESC " ")
       (DESC %<TRAD "Sporgenza larga" "Wide Ledge">)
       (DOWN %<TRAD "È un bel salto." "It's a long way down.">)
       (WEST TO VOLCANO-BOTTOM IF GNOME-DOOR-FLAG)
       (SOUTH TO SAFE-ROOM)
       (ACTION LEDGE-FCN)
       (FLAGS RLANDBIT NONLANDBIT)>

<ROOM SAFE-ROOM
       (IN ROOMS)
       (LDESC " ")
       (DESC %<TRAD "Stanza polverosa" "Dusty Room">)
       (NORTH TO LEDGE-2)
       (ACTION SAFE-ROOM-FCN)
       (FLAGS RLANDBIT ONBIT)>

<ROOM LAVA-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una piccola stanza, le cui pareti sono formate da un'antica colata di lava. Ci sono uscite a est e a sud." "This is a small room, whose walls are formed by an old lava flow.
There are exits here to the east and the south.">)
       (DESC %<TRAD "Stanza della lava" "Lava Room">)
       (SOUTH TO VOLCANO-BOTTOM)
       (EAST TO GLACIER-ROOM)
       (FLAGS RLANDBIT)>

<GLOBAL BLOC VOLCANO-BOTTOM>

\

"SUBTITLE ALICE IN WONDERLAND"

<ROOM MAGNET-ROOM
       (IN ROOMS)
       (LDESC " ")
       (DESC %<TRAD "Stanza bassa" "Low Room">)
       (NORTH PER MAGNET-ROOM-EXIT)
       (SOUTH PER MAGNET-ROOM-EXIT)
       (WEST PER MAGNET-ROOM-EXIT)
       (NE PER MAGNET-ROOM-EXIT)
       (NW PER MAGNET-ROOM-EXIT)
       (SW PER MAGNET-ROOM-EXIT)
       (SE PER MAGNET-ROOM-EXIT)
       (EAST PER MAGNET-ROOM-EXIT)
       (OUT PER MAGNET-ROOM-EXIT)
       (ACTION MAGNET-ROOM-FCN)
       (FLAGS RLANDBIT ONBIT)>

<ROOM MACHINE-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una grande stanza piena di macchinari pesanti di ogni tipo, che ronzano rumorosamente. C'è odore di resistenze bruciate. Lungo una parete ci sono tre pulsanti: uno rotondo, uno triangolare e uno quadrato. Naturalmente sopra i pulsanti ci sono istruzioni scritte in EBCDIC. Sopra tutti i pulsanti, un grande cartello in italiano dice:| «PERICOLO -- ALTA TENSIONE»| Ci sono uscite a ovest e a sud." "This is a large room full of assorted heavy machinery, whirring noisily.
The room smells of burned resistors. Along one wall are three buttons
which are, respectively, round, triangular, and square. Naturally,
above these buttons are instructions written in EBCDIC. A large sign
in English above all the buttons says|
       \"DANGER -- HIGH VOLTAGE\"|
There are exits to the west and the south.">)
       (DESC %<TRAD "Sala macchine" "Machine Room">)
       (WEST TO MAGNET-ROOM)
       (SOUTH TO CAGE-ROOM)
       (FLAGS RLANDBIT ONBIT)>

<ROOM CAGE-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questo è uno sgabuzzino sudicio accanto a una stanza più grande, a nord. Su una parete sono scolpite queste parole:| | Protetto dalla| FROBOZZ| Società Magica d'Allarmi| (Ciao, brigante!)|| Però qui di briganti non se ne vedono." "This is a dingy closet adjacent to a larger room to the north.
Chiselled into a wall are these words:|
|
     Protected by|
       FROBOZZ|
 Magic Alarm Company|
  (Hello, footpad!)||
There doesn't seem to be any footpad here, however.">)
       (DESC %<TRAD "Sgabuzzino sudicio" "Dingy Closet">)
       (OUT TO MACHINE-ROOM)
       (NORTH TO MACHINE-ROOM)
       (FLAGS ONBIT RLANDBIT)>

<ROOM IN-CAGE
       (IN ROOMS)
       (LDESC %<TRAD "Sei intrappolato in una solida gabbia d'acciaio." "You are trapped inside a solid steel cage.">)
       (DESC %<TRAD "Gabbia" "Cage">)
       (ACTION IN-CAGE-FCN)
       (FLAGS RLANDBIT NWALLBIT ONBIT)>

<ROOM WELL-TOP
       (IN ROOMS)
       (LDESC
%<TRAD "Sei in cima al pozzo. Ben fatto, anzi: ben pozzo. Sulla parete del pozzo ci sono delle incisioni. Sul pavimento, all'ingresso di una stanza a est, c'è una piccola crepa, ma si scavalca facilmente." "You are at the top of the well. Well done. There are etchings on
the side of the well. There is a small crack across the floor at the
entrance to a room on the east, but it can be crossed easily.">)
       (DESC %<TRAD "Cima del pozzo" "Top of Well">)
       (EAST TO TEA-ROOM)
       (DOWN %<TRAD "È un bel salto!" "It's a long way down!">)
       (FLAGS RLANDBIT NONLANDBIT)
       (VALUE 10)
       (GLOBAL WELL)
       (PSEUDO "CRACK" CRACK-PSEUDO %<ITA "CREPA" CRACK-PSEUDO "FESSURA" CRACK-PSEUDO>)>

<ROUTINE CRACK-PSEUDO ()
	 <COND (<VERB? EXAMINE>
		<TELL
%<TRAD "È una piccola crepa (come promesso) senza niente di interessante." "It is a small crack (as advertised) with no redeeming value."> CR>)>>

<ROOM WELL-BOTTOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una stanza circolare e umida, con le pareti di mattoni e malta. Il soffitto non si vede, ma sulle pareti sembrano esserci delle incisioni. A ovest c'è un passaggio." "This is a damp circular room, whose walls are made of brick and
mortar. The roof of this room is not visible, but there appear to be
some etchings on the walls. There is a passageway to the west.">)
       (DESC %<TRAD "Stanza circolare" "Circular Room">)
       (WEST TO PEARL-ROOM)
       (UP %<TRAD "Sulle pareti non ci si arrampica." "The walls cannot be climbed.">)
       (FLAGS RLANDBIT NONLANDBIT)
       (GLOBAL WELL)>

<ROOM TEA-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una piccola stanza con un grande tavolo oblungo, senza dubbio apparecchiato per il tè del pomeriggio. Dagli oggetti sul tavolo si capisce che chi lo usava era davvero matto. Nell'angolo est della stanza c'è un piccolo buco (alto non più di dieci centimetri). Ci sono passaggi verso ovest e verso nord-ovest." "This is a small room containing a large oblong table, no doubt set
for afternoon tea. It is clear from the
objects on the table that the users were indeed mad. In the eastern
corner of the room is a small hole (no more than four inches high).
There are passageways leading away to the west and the northwest.">)
       (DESC %<TRAD "Sala da tè" "Tea Room">)
       (EAST %<TRAD "Lì dentro ci passerebbe solo un topo." "Only a mouse could get in there.">)
       (WEST TO WELL-TOP)
       (NW TO MAGNET-ROOM)
       (FLAGS RLANDBIT ONBIT)
       (PSEUDO "HOLE" ALICE-HOLE %<ITA "BUCO" ALICE-HOLE "FORO" ALICE-HOLE>)>

<ROUTINE ALICE-HOLE ()
	 <COND (<VERB? EXAMINE>
		<TELL %<TRAD "Il buco è piccolissimo. Non riusciresti mai a entrarci." "The hole is very small. You could never enter it."> CR>)
	       (<VERB? LOOK-INSIDE>
		<TELL %<TRAD "Da qui non vedi cosa c'è oltre il buco." "You can't see what's beyond the hole from here."> CR>)
	       (<AND <VERB? PUT> <EQUAL? ,PRSI ,PSEUDO-OBJECT>>
		<TELL %<TRAD "Nel buco non ci passa." "It doesn't fit through the hole."> CR>)>>

<ROOM POSTS-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una stanza enorme. Al centro quattro pali di legno delimitano un'area rettangolare, sopra la quale c'è quello che sembra un tetto di legno. In effetti tutti gli oggetti in questa stanza sembrano di dimensioni anormali. A est c'è un passaggio. A ovest e a nord-ovest si aprono grandi voragini." "This is an enormous room, in the center of which are four wooden
posts delineating a rectangular area, above which is what appears to
be a wooden roof. In fact, all objects in this room appear to be
abnormally large. To the east is a passageway. There are large gaping
chasms to the west and northwest.">)
       (DESC %<TRAD "Stanza dei pali" "Posts Room">)
       (NW %<TRAD "Una grande voragine ti sbarra la strada." "A great chasm blocks your way.">)
       (EAST TO POOL-ROOM)
       (WEST %<TRAD "Una grande voragine ti sbarra la strada." "A great chasm blocks your way.">)
       (DOWN %<TRAD "Una grande voragine ti sbarra la strada." "A great chasm blocks your way.">)
       (FLAGS RLANDBIT ONBIT)
       (ACTION POSTS-ROOM-FCN)
       (GLOBAL CHASM)>

<ROOM POOL-ROOM
       (IN ROOMS)
       (LDESC
%<TRAD "Questa è una grande stanza con metà del pavimento più in basso. Da una grossa falla nel soffitto scende acqua salata. L'unica uscita è a ovest." "This is a large room, one half of which is depressed. Salty water flows
from a large leak in the ceiling. The only exit is to the west.">)
       (DESC %<TRAD "Stanza della pozza" "Pool Room">)
       (OUT TO POSTS-ROOM)
       (WEST TO POSTS-ROOM)
       (FLAGS RLANDBIT)>

\

; "SUBTITLE BANK OF ZORK"

<ROOM BANK-ENTRANCE
      (IN ROOMS)
      (LDESC
%<TRAD "Questo è l'atrio della Banca di Zork, il più grande istituto bancario del Grande Impero Sotterraneo. Una storia parziale della banca si trova in «Le vite dei dodici Testapiatta», nel capitolo su J. Pierpont Testapiatta. Una storia più dettagliata (anche se meno obiettiva) si trova nella scandalosa autobiografia di Testapiatta, «Io sono ricco e tu no - Tiè!». Quasi tutto il mobilio è stato devastato da saccheggiatori di passaggio. Restano solo due cartelli negli angoli nord-ovest e nord-est della stanza, che dicono:| | <-- SALE CONSULTAZIONE -->| | L'uscita (sfarzosa ma di buon gusto) è a est." "This is the entrance hall of the Bank of Zork, the largest
banking institution of the Great Underground Empire. A partial
account of its history is in \"The Lives of the Twelve Flatheads,\" in
the chapter on J. Pierpont Flathead. A more detailed history (albeit
less objective) may be found in Flathead's outrageous autobiography
\"I'm Rich and You Aren't - So There!\".
Most of the furniture has been ravaged by passing scavengers. All
that remains are two signs at the northwest and northeast corners of
the room, which say:|
|
    <--  VIEWING ROOMS  -->|
|
The way out (ornate but tasteful) is to the east.
">)
      (DESC %<TRAD "Ingresso della banca" "Bank Entrance">)
      (NW TO TELLER-WEST)
      (NE TO TELLER-EAST)
      (EAST TO FRESCO-ROOM)
      (FLAGS RLANDBIT)>

<ROOM TELLER-WEST
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Sportello ovest" "West Teller's Room">)
      (NORTH TO VIEWING-WEST)
      (SOUTH TO BANK-ENTRANCE)
      (WEST TO DEPOSITORY)
      (ACTION TELLER-ROOM)
      (FLAGS RLANDBIT)>

<ROOM TELLER-EAST
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Sportello est" "East Teller's Room">)
      (NORTH TO VIEWING-EAST)
      (SOUTH TO BANK-ENTRANCE)
      (EAST TO DEPOSITORY)
      (ACTION TELLER-ROOM)
      (FLAGS RLANDBIT)>

<ROOM VIEWING-WEST
      (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza serviva ai titolari delle cassette di sicurezza per esaminarne il contenuto. Sulla parete nord c'è un cartello che dice:| | «Restate qui mentre l'impiegato vi porta la cassetta di sicurezza. Quando avete finito lasciate la cassetta ed uscite a sud. Le cassette di sicurezza non possono essere portate fuori da questa stanza!| | Grazie per aver scelto la Banca di Zork!»" "This room was used by holders of safety deposit boxes to view
their contents. On the north side of the room is a sign which says:|
|
\"Remain here while the teller retrieves your safety deposit box.
When you are finished, leave the box, and exit to the south.
Safety deposit boxes cannot be removed from this room!|
|
Thank You for Banking at the Zork!\"
">)
      (DESC %<TRAD "Sala consultazione ovest" "West Viewing Room">)
      (SOUTH TO BANK-ENTRANCE)
      (FLAGS RLANDBIT)
      (GLOBAL SEWL SWWL SNWL SSWL)>

<ROOM VIEWING-EAST
      (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza serviva ai titolari delle cassette di sicurezza per esaminarne il contenuto. Sulla parete nord c'è un cartello che dice:| | «Restate qui mentre l'impiegato vi porta la cassetta di sicurezza. Quando avete finito lasciate la cassetta ed uscite a sud. Le cassette di sicurezza non possono essere portate fuori da questa stanza!| | Grazie per aver scelto la Banca di Zork!»" "This room was used by holders of safety deposit boxes to view
their contents. On the north side of the room is a sign which says|
|
\"Remain here while the teller retrieves your safety deposit box.
When you are finished, leave the box, and exit to the south.
Safety deposit boxes cannot be removed from this room!|
|
Thank You for Banking at the Zork!\"
">)
      (DESC %<TRAD "Sala consultazione est" "East Viewing Room">)
      (SOUTH TO BANK-ENTRANCE)
      (FLAGS RLANDBIT)
      (GLOBAL SEWL SWWL SNWL SSWL)>

<ROOM SMALL-ROOM
       (IN ROOMS)
      (LDESC
%<TRAD "Questa è una stanzetta spoglia, senza niente di particolare. Non ha uscite." "This is a small, bare room with no distinguishing features. There
are no exits from this room.">)
      (DESC %<TRAD "Stanzetta" "Small Room">)
      (FLAGS RLANDBIT )
      (GLOBAL SEWL SWWL SNWL SSWL)>

<ROOM VAULT
       (IN ROOMS)
      (LDESC
%<TRAD "Questo è il caveau della Banca di Zork, che non ha porte." "This is the Vault of the Bank of Zork, in which there are no doors.">)
      (DESC %<TRAD "Caveau" "Vault">)
      (FLAGS  RLANDBIT)
      (GLOBAL SEWL SWWL SNWL SSWL)>

<ROOM DEPOSITORY
       (IN ROOMS)
      (LDESC
%<TRAD "Questa è una grande stanza rettangolare. Le pareti est e ovest servivano a custodire le cassette di sicurezza, ma sono state tutte asportate con cura da malintenzionati. A est, a ovest e a sud ci sono grandi aperture. La «parete» nord della stanza è una cortina di luce scintillante. Al centro della stanza c'è un grande cubo di pietra, di circa tre metri di lato. Su un lato del cubo è incisa una scritta." "This is a large rectangular room. The east and west walls were used
for storing safety deposit boxes, but all have been carefully removed
by evil persons. To the east, west, and south of the room are large
doorways. The northern \"wall\" of the room is a shimmering curtain of
light. In the center of the room is a large stone cube, about 10 feet
on a side. Engraved on the side of the cube is some lettering.">)
      (DESC %<TRAD "Deposito di sicurezza" "Safety Depository">)
      (NORTH %<TRAD "Lì c'è una cortina di luce." "There is a curtain of light there.">)
      (WEST PER BKLEAVEW)
      (EAST PER BKLEAVEE)
      (SOUTH TO OFFICE)
      (ACTION DEPOSITORY-FCN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SNWL)>

<ROOM OFFICE
       (IN ROOMS)
      (LDESC
%<TRAD "Questa stanza era l'ufficio del presidente della Banca di Zork. Come le altre stanze, è stata ampiamente vandalizzata. L'unica uscita è a nord." "This room was the office of the Chairman of the Bank of Zork.
Like the other rooms here, it has been extensively vandalized.
The lone exit is to the north.">)
      (DESC %<TRAD "Ufficio del presidente" "Chairman's Office">)
      (NORTH TO DEPOSITORY)
      (FLAGS RLANDBIT)>

<OBJECT MATCH
	(IN GAZEBO-TABLE)
	(SYNONYM MATCH MATCHES MATCHBOOK %<ITA FIAMMIFERI FIAMMIFERO BUSTINA>)
	(ADJECTIVE ZORK)
	(DESC %<TRAD "bustina di fiammiferi" "matchbook">)
	(FLAGS READBIT TAKEBIT %<ITA FEMBIT>)
	(ACTION MATCH-FCN)
	(LDESC
%<TRAD "Qui c'è una bustina di fiammiferi con la scritta «Visita ZORK I»." "There is a matchbook saying \"Visit ZORK I\" here.">)
	(TEXT
%<TRAD "«>> Visita l'esotico ZORK I <<| | Rivolgiti all'Agenzia di Viaggi Magica Frobozz, o al tuo negozio di computer di fiducia, per maggiori informazioni.»" "\">> Visit Exotic ZORK I <<|
|
Consult the Frobozz Magic Travel Agency, or visit your local
computer store for more details.\"">)
	(SIZE 2)>


\

"SUBTITLE PALANTIR ROOMS"

<ROOM DREARY-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Stanza tetra" "Dreary Room">)
      (SOUTH TO TINY-ROOM IF PDOOR IS OPEN)
      (OUT TO TINY-ROOM IF PDOOR IS OPEN)
      (ACTION DREARY-ROOM-FCN)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL PDOOR PWINDOW)>

<ROOM TINY-ROOM
      (IN ROOMS)
      (LDESC " ")
      (DESC %<TRAD "Stanzino" "Tiny Room">)
      (NORTH TO DREARY-ROOM IF PDOOR IS OPEN)
      (IN TO DREARY-ROOM IF PDOOR IS OPEN)
      (DOWN TO RAVINE-LEDGE)
      (FLAGS RLANDBIT)
      (ACTION TINY-ROOM-FCN)
      (GLOBAL PDOOR PWINDOW CHASM)>
	
\

; "SUBTITLE OBJECTS"

<OBJECT GNOME
	(SYNONYM GNOME %<ITA GNOMO>)
	(ADJECTIVE VOLCANO %<ITA VULCANO>)
	(DESC %<TRAD "Gnomo del Vulcano" "Volcano Gnome">)
	(FLAGS ACTORBIT)
	(ACTION GNOME-FCN)
	(LDESC %<TRAD "Qui c'è uno Gnomo del Vulcano dall'aria nervosa." "There is a nervous Volcano Gnome here.">)>

<OBJECT BALLOON
	(IN VOLCANO-BOTTOM)
	(SYNONYM BALLOON BASKET %<ITA MONGOLFIERA PALLONE CESTA CESTO>)
	(ADJECTIVE WICKER %<ITA VIMINI>)
	(DESC %<TRAD "cesta" "basket">)
	(FLAGS VEHBIT OPENBIT %<ITA FEMBIT>)
	(ACTION BALLOON-FCN)
	(DESCFCN BALLOON-FCN)
	(CAPACITY 100)
	(SIZE 70)
	(VTYPE 0)>

<OBJECT BALLOON-LABEL
	(SYNONYM LABEL %<ITA ETICHETTA>)
	(ADJECTIVE BLUE %<ITA BLU AZZURRA>)
	(DESC %<TRAD "etichetta blu" "blue label">)
	(FLAGS READBIT TAKEBIT BURNBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è un'etichetta blu." "There is a blue label here.">)
	(SIZE 1)
	(TEXT
%<TRAD "!! SOCIETÀ MAGICA MONGOLFIERE FROBOZZ !!| | Salve, aviatore!| | Per far atterrare la mongolfiera, di' ATTERRA| Per il resto, arrangiati!| | Nessuna garanzia, né esplicita né implicita." "
!! FROBOZZ MAGIC BALLOON COMPANY !!|
|
Hello, Aviator!|
|
To land your balloon, say LAND|
Otherwise, you're on your own!|
|
No warranty expressed or implied.">)>

<OBJECT SAFE
	(IN SAFE-ROOM)
	(SYNONYM SAFE BOX %<ITA SCATOLA CASSAFORTE CASSA>)
	(ADJECTIVE STEEL RUSTY %<ITA ACCIAIO ARRUGGINITA>)
	(DESC %<TRAD "scatola" "box">)
	(FLAGS CONTBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION SAFE-FCN)
	(CAPACITY 15)>

<OBJECT BRAIDED-WIRE
	(FLAGS NDESCBIT)
	(IN BALLOON)
	(SYNONYM ROPE WIRE %<ITA CAVO FILO CORDA>)
	(ADJECTIVE BRAIDED %<ITA INTRECCIATO>)
	(DESC %<TRAD "cavo intrecciato" "braided wire">)
	(ACTION WIRE-FCN)>

<OBJECT BRICK
	(IN MARBLE-HALL)
	(SYNONYM BRICK %<ITA MATTONE>)
	(ADJECTIVE SQUARE CLAY %<ITA QUADRATO ARGILLA>)
	(DESC %<TRAD "mattone" "brick">)
	(FLAGS TAKEBIT BURNBIT OPENBIT SEARCHBIT)
	(ACTION BRICK-FCN)
	(LDESC %<TRAD "Qui c'è un mattone quadrato che al tatto sembra d'argilla." "There is a square brick here which feels like clay.">)
	(CAPACITY 2)
	(SIZE 9)>

<OBJECT EXPLOSION
	(SYNONYM KREBF)
	(DESC %<TRAD "detriti di un'esplosione" "debris from an explosion">)
	(LDESC
%<TRAD "La stanza è ingombra di detriti di un'esplosione. Le pareti sembrano sul punto di crollare." "The room is cluttered with debris from an explosion. The walls seem ready
to collapse.">)
	(FLAGS  %<ITA PLURALBIT>)>

<OBJECT DEAD-BALLOON
	%<ITA (FLAGS FEMBIT)>
	(SYNONYM BALLOON BASKET %<ITA MONGOLFIERA PALLONE CESTA>)
	(ADJECTIVE BROKEN %<ITA ROTTA DISTRUTTA>)
	(DESC %<TRAD "mongolfiera distrutta" "broken balloon">)
	(LDESC %<TRAD "Qui c'è una mongolfiera fatta a pezzi." "There is a balloon here, broken into pieces.">)
	(SIZE 40)>

<OBJECT ROUND-BUTTON
	(IN MACHINE-ROOM)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE>)
	(ADJECTIVE ROUND %<ITA ROTONDO>)
	(DESC %<TRAD "pulsante rotondo" "round button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTONS)>

<OBJECT SQUARE-BUTTON
	(IN MACHINE-ROOM)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE>)
	(ADJECTIVE SQUARE %<ITA QUADRATO>)
	(DESC %<TRAD "pulsante quadrato" "square button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTONS)>

<OBJECT TRIANGULAR-BUTTON
	(IN MACHINE-ROOM)
	(SYNONYM BUTTON %<ITA PULSANTE BOTTONE>)
	(ADJECTIVE TRIANGULAR %<ITA TRIANGOLARE>)
	(DESC %<TRAD "pulsante triangolare" "triangular button">)
	(FLAGS NDESCBIT)
	(ACTION BUTTONS)>

<OBJECT CARD
	(IN SAFE)
	(SYNONYM CARD NOTE %<ITA BIGLIETTO CARTONCINO>)
	(DESC %<TRAD "biglietto" "card">)
	(FLAGS READBIT TAKEBIT BURNBIT)
	(LDESC %<TRAD "Qui c'è un biglietto con qualcosa scritto sopra." "There is a card with writing on it here.">)
	(SIZE 1)
	(TEXT
%<TRAD "Attenzione:| Questa stanza è stata costruita su strati di roccia molto fragili. È severamente vietato far esplodere esplosivi al suo interno!| Società Magica Grotte Frobozz| p. M. Agrippa, caposquadra|" "
Warning:|
    This room was constructed over very weak rock strata. Detonation
of explosives in this room is strictly prohibited!|
         Frobozz Magic Cave Company|
         per M. Agrippa, foreman|
">) >

<OBJECT CLOTH-BAG
	(IN BALLOON)
	(SYNONYM BAG %<ITA SACCO SACCHETTO BORSA>)
	(ADJECTIVE CLOTH %<ITA STOFFA TELA>)
	(FLAGS NDESCBIT)
	(DESC %<TRAD "sacco di stoffa" "cloth bag">)
	(ACTION BCONTENTS)>

<OBJECT CROWN
	(IN SAFE)
	(SYNONYM CROWN TREASURE %<ITA CORONA TESORO>)
	(ADJECTIVE GAUDY %<ITA PACCHIANA VISTOSA>)
	(DESC %<TRAD "corona pacchiana" "gaudy crown">)
	(FLAGS STAGGERED TAKEBIT WEARBIT %<ITA FEMBIT>)
	(FDESC
%<TRAD "Nella cassaforte c'è la corona, decisamente troppo pacchiana, di Lord Stoltonio Testapiatta." "The excessively gaudy crown of Lord Dimwit Flathead sits in the safe.">)
	(LDESC %<TRAD "Qui c'è la corona di Lord Stoltonio." "Lord Dimwit's crown is here.">)
	(SIZE 10)
	(VALUE 20)>

<OBJECT PALANTIR-1	;"was SPHER"
	(IN CAGE-ROOM)
	(SYNONYM SPHERE BALL PALANTIR %<ITA SFERA PALLA>)
	(ADJECTIVE CRYSTAL RED %<ITA CRISTALLO ROSSO ROSSA>)
	(DESC %<TRAD "palantir rosso" "red crystal sphere">)
	(FLAGS STAGGERED TAKEBIT TRANSBIT TRYTAKEBIT)
	(ACTION SPHERE-FCN)
	(LDESC %<TRAD "Qui c'è un bellissimo palantir rosso." "There is a beautiful red crystal sphere here.">)
	(SIZE 10)
	(VALUE 20)>

<OBJECT VIOLIN
	(IN IRON-BOX)
	(SYNONYM STRADIVARIUS VIOLIN TREASURE %<ITA VIOLINO STRADIVARI>)
	(ADJECTIVE FANCY %<ITA PREGIATO>)
	(DESC %<TRAD "violino pregiato" "fancy violin">)
	(FLAGS STAGGERED TAKEBIT)
	(LDESC %<TRAD "Qui c'è uno Stradivari." "There is a Stradivarius here.">)
	(SIZE 10)
	(VALUE 20)
	(ACTION VIOLIN-FCN)>

<OBJECT ICE
	(IN GLACIER-ROOM)
	(SYNONYM ICE MASS GLACIER %<ITA GHIACCIAIO GHIACCIO MASSA>)
	(ADJECTIVE COLD ICY %<ITA FREDDO GELATO>)
	(DESC %<TRAD "ghiacciaio" "glacier">)
	(ACTION GLACIER-FCN)
	(LDESC %<TRAD "Una massa di ghiaccio occupa la metà ovest della stanza." "A mass of ice fills the western half of the room.">)>

<OBJECT FLASK
	(IN POOL-ROOM)
	(SYNONYM FLASK %<ITA AMPOLLA FIALA BOCCETTA>)
	(ADJECTIVE GLASS %<ITA VETRO>)
	(DESC %<TRAD "ampolla di vetro tappata, piena di liquido" "stoppered glass flask filled with liquid">)
	(FLAGS TAKEBIT TRANSBIT READBIT %<ITA FEMBIT>)
	(ACTION FLASK-FCN)
	(LDESC
%<TRAD "Qui c'è un'ampolla di vetro tappata, con sopra un teschio con le tibie incrociate. L'ampolla è piena di un liquido trasparente." "A stoppered glass flask with a skull-and-crossbones marking is here.
The flask is filled with some clear liquid.">)
	(CAPACITY 5)
	(TEXT %<TRAD "Sul vetro è inciso un teschio con le tibie incrociate." "There is a skull-and-crossbones engraved on the glass.">)
	(SIZE 10)>

<OBJECT ROBOT-LABEL
	(IN MAGNET-ROOM)
	(SYNONYM PAPER PIECE INSTRUCTIONS %<ITA FOGLIO PEZZO CARTA ISTRUZIONI>)
	(ADJECTIVE GREEN %<ITA VERDE>)
	(DESC %<TRAD "foglio di carta verde" "green piece of paper">)
	(FLAGS READBIT TAKEBIT BURNBIT)
	(LDESC %<TRAD "Qui c'è un foglio di carta verde." "There is a green piece of paper here.">)
	(SIZE 3)
	(TEXT
%<TRAD "!! SOCIETÀ MAGICA ROBOT FROBOZZ !!|| Salve, padrone!| | Sono un robot di ultimo modello, istruito al Politecnico GIS per svolgere varie semplici faccende domestiche.| | Per attivarmi, di' così:| | >ROBOT, <cose da fare>| | Al tuo servizio!" "!!  FROBOZZ MAGIC ROBOT COMPANY  !!||

Hello, Master!|
|
   I am a late-model robot, trained at GUE Tech to perform various
simple household functions.|
|
   To activate me, say the following:|
|
        >ROBOT, <things to do>|
|
At your service!">) >

<OBJECT SLOT
	(IN SAFE-ROOM)
	(SYNONYM SLOT HOLE %<ITA BUCO FORO FESSURA>)
	(DESC %<TRAD "buco" "hole">)
	(FLAGS OPENBIT NDESCBIT)
	(CAPACITY 10)
	(ACTION SLOT-F)>

<ROUTINE SLOT-F ()
	 <COND (<AND <VERB? LOOK-INSIDE> <NOT <FIRST? ,SLOT>>>
		<TELL %<TRAD "Nel buco non c'è niente." "There's nothing in the hole."> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "Il buco oblungo è stato scavato nella scatola, probabilmente da qualcuno che voleva il suo contenuto. Però il tentativo è stato un fallimento penoso." "The oblong hole has been chipped out of the box, probably by someone
wanting whatever is inside the box. The attempt was a pathetic failure,
however."> CR>)>>

<OBJECT HOOK-2
	(IN LEDGE-2)
	(SYNONYM HOOK %<ITA GANCIO>)
	(ADJECTIVE SMALL %<ITA PICCOLO>)
	(DESC %<TRAD "gancio" "hook">)
	(LDESC %<TRAD "Qui c'è un piccolo gancio fissato alla roccia." "There is a small hook attached to the rock here.">)>

<OBJECT HOOK-1
	(IN LEDGE-1)
	(SYNONYM HOOK %<ITA GANCIO>)
	(ADJECTIVE SMALL %<ITA PICCOLO>)
	(DESC %<TRAD "gancio" "hook">)
	(LDESC %<TRAD "Qui c'è un piccolo gancio fissato alla roccia." "There is a small hook attached to the rock here.">)>

<OBJECT LAMP
	(IN INSIDE-BARROW)
	(SYNONYM LAMP LANTERN LIGHT %<ITA LANTERNA LAMPADA LUCE>)
	(ADJECTIVE BRASS %<ITA OTTONE>)
	(DESC %<TRAD "lanterna d'ottone" "lamp">)
	(FLAGS TAKEBIT LIGHTBIT %<ITA FEMBIT>)
	(FDESC %<TRAD "Per terra c'è una lanterna d'ottone stranamente familiare." "A strangely familiar brass lantern is lying on the ground.">)
	(ACTION LANTERN)
	(SIZE 15)>

<OBJECT BROKEN-LAMP	;"was BLAMP"
	(SYNONYM LAMP LANTERN LIGHT %<ITA LANTERNA LAMPADA LUCE>)
	(ADJECTIVE BROKEN BRASS %<ITA ROTTA OTTONE>)
	(DESC %<TRAD "lanterna d'ottone rotta" "broken brass lantern">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 15)>

<OBJECT ALICE-TABLE
	(IN TEA-ROOM)
	(SYNONYM TABLE %<ITA TAVOLO TAVOLA>)
	(ADJECTIVE LARGE OBLONG %<ITA GRANDE OBLUNGO RETTANGOLARE>)
	(FLAGS CONTBIT SURFACEBIT OPENBIT)
	(DESC %<TRAD "grande tavolo oblungo" "large oblong table">)
	(CAPACITY 50)>

<OBJECT MANGLED-CAGE
	(SYNONYM CAGE %<ITA GABBIA>)
	(ADJECTIVE MANGLED STEEL %<ITA CONTORTA ACCIAIO DISTRUTTA>)
	(DESC %<TRAD "gabbia contorta" "mangled cage">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è una gabbia d'acciaio contorta." "There is a mangled steel cage here.">)
	(SIZE 60)>

<OBJECT PEARL
	(IN PEARL-ROOM)
	(SYNONYM NECKLACE PEARLS TREASURE %<ITA COLLANA PERLE TESORO>)
	(ADJECTIVE PEARL)
	(DESC %<TRAD "collana di perle" "pearl necklace">)
	(FLAGS STAGGERED TAKEBIT %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è una collana con centinaia di grosse perle." "There is a pearl necklace here with hundreds of large pearls.">)
	(SIZE 10)
	(VALUE 15)>

<OBJECT EAT-ME-CAKE
	(IN ALICE-TABLE)
	(SYNONYM CAKE ICING CAKES LETTER %<ITA TORTA TORTINA TORTE GLASSA LETTERA LETTERE>)
	(ADJECTIVE GREEN FROSTED %<ITA VERDE VERDI GLASSATA>)
	(DESC %<TRAD "torta glassata con lettere verdi" "cake frosted with green letters">)
	(FLAGS READBIT TAKEBIT FOODBIT %<ITA FEMBIT>)
	(ACTION EATME-FCN)
	(TEXT %<TRAD "Con la glassa c'è scritto «Mangiami»." "The icing spells out \"Eat Me.\"">)
	(SIZE 4)>

<OBJECT BLUE-ICING
	(IN ALICE-TABLE)
	(SYNONYM CAKE ICING CAKES LETTER %<ITA TORTA TORTINA TORTE GLASSA LETTERA LETTERE>)
	(ADJECTIVE BLUE FROSTED %<ITA BLU GLASSATA>)
	(DESC %<TRAD "torta glassata con lettere blu" "cake frosted with blue letters">)
	(FLAGS READBIT TAKEBIT FOODBIT %<ITA FEMBIT>)
	(ACTION CAKE-FCN)
	(SIZE 4)>

<OBJECT ORANGE-ICING
	(IN ALICE-TABLE)
	(SYNONYM CAKE CAKES ICING LETTER %<ITA TORTA TORTINA TORTE GLASSA LETTERA LETTERE>)
	(ADJECTIVE ORANGE FROSTED %<ITA ARANCIONE ARANCIONI GLASSATA>)
	(DESC %<TRAD "torta glassata con lettere arancioni" "cake frosted with orange letters">)
	(FLAGS READBIT TAKEBIT FOODBIT %<ITA FEMBIT>)
	(ACTION CAKE-FCN)
	(SIZE 4)>

<OBJECT RED-ICING
	(IN ALICE-TABLE)
	(SYNONYM CAKE CAKES ICING LETTER %<ITA TORTA TORTINA TORTE GLASSA LETTERA LETTERE>)
	(ADJECTIVE RED FROSTED %<ITA ROSSA ROSSE GLASSATA>)
	(DESC %<TRAD "torta glassata con lettere rosse" "cake frosted with red letters">)
	(FLAGS READBIT TAKEBIT FOODBIT %<ITA FEMBIT>)
	(ACTION CAKE-FCN)
	(SIZE 4)>

<OBJECT LEAK
	(IN POOL-ROOM)
	(SYNONYM LEAK %<ITA PERDITA FALLA>)
	(ADJECTIVE LARGE %<ITA GRANDE>)
	(DESC %<TRAD "perdita" "leak">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION PLEAK)>

<OBJECT POOL
	%<ITA (FLAGS FEMBIT)>
	(IN POOL-ROOM)
	(SYNONYM POOL TEARS %<ITA POZZA LACRIME>)
	(ADJECTIVE LARGE %<ITA GRANDE>)
	(DESC %<TRAD "pozza di lacrime" "pool of tears">)
	(LDESC
%<TRAD "La falla ha sommerso la parte più bassa della stanza, formando una pozza di lacrime. Nel punto più profondo della pozza c'è qualcosa di indistinto." "The leak has submerged the depressed area in a pool of tears. There is
a hazy something at the deepest part of the pool.">)
	(ACTION POOL-FCN)>

<OBJECT COIN
	(IN LEDGE-1)
	(SYNONYM COIN ZORKMID GOLD TREASURE %<ITA MONETA ZORKMID ORO TESORO>)
	(ADJECTIVE GOLD PRICELESS %<ITA ORO INESTIMABILE PREZIOSA>)
	(DESC %<TRAD "zorkmid inestimabile" "priceless zorkmid">)
	(FLAGS STAGGERED READBIT TAKEBIT)
	(FDESC
%<TRAD "Sul pavimento c'è uno zorkmid d'oro inestimabile (un prezioso pezzo da collezione)." "On the floor is a priceless gold zorkmid (a valuable collector's item).">)
	(LDESC %<TRAD "Qui c'è uno zorkmid inciso." "There is an engraved zorkmid here.">)
	(SIZE 10)
	(VALUE 20)
	(TEXT
%<TRAD "È una bella moneta ottagonale con le scritte «Diecimila Zorkmid» e «Confidiamo nei Frob»." "This is a beautiful octagonal coin bearing the legends \"Ten Thousand
Zorkmids\" and \"In Frobs We Trust\".">)>

;"      -------------------------|
      /      Gold Zorkmid        \\|
     /  T e n   T h o u s a n d   \\|
    /        Z O R K M I D S       \\|
   /                                \\|
  /        !!!!!!!!!!!!!!!!!!        \\|
 /        !!!!!          !!!!!        \\|
!           !!!  ^^  ^^  !!!           !|
!           !!!  OO  OO  !!!           !|
! In Frobs  !!!    <<    !!!  We Trust !|
!            !! (______) !!            !|
!             !          !             !|
!             !__________!             !|
 \\                                    /|
  \\     -- Lord Dimwit Flathead --   /|
   \\     -- Beloved of Zorkers --   /|
    \\                              /|
     \\       * 722 G.U.E. *       /|
      \\                          /|
       --------------------------|
"

<OBJECT STAMP
	(IN PURPLE-BOOK)
	(SYNONYM STAMP TREASURE %<ITA FRANCOBOLLO TESORO>)
	(ADJECTIVE FLATHEAD %<ITA TESTAPIATTA>)
	(DESC %<TRAD "francobollo Testapiatta" "Flathead stamp">)
	(FLAGS STAGGERED READBIT TAKEBIT BURNBIT)
	(LDESC %<TRAD "Qui c'è un francobollo Testapiatta." "There is a Flathead stamp here.">)
	(SIZE 1)
	(VALUE 10)
	(TEXT %<TRAD "Questo francobollo da tre zorkmid porta il ritratto di Lord Stoltonio Testapiatta, «Il nostro Eccessivo Condottiero»." "This three zorkmid stamp bears a portrait of Lord
Dimwit Flathead, \"Our Excessive Leader\".">)>

;"|
---v----v----v----v----v---|
!   !!!!!!!!!!     LORD   !|
> !!!!!       !   DIMWIT  <|
!  !!!!    ---!  FLATHEAD !|
!  !!!C    CC \\           !|
>   !!        _\\          <|
!    !!! (____!           !|
!     !!      !    Our    !|
>      !______! Excessive <|
!        /   \\   Leader   !|
!                         !|
>    G.U.E.       Three   <|
!   POSTAGE      Zorkmids !|
---^----^----^----^----^---|
"

<OBJECT GREEN-BOOK
	(IN LIBRARY)
	(SYNONYM BOOK COVER BOOKS %<ITA LIBRO COPERTINA LIBRI>)
	(ADJECTIVE HANDSOME GREEN LEATHER %<ITA VERDE ELEGANTE PELLE>)
	(DESC %<TRAD "libro verde" "green book">)
	(FLAGS READBIT TAKEBIT CONTBIT BURNBIT)
	(FDESC
%<TRAD "Al centro della stanza c'è un bel libro rilegato in pelle verde." "A handsome book, bound in green leather, sits in the center of the room.">)
	(CAPACITY 2)
	(SIZE 10)
	(TEXT %<TRAD "Questo libro è scritto in una lingua che non conosco." "This book is written in a tongue with which I am unfamiliar.">)
	(ACTION RANDOM-BOOK)>

<OBJECT BLUE-BOOK
	(IN LIBRARY)
	(SYNONYM BOOK COVER BOOKS %<ITA LIBRO COPERTINA LIBRI>)
	(ADJECTIVE BLUE %<ITA BLU>)
	(DESC %<TRAD "libro blu" "blue book">)
	(FLAGS READBIT TAKEBIT CONTBIT BURNBIT)
	(FDESC %<TRAD "In un angolo della stanza c'è un libro blu, logoro e malridotto." "Worn and battered in one corner of the room is a blue book.">)
	(CAPACITY 2)
	(SIZE 10)
	(TEXT %<TRAD "Questo libro è scritto in una lingua che non conosco." "This book is written in a tongue with which I am unfamiliar.">)
	(ACTION RANDOM-BOOK)>

<OBJECT WHITE-BOOK
	(IN LIBRARY)
	(SYNONYM BOOK COVER BOOKS %<ITA LIBRO COPERTINA LIBRI>)
	(ADJECTIVE WHITE GLOSSY %<ITA BIANCO LUCIDO>)
	(DESC %<TRAD "libro bianco" "white book">)
	(FLAGS READBIT TAKEBIT CONTBIT BURNBIT)
	(FDESC
%<TRAD "Proprio accanto al libro viola ce n'è uno bianco." "Right beside the purple book sits a white one.">)
	(CAPACITY 2)
	(SIZE 5)
	(TEXT
%<TRAD "È scritto in una lingua sconosciuta e spiega l'uso di vari oggetti magici, soprattutto la cosiddetta «bacchetta magica». A quanto pare questi strumenti funzionano puntandoli verso l'oggetto da stregare e pronunciando le parole magiche adatte. (È davvero incredibile quanto fossero creduloni gli antichi, vero?)" "It is written in an unfamiliar tongue and details the use of various
magical objects, chiefly the so-called \"magic wand\". Apparently these
devices work by pointing them at the object to be ensorcelled, and then
chanting the appropriate magic words. (It's truly amazing how credulous
these ancients were, isn't it?)">)
	(ACTION RANDOM-BOOK)>

<OBJECT PURPLE-BOOK
	(IN LIBRARY)
	(SYNONYM BOOK BOOKS %<ITA LIBRO LIBRI>)
	(ADJECTIVE PURPLE %<ITA VIOLA>)
	(DESC %<TRAD "libro viola" "purple book">)
	(FLAGS READBIT TAKEBIT CONTBIT SEARCHBIT BURNBIT)
	(LDESC
%<TRAD "Nella polvere, coperto di muffa, c'è un libro viola." "Lying in the dust, and covered with mold, is a purple book.">)
	(CAPACITY 2)
	(SIZE 10)
	(ACTION PURPLE-BOOK-FCN)
	(TEXT
%<TRAD "Questo libro è scritto in una lingua che non conosco. Ammesso che un libro si giudichi dalla copertina, sarà pieno di prosa ampollosa e violacea, come se ne vede di rado fuori dal Grande Impero Sotterraneo." "This book is written in a tongue with which I am unfamiliar. Assuming that
one can indeed tell a book by its cover, it is likely filled with purple prose,
the like of which is rarely seen outside the Great Underground Empire.">)>

<OBJECT RECEPTACLE
	(IN BALLOON)
	(SYNONYM RECEPTACLE %<ITA RECIPIENTE CONTENITORE>)
	(ADJECTIVE METAL %<ITA METALLO>)
	(DESC %<TRAD "recipiente" "receptacle">)
	(FLAGS CONTBIT SEARCHBIT NDESCBIT)
	(ACTION BCONTENTS)
	(CAPACITY 6)>

<OBJECT ROBOT
	(IN MAGNET-ROOM)
	(SYNONYM ROBOT R2D2 C3PO ROBBY)
	(DESC "robot")
	(FLAGS ACTORBIT CONTBIT OPENBIT)
	(ACTION ROBOT-FCN)
	(LDESC %<TRAD "Qui c'è un robot." "There is a robot here.">)>

<OBJECT RUBY
	(IN LAVA-ROOM)
	(SYNONYM RUBY TREASURE %<ITA RUBINO TESORO>)
	(ADJECTIVE MOBY %<ITA ENORME>)
	(DESC %<TRAD "rubino" "ruby">)
	(FLAGS STAGGERED TAKEBIT)
	(FDESC %<TRAD "Sul pavimento c'è un rubino enorme." "On the floor lies a moby ruby.">)
	(LDESC %<TRAD "Qui c'è un rubino enorme." "There is a moby ruby lying here.">)
	(VALUE 15)>

<OBJECT IRON-BOX
	(IN CAROUSEL-ROOM)
	(SYNONYM BOX %<ITA SCATOLA CASSETTA>)
	(ADJECTIVE STEEL DENTED %<ITA ACCIAIO AMMACCATA>)
	(DESC %<TRAD "scatola d'acciaio" "steel box">)
	(FLAGS CONTBIT TAKEBIT INVISIBLE %<ITA FEMBIT>)
	(LDESC %<TRAD "Qui c'è una scatola d'acciaio ammaccata." "There is a dented steel box here.">)
	(CAPACITY 20)
	(SIZE 40)>

<OBJECT CAGE
	(IN CAGE-ROOM)
	(FLAGS INVISIBLE %<ITA FEMBIT>)
	(SYNONYM CAGE %<ITA GABBIA>)
	(ADJECTIVE STEEL SOLID %<ITA ACCIAIO SOLIDA>)
	(DESC %<TRAD "solida gabbia d'acciaio" "solid steel cage">)
	(LDESC %<TRAD "In mezzo alla stanza c'è una solida gabbia d'acciaio." "There is a solid steel cage in the middle of the room.">)>

<OBJECT CANDY
	(IN POOL-ROOM)
	(SYNONYM PACKAGE CANDY TREASURE GRASSHOPPERS %<ITA PACCHETTO DOLCI CAVALLETTE TESORO>)
	(ADJECTIVE CANDIED RARE %<ITA CANDITE RARE>)
	(DESC %<TRAD "pacchetto di dolci" "package of candy">)
	(FLAGS STAGGERED FOODBIT TAKEBIT INVISIBLE READBIT)
	(LDESC %<TRAD "Qui c'è un pacchetto di leccornie candite." "There is a package of candied goodies here.">)
	(ACTION CANDY-FCN)
	(SIZE 8)
	(VALUE 15)>

<OBJECT TOP-ETCHINGS
	(IN WELL-TOP)
	(SYNONYM ETCHINGS WALL %<ITA INCISIONI MURO PARETE>)
	(DESC %<TRAD "parete con incisioni" "wall with etchings">)
	(FLAGS READBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION TOP-ETCHINGS-F)>

<OBJECT BOTTOM-ETCHINGS
	(IN WELL-BOTTOM)
	(SYNONYM ETCHINGS WALL %<ITA INCISIONI MURO PARETE>)
	(DESC %<TRAD "parete con incisioni" "wall with etchings">)
	(FLAGS READBIT NDESCBIT %<ITA FEMBIT>)
	(ACTION BOTTOM-ETCHINGS-F)>

<OBJECT FUSE
	(IN COBWEBBY-CORRIDOR)
	(SYNONYM FUSE STRING COIL %<ITA SPAGO FILO CORDINO MICCIA ROTOLO>)
	(ADJECTIVE BLACK THIN %<ITA NERO SOTTILE>)
	(DESC %<TRAD "spago nero" "black string">)
	(FLAGS TAKEBIT BURNBIT)
	(ACTION FUSE-FCN)
	(LDESC %<TRAD "Qui c'è un rotolo di spago nero intrecciato." "There is a coil of black, braided string here.">)
	(SIZE 1)>

<OBJECT BUCKET
	(IN WELL-BOTTOM)
	(SYNONYM BUCKET %<ITA SECCHIO>)
	(ADJECTIVE WOODEN %<ITA LEGNO>)
	(DESC %<TRAD "secchio di legno" "wooden bucket">)
	(FLAGS VEHBIT OPENBIT CONTBIT)
	(ACTION BUCKET-FCN)
	(CONTFCN BUCKET-CONT)
	(LDESC
%<TRAD "Qui c'è un secchio di legno, largo un metro e alto un metro." "There is a wooden bucket here, 3 feet in diameter and 3 feet high.">)
	(CAPACITY 100)
	(SIZE 100)
	(VTYPE 0)>

<OBJECT POSTS
	(IN POSTS-ROOM)
	(SYNONYM POSTS POST %<ITA PALI PALO>)
	(ADJECTIVE WOODEN %<ITA LEGNO>)
	(FLAGS NDESCBIT %<ITA PLURALBIT>)
	(DESC %<TRAD "pali di legno" "group of wooden posts">)>

"SUBTITLE BANK OBJECTS"

<OBJECT BILLS
	(IN VAULT)
	(SYNONYM BILLS STACK MONEY TREASURE %<ITA BANCONOTE MAZZETTA PILA SOLDI DENARO TESORO>)
	(ADJECTIVE NEAT MANY ZORKMID %<ITA ORDINATA ZORKMID>)
	(DESC %<TRAD "mazzetta di banconote in zorkmid" "stack of zorkmid bills">)
	(FLAGS STAGGERED READBIT TAKEBIT BURNBIT %<ITA FEMBIT>)
	(ACTION BILLS-OBJECT)
	(LDESC
	 %<TRAD "Qui ci sono 200 banconote da uno zorkmid, impilate con cura." "200 neatly stacked zorkmid bills are here.">)
	(FDESC
	 %<TRAD "Sul pavimento ci sono 200 banconote da uno zorkmid, impilate con cura." "On the floor sit 200 neatly stacked zorkmid bills.">)
	(SIZE 10)
	(VALUE 25)
	(TEXT %<TRAD "Ogni banconota vale 100 zorkmid e porta la scritta «Confidiamo nei Frob»." "Each bill is worth 100 zorkmids, and bears the legend
\"In Frobs We Trust\".">)>

;"
______________________________________________________________
+ 1  0   0          GREAT UNDERGROUND EMPIRE         1  0   0 +|
+ 1 0 0 0 0					     1 0 0 0 0+|
+ 1 0 0 0 0					     1 0 0 0 0+|
+ 1  0   0		    DIMWIT		     1  0   0 +|
+	               ++++++++++++++++	  		      +|
+		       ++   __  __   ++		   B30332744D +|
+		       ++  -OO  OO-  ++	  		      +|
+	IN  FROBS      \\++    >>    ++/	    WE  TRUST         +|
+		        ++  ______  ++	       		      +|
+ B30332744D	         +  ------  +	       		      +|
+                        \\\\________//	       		      +|
+ 1  0   0    Series	   FLATHEAD	LD Flathead  1  0   0 +|
+ 1 0 0 0 0   719GUE	   		 Treasurer   1 0 0 0 0+|
+ 1 0 0 0 0 					     1 0 0 0 0+|
+ 1  0   0	  One Hundred Royal Zorkmids	     1  0   0 +|
+_____________________________________________________________+|

"
	
<OBJECT PORTRAIT
	(IN OFFICE)
	(SYNONYM PORTRAIT PAINTING ART TREASURE %<ITA RITRATTO QUADRO DIPINTO TESORO>)
	(ADJECTIVE FLATHEAD %<ITA TESTAPIATTA>)
	(DESC %<TRAD "ritratto di J. Pierpont Testapiatta" "portrait of J. Pierpont Flathead">)
	(FLAGS STAGGERED TAKEBIT BURNBIT)	
	(LDESC
	 %<TRAD "Qui c'è il ritratto di J. Pierpont Testapiatta." "The portrait of J. Pierpont Flathead is here.">)
	(FDESC
	 %<TRAD "Alla parete è appeso un ritratto di J. Pierpont Testapiatta." "A portrait of J. Pierpont Flathead hangs on the wall.">)
	(SIZE 25)
	(VALUE 20)>

;"|
        !!!!!!!!!!!!!!|
       !!   __  __   !!|
       !!   $$  $$   !!|
       \\!!    >>    !!/|
        !!  ______  !!|
         !  -//--   !|
         \\\\_//_____//|
        ___//!  !|
        \\_// !  !|
  __________//  \\\\__________|
 / $ /       *ZZ*       \\ $ \\|
|
     J.  PIERPONT  FLATHEAD|
          CHAIRMAN|
"

<OBJECT BANK-BROCHURE
	(IN DEPOSITORY)
	(SYNONYM BROCHURE PAPER PIECE %<ITA OPUSCOLO DEPLIANT FOGLIO>)
	(ADJECTIVE BANK SMALL WORN %<ITA BANCA PICCOLO CONSUMATO>)
	(DESC %<TRAD "opuscolo della banca" "bank brochure">)
	(FDESC %<TRAD "Per terra c'è un piccolo foglio di carta consumato." "On the ground is a small, worn piece of paper.">)
	(FLAGS READBIT TAKEBIT BURNBIT)
	(SIZE 2)
	(TEXT
%<TRAD "Il foglio si legge a fatica. Si riesce a decifrare solo «... oggetti di valore in assoluta sicurezza ... tecnologia magica d'avanguardia ... impossibile portare via oggetti di valore dal deposito ... l'uno o l'altro sportello ... Molti clienti svengono ... l'impiegato compare ... sembra attraversare ... i muri ...»" "The paper is barely readable. You can only make out \"... valuables
are completely safe ... advanced
magic technology ... impossible to take valuables from the depository
... either teller's ... Many customers faint ... teller pops in ...
seems to walk through ... walls ...\"">)>

<OBJECT CUBE
	(IN DEPOSITORY)
	(SYNONYM VAULT CUBE LETTER %<ITA CUBO CAVEAU LETTERA>)
	(ADJECTIVE STONE LARGE %<ITA PIETRA GRANDE>)
	(DESC %<TRAD "grande cubo di pietra" "large stone cube">)
	(FLAGS READBIT NDESCBIT)
	(ACTION CUBE-F)>

<OBJECT CURTAIN
	(IN DEPOSITORY)
	(SYNONYM CURTAIN LIGHT %<ITA CORTINA TENDA LUCE>)
	(ADJECTIVE SHIMMERING %<ITA SCINTILLANTE>)
	(DESC %<TRAD "cortina di luce scintillante" "shimmering curtain of light">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)
	(ACTION SCOL-OBJECT)>

<OBJECT GNOME-OF-ZURICH
	(SYNONYM GNOME ZURICH %<ITA GNOMO ZURIGO>)
	(ADJECTIVE ZURICH %<ITA ZURIGO>)
	(DESC %<TRAD "Gnomo di Zurigo" "Gnome of Zurich">)
	(FLAGS ACTORBIT CONTBIT OPENBIT)
	(ACTION ZGNOME-FCN)
	(LDESC %<TRAD "Qui c'è uno Gnomo di Zurigo." "There is a Gnome of Zurich here.">)>

<OBJECT DEPOSIT-BOX
	(IN GNOME-OF-ZURICH)
	(SYNONYM BOX %<ITA CASSETTA>)
	(ADJECTIVE DEPOSIT SAFETY %<ITA SICUREZZA DEPOSITO>)
	(DESC %<TRAD "cassetta di sicurezza" "safety deposit box">)
	(FLAGS NDESCBIT TAKEBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION BOX-F)>

;"PALANTIR SECTION"

<OBJECT PDOOR
	(IN LOCAL-GLOBALS)
	(SYNONYM DOOR %<ITA PORTA>)
	(ADJECTIVE WOODEN OAK %<ITA LEGNO QUERCIA>)
	(DESC %<TRAD "porta di quercia" "door made of oak">)
	(FLAGS DOORBIT CONTBIT %<ITA FEMBIT>)
	(ACTION PDOOR-FCN)>

<OBJECT PWINDOW
	(IN LOCAL-GLOBALS)
	(SYNONYM WINDOW %<ITA FINESTRA INFERRIATA>)
	(ADJECTIVE BARRED %<ITA SBARRATA>)
	(DESC %<TRAD "finestra con le sbarre" "barred window">)
	(FLAGS DOORBIT %<ITA FEMBIT>)
	(ACTION PWINDOW-FCN)>

<OBJECT LID-1
	(IN TINY-ROOM)
	(SYNONYM LID %<ITA COPERCHIO>)
	(ADJECTIVE METAL %<ITA METALLO>)
	(DESC %<TRAD "coperchio di metallo" "metal lid">)
	(FLAGS NDESCBIT CONTBIT)
	(ACTION PLID-FCN)>

<OBJECT LID-2
	(IN DREARY-ROOM)
	(SYNONYM LID %<ITA COPERCHIO>)
	(ADJECTIVE METAL %<ITA METALLO>)
	(DESC %<TRAD "coperchio di metallo" "metal lid">)
	(FLAGS NDESCBIT CONTBIT OPENBIT)
	(ACTION PLID-FCN)>

<OBJECT PTABLE
	(IN DREARY-ROOM)
	(SYNONYM TABLE %<ITA TAVOLO TAVOLA>)
	(ADJECTIVE DUSTY WOODEN %<ITA POLVEROSO LEGNO>)
	(DESC %<TRAD "tavolo" "table">)
	(FLAGS NDESCBIT CONTBIT SURFACEBIT OPENBIT)
	(CAPACITY 40)>

<OBJECT PCRACK
	(IN DREARY-ROOM)
	(SYNONYM CRACK %<ITA CREPA FESSURA>)
	(ADJECTIVE NARROW %<ITA STRETTA>)
	(DESC %<TRAD "crepa stretta" "narrow crack">)
	(FLAGS NDESCBIT %<ITA FEMBIT>)>

<OBJECT KEYHOLE-1
	(IN TINY-ROOM)
	(SYNONYM KEYHOLE HOLE %<ITA SERRATURA TOPPA BUCO>)
	(DESC %<TRAD "buco della serratura" "keyhole">)
	(FLAGS NDESCBIT OPENBIT SEARCHBIT)
	(ACTION PKH-FCN)
	(CAPACITY 2)>

<OBJECT KEYHOLE-2
	(IN DREARY-ROOM)
	(SYNONYM KEYHOLE HOLE %<ITA SERRATURA TOPPA BUCO>)
	(DESC %<TRAD "buco della serratura" "keyhole">)
	(FLAGS NDESCBIT OPENBIT SEARCHBIT)
	(ACTION PKH-FCN)
	(CAPACITY 2)>

<OBJECT LETTER-OPENER
	(IN GAZEBO-TABLE)
	(SYNONYM OPENER %<ITA TAGLIACARTE>)
	(ADJECTIVE LETTER)
	(DESC %<TRAD "tagliacarte" "letter opener">)
	(SIZE 2)
	(FLAGS TAKEBIT TOOLBIT)>

<OBJECT KEY
	(IN KEYHOLE-2)
	(SYNONYM KEY %<ITA CHIAVE>)
	(ADJECTIVE IRON RUSTY %<ITA FERRO ARRUGGINITA>)
	(DESC %<TRAD "chiave di ferro arrugginita" "rusty iron key">)
	(FLAGS TAKEBIT NDESCBIT TURNBIT TOOLBIT %<ITA FEMBIT>)
	(ACTION PKEY-FCN)
	(SIZE 2)>

<OBJECT PALANTIR-2
	(IN DREARY-ROOM)
	(SYNONYM PALANTIR SPHERE %<ITA SFERA PALLA>)
	(ADJECTIVE CRYSTAL BLUE %<ITA CRISTALLO BLU AZZURRO AZZURRA>)
	(DESC %<TRAD "palantir blu" "blue crystal sphere">)
	(FLAGS STAGGERED TAKEBIT TRANSBIT)
	(ACTION PALANTIR)
	(VALUE 20)
	(FDESC %<TRAD "Al centro del tavolo c'è un palantir blu." "In the center of the table sits a blue crystal sphere.">)>

<OBJECT GAZEBO
	(IN LOCAL-GLOBALS)
	(SYNONYM GAZEBO STRUCTURE %<ITA STRUTTURA>)
	(ADJECTIVE WOODEN %<ITA LEGNO>)
	(DESC "gazebo")
	(FLAGS NDESCBIT)
	(ACTION GAZEBO-FCN)>

<OBJECT GAZEBO-TABLE
	(IN GAZEBO-ROOM)
	(SYNONYM TABLE %<ITA TAVOLO TAVOLA TAVOLINO>)
	(ADJECTIVE TEA)
	(DESC %<TRAD "tavolo" "table">)
	(FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
	(CAPACITY 100)>

<OBJECT NEWSPAPER
	(IN GAZEBO-TABLE)
	(SYNONYM PAPER NEWSPAPER %<ITA GIORNALE QUOTIDIANO>)
	(ADJECTIVE NEWS NEWSPAPER)
	(DESC %<TRAD "giornale" "newspaper">)
	(FLAGS TAKEBIT BURNBIT READBIT)
	(TEXT
%<TRAD "** Corriere del Sotterraneo **| | FAMOSO AVVENTURIERO ESPLORERÀ IL GRANDE IMPERO SOTTERRANEO| | I nostri corrispondenti riferiscono che un avventuriero di fama mondiale, temprato da mille battaglie, è stato avvistato nei pressi del Grande Impero Sotterraneo. Si dice che i grue della zona stiano affilando le zanne (bavose)....| | «Zork II: The Wizard of Frobozz» è stato scritto da Dave Lebling e Marc Blank, ed è (c) Copyright 1981, 1982, 1983 di Infocom, Inc." "** U.S. News and Dungeon Report **|
|
FAMED ADVENTURER TO EXPLORE GREAT UNDERGROUND EMPIRE|
|
Our correspondents report that a world-famous and battle-hardened
adventurer has been seen in the vicinity of the Great Underground
Empire. Local grues have been reported sharpening their (slavering)
fangs....|
|
\"Zork II: The Wizard of Frobozz\" was written by Dave Lebling and Marc
Blank, and is (c) Copyright 1981, 1982, 1983 by Infocom, Inc.">)>

<OBJECT PLACE-MAT
	(IN GAZEBO-TABLE)
	(SYNONYM MAT PLACEMAT %<ITA TOVAGLIETTA>)
	(ADJECTIVE PLACE)
	(DESC %<TRAD "tovaglietta" "place mat">)
	(FLAGS TAKEBIT SURFACEBIT CONTBIT OPENBIT %<ITA FEMBIT>)
	(ACTION PLACE-MAT-FCN)
	(SIZE 12)
	(CAPACITY 20)>

<OBJECT TEAPOT
	(IN GAZEBO-TABLE)
	(SYNONYM TEAPOT POT %<ITA TEIERA>)
	(ADJECTIVE CHINA TEA %<ITA PORCELLANA>)
	(DESC %<TRAD "teiera di porcellana" "china teapot">)
	(FLAGS TAKEBIT TRANSBIT CONTBIT OPENBIT %<ITA FEMBIT>)
	(CAPACITY 4)
	(ACTION TEAPOT-F)>

<ROUTINE TEAPOT-F ()
	 <COND (<VERB? CLOSE>
		<TELL %<TRAD "La teiera non ha il coperchio." "The teapot has no lid."> CR>)>>

<OBJECT WATER
	(SYNONYM WATER QUANTITY LIQUID H2O %<ITA ACQUA LIQUIDO>)
	(DESC %<TRAD "acqua" "quantity of water">)
	(FLAGS TAKEBIT DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-FCN)
	(LDESC %<TRAD "Qui c'è dell'acqua." "There is some water here.">)
	(SIZE 4)>

<OBJECT SALTY-WATER
	%<ITA (ADJECTIVE SALATA)>
	(SYNONYM WATER QUANTITY LIQUID H2O %<ITA ACQUA LIQUIDO>)
	(DESC %<TRAD "acqua salata" "quantity of salty water">)
	(FLAGS TAKEBIT DRINKBIT %<ITA FEMBIT MASSABIT>)
	(ACTION WATER-FCN)
	(LDESC %<TRAD "Qui c'è dell'acqua." "There is some water here.">)
	(SIZE 4)>

<OBJECT GOLD-KEY
	(IN UNICORN)
	(SYNONYM KEY TREASURE %<ITA CHIAVE CHIAVETTA TESORO>)
	(ADJECTIVE DELICATE GOLD %<ITA DELICATA ORO>)
	(DESC %<TRAD "delicata chiave d'oro" "delicate gold key">)
	(FLAGS STAGGERED NDESCBIT TAKEBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION UNICORN-FCN)
	(VALUE 15)
	(SIZE 3)>

<OBJECT RIBBON
	(IN UNICORN)
	(SYNONYM RIBBON %<ITA NASTRO>)
	(ADJECTIVE VELVET SATIN %<ITA VELLUTO RASO>)
	(DESC %<TRAD "nastro" "ribbon">)
	(ACTION UNICORN-FCN)
	(FLAGS NDESCBIT)>

<OBJECT ROSE
	(SYNONYM ROSE %<ITA ROSA>)
	(ADJECTIVE BEAUTIFUL RED PERFECT %<ITA BELLA ROSSA PERFETTA>)
	(DESC %<TRAD "rosa perfetta" "perfect rose">)
	(FLAGS TAKEBIT %<ITA FEMBIT>)
	(SIZE 1)
	(ACTION ROSE-F)>

<ROUTINE ROSE-F ()
	 <COND (<VERB? SMELL>
		<TELL
%<TRAD "A differenza dei tuoi sforzi qui, questa ne esce profumata come una rosa." "Unlike your efforts here, it comes out smelling like a rose.">CR>)
	       (<VERB? EXAMINE>
		<TELL %<TRAD "Una rosa è una rosa è una rosa...." "A rose is a rose is a rose...."> CR>)>>

<OBJECT GENIE
	(SYNONYM DEVIL DEMON GENIE DJINN %<ITA DEMONE DIAVOLO GENIO>)
	(DESC %<TRAD "demone" "demon">)
	(FLAGS ACTORBIT INVISIBLE)
	(ACTION GENIE-FCN)
	(LDESC %<TRAD "Qui c'è un demone che fluttua a mezz'aria." "There is a demon floating in midair here.">)>

<OBJECT WIZARD
	(SYNONYM WIZARD MAGICIAN SORCEROR MAN %<ITA STREGONE MAGO UOMO>)
	(ADJECTIVE STRANGE LITTLE FROBOZZ OLD %<ITA STRANO PICCOLO VECCHIO>)
	(DESC %<TRAD "Stregone di Frobozz" "Wizard of Frobozz">)
	(LDESC
%<TRAD "Qui c'è lo Stregone di Frobozz, che ti osserva diffidente." "The Wizard of Frobozz is here, eyeing you warily.">)
	(FLAGS ACTORBIT CONTBIT OPENBIT)
	(ACTION WIZARD-FCN)>

<OBJECT WAND
	(IN WIZARD)
	(SYNONYM WAND %<ITA BACCHETTA>)
	(ADJECTIVE MAGIC %<ITA MAGICA>)
	(DESC %<TRAD "bacchetta magica dello Stregone" "Wizard's magic wand">)
	(FLAGS STAGGERED NDESCBIT TAKEBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION WAND-FCN)
	(VALUE 30)>

<OBJECT SWORD
	(IN INSIDE-BARROW)
	(SYNONYM SWORD ORCRIST GLAMDRING BLADE %<ITA SPADA LAMA>)
	(ADJECTIVE ELVISH OLD ANTIQUE %<ITA ELFICA VECCHIA ANTICA>)
	(DESC %<TRAD "spada elfica" "elvish sword">)
	(FLAGS TAKEBIT WEAPONBIT TRYTAKEBIT %<ITA FEMBIT>)
	(ACTION SWORD-FCN)
	(LDESC %<TRAD "Qui c'è un'antichissima spada elfica." "An Elvish sword of great antiquity is here.">)
	(FDESC %<TRAD "Per terra c'è una spada di fattura elfica." "A sword of Elvish workmanship is on the ground.">)
	(SIZE 30)>

<OBJECT REPELLENT
	(IN ROOM-8)
	(SYNONYM REPELLENT CAN %<ITA REPELLENTE BOMBOLETTA SPRAY>)
	(ADJECTIVE GRUE MAGIC %<ITA MAGICO>)
	(DESC %<TRAD "Repellente Magico per Grue Frobozz" "Frobozz Magic Grue Repellent">)
	(FLAGS TAKEBIT READBIT)
	(ACTION REPELLENT-FCN)
	(FDESC
%<TRAD "In un angolo c'è una bomboletta spray. A grandi lettere c'è scritto «Repellente Magico per Grue Frobozz»." "A spray can is in the corner. In large type is the legend \"Frobozz Magic
Grue Repellent\".">)
	(TEXT
%<TRAD "!!! REPELLENTE MAGICO PER GRUE FROBOZZ !!!| | Istruzioni per l'uso: applicare abbondantemente sulla creatura da proteggere. La durata dell'effetto è imprevedibile. Da usare solo al posto della morte!| | (Nessuna garanzia, né esplicita né implicita)" "!!! FROBOZZ MAGIC GRUE REPELLENT !!!|
|
Instructions for use: Apply liberally to creature to be protected.
Duration of effect is unpredictable. Use only in place of death!|
|
(No warranty expressed or implied)">)>

<ROOM DEAD-PALANTIR-1
	(IN ROOMS)
	(LDESC " ")
	(DESC %<TRAD "Stanza della nebbia rossa" "Room of Red Mist">)
	(WEST TO DEAD-PALANTIR-2)
	(FLAGS RLANDBIT ONBIT)
	(ACTION DEAD-PALANTIR)
	(GLOBAL GLOBAL-PALANTIR)>

<ROOM DEAD-PALANTIR-2
	(IN ROOMS)
	(LDESC " ")
	(DESC %<TRAD "Stanza della nebbia blu" "Room of Blue Mist">)
	(WEST TO DEAD-PALANTIR-3)
	(FLAGS RLANDBIT ONBIT)
	(ACTION DEAD-PALANTIR)
	(GLOBAL GLOBAL-PALANTIR)>

<ROOM DEAD-PALANTIR-3
	(IN ROOMS)
	(LDESC " ")
	(DESC %<TRAD "Stanza della nebbia bianca" "Room of White Mist">)
	(WEST TO DEAD-PALANTIR-4)
	(FLAGS RLANDBIT ONBIT)
	(ACTION DEAD-PALANTIR)
	(GLOBAL GLOBAL-PALANTIR)>

<ROOM DEAD-PALANTIR-4
	(LDESC " ")
	(IN ROOMS)
	(DESC %<TRAD "Stanza della nebbia nera" "Room of Black Mist">)
	(FLAGS RLANDBIT ONBIT)
	(ACTION DEAD-PALANTIR)>

<OBJECT GLOBAL-PALANTIR
	(IN LOCAL-GLOBALS)
	(SYNONYM SPHERE %<ITA SFERA PALANTIR>)
	(ADJECTIVE RED BLUE WHITE CRYSTAL %<ITA ROSSO ROSSA BLU BIANCO BIANCA CRISTALLO>)
	(DESC %<TRAD "palantir" "sphere">)
	(FLAGS NDESCBIT)
	(ACTION GLOBAL-PALANTIRS)>

<OBJECT FOOTPAD
	(IN GLOBAL-OBJECTS)
	(SYNONYM FOOTPAD %<ITA BRIGANTE>)
	(DESC %<TRAD "brigante" "footpad">)
	(ACTION FOOTPAD-F)>

<ROUTINE FOOTPAD-F ()
	 <COND (<VERB? EXAMINE>
		<TELL %<TRAD "Un brigante è un ladro." "A footpad is a thief."> CR>)>>

<OBJECT COMPASS
	%<ITA (FLAGS FEMBIT)>
	(IN GLOBAL-OBJECTS)
	(DESC %<TRAD "bussola" "compass">)
	(SYNONYM COMPASS %<ITA BUSSOLA>)
	(ACTION COMPASS-F)>

<ROUTINE COMPASS-F ()
	 <COND (<VERB? FIND>
		<TELL
%<TRAD "Ce l'hai addosso. E per tua fortuna, altrimenti ti perderesti senza speranza." "It's on your person. And lucky for you, or you would become hopelessly
lost."> CR>)
	       (<VERB? DROP THROW OVERBOARD>
		<TELL
%<TRAD "Non puoi liberartene. È un'estensione di te stesso." "You can't get rid of it. It is an extension of yourself."> CR>)
	       (<VERB? EXAMINE>
		<TELL
%<TRAD "È uno di quegli aggeggi con un ago e un quadrante con le otto direzioni principali. Semplice, ma efficace." "It's one of those gizmos with a needle and a card with the eight major
compass directions. Simple, but effective."> CR>)
	       (<VERB? READ>
		<TELL
%<TRAD "Non è una lettura molto interessante: solo le direzioni della bussola." "It doesn't make very interesting reading - just the compass directions."> CR>)
	       (T
		<TELL
%<TRAD "Non puoi farlo. E non chiedere perché." "You can't do that. And don't bother to ask why."> CR>)>>

