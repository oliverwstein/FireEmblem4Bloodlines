; The chapter event engine. The chapter event RAM data, the event flags and
; counters, running chapter opening and map events, and the event conditions
; (the dispatcher, rlRunChapterEventConditions and aChapterEventConditionCommands,
; and the condition commands) are in engine/events/conditions/, one file per
; group, placed one after another in bank $86. Here: the engine's version
; string, which opens bank $86 (the opening logo's game states that follow it
; are in engine/title/opening_logo.asm), and the arena's exit event and the
; scripted battle setup (rlHandleArenaExitEvent, rlSetupScriptedBattleActionStruct).
;
; The rest of the event engine: chapter_state.asm (starting a chapter's events,
; map changes, area restrictions, the saved turn count), event_script_engine.asm
; (the event script interpreter), commands/ (the event script commands, one file
; per group), event_commands.asm (their helpers in other banks) and
; event_command_procs.asm (the procs those commands start).


    .section EventEngineSection

      .al
      .xl

      aEventEngineVersion ; 86/8000

        .enc "screen"
        .text "VER 960402 2000"
        .byte 0

    .endsection EventEngineSection



    .section HandleArenaExitEventSection

      .al
      .xl

      rlHandleArenaExitEvent ; 84/B57A

        .al
        .autsiz
        .databank ?

        ; Ends an arena fight for the selected unit: clears wChapterFlags $10 (the next fight
        ; builds a new opponent and rolls skills again), frees the opponent at $2100 and clears
        ; the unit's Miracle. A loss (DeploymentStateDefeated, set with 1 HP by
        ; rlActionStructHandleArenaDefeat) only clears the defeat; carry clear, A = 0.
        ; A win (ObtainedArenaMoney set) heals the unit to its max HP and announces event
        ; action $1C (character, location, opponent); carry set, A = the prize.
        ; A yield: carry set, A = 0, HP left as it is.

        phb
        php
        phk
        plb
        phx
        ldx wRoutineVariable1,b
        phx

        lda #$0010
        trb wChapterFlags,b

        ldx wSelectedUnitDataRAMPointer,b
        lda #$2100
        sta wSelectedUnitDataRAMPointer,b
        jsl rlGetSelectedUnitCharacterID
        sta wRoutineVariable1,b
        jsl rlClearSelectedUnitRAMAreaData
        stx wSelectedUnitDataRAMPointer,b

        lda #UnitStateMiracleActive
        jsl rlUnsetSelectedUnitStates
        jsl rlGetSelectedUnitDeploymentOffset
        tax
        lda aDeploymentTable._StateBuffer,x
        bit #DeploymentStateDefeated
        bne _B5FB

          lda aActionStructUnit1.ObtainedArenaMoney
          beq _B5EE

            jsl rlGetSelectedUnitMaxHP
            jsl rlSetSelectedUnitCurrentHP

            lda #$001C
            sta bEventActionIdentifier,b
            jsl rlGetSelectedUnitCharacterID
            sta wEventEngineArgument1,b
            jsl rlGetEventLocationEntryID
            sta wEventEngineArgument2,b
            lda wRoutineVariable1,b
            sta wEventEngineArgument3,b
            jsl rlGetAndRunChapterMapEventConditions

            lda aActionStructUnit1.ObtainedArenaMoney

            plx
            stx wRoutineVariable1,b
            plx
            plp
            plb
            sec

            -
            rtl

          _B5EE
          lda #0

          plx
          stx wRoutineVariable1,b
          plx
          plp
          plb
          sec
          bra -

        _B5FB
        and #~DeploymentStateDefeated
        sta aDeploymentTable._StateBuffer,x
        sta aDeploymentTable._State,x
        lda #0

        plx
        stx wRoutineVariable1,b
        plx
        plp
        plb
        clc
        bra -

        .databank 0

      rlSetupScriptedBattleActionStruct ; 84/B613

        .al
        .autsiz
        .databank ?

        ; Populates action structs, death quotes, and scripted battle rounds from lR18

        phb
        php
        phk
        plb
        phy
        ldy lR18
        sep #$20
        lda lR18+2
        pha
        rep #$20
        plb

        lda $0000,b,y
        jsl rlGetUnitRAMDataPointerByID
        bcs _End

          jsl rlGetSelectedUnitDeploymentOffset
          sta wR0

          lda $0002,b,y
          and #$00FF
          sta wSelectedInventorySlot,b

          lda $0004,b,y
          jsl rlGetUnitRAMDataPointerByID
          bcs _End

            jsl rlGetSelectedUnitDeploymentOffset
            sta wR1

            lda lR18
            clc
            adc #$000D
            sta lR18

            lda lR18
            pha
            lda lR18+1
            pha

            jsl rlActionStructGetBattleStats

            sep #$20
            lda $000D,b,y
            and #$01
            ora wBattleStatus
            sta wBattleStatus
            rep #$20

            lda $0007,b,y
            sta lR18
            lda $0007+1,b,y
            sta lR18+1
            lda #0
            jsl rlSetBattleDeathQuotes

            lda $000A,b,y
            sta lR18
            lda $000A+1,b,y
            sta lR18+1
            lda #1
            jsl rlSetBattleDeathQuotes

            pla
            sta lR18+1
            pla
            sta lR18

            sep #$20
            lda #0
            sta wBattleType
            rep #$20

            jsl rlActionStructBuildScriptedBattleRounds

        _End
        ply
        plp
        plb
        rtl

        .databank 0

        ; 84/B6A6

    .endsection HandleArenaExitEventSection
