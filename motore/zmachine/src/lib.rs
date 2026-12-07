//! Nucleo dell'interprete Z-machine del Progetto Lanterna.
//!
//! Supporta le versioni 3, 4, 5, 7 e 8 dello standard Z-machine 1.1,
//! con salvataggi Quetzal e annulla (undo). Non fa I/O: il frontend
//! (terminale, browser, app desktop) dialoga con la VM tramite `RunState`.

pub mod quetzal;
pub mod text;
mod vm;

pub use vm::{Machine, RunState, StatusLine};
