
  aEventChapter04ManyaDeathAndreResponse ; 8E/9599

    PLAY_SONG $19
    YIELD

    FILL_EVENT_UNIT_SLOT AndreCh04, EventUnitSlot1
    MAP_SCROLL_TO_EVENT_UNIT_SLOT_1 4
    YIELD

    DIALOGUE dialogueChapter04ManyaDeathAndreResponse
    YIELD

    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    RESTORE_PHASE_MUSIC
    YIELD

    END_EVENT
