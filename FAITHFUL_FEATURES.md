# Faithful features

Faithful is the game as released, in English, with its engine bugs fixed and its slow parts sped up. Nothing about how it plays is redesigned. It is built on the `faithful` branch, and every feature here is also in Bloodlines.

Boxes are ticked when a feature is merged.

## Engine bug fixes

Each is confirmed in the source before it is fixed.

- [ ] **Holy blood weapon rank.** A minor blood that reaches rank A stops the search before a major blood of the same weapon type can give ★ (Baldr, Od and Hodr swords).
- [ ] **Status swords at high resistance.** The infliction chance, 30 minus the target's resistance, wraps around at 31 or more and becomes 100%. It should be 0%.
- [ ] **Adept with a very heavy weapon.** A negative attack speed sends the strike count into an endless loop and hangs the game.
- [ ] **Random numbers at power-on.** The generator is seeded before the frame counter has run, so every power-on gives the same sequence.
- [ ] **Scripted critical animation.** Any critical sets the flag for the lover/sibling critical, so a defender's or a Wrath critical can play that animation and its event.
- [ ] **Wrath.** Its critical stays on after the unit heals above half HP mid-battle, and its HP check is off by one compared with Vantage.
- [ ] **Pavise.** Nosferatu, the Earth Sword and Hel skip it.
- [ ] **Sol.** It heals from damage before the damage is capped at the target's remaining HP.
- [ ] **Arena.** Yielding and switching between melee and bows keeps the old opponent while showing the new one; a weapon that breaks keeps its might for the rest of the fight; Vantage stops working after the first exchange.
- [ ] **Undoing Guard.** It reads a movement map the castle screen has already overwritten.
- [ ] **Bounds.** Deployment compares the unit count with an address instead of 72; the AI's unit and target lists have no bounds checks and can overrun into the event flags; two AI modes read a stale range map.
- [ ] **Smaller quirks.** The lover setup loop runs once too often; the level-up screen shows +2 when the stat was capped at +1; Cured and Freelancer statuses count down twice a turn; a check for an empty army tests the wrong value.
- [ ] **Jealousy.** A man standing next to another woman no longer has his love points redirected. The original behaviour is a build option, off by default.

## Pace

The game should be fast at normal emulator speed, since running an emulator faster also speeds up the music.

- [ ] **Player movement.** Units walk faster on the map (today 3 pixels a frame, and 1 for units with Spd under 5), and faster still while a button is held.
- [ ] **Enemy movement.** A faster setting for the enemy speed option, and a shorter pause before each enemy action.
- [ ] **Phase banner.** Shorter.
- [ ] **Arena.** Fights play as map battles when the animation option is off, and the gold count runs faster.
- [ ] **Battle scenes.** Holding a button plays them at double speed or skips to the result.

## Information

- [ ] **Danger zone.** One button shows every tile an enemy can attack, or reach with a staff.
- [ ] **Battle forecast.** Damage after defense, the number of strikes, the critical rate, the weapon triangle, effectiveness, and the combat skills that can trigger.
- [ ] **Status screen.** The critical rate in the combat panel, and the unit's number of wins. Growth rates stay hidden.
- [ ] **Augury.** The candidate with the most love, with a description of how much, banded as the original's answers are, and the next two by name. No numbers.
- [ ] **Talk indicators.** An icon on the map over every unit with a talk available, and the partners' names on the status screen (two names, then "+N"). Today the game marks only the talks an event script sets.
- [ ] **Weapon kills.** The kill count in item lists, shops, the pawn shop and repair, and in the weapon's description. A weapon's name takes on a stronger tint at 50, 75 and 100 kills.
- [ ] **Depot items** in the item window.
- [ ] **Status staves.** The target list shows when a target is immune: the user's magic must be greater than the target's resistance.

## Castles

- [ ] **Keeper dialogue** follows the message speed setting and can be skipped.
- [ ] **L and R** switch between the units in the castle inside the shops, the pawn shop, repair, the depot and the arena.
- [ ] **Repair all**, for one unit in the repair shop: shows the total cost, then repairs every item in list order until the unit's gold runs out.

## Left as in the original

- Class change and the arena stay unavailable in Chapter 6.
- The save system: emulators have save states.
- The losses record (each character's deaths, kept even through a reset) stays hidden for now.
