# Glossario e regole di traduzione

## Regole di stile

- Seconda persona singolare, tempo presente, come l'originale ("Sei in un campo...").
- Tono: ironico e asciutto come quello di Infocom. Le battute vanno adattate,
  non tradotte alla lettera: se un gioco di parole non funziona in italiano, se ne
  inventa uno equivalente e si annota qui sotto.
- Nomi propri inventati: si usano quelli del manuale italiano di Zork I già noto
  ai giocatori italiani (vedi «Nomi propri» qui sotto), così chi l'ha letto
  ritrova gli stessi nomi. Quelli che non vi compaiono (Frobozz, zorkmid, grue...)
  restano invariati.
- Il genere grammaticale di ogni oggetto va deciso nel sorgente (proprietà di
  genere/numero), perché il parser e i messaggi devono concordare
  ("la lanterna è accesa" / "il sacco è aperto").
- Lettere accentate vere (à è é ì ò ù), mai l'apostrofo al posto dell'accento.
- Le parole del dizionario contano solo i primi 9 caratteri in v5 (le lettere
  accentate "costano" di più): controllare che due parole diverse non diventino uguali.

## Comandi brevi (da mantenere)

| Inglese | Italiano | Note |
|---------|----------|------|
| n s e w | n s e o | o = ovest |
| ne nw se sw | ne no se so | |
| u / d | su / giù (anche "giu") | |
| l / look | l / guarda | |
| i / inventory | i / inventario | |
| x / examine | x / esamina | |
| z / wait | z / aspetta | |
| again / g | ancora, g | g resta "ripeti" come in inglese |
| save / restore / restart / quit | salva / carica, ripristina / ricomincia / fine, basta | esci = EXIT (esci dalla barca) |
| undo | annulla | |

## Termini ricorrenti

| Inglese | Italiano | Note |
|---------|----------|------|
| The Great Underground Empire | il Grande Impero Sotterraneo | |
| grue | grue (m.) | "Rischi di essere divorato da un grue." |
| brass lantern | lanterna d'ottone | |
| white house | casa bianca | minuscolo |
| mailbox | cassetta delle lettere | |
| leaflet | volantino | |
| trophy case | teca dei trofei | |
| elvish sword | spada elfica | |
| skeleton key | chiave scheletro (Skeleton Key) | oggetto leggendario: si cita il nome originale |
| Ulysses / Odysseus | Ulisse / Odisseo / Nessuno | per il ciclope; "Nessuno" è il nome che Ulisse dà a Polifemo |
| rug / trap door | tappeto / botola | |
| troll | troll | |
| songbird | pettirosso | l'uccello vero della foresta; non "canarino", che è quello meccanico (canary): come nell'originale, due nomi distinti |
| thief | ladro | |
| cyclops | ciclope | |
| treasure | tesoro | |
| zorkmid | zorkmid | moneta, invariato |
| Flood Control Dam #3 | Diga di Contenimento n. 3 | |
| Wizard of Frobozz | Stregone di Frobozz | |
| Volcano Gnome / Gnome of Zurich | Gnomo del Vulcano / Gnomo di Zurigo | "lo Gnomo" |
| crystal sphere (palantir) | palantir (m.) | Zork II: il nome si tiene (rimanda al Signore degli Anelli); "il palantir rosso" |
| Frobozz Magic Grue Repellent | Repellente Magico per Grue Frobozz | |
| Dungeon Master | Signore del Sotterraneo | |
| Land of Shadow / hooded figure | Terra delle Ombre / figura incappucciata | Zork III; la figura è femminile anche nei messaggi ("la tua avversaria") |
| Royal Puzzle | Puzzle Reale | nella piantina `AA` = arenaria (SS), `MM` = marmo |
| Guardians of Zork | Guardiani di Zork | |
| Scenic Vista | Vista Panoramica | |
| waybread | pan di via | come nel Signore degli Anelli |
| GUE (date) | GIS | Grande Impero Sotterraneo: "777 GIS" |
| Your potential is X of a possible 7 | Il tuo potenziale è X su un massimo di 7 | punteggio di Zork III |
| Room Spinner / Pressurizer / Temporizer | Girastanze / Pressurizzatore / Temporizzatore Magico Frobozz | le tre macchine del museo |
| Frobozz Magic Boat Company | Compagnia Frobozz Barche Magiche | |
| It is pitch black. | È buio pesto. | |
| Time passes... | Il tempo passa... | |
| You can't go that way. | Di lì non si passa. | |
| Taken. / Dropped. | Preso. / Lasciato. | con il genere dell'oggetto (Presa., Lasciate.) |
| Done. | Fatto. | |
| You are carrying: | Porti con te: | inventario |
| There is a X here. | C'è un X qui. | plurale: Ci sono; sostanze: C'è dell'acqua qui. |
| (providing light) | (acceso/accesa) | |
| The X contains: | Il X contiene: | |
| You can't see any X here! | Qui non c'è traccia di «X»! | la parola è quella scritta dal giocatore |
| lurking grue | grue in agguato | |

## Stanze di Zork I

| Inglese | Italiano |
|---------|----------|
| West of House | A ovest della casa |
| Stone Barrow | Tumulo di pietra |
| North of House | A nord della casa |
| South of House | A sud della casa |
| Behind House | Dietro la casa |
| Forest | Foresta |
| Forest Path | Sentiero nella foresta |
| Up a Tree | Su un albero |
| Clearing | Radura |
| Kitchen | Cucina |
| Attic | Soffitta |
| Living Room | Soggiorno |
| Cellar | Cantina |
| The Troll Room | La stanza del troll |
| East of Chasm | A est del baratro |
| Gallery | Galleria |
| Studio | Studio |
| Maze | Labirinto |
| Dead End | Vicolo cieco |
| Grating Room | Stanza della grata |
| Cyclops Room | Stanza del ciclope |
| Strange Passage | Passaggio strano |
| Treasure Room | Stanza del tesoro |
| Reservoir South | Bacino, lato sud |
| Reservoir | Bacino |
| Reservoir North | Bacino, lato nord |
| Stream View | Vista sul torrente |
| Stream | Torrente |
| Mirror Room | Stanza dello specchio |
| Cave | Grotta |
| Cold Passage | Passaggio freddo |
| Narrow Passage | Passaggio stretto |
| Winding Passage | Passaggio tortuoso |
| Twisting Passage | Passaggio sinuoso |
| Atlantis Room | Stanza di Atlantide |
| East-West Passage | Passaggio est-ovest |
| Round Room | Stanza rotonda |
| Deep Canyon | Canyon profondo |
| Damp Cave | Grotta umida |
| Loud Room | Stanza del frastuono |
| North-South Passage | Passaggio nord-sud |
| Chasm | Baratro |
| Entrance to Hades | Ingresso dell'Ade |
| Land of the Dead | Terra dei morti |
| Engravings Cave | Grotta delle incisioni |
| Egyptian Room | Stanza egizia |
| Dome Room | Stanza della cupola |
| Torch Room | Stanza della torcia |
| Temple | Tempio |
| Altar | Altare |
| Dam | Diga |
| Dam Lobby | Atrio della diga |
| Maintenance Room | Sala manutenzione |
| Dam Base | Base della diga |
| Frigid River | Fiume Frigido |
| White Cliffs Beach | Spiaggia delle Bianche Scogliere |
| Shore | Riva |
| Sandy Beach | Spiaggia sabbiosa |
| Sandy Cave | Grotta sabbiosa |
| Aragain Falls | Cascate Aragain |
| On the Rainbow | Sull'arcobaleno |
| End of Rainbow | Fine dell'arcobaleno |
| Canyon Bottom | Fondo del canyon |
| Rocky Ledge | Sporgenza rocciosa |
| Canyon View | Vista sul canyon |
| Mine Entrance | Ingresso della miniera |
| Squeaky Room | Stanza degli squittii |
| Bat Room | Stanza dei pipistrelli |
| Shaft Room | Stanza del pozzo |
| Smelly Room | Stanza maleodorante |
| Gas Room | Stanza del gas |
| Ladder Top | Cima della scala |
| Ladder Bottom | Fondo della scala |
| Timber Room | Stanza delle travi |
| Drafty Room | Stanza degli spifferi |
| Machine Room | Sala macchine |
| Coal Mine | Miniera di carbone |
| Slide Room | Stanza dello scivolo |

Altri nomi: Fiume Frigido (Frigid River), Bianche Scogliere (White Cliffs),
Monti Testapiatta, Grande Canyon, Cascate Aragain, Diga di Contenimento n. 3 (DC#3),
Terra dei Morti Viventi, Tumulo di pietra. Comando per la Stanza del frastuono: ECO (o ECHO).

## Stanze di Zork II

| Inglese | Italiano |
|---------|----------|
| Inside the Barrow | Dentro il tumulo |
| Narrow Tunnel | Galleria stretta |
| Foot Bridge | Passerella |
| Great Cavern | Grande caverna |
| Shallow Ford | Guado basso |
| Dark Tunnel | Galleria buia |
| North End of Garden | Giardino, lato nord |
| Gazebo | Gazebo |
| Formal Garden | Giardino all'italiana |
| Topiary | Siepi scolpite |
| Path Near Stream | Sentiero lungo il torrente |
| Marble Hall | Salone di marmo |
| Deep Ford | Guado profondo |
| Ledge in Ravine | Sporgenza nella gola |
| End of Ledge | Fine della sporgenza |
| Dragon Room | Stanza del drago |
| Dragon's Lair | Tana del drago |
| Fresco Room | Stanza degli affreschi |
| Stone Bridge | Ponte di pietra |
| Cool Room | Stanza fresca |
| Ice Room | Stanza del ghiaccio |
| Lava Tube | Condotto lavico |
| Cobwebby Corridor | Corridoio delle ragnatele |
| Room 8 | Stanza 8 |
| Menhir Room | Stanza del menhir |
| Kennel | Canile |
| Stairway | Scalinata |
| Oddly-angled Room | Stanza dagli angoli strani |
| Cerberus Room | Stanza di Cerbero |
| Crypt Anteroom | Anticamera della cripta |
| Crypt | Cripta |
| Landing | Pianerottolo |
| Guarded Room | Stanza sorvegliata |
| Wizard's Workshop | Laboratorio dello Stregone |
| Wizard's Workroom | Stanza di lavoro dello Stregone |
| Trophy Room | Sala dei trofei |
| Pentagram Room | Stanza del pentacolo |
| Aquarium Room | Stanza dell'acquario |
| Murky Room | Stanza torbida |
| Wizard's Quarters | Alloggi dello Stregone |
| Carousel Room | Stanza della giostra |
| Riddle Room | Stanza dell'indovinello |
| Pearl Room | Stanza della perla |
| Volcano Bottom | Fondo del vulcano |
| Volcano Core | Cuore del vulcano |
| Volcano Near Small Ledge | Vulcano presso la sporgenza piccola |
| Volcano by Viewing Ledge | Vulcano presso il belvedere |
| Volcano Near Wide Ledge | Vulcano presso la sporgenza larga |
| Narrow Ledge | Sporgenza stretta |
| Library | Biblioteca |
| Volcano View | Vista sul vulcano |
| Wide Ledge | Sporgenza larga |
| Dusty Room | Stanza polverosa |
| Lava Room | Stanza della lava |
| Low Room | Stanza bassa |
| Machine Room | Sala macchine |
| Dingy Closet | Sgabuzzino sudicio |
| Cage | Gabbia |
| Top of Well | Cima del pozzo |
| Circular Room | Stanza circolare |
| Tea Room | Sala da tè |
| Posts Room | Stanza dei pali |
| Pool Room | Stanza della pozza |
| Bank Entrance | Ingresso della banca |
| West Teller's Room | Sportello ovest |
| East Teller's Room | Sportello est |
| West Viewing Room | Sala consultazione ovest |
| East Viewing Room | Sala consultazione est |
| Small Room | Stanzetta |
| Vault | Caveau |
| Safety Depository | Deposito di sicurezza |
| Chairman's Office | Ufficio del presidente |
| Dreary Room | Stanza tetra |
| Tiny Room | Stanzino |
| Room of Red Mist | Stanza della nebbia rossa |
| Room of Blue Mist | Stanza della nebbia blu |
| Room of White Mist | Stanza della nebbia bianca |
| Room of Black Mist | Stanza della nebbia nera |

## Stanze di Zork III

| Inglese | Italiano |
|---------|----------|
| Royal Puzzle Entrance | Ingresso del Puzzle Reale |
| Side Room | Stanza laterale |
| Room in a Puzzle | Stanza nel puzzle |
| Hallway | Corridoio |
| Narrow Room | Stanza stretta |
| Inside Mirror | Dentro lo specchio |
| Button Room | Stanza del pulsante |
| Beam Room | Stanza del raggio |
| Engravings Room | Stanza delle incisioni |
| Dead End | Vicolo cieco |
| Damp Passage | Passaggio umido |
| East Corridor | Corridoio est |
| West Corridor | Corridoio ovest |
| South Corridor | Corridoio sud |
| Narrow Corridor | Corridoio stretto |
| Dungeon Entrance | Ingresso del Sotterraneo |
| North Corridor | Corridoio nord |
| Parapet | Parapetto |
| Prison Cell | Cella |
| Treasury of Zork | Tesoreria di Zork |
| Tight Squeeze | Strettoia |
| Crystal Grotto | Grotta di cristallo |
| Royal Hall | Sala reale |
| Great Door | Grande porta |
| Museum Entrance | Ingresso del museo |
| Jewel Room | Sala dei gioielli |
| Technology Museum | Museo della Tecnologia |
| Creepy Crawl | Cunicolo sinistro |
| Land of Shadow | Terra delle Ombre |
| Flathead Ocean | Oceano Testapiatta |
| Endless Stair | Scala Infinita |
| Junction | Incrocio |
| Barren Area | Landa desolata |
| Hairpin Loop | Tornante |
| Cliff Base | Base della scogliera |
| Cliff | Scogliera |
| Cliff Ledge | Sporgenza della scogliera |
| Foggy Room | Stanza nebbiosa |
| Lake Shore | Riva del lago |
| Aqueduct View | Vista sull'acquedotto |
| On the Lake | Nel lago |
| Underwater | Sott'acqua |
| Western Shore | Riva ovest |
| Scenic Vista | Vista Panoramica |
| Ladder Top | Cima della scala |
| Ladder Bottom | Fondo della scala |
| Timber Room | Stanza delle travi |
| Drafty Room | Stanza degli spifferi |
| Machine Room | Sala macchine |
| Room 8 | Stanza 8 |
| Sacrificial Altar | Altare sacrificale |
| Southern Shore | Riva sud |
| Dark Place | Luogo buio |
| Key Room | Stanza della chiave |
| Aqueduct | Acquedotto |
| High Arch | Arcata alta |
| Water Slide | Scivolo d'acqua |

## La Grotta Colossale

I testi sono in `giochi/colossal/testi.yaml`. Qui i termini da tenere uguali in tutto il gioco.

| Inglese | Italiano | Note |
|---------|----------|------|
| building | casetta | vale anche «edificio» come comando |
| stream / streambed | ruscello / letto del ruscello | |
| gully | canalone | |
| slit | fessura | |
| depression | avvallamento | |
| grate | grata | |
| crawl | passaggio da fare strisciando | «strisciare», mai «crawl» |
| cobbles / debris | ciottoli / detriti | |
| crack / fissure / chasm | crepa / crepaccio / baratro | tre cose diverse |
| pit | pozzo | |
| Hall of Mists | Sala delle Nebbie | |
| Hall of the Mountain King | Antro del Re della Montagna | il titolo italiano del brano di Grieg |
| rod | verga | |
| Twopit Room / Slab Room / Soft Room | Stanza dei Due Pozzi / del Lastrone / Morbida | |
| Swiss Cheese Room | Stanza del Groviera | |
| Bedquilt | Trapunta | |
| Plover Room, plover's egg | Stanza del Piviere, uovo di piviere | l'uovo suggerisce la parola magica: «piviere» e «plover» valgono tutt'e due |
| dark-room | camera oscura | il gioco con la fotografia funziona anche in italiano |
| Witt's End | Disperazione di Witt | da «at wit's end», non sapere più che fare |
| Mirror Canyon / Giant Room / Barren Room | Canyon dello Specchio / Stanza del Gigante / Stanza Brulla | |
| main office / repository | ufficio principale / deposito | |
| XYZZY, PLUGH, Y2, FEE FIE FOE FOO | invariati | parole magiche |
| Foof! | Fuff! | il salto delle parole magiche |
| "traffic in precious stones... Caution!" | «far traffico di pietre preziose... Attenzione!» | i colori delle gemme sono quelli del semaforo |
| bare hands / bear hands | «A mani nude? Contro le zampe *SUE*??» | il gioco di parole bare/bear si perde |
| Dungeon-Master | Signore del Sotterraneo | come in Zork III |
| little dwarf | piccolo nano | |
| leporine appendage | appendice leporina | si tiene il gioco: è una zampa di coniglio |
| pining for the fjords | gli mancano i fiordi | citazione dei Monty Python |
| "You're in X." | "Sei in X." | descrizione breve, dalla seconda visita |
| piedi, pollici | metri, centimetri | arrotondati |

Il giocatore non ha genere: niente «sei arrivato» o «ti sei perso», si gira la frase.

## Incantesimi dello Stregone (Zork II)

Sempre con la F iniziale, come nell'originale. Sono anche parole che il giocatore
dice (di' "fluttua").

| Inglese | Effetto | Italiano |
|---|---|---|
| Feeble | debolezza | Fiacca |
| Fumble | ti cadono le cose | Frolla (mani di pastafrolla) |
| Fear | paura | Fifa |
| Filch | furto | Frega |
| Freeze | paralisi | Fermo |
| Fall | cadute | Frana |
| Ferment | ubriachezza | Fiasco |
| Fierce | furia | Feroce |
| Float | levitazione | Fluttua |
| Fireproof | immunità al fuoco | Fiammifugo |
| Fence | recinto invisibile | Fossato |
| Fantasize | visioni | Fantastica |
| Fry / Fluoresce / Fudge | esclamazioni | Friggi / Fluoresci / Fondente |

## Nomi propri

Dal manuale italiano di Zork I. Il manuale stesso non va copiato (è materiale
Infocom/Activision): da lì prendiamo solo i nomi.

| Inglese | Italiano | Note |
|---------|----------|------|
| Flathead (dinastia) | Testapiatta | |
| Lord Dimwit Flathead the Excessive | Lord Stoltonio Testapiatta l'Eccessivo | Zork I, guida della diga |
| Flathead Mountains | Monti Testapiatta | |
| Flathead Ocean | Oceano Testapiatta | Zork II/III |
| Flatheadia | Testapiattopoli | |
| J. Pierpont Flathead | J. Pierpont Testapiatta | Zork II, il ritratto |
| Great Sea | Grande Mare | |
| Duncanthrax the Bellicose | Duncanthrax il Bellicoso | |
| Belwit the Flat / Frobwit the Flatter | Belwit il Piatto / Frobwit il Piattissimo | |
| Loowit Flathead / Idwit Flathead | Scemonio Testapiatta / Idiotonio Testapiatta | |
| Entharion the Wise | Entharion il Saggio | |
| Double Fanucci | Doppio Fanucci | gioco di carte |
| Royal Museum / Royal Treasury | Museo Reale / Tesoreria Reale | |
| GUE (anni) | GIS | "nel 783 GIS" |
| Quendor, Egreth, Antharia, Mithicus, Frobozz, FrobozzCo, zorkmid, bloit | invariati | |

## Imprecazioni

Letterali, come l'originale (shit, fuck, damn): merda, cazzo, fanculo,
vaffanculo, dannazione, maledizione, accidenti. La risposta del gioco si
traduce fedelmente anche lei.

## Messaggi del parser (da riscrivere, non tradurre)

L'originale risponde spesso in modo criptico ("I don't know the word..."). In
italiano i messaggi devono spiegare cosa non va e suggerire come scriverlo,
ad esempio: "Non conosco la parola «xyz». Prova con un verbo semplice, come
PRENDI, APRI o GUARDA."

## Oggetti di Zork I: parole per il parser

Nomi e aggettivi italiani che il parser riconosce (in `1dungeon.zil` e
`gglobals.zil`, dentro `%<ITA ...>`). Senza accenti: la normalizzazione li
toglie dall'input. Gli aggettivi si possono scrivere prima o dopo il nome, e
con "di" (`cassetta delle lettere`, `pentola d'oro`). Il testo che il gioco
stampa (DESC) si decide con la traduzione dei testi, passo 6.

| Oggetto (DESC originale) | Nomi | Aggettivi |
|--------------------------|------|-----------|
| board | asse, assi, tavola, tavole |  |
| set of teeth | denti, dentiera |  |
| surrounding wall | muro, muri, mura, parete, pareti | circostante, circostanti |
| granite wall | muro, parete | granito |
| songbird | pettirosso, uccello, uccellino |  |
| white house | casa | bianca, bella, coloniale |
| forest | foresta, bosco, alberi, pini, abeti |  |
| tree | albero, ramo, rami | grande |
| mountain range | montagne, montagna, monti, catena | invalicabile, invalicabili |
| water | acqua |  |
| quantity of water | acqua, liquido |  |
| kitchen window | finestra, finestrella | cucina, piccola |
| chimney | camino, canna | buio, stretto |
| number of ghosts | fantasmi, spiriti, demoni | invisibili, malvagi |
| crystal skull | teschio, cranio, tesoro | cristallo |
| basket | cesto, cestello, montavivande, gabbia | calato |
| basket | cesto, cestello, montavivande, gabbia |  |
| lunch | pranzo, cibo, panino, cena | piccante, peperoncino |
| bat | pipistrello, vampiro | vampiro, squilibrato |
| brass bell | campana, campanella | piccola, ottone |
| red hot brass bell | campana, campanella | ottone, rovente, rossa, piccola |
| bloody axe | ascia, scure | insanguinata |
| bolt | bullone, dado | metallo, grande |
| green bubble | bolla | piccola, verde, plastica |
| altar | altare |  |
| black book | libro, preghiera, pagina, libri | grande, nero |
| broken lantern | lampada, lanterna | rotta |
| sceptre | scettro, tesoro | appuntito, egizio, antico, smaltato |
| broken timber | travi, trave, mucchio, legname | legno, rotte, rotta |
| chute | scivolo, rampa | ripido, metallo, tortuoso |
| kitchen table | tavolo, tavola | cucina |
| table | tavolo, tavola |  |
| brown sack | sacco, sacchetto | marrone, allungato, puzzolente |
| group of tool chests | cassetta, cassette, casse, gruppo | attrezzi |
| yellow button | pulsante, bottone, interruttore | giallo |
| brown button | pulsante, bottone, interruttore | marrone |
| red button | pulsante, bottone, interruttore | rosso |
| blue button | pulsante, bottone, interruttore | blu |
| trophy case | teca, vetrina | trofei |
| carpet | tappeto | grande, orientale |
| chalice | calice, coppa, argento, tesoro | argento, inciso |
| clove of garlic | aglio, spicchio |  |
| crystal trident | tridente, forcone, tesoro | poseidone, cristallo |
| cyclops | ciclope, mostro, occhio | affamato, gigante |
| dam | diga, chiusa, chiuse, paratoia, paratoie |  |
| trap door | botola, porta, coperchio | polverosa |
| boarded window | finestra | sbarrata, inchiodata |
| door | porta | principale, ingresso, sbarrata, inchiodata |
| stone door | porta | enorme, pietra |
| stone barrow | tumulo, tomba | massiccio, pietra |
| glass bottle | bottiglia, contenitore | trasparente, vetro |
| crack | crepa, fessura | stretta |
| gold coffin | bara, sarcofago, tesoro | oro, massiccia |
| grating | grata, griglia |  |
| hand-held air pump | pompa | piccola, mano, aria |
| huge diamond | diamante, tesoro | enorme |
| jade figurine | statuetta, figurina, tesoro | squisita, giada |
| nasty knife | coltello, coltelli, coltellaccio, lama | cattivo, affilato |
| skeleton | ossa, scheletro, corpo |  |
| burned-out lantern | lanterna, lampada | arrugginita, bruciata, esaurita, inutile |
| leather bag of coins | borsa, sacchetto, monete, tesoro | vecchia, cuoio |
| brass lantern | lanterna, lampada, luce | ottone |
| large emerald | smeraldo, tesoro | grande |
| leaflet | volantino, opuscolo, pubblicita, posta | piccolo |
| leak | perdita, falla, tubo, gocciolio |  |
| machine | macchina, coperchio, asciugatrice |  |
| magic boat | barca, gommone, canotto, zattera | gonfiata, gonfiato, magica, magico, plastica |
| small mailbox | cassetta, buca | piccola, lettere, posta |
| matchbook | fiammiferi, fiammifero, bustina | fiammiferi |
| mirror | specchio, riflesso | enorme |
| mirror | specchio, riflesso | enorme |
| painting | quadro, dipinto, tela, tesoro | bello, bellissimo |
| pair of candles | candele, paio, coppia | accese |
| small piece of vitreous slag | scoria, pezzo, pezzetto | piccolo, vetrosa, vetroso |
| pile of bodies | corpi, corpo, resti, cadaveri, mucchio | straziati |
| pile of leaves | foglie, foglia, mucchio |  |
| punctured boat | barca, gommone, canotto, mucchio, plastica | plastica, forata, forato, bucata, bucato, grande |
| pile of plastic | barca, gommone, canotto, mucchio, plastica, valvola | plastica, gonfiabile |
| platinum bar | lingotto, barra, platino, tesoro | platino, grande |
| pot of gold | pentola, oro, tesoro | oro |
| prayer | preghiera, iscrizione | antica, vecchia |
| wooden railing | ringhiera, parapetto | legno |
| rainbow | arcobaleno |  |
| river | fiume | gelido, frigido |
| canyon | canyon, gola | grande |
| Aragain Falls | cascate, cascata | aragain |
| cavern (vista sul canyon) | caverna, grotta | grande, buia |
| red buoy | boa | rossa |
| rope | corda, fune, rotolo | grande, canapa |
| rusty knife | coltello, coltelli | arrugginito |
| sand | sabbia |  |
| sapphire-encrusted bracelet | bracciale, braccialetto, gioiello, zaffiro, zaffiri, tesoro | zaffiri |
| screwdriver | cacciavite, attrezzo, attrezzi |  |
| skeleton key | chiave | scheletro |
| shovel | pala, attrezzo, attrezzi |  |
| small pile of coal | carbone, mucchio, mucchietto | piccolo |
| wooden ladder | scala | legno, traballante, stretta |
| beautiful jeweled scarab | scarabeo, insetto, tesoro | bello, bellissimo, scolpito, ingioiellato |
| large bag | sacco, borsa | grande, ladro |
| stiletto | stiletto, pugnale | crudele, malvagio |
| switch | interruttore |  |
| wooden door | porta, scritta, iscrizione | legno, gotica, strana, ovest |
| sword | spada, lama | elfica, vecchia, antica |
| ancient map | pergamena, mappa, carta | antica, vecchia |
| tan label | etichetta, scritte, clausole | marroncina, beige, piccole |
| thief | ladro, brigante, uomo, persona | losco, sospetto |
| pedestal | piedistallo | bianco, marmo |
| torch | torcia, fiaccola, avorio, tesoro | accesa, fiammeggiante, avorio |
| tour guidebook | guida, libro, libretto, libri | turistica |
| troll | troll | cattivo |
| trunk of jewels | baule, forziere, gioielli, tesoro | vecchio |
| tube | tubetto, dentifricio, pasta |  |
| viscous material | materiale, sostanza, poltiglia | viscoso, viscosa |
| wall with engravings | parete, muro, incisioni, iscrizione | vecchie, antiche |
| ZORK owner's manual | manuale, foglio, carta | zork, proprietario, piccolo |
| cliff | parete, pareti, scogliera, sporgenza, cornicione | rocciosa, scoscesa |
| white cliffs | scogliera, scogliere | bianca, bianche |
| wrench | chiave, attrezzo, attrezzi | inglese |
| control panel | pannello | controllo, comandi |
| bird's nest | nido | uccello |
| jewel-encrusted egg | uovo, tesoro | uccello, ingioiellato, tempestato |
| broken jewel-encrusted egg | uovo, tesoro | rotto, uccello, ingioiellato, tempestato |
| beautiful brass bauble | ninnolo, gingillo, tesoro | ottone, bello |
| golden clockwork canary | canarino, tesoro | meccanico, oro, dorato, carillon |
| broken clockwork canary | canarino, tesoro | rotto, meccanico, oro, dorato, carillon |
| blessings | benedizioni, grazie |  |
| stairs | scale, scala, scalinata, gradini, scalini | pietra, buie, marmo, minacciose, ripide |
| sailor | marinaio |  |
| ground | terra, terreno, suolo, pavimento |  |
| lurking grue | grue | sinistro, affamato, silenzioso |
| blast of air | polmoni, aria, bocca, fiato |  |
| you | stesso |  |
| cretin | avventuriero |  |
| passage | sentiero, passaggio, pista | foresta, stretto, lungo, tortuoso |

## Oggetti di Zork II: parole per il parser

In `2dungeon.zil`, come per Zork I. La DESC italiana è quella che il gioco stampa;
i messaggi intorno sono ancora in inglese fino alla traduzione dei testi.

| Oggetto (DESC originale) | DESC italiana | Nomi | Aggettivi |
|--------------------------|---------------|------|-----------|
| stream | torrente | torrente, ruscello | piccolo |
| chasm | baratro | baratro, abisso, burrone | profondo |
| mosses | muschi | muschio, muschi | luminoso, luminosi, fosforescente, fosforescenti |
| roses | rose | rose, roseto, cespuglio, pergolato |  |
| bridge | ponte | ponte | pietra, legno, traballante |
| tunnel | tunnel | galleria, cunicolo, passaggio | buio, buia, fumoso, fumosa |
| east wall | parete est | muro, parete | est, orientale |
| south wall | parete sud | muro, parete | sud, meridionale |
| west wall | parete ovest | muro, parete | ovest, occidentale |
| north wall | parete nord | muro, parete | nord, settentrionale |
| wish | desiderio | desiderio, benedizione |  |
| well | pozzo | pozzo | magico |
| unicorn | unicorno | unicorno | bello, bianco |
| unicorn | unicorno | unicorno, animale | bello, bianco |
| hedge | siepe | siepe, siepi |  |
| rotten wooden chest | baule di legno marcio | baule, cassa, forziere | legno, vecchio, marcio |
| golden dragon statuette | statuetta di drago d'oro | statuetta, drago, tesoro | oro |
| huge red dragon | enorme drago rosso | drago | rosso, enorme |
| huge dead dragon | enorme drago morto | drago, carcassa | rosso, enorme, morto |
| beautiful princess | bella principessa | principessa, donna, dama, ragazza | bella, giovane |
| door partly covered in cobwebs | porta coperta di ragnatele | porta | ragnatele, quercia, legno |
| enormous menhir | enorme menhir | menhir, masso, pietra, roccia, monolite | enorme, pesante, gigantesco |
| gigantic dog collar | gigantesco collare da cane | collare, tesoro | enorme, gigante, gigantesco, cane |
| wooden club | clava di legno | clava, mazza, bastone | legno, baseball |
| diamond shaped window | finestra a forma di diamante | finestra | luminosa, diamante, rombo |
| three-headed dog | cane a tre teste | cerbero, cane, mastino, mostro | enorme, gigante, tre, tricefalo |
| set of poled heads | teste sui pali | teste, testa, pali, palo |  |
| marble crypt | cripta di marmo | cripta, tomba, sepolcro | marmo |
| crypt door | porta della cripta | porta | cripta, nord |
| secret door | porta segreta | porta, lettera | sud, segreta |
| lizard | lucertola | lucertola, guardiano, custode, testa | brutta, cattiva |
| arcane item | oggetto arcano | alambicco, pergamena, pergamene, candele, coltelli | cera, piccoli, piccole |
| Wizard's workbench | banco da lavoro dello Stregone | banco, tavolo | lavoro, pesante, legno, stregone |
| ruby stand | supporto di rubino | supporto, supporti | cristallo, rubino |
| sapphire stand | supporto di zaffiro | supporto, supporti | cristallo, zaffiro |
| diamond stand | supporto di diamante | supporto, supporti | diamante, cristallo |
| black obsidian stand | supporto di ossidiana nera | supporto, supporti | ossidiana, nero, cristallo, strano |
| black crystal sphere | palantir nero | sfera, palla | cristallo, strano, strana, nero, nera |
| degree | diploma | diploma, laurea |  |
| set of used wands | bacchette usate | bacchette, bacchetta, rastrelliera, serie | consumate, usate |
| nicked swords | spade scheggiate | spada, spade | spuntate, scheggiate |
| small bottles | bottigliette | bottiglia, bottiglie, bottigliette | piccole |
| warning label | etichetta di avvertenza | etichetta, avviso | avvertenza |
| Wizard's trophy cabinet | teca dei trofei dello Stregone | teca, vetrina, armadio | trofei, stregone |
| smashed trophy cabinet | teca dei trofei in frantumi | teca, vetrina, armadio | rotta, frantumata, trofei, stregone |
| pentagram | pentacolo | pentacolo, pentagramma, stella, cerchio | grande, gesso, nero |
| aquarium | acquario | acquario, vetro, vasca | enorme |
| clear crystal sphere | palantir trasparente | sfera, palla | cristallo, bianco, bianca, trasparente, limpido, limpida |
| baby sea serpent | piccolo serpente marino | serpente, serpentello | piccolo, cucciolo, marino |
| dead sea serpent | serpente marino morto | serpente, serpentello | morto, piccolo, marino |
| stone door | porta di pietra | porta | grande, pietra |
| matchbook | bustina di fiammiferi | fiammiferi, fiammifero, bustina |  |
| Volcano Gnome | Gnomo del Vulcano | gnomo | vulcano |
| basket | cesta | mongolfiera, pallone, cesta, cesto | vimini |
| blue label | etichetta blu | etichetta | blu, azzurra |
| box | scatola | scatola, cassaforte, cassa | acciaio, arrugginita |
| braided wire | cavo intrecciato | cavo, filo, corda | intrecciato |
| brick | mattone | mattone | quadrato, argilla |
| debris from an explosion | detriti di un'esplosione |  |  |
| broken balloon | mongolfiera distrutta | mongolfiera, pallone, cesta | rotta, distrutta |
| round button | pulsante rotondo | pulsante, bottone | rotondo |
| square button | pulsante quadrato | pulsante, bottone | quadrato |
| triangular button | pulsante triangolare | pulsante, bottone | triangolare |
| card | biglietto | biglietto, cartoncino |  |
| cloth bag | sacco di stoffa | sacco, sacchetto, borsa | stoffa, tela |
| gaudy crown | corona pacchiana | corona, tesoro | pacchiana, vistosa |
| red crystal sphere | palantir rosso | sfera, palla | cristallo, rosso, rossa |
| fancy violin | violino pregiato | violino, stradivari | pregiato |
| glacier | ghiacciaio | ghiacciaio, ghiaccio, massa | freddo, gelato |
| stoppered glass flask filled with liquid | ampolla di vetro tappata, piena di liquido | ampolla, fiala, boccetta | vetro |
| green piece of paper | foglio di carta verde | foglio, pezzo, carta, istruzioni | verde |
| hole | buco | buco, foro, fessura |  |
| hook | gancio | gancio | piccolo |
| lamp | lanterna d'ottone | lanterna, lampada, luce | ottone |
| broken brass lantern | lanterna d'ottone rotta | lanterna, lampada, luce | rotta, ottone |
| large oblong table | grande tavolo oblungo | tavolo, tavola | grande, oblungo, rettangolare |
| mangled cage | gabbia contorta | gabbia | contorta, acciaio, distrutta |
| pearl necklace | collana di perle | collana, perle, tesoro |  |
| cake frosted with green letters | torta glassata con lettere verdi | torta, tortina, torte, glassa, lettera, lettere | verde, verdi, glassata |
| cake frosted with blue letters | torta glassata con lettere blu | torta, tortina, torte, glassa, lettera, lettere | blu, glassata |
| cake frosted with orange letters | torta glassata con lettere arancioni | torta, tortina, torte, glassa, lettera, lettere | arancione, arancioni, glassata |
| cake frosted with red letters | torta glassata con lettere rosse | torta, tortina, torte, glassa, lettera, lettere | rossa, rosse, glassata |
| leak | perdita | perdita, falla | grande |
| pool of tears | pozza di lacrime | pozza, lacrime | grande |
| priceless zorkmid | zorkmid inestimabile | moneta, zorkmid, oro, tesoro | oro, inestimabile, preziosa |
| Flathead stamp | francobollo Testapiatta | francobollo, tesoro | testapiatta |
| green book | libro verde | libro, copertina, libri | verde, elegante, pelle |
| blue book | libro blu | libro, copertina, libri | blu |
| white book | libro bianco | libro, copertina, libri | bianco, lucido |
| purple book | libro viola | libro, libri | viola |
| receptacle | recipiente | recipiente, contenitore | metallo |
| green piece of paper | robot |  |  |
| ruby | rubino | rubino, tesoro | enorme |
| steel box | scatola d'acciaio | scatola, cassetta | acciaio, ammaccata |
| solid steel cage | solida gabbia d'acciaio | gabbia | acciaio, solida |
| package of candy | pacchetto di dolci | pacchetto, dolci, cavallette, tesoro | candite, rare |
| wall with etchings | parete con incisioni | incisioni, muro, parete |  |
| black string | spago nero | spago, filo, cordino, miccia, rotolo | nero, sottile |
| wooden bucket | secchio di legno | secchio | legno |
| group of wooden posts | pali di legno | pali, palo | legno |
| stack of zorkmid bills | mazzetta di banconote in zorkmid | banconote, mazzetta, pila, soldi, denaro, tesoro | ordinata, zorkmid |
| portrait of J. Pierpont Flathead | ritratto di J. Pierpont Testapiatta | ritratto, quadro, dipinto, tesoro | testapiatta |
| bank brochure | opuscolo della banca | opuscolo, depliant, foglio | banca, piccolo, consumato |
| large stone cube | grande cubo di pietra | cubo, caveau, lettera | pietra, grande |
| shimmering curtain of light | cortina di luce scintillante | cortina, tenda, luce | scintillante |
| Gnome of Zurich | Gnomo di Zurigo | gnomo, zurigo | zurigo |
| safety deposit box | cassetta di sicurezza | cassetta | sicurezza, deposito |
| door made of oak | porta di quercia | porta | legno, quercia |
| barred window | finestra con le sbarre | finestra, inferriata | sbarrata |
| metal lid | coperchio di metallo | coperchio | metallo |
| table | tavolo | tavolo, tavola | polveroso, legno |
| narrow crack | crepa stretta | crepa, fessura | stretta |
| keyhole | buco della serratura | serratura, toppa, buco |  |
| letter opener | tagliacarte | tagliacarte |  |
| rusty iron key | chiave di ferro arrugginita | chiave | ferro, arrugginita |
| blue crystal sphere | palantir blu | sfera, palla | cristallo, blu, azzurro, azzurra |
| gazebo | gazebo | struttura | legno |
| table | tavolo | tavolo, tavola, tavolino |  |
| newspaper | giornale | giornale, quotidiano |  |
| place mat | tovaglietta | tovaglietta |  |
| china teapot | teiera di porcellana | teiera | porcellana |
| quantity of salty water | acqua salata | acqua, liquido | salata |
| delicate gold key | delicata chiave d'oro | chiave, chiavetta, tesoro | delicata, oro |
| ribbon | nastro | nastro | velluto, raso |
| roses | rosa perfetta | rosa | bella, rossa, perfetta |
| demon | demone | demone, diavolo, genio |  |
| Wizard's trophy cabinet | Stregone di Frobozz | stregone, mago, uomo | strano, piccolo, vecchio |
| Wizard's magic wand | bacchetta magica dello Stregone | bacchetta | magica |
| elvish sword | spada elfica | spada, lama | elfica, vecchia, antica |
| Frobozz Magic Grue Repellent | Repellente Magico per Grue Frobozz | repellente, bomboletta, spray | magico |
| sphere | palantir | sfera, palantir | rosso, rossa, blu, bianco, bianca, cristallo |
| footpad | brigante | brigante |  |
| compass | bussola | bussola |  |

## Oggetti di Zork III: parole per il parser

In `3dungeon.zil`, come per Zork I e II. Le parole uguali all'inglese nelle prime 9
lettere (repellente, robot) non sono ripetute.

| Oggetto (DESC originale) | DESC italiana | Nomi | Aggettivi |
|--------------------------|---------------|------|-----------|
| rubble | macerie | macerie, rocce, roccia, massi, masso |  |
| dust and debris | detriti polverosi | polvere, detriti |  |
| chasm | baratro | baratro, gola, burrone | roccioso, profondo |
| tunnel | tunnel | galleria, cunicolo, passaggio | buio, buia, fumoso, fumosa |
| eastern wall | parete est | muro, parete | est, orientale |
| southern wall | parete sud | muro, parete |  |
| western wall | parete ovest | muro, parete | ovest, occidentale |
| northern wall | parete nord | muro, parete |  |
| water | acqua | acqua |  |
| quantity of water | acqua | acqua, liquido |  |
| broken lantern | lanterna rotta | lampada, lanterna | rotta, ottone |
| lamp | lanterna d'ottone | lanterna, lampada, luce | ottone |
| sword | spada elfica | spada, lama | elfica, vecchia, antica |
| warning note | foglietto d'avviso | foglietto, foglio, biglietto, avviso, testo | piccolo, avviso |
| small slot | piccola fessura | fessura, feritoia | piccola |
| steel door | porta d'acciaio | porta | acciaio, metallo |
| very ancient book | libro antichissimo | libro, volume, testo | vecchio, antico, strano, antichissimo |
| southern wall | parete sud | muro, parete | sud, meridionale |
| northern wall | parete nord | muro, parete | nord, settentrionale |
| ladder | scala a pioli | scala |  |
| direction | direzione | direzione |  |
| Guardians of Zork | Guardiani di Zork | statua, guardiano, guardiani, guardie |  |
| compass rose | rosa dei venti | rosa | venti, bussola |
| dungeon master | Signore del Sotterraneo | signore, maestro, uomo, sotterraneo | sotterraneo |
| mirror | specchio | specchio, struttura |  |
| panel | pannello | pannello |  |
| stone channel | canale di pietra | canale, buco, foro | pietra |
| wooden wall | parete di legno | parete, muro | legno |
| runes | rune |  | scolpite, scolpita |
| T-bar | barra a T | barra |  |
| black panel | pannello nero | pannello, parete | nero, nera |
| bronze door | porta di bronzo | porta | bronzo |
| cell door | porta della cella | porta | legno, cella |
| compass arrow | freccia della bussola | freccia | bussola |
| large button | grosso pulsante | pulsante, bottone, tasto | grosso, grande |
| cell door | porta della cella | porta | chiusa, legno, cella |
| long pole | palo lungo | palo, asta | lungo, lunga, centrale |
| mahogany panel | pannello di mogano | pannello, parete | mogano |
| flaming pit | voragine infuocata | voragine, fossa, abisso | infuocata, fuoco |
| parapet | parapetto | parapetto |  |
| pine panel | pannello di pino | pannello, parete | pino |
| red beam of light | raggio di luce rossa | raggio, luce, fascio | rosso, rossa, luce |
| red button | pulsante rosso | pulsante, bottone, tasto | rosso |
| red panel | pannello rosso | pannello, parete | rosso, rossa |
| short pole | palo corto | palo, asta, impugnatura | corto, corta, piccolo |
| sundial | meridiana | meridiana, quadrante, indicatore, freccia, manopola |  |
| yellow panel | pannello giallo | pannello, parete | giallo, gialla |
| white panel | pannello bianco | pannello, parete | bianco, bianca |
| wooden bar | barra di legno | barra | legno |
| panel | spioncino | spioncino, sportello, pannello |  |
| wooden door | porta di legno | porta | legno |
| secret door | porta segreta | porta | segreta, pietra |
| old man | vecchio | vecchio, uomo, anziano | vecchio, anziano |
| hole | buco | buco, foro | rotondo |
| voices | voci |  | armate, armati |
| rock structure | formazione rocciosa |  |  |
| Royal Seal of Dimwit Flathead | Sigillo Reale di Stoltonio Testapiatta |  | grande, reale |
| cleft | fenditura | fenditura, spaccatura, crepa |  |
| gold machine | macchina d'oro | macchina, temporizzatore | tempo, oro, dorata |
| grey machine | macchina grigia | macchina, asciugatrice | grigia |
| black machine | macchina nera | macchina, tubi, fili, motori | nera |
| button | pulsante | pulsante, bottone, tasto |  |
| seat | sedile | cavità, spazio | piccola, piccolo, cavo |
| seat | sedile | sedile, sedia, poltrona |  |
| dial | manopola | manopola, quadrante |  |
| iron door | porta di ferro | porta | ferro |
| stone door | porta di pietra | porta | pietra, est |
| wooden door | porta di legno | porta | legno, nord |
| sceptre | scettro | scettro, gioielli | corona, reale |
| jewelled knife | pugnale ingioiellato | pugnale, coltello, gioielli | ingioiellato, corona |
| golden ring | anello d'oro | anello, gioielli | oro, corona |
| pedestal | piedistallo | piedistallo |  |
| steel cage | gabbia d'acciaio | gabbia | acciaio |
| plaque | targa | targa, testo, scritta |  |
| bronze plaque | targa di bronzo | targa, testo, scritta | bronzo |
| robot | robot | dispositivo |  |
| hooded figure | figura incappucciata | figura, ombra, persona, uomo, donna | incappucciata |
| hood | cappuccio | cappuccio |  |
| cloak | mantello | mantello |  |
| reeds | canne | canne, canna | malaticce |
| viewing table | tavolo panoramico | tavolo, superficie | panoramico |
| torch | torcia | torcia, fiaccola |  |
| burned-out torch | torcia spenta | torcia, fiaccola | spenta, bagnata |
| cliff | scogliera | scogliera, precipizio, rupe |  |
| stone wall | muro di pietra | muro, parete | pietra, massiccio |
| lake | lago | lago, acqua, superficie |  |
| golden amulet | amuleto d'oro | amuleto, oggetto | oro, luccicante |
| sand | sabbia | sabbia, fondo, fondale |  |
| lamp | lanterna | lanterna, lampada | ottone |
| plants and algae | piante e alghe | pianta, piante, alghe, alga |  |
| shiny object | oggetto luccicante | oggetto, amuleto | luccicante |
| ledge | sporgenza | sporgenza, cornice | larga |
| piece of waybread | pezzo di pan di via | pane, pan, pezzo | via, fresco |
| rope | corda | corda, fune | lunga |
| rope | corda | corda, fune | penzolante, lunga |
| tree | albero | albero, alberi | grande |
| wooden staff | bastone di legno | bastone | legno |
| broken staff | bastone spezzato | bastone | spezzato, rotto |
| chest | forziere | forziere, baule, cassa | chiuso, grande |
| man | uomo | uomo, amico |  |
| pile of assorted valuables | mucchio di oggetti preziosi | preziosi, tesoro, mucchio, oggetti | preziosi |
| broken timber | trave spezzata | travi, trave, mucchio, legname | legno, spezzata, spezzate |
| wooden ladder | scala di legno | scala | legno, traballante, stretta |
| Frobozz Magic Grue Repellent | Repellente Magico per Grue Frobozz | bomboletta, spray | magico |
| aqueduct | acquedotto | acquedotto, baratro | pietra |
| channel | canale | canale | acqua |
| moss and lichen | muschi e licheni | muschio, muschi, lichene, licheni |  |
| manhole cover | tombino | tombino, coperchio | grande, tombino |
| strange key | strana chiave | chiave | strana, arrugginita, lunga, corta, pesante, sottile, appuntita |
| indicator | indicatore | indicatore, quadrante |  |
| Viking Ship | nave vichinga | nave, barca | vichinga |
| vial | fiala | fiala, boccetta, odore, dono |  |
| heavy but invisible liquid | liquido pesante ma invisibile | liquido, pozione, contenuto, fluido | pesante, dolce, invisibile, profumato |
| Flathead Ocean | Oceano Testapiatta | oceano, mare, acqua | testapiatta |
| great rock | grande roccia | roccia, pietra | grande |
| fish | pesce | pesce |  |
