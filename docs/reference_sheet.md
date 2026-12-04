Here's an overview of the non-obvious, repo-specific traps and workflows that will save time:

### 1. Start With the Docs Already in This Repo
Have Claude read these four files first:
- [README.md](file:///Users/Alex/Development/FireEmblem4/README.md) & [docs/MODDING_DATA.md](file:///Users/Alex/Development/FireEmblem4/docs/MODDING_DATA.md) — build commands, data CSVs, and bank headroom.
- [docs/POLISHED_FE4_DESIGN.md](file:///Users/Alex/Development/FireEmblem4/docs/POLISHED_FE4_DESIGN.md) — your checked-off spec.
- [docs/BINARY_REFERENCE.md](file:///Users/Alex/Development/FireEmblem4/docs/BINARY_REFERENCE.md) — exact Binary tables & 97 ASM hooks.
- **Goldmine reminder:** This repo has a complete 31-chapter engine guide in [docs/guide/](file:///Users/Alex/Development/FireEmblem4/docs/guide/OUTLINE.md) and subsystem references in [docs/reference/](file:///Users/Alex/Development/FireEmblem4/docs/reference/README.md) with Rust-style pseudocode and exact hard limits. Reading the relevant chapter before touching any system saves hours of reading 65816 assembly.

### 2. The #1 Silent Trap: FE4's Anti-Tamper RN Checksum
- Vanilla FE4 sums 16-bit words over `$80/8D56–$80/8E2C` and `$87/8017–$87/80A9` ([Checksums.h](file:///Users/Alex/Development/FireEmblem4/include/Checksums.h)) every 55 RN rolls.
- If code shifts without updating/disabling those checksums, **everything looks completely normal for the first 5 hours of playtime**, and then between 5h00m and 11h16m the RNG progressively rigs every roll to `99`!
- Always build mods with `python3 build.py mod --disable-checks` (or ensure `tools/checksums.py` updates them in the `--lang eng` build).
For mods, we can just remove the checksum:
- Delete rsRigRNArrayByPlaytime and the 6 call sites:
- boot.asm & boot.asm (rlCheckCodeChecksumsAtReset)
- random.asm (rlCheckCodeChecksums + rsRigRNArrayByPlaytime)
- map_loop.asm (rlCheckCodeChecksumsCopy88._806A)
- save_menu.asm & save_menu.asm (rlCheckCodeChecksumsCopy88)

Removing them also frees up the global SRAM byte aSRAM.wAntiTamperMark ($77FE), along with the code space in anti_tamper.asm.

### 3. Build System & 8 MB ExHiROM (`--lang eng`) Gotchas
- **Use a dedicated git branch (`polished`), not `locales/` overlays (yet):** In [build.py](file:///Users/Alex/Development/FireEmblem4/build.py#L309-L314), `UNSUPPORTED_OVERLAY` currently skips re-running `FE4c2a.py` (`CharacterData.csv` / `ItemData.csv`), `gen_offsets.py`, `palettes.py`, and `gfx/` packers for locale overlays. Either edit the main tree on a `polished` branch or extend `generate_overlay()` first.
- **Where to put new code/data in 8 MB ExHiROM ([build.asm](file:///Users/Alex/Development/FireEmblem4/build.asm)):**
  - **Safe free space:** **`$75/0000–$7D/FFFF` (576 KB completely empty)**.
  - **DO NOT touch `$40/8000–$40/FFFF`:** `build.py` mirrors Bank `$80`'s upper half (`rlReset`, `rlVBlank`, `rlIRQ`, SNES header & vectors) there for ExHiROM mapping.
  - **Bank `$83` is tight** (~2.1 KB free in vanilla, more in `--lang eng` thanks to VWF descriptors)—put any new tables (branching promotions, personal traits, supports, expanded weapon stat boosts) in Bank `$75+`, not Bank `$83`.
- **64tass register widths:** Every `.section` in `engine/` must explicitly state `.al`/`.as` and `.xl`/`.xs` at the top; 64tass carries widths across sections in assembly order, and omitting them causes nasty 8-bit vs. 16-bit immediate bugs.

### 4. Engine Memory & Table Hard Limits to Watch Out For
- **Safe persistent WRAM:** Never store persistent state in `$7E/8B88–$7E/FFFF` (`aDecompressionBuffer`) or `$7F/454A–$7F/BA49` (AI/map grids overwritten by castle & menu screens). Use **`$7F/BA4A–$7F/C549` (~2.75 KB unallocated)**.
- **SRAM expansion (`engine/core/frame/header.asm` & `engine/save/save.asm`):** Vanilla 8 KB SRAM (`.byte $03`) has a hard `brk` overflow check at `$07BB` (`save.asm:2500-2503`), and `aUnitLossesCount`/`GameTimer` sit outside the checksum at `$07C0–$07F3`. Upgrade the header to 32 KB (`.byte $05`) early before adding Mid-Turn Suspend, Rescue state, or Support state.
- **Movement cap trap:** `_FieldMovementLookupTable` ([engine/units/stats.asm](file:///Users/Alex/Development/FireEmblem4/engine/units/stats.asm#L552)) only has entries for **Mov `0..12`**. A 9-Mov mount + Leg Ring (`+3`) is already at `12`—extend that table if any skill/buff can push movement to `13+`.
- **Closed item pool:** Player items live in a fixed 140-item pool ([PlayerItemTable.csv](file:///Users/Alex/Development/FireEmblem4/data/item/PlayerItemTable.csv)); RAM holds up to 256, and SRAM currently serializes 144. Any new obtainable player item needs a `PlayerItemTable.csv` entry (and bumping the SRAM item loop count past 144 if you add more than 4).

### 5. Debugging & Reference Assets
- Every build emits `labels.txt` for Mesen / bsnes-plus, and `tools/` includes headless Mesen test helpers (`tools/mesen_title.py`, `python3 build.py test`) plus `tools/disasm.py`.
- If Claude ever wants to disassemble a specific Binary routine directly (e.g., `$85/F0E0` or `$82/9540`), the original patches are in `/Users/Alex/Downloads/Binary Translation 0.7/` (and the already-unpacked `binary_jp.sfc` + `diff_map.txt` live in this conversation's scratch folder at `/Users/Alex/.gemini/antigravity/brain/3f14bbcf-7b7a-4642-9653-7261b5e077f6/scratch/binary/`).

Good luck with the project—this disassembly is an incredible playground for building the definitive FE4!