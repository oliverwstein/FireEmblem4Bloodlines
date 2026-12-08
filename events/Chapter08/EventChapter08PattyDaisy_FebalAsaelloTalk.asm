
  aEventChapter08PattyDaisy_FebalAsaelloTalk ; 8F/BEB7

    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    PLAY_SONG $73
    YIELD

    DIALOGUE dialogueChapter08PattyDaisy_FebalAsaelloTalk
    YIELD

    TEST_PERMANENT_FLAG_SET PermanentFlagFebalExists
    JUMP_TRUE +

      RUN_EVENT_CONDITION
        CHANGE_UNITS_FACTIONSLOT Asaello, FS_Player

      JUMP ++

      +
      RUN_EVENT_CONDITION
        CHANGE_UNITS_FACTIONSLOT Febal, FS_Player

    +
    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    RESTORE_PHASE_MUSIC
    YIELD

    END_EVENT
