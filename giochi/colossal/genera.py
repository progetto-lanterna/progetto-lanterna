"""Genera cdati.zil (luoghi, oggetti, messaggi e regole di movimento) dal file
dei testi di Open Adventure, originale/adventure.yaml, e dalla traduzione, testi.yaml.

Uso (dalla radice del repo, serve PyYAML):

    py giochi/colossal/genera.py                    scrive giochi/colossal/cdati.zil
    py giochi/colossal/genera.py --inglese FILE     coi testi originali, per i confronti

I numeri di luoghi, oggetti, messaggi e movimenti sono gli stessi dell'originale in C
(l'ordine del file): così le due versioni si possono confrontare (test/colossal/).
"""
import re
import sys
from pathlib import Path

import yaml

QUI = Path(__file__).resolve().parent
db = yaml.safe_load((QUI / "originale/adventure.yaml").read_text(encoding="utf-8"))


def voci(chiave):
    return [v if isinstance(v, (list, tuple)) else next(iter(v.items())) for v in db[chiave]]


# L'originale guarda solo le prime 5 lettere: qui le parole intere.
INTERE = dict(p.split(":") for p in """
upstr:upstream downs:downstream fores:forest forwa:forward conti:continue onwar:onward retur:return
retre:retreat valle:valley stair:stairs outsi:outside build:building strea:stream cobbl:cobble inwar:inward
insid:inside surfa:surface nowhe:nowhere passa:passage tunne:tunnel canyo:canyon awkwa:awkward upwar:upward
ascen:ascend downw:downward desce:descend outdo:outdoors barre:barren acros:across debri:debris broke:broken
exami:examine descr:describe slabr:slabroom depre:depression entra:entrance secre:secret bedqu:bedquilt
plove:plover orien:oriental caver:cavern reser:reservoir offic:office
lante:lantern pillo:pillow velve:velvet fissu:fissure table:tablet oyste:oyster magaz:magazine spelu:spelunker
dwarv:dwarves knive:knives ratio:rations bottl:bottle mirro:mirror beans:beanstalk stala:stalactite
shado:shadow figur:figure windo:window drawi:drawings pirat:pirate drago:dragon messa:message volca:volcano
geyse:geyser machi:machine vendi:vending batte:batteries carpe:carpet cavit:cavity appen:appendage
lepor:leporine nugge:nugget diamo:diamonds silve:silver jewel:jewelry treas:treasure tride:trident
shard:shards potte:pottery emera:emerald plati:platinum pyram:pyramid persi:persian neckl:necklace
gemst:gemstone sapph:sapphire statu:statue""".split())

it = yaml.safe_load((QUI / "italiano.yaml").read_text(encoding="utf-8"))
LUOGHI, OGGETTI, MOTI = voci("locations"), voci("objects"), voci("motions")
MESSAGGI = voci("arbitrary_messages")


def traduci():
    """Mette i testi italiani al posto degli originali. Una chiave sbagliata è un errore."""
    tr = yaml.safe_load((QUI / "testi.yaml").read_text(encoding="utf-8"))
    luoghi = tr["luoghi"]
    usate = set()
    for k, v in LUOGHI:
        chiave = k if k in luoghi else re.sub(r"(FOREST|ALIKE|MAZEEND|DEADEND|PARALLEL|FOOF)\d+$", r"\1", k)
        if chiave in luoghi:
            usate.add(chiave)
            t = luoghi[chiave]
            d = v["description"]
            assert bool(d["short"]) == bool(t.get("breve")), f"{k}: descrizione breve in più o in meno"
            d.update(long=t["lungo"], short=t.get("breve"))
            v["nome"] = t["nome"]
    assert usate == set(luoghi), set(luoghi) - usate
    oggetti = dict(OGGETTI)
    fatti, azioni = set(tr["messaggi"]), set(tr["azioni"])
    campi = (("inventario", "inventory"), ("descrizioni", "descriptions"), ("cambi", "changes"),
             ("suoni", "sounds"), ("scritte", "texts"))
    for k, t in tr["oggetti"].items():
        for mio, campo in campi:
            if mio in t:
                prima = oggetti[k][campo]
                assert isinstance(prima, str) or [bool(x) for x in prima] == [bool(x) for x in t[mio]], (k, mio)
                oggetti[k][campo] = t[mio]
    for i, (k, v) in enumerate(MESSAGGI):
        if k in tr["messaggi"]:
            nuovo = tr["messaggi"].pop(k)
            assert re.findall("%[ds]", v) == re.findall("%[ds]", nuovo), k
            MESSAGGI[i] = (k, nuovo)
    for k, v in AZIONI:
        if str(k) in tr["azioni"]:
            v["message"] = tr["azioni"].pop(str(k))
    for h in db["hints"]:
        t = tr["suggerimenti"].pop(h["hint"]["name"], None)
        if t:
            h["hint"].update(question=t["domanda"], hint=t["aiuto"])
    for c in db["classes"]:
        c["message"] = tr["classi"].pop(c["threshold"], c["message"])
    for s in db["turn_thresholds"]:
        s["message"] = tr["soglie"].pop(s["threshold"])
    for m, (domanda, si) in zip(db["obituaries"], tr["morti"], strict=True):
        m.update(query=domanda, yes_response=si)
    resto = [k for s in ("messaggi", "azioni", "suggerimenti", "classi", "soglie") for k in tr[s]]
    assert not resto, f"chiavi che l'originale non ha: {resto}"
    zil = "".join((QUI / f"{f}.zil").read_text(encoding="utf-8") for f in "stato caverna azioni turno comandi".split())
    detti = {r["action"][1] for _, v in LUOGHI for r in v["travel"] or [] if r["action"][0] == "speak"}
    detti |= {v["sound"] for _, v in LUOGHI if v.get("sound")}
    manca = [k for k, _ in LUOGHI if k != "LOC_NOWHERE" and k not in luoghi and re.sub(r"\d+$", "", k) not in luoghi]
    for k, v in MESSAGGI:
        if v and k not in fatti and (k in detti or re.search(rf"M-{k.replace('_', '-')}\b", zil)):
            manca.append(k)
    for k, v in oggetti.items():
        for mio, campo in campi:
            testo = v.get(campo)
            if any(testo or []) and not str(testo).startswith("*") and mio not in tr["oggetti"].get(k, {}):
                manca.append(f"{k} {mio}")
    manca += [str(k) for k, v in AZIONI if v.get("message") not in (None, "NO_MESSAGE") and str(k) not in azioni]
    if manca:
        print("ANCORA IN INGLESE:", ", ".join(manca))


AZIONI = voci("actions")
INGLESE = "--inglese" in sys.argv
if not INGLESE:
    traduci()
nl = {k: i for i, (k, _) in enumerate(LUOGHI)}
no = {k: i for i, (k, _) in enumerate(OGGETTI)}
nm = {k: i for i, (k, _) in enumerate(MESSAGGI)}
moto = {p.upper(): i for i, (_, v) in enumerate(MOTI) for p in v["words"] or []}


def stringa(t):
    """Testo -> stringa ZIL: gli a capo semplici diventano spazi, le righe vuote restano."""
    if not t:
        return None
    t = t.replace("\\n", "\n").replace("\\t", " ").strip("\n")
    t = re.sub(r"\n\s*\n", "||", t)
    t = re.sub(r"[ \t]*\n[ \t]*", " ", t)
    t = re.sub(r"  +", " ", t)
    return '"' + t.replace("\\", "\\\\").replace('"', '\\"') + '"'


def l_atomo(i):
    return "L-" + LUOGHI[i][0][4:].replace("_", "-")


def o_atomo(i):
    return "O-" + OGGETTI[i][0].replace("_", "-")


def nome_luogo(k, v):
    """Nome per la riga di stato: l'originale non ne ha, si ricava dalla descrizione breve."""
    if "nome" in v:
        return v["nome"]
    d = v["description"]
    t = d["short"] or d["maptag"] or k[4:].replace("_", " ").capitalize()
    t = re.sub(r"^You(?:'re| are) (?:in|at|on|inside)? ?", "", t.strip(), flags=re.I).rstrip(".!")
    return t[:1].upper() + t[1:]


def condizione(c):
    """Tipo e argomenti come nell'originale: 0 sempre (o percentuale), 2 porta, 3 porta o c'è, 4 stato diverso."""
    if not c:
        return 0, 0, 0
    if c[0] == "nodwarves":
        return 0, 100, 0
    if c[0] == "pct":
        return 1, c[1], 0
    if c[0] in ("carry", "with"):
        return {"carry": 2, "with": 3}[c[0]], no[c[1]], 0
    stato = c[2]
    if not isinstance(stato, int):
        stato = OGGETTI[no[c[1]]][1]["states"].index(stato)
    return 4, no[c[1]], stato


def destinazione(a):
    tipo = {"goto": 0, "special": 1, "speak": 2}[a[0]]
    return tipo, {0: nl, 2: nm}[tipo][a[1]] if tipo != 1 else a[1]


r = ['"CDATI: generato da genera.py. Non modificare a mano.\n'
     ' Dai testi di Open Adventure, (c) 1977, 2005 Will Crowther e Don Woods, BSD a 2 clausole."', ""]

# --- Regole di movimento: 6 byte per regola, nell'ordine dell'originale -------------
condizionati = set()
regole = 0
for i, (k, v) in enumerate(LUOGHI):
    b = []
    for reg in v["travel"] or []:
        c = condizione(reg.get("cond"))
        if c[0] > 1:
            condizionati.add(c[1])
        for verbo in reg["verbs"] or ["*"]:      # senza verbi: mossa forzata (moto 1)
            b.append((moto[verbo] if verbo != "*" else 1, *c, *destinazione(reg["action"])))
    assert len(b) < 256 and all(0 <= x < 256 for e in b for x in e), k
    regole += len(b)
    if b:
        r.append(f"<CONSTANT V-{i} <TABLE (BYTE PURE) {len(b)} " + " ".join(str(x) for e in b for x in e) + ">>")
r.append("")

# --- Luoghi -----------------------------------------------------------------------------
# Come oggetti ZIL (servono al parser, alla riga di stato e alla mappa); testi e
# condizioni stanno in tabelle con il numero dell'originale.
BIT = {"LIT": 1, "OILY": 2, "FLUID": 4, "NOARRR": 8, "NOBACK": 16, "ABOVE": 32, "DEEP": 64, "FOREST": 128}
FORZATO = 256
r += [f"<CONSTANT B-{k} {v}>" for k, v in BIT.items()] + [f"<CONSTANT B-FORZATO {FORZATO}>"]


def tabella(nome, valori, tipo="PURE"):
    r.append(f"<GLOBAL {nome} <TABLE ({tipo}) " + " ".join(str(v) for v in valori) + ">>")


def lista(testi):
    """Testi di un oggetto, uno per stato; 0 se non ce ne sono."""
    if not any(testi or []):
        return "0"
    return "<LTABLE (PURE) " + " ".join(stringa(t) or "0" for t in testi) + ">"


N, M = len(LUOGHI), len(OGGETTI)
SUGGERIMENTI = [h["hint"] for h in db["hints"]]
cond, sugg = [], []
for i, (k, v) in enumerate(LUOGHI):
    c = sum(BIT.get(q, 0) for q, vero in (v["conditions"] or {}).items() if vero)
    if v["travel"] and not v["travel"][0]["verbs"]:
        c += FORZATO
    cond.append(c)
    sugg.append(sum(1 << SUGGERIMENTI.index(h) for h in v.get("hints") or []))
    if i:
        r.append(f"<OBJECT {l_atomo(i)} (IN ROOMS) (DESC {stringa(nome_luogo(k, v))}) (LNUM {i}) (FLAGS RLANDBIT ONBIT)>")
        r.append(f"<CONSTANT Q-{l_atomo(i)[2:]} {i}>")
tabella("LUOGHI", [0] + [l_atomo(i) for i in range(1, N)])
tabella("LUNGHE", [stringa(v["description"]["long"]) or 0 for _, v in LUOGHI])
tabella("BREVI", [stringa(v["description"]["short"]) or 0 for _, v in LUOGHI])
tabella("COND", cond)
tabella("COND-SUGG", sugg)
tabella("SUONI-L", [nm[v["sound"]] if v.get("sound") else 0 for _, v in LUOGHI], "BYTE PURE")
tabella("FORTE", [int(bool(v.get("loud"))) for _, v in LUOGHI], "BYTE PURE")
tabella("VIE", [f"V-{i}" if v["travel"] else 0 for i, (_, v) in enumerate(LUOGHI)])
r.append("")

# --- Oggetti ----------------------------------------------------------------------------
plac, fixd = [], []
for i, (k, v) in enumerate(OGGETTI):
    dove = v.get("locations", ["LOC_NOWHERE", "LOC_NOWHERE"])
    if isinstance(dove, str):
        plac.append(nl[dove])
        fixd.append(-1 if v.get("immovable") else 0)
    else:
        plac.append(nl[dove[0]])
        fixd.append(nl[dove[1]])
    if not i:
        continue
    nome, genere, parole_it, agg = it["oggetti"][k]
    parole = [INTERE.get(p, p).upper() for p in v.get("words") or [] if p.isalnum()] + parole_it.upper().split()
    r.append(f"<OBJECT {o_atomo(i)} (DESC {stringa(nome)}) (ONUM {i})")
    if parole:
        r.append(f"\t(SYNONYM {' '.join(dict.fromkeys(parole))})")
    if agg:
        r.append(f"\t(ADJECTIVE {agg.upper()})")
    r.append("\t(FLAGS TAKEBIT TRYTAKEBIT" + " FEMBIT" * ("f" in genere) + " PLURALBIT" * ("p" in genere) + ")>")
    r.append(f"<CONSTANT N-{o_atomo(i)[2:]} {i}>")
    for n, stato in enumerate(v.get("states") or []):
        r.append(f"<CONSTANT S-{stato.replace('_', '-')} {n}>")
tabella("OGGETTI", [0] + [o_atomo(i) for i in range(1, M)])
tabella("PLAC", plac)
tabella("FIXD", fixd)
tabella("TESORO", [int(bool(v.get("treasure"))) for _, v in OGGETTI], "BYTE PURE")
tabella("INVENTARI", [stringa(v["inventory"]) or 0 for _, v in OGGETTI])
for nome, campo in (("DESCRIZIONI", "descriptions"), ("SUONI", "sounds"), ("SCRITTE", "texts"), ("CAMBI", "changes")):
    tabella(nome, [lista(v.get(campo)) for _, v in OGGETTI])
r.append("")

# --- Azioni, messaggi, suggerimenti, classi, morti ----------------------------------------
for i, (k, v) in enumerate(AZIONI):
    r.append(f"<CONSTANT A-{str(k).upper().replace('_', '-')} {i}>")
tabella("MSG-AZIONI", [0 if v.get("message") in (None, "NO_MESSAGE") else stringa(v["message"]) for _, v in AZIONI])
r.append(f"<GLOBAL SEME-TXT {stringa(dict(AZIONI)['SEED']['message'].removesuffix('%d'))}>")
tabella("SOLO-MSG", [int(bool(v.get("noaction"))) for _, v in AZIONI], "BYTE PURE")
tabella("MESSAGGI", [stringa(v) or 0 for _, v in MESSAGGI])
r += [f"<CONSTANT M-{k.replace('_', '-')} {i}>" for k, i in nm.items()]
r += [f"<CONSTANT MOTO-{k} {i}>" for i, (k, _) in enumerate(MOTI) if not k.startswith("MOT_")]
tabella("SUGGERIMENTI", [x for h in SUGGERIMENTI for x in
                         (h["turns"], h["penalty"], stringa(h["question"]), stringa(h["hint"]))])
tabella("CLASSI", [x for c in db["classes"] for x in (c["threshold"], stringa(c["message"]) or 0)])
tabella("SOGLIE", [x for t in db["turn_thresholds"] for x in (t["threshold"], t["point_loss"], stringa(t["message"]))])
tabella("MORTI", [x for m in db["obituaries"] for x in (stringa(m["query"]), stringa(m["yes_response"]))])
tabella("NANI", [0] + [nl[x] for x in db["dwarflocs"]])
r += [f"<CONSTANT N-LUOGHI {N - 1}>", f"<CONSTANT N-OGGETTI {M - 1}>", f"<CONSTANT N-MOTI {len(MOTI) - 1}>",
      f"<CONSTANT N-SUGG {len(SUGGERIMENTI)}>", f"<CONSTANT N-CLASSI {len(db['classes'])}>",
      f"<CONSTANT N-SOGLIE {len(db['turn_thresholds'])}>", f"<CONSTANT N-MORTI {len(db['obituaries'])}>",
      f"<CONSTANT N-NANI {len(db['dwarflocs'])}>",
      ";\"Oggetti da cui dipende qualche regola di movimento (per il confronto con l'originale).\"",
      f"<GLOBAL CONDIZIONATI <LTABLE (PURE) {' '.join(map(str, sorted(condizionati)))}>>", ""]


# --- Vocabolario a cinque lettere --------------------------------------------------------
# Tipo (1 moto, 2 oggetto, 3 azione), numero e le 5 lettere in tre parole da 16 bit, sei
# bit per lettera. L'ordine conta: vince la prima parola trovata.
def chiave(p):
    c = [ord(x) - 32 for x in p.upper()[:5]] + [0] * 5
    assert all(0 <= x < 64 for x in c), p
    return c[0] * 64 + c[1], c[2] * 64 + c[3], c[4]


voc = [(t, i, *chiave(p)) for t, gruppo in ((1, MOTI), (2, OGGETTI), (3, AZIONI))
       for i, (k, v) in enumerate(gruppo) if k != "PART" for p in v.get("words") or []]
r.append(f"<CONSTANT N-PAROLE {len(voc)}>")
tabella("PAROLE", [x for v in voc for x in v])

# --- Parole italiane ------------------------------------------------------------------------
# Coppie parola del dizionario, tipo * 256 + numero. Nel dizionario contano 9 lettere. Le
# parole che la libreria e gli oggetti non hanno già si dichiarano con BUZZ.
gruppi = ((1, MOTI, it["moti"]), (2, OGGETTI, {k: v[2] for k, v in it["oggetti"].items()}),
          (3, AZIONI, it["azioni"]))
coppie = []
for t, gruppo, dati in gruppi:
    chiavi = {str(k): i for i, (k, v) in enumerate(gruppo)}
    for k, parole in dati.items():
        coppie += [(p.upper().replace("'", "\\'"), t * 256 + chiavi[k]) for p in parole.split()]
gia = set()
for f in ("../comune/gsyntax", "../comune/vocabolario", "../comune/gglobals", "comandi"):
    testo = (QUI / (f + ".zil")).read_text(encoding="utf-8")
    for d in re.findall(r"<(?:SYNONYM|BUZZ|SYNTAX)([^>]*)>|\(SYNONYM([^)]*)\)", testo):
        gia |= set(re.sub(r"%<\w+|=.*", " ", " ".join(d)).replace(">", " ").split())
for v in it["oggetti"].values():
    gia |= set(f"{v[2]} {v[3]}".upper().split())
nuove = sorted({p for p, _ in coppie} - gia)
r.append(f"<BUZZ {' '.join(nuove)}>")
r.append(f"<CONSTANT N-ITALIANE {len(coppie)}>")
tabella("ITALIANE", [x for p, n in coppie for x in (f"W?{p}", n)])

uscita = Path(sys.argv[sys.argv.index("--inglese") + 1]) if INGLESE else QUI / "cdati.zil"
uscita.write_text("\n".join(r) + "\n", encoding="utf-8", newline="\n")
print(f"{N - 1} luoghi, {M - 1} oggetti, {len(MESSAGGI)} messaggi, {regole} regole, {len(AZIONI)} azioni, {len(voc)} parole")
