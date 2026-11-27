
  ; HiROM maps SRAM at $20-$3F and $A0-$BF:6000-7FFF; ExHiROM (non-jpn builds)
  ; at $80-$BF:6000-7FFF, so those builds use $B06000, which both cover.
  ; The address comments below are the jpn ones.
  .virtual LANG == "jpn" ? $306000 : $B06000

    aSRAM .block

      aSaveSlot1 .structSaveDataEntry ; $306000
      wLastUsedOptions .word ?        ; $3067FE
      aSaveSlot2 .structSaveDataEntry ; $306800
      wRankingScore .word ?           ; $306FFE
      aSaveSlot3 .structSaveDataEntry ; $307000
      wAntiTamperMark .word ?         ; $3077FE
      aSaveSlot4 .structSaveDataEntry ; $307800
      wLastSavedSlot .word ?          ; $307FFE

    .bend

  .endvirtual
