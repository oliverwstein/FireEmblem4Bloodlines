  ; Work RAM bank $7E above low RAM: $7E:2000-$7E:FFFF. Reached with long
  ; operands or with the data bank set to $7E. Blocks are in address order; a
  ; block at the same address as the one before it shares that RAM in another
  ; part of the game.

  .virtual $7E2000

    wSonUnitRAMPointer .word ?       ; $7E2000
    wDaughterUnitRAMPointer .word ?  ; $7E2002

  .endvirtual

  .virtual $7E2000 ; some general use ram

    wDebugMenuSkillCounter .word ? ; $7E2000
    aDebugMenuSkillFlags .block    ; $7E2002
      bDummy     .byte ?
      bCanto        .byte ?
      bPavise       .byte ?
      bWrath        .byte ?
      bPursuit      .byte ?
      bAdept        .byte ?
      bSteal        .byte ?
      bUnusedSkill07     .byte ? ; never set: no class, character or item has skill $07
      bDance        .byte ?
      bUnusedSkill09     .byte ? ; never set: no class, character or item has skill $09
      bUnusedSkill0A     .byte ? ; set for a Troubadour (ClassSkillUnused3); the debug menu has no name for it
      bDismount     .byte ?
      bCharm        .byte ?
      bPoW     .byte ?
      bNihil        .byte ?
      bMiracle      .byte ?
      bCritical     .byte ?
      bVantage      .byte ?
      bAccost       .byte ?
      bAstra        .byte ?
      bLuna         .byte ?
      bSol          .byte ?
      bHoly         .byte ?
      bDarkness     .byte ?
      bRenewal      .byte ?
      bParagon      .byte ?
      bEscape     .byte ?
      bRecover     .byte ?
      bBargain      .byte ?
      bReturn     .byte ?
    .bend
  .endvirtual

  ; The turn start healing list: rlRunTurnStartEffectsForAllUnitsInFaction clears it,
  ; rsAddTurnStartHealingEntry adds a unit healed at the start of its army's phase, and
  ; map step 5 (rsMapStepTurnStartHealing) shows one entry a step.

  .virtual $7E2000

    wTurnStartHealingShownOffset .word ?   ; $7E2000 ; offset of the next entry to show
    wTurnStartHealingCount .word ?         ; $7E2002 ; entries not yet shown
    aTurnStartHealingList .block           ; $7E2004 ; entries of 5 bytes (offset by 5 * index)
      bType             .byte ?            ; 1 guarding a castle, 2 church, 3 Recover or Renewal
      bDeploymentOffset .byte ?
      bCurrentHP        .byte ?            ; before the healing
      bHealing          .byte ?
      bMaxHP            .byte ?
    .bend

  .endvirtual

  ; $7E2000 - some table for unit RAM pointers indexed by unit number?




  ; The unit menu's lists of usable inventory slots, built by rlBuildUnitMenuSlotLists at the
  ; unit's tile: each is a count byte, then up to seven slot numbers. The AI uses
  ; this area for other things (below). Its names are used only in the files for that use.

  .virtual $7E2000

    aUnitMenuWeaponSlots .fill 8       ; $7E2000 ; weapons with a target in range (attack)
    aUnitMenuStaffSlots .fill 8        ; $7E2008 ; staves with a target on the map
    aUnitMenuAssaultSlots .fill 8      ; $7E2010 ; weapons with an enemy at a castle in range (assault)
    aUnitMenuItemSlots .fill 8         ; $7E2018 ; usable items
    aUnitMenuEquipSlots .fill 8        ; $7E2020 ; equippable weapons
    aUnitMenuCastleStaffSlots .fill 8  ; $7E2028 ; staves with a target in the castle

  .endvirtual

  ; AI:

  .virtual $7E2000

    wAIGroupFlags .word ?             ; $7E2000 ; cleared before each group's script
      ; $0001 = the group has a waypoint (rlAIUpdateGroupTargetAndWaypoint): members get formation spots
      ; $0002 = the group isn't in formation (rlAICheckIfGroupInFormation)
      ; $0004 = a foe is within some member's threat range (rlAICheckIfAnyFoeInAlliesThreatRange)
      ; $0008 = the group's leader is dead
      ; $0010 = the group's leader is guarding a castle
      ; $0020 = the target map has at least one target (rlSetTargetMapTile)
      ; $0040 = one member acts first (wAISelectedAIUnitOffset): an unfielded leader, or the member
      ;         rlAICheckIfAnyGroupUnitCanEngageFoe found; after it the list restarts at its first unit
      ; $0080 = the group's dead were revived this phase (AI_REINFORCE_EVERY_N_TURNS)
      ; $0100 = the leader goes straight for the target, without a waypoint (objectives 9, 10, 11)
      ; $0200 = members move with half their movement (AI_HALVE_MOVEMENT)
    wAIGroupMode .word ?              ; $7E2002
      ; Set by the group's script (1 if it sets none; cycle 3 raises 1 to 2 when a foe is within the
      ; group's threat range). It picks the attack type (aAIAttackTypeRoutines) and a few other rules:
      ; 0 = attack only when HP / 2 + turn / 2 covers the damage expected back, and, with a foe near,
      ;     only from a tile no farther from the group's target than the unit stands
      ; 1 = attack from any reachable tile (the default)
      ; 2 = attack from a reachable tile where the expected damage is above 0
      ; 3 = never attack; also no castle capture
      ; 4 = cautious: HP - 5 + turn / 2 and damage dealt / 2 + turn / 2 must both cover the damage
      ;     expected back, and 3 x HP the tile's threat; no threat map is built
      ; 5 = attack only from the tile the unit stands on; no threat map (units guarding a castle
      ;     always use 5)
      ; 6 = never attack
      ; 7 = as 2, but leave alone foes guarding a castle; no castle capture
      ; 8 = as 2 (no script sets it)
      ; Modes 4 and 5 skip the threat map, so aRangeMap holds whatever was last written there.
    wAIFormationType .word ?                ; $7E2004
    wAIFormationDirection .word ?           ; $7E2006
    wAIGroupLeaderFieldMovement .word ?     ; $7E2008
    wAIGroupHighestItemRange .word ?        ; $7E200A
    wAIGroupLeaderXPosition .word ?         ; $7E200C
    wAIGroupLeaderYPosition .word ?         ; $7E200E
    wAIGroupWaypointXPosition .word ?       ; $7E2010 ; this turn's anchor for the formation: the leader's reach toward the target
    wAIGroupWaypointYPosition .word ?       ; $7E2012
    wAIGroupTargetXPosition .word ?         ; $7E2014 ; the nearest target tile (starts at the leader's tile)
    wAIGroupTargetYPosition .word ?         ; $7E2016
    wAIGroupTargetValue .word ?             ; $7E2018 ; aTargetMap's value at that tile (location ID, deployment offset / 2, or 0/1), $FFFF if none
    wAIGroupObjective .word ?               ; $7E201A ; what the script gave the group to do (aAIGroupObjectiveRoutines); 0 = nothing, the group sits out
      ; 1 take an enemy castle, 2 raid villages, 3 attack units, 4 hold until a foe can be engaged,
      ; 5 stand, 6 defend its own castle, 7 move the leader to a tile / stand, 8 go next to a unit and
      ; act on it, 9 leader goes home, 10 leader goes home to revive the group, 11 leader holds, 12 all go home
    wAIInteractionActionID .word ?          ; $7E201C ; objective 8's action on the unit: 0 wait beside it, 1 attack, 12 talk
    wAIIgnoredGenerationID .word ?          ; $7E201E
    wAIGroupLeaderDeploymentOffset .word ?  ; $7E2020
    wAIUnitCounter .word ?                  ; $7E2022
    aAIUnitList .brept 24                   ; $7E2024
      .dstruct structAIUnitEntry
    .endrept
    ; $7E2174
  .endvirtual

  .virtual $7E2180
    aFactionArea .fill 195                  ; $7E2180
      ; Has 7 FactionSlot offsets (+the free space offset), each offset with its own structFactionHeader and then short pointers to unit RAM data
      ; The size is weird

    aUnitRAMPointers .block                 ; $7E2243
      _Header .structRAMStructHeader
      _Entry .brept 72                      ; $7E2247
        .word ?
      .endrept
    .bend

    aUnitRAMArea .block                     ; $7E22D7
      _Header .structRAMAreaHeader
      _Entry .brept 72
        .structRAMAreaEntryHeader
        .structCharacterDataRAM
      .endrept
    .bend

    aStaticUnitRAMArea .block               ; $7E29E7
      _Header .structRAMAreaHeader
      _Entry .brept 24
        .structRAMAreaEntryHeader
        .structPersonalCharacterDataRAM
        .structExtendedCharacterDataRAM
      .endrept
    .bend

    aDynamicUnitRAMArea .block              ; $7E2D4F
      _Header .structRAMAreaHeader
      _Entry .brept 17
        .structRAMAreaEntryHeader
        .structPersonalCharacterDataRAM
        .structExtendedCharacterDataRAM
        .structCharacterConstantData
      .endrept
    .bend

    aHolyAndEnemyRAMArea .block             ; $7E3131
      _Header .structRAMAreaHeader
      _Entry .brept 63
        .structRAMAreaEntryHeader
        .structPersonalCharacterDataRAM
      .endrept
    .bend

    aInventoryRAMArea .block               ; $7E3664
      _Header .structRAMAreaHeader
      _Entry .brept 72+1
        .structRAMAreaEntryHeader
        .structInventoryDataRAM
      .endrept
    .bend

    aLoverRAMArea .block                    ; $7E3BD7
      _Header .structRAMAreaHeader
      _Entry .brept 9
        .structLoverDataRAM
      .endrept
      .fill 9 * 6
    .bend

    aUnitWinCounts .block               ; $7E3D23
      _Gen1 .brept 24
        .word ?
      .endrept
      _Gen2 .brept 24                   ; $7E3D53
        .word ?
      .endrept
    .bend

    wTotalLevelUpCount .word ?          ; $7E3D83
    wTotalAlivePlayerUnitCount .word ?  ; $7E3D85
    aItemRAMData .block
      _Header .structRAMStructHeader    ; $7E3D87
      _Entry .brept 256
        .structItemRAMEntry
      .endrept
    .bend

    aDeploymentTable .block
      _State .fill (size(word) * 72)              ; $7E438B
      _XTilePosition .fill (size(word) * 72)      ; $7E441B
      _YTilePosition .fill (size(word) * 72)      ; $7E44AB
      _XPixelPosition .fill (size(word) * 72)     ; $7E453B
      _YPixelPosition .fill (size(word) * 72)     ; $7E45CB
      _MapSpriteSlot .fill (size(word) * 72)  ; $7E465B
        ; Per unit: its row in _MapSpriteID (x2), the shared map sprite it is drawn with.
      _UnitRAMPointer .fill (size(word) * 72)     ; $7E46EB
      _FactionSlot .fill (size(word) * 72)        ; $7E477B
      _MapSpriteID .fill (size(word) * 72)        ; $7E480B
        ; Not per unit: a pool of the distinct map sprites in use ($FFFF free). Units drawn
        ; with the same sprite share a row. Short sprites take rows 0-47; tall ones ($8000 set) search from row 71 down.
      _StateBuffer .fill (size(word) * 72)        ; $7E489B
    .bend

    wSavedDeploymentXTile .word ? ; $7E492B: saved by rlMoveDeploymentToTile and rlSaveDeploymentTile
    wSavedDeploymentYTile .word ? ; $7E492D

    ; 7E492F


  .endvirtual

  .virtual $7E496B

    ; Bloodlines: the state a feature keeps in the save, copied to and from the
    ; slot's block in SRAM's second page when the slot is saved and loaded
    ; (mod/save_extension.asm). rlInitializeUnitRAM zeroes it with the rest of
    ; $7E2000-$7E5295, which happens only at boot, on a new game and when a slot
    ; is loaded, so all-zero is every field's state in a new game and in a slot
    ; that has no valid block. Lay the fields out in structModSaveData.
    MOD_SAVE_DATA_SIZE = 1024
    aModSaveData .fill MOD_SAVE_DATA_SIZE ; $7E496B

    ; 7E4D6B

  .endvirtual

  .virtual $7E4E45

    aChapterLocationRAMData .fill 16 * size(byte)               ; $7E4E45
    aChapterLocationMoneyRewards .fill 16 * size(word)          ; $7E4E55
    aCastleUnitDeploymentOffsets .fill 24 * size(word)              ; $7E4E75
    aChapterActiveMapChanges .fill 8                            ; $7E4EA5
      ; Unsure about the size

  .endvirtual

  .virtual $7E4EA9

    aScriptedUnitMapAction .fill 26 ; $7E4EA9

    ; $7E4EC3

  .endvirtual

  .virtual $7E4EA9

    wBattleType .byte ? ; $7E4EA9
      ; 0 = normal
      ; 1 = arena
      ; 2 = class change (rlStartCastleClassChange; battle background $17)
      ; 3 = ?
    wBattleStatus   .byte ? ; $7E4EAA ; bit 1 the sides were swapped; bit 2 a combatant on a shared tile (UnitStateAssault) was moved a tile for the battle, bit 3 the guarding defender, moved down
      ; $40 - battle anim off
      ; $20 - ?
      ; $10 - ?
      ; $08 - siege offense (guard attacks)
      ; $04 - siege defense (guard defends)
      ; $01 - enemy initiator
      ; $00 - player initiator

    wBattleDistance .word ? ; $7E4EAB
    wBattleQuotePointer .long ? ; $7E4EAD
    wDeathQuotePointer  .long ? ; $7E4EB0
    wBattleSong .word ? ; $7E4EB3

    aActionStructUnit1 .structActionStructEntry ; $7E4EB5
    aActionStructUnit2 .structActionStructEntry ; $7E4F15

    wBattleCriticalType .word ? ; $7E4F75
      ; $8000 actually critting
      ; 0 = natural crit
      ; 1 = sibling crit
      ; 2 = lover crit
      ; 3 = triangle attack

    .word ? ; 7E4F77
    .word ? ; 7E4F79
    .word ? ; 7E4F7B
    .word ? ; 7E4F7D
    .word ? ; 7E4F7F

    aBattleRoundsData .block
      _Header .structRAMStructHeader  ; $7E4F81
      _Entry .brept 40 *2
        .word ?
      .endrept
    .bend

    wAITargetCounter .word ?          ; $7E5025
    aAITargetList .brept 48           ; $7E5027
      .dstruct structAITargetEntry
    .endrept

    aPermanentEventFlags .fill len(bytes(%1 x 256)) ; $7E5297

    aChapterEventRAMData .block                     ; $7E52B7
      _Header .structRAMStructHeader
      _Entry .brept 3
        .structChapterEventRAMEntry
      .endrept
    .bend

    ; 7E52EE

  .endvirtual

  .virtual $7E4EC5

    ; This overlaps with aActionStructUnit1

    aChildAverageLevelStats .block
      HP          .word ? ; 7E4EC5
      Strength    .word ? ; 7E4EC7
      Magic       .word ? ; 7E4EC9
      Skill       .word ? ; 7E4ECB
      Speed       .word ? ; 7E4ECD
      Defense     .word ? ; 7E4ECF
      Resistance  .word ? ; 7E4ED1
      Luck        .word ? ; 7E4ED3
    .bend

  .endvirtual

  .virtual $7E52F0

    aBuiltSpriteArray .fill 2 + 3 * 5 ; $7E52F0 ; a sprite array of up to 3 entries built in RAM for rlPushToOAMBuffer
                                       ; (the map battle's level up banner, the battle scene)

  .endvirtual

  .virtual $7E5315

    wUnitWindowPage .word ?      ; $7E5315
      ; The unit window's page, sort direction (0 descending, else ascending) and
      ; sort type. They are saved with the game. Names after FE5 (wUnitWindowCurrentPage...).
    wUnitWindowSortDirection .word ?      ; $7E5317
    wUnitWindowSortType .word ?      ; $7E5319
    aUnitJoinOrder .brept 24    ; $7E531B
      .byte ?
    .endrept
    ; Is indexed by unit generation ID and stores value of how many player units existed when unit was loaded.
    ; If someone dies, their value gets zero'd, and anyone with a higher value gets decremented.

    wItemWindowSortMode .word ?        ; $7E5333
      ; The item window's sort: 0 owner, 1 type, 2 name. Saved with the game.
    bUnitWindowHasSavedOrder .byte ?   ; $7E5335
      ; Set once the unit window has opened; from then on it reopens in aUnitWindowSavedOrder.
    aUnitWindowSavedOrder .brept 24    ; $7E5336
      .byte ?
    .endrept
      ; Each listed unit's place in the unit window, negated, by generation ID.

    wEpilogueOtherUnitsExistFlag .word ? ; $7E534E
    aEpilogueUnitMovement .block
      wCharacterID .word ?              ; $7E5350
      wStartingCoordinates .word ?      ; $7E5352
      wDestinationCoordinates .word ?   ; $7E5354
      wMovementData .byte ?             ; $7E5356
    .bend

    ; $7E5358

  .endvirtual

  .virtual $7E6388

    aBG1TilemapBuffer .block             ; $7E6388
      Page0 .fill (32 * 32 * size(word)) ; $7E6388
      Page1 .fill (32 * 32 * size(word)) ; $7E6B88
      .endblock

    aBG2TilemapBuffer .block             ; $7E7388
      Page0 .fill (32 * 32 * size(word)) ; $7E7388
      Page1 .fill (32 * 32 * size(word)) ; $7E7B88
      .endblock

    aBG3TilemapBuffer .block             ; $7E8388
      Page0 .fill (32 * 32 * size(word)) ; $7E8388
      Page1 .fill (32 * 32 * size(word)) ; $7E8B88
      .endblock

  .endvirtual

  .virtual $7E7358

    aUnitLossesCount .brept 48 ; $7E7358
      .byte ?
    .endrept

    ; $7E7388

  .endvirtual

  .virtual $7E8B88

    aDecompressionBuffer .fill ($7F0000 - *) ; $7E8B88
    ; IDK when this ends

  .endvirtual

  .virtual $7E8B88

    aEventMovement .block

      aMapTraversalList .fill $800 ; $7E8B88
      aMovementCostMap .fill $1000 ; $7E9388
        ; Stores movement cost +1, any tile with a unit gets +8
      .fill 64  ; $7EA388
        ; Clear area to not mess with the aTargetDistanceMap when looking for
        ; tiles upwards
      aTargetDistanceMap .fill $1000 ; $7EA3C8
        ; Holds the distance of each tile from the destination point to the specified units tile.
      .fill 64 ; $7EB3C8
        ; Clear area for aTargetDistanceMap downwards
      .fill 64 ; $7EB408
        ; Clear area for aTargetMap upwards
      aTargetMap .fill $1000 ; $7EB448
        ; The tile index with the target marked with a 0.
      .fill 64 ; $7EB408
        ; Clear area for aTargetMap downwards
      wMovementCostPointer .word ?    ; $7EC488
      wEntryIndex .word ?    ; $7EC48A
      wUnitXCoordinate .word ?    ; $7EC48C
      wUnitYCoordinate .word ?    ; $7EC48E
        ; Coordinates where the unit to me moved is before the movement.
      wDestinationXCoordinate .word ?    ; $7EC490
      wDestinationYCoordinate .word ?    ; $7EC492
        ; Coordinates where the unit is supposed to move to.
      wRouteParam .word ?    ; $7EC494
        ; 0 or 1?
      wStartingXCoordinate .word ?    ; $7EC496
      wStartingYCoordinate .word ?    ; $7EC498
        ; Starting spot where the routine generates a distance map from.
        ; Equal to the Destination coorinates.
      wTargetXCoordinate .word ?    ; $7EC49A
      wTargetYCoordinate .word ?    ; $7EC49C
        ; First found target in the target map.
        ; Equal to the Units coorinates.
      .union
        .struct
          wRunningMovementCost .word ?            ; $7EC49E
          wAnalyzeTraversalOffset .word ?         ; $7EC4A0
          wMapTraversalListOffset .word ?         ; $7EC4A2
          wFilledMapTraversalListFlag .word ?     ; $7EC4A4
        .endstruct
        .struct
          wMovementScriptBufferAddress .word ?    ; $7EC49E
          wLowestMovementDistance .word ?         ; $7EC4A0
          wMapTileIndex .word ?                   ; $7EC4A2
          wMaxScriptCommandsCount .word ?         ; $7EC4A4
        .endstruct
      .endunion
      aMovementScriptBuffer1 .fill $200           ; $7EC4A6
      aMovementScriptBuffer2 .fill $200           ; $7EC6A6
      aMovementScriptBuffer3 .fill $200           ; $7EC8A6
      aMovementScriptBuffer4 .fill $200           ; $7ECAA6
      aScriptStartXCoordinate .fill size(word)* 4 ; $7ECCA6
      aScriptStartYCoordinate .fill size(word)* 4 ; $7ECCAE
      aScriptEndXCoordinate .fill size(word)* 4   ; $7ECCB6
      aScriptEndYCoordinate .fill size(word)* 4   ; $7ECCBE
    .bend

    wActionStructAttackerDeploymentNumber .word ? ; $7ECCC6
    wActionStructDefenderDeploymentNumber .word ? ; $7ECCC8
    wActionStructUnit1DeploymentNumber    .word ? ; $7ECCCA
    wActionStructUnit2DeploymentNumber    .word ? ; $7ECCCC

  .endvirtual

  ; procMapItemList's messages to procMapItemWeaponStats.

  .virtual $7E8BEC

    wMapItemListHoveredSlot .word ? ; $7E8BEC ; the slot under the cursor
    wMapItemListRequest .word ?     ; $7E8BEE ; bit 15: close; bit 14: show wMapItemListHoveredSlot
  .endvirtual

  ; .word ? ; $7ECCE8 - various things




  .virtual $7ECB88

    ; Aliases aDecompressionBuffer+$4000; named only in engine/worldmap/markers.asm.
    aWorldMapMarkerPalette .fill size(word) * 8 ; $7ECB88

  .endvirtual

  .virtual $7ECC06

    wMapMagicHitFlag  .word ? ; $7ECC06
    wMapMagicFadeFlag .word ? ; $7ECC08
    wMapMagicStep     .word ? ; $7ECC0A
    wMapMagicSubStep  .word ? ; $7ECC0C

  .endvirtual

  .virtual $7ECCD6

    wBattleAttackerIndex    .word ? ; $7ECCD6
      ; 0 = player
      ; 1 = enemy
    wActionStructAttacker   .word ? ; $7ECCD8
    wActionStructDefender   .word ? ; $7ECCDA
    wBattleActivatedSkill   .word ? ; $7ECCDC
    bBattleRoundFlags .byte ? ; $7ECCDE
      ; "ＥＭＴＤＤＣＡＴ"
      ; $00 = player
      ; $01 = enemy
      ; $02 = staff action?
      ; $04 = crit
      ; $08 = miss
      ; $10 = vs julius, arena and not trigger skill 1 set?
      ; $20 = ranged
      ; $40 = magic
  .endvirtual

  .virtual $7ECCE6

    wScriptedCombatFlags .word ? ; $7ECCE6
      ; $01 = If set: attacker attacks first, else defender
      ; $02 = If set: regular fight, else arena?
      ; $04 = If set: Crit
      ; $08 = If set: miss, else hit
      ; $10 = Fixed Crit/Hit/Miss based on $04/$08

  .endvirtual

  .virtual $7ECCE8

    wBattleTempVariable .word ? ; $7ECCE8
      ; A temporary of the battle calculations: a location ID, a class weakness,
      ; a number of strikes or a side, depending on the routine.

  .endvirtual

  .virtual $7EDB88

    aMovingMapSpriteData .brept 4 ; $7EDB88 / $7EDC08 / $7EDC88 / $7EDD08
      wCharacterID        .word ? ; $00
      aSpawnCoordinates   .word ? ; $02
      .union
        bSpeed            .byte ? ; $04 ; lower nybble
        bFlags            .byte ? ; $04 ; upper nybble
        ; if bit $10 set, set bit $10 of wMapSpriteFlags, DisappearOffscreenFlag
        ; if $80 set, check if char is dead, skip movement if so
      .endunion
      bAllegianceColor    .byte ? ; $05
      lPathScriptPointer  .long ? ; $06
      .fill $77                   ; $09
    .endrept

  ; $7EDD88

  .endvirtual

  .virtual $7EFC88

    ; The map battle's active sprite definitions, built in RAM by
    ; rlInitMapBattleSpriteInfos so that the scripts can be in the decompressed
    ; sprite data (bank $7E). Init and OnCycle point to bMapBattleSpriteInfoRTL.

    aMapBattleAttackerSpriteInfo .dstruct structActiveSpriteInfo, 0, 0, 0 ; $7EFC88
    aMapBattleAttackerAuxSpriteInfo .dstruct structActiveSpriteInfo, 0, 0, 0 ; $7EFC8E
    aMapBattleDefenderSpriteInfo .dstruct structActiveSpriteInfo, 0, 0, 0 ; $7EFC94
    aMapBattleDefenderAuxSpriteInfo .dstruct structActiveSpriteInfo, 0, 0, 0 ; $7EFC9A
    bMapBattleSpriteInfoRTL .byte ? ; $7EFCA0 ; an rtl
    aMapBattleEndedRoundScript .byte ? ; $7EFCA1 ; ACTIVE_SPRITE_END: the round scripts after rlMapBattleEndRoundScripts

  .endvirtual

  .virtual $7EFF00

    aDialogueHDMATable1 .fill $80 ; $7EFF00
    aDialogueHDMATable2 .fill $80 ; $7EFF80

  .endvirtual
