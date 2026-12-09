// Progetto Lanterna: PWA. Registra il service worker (gioco offline) e, dove
// c'è il link #installa, offre di installare il sito come app.
"use strict";

// Ogni gioco è un'app a sé (/zork1/ con il suo manifest): la sua pagina
// dichiara il proprio service worker in <html data-sw>.
if ("serviceWorker" in navigator) {
  const sw = document.documentElement.dataset.sw || "sw.js";
  addEventListener("load", () => navigator.serviceWorker.register(sw).catch(() => {}));
}

// Aperto come app installata non c'è la barra del browser, quindi nemmeno il
// tasto Indietro: lo mettiamo noi nella testata, su tutte le pagine tranne la
// home. Se non c'è una pagina da cui si è arrivati, porta alla home.
(() => {
  const app = matchMedia("(display-mode: standalone)").matches ||
    matchMedia("(display-mode: fullscreen)").matches || navigator.standalone;
  const daQui = document.referrer && new URL(document.referrer).origin === location.origin;
  // L'app di un gioco parte dal gioco: lì è la sua home, se non si arriva dal sito.
  const home = location.pathname === "/" || location.pathname.endsWith("/index.html") ||
    (document.documentElement.dataset.gioco && !daQui);
  const testata = document.querySelector("header.barra, #testata");
  if (!app || home || !testata) return;
  const a = document.createElement("a");
  a.className = "indietro";
  a.href = "/";
  a.textContent = "‹ Indietro";
  a.title = "Torna alla pagina precedente";
  a.addEventListener("click", (e) => {
    if (daQui && history.length > 1) { e.preventDefault(); history.back(); }
  });
  testata.prepend(a);
})();

(() => {
  const link = document.getElementById("installa");
  const nota = document.getElementById("installa-nota");
  if (!link || !nota) return;
  // Già aperto come app installata: niente link.
  if (matchMedia("(display-mode: standalone)").matches || navigator.standalone) return;
  link.hidden = false;

  // Chrome, Edge, Android: il browser ci passa la richiesta di installazione.
  let richiesta = null;
  addEventListener("beforeinstallprompt", (e) => {
    e.preventDefault();
    richiesta = e;
  });
  addEventListener("appinstalled", () => { link.hidden = true; nota.hidden = true; });

  const ios = /iphone|ipad|ipod/i.test(navigator.userAgent) ||
    (navigator.platform === "MacIntel" && navigator.maxTouchPoints > 1);

  link.querySelector("button").addEventListener("click", async () => {
    if (richiesta) {
      richiesta.prompt();
      const { outcome } = await richiesta.userChoice;
      richiesta = null;
      if (outcome === "accepted") link.hidden = true;
      return;
    }
    // Il browser non offre l'installazione diretta: si spiega come fare.
    nota.textContent = ios
      ? "Tocca Condividi, poi «Aggiungi alla schermata Home»."
      : matchMedia("(pointer: coarse)").matches
        ? "Dal menu del browser scegli «Installa app» o «Aggiungi alla schermata Home»."
        : "Cerca «Installa» nel menu del browser.";
    nota.hidden = false;
  });
})();
