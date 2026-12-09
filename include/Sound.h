  ; The sound data (audio/sound_data.asm; formats in tools/sound.py).

  ; Chunk table flags.
  SOUND_CHUNK_COMPRESSED = $01 ; decompressed into a WRAM buffer before the upload
  SOUND_CHUNK_BUFFER2    = $02 ; that buffer is $7E6358 (last chunk in $0504), not $7E5358 ($0502)

  ; Song script numbers (wMusicID, wBattleSong) where the code or every use
  ; says what they are for; audio/SONGS.md lists the uses of all 160.
  SONG_PLAYER_PHASE_PROLOGUE  = $11 ; aPlayerPhaseChapterSongIDs
  SONG_PLAYER_PHASE_CHAPTER1  = $13
  SONG_PLAYER_PHASE_CHAPTER2  = $2C
  SONG_PLAYER_PHASE_CHAPTER3  = $1C
  SONG_PLAYER_PHASE_CHAPTER4  = $14
  SONG_PLAYER_PHASE_CHAPTER5  = $2B
  SONG_PLAYER_PHASE_CHAPTER6  = $12
  SONG_PLAYER_PHASE_CHAPTER7  = $18
  SONG_PLAYER_PHASE_CHAPTER8  = $1E
  SONG_PLAYER_PHASE_CHAPTER9  = $24
  SONG_PLAYER_PHASE_CHAPTER10 = $1B
  SONG_PLAYER_PHASE_FINAL     = $2D
  SONG_ALLIED_PHASE           = $1D ; rsGetActiveFactionSongID
  SONG_NEUTRAL_PHASE          = $2A

  SONG_BATTLE_PLAYER          = $31 ; rlGetBattleSong, rsSetStaffBattleSong
  SONG_BATTLE_ENEMY           = $32
  SONG_BATTLE_BOSS            = $33
  SONG_BATTLE_ARVIS           = $34
  SONG_BATTLE_JULIUS          = $35
  SONG_BATTLE_MAJOR_BOSS      = $36
  SONG_BATTLE_DANCE           = $38 ; "Fighting Dancer": rsActionStructCheckForDance
  SONG_BATTLE_STAFF           = $3A ; heal, fortify, return and rescue staves
  SONG_BATTLE_VALKYRIE        = $3D
  SONG_BATTLE_RECRUITABLE     = $3E
  SONG_BATTLE_JULIA           = $50

  SONG_WORLD_MAP_GENERATION1  = $5E ; the world map events of the prologue to chapter 4
  SONG_WORLD_MAP_CHAPTER5     = $61
  SONG_WORLD_MAP_GENERATION2  = $5C ; chapters 6 to 10
  SONG_WORLD_MAP_EPILOGUE     = $0F
  SONG_CASTLE_SEIZED          = $7C ; the castle-seized events that do not end a chapter

  SONG_TITLE_INTRO_1          = $01 ; rlPlayTitleIntroSong
  SONG_TITLE_INTRO_2          = $02 ; rlPlayTitleIntroSong2
  SONG_TITLE_SCREEN           = $03 ; rlPlayTitleSong
  SONG_JUGDRAL_HISTORY        = $04 ; rsJugdralHistorySetup
  SONG_EPILOGUE_MEMORIAL      = $0B
  SONG_EPILOGUE_CREDITS       = $0D ; rlSetupEpilogueCreditsDisplay
  SONG_EPILOGUE_RANKINGS      = $0E ; rlSetupEpilogueRankingsDisplay
  SONG_ENEMY_PHASE_DUKES_2    = $17 ; Velthomer2..Yngvi2
  SONG_ENEMY_PHASE_DUKES_1    = $19 ; Velthomer1..Yngvi1, Rubeck
  SONG_ENEMY_PHASE_SILESSE    = $1F
  SONG_ENEMY_PHASE_VERDANE    = $21
  SONG_ENEMY_PHASE_AGUSTRIA   = $22
  SONG_ENEMY_PHASE_ORGAHIL    = $23
  SONG_ENEMY_PHASE_AED        = $25
  SONG_ENEMY_PHASE_ISAACH     = $26
  SONG_ENEMY_PHASE_MUNSTER    = $27
  SONG_ENEMY_PHASE_THRACIA    = $28
  SONG_ENEMY_PHASE_MILETOS    = $29
  SONG_FIRST_PHASE_FINAL      = $2E ; aChapterFirstPhaseSongIDs Final chapter
  SONG_GAME_OVER              = $72 ; rlProcGameOverInit

  ; Named from where the game plays them, with the soundtrack's title in quotes
  ; (the evidence for each is in audio/SONGS.md).

  ; Each castle's song (aCastleSongs, by the castle's region).
  SONG_CASTLE_TOWN_GRANNVALE  = $6D ; "Grannvale Castle Town": Velthomer, Frisia, Belhalla, Dozel, Edda, Chalphy, Yngvi
  SONG_CASTLE_TOWN_AGUSTRIA   = $6E ; "Agustria Castle Town": Madino, Sylvale, Anphony, Agusti, Heirhein, Mackily, Nordion
  SONG_CASTLE_TOWN_VERDANE    = $88 ; "Verdane Castle Town": Verdane, Evans, Genoa, Marpha
  SONG_CASTLE_TOWN_SILESSE    = $89 ; "Silesse Castle Town": Tofa, Sailane, Zaxon, Silesse, Rubeck
  SONG_CASTLE_TOWN_ISAACH     = $8A ; "Isaach Castle Town": Tirnanog, Ganeishire, Sofala, Isaach, Ribaut
  SONG_CASTLE_TOWN_AED        = $8B ; "Yied Castle Town": Finola, Aed, Dahna
  SONG_CASTLE_TOWN_MUNSTER    = $8C ; "Manster Castle Town": Leinster, Connacht, Munster, Mergen, Ulster, Orgahil
  SONG_CASTLE_TOWN_THRACIA    = $57 ; "Thracia Castle Town": Meath, Cappadocia, Lutetia, Thracia, Galatia
  SONG_CASTLE_TOWN_MILETOS    = $71 ; "Miletos Castle Town": Miletos, Peruluke, Kronos, Rhodos

  ; The epilogue's song for each land (EventChapterFinalEnding). Isaach's also
  ; plays when Ayra talks to Quan, Silesse's for the Silesians' scenes.
  SONG_PALACE_ISAACH          = $91 ; "Isaach Palace"
  SONG_PALACE_NEW_THRACIA     = $92 ; "New Thracia Palace"
  SONG_PALACE_AGUSTRIA        = $55 ; "Agustria Palace"
  SONG_PALACE_VERDANE         = $93 ; "Verdane Palace"
  SONG_PALACE_YNGVI           = $94 ; "Jungby Palace"
  SONG_PALACE_FRISIA          = $95 ; "Freege Palace"
  SONG_PALACE_DOZEL           = $96 ; "Dozel Palace"
  SONG_PALACE_EDDA            = $97 ; "Edda Palace"
  SONG_PALACE_VELTHOMER       = $98 ; "Velthomer Palace"
  SONG_PALACE_CHALPHY         = $99 ; "Chalphy Palace"
  SONG_PALACE_SILESSE         = $56 ; "Silesse Palace"

  SONG_DANCE                  = $37 ; "Supporting Dancer": rsActionStructDance (SONG_BATTLE_DANCE is "Fighting Dancer")
  SONG_ARENA                  = $4B ; "Arena (Entrance)": rlArenaScreenSetup
  SONG_BATTLE_ARENA           = $3B ; "Arena (Match)": rlStartArenaBattle
  SONG_CLASS_CHANGE           = $3C ; "Unit Change": rlStartCastleClassChange
  ; What rlBattleSceneScriptSetVictoryMusic plays as a battle scene returns to
  ; the map (which soundtrack titles these are is not settled).
  SONG_VICTORY                = $39 ; after a battle
  SONG_VICTORY_ARENA          = $3F ; after an arena battle
  SONG_VICTORY_JULIUS         = $40 ; after the battle with Julius (map mode 3)

  ; Character themes, from the scenes that play them.
  SONG_THEME_DEIRDRE          = $54 ; "Deirdre's Theme": Deirdre's scenes; Seliph at sea
  SONG_THEME_JULIA            = $84 ; "Julia's Theme": Julia's talks, Julius's death
  SONG_THEME_TINE             = $7B ; "Tine's Theme": Tine's and Linda's talks, Tailtiu's with Azel
  SONG_THEME_DEW_PATTY        = $6F ; "Dew and Patty": Dew's, Patty's and Daisy's scenes

  ; The end of Chapter 5 (EventChapter05Ending), in this order (sound test 117-119).
  SONG_CHAPTER5_CONSPIRACY    = $8D ; "Conspiracy": from Arvis's "You will die here, as a traitor" (Ending2)
  SONG_CHAPTER5_BELOVED       = $52 ; "Beloved One": Deirdre brought before Sigurd (Ending3)
  SONG_CHAPTER5_DESPAIR       = $78 ; "End of Despair": after Arvis orders Sigurd executed
