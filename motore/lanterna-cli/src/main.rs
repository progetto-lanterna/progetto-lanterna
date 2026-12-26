//! Frontend da terminale, per sviluppo e test.
//!
//! Uso: lanterna <story.z3|z5> [--script comandi.txt] [--seed N] [--save-dir DIR]

use std::io::{self, BufRead, Write};
use std::path::PathBuf;

use zmachine::{Machine, RunState};

const LOGO: &str = r"
  ____                       _   _
 |  _ \ _ __ ___   __ _  ___| |_| |_ ___
 | |_) | '__/ _ \ / _` |/ _ \ __| __/ _ \
 |  __/| | | (_) | (_| |  __/ |_| || (_) |
 |_|   |_|  \___/ \__, |\___|\__|\__\___/
                  |___/
   _       _    _   _ _____ _____ ____  _   _    _
  | |     / \  | \ | |_   _| ____|  _ \| \ | |  / \
  | |    / _ \ |  \| | | | |  _| | |_) |  \| | / _ \
  | |___/ ___ \| |\  | | | | |___|  _ <| |\  |/ ___ \
  |_____/_/   \_\_| \_| |_| |_____|_| \_\_| \_/_/   \_\
";

fn main() {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let mut story = None;
    let mut script: Option<PathBuf> = None;
    let mut seed: u64 = 0x5EED_1A47;
    let mut save_dir = PathBuf::from(".");
    let mut i = 0;
    while i < args.len() {
        match args[i].as_str() {
            "--script" => {
                i += 1;
                script = Some(PathBuf::from(&args[i]));
            }
            "--seed" => {
                i += 1;
                seed = args[i].parse().expect("seed numerico");
            }
            "--save-dir" => {
                i += 1;
                save_dir = PathBuf::from(&args[i]);
            }
            s => story = Some(PathBuf::from(s)),
        }
        i += 1;
    }
    let story = story.expect("uso: lanterna <story> [--script file] [--seed N] [--save-dir DIR]");
    let data = std::fs::read(&story).expect("impossibile leggere la story");
    let stem = story.file_stem().unwrap().to_string_lossy().to_string();
    let mut m = Machine::new(data, seed).unwrap_or_else(|e| panic!("{e}"));
    // Il logo del progetto solo quando si gioca davvero: con --script l'output
    // deve restare quello del gioco (lo confrontano i test).
    if script.is_none() {
        println!("{LOGO}");
    }

    let mut scripted: Option<std::vec::IntoIter<String>> = script.map(|p| {
        std::fs::read_to_string(p)
            .expect("script illeggibile")
            .lines()
            .filter(|l| !l.trim_start().starts_with('#'))
            .map(String::from)
            .collect::<Vec<_>>()
            .into_iter()
    });
    let stdin = io::stdin();
    let mut last_status = None;
    let read_line = |prompt_echo: bool, scripted: &mut Option<std::vec::IntoIter<String>>| -> Option<String> {
        if let Some(it) = scripted {
            let l = it.next()?;
            if prompt_echo {
                println!("{l}");
            }
            return Some(l);
        }
        let mut s = String::new();
        if stdin.lock().read_line(&mut s).ok()? == 0 {
            return None;
        }
        Some(s.trim_end().to_string())
    };

    loop {
        let st = m.run(10_000_000);
        if m.take_cleared() {
            println!();
        }
        let out = m.take_output();
        if m.version > 3 {
            let up: Vec<String> = m.upper_window().into_iter().filter(|l| !l.is_empty()).collect();
            if !up.is_empty() && Some(up.join("|")) != last_status {
                println!("[{}]", up.join(" | "));
                last_status = Some(up.join("|"));
            }
        } else if let Some(s) = m.status_line() {
            let line = format!("[{} — {}]", s.location, s.right);
            if Some(line.clone()) != last_status {
                println!("{line}");
                last_status = Some(line);
            }
        }
        print!("{out}");
        io::stdout().flush().ok();
        match st {
            RunState::NeedLine => match read_line(true, &mut scripted) {
                Some(l) => m.provide_line(&l),
                None => break,
            },
            RunState::NeedChar => {
                // Con uno script il «premi un tasto» riceve Invio da solo: le righe
                // dello script sono solo comandi.
                let c = if scripted.is_some() {
                    '\n'
                } else {
                    read_line(true, &mut scripted).unwrap_or_default().chars().next().unwrap_or('\n')
                };
                m.provide_char(c);
            }
            RunState::NeedSave(bytes) => {
                let p = save_dir.join(format!("{stem}.qzl"));
                let ok = std::fs::write(&p, bytes).is_ok();
                eprintln!("[salvato in {}: {}]", p.display(), if ok { "ok" } else { "errore" });
                m.complete_save(ok);
            }
            RunState::NeedRestore => {
                let p = save_dir.join(format!("{stem}.qzl"));
                let d = std::fs::read(&p).ok();
                eprintln!("[caricamento da {}: {}]", p.display(), if d.is_some() { "ok" } else { "file assente" });
                m.complete_restore(d.as_deref());
            }
            RunState::Quit => break,
            RunState::Error(e) => {
                eprintln!("\n[errore dell'interprete: {e}]");
                std::process::exit(2);
            }
            RunState::Running => {
                eprintln!("[troppe istruzioni senza input: ciclo infinito?]");
                std::process::exit(3);
            }
        }
    }
}
