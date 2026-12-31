"""Progetto Lanterna: l'Enciclopedia del sito.

    python web/enciclopedia/genera.py dist

Lo lancia costruisci.sh. I testi sono in voci1-4.py, una voce per volta:
VOCI['indirizzo']=(titolo, sommario, descrizione per i motori di ricerca, corpo).
Da qui escono le pagine, l'indice, la bibliografia (raccolta dalle fonti delle voci)
e le righe della sitemap. Una voce nuova va aggiunta anche a CAT e a TITOLI, e vuole
la sua anteprima social: py grafica/social/enciclopedia.py. Se manca qualcosa la
costruzione si ferma. Le foto sono già ridotte in foto/, con autore e licenza nella
didascalia e in NOTICE.md.
"""
import json
import re
import shutil
import sys
from html import escape
from pathlib import Path

QUI = Path(__file__).resolve().parent
SITO = 'https://progettolanterna.com/'
PUBBLICATA = '2026-12-29'
# Le voci corrette dopo la pubblicazione, con la data: 'zork': '2027-01-15'
AGGIORNATE = dict.fromkeys(('apogee', 'scott-miller', 'supernova'), '2026-12-31')
# Le voci arrivate dopo le prime, con la data di uscita
NUOVE = dict.fromkeys(('apogee', 'scott-miller', 'supernova'), '2026-12-30') | dict.fromkeys(('grafica-pc', 'pc', 'terry-nagy'), '2026-12-31')
uscita = lambda f: NUOVE.get(f, PUBBLICATA)


def misure(nome):
    """Larghezza e altezza di una foto WebP, per l'attributo dell'immagine."""
    b = (QUI / 'foto' / nome).read_bytes()
    assert b[8:16] == b'WEBPVP8 ', f'{nome}: atteso un WebP semplice con perdita'
    l, h = (int.from_bytes(b[i:i + 2], 'little') & 0x3FFF for i in (26, 28))
    return f'width="{l}" height="{h}"'


def foto(nome, alt, dida):
    return f'  <figure>\n    <img src="enciclopedia/foto/{nome}" {misure(nome)} alt="{alt}">\n    <figcaption>{dida}</figcaption>\n  </figure>\n'


C='enciclopedia/will-crowther.html'; W='enciclopedia/don-woods.html'; G='enciclopedia/colossal-cave-adventure.html'; I='enciclopedia/infocom.html'
def sez(t,c,cl=''): return f'<section{cl}>\n  <h2>{t}</h2>\n{c.strip(chr(10))}\n</section>\n'
def scheda(righe,foto=''): return '<aside class="scheda" aria-label="In breve">\n'+foto+'  <dl>\n'+''.join(f'    <dt>{a}</dt><dd>{b}</dd>\n' for a,b in righe)+'  </dl>\n</aside>\n\n'
def fonti(l,nota='Le citazioni sono tradotte da noi.'): return sez('Fonti','  <ul class="extra">\n'+''.join(f'    <li>{x}</li>\n' for x in l)+f'  </ul>\n  <p>{nota}</p>',' class="fonti" id="fonti"')
JERZ='Dennis G. Jerz, <a href="https://www.digitalhumanities.org/dhq/vol/1/2/000009/000009.html"><i>Somewhere Nearby is Colossal Cave</i></a>, Digital Humanities Quarterly, 2007.'
ESR='Eric S. Raymond, <a href="http://www.catb.org/~esr/open-adventure/history.html"><i>A brief history of Colossal Cave Adventure</i></a>.'
def maher(t,u,a): return f'Jimmy Maher, <a href="https://www.filfre.net/{u}"><i>{t}</i></a>, The Digital Antiquarian, {a}.'
def wiki(t,u): return f'<a href="https://en.wikipedia.org/wiki/{u}"><i>{t}</i></a>, Wikipedia in inglese.'

VOCI={}
for n in '1234': exec((QUI / f'voci{n}.py').read_text(encoding='utf-8'))

# Collegamenti fra le voci (solo la prima volta che il nome compare nel testo)
def lega(f,coppie):
    ti,so,de,co=VOCI[f]
    for x,y in coppie:
        assert x in co,(f,x); co=co.replace(x,y,1)
    VOCI[f]=(ti,so,de,co)
lega('colossal-cave-adventure',[('<dd>PDP-10</dd>','<dd>'+a('pdp-10','PDP-10')+'</dd>'),('<dd>FORTRAN</dd>','<dd>'+a('fortran','FORTRAN')+'</dd>'),('<b>Zork</b>','<b>'+a('zork','Zork')+'</b>'),('di Scott Adams','di '+a('scott-adams','Scott Adams')),('di Roberta Williams','di '+a('roberta-williams','Roberta Williams'))])
lega('infocom',[('Tim\n  Anderson, Marc Blank, Bruce Daniels e Dave Lebling',', '.join((a('tim-anderson','Tim Anderson'),a('marc-blank','Marc Blank'),a('bruce-daniels','Bruce Daniels')))+' e '+a('dave-lebling','Dave Lebling')),('Lo chiamano Zork','Lo chiamano '+a('zork','Zork')),('la <b>Z-machine</b>','la <b>'+a('z-machine','Z-machine')+'</b>'),('Steve Meretzky scrive',a('steve-meretzky','Steve Meretzky')+' scrive')])

lega('steve-meretzky',[('Mike Dornbrook',a('mike-dornbrook','Mike Dornbrook')),('insieme a Douglas Adams','insieme a '+a('douglas-adams','Douglas Adams'))])
lega('roberta-williams',[('<dd>Sierra On-Line, con','<dd>'+a('sierra','Sierra On-Line')+', con')])
lega('infocom',[('con Douglas\n  Adams','con '+a('douglas-adams','Douglas Adams'))])
lega('inform',[('italiano compreso',a('avventure-in-italia','italiano compreso'))])
lega('colossal-cave-adventure',[('  </ul>\n  <p>Non fu','    <li><b>'+a('avventura-nel-castello','Avventura nel castello')+'</b> (1982) di Enrico Colombini e Chiara Tovena, la prima avventura italiana in commercio.</li>\n    <li><b>Colossal Adventure</b> (1982) degli inglesi '+a('level-9','Level 9')+', la stessa grotta con settanta stanze in più.</li>\n  </ul>\n  <p>Non fu')])
lega('avventure-in-italia',[('Fu una stagione breve e affollatissima. Poi vinsero i giochi con la grafica, come dappertutto.','Fu una stagione breve e affollatissima. Poi vinsero i giochi con la grafica, come dappertutto. In edicola le avventure tornarono negli anni \'90, su dischetto e con i disegni: Dylan Dog, Tex e Diabolik, a puntate, di '+a('simulmondo','Simulmondo')+'.')])
# Parole: la prima volta che compaiono nel testo di una pagina diventano un collegamento alla loro voce
PAROLE=(('grue',r'\bgrue\b'),('parser',r'\bparser\b'),('feelies',r'\b[Ff]eelies\b'),('invisiclues',r'\bInvisiClues\b'),('xyzzy',r'\bXYZZY\b'))
def parole(html,salta=''):
    fine=html.find('class="fonti"'); fine=len(html) if fine<0 else fine
    testa,coda=html[:fine],html[fine:]
    for f,rx in PAROLE:
        if f==salta or f'enciclopedia/{f}.html' in testa: continue
        pezzi=re.split(r'(<[^>]+>)',testa); dentro=0; vieta=('a','h1','h2','h3','pre','code','summary','figcaption','title','dt','script','style')
        for i,x in enumerate(pezzi):
            m=re.match(r'<(/?)(\w+)',x)
            if i%2 and m and m.group(2) in vieta: dentro+=-1 if m.group(1) else 1
            elif i%2==0 and not dentro and re.search(rx,x):
                pezzi[i]=re.sub(rx,lambda k:a(f,k.group(0)),x,count=1); break
        testa=''.join(pezzi)
    return testa+coda
# Un'immagine nella prima sezione resterebbe sotto la scheda con un buco sopra: va in fondo alla seconda
def sposta(h):
    i=h.find('</aside>'); s=h.find('</section>',i); k=h.find('  <figure>',i)
    if i<0 or k<0 or k>s: return h
    e=h.index('</figure>',k)+len('</figure>\n'); fig=h[k:e]; h=h[:k]+h[e:]
    s2=h.index('</section>',h.index('</section>',i)+1)
    return h[:s2]+fig+h[s2:]
for f in VOCI: VOCI[f]=VOCI[f][:3]+(sposta(VOCI[f][3]),)
for f in VOCI: VOCI[f]=VOCI[f][:3]+(parole(VOCI[f][3],f),)

CAT=[('Giochi',['avventura-nel-castello','colossal-cave-adventure','supernova','zork']),
     ('Persone',['douglas-adams','scott-adams','tim-anderson','marc-blank','francesco-carla','enrico-colombini','will-crowther','bruce-daniels','bonaventura-di-bello','mike-dornbrook','dave-lebling','steve-meretzky','scott-miller','brian-moriarty','terry-nagy','graham-nelson','ivan-venturi','roberta-williams','don-woods']),
     ('Aziende',['apogee','infocom','level-9','magnetic-scrolls','sierra','simulmondo']),
     ('Macchine',['grafica-pc','pc','pdp-10','z-machine']),
     ('Linguaggi e strumenti',['fortran','inform','mdl','modulo-base','zil']),
     ('Parole',['feelies','grue','invisiclues','parser','xyzzy']),
     ('Storia',['avventure-in-italia'])]
nome=lambda f:VOCI[f][0]
somm=lambda f:VOCI[f][1]
assert sorted(x for _,l in CAT for x in l)==sorted(VOCI), 'CAT e VOCI non hanno le stesse voci'
PERS=dict(CAT)['Persone']
def cogn(f):
    n=nome(f)
    if f not in PERS: return n
    k=n.index('Di Bello') if 'Di Bello' in n else n.rindex(' ')+1
    return n[k:]+', '+n[:k].strip()
assert [cogn(x) for x in PERS]==sorted(cogn(x) for x in PERS)

# Titolo nei risultati di ricerca e nelle anteprime social. Con « · Progetto Lanterna» resta sotto i 62 caratteri.
TITOLI={
 'apogee':'Apogee, la storia: da Kroz a Duke Nukem',
 'avventura-nel-castello':'Avventura nel castello, storia del gioco',
 'avventure-in-italia':'Storia delle avventure testuali in Italia',
 'bonaventura-di-bello':'Bonaventura Di Bello e le sue avventure',
 'brian-moriarty':'Brian Moriarty, autore di Trinity e Loom',
 'bruce-daniels':'Bruce Daniels, uno dei quattro di Zork',
 'colossal-cave-adventure':'Colossal Cave Adventure, la storia',
 'dave-lebling':'Dave Lebling, coautore di Zork',
 'don-woods':'Don Woods e Colossal Cave Adventure',
 'douglas-adams':'Douglas Adams e i videogiochi',
 'enrico-colombini':'Enrico Colombini, Avventura nel castello',
 'feelies':'Feelies, gli oggetti nei giochi Infocom',
 'fortran':'FORTRAN e la prima avventura testuale',
 'francesco-carla':'Francesco Carlà, fondatore di Simulmondo',
 'graham-nelson':'Graham Nelson, il creatore di Inform',
 'grue':"Che cos'è un grue, il mostro di Zork",
 'infocom':'Infocom, la storia della casa di Zork',
 'grafica-pc':'CGA, EGA, VGA, SVGA: i colori dei PC',
 'inform':'Inform, il linguaggio delle avventure',
 'invisiclues':'InvisiClues, gli aiuti invisibili Infocom',
 'ivan-venturi':'Ivan Venturi, da Simulmondo a Eymerich',
 'level-9':'Level 9, le avventure su cassetta',
 'magnetic-scrolls':'Magnetic Scrolls, la casa di The Pawn',
 'marc-blank':'Marc Blank, coautore di Zork',
 'mdl':'MDL, il linguaggio del primo Zork',
 'mike-dornbrook':'Mike Dornbrook e gli InvisiClues',
 'modulo-base':'Modulo Base, le avventure in BASIC',
 'parser':"Che cos'è il parser di un'avventura",
 'pc':'PC IBM e MS-DOS, la storia',
 'pdp-10':'PDP-10, il computer dove nacque Zork',
 'roberta-williams':"Roberta Williams e King's Quest",
 'scott-adams':'Scott Adams, autore di Adventureland',
 'scott-miller':'Scott Miller, il fondatore di Apogee',
 'sierra':'Sierra On-Line, la storia',
 'simulmondo':'Simulmondo, la storia: Dylan Dog e Tex',
 'steve-meretzky':'Steve Meretzky, autore di Planetfall',
 'supernova':'Supernova, l\'avventura del 1987',
 'terry-nagy':'Terry Nagy, da Supernova ad Apogee',
 'tim-anderson':'Tim Anderson, uno degli autori di Zork',
 'will-crowther':'Will Crowther, il papà di Colossal Cave',
 'xyzzy':'XYZZY, che cosa significa',
 'z-machine':"Z-machine, che cos'è e come funziona",
 'zil':'ZIL, il linguaggio di Infocom',
 'zork':'La storia di Zork, dal MIT a oggi',
}
assert sorted(TITOLI)==sorted(VOCI), 'TITOLI e VOCI non hanno le stesse voci'

SCRIPT="<script>(function(){var d=document.querySelector('.indice details'),m=matchMedia('(min-width: 1100px)');function f(){d.open=m.matches}f();m.addEventListener('change',f);var c=document.querySelector('.indice [aria-current]'),i=document.querySelector('.indice');if(c&&m.matches&&c.offsetTop>i.clientHeight-60)i.scrollTop=c.offsetTop-i.clientHeight/2})()</script>"
def indice(f):
    r=lambda x,t:'<li><a href="enciclopedia/'+('' if x=='index' else x+'.html')+'"'+(' aria-current="page"' if x==f else '')+f'>{t}</a></li>'
    return '<nav class="indice" aria-label="Indice dell\'Enciclopedia"><details open><summary>Indice dell\'Enciclopedia</summary>\n<ul>'+r('index','Tutte le voci')+'</ul>\n'+''.join(f'<b>{c}</b>\n'+'<ul>'+''.join(r(x,cogn(x)) for x in l)+'</ul>\n' for c,l in CAT)+'<b>Fonti</b>\n<ul>'+r('bibliografia','Bibliografia')+'</ul>\n</details></nav>'

modello=(QUI/'modello.html').read_text(encoding='utf-8')
AUTORE={'@type':'Person','name':'Cristian Castellari','url':'https://cristiancastellari.it'}
TIPI={'Persone':'Person','Aziende':'Organization','Giochi':'VideoGame','Linguaggi e strumenti':'ComputerLanguage'}
PAGINE={}   # slug -> html
def pagina(f,h1,titolo,s,desc,corpo):
    indirizzo=SITO+'enciclopedia/'+('' if f=='index' else f+'.html')
    assert len(titolo)<=42, f'{f}: titolo troppo lungo ({len(titolo)})'
    assert 90<=len(desc)<=160, f'{f}: descrizione di {len(desc)} caratteri'
    assert (QUI/'anteprime'/f'{f}.png').exists() or not USCITA, f"{f}: manca l'anteprima social (py grafica/social/enciclopedia.py)"
    immagine=f'{SITO}enciclopedia/anteprime/{f}.png'
    briciole=[('Progetto Lanterna',SITO),('Enciclopedia',SITO+'enciclopedia/')]+([] if f=='index' else [(h1,indirizzo)])
    scheda={'@type':'Article' if f in VOCI else 'CollectionPage','headline' if f in VOCI else 'name':titolo,'description':desc,'url':indirizzo,'image':immagine,'inLanguage':'it'}
    if f in VOCI:
        scheda|={'datePublished':uscita(f),'dateModified':AGGIORNATE.get(f,uscita(f)),'mainEntityOfPage':indirizzo,'author':AUTORE,'publisher':{'@type':'Organization','name':'Progetto Lanterna','url':SITO},
                 'about':{'@type':next((TIPI[c] for c,l in CAT if f in l and c in TIPI),'Thing'),'name':h1}}
    dati={'@context':'https://schema.org','@graph':[scheda,{'@type':'BreadcrumbList','itemListElement':[{'@type':'ListItem','position':i,'name':n,'item':u} for i,(n,u) in enumerate(briciole,1)]}]}
    corpo=f'<div class="enc">\n{indice(f)}\n<main class="pagina-testo voce">\n<h1>{h1}</h1>\n<p class="sommario">{s}</p>\n\n{corpo}</main>\n</div>\n{SCRIPT}'
    # Le immagini nel testo si caricano quando servono; quella della scheda subito.
    i=corpo.find('</aside>'); corpo=corpo[:i]+corpo[i:].replace('<img ','<img loading="lazy" ') if i>0 else corpo
    t=modello
    for k,v in (('TITOLO',escape(titolo,quote=True)),('DESCRIZIONE',escape(desc,quote=True)),('INDIRIZZO',indirizzo),('PAGINA','enciclopedia/'+('' if f=='index' else f+'.html')),('TIPO','article' if f in VOCI else 'website'),
                ('IMMAGINE',immagine),('ALT',escape(titolo+': Enciclopedia del Progetto Lanterna',quote=True)),('DATI',json.dumps(dati,ensure_ascii=False,indent=1)),('CORPO',corpo)):
        assert f'@{k}@' in t; t=t.replace(f'@{k}@',v)
    PAGINE[f]=t
USCITA=Path(sys.argv[1]) if __name__=='__main__' else None
for f,(ti,so,de,co) in VOCI.items(): pagina(f,ti,TITOLI[f],so,de,co)
el=lambda l:'  <ul class="elenco">\n'+''.join(f'    <li>{a(x,cogn(x))}<span>{somm(x)}</span></li>\n' for x in l)+'  </ul>'
pagina('index','Enciclopedia','Enciclopedia delle avventure testuali','Le persone, i giochi e le macchine che hanno inventato le avventure testuali.','Le persone, i giochi, le aziende, le macchine e i linguaggi che hanno inventato le avventure testuali: storie brevi, con le fonti.',''.join(sez(c,el(l)) for c,l in CAT))

# Bibliografia: raccolta da sola dalle fonti di tutte le voci
bib={}
for f in VOCI:
    co=VOCI[f][3]
    for li in re.findall(r'<li>(.*?)</li>',co[co.index('class="fonti"'):],re.S):
        li=' '.join(li.split()); k=re.search(r'href="([^"]+)"',li).group(1).split('://')[1].replace('www.','').rstrip('/')
        testo,_=bib.get(k,(li,[])); bib.setdefault(k,(testo,[]))[1].append(f)
def voce(k): t,l=bib[k]; return f'    <li>{t}<span>Per: '+', '.join(a(x,nome(x)) for x in sorted(l,key=lambda x:nome(x).split()[-1]))+'</span></li>\n'
puro=lambda k:re.sub('<[^>]+>','',bib[k][0]).lower().split(',')[0]
def autore(k):
    n=re.sub('<[^>]+>','',bib[k][0]).split(',')[0].split(); return (n[-1].lower(),bib[k][0])
w=sorted((k for k in bib if 'wikipedia.org' in k),key=puro); o=sorted((k for k in bib if 'wikipedia.org' not in k),key=autore)
pagina('bibliografia','Bibliografia',"Bibliografia dell'Enciclopedia",'Da dove viene quello che scriviamo. Quasi tutto è in inglese, e si legge gratis.','Le fonti usate per l\'Enciclopedia del Progetto Lanterna: saggi, interviste e siti sulla storia delle avventure testuali.',
 sez('Saggi, articoli e interviste','  <ul class="elenco fonti-elenco">\n'+''.join(map(voce,o))+'  </ul>')+sez('Voci di Wikipedia','  <p>Le usiamo soprattutto per date e fatti, confrontandole dove possibile con le altre fonti.</p>\n  <ul class="elenco fonti-elenco">\n'+''.join(map(voce,w))+'  </ul>'))
if USCITA:
    dove=USCITA/'enciclopedia'; dove.mkdir(parents=True,exist_ok=True)
    for f,h in PAGINE.items(): (dove/f'{f}.html').write_text(h,encoding='utf-8',newline='\n')
    shutil.copy(QUI/'enciclopedia.css',dove)
    for d in ('foto','anteprime'):
        (dove/d).mkdir(exist_ok=True)
        for x in (QUI/d).iterdir(): shutil.copy(x,dove/d)
    # Le pagine nella sitemap, prima della chiusura
    mappa=USCITA/'sitemap.xml'; x=mappa.read_text(encoding='utf-8'); assert '/enciclopedia/' not in x and x.count('</urlset>')==1
    ultima=max([PUBBLICATA,*NUOVE.values(),*AGGIORNATE.values()])
    righe=''.join(f"  <url><loc>{SITO}enciclopedia/{'' if f=='index' else f+'.html'}</loc><lastmod>{AGGIORNATE.get(f,uscita(f)) if f in VOCI else ultima}</lastmod></url>\n" for f in ['index',*sorted(VOCI),'bibliografia'])
    mappa.write_text(x.replace('</urlset>',righe+'</urlset>'),encoding='utf-8',newline='\n')
    print(f'enciclopedia: {len(VOCI)} voci, {len(bib)} fonti')
