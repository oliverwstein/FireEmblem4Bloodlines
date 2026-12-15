# Fire Emblem 4: Bloodlines — Faithful

*Fire Emblem: Seisen no Keifu* (Super Famicom, 1996) in English, with its engine bugs fixed and its slow parts sped up, and nothing about how it plays redesigned. The title is closer to the Japanese than the usual *Genealogy of the Holy War*: *Bloodlines of the Holy War*.

This is the `faithful` branch of **Bloodlines**. The `main` branch builds on it with new mechanics; this branch stays the original game. [ROADMAP.md](ROADMAP.md) lists what is planned and what is done.

It is built from [FireEmblem4Disassembly](https://github.com/oliverwstein/FireEmblem4Disassembly), a complete disassembly of the game that rebuilds the original ROM byte for byte and stays shiftable, so code and data can grow without breaking addresses. Changes that are useful for any work on the game (names, comments, documentation, tools, the translation) go into the disassembly first and are merged here.

**Status:** in development; no release yet. The story dialogue is all translated from the Japanese, and is being revised.

## Building

The requirements are the disassembly's: see its [README](https://github.com/oliverwstein/FireEmblem4Disassembly#readme). Then:

```sh
python3 build.py
```

This writes `FE4Bloodlines_eng.sfc`, an 8 MB ExHiROM ROM. Bloodlines builds only the English ROM (`project.toml`); `python3 build.py test` checks it.

## Links

- [How Fire Emblem 4 Works](docs/guide/README.md): a guide to the engine.
- [Reference](docs/reference/README.md): formats, tables and limits, system by system.
