# Faithful features

Faithful is the game as released, in English, with its engine bugs fixed and its slow parts sped up. It is built on the `faithful` branch, and every feature here is also in Bloodlines.

Boxes are ticked when a feature is merged.

## Engine bug fixes
If you are not already acquainted with FE4's bugs, just know that they're all fixed.

- [x] **Holy blood weapon rank.** A minor blood that reaches rank A stops the search before a major blood of the same weapon type can give ★ (Baldr, Odo and Hodr swords).
- [x] **Status swords at high resistance.** The infliction chance, 30 minus the target's resistance, wraps around at 31 or more and becomes 100%. It should be 0%.
- [x] **Adept with a very heavy weapon.** A negative attack speed sends the strike count into an endless loop and hangs the game.
- [x] **Random numbers at power-on.** The generator is seeded before the frame counter has run, so every power-on gives the same sequence.
- [x] **Scripted critical animation.** Any critical sets the flag for the lover/sibling critical, so a defender's or a Wrath critical can play that animation and its event.
- [x] **Wrath.** Its critical stays on after the unit heals above half HP mid-battle, and its HP check is off by one compared with Vantage.
- [x] **Pavise.** Nosferatu, the Earth Sword and Hel skip it.
- [x] **Sol.** It heals from damage before the damage is capped at the target's remaining HP.
- [x] **Arena.** Yielding and switching between melee and bows keeps the old opponent while showing the new one; a weapon that breaks keeps its might for the rest of the fight; Vantage stops working after the first exchange.
- [x] **Undoing Guard.** It reads a movement map the castle screen has already overwritten.
- [x] **Bounds.** Deployment compares the unit count with an address instead of 72; the AI's unit and target lists have no bounds checks and can overrun into the event flags; two AI modes read a stale range map.
- [x] **Smaller quirks.** The lover setup loop runs once too often; the level-up screen shows +2 when the stat was capped at +1; Cured and Freelancer statuses count down twice a turn; a check for an empty army tests the wrong value.
- [x] **Jealousy.** A man standing next to another woman no longer has his love points redirected. The original behaviour is a build option, off by default.

## Pace

If you want to play faster than normal without having to hear the music on fast-forward, we have options for that.

- [x] **Player movement.** Units walk faster on the map (today 3 pixels a frame, and 1 for units with Spd under 5), and faster still while a button is held.
- [x] **Enemy movement.** A faster setting for the enemy speed option, and a shorter pause before each enemy action.
- [x] **Phase banner.** Shorter.
- [x] **Arena.** Fights play as map battles when the animation option is off, and the gold count runs faster.
- [x] **Battle scenes.** Holding a button plays them at double speed or skips to the result.

## Information

- [x] **Danger zone.** Select with the cursor on an enemy shows every tile an enemy can attack, or reach with a staff; Select there again (or B) hides it. Select anywhere else still opens the map menu.
- [x] **Battle forecast.** Damage after defense and the critical rate in the original windows. Sprites, as in the later games, show the rest: each side's weapon icon with a green or red weapon-triangle arrow and two gold arrows when it is effective, a "×2"/"×4" marker by the damage, and up to two icons for the combat skills that can trigger.
- [x] **Battle interface.** While choosing a target, L and R cycle through the weapons that can reach it, and the forecast updates in place, so there is no going back to the weapon list.
- [x] **Status screen.** The critical rate in the combat panel, in Avoid's row; avoid moves beside hit, in brackets. Growth rates stay hidden.
- [x] **Augury.** The candidate with the most love, with a text description of how much, banded as the original's answers are, and the next two by name.
- [x] **Talk indicators.** The status screen shows all available talk partners (two names, then "+N"). Today the game marks only the talks an event script sets.
- [x] **Weapon kills.** The kill count ("KO") in the weapon's description and in the castle's weapon stats.
- [x] **Weapon stats window.** On the map, the window beside the weapon list shows the critical rate, with an arrow against the first usable weapon like the other stats.
- [x] **Depot items** in the item window.
- [x] **Status staves.** The target list shows when a target is immune: the user's magic must be greater than the target's resistance.
- [x] **Item descriptions.** Special, effective, magic, status, brave, heavy/slim/thrown/siege/bow, holy, staff, ring, and broken items all have natural flavor + mechanics descriptions (`locales/eng/text/menutext/ItemDescriptions.asm`, 74 entries; plain Iron/Steel/Silver weapons and basic tomes stay blank, and toggles skip blank items), readable wherever items are listed: Status Screen (1-line inline + `A` framed popup), Castle Shop/Pawn/Repair/Depot (`Y` toggles full 4-line description vs. weapon stats), Item Window (`X` toggles full 4-line description vs. weapon stats), Map → Unit → Item (4-line box), and Map → Unit → Attack (`Y` peeks at the 4-line box).

## Castles

- [x] **Castle Keeper dialogue** follows the message speed setting and can be skipped.
- [x] **L and R** switch between the units in the castle inside the shops, the pawn shop, repair, the depot and the arena.
- [x] **Repair all**, for one unit in the repair shop: X in the repair list shows the total cost, then repairs every item in list order until the unit's gold runs out.
