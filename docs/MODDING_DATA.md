# Modding: where things are, how to add them, where they fit

Where the game's editable data lives, what to touch to add a class, item, character, skill or castle facility, and where new code, data, RAM and save state can go. The checks in `python3 build.py test` catch the usual mistakes; they are listed at the end.

## 1. Where data lives

| Domain | Location | Format |
|---|---|---|
| Characters, holy blood, love, children | [data/character/](../data/character/) | CSVs (`tools/csv_asm.py`) and `.asm` tables |
| Classes | [data/class/](../data/class/) | CSVs and `.asm` tables |
| Items, broken weapons, item icons and sorting | [data/item/](../data/item/), [gfx/icons/ItemIcons.json](../gfx/icons/ItemIcons.json) | CSVs and `.asm` tables |
| Terrain and movement costs | [data/terrain/](../data/terrain/) | CSVs |
| Chapter unit groups (`UNIT`) | [data/eventunit/](../data/eventunit/)`<chapter>/` | CSVs using [include/Deployment.h](../include/Deployment.h) constants |
| Epilogue, world map and AI tables | [data/epilogue/](../data/epilogue/), [data/worldmap/](../data/worldmap/), [data/ai/](../data/ai/) | CSVs |
| Dialogue name tables | [data/dialogue/](../data/dialogue/) | CSVs |
| Portraits, palettes | [data/portraits/](../data/portraits/), [data/palettes/](../data/palettes/) | CSV pointer tables, `bgr555()` palettes |
| Chapter events, castle and arena tables | [events/](../events/) | Macro-driven `.asm` per chapter |
| Dialogue and menu text | [text/dialogue/](../text/dialogue/), [text/menutext/](../text/menutext/) | Markdown scripts; Shift-JIS `.asm` |
| Graphics | [gfx/](../gfx/) | Authored sheets and manifests by system; compressed streams in `gfx/build/` |
| Audio | [audio/](../audio/) | Sequences, BRR samples, [audio/sound_data.asm](../audio/sound_data.asm) |
| Work RAM, save data | [include/wram/](../include/wram/), [include/Save.h](../include/Save.h) | `.virtual` blocks; the save slot's bit layout |

Generated sources are kept out of the source tree, at the same paths under `.build/gen/`, which `build.py` passes to 64tass with `-I`; the source includes them by their path from the repository root (`.include "data/class/ClassData.csv.asm"`, from any file). `data/offset/` exists only there: `tools/gen_offsets.py` writes its 13 offset tables (`*.csv.asm`) from the tables they index, on every build. The offset tables written by hand (`CharacterNameOffsets.csv`, `ClassNameOffsets.csv`, `ItemNameOffsets.csv`, `ItemDescriptionOffsets.csv`) sit beside their subject, because several entries share a string (`Paladin` and `PaladinF`).

A CSV becomes a `.csv.asm` at the same path under `.build/gen/` (`tools/csv_asm.py`): the header's first cell is the directive each row is made with, the other cells name its fields. A table of tables (`.tables .byte` in the first cell: `ClassTables.csv`, `ItemTables.csv`, `PlayableCharacterTables.csv`) has a row per ID and a column per table (`TABLE`, or `TABLE.FIELD` for a table of several bytes a row); each table becomes a `.segment` that the source expands where the table sits (`#ClassWeakness`), and ends at its first empty row. A new table for those IDs is a new column there. `CharacterData.csv` and `ItemData.csv` hold several structs: each row names itself in the column of its struct, and its fields are that struct's parameters in `include/`, so a column is named for the parameter it fills (`Strength`, `CharacterID`).

## 2. How to add...

IDs are the rows of the main tables, in order: characters are the rows of `CharacterData.csv` from 1, classes those of `ClassData.csv` from 0, items those of `ItemData.csv` from 0 (`tools/gen_offsets.py` writes them to `.build/gen/data/*/{Character,Class,Item}IDs.csv.asm`). Adding a row in the middle renumbers everything after it, so add at the end unless every table indexed by that ID gets a row in the same place. `tools/check_tables.py` checks that the named rows of the tables below sit at their ID.

### A class

1. [ClassData.csv](../data/class/ClassData.csv): the row (stats, growths, caps, promotion level, skills, weapon ranks, movement type).
2. Names: [text/menutext/ClassNames.asm](../text/menutext/ClassNames.asm) and its row in [ClassNameOffsets.csv](../data/class/ClassNameOffsets.csv); the dialogue name in [data/dialogue/DialogueClassNames.csv](../data/dialogue/DialogueClassNames.csv). A localized build has its own `ClassNames.asm` under `locales/<lang>/`.
3. A row in [ClassTables.csv](../data/class/ClassTables.csv), a column per table: `ClassWeakness` (effectiveness bits), `ClassMapBattleFemaleSprites` and `ClassMapBattleWeaponTypes` (map battles), `ClassDefaultGenders` and `ClassBattleSceneWeights` (battle scene). Also a row in `ClassPortraitDataIDs.csv` (class card) and `ClassMapSpriteAssignment.asm` (map sprite).
4. Battle animations: records in `aBattleAnimationLookup` ([engine/battle_scene/animations.asm](../engine/battle_scene/animations.asm)), one per weapon category and gender the class fights with; without them the class takes the first record's animation.
5. Promotion: the target class of each character who promotes into it is the `PromotionTable` column of [data/character/PlayableCharacterTables.csv](../data/character/PlayableCharacterTables.csv) (by character, not class).
6. Map sprite graphics: `gfx/map_sprites/` (`tools/map_sprites.py`).

### An item

1. [ItemData.csv](../data/item/ItemData.csv): the row, as a weapon/staff or a plain item. The broken weapons are rows too (`Broken…`); [BrokenWeaponData.csv](../data/item/BrokenWeaponData.csv) gives each weapon type its broken item.
2. Names: [text/menutext/ItemNames.asm](../text/menutext/ItemNames.asm) with [ItemNameOffsets.csv](../data/item/ItemNameOffsets.csv); [ItemDescriptions.asm](../text/menutext/ItemDescriptions.asm) with [ItemDescriptionOffsets.csv](../data/item/ItemDescriptionOffsets.csv); [data/dialogue/DialogueItemNames.csv](../data/dialogue/DialogueItemNames.csv).
3. Its icon: [gfx/icons/ItemIcons.json](../gfx/icons/ItemIcons.json) (`tools/item_icons.py` writes `ItemIconOffsets.asm`).
4. A row in [ItemNameSortScores.asm](../data/item/ItemNameSortScores.asm) (the item window's sort; localized builds generate their own) and in [ItemTables.csv](../data/item/ItemTables.csv): `ItemAnimationCategories` (the battle animation's category and attack style; the entry for no item is in `engine/battle_scene/data.asm`) and `ItemBattleWeaponGraphics`. Their tables end at item 124; an item after that needs rows filled up to it, since a table ends at its first empty row.
5. A weapon with an effect of its own: the traits (`WeaponTrait…`, [include/Items.h](../include/Items.h)) dispatch through `aActionStructWeaponTraitEffects` and staves through `aActionStructStaffEffects` ([engine/battle/battle.asm](../engine/battle/battle.asm)); map magic has an effect per item from Fire on (`wMapMagicEffect` = item ID less Fire).
6. Every player item is an individual with its own durability: [PlayerItemTable.csv](../data/item/PlayerItemTable.csv) lists them (`PI_IronSword1`, ...), and a character's equipment in `CharacterData.csv` names one of those. Enemies name the item itself.

### A character

1. [CharacterData.csv](../data/character/CharacterData.csv): the row, as a static (Generation 1 and fixed Generation 2), dynamic (child: class and stats come from the parents) or enemy character.
2. Names: [text/menutext/CharacterNames.asm](../text/menutext/CharacterNames.asm) with [CharacterNameOffsets.csv](../data/character/CharacterNameOffsets.csv); [data/dialogue/DialogueCharacterNames.csv](../data/dialogue/DialogueCharacterNames.csv).
3. Portrait: [PortraitDataIDs.csv](../data/character/PortraitDataIDs.csv) (IDs after the last character are portraits used only in dialogue).
4. Playable characters: a row in [PlayableCharacterTables.csv](../data/character/PlayableCharacterTables.csv); a Generation 1 death quote in `Gen1PlayerDeathQuoteTable.csv`; the love tables (`MaleLoveDataIDs.csv`, `FemaleLoveDataIDs.csv`, `Gen1LoveBases.csv`, `Gen1LoveGrowths.csv` and the Generation 2 ones); a mother's children in `ChildrenData.csv`; the lovers' home castle lines (`LoverHomeCastleFlags.csv`, `data/dialogue/LoverHomeCastle*Lines.csv`).
5. To put the unit on a map: a row in the chapter's unit group (`data/eventunit/<chapter>/`) and an event that loads the group.

### A skill

1. Its ID: `SkillID…` in [include/Skills.h](../include/Skills.h) (`$00`-`$1D` are taken).
2. The bit that grants it: a personal skill is a bit of `Skills1`-`Skills3` in `CharacterData.csv` (`UnitSkill…`, [include/Characters.h](../include/Characters.h); two bits of `Skills3` are free), a class skill a bit of `ClassData.csv`'s skills (`ClassSkill…`, [include/Classes.h](../include/Classes.h)), an item skill one of `ItemData.csv`'s (`ItemSkill…`, [include/Items.h](../include/Items.h)).
3. A row in each of `aValidPersonalSkillTable`, `aValidClassSkillTable` and `aValidItemSkillTable` ([engine/units/skills.asm](../engine/units/skills.asm)): the bit that grants the skill from that source, or 0. The skill checks (`rlCheckIfUnitHasSpecifiedPersonalSkill` and the rest) read them.
4. What it does: a skill that can trigger in combat is listed in `aCombatSkillsTable` with its flag in `aCombatSkillsFlags` ([engine/battle/battle.asm](../engine/battle/battle.asm)), from which each round's `TriggerableSkills` are built; the skill's effect is code of its own.
5. Its name, description and icon in the skill window and status screen: `aSkillNameTextPointers`, the row texts, `aSkillWindowSkillIDTable` (the skills the window lists) in [engine/menus/skill_window.asm](../engine/menus/skill_window.asm), and the skill icon sheet.

### A castle facility or castle menu entry

The town has six buttons in two rows of three (`CASTLE_TOWN_*`, [include/Castle.h](../include/Castle.h)), all taken; a castle offers the facilities whose bits are set in byte `$05` of its location entry (`CastleFacility…`; bits 0-1 are free). A facility is a pair of steps in `aCastleScreenStepHandlers` ([engine/castle/castle_screen.asm](../engine/castle/castle_screen.asm)): a setup step that blanks the screen and builds it, and an input step. The keeper (`KEEPER_*`) picks the facility's lines, portrait and option list. The unit commands (`CASTLE_COMMAND_*`) are in [engine/castle/courtyard.asm](../engine/castle/courtyard.asm) and their rules in `unit_commands.asm`. See [docs/reference/castle.md](reference/castle.md).

## 3. Where new code and data go

`python3 tools/check_bank_space.py` lists each bank's used and free bytes (`--lang eng` for the English build, `--all` for every bank). In `build.asm` every gap up to a fixed address goes through `#FILL_TO` or `#END_BANK` ([include/Layout.h](../include/Layout.h)), so code that outgrows its bank stops the build with the bank and the size of the overflow.

**Slots.** New code and data need no change to `build.asm`. Every bank with free bytes ends in an empty section, a slot: `ModBank80Section` to `ModBankB3Section` in the code banks, and in the localized builds `ModBank75Section` to `ModBank7DSection` (the lower halves of banks `$75`-`$7D`, for data) and `ModBank35Section` to `ModBank3DSection` (their upper halves, at the `$35`-`$3D` mirror, for code). A mod includes its files from [mod/mod.asm](../mod/mod.asm), which is empty in the disassembly, and each file puts its routines and tables in a slot (`.section ModBank85Section` … `.endsection ModBank85Section`). An empty slot adds no bytes, so the original ROM is unchanged. Within a slot, sections are placed in include order.

**Changing a game routine.** A mod built on the disassembly takes the disassembly's later changes by merging them, and every line it changed in a game file is a line that can conflict. So:

- A bug fix is changed in place: it is the fix, and it is small.
- A feature lives in files of its own, in a slot, and the game's routine changes only where it calls into it: one `jsl` in place of the instructions it takes over, which the mod's routine then does itself before its own work. The rest of the game's file stays as the disassembly has it.
- A table the mod adds goes in a slot too; one the game reads by ID (classes, items, characters) gets a column in its ID's table of tables (`ClassTables.csv` and the others) and is read where the mod wants it.
- A choice made when building is a build option (`include/Config.h`, `.if`); one the player makes goes in the options (`wOptionSettings`, saved with the slot).
- State the mod keeps in a save: see section 4 (`tools/save_budget.py`) first.

```asm
; engine/battle/battle.asm, in the game's routine: one line in place of three.
        jsl rlModAttackSpeedForAdept    ; was: lda ...BattleAttackSpeed,b,x / clc / adc #20

; mod/adept.asm, included from mod/mod.asm.
  .section ModBank85Section
    rlModAttackSpeedForAdept
      .al
      .autsiz
      .databank ?
      lda structActionStructEntry.BattleAttackSpeed,b,x   ; what the jsl took over
      clc
      adc #20
      ; ... the mod's own work, leaving A, X, Y and the flags as the game expects
      rtl
  .endsection ModBank85Section
```

The data bank and the registers pass through `jsl` unchanged, so `,b` and `,x` read the same in the mod's routine. A game routine that ends in `rts` (`rs…`) can only be called from its own bank: a mod routine that needs one goes in that bank's slot.

Name a mod's routines and tables with a prefix of its own (`rlMod…`, `aMod…`), so they are never taken for the game's. When a merge from the disassembly renames a game label the mod uses, the build stops at the old name: run the same renames (`tools/rename.py`, which covers `mod/`) on the mod's branch.

**Build options.** [include/Config.h](../include/Config.h) holds the options a build can be made with, each a `.weak` default, tested in the source with `.if`; `python3 build.py --define NAME=VALUE` builds another value. A project built on the disassembly names its ROM, the languages it builds, its default language, whether `build` compares with the original and a test script of its own in [project.toml](../project.toml). A project that builds only a localized ROM (`languages = ["eng"]`) can use banks `$75`-`$7D`; its `build.py test` checks that ROM's build in place of the Japanese one and skips the comparisons with the Japanese build and the tool self-tests that need it.

**Bank `$83`: the main data tables.** `aMainDataOffsets` and every table it reaches (character, class and item data, names and descriptions, movement costs, terrain, love, children, holy blood) are in bank `$83`. The `…Offsets` tables hold 16-bit offsets from `aMainDataOffsets`, and the getters read them with the data bank set to `$83` (`SwapToMainDataBank`), so a table can leave the bank only if its readers change to long addresses. Free: 2,108 bytes in the Japanese build, 7,096 in the English one (its menu names are shorter). New classes, items and characters spend it on their rows; long new tables belong in another bank, read with long addresses.

**Banks `$80`-`$BF`: code.** Their upper halves (`$xx8000`-`$xxFFFF`) hold the game's code. Low RAM (`$0000`-`$1FFF`) and the hardware registers are mapped at the bottom of these banks, so a 16-bit address reaches them while the data bank is one of them, as it is when a routine sets it to its own (`phk`, `plb`). The largest free runs are in banks `$81` (4.6 KB at the end, 2.7 KB more before `$81C000`), `$85` (5.5 KB), `$B3` (4.2 KB), `$8E` (2.9 KB), `$89`, `$88`, `$86` and `$91` (1.3-1.9 KB each).

**ExHiROM banks `$75`-`$7D`: 576 KB, in the localized (8 MB) builds only.** The Japanese build is 4 MB and has no such banks. A file offset there is two addresses: the whole bank (`$75`-`$7D`) and, for its upper half, `$35`-`$3D:8000`-`FFFF`. Low RAM and the registers are mapped only in the second.

- **Data** anywhere in these banks, read with long addresses (`lda $758000,x`, or the data bank set to it).
- **Code** in the upper halves, assembled and called at the `$35`-`$3D` mirror (`.logical $358000`, `jsl` to it): a routine there that sets the data bank to its own reaches its upper half (`$35:8000`-`$FFFF`), low RAM and the registers with 16-bit addresses, like the game's own code, and calls the game's routines with `jsl`. At `$75`-`$7D` the same routine would reach only ROM. Note two hardware rules: (1) banks `$00`-`$7D` (including `$35`-`$3D`) execute at SlowROM speed (2.68 MHz) even with `MEMSEL = 1`, unlike `$80`-`$BF` (3.58 MHz), so keep VBlank/IRQ/HDMA and timing-tight loops in `$80`-`$BF`; (2) a routine at `$35`-`$3D` with `DB` set to its own bank still needs 24-bit long addresses to read data placed in its lower half (`$75`-`$7D:0000`-`$7FFF`).
- Banks `$40`-`$74` are set aside for the localization (menu strips, dialogue, title cards, fonts), much of them free for its growth; `build.asm` checks each part against its end.

## 4. RAM and save data

- **Work RAM**: [include/WRAM.h](../include/WRAM.h) explains how to claim RAM and lists the free candidates; `tools/check_wram.py --free` finds the undeclared runs and `--watch ROM` checks them in Mesen. Declare what you use as a `.virtual` block in its region's file, in address order: `check_wram.py` (in `build.py test`) checks the order and stops new raw `$7E`/`$7F` addresses in `engine/`, long ones (`$7ECCE2`) and those read through the data bank (`$CCE2,b`) in a routine whose `.databank` is `$7E` or `$7F` (a `.databank ?` routine is not checked: declare the bank where it is known). A name in bank `$7E`/`$7F` read that way is written `<>aName,b`; `--symbolize FILE --prefix NAMES` rewrites both forms.
- **Save data**: [include/Save.h](../include/Save.h) lays out a slot's bitstream. Each slot has 81 bits that are always 0 (`SAVE_SPARE_BITS`, inside the checksum) and 10 unused bytes after the timer (`Spare07F4`, outside it).
- **How full a slot gets**: `python3 tools/save_budget.py` adds up the stream from the save tables (a field added to one is counted): 6,222 bits always, then 151 bits a static player unit, 260 a child, 135 more for a woman with lover data, 61 an enemy. At the engine's limits (72 units, 24 of them the player's) the worst case is 15,842 of the 15,840 bits a slot holds, in Generation 2 (Generation 1: 13,989). Real chapters stay under it (the game stops with `brk` if the stream reaches the checksum), but there is no room to spare: a new field per unit or per item needs bits taken from somewhere else, or a block of its own in a larger SRAM. `build.py test` fails if the worst case grows past `tools/save_budget.baseline`; rewrite it with `--write-baseline` only for a change made on purpose.

## 5. The checks

`python3 build.py test` runs, among others:

| Check | Catches |
|---|---|
| `tools/check_tables.py` | a row of a class, item, character, skill, weapon type or movement type table out of ID order (31 tables) |
| `tools/check_wram.py` | WRAM blocks out of order or past their region; a new raw `$7E`/`$7F` address in `engine/` |
| `tools/check_raw_pointers.py` | a 16-bit pointer written as a number (`.word $D9C5`, `ldy #$DBB3` for a nearby table) |
| `tools/check_bank_space.py --self-test` | (the report itself is run by hand) |
| `tools/check_overlaps.py`, `tools/check_paths.py` | code placed over other code; an include spelled with another case than its file (it builds on macOS and Windows, not Linux) |

## 6. Other limits

- **Compressed streams** (`gfx/build/*/*.streams`): each region has a `start` and an `end`; `tools/stream_layout.py` stops if what is compressed no longer fits.
- **Audio sample directories**: DSP directory entries hold fixed SPC RAM addresses; resizing a sample means updating the entries after it ([audio/README.md](../audio/README.md)).
- **Builds without the original ROM**: `python3 build.py mod` (or `--disable-checks` when changing protected code) writes the checksums.
