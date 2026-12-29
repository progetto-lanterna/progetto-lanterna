//! La macchina virtuale: memoria, stack, decodifica ed esecuzione delle istruzioni.
//!
//! La VM non fa I/O bloccante: `run()` esegue finché non serve qualcosa
//! dall'esterno (una riga di input, un tasto, un salvataggio) e lo segnala con
//! `RunState`. Il frontend risponde con `provide_line`, `provide_char`,
//! `complete_save` o `complete_restore`. Così lo stesso nucleo funziona da
//! terminale, nel browser (WebAssembly) e nell'app desktop.

use crate::quetzal;
use crate::text::{self, Alphabets, DEFAULT_UNICODE};

#[derive(Debug, Clone, PartialEq, Eq)]
pub enum RunState {
    Running,
    NeedLine,
    NeedChar,
    /// Il gioco vuole salvare: il frontend scrive i byte e chiama `complete_save`.
    NeedSave(Vec<u8>),
    /// Il gioco vuole ripristinare: il frontend chiama `complete_restore`.
    NeedRestore,
    Quit,
    Error(String),
}

#[derive(Clone, Debug)]
pub(crate) struct Frame {
    pub ret_pc: usize,
    pub locals: Vec<u16>,
    pub store: Option<u8>,
    pub args: u8,
    pub stack_base: usize,
}

#[derive(Clone, Debug)]
enum Pending {
    Line { text: usize, parse: usize, store: bool },
    Char,
    Save,
    Restore,
}

#[derive(Clone)]
struct Snapshot {
    dynamic: Vec<u8>,
    stack: Vec<u16>,
    frames: Vec<Frame>,
    pc: usize,
}

/// Riga di stato (solo versione 3): luogo a sinistra, punti/mosse o ora a destra.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub struct StatusLine {
    pub location: String,
    pub right: String,
}

pub struct Machine {
    pub(crate) mem: Vec<u8>,
    pub(crate) original: Vec<u8>,
    pub version: u8,
    pub(crate) pc: usize,
    pub(crate) stack: Vec<u16>,
    pub(crate) frames: Vec<Frame>,
    state: RunState,
    pending: Option<Pending>,
    alphabets: Alphabets,
    unicode: Vec<char>,
    output: String,
    /// Cambi di stile nel testo di `output`: (posizione in byte, stile).
    output_styles: Vec<(usize, u8)>,
    /// Stile corrente (bit di `set_text_style`: 1 inverso, 2 grassetto,
    /// 4 corsivo, 8 spaziatura fissa).
    style: u8,
    cleared: bool,
    /// La partita è ricominciata (istruzione restart) dall'ultima chiamata.
    restarted: bool,
    upper: Vec<Vec<char>>,
    upper_style: Vec<Vec<u8>>,
    upper_height: usize,
    cur_window: u8,
    upper_cursor: (usize, usize),
    screen_width: usize,
    status: Option<StatusLine>,
    stream3: Vec<(usize, Vec<u8>)>,
    screen_on: bool,
    rng: u64,
    seq: Option<(u16, u16)>,
    undo: Option<Snapshot>,
    /// Se vero, la riga digitata viene ripetuta nell'output (utile nel browser).
    pub echo_input: bool,
    /// Etichette della riga di stato v3, localizzabili.
    pub label_score: String,
    pub label_moves: String,
    pub label_time: String,
}

fn be16(m: &[u8], a: usize) -> u16 {
    u16::from_be_bytes([m[a], m[a + 1]])
}

impl Machine {
    pub fn new(story: Vec<u8>, seed: u64) -> Result<Self, String> {
        if story.len() < 64 {
            return Err("file troppo corto per essere una story Z-machine".into());
        }
        let version = story[0];
        if !matches!(version, 3 | 4 | 5 | 7 | 8) {
            return Err(format!("versione Z-machine {version} non supportata"));
        }
        let mut m = Machine {
            mem: story.clone(),
            original: story,
            version,
            pc: 0,
            stack: Vec::with_capacity(1024),
            frames: Vec::new(),
            state: RunState::Running,
            pending: None,
            alphabets: Alphabets::default_v2plus(),
            unicode: DEFAULT_UNICODE.to_vec(),
            output: String::new(),
            output_styles: Vec::new(),
            style: 0,
            cleared: false,
            restarted: false,
            upper: Vec::new(),
            upper_style: Vec::new(),
            upper_height: 0,
            cur_window: 0,
            upper_cursor: (0, 0),
            screen_width: 80,
            status: None,
            stream3: Vec::new(),
            screen_on: true,
            rng: seed | 1,
            seq: None,
            undo: None,
            echo_input: false,
            label_score: "Punti".into(),
            label_moves: "Mosse".into(),
            label_time: "Ora".into(),
        };
        if version >= 5 {
            let at = m.word(0x34) as usize;
            if at != 0 {
                m.alphabets = Alphabets::from_table(&m.mem, at);
            }
            let ext = m.word(0x36) as usize;
            if ext != 0 && m.word(ext) >= 3 {
                let ut = m.word(ext + 6) as usize;
                if ut != 0 {
                    let n = m.mem[ut] as usize;
                    m.unicode = (0..n)
                        .map(|i| char::from_u32(u32::from(m.word(ut + 1 + 2 * i))).unwrap_or('?'))
                        .collect();
                }
            }
        }
        m.reset();
        Ok(m)
    }

    fn reset(&mut self) {
        let keep = if self.mem.len() > 0x11 { self.mem[0x11] & 3 } else { 0 };
        let dyn_end = self.static_base();
        self.mem[..dyn_end].copy_from_slice(&self.original[..dyn_end]);
        self.mem[0x11] = (self.mem[0x11] & !3) | keep;
        self.set_header();
        self.stack.clear();
        self.frames.clear();
        self.frames.push(Frame { ret_pc: 0, locals: Vec::new(), store: None, args: 0, stack_base: 0 });
        self.pc = self.word(6) as usize;
        self.upper.clear();
        self.upper_height = 0;
        self.cur_window = 0;
        self.stream3.clear();
        self.screen_on = true;
        self.pending = None;
        self.state = RunState::Running;
    }

    fn set_header(&mut self) {
        let v = self.version;
        if v <= 3 {
            self.mem[1] &= !0x10; // riga di stato disponibile
            self.mem[1] |= 0x20; // divisione dello schermo disponibile
            self.mem[1] &= !0x40;
        } else {
            self.mem[1] = (self.mem[1] & !0x81) | 0x1C; // grassetto, corsivo, fisso
            self.mem[0x1E] = 6;
            self.mem[0x1F] = b'L';
            self.mem[0x20] = 255;
            self.mem[0x21] = self.screen_width as u8;
        }
        if v >= 5 {
            self.set_word(0x22, self.screen_width as u16);
            self.set_word(0x24, 255);
            self.mem[0x26] = 1;
            self.mem[0x27] = 1;
            // niente immagini, suoni o mouse; undo sì
            let f2 = self.word(0x10) & !(0x0008 | 0x0020 | 0x0080 | 0x0100);
            self.set_word(0x10, f2);
        }
        self.mem[0x32] = 1;
        self.mem[0x33] = 1;
    }

    // ---- API per il frontend ------------------------------------------------

    pub fn state(&self) -> &RunState {
        &self.state
    }

    /// Esegue fino a una richiesta di input (o fino a `max_steps` istruzioni).
    pub fn run(&mut self, max_steps: usize) -> RunState {
        let mut n = 0;
        while self.state == RunState::Running && n < max_steps {
            if let Err(e) = self.step() {
                self.state = RunState::Error(format!("{e} (pc={:#x})", self.pc));
            }
            n += 1;
        }
        self.state.clone()
    }

    pub fn take_output(&mut self) -> String {
        self.output_styles.clear();
        std::mem::take(&mut self.output)
    }

    /// Come `take_output`, ma diviso in pezzi con il loro stile (bit: 1 inverso,
    /// 2 grassetto, 4 corsivo, 8 spaziatura fissa). Per i frontend grafici.
    pub fn take_output_styled(&mut self) -> Vec<(u8, String)> {
        let runs = std::mem::take(&mut self.output_styles);
        let out = std::mem::take(&mut self.output);
        let mut pezzi = Vec::new();
        let mut inizio = 0;
        let mut stile = 0;
        for (pos, s) in runs.into_iter().chain(std::iter::once((out.len(), 0))) {
            if pos > inizio {
                pezzi.push((stile, out[inizio..pos].to_string()));
            }
            inizio = pos;
            stile = s;
        }
        pezzi
    }

    /// La finestra superiore riga per riga, divisa in pezzi con il loro stile.
    pub fn upper_window_styled(&self) -> Vec<Vec<(u8, String)>> {
        self.upper
            .iter()
            .zip(&self.upper_style)
            .map(|(riga, stili)| {
                let mut pezzi: Vec<(u8, String)> = Vec::new();
                for (ch, &s) in riga.iter().zip(stili) {
                    match pezzi.last_mut() {
                        Some((u, testo)) if *u == s => testo.push(*ch),
                        _ => pezzi.push((s, ch.to_string())),
                    }
                }
                pezzi
            })
            .collect()
    }

    /// Vero se il gioco ha cancellato la finestra principale dall'ultima chiamata.
    pub fn take_cleared(&mut self) -> bool {
        std::mem::take(&mut self.cleared)
    }

    /// Vero se la partita è ricominciata (RICOMINCIA) dall'ultima chiamata.
    pub fn take_restarted(&mut self) -> bool {
        std::mem::take(&mut self.restarted)
    }

    pub fn status_line(&self) -> Option<&StatusLine> {
        self.status.as_ref()
    }

    pub fn upper_window(&self) -> Vec<String> {
        self.upper.iter().map(|r| r.iter().collect::<String>().trim_end().to_string()).collect()
    }

    pub fn provide_line(&mut self, line: &str) {
        let Some(Pending::Line { text, parse, store }) = self.pending.clone() else { return };
        self.pending = None;
        if self.echo_input {
            self.output_push(line);
            self.output_push("\n");
        }
        let lower = line.trim_end_matches(['\n', '\r']).to_lowercase();
        // Gli apostrofi tipografici (’ ‘), frequenti con tastiere e correttori,
        // non esistono in ZSCII: diventano l'apostrofo semplice.
        let zs: Vec<u8> = lower
            .chars()
            .map(|c| if matches!(c, '\u{2019}' | '\u{2018}') { '\'' } else { c })
            .filter_map(|c| text::char_to_zscii(c, &self.unicode))
            .filter(|&z| z != 13 && z < 256)
            .map(|z| z as u8)
            .collect();
        let max = self.mem[text] as usize;
        if self.version <= 4 {
            let n = zs.len().min(max.saturating_sub(1));
            self.mem[text + 1..text + 1 + n].copy_from_slice(&zs[..n]);
            self.mem[text + 1 + n] = 0;
        } else {
            let n = zs.len().min(max);
            self.mem[text + 1] = n as u8;
            self.mem[text + 2..text + 2 + n].copy_from_slice(&zs[..n]);
        }
        if parse != 0 {
            let dict = self.word(8) as usize;
            self.tokenise(text, parse, dict, false);
        }
        if store {
            self.store(13);
        }
        self.state = RunState::Running;
    }

    pub fn provide_char(&mut self, ch: char) {
        if !matches!(self.pending, Some(Pending::Char)) {
            return;
        }
        self.pending = None;
        let z = text::char_to_zscii(ch, &self.unicode).unwrap_or(32);
        self.store(z);
        self.state = RunState::Running;
    }

    pub fn complete_save(&mut self, ok: bool) {
        if !matches!(self.pending, Some(Pending::Save)) {
            return;
        }
        self.pending = None;
        self.state = RunState::Running;
        if self.version <= 3 {
            self.branch(ok);
        } else {
            self.store(u16::from(ok));
        }
    }

    /// `data` = None se l'utente ha annullato o il file non c'è.
    /// Restituisce vero se la partita è stata ripresa.
    pub fn complete_restore(&mut self, data: Option<&[u8]>) -> bool {
        if !matches!(self.pending, Some(Pending::Restore)) {
            return false;
        }
        self.pending = None;
        self.state = RunState::Running;
        let keep = self.mem[0x11] & 3;
        match data.map(|d| quetzal::restore(self, d)) {
            Some(Ok(())) => {
                self.mem[0x11] = (self.mem[0x11] & !3) | keep;
                self.set_header();
                if self.version <= 3 {
                    self.branch(true);
                } else {
                    self.store(2);
                }
                true
            }
            Some(Err(e)) => {
                self.print_str(&format!("[Impossibile caricare il salvataggio: {e}]\n"));
                self.fail_restore();
                false
            }
            None => {
                self.fail_restore();
                false
            }
        }
    }

    fn fail_restore(&mut self) {
        if self.version <= 3 {
            self.branch(false);
        } else {
            self.store(0);
        }
    }

    // ---- memoria ------------------------------------------------------------

    pub(crate) fn static_base(&self) -> usize {
        be16(&self.original, 0x0E) as usize
    }
    pub(crate) fn word(&self, a: usize) -> u16 {
        be16(&self.mem, a)
    }
    fn set_word(&mut self, a: usize, v: u16) {
        self.mem[a..a + 2].copy_from_slice(&v.to_be_bytes());
    }
    fn write_byte(&mut self, a: usize, v: u8) -> Result<(), String> {
        if a >= self.static_base() {
            return Err(format!("scrittura in memoria statica a {a:#x}"));
        }
        self.mem[a] = v;
        Ok(())
    }
    fn write_word(&mut self, a: usize, v: u16) -> Result<(), String> {
        if a + 1 >= self.static_base() {
            return Err(format!("scrittura in memoria statica a {a:#x}"));
        }
        self.set_word(a, v);
        Ok(())
    }
    fn next_byte(&mut self) -> u8 {
        let b = self.mem[self.pc];
        self.pc += 1;
        b
    }
    fn next_word(&mut self) -> u16 {
        let w = self.word(self.pc);
        self.pc += 2;
        w
    }
    fn unpack(&self, p: u16) -> usize {
        let p = p as usize;
        match self.version {
            1..=3 => p * 2,
            4 | 5 => p * 4,
            7 => p * 4 + 8 * self.word(0x28) as usize,
            _ => p * 8,
        }
    }
    fn unpack_string(&self, p: u16) -> usize {
        if self.version == 7 {
            p as usize * 4 + 8 * self.word(0x2A) as usize
        } else {
            self.unpack(p)
        }
    }

    // ---- variabili e stack --------------------------------------------------

    fn push(&mut self, v: u16) {
        self.stack.push(v);
    }
    fn pop(&mut self) -> Result<u16, String> {
        let base = self.frames.last().map_or(0, |f| f.stack_base);
        if self.stack.len() <= base {
            return Err("stack vuoto".into());
        }
        Ok(self.stack.pop().unwrap())
    }
    fn read_var(&mut self, v: u8) -> Result<u16, String> {
        match v {
            0 => self.pop(),
            1..=15 => {
                let f = self.frames.last().unwrap();
                f.locals.get(v as usize - 1).copied().ok_or_else(|| format!("variabile locale {v} inesistente"))
            }
            _ => Ok(self.word(self.word(0x0C) as usize + 2 * (v as usize - 16))),
        }
    }
    fn write_var(&mut self, v: u8, val: u16) -> Result<(), String> {
        match v {
            0 => {
                self.push(val);
                Ok(())
            }
            1..=15 => {
                let f = self.frames.last_mut().unwrap();
                let slot = f.locals.get_mut(v as usize - 1).ok_or_else(|| format!("variabile locale {v} inesistente"))?;
                *slot = val;
                Ok(())
            }
            _ => {
                let a = self.word(0x0C) as usize + 2 * (v as usize - 16);
                self.set_word(a, val);
                Ok(())
            }
        }
    }
    /// Lettura "indiretta": la variabile 0 legge la cima dello stack senza toglierla.
    fn peek_var(&mut self, v: u8) -> Result<u16, String> {
        if v == 0 {
            let base = self.frames.last().map_or(0, |f| f.stack_base);
            if self.stack.len() <= base {
                return Err("stack vuoto".into());
            }
            Ok(*self.stack.last().unwrap())
        } else {
            self.read_var(v)
        }
    }
    fn poke_var(&mut self, v: u8, val: u16) -> Result<(), String> {
        if v == 0 {
            self.pop()?;
        }
        self.write_var(v, val)
    }

    fn store(&mut self, val: u16) {
        let v = self.next_byte();
        if let Err(e) = self.write_var(v, val) {
            self.state = RunState::Error(e);
        }
    }

    fn branch(&mut self, cond: bool) {
        let b = self.next_byte();
        let on_true = b & 0x80 != 0;
        let off: i32 = if b & 0x40 != 0 {
            i32::from(b & 0x3F)
        } else {
            let b2 = self.next_byte();
            let o = (i32::from(b & 0x3F) << 8) | i32::from(b2);
            if o & 0x2000 != 0 {
                o - 0x4000
            } else {
                o
            }
        };
        if cond == on_true {
            match off {
                0 => self.ret(0),
                1 => self.ret(1),
                _ => self.pc = (self.pc as i64 + i64::from(off) - 2) as usize,
            }
        }
    }

    fn call(&mut self, paddr: u16, args: &[u16], store: Option<u8>) -> Result<(), String> {
        if paddr == 0 {
            if let Some(s) = store {
                self.write_var(s, 0)?;
            }
            return Ok(());
        }
        let addr = self.unpack(paddr);
        if addr >= self.mem.len() {
            return Err(format!("chiamata a indirizzo non valido {addr:#x}"));
        }
        let n = self.mem[addr] as usize;
        if n > 15 {
            return Err(format!("routine con {n} variabili locali a {addr:#x}"));
        }
        let mut pc = addr + 1;
        let mut locals = vec![0u16; n];
        if self.version <= 4 {
            for l in locals.iter_mut() {
                *l = self.word(pc);
                pc += 2;
            }
        }
        for (i, a) in args.iter().enumerate().take(n) {
            locals[i] = *a;
        }
        self.frames.push(Frame {
            ret_pc: self.pc,
            locals,
            store,
            args: args.len().min(7) as u8,
            stack_base: self.stack.len(),
        });
        self.pc = pc;
        Ok(())
    }

    fn ret(&mut self, v: u16) {
        if self.frames.len() <= 1 {
            self.state = RunState::Error("ritorno dalla routine principale".into());
            return;
        }
        let f = self.frames.pop().unwrap();
        self.stack.truncate(f.stack_base);
        self.pc = f.ret_pc;
        if let Some(s) = f.store {
            if let Err(e) = self.write_var(s, v) {
                self.state = RunState::Error(e);
            }
        }
    }

    // ---- oggetti ------------------------------------------------------------

    fn obj_addr(&self, o: u16) -> Result<usize, String> {
        if o == 0 {
            return Err("operazione sull'oggetto 0".into());
        }
        let base = self.word(0x0A) as usize;
        Ok(if self.version <= 3 { base + 31 * 2 + (o as usize - 1) * 9 } else { base + 63 * 2 + (o as usize - 1) * 14 })
    }
    fn attr(&self, o: u16, a: u16) -> Result<bool, String> {
        let ad = self.obj_addr(o)? + a as usize / 8;
        Ok(self.mem[ad] & (0x80 >> (a % 8)) != 0)
    }
    fn set_attr(&mut self, o: u16, a: u16, on: bool) -> Result<(), String> {
        let ad = self.obj_addr(o)? + a as usize / 8;
        let bit = 0x80u8 >> (a % 8);
        let v = if on { self.mem[ad] | bit } else { self.mem[ad] & !bit };
        self.write_byte(ad, v)
    }
    fn rel(&self, o: u16, which: usize) -> Result<u16, String> {
        let a = self.obj_addr(o)?;
        Ok(if self.version <= 3 { u16::from(self.mem[a + 4 + which]) } else { self.word(a + 6 + 2 * which) })
    }
    fn set_rel(&mut self, o: u16, which: usize, v: u16) -> Result<(), String> {
        let a = self.obj_addr(o)?;
        if self.version <= 3 {
            self.write_byte(a + 4 + which, v as u8)
        } else {
            self.write_word(a + 6 + 2 * which, v)
        }
    }
    fn parent(&self, o: u16) -> Result<u16, String> {
        self.rel(o, 0)
    }
    fn sibling(&self, o: u16) -> Result<u16, String> {
        self.rel(o, 1)
    }
    fn child(&self, o: u16) -> Result<u16, String> {
        self.rel(o, 2)
    }
    fn prop_table(&self, o: u16) -> Result<usize, String> {
        let a = self.obj_addr(o)?;
        Ok(self.word(a + if self.version <= 3 { 7 } else { 12 }) as usize)
    }

    fn remove_obj(&mut self, o: u16) -> Result<(), String> {
        let p = self.parent(o)?;
        if p == 0 {
            return Ok(());
        }
        let sib = self.sibling(o)?;
        let first = self.child(p)?;
        if first == o {
            self.set_rel(p, 2, sib)?;
        } else {
            let mut c = first;
            let mut guard = 0;
            while c != 0 {
                let n = self.sibling(c)?;
                if n == o {
                    self.set_rel(c, 1, sib)?;
                    break;
                }
                c = n;
                guard += 1;
                if guard > 65535 {
                    return Err("albero degli oggetti ciclico".into());
                }
            }
        }
        self.set_rel(o, 0, 0)?;
        self.set_rel(o, 1, 0)
    }

    fn insert_obj(&mut self, o: u16, d: u16) -> Result<(), String> {
        self.remove_obj(o)?;
        let first = self.child(d)?;
        self.set_rel(o, 1, first)?;
        self.set_rel(d, 2, o)?;
        self.set_rel(o, 0, d)
    }

    /// Restituisce (numero, indirizzo dati, lunghezza) della proprietà che inizia a `a`.
    fn prop_at(&self, a: usize) -> (u16, usize, usize) {
        let b = self.mem[a];
        if self.version <= 3 {
            (u16::from(b & 31), a + 1, usize::from(b >> 5) + 1)
        } else if b & 0x80 != 0 {
            let l = usize::from(self.mem[a + 1] & 63);
            (u16::from(b & 63), a + 2, if l == 0 { 64 } else { l })
        } else {
            (u16::from(b & 63), a + 1, if b & 0x40 != 0 { 2 } else { 1 })
        }
    }
    fn first_prop(&self, o: u16) -> Result<usize, String> {
        let t = self.prop_table(o)?;
        Ok(t + 1 + 2 * self.mem[t] as usize)
    }
    fn find_prop(&self, o: u16, p: u16) -> Result<Option<(usize, usize)>, String> {
        let mut a = self.first_prop(o)?;
        loop {
            if self.mem[a] == 0 {
                return Ok(None);
            }
            let (n, d, l) = self.prop_at(a);
            if n == p {
                return Ok(Some((d, l)));
            }
            if n < p {
                return Ok(None);
            }
            a = d + l;
        }
    }
    fn get_prop(&self, o: u16, p: u16) -> Result<u16, String> {
        match self.find_prop(o, p)? {
            Some((d, 1)) => Ok(u16::from(self.mem[d])),
            Some((d, _)) => Ok(self.word(d)),
            None => Ok(self.word(self.word(0x0A) as usize + 2 * (p as usize - 1))),
        }
    }
    fn prop_len(&self, data_addr: usize) -> u16 {
        if data_addr == 0 {
            return 0;
        }
        let b = self.mem[data_addr - 1];
        if self.version <= 3 {
            u16::from(b >> 5) + 1
        } else if b & 0x80 != 0 {
            let l = u16::from(b & 63);
            if l == 0 {
                64
            } else {
                l
            }
        } else if b & 0x40 != 0 {
            2
        } else {
            1
        }
    }
    fn next_prop(&self, o: u16, p: u16) -> Result<u16, String> {
        let a = if p == 0 {
            self.first_prop(o)?
        } else {
            match self.find_prop(o, p)? {
                Some((d, l)) => d + l,
                None => return Err(format!("get_next_prop: proprietà {p} assente nell'oggetto {o}")),
            }
        };
        Ok(if self.mem[a] == 0 { 0 } else { self.prop_at(a).0 })
    }
    /// Valore della variabile globale `n` (0 = la prima). Serve ai frontend per
    /// leggere lo stato del gioco, es. il luogo del giocatore per la mappa.
    pub fn global(&self, n: usize) -> u16 {
        let g = self.word(0x0C) as usize + 2 * n;
        if g + 1 < self.mem.len() { self.word(g) } else { 0 }
    }

    /// La parola `i` della tabella indicata dalla variabile globale `n`. 0 se è
    /// fuori dalla memoria: serve ai frontend, non al gioco.
    pub fn table_word(&self, n: usize, i: usize) -> u16 {
        let a = self.global(n) as usize + 2 * i;
        if a + 1 < self.mem.len() { self.word(a) } else { 0 }
    }

    /// Vero se l'oggetto `o` ha l'attributo `a` (es. una porta aperta). Falso
    /// anche per numeri fuori dai limiti: serve ai frontend, non al gioco.
    pub fn object_attr(&self, o: u16, a: u16) -> bool {
        let max = if self.version <= 3 { 32 } else { 48 };
        let Ok(ad) = self.obj_addr(o) else { return false };
        o > 0 && a < max && self.mem.get(ad + a as usize / 8).is_some_and(|b| b & (0x80 >> (a % 8)) != 0)
    }

    /// Il parente dell'oggetto `o` nell'albero: 0 = chi lo contiene, 1 = il
    /// fratello successivo, 2 = il primo contenuto. 0 se non c'è o se i numeri
    /// sono fuori dai limiti: serve ai frontend (es. gli oggetti sulla mappa).
    pub fn object_relative(&self, o: u16, which: usize) -> u16 {
        if o == 0 || which > 2 {
            return 0;
        }
        match self.obj_addr(o) {
            Ok(a) if a + 14 <= self.mem.len() => self.rel(o, which).unwrap_or(0),
            _ => 0,
        }
    }

    pub fn object_name(&self, o: u16) -> Result<String, String> {
        let t = self.prop_table(o)?;
        if self.mem[t] == 0 {
            return Ok(String::new());
        }
        Ok(self.decode_string(t + 1).0)
    }

    // ---- testo ----------------------------------------------------------------

    /// Decodifica una stringa a `addr`; restituisce il testo e l'indirizzo successivo.
    pub fn decode_string(&self, addr: usize) -> (String, usize) {
        self.decode_inner(addr, true)
    }

    fn decode_inner(&self, addr: usize, allow_abbrev: bool) -> (String, usize) {
        let mut zc: Vec<u8> = Vec::new();
        let mut a = addr;
        while a + 1 < self.mem.len() {
            let w = self.word(a);
            a += 2;
            zc.extend_from_slice(&[((w >> 10) & 31) as u8, ((w >> 5) & 31) as u8, (w & 31) as u8]);
            if w & 0x8000 != 0 {
                break;
            }
        }
        let mut out = String::new();
        let mut shift = 0usize;
        let mut i = 0;
        while i < zc.len() {
            let z = zc[i];
            i += 1;
            match z {
                0 => {
                    out.push(' ');
                    shift = 0;
                }
                1..=3 => {
                    if i < zc.len() && allow_abbrev {
                        let idx = 32 * (z as usize - 1) + zc[i] as usize;
                        let tab = self.word(0x18) as usize;
                        let sa = self.word(tab + 2 * idx) as usize * 2;
                        out.push_str(&self.decode_inner(sa, false).0);
                    }
                    i += 1;
                    shift = 0;
                }
                4 => shift = 1,
                5 => shift = 2,
                _ => {
                    if shift == 2 && z == 6 {
                        if i + 1 < zc.len() {
                            let c = (u16::from(zc[i]) << 5) | u16::from(zc[i + 1]);
                            if let Some(ch) = text::zscii_to_char(c, &self.unicode) {
                                out.push(ch);
                            }
                        }
                        i += 2;
                    } else {
                        let c = self.alphabets.0[shift][z as usize - 6];
                        if let Some(ch) = text::zscii_to_char(c, &self.unicode) {
                            out.push(ch);
                        }
                    }
                    shift = 0;
                }
            }
        }
        (out, a)
    }

    fn print_str(&mut self, s: &str) {
        if let Some((_, buf)) = self.stream3.last_mut() {
            for ch in s.chars() {
                let z = text::char_to_zscii(ch, &self.unicode).unwrap_or(u16::from(b'?'));
                buf.push(z as u8);
            }
            return;
        }
        if !self.screen_on {
            return;
        }
        if self.cur_window == 1 && self.version >= 3 {
            for ch in s.chars() {
                let (r, c) = self.upper_cursor;
                if ch == '\n' {
                    self.upper_cursor = (r + 1, 0);
                    continue;
                }
                if r < self.upper.len() && c < self.screen_width {
                    self.upper[r][c] = ch;
                    self.upper_style[r][c] = self.style;
                }
                self.upper_cursor = (r, c + 1);
            }
        } else {
            self.output_push(s);
        }
    }

    /// Aggiunge testo alla finestra principale, annotando i cambi di stile.
    fn output_push(&mut self, s: &str) {
        let pos = self.output.len();
        let ultimo = self.output_styles.last().map_or(0, |&(_, st)| st);
        if ultimo != self.style {
            match self.output_styles.last_mut() {
                Some(r) if r.0 == pos => r.1 = self.style,
                _ => self.output_styles.push((pos, self.style)),
            }
        }
        self.output.push_str(s);
    }

    fn print_zscii(&mut self, z: u16) {
        if let Some(ch) = text::zscii_to_char(z, &self.unicode) {
            let mut b = [0u8; 4];
            self.print_str(ch.encode_utf8(&mut b));
        }
    }

    fn update_status(&mut self) {
        if self.version > 3 {
            return;
        }
        let g = self.word(0x0C) as usize;
        let loc = self.word(g);
        let location = if loc != 0 { self.object_name(loc).unwrap_or_default() } else { String::new() };
        let a = self.word(g + 2) as i16;
        let b = self.word(g + 4) as i16;
        let right = if self.mem[1] & 0x02 != 0 {
            format!("{}: {:02}:{:02}", self.label_time, a, b)
        } else {
            format!("{}: {}  {}: {}", self.label_score, a, self.label_moves, b)
        };
        self.status = Some(StatusLine { location, right });
    }

    fn tokenise(&mut self, text: usize, parse: usize, dict: usize, skip_unknown: bool) {
        let (start, len) = if self.version <= 4 {
            let mut l = 0;
            while self.mem[text + 1 + l] != 0 {
                l += 1;
            }
            (text + 1, l)
        } else {
            (text + 2, self.mem[text + 1] as usize)
        };
        let nsep = self.mem[dict] as usize;
        let seps: Vec<u8> = self.mem[dict + 1..dict + 1 + nsep].to_vec();
        let mut words: Vec<(usize, usize)> = Vec::new();
        let mut cur: Option<usize> = None;
        for i in 0..len {
            let c = self.mem[start + i];
            if c == b' ' {
                if let Some(s) = cur.take() {
                    words.push((s, i - s));
                }
            } else if seps.contains(&c) {
                if let Some(s) = cur.take() {
                    words.push((s, i - s));
                }
                words.push((i, 1));
            } else if cur.is_none() {
                cur = Some(i);
            }
        }
        if let Some(s) = cur {
            words.push((s, len - s));
        }
        let max = self.mem[parse] as usize;
        words.truncate(max);
        let entry_len = self.mem[dict + 1 + nsep] as usize;
        let count = self.word(dict + 2 + nsep) as i16;
        let entries = dict + 4 + nsep;
        let klen = if self.version <= 3 { 4 } else { 6 };
        for (n, &(pos, wl)) in words.iter().enumerate() {
            let zs: Vec<u16> = self.mem[start + pos..start + pos + wl].iter().map(|&b| u16::from(b)).collect();
            let key = text::encode_dict_word(&zs, self.version, &self.alphabets);
            let mut found = 0usize;
            for e in 0..count.unsigned_abs() as usize {
                let ea = entries + e * entry_len;
                if self.mem[ea..ea + klen] == key[..] {
                    found = ea;
                    break;
                }
            }
            let pa = parse + 2 + 4 * n;
            if skip_unknown && found == 0 {
                continue;
            }
            self.set_word(pa, found as u16);
            self.mem[pa + 2] = wl as u8;
            self.mem[pa + 3] = (start - text + pos) as u8;
        }
        self.mem[parse + 1] = words.len() as u8;
    }

    fn random(&mut self, n: i16) -> u16 {
        if n < 0 {
            let s = n.unsigned_abs();
            if s < 1000 {
                self.seq = Some((0, s));
            } else {
                self.seq = None;
                self.rng = u64::from(s) | 1;
            }
            return 0;
        }
        if n == 0 {
            self.seq = None;
            self.rng ^= 0x9E37_79B9_7F4A_7C15;
            return 0;
        }
        if let Some((c, s)) = self.seq {
            let c = c % s + 1;
            self.seq = Some((c, s));
            return (c - 1) % n as u16 + 1;
        }
        self.rng ^= self.rng << 13;
        self.rng ^= self.rng >> 7;
        self.rng ^= self.rng << 17;
        (self.rng % n as u64) as u16 + 1
    }

    fn snapshot(&self) -> Snapshot {
        Snapshot {
            dynamic: self.mem[..self.static_base()].to_vec(),
            stack: self.stack.clone(),
            frames: self.frames.clone(),
            pc: self.pc,
        }
    }

    // ---- ciclo di esecuzione ---------------------------------------------------

    fn read_operand(&mut self, t: u8) -> Result<Option<u16>, String> {
        Ok(match t {
            0 => Some(self.next_word()),
            1 => Some(u16::from(self.next_byte())),
            2 => {
                let v = self.next_byte();
                Some(self.read_var(v)?)
            }
            _ => None,
        })
    }

    fn read_operands(&mut self, types: &[u8]) -> Result<Vec<u16>, String> {
        let mut ops = Vec::with_capacity(8);
        'outer: for &t in types {
            for sh in [6, 4, 2, 0] {
                match self.read_operand((t >> sh) & 3)? {
                    Some(v) => ops.push(v),
                    None => break 'outer,
                }
            }
        }
        Ok(ops)
    }

    fn step(&mut self) -> Result<(), String> {
        let b = self.next_byte();
        if b == 0xBE && self.version >= 5 {
            let n = self.next_byte();
            let t = self.next_byte();
            let ops = self.read_operands(&[t])?;
            return self.exec_ext(n, &ops);
        }
        match b >> 6 {
            3 => {
                let t1 = self.next_byte();
                let types = if b == 0xEC || b == 0xFA { vec![t1, self.next_byte()] } else { vec![t1] };
                let ops = self.read_operands(&types)?;
                if b & 0x20 == 0 {
                    self.exec_2op(b & 0x1F, &ops)
                } else {
                    self.exec_var(b & 0x1F, &ops)
                }
            }
            2 => {
                let t = (b >> 4) & 3;
                if t == 3 {
                    self.exec_0op(b & 0x0F)
                } else {
                    let o = self.read_operand(t)?.unwrap();
                    self.exec_1op(b & 0x0F, o)
                }
            }
            _ => {
                let a = self.read_operand(if b & 0x40 != 0 { 2 } else { 1 })?.unwrap();
                let c = self.read_operand(if b & 0x20 != 0 { 2 } else { 1 })?.unwrap();
                self.exec_2op(b & 0x1F, &[a, c])
            }
        }
    }

    fn exec_2op(&mut self, op: u8, o: &[u16]) -> Result<(), String> {
        let a = *o.first().unwrap_or(&0);
        let b = *o.get(1).unwrap_or(&0);
        let (sa, sb) = (a as i16, b as i16);
        match op {
            1 => {
                let c = o[1..].iter().any(|&x| x == a);
                self.branch(c);
            }
            2 => self.branch(sa < sb),
            3 => self.branch(sa > sb),
            4 => {
                let v = (self.peek_var(a as u8)? as i16).wrapping_sub(1);
                self.poke_var(a as u8, v as u16)?;
                self.branch(v < sb);
            }
            5 => {
                let v = (self.peek_var(a as u8)? as i16).wrapping_add(1);
                self.poke_var(a as u8, v as u16)?;
                self.branch(v > sb);
            }
            6 => {
                let p = if a == 0 { 0 } else { self.parent(a)? };
                self.branch(p == b);
            }
            7 => self.branch(a & b == b),
            8 => self.store(a | b),
            9 => self.store(a & b),
            10 => {
                let r = if a == 0 { false } else { self.attr(a, b)? };
                self.branch(r);
            }
            11 => {
                if a != 0 {
                    self.set_attr(a, b, true)?
                }
            }
            12 => {
                if a != 0 {
                    self.set_attr(a, b, false)?
                }
            }
            13 => self.poke_var(a as u8, b)?,
            14 => self.insert_obj(a, b)?,
            15 => {
                let v = self.word((a as usize + 2 * b as usize) & 0xFFFF);
                self.store(v);
            }
            16 => {
                let v = u16::from(self.mem[(a as usize + b as usize) & 0xFFFF]);
                self.store(v);
            }
            17 => {
                let v = self.get_prop(a, b)?;
                self.store(v);
            }
            18 => {
                let v = if a == 0 { 0 } else { self.find_prop(a, b)?.map_or(0, |(d, _)| d as u16) };
                self.store(v);
            }
            19 => {
                let v = self.next_prop(a, b)?;
                self.store(v);
            }
            20 => self.store(sa.wrapping_add(sb) as u16),
            21 => self.store(sa.wrapping_sub(sb) as u16),
            22 => self.store(sa.wrapping_mul(sb) as u16),
            23 => {
                if sb == 0 {
                    return Err("divisione per zero".into());
                }
                self.store(sa.wrapping_div(sb) as u16);
            }
            24 => {
                if sb == 0 {
                    return Err("modulo per zero".into());
                }
                self.store(sa.wrapping_rem(sb) as u16);
            }
            25 => {
                let s = self.next_byte();
                self.call(a, &o[1..], Some(s))?;
            }
            26 => self.call(a, &o[1..], None)?,
            27 => {} // set_colour: ignorato
            28 => {
                let target = b as usize;
                if target == 0 || target > self.frames.len() {
                    return Err("throw verso un frame inesistente".into());
                }
                self.frames.truncate(target);
                self.ret(a);
            }
            _ => return Err(format!("istruzione 2OP {op} non valida")),
        }
        Ok(())
    }

    fn exec_1op(&mut self, op: u8, a: u16) -> Result<(), String> {
        match op {
            0 => self.branch(a == 0),
            1 => {
                let s = if a == 0 { 0 } else { self.sibling(a)? };
                self.store(s);
                self.branch(s != 0);
            }
            2 => {
                let c = if a == 0 { 0 } else { self.child(a)? };
                self.store(c);
                self.branch(c != 0);
            }
            3 => {
                let p = if a == 0 { 0 } else { self.parent(a)? };
                self.store(p);
            }
            4 => {
                let l = self.prop_len(a as usize);
                self.store(l);
            }
            5 => {
                let v = self.peek_var(a as u8)?.wrapping_add(1);
                self.poke_var(a as u8, v)?;
            }
            6 => {
                let v = self.peek_var(a as u8)?.wrapping_sub(1);
                self.poke_var(a as u8, v)?;
            }
            7 => {
                let s = self.decode_string(a as usize).0;
                self.print_str(&s);
            }
            8 => {
                let s = self.next_byte();
                self.call(a, &[], Some(s))?;
            }
            9 => {
                if a != 0 {
                    self.remove_obj(a)?
                }
            }
            10 => {
                if a != 0 {
                    let s = self.object_name(a)?;
                    self.print_str(&s);
                }
            }
            11 => self.ret(a),
            12 => self.pc = (self.pc as i64 + i64::from(a as i16) - 2) as usize,
            13 => {
                let s = self.decode_string(self.unpack_string(a)).0;
                self.print_str(&s);
            }
            14 => {
                let v = self.peek_var(a as u8)?;
                self.store(v);
            }
            15 => {
                if self.version <= 4 {
                    self.store(!a);
                } else {
                    self.call(a, &[], None)?;
                }
            }
            _ => unreachable!(),
        }
        Ok(())
    }

    fn exec_0op(&mut self, op: u8) -> Result<(), String> {
        match op {
            0 => self.ret(1),
            1 => self.ret(0),
            2 | 3 => {
                let (s, next) = self.decode_string(self.pc);
                self.pc = next;
                self.print_str(&s);
                if op == 3 {
                    self.print_str("\n");
                    self.ret(1);
                }
            }
            4 => {}
            5 => self.begin_save()?,
            6 => self.begin_restore()?,
            7 => {
                self.reset();
                self.restarted = true;
            }
            8 => {
                let v = self.pop()?;
                self.ret(v);
            }
            9 => {
                if self.version <= 4 {
                    self.pop()?;
                } else {
                    let f = self.frames.len() as u16;
                    self.store(f);
                }
            }
            10 => self.state = RunState::Quit,
            11 => self.print_str("\n"),
            12 => self.update_status(),
            13 => self.branch(true),
            15 => self.branch(true),
            _ => return Err(format!("istruzione 0OP {op} non valida")),
        }
        Ok(())
    }

    fn begin_save(&mut self) -> Result<(), String> {
        let data = quetzal::save(self);
        self.pending = Some(Pending::Save);
        self.state = RunState::NeedSave(data);
        Ok(())
    }

    fn begin_restore(&mut self) -> Result<(), String> {
        self.pending = Some(Pending::Restore);
        self.state = RunState::NeedRestore;
        Ok(())
    }

    fn exec_var(&mut self, op: u8, o: &[u16]) -> Result<(), String> {
        let a = *o.first().unwrap_or(&0);
        let b = *o.get(1).unwrap_or(&0);
        let c = *o.get(2).unwrap_or(&0);
        match op {
            0 | 12 => {
                let s = self.next_byte();
                self.call(a, &o[1.min(o.len())..], Some(s))?;
            }
            25 | 26 => self.call(a, &o[1.min(o.len())..], None)?,
            1 => self.write_word((a as usize + 2 * b as usize) & 0xFFFF, c)?,
            2 => self.write_byte((a as usize + b as usize) & 0xFFFF, c as u8)?,
            3 => match self.find_prop(a, b)? {
                Some((d, 1)) => self.write_byte(d, c as u8)?,
                Some((d, _)) => self.write_word(d, c)?,
                None => return Err(format!("put_prop: proprietà {b} assente nell'oggetto {a}")),
            },
            4 => {
                if self.version <= 3 {
                    self.update_status();
                }
                self.pending = Some(Pending::Line { text: a as usize, parse: b as usize, store: self.version >= 5 });
                self.state = RunState::NeedLine;
            }
            5 => self.print_zscii(a),
            6 => self.print_str(&(a as i16).to_string()),
            7 => {
                let r = self.random(a as i16);
                self.store(r);
            }
            8 => self.push(a),
            9 => {
                let v = self.pop()?;
                self.poke_var(a as u8, v)?;
            }
            10 => {
                let n = a as usize;
                self.upper_height = n;
                self.upper.resize(n, vec![' '; self.screen_width]);
                self.upper_style.resize(n, vec![0; self.screen_width]);
                if self.version == 3 {
                    for r in &mut self.upper {
                        r.iter_mut().for_each(|x| *x = ' ');
                    }
                    for r in &mut self.upper_style {
                        r.iter_mut().for_each(|x| *x = 0);
                    }
                }
                if self.upper_cursor.0 >= n {
                    self.upper_cursor = (0, 0);
                }
            }
            11 => {
                self.cur_window = a as u8;
                if a == 1 {
                    self.upper_cursor = (0, 0);
                }
            }
            13 => match a as i16 {
                -1 => {
                    self.upper.clear();
                    self.upper_style.clear();
                    self.upper_height = 0;
                    self.cur_window = 0;
                    self.cleared = true;
                    self.output.clear();
                    self.output_styles.clear();
                }
                -2 => {
                    for r in &mut self.upper {
                        r.iter_mut().for_each(|x| *x = ' ');
                    }
                    self.cleared = true;
                    self.output.clear();
                    self.output_styles.clear();
                }
                0 => {
                    self.cleared = true;
                    self.output.clear();
                    self.output_styles.clear();
                }
                1 => {
                    for r in &mut self.upper {
                        r.iter_mut().for_each(|x| *x = ' ');
                    }
                }
                _ => {}
            },
            14 => {
                if self.cur_window == 1 {
                    let (r, c) = self.upper_cursor;
                    if r < self.upper.len() {
                        for x in self.upper[r][c.min(self.screen_width)..].iter_mut() {
                            *x = ' ';
                        }
                        for x in self.upper_style[r][c.min(self.screen_width)..].iter_mut() {
                            *x = self.style;
                        }
                    }
                }
            }
            15 => {
                if self.cur_window == 1 {
                    self.upper_cursor = ((a as usize).saturating_sub(1), (b as usize).saturating_sub(1));
                }
            }
            16 => {
                let (r, c) = self.upper_cursor;
                self.write_word(a as usize, r as u16 + 1)?;
                self.write_word(a as usize + 2, c as u16 + 1)?;
            }
            17 => {
                // Stile 0 = normale; gli altri si combinano.
                self.style = if a == 0 { 0 } else { self.style | (a as u8 & 0x0F) };
            }
            18 | 21 => {} // buffering, suoni: ignorati
            19 => match a as i16 {
                1 => self.screen_on = true,
                -1 => self.screen_on = false,
                3 => self.stream3.push((b as usize, Vec::new())),
                -3 => {
                    if let Some((t, buf)) = self.stream3.pop() {
                        self.write_word(t, buf.len() as u16)?;
                        for (i, z) in buf.iter().enumerate() {
                            self.write_byte(t + 2 + i, *z)?;
                        }
                    }
                }
                _ => {}
            },
            20 => {}
            22 => {
                self.pending = Some(Pending::Char);
                self.state = RunState::NeedChar;
            }
            23 => {
                let form = if o.len() > 3 { o[3] } else { 0x82 };
                let len = (form & 0x7F) as usize;
                let mut found = 0u16;
                for i in 0..c as usize {
                    let ea = b as usize + i * len;
                    let v = if form & 0x80 != 0 { self.word(ea) } else { u16::from(self.mem[ea]) };
                    if v == a {
                        found = ea as u16;
                        break;
                    }
                }
                self.store(found);
                self.branch(found != 0);
            }
            24 => self.store(!a),
            27 => {
                let dict = if o.len() > 2 && c != 0 { c as usize } else { self.word(8) as usize };
                let flag = o.len() > 3 && o[3] != 0;
                self.tokenise(a as usize, b as usize, dict, flag);
            }
            28 => {
                let zs: Vec<u16> = (0..b as usize).map(|i| u16::from(self.mem[a as usize + c as usize + i])).collect();
                let e = text::encode_dict_word(&zs, self.version, &self.alphabets);
                let dst = o[3] as usize;
                for (i, x) in e.iter().enumerate() {
                    self.write_byte(dst + i, *x)?;
                }
            }
            29 => {
                let size = c as i16;
                let n = size.unsigned_abs() as usize;
                if b == 0 {
                    for i in 0..n {
                        self.write_byte(a as usize + i, 0)?;
                    }
                } else if size < 0 || (b as usize) < (a as usize) {
                    for i in 0..n {
                        let v = self.mem[a as usize + i];
                        self.write_byte(b as usize + i, v)?;
                    }
                } else {
                    for i in (0..n).rev() {
                        let v = self.mem[a as usize + i];
                        self.write_byte(b as usize + i, v)?;
                    }
                }
            }
            30 => {
                let h = if o.len() > 2 { c as usize } else { 1 };
                let skip = if o.len() > 3 { o[3] as usize } else { 0 };
                let mut p = a as usize;
                for row in 0..h {
                    if row > 0 {
                        self.print_str("\n");
                    }
                    for _ in 0..b {
                        let z = u16::from(self.mem[p]);
                        self.print_zscii(z);
                        p += 1;
                    }
                    p += skip;
                }
            }
            31 => {
                let n = self.frames.last().map_or(0, |f| f.args);
                self.branch(a <= u16::from(n));
            }
            _ => return Err(format!("istruzione VAR {op} non valida")),
        }
        Ok(())
    }

    fn exec_ext(&mut self, op: u8, o: &[u16]) -> Result<(), String> {
        let a = *o.first().unwrap_or(&0);
        let b = *o.get(1).unwrap_or(&0);
        match op {
            0 => {
                if !o.is_empty() {
                    // salvataggio di una tabella: non supportato
                    self.store(0);
                } else {
                    self.begin_save()?;
                }
            }
            1 => {
                if !o.is_empty() {
                    self.store(0);
                } else {
                    self.begin_restore()?;
                }
            }
            2 => {
                let p = b as i16;
                let r = if p >= 0 { a.checked_shl(p as u32).unwrap_or(0) } else { a.checked_shr(p.unsigned_abs() as u32).unwrap_or(0) };
                self.store(r);
            }
            3 => {
                let p = b as i16;
                let v = a as i16;
                let r = if p >= 0 {
                    v.checked_shl(p as u32).unwrap_or(0)
                } else {
                    v >> p.unsigned_abs().min(15)
                };
                self.store(r as u16);
            }
            4 => {
                let prev = if a == 1 || a == 0 { 1 } else { 0 };
                self.store(prev);
            }
            9 => {
                // save_undo: il pc dello snapshot punta al byte di store
                self.undo = Some(self.snapshot());
                self.store(1);
            }
            10 => match self.undo.clone() {
                Some(s) => {
                    let n = s.dynamic.len();
                    self.mem[..n].copy_from_slice(&s.dynamic);
                    self.stack = s.stack;
                    self.frames = s.frames;
                    self.pc = s.pc;
                    self.store(2);
                }
                None => self.store(0),
            },
            11 => {
                if let Some(ch) = char::from_u32(u32::from(a)) {
                    let mut buf = [0u8; 4];
                    self.print_str(ch.encode_utf8(&mut buf));
                }
            }
            12 => self.store(3),
            _ => return Err(format!("istruzione EXT {op} non valida")),
        }
        Ok(())
    }
}
