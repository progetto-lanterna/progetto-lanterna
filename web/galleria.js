// Galleria delle illustrazioni (zork1.html e simili): un clic apre l'immagine a
// tutta finestra, con frecce per scorrere. Senza script i link aprono il file.
"use strict";
(() => {
  const voci = [...document.querySelectorAll(".galleria a")];
  if (!voci.length || !window.HTMLDialogElement) return;
  const d = document.createElement("dialog");
  d.className = "vista-grande";
  d.setAttribute("aria-label", "Illustrazione ingrandita");
  d.innerHTML = `<img alt=""><p aria-live="polite"></p><div class="social">
    <button type="button" data-passo="-1">← Prima</button>
    <button type="button" data-chiudi>Chiudi</button>
    <button type="button" data-passo="1">Dopo →</button></div>`;
  document.body.appendChild(d);
  const img = d.querySelector("img"), nome = d.querySelector("p");
  let n = 0;
  const mostra = (i) => {
    n = (i + voci.length) % voci.length;
    img.src = voci[n].href;
    img.alt = voci[n].querySelector("img").alt;
    nome.textContent = `${voci[n].textContent.trim()} (${n + 1} di ${voci.length})`;
  };
  voci.forEach((a, i) => a.addEventListener("click", (e) => {
    if (e.ctrlKey || e.metaKey || e.shiftKey) return;   // in un'altra scheda, come ogni link
    e.preventDefault();
    mostra(i);
    d.showModal();
    d.querySelector("[data-chiudi]").focus();
  }));
  d.addEventListener("click", (e) => {
    const b = e.target.closest("[data-passo]");
    if (b) mostra(n + Number(b.dataset.passo)); else d.close();
  });
  d.addEventListener("keydown", (e) => {
    const passo = { ArrowLeft: -1, ArrowRight: 1 }[e.key];
    if (passo) { e.preventDefault(); mostra(n + passo); }
  });
  d.addEventListener("close", () => voci[n].focus());
})();
