# Gang Master - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Gang Master** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 12,732 bytes of program and 3,652 of named data; not one byte unassigned.
- All **294 lines of BASIC** explained, 30 named routines.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The whole game is BASIC, with no machine code. As text, in `src/gangmaster.bas`.
- The whole adventure, translated: [THE STORY](docs/THE-STORY.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/Gang Master-disassembly/>
(in Spanish: <https://antxiko.github.io/Gang Master-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `gangmaster.rom` (sha1 `1ce1ebbb...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
