// Progetto Lanterna: frontend web.
//
// Carica l'interprete (lanterna.wasm) e la story, poi fa girare il ciclo:
// lt_run() esegue finché il gioco non chiede qualcosa (una riga, un tasto, un
// salvataggio) e il frontend risponde. Le funzioni lt_* sono descritte in
// motore/lanterna-web/src/lib.rs.
//
// Salvataggi: il comando SALVA del gioco scrive nel localStorage del browser
// (un salvataggio per gioco); CARICA lo riprende. I pulsanti in alto esportano
// e importano lo stesso salvataggio come file .qzl (Quetzal, compatibile con
// Frotz e gli altri interpreti).

"use strict";

const STATO = { RUNNING: 0, NEED_LINE: 1, NEED_CHAR: 2, NEED_SAVE: 3, NEED_RESTORE: 4, QUIT: 5, ERROR: 6 };
const params = new URLSearchParams(location.search);
// La pagina di ogni gioco (/zork1/, generata da costruisci.sh) lo dichiara in
// <html data-gioco>; ?gioco= resta per le prove (web/gioca.html aperto a mano).
const GIOCO = (document.documentElement.dataset.gioco || params.get("gioco") || "zork1").replace(/[^a-z0-9]/g, "");
const CHIAVE_SALVA = `lanterna:${GIOCO}:salvataggio`;
const CHIAVE_STORIA = `lanterna:${GIOCO}:storia`;
const CHIAVE_TEMA = "lanterna:tema";

const $ = (id) => document.getElementById(id);
const testo = $("testo"), comando = $("comando"), schermo = $("schermo"), barra = $("stato");

let w = null;               // export del modulo wasm
let attesa = null;          // cosa aspetta il gioco: "riga", "tasto" o null
const utf8in = new TextEncoder(), utf8out = new TextDecoder();
const storia = JSON.parse(localStorage.getItem(CHIAVE_STORIA) || "[]");
let posStoria = storia.length;

// Mappa: serve il numero della variabile globale HERE (da giochi/<gioco>.json).
let mappa = null, globaleQui = -1, ultimoComando = null, partenza = 0;
const qui = () => (globaleQui >= 0 ? w.lt_global(globaleQui) : 0);
const nomeOggetto = (o) => leggiTesto(w.lt_object_name(o));
function aggiornaMappa() {
  if (!mappa) return;
  const a = qui();
  mappa.mossa(ultimoComando, partenza, a, nomeOggetto(a));
  ultimoComando = null;
  if (!$("pannello-aiuti").hidden) disegnaAiuti();
}

// ---- scambio di dati con il modulo -----------------------------------------

function leggiBuf(len) {
  return new Uint8Array(w.memory.buffer, w.lt_buf(), len).slice();
}
const leggiTesto = (len) => utf8out.decode(leggiBuf(len));

// Copia dei byte nella memoria del modulo; il modulo se ne riprende la proprietà.
function scrivi(bytes) {
  const p = w.lt_alloc(bytes.length);
  new Uint8Array(w.memory.buffer, p, bytes.length).set(bytes);
  return [p, bytes.length];
}

// ---- schermo ----------------------------------------------------------------

function stampa(s, classe) {
  if (!s) return;
  if (classe) {
    const el = document.createElement("span");
    el.className = classe;
    el.textContent = s;
    testo.appendChild(el);
  } else {
    testo.appendChild(document.createTextNode(s));
  }
}

// Stili della Z-machine (bit) → classi CSS.
const STILI = [[1, "s-inv"], [2, "s-gr"], [4, "s-cor"], [8, "s-fisso"]];

// Giochi con il titolo in pixel art (web/grafica/<gioco>.svg).
const TITOLI = { zork1: "ZORK I", zork2: "ZORK II" };
let titolo = null;   // il riquadro del titolo, in attesa del sottotitolo

// Il titolo fatto di # (testo a spaziatura fissa, stile 8) diventa un titolo
// «di piattaforma»: ce n'è una versione per tipo di macchina e il CSS del tema
// mostra quella giusta (vedi web/grafica/genera.py):
//   t-v-pixel   grafica a un colore (C64, Amiga, Spectrum)
//   t-v-blocchi caratteri ▀▄█ (terminali a fosfori)
//   t-v-dos     blocchi con ombra a retino (modo testo DOS)
//   t-v-hash    il titolo originale fatto di # (telescrivente, tema Carta)
// La riga «ZORK I: sottotitolo» che lo segue va centrata sotto.
function mostraTitolo(originale) {
  const d = document.createElement("div");
  d.className = "titolo-gioco";
  d.dataset.gioco = GIOCO;   // il CSS adatta le misure (ZORK II è più largo)
  d.setAttribute("role", "img");
  d.setAttribute("aria-label", TITOLI[GIOCO]);
  // Tutto su una riga: #testo è pre-wrap e gli a capo si vedrebbero.
  d.innerHTML = `<span class="t-v-pixel t-ombra"><span class="t-logo"></span></span>` +
    `<pre class="t-v-blocchi"></pre><pre class="t-v-dos"></pre>` +
    `<pre class="t-v-hash"></pre><span class="t-sotto"></span>`;
  d.querySelector(".t-logo").style.setProperty("--logo", `url("grafica/${GIOCO}.svg")`);
  d.querySelector(".t-v-hash").textContent = originale.replace(/^\n+|\n+$/g, "");
  const carica = (file, el, html) => fetch(`grafica/${file}`).then((r) => r.text()).then((t) => {
    if (html) el.innerHTML = html(t); else el.textContent = t;
  });
  carica(`${GIOCO}-blocchi.txt`, d.querySelector(".t-v-blocchi"));
  carica(`${GIOCO}-dos.txt`, d.querySelector(".t-v-dos"),
    (t) => t.replace(/▒+/g, (m) => `<span class="retino">${m}</span>`));
  testo.appendChild(d);
  titolo = d;
}

function sottotitolo(s) {
  const m = s.match(/^\s*[^:\n]*:\s*([^\n]+)\n+/);
  if (titolo && m) {
    titolo.querySelector(".t-sotto").textContent = m[1];
    s = s.slice(m[0].length);
  }
  titolo = null;
  return s;
}

// Testo con stili: pezzi [stile u8][lunghezza u32 LE][UTF-8] (vedi lt_output_styled).
function stampaConStili(b) {
  const dv = new DataView(b.buffer);
  for (let i = 0; i < b.length;) {
    const st = b[i], n = dv.getUint32(i + 1, true);
    let s = utf8out.decode(b.subarray(i + 5, i + 5 + n));
    i += 5 + n;
    if (st & 8 && TITOLI[GIOCO] && /#####/.test(s)) {
      mostraTitolo(s);
      continue;
    }
    if (titolo && s.trim()) s = sottotitolo(s);
    stampa(s, STILI.filter(([bit]) => st & bit).map(([, c]) => c).join(" "));
  }
}

function rigaStato(luogo, destra) {
  barra.replaceChildren();
  if (!luogo && !destra) return;
  const sx = document.createElement("span"), dx = document.createElement("span");
  sx.className = "s-luogo"; sx.textContent = luogo;
  dx.className = "s-punti"; dx.textContent = destra;
  barra.append(sx, dx);
}

function aggiornaSchermo() {
  if (w.lt_cleared()) testo.textContent = "";
  stampaConStili(leggiBuf(w.lt_output_styled()));
  const su = leggiTesto(w.lt_upper());
  if (w.lt_version() <= 3) {
    const [luogo, destra] = su.split("\t");
    rigaStato(su ? luogo : "", destra || "");
  } else {
    // In v5 la riga di stato la disegna il gioco, larga quanto lo schermo
    // dichiarato (80 colonne): la si divide in luogo e punteggio, così su un
    // telefono il punteggio non finisce fuori dallo schermo.
    const righe = su.replace(/\n+$/, "").split("\n");
    const m = righe.length === 1 && righe[0].match(/^\s*(.*?\S)\s{2,}(\S.*?)\s*$/);
    if (m) rigaStato(m[1], m[2].replace(/\s{2,}/g, "  "));
    else barra.textContent = righe.join("\n").trim() ? righe.join("\n") : "";
  }
  schermo.scrollTop = schermo.scrollHeight;
}

// ---- salvataggi ---------------------------------------------------------------

const aBase64 = (b) => btoa(Array.from(b, (c) => String.fromCharCode(c)).join(""));
const daBase64 = (s) => Uint8Array.from(atob(s), (c) => c.charCodeAt(0));

// La mappa viaggia dentro il salvataggio, in un blocco «LMAP» aggiunto al file
// Quetzal: gli interpreti ignorano i blocchi che non conoscono, quindi il file
// resta valido anche per Frotz e simili.
function conMappa(dati) {
  if (!mappa) return dati;
  const m = new TextEncoder().encode(mappa.esporta());
  const pad = m.length & 1;
  const out = new Uint8Array(dati.length + 8 + m.length + pad);
  out.set(dati);
  const v = new DataView(out.buffer);
  out.set(new TextEncoder().encode("LMAP"), dati.length);
  v.setUint32(dati.length + 4, m.length);
  out.set(m, dati.length + 8);
  v.setUint32(4, out.length - 8);   // nuova lunghezza del FORM
  return out;
}
function mappaDa(dati) {
  const v = new DataView(dati.buffer, dati.byteOffset, dati.byteLength);
  for (let p = 12; p + 8 <= dati.length;) {
    const len = v.getUint32(p + 4);
    if (utf8out.decode(dati.slice(p, p + 4)) === "LMAP") return utf8out.decode(dati.slice(p + 8, p + 8 + len));
    p += 8 + len + (len & 1);
  }
  return null;
}

function salvataggio() {
  const s = localStorage.getItem(CHIAVE_SALVA);
  return s ? daBase64(s) : null;
}

function esporta() {
  const dati = salvataggio();
  if (!dati) { avviso("Non c'è ancora nessun salvataggio: scrivi SALVA nel gioco."); return; }
  const url = URL.createObjectURL(new Blob([dati], { type: "application/octet-stream" }));
  const a = Object.assign(document.createElement("a"), { href: url, download: `${GIOCO}.qzl` });
  a.click();
  setTimeout(() => URL.revokeObjectURL(url), 1000);
}

async function importa(file) {
  const dati = new Uint8Array(await file.arrayBuffer());
  if (utf8out.decode(dati.slice(0, 4)) !== "FORM" || utf8out.decode(dati.slice(8, 12)) !== "IFZS") {
    avviso("Questo file non sembra un salvataggio Quetzal (.qzl).");
    return;
  }
  localStorage.setItem(CHIAVE_SALVA, aBase64(dati));
  avviso("Salvataggio importato: scrivi CARICA per riprendere la partita.");
}

function avviso(msg) {
  stampa(`\n[${msg}]\n`, "cmd");
  schermo.scrollTop = schermo.scrollHeight;
  comando.focus();
}

// ---- ciclo del gioco --------------------------------------------------------

function gira() {
  for (;;) {
    const st = w.lt_run(5_000_000);
    if (st === STATO.NEED_SAVE) {
      const dati = conMappa(leggiBuf(w.lt_save_len()));
      let ok = true;
      try { localStorage.setItem(CHIAVE_SALVA, aBase64(dati)); } catch { ok = false; }
      w.lt_complete_save(ok ? 1 : 0);
      continue;
    }
    if (st === STATO.NEED_RESTORE) {
      const dati = salvataggio();
      const ripresa = dati ? w.lt_complete_restore(...scrivi(dati)) : w.lt_complete_restore(0, 0);
      // La mappa di quel salvataggio (vuota se è stato fatto senza mappa).
      if (ripresa && mappa) mappa.importa(mappaDa(dati));
      continue;
    }
    if (w.lt_restarted() && mappa) {
      mappa.azzera();
      partenza = 0;
    }
    aggiornaSchermo();
    switch (st) {
      case STATO.RUNNING:   // troppe istruzioni di fila: si lascia respirare la pagina
        setTimeout(gira, 0);
        return;
      case STATO.NEED_LINE:
        aggiornaMappa();
        aggiornaIllustrazione();
        attesa = "riga";
        comando.disabled = false;
        comando.focus();
        return;
      case STATO.NEED_CHAR:
        attesa = "tasto";
        comando.disabled = false;
        // Sul touch non c'è un «tasto qualsiasi» comodo: un pulsante grande.
        $("b-avanti").hidden = !touch;
        if (!touch) comando.focus();
        return;
      case STATO.QUIT:
        attesa = null;
        comando.disabled = true;
        stampa("\n[Partita terminata. Ricarica la pagina per ricominciare.]\n", "cmd");
        return;
      default:
        attesa = null;
        comando.disabled = true;
        stampa(`\n[Errore dell'interprete: ${leggiTesto(w.lt_error())}]\n`, "cmd");
        return;
    }
  }
}

const touch = matchMedia("(pointer: coarse)").matches;

// Risposta a «premi un tasto».
function tasto(codice) {
  attesa = null;
  $("b-avanti").hidden = true;
  comando.value = "";
  w.lt_provide_char(codice);
  gira();
}
$("b-avanti").addEventListener("click", () => { if (attesa === "tasto") tasto(10); });

$("riga").addEventListener("submit", (e) => {
  e.preventDefault();
  if (attesa === "tasto") { tasto(10); return; }
  if (attesa !== "riga") return;
  const riga = comando.value;
  comando.value = "";
  attesa = null;
  stampa(riga + "\n", "cmd");
  // SUGGERIMENTO apre il pannello: non arriva al gioco, che resta in attesa.
  if (aiuti.length && /^\s*(suggeriment[oi]|suggerisci|indizio|indizi|hints?)[.!?]*\s*$/i.test(riga)) {
    mostraAiuti(true);
    stampa("[I suggerimenti sono nel pannello" + (touch ? "" : " a destra") + ".]\n\n>", "cmd");
    attesa = "riga";
    return;
  }
  ultimoComando = riga;
  partenza = qui();
  if (riga.trim() && storia[storia.length - 1] !== riga) {
    storia.push(riga);
    if (storia.length > 200) storia.shift();
    localStorage.setItem(CHIAVE_STORIA, JSON.stringify(storia));
  }
  posStoria = storia.length;
  w.lt_provide_line(...scrivi(utf8in.encode(riga)));
  gira();
});

comando.addEventListener("keydown", (e) => {
  if (attesa === "tasto") {
    // Le tastiere virtuali di Android mandano spesso «Unidentified»: in quel
    // caso il carattere arriva con l'evento input, qui sotto.
    if (e.key === "Unidentified" || e.key === "Process") return;
    e.preventDefault();
    const c = e.key === "Enter" ? "\n" : e.key === "Escape" ? "\x1b" : e.key.length === 1 ? e.key : null;
    if (c !== null) tasto(c.codePointAt(0));
    return;
  }
  // Cronologia dei comandi con le frecce.
  if (e.key === "ArrowUp" && posStoria > 0) {
    e.preventDefault();
    comando.value = storia[--posStoria];
  } else if (e.key === "ArrowDown" && posStoria < storia.length) {
    e.preventDefault();
    posStoria++;
    comando.value = storia[posStoria] ?? "";
  }
});

comando.addEventListener("input", () => {
  if (attesa === "tasto" && comando.value) tasto(comando.value.codePointAt(0));
});

// Un clic in qualunque punto del testo riporta il cursore sulla riga di comando
// (ma non se si sta selezionando del testo da copiare).
schermo.addEventListener("click", () => {
  if (attesa === "tasto" && touch) { tasto(10); return; }
  if (!getSelection().toString()) comando.focus();
});

// Telefoni e tablet: la pagina occupa solo la parte visibile sopra la tastiera
// virtuale (iOS non ridimensiona la pagina da solo), e l'ultima riga resta in vista.
if (window.visualViewport) {
  const adatta = () => {
    document.documentElement.style.setProperty("--alt", `${visualViewport.height}px`);
    if (document.activeElement === comando) scrollTo(0, 0);
    schermo.scrollTop = schermo.scrollHeight;
  };
  visualViewport.addEventListener("resize", adatta);
  adatta();
}

$("file-carica").addEventListener("change", (e) => {
  if (e.target.files[0]) importa(e.target.files[0]);
  e.target.value = "";
});

const CHIAVE_MAPPA_APERTA = "lanterna:mappa-aperta";
function mostraMappa(si, fuoco = true) {
  if (si) mostraAiuti(false, false);
  $("pannello-mappa").hidden = !si;
  $("b-mappa").setAttribute("aria-expanded", si);
  $("b-mappa").title = si ? "Chiudi la mappa" : "Mostra la mappa (si disegna mentre esplori)";
  localStorage.setItem(CHIAVE_MAPPA_APERTA, si ? "1" : "0");
  if (si && mappa) mappa.disegna();
  ridimensionaIllustrazione();
  if (fuoco) comando.focus();
}
$("b-mappa").addEventListener("click", () => mostraMappa($("pannello-mappa").hidden));
$("b-chiudi").addEventListener("click", () => mostraMappa(false));
$("b-ricentra").addEventListener("click", () => { if (mappa) mappa.ricentra(); comando.focus(); });

// ---- illustrazioni ---------------------------------------------------------
// Un'immagine per luogo (web/illustrazioni, elenco nel JSON del gioco, con la
// sottocartella per i giochi dopo Zork I: «zork2/foot-bridge»), in due
// versioni: «colore» e «mono» (4 grigi, ricolorata dai filtri SVG di gioca.html
// per i temi monocromatici). Al buio (variabile LIT a zero) niente immagine.
const CHIAVE_GRAFICA = "lanterna:grafica";
// Le varianti: {luogo: [variante, ...]}, vale la prima vera. Ognuna è
// [variabile, immagine], l'immagine da usare quando la
// variabile del gioco è vera (il ghiaccio sciolto in Zork II), oppure
// [oggetto, immagine, attributo], quando l'oggetto ha quell'attributo
// (la porta dell'indovinello aperta). Con un quarto valore a 1 il senso si
// inverte: quando l'oggetto non ce l'ha (i dolci non più nascosti dalla pozza).
// [variabile, immagine, -1, valore]: quando la variabile ha quel valore (lo
// stile degli alloggi dello Stregone, che cambia a ogni sguardo).
let illustrazioni = null, varianti = {}, globaleLuce = -1;
const TEMI_MONO = ["tema-fosforo", "tema-ambra", "tema-carta"];
const grafica = () => localStorage.getItem(CHIAVE_GRAFICA) !== "0";
const varianteAttiva = (v) => (v[2] === -1 ? w.lt_global(v[0]) === v[3]
  : v.length > 2 ? w.lt_object_attr(v[0], v[2]) !== (v[3] || 0) : w.lt_global(v[0]) !== 0);
function aggiornaIllustrazione() {
  const fig = $("illustrazione"), img = $("img-luogo");
  const attiva = illustrazioni && grafica() && w;
  const a = attiva ? qui() : 0;
  // Al buio pesto l'immagine _buio (nero, due occhi); un luogo senza
  // illustrazione chiude il riquadro.
  const buio = attiva && globaleLuce >= 0 && w.lt_global(globaleLuce) === 0;
  const v = (varianti[a] || []).find(varianteAttiva);
  const nome = attiva && !buio ? (v ? v[1] : illustrazioni[a]) : null;
  fig.hidden = !(buio || nome);
  fig.classList.toggle("buio", !!buio);
  ridimensionaIllustrazione();
  if (!buio && !nome) { img.removeAttribute("src"); img.alt = ""; return; }
  const mono = TEMI_MONO.includes(document.body.className);
  img.classList.toggle("mono", mono);
  const src = `illustrazioni/${buio ? "_buio" : nome}-${mono ? "mono" : "colore"}.webp`;
  if (img.getAttribute("src") !== src) img.setAttribute("src", src);
  img.alt = buio ? "Buio pesto: due occhi ti fissano" : `Illustrazione: ${nomeOggetto(a)}`;
}
function mostraGrafica(si) {
  localStorage.setItem(CHIAVE_GRAFICA, si ? "1" : "0");
  $("b-grafica").setAttribute("aria-pressed", si);
  aggiornaIllustrazione();
  comando.focus();
}
$("b-grafica").addEventListener("click", () => mostraGrafica(!grafica()));
// Dimensione: un multiplo intero di 320x180 (pixel tutti uguali) quando ci
// sta almeno il 2x; altrimenti la scala che riempie lo spazio, anche non intera.
// Se sotto c'è la mappa o i suggerimenti, l'immagine ne usa al massimo il 40%
// dell'altezza: la mappa conta di più. Da sola, tutta la colonna.
const ILL_L = 320, ILL_A = 180;
function ridimensionaIllustrazione() {
  const col = $("colonna"), fig = $("illustrazione"), img = $("img-luogo");
  if (fig.hidden || !col.clientWidth) return;
  const sotto = !$("pannello-mappa").hidden || !$("pannello-aiuti").hidden;
  const s = Math.min((col.clientWidth - 28) / ILL_L, (col.clientHeight * (sotto ? 0.4 : 1) - 28) / ILL_A);
  img.style.width = `${Math.max(1, s >= 2 ? Math.floor(s) * ILL_L : Math.floor(s * ILL_L))}px`;
}
new ResizeObserver(ridimensionaIllustrazione).observe($("colonna"));

// ---- suggerimenti ----------------------------------------------------------
// Le domande vengono da web/aiuti/<gioco>.txt (nel JSON del gioco). Si vedono
// solo quelle dei luoghi già visitati (li conosce la mappa); gli indizi si
// scoprono uno alla volta e il browser si ricorda quanti ne hai visti.
let aiuti = [];
const CHIAVE_AIUTI = `lanterna:${GIOCO}:aiuti`;
const indiziVisti = JSON.parse(localStorage.getItem(CHIAVE_AIUTI) || "{}");
const domandeAperte = new Set();

function disegnaAiuti() {
  const visti = mappa ? mappa.visitati() : new Set();
  const elenco = $("elenco-aiuti");
  elenco.textContent = "";
  for (const a of aiuti) {
    if (!a.luoghi.some((l) => l === 0 || visti.has(l))) continue;
    const d = document.createElement("details");
    d.open = domandeAperte.has(a.domanda);
    d.addEventListener("toggle", () => {
      if (d.open) domandeAperte.add(a.domanda); else domandeAperte.delete(a.domanda);
    });
    const s = document.createElement("summary");
    s.textContent = a.domanda;
    d.append(s);
    const n = Math.min(indiziVisti[a.domanda] || 0, a.indizi.length);
    if (n) {
      const ol = document.createElement("ol");
      for (const t of a.indizi.slice(0, n)) {
        const li = document.createElement("li");
        li.textContent = t;
        ol.append(li);
      }
      d.append(ol);
    }
    if (n < a.indizi.length) {
      const b = document.createElement("button");
      b.type = "button";
      b.className = "a-altro";
      b.textContent = n === 0 ? "Mostra il primo indizio"
        : n === a.indizi.length - 1 ? "Mostra la soluzione" : "Mostra un altro indizio";
      b.addEventListener("click", () => {
        indiziVisti[a.domanda] = n + 1;
        localStorage.setItem(CHIAVE_AIUTI, JSON.stringify(indiziVisti));
        disegnaAiuti();
      });
      d.append(b);
    }
    elenco.append(d);
  }
}

function mostraAiuti(si, fuoco = true) {
  if (si) mostraMappa(false, false);
  $("pannello-aiuti").hidden = !si;
  $("b-aiuti").setAttribute("aria-expanded", si);
  if (si) disegnaAiuti();
  ridimensionaIllustrazione();
  // Sul telefono il pannello copre lo schermo: niente tastiera sopra.
  if (fuoco && (!si || !touch)) comando.focus();
}
$("b-aiuti").addEventListener("click", () => mostraAiuti($("pannello-aiuti").hidden));
$("b-chiudi-aiuti").addEventListener("click", () => mostraAiuti(false));

// Menu a discesa della testata (Partita, Tema): un pulsante che apre un elenco
// squadrato come il resto (un <select> sul telefono avrebbe l'aspetto nativo).
const menu = [];
function creaMenu(bottone, elenco, scegli) {
  const voci = [...elenco.querySelectorAll("[role^=menuitem]")];
  const m = {
    elenco,
    apri(si) {
      for (const altro of menu) if (si && altro !== m) altro.apri(false);
      elenco.hidden = !si;
      bottone.setAttribute("aria-expanded", si);
      if (si) (voci.find((v) => v.getAttribute("aria-checked") === "true") || voci[0]).focus();
    },
  };
  bottone.addEventListener("click", () => m.apri(elenco.hidden));
  elenco.addEventListener("click", (e) => {
    const v = e.target.closest("[role^=menuitem]");
    if (!v) return;
    m.apri(false);
    comando.focus();
    scegli(v);
  });
  elenco.addEventListener("keydown", (e) => {
    if (e.key !== "ArrowDown" && e.key !== "ArrowUp") return;
    e.preventDefault();
    const i = voci.indexOf(document.activeElement), n = voci.length;
    voci[(i + (e.key === "ArrowDown" ? 1 : n - 1)) % n].focus();
  });
  menu.push(m);
}
addEventListener("pointerdown", (e) => {
  for (const m of menu) if (!m.elenco.hidden && !e.target.closest(".menu")) m.apri(false);
});

creaMenu($("b-partita"), $("menu-partita"), (v) => {
  if (v.id === "b-salva") esporta(); else $("file-carica").click();
});

const vociTema = [...document.querySelectorAll("#menu-tema [data-tema]")];
function applicaTema(t) {
  // Un tema salvato che non esiste più (es. il vecchio VIC-20) torna al predefinito.
  if (!vociTema.some((v) => v.dataset.tema === t)) t = "tema-msdos";
  document.body.className = t;
  for (const v of vociTema) v.setAttribute("aria-checked", v.dataset.tema === t);
  localStorage.setItem(CHIAVE_TEMA, t);
  aggiornaIllustrazione();
}
creaMenu($("b-tema"), $("menu-tema"), (v) => applicaTema(v.dataset.tema));

// Tastiera: Esc chiude i menu; F5 e F6 esportano e importano il salvataggio,
// come i tasti dei salvataggi nelle avventure Lucas (qui F5 non ricarica).
addEventListener("keydown", (e) => {
  if (e.key === "Escape") {
    const aperto = menu.find((m) => !m.elenco.hidden);
    if (aperto) { aperto.apri(false); comando.focus(); }
  } else if (e.key === "F5" && !e.ctrlKey && !e.shiftKey) {
    e.preventDefault(); esporta();
  } else if (e.key === "F6") {
    e.preventDefault(); $("file-carica").click();
  }
});
applicaTema(params.get("tema") ? `tema-${params.get("tema")}` : localStorage.getItem(CHIAVE_TEMA) || "tema-msdos");

// ---- avvio --------------------------------------------------------------------

async function avvia() {
  comando.disabled = true;
  try {
    const [modulo, story] = await Promise.all([
      WebAssembly.instantiateStreaming
        ? WebAssembly.instantiateStreaming(fetch("lanterna.wasm"), {})
            .catch(async () => WebAssembly.instantiate(await (await fetch("lanterna.wasm")).arrayBuffer(), {}))
        : fetch("lanterna.wasm").then((r) => r.arrayBuffer()).then((b) => WebAssembly.instantiate(b, {})),
      fetch(`giochi/${GIOCO}.z5`).then((r) => {
        if (!r.ok) throw new Error(`gioco «${GIOCO}» non trovato`);
        return r.arrayBuffer();
      }),
    ]);
    w = modulo.instance.exports;
    try {
      const info = await (await fetch(`giochi/${GIOCO}.json`)).json();
      if (Number.isInteger(info.here)) {
        globaleQui = info.here;
        // Ogni gioco ha il suo stile di mappa (vedi creaMappa).
        mappa = creaMappa($("mappa"), info.stanze, { zork2: "ombra" }[GIOCO] || "");
        // Prima la mappa restava nel browser fra una visita e l'altra: ora
        // vale per la partita, e quella vecchia non serve più.
        localStorage.removeItem(`lanterna:${GIOCO}:mappa`);
        $("b-mappa").hidden = false;
        aiuti = Array.isArray(info.aiuti) ? info.aiuti : [];
        $("b-aiuti").hidden = !aiuti.length;
        // Su desktop la mappa parte aperta, finché non la si chiude; sul
        // telefono copre lo schermo, quindi solo se l'ultima volta era aperta.
        const aperta = localStorage.getItem(CHIAVE_MAPPA_APERTA);
        if (aperta === "1" || (aperta === null && matchMedia("(min-width: 801px)").matches)) mostraMappa(true);
        if (info.illustrazioni && Object.keys(info.illustrazioni).length) {
          illustrazioni = info.illustrazioni;
          varianti = info.varianti || {};
          if (Number.isInteger(info.lit)) globaleLuce = info.lit;
          $("b-grafica").hidden = false;
          $("b-grafica").setAttribute("aria-pressed", grafica());
        }
      }
    } catch { /* senza dati, niente mappa */ }
    const seme = crypto.getRandomValues(new Uint32Array(1))[0];
    const err = w.lt_new(...scrivi(new Uint8Array(story)), seme);
    if (err) throw new Error(leggiTesto(err));
    gira();
  } catch (e) {
    stampa(`[Impossibile avviare il gioco: ${e.message}]\n`, "cmd");
  }
}
avvia();
