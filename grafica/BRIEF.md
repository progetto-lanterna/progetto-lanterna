# Brief per il generatore di immagini (Copilot o un'altra AI)

Ogni chat nuova parte da zero: il generatore non ricorda né lo stile né la casa.
Quindi, ogni volta:

1. Incolla il **messaggio iniziale** qui sotto.
2. Allega le **immagini di riferimento** (i sorgenti in `grafica/sorgenti/`):
   - per le scene della casa: `west-of-house.png` e `east-of-house.png` (in `north-of-house`
     il comignolo è sul lato sbagliato, meglio non usarla come riferimento);
   - per la foresta: `path.png`.
   (Se il generatore non accetta allegati, basta il messaggio: la casa è descritta lì.)
3. Passa **un luogo alla volta**, con il suo prompt (elenco più sotto).
4. Salva l'immagine come `grafica/sorgenti/<luogo>.png` (oppure incollala a Claude dicendo
   il luogo: la salva, la converte e la confronta col testo del gioco).

Lo stile finale (16 colori, 320x180, dithering) lo dà `web/grafica/pixelizza.py`: per
questo si può cambiare generatore senza perdere l'uniformità. Conta soprattutto che la
scena sia giusta e coerente con le altre.

## Messaggio iniziale

```
Ti chiederò una serie di illustrazioni per i luoghi di un'avventura testuale fantasy.
Regole per tutte le immagini:
- Stile: illustrazione di un'avventura grafica per home computer degli anni '80, pixel art a bassa risoluzione (circa 320x180, pixel grandi e ben visibili), palette limitata di 16 colori, contorni neri un po' abbozzati come uno schizzo, dithering per le sfumature, nessun anti-aliasing.
- Formato orizzontale largo, 16:9. Lascia un po' di spazio sopra e sotto il soggetto principale, perché l'immagine verrà ritagliata.
- Nessun personaggio, nessuna scritta leggibile, nessun logo, nessuna cornice.
- Atmosfera misteriosa ma non cupa. Stessa luce e stessa palette in tutte le scene all'aperto (giorno, cielo leggermente velato), salvo indicazioni diverse.
- Mostra solo il luogo, non oggetti sparsi che si potrebbero raccogliere.
- La casa che compare in molte scene è sempre la stessa: una casa coloniale americana di legno bianco a due piani, tetto a due falde grigio scuro, persiane verde scuro, un comignolo di mattoni rossi sul lato corto a sud. La porta d'ingresso, sul lato ovest, è sbarrata da assi inchiodate. È circondata da un prato e, più in là, da una foresta di latifoglie e abeti.
Se allego immagini, usale come riferimento per la casa, la palette e lo stile.
Rispondi a ogni mia richiesta con una sola immagine.
```

## Luoghi da fare

Spunta `[x]` quando l'immagine è in `grafica/sorgenti/`.

- [x] `west-of-house`, `path`, `east-of-house`, `north-of-house`
- [ ] `south-of-house`: Il lato sud della casa. Nessuna porta, tutte le finestre sbarrate da assi inchiodate. Su questo lato corto c'è il comignolo di mattoni. Davanti alla casa un po' di prato, e intorno il margine della foresta. Il sole è più alto e più caldo che nelle altre scene, le ombre sono corte.
- [ ] `kitchen`: L'interno della cucina della casa, una vecchia cucina di campagna in legno. Al centro un tavolo di legno usato di recente per preparare da mangiare (briciole, un tagliere), ma senza oggetti sopra. Sulla parete di destra una piccola finestra aperta, da cui entra la luce del giorno. Sul fondo, un passaggio verso un'altra stanza; in un angolo una scala di legno stretta che sale nel buio, e la bocca annerita di una vecchia canna fumaria. Luce calda, interni in penombra.
- [ ] `living-room`: Il soggiorno della casa, arredato in stile antico. Al centro del pavimento c'è un grande tappeto orientale. Contro una parete una teca dei trofei in legno e vetro, vuota. Sulla parete di sinistra una vecchia porta di legno inchiodata, con sopra una fascia di strani segni in stile gotico (solo decorativi, nessuna lettera leggibile). Sulla destra un'apertura verso la cucina, da cui entra un po' di luce. Atmosfera silenziosa, polvere nell'aria.
- [ ] `up-a-tree`: Vista dall'alto di un grande albero antico, a circa tre metri da terra, come se chi guarda fosse seduto fra i rami. In primo piano grossi rami nodosi e foglie; più in alto un ramo fuori portata. Sotto, fra le foglie, si vede il sentiero della foresta che passa ai piedi dell'albero. Luce del sole filtrata dalle foglie.
- [ ] `grating-clearing`: Una piccola radura chiusa da ogni lato da una foresta fitta e scura, che sembra impenetrabile. Il terreno è coperto di foglie secche e muschio. Un solo sentiero esce dalla radura verso chi guarda. Luce del giorno che scende dall'alto, al centro della radura, circondata dall'ombra degli alberi.

Poi (prompt da scrivere): radura a est (`clearing`), foresta (`forest-1`, forse una sola
immagine per le foreste simili), canyon (`canyon-view`, `cliff-middle`, `canyon-bottom`,
`end-of-rainbow`). Primo luogo buio: la soffitta (`attic`), da decidere come trattarlo.

## Correzioni utili

- Troppo moderno o troppo liscio: «più pixel art anni '80: pixel più grandi, meno colori, contorni neri».
- Scritte comparse nell'immagine: «togli ogni scritta, anche decorativa».
- Casa diversa dalle altre: «è la stessa casa delle immagini allegate: stessi colori, stesse persiane, stesso comignolo».
- Il generatore rifiuta o si blocca per il limite giornaliero: si continua il giorno dopo, o
  con un altro generatore, ripartendo dal messaggio iniziale.
