// Home e pagine dei giochi: chi ha una partita salvata in questo browser (il
// comando SALVA del gioco) trova «Continua» al posto di «Gioca». Il gioco, aperto
// con #continua, la riprende da solo (vedi lanterna.js).
"use strict";
(() => {
  const NOMI = { zork1: "Zork I", zork2: "Zork II", zork3: "Zork III", colossal: "La Grotta Colossale" };
  const leggi = (k) => { try { return localStorage.getItem(k); } catch { return null; } };
  const pulsanti = Object.keys(NOMI).flatMap((g) =>
    [...document.querySelectorAll(`main a.pulsante[href="${g}/"]`)].map((a) => ({ g, a, testo: a.textContent })));
  const eroe = document.querySelector(".eroe a.pulsante");
  const testoEroe = eroe && eroe.textContent, hrefEroe = eroe && eroe.getAttribute("href");

  function aggiorna() {
    const salvati = Object.keys(NOMI).filter((g) => leggi(`lanterna:${g}:salvataggio`));
    for (const p of pulsanti) {
      const si = salvati.includes(p.g);
      p.a.textContent = !si ? p.testo : p.testo === "Gioca" ? "Continua" : `Continua ${NOMI[p.g]}`;
      p.a.setAttribute("href", `${p.g}/${si ? "#continua" : ""}`);
      if (si && !p.inizio) {
        p.inizio = Object.assign(document.createElement("a"), { className: "dall-inizio", href: `${p.g}/`, textContent: "Dall'inizio" });
        p.a.after(" ", p.inizio);
      }
      if (p.inizio) p.inizio.hidden = !si;
    }
    if (eroe) {
      // L'ultimo gioco salvato; per i salvataggi di prima che lo si segnasse, il più avanti.
      const ultimo = leggi("lanterna:ultimo");
      const g = salvati.includes(ultimo) ? ultimo : salvati[salvati.length - 1];
      eroe.textContent = g ? `Continua ${NOMI[g]}` : testoEroe;
      eroe.setAttribute("href", g ? `${g}/#continua` : hrefEroe);
    }
  }
  // pageshow vale anche tornando indietro dal gioco, quando la pagina non si ricarica.
  addEventListener("pageshow", aggiorna);
  aggiorna();
})();
