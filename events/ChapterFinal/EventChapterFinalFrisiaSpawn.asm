
  aEventChapterFinalFrisiaSpawn ; B1/E0BD

    RUN_EVENT_CONDITION
      REGISTER_UNITGROUP_MAP_SPRITES UNITGroupChapterFinalFrisia

    PLAY_SFX_WORD $00E0
    PAUSE 35
    YIELD

    PLAY_SONG $17
    YIELD

    RUN_EVENT_CONDITION
      REMOVE_AREA_RESTRICTION 2

    MAP_SCROLL [1, 14], 4
    YIELD

    CASTLE_NAME dialogueCastleNameFrisia, CASLTE_NAME_RED, 100
    YIELD

    FADE_OUT_BY_TIMER 1
    YIELD

    SET_FLAG_IF_IN_CHAPTER ChapterFinal, FlagChapterFinal_RemoveDozelRampart

    RUN_EVENT_CONDITION
      UPDATE_LOCATION_AND_MAP_CHANGE_EVENTS

    _UnitList1 := [aUNITGroupDataChapterFinalFrisia.ID_18]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_17]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_16]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_15]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_14]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_13]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_12]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_11]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_10]
    _UnitList1..= [aUNITGroupDataChapterFinalFrisia.ID_05]

    .for _Unit in _UnitList1

      LOAD_UNIT_BY_GROUP_SILENT UNITGroupChapterFinalFrisia, _Unit

    .endfor

    DIALOGUE_WITH_BG dialogueChapterFinalFrisiaSpawn, DIALOGUE_BG_HALLWAY, CONVERSATION_EXIT_FADE_OUT, 1
    YIELD

    RELOAD_MAP_SCREEN $80

    PAUSE 2
    YIELD

    LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, aUNITGroupDataChapterFinalFrisia.ID_08, [8, 22], 4, MAP_SPRITE_RED
    WAIT_UNIT_SPRITE_DECOMPRESSED

    FADE_IN_BY_TIMER 2
    PAUSE 10
    YIELD

    _UnitList2 := [(aUNITGroupDataChapterFinalFrisia.ID_06, 14)]
    _UnitList2..= [(aUNITGroupDataChapterFinalFrisia.ID_02, 14)]
    _UnitList2..= [(aUNITGroupDataChapterFinalFrisia.ID_07, 14)]
    _UnitList2..= [(aUNITGroupDataChapterFinalFrisia.ID_09, 14)]
    _UnitList2..= [(aUNITGroupDataChapterFinalFrisia.ID_03, 14)]
    _UnitList2..= [(aUNITGroupDataChapterFinalFrisia.ID_04, None)]

    .for _Unit, _Time in _UnitList2

      LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, _Unit, [8, 22], 4, MAP_SPRITE_RED
      WAIT_UNIT_SPRITE_DECOMPRESSED

      .if _Time != None

        PAUSE _Time
        YIELD

      .endif

    .endfor

    WAIT_UNTIL_MAP_SPRITES_HALTING
    YIELD

    LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, aUNITGroupDataChapterFinalFrisia.ID_01, [8, 22], 4, MAP_SPRITE_RED
    WAIT_UNIT_SPRITE_DECOMPRESSED

    WAIT_UNTIL_MAP_SPRITES_HALTING
    YIELD

    LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, aUNITGroupDataChapterFinalFrisia.ID_25, [8, 20], 4, MAP_SPRITE_RED
    WAIT_UNIT_SPRITE_DECOMPRESSED

    WAIT_UNTIL_MAP_SPRITES_HALTING
    YIELD

    _UnitList3 := [(aUNITGroupDataChapterFinalFrisia.ID_24, 14)]
    _UnitList3..= [(aUNITGroupDataChapterFinalFrisia.ID_22, 14)]
    _UnitList3..= [(aUNITGroupDataChapterFinalFrisia.ID_20, 14)]
    _UnitList3..= [(aUNITGroupDataChapterFinalFrisia.ID_21, 14)]
    _UnitList3..= [(aUNITGroupDataChapterFinalFrisia.ID_23, None)]

    .for _Unit, _Time in _UnitList3

      LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, _Unit, [17, 18], 4, MAP_SPRITE_RED
      WAIT_UNIT_SPRITE_DECOMPRESSED

      .if _Time != None

        PAUSE _Time
        YIELD

      .endif

    .endfor

    LOAD_UNIT_BY_GROUP UNITGroupChapterFinalFrisia, aUNITGroupDataChapterFinalFrisia.ID_19, [19, 17], 4, MAP_SPRITE_RED
    WAIT_UNIT_SPRITE_DECOMPRESSED

    WAIT_UNTIL_MAP_SPRITES_HALTING
    YIELD

    RUN_EVENT_CONDITION
      DEPLOY_UNIT_GROUP UNITGroupChapterFinalFrisia

    PAUSE 20
    YIELD

    END_EVENT
