  ; A mod's own files, included by build.asm after the game's. Empty in the
  ; disassembly: a mod built on it includes its files here, so that it never
  ; has to edit build.asm to place new code or data.
  ;
  ; Each file puts its code and data in a slot: an empty .dsection that
  ; build.asm keeps at the end of every bank with room, so the original ROM
  ; is unchanged until something goes in one.
  ;
  ;   .section ModBank85Section
  ;     rlMyRoutine
  ;       ...
  ;   .endsection ModBank85Section
  ;
  ; The slots, and what can go in them (docs/MODDING_DATA.md, section 3):
  ;
  ; - ModBank80Section to ModBankB3Section: the end of each code bank
  ;   ($80-$BF) that has free bytes, at its $xx8000-$xxFFFF addresses: code
  ;   (FastROM), or data a routine in the same bank reads with 16-bit
  ;   addresses. python3 tools/check_bank_space.py lists how much each has
  ;   (--lang eng for the English build, which has more). ModBank83Section
  ;   is in the main data bank, for tables read with the data bank set to
  ;   $83 (SwapToMainDataBank).
  ; - ModBank75Section to ModBank7DSection (localized 8 MB builds only): the
  ;   lower half of each of banks $75-$7D, 32 KB each, for data read with
  ;   long addresses.
  ; - ModBank35Section to ModBank3DSection (localized 8 MB builds only): the
  ;   upper halves of the same banks, 32 KB each, assembled at the $35-$3D
  ;   mirror, for code (SlowROM: keep VBlank, IRQ and timing-tight loops in
  ;   $80-$BF).
  ;
  ; Within a slot, sections fill in include order; nothing should depend on
  ; that order. A slot that overflows stops the build with the bank and the
  ; size of the overflow (#FILL_TO, #END_BANK in include/Layout.h).

  ; Headers first so every feature file can reference structModSaveData regardless of .asm include order.
  .include "save_extension.h"
  .include "save_extension.asm"
