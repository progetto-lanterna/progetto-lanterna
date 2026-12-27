"""Rigioca con la nostra versione le partite registrate di Open Adventure (tests/*.log) e
controlla che le risposte siano quelle dell'originale (tests/*.chk).

    python test/colossal/partite.py CARTELLA-OPEN-ADVENTURE [story.z5] [partita...] [--italiano]

Con --italiano i comandi si traducono (take lamp -> prendi la lanterna) e le risposte devono
restare le stesse.

La story deve avere i testi originali: la compila compila.sh, in build/colossal-en.
Il comando $originale spegne l'italiano: restano i comandi e gli errori dell'originale.
Gli a capo non contano. Alla fine di un file l'originale chiude la partita da solo e stampa
i punti: qui si aggiungono 'quit' e 'y', e dei punti finali non si confronta il numero di turni.
Le partite in SALTATE provano i file di salvataggio o le opzioni del programma in C.
"""
import concurrent.futures as cf, difflib, pathlib, re, subprocess, sys, tempfile

RADICE = pathlib.Path(__file__).resolve().parents[2]
SALTATE = {
    # file di salvataggio dell'originale (qui si usano quelli della Z-machine)
    'badmagic', 'cheatresume', 'cheatresume2', 'illformed2', 'resumefail', 'resumefail2',
    'savefail', 'saveresume.1', 'saveresume.2', 'saveresume.3', 'saveresume.4', 'savetamper',
    'saveresumeopt',
    # opzione -o: il gioco del 1977, senza prompt e con altre regole
    'oldstyle',
}

def normale(testo):
    righe = [r for r in testo.replace('\r', '').split('\n')
             if not re.match(r'\[ .*Punti: .*\]$', r) and not re.match(r'(> )?#', r)]
    return ' '.join(' '.join(re.sub(r'^>(?=[^\s>])', '> ', r) for r in righe).split())

def minuscole(testo):
    """La Z-machine legge i comandi in minuscolo: la parola sconosciuta è ripetuta così."""
    return re.sub(r'know the word "[^"]*"', lambda m: m[0].lower(), testo)

def traduttore(oa):
    """Una funzione che scrive in italiano i comandi dell'originale: take lamp -> prendi la lanterna."""
    import yaml
    dati = yaml.safe_load((oa / 'adventure.yaml').read_text(encoding='utf-8'))
    it = yaml.safe_load((RADICE / 'giochi/colossal/italiano.yaml').read_text(encoding='utf-8'))
    parole = {}
    for tipo, chiave, mie in ((1, 'motions', 'moti'), (2, 'objects', 'oggetti'), (3, 'actions', 'azioni')):
        for v in dati[chiave]:
            k, v = v if isinstance(v, (list, tuple)) else next(iter(v.items()))
            for p in v.get('words') or []:
                parole.setdefault(p, (tipo, str(k), it[mie].get(k) or it[mie].get(str(k))))
    ARTICOLI = {'m': 'il', 'f': 'la', 'mp': 'i', 'fp': 'le'}
    def nome(v, art=True):
        parola = v[2].split()[0]
        a = ARTICOLI[v[1]] if art else ''
        if a in ('il', 'la') and parola[0] in 'aeiou':
            return "l'" + parola
        return f'{a} {parola}'.strip()
    def traduci(riga, risposta=''):
        p = [x.lower() for x in riga.split()]
        if p == ['no'] and risposta.strip() == 'OK' or 'know the word' in risposta:
            # 'no' da noi è nord-ovest, e le parole sconosciute non fanno passare il turno:
            # ASPETTA è un turno in cui non succede niente
            return 'aspetta'
        voci = [parole.get(x[:5]) for x in p]
        if not 0 < len(p) < 3 or any(not v or not v[2] for v in voci):
            return riga
        if len(p) == 2 and voci[0][0] == 3 and voci[0][1] not in ('SAY', 'GO') and voci[1][0] == 1:
            return traduci(p[1])            # 'take n': in inglese vale come 'n'
        if p == ['w']:
            return 'o'
        prima = voci[0][2].split()[0] if voci[0][0] != 2 else nome(voci[0][2], False)
        if len(p) == 1:
            return prima
        return prima + ' ' + (nome(voci[1][2]) if voci[1][0] == 2 else voci[1][2].split()[0])
    return traduci

def senza_parole(testo):
    """Toglie comandi ed eco delle parole scritte, che nelle partite in italiano sono diversi."""
    testo = re.sub(r'I see no .*? here\.', 'I see no X here.', testo)
    testo = re.sub(r'do with the .*?\?', 'do with the X?', testo)
    testo = re.sub(r'> (?:(?!> ).)*?\w+ what\? ', '> X what? ', testo)
    return re.sub(r'Okay, ".*?"', 'Okay, "X"', testo)

def prova(log, story, dove, traduci=None):
    comandi = [r for r in log.read_text(encoding='utf-8').split('\n') if not r.startswith('#')]
    if not comandi[-1]:
        comandi.pop()
    atteso = log.with_suffix('.chk').read_text(encoding='utf-8')
    if ' ' in comandi:
        # Una riga di soli spazi nell'originale vale un turno e una parola inutile; da noi
        # niente. Per restare in pari se ne scrive una che dà la stessa risposta.
        comandi = ['slab' if c == ' ' else c for c in comandi]
        atteso = re.sub(r'^>  $', '> slab', atteso, flags=re.M)
    atteso = minuscole(normale(atteso)).replace('Open Adventure 1.x -', 'Open Adventure -')
    aperto = bool(re.search(r'> You scored', atteso))
    copione = dove / (log.stem + '.txt')
    # se è rimasto in sospeso un oggetto, il primo 'quit' risponde 'Huh?'
    sospeso = bool(re.search(r'What do you want to do with the \w+\? > You scored', atteso))
    fine = ['quit'] * sospeso + ['quit', 'y'] if aperto else []
    originali = comandi + fine
    if traduci:
        # Anche i comandi del testo atteso, uno per uno, così le due parti si confrontano intere.
        pezzi = atteso.split('> ')
        for i, c in enumerate(comandi[:len(pezzi) - 1], 1):
            if pezzi[i].startswith(c := ' '.join(c.split())):
                if re.search(r'(?<!what)\?$|answer the question\.$', pezzi[i - 1].rstrip()) and c[:1] in ('y', 'n'):
                    comandi[i - 1] = c[:1]          # risposta a una domanda
                    pezzi[i] = c[:1] + pezzi[i][len(c):]
                    continue
                comandi[i - 1] = traduci(c, pezzi[i][len(c):])
                pezzi[i] = comandi[i - 1] + (' OK ' if 'know the word' in pezzi[i] else pezzi[i][len(c):])
        atteso = '> '.join(pezzi)
        originali = comandi + fine
    copione.write_text('\n'.join(([] if traduci else ['$originale']) + originali) + '\n', encoding='utf-8')
    r = subprocess.run([str(RADICE / 'motore/target/release/lanterna.exe'), str(story), '--script', str(copione)],
                       capture_output=True, timeout=50)
    avuto = minuscole(normale(r.stdout.decode('utf-8', 'replace') + r.stderr.decode('utf-8', 'replace')))
    if traduci:
        avuto, atteso = senza_parole(avuto), senza_parole(atteso.partition('> ')[1] + atteso.partition('> ')[2])
        avuto = avuto.partition('> ')[1] + avuto.partition('> ')[2]
    else:
        avuto = avuto.partition('> $originale ')[2]
    if aperto:
        avuto = avuto.replace('> quit Huh? ' * sospeso + '> quit Do you really want to quit now? > y OK You scored', '> You scored')
        senza = lambda t: re.sub(r'(You scored .*?, using )\d+ turns?', r'\1N turns', t)
        avuto, atteso = senza(avuto), senza(atteso)
    if avuto == atteso:
        return log.stem, None
    a, b = atteso.split('> '), avuto.split('> ')
    for i, (x, y) in enumerate(zip(a, b)):
        if x != y:
            return log.stem, f'comando {i} di {len(a)}\n   prima   {a[i-1][:150]!r}\n   atteso  {x[:400]!r}\n   avuto   {y[:400]!r}'
    return log.stem, f'lunghezza diversa: {len(a)} contro {len(b)}\n   atteso {a[-1][:300]!r}\n   avuto  {b[-1][:300]!r}'

def main():
    italiano = '--italiano' in sys.argv
    if italiano:
        sys.argv.remove('--italiano')
    oa = pathlib.Path(sys.argv[1]) / 'tests'
    story = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else RADICE / 'build/colossal-en/colossal.z5')
    if italiano:
        SALTATE.add('illformed')    # frasi sbagliate in inglese (no rub): in italiano la risposta è un'altra
    solo = set(sys.argv[3:])
    logs = [l for l in sorted(oa.glob('*.log')) if l.stem not in SALTATE and (not solo or l.stem in solo)]
    traduci = traduttore(pathlib.Path(sys.argv[1])) if italiano else None
    with tempfile.TemporaryDirectory() as d, cf.ThreadPoolExecutor(6) as ex:
        esiti = list(ex.map(lambda l: prova(l, story, pathlib.Path(d), traduci), logs))
    male = [(n, e) for n, e in esiti if e]
    for n, e in male:
        print(f'DIVERSA {n}: {e}')
    print(f'{len(esiti) - len(male)} partite uguali su {len(esiti)} ({len(SALTATE)} saltate)')
    sys.exit(bool(male))

if __name__ == "__main__":
    main()
