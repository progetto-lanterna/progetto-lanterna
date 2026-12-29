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
const CHIAVE_ULTIMO = "lanterna:ultimo";   // l'ultimo gioco salvato, per «Continua» in home
const CHIAVE_STORIA = `lanterna:${GIOCO}:storia`;
// Lo stile «Terminale»: gli schermi su cui si giocava alla Grotta Colossale (fosfori verdi,
// ambra, il bianco del VT100, lo ZX81), col testo che arriva come da una linea lenta e
// col suo ticchettio. Ha preferenze sue, per non toccare quelle degli Zork.
const TERMINALE = GIOCO === "colossal";
document.documentElement.classList.toggle("terminale", TERMINALE);
const CHIAVE_TEMA = TERMINALE ? `lanterna:${GIOCO}:tema` : "lanterna:tema";
const TEMA_BASE = TERMINALE ? "tema-vt100" : "tema-msdos";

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
// Al buio: negli Zork lo dice la variabile LIT; nella Grotta Colossale il luogo
// diventa un oggetto a parte («Al buio»), e dove si è davvero non si sa.
let luogoBuio = 0;
const alBuio = () => (luogoBuio ? qui() === luogoBuio : globaleLuce >= 0 && w.lt_global(globaleLuce) === 0);
// La lanterna di «sei qui». Nella Grotta Colossale è proprio quella del gioco: accesa
// se è accesa e la si ha con sé (65535 = in mano) o lì per terra. Negli Zork è accesa
// dove ci si vede.
let lume = null;
function lumeAcceso(buio) {
  if (!lume || !w.lt_table) return !buio;
  const dove = w.lt_table(lume.dove, lume.n);
  return w.lt_table(lume.stato, lume.n) === lume.accesa && (dove === 65535 || dove === w.lt_global(lume.qui));
}
function aggiornaMappa() {
  if (!mappa) return;
  const a = qui();
  const buio = alBuio();
  // La mappa resta all'ultimo luogo visto, con la lanterna spenta.
  if (luogoBuio && buio) {
    mappa.spegni();
    ultimoComando = null;
    if (!$("pannello-aiuti").hidden) disegnaAiuti();
    return;
  }
  // Chi muore si risveglia altrove, ma quello non è un passaggio.
  const morto = /\*{4}\s+Sei morto/.test(uscita);
  mappa.mossa(morto ? null : ultimoComando, partenza, a, nomeOggetto(a), lumeAcceso(buio));
  if (OGGETTI && attr) {
    const addosso = contenuto(io, true);
    // Al buio non si vede niente: resta quello che si ricordava.
    mappa.oggetti(buio ? mappa.oggettiIn(a).filter((o) => !addosso.includes(o)) : contenuto(a), addosso);
  }
  ultimoComando = null;
  if (!$("pannello-aiuti").hidden) disegnaAiuti();
}

// Gli oggetti sulla mappa: quelli che si possono prendere e che si vedono in un
// luogo (o addosso, «tutto»), anche dentro ai contenitori aperti o trasparenti.
const OGGETTI = ["zork1", "zork2", "zork3"].includes(GIOCO);
let io = 0, attr = null;      // il giocatore e i numeri degli attributi, dal JSON
function contenuto(dove, tutto = false) {
  const out = [];
  const visita = (o, livello) => {
    for (let f = w.lt_object_relative(o, 2), n = 0; f && n < 300; f = w.lt_object_relative(f, 1), n++) {
      const ha = (a) => w.lt_object_attr(f, attr[a]) !== 0;
      if (f === io || (!tutto && ha("INVISIBLE"))) continue;
      if (ha("TAKEBIT") && (tutto || !ha("NDESCBIT"))) out.push(f);
      if (livello < 5 && !ha("ACTORBIT") && (tutto || ha("OPENBIT") || ha("TRANSBIT"))) visita(f, livello + 1);
    }
  };
  visita(dove, 0);
  return out;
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
  fretta();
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
const TITOLI = { zork1: "ZORK I", zork2: "ZORK II", zork3: "ZORK III" };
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

// La Grotta Colossale non ha un titolo suo: ne mettiamo uno di soli #, come quelli
// che uscivano dalle stampanti di allora (web/grafica/colossal-hash.txt).
let titoloDaFare = TERMINALE;
function titoloTerminale() {
  titoloDaFare = false;
  const d = document.createElement("div");
  d.className = "titolo-gioco";
  d.setAttribute("role", "img");
  d.setAttribute("aria-label", "LA GROTTA COLOSSALE");
  const pre = d.appendChild(document.createElement("pre"));
  pre.className = "t-v-hash";
  fetch(`grafica/${GIOCO}-hash.txt`).then((r) => (r.ok ? r.text() : "")).then((t) => { pre.textContent = t; scorri(); }).catch(() => {});
  testo.appendChild(d);
}
// La riga con cui lo si lanciava sul PDP-10: il punto era il prompt del sistema.
function rigaDiAvvio() {
  const r = testo.appendChild(document.createElement("span"));
  r.className = "avvio";
  r.textContent = ".R ADVENT\n";
}

// ---- la linea lenta ----
// Il testo nuovo è già tutto nella pagina (e nel gioco): qui lo si toglie e lo si
// riscrive un po' per volta. Un tasto o un tocco lo mostrano tutto subito. Niente
// effetto per chi ha chiesto meno movimento, o l'ha spento dal menu Tema.
const CHIAVE_LENTO = "lanterna:linea-lenta";
const CARATTERI_AL_SECONDO = 240, ATTESA_MASSIMA = 3.5;   // un modem da 2400 baud, ma mai più di 3,5 secondi
const fermo = matchMedia("(prefers-reduced-motion: reduce)");
const lineaLenta = () => TERMINALE && !fermo.matches && localStorage.getItem(CHIAVE_LENTO) !== "0";
let lento = null;   // { nodi: [{ nodo, testo }], i, usciti, tutti, inizio, penna, resto }
function rallenta(primo) {
  const nodi = [];
  for (let n = primo; n; n = n.nextSibling) {
    if (n.nodeType === Node.ELEMENT_NODE && n.matches(".titolo-gioco, .cmd")) continue;
    const nodo = n.nodeType === Node.TEXT_NODE ? n : n.firstChild;
    if (nodo && nodo.nodeType === Node.TEXT_NODE && nodo.data) nodi.push({ nodo, testo: nodo.data });
  }
  const tutti = nodi.reduce((n, { testo: t }) => n + t.length, 0);
  if (tutti < 3) return;
  for (const { nodo } of nodi) nodo.data = "";
  // La penna è il cursore che scrive; il resto della parola è già al suo posto ma
  // invisibile, così le parole non saltano a capo mentre si formano.
  const penna = Object.assign(document.createElement("span"), { className: "penna" });
  const resto = Object.assign(document.createElement("span"), { className: "resto" });
  schermo.setAttribute("aria-busy", "true");   // chi ascolta la pagina la sente una volta sola, intera
  lento = { nodi, i: 0, usciti: 0, tutti, inizio: performance.now(), penna, resto };
  cursore();
  requestAnimationFrame(scriviLento);
}
function scriviLento(ora) {
  if (!lento) return;
  const { nodi, tutti, inizio, penna, resto } = lento;
  const velocita = Math.max(CARATTERI_AL_SECONDO, tutti / ATTESA_MASSIMA);
  let n = Math.max(0, Math.floor((ora - inizio) / 1000 * velocita)) - lento.usciti;
  while (lento.i < nodi.length && n >= nodi[lento.i].testo.length) {
    const { nodo, testo: t } = nodi[lento.i++];
    nodo.data = t;
    n -= t.length;
    lento.usciti += t.length;
  }
  if (lento.i === nodi.length) { fretta(); return; }
  const { nodo, testo: t } = nodi[lento.i];
  if (n && /\S/.test(t[n - 1])) bip();   // negli spazi e negli a capo si tace: viene il ritmo delle parole
  nodo.data = t.slice(0, n);
  resto.textContent = t.slice(n).match(/^\S*/)[0];
  nodo.after(penna, resto);
  scorri();
  requestAnimationFrame(scriviLento);
}
// ---- il suono ----
// Un bip corto e acuto ogni pochi caratteri, di altezza sempre diversa, come i computer
// dei film di allora. È sintetizzato qui, nessun file. I browser lo permettono solo dopo il primo
// tasto o tocco: la primissima schermata resta muta.
const CHIAVE_SUONO = `lanterna:${GIOCO}:suono`;
const suonoAcceso = () => localStorage.getItem(CHIAVE_SUONO) !== "0";
const BIP_OGNI = 0.045;   // secondi fra un bip e l'altro
let audio = null, uscitaAudio = null, prossimoBip = 0;
function svegliaAudio() {
  if (!suonoAcceso() || !lineaLenta() || !window.AudioContext) return;
  if (!audio) {
    audio = new AudioContext();
    // Un altoparlante piccolo: niente bassi, acuti smussati, volume basso.
    const alto = new BiquadFilterNode(audio, { type: "highpass", frequency: 500 });
    const basso = new BiquadFilterNode(audio, { type: "lowpass", frequency: 3800 });
    uscitaAudio = new GainNode(audio, { gain: 0.05 });
    uscitaAudio.connect(alto).connect(basso).connect(audio.destination);
  }
  if (audio.state === "suspended") audio.resume().catch(() => {});
}
function bip() {
  if (!audio || audio.state !== "running" || !suonoAcceso()) return;
  const t = audio.currentTime;
  if (t < prossimoBip) return;
  prossimoBip = t + BIP_OGNI;
  const o = new OscillatorNode(audio, { type: "square", frequency: 1050 + 110 * Math.floor(Math.random() * 9) });
  const g = new GainNode(audio, { gain: 0 });
  g.gain.setValueAtTime(0, t);
  g.gain.linearRampToValueAtTime(1, t + 0.002);
  g.gain.setValueAtTime(1, t + 0.016);
  g.gain.linearRampToValueAtTime(0, t + 0.026);
  o.connect(g).connect(uscitaAudio);
  o.start(t);
  o.stop(t + 0.03);
}

// Tutto il testo subito.
function fretta() {
  if (!lento) return;
  const { nodi, penna, resto } = lento;
  lento = null;
  penna.remove();
  resto.remove();
  for (const { nodo, testo: t } of nodi) nodo.data = t;
  schermo.removeAttribute("aria-busy");
  scorri();
  cursorePoi();
}
if (TERMINALE) {
  // Nella pagina fra il testo e la riga di comando ci sono degli a capo, che sullo schermo
  // diventano uno spazio: qui il cursore deve stare attaccato al «>».
  for (const e of [$("riga"), comando]) if (e.previousSibling?.nodeType === Node.TEXT_NODE) e.previousSibling.remove();
  for (const e of ["keydown", "pointerup"]) document.addEventListener(e, svegliaAudio, true);
  // Il tasto che salta l'effetto, se è una lettera, finisce già nella riga di comando;
  // Invio a riga vuota e la risposta a «premi un tasto» invece si fermano qui.
  document.addEventListener("keydown", (e) => {
    if (!lento || ["Shift", "Control", "Alt", "AltGraph", "Meta"].includes(e.key)) return;
    fretta();
    if (attesa === "tasto" || (e.key === "Enter" && !comando.value && e.target === comando)) {
      e.preventDefault();
      e.stopPropagation();
    }
  }, true);
  schermo.addEventListener("click", (e) => { if (lento) { fretta(); if (attesa === "tasto") e.stopImmediatePropagation(); } }, true);
  comando.addEventListener("input", fretta);
}

// Il testo uscito dopo l'ultimo comando (serve al «clicca e vai»).
let uscita = "";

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
    uscita += s;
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

// Dopo ogni risposta si scorre in fondo, ma senza mai far uscire dall'alto
// l'inizio del testo nuovo: se è più lungo dello schermo (l'introduzione di
// Zork III) si resta sulla sua prima riga, e il resto si scorre leggendo.
let inizioNuovo = null;
function segnaInizio() {
  fretta();
  inizioNuovo = testo.appendChild(document.createElement("span"));
}
function scorri() {
  let y = 0;
  if (inizioNuovo && inizioNuovo.isConnected)
    y = inizioNuovo.getBoundingClientRect().top - schermo.getBoundingClientRect().top + schermo.scrollTop - 8;
  // Con l'immagine sopra il testo ha meno spazio: a inizio partita il titolo lo
  // riempirebbe tutto, meglio la descrizione del luogo.
  else if (vistaSopra() && testo.querySelector(".titolo-gioco")) y = schermo.scrollHeight;
  schermo.scrollTop = y;   // oltre il fondo ci pensa il browser a fermarsi
}
const vistaSopra = () => document.documentElement.classList.contains("vista-sopra");
const inFondo = () => { schermo.scrollTop = schermo.scrollHeight; };

function aggiornaSchermo() {
  fretta();
  if (w.lt_cleared()) testo.textContent = "";
  const daTitolare = titoloDaFare;
  if (daTitolare) titoloTerminale();
  const prima = testo.lastChild;
  if (daTitolare) rigaDiAvvio();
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
  if (lineaLenta()) rallenta(prima ? prima.nextSibling : testo.firstChild);
  scorri();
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
  localStorage.setItem(CHIAVE_ULTIMO, GIOCO);
  avviso("Salvataggio importato: scrivi CARICA per riprendere la partita.");
}

function avviso(msg) {
  stampa(`\n[${msg}]\n`, "cmd");
  schermo.scrollTop = schermo.scrollHeight;
  comando.focus();
}

// Un salvataggio vale solo per il gioco con cui è stato fatto. Quelli delle versioni
// pubblicate prima (elenco nel JSON, file da web/versioni.py) si riprendono con la
// loro versione. L'id è quello che confronta il motore: release, serie e checksum.
let corrente = "", versione = "", versioni = [], versioneCambiata = false;
const esa = (b) => Array.from(b, (c) => c.toString(16).padStart(2, "0")).join("");
const idVersione = (release, serie, somma) => `${release[0] * 256 + release[1]}-${utf8out.decode(serie)}-${esa(somma)}`;
const idStoria = (b) => idVersione(b.slice(2, 4), b.slice(18, 24), b.slice(28, 30));
function idSalvataggio(dati) {
  const v = new DataView(dati.buffer, dati.byteOffset, dati.byteLength);
  for (let p = 12; p + 8 <= dati.length;) {
    const len = v.getUint32(p + 4), b = dati.slice(p + 8, p + 8 + len);
    if (utf8out.decode(dati.slice(p, p + 4)) === "IFhd" && len >= 10) return idVersione(b.slice(0, 2), b.slice(2, 8), b.slice(8, 10));
    p += 8 + len + (len & 1);
  }
  return null;
}

// Passa a un'altra versione del gioco: con «dati» per riprendere quel salvataggio,
// senza per cominciare da capo.
async function cambiaVersione(id, dati) {
  const ripresa = riprendendo;   // manda() finisce prima di noi: ci si ricorda chi ha chiesto
  attesa = null;
  cammino = null;
  comando.disabled = true;
  let gioco;
  try {
    gioco = await prendiGioco(id === corrente ? GIOCO : `versioni/${GIOCO}/${id}`);
  } catch {
    // Senza rete: si resta dove si era.
    if (dati) {
      w.lt_complete_restore(0, 0);
      stampa("\n[Il salvataggio è di una versione precedente del gioco, che si scarica dalla rete: riprova quando sei collegato.]\n", "cmd");
    }
    gira();
    return;
  }
  accendi(gioco);
  if (dati) {
    // L'inizio della partita si fa scorrere di nascosto, fino al primo comando.
    for (let st, n = 0; (st = w.lt_run(5_000_000)) !== STATO.NEED_LINE && n < 50; n++) if (st === STATO.NEED_CHAR) w.lt_provide_char(10);
    uscita = leggiTesto(w.lt_output());
    w.lt_cleared();
    saltaIstruzioni();
    w.lt_provide_line(...scrivi(utf8in.encode("carica")));
  }
  riprendendo = ripresa;
  versioneCambiata = true;
  gira();
  riprendendo = versioneCambiata = false;
}

// ---- ciclo del gioco --------------------------------------------------------

// Aperto con #continua (il pulsante «Continua» del sito, continua.js): appena il
// gioco aspetta un comando si scrive CARICA al posto del giocatore. Il segno si
// toglie dall'indirizzo, così ricaricando la pagina si comincia da capo come sempre.
let continua = location.hash === "#continua" && !!localStorage.getItem(CHIAVE_SALVA);
if (location.hash === "#continua") history.replaceState(null, "", location.pathname + location.search);
let riprendendo = false;
function riprendi() {
  continua = false;
  segnaInizio();
  stampa("carica\n", "cmd");
  riprendendo = true;
  manda("carica");
  riprendendo = false;
}
// Il gioco risponde solo «Ok.»: al posto dell'inizio della partita si scrive dove
// si è. Un GUARDA automatico lo direbbe meglio, ma costerebbe una mossa.
function segnalaRipresa() {
  fretta();
  testo.textContent = "";
  stampa(`[Partita ripresa. Luogo: ${nomeOggetto(qui())}. Scrivi GUARDA per rileggere la descrizione.]\n\n`, "cmd");
}

function gira() {
  for (;;) {
    const st = w.lt_run(5_000_000);
    if (st === STATO.NEED_SAVE) {
      const dati = conMappa(leggiBuf(w.lt_save_len()));
      let ok = true;
      try { localStorage.setItem(CHIAVE_SALVA, aBase64(dati)); localStorage.setItem(CHIAVE_ULTIMO, GIOCO); } catch { ok = false; }
      w.lt_complete_save(ok ? 1 : 0);
      continue;
    }
    if (st === STATO.NEED_RESTORE) {
      const dati = salvataggio();
      const id = dati && idSalvataggio(dati);
      if (id && id !== versione && (id === corrente || versioni.includes(id))) { cambiaVersione(id, dati); return; }
      const ripresa = dati ? w.lt_complete_restore(...scrivi(dati)) : w.lt_complete_restore(0, 0);
      // La mappa di quel salvataggio (vuota se è stato fatto senza mappa).
      if (ripresa && mappa) mappa.importa(mappaDa(dati));
      if (ripresa) giaViste.clear();
      if (ripresa && riprendendo) segnalaRipresa();
      if (ripresa && versioneCambiata && versione !== corrente)
        stampa("[Il gioco è stato aggiornato dopo questo salvataggio: la partita continua con la versione di prima. RICOMINCIA passa a quella nuova.]\n\n", "cmd");
      continue;
    }
    const daCapo = w.lt_restarted();
    // Una partita nuova si comincia sempre con il gioco aggiornato.
    if (daCapo && versione !== corrente) { cambiaVersione(corrente, null); return; }
    if (daCapo) titoloDaFare = TERMINALE;
    if (daCapo && mappa) {
      giaViste.clear();
      mappa.azzera();
      partenza = 0;
    }
    aggiornaSchermo();
    switch (st) {
      case STATO.RUNNING:   // troppe istruzioni di fila: si lascia respirare la pagina
        setTimeout(gira, 0);
        return;
      case STATO.NEED_LINE:
        illustraTesto();   // prima della mappa, che dimentica l'ultimo comando
        aggiornaMappa();
        aggiornaIllustrazione();
        if (vistaSopra() || stretto.matches) scorri();   // comparendo o sparendo, l'immagine cambia lo spazio del testo
        attesa = "riga";
        comando.disabled = false;
        comando.focus({ preventScroll: true });
        cursorePoi();
        dopoIlPasso();
        if (continua) riprendi();
        return;
      case STATO.NEED_CHAR:
        cammino = null;
        attesa = "tasto";
        if (continua) { tasto(10); return; }   // l'introduzione di Zork III
        comando.disabled = false;
        // Sul touch non c'è un «tasto qualsiasi» comodo: un pulsante grande.
        $("b-avanti").hidden = !touch;
        if (!touch) comando.focus({ preventScroll: true });
        return;
      case STATO.QUIT:
        cammino = null;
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
  segnaInizio();
  w.lt_provide_char(codice);
  gira();
}
$("b-avanti").addEventListener("click", () => { if (attesa === "tasto") tasto(10); });

$("riga").addEventListener("submit", (e) => {
  e.preventDefault();
  if (attesa === "tasto") { tasto(10); return; }
  if (attesa !== "riga") return;
  cammino = null;
  const riga = comando.value;
  comando.value = "";
  attesa = null;
  segnaInizio();
  stampa(riga + "\n", "cmd");
  // SUGGERIMENTO apre il pannello: non arriva al gioco, che resta in attesa.
  if (aiuti.length && /^\s*(suggeriment[oi]|suggerisci|indizio|indizi|hints?)[.!?]*\s*$/i.test(riga)) {
    mostraAiuti(true);
    stampa("[I suggerimenti sono nel pannello" + (touch ? "" : " a destra") + ".]\n\n>", "cmd");
    attesa = "riga";
    return;
  }
  if (riga.trim() && storia[storia.length - 1] !== riga) {
    storia.push(riga);
    if (storia.length > 200) storia.shift();
    localStorage.setItem(CHIAVE_STORIA, JSON.stringify(storia));
  }
  posStoria = storia.length;
  manda(riga);
});

// La Grotta Colossale comincia con una domanda («Vuoi le istruzioni?»): a chi scrive
// subito CARICA, o arriva da «Continua», si risponde no di nascosto.
const CARICA = /^\s*(carica|caricare|ripristina|restore|resume)[.!]?\s*$/i;
function saltaIstruzioni() {
  if (!TERMINALE || !/istruzioni\?\s*>\s*$/.test(uscita)) return;
  w.lt_provide_line(...scrivi(utf8in.encode("no")));
  w.lt_run(5_000_000);
  w.lt_output_styled();
}

// Un comando al gioco, scritto o deciso dalla mappa.
function manda(riga) {
  ultimoComando = riga;
  partenza = qui();
  if (CARICA.test(riga)) saltaIstruzioni();
  uscita = "";
  w.lt_provide_line(...scrivi(utf8in.encode(riga)));
  gira();
}

// Il cursore di ogni macchina (forme e ritmi in stile.css), al posto di quello del
// browser. Tutti i caratteri sono larghi uguale: la posizione si conta in caratteri.
let maiuscole = false;
function cursore() {
  const c = $("cursore"), i = comando.selectionStart, v = comando.value;
  c.hidden = lento || comando.disabled || document.activeElement !== comando || i !== comando.selectionEnd;
  if (c.hidden) return;
  c.style.fontSize = getComputedStyle(comando).fontSize;
  c.style.top = `${comando.offsetTop + (comando.offsetHeight - c.offsetHeight) / 2}px`;
  c.style.left = `${comando.offsetLeft + i * c.getBoundingClientRect().width - comando.scrollLeft}px`;
  // In mezzo alla riga si vede la lettera che sta sotto, in negativo.
  c.textContent = v[i] || (document.body.className === "tema-spectrum" ? (maiuscole ? "C" : "L") : document.body.className === "tema-zx81" ? "L" : " ");
  for (const a of c.getAnimations()) a.currentTime = 0;   // mentre si scrive resta acceso
}
const cursorePoi = () => requestAnimationFrame(cursore);
for (const e of ["input", "focus", "blur", "select", "pointerup", "scroll"]) comando.addEventListener(e, cursorePoi);
for (const e of ["keydown", "keyup"]) comando.addEventListener(e, (ev) => {
  maiuscole = !!ev.getModifierState && ev.getModifierState("CapsLock");
  if (e === "keydown" || ev.key === "CapsLock") cursorePoi();
});
document.addEventListener("selectionchange", cursorePoi);
new ResizeObserver(cursorePoi).observe(schermo);

// Appena si scrive (o si richiama un comando con le frecce) si torna alla riga.
comando.addEventListener("input", inFondo);
comando.addEventListener("keydown", (e) => {
  if (e.key === "ArrowUp" || e.key === "ArrowDown") inFondo();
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
    document.documentElement.classList.toggle("tastiera", touch && visualViewport.height < 520);
    if (document.activeElement === comando) scrollTo(0, 0);
    if (touch) inFondo(); else scorri();
  };
  visualViewport.addEventListener("resize", adatta);
  adatta();
}

$("file-carica").addEventListener("change", (e) => {
  if (e.target.files[0]) importa(e.target.files[0]);
  e.target.value = "";
});

const CHIAVE_MAPPA_APERTA = TERMINALE ? `lanterna:${GIOCO}:mappa-aperta` : "lanterna:mappa-aperta";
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

// ---- «clicca e vai» ----------------------------------------------------------
// Un clic su un luogo della mappa ci porta: si mandano al gioco, uno alla volta,
// i comandi già usati per fare quella strada; se non basta, si prova a tornare
// indietro nella direzione opposta, dicendolo. Contano come mosse normali. Ci si
// ferma se il passaggio è chiuso, se si finisce altrove, al buio, se il gioco
// scrive qualcosa di mai visto in quel luogo, o se si preme un tasto.
const CAMMINO = ["zork1", "zork2", "zork3", "colossal"].includes(GIOCO);
const PASSO_MS = 400;
let cammino = null;      // { passi, fatti } mentre si cammina
let scelto = 0;          // sul touch: il luogo toccato, in attesa di «Vai»

const mosse = (n) => n === 1 ? "1 mossa" : `${n} mosse`;
// Solo dal prompt normale, a inizio riga: a «Vuoi ricominciare? (S per sì): >»
// un «s» per sud varrebbe come sì.
// Nella Grotta Colossale il > va a capo anche dopo una domanda: lì conta il punto interrogativo.
const alPrompt = () => attesa === "riga" && /(^|\n)>\s*$/.test(uscita) && !(TERMINALE && /\?\s*>\s*$/.test(uscita));

function piedeMappa(info, vai = false) {
  $("m-info").textContent = info || (touch ? "Tocca" : "Clicca") + " un luogo per andarci.";
  $("b-vai").hidden = !vai;
  $("b-ferma").hidden = !cammino;
}

// La strada verso un luogo: evidenziata sulla mappa e raccontata sotto.
// Sopra un rombo si leggono solo gli oggetti di quel rombo.
function mostraStrada(a, rombo = null) {
  const passi = a && a !== qui() ? mappa.strada(a) : null;
  mappa.evidenzia(passi || []);
  const forse = !passi ? "" : passi.some((p) => p.chiuso) ? ", ma l'ultima volta non si passava"
    : passi.some((p) => p.ritorno) ? ", ritorno mai provato" : "";
  // La strada ci sarebbe, ma passa dove il cammino non va da solo (il lago).
  const pericolo = a && !passi ? mappa.pericolo(a) : 0;
  const no = !pericolo ? "da qui non conosci la strada." : pericolo === a ? "è un posto rischioso, lì vai tu."
    : `la strada passa da «${nomeOggetto(pericolo)}», lì vai tu.`;
  const cose = a ? (rombo || mappa.oggettiIn(a)).map(nomeOggetto).join(", ") : "";
  if (rombo) { piedeMappa(`${nomeOggetto(a)}: qui hai visto ${cose}.`, !!passi && touch); return passi; }
  piedeMappa(!a ? "" : (a === qui() ? "Sei qui." : passi ? `${nomeOggetto(a)}: ${mosse(passi.length)}${forse}.`
    : `${nomeOggetto(a)}: ${no}`) + (cose ? ` Oggetti visti: ${cose}.` : ""), !!passi && touch);
  return passi;
}

function vaiA(a) {
  if (!alPrompt()) return;
  const passi = mostraStrada(a);
  scelto = 0;
  if (!passi) return;
  // Al buio pesto ogni passo può essere l'ultimo: quello lo decide il giocatore.
  if (alBuio()) {
    piedeMappa("Al buio non ci vado: prima fai luce.");
    return;
  }
  // Sul telefono la mappa copre il testo: si chiude, per vedere cosa succede.
  if (matchMedia("(max-width: 800px)").matches) mostraMappa(false, false);
  // Copia: la mappa può cambiare i suoi passaggi mentre si cammina.
  cammino = { passi: passi.map((p) => ({ ...p })), fatti: 0 };
  passo();
}

function passo() {
  if (!cammino || !alPrompt()) { cammino = null; mostraStrada(0); return; }
  const { passi, fatti } = cammino;
  piedeMappa(`Verso ${nomeOggetto(passi[passi.length - 1].a)}: ${fatti + 1} di ${passi.length}`);
  attesa = null;
  segnaInizio();
  stampa(passi[fatti].via + "\n", "cmd");
  manda(passi[fatti].via);
}

// Dopo ogni risposta del gioco: si continua a camminare, o ci si ferma.
function dopoIlPasso() {
  if (!CAMMINO || !mappa) return;
  // Nella Grotta Colossale la descrizione di un luogo («Sei nella valle.») cambia fra la
  // prima visita e le altre: non è una novità.
  const nuovo = mappa.novita(TERMINALE ? uscita.replace(/^Sei .*$/gm, "") : uscita);
  scelto = 0;
  if (!cammino) { mostraStrada(0); return; }
  const p = cammino.passi[cammino.fatti++];
  const arrivato = cammino.fatti === cammino.passi.length;
  let perche = "";
  if (!alPrompt()) { cammino = null; mostraStrada(0); return; }
  if (qui() !== p.a && (p.ritorno || qui() === p.da)) mappa.segnaChiuso(p);
  if (qui() === p.da) perche = p.ritorno ? "di qui non si torna indietro" : "di qui non si passa più";
  else if (qui() !== p.a) perche = p.ritorno ? "tornando indietro si finisce altrove" : "non è il posto che mi aspettavo";
  else if (!arrivato && alBuio()) perche = "è buio";
  else if (!arrivato && nuovo) perche = "qui c'è qualcosa di nuovo";
  if (perche || arrivato) { ferma(perche); return; }
  const questo = cammino;
  setTimeout(() => { if (cammino === questo) passo(); }, PASSO_MS);
}

function ferma(perche) {
  if (!cammino) return;
  cammino = null;
  mostraStrada(0);
  if (!perche) return;
  fretta();
  // Il «>» già stampato si sposta sotto l'avviso.
  const ultimo = testo.lastChild;
  ultimo.textContent = ultimo.textContent.replace(/>\s*$/, "");
  stampa(`[Mi fermo: ${perche}.]\n\n`, "cmd");
  stampa(">");
  scorri();
}

if (CAMMINO) {
  const luogo = (e) => Number(e.target.closest("[data-luogo]")?.dataset.luogo || 0);
  const rombo = (e) => e.target.dataset.oggetti?.split(" ").map(Number) || null;
  const area = $("mappa");
  area.classList.add("m-cliccabile");
  $("m-piede").hidden = false;
  piedeMappa("");
  area.addEventListener("pointerover", (e) => {
    if (e.pointerType === "mouse" && !cammino && mappa) mostraStrada(luogo(e), rombo(e));
  });
  area.addEventListener("pointerleave", (e) => {
    if (e.pointerType === "mouse" && !cammino && mappa) mostraStrada(0);
  });
  area.addEventListener("click", (e) => {
    const a = luogo(e);
    if (!mappa || !w) return;
    if (cammino) { ferma("come vuoi tu"); return; }
    // Col dito non c'è il passaggio del mouse: il primo tocco mostra la strada,
    // e si parte con «Vai», così un tocco sbagliato non costa mosse.
    if (touch) { scelto = mostraStrada(a, rombo(e)) ? a : 0; return; }
    if (a) vaiA(a);
    comando.focus({ preventScroll: true });
  });
  $("b-vai").addEventListener("click", () => { if (scelto) vaiA(scelto); });
  $("b-ferma").addEventListener("click", () => { ferma("come vuoi tu"); comando.focus({ preventScroll: true }); });
  // Qualunque tasto ferma il cammino; se è una lettera, finisce nella riga.
  document.addEventListener("keydown", (e) => { if (cammino && !e.ctrlKey && !e.altKey && !e.metaKey) ferma("come vuoi tu"); }, true);
}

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
// L'immagine di adesso: { a: luogo, buio, nome }. Al buio pesto è _buio (nero, due
// occhi); un luogo senza illustrazione ha nome null.
function immagineOra() {
  const attiva = illustrazioni && grafica() && w;
  const a = attiva ? qui() : 0;
  const buio = attiva && globaleLuce >= 0 && w.lt_global(globaleLuce) === 0;
  const v = (varianti[a] || []).find(varianteAttiva);
  return { a, buio, nome: attiva && !buio ? (v ? v[1] : illustrazioni[a]) : null };
}
const fileImmagine = (nome) => `illustrazioni/${nome}-${TEMI_MONO.includes(document.body.className) ? "mono" : "colore"}.webp`;
const altImmagine = (a, buio) => (buio ? "Buio pesto: due occhi ti fissano" : `Illustrazione: ${nomeOggetto(a)}`);

// Sul telefono l'immagine sta dentro il testo, sotto il nome del luogo, e scorre via
// con il resto: la prima volta che la si vede (anche quando il luogo cambia, come
// la porta che si apre) e quando si scrive GUARDA.
const stretto = matchMedia("(max-width: 800px)");
const giaViste = new Set();
function illustraTesto() {
  if (!stretto.matches) return;
  const { a, buio, nome: n } = immagineOra();
  const nome = buio ? "_buio" : n;
  if (!nome) return;
  const guarda = /^\s*(guarda|guardare|look|l)[.!]?\s*$/i.test(ultimoComando || "");
  if (giaViste.has(nome) && !guarda) return;
  giaViste.add(nome);
  const img = Object.assign(document.createElement("img"), {
    className: "ill-testo", src: fileImmagine(nome), alt: altImmagine(a, buio), width: 320, height: 180,
  });
  img.dataset.nome = nome;
  img.classList.toggle("mono", TEMI_MONO.includes(document.body.className));
  img.addEventListener("error", () => img.remove());   // senza connessione resta il testo
  // Sotto il nome del luogo, se il gioco l'ha appena scritto; se no sotto il comando.
  const nuovo = (el) => !inizioNuovo || !inizioNuovo.isConnected ||
    inizioNuovo.compareDocumentPosition(el) & Node.DOCUMENT_POSITION_FOLLOWING;
  const luogo = nomeOggetto(a);
  const dopo = [...testo.querySelectorAll(".s-gr")].filter((el) => nuovo(el) && el.textContent.trim().startsWith(luogo)).pop()
    || [...testo.querySelectorAll(".cmd")].filter(nuovo).pop();
  if (!dopo) return;
  // L'immagine è un blocco e va a capo da sola: se la riga continua («, nella
  // barca») la si lascia finire, poi si toglie l'a capo di troppo.
  const t = dopo.nextSibling;
  if (dopo.textContent.endsWith("\n") || !t || t.nodeType !== Node.TEXT_NODE || !t.data.includes("\n")) { dopo.after(img); return; }
  const resto = t.splitText(t.data.indexOf("\n"));
  resto.data = resto.data.slice(1);
  resto.before(img);
}

function aggiornaIllustrazione() {
  const fig = $("illustrazione"), img = $("img-luogo");
  const { a, buio, nome } = immagineOra();
  fig.hidden = !(buio || nome);
  fig.classList.toggle("buio", !!buio);
  ridimensionaIllustrazione();
  if (!buio && !nome) { img.removeAttribute("src"); img.alt = ""; ingrandisci(false); return; }
  const mono = TEMI_MONO.includes(document.body.className);
  img.classList.toggle("mono", mono);
  for (const i of testo.querySelectorAll(".ill-testo")) {   // il tema può essere cambiato
    i.classList.toggle("mono", mono);
    if (i.getAttribute("src") !== fileImmagine(i.dataset.nome)) i.src = fileImmagine(i.dataset.nome);
  }
  const src = fileImmagine(buio ? "_buio" : nome);
  if (img.getAttribute("src") !== src) img.setAttribute("src", src);
  img.alt = altImmagine(a, buio);
  if (!$("ingrandita").hidden) ingrandisci(true);   // il tema o il luogo sono cambiati
}
// Dove stanno: «accanto» al testo (sopra la mappa), «sopra» il testo e più grandi,
// o «no». Si sceglie dal menu Grafica (creato più sotto, con gli altri).
const CHIAVE_VISTA = "lanterna:vista";
const vociVista = [...document.querySelectorAll("#menu-grafica [data-vista]")];
let mappaDaRiaprire = false;
function applicaVista(v, scelta = false) {
  if (v !== "sopra" && v !== "no") v = "accanto";
  document.documentElement.classList.toggle("vista-sopra", v === "sopra");
  document.documentElement.classList.toggle("senza-grafica", v === "no");
  // Sul telefono le voci sono due sole: nel testo (la prima) o nascoste.
  const voce = v !== "no" && stretto.matches ? "accanto" : v;
  for (const b of vociVista) b.setAttribute("aria-checked", b.dataset.vista === voce);
  if (scelta) {
    localStorage.setItem(CHIAVE_GRAFICA, v === "no" ? "0" : "1");
    if (v !== "no") localStorage.setItem(CHIAVE_VISTA, v);
    // Con l'immagine grande la mappa si chiude, per lasciare spazio al testo (si
    // riapre dal suo pulsante); tornando indietro ricompare.
    if (v === "sopra" && !$("pannello-mappa").hidden) { mostraMappa(false, false); mappaDaRiaprire = true; }
    else if (v !== "sopra" && mappaDaRiaprire) { mostraMappa(true, false); mappaDaRiaprire = false; }
  }
  aggiornaIllustrazione();
  if (scelta) { inFondo(); comando.focus(); }
}
// Dimensione: un multiplo intero di 320x180 (pixel tutti uguali) quando ci
// sta almeno il 2x; altrimenti la scala che riempie lo spazio, anche non intera.
// Se sotto c'è la mappa o i suggerimenti, l'immagine ne usa al massimo il 40%
// dell'altezza: la mappa conta di più. Da sola, tutta la colonna.
const ILL_L = 320, ILL_A = 180;
function ridimensionaIllustrazione() {
  const col = $("colonna"), fig = $("illustrazione"), img = $("img-luogo");
  if (fig.hidden) return;
  if (vistaSopra()) {
    // Il 60% dell'altezza, anche a scala non intera: qui conta la grandezza.
    const c = $("centro");
    img.style.width = `${Math.max(1, Math.floor(Math.min((c.clientWidth - 28) / ILL_L, (c.clientHeight * 0.6 - 28) / ILL_A) * ILL_L))}px`;
    return;
  }
  if (!col.clientWidth) return;
  const sotto = !$("pannello-mappa").hidden || !$("pannello-aiuti").hidden;
  scalaImmagine(img, col.clientWidth - 28, col.clientHeight * (sotto ? 0.4 : 1) - 28);
}
function scalaImmagine(img, larghezza, altezza) {
  const s = Math.min(larghezza / ILL_L, altezza / ILL_A);
  img.style.width = `${Math.max(1, s >= 2 ? Math.floor(s) * ILL_L : Math.floor(s * ILL_L))}px`;
}
const osservaSpazio = new ResizeObserver(ridimensionaIllustrazione);
osservaSpazio.observe($("colonna"));
osservaSpazio.observe($("centro"));

// Clic sull'immagine: a tutta finestra. Un altro clic o un tasto e si torna al
// gioco; una lettera finisce già nella riga di comando.
function ingrandisci(si) {
  const g = $("ingrandita"), img = $("img-luogo"), grande = $("img-grande");
  if (!si) {
    if (g.hidden) return;
    g.hidden = true;
    comando.focus({ preventScroll: true });
    return;
  }
  grande.src = img.getAttribute("src");
  grande.alt = img.alt;
  grande.className = img.className;
  $("nome-grande").textContent = $("illustrazione").classList.contains("buio") ? "Buio pesto" : nomeOggetto(qui());
  g.hidden = false;
  scalaImmagine(grande, innerWidth - 32, innerHeight - 62);   // 62: la riga sotto e un po' d'aria
  g.focus({ preventScroll: true });
}
$("img-luogo").addEventListener("click", () => ingrandisci(true));
$("img-luogo").addEventListener("keydown", (e) => {
  if (e.key === "Enter" || e.key === " ") { e.preventDefault(); e.stopPropagation(); ingrandisci(true); }
});
$("ingrandita").addEventListener("click", () => ingrandisci(false));
$("ingrandita").addEventListener("keydown", (e) => {
  if (["Shift", "Control", "Alt", "AltGraph", "Meta"].includes(e.key) || e.ctrlKey || e.metaKey) return;
  // Invio, Esc e simili servono solo a chiudere; le lettere no, a meno che il
  // gioco aspetti un tasto: quello lo si preme dopo, vedendo il testo.
  if (e.key.length > 1 && !/^F\d/.test(e.key) || e.key === " " || attesa === "tasto") {
    e.preventDefault(); e.stopPropagation();
  }
  ingrandisci(false);
});
addEventListener("resize", () => { if (!$("ingrandita").hidden) ingrandisci(true); });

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

// Nello stile «Terminale» i temi sono gli schermi di allora, più le voci per il testo
// lento, il suono e il tutto maiuscolo (come usciva dai primi terminali).
const CHIAVE_MAIUSCOLO = `lanterna:${GIOCO}:maiuscolo`;
const OPZIONI = {};   // id del pulsante → { chiave, acceso() }
function applicaOpzioni() {
  for (const [id, o] of Object.entries(OPZIONI)) $(id).setAttribute("aria-checked", o.acceso());
  document.documentElement.classList.toggle("maiuscolo", TERMINALE && localStorage.getItem(CHIAVE_MAIUSCOLO) === "1");
}
if (TERMINALE) {
  const elenco = $("menu-tema");
  const voce = (nome, ruolo, dati) => {
    const v = Object.assign(document.createElement("button"), { type: "button", textContent: nome });
    v.setAttribute("role", ruolo);
    Object.assign(v, dati);
    elenco.append(v);
    return v;
  };
  elenco.textContent = "";
  for (const [tema, nome] of [["vt100", "VT100"], ["fosforo", "Fosforo verde"], ["ambra", "Ambra"], ["zx81", "ZX81"]])
    voce(nome, "menuitemradio").dataset.tema = `tema-${tema}`;
  elenco.append(document.createElement("hr"));
  if (!fermo.matches) {
    voce("Testo lento", "menuitemcheckbox", { id: "b-lento" });
    voce("Suono", "menuitemcheckbox", { id: "b-suono" });
    OPZIONI["b-lento"] = { chiave: CHIAVE_LENTO, acceso: lineaLenta };
    OPZIONI["b-suono"] = { chiave: CHIAVE_SUONO, acceso: () => suonoAcceso() && lineaLenta() };
  }
  voce("Tutto maiuscolo", "menuitemcheckbox", { id: "b-maiuscolo" });
  OPZIONI["b-maiuscolo"] = { chiave: CHIAVE_MAIUSCOLO, acceso: () => localStorage.getItem(CHIAVE_MAIUSCOLO) === "1" };
  applicaOpzioni();
}
const vociTema = [...document.querySelectorAll("#menu-tema [data-tema]")];
function applicaTema(t) {
  // Un tema salvato che non esiste più (es. il vecchio VIC-20) torna al predefinito.
  if (!vociTema.some((v) => v.dataset.tema === t)) t = TEMA_BASE;
  document.body.className = t;
  for (const v of vociTema) v.setAttribute("aria-checked", v.dataset.tema === t);
  localStorage.setItem(CHIAVE_TEMA, t);
  cursorePoi();
  aggiornaIllustrazione();
}
creaMenu($("b-tema"), $("menu-tema"), (v) => {
  if (v.dataset.tema) { applicaTema(v.dataset.tema); return; }
  const o = OPZIONI[v.id], si = !o.acceso();
  localStorage.setItem(o.chiave, si ? "1" : "0");
  // Il suono accompagna il testo lento: chi lo accende vuole anche quello.
  if (v.id === "b-suono" && si) localStorage.setItem(CHIAVE_LENTO, "1");
  applicaOpzioni();
  svegliaAudio();
  fretta();
});
creaMenu($("b-grafica"), $("menu-grafica"), (v) => applicaVista(v.dataset.vista, true));
const vistaScelta = () => applicaVista(grafica() ? localStorage.getItem(CHIAVE_VISTA) : "no");
vistaScelta();
stretto.addEventListener("change", vistaScelta);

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
applicaTema(params.get("tema") ? `tema-${params.get("tema")}` : localStorage.getItem(CHIAVE_TEMA) || TEMA_BASE);

// ---- avvio --------------------------------------------------------------------

// Un gioco (o una sua versione vecchia): il file e i dati per mappa e illustrazioni.
async function prendiGioco(nome) {
  const [story, info] = await Promise.all([
    fetch(`giochi/${nome}.z5`).then((r) => {
      if (!r.ok) throw new Error(`gioco «${GIOCO}» non trovato`);
      return r.arrayBuffer();
    }),
    fetch(`giochi/${nome}.json`).then((r) => r.json()).catch(() => ({})),   // senza dati, niente mappa
  ]);
  return { story: new Uint8Array(story), info };
}

// Mette in funzione un gioco preso con prendiGioco.
function accendi({ story, info }) {
  if (Number.isInteger(info.here)) {
    globaleQui = info.here;
    if (Number.isInteger(info.lit)) globaleLuce = info.lit;
    luogoBuio = info.buio || 0;
    lume = info.lume || null;
    mappa = creaMappa($("mappa"), info.stanze, "pietra", info.zone, info.evita);
    if (info.attr) { io = info.io; attr = info.attr; }
    aiuti = Array.isArray(info.aiuti) ? info.aiuti : [];
    if (info.illustrazioni && Object.keys(info.illustrazioni).length) {
      illustrazioni = info.illustrazioni;
      varianti = info.varianti || {};
    }
  }
  giaViste.clear();
  titoloDaFare = TERMINALE;
  partenza = 0;
  ultimoComando = null;
  versione = idStoria(story);
  const err = w.lt_new(...scrivi(story), crypto.getRandomValues(new Uint32Array(1))[0]);
  if (err) throw new Error(leggiTesto(err));
}

async function avvia() {
  comando.disabled = true;
  try {
    const [modulo, gioco] = await Promise.all([
      WebAssembly.instantiateStreaming
        ? WebAssembly.instantiateStreaming(fetch("lanterna.wasm"), {})
            .catch(async () => WebAssembly.instantiate(await (await fetch("lanterna.wasm")).arrayBuffer(), {}))
        : fetch("lanterna.wasm").then((r) => r.arrayBuffer()).then((b) => WebAssembly.instantiate(b, {})),
      prendiGioco(GIOCO),
    ]);
    w = modulo.instance.exports;
    accendi(gioco);
    corrente = versione;
    versioni = gioco.info.versioni || [];
    // Prima la mappa restava nel browser fra una visita e l'altra: ora
    // vale per la partita, e quella vecchia non serve più.
    localStorage.removeItem(`lanterna:${GIOCO}:mappa`);
    if (mappa) {
      $("b-mappa").hidden = false;
      $("b-aiuti").hidden = !aiuti.length;
      $("b-grafica").hidden = !illustrazioni;
      // Su desktop la mappa parte aperta, finché non la si chiude; sul
      // telefono copre lo schermo, quindi solo se l'ultima volta era aperta.
      const aperta = localStorage.getItem(CHIAVE_MAPPA_APERTA);
      if (aperta === "1" || (aperta === null && !TERMINALE && matchMedia("(min-width: 801px)").matches)) mostraMappa(true);
    }
    // Se la partita salvata è di una versione vecchia la si scarica già ora: così
    // il service worker la tiene, e si riprende anche senza rete.
    const salvata = salvataggio(), id = salvata && idSalvataggio(salvata);
    if (id && versioni.includes(id)) prendiGioco(`versioni/${GIOCO}/${id}`).catch(() => {});
    gira();
  } catch (e) {
    stampa(`[Impossibile avviare il gioco: ${e.message}]\n`, "cmd");
  }
}
avvia();
