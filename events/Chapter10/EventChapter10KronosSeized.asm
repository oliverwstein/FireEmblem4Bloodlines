
  aEventChapter10KronosSeized ; 8D/8874

    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    PLAY_SONG $77
    YIELD

    TEST_FLAG_IN_CHAPTER_SET Chapter10, FlagChapter10_RhodosSeizedCheck
    JUMP_FALSE _RhodosNotSeized

      DIALOGUE_WITH_BG dialogueChapter10KronosSeized, DIALOGUE_BG_HALLWAY, CONVERSATION_EXIT_MAP, 2
      YIELD
      JUMP +

      _RhodosNotSeized ; 8D/888F
      DIALOGUE_WITH_BG dialogueChapter10KronosSeizedBeforeRhodos, DIALOGUE_BG_HALLWAY, CONVERSATION_EXIT_MAP, 2
      YIELD

    +
    RUN_EVENT_CONDITION
      SET_TALK_TARGET Oifey, Seliph

    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    RESTORE_PHASE_MUSIC
    YIELD

    END_EVENT
