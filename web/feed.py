"""Progetto Lanterna: il feed del diario (Atom).

    python web/feed.py web/diario.html dist/feed.xml dist/sitemap.xml

Lo lancia costruisci.sh: ogni voce del diario (<article id="aaaa-mm-gg-titolo">)
diventa una voce del feed, con il testo completo. Non c'è niente da aggiornare a
mano. Porta anche la data della pagina del diario nella sitemap all'ultima voce.
Una voce scritta male ferma la costruzione, invece di sparire dal feed.
"""
import re
import sys
import xml.etree.ElementTree as ET
from datetime import date
from html import escape, unescape
from pathlib import Path
from urllib.parse import urljoin

SITO = "https://progettolanterna.com/"
PAGINA = SITO + "diario.html"
MASSIMO = 30   # voci nel feed

diario, uscita, sitemap = map(Path, sys.argv[1:4])
html = re.sub(r"<!--.*?-->", "", diario.read_text(encoding="utf-8"), flags=re.S)

voci = []
for ident, corpo in re.findall(r'<article id="([^"]+)">(.*?)</article>', html, flags=re.S):
    titolo = re.search(r"<h2>(.*?)</h2>", corpo, flags=re.S)
    giorno = re.search(r'<time datetime="(\d{4}-\d\d-\d\d)">', corpo)
    if not titolo or not giorno or not ident.startswith(giorno[1]):
        sys.exit(f"{diario}: voce «{ident}» senza titolo o data, o con una data diversa dall'id")
    testo = re.sub(r"<h2>.*?</h2>|<p class=\"data\">.*?</p>", "", corpo, flags=re.S)
    # Fuori dal sito i collegamenti relativi non funzionano.
    testo = re.sub(r'(href|src)="([^"]*)"', lambda m: f'{m[1]}="{escape(urljoin(PAGINA, unescape(m[2])))}"', testo)
    semplice = " ".join(unescape(re.sub(r"<[^>]+>", "", testo)).split())
    voci.append({"id": ident, "giorno": date.fromisoformat(giorno[1]), "html": testo.strip(),
                 "titolo": " ".join(unescape(re.sub(r"<[^>]+>", "", titolo[1])).split()),
                 "sommario": semplice if len(semplice) <= 200 else semplice[:200].rsplit(" ", 1)[0] + "…"})
if not voci or len({v["id"] for v in voci}) != len(voci):
    sys.exit(f"{diario}: nessuna voce, o due voci con lo stesso id")
if voci != sorted(voci, key=lambda v: v["giorno"], reverse=True):
    sys.exit(f"{diario}: le voci non sono dalla più recente alla più vecchia")

# Il diario ha solo il giorno: si parte dalle 7 UTC e ogni voce dello stesso giorno
# viene un'ora dopo. Si conta dalla più vecchia, così le date già uscite non cambiano.
conta = {}
for v in reversed(voci):
    n = conta[v["giorno"]] = conta.get(v["giorno"], -1) + 1
    v["data"] = f"{v['giorno']}T{7 + n:02}:00:00Z"

feed = ET.Element("feed", {"xmlns": "http://www.w3.org/2005/Atom", "xml:lang": "it"})
def el(padre, nome, testo=None, **attr):
    e = ET.SubElement(padre, nome, attr)
    e.text = testo
    return e
el(feed, "title", "Diario del Progetto Lanterna")
el(feed, "subtitle", "Le avventure testuali storiche in italiano: traduzioni, nuove funzioni e quello che arriva.")
el(feed, "id", PAGINA)
el(feed, "link", rel="alternate", type="text/html", href=PAGINA)
el(feed, "link", rel="self", type="application/atom+xml", href=SITO + "feed.xml")
el(feed, "updated", voci[0]["data"])
el(feed, "icon", SITO + "grafica/icone/apple-touch-icon.png")
el(el(feed, "author"), "name", "Progetto Lanterna")
for v in voci[:MASSIMO]:
    e = el(feed, "entry")
    el(e, "title", v["titolo"])
    el(e, "id", f"{PAGINA}#{v['id']}")
    el(e, "link", rel="alternate", type="text/html", href=f"{PAGINA}#{v['id']}")
    el(e, "published", v["data"])
    el(e, "updated", v["data"])
    el(e, "summary", v["sommario"])
    el(e, "content", v["html"], type="html")
ET.indent(feed)
ET.ElementTree(feed).write(uscita, encoding="utf-8", xml_declaration=True)

mappa = sitemap.read_text(encoding="utf-8")
nuova, n = re.subn(rf"(<loc>{re.escape(PAGINA)}</loc><lastmod>)([\d-]+)",
                   lambda m: m[1] + max(m[2], voci[0]["giorno"].isoformat()), mappa)
if n != 1:
    sys.exit(f"{sitemap}: manca la pagina del diario")
sitemap.write_text(nuova, encoding="utf-8", newline="\n")
print(f"feed: {len(voci[:MASSIMO])} voci, l'ultima del {voci[0]['giorno']}")
