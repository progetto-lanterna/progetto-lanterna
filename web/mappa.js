// Progetto Lanterna: mappa automatica.
//
// Dopo ogni comando il frontend dice alla mappa da quale luogo si è partiti,
// dove si è arrivati (numeri degli oggetti della Z-machine, dalla variabile
// globale HERE) e con quale comando. Se il comando è una direzione, i due
// luoghi si collegano e il nuovo luogo si piazza nella casella in quella
// direzione; per su/giù/dentro/fuori e per gli altri comandi che spostano
// (entra nella finestra, prega...) il luogo va nella casella libera più
// vicina, con il collegamento tratteggiato e un'etichetta.
//
// La mappa mostra solo ciò che si è visto: niente anticipazioni. Vale per la
// partita in corso: parte vuota, e si salva e si riprende insieme alla partita
// (il frontend la mette nel salvataggio, vedi esporta/importa).

"use strict";

// Direzioni: parole italiane e inglesi → [sigla, dx, dy] (null = senza posizione).
const DIREZIONI = {};
for (const [sigla, dx, dy, parole] of [
  ["N", 0, -1, "n nord north"],
  ["S", 0, 1, "s sud south"],
  ["E", 1, 0, "e est east"],
  ["O", -1, 0, "o w ovest west"],
  ["NE", 1, -1, "ne nordest nord-est northeast"],
  ["NO", -1, -1, "no nw nordovest nord-ovest northwest"],
  ["SE", 1, 1, "se sudest sud-est southeast"],
  ["SO", -1, 1, "so sw sudovest sud-ovest southwest"],
  ["su", null, null, "u su sali salire alto sopra up"],
  ["giù", null, null, "d giu scendi scendere basso sotto down"],
  ["dentro", null, null, "in dentro entra entrare enter"],
  ["fuori", null, null, "out fuori esci uscire exit"],
]) {
  for (const p of parole.split(" ")) DIREZIONI[p] = { sigla, dx, dy };
}

// Comandi che cambiano luogo senza un vero passaggio: niente collegamento.
const META = /^(carica|caricare|restore|ricomincia|ricominciare|restart|annulla|undo)\b/;
const ANCORA = /^(g|again|ancora|di nuovo|rifai)$/;

function normalizza(cmd) {
  return cmd.toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "")
    .replace(/[.!?]+$/, "").replace(/\s+/g, " ").trim();
}

// La direzione di un comando come «nord», «vai a nord», «go north», «sali».
function direzione(cmd) {
  const c = normalizza(cmd)
    .replace(/^(vai|va|andare|vado|cammina|corri|go|walk|run)\s+/, "")
    .replace(/^(a|ad|verso|to|in direzione)\s+/, "");
  return DIREZIONI[c] || null;
}

// Lo spostamento sulla griglia per ogni direzione cardinale.
const PASSO = {};
for (const d of Object.values(DIREZIONI)) if (d.dx !== null) PASSO[d.sigla] = [d.dx, d.dy];

const CELLA_X = 170, CELLA_Y = 84, BOX_W = 144, BOX_H = 52;

// fisse: posizioni decise per il gioco ({numero: [x, y]}, da web/mappe/);
// i luoghi che non ci sono si piazzano da soli.
// stile: "" per i riquadri di Zork I; "ombra" per riquadri squadrati con
// un'ombra piena spostata, come i menu del sito (Zork II).
function creaMappa(svg, fisse = {}, stile = "") {
  svg.classList.toggle("m-ombra", stile === "ombra");
  const vuota = () => ({ stanze: {}, passaggi: [], qui: 0 });
  let dati = vuota();
  let comandoPrec = "";
  // Una casella è occupata anche se è il posto fisso di un luogo non ancora visto.
  const postiFissi = new Set(Object.values(fisse).map(([x, y]) => x + "," + y));
  const occupata = (x, y) => postiFissi.has(x + "," + y) ||
    Object.values(dati.stanze).some((s) => s.x === x && s.y === y);

  // La casella libera più vicina a (x, y), cercando ad anelli.
  function libera(x, y) {
    if (!occupata(x, y)) return [x, y];
    for (let r = 1; r < 50; r++) {
      const cand = [];
      for (let dx = -r; dx <= r; dx++)
        for (let dy = -r; dy <= r; dy++)
          if (Math.max(Math.abs(dx), Math.abs(dy)) === r && !occupata(x + dx, y + dy))
            cand.push([x + dx, y + dy, Math.hypot(dx, dy)]);
      if (cand.length) {
        cand.sort((a, b) => a[2] - b[2]);
        return [cand[0][0], cand[0][1]];
      }
    }
    return [x, y];
  }

  // Da chiamare dopo ogni comando (cmd = null all'inizio della partita).
  function mossa(cmd, da, a, nome) {
    if (!a) return;
    let c = cmd ? normalizza(cmd) : "";
    if (ANCORA.test(c)) c = comandoPrec;
    if (c) comandoPrec = c;
    const dir = c ? direzione(c) : null;

    if (!dati.stanze[a]) {
      let x = 0, y = 0;
      const p = dati.stanze[da];
      if (fisse[a]) {
        [x, y] = fisse[a];
      } else if (p) {
        [x, y] = dir && dir.dx !== null ? libera(p.x + dir.dx, p.y + dir.dy) : libera(p.x + 1, p.y);
      } else if (Object.keys(dati.stanze).length) {
        const q = dati.stanze[dati.qui];
        [x, y] = q ? libera(q.x + 1, q.y) : libera(0, 0);
      }
      dati.stanze[a] = { nome, x, y };
    } else if (nome) {
      dati.stanze[a].nome = nome;
    }

    // Comandi in sequenza («n. e. s») o meta-comandi: nessun collegamento sicuro.
    const sequenza = /[.,]| poi | then /.test(c);
    if (da && da !== a && dati.stanze[da] && c && !META.test(c) && !sequenza) {
      const etichetta = dir ? dir.sigla : c.split(" ")[0];
      // Si registra ogni verso: in Zork tornare indietro non sempre vuol dire
      // andare nella direzione opposta.
      const esiste = dati.passaggi.some((p) => p.da === da && p.a === a);
      if (!esiste) dati.passaggi.push({ da, a, dir: etichetta });
    }
    dati.qui = a;
    disegna();
  }

  // Testo su più righe (al massimo 3) per stare nel riquadro.
  function righe(nome) {
    const out = [];
    let r = "";
    for (const p of nome.split(" ")) {
      if (r && (r + " " + p).length > 17) { out.push(r); r = p; } else r = r ? r + " " + p : p;
    }
    if (r) out.push(r);
    return out.slice(0, 3);
  }

  const NS = "http://www.w3.org/2000/svg";
  function el(nome, attr, padre) {
    const e = document.createElementNS(NS, nome);
    for (const [k, v] of Object.entries(attr)) e.setAttribute(k, v);
    padre.appendChild(e);
    return e;
  }

  function disegna() {
    svg.textContent = "";
    const stanze = Object.entries(dati.stanze);
    if (!stanze.length) {
      svg.setAttribute("viewBox", "0 0 300 60");
      svg.setAttribute("width", 300); svg.setAttribute("height", 60);
      el("text", { x: 10, y: 35, class: "m-vuota" }, svg).textContent = "La mappa si disegna mentre esplori.";
      return;
    }
    const xs = stanze.map(([, s]) => s.x), ys = stanze.map(([, s]) => s.y);
    const minX = Math.min(...xs), minY = Math.min(...ys);
    const larg = (Math.max(...xs) - minX + 1) * CELLA_X, alt = (Math.max(...ys) - minY + 1) * CELLA_Y;
    svg.setAttribute("viewBox", `0 0 ${larg} ${alt}`);
    svg.setAttribute("width", larg); svg.setAttribute("height", alt);
    const cx = (s) => (s.x - minX) * CELLA_X + CELLA_X / 2;
    const cy = (s) => (s.y - minY) * CELLA_Y + CELLA_Y / 2;

    // La linea fra due luoghi: dritta, oppure curva se passerebbe sotto un
    // altro riquadro (si prova da una parte e dall'altra, sempre più larga).
    const dentroUnAltro = (x, y, a, b) => stanze.some(([, s]) => s !== a && s !== b &&
      Math.abs(x - cx(s)) < BOX_W / 2 + 4 && Math.abs(y - cy(s)) < BOX_H / 2 + 4);
    function percorso(a, b) {
      const x1 = cx(a), y1 = cy(a), x2 = cx(b), y2 = cy(b);
      const lun = Math.hypot(x2 - x1, y2 - y1) || 1;
      const nx = -(y2 - y1) / lun, ny = (x2 - x1) / lun;
      for (const off of [0, 0.5, -0.5, 1, -1, 1.6, -1.6]) {
        const qx = (x1 + x2) / 2 + nx * off * CELLA_Y, qy = (y1 + y2) / 2 + ny * off * CELLA_Y;
        const punto = (t) => [(1 - t) ** 2 * x1 + 2 * (1 - t) * t * qx + t * t * x2,
                              (1 - t) ** 2 * y1 + 2 * (1 - t) * t * qy + t * t * y2];
        let libero = true;
        for (let i = 1; i < 40 && libero; i++) libero = !dentroUnAltro(...punto(i / 40), a, b);
        if (libero || off === -1.6) {
          return { punto: libero ? punto : (t) => [x1 + (x2 - x1) * t, y1 + (y2 - y1) * t],
                   d: libero && off ? `M${x1} ${y1} Q${qx} ${qy} ${x2} ${y2}` : `M${x1} ${y1} L${x2} ${y2}` };
        }
      }
    }

    const gl = el("g", { class: "m-passaggi" }, svg);
    const etichette = [];
    // Un passaggio è «giusto» se il disegno corrisponde alla direzione presa:
    // linea continua, senza etichetta. Altrimenti linea tratteggiata e la
    // direzione scritta accanto al luogo di partenza, per ogni verso percorso.
    const giusto = (p, a, b) => {
      const d = PASSO[p.dir];
      return !!d && b.x - a.x === d[0] && b.y - a.y === d[1];
    };
    const coppie = new Map();
    for (const p of dati.passaggi) {
      if (!dati.stanze[p.da] || !dati.stanze[p.a] || p.da === p.a) continue;
      const k = Math.min(p.da, p.a) + "-" + Math.max(p.da, p.a);
      if (!coppie.has(k)) coppie.set(k, []);
      coppie.get(k).push(p);
    }
    // Un moncone di linea che esce dal riquadro di s verso (tx, ty), con
    // l'etichetta in fondo: per i passaggi fra luoghi lontani sulla mappa
    // (la botola fra soggiorno e cantina), invece di una lunga diagonale.
    function moncone(s, tx, ty, testo) {
      const x0 = cx(s), y0 = cy(s);
      const lun = Math.hypot(tx - x0, ty - y0) || 1;
      const ux = (tx - x0) / lun, uy = (ty - y0) / lun;
      const bordo = Math.min(ux ? BOX_W / 2 / Math.abs(ux) : Infinity, uy ? BOX_H / 2 / Math.abs(uy) : Infinity);
      const x1 = x0 + ux * bordo, y1 = y0 + uy * bordo;
      const x2 = x0 + ux * (bordo + 22), y2 = y0 + uy * (bordo + 22);
      el("path", { d: `M${x1} ${y1} L${x2} ${y2}`, class: "m-trat" }, gl);
      etichette.push([x0 + ux * (bordo + 34), y0 + uy * (bordo + 34) + 4, testo]);
    }
    const breve = (n) => (n || "?").length > 16 ? n.slice(0, 15) + "…" : (n || "?");
    for (const lista of coppie.values()) {
      const a = dati.stanze[lista[0].da], b = dati.stanze[lista[0].a];
      const tutti = lista.every((p) => p.da === lista[0].da ? giusto(p, a, b) : giusto(p, b, a));
      if (!tutti && Math.max(Math.abs(a.x - b.x), Math.abs(a.y - b.y)) > 2) {
        const dir = (da) => lista.filter((p) => dati.stanze[p.da] === da).map((p) => p.dir).join("/");
        const da = dir(a), db = dir(b);
        moncone(a, cx(b), cy(b), (da ? da + ": " : "") + breve(b.nome));
        moncone(b, cx(a), cy(a), (db ? db + ": " : "") + breve(a.nome));
        continue;
      }
      const via = percorso(a, b);
      el("path", { d: via.d, class: tutti ? "" : "m-trat" }, gl);
      if (tutti) continue;
      // L'etichetta appena fuori dal riquadro di partenza.
      const t = 0.5 / Math.max(1, Math.abs(a.x - b.x), Math.abs(a.y - b.y));
      for (const p of lista) {
        const [x, y] = via.punto(p.da === lista[0].da ? t : 1 - t);
        etichette.push([x, y + 4, p.dir]);
      }
    }
    for (const [id, s] of stanze) {
      const g = el("g", { class: Number(id) === dati.qui ? "m-stanza m-qui" : "m-stanza" }, svg);
      if (stile === "ombra")
        el("rect", { x: cx(s) - BOX_W / 2 + 5, y: cy(s) - BOX_H / 2 + 5, width: BOX_W, height: BOX_H, class: "m-ombra" }, g);
      el("rect", { x: cx(s) - BOX_W / 2, y: cy(s) - BOX_H / 2, width: BOX_W, height: BOX_H, rx: stile === "ombra" ? 0 : 4 }, g);
      const r = righe(s.nome || "?");
      r.forEach((riga, i) => {
        el("text", { x: cx(s), y: cy(s) + (i - (r.length - 1) / 2) * 14 + 4 }, g).textContent = riga;
      });
      el("title", {}, g).textContent = s.nome;
    }
    // Le etichette dei passaggi sopra i riquadri, per non esserne coperte.
    for (const [x, y, s] of etichette) el("text", { x, y, class: "m-etich" }, svg).textContent = s;
    ricentra();
  }

  // Il luogo attuale al centro della vista.
  function ricentra() {
    const s = dati.stanze[dati.qui], box = svg.parentElement;
    if (!s || !box) return;
    const xs = Object.values(dati.stanze).map((t) => t.x), ys = Object.values(dati.stanze).map((t) => t.y);
    const x = (s.x - Math.min(...xs)) * CELLA_X + CELLA_X / 2, y = (s.y - Math.min(...ys)) * CELLA_Y + CELLA_Y / 2;
    box.scrollTo({ left: x - box.clientWidth / 2, top: y - box.clientHeight / 2, behavior: "smooth" });
  }

  // La mappa come testo, da mettere nel salvataggio, e di ritorno.
  const esporta = () => JSON.stringify(dati);
  function importa(testo) {
    let d = null;
    try { d = JSON.parse(testo); } catch { /* mappa illeggibile: si riparte vuoti */ }
    dati = d && d.stanze && Array.isArray(d.passaggi) ? d : vuota();
    // Le posizioni fisse valgono anche per le mappe salvate con una versione precedente.
    for (const [id, s] of Object.entries(dati.stanze)) if (fisse[id]) [s.x, s.y] = fisse[id];
    comandoPrec = "";
    disegna();
  }

  disegna();
  // I luoghi visti finora (numeri di oggetto), per i suggerimenti.
  const visitati = () => new Set(Object.keys(dati.stanze).map(Number));
  const azzera = () => { dati = vuota(); comandoPrec = ""; disegna(); };
  return { mossa, azzera, disegna, ricentra, visitati, esporta, importa };
}
