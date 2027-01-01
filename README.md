# Kung Fu Master - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Kung Fu Master** (ASCII, 1984) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 10,713 bytes of code and 5,671 of named data; not one byte unassigned.
- **42.6 %** of the instructions commented, 773 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The key phase, played through: [THE VASES](docs/THE-VASES.md).
- Where the piece of the key is, and why the three levels are one: [SECRETS](docs/SECRETS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/KungFuMaster-disassembly/>
(in Spanish: <https://antxiko.github.io/KungFuMaster-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `kungfumaster.rom` (sha1 `c1dfc86c...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
