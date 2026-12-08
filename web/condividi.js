// Progetto Lanterna: pulsanti di condivisione nel piede delle pagine.
//
// Sono semplici link agli indirizzi di condivisione dei social: nessuno script
// di terze parti, nessun cookie. L'indirizzo condiviso è quello canonico della
// pagina. «Condividi…» (menu di sistema) compare solo dove il browser lo offre,
// cioè soprattutto su telefoni e tablet.
"use strict";

(() => {
  const box = document.querySelector(".condividi");
  if (!box) return;
  const url = document.querySelector('link[rel="canonical"]')?.href || location.href.split("#")[0];
  const titolo = document.querySelector('meta[property="og:title"]')?.content || document.title;
  const testo = document.querySelector('meta[property="og:description"]')?.content || titolo;
  const u = encodeURIComponent(url), t = encodeURIComponent(testo);

  const link = {
    whatsapp: `https://wa.me/?text=${encodeURIComponent(testo + " " + url)}`,
    telegram: `https://t.me/share/url?url=${u}&text=${t}`,
    facebook: `https://www.facebook.com/sharer/sharer.php?u=${u}`,
    x: `https://x.com/intent/post?text=${t}&url=${u}`,
    bluesky: `https://bsky.app/intent/compose?text=${encodeURIComponent(testo + " " + url)}`,
    email: `mailto:?subject=${encodeURIComponent(titolo)}&body=${encodeURIComponent(testo + "\n\n" + url)}`,
  };
  box.querySelectorAll("a[data-social]").forEach((a) => {
    a.href = link[a.dataset.social];
    if (a.dataset.social !== "email") { a.target = "_blank"; a.rel = "noopener"; }
  });

  const nativo = box.querySelector("[data-condividi]");
  if (nativo && navigator.share) {
    nativo.hidden = false;
    nativo.addEventListener("click", () => navigator.share({ title: titolo, text: testo, url }).catch(() => {}));
  }

  const copia = box.querySelector("[data-copia]");
  copia?.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(url);
      copia.textContent = "Copiato!";
    } catch {
      copia.textContent = "Non riesco a copiare";
    }
    setTimeout(() => { copia.textContent = "Copia link"; }, 2000);
  });
})();
