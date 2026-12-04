# Fire Emblem 4: Bloodlines

A mod of *Fire Emblem: Seisen no Keifu* (Super Famicom, 1996), in English. The title is closer to the Japanese than the usual *Genealogy of the Holy War*: *Bloodlines of the Holy War*.

Bloodlines comes in two versions:

- **Faithful**, on the [`faithful`](https://github.com/oliverwstein/FireEmblem4Bloodlines/tree/faithful) branch: the game as released, with its engine bugs fixed and its slow parts sped up, and nothing about how it plays redesigned.
- **Bloodlines**, on this branch: Faithful plus new mechanics.

[ROADMAP.md](ROADMAP.md) lists what is planned for each and what is done. Faithful comes first.

It is built from [FireEmblem4Disassembly](https://github.com/oliverwstein/FireEmblem4Disassembly), a complete disassembly of the game that rebuilds the original ROM byte for byte and stays shiftable, so code and data can grow without breaking addresses. Changes that are useful for any work on the game (names, comments, documentation, tools, the translation) go into the disassembly first and are merged here.

**Status:** in development; no release yet. The English translation is in progress.

## Building

The requirements are the disassembly's: see its [README](https://github.com/oliverwstein/FireEmblem4Disassembly#readme). Then:

```sh
python3 build.py --lang eng
```

This writes `FE4Disassembly_eng.sfc`, an 8 MB ExHiROM ROM.

## Links

- [How Fire Emblem 4 Works](docs/guide/README.md): a guide to the engine.
- [Reference](docs/reference/README.md): formats, tables and limits, system by system.
