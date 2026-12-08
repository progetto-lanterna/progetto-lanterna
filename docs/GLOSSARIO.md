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
| Dungeon Master | Signore del Sotterraneo | provvisorio |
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
| river | fiume | gelido |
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
