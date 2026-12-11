# FE4 Bloodlines Test Suite

Layered test suite for UI, data, and mechanical changes in **Faithful** and **Bloodlines**.

## Layers & Commands

| Layer | What it tests | Command |
|---|---|---|
| **0. Static Guards** | Bank headroom (`check_bank_space.py`), WRAM literal guard (`check_wram.py`), VWF slot widths & overflows, raw same-bank pointers | `python3 build.py --lang eng test` |
| **1. Data Integrity** | Cross-table references & bounds (`CharacterData`, `ClassData`, `ItemData`, `PromotionTable`, love/children, `eventunit`, ROM spot checks) | `python3 build.py --lang eng test` |
| **2. 65816 Unit Tests** | Headless Mesen 2 Lua RPC calling battle/unit routines with controlled WRAM, RNG, ABI (`sp_delta == 0`), watchpoints, and watchdog | `python3 build.py --lang eng test --unit` |
| **3. Gameplay Scenarios** | End-to-end controller-driven flows (danger zone toggle, forecast L/R cycling, castle L/R switching, save round-trip) | `python3 build.py --lang eng test --scenarios` |
| **4. UI PPU & Visuals** | Headless screen/transition captures + automated CGRAM palette, Japanese-tile, and OAM sprite checks (plus `mosaic.png` diff if baseline exists) | `python3 build.py --lang eng test --ui` |
| **All Layers** | Layers 0–4 + save/load round-trip | `python3 build.py --lang eng test --all` |

`build.py test` runs its own checks, then `tests/run.py` (`project.toml`'s `test_hook`), which runs the layers: the arguments `test` does not know (`--unit`, `--ui`, `--scenarios`, `--all`, `--only`) are passed to it. Every layer tests the ROM for `--lang` (`tests/run.py` passes it as `FE4_TEST_ROM`; run directly with `python3 -m unittest`, the tests default to `FE4Disassembly_eng.sfc`). `test` rebuilds non-jpn languages itself; for jpn, build first with `python3 build.py mod` (the Mesen layers refuse a ROM older than the sources).

Filter any tier with `--only PATTERN` (e.g. `python3 build.py --lang eng test --unit --only test_wrath`). For `--ui`, a pattern that names a screen in `tests/ui/screens.py` (`--only castle`) captures only those screens and runs every check on them.

## Adding a Bloodlines Mechanical / Skill Test

1. Add a `JobBuilder` case to `tests/mechanics/` using `MesenBatchRunner`:
   ```python
   j = _combat_setup_job('my_skill', L, rns=[1] * 55)
   j.poke_word('aActionStructUnit1:TriggerableSkills', BATTLE['CombatSkillFlag...'])
   _run_rounds(j, L)
   ```
2. Assert on `decode_battle_rounds(res['my_skill'].reads['rounds_raw'])` and `res['my_skill'].calls['rounds']`.

## Adding a Data or UI Check

- **Data:** Add assertions in `tests/data/test_data_integrity.py`.
- **UI:** Add a screen/transition entry in `tests/ui/screens.py` and PPU invariants in `tests/ui/test_ui_screens.py`.
