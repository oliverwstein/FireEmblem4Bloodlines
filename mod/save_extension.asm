  ; The save extension: room in SRAM for the state Bloodlines' features keep
  ; between sessions, which the vanilla slot has no room for (tools/save_budget.py).
  ;
  ; The header asks for 16 KB of SRAM (engine/core/frame/header.asm). The first
  ; 8 KB at $B06000 are the four vanilla slots (aSRAM, include/SRAM.h), unchanged.
  ; The second 8 KB, at $B16000, hold one 2 KB block per slot, at the same
  ; offset in its page as its slot in the first (slot * $800).
  ;
  ; In play, the state lives in WRAM (aModSaveData, include/wram/Bank7E.h), laid
  ; out by structModSaveData (save_extension.h, with the block's layout). Saving
  ; a slot copies it into the slot's block; loading one copies the block back,
  ; or leaves aModSaveData zeroed when the block is not valid. A new game starts zeroed (rlInitializeUnitRAM). So a
  ; feature's fields read 0 in a new game, in a save made by another ROM (vanilla,
  ; Faithful) and after an erase, and 0 must mean the field's starting state.
  ;
  ; A block is valid when all four of its header words match:
  ; - Magic is MOD_SAVE_MAGIC. SRAM powers up random, and an 8 KB .srm loaded by
  ;   this ROM leaves the second page random too (Mesen).
  ; - Version is MOD_SAVE_VERSION. Raise it when the layout changes in a way old
  ;   blocks can't be read as; old blocks are then dropped, not misread.
  ; - SlotChecksum is the vanilla slot's Checksum when the block was written: a
  ;   slot saved since by another ROM, or erased (rlEraseSaveSlot stores a
  ;   checksum one off), no longer matches its old block. Setting the completion
  ;   flag rewrites a slot's checksum; that path updates SlotChecksum with it
  ;   (rlModSetSaveSlotChecksumKeepingExtension).
  ; - Checksum is the complement of the 16-bit sum of the data's words.
  ;
  ; The hooks, one jsl each in engine/save/save.asm: rlSaveToSaveSlot
  ; (rlModSaveOptionsAndExtension), rlLoadFromSaveSlot
  ; (rlModLoadSaveFileBodyAndExtension) and rlSetSaveSlotCompletionFlag
  ; (rlModSetSaveSlotChecksumKeepingExtension). The code is in bank $91's slot,
  ; beside the save routines, so that it can jsr them.
  ;
  ; Tested in Mesen (tests/mechanics/test_save_extension.py). Not tested: flash
  ; carts, and emulators other than Mesen, with more than 8 KB of ExHiROM SRAM.

  .include "save_extension.h"

  .section ModBank91Section

    rlModSaveOptionsAndExtension

      .al
      .xl
      .autsiz
      .databank ?

      ; From rlSaveToSaveSlot, after the slot is written: saves the options as
      ; the jsl's place did (rsSaveLastUsedOptions), then copies aModSaveData into
      ; the slot's extension block and writes its header. The slot is the word
      ; rlSaveToSaveSlot pushed last.

      jsr rsSaveLastUsedOptions

      phb
      php
      rep #$30

      lda 6,s                     ; the slot: past php, phb and the jsl
      jsr rsGetSaveSlotOffset

      pea #(`aModSaveData)<<8
      plb
      plb
      .databank `aModSaveData

      ldy #0
      lda #0
      sta wR0,b

        -
        lda <>aModSaveData,b,y
        sta @l aModSaveExtension + structModSaveExtensionEntry.Data,x
        clc
        adc wR0,b
        sta wR0,b
        inc x
        inc x
        inc y
        inc y
        cpy #MOD_SAVE_DATA_SIZE
        bne -

      lda 6,s
      jsr rsGetSaveSlotOffset

      lda wR0,b
      eor #$FFFF
      sta @l aModSaveExtension + structModSaveExtensionEntry.Checksum,x
      lda @l aSRAM + structSaveDataEntry.Checksum,x
      sta @l aModSaveExtension + structModSaveExtensionEntry.SlotChecksum,x
      lda #MOD_SAVE_VERSION
      sta @l aModSaveExtension + structModSaveExtensionEntry.Version,x
      lda #MOD_SAVE_MAGIC
      sta @l aModSaveExtension + structModSaveExtensionEntry.Magic,x

      plp
      plb
      rtl

      .databank 0

    rlModLoadSaveFileBodyAndExtension

      .al
      .xl
      .autsiz
      .databank ?

      ; From rlLoadFromSaveSlot: loads the slot as the jsl's place did
      ; (rsLoadSaveFileBody, which zeroes aModSaveData with the unit RAM), then,
      ; if the slot's extension block is valid, copies it into aModSaveData. The
      ; slot is the word rlLoadFromSaveSlot pushed last.

      jsr rsLoadSaveFileBody

      phb
      php
      rep #$30

      lda 6,s                     ; the slot: past php, phb and the jsl
      jsr rsModCheckSaveExtension
      bcc _Invalid

        pea #(`aModSaveData)<<8
        plb
        plb
        .databank `aModSaveData

        ldy #0

          -
          lda @l aModSaveExtension + structModSaveExtensionEntry.Data,x
          sta <>aModSaveData,b,y
          inc x
          inc x
          inc y
          inc y
          cpy #MOD_SAVE_DATA_SIZE
          bne -

        bra _End

        .databank ?

      _Invalid

        ; Zeroed already by rsLoadSaveFileBody; cleared again so that this
        ; doesn't depend on it.

        ldx #MOD_SAVE_DATA_SIZE - size(word)
        lda #0

          -
          sta @l aModSaveData,x
          dec x
          dec x
          bpl -

      _End
      plp
      plb
      rtl

      .databank 0

    rlModSetSaveSlotChecksumKeepingExtension

      .al
      .xl
      .autsiz
      .databank ?

      ; From rlSetSaveSlotCompletionFlag, in place of rsSetSaveSlotChecksum:
      ; A = slot, Y = its new checksum. If the slot's extension block is valid,
      ; it is linked to the new checksum, so that marking the slot completed
      ; doesn't drop it. Then sets the checksum.

      pha
      phy
      jsr rsModCheckSaveExtension
      bcc +

        lda 1,s
        sta @l aModSaveExtension + structModSaveExtensionEntry.SlotChecksum,x

      +
      ply
      pla
      jsr rsSetSaveSlotChecksum
      rtl

      .databank 0

    rsModCheckSaveExtension

      .al
      .xl
      .autsiz
      .databank ?

      ; A = slot. Carry set if its extension block is valid (see the top of
      ; this file), clear if not; X = the slot's offset (slot * $800) either way.
      ; Uses wR0.

      pha
      jsr rsGetSaveSlotOffset

      lda @l aModSaveExtension + structModSaveExtensionEntry.Magic,x
      cmp #MOD_SAVE_MAGIC
      bne _Invalid

      lda @l aModSaveExtension + structModSaveExtensionEntry.Version,x
      cmp #MOD_SAVE_VERSION
      bne _Invalid

      lda @l aModSaveExtension + structModSaveExtensionEntry.SlotChecksum,x
      cmp @l aSRAM + structSaveDataEntry.Checksum,x
      bne _Invalid

      phy
      ldy #MOD_SAVE_DATA_SIZE / size(word)
      lda #0
      sta wR0,b

        -
        lda @l aModSaveExtension + structModSaveExtensionEntry.Data,x
        clc
        adc wR0,b
        sta wR0,b
        inc x
        inc x
        dec y
        bne -

      ply
      lda 1,s
      jsr rsGetSaveSlotOffset
      lda wR0,b
      eor #$FFFF
      cmp @l aModSaveExtension + structModSaveExtensionEntry.Checksum,x
      bne _Invalid

      pla
      sec
      rts

      _Invalid
      pla
      jsr rsGetSaveSlotOffset
      clc
      rts

      .databank 0

  .endsection ModBank91Section
