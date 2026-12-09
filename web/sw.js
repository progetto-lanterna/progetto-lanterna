// Progetto Lanterna: service worker (PWA, gioco offline).
//
// web/costruisci.sh sostituisce VERSIONE (un'impronta dei file del sito) e FILE
// (l'elenco di tutto quello che c'è in dist/). A ogni build con file cambiati la
// versione cambia: il nuovo service worker scarica tutto e butta la cache vecchia.
//
// Strategia: prima la cache, poi la rete. Così il gioco parte subito e anche
// senza connessione. I salvataggi sono nel localStorage, non passano da qui.

"use strict";

const VERSIONE = "__VERSIONE__";
const FILE = __FILE__;
const CACHE = `lanterna-${VERSIONE}`;
// Le illustrazioni dei luoghi non si precaricano: entrano in questa cache la
// prima volta che servono e ci restano tra una versione e l'altra del sito.
const CACHE_ILL = "illustrazioni";

self.addEventListener("install", (e) => {
  e.waitUntil(
    caches.open(CACHE)
      .then((c) => c.addAll(["./", ...FILE].map((f) => new Request(f, { cache: "reload" }))))
      .then(() => self.skipWaiting()),
  );
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches.keys()
      .then((chiavi) => Promise.all(chiavi.filter((k) => k.startsWith("lanterna-") && k !== CACHE).map((k) => caches.delete(k))))
      .then(() => self.clients.claim()),
  );
});

self.addEventListener("fetch", (e) => {
  const r = e.request;
  if (r.method !== "GET" || new URL(r.url).origin !== location.origin) return;
  if (new URL(r.url).pathname.includes("/illustrazioni/")) {
    // Subito la copia in cache, se c'è; intanto la si aggiorna dalla rete.
    e.respondWith(caches.open(CACHE_ILL).then((c) => c.match(r).then((trovato) => {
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
