# Glossario e regole di traduzione

## Regole di stile

- Seconda persona singolare, tempo presente, come l'originale ("Sei in un campo...").
- Tono: ironico e asciutto come quello di Infocom. Le battute vanno adattate,
  non tradotte alla lettera: se un gioco di parole non funziona in italiano, se ne
  inventa uno equivalente e si annota qui sotto.
- Nomi propri inventati (Frobozz, Flathead, zorkmid, grue...) restano invariati.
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
| l / look | g / guarda | |
| i / inventory | i / inventario | |
| x / examine | x / esamina | |
| z / wait | z / aspetta | |
| again / g | ancora / r (ripeti) | g è già "guarda" |
| save / restore / restart / quit | salva / carica / ricomincia / esci | |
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
| rug / trap door | tappeto / botola | |
| troll | troll | |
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
| Taken. / Dropped. | Preso. / Lasciato. | concordare il genere se possibile |

## Messaggi del parser (da riscrivere, non tradurre)

L'originale risponde spesso in modo criptico ("I don't know the word..."). In
italiano i messaggi devono spiegare cosa non va e suggerire come scriverlo,
ad esempio: "Non conosco la parola «xyz». Prova con un verbo semplice, come
PRENDI, APRI o GUARDA."
