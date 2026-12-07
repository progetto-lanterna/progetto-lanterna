//! Codifica e decodifica del testo Z-machine (z-char, ZSCII, tabella Unicode).

/// Tabella Unicode predefinita per i codici ZSCII 155..=223 (Standard 1.1, §3.8.5.3).
/// Contiene tutte le lettere accentate italiane (à è é ì ò ù ecc.).
pub const DEFAULT_UNICODE: [char; 69] = [
    'ä', 'ö', 'ü', 'Ä', 'Ö', 'Ü', 'ß', '»', '«', 'ë', 'ï', 'ÿ', 'Ë', 'Ï', 'á', 'é', 'í', 'ó', 'ú',
    'ý', 'Á', 'É', 'Í', 'Ó', 'Ú', 'Ý', 'à', 'è', 'ì', 'ò', 'ù', 'À', 'È', 'Ì', 'Ò', 'Ù', 'â', 'ê',
    'î', 'ô', 'û', 'Â', 'Ê', 'Î', 'Ô', 'Û', 'å', 'Å', 'ø', 'Ø', 'ã', 'ñ', 'õ', 'Ã', 'Ñ', 'Õ', 'æ',
    'Æ', 'ç', 'Ç', 'þ', 'ð', 'Þ', 'Ð', '£', 'œ', 'Œ', '¡', '¿',
];

/// Alfabeti A0, A1, A2 espressi in ZSCII. In A2 la posizione 0 (z-char 6) è
/// l'escape a 10 bit e la posizione 1 (z-char 7) è l'a capo.
#[derive(Clone, Debug)]
pub struct Alphabets(pub [[u16; 26]; 3]);

impl Alphabets {
    pub fn default_v2plus() -> Self {
        let a0: Vec<u16> = (b'a'..=b'z').map(u16::from).collect();
        let a1: Vec<u16> = (b'A'..=b'Z').map(u16::from).collect();
        let a2s = b"  0123456789.,!?_#'\"/\\-:()";
        let mut a2: Vec<u16> = a2s.iter().map(|&c| u16::from(c)).collect();
        a2[0] = 0;
        a2[1] = 13;
        Alphabets([
            a0.try_into().unwrap(),
            a1.try_into().unwrap(),
            a2.try_into().unwrap(),
        ])
    }

    pub fn from_table(mem: &[u8], addr: usize) -> Self {
        let mut t = [[0u16; 26]; 3];
        for (a, row) in t.iter_mut().enumerate() {
            for (i, c) in row.iter_mut().enumerate() {
                *c = u16::from(mem[addr + a * 26 + i]);
            }
        }
        t[2][0] = 0;
        t[2][1] = 13;
        Alphabets(t)
    }

    /// Cerca un carattere ZSCII negli alfabeti: (alfabeto, posizione).
    pub fn find(&self, c: u16) -> Option<(usize, usize)> {
        for a in 0..3 {
            let start = if a == 2 { 2 } else { 0 };
            if let Some(p) = self.0[a][start..].iter().position(|&x| x == c) {
                return Some((a, p + start));
            }
        }
        None
    }
}

/// Converte un codice ZSCII di output in carattere.
pub fn zscii_to_char(c: u16, unicode: &[char]) -> Option<char> {
    match c {
        0 => None,
        9 => Some('\t'),
        13 => Some('\n'),
        32..=126 => Some(c as u8 as char),
        155..=251 => unicode.get((c - 155) as usize).copied().or(Some('?')),
        _ => Some('?'),
    }
}

/// Converte un carattere di input in ZSCII (None se non rappresentabile).
pub fn char_to_zscii(ch: char, unicode: &[char]) -> Option<u16> {
    match ch {
        '\n' | '\r' => Some(13),
        ' '..='~' => Some(ch as u16),
        _ => unicode.iter().position(|&u| u == ch).map(|p| 155 + p as u16),
    }
}

/// Codifica una parola per il dizionario: 6 z-char (v1-3, 4 byte) o 9 (v4+, 6 byte).
pub fn encode_dict_word(zscii: &[u16], version: u8, alph: &Alphabets) -> Vec<u8> {
    let n = if version <= 3 { 6 } else { 9 };
    let mut zc: Vec<u8> = Vec::with_capacity(n + 4);
    for &c in zscii {
        if zc.len() >= n {
            break;
        }
        match alph.find(c) {
            Some((0, p)) => zc.push(p as u8 + 6),
            Some((a, p)) => {
                zc.push(if a == 1 { 4 } else { 5 });
                zc.push(p as u8 + 6);
            }
            None => {
                zc.extend_from_slice(&[5, 6, ((c >> 5) & 31) as u8, (c & 31) as u8]);
            }
        }
    }
    zc.truncate(n);
    while zc.len() < n {
        zc.push(5);
    }
    let mut out = Vec::with_capacity(n / 3 * 2);
    for (i, ch) in zc.chunks(3).enumerate() {
        let mut w: u16 = (u16::from(ch[0]) << 10) | (u16::from(ch[1]) << 5) | u16::from(ch[2]);
        if i == n / 3 - 1 {
            w |= 0x8000;
        }
        out.extend_from_slice(&w.to_be_bytes());
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn accenti_italiani_nella_tabella() {
        for c in ['à', 'è', 'é', 'ì', 'ò', 'ù', 'È'] {
            let z = char_to_zscii(c, &DEFAULT_UNICODE).unwrap();
            assert_eq!(zscii_to_char(z, &DEFAULT_UNICODE), Some(c));
        }
    }

    #[test]
    fn codifica_v3() {
        let alph = Alphabets::default_v2plus();
        let w: Vec<u16> = "mailbox".bytes().map(u16::from).collect();
        let e = encode_dict_word(&w, 3, &alph);
        assert_eq!(e.len(), 4);
        assert!(e[2] & 0x80 != 0);
    }
}
