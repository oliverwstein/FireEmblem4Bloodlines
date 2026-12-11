# Fire Emblem 4: Bloodlines of the Holy War

An English mod of *Fire Emblem: Seisen no Keifu* created to be a definitive English version.
The mod is built on Oliver Stein's fully disassembled FE4 [source code](https://github.com/oliverwstein/FireEmblem4Disassembly), which provides far more control over the code than other FE4 mods have had. This project was inspired by the [Polished Crystal](https://github.com/rangi42/polishedcrystal) team and the incredible experience they built from the [Pokemon Crystal](https://github.com/pret/pokecrystal) disassembly.

Following their precedent, *Bloodlines of the Holy War* aims to present Fire Emblem 4 as it might have been if it was made with the benefit of hindsight. 

If you just want Kaga's game in good English, with clear menus and without bugs, build the [`faithful`](https://github.com/oliverwstein/FireEmblem4Bloodlines/tree/faithful) branch. You can even keep the Jealousy bug if you want. The full feature list is in [FAITHFUL_FEATURES.md](FAITHFUL_FEATURES.md).

Otherwise, welcome to **Fire Emblem 4: Bloodlines of the Holy War**.

[ROADMAP.md](ROADMAP.md) lists what is planned for each and what is done.

**Status:** in development; no release yet. The English translation is complete, but Gen 2 is cribbed from Project Naga until the new translation is complete.

## Building

The requirements are the disassembly's: see its [README](https://github.com/oliverwstein/FireEmblem4Disassembly#readme). Then:

```sh
python3 build.py
```

This writes `FE4Bloodlines_eng.sfc`, an 8 MB ExHiROM ROM. Bloodlines builds only the English ROM (`project.toml`); `python3 build.py test` checks it.

## Links

- [How Fire Emblem 4 Works](docs/guide/README.md): a guide to the engine.
- [Reference](docs/reference/README.md): formats, tables and limits, system by system.
