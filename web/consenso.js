// Progetto Lanterna: banner dei cookie e Google Analytics 4.
//
// Come su cristiancastellari.it: CookieConsent v3 (orestbida, MIT, copiato in
// vendor/ perché il sito deve funzionare anche offline). Google Analytics si
// carica solo dopo il consenso alla categoria «analytics».
//
// GA_ID vuoto = niente Analytics e niente banner (non ci sarebbe niente da
// accettare). Il collegamento «Preferenze cookie» nel piede delle pagine
// (data-cc="show-preferencesModal") riapre le scelte.
"use strict";

const GA_ID = "G-76D0GY8TNY";
// Le statistiche contano solo il sito pubblicato, non le prove in locale.
const SITO_PUBBLICO = location.hostname === "progettolanterna.com";

function caricaAnalytics() {
  if (!GA_ID || !SITO_PUBBLICO || window.analyticsCaricato || !navigator.onLine) return;
  window.analyticsCaricato = true;
  const s = document.createElement("script");
  s.async = true;
  s.src = `https://www.googletagmanager.com/gtag/js?id=${GA_ID}`;
  document.head.appendChild(s);
  window.dataLayer = window.dataLayer || [];
  window.gtag = function () { dataLayer.push(arguments); };
  gtag("js", new Date());
  gtag("config", GA_ID, { anonymize_ip: true });
}

if (!GA_ID) {
  document.querySelectorAll('[data-cc="show-preferencesModal"]').forEach((a) => {
    const sep = a.previousSibling;
    if (sep && sep.nodeType === 3) sep.textContent = sep.textContent.replace(/·\s*$/, "");
    a.remove();
  });
} else if (window.CookieConsent) {
  const aggiorna = () => { if (CookieConsent.acceptedCategory("analytics")) caricaAnalytics(); };
  CookieConsent.run({
    onConsent: aggiorna,
    onChange: () => {
      // Revocato il consenso: GA è già in pagina, si ricarica per toglierlo.
      if (window.analyticsCaricato && !CookieConsent.acceptedCategory("analytics")) location.reload();
      aggiorna();
    },
    guiOptions: {
      consentModal: { layout: "box", position: "bottom right" },
      preferencesModal: { layout: "box" },
    },
    categories: {
      necessary: { enabled: true, readOnly: true },
      analytics: {
        autoClear: { cookies: [{ name: /^_ga/ }] },
      },
    },
    language: {
      default: "it",
      translations: {
        it: {
          consentModal: {
            title: "Un biscotto, avventuriero?",
            description: "Il gioco salva partite e preferenze solo sul tuo dispositivo. Con il tuo permesso, Google Analytics (IP anonimizzato) mi dice quante persone passano di qui e cosa guardano. Niente pubblicità. <a href=\"privacy.html\">Informativa privacy</a>.",
            acceptAllBtn: "Accetta tutto",
            acceptNecessaryBtn: "Solo necessari",
            showPreferencesBtn: "Gestisci preferenze",
          },
          preferencesModal: {
            title: "Preferenze sui cookie",
            acceptAllBtn: "Accetta tutto",
            acceptNecessaryBtn: "Solo necessari",
            savePreferencesBtn: "Salva le preferenze",
            closeIconLabel: "Chiudi",
            sections: [
              {
                title: "Necessari",
                description: "Salvataggi, mappa, tema dei colori e la scelta che fai qui. Restano sul tuo dispositivo e non si possono disattivare: senza, il gioco non funziona.",
                linkedCategory: "necessary",
              },
              {
                title: "Statistiche",
                description: "Google Analytics 4, con IP anonimizzato: quante visite, da dove, quali pagine. Servono solo a capire se il progetto viene usato.",
                linkedCategory: "analytics",
              },
              {
                title: "Altre informazioni",
                description: "Per i dettagli leggi l'<a href=\"privacy.html\">informativa privacy</a> o scrivi a <a href=\"mailto:info@progettolanterna.com\">info@progettolanterna.com</a>.",
              },
            ],
          },
        },
      },
    },
  });
}
