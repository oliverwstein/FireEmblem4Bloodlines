
  LoadAsByteFlag = $80
    ; If flag isn't set in a bitpacked data list, load value as word instead.

  ; A save slot (aSRAM in SRAM.h). Bytes $0000-$07BB are one stream of
  ; bitfields, each written most significant bit first by rsWriteBitpackedSaveData,
  ; in the order rsSaveSaveFileBody writes them; the fields the game reads in place
  ; are named below. The stream's fixed start (bit offset: width, what):
  ;
  ;      0:   8  aSave.wActiveSaveData (= SaveData)
  ;      8:   8  wCurrentChapter (= CurrentChapter)
  ;     16:   8  wCurrentTurn, low byte (= CurrentTurnLow)
  ;     24:   7  wLoadedUnitCount
  ;     31:   4  wLoadedFactionCount
  ;     35:  16  wOptionSettings
  ;     51:   8  wAreaRestrictionBitfield
  ;     59:  15  wMapXOffset
  ;     74:  15  wMapYOffset
  ;     89:   8  wCursorXOffset
  ;     97:   8  wCursorYOffset
  ;    105:  32  aChapterActiveMapChanges (two words)
  ;    137:  11  wTotalLevelUpCount
  ;    148:   6  wTotalAlivePlayerUnitCount
  ;    154:   8  wCastleGridSlot
  ;    162:   6  wDestroyedLocationsCount
  ;    168:   8  wCurrentTurn, high byte (= CurrentTurnHigh)
  ;    176:  81  SAVE_SPARE_BITS: always 0 (see below)
  ;    257:  24  aChapterTurncounts: bits 8-9 of each of the 12
  ;    281:   1  chapter flag $0020 (at the home castle)
  ;    282: 576  aUnitWinCounts: 48 x 12 bits
  ;    858:  96  aChapterTurncounts: the low byte of each of the 12
  ;    954: 392  aRNArray: 56 x 7 bits
  ;   1346: 120  aUnitJoinOrder: 24 x 5 bits
  ;   1466:   3  wUnitWindowPage
  ;   1469:   6  wUnitWindowSortType
  ;   1475:   1  wUnitWindowSortDirection
  ;   1476:   2  wItemWindowSortMode
  ;   1478:      then, of varying length: the faction headers, the item RAM, the
  ;              chapter locations, the chapter event data and the units.
  ;
  ; Spare room a mod can use (each slot):
  ; - SAVE_SPARE_BITS: 81 bits at bit SAVE_SPARE_BITS_OFFSET of the stream, eight
  ;   fields (8, 10, 8, 16, 16, 4, 4 and 15 bits) that aSaveGeneralData writes from
  ;   aSave.wStructCount, which rsSaveGeneralSaveData sets to 0 first; loading
  ;   reads them into aSave.wStructCount and drops them. To keep state here, point
  ;   those entries at it (the widths can be split differently: they only need
  ;   to add up to 81). Covered by the checksum.
  ; - Spare07F4: 10 bytes after the game timer, outside the checksum like the
  ;   losses and the timer. Nothing reads or writes them; rsClearSaveSlot zeroes
  ;   them when the slot is saved, so write them after a save.
  ; - The end of the stream: units are last and their count varies; the stream
  ;   must end before MagicNumber. tools/save_budget.py adds it up: at the
  ;   engine's limits (72 units, 24 of them the player's) it is already 15,842
  ;   of the 15,840 bits, so a new field per unit or item has no room here.

  SAVE_SPARE_BITS_OFFSET = 176
  SAVE_SPARE_BITS        = 81

  structSaveDataEntry .struct

    SaveData .byte ?                        ; $0000 ; save ID bits 0-2, completions 3-6, finished 7
    CurrentChapter .byte ?                  ; $0001
    CurrentTurnLow .byte ?                  ; $0002
    .fill $0015 - $0003                     ; the stream, bits 24-167
    CurrentTurnHigh .byte ?                 ; $0015
    .fill $07BC - $0016                     ; the rest of the stream, from bit 176
    MagicNumber .word ?                     ; $07BC
    Checksum    .word ?                     ; $07BE
    UnitLossesCount .brept 48               ; $07C0
      .byte ?
    .endrept
    GameTimerLow .word ?                    ; $07F0
    GameTimerHigh .word ?                   ; $07F2
    Spare07F4 .fill 10                      ; $07F4 ; unused, zeroed by rsClearSaveSlot
  .endstruct

  ; A slot's magic number (structSaveDataEntry.MagicNumber). This ROM writes
  ; SAVE_MAGIC_NUMBER; loading also accepts the older format, which stores the
  ; items in another order (aSaveOlderItemOrder) and turn $FF between chapters.
  SAVE_MAGIC_NUMBER          = $9207
  SAVE_MAGIC_NUMBER_OLDER    = $1206

  .cerror size(structSaveDataEntry) != $07FE, "a save slot and the word after it must fill $800 bytes"

  ; Tags in the top bits of the SRAM words after the slots, which mark the value
  ; below them as written.
  SRAM_RANKING_TAG           = $F290 ; aSRAM.wRankingScore, ranking in bits 0-2
  SRAM_LAST_SAVED_SLOT_TAG   = $D8C0 ; aSRAM.wLastSavedSlot, slot in bits 0-1
  SRAM_ANTI_TAMPER_MARK      = $6A19 ; aSRAM.wAntiTamperMark after a failed check

