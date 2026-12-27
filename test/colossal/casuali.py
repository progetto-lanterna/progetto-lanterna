"""Prepara partite casuali per il confronto con Open Adventure: l'inizio di una partita
registrata (così si arriva anche in fondo alla caverna), poi comandi a caso.

    python test/colossal/casuali.py CARTELLA-OPEN-ADVENTURE CARTELLA-USCITA [seme] [quante]

I file finiscono in CARTELLA-USCITA/tests. Lì si fa giocare l'originale compilato (advent),
senza eco dei comandi doppia, e poi si confronta:

    ls *.log | sed 's/.log$//' | xargs -P 6 -I{} sh -c './advent < {}.log > {}.chk'
    python test/colossal/partite.py CARTELLA-USCITA

L'originale ha un errore: 'take' da solo dove c'è un oggetto che sta in due posti (la grata, la
scala) legge fuori dalla tabella. In vcarry() di actions.c, dopo obj = ...atloc, va aggiunto
    if (obj >= NOBJECTS) obj -= NOBJECTS;
"""
import pathlib, random, re, sys
import yaml
from partite import SALTATE

OA, USCITA = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]) / 'tests'
caso = random.Random(int(sys.argv[3]) if len(sys.argv) > 3 else 1)
QUANTE = int(sys.argv[4]) if len(sys.argv) > 4 else 600
dati = yaml.safe_load((OA / 'adventure.yaml').read_text(encoding='utf-8'))

def parole(chiave):
    voci = [v[1] if isinstance(v, (list, tuple)) else next(iter(v.values())) for v in dati[chiave]]
    return [p for v in voci for p in v.get('words') or []]

VIETATE = ('save', 'suspe', 'pause', 'resum', 'resta', 'quit', 'seed', 'waste')
MOTI, OGGETTI = parole('motions'), parole('objects')
AZIONI = [a for a in parole('actions') if not a.startswith(VIETATE)]
VERBI = ('take drop throw wave kill open lock feed eat drink fill pour rub read break wake find fly say '
         'listen light extinguish fee fie foe foo').split()
ALTRI = ['y', 'on', 'off', 'take axe', 'throw axe', 'take lamp', 'kill dwarf', 'feed bear', 'take bird',
         'drop bird', 'take chain', 'throw eggs']
STRANI = ['pippo', 'go pippo', 'take pippo', '12', 'take lamp now', 'score', 'inven']

def comando():
    s = caso.choice
    r = caso.random()
    if r < .30: return s(['n', 's', 'e', 'w', 'u', 'd', 'ne', 'nw', 'se', 'sw', 'in', 'out', 'back', 'look'])
    if r < .42: return s(MOTI)
    if r < .60: return s(VERBI) + ' ' + s(OGGETTI)
    if r < .72: return s(AZIONI) + ' ' + s(OGGETTI)
    if r < .80: return s(AZIONI)
    if r < .84: return s(OGGETTI)
    if r < .88: return s(OGGETTI) + ' ' + s(AZIONI + OGGETTI)
    if r < .92: return s(AZIONI + MOTI) + ' ' + s(MOTI + AZIONI)
    return s(STRANI) if r < .95 else s(ALTRI)

partite = [p for p in sorted((OA / 'tests').glob('*.log')) if p.stem not in SALTATE]
USCITA.mkdir(parents=True, exist_ok=True)
for i in range(QUANTE):
    p = caso.choice(partite)
    c = [r for r in p.read_text(encoding='utf-8').split('\n') if r.strip() and not r.startswith('#')]
    c = c[:caso.randint(2, len(c))]
    if not any(r.startswith('seed') for r in c):
        c.insert(1, f'seed {caso.randint(-9, 2000000000)}')
    c += [comando() for _ in range(caso.randint(60, 250))]
    (USCITA / f'{i:04}-{p.stem}.log').write_text('\n'.join(c) + '\n', encoding='utf-8', newline='\n')
