"""Frasi italiane a caso: nessuna deve bloccare il gioco, mandarlo in errore o restare senza risposta.

  py test/colossal/frasi.py [PARTITE]      (dalla radice; story in build/colossal-v5/colossal.z5)

Le partite che falliscono restano in build/colossal-frasi/, pronte per --script.
"""
import random,re,subprocess,sys,yaml,pathlib,os,concurrent.futures as cf
from collections import Counter
S=pathlib.Path('build/colossal-frasi').resolve(); S.mkdir(parents=True,exist_ok=True); it=yaml.safe_load(open('giochi/colossal/italiano.yaml',encoding='utf-8'))
EXE=os.path.abspath('motore/target/release/lanterna.exe'); ST=os.path.abspath('build/colossal-v5/colossal.z5')
no='fine basta abbandona salva salvare salvo carica caricare carico ripristina ripristinare ripristino'.split()
V=[w for v in it['azioni'].values() for w in str(v).split() if w not in no]
M=[w for v in it['moti'].values() for w in str(v).split()]
O=[w for v in it['oggetti'].values() for w in str(v[2]).split()]; A=[w for v in it['oggetti'].values() if len(v)>3 for w in str(v[3]).split()]
P='con la|al|nel|sulla|di|e|,|poi|tranne|.|per|tutto|dalla|lo|la|il|ancora|ops|xyz'.split('|')
extra='metti dai togli spingi esamina guarda parla rispondi bacia sali scendi troll accendila prendilo lasciali dammi'.split()
def una(i):
    R=random.Random(i); c=['no','seed %d'%i,'entra','prendi tutto','accendi la lanterna']+(['xyzzy'] if i%2 else [])
    for _ in range(300):
        r=R.random()
        if r<.35: c.append(R.choice(M))
        elif r<.7: c.append(f"{R.choice(V+extra)} {R.choice(['la ','il ','',''])}{R.choice(O)}")
        else: c.append(' '.join(R.choice(R.choice([V+extra,M,O,A,P,P])) for _ in range(R.randint(1,7))))
    f=S/f'itf_{i}.txt'; f.write_text('\n'.join(c)+'\n',encoding='utf-8')
    try:
        r=subprocess.run([EXE,ST,'--script',str(f),'--save-dir',str(S)],capture_output=True,timeout=40)
        t=(r.stdout+r.stderr).decode('utf-8','replace').replace('\r',''); rc=r.returncode
    except subprocess.TimeoutExpired: return i,['BLOCCO'],[],0,-1
    if rc==0: f.unlink()
    male=[l for l in t.split('\n') if re.search(r'panick|\berrore:|ciclo infinito|troppe istr|illegal|%[sdS]',l,re.I)]
    return i,male[:2],re.findall(r'\n>([^\n]+)\n(?:\[ [^\n]*\n)?\s*(?=\n>(?!>))',t),len(re.findall('\n>',t)),rc
with cf.ThreadPoolExecutor(6) as ex: L=list(ex.map(una,range(int(sys.argv[1]) if len(sys.argv)>1 else 200)))
print('comandi',sum(l[3] for l in L),'uscite',Counter(l[4] for l in L))
for l in [l for l in L if l[1]][:8]: print(l[0],l[1])
print(Counter(v for l in L for v in l[2]).most_common(25))
sys.exit(any(l[1] or l[2] or l[4] for l in L))
