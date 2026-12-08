// Progetto Lanterna: PWA. Registra il service worker (gioco offline) e, dove
// c'è il link #installa, offre di installare il sito come app.
"use strict";

if ("serviceWorker" in navigator) {
  addEventListener("load", () => navigator.serviceWorker.register("sw.js").catch(() => {}));
}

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
