//! Interfaccia WebAssembly dell'interprete, per il frontend nel browser.
//!
//! Niente wasm-bindgen: solo funzioni `extern "C"` con numeri e puntatori,
//! così il modulo si carica con `WebAssembly.instantiate` e poco JavaScript
//! (vedi `web/lanterna.js`).
//!
//! Le stringhe e i byte passano dalla memoria del modulo:
//! - dal JS a Rust: il JS chiede un buffer con `lt_alloc(n)`, ci scrive i byte
//!   e passa puntatore e lunghezza; Rust se ne riprende la proprietà;
//! - da Rust al JS: le funzioni che restituiscono testo o byte li mettono in un
//!   buffer interno e ne restituiscono la lunghezza; il puntatore si legge con
//!   `lt_buf()` (valido fino alla chiamata successiva).
//!
//! Il testo è sempre UTF-8.

use std::cell::RefCell;

use zmachine::{Machine, RunState};

/// Codici di `lt_run` (e di `lt_state`).
pub const RUNNING: i32 = 0;
pub const NEED_LINE: i32 = 1;
pub const NEED_CHAR: i32 = 2;
pub const NEED_SAVE: i32 = 3;
pub const NEED_RESTORE: i32 = 4;
pub const QUIT: i32 = 5;
pub const ERROR: i32 = 6;

#[derive(Default)]
struct Stato {
    m: Option<Machine>,
    buf: Vec<u8>,
    errore: String,
}

thread_local! {
    static S: RefCell<Stato> = RefCell::new(Stato::default());
}

fn codice(st: &RunState) -> i32 {
    match st {
        RunState::Running => RUNNING,
        RunState::NeedLine => NEED_LINE,
        RunState::NeedChar => NEED_CHAR,
        RunState::NeedSave(_) => NEED_SAVE,
        RunState::NeedRestore => NEED_RESTORE,
        RunState::Quit => QUIT,
        RunState::Error(_) => ERROR,
    }
}

/// Mette `dati` nel buffer di uscita e ne restituisce la lunghezza.
fn esporta(s: &mut Stato, dati: Vec<u8>) -> usize {
    s.buf = dati;
    s.buf.len()
}

/// Riprende un buffer allocato con `lt_alloc`.
///
/// # Safety
/// `ptr`/`len` devono venire da `lt_alloc(len)` e non essere già stati ripresi.
unsafe fn riprendi(ptr: *mut u8, len: usize) -> Vec<u8> {
    if ptr.is_null() {
        return Vec::new();
    }
    Vec::from_raw_parts(ptr, len, len)
}

/// Riserva `len` byte nella memoria del modulo (il JS ci scrive i dati).
#[no_mangle]
pub extern "C" fn lt_alloc(len: usize) -> *mut u8 {
    let mut v = vec![0u8; len].into_boxed_slice();
    let p = v.as_mut_ptr();
    std::mem::forget(v);
    p
}

/// Libera un buffer di `lt_alloc` che non è stato passato a nessuna funzione.
///
/// # Safety
/// Vedi `riprendi`.
#[no_mangle]
pub unsafe extern "C" fn lt_free(ptr: *mut u8, len: usize) {
    drop(riprendi(ptr, len));
}

/// Puntatore al buffer di uscita dell'ultima funzione che ha restituito testo.
#[no_mangle]
pub extern "C" fn lt_buf() -> *const u8 {
    S.with(|s| s.borrow().buf.as_ptr())
}

/// Carica una story. Restituisce 0 se va bene, altrimenti la lunghezza del
/// messaggio d'errore (da leggere con `lt_buf`).
///
/// # Safety
/// `ptr`/`len` da `lt_alloc`; il buffer passa a Rust.
#[no_mangle]
pub unsafe extern "C" fn lt_new(ptr: *mut u8, len: usize, seme: u32) -> usize {
    let story = riprendi(ptr, len);
    S.with(|s| {
        let mut s = s.borrow_mut();
        match Machine::new(story, u64::from(seme)) {
            Ok(m) => {
                s.m = Some(m);
                0
            }
            Err(e) => {
                s.m = None;
                esporta(&mut s, e.into_bytes())
            }
        }
    })
}

/// Esegue fino a una richiesta di input; restituisce il codice dello stato.
#[no_mangle]
pub extern "C" fn lt_run(max_passi: u32) -> i32 {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let Some(m) = s.m.as_mut() else { return ERROR };
        let st = m.run(max_passi as usize);
        let c = codice(&st);
        match st {
            RunState::NeedSave(dati) => s.buf = dati,
            RunState::Error(e) => s.errore = e,
            _ => {}
        }
        c
    })
}

/// Versione della story (3, 5...), 0 se non è caricata.
#[no_mangle]
pub extern "C" fn lt_version() -> u32 {
    S.with(|s| s.borrow().m.as_ref().map_or(0, |m| u32::from(m.version)))
}

/// Testo prodotto dalla finestra principale dall'ultima chiamata.
#[no_mangle]
pub extern "C" fn lt_output() -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let out = s.m.as_mut().map(|m| m.take_output()).unwrap_or_default();
        esporta(&mut s, out.into_bytes())
    })
}

/// Aggiunge a `v` un pezzo di testo con stile: [stile u8][lunghezza u32 LE][UTF-8].
fn pezzo(v: &mut Vec<u8>, stile: u8, testo: &str) {
    v.push(stile);
    v.extend_from_slice(&(testo.len() as u32).to_le_bytes());
    v.extend_from_slice(testo.as_bytes());
}

/// Come `lt_output`, ma con gli stili: una sequenza di pezzi
/// [stile u8][lunghezza u32 LE][UTF-8]. Stile: 1 inverso, 2 grassetto,
/// 4 corsivo, 8 spaziatura fissa.
#[no_mangle]
pub extern "C" fn lt_output_styled() -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let pezzi = s.m.as_mut().map(|m| m.take_output_styled()).unwrap_or_default();
        let mut v = Vec::new();
        for (st, t) in &pezzi {
            pezzo(&mut v, *st, t);
        }
        esporta(&mut s, v)
    })
}

/// Finestra superiore (v4+) con gli stili: per ogni riga [numero di pezzi u32
/// LE] seguito dai pezzi, come in `lt_output_styled`.
#[no_mangle]
pub extern "C" fn lt_upper_styled() -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let righe = s.m.as_ref().map(|m| m.upper_window_styled()).unwrap_or_default();
        let mut v = Vec::new();
        for riga in &righe {
            v.extend_from_slice(&(riga.len() as u32).to_le_bytes());
            for (st, t) in riga {
                pezzo(&mut v, *st, t);
            }
        }
        esporta(&mut s, v)
    })
}

/// Valore della variabile globale `n` (0 = la prima), per la mappa.
#[no_mangle]
pub extern "C" fn lt_global(n: u32) -> u32 {
    S.with(|s| s.borrow().m.as_ref().map_or(0, |m| u32::from(m.global(n as usize))))
}

/// La parola `i` della tabella nella variabile globale `n` (es. lo stato degli
/// oggetti nella Grotta Colossale, che non usa gli attributi).
#[no_mangle]
pub extern "C" fn lt_table(n: u32, i: u32) -> u32 {
    S.with(|s| match s.borrow().m.as_ref() {
        Some(m) if n < 240 && i <= 0xFFFF => u32::from(m.table_word(n as usize, i as usize)),
        _ => 0,
    })
}

/// 1 se l'oggetto `o` ha l'attributo `a` (es. una porta aperta), per le illustrazioni.
#[no_mangle]
pub extern "C" fn lt_object_attr(o: u32, a: u32) -> u32 {
    S.with(|s| match s.borrow().m.as_ref() {
        Some(m) if o <= 0xFFFF && a <= 0xFFFF => u32::from(m.object_attr(o as u16, a as u16)),
        _ => 0,
    })
}

/// Il parente dell'oggetto `o`: 0 = contenitore, 1 = fratello, 2 = primo contenuto.
#[no_mangle]
pub extern "C" fn lt_object_relative(o: u32, quale: u32) -> u32 {
    S.with(|s| match s.borrow().m.as_ref() {
        Some(m) if o <= 0xFFFF => u32::from(m.object_relative(o as u16, quale as usize)),
        _ => 0,
    })
}

/// Nome breve dell'oggetto `o` (es. il nome di un luogo).
#[no_mangle]
pub extern "C" fn lt_object_name(o: u32) -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let nome = match s.m.as_ref() {
            Some(m) if o > 0 && o <= 0xFFFF => m.object_name(o as u16).unwrap_or_default(),
            _ => String::new(),
        };
        esporta(&mut s, nome.into_bytes())
    })
}

/// 1 se il gioco ha cancellato lo schermo dall'ultima chiamata.
#[no_mangle]
pub extern "C" fn lt_cleared() -> i32 {
    S.with(|s| s.borrow_mut().m.as_mut().map_or(0, |m| i32::from(m.take_cleared())))
}

/// 1 se la partita è ricominciata (RICOMINCIA) dall'ultima chiamata.
#[no_mangle]
pub extern "C" fn lt_restarted() -> i32 {
    S.with(|s| s.borrow_mut().m.as_mut().map_or(0, |m| i32::from(m.take_restarted())))
}

/// Finestra superiore: le righe separate da `\n`. In v3 la riga di stato
/// dell'interprete, come «luogo\tdestra».
#[no_mangle]
pub extern "C" fn lt_upper() -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let testo = match s.m.as_ref() {
            Some(m) if m.version > 3 => m.upper_window().join("\n"),
            Some(m) => m
                .status_line()
                .map(|st| format!("{}\t{}", st.location, st.right))
                .unwrap_or_default(),
            None => String::new(),
        };
        esporta(&mut s, testo.into_bytes())
    })
}

/// Byte del salvataggio richiesto (dopo che `lt_run` ha restituito NEED_SAVE).
/// I byte sono già nel buffer: qui se ne restituisce solo la lunghezza.
#[no_mangle]
pub extern "C" fn lt_save_len() -> usize {
    S.with(|s| s.borrow().buf.len())
}

/// Messaggio dell'ultimo errore dell'interprete.
#[no_mangle]
pub extern "C" fn lt_error() -> usize {
    S.with(|s| {
        let mut s = s.borrow_mut();
        let e = s.errore.clone().into_bytes();
        esporta(&mut s, e)
    })
}

/// # Safety
/// `ptr`/`len` da `lt_alloc`; il buffer passa a Rust.
#[no_mangle]
pub unsafe extern "C" fn lt_provide_line(ptr: *mut u8, len: usize) {
    let v = riprendi(ptr, len);
    let riga = String::from_utf8_lossy(&v);
    S.with(|s| {
        if let Some(m) = s.borrow_mut().m.as_mut() {
            m.provide_line(&riga);
        }
    })
}

#[no_mangle]
pub extern "C" fn lt_provide_char(c: u32) {
    let ch = char::from_u32(c).unwrap_or(' ');
    S.with(|s| {
        if let Some(m) = s.borrow_mut().m.as_mut() {
            m.provide_char(ch);
        }
    })
}

#[no_mangle]
pub extern "C" fn lt_complete_save(ok: i32) {
    S.with(|s| {
        if let Some(m) = s.borrow_mut().m.as_mut() {
            m.complete_save(ok != 0);
        }
    })
}

/// `ptr` nullo = nessun salvataggio (annullato o assente).
///
/// # Safety
/// `ptr`/`len` da `lt_alloc` (o nullo); il buffer passa a Rust.
/// Restituisce 1 se la partita è stata ripresa.
#[no_mangle]
pub unsafe extern "C" fn lt_complete_restore(ptr: *mut u8, len: usize) -> i32 {
    let dati = (!ptr.is_null()).then(|| riprendi(ptr, len));
    S.with(|s| {
        s.borrow_mut().m.as_mut().map_or(0, |m| i32::from(m.complete_restore(dati.as_deref())))
    })
}
