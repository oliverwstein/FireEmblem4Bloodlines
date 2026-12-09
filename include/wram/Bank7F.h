  ; Work RAM bank $7F: $7F:0000-$7F:FFFF. Reached with long operands or with
  ; the data bank set to $7F. Blocks are in address order; a block at the same
  ; address as the one before it shares that RAM in another part of the game.

  .virtual $7F0000

    ; The map's 8x8 tilemap entries: four (TL, BL, TR, BR) for each of the 1024
    ; tile IDs. IDs 0-255 are the chapter's (rlLoadChapterMapLayout decompresses
    ; them here), 256-1023 aBaseMapTileEntries (rlSetUpChapterMapDisplay copies
    ; them to $7F0800). engine/map/map_tilemap.asm builds the map's tilemap from
    ; them. Off the map the title screen and the battle scene decompress
    ; graphics into $7F0000 on.

    aMapTileEntries .fill 1024 * 4 * size(word) ; $7F0000

  .endvirtual

  .virtual $7F2000

    aTerrainTileset .fill $400 ; $7F2000
      ; This is a terrain byte for each tile in the tileset.
    aMapData .fill $1000 * size(word) ; $7F2400
      ; This holds the entire 64x64 map with each tile being a word-sized aTerrainTileset ID.

    .word ? ; $7F4400

    aAIAction .block ; 7F4402
      wTileEvaluationType .word ?             ; $7F4402 ; aAIAttackTileEvaluationRoutines: 0 = status staff on a foe, 1 = healing staff on a friend, 2 = weapon
      wTargetXPosition .word ?                ; $7F4404
      wTargetYPosition .word ?                ; $7F4406
      wAttackTileMapTileIndex .word ?         ; $7F4408
      wAttackTileXPosition .word ?            ; $7F440A
      wAttackTileYPosition .word ?            ; $7F440C
      wAttackMapTileIndexModifier .word ?     ; $7F440E
      wAttackTileXPositionModifier .word ?    ; $7F4410
      wAttackTileYPositionModifier .word ?    ; $7F4412
      .word ?                                 ; $7F4414
      .word ?                                 ; $7F4416
      wMapWidth .word ?                       ; $7F4418
      wMapHeight .word ?                      ; $7F441A
      wAttackChance .word ?                   ; $7F441C ; the score of the tile being tested (signed; $C000 = none)
      .word ?                                 ; $7F441E
      wMinimumAttackRange .word ?             ; $7F4420
      wMaximumAttackRange .word ?             ; $7F4422
      .word ?                                 ; $7F4424
      wAttackDirection .word ?                ; $7F4426
      wAdditionalAttackDirections .word ?     ; $7F4428
      wMapPointer .word ?                     ; $7F442A
      wTargetCount .word ?                  ; $7F442C ; active faction/counter/?
      wUnitFaction .word ?                    ; $7F442E
      wUnitMovementCostPointer .word ?        ; $7F4430
      wAIActionUnused7F4432 .word ?                  ; $7F4432 ; nothing reads or writes it
      wBestAttackChance .word ?               ; $7F4434 ; the best score so far (rsAICheckIfNewBestTarget)
      wUnitToChosenTargetDistance .word ?     ; $7F4436
      wLeadershipPower .word ?                ; $7F4438 ; 50 + 10 x the leader's leadership stars; 100 in clever mode, 0 when berserk. A random number at or above it lets chance override the score
      wDestinationXPosition .word ?           ; $7F443A
      wDestinationYPosition .word ?           ; $7F443C
      wChosenTargetDeploymentOffset .word ?   ; $7F443E
      wChosenActionID .word ?                 ; $7F4440 ; the action for rlAIExecuteQueuedAction, $FFFF while none is chosen (1 weapon, 8 status staff, 14 healing staff, ...)
      wUnitInventorySlot .word ?              ; $7F4442
      wUnitItemMinimumRange .word ?           ; $7F4444
      wUnitItemMaximumRange .word ?           ; $7F4446
      wAttackType .word ?                     ; $7F4448 ; wAIGroupMode, or 5 for a unit guarding a castle; index for aAIAttackTypeRoutines
      wUntDeploymentOffset .word ?            ; $7F444A
      wTargetDeploymentOffset .word ?         ; $7F444C
      wAttackTileTerrainType .word ?          ; $7F444E
      wUnitCurrentHP .word ?                  ; $7F4450
      wExpectedInflictedDamage .word ?        ; $7F4452
      wExpectedTakenDamage .word ?            ; $7F4454
      wTargetHPBonus .word ?                  ; $7F4456
      wUnitHPPenalty .word ?                  ; $7F4458
      wMovementDistanceToTarget .word ?       ; $7F445A ; the unit's tile on the distance map to the group's target ($FF if unreached)
      wAttackTileDistanceToGroupTarget .word ? ; $7F445C ; the attack tile on that map; attack type 0 compares the two
      wUnitToAttackTileDistance .word ?       ; $7F445E
      wTargetToAttackTileDistance .word ?     ; $7F4460
      .word ?                                 ; $7F4462
      wAttackTileThreatValue .word ?          ; $7F4464
      wTurnValue .word ?                      ; $7F4466
        ; The turn / 2 in the attack types' tests (the boldness that grows with the turn count);
        ; the turn rounded down to a multiple of 64 in rsAITryAttackCastleGuard
      wTempValue .word ?                      ; $7F4468
      wTargetsBattleMight .word ?             ; $7F446A

    .bend

  .endvirtual

  .virtual $7F454A

    ; The map battle's state (procMapBattle, engine/battle/map_battle.asm), also
    ; used by the map action animations and the event cutscenes that share its
    ; sprites. Two sides: the attacker (aActionStructUnit1) and the defender
    ; (aActionStructUnit2). Words for the two sides are next to each other, so
    ; the code reads the defender's as the attacker's + 2 (or + 4 for pairs of
    ; words, + 3 for long pointers). "The side" is the one being set up.

    aMapAction .block
      wAttackerWeaponType .word ? ; $7F454A ; rlGetClassMapBattleWeaponType: 0-3, or 4 for a tome or staff
      wDefenderWeaponType .word ? ; $7F454C
      wAttackerSpriteRow .word ?  ; $7F454E ; the row of aBattleMapSpriteData (rlGetMapBattleClassSprite)
      wDefenderSpriteRow .word ?  ; $7F4550
      wAttackerXTile .word ?      ; $7F4552
      wAttackerYTile .word ?      ; $7F4554
      wDefenderXTile .word ?      ; $7F4556
      wDefenderYTile .word ?      ; $7F4558
      wEffectParam .word ?      ; $7F455A ; written by the map action animations and cutscenes, never read
      wMapActionUnused7F455C .word ?      ; $7F455C ; nothing reads or writes it
      wAttackerFacing .word ?     ; $7F455E ; 0-7 (rlGetMapBattleFacing), 6 with no target
      wDefenderFacing .word ?     ; $7F4560 ; the attacker's facing turned around (eor 4)
      wAttackerAllegiance .word ? ; $7F4562 ; the low 2 bits of the deployment entry; palette = allegiance + 1
      wDefenderAllegiance .word ? ; $7F4564
      wSideWeaponType .word ?     ; $7F4566 ; the side's: picks its scripts in its sprite data
      wSideSpriteRowCopy .word ?  ; $7F4568 ; written, never read
                          .fill 4 ; $7F456A
      wSideSpriteRow .word ?      ; $7F456E
      wSideFacing .word ?         ; $7F4570 ; picks the pair of long pointers in the sprite row
      wSideTallSprite .word ?     ; $7F4572 ; byte $30 of the sprite row: 1 for mounted and flying classes,
                                            ; whose frames are taller and who get an aux sprite
      wSideAllegiance .word ?     ; $7F4574
      wSide .word ?               ; $7F4576 ; 0 attacker, 1 defender
      wMapBattleAttackerXPixel .word ? ; $7F4578 ; the side's sprite position on screen
      wMapBattleAttackerYPixel .word ? ; $7F457A
      wMapBattleDefenderXPixel .word ? ; $7F457C
      wMapBattleDefenderYPixel .word ? ; $7F457E
      wMapBattleStrikeSignal .word ?   ; $7F4580 ; set when a strike lands (sprite command $04); the struck
                                       ; side recoils (rlMapBattleRunRecoil) and clears it
      wMapBattleStrikeDone .word ?     ; $7F4582 ; set by sprite commands $05, $11, $1C; command $07 waits for it
      wMapBattleRoundRunning .word ?   ; $7F4584 ; 1 from rlMapBattleSetRoundSpriteScripts until a script
                                       ; runs command $0D (rlMapBattleEndRoundScripts)
      lAttackerAuxRoundScript .long ?  ; $7F4586 ; the round's scripts, read by sprite commands $0A and $09
      lAttackerRoundScript .long ?     ; $7F4589
      lDefenderAuxRoundScript .long ?  ; $7F458C
      lDefenderRoundScript .long ?     ; $7F458F
      lMapBattleSideScript .long ?     ; $7F4592 ; the side's first scripts, copied into its sprite infos
      lMapBattleSideAuxScript .long ?  ; $7F4595
      lAttackerSpriteData .long ?      ; $7F4598 ; the side's block of decompressed sprite data for its weapon type:
      lDefenderSpriteData .long ?      ; $7F459B ; a frame table, then offsets of its scripts
      wMapBattleRoundIndex           .word ?  ; $7F459E ; index into aBattleRoundsData
                                     .word ?  ; $7F45A0
      wMapBattleRecoilStep           .word ?  ; $7F45A2 ; frame of the recoil (rlMapBattleRunRecoil), $FFFF when done
      wMapBattleAttackerSpriteSlot   .word ?  ; $7F45A4 ; active sprite slots, $FFFF for none
      wMapBattleAttackerAuxSpriteSlot .word ? ; $7F45A6
      wMapBattleDefenderSpriteSlot   .word ?  ; $7F45A8
      wMapBattleDefenderAuxSpriteSlot .word ? ; $7F45AA
      aMapBattleSavedPalette         .fill 32 ; $7F45AC ; saved 16-color palette buffer
      wMapBattlePaletteRestoreFlag   .word ?  ; $7F45CC ; nonzero after palette saved/faded
      wMapBattleLevelUpFrameCounter  .word ?  ; $7F45CE ; frame of the level up banner, then of each stat gain
      lMapBattleLevelUpDataPointer   .long ?  ; $7F45D0 ; aActionStructUnit1.LevelUpData
      wMapBattleLevelUpStatIndex     .word ?  ; $7F45D3 ; index into aMapBattleStatGainOrder
      wMapBattleLevelUpStatWaitTimer .word ?  ; $7F45D5 ; delay after each stat
      wMapBattleLevelUpStatGain      .word ?  ; $7F45D7 ; the gain being shown
    .bend

  .endvirtual

  .virtual $7F454A

    .union
      .struct
        aMovingMapSpriteBuffers .brept 4 ; $7F454A
          .fill $2000
        .endrept
      .endstruct
      .struct
        aAllyUnitMap .fill $1000        ; $7F454A
          ; Filled with deployment offsets of units of the AI faction and its allies.
        aUnfriendlyUnitMap .fill $1000  ; $7F554A
          ; Filled with deployment offsets of units whose faction is an enemy of,
          ; or neutral to, the AI faction. It cannot fight the neutral ones, but
          ; they block its movement like enemies.
        aRangeMap .fill $1000           ; $7F654A
          ; For the AI, flagged tiles that can be attacked. For a unit picked up
          ; (rlBuildSelectedUnitRangeMaps), the flood fill's input: 1 for a unit of its
          ; army or an ally, $FF for an enemy or neutral, $FE for the map's edge.
        aMovementMap .fill $1000        ; $7F754A
          ; The movement left on each tile (movement x10 + 1 at the unit's tile, 32,32),
          ; $80 for a tile it can only attack, $80 + n in a closed area it can cross.
        aTargetDistanceMap .fill $1000  ; $7F854A
          ; Filled with the total movement cost required to reach certain target tiles.
        aTargetMap .fill $1000        ; $7F954A
          ; Filled with either deployment offsets for units, or castle IDs that are the
          ; current AI's targets.
        .union
          .struct
            aMovementCostMap .fill $1000  ; $7FA54A
              ; Filled with the movement cost of all tiles on the map.
          .endstruct
          .struct
            aUnitMap .fill $1000  ; $7FA54A
              ; Filled with deployment offsets of all units.
          .endstruct
        .endunion
        aMapTraversalList .fill $100  ; $7FB54A
          ; Used in different ways, either holds tile indices like up, down, left, right, and
          ; then takes one and overwrites it with its 4 directions and so on,
          ; or gets indexed by remaining field movement and then holds an offset to the next list.
        aNextTraversedTileIndexList .fill $400 ; $7FB64A
          ; The size of this is a guess, IDK how big it is
      .endstruct
    .endunion

  .endvirtual

  .virtual $7F4BD9

    ; The map battle's flags (procMapBattle). Pairs are attacker then defender.

    wMapBattleSavedSpriteEngineFlag .word ? ; $7F4BD9 ; aActiveSpriteSystem.wFlag before the battle
    aMapBattleGoldText .fill 12             ; $7F4BDB ; the gold amount as text (rlShowGoldAmountText)
    wMapBattleSolo .word ?                  ; $7F4BE7 ; 1 for a dance or an action without a target (rlMapBattleCheckDance)
    wMapBattleStrikeDrains .word ?          ; $7F4BE9 ; 1 when the strike heals its striker by the damage (Sol)
    wMapBattleRoundEntry .word ?            ; $7F4BEB ; the aBattleRoundsData entry being played
    wMapBattleAttackerStatusSword .word ?   ; $7F4BED ; wMapBattleStatusSword per side; $FFFE once its staff effect played
    wMapBattleDefenderStatusSword .word ?   ; $7F4BEF
    wMapBattleStatusSword .word ?           ; $7F4BF1 ; $FFFF, or the status sword's index (Madblade 0, SilenceSword 2, SleepSword 3; rlGetMagicSwordMapEffect)
    wMapBattleSkillEffect .word ?           ; $7F4BF3 ; $FFFF, or the skill activating: 0 Astra, 1 Luna, 2 Sol, 3 Holy, 4 Darkness
    wMapBattleCameraTargetX .word ?         ; $7F4BF5
    wMapBattleCameraTargetY .word ?         ; $7F4BF7
    wMapBattleSavedCameraX .word ?          ; $7F4BF9 ; the camera before the battle
    wMapBattleSavedCameraY .word ?          ; $7F4BFB
                           .word ?          ; $7F4BFD
    wScriptedCritSprite .word ?                  ; $7F4BFF ; used by the scripted critical's effect
    wScriptedCritPartnerSprite .word ?                  ; $7F4C01
    wScriptedCritPartner2Sprite .word ?                  ; $7F4C03
    wMapBattleMusicLowered .word ?          ; $7F4C05 ; 1 while the music is lowered for a popup's jingle
    wMapAnimationSignals .word ?            ; $7F4C07 ; signals between the map battle, the map action animations, the cutscenes and the event procs
                                            ; that wait for them: bit 1 ($0002) the animation has ended (rlProcHaltEventCycle waits for it); procMapBattle sets 1 after the round entry $7F00; the cutscenes use $0004-$0010
    wMapBattleEarthSwordMelee .word ?       ; $7F4C09 ; 1 when the Earth Sword strikes at distance 1 (rlGetMagicSwordMapEffect)
    wMapBattleAttackerEarthSwordMelee .word ? ; $7F4C0B ; the above per side: the strike heals its striker
    wMapBattleDefenderEarthSwordMelee .word ? ; $7F4C0D
    wMapBattlePavise .word ?                ; $7F4C0F ; 1 when the round entry just read was a Pavise activation (rlMapBattleNextRound)
    wMapBattleAttackerBallista .word ?      ; $7F4C11 ; 1 when the side is a ballistician (rlCheckMapBattleBallistician)
    wMapBattleDefenderBallista .word ?      ; $7F4C13
                               .word ?      ; $7F4C15
    wBallistaBoltSignal .word ?             ; $7F4C17 ; set at frames of the bolt's flight (aBallistaBoltSignalFrames); sprite command $1A waits for it
    wBallistaBoltFrame .word ?              ; $7F4C19
    wBallistaBoltFire .word ?               ; $7F4C1B ; set by sprite command $1B: the bolt proc fires
    wBallistaBoltDone .word ?               ; $7F4C1D ; set when the bolt has landed; sprite command $1C waits for it
    wBallistaBoltProc .word ?               ; $7F4C1F ; the bolt proc's slot, $FFFF for none
    wBallistaBoltDistance .word ?           ; $7F4C21 ; wBattleDistance, picks the arc
    wBallistaBoltXFraction .word ?          ; $7F4C23 ; the bolt's position, 8.8 fixed point in two words
    wBallistaBoltX .word ?                  ; $7F4C25
    wBallistaBoltYFraction .word ?          ; $7F4C27
    wBallistaBoltY .word ?                  ; $7F4C29
    wBallistaBoltHeight .word ?             ; $7F4C2B ; the arc's height above the line, subtracted from Y
    wBallistaBoltSide .word ?               ; $7F4C2D ; the side that fires
    wMapBattleLastRoundEntry .word ?        ; $7F4C2F
    wMapBattleDefeatedSide .word ?          ; $7F4C31 ; $FFFF, or the side the last strike defeated
    wMapBattleDefeatBlinkStep .word ?       ; $7F4C33 ; index into aMapBattleDefeatBlinkTimes
    wMapBattleDefeatBlinkTimer .word ?      ; $7F4C35
    wMapBattleDefeatedSprite .word ?        ; $7F4C37 ; its sprite slots
    wMapBattleDefeatedAuxSprite .word ?     ; $7F4C39

  .endvirtual

  .virtual $7F4C87

    wMapBattleMode .word ? ; $7F4C87
      ; How procMapBattle was started: 0 a battle (rlStartMapBattleAnimation),
      ; 1 the opening's demo battles (rlASMCStartDemoMapBattle), 2 a scripted
      ; battle from an event (rlStartSoloMapBattleAnimation,
      ; rlStartScriptedMapBattleAnimation). Modes 1 and 2 do not change HP
      ; (rlApplyMapBattleRoundHP).

  .endvirtual

  .virtual $7F5089

    ; The map battle's magic effects (bank $9F, procMapMagicEffect). An effect
    ; number is an item ID minus Fire ($3E), so 0 is Fire and 41 BrokenStaffA;
    ; $FFFF is none.

    wMapMagicEffect .word ? ; $7F5089
      ; The effect playing now: chosen per round from the two below
      ; (rlSelectMapMagicEffectForRound), or set by the caller.
    wMapMagicAttackerEffect .word ? ; $7F508B
    wMapMagicDefenderEffect .word ? ; $7F508D
      ; Each side's effect, filled from its weapon by rlInitMapBattleCombatants.
    wMapMagicFlags .word ? ; $7F508F
      ; 0: no effect this battle. Bit 0 set: effects play. The high byte says
      ; where the units are on screen (rlSetMapMagicFlags): $01 near the left
      ; edge, $02 near the right, $04 near the bottom. $8000: no effect
      ; (no defender, or a scripted battle).
    wMapMagicStart .word ? ; $7F5091
      ; Set to 1 by active sprite command $10 (ACTIVE_SPRITE_START_MAP_MAGIC)
      ; in the battler's script; rlProcMapMagicEffectCycle then runs the
      ; effect's starter. Negative: end without one.
    wMapMagicDone .word ? ; $7F5093
      ; Set to 1 by the effect when it has finished; command $11
      ; (ACTIVE_SPRITE_WAIT_MAP_MAGIC) waits for it.
    aMapMagicWindowLineCounts .fill 2 * size(word) ; $7F5095
      ; Four HDMA line counts from aMapMagicWindowLines, picked by whether the
      ; units are near the bottom of the screen.

  .endvirtual

  .virtual $7F5099

    wMapMagicCasterPixel .word ? ; $7F5099
      ; The acting unit's position on screen: X in the low byte, Y in the high.
    wMapMagicTargetPixel .word ? ; $7F509B
      ; The other unit's position, the same way (rlSetMapMagicPositions).
    .word ? ; $7F509D
    wMapMagicSide .word ? ; $7F509F ; which side is casting (0 attacker, 1 defender)

  .endvirtual

  .virtual $7F50A1

    wMapMagicProcListEnd .word ? ; $7F50A1
    wMapMagicHDMAListEnd .word ? ; $7F50A3
      ; Byte offsets of the $FFFF that ends each list below.
    aMapMagicProcList .fill size(word) * 9 ; $7F50A5
      ; Slots of the procs the effect created (rsCreateMapMagicProc), freed by
      ; rlEndMapMagicEffect. Ends with $FFFF.
    aMapMagicHDMAList .fill size(word) * 9 ; $7F50B7
      ; The same for HDMA entries (rsCreateMapMagicHDMA).
    wMapMagicActingFacing .word ? ; $7F50C9
      ; The acting side's facing (aMapAction.wAttackerFacing or wDefenderFacing).

  .endvirtual

  .virtual $7F50CD

    wMapMagicEffectX .word ? ; $7F50CD
    wMapMagicEffectY .word ? ; $7F50CF
    .fill $0E ; $7F50D1-$7F50DE
    wMapMagicOrbX .word ? ; $7F50DF
    wMapMagicOrbY .word ? ; $7F50E1
    wMapMagicCircleRadius .word ? ; $7F50E3
    wMapMagicCircleDiameter .word ? ; $7F50E5

  .endvirtual

  .virtual $7F5400

    aWorldMapMarker .block
      wStatus .brept 8              ; $7F5400
        .word ?
      .endrept
      wTimer .brept 8               ; $7F5410
        .word ?
      .endrept
      wXPosition .brept 8           ; $7F5420
        .word ?
      .endrept
      wYPosition .brept 8           ; $7F5430
        .word ?
      .endrept
      wID .brept 8                  ; $7F5440
        .word ?
      .endrept
    .bend

    aWorldMapPortrait .block
      wStatus .brept 7              ; $7F5450
        .word ?
      .endrept
      wXPosition .brept 7           ; $7F545E
        .word ?
      .endrept
      wYPosition .brept 7           ; $7F546C
        .word ?
      .endrept
    .bend

    .word ?                         ; $7F547A

    wEpilogueSavedUnitID1 .word ?   ; $7F547C
    wEpilogueSavedUnitID2 .word ?   ; $7F547E
    wEpilogueSavedUnitID3 .word ?   ; $7F5480
    .word ?                         ; $7F5482
    .word ?                         ; $7F5484
    wEpilogueTimer .word ?          ; $7F5486 ; frames counted by the epilogue's steps (and the secret code's position)
    .fill 6                         ; $7F5488
    wWorldMapLayersDialogueStatus .word ? ; $7F548E ; aDialogue.wStatus as of the last rlWorldMapBuildLayersHDMATable
    
  .endvirtual

  .virtual $7F5599

    aPortraitSlotsPaletteBuffer .fill (size(Palette) * 8) ; $7F5599

    ; 7F5699

  .endvirtual

  .virtual $7F57EA

    wMapBattleTemp1 .word ? ; $7F57EA
    wMapBattleTemp2 .word ? ; $7F57EC
    wMapBattleTemp3 .word ? ; $7F57EE
    wMapBattleTemp4 .word ? ; $7F57F0

  .endvirtual

  .virtual $7F57F2

    ; The screen registers map magic changes, saved by
    ; rsSaveMapMagicScreenRegisters and put back by
    ; rlRestoreMapMagicScreenRegisters. A is 8-bit there, so of each scroll
    ; value only the low byte is saved.

    aMapMagicSavedScreenRegisters .block ; $7F57F2
      bW12SEL  .byte ? ; $7F57F2
      bW34SEL  .byte ? ; $7F57F3
      bWOBJSEL .byte ? ; $7F57F4
      bWBGLOG  .byte ? ; $7F57F5
      bWOBJLOG .byte ? ; $7F57F6
      bTM      .byte ? ; $7F57F7
      bTS      .byte ? ; $7F57F8
      bTMW     .byte ? ; $7F57F9
      bTSW     .byte ? ; $7F57FA
      bCGWSEL  .byte ? ; $7F57FB
      bCGADSUB .byte ? ; $7F57FC
      bBG1HOFS .byte ? ; $7F57FD
      bBG1VOFS .byte ? ; $7F57FE
      bBG2HOFS .byte ? ; $7F57FF
      bBG2VOFS .byte ? ; $7F5800
    .endblock

  .endvirtual

  .virtual $7F757A

    ; The castle screen's working variables (engine/castle/). They reuse the map
    ; buffers (aMovementMap) and the world map reuses $7F8089-$7F808F, so the names
    ; are only written in the castle and arena files.

    aCastleGridCharacters .fill 24 * size(word)       ; $7F757A
      ; Grid slot -> character index (generation ID - 1, times 2), from
      ; aCastleGridCharactersGen1/Gen2.
    aCastleUnitsByCharacter .fill 24 * size(word)     ; $7F75AA
      ; Character index -> unit RAM pointer, 0 if that character is not in the castle.
    aCastleCourtyardSpriteX .fill 24 * size(word)     ; $7F75DA
    aCastleCourtyardSpriteY .fill 24 * size(word)     ; $7F760A
      ; Character index -> pixel position of its courtyard sprite.
    wCastleUnitCount .word ?                          ; $7F763A
    .fill $2E                                         ; $7F763C
    wCastleFadePortrait .word ?                       ; $7F766A
      ; What the fade steps draw: 1 the unit's portrait, 2 the list sprites,
      ; 3 the courtyard portrait (rsCastleDrawFadingPortrait).
    wCastleStatusScreenUnit .word ?                   ; $7F766C
      ; The unit X opened the status screen for.
    .fill 2                                           ; $7F766E
    wCastleRedrawIcons .word ?                        ; $7F7670
      ; Nonzero: the next frame redraws the list's item icons instead of sending
      ; the BG3 tilemap.
    aCastleListItemIndices .fill $200                 ; $7F7672
    aCastleListItemRAMPointers .fill $200             ; $7F7872
    aCastleListItemIDs .fill $200                     ; $7F7A72
    aCastleListItemROMPointers .fill $200             ; $7F7C72
    aCastleListItemUnavailable .fill $200             ; $7F7E72
      ; $FFFF for a stock item the unit can't use (rlCheckSelectedUnitCanUseItem: weapon rank and
      ; women-only weapons); the shop won't sell it.
    aCastleListInventorySlots .fill $10               ; $7F8072
      ; The arena's weapon list: inventory slot of each weapon.
    wKeeper .word ?                                   ; $7F8082
      ; KEEPER_* (include/Castle.h).
    .fill 2                                           ; $7F8084
    lKeeperOptionList .long ?                         ; $7F8086
      ; The keeper's option codes (rsSetKeeperOptionList): 0 the stock list,
      ; 1 and 2 the inventory, 3 to 5 no list.
    wConversationLeftFadeInStep .word ?               ; $7F8089
    wConversationRightFadeInStep .word ?              ; $7F808B
    wConversationLeftFadeOutStep .word ?              ; $7F808D
    wConversationRightFadeOutStep .word ?             ; $7F808F
    wAuguryLastTopic .word ?                          ; $7F8091
    .fill $7F80C3 - *
    aCastleItemDescTextBuffer .fill $C0               ; $7F80C3

  .endvirtual

  .virtual $7F8183

    ; The chapter intro title card's variables (engine/worldmap/chapter_intro.asm).
    ; Other screens reuse this area, so the names are only written in that file.

    wChapterIntroFrames .word ?         ; $7F8183
    wChapterIntroPhaseFrames .word ?    ; $7F8185
      ; Frames in the current phase; the brightness steps every 6 (in) or 7 (out).
    wChapterIntroFadeFrames .word ?     ; $7F8187
    wChapterIntroFadeInterval .word ?   ; $7F8189
      ; Frames between palette fade steps.
    wChapterIntroPhase .word ?          ; $7F818B
    wChapterIntroTitleSettled .word ?   ; $7F818D
      ; Nonzero once every band of the title has slid into place.
    .fill $7F828F - *
    aChapterIntroBG2VOFSTable .fill $100 ; $7F828F
      ; HDMA table that waves the background.
    aChapterIntroBG1HOFSTable .fill CHAPTER_INTRO_HOFS_TABLE_SIZE  ; $7F838F
      ; HDMA table: one horizontal offset per scanline of the title, slid to 0.
      ; $4E bytes in jpn; a localized build's two-line card needs $96, to
      ; $7F8424 (include/Localization.h), over other screens' scratch values.

  .endvirtual

  .virtual $7F8183

    ; The data window's working variables (engine/menus/data_window.asm). Other
    ; screens reuse this area, so the names are only written in that file. The
    ; arrays are by place in the list of armies (up to 7).

    wDataWindowCurrentArmy .word ?                  ; $7F8183
      ; The place in the list.
    wDataWindowCursorYCoordinate .word ?            ; $7F8185
    wDataWindowCursorMoveDirection .word ?          ; $7F8187
      ; -1 up, 1 down, 0 not moving.
    aDataWindowLeaders .fill $10                    ; $7F8189
      ; Unit RAM pointers; 0 if the leader is dead or there is none.
    aDataWindowLeaderCharacterIDs .fill $10         ; $7F8199
    aDataWindowLeaderMapSprites .fill $10           ; $7F81A9
    aDataWindowPortraitPalettes .fill $100          ; $7F81B9
      ; 16 colors each.
    aDataWindowRelationPalettes .fill $100          ; $7F82B9
      ; 16 colors each, for the leader's map sprite.
    aDataWindowFactionSlots .fill $10               ; $7F83B9
    aDataWindowUnitCounts .fill $10                 ; $7F83C9
      ; Units alive.
    wDataWindowArmyCount .word ?                    ; $7F83D9
    .word ?                                         ; $7F83DB
    wDataWindowTemp1 .word ?                        ; $7F83DD
    wDataWindowTemp2 .word ?                        ; $7F83DF
    wDataWindowTemp3 .word ?                        ; $7F83E1
    .fill $1A                                       ; $7F83E3
    aDataWindowCOLDATAHDMATable .fill $100          ; $7F83FD
    aDataWindowBG3VOFSHDMATable .fill 9             ; $7F84FD

  .endvirtual

  .virtual $7F8183

    ; The status screen's working variables (engine/menus/status_screen/).
    ; Other screens reuse this area, so the names are only used in the files
    ; of the status screen and of the screens that open it.

    wStatusScreenCaller .word ?                     ; $7F8183
      ; The low word of the bank $80 routine that opened the status screen and
      ; that closing it returns to: rsUnitWindowOpen, rsReviveScreenOpen or
      ; rsOpenCastleScreen; anything else (rsReturnToMapMainLoop) returns to the map.
    wStatusScreenItemSlot .word ?                   ; $7F8185
      ; The inventory slot (1-8) under the item cursor.
    wStatusScreenScroll .word ?                     ; $7F8187
      ; BG2 and BG3's scroll on the stat page: 0 the top half,
      ; STATUS_SCREEN_SCROLL_BOTTOM the bottom half.
    wStatusScreenSavedScroll .word ?                ; $7F8189
      ; BG2's scroll while the holy blood page is up.
    wStatusScreenUnitType .word ?                   ; $7F818B
      ; rlGetUnitType: 3 for an enemy, whose luck is shown as 0.
    wStatusScreenLoptousBlood .word ?               ; $7F818D
      ; 0, MinorHolyBlood or MajorHolyBlood of Loptous (holy blood $0C).
    wStatusScreenHolyBloodLoaded .word ?            ; $7F818F
      ; Set once the holy blood page's graphics are in VRAM.
    wStatusScreenHolyBloodDMAStep .word ?           ; $7F8191
      ; 0-5, the pieces of those graphics sent so far.
    wStatusScreenFactionSlot .word ?                ; $7F8193
      ; The unit's faction slot; 0 for the player, whose units show experience,
      ; uses, kills and lover.
    wStatusScreenCharacter .word ?                  ; $7F8195
    wStatusScreenLeadership .word ?                 ; $7F8197
      ; Leadership stars, drawn when the unit has no commander.
    wStatusScreenCommander .word ?                  ; $7F8199
      ; The character ID of the unit's commander (rlGetSelectedUnitCommanderCharacterID), or 0.
    wStatusScreenCanPromote .word ?                 ; $7F819B
      ; 1 when a player unit is at its promotion level.
    wStatusScreenReopenMode .word ?                 ; $7F819D
      ; 0 for a fresh screen; STATUS_SCREEN_REOPEN_* when R or L reopens it for
      ; another unit, to keep the page. The opener clears it.
    wStatusScreenFadeStep .word ?                   ; $7F819F
      ; Brightness change per frame in a fade.
    wStatusScreenStepAfterFade .word ?              ; $7F81A1
    wStatusScreenExitRoutine .word ?                ; $7F81A3
      ; The main loop routine STATUS_SCREEN_STEP_LEAVE installs.
    wStatusScreenNextUnit .word ?                   ; $7F81A5
      ; The unit R or L chose, selected when the fade-out ends.
    wStatusScreenDropItemSlot .word ?               ; $7F81A7
      ; The inventory slot of the item the unit drops or holds as unique, or 0.
    wStatusScreenUnitStates .word ?                 ; $7F81A9
      ; UnitState bits.
    wStatusScreenCondition .word ?                  ; $7F81AB
      ; Status (StatusHealthy...).
    wStatusScreenReopened .word ?                   ; $7F81AD
      ; Set when the screen was reopened for another unit.
    wStatusScreenSavedInventorySlot .word ?         ; $7F81AF
    wStatusScreenSkillCount .word ?                 ; $7F81B1
    aStatusScreenSkillIDs .fill 14                  ; $7F81B3
      ; A word per skill with an icon, as rlCollectSelectedUnitIconSkills numbers them.
    aStatusScreenSkillIconTiles .fill 14            ; $7F81C1
    wStatusScreenSkillCursor .word ?                ; $7F81CF
    wStatusScreenGreyIndex .word ?                  ; $7F81D1
      ; 8 for a dead or captive unit, else 0: its index into
      ; aStatusScreenSpritePaletteOffsets, which gives the grey palette.
    aStatusScreenHolyBloodLevels .fill 26           ; $7F81D3
      ; A word per holy blood (13): 0, MinorHolyBlood or MajorHolyBlood.
    aStatusScreenGlintFrameIDs .fill 24             ; $7F81ED
      ; A word per blood in the ring (12), as the next three.
    aStatusScreenMajorGlintIDs .fill 24             ; $7F8205
    .fill $34                                       ; $7F821D
    wStatusScreenLoptousGlintFrame .word ?          ; $7F8251
    wStatusScreenLoptousGlint2Frame .word ?         ; $7F8253
    aStatusScreenGlintTimers .fill 24               ; $7F8255
    aStatusScreenMajorGlintTimers .fill 24          ; $7F826D
    .fill $34                                       ; $7F8285
    wStatusScreenLoptousGlintTimer .word ?          ; $7F82B9
    wStatusScreenLoptousGlint2Timer .word ?         ; $7F82BB
    wStatusScreenTemp1 .word ?                      ; $7F82BD
    wStatusScreenTemp2 .word ?                      ; $7F82BF
    wStatusScreenTemp3 .word ?                      ; $7F82C1
    wStatusScreenTemp4 .word ?                      ; $7F82C3
      ; Working values: a weapon type, a blood, a skill, a unit pointer, the
      ; digits of rlDrawStatBonus.

  .endvirtual

  .virtual $7F8185

    ; The skill window's working variables (engine/menus/skill_window.asm). Other
    ; screens reuse this area, so the names are only written in that file.

    wSkillWindowCurrentSkill .word ?                ; $7F8185
      ; 0-17, the place in the skill list.
    wSkillWindowCursorRow .word ?                   ; $7F8187
    wSkillWindowCursorYCoordinate .word ?           ; $7F8189
    wSkillWindowCursorMoveDirection .word ?         ; $7F818B
      ; -1 up, 1 down, 0 not moving.
    wSkillWindowScrolledLines .word ?               ; $7F818D
    wSkillWindowScrollDirection .word ?             ; $7F818F
    wSkillWindowUnitCount .word ?                   ; $7F8191
    .word ?                                         ; $7F8193
    aSkillWindowUnits .fill $64                     ; $7F8195
    aSkillWindowSkillHolders .fill $540             ; $7F81F9
      ; 32 words per skill: unit RAM pointers, ended by 0.
    .word ?                                         ; $7F8739
    wSkillWindowHolderScrollDirection .word ?       ; $7F873B
    wSkillWindowHolderScroll .word ?                ; $7F873D
    .word ?                                         ; $7F873F
    aSkillWindowHolderCounts .fill $2C              ; $7F8741
    wSkillWindowSkillID .word ?                     ; $7F876D
      ; Used while building aSkillWindowSkillHolders.
    .fill $1E                                       ; $7F876F
    aSkillWindowSkillListTilemap .fill $7FE         ; $7F878D
    aSkillWindowDescriptionTilemap .fill $100       ; $7F8F8B
    aSkillWindowHolderTilemap .fill $22A            ; $7F908B

  .endvirtual

  .virtual $7F81A0

    ; Faithful: the augury's love candidates while the augury is open
    ; (engine/castle/augury.asm). The data window and the status screen keep
    ; their own values here.

    wAuguryRunnerUp1 .word ?                        ; $7F81A0
      ; The second candidate's character ID (0: none), for the runner-up lines.
    wAuguryRunnerUp2 .word ?                        ; $7F81A2
      ; The third candidate's.
    wAuguryTop1Pts .word ?                          ; $7F81A4
    wAuguryTop1Gen .word ?                          ; $7F81A6
    wAuguryTop2Pts .word ?                          ; $7F81A8
    wAuguryTop2Gen .word ?                          ; $7F81AA
    wAuguryTop3Pts .word ?                          ; $7F81AC
    wAuguryTop3Gen .word ?                          ; $7F81AE
      ; The three candidates with the most love points, as rsAuguryInsertCandidate
      ; ranks them: their points and generation IDs.

  .endvirtual

  .virtual $7F82C5

    wUnitWindowCaller .word ?                       ; $7F82C5
      ; The low word of the main loop routine that opened the unit window:
      ; rsOpenStatusScreen when coming back from the status screen, which keeps
      ; the list where it was; rsReturnToMapMainLoop from the map menu.

  .endvirtual

  .virtual $7F82C7

    ; The unit window's working variables (engine/menus/unit_window/). Other
    ; screens reuse this area for their own values (code in bank $89 writes
    ; $7F82C9 and $7F83F5), so the names are only written in the unit window's
    ; code. Names follow the FE5 disassembly, which keeps FE4's unit window and
    ; whose code reads these at the same places; FE4 has a few extra words.

    wUnitWindowCurrentLine .word ?                  ; $7F82C7
    wUnitWindowCurrentHighlightLine .word ?         ; $7F82C9
    wUnitWindowScrolledLines .word ?                ; $7F82CB
    wUnitWindowMaxRows .word ?                      ; $7F82CD
    wUnitWindowSkippedUnitCount .word ?             ; $7F82CF
    wUnitWindowCanScrollDownFlag .word ?            ; $7F82D1
    .word ?                                         ; $7F82D3
    wUnitWindowLastScrolledFlag .word ?             ; $7F82D5
    .word ?                                         ; $7F82D7
    wUnitWindowScrollingStep .word ?                ; $7F82D9
    wUnitWindowCursorYCoordinate .word ?            ; $7F82DB
    wUnitWindowScrollingFlag .word ?                ; $7F82DD
    wUnitWindowScrollPixels .word ?                 ; $7F82DF
    .word ?                                         ; $7F82E1
    wUnitWindowPageScrollFlag .word ?               ; $7F82E3
    wUnitWindowAction .word ?                       ; $7F82E5
      ; 0 none, 1 fading in, 2 fading out to rlUnitWindowCloseWithLocationReload,
      ; 3 rlUnitWindowCloseToMap, 4 fading out to rlUnitWindowOpenSelectedUnitScreen.
    wUnitWindowSortTypeFlag .word ?                 ; $7F82E7
    .word ?                                         ; $7F82E9
    wUnitWindowCurrentColumn .word ?                ; $7F82EB
    wUnitWindowUnitSwapStep .word ?                 ; $7F82ED
    wUnitWindowUnitSwapStartSlot .word ?            ; $7F82EF
    wUnitWindowUnitSwapStartCursorYCoordinate .word ? ; $7F82F1
    .fill 6                                         ; $7F82F3
    wUnitWindowHighlightStep .word ?                ; $7F82F9
    wUnitWindowHighlightCounter .word ?             ; $7F82FB
    aUnitWindowHighlightColors .fill $30            ; $7F82FD
    aUnitWindowDeploymentSlots .fill $32            ; $7F832D
    aUnitWindowEquippedWeaponPointers .fill $32     ; $7F835F
      ; Each line's equipped weapon, as wCurrentItemDataROMPointer.
    aUnitWindowSpriteSlots .fill $32                ; $7F8391
    aUnitWindowReadyToPromoteFlags .fill $32        ; $7F83C3
    wUnitWindowCurrentNameLine .word ?              ; $7F83F5
    .fill 4                                         ; $7F83F7
    wUnitWindowProcessingHighlightLine .word ?      ; $7F83FB
    wUnitWindowProcessingHighlightOffset .word ?    ; $7F83FD
    wUnitWindowCurrentLineSlotOffset .word ?        ; $7F83FF

    ; $7F8401

  .endvirtual

  .virtual $7F8400

    ; The options menu's working variables (engine/menus/options_menu.asm). The
    ; debug menu uses the same area, so the names are only written in that file.

    wOptionsMenuCursor .word ?                      ; $7F8400
      ; The option under the cursor (OPTION_*).
    aOptionsMenuValues .block                       ; $7F8402
      ; A word per option, in OPTION_* order.
      wAnimation .word ?                            ; $7F8402
      wTerrainWindow .word ?                        ; $7F8404
      wUnitWindow .word ?                           ; $7F8406
      wMessageSpeed .word ?                         ; $7F8408
      wEnemySpeed .word ?                           ; $7F840A
      wSound .word ?                                ; $7F840C
      wAutoSave .word ?                             ; $7F840E
        ; 0 off, else the file to save to plus 1.
      wAutoCursor .word ?                           ; $7F8410
      wEnemyAI .word ?                              ; $7F8412
    .endblock
    aOptionsMenuOpeningValues .block                ; $7F8414
      ; The values when the menu opened, which Y puts back.
      wAnimation .word ?                            ; $7F8414
      wTerrainWindow .word ?                        ; $7F8416
      wUnitWindow .word ?                           ; $7F8418
      wMessageSpeed .word ?                         ; $7F841A
      wEnemySpeed .word ?                           ; $7F841C
      wSound .word ?                                ; $7F841E
      wAutoSave .word ?                             ; $7F8420
      wAutoCursor .word ?                           ; $7F8422
      wEnemyAI .word ?                              ; $7F8424
    .endblock
    .word ?                                         ; $7F8426
      ; Set to $23 as the menu opens; nothing reads it.
    wOptionsMenuCursorMove .word ?                  ; $7F8428
      ; $1000 moving down or $F000 moving up for one frame, else 0.
    .word ?                                         ; $7F842A
    wOptionsMenuShowEnemyAI .word ?                 ; $7F842C
      ; Set when the save has finished the game once: the ninth option shows.
    aOptionsMenuDescriptionBuffer .fill $11A        ; $7F842E
      ; The description text is drawn here, then copied to BG3.
    wOptionsMenuValueMarkerX .word ?                ; $7F8548
    .fill $10                                       ; $7F854A
    aOptionsMenuCOLDATAHDMABuffer .fill $200        ; $7F855A
    aOptionsMenuBG3VOFSHDMABuffer .fill $B7         ; $7F875A

  .endvirtual

  .virtual $7F8402

    wDebugMenuScreenIndex .word ? ; 7F8402

  .endvirtual

  .virtual $7F8403

    wReviveScreenDrawMode .word ?                   ; $7F8403
      ; What rlReviveScreenUpkeep draws (REVIVE_SCREEN_DRAW_*). Only written in
      ; engine/menus/revive_screen.asm; the options menu uses the area.

  .endvirtual

  .virtual $7F8405

    ; More of the unit window's variables; see $7F82C7.

    wUnitWindowCurrentItemIconSlot .word ?          ; $7F8405
    aUnitWindowSortScores .fill $32                 ; $7F8407

    ; $7F8439

  .endvirtual

  .virtual $7F8410

    wDebugMenuTemp1 .word ? ; $7F8410
    wDebugMenuTemp2 .word ? ; $7F8412
    wDebugMenuTemp3 .word ? ; $7F8414
      ; Temporary values of the debug menu pages.

  .endvirtual

  .virtual $7F8467

    ; The item window's working variables (engine/menus/item_window.asm). Other
    ; screens reuse this area, so the names are only written in that file.

    wItemWindowCurrentLine .word ?                  ; $7F8467
      ; Counted from 1.
    .word ?                                         ; $7F8469
    wItemWindowItemCount .word ?                    ; $7F846B
    wItemWindowScrollOffset .word ?                 ; $7F846D
      ; The first visible line, times 2.
    wItemWindowMaxScroll .word ?                    ; $7F846F
      ; The furthest the first visible line can go: the item count less 12.
    wItemWindowCursorRow .word ?                    ; $7F8471
      ; 0-11, the cursor's row on the screen.
    wItemWindowCursorYCoordinate .word ?            ; $7F8473
    .fill 4                                         ; $7F8475
    wItemWindowScrollDirection .word ?              ; $7F8479
      ; -1 scrolling up, 1 scrolling down, 0 not scrolling.
    .word ?                                         ; $7F847B
    wItemWindowSortPanelRow .word ?                 ; $7F847D
      ; 0-2, the sort panel's cursor: owner, type, name.
    wItemWindowSelectedItemIcon .word ?             ; $7F847F
    .word ?                                         ; $7F8481
    aItemWindowList .fill $97                       ; $7F8483
      ; One byte per listed item: its player item index.
    aItemWindowItemRAMPointers .fill $12E           ; $7F851A
      ; By player item index, like the next two.
    aItemWindowItemROMPointers .fill $12E           ; $7F8648
    aItemWindowItemIcons .fill $12E                 ; $7F8776
    aItemWindowSortScores .fill $12A                ; $7F88A4
      ; By place in the list.
    .word ?                                         ; $7F89CE
    aItemWindowListTilemap .fill $2580              ; $7F89D0

  .endvirtual

  .virtual $7FAF50

    ; More of the status screen's variables; only written in its file.

    aStatusScreenTextBuffer .fill $C0               ; $7FAF50
      ; Item and skill descriptions are drawn here (aStatusScreenItemDescTilemapEntry,
      ; aStatusScreenSkillDescTilemapEntry), then copied into the BG3 tilemap buffer.
    wItemWindowLoopIndex     .word ?                ; $7FB010
    wItemWindowLoopCount     .word ?                ; $7FB012
    wItemWindowCurrentItemID .word ?                ; $7FB014
    .fill $A0                                       ; $7FB016
    aStatusScreenGradientTable .fill $AA            ; $7FB0B6
      ; The COLDATA HDMA table (rlStatusScreenSetGradient).
    aStatusScreenBG1SplitTable .fill 8              ; $7FB160
      ; The BG1 scroll HDMA table (rlStatusScreenBuildBG1SplitTable).

  .endvirtual

  .virtual $7FAF50

    ; The item window draws its item descriptions into the status screen's
    ; text buffer too (aStatusScreenTextBuffer), and copies them into the BG3
    ; tilemap buffer the same way. The two screens are never open together.

    aItemWindowTextBuffer .fill $C0                 ; $7FAF50

  .endvirtual

  .virtual $7FB014

    ; The revive screen's variables (engine/menus/revive_screen.asm).

    .word ?                                         ; $7FB014
      ; Cleared as the screen opens; nothing reads it.
    wReviveScreenStaffUser .word ?                  ; $7FB016
      ; The unit pointer of the unit using the staff.
    wReviveScreenConfirmCursor .word ?              ; $7FB018
      ; 0 on yes, 1 on no.

  .endvirtual

  .virtual $7FB020

    ; The unit window's HDMA tables and the highlight they are built from
    ; (engine/menus/unit_window/). The status screen, the item window and the
    ; revive screen keep their own values in this area.

    aUnitWindowBG1VOFSHDMATable .fill 7 * 3         ; $7FB020
      ; aUnitWindowBG1VOFSHDMAInfo's table: 3-byte entries, a line count and BG1VOFS.
    .fill 3                                         ; $7FB035
    aUnitWindowBG3VOFSHDMATable .fill 3 * 3         ; $7FB038
      ; aUnitWindowBG3VOFSHDMAInfo's table: 3-byte entries, a line count and BG3VOFS.
    .fill 3                                         ; $7FB041
    aUnitWindowHighlightLineCounts .fill $1E        ; $7FB044
      ; A line count for each step of the highlight: $10, or 1 on the lines of the
      ; highlighted row (rsUnitWindowCopyLineHighlightColors).
    aUnitWindowHighlightLineColors .fill $54        ; $7FB062
      ; A 3-byte colour for each step, from aUnitWindowHighlightColors on the
      ; highlighted row and aUnitWindowLineHighlightColors2 elsewhere.
    aUnitWindowCGADSUBHDMATable .fill $A3           ; $7FB0B6
      ; aUnitWindowCGADSUBHDMAInfo's table: 5-byte entries, a line count, then
      ; CGADSUB and COLDATA twice; rlUnitWindowCGADSUBHDMACycle builds it from
      ; the two tables above.

  .endvirtual

  .virtual $7FB0B6

    ; The map menu window's COLDATA HDMA table (aMapMenuWindowCOLDATAHDMAInfo),
    ; copied from aMapMenuWindowCOLDATAHDMATable in ROM (engine/menus/item_window.asm).
    ; The status screen and the unit window keep their own tables here.

    aMapMenuWindowCOLDATAHDMABuffer .fill $AA       ; $7FB0B6

  .endvirtual

  .virtual $7FC54A

    aEpilogueUnitStates .fill 25 * size(word) ; $7FC54A
      ; indexed by CharacterID
      ; $8000 if dead
      ; $4000 if unrecruited
      ; $2000 + ora'd partners ID for selected children in _F96C (engine/epilogue/endings.asm)
    aEpilogueGen2UnitStates .fill 25 * size(word) ; $7FC57C
      ; indexed by Gen2 IDs, same as above

    ; $7FC5AE

  .endvirtual

  .virtual $7FC5CA

    aEpilogueUnitProcessedFlags .fill 25 * size(word) * 2 ; $7FC5CA
      ; -1 if unit hasn't been processed yet

    ; $7FC62E

  .endvirtual

  .virtual $7FC64A

    aEpilogueMainCharacters .fill $40  ; $7FC64A
      ; Indexed by epilogue ID, holds CharacterIDs of units that get their own
      ; epilogue.
    aEpilogueSupportingCharacters .fill $40  ; $7FC68A
      ; Characters who are involved in the epilogues of the prior table, same offsets.
    aEpilogueChosenDialogueID .fill $32  ; $7FC6CA
      ; For every unit, holds the ID for their epilogue pointers + 1.
      ; 0 means the character doesnt get an epilogue

    ; $7FC6FC

  .endvirtual

  .virtual $7FC70A

    aEpiloguePairingPassword .fill 16 * size(byte)    ; $7FC70A
      ; 16-letter ASCII pairing password
    aEpilogueGen1PairingNibbles .fill 7 * size(byte)  ; $7FC71A
      ; Gen-1 mothers' (Lachesis-Brigid) 4-bit partner IDs
    aEpilogueGen2PairingNibbles .fill 9 * size(byte)  ; $7FC721
      ; Gen-2 women's (GenID 16..24) 4-bit partner IDs
    aEpiloguePackedPairings .fill (8 + 1) * size(byte) ; $7FC72A
      ; 8 packed pairing bytes + 8-bit sum checksum (then key-added)
    ; $7FC734

  .endvirtual

  .virtual $7FC800

    aBattleSceneHUDTilemapBuffer .fill $800 ; $7FC800

  .endvirtual

  .virtual $7FD000

    ; The title screen (engine/title/). The battle scene reuses this area, so
    ; These names are used only in engine/title/.

    bTitleScreenPhase .byte ? ; $7FD000
      ; 0 the intro, 1 the title waiting for Start, 2 the fade out to the
      ; file menu (rlTitleScreenStep).
    wTitleScreenFrame .word ? ; $7FD001
      ; Frames since the phase's timeline started (rlResetTitleTimeline).
    lTitleTimelinePosition .long ? ; $7FD003
      ; The next timeline entry (rsRunTitleTimeline, include/TitleScreen.h).
    aTitleTimelineSlots .block ; $7FD006
      ; 16 slots of four bytes, run every frame by rsRunTitleTimelineSlots.
      bActive  .byte ? ; 1 while the slot runs; the routine clears it to stop
      lRoutine .long ? ; called with X = the slot's offset, data bank = its bank
      .fill 15 * 4
    .bend

  .endvirtual

  .virtual $7FD046

    wTitleFlashX .word ? ; $7FD046

  .endvirtual

  .virtual $7FD04C

    wTitleBrightnessStep .word ? ; $7FD04C
      ; Position in the brightness list (rlRunTitleBrightnessList).

  .endvirtual

  .virtual $7FD052

    lTitleBrightnessList .long ? ; $7FD052
      ; INIDISP values, one a frame, ended by $FF: aTitleSceneFadeInBrightness
      ; and the lists after it.
    wTitleFadeFrameCounter .word ? ; $7FD055

  .endvirtual

  .virtual $7FD073

    bTitleCaptionBrightness .byte ? ; $7FD073
      ; Brightness of the caption strip at the bottom of the intro
      ; (rlDrawTitleCaptionStrip), faded by rlStartFadingInTitleCaption and rlStartFadingOutTitleCaption.

  .endvirtual

  .virtual $7FD075

    bTitleScreenEdgeFade .byte ? ; $7FD075
      ; Nonzero: the screen is blanked at the top of the frame and the IRQ
      ; code (rlFadeTitleScreenTopEdge, rlDrawTitleCaptionStrip) fades the lines near the top
      ; and bottom edges in steps (aTitleScreenEdgeBrightness).

  .endvirtual

  .virtual $7FD08B

    bTitleLoadRequests .byte ? ; $7FD08B
      ; Entries of the load list rlRunTitleLoadList may start; each
      ; rlAllowTitleLoad call allows one more.
    lTitleLoadListPosition .long ? ; $7FD08C
      ; The next entry of the load list: type 0 (11 bytes) a decompression,
      ; type 2 (8 bytes) a copy (rlStartTitleLoadDecompression, rlStartTitleLoadCopy).
    aTitleSprites .dstruct structTitleSprite ; $7FD08F
      .fill 12 * size(structTitleSprite)

  .endvirtual

  .virtual $7FD8A5

    lTitleVBlankRoutine1 .long ? ; $7FD8A5
    lTitleVBlankRoutine2 .long ? ; $7FD8A8
      ; Called from the title's VBlank (rlRunTitleVBlankRoutines) when not 0, to update
      ; HDMA tables.
    bTitleCaption .byte ? ; $7FD8AB
      ; The next caption (rlShowNextTitleCaption).
    bTitleCaptionScroll .byte ? ; $7FD8AC
      ; BG1 horizontal scroll of the caption strip, from aTitleCaptionScrolls.
    aTitleScreenEdgeBrightness .fill 8 ; $7FD8AD
      ; INIDISP values for the lines near the edges (rlSetTitleEdgeBrightness).
    bTitleScreenDone .byte ? ; $7FD8B5
      ; Set when a timeline ends (rlEndTitleScreen): the title starts the
      ; opening, or after the fade out goes to the file menu.

  .endvirtual

  .virtual $7FD8B9

    bTitleScreenSkipIntro .byte ? ; $7FD8B9
      ; Set by rsOpenTitleScreenWithoutIntro, or when Start is held as the
      ; title opens: rlTitleScreenSetup goes straight to the title.
    bTitleScreenFlags .byte ? ; $7FD8BA
      ; $01 Start was pressed during the intro (once), $02 Start may end the
      ; title (rlAllowStartOnTitle), $04 skipping to the title, waiting for the
      ; decompression and APU uploads to finish, $08 set by rlTitleScreenSetup.

  .endvirtual

  ; The map's terrain and unit windows (engine/map/windows.asm) draw into two
  ; 32x32 tilemaps here, uploaded to VRAM $5400 (BG2) and $5800 (BG3).

  .virtual $7FDD4A

    aMapWindowFrameBuffer .fill $680 ; $7FDD4A
    aMapWindowTextBuffer .fill $800  ; $7FE3CA

  .endvirtual

  .virtual $7FE09E

    wBattleSceneFrame .word ? ; $7FE09E ; counted up at the end of rsBattleSceneRunFrame; the title screen counts it too

  .endvirtual

  .virtual $7FE144

    ; Each combatant's queue of moves (rlBattleAnimationQueueMove): 16 words,
    ; $FFFF free; combatant 2's from $7FE164.
    aBattleSceneMoveQueues .fill 2 * 16 * size(word) ; $7FE144

  .endvirtual

  .virtual $7FE184

    bBattleSceneRelease1 .byte ? ; $7FE184 ; release signals waiting for combatant 1 (rlBattleAnimationRunSignals)
    bBattleSceneRelease2 .byte ? ; $7FE185 ; the same for combatant 2
    .byte ?                      ; $7FE186
    bBattleSceneArenaBout  .byte ? ; $7FE187 ; bit 0 a new arena bout is wanted, 1 its rounds are being built, 2 they are built (rlBattleSceneBuildArenaBout)
    bBattleSceneArenaInput .byte ? ; $7FE188 ; bit 1: B was pressed this bout (the retreat sound has played)

  .endvirtual

  .virtual $7FE189

    bBattleSceneHitKind .byte ? ; $7FE189 ; picks the hit sound: 0-2 by the attack, 3 a fatal blow (BattleRoundFlagFatal) or a critical with that bit

  .endvirtual

  .virtual $7FE18A

    wBattleSceneLargeUploadSize   .word ? ; $7FE18A ; bytes left; 0 none (rlBattleSceneRunLargeUpload)
    lBattleSceneLargeUploadSource .long ? ; $7FE18C
    wBattleSceneLargeUploadVRAM   .word ? ; $7FE18F ; VRAM word address

  .endvirtual

  .virtual $7FE195

    bBattleSceneDamageFlash1 .byte ? ; $7FE195 ; frames left of combatant 1's damage flash
    bBattleSceneDamageFlash2 .byte ? ; $7FE196

  .endvirtual

  .virtual $7FE197

    bBattleSceneCameraXFraction .byte ? ; $7FE197
    wBattleSceneCameraX         .word ? ; $7FE198 ; BG scroll: a combatant's screen X is its X minus this
    wBattleSceneCameraY         .word ? ; $7FE19A

  .endvirtual

  .virtual $7FE1A4

    wBattleSceneCheckX   .word ? ; $7FE1A4 ; X tested by rlBattleSceneCheckOnScreen
    bBattleSceneCameraPan .byte ? ; $7FE1A6 ; signed pixels left to pan

  .endvirtual

  .virtual $7FE1A7

    ; Long pointers to the X positions the camera follows (rsBattleSceneScrollCameraRight).
    lBattleSceneCameraAttackerX .long ? ; $7FE1A7
                                .fill 3
    lBattleSceneCameraDefenderX .long ? ; $7FE1AD

  .endvirtual

  .virtual $7FE1B3

    bBattleSceneBackgroundFlags .byte ? ; $7FE1B3 ; bit 0 snowy/flag, bit 1/2/3 BG1/BG2/BG3 scroll control
      ; Every access is 8-bit (sep #$20 ... ora/and ... sta) or a 16-bit lda followed by bit.
    wBattleSceneCameraPan .word ? ; $7FE1B4
      ; Signed pixels the camera still has to pan: each frame wBattleSceneCameraX moves
      ; 1 or 2 pixels toward it (clamped to $40-$C0) and this counts toward 0.

  .endvirtual

  .virtual $7FE1C0

    bBattleSceneHP1FlashTimer .byte ? ; $7FE1C0
    bBattleSceneHP2FlashTimer .byte ? ; $7FE1C1
      ; Set to $10 when a combatant's shown HP reaches its target, then counted down
      ; once a frame; aBattleSceneHPFlashPattern picks the digits' palette meanwhile.

  .endvirtual

  .virtual $7FE33A

    aBattleSceneBrightnessTableBuffer .fill $30 ; $7FE33A ; built by rsBattleSceneBuildBrightnessTable
    aBattleSceneBrightnessTable       .fill $30 ; $7FE36A ; the INIDISP HDMA table

  .endvirtual

  .virtual $7FE441

    ; Copies within bank $7F done in VBlank (rlBattleSceneQueueCopy): length - 1
    ; ($FFFF free), source, destination.
    aBattleSceneCopyQueue .brept 8 ; $7FE441
      .word ?, ?, ?
    .endrept

  .endvirtual

  .virtual $7FE471

    wBattleSceneBGScrollScriptOffset .word ? ; $7FE471

  .endvirtual

  .virtual $7FE475

    aBattleSceneBGAnimSlots .block      ; $7FE475 (3 slots of $15 bytes: BG1, BG2, BG3)
      bFlags     .byte ? ; $7FE475
      bXFraction .byte ? ; $7FE476 ; X is 24-bit: this byte, then wX (high byte wraps 0-3)
      wX         .word ? ; $7FE477
      bYFraction .byte ? ; $7FE479 ; Y the same way (high byte wraps 0-1)
      wY         .word ? ; $7FE47A
      wXVelocity .word ? ; $7FE47C ; signed 1/256 pixels a frame, added to bXFraction as a word
      wYVelocity .word ? ; $7FE47E ; the same for Y; $8000 moves up one pixel every other frame
                 .fill 6 ; $7FE480-$7FE485
      wOffsetX   .word ? ; $7FE486
      wOffsetY   .word ? ; $7FE488
    .endblock
    aBattleSceneBG2AnimSlot .block      ; $7FE48A
      bFlags     .byte ? ; $7FE48A
      bXFraction .byte ? ; $7FE48B ; X is 24-bit: this byte, then wX (high byte wraps 0-3)
      wX         .word ? ; $7FE48C
      bYFraction .byte ? ; $7FE48E ; Y the same way (high byte wraps 0-1)
      wY         .word ? ; $7FE48F
      wXVelocity .word ? ; $7FE491 ; signed 1/256 pixels a frame, added to bXFraction as a word
      wYVelocity .word ? ; $7FE493 ; the same for Y; $8000 moves up one pixel every other frame
                 .fill 6 ; $7FE495-$7FE49A
      wOffsetX   .word ? ; $7FE49B
      wOffsetY   .word ? ; $7FE49D
    .endblock
    aBattleSceneBG3AnimSlot .block      ; $7FE49F
      bFlags     .byte ? ; $7FE49F
      bXFraction .byte ? ; $7FE4A0 ; X is 24-bit: this byte, then wX (high byte wraps 0-3)
      wX         .word ? ; $7FE4A1
      bYFraction .byte ? ; $7FE4A3 ; Y the same way (high byte wraps 0-1)
      wY         .word ? ; $7FE4A4
      wXVelocity .word ? ; $7FE4A6 ; signed 1/256 pixels a frame, added to bXFraction as a word
      wYVelocity .word ? ; $7FE4A8 ; the same for Y; $8000 moves up one pixel every other frame
                 .fill 6 ; $7FE4AA-$7FE4AF
      wOffsetX   .word ? ; $7FE4B0
      wOffsetY   .word ? ; $7FE4B2
    .endblock

  .endvirtual

  .virtual $7FE4B7

    bBattleSceneScriptWaitFlags .byte ? ; $7FE4B7 ; bit 0 set while script command 5 routine is running
    bBattleSceneScriptWaitCount .byte ? ; $7FE4B8 ; things a waiting script command still waits for; each counts it down when done
                                .fill 3 ; $7FE4B9-$7FE4BB
    wBattleSceneScriptOffset    .word ? ; $7FE4BC

  .endvirtual

  .virtual $7FE4C2

    bBattleSceneBG3Mode .byte ? ; $7FE4C2

  .endvirtual

  .virtual $7FE4CC

    bBattleSceneStep .byte ? ; $7FE4CC ; steps left: intro steps, then (bit 7) end steps

  .endvirtual

  .virtual $7FE4D5

    bBattleSceneSavedINIDISP .byte ? ; $7FE4D5

  .endvirtual

  .virtual $7FE4D6

    lBattleSceneDialoguePointer .long ? ; $7FE4D6 ; the text a message script prints

  .endvirtual

  .virtual $7FE4DD

    bBattleSceneScreenINIDISP .byte ? ; $7FE4DD
    aBattleSceneSpellWindowOAM .block ; $7FE4DE (2 slots of $1C bytes)
      bX    .byte ? ; $7FE4DE
      wY    .word ? ; $7FE4DF
      bAttr .byte ? ; $7FE4E1
    .endblock

  .endvirtual

  .virtual $7FEA4A

    wDialogueBoxHDMAYPixelPosition .word ?                ; $7FEA4A
    wDialogueBoxHDMACycleCounter .word ?                  ; $7FEA4C
    wDialogueBoxHDMAStatus .word ?                        ; $7FEA4E
      ; -1 = done
      ; other values = busy
    wDialogueBoxHDMAPositionIndicator .word ?             ; $7FEA50
      ; 0 for top box, 1 for bottom
    aDialogueBoxHDMAIndirectTableEven .fill 19 * 3 +1     ; $7FEA52
    aDialogueBoxHDMADataTableEven .fill 19 * size(word)   ; $7FEA8C
    aDialogueBoxHDMAIndirectTableOdd .fill 19 * 3 +1      ; $7FEAB2
    aDialogueBoxHDMADataTableOdd .fill 19 * size(word)    ; $7FEAEC

    ; $7FEB12

  .endvirtual

  .virtual $7FEAAA

    lMapBattleTextBoxText1 .long ? ; $7FEAAA
                           .byte ? ; $7FEAAD
    lMapBattleTextBoxText2 .long ? ; $7FEAAE

  .endvirtual

  .virtual $7FEB4A

    aUnit1DataBuffer .block
      _Personal   .structPersonalCharacterDataBuffer  ; $7FEB4A
      _Extended   .structExtendedCharacterDataBuffer  ; $7FEB66
      _ROM        .structCharacterROMDataBuffer       ; $7FEB84
      _Inventory  .structInventoryDataBuffer          ; $7FEBA6
      _Lover      .structLoverDataRAM                 ; $7FEBBA
    .bend

    aUnit2DataBuffer .block
      _Personal   .structPersonalCharacterDataBuffer  ; $7FEBD8
      _Extended   .structExtendedCharacterDataBuffer  ; $7FEBF4
      _ROM        .structCharacterROMDataBuffer       ; $7FEC12
      _Inventory  .structInventoryDataBuffer          ; $7FEC34
      _Lover      .structLoverDataRAM                 ; $7FEC48
    .bend

    ; 7fec66

  .endvirtual

  .virtual $7FEC1D

    aBattleSceneSpellWindowSlots .block ; $7FEC1D
      wFlags        .word ? ; $7FEC1D
      wX            .word ? ; $7FEC1F
      wYAnchor      .word ? ; $7FEC21
      wYFixed       .word ? ; $7FEC23
      wAttr         .word ? ; $7FEC25
                    .word ? ; $7FEC27
      wScriptOffset .word ? ; $7FEC29
    .endblock

  .endvirtual

  .virtual $7FECF4

    bBattleSceneDecompState  .byte ? ; $7FECF4 ; 1 decompress+upload, 2 upload, 3 decompress
                             .fill 3
    lBattleSceneDecompSource .long ? ; $7FECF8
    wBattleSceneDecompSize   .word ? ; $7FECFB
    wBattleSceneDecompVRAM   .word ? ; $7FECFD

  .endvirtual

  .virtual $7FECFF

    lBattleSceneScriptRoutine .long ? ; $7FECFF ; run every frame (script command 8); $FFFFFF none

  .endvirtual

  .virtual $7FED0A

    aBattleSceneBG2ScrollHDMAStep .fill $10 ; $7FED0A ; step rlBattleSceneStepBG2ScrollHDMA1 stores per slot

  .endvirtual

  .virtual $7FED4B

    ; The gauge: one number with an optional bar that counts toward a target,
    ; used for the experience bar and the level up stats
    ; (rlBattleSceneStartExperienceGauge, rlBattleSceneStartStatGauge).

    wBattleSceneGaugeValue      .word ? ; $7FED4B ; 8.8: the high byte is the number shown
    bBattleSceneGaugeMax        .byte ? ; $7FED4D ; the bar's length; $FF for 99
    wBattleSceneGaugeSpeed      .word ? ; $7FED4E ; 8.8 added a frame; 0 stopped
    wBattleSceneGaugeTarget     .word ? ; $7FED50
    bBattleSceneGaugeDigits     .byte ? ; $7FED52
    wBattleSceneGaugeOffset     .word ? ; $7FED53 ; where it is drawn in the tilemap at $7FC800
    bBattleSceneGaugeUploadSize .byte ? ; $7FED55 ; bytes of the tilemap row queued for VRAM
    wBattleSceneGaugeScale      .word ? ; $7FED56 ; the bar's pixels per point, 8.8; $FFFF no bar
    wBattleSceneGaugeAttributes .word ? ; $7FED58 ; the bar's tile attributes

  .endvirtual

  .virtual $7FED6E

    bBattleSceneWindowEffect2Flag .byte ? ; $7FED6E

  .endvirtual

  .virtual $7FEE92

    ; Faithful: the talk indicator's partners (engine/events/talk_events.asm,
    ; rlCollectUnitTalkPartners): the RAM pointers of up to 10 living units the
    ; selected unit has a talk event with.

    aTalkPartners .fill 10 * size(word)             ; $7FEE92

  .endvirtual

  .virtual $7FEEA8

    aMapMenuRAMArea .block                     ; $7FEEA8
      _Header .structRAMAreaHeader

      ; structRAMAreaEntryHeader
      .fill $0E4F
    .bend
    ; $7FFCFF

  .endvirtual

  .virtual $7FFC56

    bBattleSceneFade      .byte ? ; $7FFC56 ; low nibble brightness, $40 fading out, $80 fading
    bBattleSceneFadeDelay .byte ? ; $7FFC57 ; frames per brightness step
    bBattleSceneFadeTimer .byte ? ; $7FFC58
    wBattleSceneFlags     .word ? ; $7FFC59 ; BattleSceneFlagMelee ...

  .endvirtual

  .virtual $7FFC5D

    bBattleSceneSkillFlags .byte ? ; $7FFC5D
    bBattleSceneSkill1     .byte ? ; $7FFC5E
    bBattleSceneSkill2     .byte ? ; $7FFC5F

  .endvirtual

  .virtual $7FFC72

    ; The HUD's scroll, written in the IRQ that splits the screen above the HUD.
    bBattleSceneHUDShakeStep .byte ? ; $7FFC72 ; the next pair of aBattleSceneHUDShakeOffsets; $FF still
    bBattleSceneHUDBG2X      .byte ? ; $7FFC73
    bBattleSceneHUDBG2Y      .byte ? ; $7FFC74
    bBattleSceneHUDBG3X      .byte ? ; $7FFC75
    bBattleSceneHUDBG3Y      .byte ? ; $7FFC76

  .endvirtual

  .virtual $7FFD9A

    aBattleScenePaletteSlots .dstruct structBattleScenePaletteSlot ; $7FFD9A
                             .fill 9 * size(structBattleScenePaletteSlot)

  .endvirtual

  .virtual $7FFDFE

    wBattleScenePaletteBrighten .word ? ; $7FFDFE ; steps palette effect type 12 brightens by

  .endvirtual
