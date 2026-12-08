//! Salvataggi nel formato standard Quetzal (IFZS), compatibile con gli altri
//! interpreti (Frotz, Gargoyle, Parchment...).

use crate::vm::{Frame, Machine};

fn chunk(out: &mut Vec<u8>, id: &[u8; 4], data: &[u8]) {
    out.extend_from_slice(id);
    out.extend_from_slice(&(data.len() as u32).to_be_bytes());
    out.extend_from_slice(data);
    if data.len() % 2 == 1 {
        out.push(0);
    }
}

pub fn save(m: &Machine) -> Vec<u8> {
    // IFhd: release, serial, checksum, PC (che punta al byte di branch/store)
    let mut ifhd = Vec::with_capacity(13);
    ifhd.extend_from_slice(&m.mem[2..4]);
    ifhd.extend_from_slice(&m.mem[0x12..0x18]);
    ifhd.extend_from_slice(&m.mem[0x1C..0x1E]);
    let pc = m.pc as u32;
    ifhd.extend_from_slice(&pc.to_be_bytes()[1..]);

    // CMem: XOR con la memoria originale, compressione degli zeri
    let n = m.static_base();
    let mut cmem = Vec::new();
    let mut zeros = 0usize;
    for i in 0..n {
        let x = m.mem[i] ^ m.original[i];
        if x == 0 {
            zeros += 1;
            if zeros == 256 {
                cmem.extend_from_slice(&[0, 255]);
                zeros = 0;
            }
        } else {
            if zeros > 0 {
                cmem.extend_from_slice(&[0, (zeros - 1) as u8]);
                zeros = 0;
            }
            cmem.push(x);
        }
    }

    // Stks
    let mut stks = Vec::new();
    for (i, f) in m.frames.iter().enumerate() {
        let end = m.frames.get(i + 1).map_or(m.stack.len(), |n| n.stack_base);
        let eval = &m.stack[f.stack_base..end];
        let ret = f.ret_pc as u32;
        stks.extend_from_slice(&ret.to_be_bytes()[1..]);
        let mut flags = f.locals.len() as u8;
        if f.store.is_none() && i > 0 {
            flags |= 0x10;
        }
        stks.push(flags);
        stks.push(f.store.unwrap_or(0));
        stks.push(((1u16 << f.args) - 1) as u8);
        stks.extend_from_slice(&(eval.len() as u16).to_be_bytes());
        for l in &f.locals {
            stks.extend_from_slice(&l.to_be_bytes());
        }
        for w in eval {
            stks.extend_from_slice(&w.to_be_bytes());
        }
    }

    let mut body = Vec::new();
    body.extend_from_slice(b"IFZS");
    chunk(&mut body, b"IFhd", &ifhd);
    chunk(&mut body, b"CMem", &cmem);
    chunk(&mut body, b"Stks", &stks);
    let mut out = Vec::with_capacity(body.len() + 8);
    out.extend_from_slice(b"FORM");
    out.extend_from_slice(&(body.len() as u32).to_be_bytes());
    out.extend_from_slice(&body);
    out
}

pub fn restore(m: &mut Machine, data: &[u8]) -> Result<(), String> {
    if data.len() < 12 || &data[0..4] != b"FORM" || &data[8..12] != b"IFZS" {
        return Err("non è un salvataggio Quetzal".into());
    }
    let mut pos = 12;
    let (mut ifhd, mut mem_chunk, mut stks): (Option<&[u8]>, Option<(bool, &[u8])>, Option<&[u8]>) = (None, None, None);
    while pos + 8 <= data.len() {
        let id = &data[pos..pos + 4];
        let len = u32::from_be_bytes(data[pos + 4..pos + 8].try_into().unwrap()) as usize;
        let start = pos + 8;
        let end = start + len;
        if end > data.len() {
            return Err("file troncato".into());
        }
        let body = &data[start..end];
        match id {
            b"IFhd" => ifhd = Some(body),
            b"CMem" => mem_chunk = Some((true, body)),
            b"UMem" => mem_chunk = Some((false, body)),
            b"Stks" => stks = Some(body),
            _ => {}
        }
        pos = end + (len & 1);
    }
    let ifhd = ifhd.ok_or("manca IFhd")?;
    // Release e numero di serie (la data) non bastano: due build dello stesso
    // giorno hanno lo stesso serial ma memoria e indirizzi diversi. Si guarda
    // anche il checksum, se il gioco ne ha uno.
    let checksum_diverso = ifhd.len() >= 10 && m.mem[0x1C..0x1E] != [0, 0]
        && ifhd[8..10] != m.mem[0x1C..0x1E];
    if ifhd.len() < 13 || ifhd[0..2] != m.mem[2..4] || ifhd[2..8] != m.mem[0x12..0x18] || checksum_diverso {
        return Err("il salvataggio è di un altro gioco o di un'altra versione".into());
    }
    let pc = (usize::from(ifhd[10]) << 16) | (usize::from(ifhd[11]) << 8) | usize::from(ifhd[12]);
    let (compressed, mbody) = mem_chunk.ok_or("manca la memoria")?;
    let stks = stks.ok_or("manca lo stack")?;

    let n = m.static_base();
    let mut dynamic = m.original[..n].to_vec();
    if compressed {
        let mut i = 0usize;
        let mut j = 0usize;
        while j < mbody.len() {
            let b = mbody[j];
            j += 1;
            if b == 0 {
                let run = usize::from(*mbody.get(j).ok_or("CMem troncato")?) + 1;
                j += 1;
                i += run;
            } else {
                if i >= n {
                    return Err("CMem troppo lungo".into());
                }
                dynamic[i] ^= b;
                i += 1;
            }
        }
    } else {
        if mbody.len() != n {
            return Err("UMem di dimensione errata".into());
        }
        dynamic.copy_from_slice(mbody);
    }

    let mut frames = Vec::new();
    let mut stack = Vec::new();
    let mut p = 0usize;
    while p < stks.len() {
        if p + 8 > stks.len() {
            return Err("Stks troncato".into());
        }
        let ret = (usize::from(stks[p]) << 16) | (usize::from(stks[p + 1]) << 8) | usize::from(stks[p + 2]);
        let flags = stks[p + 3];
        let var = stks[p + 4];
        let argmask = stks[p + 5];
        let evn = usize::from(u16::from_be_bytes([stks[p + 6], stks[p + 7]]));
        p += 8;
        let nloc = usize::from(flags & 0x0F);
        if p + 2 * (nloc + evn) > stks.len() {
            return Err("Stks troncato".into());
        }
        let rd = |k: usize| u16::from_be_bytes([stks[k], stks[k + 1]]);
        let locals: Vec<u16> = (0..nloc).map(|k| rd(p + 2 * k)).collect();
        p += 2 * nloc;
        let base = stack.len();
        for k in 0..evn {
            stack.push(rd(p + 2 * k));
        }
        p += 2 * evn;
        let first = frames.is_empty();
        frames.push(Frame {
            ret_pc: ret,
            locals,
            store: if first || flags & 0x10 != 0 { None } else { Some(var) },
            args: argmask.count_ones() as u8,
            stack_base: base,
        });
    }
    if frames.is_empty() {
        return Err("stack vuoto".into());
    }
    m.mem[..n].copy_from_slice(&dynamic);
    m.stack = stack;
    m.frames = frames;
    m.pc = pc;
    Ok(())
}
