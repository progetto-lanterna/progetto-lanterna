# File comuni ai giochi

I file G (`gparser`, `gsyntax`, `gverbs`, `gmain`, `gclock`, `gglobals`,
`gmacros`) sono il parser e i verbi generici che Infocom condivideva fra i tre
Zork, con le differenze gestite da `ZORK-NUMBER`. Fino al 2026 ogni gioco ne
aveva una copia: quelle di Zork II e III erano identiche fra loro, quella di
Zork I differiva solo per codice commentato (compilate, davano story file
identici byte per byte). Qui c'è un'unica copia, partita da quella di Zork I.

Contiene anche le modifiche del Progetto Lanterna: compatibilità v3/v5 (in
fondo a `gmacros.zil`) e il parser italiano (vedi `docs/PARSER.md`), in due
file nuovi, usati solo in v5:
- `normalizza.zil`: accenti, elisioni, pronomi, parole con più ruoli;
- `vocabolario.zil`: articoli, preposizioni, direzioni e verbi italiani;
- `italiano.zil`: articoli e desinenze per i messaggi (THE, A, NEL, FIN...).

I build copiano questa cartella e poi quella del gioco: se un gioco ha un suo
file con lo stesso nome, vale il suo.

Licenza: MIT, Copyright (c) 2025 Microsoft (vedi `LICENSE`); modifiche del
Progetto Lanterna: MIT, Copyright (c) 2026 Cristian Castellari.
