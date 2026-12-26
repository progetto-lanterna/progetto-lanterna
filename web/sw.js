// Progetto Lanterna: service worker (PWA, gioco offline).
//
// web/costruisci.sh sostituisce VERSIONE (un'impronta dei file del sito), FILE
// (l'elenco di tutto quello che c'è in dist/, con percorsi assoluti) e AMBITO:
// "sito" per /sw.js, il nome del gioco per /zork1/sw.js e simili. Ogni gioco è
// un'app installabile a sé, con la sua cache. A ogni build con file cambiati la
// versione cambia: il nuovo service worker scarica tutto e butta la cache vecchia.
//
// Strategia: prima la cache, poi la rete. Così il gioco parte subito e anche
// senza connessione. I salvataggi sono nel localStorage, non passano da qui.

"use strict";

const VERSIONE = "__VERSIONE__";
const AMBITO = "__AMBITO__";
const FILE = __FILE__;
const CACHE = `lanterna-${AMBITO}-${VERSIONE}`;
// Le illustrazioni dei luoghi non si precaricano: entrano in questa cache la
// prima volta che servono e ci restano tra una versione e l'altra del sito.
const CACHE_ILL = "illustrazioni";
// Lo stesso per le versioni vecchie dei giochi, che servono solo a chi ha un
// salvataggio fatto con quelle (web/versioni.py).
const CACHE_VERSIONI = "versioni";

self.addEventListener("install", (e) => {
  e.waitUntil(
    caches.open(CACHE)
      // Senza doppioni («./» in /zork1/sw.js è già «/zork1/» nell'elenco): con due
      // richieste uguali addAll fallisce, e il service worker non si installa.
      .then((c) => c.addAll([...new Set(["./", ...FILE].map((f) => new URL(f, location.href).href))]
        .map((f) => new Request(f, { cache: "reload" }))))
      .then(() => self.skipWaiting()),
  );
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches.keys()
      // Si buttano solo le cache vecchie di questo ambito (il sito toglie anche
      // quelle di prima delle app per gioco, senza ambito nel nome).
      .then((chiavi) => Promise.all(chiavi.filter((k) => k !== CACHE && (k.startsWith(`lanterna-${AMBITO}-`) ||
        (AMBITO === "sito" && /^lanterna-[0-9a-f]{12}$/.test(k)))).map((k) => caches.delete(k))))
      .then(() => self.clients.claim()),
  );
});

self.addEventListener("fetch", (e) => {
  const r = e.request;
  if (r.method !== "GET" || new URL(r.url).origin !== location.origin) return;
  const via = new URL(r.url).pathname;
  const aParte = via.includes("/illustrazioni/") ? CACHE_ILL : via.includes("/giochi/versioni/") ? CACHE_VERSIONI : null;
  if (aParte) {
    // Subito la copia in cache, se c'è; intanto la si aggiorna dalla rete.
    e.respondWith(caches.open(aParte).then((c) => c.match(r).then((trovato) => {
      const rete = fetch(r).then((risp) => {
        if (risp.ok) c.put(r, risp.clone());
        return risp;
      });
      if (trovato) { e.waitUntil(rete.catch(() => {})); return trovato; }
      return rete;
    })));
    return;
  }
  // ignoreSearch: gioca.html?gioco=zork1 usa la copia di gioca.html.
  e.respondWith(
    caches.open(CACHE).then((c) => c.match(r, { ignoreSearch: true }).then((trovato) => trovato || fetch(r))),
  );
});
