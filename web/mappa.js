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
// La mappa mostra solo ciò che si è visto: niente anticipazioni.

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

const CELLA_X = 170, CELLA_Y = 84, BOX_W = 144, BOX_H = 52;

function creaMappa(svg, chiave) {
  let dati = JSON.parse(localStorage.getItem(chiave) || "null") || { stanze: {}, passaggi: [], qui: 0 };
  let comandoPrec = "";

  const salva = () => localStorage.setItem(chiave, JSON.stringify(dati));
  const occupata = (x, y) => Object.values(dati.stanze).some((s) => s.x === x && s.y === y);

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
      if (p) {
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
      const esiste = dati.passaggi.some((p) =>
        (p.da === da && p.a === a) || (p.da === a && p.a === da));
      if (!esiste) dati.passaggi.push({ da, a, dir: etichetta, cardinale: !!(dir && dir.dx !== null) });
    }
    dati.qui = a;
    salva();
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

    const gl = el("g", { class: "m-passaggi" }, svg);
    const etichette = [];
    for (const p of dati.passaggi) {
      const a = dati.stanze[p.da], b = dati.stanze[p.a];
      if (!a || !b) continue;
      const vicini = Math.max(Math.abs(a.x - b.x), Math.abs(a.y - b.y)) === 1;
      const pieno = p.cardinale && vicini;
      el("line", { x1: cx(a), y1: cy(a), x2: cx(b), y2: cy(b), class: pieno ? "" : "m-trat" }, gl);
      if (!pieno) {
        // Nello spazio subito fuori dal luogo di partenza: a metà linea, se
        // il passaggio scavalca altre caselle, l'etichetta finirebbe su un riquadro.
        const k = 0.5 / Math.max(1, Math.abs(a.x - b.x), Math.abs(a.y - b.y));
        etichette.push([cx(a) + (cx(b) - cx(a)) * k, cy(a) + (cy(b) - cy(a)) * k + 4, p.dir]);
      }
    }
    for (const [id, s] of stanze) {
      const g = el("g", { class: Number(id) === dati.qui ? "m-stanza m-qui" : "m-stanza" }, svg);
      el("rect", { x: cx(s) - BOX_W / 2, y: cy(s) - BOX_H / 2, width: BOX_W, height: BOX_H, rx: 4 }, g);
      const r = righe(s.nome || "?");
      r.forEach((riga, i) => {
        el("text", { x: cx(s), y: cy(s) + (i - (r.length - 1) / 2) * 14 + 4 }, g).textContent = riga;
      });
      el("title", {}, g).textContent = s.nome;
    }
    // Le etichette dei passaggi sopra i riquadri, per non esserne coperte.
    for (const [x, y, s] of etichette) el("text", { x, y, class: "m-etich" }, svg).textContent = s;
    // Il luogo attuale al centro della vista.
    const q = dati.stanze[dati.qui];
    const box = svg.parentElement;
    if (q && box) {
      box.scrollTo({ left: cx(q) - box.clientWidth / 2, top: cy(q) - box.clientHeight / 2, behavior: "smooth" });
    }
  }

  disegna();
  return { mossa, azzera: () => { dati = { stanze: {}, passaggi: [], qui: 0 }; salva(); disegna(); }, disegna };
}
