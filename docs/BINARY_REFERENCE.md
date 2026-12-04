# FE4 Binary (RM 2.97) — Complete Technical Reference

> Extracted directly from `Binary 0.7.ups` with `Jp to En.ups` reversed (pure Japanese Binary RM 2.97 vs. vanilla `fe4.sfc`), mapped to this disassembly's `labels.txt` and CSVs.

---

## 1. Patch Provenance & ROM Memory Map

- **Total modified bytes:** `172,116` bytes across `1,056` contiguous ranges in `40` ROM banks (4 MB HiROM).
- **IPS vs. UPS verification:** `Binary 0.7.ips` and `Binary 0.7.ups` are byte-for-byte identical after the 512-byte copier header (`0` differing bytes).

### Bank `$83` `aMainDataOffsets` Relocation (`$83/8000`)

| Index | Table | Vanilla Offset | Binary Offset |
|---|---|---|---|
| `$00` | `aCharacterNameOffsets` | `$9A59` | `$9027` |
| `$01` | `aCharacterDataOffsets` | `$ADF5` | `$C269` |
| `$02` | `aClassNameOffsets` | `$8AB3` | `$89C9` |
| `$03` | `aClassDataOffsets` | `$8F35` | `$8016` |
| `$04` | `aMovementCostOffsets` | `$987D` | `$8E4B` |
| `$05` | `aTerrainAvoidOffsets` | `$9A21` | `$8FEF` |
| `$06` | `aItemNameOffsets` | `$DC12` | `$A759` |
| `$07` | `aItemDescriptionOffsets` | `$E2E8` | `$AF7F` |
| `$08` | `aItemDataOffsets` | `$E9D0` | `$B7B0` |
| `$09` | `aMainDataEntry12Unused` | `$D8E6` | `$A44D` |
| `$0A` | `aFactionNameOffsets` | `$D8E8` | `$A42F` |

### Major Free-Space Injections

| SNES Range | Size (bytes) | Contents / Purpose |
|---|---|---|
| `$C0/3C20–$C0/7FEB` | 16,500+ | Custom battle animation sheets / palettes / graphics |
| `$80/F640–$80/FC5E` | 1,567 | Custom portrait/UI tile & menu data |
| `$81/93E0–$81/9F3E` | 2,882 | Custom map/menu routines & tables |
| `$81/F0F0–$81/FFE7` | 3,814 | Expanded `aUNITGroupData*` enemy squads |
| `$82/9500–$82/9A03` | 1,284 | Custom combat engine: Dual-Stage Pursuit (`$82/9540`), Universal Crit (`$82/95C0`), Devil backfire (`$82/96E0`), Miracle OHKO halving (`$82/9760`), Vantage (`$82/97C0`), Accost (`$82/9830`), Pavise (`$82/98D0`), Status/Effect hooks |
| `$82/9C30–$82/BFEF` | 9,143 | Custom battle/effect/AI helper code & tables |
| `$82/C281–$82/DFE7` | 7,400+ | Relocated `aHolyBloodData` (`$82/D326`), boss/battle helpers (`$82/D050`, `$82/D090`, `$82/D28C`) |
| `$83/F865–$83/FFFF` | 1,946 | New character/enemy data overflow + `$83/FFFD` bank-read trampolines |
| `$84/FF0B–$84/FFFF` | 245 | Combat hooks: Pursuit (`$84/FF0B`), `STR/2` weight (`$84/FF14`), Status immunity (`$84/FF9F`) |
| `$85/EA70–$85/FFF9` | 5,500+ | Expanded Weapon Stat-Boost table (`$85/EA70`), Universal Mount/Dismount (`$85/EBEE`), **63-char Branching Promotion/Dismount Table (`$85/ECA0`)**, Limited-Equip Weapon checks (`$85/F0E0`), Sword Skill unlock (`$85/F400`), Promoted EXP (`$85/F5A0`) |
| `$87/FDD9–$87/FFF9` | 551 | Nibble-packed Class Stat unpackers (`$87/FEE6`), Difficulty growth scaling (`$87/FEFF`), Movement unpacker (`$87/FE3C`), Class Crit (`$87/FE44`) |
| `$89/F8C0–$89/FCDF` | 1,056 | Status Screen Crit/Wins/Losses helpers, **Victory Crit table (`$89/FB50`)**, **100-Boss Hard-Mode Crit table (`$89/FB7C`)** |
| `$8A/FD0F–$8A/FFFF` | 753 | Branching Class Change selection helpers (`$8A/FD0F–$8A/FDE6`) & Arena/Weapon list filters (`$8A/FFB9`) |
| `$9E/FD10–$9E/FE1A` | 267 | Map battle weapon/death quote helpers |
| `$AE/FA90`, `$B1/FDA0`, `$B3/EFD0` | 5,886 | Modified chapter dialogue & epilogue pointer tables |

---

## 2. Complete ASM Hook Index (97 JSL/JML Hooks + Key In-Place Patches)

Every `JSL` (`$22`) and `JML` (`$5C`) inserted into vanilla routines pointing into Binary's free-space regions, grouped by subsystem:

| Vanilla SNES | Disassembly Symbol | Instruction | Role |
|---|---|---|---|
| `$80/B41F` | `rsSetupWorldMapScreen+$7D` | `JSL $91/FAAE` | World map setup hook |
| `$84/839A` | `rlCreateUnit+$3` | `JSL $83/FFFD` | Character data Bank `$83` overflow trampoline |
| `$84/8538` | `rlGetCharacterClass+$A` | `JSL $83/FFFD` | Character class lookup trampoline |
| `$84/856F` | `rlGetCharacterLevel+$5` | `JSL $83/FFFD` | Character level lookup trampoline |
| `$84/85A8` | `rlGetCharacterMapSprite+$C` | `JSL $83/FFFD` | Character map sprite lookup trampoline |
| `$84/8643` | `rlGetCharacterEquipSlotItemROMPointer+$17` | `JSL $83/FFFD` | Character equip slot lookup trampoline |
| `$84/86B6` | `rlGetCharacterWinCount+$16` | `JSL $83/FFFD` | Character win count lookup trampoline |
| `$84/86FA` | `rlGetCharacterLossCount+$15` | `JSL $83/FFFD` | Character loss count lookup trampoline |
| `$84/A095` | `rlGetSelectedUnitWeaponRank+$0` | `JSL $85/EEA0` | Expanded weapon stat-boost lookup (`$85/EEA0`) |
| `$84/D1ED` | `rlUnitDismount+$21` | `JSL $85/EBEE` | Universal Dismount class lookup (`$85/EBEE`) |
| `$84/D25F` | `rlUnitMount+$18` | `JSL $85/EC47` | Universal Mount class lookup (`$85/EC47`) |
| `$84/D745` | `rsCheckIfFightingMajorBoss+$8` | `JSL $82/D28C` | Major boss check / Hard mode hook |
| `$84/D9CF` | `rlActionStructAdjustFinalStats+$19` | `JSL $82/D050` | Battle final stats adjustment |
| `$84/DAF3` | `rsSetHalvedBattleMight+$3` | `JSL $87/FE74` | Halved-attack check (`Loptous` / `Lopto Sword` / `Blagi` / `Naga's Blessing`) |
| `$84/DB1E` | `rsSetHalvedBattleMight+$2E` | `JSL $82/96B0` | Apply halved attack |
| `$84/E130` | `rsActionStructTryProcSwordSkillsEffect+$2A` | `JSL $85/F400` | Unrestricted Sword Skill proc dispatcher (`$85/F400`) |
| `$84/E169` | `rsActionStructTryProcSwordSkillsEffect+$63` | `JSL $85/F48D` | White Sword (Sol+Luna) / Black Sword (+10 Atk/Def) hook |
| `$84/E19A` | `rsActionStructTryProcSwordSkillsEffect+$94` | `JSL $87/FE5C` | Weapon crit / skill check |
| `$84/E213` | `rsActionStructAdjustVantageRoundOrder+$3` | `JSL $82/97C0` | Vantage always-first + higher-AS tiebreak (`$82/97C0`) |
| `$84/E225` | `rsActionStructAdjustVantageRoundOrder+$15` | `JSL $82/97F2` | Vantage helper |
| `$84/E3F8` | `rsActionStructCheckForAccost+$0` | `JSL $82/9830` | Accost activation hook (`$82/9830`) |
| `$84/E575` | `rsActionStructRoundCheckIfHit+$21` | `JSL $84/FFB1` | Hit / Miracle check hook |
| `$84/E5B1` | `rsActionStructRoundCheckIfHit+$5D` | `JSL $84/FFB9` | Hit check post-hook |
| `$84/E5ED` | `rsActionStructRoundTryProcPavise+$0` | `JSL $82/98D0` | Pavise: `Lv%` for `Def + 20` (`$82/98D0`) |
| `$84/E690` | `rsActionStructRoundTryProcCrit+$A` | `JSL $82/9760` | Miracle lethal-damage halving (`$82/9760`) |
| `$84/E716` | `rsActionStructInflictDamageAndExp+$20` | `JSL $82/96E0` | Devil Sword/Axe `(40 - Luk)%` backfire (`$82/96E0`) |
| `$84/E7F5` | `rsActionStructInflictDamageAndExp+$FF` | `JSL $85/F615` | EXP kill boss-bonus hook (`$85/F615`) |
| `$84/E80F` | `rsActionStructInflictDamageAndExp+$119` | `JSL $85/F5A0` | EXP promoted `+5` effective level (`$85/F5A0`) |
| `$84/E8B2` | `rsActionStructWeaponTraitStatusSword+$3F` | `JSL $82/9588` | Status sword / Blizzard sleep effect hook |
| `$84/ECB7` | `rsActionStructWeaponTraitLifeSteal+$37` | `JSL $84/FFE5` | LifeSteal / Nosferatu hook |
| `$84/EE49` | `rsActionStructStaffEffectStatus+$17` | `JSL $85/EBB0` | Status staff RNG accuracy roll (`$85/EBB0`) |
| `$84/EE7C` | `rsActionStructStaffEffectStatus+$4A` | `JSL $84/FFC5` | Status staff post-hit hook |
| `$84/F62A` | `rlCheckWeaponEquippable+$1E` | `JSL $85/F0E0` | Limited-equipment weapon check (`$85/F0E0`) |
| `$84/F703` | `rlCheckStaffEquippable+$45` | `JSL $85/F0E0` | Limited-equipment staff check (`Again`) |
| `$84/F72D` | `rlCheckSelectedUnitCanUseItem+$23` | `JSL $85/F0E0` | General usability check (`$85/F0E0`) |
| `$84/FA35` | `rlGetUniqueEquipmentOrDrops+$12` | `JSL $83/FFFD` | Unique equipment / drops trampoline |
| `$84/FD98` | `rlGetSelectedUnitBattleCrit+$0` | `JSL $82/95C0` | Universal Crit formula (`$82/95C0`) |
| `$84/FD9C` | `rlGetSelectedUnitBattleCrit+$4` | `JSL $82/9628` | Crit formula part 2 (`$82/9628`) |
| `$84/FDE9` | `rlGetSelectedUnitBattleCrit+$51` | `JSL $82/9634` | Crit post-check (`$82/9634`) |
| `$84/FE0F` | `rlGetSelectedUnitBattleAttackSpeed+$13` | `JSL $84/FF14` | `STR/2` weapon weight mitigation (`$84/FF14`) |
| `$84/FF0B` | `rlFindTargetsForItemRange+$39` | `JSL $82/9540` | Dual-Stage Pursuit (`+3` w/ Pursuit, `+6` w/o, `$82/9540`) |
| `$84/FF3A` | `rlFindTargetsForItemRange+$68` | `JSL $82/9970` | Helper / UI / Battle Scene hook |
| `$84/FF42` | `rlFindTargetsForItemRange+$70` | `JSL $89/FAE2` | Helper / UI / Battle Scene hook |
| `$84/FF9F` | `rlFindTargetsForItemRange+$CD` | `JSL $85/EBBD` | Helper / UI / Battle Scene hook |
| `$84/FFA4` | `rlFindTargetsForItemRange+$D2` | `JSL $82/9930` | Helper / UI / Battle Scene hook |
| `$84/FFF0` | `rlFindTargetsForItemRange+$11E` | `JSL $82/D09A` | Helper / UI / Battle Scene hook |
| `$85/BC29` | `rlProcItemPopUpInit+$E` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$85/EEC4` | `rlMapMenuEmptyHook+$460` | `JSL $85/EF38` | Helper / UI / Battle Scene hook |
| `$85/F0E0` | `rlMapMenuEmptyHook+$67C` | `JSL $87/FE5C` | Helper / UI / Battle Scene hook |
| `$85/F45A` | `rlMapMenuEmptyHook+$9F6` | `JSL $85/F558` | Helper / UI / Battle Scene hook |
| `$85/F49C` | `rlMapMenuEmptyHook+$A38` | `JML $85/F523` | Helper / UI / Battle Scene hook |
| `$85/F4D8` | `rlMapMenuEmptyHook+$A74` | `JSL $85/F558` | Helper / UI / Battle Scene hook |
| `$85/F500` | `rlMapMenuEmptyHook+$A9C` | `JSL $85/F558` | Helper / UI / Battle Scene hook |
| `$85/F51F` | `rlMapMenuEmptyHook+$ABB` | `JSL $85/F558` | Helper / UI / Battle Scene hook |
| `$85/F553` | `rlMapMenuEmptyHook+$AEF` | `JSL $85/F558` | Helper / UI / Battle Scene hook |
| `$85/F615` | `rlMapMenuEmptyHook+$BB1` | `JSL $85/F5A0` | Helper / UI / Battle Scene hook |
| `$87/A44E` | `rlGetPromotedClassIfAvailable+$16` | `JSL $8A/FDD6` | Branching promotion lookup (`$8A/FDD6`) |
| `$87/F4D1` | `rlCheckIfCharacterHasFemaleGenerationID+$2` | `JSL $83/FFFD` | Female GenID lookup trampoline |
| `$87/F503` | `rlGetCharacterUnitType+$2` | `JSL $83/FFFD` | UnitType lookup trampoline |
| `$87/F55B` | `rsCreateUnitFromBuffersByType+$1` | `JSL $83/FFFD` | Unit creation buffer trampoline |
| `$87/FE9A` | `rsGatherUnitItems+$191` | `JSL $87/FE5C` | Helper / UI / Battle Scene hook |
| `$89/8857` | `rlStatusScreenDrawItemDetails+$EA` | `JSL $89/F9DA` | Item detail Weapon Crit display |
| `$89/887A` | `rlStatusScreenDrawItemDetails+$10D` | `JSL $82/9890` | Item detail extra traits (`$82/9890`) |
| `$89/95F1` | `rlStatusScreenDrawSummary+$E1` | `JSL $89/F910` | Status Screen top Crit display (`$89/F910`) |
| `$89/9681` | `rlStatusScreenDrawSummary+$171` | `JSL $89/F9C7` | Helper / UI / Battle Scene hook |
| `$89/96EB` | `rlStatusScreenDrawSummary+$1DB` | `JSL $89/F938` | Status Screen Crit/Effectiveness |
| `$89/96F1` | `rlStatusScreenDrawSummary+$1E1` | `JSL $89/FA70` | Helper / UI / Battle Scene hook |
| `$89/990A` | `rlStatusScreenDrawPersonalData+$29` | `JSL $89/FA3C` | Status Screen Leadership Stars (up to 8+) |
| `$89/9914` | `rlStatusScreenDrawPersonalData+$33` | `JSL $89/FA4A` | Helper / UI / Battle Scene hook |
| `$89/9B79` | `rlStatusScreenDrawPersonalData+$298` | `JSL $89/F9FA` | Status Screen Wins / Losses display |
| `$89/9C3F` | `rlStatusScreenDrawSummaryLabels+$9A` | `JSL $89/F99A` | Helper / UI / Battle Scene hook |
| `$89/9E5C` | `rlStatusScreenDrawPersonalDataLabels+$EA` | `JSL $89/FA10` | Helper / UI / Battle Scene hook |
| `$89/DA87` | `rsDebugMenuTab3Page1+$196` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$89/DA9F` | `rsDebugMenuTab3Page1+$1AE` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$89/DFBF` | `rsDebugMenuTab3Page2+$1C3` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$89/DFF0` | `rsDebugMenuTab3Page2+$1F4` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$89/F914` | `aOptionsMenuOffText+$67` | `JSL $82/95C0` | Helper / UI / Battle Scene hook |
| `$89/F929` | `aOptionsMenuOffText+$7C` | `JSL $89/FAD0` | Helper / UI / Battle Scene hook |
| `$89/FAD1` | `aOptionsMenuOffText+$224` | `JSL $89/FAE2` | Helper / UI / Battle Scene hook |
| `$89/FAD8` | `aOptionsMenuOffText+$22B` | `JSL $87/FE44` | Helper / UI / Battle Scene hook |
| `$8A/9EC8` | `rlBuildEquippableWeaponList+$11` | `JSL $8A/FFB9` | Arena weapon list filter |
| `$8A/9EFC` | `rlBuildEquippableWeaponList+$45` | `JSL $8A/FFDE` | Helper / UI / Battle Scene hook |
| `$8A/9F96` | `rlBuildEquippableWeaponListSameRange+$64` | `JSL $8A/FFDE` | Helper / UI / Battle Scene hook |
| `$8A/FD25` | `rsAuguryLeave+$25` | `JSL $8A/FD88` | Class Change branch X/Y/R cycle (`$8A/FD88`) |
| `$8A/FD49` | `rsAuguryLeave+$49` | `JSL $8A/FDAF` | Class Change branch 3 cycle (`$8A/FDAF`) |
| `$8A/FD8E` | `rsAuguryLeave+$8E` | `JSL $8A/FDD6` | Helper / UI / Battle Scene hook |
| `$8A/FDB5` | `rsAuguryLeave+$B5` | `JSL $8A/FDD6` | Helper / UI / Battle Scene hook |
| `$8A/FFC2` | `rsAuguryLeave+$2C2` | `JSL $87/FE5C` | Helper / UI / Battle Scene hook |
| `$8A/FFE4` | `rsAuguryLeave+$2E4` | `JSL $87/FE5C` | Helper / UI / Battle Scene hook |
| `$95/83A5` | `rsBattleSceneLoadCombatantSprites+$52` | `JSL $82/D090` | Helper / UI / Battle Scene hook |
| `$95/83FB` | `rsBattleSceneLoadCombatantSprites+$A8` | `JSL $82/D09A` | Helper / UI / Battle Scene hook |
| `$95/A79A` | `rsBattleSceneStartNextRound+$39` | `JSL $82/D0E0` | Helper / UI / Battle Scene hook |
| `$96/811E` | `rsBattleSceneRenderNames+$27` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$96/814D` | `rsBattleSceneRenderNames+$56` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$9E/987A` | `rlShowObtainedItemText+$1C` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$9E/98DA` | `rlShowWeaponBrokeText+$16` | `JSL $87/FEB2` | Helper / UI / Battle Scene hook |
| `$9E/A0D5` | `rlMapBattleStartDeathQuote+$1C` | `JSL $9E/FDE0` | Helper / UI / Battle Scene hook |

### Notable In-Place Code Patches
- **`$80/A777` (`rlInitRNArray`):** Randomizes RNG seed on reset.
- **`$80/E648` (`rsInitializeOptionsMenuVariables`):** Unlocks Difficulty (`Normal`/`Hard`) from Playthrough 1.
- **`$84/A6B6` (`rlGetWeaponStatBoostForSpecifiedStat`) & `$84/F66E` (`rlCheckWeaponEquippable`):** Allows Minor Holy Blood to equip Holy Weapons with halved stat bonuses (`lsr a`), except `Valkyrie` (`$73`).
- **`$84/D9C5` (`rlActionStructAdjustFinalStats`):** Effectiveness grants `+20` Attack instead of `100%` Crit.
- **`$84/DC06` (`rsGetUnit2LeadershipBonus`):** Leadership stars grant `+5%` Hit/Avoid per star (fixing vanilla `1★ = 0%`).
- **`$84/E106` (`rsActionStructTryProcSwordSkillsEffect`):** Removes Sword-only check so all weapons can proc Astra/Luna/Sol/White/Black.
- **`$84/E213` (`rsActionStructAdjustVantageRoundOrder`):** Vantage always activates regardless of HP, cancels opponent's Pursuit, and breaks ties by higher AS.
- **`$84/E663` (`rsActionStructRoundTryProcWrath`) & `$84/FD98`:** Critical hits deal `3×` post-defense damage (`3 * (Atk - Def)`), and `Nihil` no longer blocks crits.
- **`$84/EE38` (`rsActionStructStaffEffectStatus`):** Status staves keep `Mag > Res` check and add an RNG accuracy roll.
- **`$87/A511–$87/A6A5` (`rlGetClassStrength`..`Movement`):** Unpacks Male/Female nibble-packed bases (`$87/FEE6`), applies `-10%` Normal-mode enemy growth penalty (`$87/FEFF`), and unpacks Movement (`$87/FE3C`).
- **`$8A/F048` (`rsClassChangeConfirm`):** Adds `X`, `Y`, `R` inputs to cycle promotion branches.

---

## 3. Binary's Data Bit-Packing Tricks

To fit new mechanics into vanilla's fixed struct sizes without shifting Bank `$83` offsets:
- **`structClassROMEntry` (31 bytes):**
  - `Str`, `Mag`, `Skl`, `Spd`, `Def`, `Res` bases: **low nibble (`& $0F`) = Male base**, **high nibble (`>> 4`) = Female base** (`$87/FEE6`).
  - Byte `+$19` (vanilla `Movement`): repurposed as **Innate Class Crit %** (`$87/FE44`).
  - Byte `+$1A` (vanilla `MovementType`): **high nibble (`>> 4`) = Movement**, **low nibble (`& $0F`) = MovementType** (`$87/FE3C`).
- **`structWeaponStaffROMEntry` (19 bytes):**
  - Byte `+$0E` (vanilla `MinRange`): repurposed as **Weapon Crit %**.
  - Byte `+$0F` (vanilla `MaxRange`): **high nibble (`>> 4`) = MinRange**, **low nibble (`& $0F`) = MaxRange**.
- **Branching Promotion & Dismount Table (`$85/ECA0`):** 8 bytes per character `(CharID - 1) * 8`: `[Base, BaseDismt, Promo1, Promo1Dismt, Promo2, Promo2Dismt, Promo3, Promo3Dismt]`.

---

## 4. Table A — Complete 63-Character Branching Promotion & Dismount Table (`$85/ECA0`)

| # | Character | Base (Mounted / Dismt) | Branch 1 | Branch 2 | Branch 3 |
|---|---|---|---|---|---|
| 1 | **Sigurd** | KnightLord (`6`) / *Lord (`44`)* | — | — | — |
| 2 | **Naoise** | Cavalier (`0`) / *Dismt(Cav) (`66`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | DukeKnight (`7`) / *Lancer* (`53`)* | — |
| 3 | **Alec** | Cavalier (`0`) / *Dismt(Cav) (`66`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | DukeKnight (`7`) / *Lancer* (`53`)* | — |
| 4 | **Arden** | Armor (`34`) | IronKnight* (`67`) / *General (`26`)* | — | — |
| 5 | **Finn** | LanceKnight (`1`) / *Dismt(Cav) (`66`)* | DukeKnight (`7`) / *Lancer* (`53`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | — |
| 6 | **Quan** | DukeKnight (`7`) / *Prince (`46`)* | MasterKnight (`8`) / *Lancer* (`53`)* | Baron (`28`) | — |
| 7 | **Midir** | BowKnight (`2`) / *Archer (`21`)* | ArchKnight (`11`) / *Dismt(BowA) (`32`)* | Sniper (`24`) | — |
| 8 | **Lewyn** | Bard (`59`) | Sage (`58`) | WarMage(M) (`45`) | — |
| 9 | **Chulainn** | FreeFighter* (`30`) | Mercenary* (`25`) | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | — |
| 10 | **Azelle** | Mage (`54`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | WarMage(M) (`45`) | IronMage* (`29`) |
| 11 | **Jamke** | Hunter (`42`) | Warrior (`41`) | Sniper (`24`) | — |
| 12 | **Claud** | HighPriest (`56`) | — | — | — |
| 13 | **Beowulf** | FreeKnight (`4`) / *FreeFighter* (`30`)* | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | Mercenary* (`25`) | — |
| 14 | **Lex** | AxeKnight (`3`) / *Dismt(SwdC/AxeB) (`33`)* | GreatKnight (`14`) / *Dismt(GreatKn) (`37`)* | IronKnight* (`67`) / *General (`26`)* | — |
| 15 | **Dew** | Thief (`63`) | Rogue (`64`) | — | — |
| 16 | **Deirdre** | Priestess (`60`) | Sage (`58`) | — | — |
| 17 | **Ethlyn** | Troubadour (`5`) / *Dismt(Troub) (`35`)* | Paladin(F) (`10`) / *Dismt(PalF) (`36`)* | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 18 | **Lachesis** | Princess (`47`) | MasterKnight (`8`) / *Dismt(PalF) (`36`)* | — | — |
| 19 | **Ayra** | Myrmidon (`22`) | Swordmaster (`23`) | Mercenary* (`25`) | Hero*(Swd/Bow) (`52`) |
| 20 | **Erinys** | PegasusKnight (`16`) / *Dismt(Cav) (`66`)* | FalconKnight (`17`) / *Dismt(PalF) (`36`)* | DragonMaster (`20`) / *Lancer* (`53`)* | — |
| 21 | **Tailtiu** | Mage (`54`) | WarMage(F) (`48`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 22 | **Silvia** | Dancer (`50`) | — | — | — |
| 23 | **Edain** | Priest (`51`) | Valkyrie* (`15`) / *HighPriest (`56`)* | Priestess (`60`) | — |
| 24 | **Brigid** | Sniper (`24`) | — | — | — |
| 25 | **Seliph** | Prince (`46`) | KnightLord (`6`) / *Lord (`44`)* | Baron (`28`) | — |
| 26 | **Shannan** | Swordmaster (`23`) | — | — | — |
| 27 | **Dalvin** | Myrmidon (`22`) | Mercenary* (`25`) | Hero*(Swd/Bow) (`52`) | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* |
| 28 | **Asaello** | Archer (`21`) | Sniper (`24`) | ArchKnight (`11`) / *Dismt(BowA) (`32`)* | — |
| 29 | **Leif** | Prince (`46`) | MasterKnight (`8`) / *Lord (`44`)* | Baron (`28`) | — |
| 30 | **Iuchar** | AxeKnight (`3`) / *Dismt(SwdC/AxeB) (`33`)* | GreatKnight (`14`) / *Dismt(GreatKn) (`37`)* | IronKnight* (`67`) / *General (`26`)* | Berserker* (`40`) |
| 31 | **Charlot** | Priest (`51`) | HighPriest (`56`) | Bishop (`57`) | IronMage* (`29`) |
| 32 | **Hawk** | Sage (`58`) | DarkBishop (`62`) | — | — |
| 33 | **Tristan** | FreeKnight (`4`) / *FreeFighter* (`30`)* | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | Mercenary* (`25`) |
| 34 | **AdultFinn** | LanceKnight (`1`) / *Dismt(Cav) (`66`)* | DukeKnight (`7`) / *Lancer* (`53`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | IronKnight* (`67`) / *General (`26`)* |
| 35 | **Deimne** | BowKnight (`2`) / *Archer (`21`)* | ArchKnight (`11`) / *Dismt(BowA) (`32`)* | Sniper (`24`) | — |
| 36 | **Hannibal** | General (`26`) | IronKnight* (`67`) / *General (`26`)* | Baron (`28`) | — |
| 37 | **Ares** | Cavalier (`0`) / *Dismt(Cav) (`66`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | — |
| 38 | **Amid** | Mage (`54`) | WarMage(M) (`45`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 39 | **Oifey** | Cavalier (`0`) / *Dismt(Cav) (`66`)* | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* | DukeKnight (`7`) / *Lancer* (`53`)* | IronKnight* (`67`) / *General (`26`)* |
| 40 | **Daisy** | Thief (`63`) | Rogue (`64`) | — | — |
| 41 | **Creidne** | Myrmidon (`22`) | Mercenary* (`25`) | Swordmaster (`23`) | Hero*(Swd/Bow) (`52`) |
| 42 | **Muirne** | Priest (`51`) | HighPriest (`56`) | Priestess (`60`) | — |
| 43 | **Julia** | Priestess (`60`) | Sage (`58`) | — | — |
| 44 | **Altena** | DragonKnight (`19`) / *Dismt(Cav) (`66`)* | DragonMaster (`20`) / *Lancer* (`53`)* | FalconKnight (`17`) / *Dismt(PalF) (`36`)* | — |
| 45 | **Hermina** | PegasusKnight (`16`) / *Dismt(Cav) (`66`)* | FalconKnight (`17`) / *Dismt(PalF) (`36`)* | DragonMaster (`20`) / *Lancer* (`53`)* | — |
| 46 | **Linda** | Mage (`54`) | WarMage(F) (`48`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 47 | **Laylea** | Dancer (`50`) | — | — | — |
| 48 | **Jeanne** | Troubadour (`5`) / *Dismt(Troub) (`35`)* | Paladin(F) (`10`) / *Dismt(PalF) (`36`)* | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 49 | **Iucharba** | AxeFighter (`39`) | Warrior (`41`) | Mercenary* (`25`) | Berserker* (`40`) |
| 50 | **Scathach** | FreeFighter* (`30`) | Mercenary* (`25`) | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | — |
| 51 | **Febail** | Archer (`21`) | Sniper (`24`) | ArchKnight (`11`) / *Dismt(BowA) (`32`)* | — |
| 52 | **Coirpre** | Priest (`51`) | HighPriest (`56`) | IronMage* (`29`) | — |
| 53 | **Ced** | Sage (`58`) | — | — | — |
| 54 | **Diarmuid** | FreeKnight (`4`) / *FreeFighter* (`30`)* | Ranger(ForrestKn) (`12`) / *Forrest* (`68`)* | Mercenary* (`25`) | Paladin(M) (`9`) / *Dismt(SwdA) (`31`)* |
| 55 | **Lester** | BowKnight (`2`) / *Archer (`21`)* | ArchKnight (`11`) / *Dismt(BowA) (`32`)* | Sniper (`24`) | — |
| 56 | **Arthur** | Mage (`54`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | WarMage(M) (`45`) | IronMage* (`29`) |
| 57 | **Patty** | Thief (`63`) | Rogue (`64`) | — | — |
| 58 | **Larcei** | Myrmidon (`22`) | Swordmaster (`23`) | Mercenary* (`25`) | Hero*(Swd/Bow) (`52`) |
| 59 | **Lana** | Priest (`51`) | Valkyrie* (`15`) / *HighPriest (`56`)* | Priestess (`60`) | — |
| 60 | **Fee** | PegasusKnight (`16`) / *Dismt(Cav) (`66`)* | FalconKnight (`17`) / *Dismt(PalF) (`36`)* | DragonMaster (`20`) / *Lancer* (`53`)* | — |
| 61 | **Tine** | Mage (`54`) | WarMage(F) (`48`) | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |
| 62 | **Lene** | Dancer (`50`) | — | — | — |
| 63 | **Nanna** | Troubadour (`5`) / *Dismt(Troub) (`35`)* | Paladin(F) (`10`) / *Dismt(PalF) (`36`)* | MageKnight (`13`) / *Dismt(MageKn) (`55`)* | — |

---

## 5. Table B — All 72 Classes (Unpacked from `binary_jp.sfc`)

| ID | Vanilla Name | Binary JP Name (Role) | HP | Base M/F (Str/Mag/Skl/Spd/Def/Res) | Enemy Growths | Ranks (Swd..Drk) | Crit | Mov | MT | Skills | Gold |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | `Cavalier` | ソシアルナイト (Cavalier) | 27 | 7/0/6/6/6/0 | 100/40/10/40/40/40/20 | `BC????????` | 0% | 8 | 0 | `$0401` | 1000 |
| 1 | `LanceKnight` | ランスナイト (LanceKnight) | 28 | 7/0/6/6/6/0 | 100/40/10/40/40/40/20 | `CB????????` | 0% | 8 | 0 | `$0401` | 1000 |
| 2 | `BowKnight` | アーチナイト (BowKnight) | 25 | 7/0/6/6/6/0 | 100/40/10/40/40/40/20 | `C??B??????` | 0% | 8 | 0 | `$0401` | 1000 |
| 3 | `AxeKnight` | アクスナイト (AxeKnight) | 29 | 7/0/6/6/6/0 | 100/40/10/40/40/40/20 | `C?B???????` | 0% | 8 | 0 | `$0401` | 1000 |
| 4 | `FreeKnight` | フリーナイト (FreeKnight) | 27 | 6/0/7/7/6/0 | 100/40/10/40/40/40/20 | `B?B???????` | 0% | 8 | 0 | `$0401` | 1000 |
| 5 | `Troubadour` | トルバドール (Troubadour) | 23 | 3/3/6/6/3/3 | 100/40/40/40/40/40/25 | `B???C?????` | 0% | 8 | 0 | `$0401` | 1000 |
| 6 | `KnightLord` | ロードナイト (KnightLord) | 35 | 10/3/7/7/7/3 | 100/40/20/40/40/40/20 | `AB????????` | 0% | 9 | 1 | `$0409` | 5000 |
| 7 | `DukeKnight` | デュークナイト (DukeKnight) | 37 | 11/0/7/7/9/3 | 100/40/10/40/40/40/20 | `BA????????` | 0% | 9 | 1 | `$0401` | 3000 |
| 8 | `MasterKnight` | マスターナイト (MasterKnight) | 39 | M:12/7/12/12/12/7 F:11/8/12/12/11/8 | 100/40/40/40/40/40/20 | `AAAAAAAAC?` | 0% | 9 | 1 | `$0409` | 5000 |
| 9 | `Paladin` | パラディン (Paladin(M)) | 37 | 9/5/9/9/9/5 | 100/40/30/40/40/40/20 | `ABB???????` | 0% | 9 | 1 | `$0401` | 3000 |
| 10 | `PaladinF` | パラディン (Paladin(F)) | 35 | 8/6/9/9/8/6 | 100/40/40/40/40/40/25 | `BC??C?????` | 0% | 9 | 1 | `$0401` | 3000 |
| 11 | `ArchKnight` | ボウナイト (ArchKnight) | 35 | 10/0/8/8/8/3 | 100/40/10/40/40/40/20 | `B??A??????` | 0% | 9 | 1 | `$0401` | 3000 |
| 12 | `Ranger` | フォレストナイト (Ranger(ForrestKn)) | 37 | 8/0/15/12/8/3 | 100/40/10/40/40/40/20 | `A?B???????` | 0% | 9 | 1 | `$0411` | 3000 |
| 13 | `MageKnight` | マージナイト (MageKnight) | 35 | M:5/10/7/7/5/7 F:3/11/7/8/5/7 | 100/30/40/40/40/30/30 | `B???CBBB??` | 0% | 9 | 1 | `$0401` | 3000 |
| 14 | `GreatKnight` | グレートナイト (GreatKnight) | 40 | 12/0/7/7/10/3 | 100/40/10/40/40/40/20 | `B?A???????` | 0% | 9 | 1 | `$0401` | 3000 |
| 15 | `PegasusRider` | ヴァルキュリア (Valkyrie*) | 33 | 0/12/9/8/5/12 | 100/0/40/40/40/30/40 | `????ACCCB?` | 0% | 8 | 1 | `$0401` | 3000 |
| 16 | `PegasusKnight` | ペガサスナイト (PegasusKnight) | 25 | 7/3/7/12/5/7 | 100/40/30/40/40/40/30 | `BB????????` | 0% | 8 | 2 | `$0401` | 1000 |
| 17 | `FalconKnight` | ファルコンナイト (FalconKnight) | 35 | 7/7/10/15/7/12 | 100/40/40/40/40/40/30 | `BA??C?????` | 0% | 8 | 2 | `$0411` | 3000 |
| 18 | `Dragonrider` | ドラゴンライダー (DragonRider) | 30 | 9/0/5/5/8/0 | 100/40/10/40/40/40/20 | `BB????????` | 0% | 9 | 2 | `$0401` | 1000 |
| 19 | `Dragonknight` | ドラゴンナイト (DragonKnight) | 35 | M:10/0/7/6/11/1 F:9/0/7/7/10/2 | 100/40/10/40/40/40/20 | `BA????????` | 0% | 9 | 2 | `$0401` | 2000 |
| 20 | `Dragonmaster` | ドラゴンマスター (DragonMaster) | 40 | M:12/0/9/7/14/2 F:11/0/10/8/13/2 | 100/40/10/40/40/40/20 | `AA????????` | 0% | 9 | 2 | `$0409` | 5000 |
| 21 | `Archer` | アーチャー (Archer) | 25 | M:7/0/7/7/5/0 F:6/0/8/8/4/0 | 100/40/0/40/40/40/20 | `???B??????` | 0% | 6 | 3 | `$0000` | 1000 |
| 22 | `Myrmidon` | ソードファイター (Myrmidon) | 25 | M:7/0/9/9/5/0 F:6/0/10/10/4/0 | 100/40/10/40/40/40/20 | `A?????????` | 0% | 6 | 3 | `$0000` | 1000 |
| 23 | `Swordmaster` | ソードマスター (Swordmaster) | 35 | M:8/0/15/14/7/3 F:7/0/15/15/7/3 | 100/40/20/40/40/40/20 | `A?????????` | 10% | 7 | 3 | `$0018` | 3000 |
| 24 | `Sniper` | スナイパー (Sniper) | 37 | M:10/0/12/12/7/3 F:8/0/13/13/7/3 | 100/40/20/40/40/40/20 | `???A??????` | 5% | 7 | 3 | `$0008` | 3000 |
| 25 | `Hero` | マーシナリー (Mercenary*) | 37 | M:11/3/11/11/7/3 F:9/3/12/12/7/3 | 100/40/30/40/40/40/20 | `A?A???????` | 5% | 7 | 3 | `$0008` | 3000 |
| 26 | `General` | ジェネラル (General) | 38 | 11/0/6/5/13/3 | 100/40/30/40/40/40/20 | `AABB??????` | 0% | 5 | 4 | `$0002` | 3000 |
| 27 | `Emperor` | エンペラー (Emperor) | 39 | 15/15/15/15/15/15 | 120/40/40/40/40/40/30 | `AAAAAAAACC` | 0% | 5 | 4 | `$080A` | 10000 |
| 28 | `Baron` | バロン (Baron) | 40 | 12/7/7/7/13/7 | 100/40/40/40/40/40/25 | `AAAAAAAAC?` | 0% | 5 | 4 | `$0002` | 5000 |
| 29 | `Soldier` | アイアンマージ (IronMage*) | 35 | 5/10/6/5/10/8 | 100/30/40/40/40/40/40 | `????BBBBC?` | 0% | 5 | 4 | `$0002` | 3000 |
| 30 | `SpearSoldier` | フリーファイター (FreeFighter*) | 28 | 7/0/8/9/5/0 | 100/40/10/40/40/40/20 | `B?B???????` | 0% | 6 | 3 | `$0000` | 1000 |
| 31 | `AxeSoldier` | ナイト (Dismt(SwdA)) | 35 | 9/5/9/9/8/3 | 100/40/10/40/40/40/20 | `A?????????` | 0% | 6 | 11 | `$0000` | 3000 |
| 32 | `BowSoldier` | ナイト (Dismt(BowA)) | 35 | 10/0/8/8/7/3 | 100/40/10/40/40/40/20 | `???A??????` | 0% | 6 | 11 | `$0000` | 3000 |
| 33 | `SwordSoldier` | ナイト (Dismt(SwdC/AxeB)) | 25 | 7/0/6/6/5/0 | 100/40/0/40/40/40/20 | `C?B???????` | 0% | 6 | 11 | `$0000` | 1000 |
| 34 | `LanceArmor` | アーマー (Armor) | 35 | 9/0/5/3/10/0 | 100/40/10/40/40/40/20 | `BBBB??????` | 0% | 5 | 4 | `$0000` | 1000 |
| 35 | `AxeArmor` | ナイト (Dismt(Troub)) | 25 | 3/3/6/6/3/2 | 100/40/30/40/40/40/20 | `B???C?????` | 0% | 6 | 11 | `$0000` | 1000 |
| 36 | `BowArmor` | ナイト (Dismt(PalF)) | 25 | 8/5/9/9/7/5 | 100/40/30/40/40/40/20 | `B???C?????` | 0% | 6 | 11 | `$0000` | 3000 |
| 37 | `SwordArmor` | ナイト (Dismt(GreatKn)) | 25 | 11/0/8/8/8/3 | 100/40/20/40/40/40/20 | `B?A???????` | 0% | 6 | 11 | `$0000` | 3000 |
| 38 | `Barbarian` | バーバリアン (Barbarian) | 30 | 6/0/1/7/5/0 | 100/40/0/40/40/40/10 | `??B???????` | 0% | 6 | 5 | `$0000` | 1000 |
| 39 | `Fighter` | アクスファイター (AxeFighter) | 31 | 8/0/3/8/8/0 | 100/40/0/40/40/40/20 | `??A???????` | 0% | 6 | 5 | `$0000` | 1000 |
| 40 | `Brigand` | バーサーカー (Berserker*) | 43 | 15/0/12/10/8/0 | 100/40/0/40/40/40/10 | `??A???????` | 20% | 7 | 5 | `$0004` | 4000 |
| 41 | `Warrior` | ウォーリア (Warrior) | 40 | 14/0/7/12/10/3 | 100/40/0/40/40/40/20 | `??AB??????` | 0% | 7 | 6 | `$0000` | 4000 |
| 42 | `Hunter` | ハンター (Hunter) | 28 | 7/0/4/7/5/0 | 100/40/0/40/40/30/10 | `???B??????` | 0% | 6 | 5 | `$0000` | 1000 |
| 43 | `Pirate` | パイレーツ (Pirate) | 30 | 8/0/3/7/5/0 | 100/40/0/40/40/40/10 | `??B???????` | 0% | 6 | 7 | `$0000` | 5000 |
| 44 | `JuniorLord` | ロード (Lord) | 25 | 9/3/9/9/7/3 | 100/40/30/40/40/40/20 | `A?????????` | 0% | 6 | 11 | `$0000` | 5000 |
| 45 | `WarMage` | マージファイター (WarMage(M)) | 30 | 5/12/10/10/7/7 | 100/30/40/40/40/30/30 | `B???CBBBC?` | 0% | 6 | 8 | `$0010` | 3000 |
| 46 | `Prince` | プリンス (Prince) | 25 | 8/3/7/7/7/3 | 100/40/40/40/40/40/20 | `B?????????` | 0% | 6 | 11 | `$0000` | 5000 |
| 47 | `Princess` | プリンセス (Princess) | 25 | 6/7/6/8/5/7 | 100/40/40/40/40/40/30 | `B???C?????` | 0% | 6 | 11 | `$0000` | 5000 |
| 48 | `WarMageF` | マージファイター (WarMage(F)) | 27 | 3/12/9/12/5/10 | 100/30/40/40/40/30/30 | `C???BBBBC?` | 0% | 6 | 8 | `$0010` | 3000 |
| 49 | `Queen` | クイーン (Queen) | 35 | 5/15/10/12/10/15 | 100/20/40/40/40/40/40 | `????AAAABC` | 5% | 6 | 9 | `$0808` | 10000 |
| 50 | `Dancer` | ダンサー (Dancer) | 21 | 3/0/3/10/1/3 | 100/40/30/40/40/40/20 | `C?????????` | 0% | 6 | 11 | `$0080` | 3000 |
| 51 | `Priest` | プリースト (Priest) | 21 | M:0/7/6/6/1/7 F:0/8/6/6/0/7 | 100/20/40/30/30/30/40 | `????B???C?` | 0% | 5 | 10 | `$0000` | 1000 |
| 52 | `Mage` | ゆうしゃ (Hero*(Swd/Bow)) | 37 | M:9/3/13/12/7/3 F:8/3/13/13/7/3 | 100/40/20/40/40/40/20 | `A??B??????` | 5% | 7 | 3 | `$0008` | 3000 |
| 53 | `FireMage` | ランサー (Lancer*) | 35 | M:10/0/8/8/8/3 F:9/0/8/9/8/3 | 100/40/10/40/40/40/20 | `BA????????` | 0% | 6 | 11 | `$0000` | 3000 |
| 54 | `ThunderMage` | マージ (Mage) | 22 | M:1/7/6/6/1/5 F:0/8/6/6/1/5 | 100/20/40/40/40/30/40 | `?????CCC??` | 0% | 5 | 10 | `$0000` | 1000 |
| 55 | `WindMage` | マージ (Dismt(MageKn)) | 25 | M:5/10/7/7/3/6 F:3/11/7/8/3/6 | 100/20/40/40/40/30/40 | `B???CBBB??` | 0% | 6 | 8 | `$0000` | 2000 |
| 56 | `HighPriest` | ハイプリースト (HighPriest) | 30 | M:2/12/9/8/3/10 F:0/13/9/8/2/11 | 100/20/40/40/40/30/40 | `????ACCCB?` | 0% | 5 | 10 | `$0000` | 3000 |
| 57 | `Bishop` | ビショップ (Bishop) | 32 | 0/10/8/5/3/10 | 100/20/40/40/40/30/40 | `????ABBBC?` | 0% | 5 | 10 | `$0000` | 4000 |
| 58 | `Sage` | セイジ (Sage) | 30 | M:2/14/12/13/3/12 F:0/15/12/14/3/12 | 100/20/40/40/40/30/40 | `????BAAABC` | 0% | 6 | 10 | `$0010` | 3000 |
| 59 | `Bard` | バード (Bard) | 30 | 0/7/7/10/3/7 | 100/20/40/40/40/30/40 | `?????CCCC?` | 0% | 6 | 10 | `$0000` | 1000 |
| 60 | `Priestess` | シャーマン (Priestess) | 25 | 0/11/8/8/3/11 | 100/20/40/40/40/30/40 | `????A???BC` | 0% | 5 | 10 | `$0000` | 3000 |
| 61 | `DarkMage` | ダークマージ (DarkMage) | 30 | 2/10/8/8/7/10 | 100/20/40/40/40/35/40 | `????BBBB?B` | 0% | 5 | 10 | `$0000` | 2000 |
| 62 | `DarkBishop` | ダークビショップ (DarkBishop) | 35 | 4/15/10/10/10/12 | 100/20/40/40/40/35/40 | `????ABBB?A` | 0% | 5 | 10 | `$0008` | 4000 |
| 63 | `Thief` | シーフ (Thief) | 25 | M:3/0/3/8/1/0 F:2/0/4/8/1/0 | 100/40/30/40/40/40/20 | `C?????????` | 0% | 6 | 3 | `$0020` | 5000 |
| 64 | `Rogue` | シーフファイター (Rogue) | 30 | M:7/3/7/13/5/3 F:6/3/8/13/5/3 | 100/40/30/40/40/40/20 | `A?????????` | 5% | 7 | 6 | `$0028` | 10000 |
| 65 | `Civilian` | シビリアン (Civilian) | 15 | 0/0/0/2/1/0 | 100/40/10/40/40/40/40 | `??????????` | 0% | 5 | 12 | `$0000` | 0 |
| 66 | `Child` | ナイト (Dismt(Cav)) | 25 | M:7/0/6/6/5/0 F:7/3/6/7/5/2 | 100/40/30/40/40/40/20 | `B?????????` | 0% | 6 | 11 | `$0000` | 1000 |
| 67 | `Ballistician` | アイアンナイト (IronKnight*) | 37 | 11/0/6/6/13/5 | 100/40/10/40/40/40/20 | `AAB???????` | 0% | 8 | 1 | `$0403` | 3000 |
| 68 | `IronBallistician` | フォーレスト (Forrest*) | 37 | 8/0/15/12/7/3 | 100/40/10/40/40/40/20 | `A?B???????` | 5% | 7 | 3 | `$0010` | 3000 |
| 69 | `KillerBallistician` | ロングアーチ (LongArch) | 35 | 5/0/2/0/10/3 | 100/40/0/50/30/30/20 | `???A??????` | 0% | 0 | 13 | `$0000` | 1000 |
| 70 | `GreatBallistician` | グレートアーチ (GreatArch) | 40 | 5/0/2/0/10/5 | 100/50/0/60/50/30/30 | `???A??????` | 0% | 0 | 13 | `$0000` | 2000 |
| 71 | `DarkPrince` | ダークプリンス (DarkPrince) | 25 | 5/15/12/12/10/15 | 100/10/40/40/40/10/40 | `????AAAA?A` | 5% | 6 | 14 | `$0808` | 10000 |

---

## 6. Table C — All 138 Items (Unpacked from `binary_jp.sfc`)

| ID | Vanilla Slot | Binary JP Name | Type | Rk | Mt | Hit | Wt | Crit | Rng | Dur | Cost | SB | Eff | Tr | Sk | Add/Stf |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | `IronSword` | てつの剣 | Wpn Swd | C | 5 | 80 | 7 | 0 | 1-1 | 40 | 3200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 1 | `SteelSword` | はがねの剣 | Wpn Swd | B | 9 | 80 | 10 | 0 | 1-1 | 35 | 4200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 2 | `SilverSword` | ぎんの剣 | Wpn Swd | A | 13 | 80 | 9 | 0 | 1-1 | 30 | 7200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 3 | `IronBlade` | てつの大剣 | Wpn Swd | B | 10 | 70 | 11 | 0 | 1-1 | 40 | 4000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 4 | `SteelBlade` | はがねの大剣 | Wpn Swd | B | 13 | 70 | 13 | 0 | 1-1 | 35 | 4900 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 5 | `SilverBlade` | ぎんの大剣 | Wpn Swd | A | 16 | 70 | 12 | 0 | 1-1 | 30 | 8400 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 6 | `MiracleSword` | ブラギの剣 | Wpn Swd | - | 13 | 80 | 12 | 0 | 1-1 | 25 | 20000 | `$12` | `$28` | `$0A` | `$0028` | `$54`/`$00` |
| 7 | `ThiefSword` | とうぞくの剣 | Wpn Swd | C | 2 | 60 | 5 | 0 | 1-1 | 50 | 1000 | `$00` | `$00` | `$00` | `$0001` | `$00`/`$00` |
| 8 | `BarrierBlade` | ロプトの剣 | Wpn Swd | - | 17 | 80 | 20 | 0 | 1-1 | 25 | 25000 | `$11` | `$00` | `$07` | `$0000` | `$00`/`$00` |
| 9 | `BerserkSword` | レディソード | Wpn Swd | C | 8 | 80 | 7 | 5 | 1-1 | 30 | 6600 | `$00` | `$04` | `$00` | `$0008` | `$00`/`$00` |
| 10 | `BraveSword` | ゆうしゃの剣 | Wpn Swd | B | 10 | 80 | 13 | 0 | 1-1 | 30 | 9600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 11 | `SilenceSword` | スリープの剣 | Wpn Swd | C | 7 | 70 | 12 | 0 | 1-1 | 15 | 7500 | `$00` | `$00` | `$06` | `$0000` | `$05`/`$00` |
| 12 | `SleepSword` | キルソード | Wpn Swd | B | 9 | 90 | 10 | 20 | 1-1 | 30 | 12000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 13 | `SlimSword` | レイピア | Wpn Swd | C | 5 | 90 | 5 | 10 | 1-1 | 30 | 7200 | `$00` | `$09` | `$00` | `$0000` | `$00`/`$00` |
| 14 | `Safeguard` | まもりの剣 | Wpn Swd | C | 9 | 80 | 10 | 0 | 1-1 | 30 | 8400 | `$21` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 15 | `FireSword` | ほのおの剣 | Wpn Swd | C | 9 | 70 | 11 | 0 | 1-2 | 30 | 7200 | `$00` | `$00` | `$01` | `$0000` | `$3F`/`$00` |
| 16 | `EarthSword` | だいちの剣 | Wpn Swd | C | 9 | 70 | 12 | 0 | 1-2 | 30 | 15000 | `$00` | `$00` | `$02` | `$0000` | `$4E`/`$00` |
| 17 | `ThunderSword` | いかずちの剣 | Wpn Swd | C | 9 | 70 | 11 | 0 | 1-2 | 30 | 7200 | `$00` | `$00` | `$01` | `$0000` | `$44`/`$00` |
| 18 | `WindSword` | かぜの剣 | Wpn Swd | C | 9 | 70 | 11 | 0 | 1-2 | 30 | 7200 | `$00` | `$02` | `$01` | `$0000` | `$49`/`$00` |
| 19 | `LightBrand` | ひかりの剣 | Wpn Swd | C | 9 | 70 | 11 | 0 | 1-2 | 30 | 9000 | `$00` | `$00` | `$01` | `$0020` | `$4D`/`$00` |
| 20 | `Mystletainn` | ミストルティン | Wpn Swd | ★ | 25 | 80 | 15 | 10 | 1-1 | 25 | 30000 | `$0C` | `$00` | `$02` | `$0000` | `$00`/`$00` |
| 21 | `Tyrfing` | ティルフィング | Wpn Swd | ★ | 25 | 80 | 16 | 0 | 1-1 | 25 | 30000 | `$01` | `$00` | `$00` | `$0008` | `$00`/`$00` |
| 22 | `Balmung` | バルムンク | Wpn Swd | ★ | 25 | 90 | 15 | 0 | 1-1 | 25 | 30000 | `$05` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 23 | `Armorslayer` | デビルソード | Wpn Swd | C | 25 | 70 | 18 | 0 | 1-1 | 13 | 5200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 24 | `Wingclipper` | トードの剣 | Wpn Swd | - | 13 | 80 | 14 | 10 | 1-2 | 25 | 30000 | `$09` | `$00` | `$01` | `$0000` | `$46`/`$00` |
| 25 | `BrokenSwordA` | あんこくの剣 | Wpn Swd | C | 10 | 70 | 12 | 20 | 1-2 | 30 | 12000 | `$22` | `$00` | `$01` | `$0000` | `$51`/`$00` |
| 26 | `BrokenSwordB` | おうじゃの剣 | Wpn Swd | A | 12 | 80 | 12 | 10 | 1-1 | 25 | 10000 | `$00` | `$00` | `$00` | `$0002` | `$00`/`$00` |
| 27 | `BrokenSwordC` | こわれた剣 | Wpn Swd | C | 0 | 50 | 20 | 0 | 1-1 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 28 | `IronLance` | てつのやり | Wpn Lnc | C | 8 | 75 | 10 | 0 | 1-1 | 40 | 4000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 29 | `SteelLance` | はがねのやり | Wpn Lnc | B | 12 | 75 | 13 | 0 | 1-1 | 35 | 4900 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 30 | `SilverLance` | ぎんのやり | Wpn Lnc | A | 16 | 75 | 12 | 0 | 1-1 | 30 | 8400 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 31 | `Javelin` | てやり | Wpn Lnc | C | 7 | 65 | 12 | 0 | 1-2 | 30 | 4200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 32 | `Ridersbane` | ナイトキラー | Wpn Lnc | C | 10 | 70 | 13 | 0 | 1-1 | 30 | 7200 | `$00` | `$01` | `$00` | `$0000` | `$00`/`$00` |
| 33 | `BraveLance` | ゆうしゃのやり | Wpn Lnc | B | 12 | 80 | 14 | 0 | 1-1 | 30 | 9600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 34 | `SlimLance` | マスターランス | Wpn Lnc | A | 15 | 65 | 16 | 10 | 1-2 | 30 | 12600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 35 | `Gungnir` | グングニル | Wpn Lnc | ★ | 25 | 75 | 20 | 0 | 1-2 | 25 | 30000 | `$03` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 36 | `GaeBolg` | ゲイボルグ | Wpn Lnc | ★ | 25 | 75 | 20 | 0 | 1-2 | 25 | 30000 | `$04` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 37 | `BrokenLanceA` | キラーランス | Wpn Lnc | B | 12 | 80 | 12 | 20 | 1-1 | 30 | 12000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 38 | `BrokenLanceB` | ドラゴンランス | Wpn Lnc | - | 17 | 75 | 16 | 0 | 1-1 | 25 | 15000 | `$00` | `$00` | `$04` | `$0004` | `$00`/`$00` |
| 39 | `BrokenLanceC` | こわれたやり | Wpn Lnc | C | 0 | 30 | 20 | 0 | 1-1 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 40 | `IronAxe` | てつのおの | Wpn Axe | C | 8 | 70 | 10 | 0 | 1-1 | 40 | 4000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 41 | `SteelAxe` | はがねのおの | Wpn Axe | B | 12 | 70 | 14 | 0 | 1-1 | 35 | 4900 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 42 | `SilverAxe` | ぎんのおの | Wpn Axe | A | 16 | 70 | 13 | 0 | 1-1 | 30 | 8400 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 43 | `BraveAxe` | ゆうしゃのおの | Wpn Axe | B | 12 | 70 | 15 | 0 | 1-1 | 30 | 9600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 44 | `Helswath` | スワンチカ | Wpn Axe | ★ | 25 | 70 | 20 | 0 | 1-2 | 25 | 30000 | `$07` | `$00` | `$00` | `$2000` | `$00`/`$00` |
| 45 | `HandAxe` | ておの | Wpn Axe | C | 7 | 60 | 13 | 0 | 1-2 | 30 | 4200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 46 | `BrokenAxeA` | マスターアクス | Wpn Axe | A | 16 | 60 | 17 | 10 | 1-2 | 30 | 12600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 47 | `BrokenAxeB` | キラーアクス | Wpn Axe | B | 12 | 75 | 13 | 20 | 1-1 | 30 | 12000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 48 | `BrokenAxeC` | こわれたおの | Wpn Axe | C | 0 | 50 | 20 | 0 | 1-1 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 49 | `IronBow` | てつのゆみ | Wpn Bow | C | 6 | 70 | 8 | 0 | 2-2 | 40 | 3600 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 50 | `SteelBow` | はがねのゆみ | Wpn Bow | B | 10 | 70 | 11 | 0 | 2-2 | 35 | 4550 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 51 | `SilverBow` | ぎんのゆみ | Wpn Bow | A | 14 | 70 | 10 | 0 | 2-2 | 30 | 7800 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 52 | `BraveBow` | ゆうしゃのゆみ | Wpn Bow | B | 10 | 75 | 13 | 0 | 2-2 | 30 | 9600 | `$00` | `$02` | `$04` | `$0000` | `$00`/`$00` |
| 53 | `KillerBow` | ガトリングボウ | Wpn Bow | - | 8 | 70 | 15 | 0 | 2-2 | 50 | 16000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 54 | `Yewfelle` | イチイバル | Wpn Bow | ★ | 25 | 80 | 18 | 0 | 2-2 | 25 | 30000 | `$06` | `$02` | `$00` | `$0020` | `$00`/`$00` |
| 55 | `BrokenBowA` | キラーボウ | Wpn Bow | B | 10 | 90 | 10 | 20 | 2-2 | 30 | 12000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 56 | `BrokenBowB` | マスターボウ | Wpn Bow | A | 14 | 65 | 15 | 10 | 2-2 | 30 | 12600 | `$00` | `$02` | `$04` | `$0000` | `$00`/`$00` |
| 57 | `BrokenBowC` | こわれたゆみ | Wpn Bow | C | 0 | 30 | 20 | 0 | 2-2 | 0 | 100 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 58 | `Ballista` | ロングアーチ | Wpn Bow | - | 15 | 60 | 25 | 0 | 3-10 | 50 | 20000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 59 | `IronBallista` | アイアンアーチ | Wpn Bow | - | 18 | 60 | 25 | 0 | 3-10 | 50 | 30000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 60 | `KillerBallista` | キラーアーチ | Wpn Bow | - | 15 | 70 | 25 | 20 | 3-10 | 50 | 40000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 61 | `GreatBallista` | グレートアーチ | Wpn Bow | - | 20 | 60 | 25 | 10 | 3-10 | 50 | 50000 | `$00` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 62 | `Fire` | ファイアー | Wpn Fir | C | 5 | 80 | 4 | 0 | 1-2 | 40 | 4800 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 63 | `Elfire` | エルファイアー | Wpn Fir | B | 10 | 80 | 7 | 0 | 1-2 | 35 | 7700 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 64 | `Bolganone` | ボルガノン | Wpn Fir | A | 16 | 70 | 10 | 0 | 1-2 | 30 | 9600 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 65 | `Valflame` | ファラフレイム | Wpn Fir | ★ | 25 | 80 | 15 | 0 | 1-2 | 25 | 30000 | `$08` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 66 | `Meteor` | メティオ | Wpn Fir | C | 12 | 60 | 20 | 0 | 3-10 | 5 | 5000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 67 | `Thunder` | サンダー | Wpn Thd | C | 4 | 90 | 3 | 5 | 1-2 | 40 | 4800 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 68 | `Elthunder` | エルサンダー | Wpn Thd | B | 9 | 80 | 6 | 5 | 1-2 | 35 | 7700 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 69 | `Thoron` | トロン | Wpn Thd | A | 15 | 70 | 9 | 5 | 1-2 | 30 | 9600 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 70 | `Mjolnir` | トールハンマー | Wpn Thd | ★ | 25 | 90 | 13 | 5 | 1-2 | 25 | 30000 | `$09` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 71 | `Bolting` | サンダストーム | Wpn Thd | C | 11 | 60 | 20 | 5 | 3-10 | 5 | 5000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 72 | `Wind` | ウインド | Wpn Wnd | C | 4 | 90 | 3 | 5 | 1-2 | 40 | 4800 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 73 | `Elwind` | エルウインド | Wpn Wnd | B | 9 | 80 | 6 | 5 | 1-2 | 35 | 7700 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 74 | `Tornado` | トルネード | Wpn Wnd | A | 15 | 70 | 8 | 0 | 1-2 | 30 | 9600 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 75 | `Forseti` | フォルセティ | Wpn Wnd | ★ | 25 | 90 | 11 | 5 | 1-2 | 25 | 30000 | `$0A` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 76 | `Blizzard` | ブリザード | Wpn Wnd | C | 10 | 60 | 20 | 0 | 3-10 | 5 | 5000 | `$00` | `$00` | `$06` | `$0000` | `$05`/`$00` |
| 77 | `Light` | ライトニング | Wpn Lgt | C | 10 | 80 | 7 | 5 | 1-2 | 30 | 6000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 78 | `Nosferatu` | リザイア | Wpn Lgt | B | 10 | 70 | 7 | 0 | 1-2 | 30 | 9000 | `$00` | `$00` | `$03` | `$0000` | `$00`/`$00` |
| 79 | `Aura` | オーラ | Wpn Lgt | A | 18 | 90 | 9 | 10 | 1-2 | 30 | 12000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 80 | `Naga` | ヘルファイア | Wpn Fir | - | 15 | 80 | 13 | 0 | 1-2 | 25 | 20000 | `$0E` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 81 | `Jormungandr` | ヨツムンガンド | Wpn Drk | C | 15 | 80 | 10 | 0 | 1-2 | 30 | 12000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 82 | `Fenrir` | フェンリル | Wpn Drk | C | 12 | 70 | 20 | 0 | 3-10 | 5 | 6000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 83 | `Hel` | ヘル | Wpn Drk | B | 255 | 60 | 12 | 0 | 1-2 | 2 | 30000 | `$00` | `$00` | `$09` | `$0000` | `$00`/`$00` |
| 84 | `Loptous` | ロプトウス | Wpn Drk | ★ | 25 | 80 | 20 | 0 | 1-2 | 25 | 30000 | `$0D` | `$00` | `$07` | `$2000` | `$00`/`$00` |
| 85 | `BrokenFireTomeA` | マフー | Wpn Drk | - | 18 | 80 | 14 | 5 | 1-2 | 25 | 25000 | `$22` | `$00` | `$05` | `$0000` | `$00`/`$00` |
| 86 | `BrokenFireTomeB` | ダイムサンダ | Wpn Thd | - | 15 | 80 | 13 | 10 | 1-2 | 25 | 20000 | `$0F` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 87 | `BrokenFireTomeC` | パージ | Wpn Lgt | B | 12 | 70 | 20 | 10 | 3-10 | 5 | 6000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 88 | `HealStaff` | ライブ | Stf Stf | C | 0 | 80 | 0 | 0 | 1-1 | 30 | 4500 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$01` |
| 89 | `MendStaff` | リライブ | Stf Stf | C | 0 | 80 | 0 | 0 | 1-1 | 25 | 7500 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$02` |
| 90 | `RecoverStaff` | リカバー | Stf Stf | B | 0 | 80 | 0 | 0 | 1-1 | 20 | 10000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$03` |
| 91 | `PhysicStaff` | リブロー | Stf Stf | B | 0 | 80 | 0 | 0 | 1-15 | 10 | 6000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$04` |
| 92 | `Fortify` | リザーブ | Stf Stf | A | 0 | 80 | 0 | 0 | 1-15 | 5 | 10000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$05` |
| 93 | `ReturnStaff` | リターン | Stf Stf | C | 0 | 80 | 0 | 0 | 1-1 | 15 | 7500 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$06` |
| 94 | `WarpStaff` | ワープ | Stf Stf | B | 0 | 80 | 0 | 0 | 1-1 | 8 | 8000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$07` |
| 95 | `RescueStaff` | レスキュー | Stf Stf | A | 0 | 80 | 0 | 0 | 1-15 | 5 | 11000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$08` |
| 96 | `CharmStaff` | エクスカリバー | Wpn Wnd | - | 13 | 90 | 10 | 20 | 1-2 | 25 | 20000 | `$10` | `$02` | `$00` | `$0000` | `$00`/`$00` |
| 97 | `RestoreStaff` | レスト | Stf Stf | B | 0 | 80 | 0 | 0 | 1-10 | 6 | 9000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$0A` |
| 98 | `ValkyrieStaff` | ルナ | Wpn Drk | B | 0 | 80 | 11 | 10 | 1-2 | 20 | 10000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 99 | `SilenceStaff` | サイレス | Stf Stf | B | 0 | 80 | 0 | 0 | 1-10 | 3 | 30000 | `$00` | `$00` | `$00` | `$0000` | `$04`/`$0C` |
| 100 | `SleepStaff` | スリープ | Stf Stf | B | 0 | 80 | 0 | 0 | 1-10 | 1 | 30000 | `$00` | `$00` | `$00` | `$0000` | `$05`/`$0D` |
| 101 | `BerserkStaff` | バサーク | Stf Stf | B | 0 | 80 | 0 | 0 | 1-10 | 1 | 30000 | `$00` | `$00` | `$00` | `$0000` | `$06`/`$0E` |
| 102 | `ThiefStaff` | アゲイン | Stf Stf | - | 0 | 80 | 0 | 0 | 1-10 | 2 | 40000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$09` |
| 103 | `BrokenStaffA` | ナーガ | Wpn Lgt | ★ | 25 | 90 | 15 | 0 | 1-2 | 25 | 30000 | `$02` | `$20` | `$08` | `$2000` | `$00`/`$00` |
| 104 | `BrokenStaffB` | りゅうのたて | Rng | C | — | — | — | — | — | 255 | 40000 | `$BE` | — | — | `$2080` | `$00` |
| 105 | `BrokenStaffC` | りゅうせいＭ | Rng | C | — | — | — | — | — | 1 | 40000 | `$00` | — | — | `$8000` | `$00` |
| 106 | `RenewalBand` | ライブのうでわ | Rng | C | — | — | — | — | — | 255 | 20000 | `$00` | — | — | `$0020` | `$00` |
| 107 | `ParagonBand` | エリートリング | Rng | C | — | — | — | — | — | 255 | 40000 | `$00` | — | — | `$0040` | `$00` |
| 108 | `ThiefBand` | シーフのうでわ | Rng | C | — | — | — | — | — | 255 | 40000 | `$00` | — | — | `$0001` | `$00` |
| 109 | `MiracleBand` | いのりのうでわ | Rng | C | — | — | — | — | — | 255 | 20000 | `$00` | — | — | `$0008` | `$00` |
| 110 | `PursuitRing` | げっこうＭ | Rng | C | — | — | — | — | — | 255 | 30000 | `$00` | — | — | `$0800` | `$00` |
| 111 | `RecoverRing` | たいようＭ | Rng | C | — | — | — | — | — | 255 | 30000 | `$00` | — | — | `$0100` | `$00` |
| 112 | `BargainBand` | シルバーカード | Rng | C | — | — | — | — | — | 255 | 40000 | `$00` | — | — | `$0200` | `$00` |
| 113 | `KnightRing` | ナイトリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$00` | — | — | `$1000` | `$00` |
| 114 | `ReturnBand` | クリティカルガード | Rng | C | — | — | — | — | — | 255 | 30000 | `$00` | — | — | `$0080` | `$00` |
| 115 | `SpeedRing` | バルキリー | Stf Stf | ★ | 0 | 80 | 0 | 0 | 0-0 | 1 | 40000 | `$0B` | `$00` | `$00` | `$0020` | `$00`/`$0B` |
| 116 | `MagicRing` | ベオの剣 | Wpn Swd | - | 11 | 75 | 13 | 10 | 1-1 | 30 | 10500 | `$00` | `$00` | `$00` | `$0014` | `$00`/`$00` |
| 117 | `PowerRing` | デビルアクス | Wpn Axe | C | 25 | 60 | 20 | 0 | 1-1 | 13 | 5200 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 118 | `ShieldRing` | ハルベルト | Wpn Axe | B | 11 | 70 | 14 | 0 | 1-1 | 30 | 7200 | `$00` | `$01` | `$00` | `$0000` | `$00`/`$00` |
| 119 | `BarrierRing` | マスターソード | Wpn Swd | A | 14 | 70 | 15 | 10 | 1-1 | 30 | 12600 | `$00` | `$00` | `$04` | `$0000` | `$00`/`$00` |
| 120 | `LegRing` | プージ | Wpn Axe | B | 10 | 70 | 12 | 15 | 1-2 | 25 | 10000 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 121 | `SkillRing` | トマホーク | Wpn Axe | - | 20 | 75 | 18 | 10 | 1-2 | 25 | 20000 | `$21` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 122 | `BrokenHolySword` | きえたまどう書 | Wpn Fir | C | 0 | 0 | 0 | 0 | 0-0 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 123 | `BrokenHolyLance` | きえたまどう書 | Wpn Thd | C | 0 | 0 | 0 | 0 | 0-0 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 124 | `BrokenHolyBow` | きえたまどう書 | Wpn Wnd | C | 0 | 0 | 0 | 0 | 0-0 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 125 | `BrokenThunderTomeA` | きえたまどう書 | Wpn Lgt | C | 0 | 0 | 0 | 0 | 0-0 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 126 | `BrokenThunderTomeB` | ナーガのしゅご | Rng | C | — | — | — | — | — | 255 | 40000 | `$00` | — | — | `$0020` | `$00` |
| 127 | `BrokenThunderTomeC` | スピードリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$01` | — | — | `$0000` | `$00` |
| 128 | `BrokenHolyWindTome` | マジックリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$02` | — | — | `$0000` | `$00` |
| 129 | `BrokenWindTomeA` | パワーリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$03` | — | — | `$0000` | `$00` |
| 130 | `BrokenWindTomeB` | シールドリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$04` | — | — | `$0000` | `$00` |
| 131 | `BrokenWindTomeC` | バリアリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$05` | — | — | `$0000` | `$00` |
| 132 | `BrokenHolyLightTome` | レッグリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$06` | — | — | `$0000` | `$00` |
| 133 | `BrokenLightTomeA` | スキルリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$07` | — | — | `$0000` | `$00` |
| 134 | `BrokenLightTomeB` | リターンリング | Rng | C | — | — | — | — | — | 255 | 20000 | `$00` | — | — | `$0400` | `$00` |
| 135 | `BrokenLightTomeC` | ついげきリング | Rng | C | — | — | — | — | — | 1 | 20000 | `$00` | — | — | `$4000` | `$00` |
| 136 | `BrokenHolyStaff` | こわれた杖 | Stf Stf | C | 0 | 30 | 30 | 0 | 1-1 | 0 | 100 | `$00` | `$00` | `$00` | `$0000` | `$00`/`$00` |
| 137 | `Circlet` | サークレット | Rng | ★(M) | — | — | — | — | — | 255 | 0 | `$00` | — | — | `$0028` | `$00` |

---

## 7. Table D — Expanded Weapon Stat Boosts (`$85/EA70`) & Holy Blood (`$82/D326`)

| SB ID | Str | Mag | Skl | Spd | Def | Res | Assigned Item(s) |
|---|---|---|---|---|---|---|---|
| `$01` | 0 | 0 | 10 | 10 | 0 | 20 | ティルフィング (`21`), スピードリング (`127`) |
| `$02` | 0 | 0 | 15 | 15 | 15 | 15 | ナーガ (`103`), マジックリング (`128`) |
| `$03` | 10 | 0 | 0 | 10 | 10 | 0 | グングニル (`35`), パワーリング (`129`) |
| `$04` | 10 | 0 | 10 | 0 | 10 | 0 | ゲイボルグ (`36`), シールドリング (`130`) |
| `$05` | 0 | 0 | 10 | 20 | 0 | 0 | バルムンク (`22`), バリアリング (`131`) |
| `$06` | 10 | 0 | 0 | 10 | 0 | 0 | イチイバル (`54`), レッグリング (`132`) |
| `$07` | 0 | 0 | 0 | 0 | 20 | 10 | スワンチカ (`44`), スキルリング (`133`) |
| `$08` | 0 | 10 | 0 | 0 | 10 | 10 | ファラフレイム (`65`) |
| `$09` | 0 | 0 | 20 | 10 | 0 | 0 | トードの剣 (`24`), トールハンマー (`70`) |
| `$0A` | 0 | 0 | 10 | 20 | 0 | 0 | フォルセティ (`75`) |
| `$0B` | 0 | 0 | 0 | 0 | 0 | 0 | バルキリー (`115`) |
| `$0C` | 0 | 0 | 20 | 0 | 0 | 10 | ミストルティン (`20`) |
| `$0D` | 0 | 0 | 10 | 10 | 10 | 10 | ロプトウス (`84`) |
| `$0E` | 0 | 5 | 0 | 0 | 0 | 0 | ヘルファイア (`80`) |
| `$0F` | 0 | 0 | 5 | 0 | 0 | 0 | ダイムサンダ (`86`) |
| `$10` | 0 | 0 | 0 | 5 | 0 | 0 | エクスカリバー (`96`) |
| `$11` | 0 | 0 | 0 | 0 | 0 | 20 | ロプトの剣 (`8`) |
| `$12` | 0 | 0 | 0 | 0 | 0 | 10 | ブラギの剣 (`6`) |

### Holy Blood Table (`$82/D326`)
Growth bonuses remain identical to vanilla (`Baldr` through `Loptous`). Stat bonuses are unchanged except **Naga** (`+15` Skl/Spd/Def/Res instead of `+20`) and **Loptous** (`+10` Skl/Spd/Def/Res instead of `+5` Res).

---

## 8. Table E — All 50 Modified Playable Characters

| # | Character | Class / Lv / Stars | Base Stats (HP..Luk) | Growths (HP..Luk) | Skills | Holy Blood | Starting Equip |
|---|---|---|---|---|---|---|---|
| 1 | **Sigurd** | ロードナイト Lv5 (2★) | 35/4/0/4/5/2/1/7 | 70/30/5/30/30/40/5/20 | Pursuit | **Major Baldr** | `$07`, `$30`, `$FF` |
| 3 | **Alec** | ソシアルナイト Lv2 (0★) | 32/2/0/3/4/1/1/4 | 70/30/5/40/30/30/5/30 | Pursuit, Nihil | — | `$03`, `$FF`, `$FF` |
| 4 | **Arden** | アーマー Lv3 (0★) | 36/4/0/1/1/3/1/3 | 90/50/5/10/20/40/5/10 | Vantage, Pavise | — | `$01`, `$FF`, `$FF` |
| 6 | **Quan** | デュークナイト Lv4 (4★) | 34/4/0/3/3/2/1/5 | 70/30/5/30/20/30/5/10 | Adept, Escape | **Major Njorun** | `$32`, `$FF`, `$FF` |
| 8 | **Lewyn** | バード Lv6 (0★) | 34/1/5/5/6/2/2/7 | 50/10/30/40/30/20/10/20 | Adept, Critical | **Major Forseti** | `$58`, `$FF`, `$FF` |
| 9 | **Chulainn** | フリーファイター Lv10 (0★) | 40/7/0/7/7/6/1/1 | 90/30/5/50/30/30/5/20 | Luna | Minor Od | `$83`, `$FF`, `$FF` |
| 10 | **Azelle** | マージ Lv1 (0★) | 30/0/3/1/3/1/2/2 | 50/10/10/20/50/20/10/20 | Pursuit | Minor Fjalar | `$50`, `$FF`, `$FF` |
| 11 | **Jamke** | ハンター Lv6 (2★) | 36/4/0/4/4/4/1/4 | 90/50/0/10/30/30/5/40 | Adept, Accost | — | `$4C`, `$FF`, `$FF` |
| 12 | **Claud** | ハイプリースト Lv18 (0★) | 34/0/9/5/7/3/12/9 | 50/10/20/20/30/20/10/30 | Renewal | **Major Bragi** | `$6C`, `$71`, `$FF` |
| 13 | **Beowulf** | フリーナイト Lv9 (1★) | 38/7/0/5/5/4/1/3 | 80/40/0/40/30/30/5/20 | Pursuit, Accost | — | `$1B`, `$FF`, `$FF` |
| 15 | **Dew** | シーフ Lv1 (0★) | 28/1/0/3/8/0/0/12 | 50/20/10/40/40/40/10/40 | Sol, Bargain | — | `$04`, `$FF`, `$FF` |
| 16 | **Deirdre** | シャーマン Lv3 (0★) | 26/0/6/2/5/0/6/6 | 40/10/10/20/10/10/10/10 | PoW, Nihil | **Major Naga**, Minor Loptous | `$72`, `$60`, `$FF` |
| 17 | **Ethlyn** | トルバドール Lv1 (0★) | 28/2/5/5/6/1/3/8 | 40/20/5/20/30/20/10/10 | Critical, Escape | Minor Baldr | `$15`, `$62`, `$FF` |
| 18 | **Lachesis** | プリンセス Lv2 (4★) | 26/1/1/4/5/2/2/5 | 40/20/10/10/20/20/10/40 | Charm | Minor Hothr | `$1C`, `$63`, `$FF` |
| 19 | **Ayra** | ソードファイター Lv4 (1★) | 32/4/0/6/7/2/1/3 | 50/30/5/30/30/20/5/20 | Nihil, Astra | Minor Od | `$8F`, `$FF`, `$FF` |
| 20 | **Erinys** | ペガサスナイト Lv6 (3★) | 32/4/1/5/6/4/2/7 | 50/20/10/20/30/30/10/20 | Pursuit | — | `$3C`, `$FF`, `$FF` |
| 21 | **Tailtiu** | マージ Lv6 (0★) | 28/0/5/7/6/1/5/11 | 40/10/20/30/40/10/10/50 | Wrath | Minor Thrud | `$57`, `$54`, `$FF` |
| 22 | **Silvia** | ダンサー Lv1 (0★) | 28/1/0/3/5/0/2/6 | 40/10/20/10/20/10/20/20 | Adept, Miracle | Minor Bragi | `$FF`, `$FF`, `$FF` |
| 23 | **Edain** | プリースト Lv3 (0★) | 28/0/6/2/3/0/3/11 | 50/20/30/20/30/20/5/30 | — | Minor Ullr | `$65`, `$FF`, `$FF` |
| 24 | **Brigid** | スナイパー Lv12 (0★) | 40/8/2/10/9/7/6/7 | 50/30/20/30/20/20/5/10 | Steal | **Major Ullr** | `$49`, `$FF`, `$FF` |
| 25 | **Seliph** | プリンス Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$06`, `$FF` (Inf:1) |
| 26 | **Shannan** | ソードマスター Lv12 (0★) | 38/6/2/7/8/6/1/10 | 80/30/10/20/20/40/5/20 | Astra | **Major Od** | `$11`, `$FF`, `$FF` |
| 27 | **Dalvin** | ソードファイター Lv1 (0★) | 30/3/0/3/3/3/0/4 | 90/30/5/50/30/35/5/20 | Vantage, Sol | — | `$0E`, `$FF`, `$FF` |
| 28 | **Asaello** | アーチャー Lv9 (0★) | 36/5/1/5/5/5/1/3 | 90/40/5/20/30/30/5/60 | Accost | — | `$49`, `$4A`, `$FF` |
| 29 | **Leif** | プリンス Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$25`, `$FF` (Inf:0) |
| 30 | **Iuchar** | アクスナイト Lv10 (1★) | 40/8/0/6/4/6/2/5 | 90/40/5/20/50/30/5/10 | Vantage | **Major Nal** | `$3D`, `$FF`, `$FF` |
| 31 | **Charlot** | プリースト Lv1 (0★) | 24/0/4/2/3/2/2/3 | 80/10/50/20/20/10/30/30 | Paragon | — | `$6B`, `$FF`, `$FF` |
| 32 | **Hawk** | セイジ Lv12 (5★) | 38/3/7/6/8/6/5/4 | 70/10/30/20/50/20/10/20 | Pursuit, Charm | — | `$5B`, `$FF`, `$FF` |
| 33 | **Tristan** | フリーナイト Lv3 (0★) | 30/4/0/4/4/4/0/5 | 124/30/5/30/20/35/5/10 | Critical | — | `$05`, `$3F`, `$FF` |
| 34 | **AdultFinn** | ランスナイト Lv0 (0★) | 0/0/0/0/0/0/0/0 | 80/30/5/40/30/30/5/50 | Pursuit, Miracle | — | `$0B`, `$FF`, `$FF` |
| 36 | **Hannibal** | ジェネラル Lv20 (8★) | 60/10/7/10/10/10/8/7 | 90/50/20/30/30/40/10/10 | Adept, Vantage | — | `$2A`, `$68`, `$FF` |
| 37 | **Ares** | ソシアルナイト Lv7 (0★) | 40/6/4/6/7/6/4/6 | 90/30/10/20/30/40/30/50 | Pursuit, Adept, Vantage | **Major Hothr** | `$23`, `$FF`, `$FF` |
| 38 | **Amid** | マージ Lv2 (0★) | 29/1/4/4/5/3/4/6 | 80/20/40/20/40/20/20/20 | Adept | Minor Thrud | `$59`, `$FF`, `$FF` |
| 39 | **Oifey** | ソシアルナイト Lv12 (0★) | 40/7/4/8/7/8/5/8 | 80/30/10/40/30/35/10/30 | Pursuit, Critical | Minor Baldr | `$0C`, `$FF`, `$FF` |
| 40 | **Daisy** | シーフ Lv1 (0★) | 24/1/1/2/6/1/3/6 | 60/20/20/30/50/20/10/40 | Miracle | — | `$1E`, `$FF`, `$FF` |
| 41 | **Creidne** | ソードファイター Lv1 (0★) | 28/2/0/3/5/2/1/3 | 80/40/5/30/40/30/20/20 | Luna | — | `$0D`, `$FF`, `$FF` |
| 42 | **Muirne** | プリースト Lv1 (0★) | 24/0/3/1/4/0/3/5 | 60/10/30/20/20/10/20/40 | Miracle | — | `$65`, `$FF`, `$FF` |
| 43 | **Julia** | シャーマン Lv1 (0★) | 24/0/3/1/4/0/4/5 | 50/10/30/20/30/10/10/30 | Pursuit, Adept, PoW, Nihil | **Major Naga**, Minor Fjalar | `$FF`, `$FF`, `$FF` |
| 45 | **Hermina** | ペガサスナイト Lv2 (0★) | 28/3/1/2/4/2/2/3 | 70/30/20/20/50/30/5/50 | Adept | — | `$18`, `$21`, `$FF` |
| 46 | **Linda** | マージ Lv3 (2★) | 26/0/4/3/3/1/2/2 | 70/10/40/10/30/10/20/20 | Wrath, Paragon | Minor Thrud | `$56`, `$FF`, `$FF` |
| 47 | **Laylea** | ダンサー Lv3 (0★) | 24/1/0/2/6/0/1/4 | 60/50/20/20/40/20/20/30 | Charm | — | `$FF`, `$FF`, `$FF` |
| 48 | **Jeanne** | トルバドール Lv3 (0★) | 30/3/4/3/5/2/3/4 | 80/30/20/50/20/30/20/10 | — | — | `$29`, `$67`, `$FF` |
| 49 | **Iucharba** | アクスファイター Lv10 (1★) | 42/8/0/4/6/6/2/5 | 90/40/5/50/20/30/5/10 | Accost | **Major Nal** | `$1F`, `$FF`, `$FF` |
| 50 | **Scathach** | フリーファイター Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$0E`, `$FF` (Inf:1) |
| 51 | **Febail** | アーチャー Lv9 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$49`, `$FF` (Inf:0) |
| 53 | **Ced** | セイジ Lv12 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$5B`, `$FF` (Inf:1) |
| 56 | **Arthur** | マージ Lv2 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$59`, `$FF` (Inf:1) |
| 57 | **Patty** | シーフ Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$1E`, `$FF` (Inf:1) |
| 58 | **Larcei** | ソードファイター Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$0D`, `$FF` (Inf:0) |
| 59 | **Lana** | プリースト Lv1 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$FF`, `$FF` (Inf:0) |
| 60 | **Fee** | ペガサスナイト Lv2 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$18`, `$FF` (Inf:0) |
| 61 | **Tine** | マージ Lv5 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$56`, `$FF` (Inf:0) |
| 63 | **Nanna** | トルバドール Lv3 (Dynamic) | *(Inherited)* | *(Inherited)* | *(Inherited)* | *(Inherited)* | `$29`, `$67` (Inf:0) |

---

## 9. Table F — Terrain Movement Cost Changes (`MovementCost`)

| MovType | Vanilla → Binary Changes (`128` = impassable) |
|---|---|
| `0` | Thicket: `128→5`, Mountain: `128→4`, Swamp: `5→128` |
| `1` | Thicket: `128→4`, Swamp: `5→128` |
| `3` | Peak: `128→6`, Thicket: `128→4`, Cliff: `128→6`, Swamp: `4→3` |
| `4` | Thicket: `128→4`, Mountain: `128→4` |
| `5` | Peak: `128→5`, Thicket: `128→4`, Cliff: `128→6`, River: `128→5`, Swamp: `5→3` |
| `6` | Peak: `128→5`, Thicket: `128→3`, Cliff: `128→5`, Sea: `128→5`, River: `128→4`, Desert: `3→2` |
| `7` | Cliff: `128→5`, Sea: `128→5`, River: `128→4`, Desert: `2→3`, Swamp: `3→2` |
| `8` | Thicket: `128→4`, Sea: `5→128`, River: `5→128`, Desert: `2→1` |
| `9` | Thicket: `128→4`, Desert: `2→1` |
| `10` | Thicket: `128→4`, Desert: `2→1` |
| `11` | Peak: `128→6`, Thicket: `128→4`, Cliff: `128→6`, Swamp: `2→3` |

---

## 10. Skill Mechanics, Economy, Arena & Boss Crit Summary

- **Victory Crit Table (`$89/FB50`):** `+1%` Crit per 10 unit wins, up to `+20%` at `200` wins.
- **Skill Bitfields:**
  - `aValidPersonalSkillTable`: Unlocked `Pavise` (`Sk3:$40`), `Steal` (`Sk3:$20`), `Return` (`Sk3:$80`).
  - `aValidClassSkillTable`: Removed `Dismount` (`$09`/`$0A`), unlocked `Renewal` (`$4000`).
  - `aValidItemSkillTable`: Added `Pavise`, `Wrath`, `Pursuit`, `Charm`, `Nihil`, `Vantage`, `Astra`, `Luna`, `Sol`.
  - `aValidInheritableSkills`: Expanded from `d707fb`/`d7fffb` to `dfffdb`/`dffffb` (Sword Skills inheritable by all children).
- **Allied Triangle Attacks (`$87/BD8B`):** Added `Naoise + Alec + Arden`, `Shannan + Dalvin + Creidne`, and `Shannan + Scathach + Larcei`.
- **Arena Money Rewards:** `[1000, 1600, 2200, 2800, 3400, 4000, 8000]` (vanilla `[1000..4000]`), doubled in Chapter 5 and tripled in Final.
- **Hard-Mode Boss Crit Table (`$89/FB7C`):** `107` bosses with custom bonus crit rates (`+1%` to `+10%`).

