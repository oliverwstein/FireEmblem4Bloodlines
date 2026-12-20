  ; Work RAM: every variable the game keeps in the SNES's 128 KB of WRAM, by
  ; address. Save data (SRAM) is in SRAM.h and Save.h.
  ;
  ; Using RAM in a mod: declare it in its region's file (a .virtual block, in
  ; address order) so that tools/check_wram.py (build.py test) counts it as
  ; taken, and name it in the code: check_wram.py fails on a new raw $7E/$7F
  ; address in engine/.
  ;
  ; Free RAM candidates (2026-12): runs nothing declares (check_wram.py --free)
  ; that ten minutes of the attract mode (the title, the opening and the demo
  ; battles on the map; check_wram.py --watch) never wrote. The attract mode
  ; opens no menu, castle, save screen or epilogue, so watch a run there too
  ; before relying on it:
  ;
  ;   $7FD8BB-$7FDD49  1167 bytes  between the title's variables and aMapWindowFrameBuffer
  ;   $7E4D6B-$7E4DB4    74 bytes  after aModSaveData ($7E496B-$7E4D6A), in the units' area:
  ;                                rlInitializeUnitRAM clears it with the rest, nothing else wrote it
  ;   $7FC733-$7FC7FF   205 bytes  after the epilogue's tables
  ;   $001B4D-$001BFF   179 bytes  low RAM: reachable from any bank
  ;   $7FFCFF-$7FFD99   155 bytes
  ;   $7FD589-$7FD5EA    98 bytes  among the title's tables
  ;   $0008BC-$0008D9    30 bytes  low RAM
  ;   $00084D-$000866    26 bytes  low RAM
  ;   $000CAB-$000CC1    23 bytes  low RAM
  ;
  ; Undeclared but used, so not free: $0B79-$0BFE (rlBattleAnimationResetSlots),
  ; $1753-$176C (rlOpeningLogoSetup), $17AD-$17BD (rlResetEventEngine),
  ; $1E22-$1EFF (rlInitEngineAndStartLogo), $7E53F5-$7E6387 and $7F4500-$7F4549
  ; (the decompressor writes them) and $7FD665-$7FD8A4 (the title intro's wave
  ; HDMA tables, rlStepTitleIntroScene1BG2WaveHDMA).

  ; The first byte of bank $7E, as the base of a long address made from a 16-bit
  ; pointer into it: `lda WRAM_7E + structCharacterDataRAM.Level,x` with X a unit's
  ; RAM pointer. Units, items and factions are in bank $7E.
  WRAM_7E = $7E0000

  .include "wram/LowRAM.h"
  .include "wram/Bank7E.h"
  .include "wram/Bank7F.h"
