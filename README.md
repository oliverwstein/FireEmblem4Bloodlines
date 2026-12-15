# Fire Emblem 4 Disassembly

A complete disassembly of *Fire Emblem: Seisen no Keifu* (*Genealogy of the Holy War*, Super Famicom, 1996, Japan version 1.0). Every byte of the ROM is built from source: the code as named, commented 65816 assembly organized by game system, the data as CSV and assembly tables, and the graphics, text and sound as editable files. The build reproduces the original ROM byte for byte, and it is shiftable: code and data can grow or move, and the assembler places everything after them and updates every reference, so changes do not break distant addresses. An English build (`--lang eng`) assembles the same source with translated text and graphics.

- [How Fire Emblem 4 Works](docs/guide/README.md): a guide to the engine, system by system, as a piece of software design.
- [Reference](docs/reference/README.md): formats, tables, RAM and limits for each system, and an index of every routine.
- [Where data lives](docs/MODDING_DATA.md): which files hold which data, and how they are built.
- [Tools](tools/README.md): the build pipeline and the asset tools.

[Fire Emblem 4: Bloodlines](https://github.com/oliverwstein/FireEmblem4Bloodlines) is built on this disassembly.

## Building

You need:

- Python 3 with [Pillow](https://pypi.org/project/pillow/) (`pip3 install pillow`).
- [64tass](https://sourceforge.net/projects/tass64/). On macOS: `brew install tass64`. On Windows, put `64tass.exe` in `tools/`.
- To check the build against the original: a headerless copy of the ROM named `fe4.sfc` in this directory (4,194,304 bytes). A copy with a 512-byte copier header can be fixed with `tail -c +513 original.smc > fe4.sfc`.

```sh
python3 build.py              # build FE4Disassembly.sfc and check it matches fe4.sfc
python3 build.py mod          # build without fe4.sfc, writing the game's checksums
python3 build.py --lang eng   # build the English FE4Disassembly_eng.sfc (8 MB ExHiROM)
python3 build.py test         # run the static checks and tool self-tests
python3 build.py clean        # remove generated files
```

On macOS and Linux, `./build.sh` runs `python3 build.py`. A build writes `labels.txt`, a symbol file Mesen and bsnes-plus can load.

Changes to this repository must keep `python3 build.py` matching the original ROM.

A mod built on the disassembly includes its files from `mod/mod.asm` and places them in the empty sections build.asm keeps at the end of each bank, sets its build options in `include/Config.h` (`--define NAME=VALUE` to build another value), and names its ROM, default language and checks in `project.toml`: see [Where data lives](docs/MODDING_DATA.md), section 3.

## Credits
This disassembly was made by [Oliver Stein](https://github.com/oliverwstein) from the partial disassembly of [Ultimage's](https://github.com/ulti-mage/FireEmblem4).
The title card comes from the venerable Project Naga translation, which the English build also used for most of Gen 2 until its dialogue was retranslated from the Japanese.
The English build's fonts and their licences are listed in [locales/eng/README.md](locales/eng/README.md).
The table and dialogue converters (`tools/csv_asm.py`, `tools/encode_dialogue.py`) follow Zane Avernathy's [c2a.py](https://github.com/ZaneAvernathy/FE5Tools/blob/main/c2a.py) and [process_dialogue.py](https://github.com/ZaneAvernathy/FireEmblem5/blob/master/TOOLS/process_dialogue.py).
