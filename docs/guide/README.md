# How Fire Emblem 4 Works

A guide to the engine of *Fire Emblem: Genealogy of the Holy War* (Super Famicom, 1996), read from this disassembly's source. It starts with the game's data (units, items, armies, the board), moves through combat, the turn, scripted events and the systems that span a whole playthrough, and ends with rendering and the SNES hardware underneath. Each chapter takes one problem the developers had to solve, shows how the code solves it, and links to the files where it lives. The chapters build on each other but can be read alone; the [reference pages](../reference/README.md) hold the exact formats, tables and limits.

[Introduction: How a 1996 Game Is Put Together](00-introduction.md): the hardware, the main loop, game states and procs, as much as the early chapters need.

## Part I: [The Pieces on the Board](part-1-the-pieces-on-the-board.md)

1. [A Unit Is Made of Parts](01-a-unit-is-made-of-parts.md): unit records split by kind, so a lord gets a hundred bytes and a bandit almost none.
2. [Classes, Stats, Skills, and Weapon Ranks](02-classes-stats-skills-and-weapon-ranks.md): numbers assembled from character, class, item and holy blood.
3. [Every Sword Is an Individual](03-every-sword-is-an-individual.md): the global item table that lets a weapon keep its kills and pass to a child.
4. [Armies and Allegiance](04-armies-and-allegiance.md): relations kept per pair of factions.
5. [Who Stands Where](05-who-stands-where.md): the deployment table, castles and villages.

## Part II: Combat

6. [Resolving a Battle](06-resolving-a-battle.md): the whole fight settled before anything is drawn, and the RNG the boot checksums can sabotage.
7. [Growing Stronger](07-growing-stronger.md): experience, level-ups and promotion.

## Part III: The Map and the Turn

8. [The Turn](08-the-turn.md): the thirteen-step turn machine and the consequences it defers.
9. [Moving a Unit](09-moving-a-unit.md): movement ranges by flood fill, and paths.
10. [Menus over the Map](10-menus-over-the-map.md): the menu stack, which commands appear and why, the battle forecast.

## Part IV: Stories and Minds

11. [The Game Is Watching](11-the-game-is-watching.md): how seizing a castle or a talk starts a scene.
12. [Screenplays](12-screenplays.md): the event script language.
13. [Dialogue and Text](13-dialogue-and-text.md): the text markup, the fonts and the dialogue box.
14. [Armies with a Mind](14-armies-with-a-mind.md): the enemy AI, time-sliced across frames.

## Part V: The Long Game

15. [Castles and Towns](15-castles-and-towns.md): shops, the pawn shop, repair, the augury, class change.
16. [The Arena](16-the-arena.md): the battle engine reused for an opponent ladder.
17. [Love and Lineage](17-love-and-lineage.md): love points, and what children inherit.
18. [Saving](18-saving.md): SRAM, slots and checksums.
19. [Between Chapters](19-between-chapters.md): the world map, the chapter intro and the history pages.
20. [The Opening](20-the-opening.md): the title screen, its intro, and the attract mode.
21. [Endings and Scores](21-endings-and-scores.md): epilogues and the playthrough ranking.

## Part VI: Putting It on Screen

22. [A Map Bigger than the Screen](22-a-map-bigger-than-the-screen.md): streaming a 64×64 map through a small window of video RAM.
23. [Two Ways to Show a Fight](23-two-ways-to-show-a-fight.md): one result, shown as a battle scene or on the map.
24. [The Battle Scene](24-the-battle-scene.md): backgrounds, animated combatants, spell effects and HP bars.
25. [Full-Screen Windows and the Status Screen](25-full-screen-windows-and-the-status-screen.md): the screens that take over the display and return to their caller.

## Part VII: Under the Hood

26. [The Frame](26-the-frame.md): the game loop, VBlank, buffers and boot.
27. [Screens](27-screens.md): game states as tables of routines.
28. [Procs](28-procs.md): the game's cooperative multitasking.
29. [Sprites and Scanlines](29-sprites-and-scanlines.md): active sprites, HDMA and mid-frame interrupts.
30. [Getting Graphics In](30-getting-graphics-in.md): compression, palettes and fades.
31. [The Second Computer](31-the-second-computer.md): the sound CPU and how the game talks to it.

[Interlude: One Frame on the Map](interlude-one-frame-on-the-map.md): a single 16.7 ms frame traced through every layer.
