; Chapter event conditions (engine/events/chapter_events.asm):
; Castle money, villages, unit stats, area restrictions, combat animations, unit
; status, replacing a unit, clearing talks, and saving the turn count.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionMiscSection

      .al
      .xl


      rsChapterEventConditionCommandAddCastleMoney ; 86/980B

        .al
        .autsiz
        .databank ?

        ; ADD_CASTLE_MONEY

        bcs +

          lda #0
          jsl rlAddCastleMoneyToAllUnitsInFaction

        +
        rts

        .databank 0

      rsChapterEventConditionCommandCloseVillage ; 86/9815

        .al
        .autsiz
        .databank ?

        ; CLOSE_VILLAGE

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlGetLocationEventDataEntry
          jsl rlGetEventLocationEntryType
          cmp #LocationTypeVillage
          bne +

            jsl rlSetVillageClosed

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandOpenVillage ; 86/9830

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlGetLocationEventDataEntry
          jsl rlGetEventLocationEntryType
          cmp #LocationTypeVillage
          bne +

            jsl rlSetVillageOpen
            lda #10
            jsl rlPlaySoundEffect2

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandAddUnitStat ; 86/9852

        .al
        .autsiz
        .databank ?

        ; ADD_UNIT_STAT

        bcs _End

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq +

            jsl rlGetUnitRAMDataPointerByID
            bcs _End
            bra ++

            +
            lda wEventUnit1Pointer,b
            sta wSelectedUnitDataRAMPointer,b

          +
          lda $0001,b,y
          and #$00FF
          sta wRoutineVariable1,b
          asl a
          tax
          lda $0002,b,y
          and #$00FF
          jsl rlAddSelectedUnitStat
          sta aActionStructUnit1.LevelUpData.HPGain,x 

        _End
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandRemoveAreaRestriction ; 86/988A

        .al
        .autsiz
        .databank ?

        ; REMOVE_AREA_RESTRICTION

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlSetAreaRestrictionBit

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSetAreaRestriction ; 86/9898

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          and #$00FF
          jsl rlClearAreaRestrictionBit

        +
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandStartCombatAnimation ; 86/98A6

        .al
        .autsiz
        .databank ?

        ; START_COMBAT_ANIMATION

        bcs +

          jsl rlStartCombatAnimation

        +
        rts

        .databank 0

      rsChapterEventConditionCommandCombatantsStayOnMap ; 86/98AD

        .al
        .autsiz
        .databank ?

        ; COMBATANTS_STAY_ON_MAP

        bcs +

          lda aActionStructUnit1.TriggerableSkills
          ora #CombatSkillFlagStayOnMap
          sta aActionStructUnit1.TriggerableSkills

          lda aActionStructUnit2.TriggerableSkills
          ora #CombatSkillFlagStayOnMap
          sta aActionStructUnit2.TriggerableSkills

        +
        rts

        .databank 0

      rsChapterEventConditionCommandSetUnitStatus ; 86/98C6

        .al
        .autsiz
        .databank ?

        bcs +

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs +

            lda $0002,b,y
            and #$00FF
            jsl rlSetSelectedUnitStatus
            lda $0003,b,y
            and #$00FF
            jsl rlSetSelectedUnitStatusDuration

        +
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandReplaceUnit ; 86/98EC

        .al
        .autsiz
        .databank ?

        ; REPLACE_UNIT

        bcs _End

          lda $0000,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs _End

            jsl rlGetSelectedUnitFactionSlot
            sta wR0

            lda wSelectedUnitDataRAMPointer,b
            pha

            ldx wSelectedUnitDataRAMPointer,b
            lda $7E0001+1,x
            sta lR19+1
            lda $7E0001,x
            sta lR19
            lda $0002,b,y
            jsl rlLoadUnit

            ldx wSelectedUnitDataRAMPointer,b
            lda $7E0001+1,x
            sta lR20+1
            lda $7E0001,x
            sta lR20

            lda lR19+1
            sta $7E0001+1,x
            lda lR19
            sta $7E0001,x
            jsl rlGetSelectedUnitDeploymentOffset
            tax
            lda wSelectedUnitDataRAMPointer,b
            sta aDeploymentTable._UnitRAMPointer,x
            lda #Factionless
            jsl rlSetSelectedUnitFaction

            lda wR0
            jsl rlAssignUnitToFactionSlot

            plx
            stx wSelectedUnitDataRAMPointer,b

            lda lR20+1
            sta $7E0001+1,x
            lda lR20
            sta $7E0001,x
            lda wR0
            jsl rlSetSelectedUnitFaction
            jsl rlUndeployUnit
            jsl rlDeleteUnit
        
        _End
        tya
        clc
        adc #4
        tay
        rts

        .databank 0

      rsChapterEventConditionCommandClearTalkIfOneMarried ; 86/9970

        .al
        .autsiz
        .databank ?

        ; CLEAR_TALK_IF_ONE_MARRIED

        bcs _Skip

          lda wSelectedUnitDataRAMPointer,b
          pha

          phb
          phy
          lda $0000,b,y
          tax

          sep #$20
          lda $0000+2,b,y
          pha
          rep #$20
          plb

            _Loop
            lda $0000,b,x
            bmi _End

            lda $0001,b,x
            and #$00FF
            jsl rlGetUnitRAMDataPointerByID
            bcs _Next

              jsl rlGetSelectedUnitLoverGenerationID
              ora #0
              bne +

                ldy wSelectedUnitDataRAMPointer,b
                lda $0000,b,x
                and #$00FF
                jsl rlGetUnitRAMDataPointerByID
                bcs _Next

                  jsl rlGetSelectedUnitLoverGenerationID
                  ora #0
                  beq _Next

              sty wSelectedUnitDataRAMPointer,b

              +
              lda #0
              jsl rlSetSelectedUnitTalkTarget

            _Next
            inc x
            inc x
            bra _Loop

          _End
          ply
          plb
          pla
          sta wSelectedUnitDataRAMPointer,b
        
        _Skip
        inc y
        inc y
        inc y
        rts

        .databank 0

      rsChapterEventConditionCommandSaveChapterTurncount ; 86/99CF

        .al
        .autsiz
        .databank ?

        ; SAVE_CHAPTER_TURNCOUNT

        bcs +

          jsl rlSaveChapterTurncount

        +
        rts

        .databank 0

    .endsection ChapterEventConditionMiscSection
