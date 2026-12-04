# Roadmap

Work comes in two stages. **Faithful** (the `faithful` branch) is the game as released, in English, with its bugs fixed and its friction removed: nothing about how the game plays is redesigned. **Bloodlines** (`main`) is built on Faithful and adds new mechanics. Every Faithful feature reaches Bloodlines; nothing from Bloodlines goes back to Faithful.

Boxes are ticked when a feature is merged.

## Faithful

### Engine bug fixes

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

### Pace

The game should be fast at normal emulator speed, since running an emulator faster also speeds up the music.

- [ ] Faster player movement on the map (it is 3 pixels a frame, and 1 for units with Spd under 5), and faster still while a button is held.
- [ ] A faster enemy movement setting, and a shorter pause before each enemy action.
- [ ] A shorter phase banner.
- [ ] Map battles in the arena, when the animation option is off, and a faster gold count.
- [ ] Battle scenes at double speed, or skipped to the result, while a button is held.

### Information

- [ ] **Danger zone.** One button shows every tile an enemy can attack or reach with a staff.
- [ ] **Battle forecast.** Damage after defense, the number of strikes, the critical rate, the weapon triangle, effectiveness, and the combat skills that can trigger.
- [ ] **Status screen.** The critical rate in the combat panel and the unit's number of wins. Growth rates stay hidden.
- [ ] **Augury.** The candidate with the most love, with a description of how much, and the next two by name. No numbers.
- [ ] **Talk indicators.** An icon on the map over every unit with a talk available, and the partners' names on the status screen. The game marks only some talks today.
- [ ] **Weapon kills.** The kill count in item lists, shops, the pawn shop and repair, and in the weapon's description. A weapon's name takes on a stronger tint at 50, 75 and 100 kills.
- [ ] **Depot items** in the item window.
- [ ] **Status staves.** Show when a target's resistance makes it immune (the user's magic must be greater than the target's resistance).

### Castles

- [ ] Keeper dialogue follows the message speed setting and can be skipped.
- [ ] L and R switch between the units in the castle inside the shops, the pawn shop, repair, the depot and the arena.
- [ ] **Repair all** for a unit: repairs every item it can afford, in list order, after showing the cost.

## Bloodlines

To be planned in detail once Faithful is done. The candidates:

- Difficulty modes (Normal, Hard, Maniac).
- Branching promotions and new classes.
- Combat, skill and economy changes.
- Cut items restored, and weapons from the other Jugdral games.
- Cast, substitute, love and inheritance changes.
- Cut content restored.
- Skills from later games, rescue, personal skills, and support conversations in the castle.
- A deployment screen for sending several units out of a castle at once.
