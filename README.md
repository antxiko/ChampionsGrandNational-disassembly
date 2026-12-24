# Champions - Grand National - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Champions - Grand National** (Pony / Ponyca, 1984) for the MSX, a tape with a BASIC loader and a 23,264-byte machine code game.

- **100 %** of the binary explained: 9,968 bytes of code and 13,296 of named data; not one byte unassigned.
- **48.0 %** of the instructions commented, 441 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The nine obstacles, where to jump them from and the whole course: [THE OBSTACLES](docs/THE-OBSTACLES.md).
- The message for whoever copies it, the obstacle that never appears and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on a Z80 written in Python.

The site: <https://antxiko.github.io/ChampionsGrandNational-disassembly/>
(in Spanish: <https://antxiko.github.io/ChampionsGrandNational-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `grandnational.cas` (sha1 `29e573f4...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
