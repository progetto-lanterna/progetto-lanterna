"""Gioca le stesse partite sulla versione italiana e su quella coi testi originali: a ogni comando
punti e mosse devono coincidere, e nei testi italiani non deve restare inglese.

    python test/colossal/lingue.py CARTELLA-OPEN-ADVENTURE

Le story sono quelle di compila.sh. Alla fine dice quali testi di testi.yaml nessuna partita ha mostrato
(con --mancanti li elenca).
"""
import concurrent.futures as cf, pathlib, re, subprocess, sys, tempfile
import yaml

RADICE = pathlib.Path(__file__).resolve().parents[2]
INGLESE = re.compile(r"\b(the|you|you're|your|is|are|with|here|there|this|that|it|of|and|what|have|don't|can't|I'm)\b", re.I)


def gioca(lingua, copione):
    salvati = copione.parent / f'{copione.stem}-{lingua}'     # uno per partita: girano insieme
    salvati.mkdir()
    r = subprocess.run([str(RADICE / 'motore/target/release/lanterna.exe'),
                        str(RADICE / f'build/colossal-{lingua}/colossal.z5'), '--script', str(copione),
                        '--save-dir', str(salvati)],
                       capture_output=True, timeout=50)
    testo = (r.stdout + r.stderr).decode('utf-8', 'replace').replace('\r', '')
    return re.split(r'\n>(?!>)', testo), r.returncode


def stato(pezzo):
    return re.findall(r'^\[ .*(Punti: .*)\]$', pezzo, re.M)


def prova(log, dove):
    comandi = [r for r in log.read_text(encoding='utf-8').rstrip('\n').split('\n') if not r.startswith('#')]
    copione = dove / (log.stem + '.txt')
    copione.write_text('\n'.join(['$originale'] + comandi + ['quit', 'y', 'quit', 'y']) + '\n', encoding='utf-8')
    (a, ra), (b, rb) = gioca('en', copione), gioca('v5', copione)
    male = []
    if ra or rb or len(a) != len(b):
        male.append(f'uscita {ra} e {rb}, comandi {len(a)} e {len(b)}')
    for x, y in zip(a, b):
        if stato(x) != stato(y):
            male.append(f'stato diverso: {x[:200]!r}\n   {y[:200]!r}')
            break
    for y in b:
        righe = [r for r in y.split('\n')[1:] if INGLESE.search(re.sub('«.*?»', '', r))]
        male += [f'inglese: {r[:160]}' for r in righe]
    return log.stem, male, '\n'.join(b)



def main():
    logs = sorted((pathlib.Path(sys.argv[1]) / 'tests').glob('*.log'))
    with tempfile.TemporaryDirectory() as d, cf.ThreadPoolExecutor(6) as ex:
        esiti = list(ex.map(lambda l: prova(l, pathlib.Path(d)), logs))
    visti = set()
    for n, male, _ in esiti:
        for m in male:
            if m not in visti:
                visti.add(m)
                print(f'{n}: {m}')
    tutto = ' '.join(' '.join(t.split()) for _, _, t in esiti)
    testi, mai = [], []

    def scorri(v, nome):
        if isinstance(v, dict):
            for k, x in v.items():
                if k != 'nome':
                    scorri(x, f'{nome} {k}')
        elif isinstance(v, list):
            for i, x in enumerate(v):
                scorri(x, f'{nome} {i}')
        elif v:
            testi.append(nome)
            pezzi = [' '.join(p.split()) for p in re.split(r'%\{.*?\}|%[a-zA-Z]', v)]
            if not all(p in tutto for p in pezzi):
                mai.append(nome.strip())

    scorri(yaml.safe_load((RADICE / 'giochi/colossal/testi.yaml').read_text(encoding='utf-8')), '')
    print(f'{sum(not m for _, m, _ in esiti)} partite a posto su {len(esiti)}; testi visti {len(testi) - len(mai)} su {len(testi)}')
    if '--mancanti' in sys.argv:
        print('\n'.join(mai))
    sys.exit(any(m for _, m, _ in esiti))


main()
