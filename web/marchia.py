"""Progetto Lanterna: autore e licenza dentro le immagini del sito.

    python web/marchia.py dist

Lo lancia costruisci.sh: aggiunge i metadati XMP (autore, licenza, indirizzo del
sito, immagine fatta con l'AI) alle illustrazioni WebP e alle anteprime social PNG
di dist/. I pixel non si toccano. I file nel repository restano come sono: valgono
LICENSE-IMMAGINI.md e NOTICE.md.
"""
import struct
import sys
import zlib
from pathlib import Path

LICENZA = "https://creativecommons.org/licenses/by-nc-nd/4.0/"
SITO = "https://progettolanterna.com/"
XMP = f"""<?xpacket begin="\ufeff" id="W5M0MpCehiHzreSzNTczkc9d"?>
<x:xmpmeta xmlns:x="adobe:ns:meta/"><rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
<rdf:Description rdf:about="" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:xmpRights="http://ns.adobe.com/xap/1.0/rights/" xmlns:cc="http://creativecommons.org/ns#" xmlns:photoshop="http://ns.adobe.com/photoshop/1.0/" xmlns:plus="http://ns.useplus.org/ldf/xmp/1.0/" xmlns:Iptc4xmpExt="http://iptc.org/std/Iptc4xmpExt/2008-02-29/"
 xmpRights:Marked="True" xmpRights:WebStatement="{LICENZA}" photoshop:Credit="Progetto Lanterna, progettolanterna.com" Iptc4xmpExt:DigitalSourceType="http://cv.iptc.org/newscodes/digitalsourcetype/compositeWithTrainedAlgorithmicMedia">
<dc:creator><rdf:Seq><rdf:li>Cristian Castellari, Progetto Lanterna</rdf:li></rdf:Seq></dc:creator>
<dc:rights><rdf:Alt><rdf:li xml:lang="x-default">© 2026 Cristian Castellari, Progetto Lanterna. CC BY-NC-ND 4.0</rdf:li></rdf:Alt></dc:rights>
<cc:license rdf:resource="{LICENZA}"/>
<plus:Licensor><rdf:Seq><rdf:li rdf:parseType="Resource"><plus:LicensorName>Progetto Lanterna</plus:LicensorName><plus:LicensorURL>{SITO}contatti.html</plus:LicensorURL></rdf:li></rdf:Seq></plus:Licensor>
</rdf:Description></rdf:RDF></x:xmpmeta>
<?xpacket end="r"?>""".encode("utf-8")


def pezzo(nome, dati):
    return nome + struct.pack("<I", len(dati)) + dati + b"\0" * (len(dati) % 2)


def webp(b, f):
    # Un WebP semplice ha solo l'immagine (VP8L): per i metadati serve il formato
    # esteso, con un'intestazione VP8X davanti.
    if b[:4] != b"RIFF" or b[8:16] != b"WEBPVP8L" or b[20] != 0x2F:
        sys.exit(f"{f}: non è un WebP semplice senza perdita")
    lung = struct.unpack("<I", b[16:20])[0]
    misure = struct.unpack("<I", b[21:25])[0]
    larg, alt, alfa = misure & 0x3FFF, misure >> 14 & 0x3FFF, misure >> 28 & 1
    vp8x = struct.pack("<I", 0x04 | alfa << 4) + larg.to_bytes(3, "little") + alt.to_bytes(3, "little")
    corpo = b"WEBP" + pezzo(b"VP8X", vp8x) + pezzo(b"VP8L", b[20:20 + lung]) + pezzo(b"XMP ", XMP)
    return b"RIFF" + struct.pack("<I", len(corpo)) + corpo


def png(b, f):
    # Il testo XMP va in un blocco iTXt, subito dopo l'intestazione IHDR (33 byte).
    if b[:8] != b"\x89PNG\r\n\x1a\n" or b[12:16] != b"IHDR":
        sys.exit(f"{f}: non è un PNG")
    dati = b"iTXt" + b"XML:com.adobe.xmp\0\0\0\0\0" + XMP
    return b[:33] + struct.pack(">I", len(dati) - 4) + dati + struct.pack(">I", zlib.crc32(dati)) + b[33:]


dist = Path(sys.argv[1])
fatte = 0
for f in [*sorted(dist.glob("illustrazioni/**/*.webp")), *sorted(dist.glob("grafica/icone/*anteprima.png"))]:
    b = f.read_bytes()
    if b"adobe:ns:meta" not in b:
        f.write_bytes((webp if f.suffix == ".webp" else png)(b, f))
    fatte += 1
if not fatte:
    sys.exit(f"{dist}: nessuna immagine da marcare")
print(f"licenza scritta in {fatte} immagini")
