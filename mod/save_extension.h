  ; The save extension's layout: the block in SRAM's second page and the WRAM
  ; it mirrors (mod/save_extension.asm explains both). A feature that keeps state
  ; in the save adds its fields to structModSaveData; tools/save_budget.py
  ; reports how much of the block they use.

  MOD_SAVE_MAGIC   = $B10D
  MOD_SAVE_VERSION = 1

  ; Every field reads 0 in a new game, in a save from another ROM or an older
  ; Bloodlines, and when a block is dropped. So (Alex, 2026-12-19):
  ; - A number whose starting value isn't 0 is stored as the difference from a
  ;   default in a ROM table: read = stored + default, write = value - default.
  ; - State whose right starting value depends on progress (the chapter, the
  ;   generation) has an initialised bit: on a new game or a load, a feature
  ;   whose bit is clear writes its starting values for the current point in
  ;   the game and sets the bit. This also covers a save from before the
  ;   feature existed.
  ; New fields go at the end: an older block holds 0 there, which needs no
  ; MOD_SAVE_VERSION change. Moving, resizing or redefining a field does, and
  ; a block of another version is dropped whole until a migration is written.

  structModSaveData .struct
    ; A feature's fields go here; the struct must stay within MOD_SAVE_DATA_SIZE.
  .endstruct

  .cerror size(structModSaveData) > MOD_SAVE_DATA_SIZE, "structModSaveData is larger than aModSaveData"
  .cerror (MOD_SAVE_DATA_SIZE == 0) || ((MOD_SAVE_DATA_SIZE & 1) != 0), "MOD_SAVE_DATA_SIZE must be a non-zero even byte count"

  structModSaveExtensionEntry .struct
    Magic        .word ?                    ; $0000 ; MOD_SAVE_MAGIC
    Version      .word ?                    ; $0002 ; MOD_SAVE_VERSION
    SlotChecksum .word ?                    ; $0004 ; the vanilla slot's Checksum
    Checksum     .word ?                    ; $0006 ; ~(sum of Data's words)
    Data         .fill MOD_SAVE_DATA_SIZE   ; $0008 ; aModSaveData
    .fill $0800 - $0008 - MOD_SAVE_DATA_SIZE
  .endstruct

  .cerror size(structModSaveExtensionEntry) != size(structSaveDataEntry) + size(word), "an extension block must sit beside its slot"

  .virtual $B16000

    aModSaveExtension .block
      aSlot1 .structModSaveExtensionEntry ; $B16000
      aSlot2 .structModSaveExtensionEntry ; $B16800
      aSlot3 .structModSaveExtensionEntry ; $B17000
      aSlot4 .structModSaveExtensionEntry ; $B17800
    .bend

  .endvirtual
