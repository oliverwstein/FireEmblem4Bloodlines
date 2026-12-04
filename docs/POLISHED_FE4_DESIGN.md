# Polished FE4 — Design Document & Feature Checklist

> **Vision:** Improve *Fire Emblem: Genealogy of the Holy War* the way *Polished Crystal* improves *Pokémon Crystal*—removing friction, fixing engine bugs, surfacing hidden rules, restoring cut content, adding branching promotions, and offering clean difficulty & tactical depth—while fiercely protecting the soul of Jugdral.

---

## How to Use This Document

Every candidate feature below has an interactive checkbox (`- [ ]`), an **Origin** tag, and an **Effort / Risk** estimate so you can check off exactly what you want to include:

- `[Bugfix]` — Fixes a verified vanilla FE4 engine bug in this disassembly
- `[Restored]` — Restores cut/unused content already present in the vanilla ROM
- `[Binary]` — Feature taken directly from *FE4 Binary (RM 2.97)*
- `[Binary (Adapted)]` — Inspired by *FE4 Binary*, redesigned cleanly for faithfulness and this disassembly
- `[New]` — Brand-new feature designed specifically for this disassembly

---

## 0. Philosophy & Agreed Guardrails

### What We Protect (FE4's Sacred Pillars)

1. **Individual Gold, Unique Item Biographies & the Pawn Shop:** Every player item is a persistent 6-byte handle in `aItemRAMData` (`engine/items/items.asm`) tracking wear, owner, and kill count across generations. No pooled convoy gold or free GBA-style trading—keep Thieves (`Steal`/`Give Gold`), Bargain, Lover gold transfers, and the Pawn Shop economy central, while fixing castle UI tedium.
2. **Continental Multi-Castle Scale:** Keep the 64×64 maps intact; eliminate the slow animations and menu loops instead of shrinking chapters.
3. **Asymmetric Holy Blood & Pursuit Identity:** Holy Weapons are meant to feel mythic and cavalry are meant to dominate open plains. Balance should raise the floor for infantry, axes, and substitutes rather than homogenizing everyone.
4. **Deterministic Status Immunity (`Mag > Res`):** Keep `rsActionStructStaffEffectStatus` (`engine/battle/effects.asm`) deterministic rather than adding Thracia/GBA status-staff RNG—just surface the rule clearly.

### Current Baseline Preferences
| Mechanic / Rule | Chosen Direction | Notes |
|---|---|---|
| **Difficulty** | **Normal / Hard / Maniac** split | Fixes Binary's notorious Normal-mode difficulty shock |
| **Critical Formula** | **Keep Vanilla** (`2 × Atk - Def`, skill / 50-kill gated) | Binary's `3×` & universal `Skl/2 - Luk` crit listed as opt-in/skip |
| **Effectiveness** | **Keep Vanilla** (`100% Crit`) | Binary's `+20 Mt` listed as opt-in/skip |
| **Holy Weapons** | **Major Blood only**, non-sellable, inheritable | Binary's Minor-blood & sellable rules listed as opt-in/skip |
| **Sword Skills** | **Keep Sword-restricted** | Binary's unrestricted weapon/inheritance rules listed as opt-in/skip |
| **Mount / Dismount** | **Omit universal Dismounting** | Avoids Binary's softlock risk & redundant indoor mechanic |
| **Growth Rates** | **Keep Hidden in-game** | No growth-rate display on the Status Screen |
| **Experimental** | **Explore** Later-FE Skills, Rescue, Personal Skills, & Castle Support Conversations | Detailed in Suites 9–12 |

---

## Suite 1: Difficulty Modes (Normal / Hard / Maniac)

In vanilla FE4, `OPTION_ENEMY_AI` (bit 12 of `wOptionSettings` in [engine/menus/options_menu.asm](../engine/menus/options_menu.asm)) is locked behind clearing the game (`rlGetCurrentSaveCompletionCount`). Binary repurposed it into `Normal / Hard`. Using spare bits in `aSaveGeneralData` ([engine/save/save.asm](../engine/save/save.asm)) and `wOptionSettings`, we can support a clean **3-tier difficulty split**:

- [ ] **1.1 Unlock Difficulty / Clever AI from Playthrough 1** `[New]` `[Binary]` *(Low / Low)* — Remove the `rlGetCurrentSaveCompletionCount` gate in `options_menu.asm`.
- [ ] **1.2 Normal Mode (Faithful)** `[New]` *(Low / Low)* — Vanilla enemy stats, growths, and loadouts; standard AI (with AI bug fixes applied). Optional independent "Clever AI" sub-toggle.
- [ ] **1.3 Hard Mode (Tactician)** `[New]` *(Medium / Low)*
  - Clever AI always active (`rsAICheckIfNewBestTarget` in [engine/ai/attack.asm](../engine/ai/attack.asm) sets `leadership_power = 100`, eliminating random AI target blunders).
  - Fix AI modes 4–5 reading stale `aRangeMap` data and improve enemy Canto retreat/repositioning.
  - Modest enemy class growth bump (`+5%` to `+10%`) and selective weapon/formation polish without unfair ambush spikes.
- [ ] **1.4 Maniac Mode (Crusade / Binary-Inspired)** `[Binary (Adapted)]` *(High / Medium)*
  - Binary-style enemy class/loadout upgrades across `aUNITGroupData*` (~100 updated squads) and upgraded Arena ladders.
  - Full enemy growth scaling (like Binary's `$87/FEFF` hook) and boss skill/leadership/crit upgrades (like Binary's 100-boss bonus table at `$89/FB7C`, tuned to vanilla `2×` crit rules).
  - Tighter economy/repair costs and maximum AI aggression.
- [ ] **1.5 Difficulty Locking Policy** `[New]` *(Low / Low)*
  - Option A: Choose at New Game; allow lowering difficulty mid-run (cannot raise).
  - Option B: Free switching anytime in Options Menu (like Binary).
- [ ] **1.6 Ranking Compatibility** `[New]` *(Low / Low)* — Keep Tactics/Survival/Combat/Experience rankings (`engine/rankings/rankings.asm`) fair across all three modes (or record difficulty badge on the Ranking screen).

---

## Suite 2: Engine Bug Fixes & Mechanical Consistency

All items below are verified bugs in the vanilla FE4 codebase:

- [ ] **2.1 Fix Major + Minor Holy Blood Rank Bug** `[Bugfix]` *(Low / Low)* — In `rlGetSelectedUnitWeaponRank` ([engine/units/unit_info.asm](../engine/units/unit_info.asm)), scanning bloods `12..0` early-exits when a Minor blood reaches rank `A`, blocking a lower-indexed Major blood of the same weapon type (Baldr/Od/Hothr swords) from granting `★`. Check Major blood first.
- [ ] **2.2 Fix Status Sword Resistance Underflow** `[Bugfix]` *(Low / Low)* — In `rsActionStructWeaponTraitStatusSword` ([engine/battle/battle.asm](../engine/battle/battle.asm)), `30 - TargetRes` underflows to `$FFFF..` at `Res >= 31`, giving **100%** status infliction instead of 0%. Clamp negative results to `0`.
- [ ] **2.3 Fix Adept Negative-AS Infinite Loop** `[Bugfix]` *(Low / Low)* — In `rsActionStructGetNumberOfStrikes` ([engine/battle/battle.asm](../engine/battle/battle.asm)), `BattleAttackSpeed + 20 < 0` executes `bmi -` back to the Astra check, hanging the game if an Adept unit equips a 30-Wt weapon with `< 10` Spd. Branch to skip Adept instead.
- [ ] **2.4 Fix Always-Zero Boot RNG Seed** `[Bugfix]` `[Binary]` *(Low / Low)* — `rlInitRNArray` ([engine/core/lib/random.asm](../engine/core/lib/random.asm)) reads `bFrameCounterByOnes` before any VBlank has run, so every power-on produces the exact same RN sequence. Mix frame/input entropy on title screen exit (and optionally on soft reset).
- [ ] **2.5 Fix Scripted Crit Bit Hijack** `[Bugfix]` *(Low / Low)* — In `battle.asm`, any crit sets bit 15 (`$8000`) on `wBattleCriticalType`; if the initiator had an adjacent sibling/lover, even a defender or Wrath crit triggers the scripted crit animation and event `$1D`.
- [ ] **2.6 Fix Wrath Mid-Battle Persistence & Off-by-One** `[Bugfix]` *(Low / Low)* — `rsActionStructRoundTryProcWrath` (`battle.asm`) overwrites `BattleCrit = 100` in place (persisting even after Sol/Nosferatu heals above half HP) and checks `<= MaxHP/2 + 1` instead of `<= MaxHP/2` like Vantage.
- [ ] **2.7 Fix Nosferatu / Earth Sword / Hel Bypassing Pavise** `[Bugfix]` *(Low / Low)* — `rsActionStructWeaponTraitLifeSteal` ([engine/battle/effects.asm](../engine/battle/effects.asm)) and `rsActionStructWeaponTraitHel` (`battle.asm`) skip `rsActionStructRoundTryProcPavise`.
- [ ] **2.8 Fix Sol Overheal vs. Nosferatu Clamping** `[Bugfix]` *(Low / Low)* — `rsActionStructWeaponTraitNormal` (`battle.asm`) runs `rsActionStructCheckForSolHealing` before damage is clamped to the target's remaining HP, healing overkill damage.
- [ ] **2.9 Fix Arena Yield & Bout Bugs** `[Bugfix]` *(Medium / Low)*
  - Yielding and switching melee↔bow in [engine/arena/arena.asm](../engine/arena/arena.asm) keeps the old opponent at `$7E/2100` while displaying the new list's opponent and fighting at the new range.
  - Broken weapons retain full might for the rest of an arena fight (`rsCheckForWeaponInventorySlot`).
  - Vantage is skipped after exchange 1 because `wChapterFlags & $0010` stays set.
- [ ] **2.10 Fix Castle-Guard Undo Clobbered `aMovementMap`** `[Bugfix]` *(Low / Low)* — In [engine/map/unit_movement.asm](../engine/map/unit_movement.asm), undoing Guard reads `aMovementMap` after the castle screen overwrote it.
- [ ] **2.11 Fix Deployment & AI Bounds Bugs** `[Bugfix]` *(Low / Low)*
  - `rlDeployUnit` ([engine/map/deployment.asm](../engine/map/deployment.asm)) compares unit count against `$058B` (the address itself) instead of `#72`.
  - Add bounds checks to `aAITargetList` (48) and `aAIUnitList` (24) in `engine/ai/` so overflow cannot corrupt `aPermanentEventFlags`.
  - Fix AI modes 4–5 reading stale `aRangeMap` data.
- [ ] **2.12 Fix Lover Init Loop & Minor Engine Quirks** `[Bugfix]` *(Low / Low)*
  - `rsInitUnitLoverData` ([engine/units/unit_creation.asm](../engine/units/unit_creation.asm)) loops 16 times over 15 male entries.
  - Level-up screen ([engine/units/level_up.asm](../engine/units/level_up.asm)) displays `+2` even when personal stat clamps (`14 → 15`).
  - Cured/Freelancer statuses count down twice per turn ([engine/units/turn_start.asm](../engine/units/turn_start.asm)).
  - Step 8 empty-faction check tests `$80` instead of `$FFFF`.
- [ ] **2.13 Jealousy Bug Policy** (`rsAddAdjacentLovePoints` in [engine/units/factions.asm](../engine/units/factions.asm)) *(Low / Low)*
  - [ ] Fix unconditionally (standing next to another woman no longer redirects men's `+5` love points).
  - [ ] Fix by default, with a **"Vanilla Jealousy"** Options toggle for veterans/speedrunners.

---

## Suite 3: Quality of Life, Pacing & Information Transparency

### A. Map & Combat Pacing

- [ ] **3.1 Player & Enemy Movement Speedups** `[New]` *(Low / Low)*
  - Raise player walk speed (`rsSetUnitWalkSpeed`, [engine/map/unit_movement.asm](../engine/map/unit_movement.asm)—currently hardcoded 3 px/frame, or **1 px/frame** if `Spd < 5`!) to 4–6 px/frame (or 8 px/frame when holding B/Y).
  - Add a **Turbo** option to `OPTION_ENEMY_SPEED` (`rlMapAIMoveStep`, currently 2 px/frame Real / 4 px/frame Fast) and trim the hardcoded 24-frame (`$18`) `MAP_AI_WAIT` pause before every AI action.
- [ ] **3.2 Brief / Skippable Phase Banner** `[New]` *(Low / Low)* — Option to shorten `procPhaseBanner` ([engine/map/phase_banner.asm](../engine/map/phase_banner.asm)) from 120 frames to ~30 frames.
- [ ] **3.3 Arena Map Battles & Fast Gold Count-Up** `[New]` *(Medium / Low)* — Allow `OPTION_ANIMATION` (Map Battles) inside `rlStartArenaBattle` ([engine/arena/arena.asm](../engine/arena/arena.asm)) instead of forcing full scenes, and speed up `rsArenaMenuStepCountUpGold` (currently 100G/frame).
- [ ] **3.4 Battle Scene Fast-Forward** `[New]` *(Medium / Medium)* — Hold a button (e.g., `R` or `Start`) to run battle scenes at `2×` speed or skip to results.

### B. Tactical UI & Forecasts

- [ ] **3.5 Global Danger Zone Overlay** `[New]` *(Medium / Low)* — Press `Select` (or `X` on empty tile) to toggle combined enemy attack + siege + status-staff range on BG3, reusing `rlFillRangeMapOfAITargetsNearLeader` / `rsFillRangeMap` ([engine/ai/maps.asm](../engine/ai/maps.asm)) and unused 4 KB `$7F` buffers (`aAllyUnitMap` / `aTargetMap`). Optional per-enemy range pinning.
- [ ] **3.6 Complete Map Battle Forecast** `[New]` *(Medium / Low)* — [engine/menus/battle_forecast.asm](../engine/menus/battle_forecast.asm) currently hides data already computed by `rlActionStructGetBattleStats` ([engine/battle/battle_stats.asm](../engine/battle/battle_stats.asm)). Display:
  - Net damage (instead of raw Atk & Def separately) + `×2` / `×4` follow-up/Brave indicators
  - Critical `%` (`BattleCrit`) & Weapon Triangle arrows (`▲`/`▼`)
  - Effectiveness warning & key active combat skills (`Vantage`, `Wrath`, `Miracle`, `Pavise`)
- [ ] **3.7 Arena Battle Forecast** `[New]` *(Low / Low)* — Show full combat preview (Atk, Def, Hit, Crit, AS/Doubling, Skills) in `rsDrawArenaOpponent` (`engine/arena/arena.asm`) before committing to a bout.
- [ ] **3.8 Terrain & Unit Side Window Polish** `[New]` *(Low / Low)* — Show movement cost (including the hidden `0.7×` Road/Bridge bonus in [engine/map/range_maps.asm](../engine/map/range_maps.asm)) and flier avoid rules in [engine/map/windows.asm](../engine/map/windows.asm); optionally show class/weapon/movement in the Unit Side Window.

### C. Status Screen & Hidden Mechanics *(No Growths)*

- [ ] **3.9 Status Screen: Show Crit & Win/Loss Record** `[Binary]` *(Low / Low)* — Add **Crit** to the top combat panel (`aStatusScreenAttackLabel` area in [engine/menus/status_screen.asm](../engine/menus/status_screen.asm)) and **Wins / Losses** to the bottom panel.
- [ ] **3.10 Status Screen: Omit Growth Rates** `[New]` *(Guardrail)* — Explicitly **do not** add a growth-rate page, keeping unit growths hidden as in vanilla.
- [ ] **3.11 Upgraded Augury (Top 3 Love Candidates)** `[New]` *(Medium / Low)* — Expand [engine/castle/augury.asm](../engine/castle/augury.asm) from showing only the single highest candidate in 5 vague bands to showing the **top 3 candidates** with clear progress indicators.
- [ ] **3.12 Complete Talk Indicators** `[New]` *(Medium / Low)* — Status Screen and Unit List currently only show `TalkTarget` set by `SET_TALK_TARGET`, missing many chapter `CHECK_TALK` / `CHECK_CHILD_TALK` events. Scan active chapter talk conditions and flag available talks on the map/Unit List.
- [ ] **3.13 Item Kill Counts & Depot Visibility** `[New]` *(Low / Low)* — Show weapon kill counts directly in Shop/Pawn/Repair/Item lists (with a `★` badge at 50+ kills), and include **Castle Storage/Depot items** in [engine/menus/item_window.asm](../engine/menus/item_window.asm).
- [ ] **3.14 Status Staff `Mag > Res` Immunity Tooltip** `[New]` *(Low / Low)* — Clearly display `Mag > Res` immunity in the target selection / forecast UI when using Silence/Sleep/Berserk.

### D. Castle Town & Save Ergonomics

- [ ] **3.15 Fast Keeper Dialogue** `[New]` *(Low / Low)* — Make `rsSetupKeeperDialogueBox` ([engine/castle/keepers.asm](../engine/castle/keepers.asm)) honor `OPTION_MESSAGE_SPEED` and allow Start/B-skip instead of hardcoding `wTextSpeed = 2`.
- [ ] **3.16 L/R Unit Cycling in Town & Facilities** `[New]` *(Medium / Medium)* — Cycle through units stationed in the castle with `L`/`R` inside Shops, Pawn Shop, Repair, Depot, and Arena without backing out to Courtyard.
- [ ] **3.17 "Repair All" & Multi-Unit Sortie** `[New]` *(Medium / Low)* — Add a "Repair All" button in [engine/castle/shop.asm](../engine/castle/shop.asm) and allow sortieing multiple units without exiting the Castle Screen after each one.
- [ ] **3.18 Remove Arbitrary Chapter 6 Promotion Block** `[New]` *(Low / Low)* — Allow promotion in Chapter 6 in [engine/castle/courtyard.asm](../engine/castle/courtyard.asm) if a unit qualifies.
- [ ] **3.19 True Mid-Turn Suspend & Silent Auto-Save** `[New]` *(High / Medium)* — Expand SRAM header from 8 KB (`.byte $03`) to 32 KB (`.byte $05` in [engine/core/frame/header.asm](../engine/core/frame/header.asm)), remove the `wChapterFlags` bit 12 Save lock in [engine/menus/main_map_menu.asm](../engine/menus/main_map_menu.asm) (deployment states are already saved!), add a dedicated Suspend slot, and add an optional silent turn-start autosave.
- [ ] **3.20 Finish Unused Save Slot Copy Command** `[Restored]` *(Low / Low)* — Complete the unfinished Copy command (`step 9`, row type 5) in [engine/save/save_menu.asm](../engine/save/save_menu.asm).

---

## Suite 4: Branching Promotions & Expanded Class Tree

Binary's branching promotion system (`$85/ECA0`) is its crown jewel. In this disassembly, we can implement it cleanly **without** Dismount coupling, **without** 4-bit nibble-packing, and with a proper **Castle Class Change Preview UI** ([engine/castle/class_change.asm](../engine/castle/class_change.asm)) showing **stat gains, new weapon ranks, movement, and new class skills** as you cycle branches with `Left/Right` (or `L/R`).

### A. Candidate New / Repurposed Classes (Omit Dismounted Variants)

*(Built cleanly in Bank `$75` + `data/class/ClassData.csv`, without overwriting needed vanilla slots)*

- [ ] **4.1 Valkyrie** `[Binary]` — Mounted Staff / Anima / Light promotion for Priests (Edain, Lana).
- [ ] **4.2 Iron Knight** `[Binary]` — Mounted General (`Canto` + `Pavise`, Swd A / Lnc A / Axe B); natural promotion for Arden, Hannibal, Lex, Finn, Oifey.
- [ ] **4.3 Iron Mage** `[Binary]` — Armored Mage (`Pavise`, Staff/Anima B, Light C); bulky promotion option for Azelle, Arthur, Charlot, Coirpre.
- [ ] **4.4 Berserker** `[Binary]` — Infantry Axe A powerhouse (`Wrath` + class crit); promotion option for Iuchar, Iucharba.
- [ ] **4.5 Free Fighter** `[Binary]` — Foot Sword + Axe base class (replaces Myrmidon as base for Chulainn/Scathach, or kept as a distinct tier-1 class).
- [ ] **4.6 Mercenary** `[Binary]` — Foot Sword A + Axe A promoted class (`Pursuit`); promotion branch for Myrmidons/Free Knights/Fighters.
- [ ] **4.7 Hero (Sword + Bow)** `[Binary]` — Foot Sword A + Bow B promoted class (`Pursuit`).
- [ ] **4.8 Forrest (Foot Ranger)** `[Binary]` — Foot Sword A + Axe B promoted class (`Adept`).
- [ ] **4.9 Lancer (Halberdier)** `[Binary]` — Foot Lance A + Sword B promoted class (gives infantry Lance representation).

### B. Proposed 63-Character Branching Promotion Tree `[Binary (Adapted)]`

*(Adapted from Binary's `$85/ECA0` table, omitting dismount pairs. Check off to adopt as baseline or customize per-character)*

- [ ] **4.10 Gen 1 Promotion Branches:**
  - **Naoise / Alec:** Cavalier → *Paladin* / *Duke Knight*
  - **Arden:** Sword Armor → *General* / *Iron Knight*
  - **Finn (Gen 1 & 2):** Lance Knight → *Duke Knight* / *Paladin* *(Gen 2: + Iron Knight)*
  - **Quan:** Duke Knight → *Master Knight* / *Baron* *(or keep non-promoting)*
  - **Midir:** Bow Knight → *Arch Knight* / *Sniper*
  - **Lewyn:** Bard → *Sage* / *War Mage*
  - **Chulainn:** Myrmidon (or Free Fighter) → *Hero* / *Mercenary* / *Ranger*
  - **Azelle:** Mage → *Mage Knight* / *War Mage* / *Iron Mage*
  - **Jamke:** Archer (or Hunter) → *Sniper* / *Warrior*
  - **Beowulf:** Free Knight → *Ranger* / *Mercenary*
  - **Lex:** Axe Knight → *Great Knight* / *Iron Knight*
  - **Dew:** Thief → *Rogue*
  - **Deirdre:** Priestess → *Sage* *(or keep non-promoting)*
  - **Ethlyn:** Troubadour → *Paladin (F)* / *Mage Knight*
  - **Lachesis:** Princess → *Master Knight*
  - **Ayra:** Myrmidon → *Swordmaster* / *Mercenary* / *Hero*
  - **Erinys:** Pegasus Knight → *Falcon Knight* / *Dragon Master*
  - **Tailtiu:** Thunder Mage → *War Mage (F)* / *Mage Knight*
  - **Edain:** Priest → *High Priest* / *Valkyrie* / *Priestess*
- [ ] **4.11 Gen 2 & Substitute Promotion Branches:**
  - **Seliph:** Junior Lord → *Knight Lord* / *Baron*
  - **Leif:** Prince → *Master Knight* / *Baron*
  - **Oifey:** Option to start as **Lv 12 Cavalier** `[Binary]` → *Paladin* / *Duke Knight* / *Iron Knight* (vs. keeping vanilla Lv 15 Paladin)
  - **Asaello / Febail:** Archer → *Sniper* / *Arch Knight*
  - **Iuchar:** Axe Knight → *Great Knight* / *Iron Knight* / *Berserker*
  - **Iucharba:** Fighter → *Warrior* / *Mercenary* / *Berserker*
  - **Charlot / Coirpre:** Priest → *High Priest* / *Bishop* / *Iron Mage*
  - **Hawk:** Sage → *Dark Bishop* *(or keep non-promoting)*
  - **Tristan / Diarmuid:** Free Knight → *Ranger* / *Paladin* / *Mercenary*
  - **Deimne / Lester:** Bow Knight → *Arch Knight* / *Sniper*
  - **Hannibal:** General → *Iron Knight* / *Baron* *(or keep non-promoting)*
  - **Ares:** Cavalier → *Paladin* / *Ranger*
  - **Amid / Arthur:** Wind/Mage → *War Mage* / *Mage Knight* / *Iron Mage*
  - **Dalvin / Creidne / Larcei / Scathach:** Myrmidon → *Swordmaster* / *Mercenary* / *Hero* *(Dalvin/Scathach: + Ranger)*
  - **Muirne / Lana:** Priest → *High Priest* / *Priestess* *(Lana: + Valkyrie)*
  - **Julia:** Priestess → *Sage*
  - **Altena:** Dragon Knight → *Dragon Master* / *Falcon Knight*
  - **Hermina / Fee:** Pegasus Knight → *Falcon Knight* / *Dragon Master*
  - **Linda / Tine:** Thunder/Mage → *War Mage (F)* / *Mage Knight*
  - **Jeanne / Nanna:** Troubadour → *Paladin (F)* / *Mage Knight*
  - **Daisy / Patty:** Thief → *Rogue*

### C. Class & Terrain Polish

- [ ] **4.12 Gender-Split Class Base Stats** `[Binary (Adapted)]` *(Low / Low)* — Separate Male/Female class bases cleanly in `ClassData` (instead of Binary's nibble-packing) so classes like Sage, Swordmaster, and Paladin(M/F) have tailored caps.
- [ ] **4.13 Promoted Foot Classes Get 7 Movement** `[Binary]` *(Low / Low)* — Raise `Swordmaster`, `Sniper`, `Hero`, `Mercenary`, `Warrior`, `Berserker`, `Rogue` (and optionally `Sage`/`High Priest` to 6) to keep pace on 64×64 maps.
- [ ] **4.14 Armor +1 Movement (5 → 6)** `[New]` *(Low / Low)* — Help Armors/Generals/Barons move across Jugdral.
- [ ] **4.15 Terrain & Road Movement Polish** `[Binary (Adapted)]` + `[New]` *(Low / Low)* — Let foot classes cross Thickets/Mountains/Deserts more smoothly (`data/terrain/MovementCost.csv`), and optionally give foot classes a steeper Road discount (`0.5×` vs `0.7×` mounted) in `aTileMovementCosts` ([engine/map/range_maps.asm](../engine/map/range_maps.asm)).
- [ ] **4.16 Innate Class Critical Bonuses** `[Binary]` *(Low / Low)* — Give `Berserker` (`+20%`), `Swordmaster` (`+10%`), and `Sniper`/`Hero`/`Rogue` (`+5%`) innate class crit (applied only when the unit can already crit under vanilla rules, or as a small flat bonus).

---

## Suite 5: Combat, Skills & Economy Tweaks

### A. Faithful Polish Candidates

- [ ] **5.1 Strength-Mitigated Weapon Weight** `[Binary (Adapted)]` *(Low / Low)* — `AS = Spd - max(0, Wt - floor(Str / N))` in `rlGetSelectedUnitBattleAttackSpeed` ([engine/battle/battle_stats.asm](../engine/battle/battle_stats.asm)). Pick mitigation:
  - [ ] `Str / 4` (subtle—Lances/Axes feel better while weight still matters)
  - [ ] `Str / 3` (moderate)
  - [ ] `Str / 2` (`[Binary]` exact)
- [ ] **5.2 Rebalance Anima Magic & Heavy Weapons** `[Binary (Adapted)]` *(Low / Low)* — Fix Fire (`12 Wt`) being strictly worse than Thunder (`7 Wt`) and Wind (`2 Wt`) in [data/item/ItemData.csv](../data/item/ItemData.csv): give Fire higher Might, Thunder higher Hit/Crit, Wind lightest weight (+ optional Wind flier effectiveness); compress Lance/Axe weights slightly.
- [ ] **5.3 Dual-Stage Pursuit** `[Binary (Adapted)]` *(Low / Low)* — Smooth out the brutal "no Pursuit = never double" cliff in `rsActionStructCheckIfCombatantsCanDouble` (`battle.asm`):
  - [ ] Faithful variant: `Pursuit` doubles at `AS >= OppAS + 1`; non-Pursuit doubles at `AS >= OppAS + 5` (or `+6`).
  - [ ] Binary variant: `Pursuit` at `+3`; non-Pursuit at `+6`.
- [ ] **5.4 Leadership Stars = `+5%` Hit/Avo per Star** `[Binary]` *(Low / Low)* — Fix vanilla's `1★ = 0%` quirk (`aLeadershipBonuses` in `battle.asm`), scaling cleanly from `1★ = +5%` up to `5★+`.
- [ ] **5.5 Individual Skill Rebalances** *(pick & choose)*:
  - [ ] **Pavise:** `Lv%` chance for **`Def + 20`** instead of 100% RNG negation (`[Binary]`) — *much less frustrating on bosses!*
  - [ ] **Miracle:** Halves fatal (OHKO) damage on top of Avoid boost (`[Binary]`).
  - [ ] **Adept:** `AS%` instead of `(AS + 20)%` (`[Binary]`).
  - [ ] **Vantage:** Keep half-HP threshold (vanilla) OR always active + cancels Pursuit (`[Binary]`).
  - [ ] **Luna:** Halves target Defense (`[Binary]`) vs. 100% ignore (vanilla).
  - [ ] **Astra:** 5 hits at 75% damage (`[Binary]`) vs. 100% damage (vanilla).
  - [ ] **Holy / Darkness:** 1st hit Sol + 2nd hit Luna (`Holy`) / `+10 Atk` or `+10 Def` (`Darkness`) (`[Binary]`).
  - [ ] **Hel:** Instant kill if target has `<= 25 HP` (`[Binary]`).
- [ ] **5.6 Allied Triangle Attacks** `[Binary]` *(Low / Low)* — Add **Naoise + Alec + Arden**, **Shannan + Dalvin + Creidne**, and **Shannan + Scathach + Larcei** to `aTriangleAttackEntryPointers` ([engine/battle/scripted_crits.asm](../engine/battle/scripted_crits.asm)).
- [ ] **5.7 Promoted-Class EXP Adjustment (`+5` Effective Level)** `[Binary]` *(Low / Low)* — Prevent promoted units from starving on EXP or over-leveling on unpromoted mooks.
- [ ] **5.8 Arena Gold Scaling** `[Binary]` *(Low / Low)* — Adjust `aArenaMoneyRewards` (`1000..8000`) and Ch 5 / Final multipliers.
- [ ] **5.9 Unlock `Pavise` & `Steal` as Personal Skills** `[Binary]` *(Low / Low)* — Update `aValidPersonalSkillTable` ([engine/units/skills.asm](../engine/units/skills.asm)).

### B. Binary Remix / Opt-In Only *(Unchecked by Default per Your Preferences)*

- [ ] **5.10** `[Binary]` `3×` Post-Def Crit & Universal `Skl/2 - Luk` Crit + Victory Crit Bonus
- [ ] **5.11** `[Binary]` `+20 Mt` Effectiveness instead of `100%` Crit
- [ ] **5.12** `[Binary]` Minor Holy Blood can wield Holy Weapons at halved stat bonuses
- [ ] **5.13** `[Binary]` Holy Weapons buyable/sellable at Pawn Shop & non-inheritable
- [ ] **5.14** `[Binary]` Remove Sword-only restriction on Sword Skills (Astra/Luna/Sol on all weapons)
- [ ] **5.15** `[Binary]` Universal Mount/Dismount
- [ ] **5.16** `[Binary]` Status Staves add RNG hit check on top of `Mag > Res`

---

## Suite 6: Weapons, Tomes, Staves & Items

### A. Restored Vanilla Cut Items `[Restored]`

- [ ] **6.1 Silence Sword** — 100% complete in [ItemData.csv](../data/item/ItemData.csv) (icon, sprite, palette, map-battle effect `$0063`); just needs placement in a chapter/drop.
- [ ] **6.2 Thief Staff** — Effect `rsActionStructStaffEffectThief` (`$84/EDBC`), sprite sheet, and AI scoring already exist in vanilla! Give it real durability/cost and place it.
- [ ] **6.3 Refresh / Again Staff** `[Restored]` `[Binary]` — `rsActionStructStaffEffectRefresh` ([engine/battle/effects.asm](../engine/battle/effects.asm)) already exists in vanilla! Restore as a 2–3 use late-game staff (Bragi blood or high Mag).

### B. Curated Jugdral / Thracia Weapons from Binary `[Binary]`

- [ ] **6.4 Swords:** `Blagi Sword` (Holy Blood, Armor/Dark eff, `+10 Res`, negates Loptous), `Beo Sword` (Beowulf & kids), `Rapier` (Cav/Armor eff), `Lady Sword` (Female only, Brigand eff), `Killing Edge`, `Thrud Sword` (1–2 Thoron), `King Sword` (`Charm`), `Master Sword` (Brave).
- [ ] **6.5 Lances & Axes:** `Halberd` (Cav eff), `Killer Lance`, `Killer Axe`, `Dragon Lance` (Dragon/Njorun/Dainn), `Pugi` (1–2 range, high crit), `Tomahawk` (1–2 range), `Master Lance` / `Master Axe`.
- [ ] **6.6 Bows & Tomes:** `Gatling Bow` (Ullr or 15 Skl), `Master Bow`, `Excalibur` (Flier eff, `+5 Spd`), `Dime Thunder` (Brave Thunder, `+5 Skl`), `Purge` (3–10 Light), `Hellfire` (`+5 Mag`), `Luna` (Dark), `Maph` (Dark), `Blizzard` (Sleep effect).
- [ ] **6.7 Rings & Accessories:** `Dragon Shield`, `Critical Guard`, `Naga's Blessing` (negates Loptous), `Silver Card` (`Bargain`), Skill Rings/Manuals (`Pursuit`, `Astra`, `Luna`, `Sol`, `Vantage`, `Wrath`).
- [ ] **6.8 Clean Bank `$75` Weapon Stat Boost Table** `[New]` *(Low / Low)* — Replace Binary's `$85/EA70` hack and vanilla's 13-blood limit so any special weapon can grant stat boosts cleanly.

---

## Suite 7: Playable Cast, Substitutes, Love & Inheritance

- [ ] **7.1 Iuchar & Iucharba Gain Major Neir Blood** `[Binary]` *(Low / Low)* — Makes **Helswath** usable by the player in Gen 2!
- [ ] **7.2 Gen 1 Cast Polish** `[Binary]` `[New]` *(Low / Low)* — Arden (`Pavise`), Brigid (`Steal`), Claud (`Renewal`), Tailtiu (Lv 6 + higher bases), Hannibal (buffed stats/growths + 8★), lore-accurate Leadership Stars (`Quan`, `Lachesis`, `Erinys`, `Jamke`, `Ayra`, `Beowulf`).
- [ ] **7.3 Substitute Unit Polish** `[Binary]` `[New]` *(Low / Low)* — Growth buffs (+10–20%) and signature personal skills for `Dalvin`, `Creidne`, `Muirne`, `Hawk` (5★), `Asaello`, `Daisy`, `Jeanne`, `Hermina`, `Tristan`, `Deimne`, `Charlot`, `Laylea`, `Amid`.
- [ ] **7.4 Relax or Remove Turn 50 Love Cutoff** `[New]` *(Low / Low)* — Remove or raise `cmp #51` in `rlAddTurnStartLovePoints` ([engine/units/factions.asm](../engine/units/factions.asm)).
- [ ] **7.5 Sword Skill Inheritance Policy** `[New]` *(Low / Low)* — Keep `UnitSkill2NonSword` mask (`data/character/ValidInheritableSkills.asm`) OR allow all sword-capable children (e.g., Seliph, Leif, Diarmuid, Ares) to inherit Astra/Luna/Sol.
- [ ] **7.6 Broken Weapon Inheritance Toggle** `[Binary]` *(Low / Low)* — Option to block broken weapons from inheriting (or keep vanilla behavior).

---

## Suite 8: Restored Vanilla Cut Content & Presentation Polish

- [ ] **8.1 Restore Cut Talks** `[Restored]` *(Low / Low)* — Wire `EventPrologueUnusedAlecEthlynTalk`, `MidirAzelle`, `NaoiseAlec`, Ch 3 `UnusedEdainBrigidTalk`, and Final `UnusedSeliphLewynTalk`.
- [ ] **8.2 Restore Cut Battle & Death Quotes** `[Restored]` *(Low / Low)* — Wire Jamke/Edain (Ch 1), Lewyn/Erinys (Ch 2), Lachesis/Eldigan (Ch 3), Patty/Febail (Ch 8), Altena/Arion battle + death (Ch 9), Arvis Ch 10 death, and Midir lover death quote.
- [ ] **8.3 Restore Cut Epilogue Variants & Part 3 Endings** `[Restored]` *(Medium / Low)* — Wire the 10 `Epilogue/Piece_*_WithLover_Unused.txt` variants, expose `rlStartEpilogueCharacterEndings` ([engine/epilogue/character_endings.asm](../engine/epilogue/character_endings.asm)), and remove the Rank-A gate on full parallax credits ([engine/epilogue/epilogue_steps.asm](../engine/epilogue/epilogue_steps.asm)).
- [ ] **8.4 Expose Sound Test Mode** `[Restored]` *(Low / Low)* — Repurpose Tab 4 of [engine/debug/debug_menu.asm](../engine/debug/debug_menu.asm) as a Title/Extras Sound Test.
- [ ] **8.5 Visual & Sprite Polish** `[Binary]` `[New]` *(Medium / Medium)* — Port/author updated Gen 2 portraits (Seliph, Adult Finn, Old Lewyn, Altena, Jeanne, Travant, Arion, Ishtar) and new class map/battle sprites via this repo's `gfx/` pipeline.

---

## Suite 9 (Experimental): Later-FE Skills Catalog `[New]`

*Technical note:* Vanilla [include/Skills.h](../include/Skills.h) has 3 unused skill IDs, 6 free class bits, and 5 free item bits; using Bank `$75` extension tables + `$7F/BA4A` WRAM scratch lets us add **unlimited** skills cleanly without touching vanilla bitfields.

### A. Positioning & Utility

- [ ] **9.1 Shove / Smite / Swap / Reposition** *(Medium / Medium)* — Tactically reposition slow foot units/healers across Jugdral's huge maps.
- [ ] **9.2 Pass** *(Low / Low)* — Move through enemy-occupied tiles (great for Thieves/Pegasus Knights).
- [ ] **9.3 Acrobat** *(Low / Low)* — Ignore terrain movement penalties (all passable tiles cost 1).
- [ ] **9.4 Canto+ (Infantry 2-Tile Canto)** *(Low / Low)* — Allow foot classes to move 2 tiles after acting, while mounted units keep full remaining movement.
- [ ] **9.5 Despoil** *(Low / Low)* — Gain 500–1,000G on a kill (helps struggling foot units afford repairs).

### B. Combat Stance & Phase Skills

- [ ] **9.6 Quick Riposte** *(Low / Low)* — Guaranteed follow-up on **enemy phase** when `HP >= 50%` (gives Generals/Armors/slow mages a distinct tank identity without needing Pursuit!).
- [ ] **9.7 Wary Fighter** *(Low / Low)* — Neither unit can perform a follow-up attack (great for Arden, Hannibal, and Baron/General bosses).
- [ ] **9.8 Desperation** *(Low / Low)* — At `<= 50%` HP, perform your follow-up attack *before* the enemy counters.
- [ ] **9.9 Blow / Stance Skills** *(Low / Low)* — Player-phase `Death / Darting / Armored / Warding Blow` (`+4/+6`) or enemy-phase `Fierce / Steady / Warding Stance`.
- [ ] **9.10 Close Counter / Bowrange +1** *(Low / Low)* — Sniper/Arch Knight class skill (`Bowrange +1` = 2–3 range!) or `Close Counter` (1–2 range bows).

### C. Support & Aura Skills

- [ ] **9.11 Rally Commands** *(Medium / Low)* — `Rally Strength / Speed / Defense / Spectrum` (`+4` to allies within 2–3 tiles, great for Dancers/Bards/Princes).
- [ ] **9.12 Demoiselle / Gentilhomme / Solidarity** *(Low / Low)* — Passive adjacent/2-tile `Charm`-style damage/crit/avoid auras.
- [ ] **9.13 Live to Serve** *(Low / Low)* — Healer recovers HP equal to the amount healed on an ally.
- [ ] **9.14 Healtouch / Staff Savant** *(Low / Low)* — `+5` HP healed by staves, or `+1`–`+2` staff range.
- [ ] **9.15 Shade / Provoke** *(Low / Low)* — Adjust AI target priority in `rsAICalculateAttackChance` ([engine/ai/attack.asm](../engine/ai/attack.asm)).

### D. Proc, Defense & Utility Skills

- [ ] **9.16 Aegis** *(Low / Low)* — `Skl%` or `Lv%` chance to halve Magic/Bow damage (pairs with Pavise).
- [ ] **9.17 Resolve** *(Low / Low)* — `+50%` Skl/Spd when `HP <= 50%`.
- [ ] **9.18 Mercy** *(Low / Low)* — Non-lethal skill: leaves foe at `1 HP` so trainees/kids can take the kill.
- [ ] **9.19 Iote's Shield / Nullify** *(Low / Low)* — Class-weakness immunity (as a skill or accessory).
- [ ] **9.20 Savage Blow** *(Medium / Low)* — Splash damage (`20%` MaxHP) to enemies within 2 tiles after initiating combat.

---

## Suite 10 (Experimental): The Rescue / Ferrying Mechanic `[New]`

**Why it fits FE4:** Rescue solves 64×64 foot-unit lag *organically*—horses and fliers carry Arden, Ayra, Lewyn, Julia, or healers to the front lines, keeping cavalry essential while making infantry dramatically more usable, and bridging seamlessly into *Thracia 776*.

### A. Core Design Choices

- [ ] **10.1 Enable Rescue / Drop / Take / Give Commands** *(High / Medium)*
- [ ] **10.2 Carrying Eligibility Rule:**
  - [ ] *Simple (Recommended for FE4):* Mounted & Flying classes can carry any Infantry / Armor / Mage / Dancer (no new Constitution stat needed).
  - [ ] *Classic Con/Aid:* Add a `Weight / Build` stat per class/character (`Con < Aid`).
- [ ] **10.3 Carrying Combat Penalty:**
  - [ ] Halved `Skl` and `Spd` while carrying (FE5/GBA classic).
  - [ ] `-5` `Skl`/`Spd` and disabled `Pursuit`.
  - [ ] Cannot initiate combat while carrying (defensive penalty only).
- [ ] **10.4 Edge-Case Rules:**
  - [ ] **Canto Interaction:** `Rescue` allows remaining Canto movement; `Drop` ends action (or allows Canto).
  - [ ] **Carrier Death:** Passenger drops safely onto carrier's tile (survivable) vs. dies with carrier.
  - [ ] **Castle Entry:** Entering a castle while carrying automatically deposits the passenger into the castle.
  - [ ] **Auras / Love:** Carried units do not grant adjacent love points or Charm/Leadership auras until dropped.

### B. Disassembly Implementation Blueprint

- Uses `DeploymentStateHidden` ([include/Deployment.h](../include/Deployment.h)) + unused `UnitState` bits `$0008/$0010/$0020` ([include/Characters.h](../include/Characters.h)).
- Stores a 72-byte `aRescuedByOffset` array in free WRAM (`$7F/BA4A–$7F/C549`), serialized into the expanded 32 KB SRAM.
- Draws a small passenger icon badge next to the carrier's map sprite in [engine/map/map_sprites.asm](../engine/map/map_sprites.asm).

---

## Suite 11 (Experimental): Distinct Non-Heritable Personal Skills `[New]`

**Why it fits FE4:** Gives *every* character—especially Gen 1 units without skills, Gen 2 kids with overlapping fathers, and Substitutes—an unmistakable personal identity without cluttering Gen 2 skill inheritance.

### A. Architecture

- [ ] **11.1 Enable Non-Heritable Personal Trait System** *(Medium / Low)*
  - Implemented as a **63-entry ROM table** (`aPersonalTraitTable`) indexed by `CharacterID` in Bank `$75`, checked dynamically alongside class/item/heritable skills (**0 bytes of SRAM needed**).
  - Completely excluded from `rlFillChildsConstantData` and `aValidInheritableSkills`.
  - Displayed in its own dedicated slot on the Status Screen (`status_screen.asm`).
- [ ] **11.2 Scope Choice:**
  - [ ] *Targeted:* Only for Substitutes & skill-less vanilla units (e.g., Arden, Claud, Edain, Brigid, Substitutes).
  - [ ] *Full Cast:* Unique personal trait for all 63 playable characters.

### B. Example Personal Trait Concepts *(Illustrative Roster)*

- [ ] **Sigurd — *Gallant Charge*:** `+10` Hit/Avo when initiating after moving 5+ tiles.
- [ ] **Arden — *Castle Sentinel*:** `+5` Def/Res & free 20% HP regen when guarding or within 2 tiles of a castle.
- [ ] **Quan — *Knight's Oath*:** `+3` Atk when fighting within 3 tiles of Ethlyn or Finn.
- [ ] **Ethlyn — *Devoted Escort*:** Staves heal `+5` extra HP; grants `+10` Avo to adjacent Quan/Sigurd.
- [ ] **Naoise & Alec — *Chalphy Vanguard*:** `+2` Atk (Naoise) / `+10` Hit & Avo (Alec) when within 3 tiles of each other or Sigurd.
- [ ] **Lex — *Defiant Heir*:** `+3` Def when wielding Axes.
- [ ] **Dew — *Nimble Fingers*:** `+15` Avoid when carrying `< 10,000G`; steals `+500G` extra on hit.
- [ ] **Tailtiu — *Storm's Edge*:** `+3` Mag when below `75%` HP.
- [ ] **Substitutes (Examples):**
  - **Asaello — *Hitman from Connacht*:** `+20` Crit against full-HP enemies.
  - **Muirne — *Gentle Prayer*:** Healing staves grant `+3` Def/Res to target for 1 turn (or `+5` HP healed).
  - **Deimne — *Plains Rider*:** `+15` Hit/Avo when standing on Plains or Roads.
  - **Tristan — *Oathkeeper*:** `+3` Def/Res when adjacent to an ally.
  - **Laylea — *Inspiring Dance*:** Danced units gain `+2` Atk/Spd until end of turn.

---

## Suite 12 (Experimental): Castle Support Conversations & Bond System `[New]`

**Why it fits FE4:** Connects organically to FE4's existing Castle Courtyard ([engine/castle/courtyard.asm](../engine/castle/courtyard.asm)), Castle Conversation Scene ([engine/castle/conversation.asm](../engine/castle/conversation.asm) — two portraits over six castle backdrops with `CONVERSATION_EXIT_COURTYARD`), and Lover Home Castle Conversations ([engine/castle/lover_conversation.asm](../engine/castle/lover_conversation.asm)). It feels like a natural evolution of FE4's chapter talks and *Path of Radiance*'s Base Conversations, giving units who wait or fight together rich interactions and event payoffs.

### A. Relationship Point System (Romantic + Platonic)

- [ ] **12.1 Romantic Support Tiers on Existing Love Points** *(Medium / Low)* — Reuse vanilla `aLoverRAMArea` (`0..500`) directly: **C** at `200`, **B** at `350`, **A (Lover)** at `500`, matching Augury thresholds without duplicating romantic storage.
- [ ] **12.2 Platonic Bond Points for Non-Couples** *(Medium / Low)* — Add a curated table of platonic pairs per generation (siblings, retainers, lord & knights, rivals, mentors, Gen 2 peers, substitutes — ~40–60 pairs/gen), stored compactly as 1 byte of bond points (`0..250`) + 2 bits of rank (`None/C/B/A`) in free WRAM (`$7F/BA4A`) and expanded 32 KB SRAM (~80 bytes total).
- [ ] **12.3 How Relationship Points Accrue** *(Low / Low)*
  - [ ] Adjacency at turn start (hooking `rlAddTurnStartLovePoints` in [engine/units/factions.asm](../engine/units/factions.asm))
  - [ ] Passive per-turn growth for canon pairs
  - [ ] Combat / action synergy (healing, dancing, rescuing/ferrying, or fighting within 3 tiles)
  - [ ] Chapter-gated **Base Conversations** (unlocks automatically when both units are in the same castle in a given chapter, *Path of Radiance* style, with zero point grinding)

### B. Activation & Castle UI Flow

- [ ] **12.4 Courtyard "Support / Talk" Command & Indicator** *(Medium / Low)* — Add a `Support` command to `CASTLE_CURSOR_COMMANDS` (`engine/castle/courtyard.asm`) reusing `rlBuildCastleTargetList` to list available support partners currently waiting in the same castle, with a badge/indicator on the courtyard grid when a unit has an unread conversation.
- [ ] **12.5 Multi-Castle Support Trigger** *(Low / Low)* — Allow triggering at the Home Castle Courtyard (or any seized castle where both units reside/visit) using `CASTLE_SCREEN_CONVERSATION` (`rlEnterCastleConversation` with `CONVERSATION_EXIT_COURTYARD` and selectable backdrops: fountain, cloister, hallway, throne, gate, alley).
- [ ] **12.6 Support Rank Cap Policy** *(Low / Low)*
  - [ ] Unlimited C/B/A platonic supports (FE13–FE17 style)
  - [ ] Capped at 1 A-rank + limited total supports (GBA style)
  - [ ] Unlimited C/B ranks, with a single A-rank "best friend / sworn ally" partner

### C. Rewards, Bonuses & Triggered Events

- [ ] **12.7 Combat Support Auras (3-Tile Range)** *(Medium / Low)* — Hook `rlGetTotalCharmAndLeadershipBonus` ([engine/battle/battle.asm](../engine/battle/battle.asm), which already scans all 72 rows within 3 tiles for Lover `+10` & Charm `+10`):
  - Romantic ramp: `C: +5 Hit/Avo`, `B: +5 Hit/Avo (+5% adj Crit)`, `A / Lover: vanilla +10 Hit/Avo & +20% adj Crit`.
  - Platonic aura: `C: +5 Hit/Avo`, `B: +10 Hit/Avo` (or `+1 Atk/Def`), `A: +10 Hit/Avo + 10% adj Crit` (or `+2 Atk/Def`), with an optional aura cap so stacked supports don't break FE4's hit/avoid curve.
- [ ] **12.8 Support-Triggered Additional Events & Rewards** *(Medium / Low)* — Just like FE4's chapter Talk events, completing specific support conversations can execute an event payload:
  - Permanent `+1`–`+3` stat boosts or bonus Love/Bond points
  - Item gifts / restored cut items (`Silence Sword`, `Thief Staff`, `Beo Sword`, rings) or gold
  - Unlocking **Allied Triangle Attacks** (e.g., Naoise/Alec/Arden reaching B/A support unlocks their Triangle Attack!)
  - Unlocking bonus **Gen 2 / Epilogue dialogue** variants or chapter secrets
- [ ] **12.9 Upgrade Vanilla Lover Home Castle Conversations** *(Low / Low)* — Optionally replace or supplement the generic two-line concatenation in [engine/castle/lover_conversation.asm](../engine/castle/lover_conversation.asm) (`aLoverHomeCastleArrivalLines` + `aLoverHomeCastleReplyLines`) with bespoke romantic A-rank castle scenes.

### D. Example Platonic & Cross-Character Support Pairings *(Illustrative)*

- **Gen 1:** Sigurd–Quan, Sigurd–Alec/Naoise/Arden, Naoise–Alec–Arden trio, Quan–Finn, Lewyn–Silvia/Erinys/Azelle, Ayra–Chulainn/Brigid, Lachesis–Beowulf/Finn/Ethlyn, Lex–Azelle, Dew–Edain/Jamke, Claud–Edain/Deirdre.
- **Gen 2 & Substitutes:** Seliph–Oifey/Shannan/Leif/Julia, Leif–Finn/Altena/Nanna, Ares–Nanna/Diarmuid/Seliph, Larcei–Scathach/Shannan, Ced–Fee/Lewyn, plus Substitutes bonding with lords and each other (e.g., Dalvin–Creidne–Tristan, Muirne–Deimne, Asaello–Daisy, Laylea–Charlot, Hawk–Ced-role peers).

### E. Technical Disassembly Blueprint

- Dialogue scripts live cleanly in ExHiROM banks `$50–$6F` (or `$75–$7D`, 576 KB free) using the existing VWF dialogue engine.
- Support definition table in Bank `$75`: `(CharA, CharB, Type, ThresholdC/B/A, BackdropID, ScriptPtrC/B/A, EventRewardPtr)`.
- State flags & platonic points (~80–120 bytes) fit effortlessly inside free WRAM (`$7F/BA4A–$7F/C549`) and the 32 KB SRAM expansion.

---

## Suite 13: Technical Architecture & Recommended Build Phases

### Repository & Build Notes

- **Target ROM Layout:** Build on top of the **8 MB ExHiROM** (`--lang eng`) configuration in [build.asm](../build.asm), which already relocates menu text (`$41–$4F`) and dialogue (`$50–$6F`), leaving **`$75/0000–$7D/FFFF` (576 KB)** completely free for new code, tables, and UI.
- **Build Pipeline (`build.py`):** Either develop on a dedicated mod branch editing `data/` + `engine/` directly, or extend `generate_overlay()` in [build.py](../build.py) (removing `CharacterData.csv`, `ItemData.csv`, `ClassMapSpriteAssignment.asm`, and `gfx/` from `UNSUPPORTED_OVERLAY`) so a `--mod polished` layer compiles cleanly.
- **SRAM & WRAM:** Upgrade SRAM header to 32 KB (`.byte $05` in `header.asm`) for Suspend + extra options; use `$7F/BA4A–$7F/C549` (~2.75 KB) for persistent runtime state.
- **Checksum Safety:** Use `python3 build.py mod --disable-checks` (or `tools/checksums.py` for ExHiROM) so `rlCheckCodeChecksums` never triggers the anti-tamper RN trap.

### Suggested Implementation Phases

1. **Phase 1 — Foundation & Bugfixes:** Difficulty toggle (Normal/Hard/Maniac), RNG seed fix, Tier 1 bugfixes (Suite 2), keeper text speedups, Status Screen Crit/Wins.
2. **Phase 2 — QoL & Tactical UI:** Map/Enemy-Phase speedups, Global Danger Zone, Complete Battle Forecast, Arena Map Battles & Forecast, Castle L/R cycling & Repair All, Depot in Item Window, Complete Talk Indicators, Mid-Turn Suspend.
3. **Phase 3 — Restored Content & Balance:** Cut talks/battle quotes/epilogues, Silence Sword & Thief Staff, Sound Test, weapon weight/Anima/Pursuit/Terrain polish, Substitute buffs.
4. **Phase 4 — Branching Promotions & New Classes:** Clean Castle Class Change Preview UI, new classes (`Valkyrie`, `Iron Knight`, `Iron Mage`, `Berserker`, `Mercenary`, `Hero`, `Forrest`, `Lancer`), 63-character branching table, Maniac Mode enemy squad/boss overhaul.
5. **Phase 5 — Experimental Systems:** Rescue/Ferrying mechanic, Later-FE Skills, Non-Heritable Personal Traits, Castle Support Conversations & Bond System.
