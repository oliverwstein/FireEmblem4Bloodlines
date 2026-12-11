; Chapter event conditions (engine/events/chapter_events.asm):
; Units and factions: map sprites, faction groups and hostility, deploying and placing
; units, faction slots, money, items, locations and map changes, scripted actions,
; love points, castles, AI, removing units, the event unit pointers.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionUnitsSection

      .al
      .xl


      rsChapterEventConditionCommandSetChapterEventDataPointer ; 86/911C

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000+1,b,y
          sta lR18+1
          lda $0000,b,y
          sta lR18
          jsl rlSetChapterEventDataPointer

        +
        tya
        clc
        adc #3
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandRegisterCharacterMapSprite ; 86/9133

        .al
        .autsiz
        .databank ?

        ; REGISTER_CHARACTER_MAP_SPRITE

        bcs +

          lda $0000,b,y
          jsl rlRegisterCharacterMapSprite

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandRegisterUnitgroupMapSprites ; 86/913F

        .al
        .autsiz
        .databank ?

        ; REGISTER_UNITGROUP_MAP_SPRITES

        bcs +

          lda #(`aUNITGroupPointers)<<8
          sta lR18+1
          lda #<>aUNITGroupPointers
          sta lR18
          lda $0000,b,y
          and #$00FF
          inc a
          jsl rlGetUNITGroupPointer
          sta lR18
          jsl rlLoadUNITGroupMapSprites ; rlLoadUNITGroupMapSprites

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandLoadFactionGroup ; 86/915E

        .al
        .autsiz
        .databank ?

        ; LOAD_FACTION_GROUP

        bcs +

          lda $0001,b,y
          and #$00FF
          sta wRoutineVariable1,b
          lda $0000,b,y
          and #$00FF
          jsl rlLoadFactionGroup

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetFactionGroup ; 86/9176

        .al
        .autsiz
        .databank ?

        ; SET_FACTION_GROUP

        bcs +

          lda $0001,b,y
          and #$00FF
          sta wRoutineVariable1,b
          lda $0000,b,y
          and #$00FF
          jsl rlSetFactionSlotGroupID

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetFactionHostility ; 86/918E

        .al
        .autsiz
        .databank ?

        ; SET_FACTION_HOSTILITY

        bcs +

          lda $0000,b,y
          and #$00FF
          sta wRoutineVariable1,b
          lda $0001,b,y
          jsl rlSetFactionHostility

        +
        tya
        clc
        adc #3
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandDeployUnitGroup ; 86/91A7

        .al
        .autsiz
        .databank ?

        ; DEPLOY_UNIT_GROUP

        bcs +

          stz lR19
          stz lR19+1

          lda #(`aUNITGroupPointers)<<8
          sta lR18+1
          lda #<>aUNITGroupPointers
          sta lR18

          lda $0000,b,y
          and #$00FF
          sta wDeployedUNITGroupID,b
          inc a
          jsl rlGetUNITGroupPointer
          sta lR18
          jsl rlLoadUnitGroup
        
        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandDeployUnitGroupChild ; 86/91CD

        .al
        .autsiz
        .databank ?

        ; DEPLOY_UNIT_GROUP_CHILD

        bcs +

          phb
          phb
          pla
          sta lR19+1
          tya
          clc
          adc #1
          sta lR19

          lda #(`aUNITGroupPointers)<<8
          sta lR18+1
          lda #<>aUNITGroupPointers
          sta lR18

          lda $0000,b,y
          and #$00FF
          sta wDeployedUNITGroupID,b
          inc a
          jsl rlGetUNITGroupPointer
          sta lR18
          jsl rlLoadUnitGroup

        +
        tya
        clc
        adc #6
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetUnitPosition ; 86/9200

        .al
        .autsiz
        .databank ?

        ; SET_UNIT_POSITION

        bcs _End

          phx
          lda $0003,b,y
          sta wRoutineVariable1,b

          ldx #FS_Player
          lda $0000,b,y
          jsl rlLoadAndDeployUnit
          tax
          jsl rlDeployedUnitUnsetHiddenIfAlive

          lda $0002,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlSetUnitResidingInCastle

          +
          plx

        _End
        tya
        clc
        adc #5
        tay
        rts

        .databank 0

      rsChapterEventConditionCommand51 ; 86/922F

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0003,b,y
          sta wRoutineVariable1,b

          lda $0002,b,y
          and #$00FF
          tax
          lda $0000,b,y
          jsl rlLoadAndDeployUnit
          tax
          jsl rlDeployedUnitUnsetHiddenIfAlive

          lda $0005,b,y
          and #$007F
          jsl rlSetSelectedUnitAI

          lda $0005,b,y
          bit #$0080
          beq +

            lda #UnitStateGroupLeader
            jsl rlSetSelectedUnitStates

        +
        tya
        clc
        adc #6
        tay
        rts

        .databank 0

      rsChapterEventConditionCommand52 ; 86/926A

        .al
        .autsiz
        .databank ?

        lda #0
        sta wRoutineVariable1,b

        ldx #FS_Player
        lda $0000,b,y
        jsl rlLoadAndDeployUnit
        tax
        jsl rlDeployedUnitUnsetHiddenIfAlive
        lda #0
        jsl rlSetUnitResidingInCastle
        jsl rlGetSelectedUnitLevel
        sta wRoutineVariable1,b
        lda $0002,b,y
        and #$00FF
        beq +

          sec
          sbc wRoutineVariable1,b
          beq +
          bcc +

            tax

            -
            lda #(`aDecompressionBuffer)<<8
            sta lRoutineVariable+1,b
            lda #<>aDecompressionBuffer
            sta lRoutineVariable,b
            jsl rlGetLevelUpStats
            dec x
            bne -

        +
        lda $0003,b,y
        and #$00FF
        cmp #$00FF
        beq +

          sta wRoutineVariable1,b
          jsl rlGivePlayerItemIDToSelectedUnit

        +
        lda $0004,b,y
        and #$00FF
        cmp #$00FF
        beq +

          sta wRoutineVariable1,b
          jsl rlGivePlayerItemIDToSelectedUnit

        +
        tya
        clc
        adc #5
        tay
        rts

        .databank 0

      rsEventLoadSpecifiedOrEventUnit1Pointer ; 86/92DC

        .al
        .autsiz
        .databank ?

        ; If the input in A has the highest bit set, load the pointer in
        ; wEventUnit1Pointer, else get the pointer by the CharacterID

        ; Input:
        ; A = CharacterID

        ; Output:
        ; filled wSelectedUnitDataRAMPointer
        ; CLC if successful, SEC if not

        bmi +
        
          jsl rlGetUnitRAMDataPointerByID
          bcs ++
          bra _CLC

        +
        lda wEventUnit1Pointer,b
        sta wSelectedUnitDataRAMPointer,b

        _CLC
        clc

        +
        rts

        .databank 0

      rsChapterEventConditionCommandChangeUnitsFactionslot ; 86/92EE

        .al
        .autsiz
        .databank ?

        bcs _End

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs _End

            jsl rlGetSelectedUnitStates
            bit #UnitStateFielded
            bne +

              lda $0002,b,y
              and #$00FF
              sta wRoutineVariable1
              jsl rlChangeFactionSlotOfSelectedUnit
              bra _End

            +
            jsl rlGetSelectedUnitDeploymentOffset
            tax
            lda $0002,b,y
            and #$00FF
            jsl rlChangeFactionSlotOfFieldedSelectedUnit

        _End
        tya
        clc
        adc #3
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandAddUnitMoney ; 86/9327

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            lda $0002,b,y
            sta wRoutineVariable1,b
            jsl rlAddSelectedCharacterMoney

        +
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSubtractUnitMoney ; 86/9342

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            lda $0002,b,y
            sta wRoutineVariable1,b
            jsl rlSubtractSelectedCharacterMoney

        +
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsChapterEventConditionCommand56 ; 86/935D

        .al
        .autsiz
        .databank ?

        rts

        .databank 0

      rsChapterEventConditionCommandGiveUnitPID ; 86/935E

        .al
        .autsiz
        .databank ?

        ; GIVE_UNIT_PID

        bcs +

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            lda $0002,b,y
            and #$00FF
            sta wRoutineVariable1,b
            jsl rlGiveItemToUnitCheckEncumbered

            stz wUnitRelocationDeploymentOffset,b
            lda #UNIT_RELOCATION_ITEM_POPUP
            sta wUnitRelocationType,b
            lda wRoutineVariable1,b
            sta wUnitRelocationLocationID,b

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandGiveUnitPIDEquip ; 86/9388

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            lda $0002,b,y
            and #$00FF
            sta wRoutineVariable1,b
            jsl rlGiveItemToUnitCheckEncumbered

            jsl rlGetSelectedUnitInventorySize
            jsl rlFlagEquippedInventorySlotAndGetStatBonus
            stz wUnitRelocationDeploymentOffset,b

            lda #UNIT_RELOCATION_ITEM_POPUP
            sta wUnitRelocationType,b
            lda $0002,b,y
            and #$00FF
            sta wUnitRelocationLocationID,b

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandGiveChildUnitPID ; 86/93BD

        .al
        .autsiz
        .databank ?

        bcs +
        
          lda $0000,b,y
          jsr rsEventUnifyGen2CharacterIds
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            lda $0002,b,y
            and #$00FF
            sta wRoutineVariable1,b
            jsl rlGiveItemToUnitCheckEncumbered

            stz wUnitRelocationDeploymentOffset,b
            lda #UNIT_RELOCATION_ITEM_POPUP
            sta wUnitRelocationType,b
            lda wRoutineVariable1,b
            sta wUnitRelocationLocationID,b

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSendInventoryToSupply ; 86/93EA

        .al
        .autsiz
        .databank ?

        ; SEND_INVENTORY_TO_SUPPLY

        bcs +

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs +

            -
            lda #1
            sta wSelectedInventorySlot,b
            jsl rlDumpInventorySlotIntoSupplyIfFilled
            bcs +
            bra -

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandGiveUnitPIDForced ; 86/9405

        .al
        .autsiz
        .databank ?

        ; GIVE_UNIT_PID_FORCED

        bcs _End

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs _End

            jsl rlGetSelectedUnitInventorySize
            cmp #7
            bcc +

              lda #7
              sta wSelectedInventorySlot,b
              jsl rlDumpInventorySlotIntoSupplyIfFilled
              bcs _End

            +
            lda $0002,b,y
            and #$00FF
            sta wRoutineVariable1,b
            jsl rlGiveItemToUnitCheckEncumbered

        _End
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandUpdateLocationAndMapChangeEvents ; 86/9435

        .al
        .autsiz
        .databank ?

        bcs +

          jsl rlUpdateAllLocationEvents
          jsl rlUpdateMapChangeEvents

        +
        rts

        .databank 0

      rsChapterEventConditionCommand5D ; 86/9440

        .al
        .autsiz
        .databank ?

        bcs _End

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlCheckEventFlagSet
            bcc _End

          +
          lda $0001,b,y
          sta wEventEngineParameter1,b
          lda $0003,b,y
          bit #$0080
          bne +

            and #$007F
            bra ++

            +
            ora #$FF80

          +
          sta wEventEngineParameter2,b
          lda $0004,b,y
          bit #$0080
          bne +

            and #$007F
            bra ++

            +
            ora #$FF80

          +
          sta wEventEngineParameter3,b
          lda #$0026
          jsl rlCheckEventParameters
          bcc _End

            lda $0005,b,y
            jsl rlStartChapterEventByID

        _End
        tya
        clc
        adc #7
        tay
        rts

        .databank 0

      rsChapterEventConditionCommand5E ; 86/9496

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          sta lR18
          lda $0000+1,b,y
          sta lR18+1
          jsl rlSetupScriptedBattleActionStruct

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetScriptedAction ; 86/94AA

        .al
        .autsiz
        .databank ?

        ; SET_SCRIPTED_ACTION

        bcs _End

          lda $0000,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs _End

            jsl rlGetSelectedUnitDeploymentOffset
            sta wActiveActionUnit1DeploymentOffset,b

            lda $0002,b,y
            and #$00FF
            asl a
            asl a
            asl a
            asl a
            sta wActiveActionDestinationX,b

            lda $0003,b,y
            and #$00FF
            asl a
            asl a
            asl a
            asl a
            sta wActiveActionDestinationY,b

            lda $0005,b,y
            cmp #$FFFF
            beq +

              jsl rlGetUnitRAMDataPointerByID
              bcs _End

                jsl rlGetSelectedUnitDeploymentOffset

            +
            sta wActiveActionUnit2DeploymentOffset,b

            lda $0004,b,y
            and #$00FF
            sta wActiveActionID,b
            cmp #11
            bne +

              phb
              phb
              pla
              sta lAITemp000E90+1,b
              lda $0007,b,y
              sta lAITemp000E90,b
              inc y
              inc y

            +
            lda #$FFFF
            sta wMapActionActiveFlag,b

            lda #1
            tsb bAIEngineFlags,b

        _End
        tya
        clc
        adc #7
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandModifyLovePoints ; 86/9519

        .al
        .autsiz
        .databank ?

        ; MODIFY_LOVE_POINTS

        bcs _End

          lda $0002,b,y
          jsr rsEventLoadSpecifiedOrEventUnit1Pointer
          bcs _End

            jsl rlGetSelectedUnitGenerationID
            tax

            lda $0000,b,y
            jsl rlGetUnitRAMDataPointerByID
            bcs _End

              jsl rlGetSelectedUnitLoverGenerationID
              ora #0
              bne _End

                lda $0004,b,y
                bit #$0080
                bne +

                  and #$007F
                  bra ++

                  +
                  ora #$FF80

                +
                sta wRoutineVariable1,b
                txa
                jsl rlModifyUnitsLovePoints

        _End
        tya
        clc
        adc #5
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandSetUnitInCastle ; 86/9559

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            jsl rlGetSelectedUnitDeploymentOffset
            tax
            lda $0002,b,y
            and #$00FF
            jsl rlSetUnitResidingInCastle

        +
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetLocationTakeover ; 86/9577

        .al
        .autsiz
        .databank ?

        ; SET_LOCATION_TAKEOVER

        bcs _End

          lda $0001,b,y
          and #$00FF
          jsl rlGetLocationEventDataEntry
          bcs _End

            jsl rlGetEventLocationEntryID
            sta wEventEngineParameter2

            jsl rlGetLocationFactionSlotOwner
            sta wEventEngineParameter1
            jsl rlGetFactionSlotLocationID
            cmp wEventEngineParameter2
            bne +

              lda wEventEngineParameter1
              jsl rlUnloadFactionSlot

            +
            lda $0000,b,y
            and #$00FF
            jsl rlSetLocationFactionSlotOwner
            jsl rlUnsetCastleGuarded
            jsl rlHandleEventLocationModification
            phy
            jsl rlRedrawVisibleMapTilemap
            ply

        _End
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandDeleteFactionsAI ; 86/95C2

        .al
        .autsiz
        .databank ?

        ; DELETE_FACTIONS_AI

        bcs +

          lda $0001,b,y
          and #$00FF
          sta wRoutineVariable1,b
          lda $0000,b,y
          and #$00FF
          jsl rlDeleteFactionsUnitsOfAISetting

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandReviveFactionsAI ; 86/95DA

        .al
        .autsiz
        .databank ?

        ; REVIVE_FACTIONS_AI

        bcs +
        
          lda $0001,b,y
          and #$00FF
          sta wRoutineVariable1,b
          lda $0000,b,y
          and #$00FF
          jsl rlReviveFactionsUnitsOfAISetting

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandRemoveUnit ; 86/95F2

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            jsl rlUndeployUnit
            jsl rlDeleteUnit

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandUndeployUnit ; 86/9608

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            jsl rlUndeployUnit

        +
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetEventUnitPointers ; 86/961A

        .al
        .autsiz
        .databank ?

        bcs _End

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlFindCharacterByGenerationID
            bcs _End

              lda wSelectedUnitDataRAMPointer,b
              sta wEventUnit1Pointer,b

          +
          inc y
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq _End

            jsl rlFindCharacterByGenerationID
            bcs _End

              lda wSelectedUnitDataRAMPointer,b
              sta wEventUnit2Pointer,b
        
        _End
        inc y
        rts

        .databank 0

    .endsection ChapterEventConditionUnitsSection
