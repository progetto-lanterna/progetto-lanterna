// Progetto Lanterna: PWA. Registra il service worker (sito e gioco offline) e, nelle
// app installate, aggiunge il tasto Indietro. Come installare un gioco come app
// lo spiega come-si-gioca.html#app.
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

