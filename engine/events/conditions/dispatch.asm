; Chapter event conditions (engine/events/chapter_events.asm):
; The condition command table (aChapterEventConditionCommands), evaluating a condition
; (rsEvaluateEventCondition), and the parameter tests the trigger checks share:
; fights, interactions, talks, Generation 2 characters.
; The groups follow each other in bank $86 in the order of engine/events/conditions/
; in build.asm.


    .section ChapterEventConditionDispatchSection

      .al
      .xl


      aChapterEventConditionCommands ; 86/83FA

        .word <>rsChapterEventConditionCommand00
        .word <>rsChapterEventConditionCommandStartPlayerPhase
        .word <>rsChapterEventConditionCommandCheckSeizingCastle
        .word <>rsChapterEventConditionCommandCheckVillageDestroyed
        .word <>rsChapterEventConditionCommandCheckTalk
        .word <>rsChapterEventConditionCommandCheckEnteringHomeCastle
        .word <>rsChapterEventConditionCommand06
        .word <>rsChapterEventConditionCommandCheckEnteringCastleMenu
        .word <>rsChapterEventConditionCommand08
        .word <>rsChapterEventConditionCommand09
        .word <>rsChapterEventConditionCommandVisitVillage
        .word <>rsChapterEventConditionCommandCheckUnitInArea
        .word <>rsChapterEventConditionCommandCheckUnitsWithinDistance
        .word <>rsChapterEventConditionCommandCheckUnitsFighting
        .word <>rsChapterEventConditionCommandCheckUnitsFighting1to2range
        .word <>rsChapterEventConditionCommandCheckUnitDied
        .word <>rsChapterEventConditionCommandCheckFellInLove
        .word <>rsChapterEventConditionCommand11
        .word <>rsChapterEventConditionCommand12
        .word <>rsChapterEventConditionCommandCheckChildEnteringHomeCastle
        .word <>rsChapterEventConditionCommandCheckChildEnteringCastleMenu
        .word <>rsChapterEventConditionCommand15
        .word <>rsChapterEventConditionCommandCheckChildTalk
        .word <>rsChapterEventConditionCommandCheckChildUnitDied
        .word <>rsChapterEventConditionCommandCheckChildFellInLove
        .word <>rsChapterEventConditionCommandCheckChildUnitsFighting
        .word <>rsChapterEventConditionCommandCheckUnitDiedTo
        .word <>rsChapterEventConditionCommandCheckChildUnitDiedTo
        .word <>rsChapterEventConditionCommandRescueCivilian
        .word <>rsChapterEventConditionCommandCheckPlayerUncapturedIfSeizing
        .word <>rsChapterEventConditionCommandCheckWonInArena
        .word <>rsChapterEventConditionCommandCheckSpecialCrit
        .word <>rsChapterEventConditionCommandBreak
        .word <>rsChapterEventConditionCommandCheckTurnPhaseAIActor
        .word <>rsChapterEventConditionCommandSkipIfStartPlayerPhase
        .word <>rsChapterEventConditionCommand23
        .word <>rsChapterEventConditionCommand24
        .word <>rsChapterEventConditionCommandBreak ; $25
        .word <>rsChapterEventConditionCommandRunASM
        .word <>rsChapterEventConditionCommandSetFlag
        .word <>rsChapterEventConditionCommandUnsetFlag
        .word <>rsChapterEventConditionCommandCheckFlagSet
        .word <>rsChapterEventConditionCommandCheckFlagUnset
        .word <>rsChapterEventConditionCommandJump
        .word <>rsChapterEventConditionCommandCheckAllFlagsInListSet
        .word <>rsChapterEventConditionCommandCheckFlagInListSet
        .word <>rsChapterEventConditionCommandBreak ; $2E
        .word <>rsEventFindStateCheckBreak ; $2F: unused; scans to the next state break
        .word <>rsChapterEventConditionCommandEvent
        .word <>rsChapterEventConditionCommandSetBattleOrDeathQuote
        .word <>rsChapterEventConditionCommandSetPrecombatDialogue
        .word <>rsChapterEventConditionCommandRemoveCurrentChapterStruct
        .word <>rsChapterEventConditionCommandRemoveChapterStruct
        .word <>rsChapterEventConditionCommand35
        .word <>rsChapterEventConditionCommandSetPermanentFlag
        .word <>rsChapterEventConditionCommandUnsetPermanentFlag
        .word <>rsChapterEventConditionCommandCheckPermanentFlagSet
        .word <>rsChapterEventConditionCommandCheckPermanentFlagUnset
        .word <>rsChapterEventConditionCommandCheckAllPermanentFlagsInListSet
        .word <>rsChapterEventConditionCommandSetChapterEventCounter
        .word <>rsChapterEventConditionCommandAddChapterEventCounter
        .word <>rsChapterEventConditionCommandIncrementChapterEventCounter
        .word <>rsChapterEventConditionCommandDecrementChapterEventCounter
        .word <>rsChapterEventConditionCommandCheckChapterEventCounterEqual
        .word <>rsChapterEventConditionCommandCheckChapterEventCounterNotEqual
        .word <>rsChapterEventConditionCommandCheckIfInHomeCastle
        .word <>rsChapterEventConditionCommandCheckItemUnobtained
        .word <>rsChapterEventConditionCommandCheckNoCastleDestroyed
        .word <>rsChapterEventConditionCommandCheckEveryoneInFactionDead
        .word <>rsChapterEventConditionCommandCheckUnitsMarried
        .word <>rsChapterEventConditionCommandCheckUnitAlive
        .word <>rsChapterEventConditionCommandCheckFathersChildAlive
        .word <>rsChapterEventConditionCommandSetChapterEventDataPointer
        .word <>rsChapterEventConditionCommandRegisterCharacterMapSprite
        .word <>rsChapterEventConditionCommandRegisterUnitgroupMapSprites
        .word <>rsChapterEventConditionCommandLoadFactionGroup
        .word <>rsChapterEventConditionCommandSetFactionGroup
        .word <>rsChapterEventConditionCommandSetFactionHostility
        .word <>rsChapterEventConditionCommandDeployUnitGroup
        .word <>rsChapterEventConditionCommandDeployUnitGroupChild
        .word <>rsChapterEventConditionCommandSetUnitPosition
        .word <>rsChapterEventConditionCommand51
        .word <>rsChapterEventConditionCommand52
        .word <>rsChapterEventConditionCommandChangeUnitsFactionslot
        .word <>rsChapterEventConditionCommandAddUnitMoney
        .word <>rsChapterEventConditionCommandSubtractUnitMoney
        .word <>rsChapterEventConditionCommand56
        .word <>rsChapterEventConditionCommandGiveUnitPID
        .word <>rsChapterEventConditionCommandGiveUnitPIDEquip
        .word <>rsChapterEventConditionCommandGiveChildUnitPID
        .word <>rsChapterEventConditionCommandSendInventoryToSupply
        .word <>rsChapterEventConditionCommandGiveUnitPIDForced
        .word <>rsChapterEventConditionCommandUpdateLocationAndMapChangeEvents
        .word <>rsChapterEventConditionCommand5D
        .word <>rsChapterEventConditionCommand5E
        .word <>rsChapterEventConditionCommandSetScriptedAction
        .word <>rsChapterEventConditionCommandModifyLovePoints
        .word <>rsChapterEventConditionCommandSetUnitInCastle
        .word <>rsChapterEventConditionCommandSetLocationTakeover
        .word <>rsChapterEventConditionCommandDeleteFactionsAI
        .word <>rsChapterEventConditionCommandReviveFactionsAI
        .word <>rsChapterEventConditionCommandRemoveUnit
        .word <>rsChapterEventConditionCommandUndeployUnit
        .word <>rsChapterEventConditionCommandSetEventUnitPointers
        .word <>rsChapterEventConditionCommandSetTalkTarget
        .word <>rsChapterEventConditionCommandSetTalkTargetIfUnmarried
        .word <>rsChapterEventConditionCommandSetChildTalkTarget
        .word <>rsChapterEventConditionCommandSetTalkTargetIfMarried
        .word <>rsChapterEventConditionCommandSetTalkTargetIfChildrenMarried
        .word <>rsChapterEventConditionCommandAddCastleMoney
        .word <>rsChapterEventConditionCommandCloseVillage
        .word <>rsChapterEventConditionCommandOpenVillage
        .word <>rsChapterEventConditionCommandAddUnitStat
        .word <>rsChapterEventConditionCommandRemoveAreaRestriction
        .word <>rsChapterEventConditionCommandSetAreaRestriction
        .word <>rsChapterEventConditionCommandStartCombatAnimation
        .word <>rsChapterEventConditionCommandCombatantsStayOnMap
        .word <>rsChapterEventConditionCommandSetUnitStatus
        .word <>rsChapterEventConditionCommandReplaceUnit
        .word <>rsChapterEventConditionCommandClearTalkIfOneMarried
        .word <>rsChapterEventConditionCommandSaveChapterTurncount

      rsChapterEventConditionCommand00 ; 86/84EC

        .al
        .autsiz
        .databank ?

        ; EC_NOP_00

        rts

        .databank 0

      rsEvaluateEventCondition ; 86/84ED

        .al
        .autsiz
        .databank ?

        ; The shared evaluator for action conditions (opcodes $01-$1F). Input: A = the action
        ; number the condition waits for, Y = its flag byte, wEventCommandLength = the
        ; condition's size, lEventPointer = its parameter test. Carry set = skip mode.
        ; The flag byte: $FF always; bit 7 clear = once (skip if the flag is set, set it on a
        ; match); bit 7 set = the flag (low 7 bits) must be set, and a match clears it (no
        ; chapter uses this form). On a match the flag is updated before the body (the one
        ; command after the condition) runs, then rsEventFindConditionBreak skips to the
        ; next BREAK_ACTION_EVENT_CHECKS, so the first match before a break wins. On a miss
        ; the body is skipped.

        bcs _AdjustScriptOffset

        sep #$20
        cmp bEventActionIdentifier,b
        rep #$20
        bne _SkipEvent

          ; Check if event always works
          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq _CheckEvent

            bit #$0080
            bne +

              jsl rlCheckEventFlagSet
              bcs _SkipEvent
              bra _CheckEvent

            +
            and #$007F
            jsl rlCheckEventFlagSet
            bcc _SkipEvent

          _CheckEvent
          jsr _RunEventCheck
          bcc _SkipEvent

          ; Requirements fulfilled

          lda $0000,b,y
          and #$00FF
          cmp #$00FF
          beq _RunEvent

            bit #$0080
            bne +

              jsl rlSetEventFlag
              bra _RunEvent

            +
            and #$007F
            jsl rlUnsetEventFlag
          
          _RunEvent
          jsr _AdjustScriptOffset

          lda $0000,b,y
          jsr rsRunEventConditionCommand
          jml rsEventFindConditionBreak

        _SkipEvent
        jsr _AdjustScriptOffset

        lda $0000,b,y
        jsr rsTrySkipEventConditionCommand
        bra +
        
        _AdjustScriptOffset
        tya
        clc
        adc wEventCommandLength,b
        tay

        +
        rts

        _RunEventCheck
        jmp (lEventPointer)

      rsEventConditionCheck1Param ; 86/855D

        .al
        .autsiz
        .databank ?

        ; Sets up 1-parameter (3-byte) event condition check

        php
        ldx #3
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest1Param
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest1Param ; 86/856F

        .al
        .autsiz
        .databank ?

        ; Reads 1 parameter word and calls rsEventCheck1Parameter

        lda $0001,b,y
        sta wEventEngineParameter1,b
        jsr rsEventCheck1Parameter
        rts

        .databank 0

      rsEventConditionCheck2Params ; 86/8579

        .al
        .autsiz
        .databank ?

        ; Sets up 2-parameter (5-byte) event condition check

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest2Params
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest2Params ; 86/858B

        .al
        .autsiz
        .databank ?

        ; Reads 2 parameter words and calls rsEventCheck2Parameters

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventCheck2Parameters
        rts

        .databank 0

      rsEventConditionCheck3Params ; 86/859B

        .al
        .autsiz
        .databank ?

        ; Sets up 3-parameter (7-byte) event condition check

        php
        ldx #7
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest3Params
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest3Params ; 86/85AD

        .al
        .autsiz
        .databank ?

        ; Reads 3 parameter words and calls rsEventCheck4Parameters

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        jsr rsEventCheck4Parameters
        rts

        .databank 0

      rsEventCheckUnitsFighting ; 86/85C3

        .al
        .autsiz
        .databank ?

        php
        ldx #9
        stx wEventCommandLength,b
        ldx #<>rsEventCheckUnitsFightingCallback
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckUnitsFightingCallback ; 86/85D5

        .al
        .autsiz
        .databank ?

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        lda $0007,b,y
        sta wEventEngineParameter4,b
        jsr rsEventCheckUnitsFightingCallbackEffect
        rts

        .databank 0

      rsEventCheckUnitsFightingCallbackEffect ; 86/85F1

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1
          bne _CheckReverse

        +
        lda wEventEngineParameter2
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2
          bne _CheckReverse

        +
        lda wEventEngineParameter3
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter3
          bne _CheckReverse

        +
        lda wEventEngineParameter4
        bmi +

          lda wEventEngineArgument4,b
          cmp wEventEngineParameter4
          bne _CheckReverse

        +
        sec
        rts

        _CheckReverse
        lda wEventEngineParameter3
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter3
          bne _CLC

        +
        lda wEventEngineParameter4
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter4
          bne _CLC

        +
        lda wEventEngineParameter1
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter1
          bne _CLC

        +
        lda wEventEngineParameter2
        bmi +

          lda wEventEngineArgument4,b
          cmp wEventEngineParameter2
          bne _CLC

        +
        sec
        rts

        _CLC
        clc
        rts

        .databank 0

      rsEventCheckInteraction ; 86/866F

        .al
        .autsiz
        .databank ?

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventCheckInteractionCallback
        stx lEventPointer,b
        plp

        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckInteractionCallback ; 86/8681

        .al
        .autsiz
        .databank ?

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventCheck2Parameters
        bcc +

          ; >>> Comment is for seizing castles <<<<
          ; This doesnt quite work. It expects wEventEngineArgument1 to have
          ; the seizing units CharacterID but it has the FactionSlot instead
          ; So it fails to grab the RAM pointer and writes 0 to wEventUnit1Pointer

          ldx wSelectedUnitDataRAMPointer,b
          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventCheckTalk ; 86/86A7

        .al
        .autsiz
        .databank ?

        php
        ldx #7
        stx wEventCommandLength,b
        ldx #<>rsEventCheckTalkCallback
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckTalkCallback ; 86/86B9

        .al
        .autsiz
        .databank ?

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        jsr rsEventCheck3Parameters
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          lda wEventEngineArgument2,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit2Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventConditionCheck1Gen2Char ; 86/86F2

        .al
        .autsiz
        .databank ?

        ; Sets up 1-Gen2-character-ID (3-byte) event condition check

        php
        ldx #3
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest1Gen2Char
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest1Gen2Char ; 86/8704

        .al
        .autsiz
        .databank ?

        ; Unifies Gen2 character ID and calls rsEventEngineCheckGen2CharacterIDParameter

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        jsr rsEventEngineCheckGen2CharacterIDParameter
        rts

        .databank 0

      rsEventConditionCheck2Gen2Chars ; 86/8717

        .al
        .autsiz
        .databank ?

        ; Sets up 2-Gen2-character-ID (5-byte) event condition check

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest2Gen2Chars
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest2Gen2Chars ; 86/8729

        .al
        .autsiz
        .databank ?

        ; Unifies 2 Gen2 character IDs and calls rsEventEngineCheck2Gen2CharacterIDParameters

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda wEventEngineArgument2,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID2,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventEngineCheck2Gen2CharacterIDParameters
        rts

        .databank 0

      rsEventConditionCheck4ParamsGen2 ; 86/874B

        .al
        .autsiz
        .databank ?

        ; Sets up 4-parameter (9-byte) event condition check with Gen2 character ID unification

        php
        ldx #9
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest4ParamsGen2
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest4ParamsGen2 ; 86/875D

        .al
        .autsiz
        .databank ?

        ; Unifies Arg2/Arg4 Gen2 character IDs, reads 4 params, and calls rsEventConditionMatch4ParamsSymmetric

        lda wEventEngineArgument2,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda wEventEngineArgument4,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID2,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        lda $0005,b,y
        sta wEventEngineParameter3,b
        lda $0007,b,y
        sta wEventEngineParameter4,b
        jsr rsEventConditionMatch4ParamsSymmetric
        rts

        .databank 0

      rsEventConditionCheck2ParamsGen2SetUnit1 ; 86/878B

        .al
        .autsiz
        .databank ?

        ; Sets up 2-parameter (5-byte) Gen2-unified check that also sets wEventUnit1Pointer

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest2ParamsGen2SetUnit1
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest2ParamsGen2SetUnit1 ; 86/879D

        .al
        .autsiz
        .databank ?

        ; Runs rsEventEngineCheckGen2CharacterIDParameterAdditional and sets wEventUnit1Pointer on match

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventEngineCheckGen2CharacterIDParameterAdditional
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventConditionCheck2Gen2CharsSetUnit1 ; 86/87CC

        .al
        .autsiz
        .databank ?

        ; Sets up 2-Gen2-character-ID (5-byte) check that also sets wEventUnit1Pointer

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest2Gen2CharsSetUnit1
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest2Gen2CharsSetUnit1 ; 86/87DE

        .al
        .autsiz
        .databank ?

        ; Runs rsEventEngineCheck2Gen2CharacterIDParameters and sets wEventUnit1Pointer on match

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda wEventEngineArgument2,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID2,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventEngineCheck2Gen2CharacterIDParameters
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventConditionCheck2ParamsGen2SetBothUnits ; 86/8816

        .al
        .autsiz
        .databank ?

        ; Sets up 2-parameter (5-byte) Gen2-unified check that sets wEventUnit1Pointer and wEventUnit2Pointer

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventConditionTest2ParamsGen2SetBothUnits
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventConditionTest2ParamsGen2SetBothUnits ; 86/8828

        .al
        .autsiz
        .databank ?

        ; Runs rsEventEngineCheckGen2CharacterIDParameterAdditional and sets both event unit pointers on match

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda $0001,b,y
        sta wEventEngineParameter1,b
        lda $0003,b,y
        sta wEventEngineParameter2,b
        jsr rsEventEngineCheckGen2CharacterIDParameterAdditional
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          lda wEventEngineArgument2,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit2Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventCheckChildTalk ; 86/8864

        .al
        .autsiz
        .databank ?

        php
        ldx #5
        stx wEventCommandLength,b
        ldx #<>rsEventCheckChildTalkCallback
        stx lEventPointer,b
        plp
        jml rsEvaluateEventCondition

        .databank 0

      rsEventCheckChildTalkCallback ; 86/8876

        .al
        .autsiz
        .databank ?

        lda wEventEngineArgument1,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID1,b

        lda wEventEngineArgument2,b
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineGen2CharacterID2,b

        lda $0001,b,y
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineParameter1,b

        lda $0003,b,y
        jsr rsEventUnifyGen2CharacterIds
        sta wEventEngineParameter2,b

        jsr rsEventEngineCheck2Gen2CharacterIDParameters
        bcc +

          ldx wSelectedUnitDataRAMPointer,b

          lda wEventEngineArgument1,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit1Pointer,b

          lda wEventEngineArgument2,b
          jsl rlGetUnitRAMDataPointerByID
          lda wSelectedUnitDataRAMPointer,b
          sta wEventUnit2Pointer,b

          stx wSelectedUnitDataRAMPointer,b
          sec

        +
        rts

        .databank 0

      rsEventEngineCheckGen2CharacterIDParameter ; 86/88C1

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineGen2CharacterID1,b
          cmp wEventEngineParameter1,b
          bne ++

        +
        sec
        rts

        +
        clc
        rts

        .databank 0

      rsEventEngineCheckGen2CharacterIDParameterAdditional ; 86/88D2

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineGen2CharacterID1,b
          cmp wEventEngineParameter1,b
          bne _CLC

        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineArgument2,b
          cmp wEventEngineParameter2,b
          bne _CLC

        +
        sec
        rts

        _CLC
        clc
        rts

        .databank 0

      rsEventEngineCheck2Gen2CharacterIDParameters ; 86/88F0

        .al
        .autsiz
        .databank ?

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineGen2CharacterID1,b
          cmp wEventEngineParameter1,b
          bne _CLC

        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineGen2CharacterID2,b
          cmp wEventEngineParameter2,b
          bne _CLC

        +
        sec
        rts

        _CLC
        clc
        rts

        .databank 0

      rsEventConditionMatch4ParamsSymmetric ; 86/890E

        .al
        .autsiz
        .databank ?

        ; Checks 4 parameters against Arg1/Gen2Char1/Arg3/Gen2Char2 in either order

        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter1,b
          bne _8944

        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineGen2CharacterID1,b
          cmp wEventEngineParameter2,b
          bne _8944

        +
        lda wEventEngineParameter3,b
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter3,b
          bne _8944

        +
        lda wEventEngineParameter4,b
        bmi +

          lda wEventEngineGen2CharacterID2,b
          cmp wEventEngineParameter4,b
          bne _8944

        +
        sec
        rts

        _8944
        lda wEventEngineParameter3,b
        bmi +

          lda wEventEngineArgument1,b
          cmp wEventEngineParameter3,b
          bne _CLC

        +
        lda wEventEngineParameter4,b
        bmi +

          lda wEventEngineGen2CharacterID1,b
          cmp wEventEngineParameter4,b
          bne _CLC

        +
        lda wEventEngineParameter1,b
        bmi +

          lda wEventEngineArgument3,b
          cmp wEventEngineParameter1,b
          bne _CLC

        +
        lda wEventEngineParameter2,b
        bmi +

          lda wEventEngineGen2CharacterID2,b
          cmp wEventEngineParameter2,b
          bne _CLC

        +
        sec
        rts
        
        _CLC
        clc
        rts

        .databank 0

    .endsection ChapterEventConditionDispatchSection
