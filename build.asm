
.cpu "65816"

  crossbankRawMissing   := 0
  crossbankRawRemaining := b""

  crossbankRaw .segment Block
    crossbankRawMissing   := $10000 - (* & $FFFF)
    crossbankRawRemaining := \Block[crossbankRawMissing:]
    .text \Block[:crossbankRawMissing]
  .endsegment

  crossbankRawRemainder .segment
    .text crossbankRawRemaining
  .endsegment

  crossbank .namespace

    Remainder := b""

    start .function Filename: binary, Address=None

      .if ( Address == None )
        Address := *
      .endif

      Remainder ::= Filename[$8000 - (Address & $FFFF):]
      .text Filename[:$8000 - (Address & $FFFF)]

    .endfunction

    end .segment

      .text crossbank.Remainder

    .endsegment

  .endnamespace ; crossbank

  .include "include/fe4.h"

  ; The character, class and item IDs (Sigurd = 1, Cavalier = 0, IronSword = 0):
  ; the rows of CharacterData.csv, ClassData.csv and ItemData.csv in order, written
  ; by tools/gen_offsets.py. Characters count from 1, classes and items from 0.
  .include "data/character/CharacterIDs.csv.asm"
  .include "data/class/ClassIDs.csv.asm"
  .include "data/item/ItemIDs.csv.asm"

  ; Tables by character, class and item ID, a column (or column group) each:
  ; tools/csv_asm.py makes each one a .segment, which the source expands where
  ; the table goes (#ClassWeakness, ...).
  .include "data/character/PlayableCharacterTables.csv.asm"
  .include "data/class/ClassTables.csv.asm"
  .include "data/item/ItemTables.csv.asm"

  ; The engine, by subsystem (engine/<subsystem>/).
  .include "engine/ai/actions.asm"
  .include "engine/ai/attack.asm"
  .include "engine/ai/engine.asm"
  .include "engine/ai/groups.asm"
  .include "engine/ai/lists.asm"
  .include "engine/ai/maps.asm"
  .include "engine/ai/scripts.asm"
  .include "engine/ai/threat.asm"

  .include "engine/arena/arena.asm"

  .include "engine/battle/banners.asm"
  .include "engine/battle/battle.asm"
  .include "engine/battle/battle_stats.asm"
  .include "engine/battle/effects.asm"
  .include "engine/battle/map_action_animations.asm"
  .include "engine/battle/map_battle.asm"
  .include "engine/battle/map_battle_hud.asm"
  .include "engine/battle/map_battle_magic.asm"
  .include "engine/battle/map_magic_effects.asm"
  .include "engine/battle/scripted_crits.asm"

  .include "engine/battle_scene/animation_moves.asm"
  .include "engine/battle_scene/animations.asm"
  .include "engine/battle_scene/backgrounds.asm"
  .include "engine/battle_scene/battle_screen.asm"
  .include "engine/battle_scene/combatants.asm"
  .include "engine/battle_scene/data.asm"
  .include "engine/battle_scene/effects.asm"
  .include "engine/battle_scene/hud.asm"
  .include "engine/battle_scene/loading.asm"
  .include "engine/battle_scene/results.asm"
  .include "engine/battle_scene/rounds.asm"
  .include "engine/battle_scene/scene.asm"
  .include "engine/battle_scene/screen.asm"
  .include "engine/battle_scene/script.asm"

  .include "engine/castle/augury.asm"
  .include "engine/castle/castle_screen.asm"
  .include "engine/castle/class_change.asm"
  .include "engine/castle/conversation.asm"
  .include "engine/castle/courtyard.asm"
  .include "engine/castle/depot.asm"
  .include "engine/castle/keepers.asm"
  .include "engine/castle/lists.asm"
  .include "engine/castle/lover_conversation.asm"
  .include "engine/castle/shop.asm"
  .include "engine/castle/unit_commands.asm"

  .include "engine/core/display/active_sprites.asm"
  .include "engine/core/display/hdma.asm"
  .include "engine/core/display/irq.asm"
  .include "engine/core/display/oam.asm"
  .include "engine/core/frame/anti_tamper.asm"
  .include "engine/core/frame/boot.asm"
  .include "engine/core/frame/dma.asm"
  .include "engine/core/frame/frame.asm"
  .include "engine/core/frame/game_states.asm"
  .include "engine/core/frame/hardware.asm"
  .include "engine/core/frame/header.asm"
  .include "engine/core/frame/interrupts.asm"
  .include "engine/core/frame/joypad.asm"
  .include "engine/core/frame/ppu_buffers.asm"
  .include "engine/core/frame/unused_game_state.asm"
  .include "engine/core/graphics/decompressor.asm"
  .include "engine/core/graphics/fade.asm"
  .include "engine/core/graphics/palette_fade.asm"
  .include "engine/core/graphics/palettes.asm"
  .include "engine/core/graphics/tilemaps.asm"
  .include "engine/core/lib/math.asm"
  .include "engine/core/lib/memory.asm"
  .include "engine/core/lib/offset_tables.asm"
  .include "engine/core/lib/ram_areas.asm"
  .include "engine/core/lib/ram_structs.asm"
  .include "engine/core/lib/random.asm"
  .include "engine/core/options.asm"
  .include "engine/core/proc.asm"

  .include "engine/debug/debug_menu.asm"
  .include "engine/debug/world_map_test.asm"

  .include "engine/demo/demo_battle_scenes.asm"
  .include "engine/demo/demo_battles.asm"
  .include "engine/demo/opening.asm"
  .include "engine/demo/opening_credits.asm"

  .include "engine/dialogue/backgrounds.asm"
  .include "engine/dialogue/death_quotes.asm"
  .include "engine/dialogue/dialogue.asm"
  .include "engine/dialogue/dialogue_box.asm"
  .include "engine/dialogue/dialogue_procs.asm"
  .include "engine/dialogue/portraits.asm"

  .include "engine/epilogue/character_endings.asm"
  .include "engine/epilogue/credits.asm"
  .include "engine/epilogue/dialogue.asm"
  .include "engine/epilogue/endings.asm"
  .include "engine/epilogue/epilogue_steps.asm"
  .include "engine/epilogue/movement.asm"
  .include "engine/epilogue/records.asm"
  .include "engine/epilogue/world_map.asm"

  .include "engine/events/asmc.asm"
  .include "engine/events/chapter_data.asm"
  .include "engine/events/chapter_events.asm"
  ; The chapter event conditions, in the order they are placed in bank $86.
  .include "engine/events/conditions/chapter_ram.asm"
  .include "engine/events/conditions/dispatch.asm"
  .include "engine/events/conditions/triggers.asm"
  .include "engine/events/conditions/flow_and_flags.asm"
  .include "engine/events/conditions/state_checks.asm"
  .include "engine/events/conditions/units_and_factions.asm"
  .include "engine/events/conditions/talk_targets.asm"
  .include "engine/events/conditions/misc.asm"
  .include "engine/events/conditions/flag_helpers.asm"
  .include "engine/events/conditions/parameters.asm"
  .include "engine/events/chapter_state.asm"
  .include "engine/events/cutscenes.asm"
  .include "engine/events/event_command_procs.asm"
  ; The event script commands, in the order they are placed in bank $91.
  .include "engine/events/commands/flow.asm"
  .include "engine/events/commands/presentation.asm"
  .include "engine/events/commands/event_units.asm"
  .include "engine/events/commands/screen.asm"
  .include "engine/events/commands/scroll_and_slots.asm"
  .include "engine/events/commands/conditions.asm"
  .include "engine/events/commands/world_map.asm"
  .include "engine/events/commands/demo.asm"
  .include "engine/events/event_commands.asm"
  .include "engine/events/event_movement.asm"
  .include "engine/events/event_procs.asm"
  .include "engine/events/event_script_engine.asm"
  .include "engine/events/first_generation_ending.asm"
  .include "engine/events/talk_events.asm"

  .include "engine/items/inventory.asm"
  .include "engine/items/items.asm"
  .include "engine/items/staves.asm"

  .include "engine/map/camera.asm"
  .include "engine/map/chapter_maps.asm"
  .include "engine/map/deployment.asm"
  .include "engine/map/input.asm"
  .include "engine/map/locations.asm"
  .include "engine/map/map_actions.asm"
  .include "engine/map/map_cursor.asm"
  .include "engine/map/map_display.asm"
  .include "engine/map/map_loop.asm"
  .include "engine/map/map_sprites.asm"
  .include "engine/map/map_step.asm"
  .include "engine/map/map_tilemap.asm"
  .include "engine/map/minimap.asm"
  .include "engine/map/phase_banner.asm"
  .include "engine/map/popups.asm"
  .include "engine/map/range_maps.asm"
  .include "engine/map/scroll.asm"
  .include "engine/map/unit_movement.asm"
  .include "engine/map/windows.asm"

  .include "engine/menus/battle_forecast.asm"
  .include "engine/menus/data_window.asm"
  .include "engine/menus/game_over.asm"
  .include "engine/menus/inventory_full.asm"
  .include "engine/menus/item_list.asm"
  .include "engine/menus/item_window.asm"
  .include "engine/menus/main_map_menu.asm"
  .include "engine/menus/map_menu/core.asm"
  .include "engine/menus/map_menu/display.asm"
  .include "engine/menus/map_menu/drawing.asm"
  .include "engine/menus/map_menu/effects.asm"
  .include "engine/menus/map_menu/frames.asm"
  .include "engine/menus/map_menu/options.asm"
  .include "engine/menus/map_menu/text_boxes.asm"
  .include "engine/menus/menu_text.asm"
  .include "engine/menus/options_menu.asm"
  .include "engine/menus/revive_screen.asm"
  .include "engine/menus/skill_window.asm"
  .include "engine/menus/status_screen/holy_blood_page.asm"
  .include "engine/menus/status_screen/item_details.asm"
  .include "engine/menus/status_screen/names.asm"
  .include "engine/menus/status_screen/open.asm"
  .include "engine/menus/status_screen/skills.asm"
  .include "engine/menus/status_screen/sprites.asm"
  .include "engine/menus/status_screen/stat_page.asm"
  .include "engine/menus/status_screen/steps.asm"
  .include "engine/menus/unit_menu.asm"
  .include "engine/menus/unit_menu_slots.asm"
  .include "engine/menus/unit_window/icons.asm"
  .include "engine/menus/unit_window/input.asm"
  .include "engine/menus/unit_window/navigation.asm"
  .include "engine/menus/unit_window/open.asm"
  .include "engine/menus/unit_window/pages.asm"
  .include "engine/menus/unit_window/sorting.asm"
  .include "engine/menus/unit_window/sprites.asm"
  .include "engine/menus/window_graphics.asm"

  .include "engine/rankings/rankings.asm"

  .include "engine/save/jugdral_history.asm"
  .include "engine/save/save.asm"
  .include "engine/save/save_menu.asm"

  .include "engine/sound/driver.asm"
  .include "engine/sound/music.asm"

  .include "engine/title/opening_logo.asm"
  .include "engine/title/title_data.asm"
  .include "engine/title/title_scenes.asm"
  .include "engine/title/title_screen.asm"
  .include "engine/title/title_timelines.asm"

  .include "engine/units/classes.asm"
  .include "engine/units/factions.asm"
  .include "engine/units/generations.asm"
  .include "engine/units/inheritance.asm"
  .include "engine/units/join_order.asm"
  .include "engine/units/level_up.asm"
  .include "engine/units/lovers.asm"
  .include "engine/units/skills.asm"
  .include "engine/units/stats.asm"
  .include "engine/units/turn_start.asm"
  .include "engine/units/unit_creation.asm"
  .include "engine/units/unit_data.asm"
  .include "engine/units/unit_info.asm"
  .include "engine/units/unit_state.asm"
  .include "engine/units/units.asm"

  .include "engine/worldmap/chapter_intro.asm"
  .include "engine/worldmap/highlight.asm"
  .include "engine/worldmap/markers.asm"
  .include "engine/worldmap/portraits.asm"
  .include "engine/worldmap/world_map.asm"

  .if LANG != "jpn"
    .include "engine/localization/vwf_menu_text.asm"
    .include "engine/localization/vwf_slots.asm"
    .include "engine/localization/chapter_title_cards.asm"
    .include "engine/localization/vwf_label_runs.asm"
    .include "engine/localization/save_menu_text.asm"
    .include "engine/localization/phase_banner_names.asm"
    .include "engine/localization/jugdral_history.asm"
    .include "engine/localization/title_logo.asm"
    .include "engine/localization/first_generation_ending.asm"
    .include "engine/localization/dialogue_line_spacing.asm"
    .include "engine/localization/conversation_text_offset.asm"
    .include "text/menutext/FactionBannerNames.asm"

    .section VWFToneNamesSection

      ; The name tables again in the menu-8x16 tone sheet (tools/menu_vwf.py,
      ; menu_font.json "tone"), entry for entry: rlVWFToneName.

      aToneCharacterNames .binclude "text/menutext/ToneCharacterNames.asm"
      aToneCharacterNamesEnd
      aToneFactionNames .binclude "text/menutext/ToneFactionNames.asm"
      aToneFactionNamesEnd
      aToneCastleNames .binclude "text/menutext/ToneCastleNames.asm"
      aToneCastleNamesEnd

    .endsection VWFToneNamesSection
  .endif

  .include "events/ChapterPrologue.asm"
  .include "events/Chapter01.asm"
  .include "events/Chapter02.asm"
  .include "events/Chapter03.asm"
  .include "events/Chapter04.asm"
  .include "events/Chapter05.asm"
  .include "events/Chapter06.asm"
  .include "events/Chapter07.asm"
  .include "events/Chapter08.asm"
  .include "events/Chapter09.asm"
  .include "events/Chapter10.asm"
  .include "events/ChapterFinal.asm"
  .include "events/ChapterEpilogue.asm"
  .include "data/palettes/BackgroundPalettes.asm"
  .include "data/palettes/MapBattleMagicPalettes.asm"
  .include "data/palettes/WindowPalette.asm"
  .include "data/palettes/BattleAnimationPalettes.asm"
  .include "data/battle_animation/frames_98.asm"
  .include "data/battle_animation/frames_99.asm"
  .include "data/battle_animation/frames_9A.asm"
  .include "data/battle_animation/frames_9B.asm"
  .include "data/battle_animation/moves.asm"
  .include "audio/sound_data.asm"
  .include "data/palettes/BGPalettes8C.asm"

  ; A mod's own files: their sections go in the ModBank...Section slots below.
  .include "mod/mod.asm"

    ; Compressed streams: generated from gfx/build/C00A2B/C00A2B.streams by build.sh.
    .include "gfx/build/C00A2B/Layout.asm"

    * = $003C05
    .logical $C03C05

      ; Unreferenced: zeros to the end of the bank's lower half.
      #FILL_TO $C08000

    .here

    * = $008000
    .logical $808000

      .dsection Unused808000Section

      .dsection DMAPaletteAndOAMBufferSection

      .dsection CopyPPURegisterBufferSection

      .dsection CopyINIDISPBufferSection

      .dsection VBlankSection

      .dsection IRQSection

      .dsection VBlankControlSection

      .dsection HaltUntilVBlankSection

      .dsection EnableForcedBlankSection

      .dsection DisableForcedBlankSection

      .dsection HideSpritesSection

      .dsection Unreferenced808372Section

      .dsection OAMUpperXBitTableSection

      .dsection EnableOAMScanlineFlickerSection

      .dsection PushToOAMBufferWithScanlineCullingSection

      .dsection OAMScanlineTrailExtMaskTableSection

      .dsection FinishOAMScanlineFrameSection

      .dsection OAMUnusedExtMaskTableSection

      .dsection FillTrailingSpriteExtBufferSection

      .dsection CountSpritesPerScanlineSection

      .dsection UpdateOAMBandSpriteLimitsSection

      .dsection InitPPURegistersSection

      .dsection ResetSection

      .dsection BootInitAndCheckHardwareSection

      .dsection ColdResetClearMemorySection

      .dsection SoundInitSection

      .dsection SendSoundCommandSection

      .dsection PlaySoundEffect2CheckedSection

      .dsection SoundOnFlag10ClearedSection

      .dsection SendSoundQueuesToAPUSection

      .dsection UploadToAPUSection

      .dsection SoundUploadCommandsSection

      .dsection SoundUploadCommandClearResendSection

      .dsection SoundUploadCommandSetDestinationSection

      .dsection SoundUploadCommandNoneSection
      .dsection SoundUploadCommandJumpSection

      .dsection SoundUploadCommandResetBuffersSection

      .dsection GetIndirectSoundUploadSection

      .dsection SoundUploadCommandReadTerrainSection

      .dsection UpdateSoundSection

      .dsection StepMusicScriptSection

      .dsection SoundScriptCommandsSection

      .dsection SoundScriptPlaySoundEffectSection
      .dsection SoundScriptPlaySoundEffect2Section

      .dsection SoundScriptQueueCommandSection

      .dsection SoundScriptSendCommandSection

      .dsection SoundScriptUploadFDSection

      .dsection SoundScriptDeferUploadFDSection

      .dsection SoundScriptDeferUploadFCSection
      .dsection SoundScriptDeferUploadFBSection
      .dsection SoundScriptDeferUploadFASection
      .dsection SoundScriptWaitForAPUStatusSection
      .dsection SoundScriptWaitForDeferredUploadSection

      .dsection SoundScriptQueueCommandCheckedSection

      .dsection RunDeferredSoundUploadSection

      .dsection UpdateMapSpriteSoundPanningSection

      .dsection GameStateNoneSection

      .dsection GameStateRoutinesSection

      .dsection ResetVBlankHookTableSection

      .dsection Unreferenced809C3ESection

      .dsection RunVBlankHooksSection

      .dsection DefaultVBlankRoutineSection

      .dsection InitEngineSection

      .dsection RunFrameTasksSection
      .dsection HardwareResetRegistersSection

      .dsection FillBG2Page0TilemapBufferSection

      .dsection Unreferenced809FB2Section

      .dsection MathSection

      .dsection UnsignedDivide16By16R13Section

      .dsection FadeInByTimerSection

      .dsection FadeOutCOLDATAByTimerSection

      .dsection HDMAHandlePossibleSection

      .dsection DMAEngineSection

      .dsection ResetDecompListSection

      .dsection DecompressionListSection

      .dsection BuildHDMADirectTableEntriesSection

      .dsection FrameSection

      .dsection RandomNumberSection

      .dsection InitRNArraySection

      .dsection InitBlockCopyRAMStubsSection

      .dsection BlockCopyMVNStubTemplateSection
      .dsection BlockCopyMVPStubTemplateSection

      .dsection CallIndirectRoutineFromTableSection

      .dsection RandomChanceSection

      .dsection BlockCopySection
      .dsection SetMainLoopPointerSection

      .dsection DecompressLinearSection

      .dsection DecompressorSection

      .dsection SetupOpeningLogoScreenSection

      .dsection OpeningLogoVBlankSection

      .dsection IRQEngineCycleSection

      .dsection MapVBlankAndStartSection

      .dsection ResetMapGraphicsAndSystemsSection

      .dsection SetMapMainLoopAndVBlankSection

      .dsection LoadMapMenuDecompression80B09BSection

      .dsection LoadDefaultWindowBorderPaletteSection

      .dsection QueueMenuFontDecompressionSection

      .dsection InitMapWindowRegistersSection

      .dsection ReturnToMapMainLoopSection

      .dsection SetupGameOverScreenSection

      .dsection MapMainLoopSection

      .dsection Unreferenced80B316Section

      .dsection WorldMapVBlankSection

      .dsection EventNoOp80B63FSection

      .dsection RunCastleScreenVBlankSection

      .dsection CastleMenuTilemapDataSection

      .dsection OpenCastleScreenSection

      .dsection ReturnToCastleFromArenaSection

      .dsection DispatchCastleStateSection

      .dsection CastleStateHandlersSection

      .dsection EnterCastleConversationSection

      .dsection EnterCastleArenaScreenSection
      .dsection ReloadChapterMapAndOpenCastleSection

      .dsection OpenCastleCourtyardSection

      .dsection ClearMovementMapBufferSection

      .dsection SetCastleCourtyardBGSettingsSection

      .dsection SetCastleTownBGSettingsSection

      .dsection ResumeCastleTownSection

      .dsection SetupCastleTownDisplaySection

      .dsection ReturnToCastleScreenSection

      .dsection FadeToCastleScreenSection

      .dsection RunMenuScreenVBlankSection

      .dsection Data80BEEFSection

      .dsection SetStatusScreenBGSettingsSection

      .dsection BattleSceneVBlankSection

      .dsection TitleScreenVBlankSection

      .dsection OpenBattleSceneSection

      .dsection OpenTitleScreenSection

      .dsection BattleSceneMainLoopSection

      .dsection TitleScreenMainLoopSection

      .dsection RunVBlankWithoutSoundSection

      .dsection UnusedScreenSetupSection

      .dsection Unreferenced80C1BASection

      .dsection UnusedScreenStepSection

      .dsection StartChapterEventByIDSection

      .dsection ResetPPUAndBuffersMode09Section

      .dsection SetMapBGModeAndLayerPositionsSection

      .dsection SetMode3LayerPositionsSection

      .dsection OpenUnusedScreenSection

      .dsection UnitWindowBG3TilemapEntrySection

      .dsection UnitWindowOpenSection

      .dsection UnitWindowCopyAllEquippedWeaponIconsSection

      .dsection Data80C5F8Section

      .dsection UnitWindowSetBGSettingsSection

      .dsection UnitWindowBG3VOFSHDMAInfoSection

      .dsection UnitWindowBG3VOFSHDMAInitSection

      .dsection UnitWindowBG3VOFSHDMACodeSection

      .dsection UnitWindowBG1VOFSHDMAInitSection

      .dsection UnitWindowBG1VOFSHDMACodeSection

      .dsection UnitWindowCGADSUBHDMAInitSection

      .dsection UnitWindowCGADSUBHDMACodeSection

      .dsection UnitWindowBG2VOFSHDMAInitSection

      .dsection UnitWindowGetUnitsSection

      .dsection Data80CA25Section

      .dsection UnitWindowDrawUnitNamesSection

      .dsection Data80CC05Section

      .dsection UnitWindowDrawUnitSkillsSection

      .dsection Data80CCD3Section

      .dsection ItemWindowOpenSection

      .dsection ItemWindowSetBGSettingsSection

      .dsection ItemWindowNoItemsTextSection

      .dsection MapMenuWindowCOLDATAHDMAInitSection

      .dsection Data80D09BSection

      .dsection MapMenuWindowCOLDATAHDMACycleSection

      .dsection ItemWindowBuildItemListSection

      .dsection ItemWindowGetItemDataSection
      .dsection ItemWindowIconIndicesSection

      .dsection SkillWindowOpenSection

      .dsection SkillWindowSetBGSettingsSection

      .dsection SkillWindowPaviseRowTextSection

      .dsection SkillWindowGetUnitsSection

      .dsection SkillWindowBG3TilemapEntrySection

      .dsection DataWindowOpenSection

      .dsection ReviveScreenSection

      .dsection ReviveScreenBuildSection

      .dsection OpenDebugMenuSection

      .dsection OptionsMenuTilemapEntrySection

      .dsection OpenOptionsMenuSection

      .dsection DrawOptionsMenuLabelsSection

      .dsection OptionsMenuAnimationLabelSection

      .dsection SetOptionsMenuBGSettingsSection

      .dsection OptionsMenuCOLDATAHDMASection

      .dsection CycleOptionsMenuCOLDATAHDMASection

      .dsection InitOptionsMenuCOLDATAHDMASection

      .dsection Data80E98ESection

      .dsection CycleOptionsMenuBG3VOFSHDMASection

      .dsection InitOptionsMenuBG3VOFSHDMASection

      .dsection Data80E9F3Section
      .dsection Data80EA80Section
      .dsection RunEpilogueVBlankSection

      .dsection SetupEpilogueCreditsDisplaySection

      .dsection SetupEpilogueRankingsDisplaySection

      .dsection StartEpilogueCharacterEndingsSection

      .dsection SetupSaveSelectMenuSection

      .dsection OpenMapSaveMenuSection

      .dsection OpenChapterIntroScreenSection

      .dsection CreateChapterIntroHDMASection

      .dsection ChapterIntroBG2VOFSHDMASection

      .dsection InitChapterIntroBG2VOFSHDMASection

      .dsection ChapterIntroBG2VOFSHDMACodeSection

      .dsection InitChapterIntroBG1HOFSHDMASection

      .dsection LoadChapterIntroGraphicsSection

      .dsection ChapterIntroTitleDMATableSection

      .dsection ChapterIntroDecompressionDMAEntriesSection

      .dsection DMAPrologueTitleGraphicSection

      .dsection DMAChapter01TitleGraphicSection
      .dsection DMAChapter02TitleGraphicSection
      .dsection DMAChapter03TitleGraphicSection
      .dsection DMAChapter04TitleGraphicSection
      .dsection DMAChapter05TitleGraphicSection
      .dsection DMAChapter06TitleGraphicSection
      .dsection DMAChapter07TitleGraphicSection
      .dsection DMAChapter08TitleGraphicSection
      .dsection DMAChapter09TitleGraphicSection
      .dsection DMAChapter10TitleGraphicSection
      .dsection DMAChapterFinalTitleGraphicSection

      .dsection SetChapterIntroBGSettingsSection

      .dsection RunSaveMenuMainLoopSection

      .dsection ModBank80Section ; for mods: mod/mod.asm

      #FILL_TO $80FFB0

      .dsection SNESHeaderSection

    .here

    * = $018000
    .logical $818000

      .dsection ActiveSpriteEngineSection

      ; 8188b0

      .dsection MapSpriteSection

      .dsection MapSpriteCodeSection

      .dsection DrawMovingMapSpriteSection

      .dsection GetMovingMapSpriteStepShiftSection

      .dsection ScriptedMoveCmdFaceDownSection

      .dsection CheckMovingMapSpriteOffscreenSection

      .dsection StartMovingMapSpriteSoundChannelSection

      .dsection StopMovingMapSpriteSoundSection
      .dsection MovingMapSpritePositionRoutinesSection

      .dsection CheckSpriteRightOfLeftMarginSection

      .dsection MapScrollScriptSection

      .dsection SpawnMovingMapSpriteSection

      .dsection CapSpawnDestinationCoordinates100Section

      .dsection Unreferenced819062Section

      .dsection FillMovingMapSpriteDataSection

      .dsection FillMovingMapSpriteDataPathScriptPointerSection

      .dsection Unreferenced8190CCSection

      .dsection StepEventMapScrollSection
      .dsection GetMapPixelScrollDistanceSection

      .dsection MapUpkeepSection

      .dsection ResetChapterProgressSection

      .dsection MapStepSection

      .dsection GetActiveFactionSongIDSection

      .dsection PlayerPhaseChapterSongIDsSection

      .dsection MapStepStartPhaseSection

      .dsection MapStepTurnStartHealingSection

      .dsection MoveCursorToPhaseStartSection

      .dsection MapStepResumeSection

      .dsection MapStepGameOverSection

      .dsection RunQueuedAIUnitEventSection

      .dsection RunQueuedUnitRelocationSection

      .dsection UnitRelocationRoutinesSection

      .dsection RelocateCapturedUnitSection

      .dsection RelocateIntoCastleSection

      .dsection RelocateShowSeizePopUpSection

      .dsection RelocateChapterEndSavePromptSection

      .dsection RelocateRemoveHelpedUnitSection

      .dsection RelocateShowItemPopUpSection

      .dsection HandleDefeatedUnitSection

      .dsection ASMCShowItemPopUpBoxSection

      .dsection ASMCGiveToSupplyMenuIfInventoryFullSection

      .dsection ASMCGiveItemFromSlot8Section

      .dsection SaveChapterTurncountSection

      .dsection AdvanceToNextChapterSection

      .dsection StartGameOverEventSection

      .dsection StartBattleFromMapSection

      .dsection RedrawDialogueBoxTilemapsSection

      .dsection DialogueBox1TilemapEntrySection

      .dsection SetAreaRestrictionBitSection

      .dsection AreaRestrictionSetBitmasksSection

      .dsection ClearAreaRestrictionBitSection

      .dsection AreaRestrictionClearBitmasksSection

      .dsection ChapterDataPointerSection

      .dsection GetChapterArenaOpponentsPointerSection

      .dsection GetChapterTalkEventsPointerSection

      .dsection GetChapterFactionPhaseFlagsPointerSection

      .dsection MapRowUploadIRQSection

      .dsection IRQUploadMapRowAndColumnSection

      .dsection MapRowUploadIRQCodeSection

      #FILL_TO $81C000

      aUNITGroupPointers                  .include "data/eventunit/UNITGroupPointers.csv.asm"
      aUNITGroupDataPrologueStart         .binclude "data/eventunit/ChapterPrologue/UNITGroupDataPrologueStart.csv.asm"
      aUNITGroupDataPrologueEvans         .binclude "data/eventunit/ChapterPrologue/UNITGroupDataPrologueEvans.csv.asm"
      aUNITGroupDataChapter01Start        .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Start.csv.asm"
      aUNITGroupDataChapter01Marpha       .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Marpha.csv.asm"
      aUNITGroupDataChapter01Heirhein     .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Heirhein.csv.asm"
      aUNITGroupDataChapter01Nordion      .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Nordion.csv.asm"
      aUNITGroupDataChapter01Verdane      .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Verdane.csv.asm"
      aUNITGroupDataChapter01Brigands     .binclude "data/eventunit/Chapter01/UNITGroupDataChapter01Brigands.csv.asm"
      aUNITGroupDataChapter02Start        .binclude "data/eventunit/Chapter02/UNITGroupDataChapter02Start.csv.asm"
      aUNITGroupDataChapter02Yellows      .binclude "data/eventunit/Chapter02/UNITGroupDataChapter02Yellows.csv.asm"
      aUNITGroupDataChapter02Anphony       .binclude "data/eventunit/Chapter02/UNITGroupDataChapter02Anphony.csv.asm"
      aUNITGroupDataChapter02Mackily      .binclude "data/eventunit/Chapter02/UNITGroupDataChapter02Mackily.csv.asm"
      aUNITGroupDataChapter02Agusti       .binclude "data/eventunit/Chapter02/UNITGroupDataChapter02Agusti.csv.asm"
      aUNITGroupDataChapter03Start        .binclude "data/eventunit/Chapter03/UNITGroupDataChapter03Start.csv.asm"
      aUNITGroupDataChapter03Sylvale      .binclude "data/eventunit/Chapter03/UNITGroupDataChapter03Sylvale.csv.asm"
      aUNITGroupDataChapter03Thracia      .binclude "data/eventunit/Chapter03/UNITGroupDataChapter03Thracia.csv.asm"
      aUNITGroupDataChapter03Orgahil      .binclude "data/eventunit/Chapter03/UNITGroupDataChapter03Orgahil.csv.asm"
      aUNITGroupDataChapter03DozelFrisia  .binclude "data/eventunit/Chapter03/UNITGroupDataChapter03DozelFrisia.csv.asm"
      aUNITGroupDataChapter04Start        .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Start.csv.asm"
      aUNITGroupDataChapter04Donovan      .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Donovan.csv.asm"
      aUNITGroupDataChapter04Pamela       .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Pamela.csv.asm"
      aUNITGroupDataChapter04Manya       .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Manya.csv.asm"
      aUNITGroupDataChapter04Andre       .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Andre.csv.asm"
      aUNITGroupDataChapter04Zaxon        .binclude "data/eventunit/Chapter04/UNITGroupDataChapter04Zaxon.csv.asm"
      aUNITGroupDataChapter05Start        .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Start.csv.asm"
      aUNITGroupDataChapter05Leinster     .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Leinster.csv.asm"
      aUNITGroupDataChapter05Finola      .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Finola.csv.asm"
      aUNITGroupDataChapter05Velthomer    .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Velthomer.csv.asm"
      aUNITGroupDataChapter05Belhalla     .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Belhalla.csv.asm"
      aUNITGroupDataChapter05Thracia      .binclude "data/eventunit/Chapter05/UNITGroupDataChapter05Thracia.csv.asm"
      aUNITGroupDataChapter06Start        .binclude "data/eventunit/Chapter06/UNITGroupDataChapter06Start.csv.asm"
      aUNITGroupDataChapter06Ganeishire   .binclude "data/eventunit/Chapter06/UNITGroupDataChapter06Ganeishire.csv.asm"
      aUNITGroupDataChapter06Ribaut       .binclude "data/eventunit/Chapter06/UNITGroupDataChapter06Ribaut.csv.asm"
      aUNITGroupDataChapter07Start        .binclude "data/eventunit/Chapter07/UNITGroupDataChapter07Start.csv.asm"
      aUNITGroupDataChapter07Opening      .binclude "data/eventunit/Chapter07/UNITGroupDataChapter07Opening.csv.asm"
      aUNITGroupDataChapter07Mergen       .binclude "data/eventunit/Chapter07/UNITGroupDataChapter07Mergen.csv.asm"
      aUNITGroupDataChapter07Ulster       .binclude "data/eventunit/Chapter07/UNITGroupDataChapter07Ulster.csv.asm"
      aUNITGroupDataChapter08Start        .binclude "data/eventunit/Chapter08/UNITGroupDataChapter08Start.csv.asm"
      aUNITGroupDataChapter08Opening      .binclude "data/eventunit/Chapter08/UNITGroupDataChapter08Opening.csv.asm"
      aUNITGroupDataChapter08Meath        .binclude "data/eventunit/Chapter08/UNITGroupDataChapter08Meath.csv.asm"
      aUNITGroupDataChapter08Febal       .binclude "data/eventunit/Chapter08/UNITGroupDataChapter08Febal.csv.asm"
      aUNITGroupDataChapter09Start        .binclude "data/eventunit/Chapter09/UNITGroupDataChapter09Start.csv.asm"
      aUNITGroupDataChapter09Opening      .binclude "data/eventunit/Chapter09/UNITGroupDataChapter09Opening.csv.asm"
      aUNITGroupDataChapter09Travant      .binclude "data/eventunit/Chapter09/UNITGroupDataChapter09Travant.csv.asm"
      aUNITGroupDataChapter09Galatia       .binclude "data/eventunit/Chapter09/UNITGroupDataChapter09Galatia.csv.asm"
      aUNITGroupDataChapter09Thracia      .binclude "data/eventunit/Chapter09/UNITGroupDataChapter09Thracia.csv.asm"
      aUNITGroupDataChapter10Opening1     .binclude "data/eventunit/Chapter10/UNITGroupDataChapter10Opening1.csv.asm"
      aUNITGroupDataChapter10Opening2     .binclude "data/eventunit/Chapter10/UNITGroupDataChapter10Opening2.csv.asm"
      aUNITGroupDataChapter10Miletos      .binclude "data/eventunit/Chapter10/UNITGroupDataChapter10Miletos.csv.asm"
      aUNITGroupDataChapter10Chalphy      .binclude "data/eventunit/Chapter10/UNITGroupDataChapter10Chalphy.csv.asm"
      aUNITGroupDataChapterFinalOpening   .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalOpening.csv.asm"
      aUNITGroupDataChapterFinalDozel     .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalDozel.csv.asm"
      aUNITGroupDataChapterFinalYngvi     .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalYngvi.csv.asm"
      aUNITGroupDataChapterFinalFrisia    .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalFrisia.csv.asm"
      aUNITGroupDataChapterFinalVelthomer .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalVelthomer.csv.asm"
      aUNITGroupDataChapterFinalBelhalla  .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalBelhalla.csv.asm"
      aUNITGroupDataChapterFinalThracia   .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalThracia.csv.asm"
      aUNITGroupDataChapterFinalUnused    .binclude "data/eventunit/ChapterFinal/UNITGroupDataChapterFinalUnused.csv.asm"

      ; 81/EBBC: unreferenced. Two bytes, then UNIT groups in the format of the ones
      ; above (structUNITEntry: character, X, Y, leader flag, AI, faction slot,
      ; formation; $FFFF ends a group) that no chapter uses, then zeros to the end
      ; of the bank.
      aUnused81EBBC .byte $03, $03

      aUNITGroupDataUnused81EBBE
        .word $01AD
        .byte 12, 16, 0, 1, 3, 4
        .word $01AD
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A8
        .byte 9, 16, 0, 1, 3, 1
        .word $01A8
        .byte 10, 16, 0, 1, 3, 2
        .word $01A8
        .byte 11, 16, 0, 1, 3, 3
        .word $01A8
        .byte 12, 16, 0, 1, 3, 4
        .word $01A8
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A5
        .byte 11, 16, 0, 1, 3, 3
        .word $01A5
        .byte 12, 16, 0, 1, 3, 4
        .word $01A5
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01AA
        .byte 11, 16, 0, 1, 3, 3
        .word $01AA
        .byte 12, 16, 0, 1, 3, 4
        .word $01AA
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01AA
        .byte 9, 16, 0, 1, 3, 1
        .word $01AA
        .byte 10, 16, 0, 1, 3, 2
        .word $01AA
        .byte 11, 16, 0, 1, 3, 3
        .word $01AA
        .byte 12, 16, 0, 1, 3, 4
        .word $01AA
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A6
        .byte 61, 54, 0, 1, 4, 0
        .word $01A7
        .byte 62, 53, 0, 1, 4, 0
        .word $01A8
        .byte 62, 55, 0, 1, 4, 0
        .word $01A2
        .byte 8, 16, 1, 1, 3, 0
        .word $01A3
        .byte 9, 16, 0, 1, 3, 1
        .word $01A3
        .byte 10, 16, 0, 1, 3, 2
        .word $01A3
        .byte 11, 16, 0, 1, 3, 3
        .word $01A3
        .byte 12, 16, 0, 1, 3, 4
        .word $01A3
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A5
        .byte 60, 58, 0, 1, 2, 6
        .word $01A5
        .byte 59, 61, 0, 1, 2, 7
        .word $01A5
        .byte 59, 59, 0, 1, 2, 8
        .word $01A5
        .byte 58, 60, 0, 1, 2, 9
        .word $01A6
        .byte 61, 54, 0, 1, 4, 0
        .word $01A7
        .byte 62, 53, 0, 1, 4, 0
        .word $01A8
        .byte 62, 55, 0, 1, 4, 0
        .word $01A2
        .byte 8, 16, 1, 1, 3, 0
        .word $01A3
        .byte 9, 16, 0, 1, 3, 1
        .word $01A3
        .byte 10, 16, 0, 1, 3, 2
        .word $01A3
        .byte 11, 16, 0, 1, 3, 3
        .word $01A3
        .byte 12, 16, 0, 1, 3, 4
        .word $01A3
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A3
        .byte 10, 16, 0, 1, 3, 2
        .word $01A3
        .byte 11, 16, 0, 1, 3, 3
        .word $01A3
        .byte 12, 16, 0, 1, 3, 4
        .word $01A3
        .byte 13, 16, 0, 1, 3, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A6
        .byte 62, 55, 0, 1, 2, 0
        .word $01A0
        .byte 8, 16, 1, 1, 2, 0
        .word $01A1
        .byte 9, 16, 0, 1, 2, 1
        .word $01A1
        .byte 10, 16, 0, 1, 2, 2
        .word $01A1
        .byte 11, 16, 0, 1, 2, 3
        .word $01A1
        .byte 12, 16, 0, 1, 2, 4
        .word $01A1
        .byte 13, 16, 0, 1, 2, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $01A1
        .byte 11, 16, 0, 1, 2, 3
        .word $01A1
        .byte 12, 16, 0, 1, 2, 4
        .word $01A1
        .byte 13, 16, 0, 1, 2, 5
        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .word $FFFF
        .byte 0, 0, 0, 0, 0, 0

        .dsection WeaponKillsHelpersSection

        .dsection KeeperDialogueHelpersSection

        .dsection ItemDescriptionsUIHelpersSection

        .dsection ModBank81Section ; for mods: mod/mod.asm

        #END_BANK $81

    .here

    * = $028000
    .logical $828000

      .dsection ProcEngineSection
      .dsection ProcCodeSection
      .dsection FadeProcsSection
      .dsection DecompressToBufferProcSection

      .dsection ProcScript8283E3Section

      .dsection ProcFadeOutAndChangeSongInitSection

      .dsection ProcFadeOutAndChangeSongCycle2Section

      .dsection ProcFadeOutAndChangeSongCycle3Section

      .dsection ProcScript828429Section

      .dsection ProcEventWaitMapSpritesHaltingSection
      .dsection DialogueSection

      .dsection ProcDialogueInitSection

      .dsection ProcDialogueCycle1Section

      .dsection DialogueSlotAPressArrowsSection

      .dsection StartDialogueWithBoxGraphicsSection

      .dsection StartConversationDialogueSection

      .dsection ProcDialogueCodeSection
      .dsection CastleNamePopUpSection

      .dsection ProcScript828865Section

      .dsection ProcDemoSkipFadeOutInitSection

      .dsection ProcDemoSkipFadeOutCycle2Section

      .dsection ProcScript8288E7Section

      .dsection ProcDialogueWithBGFromPointerSection

      .dsection ProcDialogueWithBGFromPointerInitSection

      .dsection DialogueWithBGSection

      .dsection ProcEventWaitFadeToMapSection

      .dsection ProcHaltEventSection

      .dsection ProcHaltEventInitSection

      .dsection ProcEventWaitFlag7F4C07Bit10Section

      .dsection ProcEventWaitFlag7F4C07Bit10InitSection

      .dsection ProcEventWaitFlag7F4C07Bit10CodeSection

      .dsection ProcScript828B61Section

      .dsection ProcEventBerserkCastInitSection

      .dsection ProcScript828BA7Section

      .dsection ProcEventWaitBattleSceneEndSection

      .dsection ProcEventWaitBattleSceneEndInitSection

      .dsection ProcEventWaitBattleSceneEndCodeSection
      .dsection ProcEventWaitFirstGenerationEndingSection

      .dsection ProcEventWaitFirstGenerationEndingInitSection

      .dsection ProcEventWaitFirstGenerationEndingCodeSection

      .dsection ProcEventPaletteSwapSection

      .dsection ProcEventPaletteSwapInitSection

      .dsection ProcEventSmoothMapScrollSection

      .dsection InitEventSmoothMapScrollStepSection

      .dsection ProcEventShowEmptyMapSection

      .dsection EventScrollFadeProcSection

      .dsection EventPauseProcSection

      .dsection ProcEventWaitButtonPressSection

      .dsection ProcEventNoOpSection

      .dsection ProcEventNoOpInitSection

      .dsection EventScriptLoopStepSection

      .dsection EventFindFreeProcSlotSection

      .dsection Unreferenced829469Section

      .dsection EventHaltProcSection

      ; 829487

      .dsection CreateProcEventWaitFlag7F4C07Bit10Section

      .dsection FreeMapBattleProcAndClearSpritesSection

      .dsection Unreferenced8294B1Section

      .dsection CreateProcEventWaitBattleSceneEndSection

      .dsection CreateProcFirstGenerationEndingAndWaitSection

      .dsection HDMAEngineSection
      .dsection HDMACodeSection

      .dsection IRQEngineMainActionTableSection

      .dsection IRQCodeHaltSection

      .dsection Unreferenced82E030Section

      .dsection ResetIRQEngineSection

      .dsection EnableIRQEngineSection

      .dsection DisableIRQEngineSection

      .dsection IRQEngineCreateEntrySection

      .dsection Unreferenced82E120Section

      .dsection IRQEngineStubSection

      .dsection IRQEngineSyncAndSortSection

      .dsection RunIRQEngineSection

      .dsection IRQEngineProgramNextEntrySection

      .dsection IRQEngineStepSlotCodeSection

      .dsection ResetRAMStructAndAreaVariablesSection

      .dsection RAMStructSection

      .dsection MoveRAMStructEntryToFirstSection

      .dsection MoveRAMStructEntryToLastSection

      .dsection MoveRAMStructEntryPrevSection

      .dsection MoveRAMStructEntrySection

      .dsection RAMStructAccessSection

      .dsection LoadRAMStructEntryToScratchSection

      .dsection Unreferenced82EB4CSection

      .dsection Unreferenced82EC70Section

      .dsection RAMAreaHeaderSection

      .dsection Unreferenced82EDBBSection

      .dsection RAMAreaSection

      .dsection Unreferenced82F207Section

      .dsection ResetMenuOptionStackSection

      .dsection PushMenuOptionListSection

      .dsection PopMenuOptionListSection

      .dsection AddMenuOptionSection

      .dsection LoadCurrentMenuOptionRAMStructSection

      .dsection HandleMenuOptionInputSection

      .dsection GetSelectedMenuOptionCoordinatesSection

      .dsection Unreferenced82F4BFSection

      .dsection UNITGroupPointerSection

      .dsection Unreferenced82F4F9Section

      .dsection CopyOffsetTableEntrySection

      .dsection Unreferenced82F54FSection

      .dsection OffsetTableSection

      .dsection Unreferenced82F7A2Section

      .dsection EpilogueEndingsSection

      .dsection ModBank82Section ; for mods: mod/mod.asm

      #END_BANK $82

    .here

    * = $038000
    .logical $838000

      aMainDataOffsets .block ; 83/8000

        CharacterNameOffsets    .word <>aCharacterNameOffsets     - aMainDataOffsets ; $00
        CharacterDataOffsets    .word <>aCharacterDataOffsets     - aMainDataOffsets ; $02
        ClassNameOffsets        .word <>aClassNameOffsets         - aMainDataOffsets ; $04
        ClassDataOffsets        .word <>aClassDataOffsets         - aMainDataOffsets ; $06
        MovementCostOffsets     .word <>aMovementCostOffsets      - aMainDataOffsets ; $08
        TerrainAvoidOffsets     .word <>aTerrainAvoidOffsets      - aMainDataOffsets ; $0A
        ItemNameOffsets         .word <>aItemNameOffsets          - aMainDataOffsets ; $0C
        ItemDescriptionOffsets  .word <>aItemDescriptionOffsets   - aMainDataOffsets ; $0E
        ItemDataOffsets         .word <>aItemDataOffsets          - aMainDataOffsets ; $10
        Entry12Unused           .word <>aMainDataEntry12Unused    - aMainDataOffsets ; $12, read by nothing
        FactionNameOffsets      .word <>aFactionNameOffsets       - aMainDataOffsets ; $14
      .bend

      aClassWeaknessTable                                                                                 ; 83/8016
        ; By class ID: the effectiveness bits of weapons against the class.
        #ClassWeakness ; data/class/ClassTables.csv
      aClassMapSpriteAssignmentOffsets .binclude "data/offset/ClassMapSpriteAssignmentOffsets.csv.asm"  ; 83/805E
      aClassMapSpriteAssignment .include "data/class/ClassMapSpriteAssignment.asm"                      ; 83/80EE
      aPromotionTable                                                                                     ; 83/833C
        ; By playable character ID less 1: the class the character promotes to ($FF: none).
        #PromotionTable ; data/character/PlayableCharacterTables.csv
      aTerrainNameOffsets .include "data/offset/TerrainNameOffsets.csv.asm"                             ; 83/837B
      aTerrainNames .binclude "text/menutext/TerrainNames.asm"                                            ; 83/83AF
      aMaleLoveDataIDs .include "data/character/MaleLoveDataIDs.csv.asm"                                ; 83/848D
        .sint -1
      aFemaleLoveDataIDs .include "data/character/FemaleLoveDataIDs.csv.asm"                            ; 83/84DB
        .sint -1
      aLoveBaseOffsets .include "data/offset/LoveBaseOffsets.csv.asm"                                   ; 83/850F
      aGen1LoveBases .binclude "data/character/Gen1LoveBases.csv.asm"                                   ; 83/8541
      aGen2LoveBases .binclude "data/character/Gen2LoveBases.csv.asm"                                   ; 83/85C8
      aLoveGrowthOffsets  .include "data/offset/LoveGrowthOffsets.csv.asm"                              ; 83/8738
      aGen1LoveGrowths .binclude "data/character/Gen1LoveGrowths.csv.asm"                               ; 83/876A
      aGen2LoveGrowths .binclude "data/character/Gen2LoveGrowths.csv.asm"                               ; 83/87F1
      aUnused838961 .binclude "data/character/Unused838961.asm"                                                 ; 83/8961
      aChildrenDataOffsets .binclude "data/offset/ChildrenDataOffsets.csv.asm"                          ; 83/8993
      aChildrenData .binclude "data/character/ChildrenData.csv.asm"                                     ; 83/89A5
      aHolyBloodGrowthBoostsOffsets .binclude "data/offset/HolyBloodDataOffsets.csv.asm"                ; 83/89C9
      aHolyBloodData .binclude "data/character/HolyBloodData.csv.asm"                                        ; 83/89E3
      aClassNameOffsets .include "data/class/ClassNameOffsets.csv.asm"                                 ; 83/8AB3
      aClassNames .binclude "text/menutext/ClassNames.asm"                                                ; 83/8B43
      aClassDataOffsets .binclude "data/offset/ClassDataOffsets.csv.asm"                                 ; 83/8F35
      aClassData .binclude "data/class/ClassData.csv.asm"                                               ; 83/8FC5
      aMovementCostOffsets .binclude "data/offset/MovementCostOffsets.csv.asm"                           ; 83/987D
      aMovementCost .binclude "data/terrain/MovementCost.csv.asm"                                       ; 83/989B
      aTerrainAvoidOffsets .include "data/offset/TerrainAvoidOffsets.csv.asm"                           ; 83/9A21
      aTerrainAvoid .binclude "data/terrain/TerrainAvoid.csv.asm"                                       ; 83/9A25
      aCharacterNameOffsets .include "data/character/CharacterNameOffsets.csv.asm"                         ; 83/9A59
      aCharacterNames .binclude "text/menutext/CharacterNames.asm"                                        ; 83/9ECD
      aCharacterDataOffsets .binclude "data/offset/CharacterDataOffsets.csv.asm"                         ; 83/ADF5
      aCharacterData .binclude "data/character/CharacterData.csv.asm"                                   ; 83/B267
      .dsection MainDataEntry12UnusedSection
      aFactionNameOffsets .include "data/offset/FactionNameOffsets.csv.asm"                             ; 83/D8E8
      aFactionNames .binclude "text/menutext/FactionNames.asm"                                            ; 83/D956
      aItemNameOffsets .include "data/item/ItemNameOffsets.csv.asm"                                   ; 83/DC12
      aItemNames .binclude "text/menutext/ItemNames.asm"                                                  ; 83/DD26
      aItemDescriptionOffsets .include "data/item/ItemDescriptionOffsets.csv.asm"                     ; 83/E2E8
      aItemDescriptions .binclude "text/menutext/ItemDescriptions.asm"                                    ; 83/E3FC
      aItemDataOffsets .binclude "data/offset/ItemDataOffsets.csv.asm"                                   ; 83/E9D0
      aItemData .binclude "data/item/ItemData.csv.asm"                                                  ; 83/EAE4
      aPlayerItemTable .include "data/item/PlayerItemTable.csv.asm"                                     ; 83/F489
      .sint -1
      aCastleNameOffsets .include "data/offset/CastleNameOffsets.csv.asm"                               ; 83/F517
      aCastleNames .binclude "text/menutext/CastleNames.asm"                                              ; 83/F573

      .dsection SwapToMainDataBankSection

        .dsection ModBank83Section ; for mods: mod/mod.asm

        #END_BANK $83

    .here

    * = $048000
    .logical $848000

      .dsection GenerationTransferSection

      .dsection UnitsSection

      .dsection GetCharacterWinCountSection

      .dsection FindCharacterByGenerationIDSection

      .dsection GetUnitByCoordinatesSection

      .dsection DeployUnitByPlaceholderIDSection

      .dsection LoadUNITGroupMapSpritesSection

      .dsection TargetFilterRoutinesSection

      .dsection CheckUnitPassesTargetFilterSection

      .dsection LoversSection

      .dsection CalculateTacticsRankingSection

      .dsection FatherChildrenSection

      .dsection MoveCursorToTileSection

      .dsection CheckUnitsMarriedToEachOtherSection
      .dsection EvaluateSpecifiedRankingScoreSection

      .dsection GetTerrainNamePointerSection

      .dsection UnitCreationSection

      .dsection UnitDataSection

      .dsection SaveSelectedUnitTotalStatsSection

      .dsection LoadExtendedCharacterDataFromBufferSection

      .dsection UnitStatsSection

      .dsection StatsUnusedStubsSection
      .dsection GetSelectedUnitFactionNameIDSection

      .dsection UnitClassInfoSection

      .dsection LoadCharacterROMDataFromBufferSection

      .dsection UnitCharacterInfoSection

      .dsection UnitHPAndDeathSection

      .dsection ActionLevelUpSection

      .dsection StartCastleClassChangeSection

      .dsection ClassChangeSetUpActionStructSection

      .dsection LevelUpSection

      .dsection SortieUnitFromCastleSection

      .dsection SortieUnitNorthOfCastleSection

      .dsection GetTurnStartEffectsByStatusSection

      .dsection GetChurchHealingSection

      .dsection GetCastleHealingAmountSection

      .dsection UnitStateSection

      .dsection StartInventoryStaffTargetSelectionSection

      .dsection RepairSelectedUnitItemSection

      .dsection UnitInventoryStateSection

      .dsection StartArenaBattleSection

      .dsection GetArenaBattleResultSection

      .dsection HandleArenaExitEventSection

      .dsection BuildCastleActionRoundsSection

      .dsection BuildCastleDanceRoundsSection

      .dsection CastleGiveMoneySection

      .dsection UnitDeathSection

      .dsection CheckCanTalkSection

      .dsection CheckTalkTargetHereSection

      .dsection FindTalkTargetsSection

      .dsection StopGuardingCastleSection

      .dsection ChildUnitSection

      .dsection StartBattleSceneOrMapBattleSection
      .dsection CheckIfBattleAnimationOFFSection

      .dsection FactionSection

      .dsection SetFactionSlotLocationIDSection

      .dsection RunTurnStartEffectsForAllUnitsInFactionSection

      .dsection FactionRelationsSection

      .dsection TurnStartLoveGrowthHelpersSection

      .dsection ListFactionSlotUnitsByGenerationIDSection

      .dsection FactionUnitsSection

      .dsection CheckFactionTakesPhaseSection

      .dsection SetFactionSlotUnitsMapAnimationSection

      .dsection DeploymentSection

      .dsection EnterTargetLocationSection

      .dsection UnitCastleSection

      .dsection UnitReturnToHomeCastleSection

      .dsection QueueUnitRelocationToCastleSection

      .dsection UnitVisitTownSection

      .dsection UnitVisitVillageSection

      .dsection UnitSeizeCastleSection

      .dsection StartGuardingCastleAtUnitSection

      .dsection UnitGuardCastleSection

      .dsection SetMapActionModeGuardSection

      .dsection UnitReturnIntoCastleSection

      .dsection UnitTalkSection

      .dsection UnitDismountSection

      .dsection FieldedUnitFactionSection

      .dsection UnitHelpSection

      .dsection ReturnDeploymentToSavedTileSection

      .dsection RequestUnitMenuMode2Section

      .dsection RequestUnitMenuMode1Section

      .dsection BattleSection

      .dsection ActionStructStaffEffectRefreshSection

      .dsection StaffEffectClearStatusSection

      .dsection BattleEffectsSection

      .dsection InventorySection

      .dsection CheckInventorySlotStaffUsableSection

      .dsection BuildCastleStaffSlotListsSection

      .dsection BattleStatsSection

      .dsection GetSelectedUnitFirstWeaponHitSection

      .dsection GetSelectedUnitFirstWeaponCritSection

      .dsection GetSelectedUnitFirstWeaponWeightUnusedSection

      .dsection FindTargetsForItemRangeSection

      .dsection ModBank84Section ; for mods: mod/mod.asm

      #END_BANK $84

    .here

    * = $058000
    .logical $858000

      .dsection DialogueBoxTilemapSection

      .dsection LoadMapMenuDataFromProcSection

      .dsection MapMenuSaveMapStateSection

      .dsection MoveMapMenuToCursorSection

      .dsection StallProcUntilMapMenuDataLoadedSection

      .dsection ProcCycleMapMenuWaitForPaletteGraphicFinishSection

      .dsection ProcScript858398Section

      .dsection ListMenuProcInitSection

      .dsection ListMenuProcFirstCycleSection

      .dsection ListMenuProcSetUpSection

      .dsection ListMenuProcHandleInputSection

      .dsection ListMenuProcEndSection

      .dsection ProcScript8584AASection

      .dsection ListMenuProcPushOptionsSection

      .dsection KeepUnitMenuAwayFromCursorSection

      .dsection CheckListMenuIdleSection

      .dsection DrawMenuOptionsSection

      .dsection DrawMapMenuNumber100Section

      .dsection MapMenuNumber100TilesSection

      .dsection DrawSelectedUnitNameInMapMenuSection

      .dsection DrawSelectedUnitFactionInMapMenuSection

      .dsection DrawItemNameInMapMenuSection

      .dsection DrawCastleNameInMapMenuSection

      .dsection DrawListCursorAtIndexSection

      .dsection CloseMapMenuFromProcSection

      .dsection InitMapMenuProcAndTileBaseSection

      .dsection RunMapMenuUploadIfEnabledSection

      .dsection MoveMapMenuSection

      .dsection ShowMapMenuSection

      .dsection ResizeMapMenuSection

      .dsection DrawMapMenuSection

      .dsection MoveMapMenuFrameSection

      .dsection ResizeMapMenuFrameSection

      .dsection MapMenuBuildTilemapSection

      .dsection BeginMapMenuFrameSection

      .dsection MapMenuFrameTilemapDataSection

      .dsection EndMapMenuFrameSection

      .dsection MapMenuFrameType0FillSection

      .dsection DrawMapMenuFrameType1Section

      .dsection MapMenuFrameType1FillSection

      .dsection DrawMapMenuFrameType2Section

      .dsection MapMenuFrameType2FillSection

      .dsection DrawMapMenuFrameType3Section

      .dsection MapMenuFrameType3FillSection

      .dsection DrawMapMenuFrameType5Section

      .dsection MapMenuFrameType5FillSection

      .dsection MapMenuTypeDialogueSection

      .dsection UploadDirtyMapMenuRowsSection

      .dsection BattleForecastTargetTilemapDataSection

      .dsection ProcBattleForecastTargetInitSection

      .dsection BattleForecastLevelTextSection

      .dsection ProcBattleForecastTargetCycleSection

      .dsection BattleForecastCheckCloseSection

      .dsection BattleForecastAvoidCursorSection

      .dsection BattleForecastSlashTextSection

      .dsection ProcBattleForecastAttackerInitSection

      .dsection ProcBattleForecastAttackerCycleSection

      .dsection BattleForecastDrawAttackerSection

      .dsection MapItemListDataSection

      .dsection ProcMapItemListSection

      .dsection ProcMapItemListInitSection

      .dsection MapItemListDrawItemsSection

      .dsection ProcMapItemListShowPortraitSection

      .dsection ProcMapItemListShowDetailsSection

      .dsection ProcMapItemListLoadIconsSection

      .dsection ProcMapItemListBeginInputSection

      .dsection ProcMapItemWeaponStatsSection

      .dsection ProcMapItemWeaponStatsInitSection

      .dsection WeaponStatsLabel1TopTilesSection

      .dsection ProcMapItemWeaponStatsDrawSection

      .dsection ItemListUpArrowTextSection

      .dsection ProcMapItemWeaponStatsCycleSection

      .dsection MapItemWeaponStatsDrawRankIconSection

      .dsection ProcMapItemWeaponStatsCodeSection

      .dsection SetMapMenuTextColorsSection

      .dsection MapMenuTextColorsSection

      .dsection RestoreMapMenuTextColorsSection

      .dsection CreateUnitWindowAndTerrainWindowProcsSection

      .dsection LoadWindowPaletteColorsSection

      .dsection DialogueBoxMapMenuTilemapDataSection

      .dsection DialogueBoxMapMenuDataSection

      .dsection DialogueBoxSection

      .dsection CloseDialogueBoxSection

      .dsection MapMenuGradientHDMAInfoSection

      .dsection MapMenuGradientHDMAInitSection

      .dsection MapMenuGradientSkipLinesSection

      .dsection MapMenuGradientBuildSection

      .dsection WriteMapMenuGradientScanlineCountSection

      .dsection FreeHDMAEntry0Section

      .dsection StartMapMenuGradientSection

      .dsection BeginMapMenuOpeningSection

      .dsection MapMenuOpeningStylesSection

      .dsection BeginMapMenuOpeningFromLeftSection

      .dsection BeginMapMenuOpeningStyle2Section

      .dsection BeginMapMenuOpeningNoneSection

      .dsection StepMapMenuOpeningSection

      .dsection MapMenuOpeningStepStylesSection

      .dsection GetMapMenuOpeningWidthSection

      .dsection StepMapMenuOpeningFromLeftSection

      .dsection GetMapMenuClosingWidthSection

      .dsection StepMapMenuOpeningNoneSection

      .dsection ProcMapTextBoxInitSection

      .dsection ProcMapTextBoxCycleSection

      .dsection DrawTwoMapMenuTextLinesSection
      .dsection GetMenuTextStringLengthSection

      .dsection HideMapMenuLayersSection

      .dsection ProcItemDescriptionBoxSection

      .dsection ProcItemDescriptionBoxInitSection

      .dsection CloseItemDescriptionBoxSection

      .dsection ChangeItemDescriptionBoxSection

      .dsection SavePromptDataSection

      .dsection ProcScript85A47FSection

      .dsection ProcSavePromptInitSection

      .dsection SavePromptTextSection

      .dsection ProcSavePromptWaitSection

      .dsection ProcSavePromptCycleSection

      .dsection ProcScript85A5BDSection

      .dsection OpenSavePromptSection

      .dsection UnitAnimationMenuDataSection

      .dsection ProcUnitAnimationMenuSection

      .dsection ProcUnitAnimationMenuInitSection

      .dsection UnitAnimationMenuTitleSection

      .dsection ProcUnitAnimationMenuWaitSection

      .dsection ProcUnitAnimationMenuCodeSection

      .dsection ProcAllUnitsAnimationMenuSection

      .dsection ProcAllUnitsAnimationMenuInitSection

      .dsection AllUnitsAnimationMenuRealTextSection

      .dsection ProcAllUnitsAnimationMenuCycleSection

      .dsection DialogueBoxHDMASection

      .dsection FreeDialogueBoxHDMAIfFinishedSection

      .dsection CheckDialogueBoxesClosedSection

      .dsection FreeDialogueBoxesSection

      .dsection MapBattleExperienceWindowHDMAInfoSection

      .dsection MapBattleExperienceWindowHDMAInitSection

      .dsection BuildMapBattleExperienceWindowHDMATableSection

      .dsection FreeHDMAEntryByIndexSection

      .dsection ProcPhaseBannerSection

      .dsection PhaseBannerData85ABFEUnusedSection

      .dsection ProcPhaseBannerInitSection

      .dsection ProcPhaseBannerLoadGraphicsSection

      .dsection ProcPhaseBannerDrawFrameSection

      .dsection PhaseBannerPhaseTextSection

      .dsection ProcPhaseBannerSlideInSection

      .dsection PhaseBannerCheckSkipSection

      .dsection ProcScript85AEACSection

      .dsection PhaseBannerSlideInHDMAInfoSection

      .dsection PhaseBannerSlideInHDMAInitSection

      .dsection PhaseBannerHDMACodeSection

      .dsection PhaseBannerSlideOutHDMAInitSection

      .dsection PhaseBannerDrawEmblemSection

      .dsection PhaseBannerSavePalettesSection

      .dsection PhaseBannerRestorePalettesSection

      .dsection PhaseBannerLoadColoursSection

      .dsection PhaseBannerTextPalettesSection

      .dsection PhaseBannerLoadFrameColoursSection

      .dsection PhaseBannerFramePalettesSection

      .dsection OpenInventoryFullMenuSection

      .dsection ProcInventoryFullMenuSection

      .dsection ProcInventoryFullMenuInitSection

      .dsection ProcInventoryFullMenuCycleSection

      .dsection ProcInventoryFullMenuWaitAnswerSection

      .dsection ProcScript85B2D8Section

      .dsection InventoryFullMenuLoadIconsSection

      .dsection InventoryFullMenuDepositSection

      .dsection InventoryFullMenuHideWindowsSection

      .dsection HideProcMapMenuSection

      .dsection InventoryFullMenuShowWindowsSection

      .dsection ShowProcMapMenuSection

      .dsection InventoryFullMenuCloseQuestionSection

      .dsection CloseProcMapMenuSection

      .dsection InventoryFullMenuGetAnswerSection

      .dsection InventoryFullMenuGetItemsSection

      .dsection InventoryFullMenuEquippedTextSection

      .dsection SetTileBaseForObtainableItemSection

      .dsection OpenInventoryFullMessageSection

      .dsection ProcInventoryFullConfirmSection

      .dsection ProcScript85B63BSection

      .dsection ProcInventoryFullMessageInitSection

      .dsection InventoryFullMessageText1Section

      .dsection ProcInventoryFullMessageCycleSection

      .dsection ProcScript85B6E1Section

      .dsection InventoryFullNewItemTilemapDataSection

      .dsection ProcInventoryItemWindowInitSection

      .dsection InventoryItemWindowEquippedTextSection

      .dsection ProcInventoryItemWindowCycleSection

      .dsection ProcScript85B7CFSection

      .dsection GetCenteredTextBoxPlacementSection

      .dsection BuildMapMenuDialogueBoxSection

      .dsection OpenGoldPopUpSection

      .dsection GoldPopUpTilemapDataSection

      .dsection GoldPopUpDataSection

      .dsection ProcScript85B8FASection

      .dsection ProcGoldPopUpInitSection

      .dsection GoldPopUpTextSection

      .dsection ProcGoldPopUpShowSection

      .dsection ProcGoldPopUpCheckSkipSection

      .dsection SeizePopUpTilemapDataSection

      .dsection ProcSeizePopUpSection

      .dsection ProcSeizePopUpInitSection

      .dsection SeizePopUpTextSection

      .dsection ProcSeizePopUpWaitMusicSection

      .dsection ProcSeizePopUpWaitToShowSection

      .dsection OpenSeizePopUpSection

      .dsection ProcScript85BB52Section

      .dsection ProcMapPopUpWindowInitSection

      .dsection OpenMapPopUpWindowSection

      .dsection OpenItemPopUpSection

      .dsection ProcItemPopUpSection

      .dsection ProcItemPopUpInitSection

      .dsection ItemObtainedTextSection

      .dsection InitMapMenuProcSection

      .dsection SignedDivide16By16R13Section

      .dsection InitDialogueBoxHDMASection

      .dsection UpdateDialoguePortraitOverlayTilesSection

      .dsection DialoguePortraitOverlayTileOffsetsSection

      .dsection UploadDialoguePortraitOverlayTilesSection

      .dsection DrawExpandingWindowSpritesSection

      .dsection ExpandingWindowStepSizesSection
      .dsection ExpandingWindowSpritesSection
      .dsection ProcScript85C01FSection
      .dsection ProcExpandingWindowAnimationInitSection

      .dsection ClosePopUpWindowAndRestoreMapSection

      .dsection SetPopUpWindowCloseOnCycleSection

      .dsection HideMapWindowsSection

      .dsection ShowMapWindowsSection

      .dsection GetMapWindowPositionSection

      .dsection MapWindowTextTilemapDataSection

      .dsection ClearMapWindowSection

      .dsection InitMapWindowProcSection

      .dsection ProcScript85C33DSection

      .dsection ProcTerrainWindowInitSection

      .dsection KeepTerrainWindowAwayFromCursorSection

      .dsection SetWindowColoursByRelationSection

      .dsection Data85C51BSection

      .dsection DrawTerrainNameSection

      .dsection ProcScript85C652Section

      .dsection ProcUnitWindowInitSection

      .dsection UnitWindowFindUnitSection

      .dsection PlaceUnitWindowSection

      .dsection UnitWindowHPLabelTilesSection

      .dsection SetUnitWindowColourSection

      .dsection Data85C9B7Section

      .dsection DrawUnitWindowPointerSection

      .dsection RefreshUnitWindowSection

      .dsection ProcScript85CA85Section

      .dsection ProcMapExperienceWindowInitSection

      .dsection ProcMapExperienceWindowIdleSection

      .dsection ProcMapExperienceWindowStartEffectSection

      .dsection ProcMapExperienceWindowShowSection

      .dsection ProcMapExperienceWindowStartCountSection

      .dsection ProcMapExperienceWindowIdle3Section

      .dsection ProcMapExperienceWindowCloseSection

      .dsection ProcMapExperienceWindowEndSection

      .dsection ProcScript85CC62Section

      .dsection GetMapExperienceWindowUnitTileSection

      .dsection ProcScript85CD0CSection

      .dsection ProcScript85CD2DSection

      .dsection ProcMapBattleHPWindowInitSection

      .dsection MapBattleHPWindowReadInputsSection

      .dsection BeginMapBattleHPWindowClosingSection

      .dsection StepMapBattleHPWindowClosingSection

      .dsection ProcMapBattleHPWindowOpenSection

      .dsection ProcMapBattleHPWindowCycleSection

      .dsection ProcScript85D064Section

      .dsection OpenMapBattleHPWindowsSection

      .dsection OpenMapBattleHPWindowRightOnlySection

      .dsection OpenMapBattleHPWindowRightSection

      .dsection OpenMapBattleExperienceWindowSection

      .dsection CheckMapBattleExperienceWindowOpenSection

      .dsection DrawMapMenuTwoRowGaugeSection

      .dsection DrawMapMenuGaugeRowSection

      .dsection MapMenuGaugeTilesSection

      .dsection GetMapMenuGaugeTileSection

      .dsection SetMapBattlePalettesSection

      .dsection MapBattlePaletteSection
      .dsection MapBattleHUDPalette1Section
      .dsection MapBattleHUDPalette2Section

      .dsection RestoreMapBattlePalettesSection

      .dsection ReloadMenuIconGraphicsSection

      .dsection LoadMapBattleHPWindowColoursSection

      .dsection MapBattleHPWindowPalettePointersSection

      .dsection LoadMapBattleHPWindowAccentColoursSection

      .dsection MapBattleHPWindowAccentColourPointersSection

      .dsection DrawMapMenuTileByteStringSection

      .dsection ProcScript85D8AASection

      .dsection ProcMapBattleExperienceWindowInitSection

      .dsection MapBattleExperienceLabelTilesSection

      .dsection ProcMapBattleExperienceWindowWaitSection

      .dsection ProcScript85D9FASection

      .dsection DrawMapMenuGaugeSection

      .dsection GaugeStartTilesSection

      .dsection DrawGaugeTileSection

      .dsection GaugeTilesSection

      .dsection DrawGaugeEndSection

      .dsection GaugeEndTilesSection

      .dsection ProcScript85DAEASection

      .dsection ProcMapBattleTextBoxInitSection

      .dsection MapMenuOpenUnitWindowSection

      .dsection MapMenuTurnEndSection

      .dsection MapMenuOpenSaveSection

      .dsection MapMenuOpenConfigSection

      .dsection ProcScript85DDDBSection

      .dsection ProcMainMapMenuInitSection

      .dsection MainMapMenuProcCycleSection

      .dsection UnitMenuAssaultSection

      .dsection UnitMenuStaffSection

      .dsection UnitMenuEnterSection

      .dsection UnitMenuTownSection

      .dsection UnitMenuVillageSection

      .dsection UnitMenuSeizeSection

      .dsection UnitMenuGuardSection

      .dsection UnitMenuDepartSection

      .dsection UnitMenuDismountSection

      .dsection UnitMenuTalkSection

      .dsection UnitMenuAnimationSection

      .dsection UnitMenuReturnSkillSection

      .dsection UnitMenuHelpSection

      .dsection ProcScript85E1CCSection

      .dsection ProcUnitMenuInitSection

      .dsection UnitMenuCommandChecksSection

      .dsection UnitMenuMoveOptionListDownSection

      .dsection ProcUnitMenuCycleSection

      .dsection UnitMenuCheckEnterSection

      .dsection UnitMenuBuildItemListsSection

      .dsection UnitMenuCheckAttackSection

      .dsection UnitMenuCheckPassSection

      .dsection UnitMenuCheckTalkSection

      .dsection UnitMenuCheckGuardSection

      .dsection UnitMenuCheckMountSection

      .dsection UnitMenuCheckReturnSkillSection

      .dsection UnitMenuCheckHelpSection

      .dsection UnitMenuCheckGiveGoldToArmySection

      .dsection UnitMenuCheckTalkHereSection

      .dsection OpenUnitMenuSection

      .dsection ClearUnitMenuModeFlagsSection

      .dsection OpenUnitMenuMode1Section

      .dsection UseItemFromMapSection

      .dsection DiscardItemFromMapSection

      .dsection ProcItemUseMenuSection

      .dsection ProcItemUseMenuSetUpSection

      .dsection ProcCastleStaffMenuSection

      .dsection ProcCastleStaffMenuSetUpSection

      .dsection CastleStaffMenuChecksSection

      .dsection CastleStaffMenuCheckOutsideSection
      .dsection CastleStaffMenuCheckInsideSection

      .dsection MapMenuEmptyHookSection

      .dsection BattleSceneSpeedHelpersSection

      .dsection AuguryTop3HelpersSection

      .dsection DangerZoneHelpersSection

      .dsection BattleForecastHelpersSection



      g4bppBattleForecastMarkers .binary "gfx/ui/BattleForecastMarkers.4bpp"

      .dsection TalkIndicatorsSection

      dialogueShopAuguryLoveCold .include "text/dialogue/compiled/Shops/ShopAuguryLoveCold.dialogue.txt"
      dialogueShopAuguryLoveNextTwo .include "text/dialogue/compiled/Shops/ShopAuguryLoveNextTwo.dialogue.txt"
      dialogueShopAuguryLoveNextOne .include "text/dialogue/compiled/Shops/ShopAuguryLoveNextOne.dialogue.txt"

      .if LANG != "jpn"
        ; Localized data that must sit in a bank with the low-RAM mirror.
        .dsection SaveMenuConfirmSpritesLocalizedSection
      .endif

      .dsection ModBank85Section ; for mods: mod/mod.asm

      #END_BANK $85

    .here

    * = $068000
    .logical $868000

      .dsection EventEngineSection
      .dsection OpeningLogoStatesSection
      .dsection ChapterEventRAMDataSection
      .dsection ChapterEventConditionDispatchSection
      .dsection ChapterEventConditionTriggersSection
      .dsection ChapterEventConditionFlowSection
      .dsection ChapterEventConditionStateChecksSection
      .dsection ChapterEventConditionUnitsSection
      .dsection ChapterEventConditionTalkTargetsSection
      .dsection ChapterEventConditionMiscSection
      .dsection ChapterEventFlagHelpersSection
      .dsection ChapterEventParametersSection

      .dsection ClearAIEngineRAMSection

      .dsection EnableAIEngineCycleSection

      .dsection AIEngineCycleSection
      .dsection AIAttackSection
      .dsection AIMovementMapSection

      .dsection TraceTargetPathToReachableTileSection

      .dsection TargetPathTileOffsetsSection

      .dsection FillMapBufferSection

      .dsection AIThreatSection

      .dsection AIActionWaitSection

      .dsection AIActionNoOp9Section

      .dsection AIActionEnterHomeCastleSection

      .dsection AIActionRaidVillageSection

      .dsection AIActionSeizeCastleSection

      .dsection AIActionGuardCastleSection

      .dsection AIActionTalkSection

      .dsection AIActionSection

      .dsection AIGetNearestVillageSection

      .dsection AIAction86BA86Section

      .dsection AICheckIfInteractionTileReachableSection

      .dsection AIClosestTileSection

      .dsection AICalculateCastleCombatDamageSection

      .dsection AILowHPSection
      .dsection AIUnitMapSection

      .dsection FillTargetMapWithVillagesSection

      .dsection AIGetClassWeightSection

      .dsection AIClassWeightTableSection

      .dsection AIGetClassTargetPrioritySection

      .dsection AIClassTargetPriorityTableSection

      .dsection AIGetWeaponTriangleScoreSection

      .dsection ChapterEventDataSection

      .dsection ApplyAllActiveMapChangesSection

      .dsection MapChangeBitmasksSection

      .dsection ASMCGiveJuliaLightIfNoWeaponSection
      .dsection ApplyMapTileChangeSection

      aChapterEventPointers .include "data/chapter/ChapterEventPointers.csv.asm" ; 86/C739
      aChapterEventDataPointers .include "data/chapter/ChapterEventDataPointers.csv.asm" ; 86/C760
      aFactionGroupPointers .include "data/chapter/FactionGroupPointers.csv.asm" ; 86/C784

      .dsection Chapter01EventsSection
      .dsection Chapter01EventDataSection
      .dsection Chapter02EventsSection
      .dsection Chapter02EventDataSection
      .dsection Chapter03EventsSection
      .dsection Chapter03EventDataSection
      .dsection Chapter04EventsSection
      .dsection Chapter04EventDataSection
      .dsection Chapter05EventsSection
      .dsection Chapter05EventDataSection
      .dsection Chapter07EventsSection
      .dsection Chapter07EventDataSection
      .dsection Chapter08EventsSection
      .dsection Chapter08EventDataSection
      .dsection Chapter09EventsSection
      .dsection Chapter09EventDataSection
      .dsection ChapterEpilogueEventsSection

      .dsection ModBank86Section ; for mods: mod/mod.asm

      #END_BANK $86

    .here

    ; Compressed streams: generated from gfx/build/C70C80/C70C80.streams by build.sh.
    .include "gfx/build/C70C80/Layout.asm"

    * = $078000
    .logical $878000

      .dsection CodeChecksums878000Section

      .dsection WriteResetSignatureSection

      .dsection InitMapMenusSection

      .dsection EnableMapMenuUploadsSection

      .dsection MapMenu8780F9Section

      .dsection UnlinkMapMenuSection

      .dsection FindLastMapMenuSection

      .dsection LoadMapMenuDataSection

      .dsection LoadMapMenuTilemapDataSection

      .dsection MapMenuVBlankUploadSection

      .dsection GetMapMenuRowsSection

      .dsection GetAllMapMenuRowsSection

      .dsection ClearMapMenuRowsSection

      .dsection RedrawAllMapMenusSection

      .dsection UploadMapMenuDirtyRowsSection

      .dsection MarkAllMapMenuRowsDirtySection

      .dsection MoveMapMenuBG3Section

      .dsection ResizeMapMenuBG3Section

      .dsection GetMapMenuYPositionsSection

      .dsection BringMapMenuToFrontSection

      .dsection RemoveMapMenuSection

      .dsection HandleMapMenuPaletteGraphicsDataSection

      .dsection SetMapMenuTypeSection

      .dsection GetMapMenuPositionSection

      .dsection GetMapMenuTilemapRAMEntryPointerSection

      .dsection FindPreviousMapMenuSection

      .dsection GetMapMenuTileIndexSection

      .dsection DrawMapMenuTileStringSection

      .dsection DrawMapMenuSmallNumberSection

      .dsection DrawMapMenuNumberSection

      .dsection DrawMapMenuTextLineSection
      .dsection ApplyMapMenuPaletteDataSection

      .dsection HandleMapMenuDecompressionDMASection

      .dsection CopyTilemapEntryToBGSection

      .dsection GetTilemapEntrySizeSection

      .dsection GetTilemapEntryWidthSection

      .dsection RemoveMapMenuTilemapRAMEntrySection

      .dsection FillTilemapEntryWithPatternSection

      .dsection DrawSimpleFrameToTilemapEntrySection

      .dsection DrawFancyFrameToTilemapEntrySection

      .dsection DrawTileStringToTilemapEntrySection

      .dsection DrawSmallNumberToTilemapEntrySection

      .dsection TwoDigitDecimalTableSection

      .dsection DrawTallTwoDigitNumberToTilemapEntrySection

      .dsection DrawNumberToTilemapEntrySection

      .dsection DrawMenuTextLineSection

      .dsection MenuFontBankOffsetsSection

      .dsection MenuFontKanjiOverridesSection

      .dsection CheckTalkEventEntryAvailableSection

      .dsection CheckIsTalkTargetOfSection

      .dsection CheckUnitCanSortieSection

      .dsection CheckUnitCanDanceSection

      .dsection CheckCharacterWaitingInHomeCastleSection

      .dsection GetArenaOpponentCharacterIDSection

      .dsection CheckUnitHasBargainSection

      .dsection SkillsSection

      .dsection ClassDataSection

      .dsection InheritanceSection

      .dsection LovePointsSection

      .dsection GetUnitLoverOrTopCandidateSection

      .dsection FindRescueDestinationTileSection

      .dsection EventMovementPlanRouteSection
      .dsection ClearEventMovementTargetMapSection

      .dsection EventMovementTargetDistanceMapSection

      .dsection EventMovementMovementScriptBufferAddressesSection

      .dsection EventMovementDirectionLookupSection

      .dsection EventMovementWriteToMovementScriptBufferSection

      .dsection FindTargetsForSelectedWeaponSection

      .dsection BuildSelectedUnitRangeMapsSection

      .dsection FloodFillMovementMapSection

      .dsection SpreadMovementToNeighboursSection

      .dsection SetRangeMapOriginSection

      .dsection MarkRangeMapColumnBorderSection

      .dsection GetTileMovementCostSection

      .dsection TileMovementCostsSection

      .dsection CheckTileAreaRestrictionSection

      .dsection MaxRangeDiamondRowsSection

      .dsection CheckSelectedUnitCannotMoveSection

      .dsection ScriptedCritsSection

      .dsection CheckIfTerrainWindowSettingOffSection

      .dsection SetUnitWindowSettingSection

      .dsection GetTextSpeedOptionSection

      .dsection SetTextSpeedOptionSection

      .dsection GetEnemySpeedOptionSection

      .dsection SetEnemySpeedOptionSection

      .dsection GetSoundOptionSection

      .dsection SetSoundOptionSection

      .dsection ApplySoundOptionSection

      .dsection SetAutoSaveOptionSection

      .dsection GetAutoSaveFileSection

      .dsection SetAutoSaveFileSection

      .dsection AICleverModeSection

      .dsection SetCleverModeFlagSection

      .dsection GetAutoCursorOptionSection

      .dsection SetAutoCursorOptionSection

      .dsection ProcCastleTakenOverSection
      .dsection ProcCycleFlickerUnitsOfFactionSlotSection

      .dsection BattleTransitionHDMAInfoSection

      .dsection BattleTransitionOpenBattleSection

      .dsection BuildBattleTransitionWindowSection

      .dsection GameOverProcSection

      .dsection ProcGameOverInitSection

      .dsection GameOverPaletteDataSection

      .dsection ProcGameOverCycleSection

      .dsection GameOverFadeInSection

      .dsection ProcMapMagicRippleSection

      .dsection ProcMapMagicRippleInitSection

      .dsection MapMagicRipplePaletteDataSection

      .dsection ProcMapMagicRippleUploadTilesSection

      .dsection ProcMapMagicRippleWaitDoneSection

      .dsection ProcMapMagicRippleCodeSection

      .dsection DrawMapMagicRippleSmallTilemapSection

      .dsection MapMagicRippleSmallTilemapRow1Section

      .dsection DrawMapMagicRippleLargeTilemapSection

      .dsection MapMagicRippleLargeTilemapRow1Section

      .dsection MapMenuLoadHookSection

      .dsection AITargetListSection
      .dsection AIScriptSection
      .dsection AIRangeMapSection

      .dsection AIScoreTargetsNearLeaderSection

      .dsection AITargetMapSection
      .dsection AIUnitListSection
      .dsection AIGroupSection

      .dsection AIFormationOffsetSection

      .dsection FormationPatternOffsetsSection

      .dsection ItemsSection

      .dsection StavesSection

      .dsection ChapterLocationsSection

      .dsection LocationEventDataSection

      .dsection FindLocationByNameIDSection

      .dsection FindLocationAtTileSection

      .dsection LocationUpdateSection

      .dsection InitLocationSection

      .dsection LocationGettersSection

      .dsection GetCastleFacilitiesSection

      .dsection LocationModificationSection

      .dsection GetLocationMoneyLevelSection

      .dsection LocationMoneyLevelsSection

      .dsection GetEventLocationTypeBaseMoneySection

      .dsection LocationTypeOffsetsSection

      .dsection CheckIfCharacterHasFemaleGenerationIDSection

      .dsection GetCharacterUnitTypeSection

      .dsection CreateUnitFromBuffersSection

      .dsection CreateUnitFromBuffersByType87F55ASection

      .dsection CreateUnitFromBuffersByTypeSection

      .dsection CompactStaticDynamicUnitBuffer1UnitStatesSection

      .dsection ExpandStaticDynamicUnitBuffer1UnitStatesSection

      .dsection CompactHolyEnemyUnitBuffer1UnitStatesSection

      .dsection ExpandHolyEnemyUnitBuffer1UnitStatesSection

      .dsection FillUnitsDeploymentSaveDataSection

      .dsection RestoreUnitDeploymentSection

      .dsection PrepareFactionUnitListsSection

      .dsection AddUnitToFactionSection

      .dsection FillItemsOwnerAndSlotDataSection

      .dsection FillItemDurabilityDataSection

      .dsection CapItemDurabilitySection

      .dsection GatherUnitItemsSection

      .dsection ModBank87Section ; for mods: mod/mod.asm

      #END_BANK $87

    .here

    * = $088000
    .logical $888000

      .dsection CodeChecksumsCopy88Section

      .dsection SetUpChapterMapDisplaySection

      .dsection ClearMapRAMSection

      .dsection LoadCursorSpriteGraphicsSection

      .dsection HandleMapReturnFlagsSection

      .dsection SetMapReturnCenterOnUnitSection

      .dsection SetMapReturnStartCastleStaffSection

      .dsection SetMapReturnCastleGridStaffSection

      .dsection ClearVRAM6000Section

      .dsection SetUpChapterMapDisplayAllFramesSection

      .dsection MapEmptyRoutineSection

      .dsection RedrawVisibleMapTilemapSection

      .dsection CopyMapRowToTilemapBufferSection

      .dsection ContinueMapScrollSection

      .dsection Unreferenced88857ESection

      .dsection StartMapScrollUpSection

      .dsection StartMapScrollLeftSection

      .dsection StartMapScrollUpLeftSection

      .dsection StartMapScrollDownLeftSection
      .dsection MapScrollRightSetBGOFSSection

      .dsection UploadMapRowAndColumnSection

      .dsection GetMapBottomRowIndexSection

      .dsection BuildRangeOverlayRowSection

      .dsection BuildMapRowTilesHalfOffsetSection

      .dsection BuildRangeOverlayRowHalfOffsetSection

      .dsection GetMapTopRowIndexSection

      .dsection BuildRangeOverlayColumnSection

      .dsection ChapterMapLoadingSection

      .dsection ProcScript889396Section

      .dsection ProcMinimapInitSection

      .dsection MinimapPaletteDataSection

      .dsection ProcMinimapClearSection

      .dsection ProcMinimapDrawTerrainSection

      .dsection MinimapTilemapInfoSection

      .dsection ProcScript889504Section

      .dsection PutMinimapDotSection
      .dsection MinimapDotColorBitsSection

      .dsection ClearMinimapDotSection

      .dsection Data88972FSection

      .dsection MinimapStepSection

      .dsection MinimapBlankCastleNameTextSection

      .dsection MinimapScrollMapSection

      .dsection MinimapViewColorCycleSection

      .dsection ClearMinimapSection

      .dsection DrawMinimapTerrainSection

      .dsection MinimapTerrainColorsSection

      .dsection DrawMinimapUnitsSection

      .dsection ProcScript889C52Section

      .dsection ProcMinimapCloseInitSection

      .dsection ProcMinimapCloseLoadGraphics1Section

      .dsection ProcMinimapCloseLoadGraphics2Section

      .dsection MinimapCloseBlankTextSection

      .dsection ProcMinimapCloseFinishSection

      .dsection ProcScript889E6CSection

      .dsection Unreferenced889E6ESection

      .dsection ChapterMapsSection

      .dsection MapCursorStepSection

      .dsection UseCastleGridStaffSection

      .dsection UpdateMapSystemFlagsSection

      .dsection Unreferenced88A383Section

      .dsection CheckMapCursorRestingSection

      .dsection MoveFreeMapCursorUnusedSection

      .dsection AnimateRangeOverlayPaletteSection

      .dsection Data88A4BCSection

      .dsection LoadMapWindowPalettesSection

      .dsection GetMapCursorMoveSection

      .dsection SetCursorScrollSpeedUnusedSection

      .dsection DrawHandCursorSection

      .dsection HandCursorOffsetsSection

      .dsection MapCursorMoveStepSection

      .dsection SetUnitWalkSpeedSection

      .dsection Unreferenced88A816Section

      .dsection MapChooseTargetStepSection

      .dsection WalkUnitAlongPathSection

      .dsection GetCursorTileUnusedSection

      .dsection SelectNextTargetSection

      .dsection SelectNextTargetInOrderUnusedSection

      .dsection GetTargetAtSearchIndexUnusedSection

      .dsection NearTargetOffsetsSection

      .dsection Unreferenced88AD09Section

      .dsection StartChoosingTargetSection

      .dsection SetMapCursorFreeSection

      .dsection SetMapCursorOriginToCursorSection

      .dsection StartCursorToActiveUnitForActionSection

      .dsection UndoUnitMoveSection

      .dsection StartMovingUnitSpriteSection

      .dsection EndUnitActionSection

      .dsection MapInputHandlerSection

      .dsection MapPressASection

      .dsection OpenSoloConversationFromMapSection

      .dsection SaveMapCameraAndLockCursorSection

      .dsection Unreferenced88B3C2Section

      .dsection GetTileEntriesAtCursorSection

      .dsection StartCursorToUnitAfterMoveSection

      .dsection StartCursorToUnitSection

      .dsection MoveCursorToUnitSection

      .dsection CursorToNextReadyUnitSection

      .dsection MoveCursorTowardsTargetSection

      .dsection SelectUnitAtCursorSection

      .dsection MoveMapCursorInDirectionSection

      .dsection MoveMapCursorUpSection

      .dsection Unreferenced88BEFFSection

      .dsection GetMapDataIndexSection

      .dsection GetTileScreenPositionSection

      .dsection CheckPointInScreenMarginsSection

      .dsection GetTileScreenPixelPositionAtMapEdgeUnusedSection

      .dsection GetTileAtScreenPositionSection

      .dsection GetCursorMapPositionUnusedSection

      .dsection StartWalkingSoundSection

      .dsection GetMapSpriteMovementSoundSection

      .dsection JumpToNextCastleSection

      .dsection CenterCameraOnLocationSection

      .dsection StepCameraTowardsTargetSection

      .dsection SetCameraTargetForCursorSection

      .dsection RestoreMapCameraSection

      .dsection MapAIMoveStepSection

      .dsection StartAIUnitWalkSection

      .dsection StartTestAIMoveUnusedSection

      .dsection StartAIUnitMoveSection

      .dsection AnimateMapSpritesSection

      .dsection DrawMovingSpritesTestUnusedSection

      .dsection MovingSpritesTestXOffsetsUnusedSection

      .dsection Data88C83CSection

      .dsection DrawMovingUnitSpriteSection

      .dsection Data88C990Section

      .dsection LoadMovingUnitSpriteSection

      .dsection UpdateMovingUnitSpriteFrameSection

      .dsection SetShortMovingUnitSpriteFrameSection

      .dsection MapSpriteWalkFrameDelaysSection

      .dsection QueueStandingMapSpriteFramesSection

      .dsection PauseMapSpriteAnimationSection

      .dsection UploadMapAnimationsSection

      .dsection MapTileAnimation1FramesSection

      .dsection UploadMapTileAnimation2Section

      .dsection MapTileAnimation2FramesSection

      .dsection UploadMapTileAnimationsSection

      .dsection DrawDeployedUnitMapSpritesSection

      .dsection Data88D135Section

      aMapMovementShortSpritePointers .binclude "data/class/MapMovementShortSpritePointers.csv.asm" ; 88/D365
      aMapMovementTallSpritePointers  .binclude "data/class/MapMovementTallSpritePointers.csv.asm"  ; 88/D428

      .dsection MapSpriteWalkOffsetPointersSection
      .dsection MapSpriteWalkOffsetsSection
      .dsection ShortStandingMapSpritePointersSection
      .dsection TallStandingMapSpritePointersSection

      .dsection MovingMapSpriteAppendDecompSection

      .dsection SetMovingMapSpriteBufferPointersSection

      .dsection LoadMovingMapSpriteUnusedSection

      .dsection SetMovingMapSpriteBufferPointersUnusedSection

      .dsection SetMovingMapSpriteBuffer0UnusedSection
      .dsection SetMovingMapSpriteBuffer1UnusedSection
      .dsection SetMovingMapSpriteBuffer2UnusedSection
      .dsection SetMovingMapSpriteBuffer3UnusedSection

      .dsection AnimateMovingMapSpriteSection

      .dsection AnimateShortMovingMapSpriteSection

      .dsection MovingMapSpriteGraphicsSettersSection

      .dsection AnimateTallMovingMapSpriteSection

      .dsection MovingMapSpriteGraphicsSetters2Section

      .dsection SetMovingMapSpriteGraphics0Section

      .dsection MovingMapSpriteTileOffsetsSection

      .dsection UploadMovingUnitSpriteFrameSection

      .dsection UploadSelectedUnitMapSpriteFrameSection

      .dsection UploadSelectedUnitShortMapSpriteFrameSection

      .dsection DrawActiveUnitOverlaySpriteUnusedSection

      .dsection UploadMapSpriteFrameSection

      .dsection SaveDeploymentMapSpritesSection

      .dsection RestoreDeploymentMapSpritesSection

      .dsection UploadAllStandingMapSpritesSection

      .dsection Data88DEFCSection

      .dsection AnimateUnitWindowLineSpriteSection

      .dsection Unreferenced88E00ESection

      .dsection ProcFirstGenerationEndingSection

      .dsection ProcFirstGenerationEndingInitSection

      .dsection ProcFirstGenerationEndingFadeInSection

      .dsection ProcFirstGenerationEndingFinishSection

      .dsection ProcFirstGenerationEndingCodeSection

      .dsection ProcScript88E200Section

      .dsection ProcFirstGenerationEndingPortraitFadeInInitSection

      .dsection ProcScript88E268Section

      .dsection ProcFirstGenerationEndingPortraitFadeOutInitSection

      .dsection ProcScript88E2DCSection

      .dsection FirstGenerationEndingHDMAInfoSection

      .dsection FirstGenerationEndingHDMASection

      .dsection LoadFirstGenerationEndingPortraitSection

      .dsection SetFirstGenerationEndingTextPositionSection

      .dsection FirstGenerationEndingFindCharacterSection

      .dsection dialogueEpilogueMemorial88E9E5Section

      .if LANG != "jpn"
        ; Keep what follows at its Japanese address: pad the moved scripts' stubs
        ; out to the Japanese scripts' length.
        #FILL_TO dialogueEpilogueMemorial88E9E5 + ($88EE3C - $88E9E5)
      .endif

      .dsection MapCursorSpritesSection

      .dsection SetDemoIndexFromRankingSection

      .dsection DemoBattleSetupsSection

      .dsection CastleFacilityUnitSwitchSection

      .dsection ShopDialoguePointersSection

      .dsection RepairAllSection

      dialogueShopRepairAllCost .include "text/dialogue/compiled/Shops/ShopRepairAllCost.dialogue.txt"

      .dsection ModBank88Section ; for mods: mod/mod.asm

      #END_BANK $88

    .here

    * = $098000
    .logical $898000

      .dsection StatusScreenUpkeepSection

      .dsection StatusScreenStepsSection

      .dsection StatusScreenTopPageSection

      .dsection StatusScreenLoadHolyBloodPageSection

      .dsection StatusScreenHolyBloodPageSection

      .dsection StatusScreenLeaveSection

      .dsection StatusScreenReturnToMapSection

      .dsection StatusScreenReturnToCastleSection

      .dsection StatusScreenDrawItemDetailsSection

      .dsection StatusScreenItemHitLabelSection

      .dsection StatusScreenDrawPortraitAndMapSpriteSection

      .dsection StatusScreenDrawItemCursorSection

      .dsection StatusScreenDrawMapSpriteSection

      .dsection StatusScreenDrawPromotionMarkerSection

      .dsection Data898A61Section

      .dsection StatusScreenDrawRankIconsAndStarsSection

      .dsection StatusScreenDrawEquippedWeaponIconSection

      .dsection StatusScreenWeaponTypeIconTilesSection

      .dsection StatusScreenDrawInventoryIconsSection

      .dsection StatusScreenInventoryRowYSection

      .dsection Data898B88Section

      .dsection StatusScreenDrawItemDetailSpritesSection

      .dsection Data898CBCSection

      .dsection StatusScreenDrawHolyBloodPageSpritesSection

      .dsection SpriteArray898E65Section

      .dsection StatusScreenLoptousGlintFramesSection
      .dsection StatusScreenLoptousGlint2FramesSection

      .dsection StatusScreenDrawHolyBloodRingSection

      .dsection StatusScreenDrawHolyBloodGlintsSection

      .dsection StatusScreenHolyBloodRingXSection
      .dsection StatusScreenHolyBloodRingYSection

      .dsection StatusScreenDrawHolyBloodGlintSection

      .dsection StatusScreenGlintFrameTimesSection
      .dsection StatusScreenGlintPauseTimesSection
      .dsection StatusScreenGlintFramesSection

      .dsection StatusScreenDrawMajorBloodGlintSection

      .dsection StatusScreenMajorGlintFrameTimesSection

      .dsection Data899099Section

      .dsection StatusScreenGetHolyBloodLevelsSection

      .dsection LoadUnitInventoryIconsSection

      .dsection StatusScreenBG3SplitHDMASection

      .dsection StatusScreenBuildBG3SplitTableSection

      .dsection StatusScreenHDMAHaltSection

      .dsection StatusScreenBuildBG1SplitTableSection

      .dsection StatusScreenGradientHDMASection

      .dsection StatusScreenInitGradientHDMASection

      .dsection StatusScreenSetGradientSection

      .dsection Data89923FSection

      .dsection StatusScreenDrawSkillIconsSection

      .dsection StatusScreenSkillIconXSection

      .dsection StatusScreenDrawDropMarkerSection

      .dsection Data89935FSection

      .dsection StatusScreenDrawItemDescriptionSection

      .dsection StatusScreenDrawScrollArrowSection

      .dsection StatusScreenDrawSummarySection

      .dsection StatusScreenDashesSection

      .dsection StatusScreenDrawStatsAndInventorySection

      .dsection Data8998D4Section

      .dsection StatusScreenDrawPersonalDataSection

      .dsection StatusScreenDashSection

      .dsection StatusScreenDrawSummaryLabelsSection

      .dsection StatusScreenHPBracketsSection

      .dsection StatusScreenDrawStatLabelsSection

      .dsection StatusScreenStrengthLabelSection

      .dsection StatusScreenDrawPersonalDataLabelsSection

      .dsection StatusScreenArmyLabelSection

      .dsection StatusScreenDrawLeadershipStarsSection

      .dsection LoadWindowGraphicsSection

      .dsection DrawStatBonusSection

      .dsection SplitNumberIntoDigitsSection

      .dsection StatusScreenLoadPortraitSection

      .dsection LoadPortraitAsSpritesSection

      .dsection DrawMenuTextNumberSection

      .dsection StatusScreenSkillDetailsSection

      .dsection StatusScreenFadeInSection

      .dsection StatusScreenBuildSkillListSection

      .dsection StatusScreenDrawSkillDescriptionSection

      .dsection StatusScreenPersonalSkillTextSection

      .dsection StatusScreenDrawSkillCursorSection

      .dsection StatusScreenSkillIconTilesBySkillSection
      .dsection StatusScreenSkillCursorFramesSection
      .dsection StatusScreenSkillCursorXSection

      .dsection DrawWeaponRankLetterSection

      .dsection WeaponRankLetterTilesSection
      .dsection SpriteArray89A72ESection
      .dsection ConditionNamePointersSection

      .dsection SkillDescriptionPointersSection

      .dsection Data89AC56Section

      .dsection ReviveScreenSetupSection

      .dsection ReviveScreenStepsSection

      .dsection ReviveMenuSection

      .dsection ReviveScreenNobodyDeadSection
      .dsection ReviveScreenWaitSection

      .dsection ReviveScreenUpkeepSection

      .dsection ReviveScreenDrawModesSection

      .dsection ReviveScreenDrawGridSection
      .dsection ReviveScreenDrawGridAndConfirmSection
      .dsection ReviveScreenDrawNothingSection
      .dsection ReviveScreenDrawMapSpritesSection
      .dsection ReviveScreenDrawMapSpriteSection

      .dsection ReviveScreenDrawCursorSection

      .dsection Data89B225Section

      .dsection ReviveScreenDrawConfirmCursorSection

      .dsection Data89B29ESection

      .dsection ReviveScreenAnimateMapSpriteSection
      .dsection ReviveScreenAnimateSmallMapSpriteSection

      .dsection Data89B30CSection

      .dsection ReviveScreenAnimateLargeMapSpriteSection

      .dsection Data89B39FSection

      .dsection ItemWindowShowSection

      .dsection ItemWindowStepsSection

      .dsection ItemWindowHandleInputSection

      .dsection ItemWindowSortPanelSection
      .dsection ItemWindowNoItemsSection

      .dsection ItemWindowCloseToMapSection

      .dsection ItemWindowFadeToCastleSection

      .dsection ItemWindowRenderSection

      .dsection ItemWindowCopyVisibleRowsSection

      .dsection ItemWindowDrawItemInfoSection

      .dsection ItemWindowHitLabelTextSection

      .dsection ItemWindowClearItemInfoSection

      .dsection ItemWindowRenderItemIconsSection

      .dsection ItemWindowRowYCoordinatesSection

      .dsection Data89BCE6Section

      .dsection ItemWindowRenderSelectedItemSpritesSection

      .dsection Data89BE57Section

      .dsection ItemWindowRenderCursorSection

      .dsection DrawBG3TileRunSection

      .dsection ItemWindowMoveToNextPageSection

      .dsection ItemWindowDrawListSection

      .dsection ItemWindowDrawSortCursorSection

      .dsection Data89C13ESection

      .dsection ItemWindowRenderScrollArrowsSection

      .dsection Data89C181Section

      .dsection ItemWindowDrawItemDescriptionSection

      .dsection ItemWindowSortSection

      .dsection ItemWindowSortListSection

      .dsection ItemWindowDrawSortPanelSection

      .dsection ItemWindowDrawWeaponRankSection

      .dsection Data89C5C9Section

      .dsection DebugMenuSection

      .dsection OptionsMenuSetupSection

      .dsection OptionsMenuStepsSection

      .dsection OptionsMenuChooseOptionSection

      .dsection OptionsMenuReturnToMapSection

      .dsection OptionsMenuWaitSection

      .dsection OptionsMenuUpkeepSection

      .dsection OptionsMenuDrawChoicesSection

      .dsection OptionsMenuHighlightRoutinesSection

      .dsection Data89ED6ASection

      .dsection OptionsMenuHighlightAnimationSection

      .dsection OptionsMenuAnimationHighlightsSection

      .dsection OptionsMenuHighlightAnimation1Section

      .dsection OptionsMenuHighlightAnimation3Section

      .dsection OptionsMenuHighlightOnOffSection
      .dsection OptionsMenuHighlightMessageSpeedSection

      .dsection OptionsMenuMessageSpeedHighlightsSection

      .dsection OptionsMenuHighlightMessageSpeedTextSection

      .dsection OptionsMenuHighlightEnemySpeedSection

      .dsection OptionsMenuEnemySpeedHighlightsSection

      .dsection OptionsMenuHighlightEnemySpeedTextSection

      .dsection OptionsMenuRealTextSection

      .dsection OptionsMenuHighlightSoundSection

      .dsection OptionsMenuSoundHighlightsSection

      .dsection OptionsMenuHighlightSoundTextSection

      .dsection OptionsMenuHighlightAutoSaveSection

      .dsection OptionsMenuAutoSaveHighlightsSection

      .dsection OptionsMenuHighlightAutoSaveTextSection

      .dsection OptionsMenuHighlightEnemyAISection

      .dsection OptionsMenuEnemyAIHighlightsSection

      .dsection OptionsMenuHighlightNormalAISection

      .dsection OptionsMenuCleverTextSection

      .dsection OptionsMenuDrawValuesSection

      .dsection Data89F180Section

      .dsection OptionsMenuDrawDescriptionSection
      .dsection OptionsMenuDescriptionPointersSection

      .dsection Data89F579Section

      .dsection OptionsMenuClearDescriptionSection

      .dsection OptionsMenuDrawCursorSection

      .dsection Data89F66ESection

      .dsection OptionsMenuDrawValueMarkerSection

      .dsection Data89F6BCSection

      .dsection OptionsMenuDrawIconsSection

      .dsection OptionsMenuDrawSelectedIconSection

      .dsection Data89F7CDSection

      .dsection OptionsMenuApplyValuesSection

      .dsection OptionsMenuRestoreValuesSection

      .dsection OptionsMenuText0Section

      .dsection ModBank89Section ; for mods: mod/mod.asm

      #END_BANK $89

    .here

    ; The portraits: generated from gfx/build/portraits/portraits.streams by build.sh.
    .include "gfx/build/portraits/Layout.asm"

    * = $105639
    .logical $D05639

      ; Unreferenced: 58 bytes after the last class card.
      aUnusedD05639
      .byte $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF
      .byte $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF
      .byte $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF, $E7, $FD, $00, $FF
      .byte $E7, $FC, $00, $00, $01, $FF, $E7, $FD, $00, $FF

    .here

    * = $0A8000
    .logical $8A8000

      .dsection CastleScreenUpkeepSection

      .dsection CastleScreenSetupSection

      .dsection CastleScreenStepSection

      .dsection CastleScreenStepHandlersSection

      .dsection CastleStepCourtyardStartSection

      .dsection CastleStepArenaSetupSection
      .dsection CastleStepArenaSection

      .dsection CastleStepAugurySetupSection

      .dsection CastleStepConversationSetupSection

      .dsection CastleStepConversationSection

      .dsection CastleCourtyardStepSection

      .dsection Data8A8387Section

      .dsection CastleGridMoveCursorSection

      .dsection Data8A847ESection

      .dsection CastleDrawInfoLineSection

      .dsection CastleInfoLineBlankTextSection

      .dsection CastleGridMoveToTargetSection

      .dsection CastleGridFindPreviousTargetSection

      .dsection CastleGridFindNextTargetSection

      .dsection CastleUnitCommandMenuInputSection

      .dsection CastleDrawUnitCommandNameSection

      .dsection CastleUnitCommandSortieTextSection

      .dsection CastleTownFacilityInputSection

      .dsection CastleLoadCourtyardScreenSection

      .dsection CastleRestoreCourtyardPalettesSection

      .dsection CastleRunUnitCommandSection

      .dsection CastleStaffBlankTextSection

      .dsection CastleUnitCommandDanceSection

      .dsection CastleDanceBlankTextSection

      .dsection CastleUnitCommandGiveSection

      .dsection CastleGiveBlankTextSection

      .dsection CastleLoadWindowPaletteSection

      .dsection CastleStartStaffTargetSelectionSection

      .dsection CastleUseStaffFromMapSection

      .dsection CastleUseStaffFromMapRaisedSection

      .dsection CastleRefreshUnitsAfterMapActionSection

      .dsection CastleEnterFacilitySection
      .dsection CastleTownFacilityBitsSection
      .dsection LoadPortraitToBGPalette2Section

      .dsection CastleFillVRAM2000Section

      .dsection CastleFillVRAM2400Section

      .dsection PushKeeperPortraitSpritesSection

      .dsection PushCourtyardPortraitSpritesSection

      .dsection LoadKeeperPortraitSection

      .dsection LoadUnitPortraitSection

      .dsection LoadCourtyardPortraitSection

      .dsection CastleOpenTownSection

      .dsection CastleBlankMissingFacilitiesSection

      .dsection CastleTownFacilityBlankTextSection

      .dsection CastleTownFacilityButtonBitsSection
      .dsection CastleTownFacilityButtonColumnSection

      .dsection Data8A98C4Section

      .dsection CastleDrawCourtyardUnitSpritesSection

      .dsection CastleGridCursorXSection
      .dsection CastleGridCursorYSection

      .dsection CastleBuildCourtyardTablesSection

      .dsection CastleCourtyardSpotXSection
      .dsection CastleCourtyardSpotYSection
      .dsection CastleGridCharactersGen1Section
      .dsection CastleGridCharactersGen2Section
      .dsection CastleCourtyardSpotsGen1Section
      .dsection CastleCourtyardSpotsGen2Section

      .dsection CastleCopyTownHDMATableSection

      .dsection CastleFadeSongIfChangingSection

      .dsection PlayCastleSongSection

      .dsection Data8A9D79Section
      .dsection CastleListRowYSection
      .dsection AppendItemsFromListSection

      .dsection BuildStockListSection

      .dsection BuildEquippableWeaponListSection

      .dsection BuildItemListInStateSection

      .dsection MoveItemToSecondhandStockSection

      .dsection CastleItemDescTilemapEntrySection

      .dsection DrawItemDescriptionSection

      .dsection ItemDescriptionBlankTextSection

      .dsection CastleDrawListItemIconsSection
      .dsection CastleListItemIconTilesSection
      .dsection LoadItemIconGraphicsSection

      .dsection DrawCastleUnitMoneySection

      .dsection CastleMoneyGTextSection

      .dsection CastleStockListInputSection

      .dsection Data8AA4C6Section

      .dsection CastleInventoryListInputSection

      .dsection DrawWeaponRankTilesSection

      .dsection Data8AA629Section

      .dsection DrawStockItemDetailsSection

      .dsection DrawWeaponStatsSection

      .dsection WeaponStatsBlankTextSection

      .dsection ClearItemDetailsWindowSection

      .dsection DrawInventoryItemDetailsSection

      .dsection InventoryItemDetailsBlankTextSection

      .dsection PushStockItemTypeIconSection

      .dsection Data8AA917Section

      .dsection PushInventoryItemTypeIconSection

      .dsection Data8AA975Section

      .dsection ClearBG3RectSection

      .dsection CopyBG3RectFromTemplateSection

      .dsection DrawStockListSection

      .dsection DrawStockListRowNameSection

      .dsection StockListRowNameBlankTextSection

      .dsection DrawStockListRowPriceSection

      .dsection StockListRowDurabilityBlankTextSection

      .dsection DrawInventoryWithSellPricesSection

      .dsection DrawInventoryRowNameSection

      .dsection InventoryRowNameBlankTextSection

      .dsection DrawInventoryRowSellPriceSection

      .dsection InventoryRowDurabilityBlankTextSection

      .dsection DrawInventoryWithRepairCostsSection

      .dsection DrawInventoryRowRepairCostSection

      .dsection DrawAuguryTopicsSection

      .dsection AuguryTopicTextHandlersSection

      .dsection GetAuguryTopicLoveTextSection

      .dsection GetAuguryTopicParentsTextSection

      .dsection AuguryTopicLoveTextSection

      .dsection DrawArenaOpponentSection

      .dsection ArenaEnemyTextSection

      .dsection PushCastleListSpritesSection

      .dsection Data8AB033Section

      .dsection PushCastleHandCursorSection

      .dsection Data8AB07CSection

      .dsection PushStockListScrollArrowsSection

      .dsection DrawCastleNumberSection

      .dsection CastleColorMathHDMAInfoSection

      .dsection HDMACastleColorMath1Section

      .dsection DialoguePortraitSection

      .dsection DecompressCharacterPortraitSection

      .dsection GetDecompressedPortraitDataPointersSection

      .dsection DecompressWorldMapPortraitToSlotSection

      .dsection PortraitSlotDecompressionPointersSection

      aPortraitGraphicPointers .include "data/portraits/PortraitGraphicPointers.csv.asm" ; 8A/B4F9
      aPortraitPalettePointers .include "data/portraits/PortraitPalettePointers.csv.asm" ; 8A/B7E1

      .dsection DialogueBackgroundsSection

      .dsection LoadDialogueBackgroundSection

      .dsection ShopScreenSetupSection

      .dsection LoadShopBackgroundSection

      .dsection SetKeeperOptionListSection

      .dsection Data8ABFF3Section

      .dsection DrawShopStartListSection

      .dsection ShopStepHandlersSection

      .dsection ShopGreetSection

      .dsection SecondhandShopOptionsTextSection

      .dsection RepairShopStartSection

      .dsection ShopOpenBuyListSection
      .dsection ShopBuyListInputSection
      .dsection ShopCompareMoneyWithPriceSection
      .dsection ShopConfirmBuySection
      .dsection ShopAfterBuySection
      .dsection ShopBuyAgainSection
      .dsection ShopLeaveBuyListSection

      .dsection ShopOpenSellListSection

      .dsection ShopConfirmSellSection
      .dsection ShopAfterSellSection

      .dsection ShopOpenRepairListSection

      .dsection ShopRepairCancelSection

      .dsection CheckItemHasFiftyKillsSection

      .dsection ShopConfirmRepairSection
      .dsection ShopAfterRepairSection
      .dsection ShopOpenBelongingsListSection
      .dsection ShopBelongingsListInputSection

      .dsection ShopLeaveSection

      .dsection ShopLeaveToCourtyardSection

      .dsection SetupKeeperDialogueBoxSection


      .dsection CastleOptionMenuInputSection

      .dsection ItemShopOptionXSection

      .dsection DrawYesNoSection

      dialogueShop00 .include "text/dialogue/compiled/Shops/Shop00.dialogue.txt" ; 8AD0D4
      dialogueShop18 .include "text/dialogue/compiled/Shops/Shop18.dialogue.txt" ; 8AD0E3
      dialogueShop1D .include "text/dialogue/compiled/Shops/Shop1D.dialogue.txt" ; 8AD0F1
      dialogueShop22 .include "text/dialogue/compiled/Shops/Shop22.dialogue.txt" ; 8AD101
      dialogueShop27 .include "text/dialogue/compiled/Shops/Shop27.dialogue.txt" ; 8AD110
      dialogueShop2C .include "text/dialogue/compiled/Shops/Shop2C.dialogue.txt" ; 8AD121
      dialogueShopItemShopSoldOut .include "text/dialogue/compiled/Shops/ShopItemShopSoldOut.dialogue.txt" ; 8AD131
      dialogueShop36 .include "text/dialogue/compiled/Shops/Shop36.dialogue.txt" ; 8AD154
      dialogueShop0C .include "text/dialogue/compiled/Shops/Shop0C.dialogue.txt" ; 8AD17B
      dialogueShop12 .include "text/dialogue/compiled/Shops/Shop12.dialogue.txt" ; 8AD18B
      dialogueShop01 .include "text/dialogue/compiled/Shops/Shop01.dialogue.txt" ; 8AD195
      dialogueShopSecondhandShopSellOnlyGreeting .include "text/dialogue/compiled/Shops/ShopSecondhandShopSellOnlyGreeting.dialogue.txt" ; 8AD1B5
      dialogueShop19 .include "text/dialogue/compiled/Shops/Shop19.dialogue.txt" ; 8AD1D2
      dialogueShop1E .include "text/dialogue/compiled/Shops/Shop1E.dialogue.txt" ; 8AD1E0
      dialogueShop23 .include "text/dialogue/compiled/Shops/Shop23.dialogue.txt" ; 8AD1F2
      dialogueShop37 .include "text/dialogue/compiled/Shops/Shop37.dialogue.txt" ; 8AD205
      dialogueShop3C .include "text/dialogue/compiled/Shops/Shop3C.dialogue.txt" ; 8AD217
      dialogueShop41 .include "text/dialogue/compiled/Shops/Shop41.dialogue.txt" ; 8AD224
      dialogueShopSecondhandShopSoldOut .include "text/dialogue/compiled/Shops/ShopSecondhandShopSoldOut.dialogue.txt" ; 8AD233
      dialogueShopSecondhandShopNothingToSell .include "text/dialogue/compiled/Shops/ShopSecondhandShopNothingToSell.dialogue.txt" ; 8AD257
      dialogueShop28 .include "text/dialogue/compiled/Shops/Shop28.dialogue.txt" ; 8AD27B
      dialogueShop2D .include "text/dialogue/compiled/Shops/Shop2D.dialogue.txt" ; 8AD28A
      dialogueShop31 .include "text/dialogue/compiled/Shops/Shop31.dialogue.txt" ; 8AD29F
      dialogueShop0D .include "text/dialogue/compiled/Shops/Shop0D.dialogue.txt" ; 8AD2B8
      dialogueShop13 .include "text/dialogue/compiled/Shops/Shop13.dialogue.txt" ; 8AD2C8
      dialogueShop02 .include "text/dialogue/compiled/Shops/Shop02.dialogue.txt" ; 8AD2D9
      dialogueShop47 .include "text/dialogue/compiled/Shops/Shop47.dialogue.txt" ; 8AD2F8
      dialogueShop45 .include "text/dialogue/compiled/Shops/Shop45.dialogue.txt" ; 8AD30A
      dialogueShop4A .include "text/dialogue/compiled/Shops/Shop4A.dialogue.txt" ; 8AD31C
      dialogueShop54 .include "text/dialogue/compiled/Shops/Shop54.dialogue.txt" ; 8AD32E
      dialogueShop4F .include "text/dialogue/compiled/Shops/Shop4F.dialogue.txt" ; 8AD351
      dialogueShop29 .include "text/dialogue/compiled/Shops/Shop29.dialogue.txt" ; 8AD363
      dialogueShop33 .include "text/dialogue/compiled/Shops/Shop33.dialogue.txt" ; 8AD373
      dialogueShop0E .include "text/dialogue/compiled/Shops/Shop0E.dialogue.txt" ; 8AD38F
      dialogueShop14 .include "text/dialogue/compiled/Shops/Shop14.dialogue.txt" ; 8AD39F
      dialogueShopRepairShopNothingToRepair .include "text/dialogue/compiled/Shops/ShopRepairShopNothingToRepair.dialogue.txt" ; 8AD3AA
      dialogueShop03 .include "text/dialogue/compiled/Shops/Shop03.dialogue.txt" ; 8AD3D3
      dialogueShop39 .include "text/dialogue/compiled/Shops/Shop39.dialogue.txt" ; 8AD3EF
      dialogueShop20 .include "text/dialogue/compiled/Shops/Shop20.dialogue.txt" ; 8AD401
      dialogueShop43 .include "text/dialogue/compiled/Shops/Shop43.dialogue.txt" ; 8AD40B
      dialogueShopDepotNothingToDeposit .include "text/dialogue/compiled/Shops/ShopDepotNothingToDeposit.dialogue.txt" ; 8AD418
      dialogueShop2F .include "text/dialogue/compiled/Shops/Shop2F.dialogue.txt" ; 8AD43E
      dialogueShop1B .include "text/dialogue/compiled/Shops/Shop1B.dialogue.txt" ; 8AD44E
      dialogueShop25 .include "text/dialogue/compiled/Shops/Shop25.dialogue.txt" ; 8AD45D
      dialogueShopDepotNothingToWithdraw .include "text/dialogue/compiled/Shops/ShopDepotNothingToWithdraw.dialogue.txt" ; 8AD46F
      dialogueShop0F .include "text/dialogue/compiled/Shops/Shop0F.dialogue.txt" ; 8AD48F
      dialogueShop15 .include "text/dialogue/compiled/Shops/Shop15.dialogue.txt" ; 8AD4A0
      dialogueShop05 .include "text/dialogue/compiled/Shops/Shop05.dialogue.txt" ; 8AD4B0
      dialogueShopArenaOpponentLevel .include "text/dialogue/compiled/Shops/ShopArenaOpponentLevel.dialogue.txt" ; 8AD4BC
      dialogueShopArenaEquipWeaponFirst .include "text/dialogue/compiled/Shops/ShopArenaEquipWeaponFirst.dialogue.txt" ; 8AD4D7
      dialogueShopArenaNoWeapon .include "text/dialogue/compiled/Shops/ShopArenaNoWeapon.dialogue.txt" ; 8AD4E9
      dialogueShopArenaNoWeaponUnused .include "text/dialogue/compiled/Shops/ShopArenaNoWeaponUnused.dialogue.txt" ; 8AD507
      dialogueShopArenaNoOpponentsLeft .include "text/dialogue/compiled/Shops/ShopArenaNoOpponentsLeft.dialogue.txt" ; 8AD53C
      dialogueShopArenaLost .include "text/dialogue/compiled/Shops/ShopArenaLost.dialogue.txt" ; 8AD553
      dialogueShopArenaWon .include "text/dialogue/compiled/Shops/ShopArenaWon.dialogue.txt" ; 8AD574
      dialogueShopArenaAskYield .include "text/dialogue/compiled/Shops/ShopArenaAskYield.dialogue.txt" ; 8AD5A5
      dialogueShopArenaQuit .include "text/dialogue/compiled/Shops/ShopArenaQuit.dialogue.txt" ; 8AD5B7
      dialogueShopArenaChampion .include "text/dialogue/compiled/Shops/ShopArenaChampion.dialogue.txt" ; 8AD5C5
      dialogueShopArenaComeAgainUnused .include "text/dialogue/compiled/Shops/ShopArenaComeAgainUnused.dialogue.txt" ; 8AD5F0
      dialogueShop17 .include "text/dialogue/compiled/Shops/Shop17.dialogue.txt" ; 8AD5F9
      dialogueShop06 .include "text/dialogue/compiled/Shops/Shop06.dialogue.txt" ; 8AD60D
      dialogueShopAuguryGreeting .include "text/dialogue/compiled/Shops/ShopAuguryGreeting.dialogue.txt" ; 8AD616
      dialogueShopAuguryAnythingElse .include "text/dialogue/compiled/Shops/ShopAuguryAnythingElse.dialogue.txt" ; 8AD648
      dialogueShopAuguryLoveInterested .include "text/dialogue/compiled/Shops/ShopAuguryLoveInterested.dialogue.txt" ; 8AD65E
      dialogueShopAuguryLoveLikes .include "text/dialogue/compiled/Shops/ShopAuguryLoveLikes.dialogue.txt" ; 8AD678
      dialogueShopAuguryLoveInLove .include "text/dialogue/compiled/Shops/ShopAuguryLoveInLove.dialogue.txt" ; 8AD68E
      dialogueShopAuguryLoveLovers .include "text/dialogue/compiled/Shops/ShopAuguryLoveLovers.dialogue.txt" ; 8AD6A8
      dialogueShopAuguryLoveNone .include "text/dialogue/compiled/Shops/ShopAuguryLoveNone.dialogue.txt" ; 8AD6BE
      dialogueShopAuguryFarewell .include "text/dialogue/compiled/Shops/ShopAuguryFarewell.dialogue.txt" ; 8AD6DA
      dialogueShopAuguryRecord .include "text/dialogue/compiled/Shops/ShopAuguryRecord.dialogue.txt" ; 8AD6E7
      dialogueShopAuguryParents .include "text/dialogue/compiled/Shops/ShopAuguryParents.dialogue.txt" ; 8AD70D
      dialogueShop04 .include "text/dialogue/compiled/Shops/Shop04.dialogue.txt" ; 8AD727
      dialogueShop4E .include "text/dialogue/compiled/Shops/Shop4E.dialogue.txt" ; 8AD728
      dialogueShopClassChangeLevelTooLowGen1 .include "text/dialogue/compiled/Shops/ShopClassChangeLevelTooLowGen1.dialogue.txt" ; 8AD756
      dialogueShopClassChangeCannotGen1 .include "text/dialogue/compiled/Shops/ShopClassChangeCannotGen1.dialogue.txt" ; 8AD785
      dialogueShopClassChangeOfferGen2 .include "text/dialogue/compiled/Shops/ShopClassChangeOfferGen2.dialogue.txt" ; 8AD7A4
      dialogueShopClassChangeLevelTooLowGen2 .include "text/dialogue/compiled/Shops/ShopClassChangeLevelTooLowGen2.dialogue.txt" ; 8AD7D0
      dialogueShopClassChangeCannotGen2 .include "text/dialogue/compiled/Shops/ShopClassChangeCannotGen2.dialogue.txt" ; 8AD7FC
      dialogueShop10 .include "text/dialogue/compiled/Shops/Shop10.dialogue.txt" ; 8AD81A

      .if LANG != "jpn"
        ; Keep what follows at its Japanese address: pad the moved scripts' stubs
        ; out to the Japanese scripts' length.
        #FILL_TO dialogueShop00 + ($8AD81B - $8AD0D4) + 10 ; +10: Shop02 Repair-all hint
      .endif

      .dsection ConversationSceneSetupSection

      .dsection ResetFountainAnimationSection

      .dsection ConversationSceneStepSection

      .dsection ConversationSceneStepHandlersSection

      .dsection ConversationOpenRightWindowSection

      .dsection ConversationLoadPortraitsSection

      .dsection PushConversationLeftFrameSection

      .dsection PushConversationRightFrameSection

      .dsection DisplayDialogueAPressArrowsSection

      .dsection ConversationData8ADB9FUnusedSection

      .dsection ConversationStartSection

      .dsection ConversationWaitForTextSection

      .dsection ConversationEndSection

      .dsection ConversationWaitSection

      .dsection ConversationFadeOutSection

      .dsection ConversationSetupSlotsSection

      .dsection AnimateConversationBackgroundSection

      .dsection CastleFountainAnimFramesSection

      .dsection ProcScript8AE147Section

      .dsection ProcConversationFadeInLeftPortraitInitSection

      .dsection ProcScript8AE197Section

      .dsection ProcConversationFadeInRightPortraitSection

      .dsection ProcConversationFadeInRightPortraitInitSection

      .dsection ProcConversationFadeInRightPortraitCycleSection

      .dsection ProcConversationFadeOutLeftPortraitSection

      .dsection ProcConversationFadeOutLeftPortraitInitSection

      .dsection ProcScript8AE243Section

      .dsection ProcConversationFadeOutRightPortraitSection

      .dsection FreeConversationPortraitFadeProcsSection

      .dsection ArenaScreenSetupSection

      .dsection ArenaMenuSection

      .dsection StartArenaMapBattleSection

      .dsection ClassChangeScreenSetupSection

      .dsection ClassChangeScreenStepSection

      .dsection ClassChangeStepHandlersSection

      .dsection ClassChangeGreetSection

      .dsection ClassChangeConfirmSection
      .dsection ClassChangeFadeOutAndPromoteSection

      .dsection ClassChangeLeaveSection

      .dsection DepotScreenSetupSection

      .dsection DepotScreenStepSection

      .dsection DepotStepHandlersSection

      .dsection DepotGreetSection

      .dsection DepotOptionsTextSection

      .dsection DepotOpenWithdrawListSection
      .dsection DepotWithdrawListInputSection
      .dsection DepotConfirmWithdrawSection
      .dsection DepotAfterWithdrawSection
      .dsection DepotLeaveWithdrawListSection
      .dsection DepotOpenDepositListSection
      .dsection DepotDepositListInputSection
      .dsection DepotConfirmDepositSection
      .dsection DepotAfterDepositSection

      .dsection DepotLeaveSection

      .dsection AuguryScreenSetupSection

      .dsection AuguryScreenStepSection

      .dsection AuguryStepHandlersSection

      .dsection AuguryGreetSection

      .dsection LoadKeeperPortraitDataSection

      .dsection AuguryGetLovePointsSection

      .dsection AuguryAskAgainSection

      .dsection ModBank8ASection ; for mods: mod/mod.asm

      #END_BANK $8A

    .here

    * = $0B8000
    .logical $8B8000

      .dsection WorldMapRunFrameSection

      .dsection UnusedWorldMapTestFrameSection

      .dsection StartEpilogueCreditsSection

      .dsection WorldMapSpriteColorsSection

      .dsection Unreferenced8B812ASection

      .dsection UnusedWorldMapTestShowPortraitsSection

      .dsection Unreferenced8B81ECSection

      .dsection FadeInWorldMapPortraitSlotSection

      .dsection WorldMapPortraitSection

      ; 8b83a7

      .dsection Unreferenced8B83A7Section

      .dsection WorldMapMarkers1Section

      .dsection UnusedWorldMapTestButtonsSection

      .dsection WorldMapHighlightCodeSection

      ; 8b8a58

      .dsection ClearHighlightWorldMapPartSection

      .dsection UnusedWorldMapTestMoveCursorSection

      .dsection WorldMapMarkerShadowFadeInSection

      .dsection WorldMapMarkerShadow2FadeInSection

      .dsection WorldMapMarkerShadowFadeOutSection

      .dsection WorldMapMarkerShadow2FadeOutSection

      .dsection FadeInWorldMapPortraitSlot8B8C83Section

      .dsection ProcFadeInWorldMapPortraitSlotCycleSection

      .dsection ProcFadeInWorldMapPortraitSlotCodeSection

      .dsection WorldMapLayersHDMAInfoSection

      .dsection WorldMapBuildLayersHDMATableSection

      .dsection InitWorldMapDialogueSlotSection

      .dsection WorldMapTopIRQInfoSection

      .dsection WorldMapTopIRQSection

      .dsection WorldMapTopEdgeFadeInSection

      .dsection WorldMapBottomIRQInfoSection

      .dsection WorldMapBottomIRQSection

      .dsection WorldMapBottomEdgeFadeOutSection

      .dsection WorldMapUpkeepSection

      .dsection WorldMapStepHandlersSection

      .dsection WorldMapStepRunSection

      .dsection WorldMapStepFadeOutSection

      .dsection WorldMapStepFadeInSection

      .dsection WorldMapMarkers2Section

      aPortraitDataIDs .include "data/character/PortraitDataIDs.csv.asm" ; 8B/9A88
      aClassPortraitDataIDs .include "data/class/ClassPortraitDataIDs.csv.asm" ; 8B/9FF8

      .dsection OpeningCreditsHScrollHDMASection

      .dsection OpeningCreditsHScrollHDMANoOpSection

      .dsection UnusedGameState13Section

      .dsection UnitWindowShowSection

      .dsection UnitWindowPageTurnInputHandlersSection

      .dsection UnitWindowHandleInputSection

      .dsection UnitWindowHandlePage0TurnSection

      .dsection UnitWindowPageTurnHandlersSection

      .dsection UnitWindowDrawPageSection

      .dsection UnitWindowPageDrawersSection

      .dsection UnitWindowDrawPage0Section

      .dsection UnitWindowDrawPagesSection

      .dsection UnitWindowFillBG3BufferSection

      .dsection UnitWindowRenderPageSpritesSection

      .dsection Data8BB4C7Section

      .dsection UnitWindowRenderWeaponRankSortIconSection

      .dsection Data8BB53BSection

      .dsection UnitWindowRenderUnitSwapCursorsSection

      .dsection UnitWindowMoveToLastUnitSection

      .dsection Data8BB61BSection

      .dsection UnitWindowMoveToNextPageSection

      .dsection Data8BB70BSection

      .dsection UnitWindowMoveToFirstUnitSection

      .dsection Data8BB811Section

      .dsection UnitWindowRenderWeaponRankIconsSection

      .dsection UnitWindowCopyLineHighlightColorsSection

      .dsection Data8BB9FCSection

      .dsection UnitWindowGetUnitSpriteInfosSection

      .dsection UnitWindowRenderSpritesSection

      .dsection Data8BBD40Section

      .dsection UnitWindowGetCurrentLineUnitSection

      .dsection UnitWindowDrawWeaponRankSection

      .dsection CopyItemIconSection

      aItemIconOffsets .binclude "data/item/ItemIconOffsets.asm" ; 8B/BED5

      .dsection ItemIconBlankAndVRAMBasesSection

      .dsection UnitWindowCopyWeaponRankIconSection

      .dsection UnitWindowWeaponRankIconPointersSection

      .dsection Data8BC0B0Section

      .dsection UnitWindowRenderSortSelectorCursorSection

      .dsection Data8BC127Section

      .dsection UnitWindowHandleSortSelectionSection

      .dsection Data8BC385Section

      .dsection UnitWindowHandleUnitSwapSection

      .dsection UnitWindowCopySpritePalette1Section

      .dsection UnitWindowSpritePaletteOffsetsSection

      .dsection UnitWindowCopySpritePalette2Section

      .dsection UnitWindowGetEquippedWeaponIDSection

      .dsection UnitWindowPageSortTypePointersSection

      .dsection UnitWindowSetSortDescendingSection

      .dsection UnitWindowDrawSortLabelSection

      .dsection UnitWindowSortLabelDrawers8BC61CSection

      .dsection UnitWindowDrawJoinOrderSortLabelSection

      .dsection UnitWindowSortLabelDrawersSection

      .dsection UnitWindowSkillsSortLabelTextSection

      .dsection UnitWindowSortLabelDrawers2Section

      .dsection UnitWindowSwapUnitsSection

      .dsection UnitWindowGetSortScoresSection

      .dsection UnitWindowSortScoreGetters8BCA31Section

      .dsection UnitWindowGetJoinOrderSortScoresSection

      .dsection UnitWindowGetSavedOrderSortScoresSection

      .dsection UnitWindowLevelSortScoresSection

      .dsection UnitWindowSortScoreGettersSection

      .dsection UnitWindowSwapSortSlotsSection

      .dsection UnitWindowGetPromotionFlagsAndWeaponsSection

      .dsection JoinOrderSection

      .dsection UnitWindowSaveListOrderSection

      .dsection ResetUnitWindowSettingsSection

      .dsection Data8BCECASection

      .dsection DataWindowShowSection

      .dsection SkillWindowShowSection

      .dsection SkillWindowStepHandlersSection

      .dsection SkillWindowHandleInputSection

      .dsection SkillWindowRenderSection

      .dsection SkillWindowCopyVisibleRowsSection

      .dsection Data8BDA9CSection

      .dsection SkillWindowRenderBG2SpritesSection

      .dsection SkillWindowRenderSkillIconSection

      .dsection Data8BDB7ESection

      .dsection SkillWindowRenderCursorSection
      .dsection SkillWindowScrollArrowSpritesSection
      .dsection CollectUnitsWithSelectedSkillSection

      .dsection SkillWindowMoveUpSection

      .dsection Data8BDE9DSection

      .dsection SkillWindowCopyVisibleHoldersSection

      .dsection Data8BDFBFSection

      .dsection BattleAnimationPalettes8BE000Section

      .dsection BattleAnimationPalettes8BE01ESection

    .here

    ; Compressed streams: generated from gfx/build/8BE03C/8BE03C.streams by build.sh.
    .include "gfx/build/8BE03C/Layout.asm"

    * = $0C9400
    .logical $8C9400

      .dsection Data8C9400Section

      .dsection BGPalettes8C9800Section

      .dsection Data8C9D00Section

      .dsection BackgroundPalettes8C9E00Section

      .dsection BGPalettes8CA000Section

      .include "data/portraits/PortraitPalettes.asm"

      .dsection BackgroundPalettes8CC500Section

      .dsection Data8CCB00Section

      .dsection BackgroundPalettes8CCC00Section

      .dsection BGPalettes8CD000Section

      .dsection WorldMapPartialBGPalettesSection

      .dsection WorldMapMarkerShadowBluePaletteSection

      .dsection WorldMapSpriteColorCycle1Section

      .dsection Data8CDE20Section

      .dsection BackgroundPalettes8CDF00Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE000Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE100Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE200Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE300Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE400Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE500Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE600Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE700Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE800Section
      .fill 32, $00

      .dsection BackgroundPalettes8CE900Section
      .fill 32, $00

      .dsection BackgroundPalettes8CEA00Section
      .fill 32, $00

      .dsection BGPalettes8CEB00Section

      .dsection StartLoverHomeCastleConversationSection

      .dsection BuildLoverHomeCastleConversationSection

      .dsection TryStartLoverHomeCastleConversationSection

      .dsection Data8CEEE8Section

      .dsection CopyLoverHomeCastleLineSection

      .dsection LoverHomeCastleASMCSection

      dialogueLoverHomeCastleArrivalSigurd .include "text/dialogue/compiled/LoverHomeCastle/ArrivalSigurd.dialogue.txt" ; 8CF0F1
      dialogueLoverHomeCastleArrivalNaoise .include "text/dialogue/compiled/LoverHomeCastle/ArrivalNaoise.dialogue.txt" ; 8CF102
      dialogueLoverHomeCastleArrivalAlec .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAlec.dialogue.txt" ; 8CF11A
      dialogueLoverHomeCastleArrivalArden .include "text/dialogue/compiled/LoverHomeCastle/ArrivalArden.dialogue.txt" ; 8CF131
      dialogueLoverHomeCastleArrivalFinn .include "text/dialogue/compiled/LoverHomeCastle/ArrivalFinn.dialogue.txt" ; 8CF14D
      dialogueLoverHomeCastleArrivalQuan .include "text/dialogue/compiled/LoverHomeCastle/ArrivalQuan.dialogue.txt" ; 8CF168
      dialogueLoverHomeCastleArrivalMidir .include "text/dialogue/compiled/LoverHomeCastle/ArrivalMidir.dialogue.txt" ; 8CF186
      dialogueLoverHomeCastleArrivalLewyn .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLewyn.dialogue.txt" ; 8CF1A2
      dialogueLoverHomeCastleArrivalChulainn .include "text/dialogue/compiled/LoverHomeCastle/ArrivalChulainn.dialogue.txt" ; 8CF1BB
      dialogueLoverHomeCastleArrivalAzel .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAzel.dialogue.txt" ; 8CF1CC
      dialogueLoverHomeCastleArrivalJamke .include "text/dialogue/compiled/LoverHomeCastle/ArrivalJamke.dialogue.txt" ; 8CF1EA
      dialogueLoverHomeCastleArrivalClaude .include "text/dialogue/compiled/LoverHomeCastle/ArrivalClaude.dialogue.txt" ; 8CF201
      dialogueLoverHomeCastleArrivalBeowulf .include "text/dialogue/compiled/LoverHomeCastle/ArrivalBeowulf.dialogue.txt" ; 8CF21F
      dialogueLoverHomeCastleArrivalLex .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLex.dialogue.txt" ; 8CF238
      dialogueLoverHomeCastleArrivalDew .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDew.dialogue.txt" ; 8CF253
      dialogueLoverHomeCastleArrivalDeirdre .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDeirdre.dialogue.txt" ; 8CF284
      dialogueLoverHomeCastleArrivalEthlyn .include "text/dialogue/compiled/LoverHomeCastle/ArrivalEthlyn.dialogue.txt" ; 8CF29E
      dialogueLoverHomeCastleArrivalLachesis .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLachesis.dialogue.txt" ; 8CF2BB
      dialogueLoverHomeCastleArrivalAyra .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAyra.dialogue.txt" ; 8CF2D2
      dialogueLoverHomeCastleArrivalErinys .include "text/dialogue/compiled/LoverHomeCastle/ArrivalErinys.dialogue.txt" ; 8CF2ED
      dialogueLoverHomeCastleArrivalTailtiu .include "text/dialogue/compiled/LoverHomeCastle/ArrivalTailtiu.dialogue.txt" ; 8CF30E
      dialogueLoverHomeCastleArrivalSilvia .include "text/dialogue/compiled/LoverHomeCastle/ArrivalSilvia.dialogue.txt" ; 8CF33D
      dialogueLoverHomeCastleArrivalEdain .include "text/dialogue/compiled/LoverHomeCastle/ArrivalEdain.dialogue.txt" ; 8CF361
      dialogueLoverHomeCastleArrivalBrigid .include "text/dialogue/compiled/LoverHomeCastle/ArrivalBrigid.dialogue.txt" ; 8CF37B
      dialogueLoverHomeCastleArrivalSeliph .include "text/dialogue/compiled/LoverHomeCastle/ArrivalSeliph.dialogue.txt" ; 8CF391
      dialogueLoverHomeCastleArrivalShannan .include "text/dialogue/compiled/LoverHomeCastle/ArrivalShannan.dialogue.txt" ; 8CF3AD
      dialogueLoverHomeCastleArrivalDalvin .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDalvin.dialogue.txt" ; 8CF3BE
      dialogueLoverHomeCastleArrivalAsaello .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAsaello.dialogue.txt" ; 8CF3DC
      dialogueLoverHomeCastleArrivalLeif .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLeif.dialogue.txt" ; 8CF3F6
      dialogueLoverHomeCastleArrivalIuchar .include "text/dialogue/compiled/LoverHomeCastle/ArrivalIuchar.dialogue.txt" ; 8CF41A
      dialogueLoverHomeCastleArrivalCharlot .include "text/dialogue/compiled/LoverHomeCastle/ArrivalCharlot.dialogue.txt" ; 8CF438
      dialogueLoverHomeCastleArrivalHawk .include "text/dialogue/compiled/LoverHomeCastle/ArrivalHawk.dialogue.txt" ; 8CF456
      dialogueLoverHomeCastleArrivalTristan .include "text/dialogue/compiled/LoverHomeCastle/ArrivalTristan.dialogue.txt" ; 8CF469
      dialogueLoverHomeCastleArrivalAdultFinn .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAdultFinn.dialogue.txt" ; 8CF487
      dialogueLoverHomeCastleArrivalDeimne .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDeimne.dialogue.txt" ; 8CF49C
      dialogueLoverHomeCastleArrivalHannibal .include "text/dialogue/compiled/LoverHomeCastle/ArrivalHannibal.dialogue.txt" ; 8CF4BB
      dialogueLoverHomeCastleArrivalAres .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAres.dialogue.txt" ; 8CF4CF
      dialogueLoverHomeCastleArrivalAmid .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAmid.dialogue.txt" ; 8CF4E4
      dialogueLoverHomeCastleArrivalOifey .include "text/dialogue/compiled/LoverHomeCastle/ArrivalOifey.dialogue.txt" ; 8CF4FB
      dialogueLoverHomeCastleArrivalDaisy .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDaisy.dialogue.txt" ; 8CF510
      dialogueLoverHomeCastleArrivalCreidne .include "text/dialogue/compiled/LoverHomeCastle/ArrivalCreidne.dialogue.txt" ; 8CF545
      dialogueLoverHomeCastleArrivalMuirne .include "text/dialogue/compiled/LoverHomeCastle/ArrivalMuirne.dialogue.txt" ; 8CF56E
      dialogueLoverHomeCastleArrivalJulia .include "text/dialogue/compiled/LoverHomeCastle/ArrivalJulia.dialogue.txt" ; 8CF595
      dialogueLoverHomeCastleArrivalAltena .include "text/dialogue/compiled/LoverHomeCastle/ArrivalAltena.dialogue.txt" ; 8CF5AF
      dialogueLoverHomeCastleArrivalHermina .include "text/dialogue/compiled/LoverHomeCastle/ArrivalHermina.dialogue.txt" ; 8CF5CE
      dialogueLoverHomeCastleArrivalLinda .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLinda.dialogue.txt" ; 8CF5FD
      dialogueLoverHomeCastleArrivalLaylea .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLaylea.dialogue.txt" ; 8CF626
      dialogueLoverHomeCastleArrivalJeanne .include "text/dialogue/compiled/LoverHomeCastle/ArrivalJeanne.dialogue.txt" ; 8CF651
      dialogueLoverHomeCastleArrivalIucharba .include "text/dialogue/compiled/LoverHomeCastle/ArrivalIucharba.dialogue.txt" ; 8CF671
      dialogueLoverHomeCastleArrivalScathach .include "text/dialogue/compiled/LoverHomeCastle/ArrivalScathach.dialogue.txt" ; 8CF694
      dialogueLoverHomeCastleArrivalFebal .include "text/dialogue/compiled/LoverHomeCastle/ArrivalFebal.dialogue.txt" ; 8CF6B2
      dialogueLoverHomeCastleArrivalCoirpre .include "text/dialogue/compiled/LoverHomeCastle/ArrivalCoirpre.dialogue.txt" ; 8CF6CC
      dialogueLoverHomeCastleArrivalCed .include "text/dialogue/compiled/LoverHomeCastle/ArrivalCed.dialogue.txt" ; 8CF6EA
      dialogueLoverHomeCastleArrivalDiarmuid .include "text/dialogue/compiled/LoverHomeCastle/ArrivalDiarmuid.dialogue.txt" ; 8CF6FD
      dialogueLoverHomeCastleArrivalLester .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLester.dialogue.txt" ; 8CF71B
      dialogueLoverHomeCastleArrivalArthur .include "text/dialogue/compiled/LoverHomeCastle/ArrivalArthur.dialogue.txt" ; 8CF73A
      dialogueLoverHomeCastleArrivalPatty .include "text/dialogue/compiled/LoverHomeCastle/ArrivalPatty.dialogue.txt" ; 8CF750
      dialogueLoverHomeCastleArrivalLarcei .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLarcei.dialogue.txt" ; 8CF786
      dialogueLoverHomeCastleArrivalLana .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLana.dialogue.txt" ; 8CF7AE
      dialogueLoverHomeCastleArrivalFee .include "text/dialogue/compiled/LoverHomeCastle/ArrivalFee.dialogue.txt" ; 8CF7D5
      dialogueLoverHomeCastleArrivalTine .include "text/dialogue/compiled/LoverHomeCastle/ArrivalTine.dialogue.txt" ; 8CF804
      dialogueLoverHomeCastleArrivalLene .include "text/dialogue/compiled/LoverHomeCastle/ArrivalLene.dialogue.txt" ; 8CF82D
      dialogueLoverHomeCastleArrivalNanna .include "text/dialogue/compiled/LoverHomeCastle/ArrivalNanna.dialogue.txt" ; 8CF858
      dialogueLoverHomeCastleReplySigurd .include "text/dialogue/compiled/LoverHomeCastle/ReplySigurd.dialogue.txt" ; 8CF878
      dialogueLoverHomeCastleReplyNaoise .include "text/dialogue/compiled/LoverHomeCastle/ReplyNaoise.dialogue.txt" ; 8CF891
      dialogueLoverHomeCastleReplyAlec .include "text/dialogue/compiled/LoverHomeCastle/ReplyAlec.dialogue.txt" ; 8CF8A9
      dialogueLoverHomeCastleReplyArden .include "text/dialogue/compiled/LoverHomeCastle/ReplyArden.dialogue.txt" ; 8CF8BF
      dialogueLoverHomeCastleReplyFinn .include "text/dialogue/compiled/LoverHomeCastle/ReplyFinn.dialogue.txt" ; 8CF8D5
      dialogueLoverHomeCastleReplyQuan .include "text/dialogue/compiled/LoverHomeCastle/ReplyQuan.dialogue.txt" ; 8CF8EF
      dialogueLoverHomeCastleReplyMidir .include "text/dialogue/compiled/LoverHomeCastle/ReplyMidir.dialogue.txt" ; 8CF908
      dialogueLoverHomeCastleReplyLewyn .include "text/dialogue/compiled/LoverHomeCastle/ReplyLewyn.dialogue.txt" ; 8CF932
      dialogueLoverHomeCastleReplyChulainn .include "text/dialogue/compiled/LoverHomeCastle/ReplyChulainn.dialogue.txt" ; 8CF954
      dialogueLoverHomeCastleReplyAzel .include "text/dialogue/compiled/LoverHomeCastle/ReplyAzel.dialogue.txt" ; 8CF96C
      dialogueLoverHomeCastleReplyJamke .include "text/dialogue/compiled/LoverHomeCastle/ReplyJamke.dialogue.txt" ; 8CF981
      dialogueLoverHomeCastleReplyClaude .include "text/dialogue/compiled/LoverHomeCastle/ReplyClaude.dialogue.txt" ; 8CF99A
      dialogueLoverHomeCastleReplyBeowulf .include "text/dialogue/compiled/LoverHomeCastle/ReplyBeowulf.dialogue.txt" ; 8CF9CA
      dialogueLoverHomeCastleReplyLex .include "text/dialogue/compiled/LoverHomeCastle/ReplyLex.dialogue.txt" ; 8CF9E1
      dialogueLoverHomeCastleReplyDew .include "text/dialogue/compiled/LoverHomeCastle/ReplyDew.dialogue.txt" ; 8CF9F8
      dialogueLoverHomeCastleReplyDeirdre .include "text/dialogue/compiled/LoverHomeCastle/ReplyDeirdre.dialogue.txt" ; 8CFA1A
      dialogueLoverHomeCastleReplyEthlyn .include "text/dialogue/compiled/LoverHomeCastle/ReplyEthlyn.dialogue.txt" ; 8CFA2D
      dialogueLoverHomeCastleReplyLachesis .include "text/dialogue/compiled/LoverHomeCastle/ReplyLachesis.dialogue.txt" ; 8CFA42
      dialogueLoverHomeCastleReplyAyra .include "text/dialogue/compiled/LoverHomeCastle/ReplyAyra.dialogue.txt" ; 8CFA5E
      dialogueLoverHomeCastleReplyErinys .include "text/dialogue/compiled/LoverHomeCastle/ReplyErinys.dialogue.txt" ; 8CFA7E
      dialogueLoverHomeCastleReplyTailtiu .include "text/dialogue/compiled/LoverHomeCastle/ReplyTailtiu.dialogue.txt" ; 8CFA98
      dialogueLoverHomeCastleReplySilvia .include "text/dialogue/compiled/LoverHomeCastle/ReplySilvia.dialogue.txt" ; 8CFABC
      dialogueLoverHomeCastleReplyEdain .include "text/dialogue/compiled/LoverHomeCastle/ReplyEdain.dialogue.txt" ; 8CFAE1
      dialogueLoverHomeCastleReplyBrigid .include "text/dialogue/compiled/LoverHomeCastle/ReplyBrigid.dialogue.txt" ; 8CFB00
      dialogueLoverHomeCastleReplySeliph .include "text/dialogue/compiled/LoverHomeCastle/ReplySeliph.dialogue.txt" ; 8CFB18
      dialogueLoverHomeCastleReplyShannan .include "text/dialogue/compiled/LoverHomeCastle/ReplyShannan.dialogue.txt" ; 8CFB35
      dialogueLoverHomeCastleReplyDalvin .include "text/dialogue/compiled/LoverHomeCastle/ReplyDalvin.dialogue.txt" ; 8CFB4A
      dialogueLoverHomeCastleReplyAsaello .include "text/dialogue/compiled/LoverHomeCastle/ReplyAsaello.dialogue.txt" ; 8CFB68
      dialogueLoverHomeCastleReplyLeif .include "text/dialogue/compiled/LoverHomeCastle/ReplyLeif.dialogue.txt" ; 8CFB75
      dialogueLoverHomeCastleReplyIuchar .include "text/dialogue/compiled/LoverHomeCastle/ReplyIuchar.dialogue.txt" ; 8CFB96
      dialogueLoverHomeCastleReplyCharlot .include "text/dialogue/compiled/LoverHomeCastle/ReplyCharlot.dialogue.txt" ; 8CFBB5
      dialogueLoverHomeCastleReplyHawk .include "text/dialogue/compiled/LoverHomeCastle/ReplyHawk.dialogue.txt" ; 8CFBDC
      dialogueLoverHomeCastleReplyTristan .include "text/dialogue/compiled/LoverHomeCastle/ReplyTristan.dialogue.txt" ; 8CFBF5
      dialogueLoverHomeCastleReplyAdultFinn .include "text/dialogue/compiled/LoverHomeCastle/ReplyAdultFinn.dialogue.txt" ; 8CFC0B
      dialogueLoverHomeCastleReplyDeimne .include "text/dialogue/compiled/LoverHomeCastle/ReplyDeimne.dialogue.txt" ; 8CFC35
      dialogueLoverHomeCastleReplyHannibal .include "text/dialogue/compiled/LoverHomeCastle/ReplyHannibal.dialogue.txt" ; 8CFC49
      dialogueLoverHomeCastleReplyAres .include "text/dialogue/compiled/LoverHomeCastle/ReplyAres.dialogue.txt" ; 8CFC70
      dialogueLoverHomeCastleReplyAmid .include "text/dialogue/compiled/LoverHomeCastle/ReplyAmid.dialogue.txt" ; 8CFC8F
      dialogueLoverHomeCastleReplyOifey .include "text/dialogue/compiled/LoverHomeCastle/ReplyOifey.dialogue.txt" ; 8CFCAA
      dialogueLoverHomeCastleReplyDaisy .include "text/dialogue/compiled/LoverHomeCastle/ReplyDaisy.dialogue.txt" ; 8CFCCC
      dialogueLoverHomeCastleReplyCreidne .include "text/dialogue/compiled/LoverHomeCastle/ReplyCreidne.dialogue.txt" ; 8CFCF6
      dialogueLoverHomeCastleReplyMuirne .include "text/dialogue/compiled/LoverHomeCastle/ReplyMuirne.dialogue.txt" ; 8CFD11
      dialogueLoverHomeCastleReplyJulia .include "text/dialogue/compiled/LoverHomeCastle/ReplyJulia.dialogue.txt" ; 8CFD29
      dialogueLoverHomeCastleReplyAltena .include "text/dialogue/compiled/LoverHomeCastle/ReplyAltena.dialogue.txt" ; 8CFD4A
      dialogueLoverHomeCastleReplyHermina .include "text/dialogue/compiled/LoverHomeCastle/ReplyHermina.dialogue.txt" ; 8CFD66
      dialogueLoverHomeCastleReplyLinda .include "text/dialogue/compiled/LoverHomeCastle/ReplyLinda.dialogue.txt" ; 8CFD8A
      dialogueLoverHomeCastleReplyLaylea .include "text/dialogue/compiled/LoverHomeCastle/ReplyLaylea.dialogue.txt" ; 8CFDB5
      dialogueLoverHomeCastleReplyJeanne .include "text/dialogue/compiled/LoverHomeCastle/ReplyJeanne.dialogue.txt" ; 8CFDD6
      dialogueLoverHomeCastleReplyIucharba .include "text/dialogue/compiled/LoverHomeCastle/ReplyIucharba.dialogue.txt" ; 8CFDFA
      dialogueLoverHomeCastleReplyScathach .include "text/dialogue/compiled/LoverHomeCastle/ReplyScathach.dialogue.txt" ; 8CFE15
      dialogueLoverHomeCastleReplyFebal .include "text/dialogue/compiled/LoverHomeCastle/ReplyFebal.dialogue.txt" ; 8CFE33
      dialogueLoverHomeCastleReplyCoirpre .include "text/dialogue/compiled/LoverHomeCastle/ReplyCoirpre.dialogue.txt" ; 8CFE40
      dialogueLoverHomeCastleReplyCed .include "text/dialogue/compiled/LoverHomeCastle/ReplyCed.dialogue.txt" ; 8CFE66
      dialogueLoverHomeCastleReplyDiarmuid .include "text/dialogue/compiled/LoverHomeCastle/ReplyDiarmuid.dialogue.txt" ; 8CFE7F
      dialogueLoverHomeCastleReplyLester .include "text/dialogue/compiled/LoverHomeCastle/ReplyLester.dialogue.txt" ; 8CFE95
      dialogueLoverHomeCastleReplyArthur .include "text/dialogue/compiled/LoverHomeCastle/ReplyArthur.dialogue.txt" ; 8CFEA9
      dialogueLoverHomeCastleReplyPatty .include "text/dialogue/compiled/LoverHomeCastle/ReplyPatty.dialogue.txt" ; 8CFEC4
      dialogueLoverHomeCastleReplyLarcei .include "text/dialogue/compiled/LoverHomeCastle/ReplyLarcei.dialogue.txt" ; 8CFEEE
      dialogueLoverHomeCastleReplyLana .include "text/dialogue/compiled/LoverHomeCastle/ReplyLana.dialogue.txt" ; 8CFF09
      dialogueLoverHomeCastleReplyFee .include "text/dialogue/compiled/LoverHomeCastle/ReplyFee.dialogue.txt" ; 8CFF21
      dialogueLoverHomeCastleReplyTine .include "text/dialogue/compiled/LoverHomeCastle/ReplyTine.dialogue.txt" ; 8CFF45
      dialogueLoverHomeCastleReplyLene .include "text/dialogue/compiled/LoverHomeCastle/ReplyLene.dialogue.txt" ; 8CFF70
      dialogueLoverHomeCastleReplyNanna .include "text/dialogue/compiled/LoverHomeCastle/ReplyNanna.dialogue.txt" ; 8CFF91
      dialogueLoverHomeCastleUnit1NameSama .include "text/dialogue/compiled/LoverHomeCastle/Unit1NameSama.dialogue.txt" ; 8CFFB5
      dialogueLoverHomeCastleUnit2NameSama .include "text/dialogue/compiled/LoverHomeCastle/Unit2NameSama.dialogue.txt" ; 8CFFBB
      dialogueLoverHomeCastleUnit1Name .include "text/dialogue/compiled/LoverHomeCastle/Unit1Name.dialogue.txt" ; 8CFFC1
      dialogueLoverHomeCastleUnit2Name .include "text/dialogue/compiled/LoverHomeCastle/Unit2Name.dialogue.txt" ; 8CFFC4

      .fill 57, $00


    .here

    * = $0D8000
    .logical $8D8000

      .dsection DemoBattlesSection

      .include "events/Chapter10/EventChapter10Opening.asm"
      .include "events/Chapter10/EventChapter10RiddellLeisurelyCharge.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued1.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued2.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued3.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued4.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued5.asm"
      .include "events/Chapter10/EventChapter10CivilianRescued6.asm"
      .include "events/Chapter10/EventChapter10KronosSeized.asm"
      .include "events/Chapter10/EventChapter10RhodosSeized.asm"
      .include "events/Chapter10/EventChapter10MiletosSpawn.asm"
      .include "events/Chapter10/EventChapter10MiletosSeized.asm"
      .include "events/Chapter10/EventChapter10ChalphySpawn.asm"
      .include "events/Chapter10/EventChapter10SeliphPalmarchTalk.asm"
      .include "events/Chapter10/EventChapter10Ending.asm"
      .include "events/Chapter10/EventChapter10JuliusKilledUnit.asm"
      .include "events/Chapter10/EventChapter10IshtarKilledUnit.asm"
      .include "events/Chapter10/EventChapter10JuliusDied.asm"
      .include "events/Chapter10/EventChapter10IshtarDied.asm"
      .include "events/Chapter10/EventChapter10Village1.asm"
      .include "events/Chapter10/EventChapter10Village2.asm"
      .include "events/Chapter10/EventChapter10Village3.asm"
      .include "events/Chapter10/EventChapter10VillageMagicRing.asm"
      .include "events/Chapter10/EventChapter10Village4.asm"
      .include "events/Chapter10/EventChapter10Village5.asm"
      .include "events/Chapter10/EventChapter10HildaDied.asm"
      .include "events/Chapter10/EventChapter10_185.asm"
      .include "events/Chapter10/EventChapter10SeliphAtSea.asm"
      .include "events/Chapter10/EventChapter10_18A.asm"

      dialogueChapter10WorldMap1 .include "text/dialogue/compiled/Chapter10/WorldMap1.dialogue.txt" ; 8D8DC4
      dialogueChapter10WorldMap2 .include "text/dialogue/compiled/Chapter10/WorldMap2.dialogue.txt" ; 8D8E19

      dialogueEventDebug8D9093 .include "text/dialogue/compiled/General/EventDebug8D9093.dialogue.txt" ; 8D9093
      dialogueEventDebug8D90A6 .include "text/dialogue/compiled/General/EventDebug8D90A6.dialogue.txt" ; 8D90A6

      dialogueCastleNameMadino .include "text/dialogue/compiled/CastleNames/Madino.dialogue.txt"
      dialogueCastleNameSylvale .include "text/dialogue/compiled/CastleNames/Sylvale.dialogue.txt"
      dialogueCastleNameAnphony .include "text/dialogue/compiled/CastleNames/Anphony.dialogue.txt"
      dialogueCastleNameAgusti .include "text/dialogue/compiled/CastleNames/Agusti.dialogue.txt"
      dialogueCastleNameHeirhein .include "text/dialogue/compiled/CastleNames/Heirhein.dialogue.txt"
      dialogueCastleNameMackily .include "text/dialogue/compiled/CastleNames/Mackily.dialogue.txt"
      dialogueCastleNameNordion .include "text/dialogue/compiled/CastleNames/Nordion.dialogue.txt"
      dialogueCastleNameVelthomer .include "text/dialogue/compiled/CastleNames/Velthomer.dialogue.txt"
      dialogueCastleNameFrisia .include "text/dialogue/compiled/CastleNames/Frisia.dialogue.txt"
      dialogueCastleNameBelhalla .include "text/dialogue/compiled/CastleNames/Belhalla.dialogue.txt"
      dialogueCastleNameDozel .include "text/dialogue/compiled/CastleNames/Dozel.dialogue.txt"
      dialogueCastleNameEdda .include "text/dialogue/compiled/CastleNames/Edda.dialogue.txt" ; Unused.
      dialogueCastleNameChalphy .include "text/dialogue/compiled/CastleNames/Chalphy.dialogue.txt"
      dialogueCastleNameYngvi .include "text/dialogue/compiled/CastleNames/Yngvi.dialogue.txt"
      dialogueCastleNameLeinster .include "text/dialogue/compiled/CastleNames/Leinster.dialogue.txt"
      dialogueCastleNameConnacht .include "text/dialogue/compiled/CastleNames/Connacht.dialogue.txt"
      dialogueCastleNameMunster .include "text/dialogue/compiled/CastleNames/Munster.dialogue.txt"
      dialogueCastleNameMergen .include "text/dialogue/compiled/CastleNames/Mergen.dialogue.txt"
      dialogueCastleNameUlster .include "text/dialogue/compiled/CastleNames/Ulster.dialogue.txt"
      dialogueCastleNameOrgahil .include "text/dialogue/compiled/CastleNames/Orgahil.dialogue.txt"
      dialogueCastleNameTofa .include "text/dialogue/compiled/CastleNames/Tofa.dialogue.txt"
      dialogueCastleNameSailane .include "text/dialogue/compiled/CastleNames/Sailane.dialogue.txt"
      dialogueCastleNameZaxon .include "text/dialogue/compiled/CastleNames/Zaxon.dialogue.txt"
      dialogueCastleNameSilesse .include "text/dialogue/compiled/CastleNames/Silesse.dialogue.txt"
      dialogueCastleNameRubeck .include "text/dialogue/compiled/CastleNames/Rubeck.dialogue.txt"
      dialogueCastleNameTirnanog .include "text/dialogue/compiled/CastleNames/Tirnanog.dialogue.txt"
      dialogueCastleNameGaneishire .include "text/dialogue/compiled/CastleNames/Ganeishire.dialogue.txt"
      dialogueCastleNameSofala .include "text/dialogue/compiled/CastleNames/Sofala.dialogue.txt" ; Unused.
      dialogueCastleNameIsaach .include "text/dialogue/compiled/CastleNames/Isaach.dialogue.txt" ; Unused.
      dialogueCastleNameRibaut .include "text/dialogue/compiled/CastleNames/Ribaut.dialogue.txt"
      dialogueCastleNameFinola .include "text/dialogue/compiled/CastleNames/Finola.dialogue.txt"
      dialogueCastleNameAed .include "text/dialogue/compiled/CastleNames/Aed.dialogue.txt"
      dialogueCastleNameDahna .include "text/dialogue/compiled/CastleNames/Dahna.dialogue.txt"
      dialogueCastleNameVerdane .include "text/dialogue/compiled/CastleNames/Verdane.dialogue.txt"
      dialogueCastleNameEvans .include "text/dialogue/compiled/CastleNames/Evans.dialogue.txt"
      dialogueCastleNameGenoa .include "text/dialogue/compiled/CastleNames/Genoa.dialogue.txt"
      dialogueCastleNameMarpha .include "text/dialogue/compiled/CastleNames/Marpha.dialogue.txt"
      dialogueCastleNameMiletos .include "text/dialogue/compiled/CastleNames/Miletos.dialogue.txt"
      dialogueCastleNamePeruluke .include "text/dialogue/compiled/CastleNames/Peruluke.dialogue.txt"
      dialogueCastleNameKronos .include "text/dialogue/compiled/CastleNames/Kronos.dialogue.txt"
      dialogueCastleNameRhodos .include "text/dialogue/compiled/CastleNames/Rhodos.dialogue.txt"
      dialogueCastleNameMeath .include "text/dialogue/compiled/CastleNames/Meath.dialogue.txt"
      dialogueCastleNameCappadocia .include "text/dialogue/compiled/CastleNames/Cappadocia.dialogue.txt"
      dialogueCastleNameLutetia .include "text/dialogue/compiled/CastleNames/Lutetia.dialogue.txt"
      dialogueCastleNameThracia .include "text/dialogue/compiled/CastleNames/Thracia.dialogue.txt"
      dialogueCastleNameGalatia .include "text/dialogue/compiled/CastleNames/Galatia.dialogue.txt"

      aDialogueCharacterNames .binclude "data/dialogue/DialogueCharacterNames.csv.asm"

      dialogueCharacterNameSigurd .include "text/dialogue/compiled/CharacterNames/Sigurd.dialogue.txt" ; 8D928B
      dialogueCharacterNameNaoise .include "text/dialogue/compiled/CharacterNames/Naoise.dialogue.txt" ; 8D9291
      dialogueCharacterNameAlec .include "text/dialogue/compiled/CharacterNames/Alec.dialogue.txt" ; 8D9298
      dialogueCharacterNameArden .include "text/dialogue/compiled/CharacterNames/Arden.dialogue.txt" ; 8D929D
      dialogueCharacterNameFinn .include "text/dialogue/compiled/CharacterNames/Finn.dialogue.txt" ; 8D92A3
      dialogueCharacterNameQuan .include "text/dialogue/compiled/CharacterNames/Quan.dialogue.txt" ; 8D92A8
      dialogueCharacterNameMidir .include "text/dialogue/compiled/CharacterNames/Midir.dialogue.txt" ; 8D92AE
      dialogueCharacterNameLewyn .include "text/dialogue/compiled/CharacterNames/Lewyn.dialogue.txt" ; 8D92B5
      dialogueCharacterNameChulainn .include "text/dialogue/compiled/CharacterNames/Chulainn.dialogue.txt" ; 8D92BB
      dialogueCharacterNameAzel .include "text/dialogue/compiled/CharacterNames/Azel.dialogue.txt" ; 8D92C0
      dialogueCharacterNameJamke .include "text/dialogue/compiled/CharacterNames/Jamke.dialogue.txt" ; 8D92C5
      dialogueCharacterNameClaude .include "text/dialogue/compiled/CharacterNames/Claude.dialogue.txt" ; 8D92CB
      dialogueCharacterNameBeowulf .include "text/dialogue/compiled/CharacterNames/Beowulf.dialogue.txt" ; 8D92D1
      dialogueCharacterNameLex .include "text/dialogue/compiled/CharacterNames/Lex.dialogue.txt" ; 8D92DB
      dialogueCharacterNameDew .include "text/dialogue/compiled/CharacterNames/Dew.dialogue.txt" ; 8D92E1
      dialogueCharacterNameDeirdre .include "text/dialogue/compiled/CharacterNames/Deirdre.dialogue.txt" ; 8D92E6
      dialogueCharacterNameEthlyn .include "text/dialogue/compiled/CharacterNames/Ethlyn.dialogue.txt" ; 8D92ED
      dialogueCharacterNameLachesis .include "text/dialogue/compiled/CharacterNames/Lachesis.dialogue.txt" ; 8D92F3
      dialogueCharacterNameAyra .include "text/dialogue/compiled/CharacterNames/Ayra.dialogue.txt" ; 8D92F9
      dialogueCharacterNameErinys .include "text/dialogue/compiled/CharacterNames/Erinys.dialogue.txt" ; 8D92FE
      dialogueCharacterNameTailtiu .include "text/dialogue/compiled/CharacterNames/Tailtiu.dialogue.txt" ; 8D9304
      dialogueCharacterNameSilvia .include "text/dialogue/compiled/CharacterNames/Silvia.dialogue.txt" ; 8D930B
      dialogueCharacterNameEdain .include "text/dialogue/compiled/CharacterNames/Edain.dialogue.txt" ; 8D9312
      dialogueCharacterNameBrigid .include "text/dialogue/compiled/CharacterNames/Brigid.dialogue.txt" ; 8D9319
      dialogueCharacterNameSeliph .include "text/dialogue/compiled/CharacterNames/Seliph.dialogue.txt" ; 8D9320
      dialogueCharacterNameShannan .include "text/dialogue/compiled/CharacterNames/Shannan.dialogue.txt" ; 8D9325
      dialogueCharacterNameDalvin .include "text/dialogue/compiled/CharacterNames/Dalvin.dialogue.txt" ; 8D932B
      dialogueCharacterNameAsaello .include "text/dialogue/compiled/CharacterNames/Asaello.dialogue.txt" ; 8D9332
      dialogueCharacterNameLeif .include "text/dialogue/compiled/CharacterNames/Leif.dialogue.txt" ; 8D9338
      dialogueCharacterNameIuchar .include "text/dialogue/compiled/CharacterNames/Iuchar.dialogue.txt" ; 8D933D
      dialogueCharacterNameCharlot .include "text/dialogue/compiled/CharacterNames/Charlot.dialogue.txt" ; 8D9342
      dialogueCharacterNameHawk .include "text/dialogue/compiled/CharacterNames/Hawk.dialogue.txt" ; 8D9349
      dialogueCharacterNameTristan .include "text/dialogue/compiled/CharacterNames/Tristan.dialogue.txt" ; 8D934E
      dialogueCharacterNameAdultFinn .include "text/dialogue/compiled/CharacterNames/AdultFinn.dialogue.txt" ; 8D9355
      dialogueCharacterNameDeimne .include "text/dialogue/compiled/CharacterNames/Deimne.dialogue.txt" ; 8D935A
      dialogueCharacterNameHannibal .include "text/dialogue/compiled/CharacterNames/Hannibal.dialogue.txt" ; 8D9360
      dialogueCharacterNameAres .include "text/dialogue/compiled/CharacterNames/Ares.dialogue.txt" ; 8D9367
      dialogueCharacterNameAmid .include "text/dialogue/compiled/CharacterNames/Amid.dialogue.txt" ; 8D936C
      dialogueCharacterNameOifey .include "text/dialogue/compiled/CharacterNames/Oifey.dialogue.txt" ; 8D9375
      dialogueCharacterNameDaisy .include "text/dialogue/compiled/CharacterNames/Daisy.dialogue.txt" ; 8D937B
      dialogueCharacterNameCreidne .include "text/dialogue/compiled/CharacterNames/Creidne.dialogue.txt" ; 8D9381
      dialogueCharacterNameMuirne .include "text/dialogue/compiled/CharacterNames/Muirne.dialogue.txt" ; 8D9387
      dialogueCharacterNameJulia .include "text/dialogue/compiled/CharacterNames/Julia.dialogue.txt" ; 8D938B
      dialogueCharacterNameAltena .include "text/dialogue/compiled/CharacterNames/Altena.dialogue.txt" ; 8D9390
      dialogueCharacterNameHermina .include "text/dialogue/compiled/CharacterNames/Hermina.dialogue.txt" ; 8D9396
      dialogueCharacterNameLinda .include "text/dialogue/compiled/CharacterNames/Linda.dialogue.txt" ; 8D939C
      dialogueCharacterNameLaylea .include "text/dialogue/compiled/CharacterNames/Laylea.dialogue.txt" ; 8D93A1
      dialogueCharacterNameJeanne .include "text/dialogue/compiled/CharacterNames/Jeanne.dialogue.txt" ; 8D93A7
      dialogueCharacterNameIucharba .include "text/dialogue/compiled/CharacterNames/Iucharba.dialogue.txt" ; 8D93AD
      dialogueCharacterNameScathach .include "text/dialogue/compiled/CharacterNames/Scathach.dialogue.txt" ; 8D93B4
      dialogueCharacterNameFebal .include "text/dialogue/compiled/CharacterNames/Febal.dialogue.txt" ; 8D93BA
      dialogueCharacterNameCoirpre .include "text/dialogue/compiled/CharacterNames/Coirpre.dialogue.txt" ; 8D93C0
      dialogueCharacterNameCed .include "text/dialogue/compiled/CharacterNames/Ced.dialogue.txt" ; 8D93C6
      dialogueCharacterNameDiarmuid .include "text/dialogue/compiled/CharacterNames/Diarmuid.dialogue.txt" ; 8D93CB
      dialogueCharacterNameLester .include "text/dialogue/compiled/CharacterNames/Lester.dialogue.txt" ; 8D93D2
      dialogueCharacterNameArthur .include "text/dialogue/compiled/CharacterNames/Arthur.dialogue.txt" ; 8D93D8
      dialogueCharacterNamePatty .include "text/dialogue/compiled/CharacterNames/Patty.dialogue.txt" ; 8D93DE
      dialogueCharacterNameLarcei .include "text/dialogue/compiled/CharacterNames/Larcei.dialogue.txt" ; 8D93E3
      dialogueCharacterNameLana .include "text/dialogue/compiled/CharacterNames/Lana.dialogue.txt" ; 8D93E9
      dialogueCharacterNameFee .include "text/dialogue/compiled/CharacterNames/Fee.dialogue.txt" ; 8D93ED
      dialogueCharacterNameTine .include "text/dialogue/compiled/CharacterNames/Tine.dialogue.txt" ; 8D93F2
      dialogueCharacterNameLene .include "text/dialogue/compiled/CharacterNames/Lene.dialogue.txt" ; 8D93F8
      dialogueCharacterNameNanna .include "text/dialogue/compiled/CharacterNames/Nanna.dialogue.txt" ; 8D93FD

      aDialogueItemNames .binclude "data/dialogue/DialogueItemNames.csv.asm"

      dialogueItemNameIronSword .include "text/dialogue/compiled/ItemNames/IronSword.dialogue.txt" ; 8D9514
      dialogueItemNameSteelSword .include "text/dialogue/compiled/ItemNames/SteelSword.dialogue.txt" ; 8D951B
      dialogueItemNameSilverSword .include "text/dialogue/compiled/ItemNames/SilverSword.dialogue.txt" ; 8D9523
      dialogueItemNameIronBlade .include "text/dialogue/compiled/ItemNames/IronBlade.dialogue.txt" ; 8D952A
      dialogueItemNameSteelBlade .include "text/dialogue/compiled/ItemNames/SteelBlade.dialogue.txt" ; 8D9532
      dialogueItemNameSilverBlade .include "text/dialogue/compiled/ItemNames/SilverBlade.dialogue.txt" ; 8D953B
      dialogueItemNameSaveblade .include "text/dialogue/compiled/ItemNames/Saveblade.dialogue.txt" ; 8D9543
      dialogueItemNameThiefSword .include "text/dialogue/compiled/ItemNames/ThiefSword.dialogue.txt" ; 8D954B
      dialogueItemNameWardblade .include "text/dialogue/compiled/ItemNames/Wardblade.dialogue.txt" ; 8D9554
      dialogueItemNameMadblade .include "text/dialogue/compiled/ItemNames/Madblade.dialogue.txt" ; 8D955C
      dialogueItemNameBraveSword .include "text/dialogue/compiled/ItemNames/BraveSword.dialogue.txt" ; 8D9565
      dialogueItemNameSilenceSword .include "text/dialogue/compiled/ItemNames/SilenceSword.dialogue.txt" ; 8D956E
      dialogueItemNameSleepSword .include "text/dialogue/compiled/ItemNames/SleepSword.dialogue.txt" ; 8D957A
      dialogueItemNameSlimSword .include "text/dialogue/compiled/ItemNames/SlimSword.dialogue.txt" ; 8D9583
      dialogueItemNameWallblade .include "text/dialogue/compiled/ItemNames/Wallblade.dialogue.txt" ; 8D958B
      dialogueItemNameFireSword .include "text/dialogue/compiled/ItemNames/FireSword.dialogue.txt" ; 8D9593
      dialogueItemNameEarthSword .include "text/dialogue/compiled/ItemNames/EarthSword.dialogue.txt" ; 8D959B
      dialogueItemNameBoltblade .include "text/dialogue/compiled/ItemNames/Boltblade.dialogue.txt" ; 8D95A3
      dialogueItemNameWindSword .include "text/dialogue/compiled/ItemNames/WindSword.dialogue.txt" ; 8D95AC
      dialogueItemNameLightBrand .include "text/dialogue/compiled/ItemNames/LightBrand.dialogue.txt" ; 8D95B3
      dialogueItemNameMystletainn .include "text/dialogue/compiled/ItemNames/Mystletainn.dialogue.txt" ; 8D95BE
      dialogueItemNameTyrfing .include "text/dialogue/compiled/ItemNames/Tyrfing.dialogue.txt" ; 8D95C7
      dialogueItemNameBalmung .include "text/dialogue/compiled/ItemNames/Balmung.dialogue.txt" ; 8D95D0
      dialogueItemNameArmorslayer .include "text/dialogue/compiled/ItemNames/Armorslayer.dialogue.txt" ; 8D95D7
      dialogueItemNameWingclipper .include "text/dialogue/compiled/ItemNames/Wingclipper.dialogue.txt" ; 8D95E0
      dialogueItemNameBrokenSword .include "text/dialogue/compiled/ItemNames/BrokenSword.dialogue.txt" ; 8D95E8
      dialogueItemNameIronLance .include "text/dialogue/compiled/ItemNames/IronLance.dialogue.txt" ; 8D95F0
      dialogueItemNameSteelLance .include "text/dialogue/compiled/ItemNames/SteelLance.dialogue.txt" ; 8D95F7
      dialogueItemNameSilverLance .include "text/dialogue/compiled/ItemNames/SilverLance.dialogue.txt" ; 8D95FF
      dialogueItemNameJavelin .include "text/dialogue/compiled/ItemNames/Javelin.dialogue.txt" ; 8D9606
      dialogueItemNameRidersbane .include "text/dialogue/compiled/ItemNames/Ridersbane.dialogue.txt" ; 8D960B
      dialogueItemNameBraveLance .include "text/dialogue/compiled/ItemNames/BraveLance.dialogue.txt" ; 8D9613
      dialogueItemNameSlimLance .include "text/dialogue/compiled/ItemNames/SlimLance.dialogue.txt" ; 8D961C
      dialogueItemNameGungnir .include "text/dialogue/compiled/ItemNames/Gungnir.dialogue.txt" ; 8D9624
      dialogueItemNameGaeBolg .include "text/dialogue/compiled/ItemNames/GaeBolg.dialogue.txt" ; 8D962B
      dialogueItemNameBrokenLance .include "text/dialogue/compiled/ItemNames/BrokenLance.dialogue.txt" ; 8D9632
      dialogueItemNameIronAxe .include "text/dialogue/compiled/ItemNames/IronAxe.dialogue.txt" ; 8D963A
      dialogueItemNameSteelAxe .include "text/dialogue/compiled/ItemNames/SteelAxe.dialogue.txt" ; 8D9641
      dialogueItemNameSilverAxe .include "text/dialogue/compiled/ItemNames/SilverAxe.dialogue.txt" ; 8D9649
      dialogueItemNameBraveAxe .include "text/dialogue/compiled/ItemNames/BraveAxe.dialogue.txt" ; 8D9650
      dialogueItemNameSwanway .include "text/dialogue/compiled/ItemNames/Swanway.dialogue.txt" ; 8D9659
      dialogueItemNameHandAxe .include "text/dialogue/compiled/ItemNames/HandAxe.dialogue.txt" ; 8D9660
      dialogueItemNameBrokenAxe .include "text/dialogue/compiled/ItemNames/BrokenAxe.dialogue.txt" ; 8D9665
      dialogueItemNameIronBow .include "text/dialogue/compiled/ItemNames/IronBow.dialogue.txt" ; 8D966D
      dialogueItemNameSteelBow .include "text/dialogue/compiled/ItemNames/SteelBow.dialogue.txt" ; 8D9674
      dialogueItemNameSilverBow .include "text/dialogue/compiled/ItemNames/SilverBow.dialogue.txt" ; 8D967C
      dialogueItemNameBraveBow .include "text/dialogue/compiled/ItemNames/BraveBow.dialogue.txt" ; 8D9683
      dialogueItemNameKillerBow .include "text/dialogue/compiled/ItemNames/KillerBow.dialogue.txt" ; 8D968C
      dialogueItemNameYewfelle .include "text/dialogue/compiled/ItemNames/Yewfelle.dialogue.txt" ; 8D9693
      dialogueItemNameBrokenBow .include "text/dialogue/compiled/ItemNames/BrokenBow.dialogue.txt" ; 8D969A
      dialogueItemNameBallista .include "text/dialogue/compiled/ItemNames/Ballista.dialogue.txt" ; 8D96A2
      dialogueItemNameIronShot .include "text/dialogue/compiled/ItemNames/IronShot.dialogue.txt" ; 8D96AA
      dialogueItemNameKillShot .include "text/dialogue/compiled/ItemNames/KillShot.dialogue.txt" ; 8D96B3
      dialogueItemNameGreatShot .include "text/dialogue/compiled/ItemNames/GreatShot.dialogue.txt" ; 8D96BB
      dialogueItemNameFire .include "text/dialogue/compiled/ItemNames/Fire.dialogue.txt" ; 8D96C4
      dialogueItemNameElfire .include "text/dialogue/compiled/ItemNames/Elfire.dialogue.txt" ; 8D96CB
      dialogueItemNameBolganone .include "text/dialogue/compiled/ItemNames/Bolganone.dialogue.txt" ; 8D96D4
      dialogueItemNameValflame .include "text/dialogue/compiled/ItemNames/Valflame.dialogue.txt" ; 8D96DB
      dialogueItemNameMeteor .include "text/dialogue/compiled/ItemNames/Meteor.dialogue.txt" ; 8D96E4
      dialogueItemNameThunder .include "text/dialogue/compiled/ItemNames/Thunder.dialogue.txt" ; 8D96EA
      dialogueItemNameElthunder .include "text/dialogue/compiled/ItemNames/Elthunder.dialogue.txt" ; 8D96F3
      dialogueItemNameThoron .include "text/dialogue/compiled/ItemNames/Thoron.dialogue.txt" ; 8D96FE
      dialogueItemNameMjolnir .include "text/dialogue/compiled/ItemNames/Mjolnir.dialogue.txt" ; 8D9704
      dialogueItemNameBolting .include "text/dialogue/compiled/ItemNames/Bolting.dialogue.txt" ; 8D970D
      dialogueItemNameWind .include "text/dialogue/compiled/ItemNames/Wind.dialogue.txt" ; 8D9716
      dialogueItemNameElwind .include "text/dialogue/compiled/ItemNames/Elwind.dialogue.txt" ; 8D971C
      dialogueItemNameTornado .include "text/dialogue/compiled/ItemNames/Tornado.dialogue.txt" ; 8D9724
      dialogueItemNameForseti .include "text/dialogue/compiled/ItemNames/Forseti.dialogue.txt" ; 8D972B
      dialogueItemNameBlizzard .include "text/dialogue/compiled/ItemNames/Blizzard.dialogue.txt" ; 8D9733
      dialogueItemNameLight .include "text/dialogue/compiled/ItemNames/Light.dialogue.txt" ; 8D973A
      dialogueItemNameNosferatu .include "text/dialogue/compiled/ItemNames/Nosferatu.dialogue.txt" ; 8D9742
      dialogueItemNameAura .include "text/dialogue/compiled/ItemNames/Aura.dialogue.txt" ; 8D9748
      dialogueItemNameNaga .include "text/dialogue/compiled/ItemNames/Naga.dialogue.txt" ; 8D974D
      dialogueItemNameJormungandr .include "text/dialogue/compiled/ItemNames/Jormungandr.dialogue.txt" ; 8D9752
      dialogueItemNameFenrir .include "text/dialogue/compiled/ItemNames/Fenrir.dialogue.txt" ; 8D975B
      dialogueItemNameHel .include "text/dialogue/compiled/ItemNames/Hel.dialogue.txt" ; 8D9762
      dialogueItemNameLoptous .include "text/dialogue/compiled/ItemNames/Loptous.dialogue.txt" ; 8D9766
      dialogueItemNamePalimpsest .include "text/dialogue/compiled/ItemNames/Palimpsest.dialogue.txt" ; 8D976D
      dialogueItemNameHealStaff .include "text/dialogue/compiled/ItemNames/HealStaff.dialogue.txt" ; 8D9777
      dialogueItemNameMendStaff .include "text/dialogue/compiled/ItemNames/MendStaff.dialogue.txt" ; 8D977F
      dialogueItemNameRecoverStaff .include "text/dialogue/compiled/ItemNames/RecoverStaff.dialogue.txt" ; 8D9788
      dialogueItemNamePhysicStaff .include "text/dialogue/compiled/ItemNames/PhysicStaff.dialogue.txt" ; 8D9791
      dialogueItemNameFortify .include "text/dialogue/compiled/ItemNames/Fortify.dialogue.txt" ; 8D979A
      dialogueItemNameReturnStaff .include "text/dialogue/compiled/ItemNames/ReturnStaff.dialogue.txt" ; 8D97A3
      dialogueItemNameWarpStaff .include "text/dialogue/compiled/ItemNames/WarpStaff.dialogue.txt" ; 8D97AC
      dialogueItemNameRescueStaff .include "text/dialogue/compiled/ItemNames/RescueStaff.dialogue.txt" ; 8D97B4
      dialogueItemNameCharmStaff .include "text/dialogue/compiled/ItemNames/CharmStaff.dialogue.txt" ; 8D97BE
      dialogueItemNameRestoreStaff .include "text/dialogue/compiled/ItemNames/RestoreStaff.dialogue.txt" ; 8D97C7
      dialogueItemNameValkyrieStaff .include "text/dialogue/compiled/ItemNames/ValkyrieStaff.dialogue.txt" ; 8D97CF
      dialogueItemNameSilenceStaff .include "text/dialogue/compiled/ItemNames/SilenceStaff.dialogue.txt" ; 8D97D9
      dialogueItemNameSleepStaff .include "text/dialogue/compiled/ItemNames/SleepStaff.dialogue.txt" ; 8D97E5
      dialogueItemNameBerserkStaff .include "text/dialogue/compiled/ItemNames/BerserkStaff.dialogue.txt" ; 8D97EE
      dialogueItemNameThiefStaff .include "text/dialogue/compiled/ItemNames/ThiefStaff.dialogue.txt" ; 8D97F7
      dialogueItemNameBrokenStaff .include "text/dialogue/compiled/ItemNames/BrokenStaff.dialogue.txt" ; 8D97FF
      dialogueItemNameRenewalBand .include "text/dialogue/compiled/ItemNames/RenewalBand.dialogue.txt" ; 8D9807
      dialogueItemNameParaband .include "text/dialogue/compiled/ItemNames/Paraband.dialogue.txt" ; 8D9810
      dialogueItemNameThiefBand .include "text/dialogue/compiled/ItemNames/ThiefBand.dialogue.txt" ; 8D9819
      dialogueItemNameMiracleBand .include "text/dialogue/compiled/ItemNames/MiracleBand.dialogue.txt" ; 8D9822
      dialogueItemNamePursuitRing .include "text/dialogue/compiled/ItemNames/PursuitRing.dialogue.txt" ; 8D982B
      dialogueItemNameRecoverRing .include "text/dialogue/compiled/ItemNames/RecoverRing.dialogue.txt" ; 8D9834
      dialogueItemNameBargainBand .include "text/dialogue/compiled/ItemNames/BargainBand.dialogue.txt" ; 8D983D
      dialogueItemNameKnightRing .include "text/dialogue/compiled/ItemNames/KnightRing.dialogue.txt" ; 8D9846
      dialogueItemNameAnteband .include "text/dialogue/compiled/ItemNames/Anteband.dialogue.txt" ; 8D984E
      dialogueItemNameSpeedRing .include "text/dialogue/compiled/ItemNames/SpeedRing.dialogue.txt" ; 8D9857
      dialogueItemNameMagicRing .include "text/dialogue/compiled/ItemNames/MagicRing.dialogue.txt" ; 8D9860
      dialogueItemNamePowerRing .include "text/dialogue/compiled/ItemNames/PowerRing.dialogue.txt" ; 8D9869
      dialogueItemNameShieldRing .include "text/dialogue/compiled/ItemNames/ShieldRing.dialogue.txt" ; 8D9871
      dialogueItemNameBarrierRing .include "text/dialogue/compiled/ItemNames/BarrierRing.dialogue.txt" ; 8D987A
      dialogueItemNameLegRing .include "text/dialogue/compiled/ItemNames/LegRing.dialogue.txt" ; 8D9882
      dialogueItemNameSkillRing .include "text/dialogue/compiled/ItemNames/SkillRing.dialogue.txt" ; 8D988A

      aDialogueClassNames .binclude "data/dialogue/DialogueClassNames.csv.asm"

      dialogueClassNameCavalier .include "text/dialogue/compiled/ClassNames/Cavalier.dialogue.txt" ; 8D9922
      dialogueClassNameLanceKnight .include "text/dialogue/compiled/ClassNames/LanceKnight.dialogue.txt" ; 8D992B
      dialogueClassNameBowKnight .include "text/dialogue/compiled/ClassNames/BowKnight.dialogue.txt" ; 8D9933
      dialogueClassNameAxeKnight .include "text/dialogue/compiled/ClassNames/AxeKnight.dialogue.txt" ; 8D993B
      dialogueClassNameFreeKnight .include "text/dialogue/compiled/ClassNames/FreeKnight.dialogue.txt" ; 8D9943
      dialogueClassNameTroubadour .include "text/dialogue/compiled/ClassNames/Troubadour.dialogue.txt" ; 8D994B
      dialogueClassNameKnightLord .include "text/dialogue/compiled/ClassNames/KnightLord.dialogue.txt" ; 8D9953
      dialogueClassNameDukeKnight .include "text/dialogue/compiled/ClassNames/DukeKnight.dialogue.txt" ; 8D995B
      dialogueClassNameMasterKnight .include "text/dialogue/compiled/ClassNames/MasterKnight.dialogue.txt" ; 8D9964
      dialogueClassNamePaladin .include "text/dialogue/compiled/ClassNames/Paladin.dialogue.txt" ; 8D996D
      dialogueClassNameArchKnight .include "text/dialogue/compiled/ClassNames/ArchKnight.dialogue.txt" ; 8D9974
      dialogueClassNameRanger .include "text/dialogue/compiled/ClassNames/Ranger.dialogue.txt" ; 8D997B
      dialogueClassNameMageKnight .include "text/dialogue/compiled/ClassNames/MageKnight.dialogue.txt" ; 8D9985
      dialogueClassNameGreatKnight .include "text/dialogue/compiled/ClassNames/GreatKnight.dialogue.txt" ; 8D998D
      dialogueClassNamePegasusRider .include "text/dialogue/compiled/ClassNames/PegasusRider.dialogue.txt" ; 8D9996
      dialogueClassNamePegasusKnight .include "text/dialogue/compiled/ClassNames/PegasusKnight.dialogue.txt" ; 8D99A0
      dialogueClassNameFalconKnight .include "text/dialogue/compiled/ClassNames/FalconKnight.dialogue.txt" ; 8D99A9
      dialogueClassNameDragonRider .include "text/dialogue/compiled/ClassNames/DragonRider.dialogue.txt" ; 8D99B3
      dialogueClassNameDraconier .include "text/dialogue/compiled/ClassNames/Draconier.dialogue.txt" ; 8D99BD
      dialogueClassNameDracorex .include "text/dialogue/compiled/ClassNames/Dracorex.dialogue.txt" ; 8D99C6
      dialogueClassNameArcher .include "text/dialogue/compiled/ClassNames/Archer.dialogue.txt" ; 8D99D0
      dialogueClassNameMyrmidon .include "text/dialogue/compiled/ClassNames/Myrmidon.dialogue.txt" ; 8D99D9
      dialogueClassNameSwordmaster .include "text/dialogue/compiled/ClassNames/Swordmaster.dialogue.txt" ; 8D99E3
      dialogueClassNameSniper .include "text/dialogue/compiled/ClassNames/Sniper.dialogue.txt" ; 8D99EC
      dialogueClassNameHero .include "text/dialogue/compiled/ClassNames/Hero.dialogue.txt" ; 8D99F3
      dialogueClassNameGeneral .include "text/dialogue/compiled/ClassNames/General.dialogue.txt" ; 8D99FB
      dialogueClassNameEmperor .include "text/dialogue/compiled/ClassNames/Emperor.dialogue.txt" ; 8D9A02
      dialogueClassNameBaron .include "text/dialogue/compiled/ClassNames/Baron.dialogue.txt" ; 8D9A09
      dialogueClassNameSoldier .include "text/dialogue/compiled/ClassNames/Soldier.dialogue.txt" ; 8D9A0E
      dialogueClassNameSpearman .include "text/dialogue/compiled/ClassNames/Spearman.dialogue.txt" ; 8D9A15
      dialogueClassNameAxeSoldier .include "text/dialogue/compiled/ClassNames/AxeSoldier.dialogue.txt" ; 8D9A1F
      dialogueClassNameBowSoldier .include "text/dialogue/compiled/ClassNames/BowSoldier.dialogue.txt" ; 8D9A29
      dialogueClassNameSwordSoldier .include "text/dialogue/compiled/ClassNames/SwordSoldier.dialogue.txt" ; 8D9A30
      dialogueClassNameLanceArmor .include "text/dialogue/compiled/ClassNames/LanceArmor.dialogue.txt" ; 8D9A3A
      dialogueClassNameAxeArmor .include "text/dialogue/compiled/ClassNames/AxeArmor.dialogue.txt" ; 8D9A40
      dialogueClassNameBowArmor .include "text/dialogue/compiled/ClassNames/BowArmor.dialogue.txt" ; 8D9A49
      dialogueClassNameSwordArmor .include "text/dialogue/compiled/ClassNames/SwordArmor.dialogue.txt" ; 8D9A51
      dialogueClassNameBarbarian .include "text/dialogue/compiled/ClassNames/Barbarian.dialogue.txt" ; 8D9A5A
      dialogueClassNameFighter .include "text/dialogue/compiled/ClassNames/Fighter.dialogue.txt" ; 8D9A62
      dialogueClassNameBrigand .include "text/dialogue/compiled/ClassNames/Brigand.dialogue.txt" ; 8D9A6C
      dialogueClassNameWarrior .include "text/dialogue/compiled/ClassNames/Warrior.dialogue.txt" ; 8D9A76
      dialogueClassNameHunter .include "text/dialogue/compiled/ClassNames/Hunter.dialogue.txt" ; 8D9A7D
      dialogueClassNamePirate .include "text/dialogue/compiled/ClassNames/Pirate.dialogue.txt" ; 8D9A83
      dialogueClassNameJuniorLord .include "text/dialogue/compiled/ClassNames/JuniorLord.dialogue.txt" ; 8D9A8A
      dialogueClassNameWarMage .include "text/dialogue/compiled/ClassNames/WarMage.dialogue.txt" ; 8D9A93
      dialogueClassNamePrince .include "text/dialogue/compiled/ClassNames/Prince.dialogue.txt" ; 8D9A9D
      dialogueClassNamePrincess .include "text/dialogue/compiled/ClassNames/Princess.dialogue.txt" ; 8D9AA3
      dialogueClassNameWarMageF .include "text/dialogue/compiled/ClassNames/WarMageF.dialogue.txt" ; 8D9AAA
      dialogueClassNameQueen .include "text/dialogue/compiled/ClassNames/Queen.dialogue.txt" ; 8D9AB4
      dialogueClassNameDancer .include "text/dialogue/compiled/ClassNames/Dancer.dialogue.txt" ; 8D9ABA
      dialogueClassNamePriest .include "text/dialogue/compiled/ClassNames/Priest.dialogue.txt" ; 8D9AC3
      dialogueClassNameMage .include "text/dialogue/compiled/ClassNames/Mage.dialogue.txt" ; 8D9ACA
      dialogueClassNameFireMage .include "text/dialogue/compiled/ClassNames/FireMage.dialogue.txt" ; 8D9ACF
      dialogueClassNameThunderMage .include "text/dialogue/compiled/ClassNames/ThunderMage.dialogue.txt" ; 8D9AD8
      dialogueClassNameWindMage .include "text/dialogue/compiled/ClassNames/WindMage.dialogue.txt" ; 8D9AE4
      dialogueClassNameHighPriest .include "text/dialogue/compiled/ClassNames/HighPriest.dialogue.txt" ; 8D9AED
      dialogueClassNameBishop .include "text/dialogue/compiled/ClassNames/Bishop.dialogue.txt" ; 8D9AF6
      dialogueClassNameSage .include "text/dialogue/compiled/ClassNames/Sage.dialogue.txt" ; 8D9AFD
      dialogueClassNameBard .include "text/dialogue/compiled/ClassNames/Bard.dialogue.txt" ; 8D9B02
      dialogueClassNamePriestess .include "text/dialogue/compiled/ClassNames/Priestess.dialogue.txt" ; 8D9B07
      dialogueClassNameDarkMage .include "text/dialogue/compiled/ClassNames/DarkMage.dialogue.txt" ; 8D9B0E
      dialogueClassNameDarkBishop .include "text/dialogue/compiled/ClassNames/DarkBishop.dialogue.txt" ; 8D9B16
      dialogueClassNameThief .include "text/dialogue/compiled/ClassNames/Thief.dialogue.txt" ; 8D9B1D
      dialogueClassNameRogue .include "text/dialogue/compiled/ClassNames/Rogue.dialogue.txt" ; 8D9B22
      dialogueClassNameCivilian .include "text/dialogue/compiled/ClassNames/Civilian.dialogue.txt" ; 8D9B2C
      dialogueClassNameChild .include "text/dialogue/compiled/ClassNames/Child.dialogue.txt" ; 8D9B33
      dialogueClassNameBallistician .include "text/dialogue/compiled/ClassNames/Ballistician.dialogue.txt" ; 8D9B3A
      dialogueClassNameIronArch .include "text/dialogue/compiled/ClassNames/IronArch.dialogue.txt" ; 8D9B42
      dialogueClassNameKillArch .include "text/dialogue/compiled/ClassNames/KillArch.dialogue.txt" ; 8D9B4B
      dialogueClassNameGreatArch .include "text/dialogue/compiled/ClassNames/GreatArch.dialogue.txt" ; 8D9B53
      dialogueClassNameDarkPrince .include "text/dialogue/compiled/ClassNames/DarkPrince.dialogue.txt" ; 8D9B5C

      ; 8d9b65

      .dsection SaveMenuRowTextsSection
      .dsection ChapterTitleTextsSection
      .dsection JugdralHistoryTextSection
      .dsection OpeningDialogueSection

      dialogueGen1HomeCastleSeized .include "text/dialogue/compiled/General/Gen1HomeCastleSeized.dialogue.txt" ; 8D9FB1
      dialogueGen2HomeCastleSeized .include "text/dialogue/compiled/General/Gen2HomeCastleSeized.dialogue.txt" ; 8D9FED
      dialogueSigurdDeathReaction .include "text/dialogue/compiled/General/SigurdDeathReaction.dialogue.txt" ; 8DA022
      dialogueSeliphDeathReaction .include "text/dialogue/compiled/General/SeliphDeathReaction.dialogue.txt" ; 8DA047

      ; 8da06a

      .dsection EpilogueUpkeepSection

      .dsection EpilogueStepRoutinesSection

      .dsection StartEpilogueSection

      .dsection ScrollEpilogueCreditsSection
      .dsection DrawEpilogueCreditsSpritesSection

      .dsection EpilogueDebugButtonsUnusedSection

      .dsection SetUpEpilogueTextWindowSection

      .dsection SetUpEpilogueTextWindowUnusedSection

      .dsection EpilogueCreditsLayerHDMAInitSection

      .dsection EpilogueCreditsLayerHDMACodeSection

      .dsection EpilogueCreditsWaveHDMACycleSection

      .dsection DrawEpilogueCreditsSpriteSection

      .dsection Data8DA737Section

      .dsection InitEpilogueCreditsSpritesSection

      .dsection ASMCSetOpeningMapChapter9Section

      .dsection ProcOpeningSkyScrollSection

      .dsection ProcOpeningSkyScroll8DAA9ESection

      .dsection ProcOpeningSkyScrollCodeSection

      .dsection OpeningCreditsSection

      .dsection ScrollEpilogueRecordTextSection

      .dsection EpilogueDebugButtons2UnusedSection

      .dsection EpilogueRecordsBrightnessHDMAInfoSection

      .dsection EpilogueRecordLayerHDMACycleSection

      .dsection SetUpEpilogueRecordTextWindowSection
      .dsection ShowEpilogueEndScreenSection

      .dsection ShowEpilogueRankingScreenSection

      .dsection DrawRankingScreenRankingsSection
      .dsection DrawRankingScreenHoursSection
      .dsection DrawRankingScreenMinutesSection
      .dsection DrawRankingScreenCompletionsSection
      .dsection DrawRankingScreenLettersSection
      .dsection CheckEpilogueSecretCodeSection

      .dsection EpilogueSecretCodeSection

      .dsection NextEpilogueCharacterEndingSection

      .dsection CheckEpilogueQuitButtonSection

      .dsection StartEpilogueCharacterSceneSection

      .dsection Data8DB5C8Section

      .dsection EpilogueDialogueWorldMapCodeSection

      .dsection dialogueEpilogueCredits8DC964Section

      .dsection Data8DCF88Section

      .dsection OpeningCreditsVScrollHDMANoOpSection

      dialogueChapterEpilogueWorldMapSilesse .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapSilesse.dialogue.txt" ; 8DDCA7
      dialogueChapterEpilogueWorldMap_Silesse_NoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_NoInheritors.dialogue.txt" ; 8DDCB3
      dialogueChapterEpilogueWorldMap_Silesse_Inherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Inherited.dialogue.txt" ; 8DDE0C
      dialogueChapterEpilogueWorldMap_Silesse_Piece_Start .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_Start.dialogue.txt" ; 8DDEE5
      dialogueChapterEpilogueWorldMap_Silesse_Piece_End .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_End.dialogue.txt" ; 8DDEF0
      dialogueChapterEpilogueWorldMap_Silesse_Piece_RulerNoLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_RulerNoLover.dialogue.txt" ; 8DDF0B
      dialogueChapterEpilogueWorldMap_Silesse_Piece_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_RulersLover.dialogue.txt" ; 8DDF15
      dialogueChapterEpilogueWorldMap_Silesse_Piece_RulersSister .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_RulersSister.dialogue.txt" ; 8DDF36
      dialogueChapterEpilogueWorldMap_Silesse_Piece_CedHawk .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawk.dialogue.txt" ; 8DDF4E
      dialogueChapterEpilogueWorldMap_Silesse_Piece_CedHawkLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawkLover.dialogue.txt" ; 8DDF73
      dialogueChapterEpilogueWorldMap_Silesse_Piece_FeeHermina .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Silesse_Piece_FeeHermina.dialogue.txt" ; 8DDF86

      dialogueChapterEpilogueWorldMapNewThracia .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapNewThracia.dialogue.txt" ; 8DDFA2
      dialogueChapterEpilogueWorldMap_NewThracia_NoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_NewThracia_NoInheritors.dialogue.txt" ; 8DDFAE
      dialogueChapterEpilogueWorldMap_NewThracia_Inherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_NewThracia_Inherited.dialogue.txt" ; 8DE0E8
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_EndLeifAndAltenaAlive .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive.dialogue.txt" ; 8DE1FE
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_LeifNoLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifNoLover.dialogue.txt" ; 8DE285
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_Start .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_Start.dialogue.txt" ; 8DE28F
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_LeifLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifLover.dialogue.txt" ; 8DE295
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_Finn .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_Finn.dialogue.txt" ; 8DE2B6
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_Hannibal .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_Hannibal.dialogue.txt" ; 8DE2D2
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_CharlotCoirpre .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpre.dialogue.txt" ; 8DE2EE
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_CharlotCoirpreLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpreLover.dialogue.txt" ; 8DE312
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_Asaello .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_Asaello.dialogue.txt" ; 8DE325
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_AsaelloLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_AsaelloLover.dialogue.txt" ; 8DE34A
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_Daisy .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_Daisy.dialogue.txt" ; 8DE35D
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_EndNoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_EndNoInheritors.dialogue.txt" ; 8DE381
      dialogueChapterEpilogueWorldMap_Piece_NewThracia_EndInherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Piece_NewThracia_EndInherited.dialogue.txt" ; 8DE39F

      dialogueChapterEpilogueWorldMapIsaach .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapIsaach.dialogue.txt" ; 8DE3C7
      dialogueChapterEpilogueWorldMap_Isaach_NoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_NoInheritors.dialogue.txt" ; 8DE3D3
      dialogueChapterEpilogueWorldMap_Isaach_Inherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Inherited.dialogue.txt" ; 8DE517
      dialogueChapterEpilogueWorldMap_Isaach_Piece_NoInheritorsSubstitutes .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsSubstitutes.dialogue.txt" ; 8DE686
      dialogueChapterEpilogueWorldMap_Isaach_Piece_NoInheritorsChildren .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsChildren.dialogue.txt" ; 8DE6A4
      dialogueChapterEpilogueWorldMap_Isaach_Piece_RulerNoLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_RulerNoLover.dialogue.txt" ; 8DE6D3
      dialogueChapterEpilogueWorldMap_Isaach_Piece_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_RulersLover.dialogue.txt" ; 8DE6DD
      dialogueChapterEpilogueWorldMap_Isaach_Piece_ScathachDalvin .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvin.dialogue.txt" ; 8DE6FE
      dialogueChapterEpilogueWorldMap_Isaach_Piece_ScathachDalvinLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvinLover.dialogue.txt" ; 8DE71B
      dialogueChapterEpilogueWorldMap_Isaach_Piece_LarceiCreidne .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_LarceiCreidne.dialogue.txt" ; 8DE730
      dialogueChapterEpilogueWorldMap_Isaach_Piece_EndNoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_EndNoInheritors.dialogue.txt" ; 8DE745
      dialogueChapterEpilogueWorldMap_Isaach_Piece_EndInherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_EndInherited.dialogue.txt" ; 8DE755
      dialogueChapterEpilogueWorldMap_Isaach_Piece_Deimne .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_Deimne.dialogue.txt" ; 8DE75D
      dialogueChapterEpilogueWorldMap_Isaach_Piece_DeimneLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_DeimneLover.dialogue.txt" ; 8DE77D
      dialogueChapterEpilogueWorldMap_Isaach_Piece_Muirne .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Isaach_Piece_Muirne.dialogue.txt" ; 8DE792

      dialogueChapterEpilogueWorldMapAgustria .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapAgustria.dialogue.txt" ; 8DE7A8
      dialogueChapterEpilogueWorldMap_Agustria_NoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_NoInheritors.dialogue.txt" ; 8DE7EE
      dialogueChapterEpilogueWorldMap_Agustria_Inherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Inherited.dialogue.txt" ; 8DE90C
      dialogueChapterEpilogueWorldMap_Agustria_Piece_RulerNoLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_RulerNoLover.dialogue.txt" ; 8DEA1B
      dialogueChapterEpilogueWorldMap_Agustria_Piece_Start .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_Start.dialogue.txt" ; 8DEA25
      dialogueChapterEpilogueWorldMap_Agustria_Piece_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_RulersLover.dialogue.txt" ; 8DEA36
      dialogueChapterEpilogueWorldMap_Agustria_Piece_LayleaLene .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_LayleaLene.dialogue.txt" ; 8DEA52
      dialogueChapterEpilogueWorldMap_Agustria_Piece_DiarmuidTristan .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristan.dialogue.txt" ; 8DEA67
      dialogueChapterEpilogueWorldMap_Agustria_Piece_DiarmuidTristanLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristanLover.dialogue.txt" ; 8DEA87
      dialogueChapterEpilogueWorldMap_Agustria_Piece_NannaJeanne .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_NannaJeanne.dialogue.txt" ; 8DEA9C
      dialogueChapterEpilogueWorldMap_Agustria_Piece_End .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Agustria_Piece_End.dialogue.txt" ; 8DEAB1

      dialogueChapterEpilogueWorldMapVerdane .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapVerdane.dialogue.txt" ; 8DEAD6
      dialogueChapterEpilogueWorldMap_Verdane_NoInheritors .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Verdane_NoInheritors.dialogue.txt" ; 8DEBAE
      dialogueChapterEpilogueWorldMap_Verdane_Inherited .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Verdane_Inherited.dialogue.txt" ; 8DECAA
      dialogueChapterEpilogueWorldMap_Verdane_Piece_JamkeSonNoLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonNoLover.dialogue.txt" ; 8DED99
      dialogueChapterEpilogueWorldMap_Verdane_Piece_JamkeSonLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonLover.dialogue.txt" ; 8DEDA3

      dialogueChapterEpilogueWorldMapGrannvale .include "text/dialogue/compiled/EpilogueWorldMap/WorldMapGrannvale.dialogue.txt" ; 8DEDC4
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_PrepareQueen .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_PrepareQueen.dialogue.txt" ; 8DEF0A
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_SoloQueen .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_SoloQueen.dialogue.txt" ; 8DEF1A
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_QueenAndJulia .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_QueenAndJulia.dialogue.txt" ; 8DEF52
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_NoQueenAndJulia .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_NoQueenAndJulia.dialogue.txt" ; 8DEFBD
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Start .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Start.dialogue.txt" ; 8DEFFB
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Velthomer_Ruler .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_Ruler.dialogue.txt" ; 8DF062
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Velthomer_AzelSonLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelSonLover.dialogue.txt" ; 8DF08D
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Velthomer_AzelChildren .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelChildren.dialogue.txt" ; 8DF0A2
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Frisia_Ruler .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_Ruler.dialogue.txt" ; 8DF0BC
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Frisia_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersLover.dialogue.txt" ; 8DF0E8
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Frisia_RulersSister .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersSister.dialogue.txt" ; 8DF0FD
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Edda_Ruler .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_Ruler.dialogue.txt" ; 8DF117
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Edda_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersLover.dialogue.txt" ; 8DF142
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Edda_RulersSister .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersSister.dialogue.txt" ; 8DF157
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_Ruler .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Ruler.dialogue.txt" ; 8DF171
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersLover.dialogue.txt" ; 8DF19C
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_RulersSister .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersSister.dialogue.txt" ; 8DF1B1
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_Iuchar .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iuchar.dialogue.txt" ; 8DF1CB
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_IucharLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharLover.dialogue.txt" ; 8DF1EA
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_Iucharba .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iucharba.dialogue.txt" ; 8DF1FF
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Dozel_IucharbaLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharbaLover.dialogue.txt" ; 8DF220
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_Ruler .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Ruler.dialogue.txt" ; 8DF235
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_RulersLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersLover.dialogue.txt" ; 8DF262
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_RulersSister .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersSister.dialogue.txt" ; 8DF277
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_Lester .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lester.dialogue.txt" ; 8DF291
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_LesterLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_LesterLover.dialogue.txt" ; 8DF2B1
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Yngvi_Lana .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lana.dialogue.txt" ; 8DF2C6
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Chalphy_Oifey .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_Oifey.dialogue.txt" ; 8DF2E0
      dialogueChapterEpilogueWorldMap_Grannvale_Piece_Chalphy_OifeyLover .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_OifeyLover.dialogue.txt" ; 8DF314
      dialogueChapterEpilogueWorldMap_WaitFrame .include "text/dialogue/compiled/EpilogueWorldMap/WorldMap_WaitFrame.dialogue.txt" ; 8DF329

      dialogueChapter07LeifSeliphTalk .include "text/dialogue/compiled/Chapter07/LeifSeliphTalk.dialogue.txt" ; 8DF32D
      dialogueChapter07DiarmuidNannaTalk .include "text/dialogue/compiled/Chapter07/DiarmuidNannaTalk.dialogue.txt" ; 8DF6F8
      dialogueChapter07TristanJeanneTalk .include "text/dialogue/compiled/Chapter07/TristanJeanneTalk.dialogue.txt" ; 8DF8FB
      dialogueChapter07TineLinda_SeliphTalk .include "text/dialogue/compiled/Chapter07/TineLinda_SeliphTalk.dialogue.txt" ; 8DFAFB

      aWorldMapEvents .binclude "data/chapter/WorldMapEvents.csv.asm"

      .include "events/ChapterPrologue/EventPrologueWorldMap.asm"
      .include "events/Chapter01/EventChapter01WorldMap.asm"
      .include "events/Chapter02/EventChapter02WorldMap.asm"
      .include "events/Chapter03/EventChapter03WorldMap.asm"
      .include "events/Chapter04/EventChapter04WorldMap.asm"
      .include "events/Chapter05/EventChapter05WorldMap.asm"
      .include "events/Chapter06/EventChapter06WorldMap.asm"
      .include "events/Chapter07/EventChapter07WorldMap.asm"
      .include "events/Chapter08/EventChapter08WorldMap.asm"
      .include "events/Chapter09/EventChapter09WorldMap.asm"
      .include "events/Chapter10/EventChapter10WorldMap.asm"
      .include "events/ChapterFinal/EventChapterFinalWorldMap.asm"
      .include "events/ChapterEpilogue/EventChapterEpilogueWorldMap.asm"

      .dsection ModBank8DSection ; for mods: mod/mod.asm

      #END_BANK $8D

    .here

    * = $0E8000
    .logical $8E8000

      .include "events/Chapter02/EventChapter02Opening.asm"
      .include "events/Chapter02/EventChapter02AnphonyBrigandsSpawn.asm"
      .include "events/Chapter02/EventChapter02ElliotCharge.asm"
      .include "events/Chapter02/EventChapter02PhilipDefend.asm"
      .include "events/Chapter02/EventChapter02LewynSilviaSpawn.asm"
      .include "events/Chapter02/EventChapter02AnphonySpawn.asm"
      .include "events/Chapter02/EventChapter02WaltzCharge.asm"
      .include "events/Chapter02/EventChapter02SigurdLachesisTalk.asm"
      .include "events/Chapter02/EventChapter02BeowulfTalkNoMoney.asm"
      .include "events/Chapter02/EventChapter02BeowulfTalkSuccess.asm"
      .include "events/Chapter02/EventChapter02MackilySpawn.asm"
      .include "events/Chapter02/EventChapter02ChulainnRecruitmentEvans.asm"
      .include "events/Chapter02/EventChapter02AgustiSpawn.asm"
      .include "events/Chapter02/EventChapter02LewynErinysTalk.asm"
      .include "events/Chapter02/EventChapter02Ending.asm"
      .include "events/Chapter02/EventChapter02Village8.asm"
      .include "events/Chapter02/EventChapter02VillageBargainBand.asm"
      .include "events/Chapter02/EventChapter02VillageArmorslayer.asm"
      .include "events/Chapter02/EventChapter02Village5.asm"
      .include "events/Chapter02/EventChapter02Village2.asm"
      .include "events/Chapter02/EventChapter02Village4.asm"
      .include "events/Chapter02/EventChapter02Village6.asm"
      .include "events/Chapter02/EventChapter02Village7.asm"
      .include "events/Chapter02/EventChapter02_05B.asm"
      .include "events/Chapter02/EventChapter02_05C.asm"
      .include "events/Chapter02/EventChapter02ChulainnRecruitmentHeirhein.asm"
      .include "events/Chapter02/EventChapter02ChulainnRecruitmentAnphony.asm"
      .include "events/Chapter02/EventChapter02ChulainnRecruitmentMackily.asm"
      .include "events/Chapter02/EventChapter02ChulainnRecruitmentNordion.asm"
      .include "events/Chapter02/EventChapter02HeirheinSeized.asm"
      .include "events/Chapter02/EventChapter02ErinysGroupArrive.asm"
      .include "events/Chapter02/EventChapter02AnphonySeized.asm"
      .include "events/Chapter02/EventChapter02_064.asm"
      .include "events/Chapter02/EventChapter02MackilyWorried.asm"
      .include "events/Chapter02/EventChapter02Village1.asm"
      .include "events/Chapter02/EventChapter02Village3.asm"
      .include "events/Chapter02/EventChapter02QuanDied.asm"
      .include "events/Chapter02/EventChapter02EthlynDied.asm"
      .include "events/Chapter02/EventChapter02FinnDied.asm"
      .include "events/Chapter02/EventChapter02MackilySeized.asm"
      .include "events/Chapter02/EventChapter02_06C.asm"
      .include "events/Chapter02/EventChapter02_06D.asm"
      .include "events/Chapter02/EventChapter02_06E.asm"
      .include "events/Chapter02/EventChapter02_06F.asm"
      .include "events/Chapter02/EventChapter02MountainArmorTalk.asm"
      .include "events/Chapter02/EventChapter02ArdenPursuitRing.asm"

      dialogueChapter02WorldMap1 .include "text/dialogue/compiled/Chapter02/WorldMap1.dialogue.txt" ; 8E8AC1
      dialogueChapter02WorldMap2 .include "text/dialogue/compiled/Chapter02/WorldMap2.dialogue.txt" ; 8E8B27
      dialogueChapter02WorldMap3 .include "text/dialogue/compiled/Chapter02/WorldMap3.dialogue.txt" ; 8E8B84
      dialogueChapter02WorldMap4 .include "text/dialogue/compiled/Chapter02/WorldMap4.dialogue.txt" ; 8E8C1B

      dialogueChapter03WorldMap1 .include "text/dialogue/compiled/Chapter03/WorldMap1.dialogue.txt" ; 8E8CB7
      dialogueChapter03WorldMap2 .include "text/dialogue/compiled/Chapter03/WorldMap2.dialogue.txt" ; 8E8D17
      dialogueChapter03WorldMap3 .include "text/dialogue/compiled/Chapter03/WorldMap3.dialogue.txt" ; 8E8DAB
      dialogueChapter03WorldMap4 .include "text/dialogue/compiled/Chapter03/WorldMap4.dialogue.txt" ; 8E8E3F
      dialogueChapter03WorldMap5 .include "text/dialogue/compiled/Chapter03/WorldMap5.dialogue.txt" ; 8E8EA5

      .include "events/Chapter04/EventChapter04Opening.asm"
      .include "events/Chapter04/EventChapter04KabeiriCharge.asm"
      .include "events/Chapter04/EventChapter04DecairAndrePreparing.asm"
      .include "events/Chapter04/EventChapter04RaiseBridge.asm"
      .include "events/Chapter04/EventChapter04LowerBridge.asm"
      .include "events/Chapter04/EventChapter04PamelaSpawn.asm"
      .include "events/Chapter04/EventChapter04ManyaSpawn.asm"
      .include "events/Chapter04/EventChapter04ManyaPamelaCloseByTalk.asm"
      .include "events/Chapter04/EventChapter04_09E.asm"
      .include "events/Chapter04/EventChapter04AndreSpawn.asm"
      .include "events/Chapter04/EventChapter04ManyaDeathAndreResponse.asm"
      .include "events/Chapter04/EventChapter04ManyaDeathPlayerResponses.asm"
      .include "events/Chapter04/EventChapter04AndreLeave.asm"
      .include "events/Chapter04/EventChapter04ZaxonSpawn.asm"
      .include "events/Chapter04/EventChapter04DonovanSpawn.asm"
      .include "events/Chapter04/EventChapter04SilesseSeized.asm"
      .include "events/Chapter04/EventChapter04SilesseSeizedDecairResponse.asm"
      .include "events/Chapter04/EventChapter04LewynSilesseVisit.asm"
      .include "events/Chapter04/EventChapter04Ending.asm"
      .include "events/Chapter04/EventChapter04CivilianRescuedA.asm"
      .include "events/Chapter04/EventChapter04CivilianRescuedB.asm"
      .include "events/Chapter04/EventChapter04Village7.asm"
      .include "events/Chapter04/EventChapter04Village4.asm"
      .include "events/Chapter04/EventChapter04Village5.asm"
      .include "events/Chapter04/EventChapter04Village3.asm"
      .include "events/Chapter04/EventChapter04Village2.asm"
      .include "events/Chapter04/EventChapter04VillageWallbladeAnyone.asm"
      .include "events/Chapter04/EventChapter04Village6.asm"
      .include "events/Chapter04/EventChapter04Village1.asm"
      .include "events/Chapter04/EventChapter04TofaSeized.asm"
      .include "events/Chapter04/EventChapter04_0B4.asm"
      .include "events/Chapter04/EventChapter04LamiaCharge.asm"
      .include "events/Chapter04/EventChapter04VillageWallbladeSilvia.asm"
      .include "events/Chapter04/EventChapter04ErinysSilviaAdjacent.asm"
      .include "events/Chapter04/EventChapter04_0B8.asm"
      .include "events/Chapter04/EventChapter04_0B9.asm"

      .sint -1

      dialogueChapter04OpeningLewynDead .include "text/dialogue/compiled/Chapter04/OpeningLewynDead.dialogue.txt" ; 8E9B61
      dialogueChapter04OpeningErinysDead .include "text/dialogue/compiled/Chapter04/OpeningErinysDead.dialogue.txt" ; 8EA228
      dialogueChapter04OpeningLewynErinysAlive .include "text/dialogue/compiled/Chapter04/OpeningLewynErinysAlive.dialogue.txt" ; 8EA432
      dialogueChapter04OpeningQuanEthlynFinnLeave .include "text/dialogue/compiled/Chapter04/OpeningQuanEthlynFinnLeave.dialogue.txt" ; 8EA626
      dialogueChapter04OpeningQuanEthlynLeave .include "text/dialogue/compiled/Chapter04/OpeningQuanEthlynLeave.dialogue.txt" ; 8EA793
      dialogueChapter04OpeningFinnLeave .include "text/dialogue/compiled/Chapter04/OpeningFinnLeave.dialogue.txt" ; 8EA88A
      dialogueChapter04Opening2 .include "text/dialogue/compiled/Chapter04/Opening2.dialogue.txt" ; 8EA962
      dialogueChapter04KabeiriCharge .include "text/dialogue/compiled/Chapter04/KabeiriCharge.dialogue.txt" ; 8EAA84
      dialogueChapter04KabeiriBattleQuote .include "text/dialogue/compiled/Chapter04/KabeiriBattleQuote.dialogue.txt" ; 8EAADC
      dialogueChapter04DithorbaBattleQuote .include "text/dialogue/compiled/Chapter04/DithorbaBattleQuote.dialogue.txt" ; 8EAAF7
      dialogueChapter04DecairAndrePreparing .include "text/dialogue/compiled/Chapter04/DecairAndrePreparing.dialogue.txt" ; 8EAB32
      dialogueChapter04RaiseBridge .include "text/dialogue/compiled/Chapter04/RaiseBridge.dialogue.txt" ; 8EAC65
      dialogueChapter04LowerBridge .include "text/dialogue/compiled/Chapter04/LowerBridge.dialogue.txt" ; 8EACDD
      dialogueChapter04MyosBattleQuote .include "text/dialogue/compiled/Chapter04/MyosBattleQuote.dialogue.txt" ; 8EAD16
      dialogueChapter04PamelaSpawn .include "text/dialogue/compiled/Chapter04/PamelaSpawn.dialogue.txt" ; 8EAD46
      dialogueChapter04ManyaSpawn .include "text/dialogue/compiled/Chapter04/ManyaSpawn.dialogue.txt" ; 8EADF1
      dialogueChapter04ManyaPamelaCloseByTalk .include "text/dialogue/compiled/Chapter04/ManyaPamelaCloseByTalk.dialogue.txt" ; 8EAF8D
      dialogueChapter04AndreSpawn .include "text/dialogue/compiled/Chapter04/AndreSpawn.dialogue.txt" ; 8EB0C6
      dialogueChapter04ZaxonManyaBattleQuote .include "text/dialogue/compiled/Chapter04/ZaxonManyaBattleQuote.dialogue.txt" ; 8EB1AE
      dialogueChapter04PamelaBattleQuote .include "text/dialogue/compiled/Chapter04/PamelaBattleQuote.dialogue.txt" ; 8EB1D3
      dialogueChapter04SilesseAndreBattleQuote .include "text/dialogue/compiled/Chapter04/SilesseAndreBattleQuote.dialogue.txt" ; 8EB1EB
      dialogueChapter04ManyaDeathAndreResponse .include "text/dialogue/compiled/Chapter04/ManyaDeathAndreResponse.dialogue.txt" ; 8EB220
      dialogueChapter04ManyaDeathRahnaResponse .include "text/dialogue/compiled/Chapter04/ManyaDeathRahnaResponse.dialogue.txt" ; 8EB2A2
      dialogueChapter04ManyaDeathLewynResponse .include "text/dialogue/compiled/Chapter04/ManyaDeathLewynResponse.dialogue.txt" ; 8EB2DD
      dialogueChapter04ManyaDeathErinysResponse .include "text/dialogue/compiled/Chapter04/ManyaDeathErinysResponse.dialogue.txt" ; 8EB305
      dialogueChapter04AndreLeave .include "text/dialogue/compiled/Chapter04/AndreLeave.dialogue.txt" ; 8EB352
      dialogueChapter04ZaxonSpawn1 .include "text/dialogue/compiled/Chapter04/ZaxonSpawn1.dialogue.txt" ; 8EB38E
      dialogueChapter04ZaxonSpawn2 .include "text/dialogue/compiled/Chapter04/ZaxonSpawn2.dialogue.txt" ; 8EB44F
      dialogueChapter04ZaxonSpawn3 .include "text/dialogue/compiled/Chapter04/ZaxonSpawn3.dialogue.txt" ; 8EB4D2
      dialogueChapter04ZaxonSpawn4 .include "text/dialogue/compiled/Chapter04/ZaxonSpawn4.dialogue.txt" ; 8EB5BD
      dialogueChapter04DonovanSpawn .include "text/dialogue/compiled/Chapter04/DonovanSpawn.dialogue.txt" ; 8EB714
      dialogueChapter04DonovanBattleQuote .include "text/dialogue/compiled/Chapter04/DonovanBattleQuote.dialogue.txt" ; 8EB77E
      dialogueChapter04SilesseSeizedDecairAlive .include "text/dialogue/compiled/Chapter04/SilesseSeizedDecairAlive.dialogue.txt" ; 8EB793
      dialogueChapter04SilesseSeizedDecairDead .include "text/dialogue/compiled/Chapter04/SilesseSeizedDecairDead.dialogue.txt" ; 8EB97A
      dialogueChapter04DecairResponsePamelaDeadLamiaDead .include "text/dialogue/compiled/Chapter04/DecairResponsePamelaDeadLamiaDead.dialogue.txt" ; 8EBAD4
      dialogueChapter04DecairResponsePamelaDeadLamiaAlive .include "text/dialogue/compiled/Chapter04/DecairResponsePamelaDeadLamiaAlive.dialogue.txt" ; 8EBB20
      dialogueChapter04DecairResponsePamelaAliveLamiaDead .include "text/dialogue/compiled/Chapter04/DecairResponsePamelaAliveLamiaDead.dialogue.txt" ; 8EBB2C
      dialogueChapter04DecairResponsePamelaAliveLamiaAlive .include "text/dialogue/compiled/Chapter04/DecairResponsePamelaAliveLamiaAlive.dialogue.txt" ; 8EBB38
      dialogueChapter04Piece_LamiaChargeOrder .include "text/dialogue/compiled/Chapter04/Piece_LamiaChargeOrder.dialogue.txt" ; 8EBB4A
      dialogueChapter04Piece_PamelaChargeOrder .include "text/dialogue/compiled/Chapter04/Piece_PamelaChargeOrder.dialogue.txt" ; 8EBB7D
      dialogueChapter04LamiaCharge .include "text/dialogue/compiled/Chapter04/LamiaCharge.dialogue.txt" ; 8EBBB1
      dialogueChapter04LewynSilesseVisit .include "text/dialogue/compiled/Chapter04/LewynSilesseVisit.dialogue.txt" ; 8EBBE2
      dialogueChapter04DecairBattleQuote .include "text/dialogue/compiled/Chapter04/DecairBattleQuote.dialogue.txt" ; 8EC033
      dialogueChapter04LamiaBattleQuote .include "text/dialogue/compiled/Chapter04/LamiaBattleQuote.dialogue.txt" ; 8EC06A
      dialogueChapter04Ending .include "text/dialogue/compiled/Chapter04/Ending.dialogue.txt" ; 8EC086
      dialogueChapter04CivilianRescuedA .include "text/dialogue/compiled/Chapter04/CivilianRescuedA.dialogue.txt" ; 8EC3B5
      dialogueChapter04CivilianRescuedB .include "text/dialogue/compiled/Chapter04/CivilianRescuedB.dialogue.txt" ; 8EC3D0
      dialogueChapter04Village7 .include "text/dialogue/compiled/Chapter04/Village7.dialogue.txt" ; 8EC3F8
      dialogueChapter04Village4 .include "text/dialogue/compiled/Chapter04/Village4.dialogue.txt" ; 8EC476
      dialogueChapter04Village5 .include "text/dialogue/compiled/Chapter04/Village5.dialogue.txt" ; 8EC537
      dialogueChapter04Village3 .include "text/dialogue/compiled/Chapter04/Village3.dialogue.txt" ; 8EC5B5
      dialogueChapter04Village2 .include "text/dialogue/compiled/Chapter04/Village2.dialogue.txt" ; 8EC643
      dialogueChapter04VillageWallbladeAnyone .include "text/dialogue/compiled/Chapter04/VillageWallbladeAnyone.dialogue.txt" ; 8EC6B0
      dialogueChapter04Village6 .include "text/dialogue/compiled/Chapter04/Village6.dialogue.txt" ; 8EC731
      dialogueChapter04Village1Default .include "text/dialogue/compiled/Chapter04/Village1Default.dialogue.txt" ; 8EC798
      dialogueChapter04Village1BridgeLowered .include "text/dialogue/compiled/Chapter04/Village1BridgeLowered.dialogue.txt" ; 8EC81E
      
      dialogueChapter04TofaSeized .include "text/dialogue/compiled/Chapter04/TofaSeized.dialogue.txt" ; 8EC84D
      dialogueChapter04WorldMap1 .include "text/dialogue/compiled/Chapter04/WorldMap1.dialogue.txt" ; 8ECA72
      dialogueChapter04WorldMap2 .include "text/dialogue/compiled/Chapter04/WorldMap2.dialogue.txt" ; 8ECAE4
      dialogueChapter04WorldMapUnused .include "text/dialogue/compiled/Chapter04/WorldMapUnused.dialogue.txt" ; 8ECD3D
      
      dialogueChapter05WorldMap .include "text/dialogue/compiled/Chapter05/WorldMap.dialogue.txt" ; 8ECD41
      
      dialogueChapter06WorldMap1 .include "text/dialogue/compiled/Chapter06/WorldMap1.dialogue.txt" ; 8ED010
      dialogueChapter06WorldMap2 .include "text/dialogue/compiled/Chapter06/WorldMap2.dialogue.txt" ; 8ED0D7
      dialogueChapter06WorldMap3 .include "text/dialogue/compiled/Chapter06/WorldMap3.dialogue.txt" ; 8ED160
      dialogueChapter06WorldMap4 .include "text/dialogue/compiled/Chapter06/WorldMap4.dialogue.txt" ; 8ED21D
      dialogueChapter06WorldMap5 .include "text/dialogue/compiled/Chapter06/WorldMap5.dialogue.txt" ; 8ED24F
      dialogueChapter06WorldMap6 .include "text/dialogue/compiled/Chapter06/WorldMap6.dialogue.txt" ; 8ED3A3

      dialogueChapter07WorldMap1 .include "text/dialogue/compiled/Chapter07/WorldMap1.dialogue.txt" ; 8ED4BD
      dialogueChapter07WorldMap2 .include "text/dialogue/compiled/Chapter07/WorldMap2.dialogue.txt" ; 8ED67D
      dialogueChapter07WorldMap3 .include "text/dialogue/compiled/Chapter07/WorldMap3.dialogue.txt" ; 8ED72E

      dialogueDeathQuoteGen1PlayerSigurd .include "text/dialogue/compiled/DeathQuote/Gen1Player/Sigurd.dialogue.txt" ; 8ED7DE
      dialogueDeathQuoteGen1PlayerNaoise .include "text/dialogue/compiled/DeathQuote/Gen1Player/Naoise.dialogue.txt" ; 8ED7FF
      dialogueDeathQuoteGen1PlayerAlec .include "text/dialogue/compiled/DeathQuote/Gen1Player/Alec.dialogue.txt" ; 8ED835
      dialogueDeathQuoteGen1PlayerArden .include "text/dialogue/compiled/DeathQuote/Gen1Player/Arden.dialogue.txt" ; 8ED863
      dialogueDeathQuoteGen1PlayerFinn .include "text/dialogue/compiled/DeathQuote/Gen1Player/Finn.dialogue.txt" ; 8ED897
      dialogueDeathQuoteGen1PlayerQuan .include "text/dialogue/compiled/DeathQuote/Gen1Player/Quan.dialogue.txt" ; 8ED8D4
      dialogueDeathQuoteGen1PlayerQuanLeave .include "text/dialogue/compiled/DeathQuote/Gen1Player/QuanLeave.dialogue.txt" ; 8ED8F0
      dialogueDeathQuoteLoverMidirUnused .include "text/dialogue/compiled/DeathQuote/Lover/MidirUnused.dialogue.txt" ; 8ED946
      dialogueDeathQuoteGen1PlayerMidir .include "text/dialogue/compiled/DeathQuote/Gen1Player/Midir.dialogue.txt" ; 8ED977
      dialogueDeathQuoteGen1PlayerLewyn .include "text/dialogue/compiled/DeathQuote/Gen1Player/Lewyn.dialogue.txt" ; 8ED99C
      dialogueDeathQuoteGen1PlayerChulainn .include "text/dialogue/compiled/DeathQuote/Gen1Player/Chulainn.dialogue.txt" ; 8ED9D8
      dialogueDeathQuoteLoverAzel .include "text/dialogue/compiled/DeathQuote/Lover/Azel.dialogue.txt" ; 8ED9FB
      dialogueDeathQuoteGen1PlayerAzel .include "text/dialogue/compiled/DeathQuote/Gen1Player/Azel.dialogue.txt" ; 8EDA2C
      dialogueDeathQuoteLoverJamke .include "text/dialogue/compiled/DeathQuote/Lover/Jamke.dialogue.txt" ; 8EDA51
      dialogueDeathQuoteGen1PlayerJamke .include "text/dialogue/compiled/DeathQuote/Gen1Player/Jamke.dialogue.txt" ; 8EDA76
      dialogueDeathQuoteGen1PlayerClaude .include "text/dialogue/compiled/DeathQuote/Gen1Player/Claude.dialogue.txt" ; 8EDA8F
      dialogueDeathQuoteGen1PlayerBeowulf .include "text/dialogue/compiled/DeathQuote/Gen1Player/Beowulf.dialogue.txt" ; 8EDABE
      dialogueDeathQuoteGen1PlayerLex .include "text/dialogue/compiled/DeathQuote/Gen1Player/Lex.dialogue.txt" ; 8EDAE6
      dialogueDeathQuoteGen1PlayerDew .include "text/dialogue/compiled/DeathQuote/Gen1Player/Dew.dialogue.txt" ; 8EDB25
      dialogueDeathQuoteGen1PlayerDeirdre .include "text/dialogue/compiled/DeathQuote/Gen1Player/Deirdre.dialogue.txt" ; 8EDB48
      dialogueDeathQuoteGen1PlayerDeirdreReturn .include "text/dialogue/compiled/DeathQuote/Gen1Player/DeirdreReturn.dialogue.txt" ; 8EDB6D
      dialogueDeathQuoteGen1PlayerEthlyn .include "text/dialogue/compiled/DeathQuote/Gen1Player/Ethlyn.dialogue.txt" ; 8EDBD1
      dialogueDeathQuoteGen1PlayerEthlynLeave .include "text/dialogue/compiled/DeathQuote/Gen1Player/EthlynLeave.dialogue.txt" ; 8EDBF5
      dialogueDeathQuoteGen1PlayerLachesis .include "text/dialogue/compiled/DeathQuote/Gen1Player/Lachesis.dialogue.txt" ; 8EDC48
      dialogueDeathQuoteLoverAyra .include "text/dialogue/compiled/DeathQuote/Lover/Ayra.dialogue.txt" ; 8EDC63
      dialogueDeathQuoteGen1PlayerAyra .include "text/dialogue/compiled/DeathQuote/Gen1Player/Ayra.dialogue.txt" ; 8EDC92
      dialogueDeathQuoteGen1PlayerErinys .include "text/dialogue/compiled/DeathQuote/Gen1Player/Erinys.dialogue.txt" ; 8EDCAB
      dialogueDeathQuoteLoverTailtiu .include "text/dialogue/compiled/DeathQuote/Lover/Tailtiu.dialogue.txt" ; 8EDCCC
      dialogueDeathQuoteGen1PlayerTailtiu .include "text/dialogue/compiled/DeathQuote/Gen1Player/Tailtiu.dialogue.txt" ; 8EDCEC
      dialogueDeathQuoteLoverSilvia .include "text/dialogue/compiled/DeathQuote/Lover/Silvia.dialogue.txt" ; 8EDD02
      dialogueDeathQuoteGen1PlayerSilvia .include "text/dialogue/compiled/DeathQuote/Gen1Player/Silvia.dialogue.txt" ; 8EDD2D
      dialogueDeathQuoteLoverEdain .include "text/dialogue/compiled/DeathQuote/Lover/Edain.dialogue.txt" ; 8EDD46
      dialogueDeathQuoteGen1PlayerEdain .include "text/dialogue/compiled/DeathQuote/Gen1Player/Edain.dialogue.txt" ; 8EDD78
      dialogueDeathQuoteGen1PlayerBrigid .include "text/dialogue/compiled/DeathQuote/Gen1Player/Brigid.dialogue.txt" ; 8EDD9E

      dialogueDeathQuoteGen2PlayerSeliph .include "text/dialogue/compiled/DeathQuote/Gen2Player/Seliph.dialogue.txt" ; 8EDDB7

      dialogueDeathQuoteGen1EnemyNPCJamke .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Jamke.dialogue.txt" ; 8EDDCE

      dialogueDeathQuoteGen2PlayerShannan .include "text/dialogue/compiled/DeathQuote/Gen2Player/Shannan.dialogue.txt" ; 8EDDDF
      dialogueDeathQuoteGen2PlayerDalvin .include "text/dialogue/compiled/DeathQuote/Gen2Player/Dalvin.dialogue.txt" ; 8EDDF9
      dialogueDeathQuoteGen2PlayerAsaello .include "text/dialogue/compiled/DeathQuote/Gen2Player/Asaello.dialogue.txt" ; 8EDE0D
      dialogueDeathQuoteGen2PlayerLeif .include "text/dialogue/compiled/DeathQuote/Gen2Player/Leif.dialogue.txt" ; 8EDE21
      dialogueDeathQuoteGen2PlayerIuchar .include "text/dialogue/compiled/DeathQuote/Gen2Player/Iuchar.dialogue.txt" ; 8EDE37
      dialogueDeathQuoteGen2PlayerCharlot .include "text/dialogue/compiled/DeathQuote/Gen2Player/Charlot.dialogue.txt" ; 8EDE5C
      dialogueDeathQuoteGen2PlayerHawk .include "text/dialogue/compiled/DeathQuote/Gen2Player/Hawk.dialogue.txt" ; 8EDE6F
      dialogueDeathQuoteGen2PlayerTristan .include "text/dialogue/compiled/DeathQuote/Gen2Player/Tristan.dialogue.txt" ; 8EDE9B
      dialogueDeathQuoteGen2PlayerAdultFinn .include "text/dialogue/compiled/DeathQuote/Gen2Player/AdultFinn.dialogue.txt" ; 8EDEB9
      dialogueDeathQuoteGen2PlayerDeimne .include "text/dialogue/compiled/DeathQuote/Gen2Player/Deimne.dialogue.txt" ; 8EDEEB
      dialogueDeathQuoteGen2PlayerHannibal .include "text/dialogue/compiled/DeathQuote/Gen2Player/Hannibal.dialogue.txt" ; 8EDF0A
      dialogueDeathQuoteGen2PlayerAres .include "text/dialogue/compiled/DeathQuote/Gen2Player/Ares.dialogue.txt" ; 8EDF2C
      dialogueDeathQuoteGen2PlayerAmid .include "text/dialogue/compiled/DeathQuote/Gen2Player/Amid.dialogue.txt" ; 8EDF48
      dialogueDeathQuoteGen2PlayerOifey .include "text/dialogue/compiled/DeathQuote/Gen2Player/Oifey.dialogue.txt" ; 8EDF63
      dialogueDeathQuoteGen2PlayerDaisy .include "text/dialogue/compiled/DeathQuote/Gen2Player/Daisy.dialogue.txt" ; 8EDF94
      dialogueDeathQuoteGen2PlayerCreidne .include "text/dialogue/compiled/DeathQuote/Gen2Player/Creidne.dialogue.txt" ; 8EDFAB
      dialogueDeathQuoteLoverMuirne .include "text/dialogue/compiled/DeathQuote/Lover/Muirne.dialogue.txt" ; 8EDFC3
      dialogueDeathQuoteGen2PlayerMuirne .include "text/dialogue/compiled/DeathQuote/Gen2Player/Muirne.dialogue.txt" ; 8EDFD8
      dialogueDeathQuoteLoverJulia .include "text/dialogue/compiled/DeathQuote/Lover/Julia.dialogue.txt" ; 8EDFEE
      dialogueDeathQuoteGen2PlayerJulia .include "text/dialogue/compiled/DeathQuote/Gen2Player/Julia.dialogue.txt" ; 8EE004
      dialogueDeathQuoteGen1PlayerJuliaReturn .include "text/dialogue/compiled/DeathQuote/Gen2Player/JuliaReturn.dialogue.txt" ; 8EE02E
      dialogueDeathQuoteGen2PlayerJuliaEvil .include "text/dialogue/compiled/DeathQuote/Gen2Player/JuliaEvil.dialogue.txt" ; 8EE091
      dialogueDeathQuoteGen2PlayerAltena .include "text/dialogue/compiled/DeathQuote/Gen2Player/Altena.dialogue.txt" ; 8EE0C8
      dialogueDeathQuoteLoverHermina .include "text/dialogue/compiled/DeathQuote/Lover/Hermina.dialogue.txt" ; 8EE0DA
      dialogueDeathQuoteGen2PlayerHermina .include "text/dialogue/compiled/DeathQuote/Gen2Player/Hermina.dialogue.txt" ; 8EE0ED
      dialogueDeathQuoteGen2PlayerLinda .include "text/dialogue/compiled/DeathQuote/Gen2Player/Linda.dialogue.txt" ; 8EE105
      dialogueDeathQuoteLoverLaylea .include "text/dialogue/compiled/DeathQuote/Lover/Laylea.dialogue.txt" ; 8EE118
      dialogueDeathQuoteGen2PlayerLaylea .include "text/dialogue/compiled/DeathQuote/Gen2Player/Laylea.dialogue.txt" ; 8EE12C
      dialogueDeathQuoteGen2PlayerJeanne .include "text/dialogue/compiled/DeathQuote/Gen2Player/Jeanne.dialogue.txt" ; 8EE141
      dialogueDeathQuoteGen2PlayerIucharba .include "text/dialogue/compiled/DeathQuote/Gen2Player/Iucharba.dialogue.txt" ; 8EE161
      dialogueDeathQuoteGen2PlayerScathach .include "text/dialogue/compiled/DeathQuote/Gen2Player/Scathach.dialogue.txt" ; 8EE177
      dialogueDeathQuoteGen2PlayerFebal .include "text/dialogue/compiled/DeathQuote/Gen2Player/Febal.dialogue.txt" ; 8EE19C
      dialogueDeathQuoteGen2PlayerCoirpre .include "text/dialogue/compiled/DeathQuote/Gen2Player/Coirpre.dialogue.txt" ; 8EE1B4
      dialogueDeathQuoteGen2PlayerCed .include "text/dialogue/compiled/DeathQuote/Gen2Player/Ced.dialogue.txt" ; 8EE1E0
      dialogueDeathQuoteGen2PlayerDiarmuid .include "text/dialogue/compiled/DeathQuote/Gen2Player/Diarmuid.dialogue.txt" ; 8EE209
      dialogueDeathQuoteGen2PlayerLester .include "text/dialogue/compiled/DeathQuote/Gen2Player/Lester.dialogue.txt" ; 8EE227
      dialogueDeathQuoteGen2PlayerArthur .include "text/dialogue/compiled/DeathQuote/Gen2Player/Arthur.dialogue.txt" ; 8EE245
      dialogueDeathQuoteGen2PlayerPatty .include "text/dialogue/compiled/DeathQuote/Gen2Player/Patty.dialogue.txt" ; 8EE25F
      dialogueDeathQuoteLoverLarcei .include "text/dialogue/compiled/DeathQuote/Lover/Larcei.dialogue.txt" ; 8EE279
      dialogueDeathQuoteGen2PlayerLarcei .include "text/dialogue/compiled/DeathQuote/Gen2Player/Larcei.dialogue.txt" ; 8EE295
      dialogueDeathQuoteLoverLana .include "text/dialogue/compiled/DeathQuote/Lover/Lana.dialogue.txt" ; 8EE2AB
      dialogueDeathQuoteGen2PlayerLana .include "text/dialogue/compiled/DeathQuote/Gen2Player/Lana.dialogue.txt" ; 8EE2CE
      dialogueDeathQuoteLoverFee .include "text/dialogue/compiled/DeathQuote/Lover/Fee.dialogue.txt" ; 8EE2E8
      dialogueDeathQuoteGen2PlayerFee .include "text/dialogue/compiled/DeathQuote/Gen2Player/Fee.dialogue.txt" ; 8EE304
      dialogueDeathQuoteLoverTine .include "text/dialogue/compiled/DeathQuote/Lover/Tine.dialogue.txt" ; 8EE31A
      dialogueDeathQuoteGen2PlayerTine .include "text/dialogue/compiled/DeathQuote/Gen2Player/Tine.dialogue.txt" ; 8EE337
      dialogueDeathQuoteLoverLene .include "text/dialogue/compiled/DeathQuote/Lover/Lene.dialogue.txt" ; 8EE34E
      dialogueDeathQuoteGen2PlayerLene .include "text/dialogue/compiled/DeathQuote/Gen2Player/Lene.dialogue.txt" ; 8EE362
      dialogueDeathQuoteGen2PlayerNanna .include "text/dialogue/compiled/DeathQuote/Gen2Player/Nanna.dialogue.txt" ; 8EE377

      dialogueDeathQuoteGen1EnemyNPCDaire .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Daire.dialogue.txt" ; 8EE397
      dialogueDeathQuoteGen1EnemyNPCGerrard .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Gerrard.dialogue.txt" ; 8EE3AF
      dialogueDeathQuoteGen1EnemyNPCCimbaeth .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Cimbaeth.dialogue.txt" ; 8EE3EA
      dialogueDeathQuoteGen1EnemyNPCMunnir .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Munnir.dialogue.txt" ; 8EE403
      dialogueDeathQuoteGen1EnemyNPCSandima .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Sandima.dialogue.txt" ; 8EE426
      dialogueDeathQuoteGen1EnemyNPCAyra .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Ayra.dialogue.txt" ; 8EE453
      dialogueDeathQuoteGen1EnemyNPCElliotCh01 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ElliotCh01.dialogue.txt" ; 8EE46B
      dialogueDeathQuoteGen1EnemyNPCElliotCh02 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ElliotCh02.dialogue.txt" ; 8EE4A0
      dialogueDeathQuoteGen1EnemyNPCPhilip .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Philip.dialogue.txt" ; 8EE4CB
      dialogueDeathQuoteGen1EnemyNPCBordo .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Bordo.dialogue.txt" ; 8EE4F2
      dialogueDeathQuoteGen1EnemyNPCMacbeth .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Macbeth.dialogue.txt" ; 8EE50F
      dialogueDeathQuoteGen1EnemyNPCWaltz .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Waltz.dialogue.txt" ; 8EE52C
      dialogueDeathQuoteGen1EnemyNPCBeowulf .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Beowulf.dialogue.txt" ; 8EE556
      dialogueDeathQuoteGen1EnemyNPCClement .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Clement.dialogue.txt" ; 8EE572
      dialogueDeathQuoteGen1EnemyNPCErinys .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Erinys.dialogue.txt" ; 8EE58D
      dialogueDeathQuoteGen1EnemyNPCZane .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Zane.dialogue.txt" ; 8EE5B6
      dialogueDeathQuoteGen1EnemyNPCChagallCh02 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ChagallCh02.dialogue.txt" ; 8EE5DC
      dialogueDeathQuoteGen1EnemyNPCJacobi .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Jacobi.dialogue.txt" ; 8EE603
      dialogueDeathQuoteGen1EnemyNPCEldiganCh03 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/EldiganCh03.dialogue.txt" ; 8EE61A
      dialogueDeathQuoteGen1EnemyNPCPapillon .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Papillon.dialogue.txt" ; 8EE63D
      dialogueDeathQuoteGen1EnemyNPCChagallCh03 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ChagallCh03.dialogue.txt" ; 8EE664
      dialogueDeathQuoteGen1EnemyNPCPisear .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Pisear.dialogue.txt" ; 8EE688
      dialogueDeathQuoteGen1EnemyNPCDobar .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Dobar.dialogue.txt" ; 8EE6B1
      dialogueDeathQuoteGen1EnemyNPCKabeiri .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Kabeiri.dialogue.txt" ; 8EE6C6
      dialogueDeathQuoteGen1EnemyNPCDithorba .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Dithorba.dialogue.txt" ; 8EE6E9
      dialogueDeathQuoteGen1EnemyNPCMyos .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Myos.dialogue.txt" ; 8EE707
      dialogueDeathQuoteGen1EnemyNPCManya .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Manya.dialogue.txt" ; 8EE722
      dialogueDeathQuoteGen1EnemyNPCPamela .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Pamela.dialogue.txt" ; 8EE748
      dialogueDeathQuoteGen1EnemyNPCDonovan .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Donovan.dialogue.txt" ; 8EE75D
      dialogueDeathQuoteGen1EnemyNPCDecair .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Decair.dialogue.txt" ; 8EE77F
      dialogueDeathQuoteGen1EnemyNPCLamia .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Lamia.dialogue.txt" ; 8EE7A4
      dialogueDeathQuoteGen1EnemyNPCByron .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Byron.dialogue.txt" ; 8EE7B9
      dialogueDeathQuoteGen1EnemyNPCSlade .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Slade.dialogue.txt" ; 8EE7D3
      dialogueDeathQuoteGen1EnemyNPCAndreCh05 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/AndreCh05.dialogue.txt" ; 8EE7EC
      dialogueDeathQuoteGen1EnemyNPCLombardCh05 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/LombardCh05.dialogue.txt" ; 8EE81B
      dialogueDeathQuoteGen1EnemyNPCVaja .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Vaja.dialogue.txt" ; 8EE851
      dialogueDeathQuoteGen1EnemyNPCMagon .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Magon.dialogue.txt" ; 8EE877
      dialogueDeathQuoteGen1EnemyNPCReptorCh05 .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ReptorCh05.dialogue.txt" ; 8EE895
      dialogueDeathQuoteGen1EnemyNPCReptorCh05PreBetrayal .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/ReptorCh05PreBetrayal.dialogue.txt" ; 8EE8BE
      dialogueDeathQuoteGen1EnemyNPCEthlyn .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Ethlyn.dialogue.txt" ; 8EE8DB
      dialogueDeathQuoteGen1EnemyNPCQuan .include "text/dialogue/compiled/DeathQuote/Gen1EnemyNPC/Quan.dialogue.txt" ; 8EE909

      dialogueDeathQuoteGen2EnemyNPCHarold .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Harold.dialogue.txt" ; 8EE935
      dialogueDeathQuoteGen2EnemyNPCIucharba .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Iucharba.dialogue.txt" ; 8EE96D
      dialogueDeathQuoteGen2EnemyNPCIuchar .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Iuchar.dialogue.txt" ; 8EE98E
      dialogueDeathQuoteGen2EnemyNPCSchmidt .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Schmidt.dialogue.txt" ; 8EE9C8
      dialogueDeathQuoteGen2EnemyNPCDanann .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Danann.dialogue.txt" ; 8EE9E5
      dialogueDeathQuoteGen2EnemyNPCKutuzov .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Kutuzov.dialogue.txt" ; 8EEA05
      dialogueDeathQuoteGen2EnemyNPCLiza .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Liza.dialogue.txt" ; 8EEA27
      dialogueDeathQuoteGen2EnemyNPCIshtoreLizaDead .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/IshtoreLizaDead.dialogue.txt" ; 8EEA40
      dialogueDeathQuoteGen2EnemyNPCIshtoreLizaAlive .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/IshtoreLizaAlive.dialogue.txt" ; 8EEA5A
      dialogueDeathQuoteGen2EnemyNPCJavarro .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Javarro.dialogue.txt" ; 8EEA7C
      dialogueDeathQuoteGen2EnemyNPCBramsel .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Bramsel.dialogue.txt" ; 8EEA96
      dialogueDeathQuoteGen2EnemyNPCBanbaCh07 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/BanbaCh07.dialogue.txt" ; 8EEABF
      dialogueDeathQuoteGen2EnemyNPCFotlaCh07 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/FotlaCh07.dialogue.txt" ; 8EEADC
      dialogueDeathQuoteGen2EnemyNPCEriuCh07 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/EriuCh07.dialogue.txt" ; 8EEAF9
      dialogueDeathQuoteGen2EnemyNPCTine .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Tine.dialogue.txt" ; 8EEB16
      dialogueDeathQuoteGen2EnemyNPCBloomCh07 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/BloomCh07.dialogue.txt" ; 8EEB28
      dialogueDeathQuoteGen2EnemyNPCIshtarCh08 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/IshtarCh08.dialogue.txt" ; 8EEB5E
      dialogueDeathQuoteGen2EnemyNPCFebal .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Febal.dialogue.txt" ; 8EEB7A
      dialogueDeathQuoteGen2EnemyNPCMuhano .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Muhano.dialogue.txt" ; 8EEB9C
      dialogueDeathQuoteGen2EnemyNPCOve .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Ove.dialogue.txt" ; 8EEBD2
      dialogueDeathQuoteGen2EnemyNPCBanbaCh08 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/BanbaCh08.dialogue.txt" ; 8EEBE7
      dialogueDeathQuoteGen2EnemyNPCFotlaCh08 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/FotlaCh08.dialogue.txt" ; 8EEC0C
      dialogueDeathQuoteGen2EnemyNPCEriuCh08 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/EriuCh08.dialogue.txt" ; 8EEC28
      dialogueDeathQuoteGen2EnemyNPCBloomCh08 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/BloomCh08.dialogue.txt" ; 8EEC4B
      dialogueDeathQuoteGen2EnemyNPCCoulter .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Coulter.dialogue.txt" ; 8EEC67
      dialogueDeathQuoteGen2EnemyNPCMaikov .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Maikov.dialogue.txt" ; 8EEC87
      dialogueDeathQuoteGen2EnemyNPCAltena .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Altena.dialogue.txt" ; 8EECA4
      dialogueDeathQuoteGen2EnemyNPCHannibal .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Hannibal.dialogue.txt" ; 8EECC5
      dialogueDeathQuoteGen2EnemyNPCCnut .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Cnut.dialogue.txt" ; 8EECE6
      dialogueDeathQuoteGen2EnemyNPCDistler .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Distler.dialogue.txt" ; 8EED08
      dialogueDeathQuoteGen2EnemyNPCMusar .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Musar.dialogue.txt" ; 8EED2E
      dialogueDeathQuoteGen2EnemyNPCJudah .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Judah.dialogue.txt" ; 8EED4C
      dialogueDeathQuoteGen2EnemyNPCArionCh09 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/ArionCh09.dialogue.txt" ; 8EED7E
      dialogueDeathQuoteGen2EnemyNPCTravantCh09 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/TravantCh09.dialogue.txt" ; 8EEDAF
      dialogueDeathQuoteGen2EnemyNPCRiddell .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Riddell.dialogue.txt" ; 8EEDD7
      dialogueDeathQuoteGen2EnemyNPCHildaCh10 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/HildaCh10.dialogue.txt" ; 8EEDF4
      dialogueDeathQuoteGen2EnemyNPCMorrigan .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Morrigan.dialogue.txt" ; 8EEE24
      dialogueDeathQuoteGen2EnemyNPCJuliusCh10 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/JuliusCh10.dialogue.txt" ; 8EEE4A
      dialogueDeathQuoteGen2EnemyNPCIshtarCh10 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/IshtarCh10.dialogue.txt" ; 8EEE67
      dialogueDeathQuoteGen2EnemyNPCZagan .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Zagan.dialogue.txt" ; 8EEE7C
      dialogueDeathQuoteGen2EnemyNPCArvisCh10 .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/ArvisCh10.dialogue.txt" ; 8EEEA1
      dialogueDeathQuoteGen2EnemyNPCArvisCh10Unused .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/ArvisCh10Unused.dialogue.txt" ; 8EEEBF
      dialogueDeathQuoteGen2EnemyNPCRoberto .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Roberto.dialogue.txt" ; 8EEEE9
      dialogueDeathQuoteGen2EnemyNPCBoece .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Boece.dialogue.txt" ; 8EEF05
      dialogueDeathQuoteGen2EnemyNPCRodin .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Rodin.dialogue.txt" ; 8EEF22
      dialogueDeathQuoteGen2EnemyNPCUphir .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Uphir.dialogue.txt" ; 8EEF3F
      dialogueDeathQuoteGen2EnemyNPCFisher .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Fisher.dialogue.txt" ; 8EEF66
      dialogueDeathQuoteGen2EnemyNPCBrian .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Brian.dialogue.txt" ; 8EEF7E
      dialogueDeathQuoteGen2EnemyNPCDagon .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Dagon.dialogue.txt" ; 8EEFBA
      dialogueDeathQuoteGen2EnemyNPCHildaChFinal .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/HildaChFinal.dialogue.txt" ; 8EEFE1
      dialogueDeathQuoteGen2EnemyNPCScipio .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Scipio.dialogue.txt" ; 8EF012
      dialogueDeathQuoteGen2EnemyNPCBalan .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Balan.dialogue.txt" ; 8EF02D
      dialogueDeathQuoteGen2EnemyNPCMeng .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Meng.dialogue.txt" ; 8EF054
      dialogueDeathQuoteGen2EnemyNPCMabel .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Mabel.dialogue.txt" ; 8EF073
      dialogueDeathQuoteGen2EnemyNPCBreg .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Breg.dialogue.txt" ; 8EF096
      dialogueDeathQuoteGen2EnemyNPCArionChFinal .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/ArionChFinal.dialogue.txt" ; 8EF0B5
      dialogueDeathQuoteGen2EnemyNPCIshtarChFinal .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/IshtarChFinal.dialogue.txt" ; 8EF0CD
      dialogueDeathQuoteGen2EnemyNPCManfroy .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/Manfroy.dialogue.txt" ; 8EF0EB
      dialogueDeathQuoteGen2EnemyNPCJuliusChFinalDefault .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/JuliusChFinalDefault.dialogue.txt" ; 8EF111
      dialogueDeathQuoteGen2EnemyNPCJuliusChFinalJulia .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/JuliusChFinalJulia.dialogue.txt" ; 8EF134
      dialogueDeathQuoteGen2EnemyNPCJuliusChFinalSeliph .include "text/dialogue/compiled/DeathQuote/Gen2EnemyNPC/JuliusChFinalSeliph.dialogue.txt" ; 8EF165

      aGen1PlayerDeathQuotes .binclude "data/character/Gen1PlayerDeathQuoteTable.csv.asm" ; 8E/F1DA
      .word 0
      aGen2PlayerDeathQuotes .binclude "data/character/Gen2PlayerDeathQuoteTable.csv.asm" ; 8E/F248
      .word 0
      aLoverDeathQuotes .binclude "data/character/LoverDeathQuoteTable.csv.asm" ; 8E/F2E6
      .word 0
      aGen1EnemyNPCDeathQuotes .binclude "data/character/Gen1EnemyNPCDeathQuoteTable.csv.asm" ; 8E/F328
      .word 0
      aGen2EnemyNPCDeathQuotes .binclude "data/character/Gen2EnemyNPCDeathQuoteTable.csv.asm" ; 8E/F3CE
      .word 0

      .dsection ModBank8ESection ; for mods: mod/mod.asm

      #END_BANK $8E

    .here

    * = $0F8000
    .logical $8F8000

      .dsection CodeChecksumsSection

      dialogueChapter02Opening1 .include "text/dialogue/compiled/Chapter02/Opening1.dialogue.txt" ; 8F806B
      dialogueChapter02Opening2 .include "text/dialogue/compiled/Chapter02/Opening2.dialogue.txt" ; 8F823F
      dialogueChapter02Opening3 .include "text/dialogue/compiled/Chapter02/Opening3.dialogue.txt" ; 8F8543
      dialogueChapter02Opening5 .include "text/dialogue/compiled/Chapter02/Opening5.dialogue.txt" ; 8F881B
      dialogueChapter02Opening4 .include "text/dialogue/compiled/Chapter02/Opening4.dialogue.txt" ; 8F8AC8
      dialogueChapter02AnphonyBrigandsSpawn .include "text/dialogue/compiled/Chapter02/AnphonyBrigandsSpawn.dialogue.txt" ; 8F8B5A
      dialogueChapter02MackilyWorried .include "text/dialogue/compiled/Chapter02/MackilyWorried.dialogue.txt" ; 8F8BFA
      dialogueChapter02ElliotCharge .include "text/dialogue/compiled/Chapter02/ElliotCharge.dialogue.txt" ; 8F8C6C
      dialogueChapter02PhilipDefend .include "text/dialogue/compiled/Chapter02/PhilipDefend.dialogue.txt" ; 8F8D0E
      dialogueChapter02ElliotBattleQuote .include "text/dialogue/compiled/Chapter02/ElliotBattleQuote.dialogue.txt" ; 8F8D5E
      dialogueChapter02PhilipBattleQuote .include "text/dialogue/compiled/Chapter02/PhilipBattleQuote.dialogue.txt" ; 8F8D95
      dialogueChapter02BordoBattleQuote .include "text/dialogue/compiled/Chapter02/BordoBattleQuote.dialogue.txt" ; 8F8DCA
      dialogueChapter02LewynSilviaSpawn .include "text/dialogue/compiled/Chapter02/LewynSilviaSpawn.dialogue.txt" ; 8F8E12
      dialogueChapter02AnphonySpawn1 .include "text/dialogue/compiled/Chapter02/AnphonySpawn1.dialogue.txt" ; 8F91EA
      dialogueChapter02AgustiSpawn2 .include "text/dialogue/compiled/Chapter02/AgustiSpawn2.dialogue.txt" ; 8F928A
      dialogueChapter02AnphonySpawn2 .include "text/dialogue/compiled/Chapter02/AnphonySpawn2.dialogue.txt" ; 8F92B6
      dialogueChapter02WaltzCharge .include "text/dialogue/compiled/Chapter02/WaltzCharge.dialogue.txt" ; 8F9439
      dialogueChapter02SigurdLachesisTalk .include "text/dialogue/compiled/Chapter02/SigurdLachesisTalk.dialogue.txt" ; 8F9478
      dialogueChapter02BeowulfTalkSuccess .include "text/dialogue/compiled/Chapter02/BeowulfTalkSuccess.dialogue.txt" ; 8F9678
      dialogueChapter02BeowulfTalkNoMoney .include "text/dialogue/compiled/Chapter02/BeowulfTalkNoMoney.dialogue.txt" ; 8F96D5
      dialogueChapter02WaltzBattleQuote .include "text/dialogue/compiled/Chapter02/WaltzBattleQuote.dialogue.txt" ; 8F9712
      dialogueChapter02BeowulfBattleQuote .include "text/dialogue/compiled/Chapter02/BeowulfBattleQuote.dialogue.txt" ; 8F9731
      dialogueChapter02AnphonySeized .include "text/dialogue/compiled/Chapter02/AnphonySeized.dialogue.txt" ; 8F975A
      dialogueChapter02MackilySpawn1 .include "text/dialogue/compiled/Chapter02/MackilySpawn1.dialogue.txt" ; 8F9DE1
      dialogueChapter02MacbethBattleQuote .include "text/dialogue/compiled/Chapter02/MacbethBattleQuote.dialogue.txt" ; 8F9E61
      dialogueChapter02MackilySpawn2 .include "text/dialogue/compiled/Chapter02/MackilySpawn2.dialogue.txt" ; 8F9EB2
      dialogueChapter02MackilySpawn3 .include "text/dialogue/compiled/Chapter02/MackilySpawn3.dialogue.txt" ; 8FA0BC
      dialogueChapter02HeirheinSeized .include "text/dialogue/compiled/Chapter02/HeirheinSeized.dialogue.txt" ; 8FA101
      dialogueChapter02ClementBattleQuote .include "text/dialogue/compiled/Chapter02/ClementBattleQuote.dialogue.txt" ; 8FA22A
      dialogueChapter02MackilySeized .include "text/dialogue/compiled/Chapter02/MackilySeized.dialogue.txt" ; 8FA261
      dialogueChapter02AgustiSpawn1 .include "text/dialogue/compiled/Chapter02/AgustiSpawn1.dialogue.txt" ; 8FA301
      dialogueChapter02ZaneBattleQuote .include "text/dialogue/compiled/Chapter02/ZaneBattleQuote.dialogue.txt" ; 8FA722
      dialogueChapter02ChulainnRecruitment .include "text/dialogue/compiled/Chapter02/ChulainnRecruitment.dialogue.txt" ; 8FA75D
      dialogueChapter02ChagallBattleQuote .include "text/dialogue/compiled/Chapter02/ChagallBattleQuote.dialogue.txt" ; 8FA851
      dialogueChapter02LewynErinysTalk .include "text/dialogue/compiled/Chapter02/LewynErinysTalk.dialogue.txt" ; 8FA878
      dialogueChapter02ErinysBattleQuote .include "text/dialogue/compiled/Chapter02/ErinysBattleQuote.dialogue.txt" ; 8FAE18
      dialogueChapter02LewynErinysBattleQuote .include "text/dialogue/compiled/Chapter02/LewynErinysBattleQuote.dialogue.txt" ; 8FAE41
      dialogueChapter02ErinysGroupArrive .include "text/dialogue/compiled/Chapter02/ErinysGroupArrive.dialogue.txt" ; 8FAE64
      dialogueChapter02Ending .include "text/dialogue/compiled/Chapter02/Ending.dialogue.txt" ; 8FAEB4
      dialogueChapter02Village8 .include "text/dialogue/compiled/Chapter02/Village8.dialogue.txt" ; 8FB2D7
      dialogueChapter02VillageBargainBand .include "text/dialogue/compiled/Chapter02/VillageBargainBand.dialogue.txt" ; 8FB31A
      dialogueChapter02VillageArmorslayer .include "text/dialogue/compiled/Chapter02/VillageArmorslayer.dialogue.txt" ; 8FB379
      dialogueChapter02Village5 .include "text/dialogue/compiled/Chapter02/Village5.dialogue.txt" ; 8FB40D
      dialogueChapter02Village2 .include "text/dialogue/compiled/Chapter02/Village2.dialogue.txt" ; 8FB461
      dialogueChapter02Village4 .include "text/dialogue/compiled/Chapter02/Village4.dialogue.txt" ; 8FB4FE
      dialogueChapter02Village6 .include "text/dialogue/compiled/Chapter02/Village6.dialogue.txt" ; 8FB59B
      dialogueChapter02Village7 .include "text/dialogue/compiled/Chapter02/Village7.dialogue.txt" ; 8FB623
      dialogueChapter02Village1 .include "text/dialogue/compiled/Chapter02/Village1.dialogue.txt" ; 8FB6AD
      dialogueChapter02Village3 .include "text/dialogue/compiled/Chapter02/Village3.dialogue.txt" ; 8FB728
      dialogueChapter02EndingKnightRing .include "text/dialogue/compiled/Chapter02/EndingKnightRing.dialogue.txt" ; 8FB77F

      .include "events/Chapter08/EventChapter08Opening.asm"
      .include "events/Chapter08/EventChapter08MuhanoCharge.asm"
      .include "events/Chapter08/EventChapter08OveCharge.asm"
      .include "events/Chapter08/EventChapter08BanbaCharge.asm"
      .include "events/Chapter08/EventChapter08FebalAsaello_Spawn.asm"
      .include "events/Chapter08/EventChapter08IshtarSpawn.asm"
      .include "events/Chapter08/EventChapter08IshtarLeave.asm"
      .include "events/Chapter08/EventChapter08ConnachtSeized.asm"
      .include "events/Chapter08/EventChapter08_12C.asm"
      .include "events/Chapter08/EventChapter08MeathSpawn.asm"
      .include "events/Chapter08/EventChapter08CoulterCharge.asm"
      .include "events/Chapter08/EventChapter08MunsterSavedMaikovReaction.asm"
      .include "events/Chapter08/EventChapter08Ending.asm"
      .include "events/Chapter08/EventChapter08PattyDaisy_FebalAsaelloTalk.asm"
      .include "events/Chapter08/EventChapter08Seliph_CedHawkTalk.asm"
      .include "events/Chapter08/EventChapter08Village1.asm"
      .include "events/Chapter08/EventChapter08VillagePowerRing.asm"
      .include "events/Chapter08/EventChapter08Village2.asm"
      .include "events/Chapter08/EventChapter08Village3.asm"
      .include "events/Chapter08/EventChapter08Village4.asm"
      .include "events/Chapter08/EventChapter08VillageThiefBand.asm"
      .include "events/Chapter08/EventChapter08IshtarDied.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued1.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued2.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued3.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued4.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued5.asm"
      .include "events/Chapter08/EventChapter08CivilianRescued6.asm"
      .include "events/Chapter08/EventChapter08_140.asm"
      .include "events/Chapter08/EventChapter08Village3Asaello.asm"
      .include "events/Chapter08/EventChapter08LeifNearMountain.asm"
      .include "events/Chapter08/EventChapter08FeeOnMountain.asm"
      .include "events/Chapter08/EventChapter08MuirneSeliphAdjacent.asm"
      .include "events/Chapter08/EventChapter08LindaOnTree.asm"
      .include "events/Chapter08/EventChapter08AmidOnTree.asm"

      dialogueChapter08Opening1 .include "text/dialogue/compiled/Chapter08/Opening1.dialogue.txt" ; 8FC115
      dialogueChapter08Opening2 .include "text/dialogue/compiled/Chapter08/Opening2.dialogue.txt" ; 8FC2E9
      dialogueChapter08Opening3 .include "text/dialogue/compiled/Chapter08/Opening3.dialogue.txt" ; 8FC3B8
      dialogueChapter08Opening4 .include "text/dialogue/compiled/Chapter08/Opening4.dialogue.txt" ; 8FC660
      dialogueChapter08MuhanoCharge .include "text/dialogue/compiled/Chapter08/MuhanoCharge.dialogue.txt" ; 8FC741
      dialogueChapter08OveCharge .include "text/dialogue/compiled/Chapter08/OveCharge.dialogue.txt" ; 8FC79D
      dialogueChapter08BanbaCharge .include "text/dialogue/compiled/Chapter08/BanbaCharge.dialogue.txt" ; 8FC7E3
      dialogueChapter08FebalAsaello_Spawn .include "text/dialogue/compiled/Chapter08/FebalAsaello_Spawn.dialogue.txt" ; 8FC817
      dialogueChapter08IshtarSpawn .include "text/dialogue/compiled/Chapter08/IshtarSpawn.dialogue.txt" ; 8FCA0D
      dialogueChapter08IshtarLeave .include "text/dialogue/compiled/Chapter08/IshtarLeave.dialogue.txt" ; 8FCBB2
      dialogueChapter08ConnachtSeized .include "text/dialogue/compiled/Chapter08/ConnachtSeized.dialogue.txt" ; 8FCC47

      .word $02C5

      dialogueChapter08MeathSpawn1 .include "text/dialogue/compiled/Chapter08/MeathSpawn1.dialogue.txt" ; 8FCD86
      dialogueChapter08MeathSpawn2 .include "text/dialogue/compiled/Chapter08/MeathSpawn2.dialogue.txt" ; 8FCF81
      dialogueChapter08MeathSpawn3 .include "text/dialogue/compiled/Chapter08/MeathSpawn3.dialogue.txt" ; 8FD0A0
      dialogueChapter08CoulterCharge .include "text/dialogue/compiled/Chapter08/CoulterCharge.dialogue.txt" ; 8FD254
      dialogueChapter08MunsterSavedMaikovReaction .include "text/dialogue/compiled/Chapter08/MunsterSavedMaikovReaction.dialogue.txt" ; 8FD3CD
      dialogueChapter08Ending .include "text/dialogue/compiled/Chapter08/Ending.dialogue.txt" ; 8FD44D
      dialogueChapter08EndingAltena .include "text/dialogue/compiled/Chapter08/EndingAltena.dialogue.txt" ; 8FD69C
      dialogueChapter08PattyDaisy_FebalAsaelloTalk .include "text/dialogue/compiled/Chapter08/PattyDaisy_FebalAsaelloTalk.dialogue.txt" ; 8FD6D2
      dialogueChapter08Seliph_CedHawkTalk .include "text/dialogue/compiled/Chapter08/Seliph_CedHawkTalk.dialogue.txt" ; 8FD86E
      dialogueChapter08CivilianRescued1 .include "text/dialogue/compiled/Chapter08/CivilianRescued1.dialogue.txt" ; 8FD9FF
      dialogueChapter08CivilianRescued2 .include "text/dialogue/compiled/Chapter08/CivilianRescued2.dialogue.txt" ; 8FDA24
      dialogueChapter08CivilianRescued3 .include "text/dialogue/compiled/Chapter08/CivilianRescued3.dialogue.txt" ; 8FDA3C
      dialogueChapter08CivilianRescued4 .include "text/dialogue/compiled/Chapter08/CivilianRescued4.dialogue.txt" ; 8FDA53
      dialogueChapter08CivilianRescued5 .include "text/dialogue/compiled/Chapter08/CivilianRescued5.dialogue.txt" ; 8FDA76
      dialogueChapter08CivilianRescued6 .include "text/dialogue/compiled/Chapter08/CivilianRescued6.dialogue.txt" ; 8FDA98
      dialogueChapter08VillagePowerRing .include "text/dialogue/compiled/Chapter08/VillagePowerRing.dialogue.txt" ; 8FDAC4
      dialogueChapter08Village1 .include "text/dialogue/compiled/Chapter08/Village1.dialogue.txt" ; 8FDB4F
      dialogueChapter08Village2 .include "text/dialogue/compiled/Chapter08/Village2.dialogue.txt" ; 8FDBE2
      dialogueChapter08Village3 .include "text/dialogue/compiled/Chapter08/Village3.dialogue.txt" ; 8FDC92
      dialogueChapter08Village4 .include "text/dialogue/compiled/Chapter08/Village4.dialogue.txt" ; 8FDCF4
      dialogueChapter08VillageThiefBand .include "text/dialogue/compiled/Chapter08/VillageThiefBand.dialogue.txt" ; 8FDD74
      dialogueChapter08IshtarBattleQuote .include "text/dialogue/compiled/Chapter08/IshtarBattleQuote.dialogue.txt" ; 8FDE09
      dialogueChapter08FebalAsaello_BattleQuote .include "text/dialogue/compiled/Chapter08/FebalAsaello_BattleQuote.dialogue.txt" ; 8FDE2E
      dialogueChapter08PattyDaisy_FebalAsaelloBattleQuote .include "text/dialogue/compiled/Chapter08/PattyDaisy_FebalAsaelloBattleQuote.dialogue.txt" ; 8FDE4E
      dialogueChapter08MuhanoBattleQuote .include "text/dialogue/compiled/Chapter08/MuhanoBattleQuote.dialogue.txt" ; 8FDE71
      dialogueChapter08OveBattleQuote .include "text/dialogue/compiled/Chapter08/OveBattleQuote.dialogue.txt" ; 8FDE8B
      dialogueChapter08BanbaTriangleAttack .include "text/dialogue/compiled/Chapter08/BanbaTriangleAttack.dialogue.txt" ; 8FDEAE
      dialogueChapter08BanbaBattleQuote .include "text/dialogue/compiled/Chapter08/BanbaBattleQuote.dialogue.txt" ; 8FDEDB
      dialogueChapter08FotlaTriangleAttack .include "text/dialogue/compiled/Chapter08/FotlaTriangleAttack.dialogue.txt" ; 8FDEF4
      dialogueChapter08FotlaBattleQuote .include "text/dialogue/compiled/Chapter08/FotlaBattleQuote.dialogue.txt" ; 8FDF21
      dialogueChapter08EriuTriangleAttack .include "text/dialogue/compiled/Chapter08/EriuTriangleAttack.dialogue.txt" ; 8FDF39
      dialogueChapter08EriuBattleQuote .include "text/dialogue/compiled/Chapter08/EriuBattleQuote.dialogue.txt" ; 8FDF68
      dialogueChapter08BloomBattleQuote .include "text/dialogue/compiled/Chapter08/BloomBattleQuote.dialogue.txt" ; 8FDF83
      dialogueChapter08CoulterBattleQuote .include "text/dialogue/compiled/Chapter08/CoulterBattleQuote.dialogue.txt" ; 8FDFAF
      dialogueChapter08MaikovBattleQuote .include "text/dialogue/compiled/Chapter08/MaikovBattleQuote.dialogue.txt" ; 8FDFD0
      dialogueChapter08PlaceholderTitle .include "text/dialogue/compiled/Chapter08/PlaceholderTitle.dialogue.txt" ; 8FDFFA
      dialogueChapter08WorldMap1 .include "text/dialogue/compiled/Chapter08/WorldMap1.dialogue.txt" ; 8FDFFF
      dialogueChapter08WorldMap2 .include "text/dialogue/compiled/Chapter08/WorldMap2.dialogue.txt" ; 8FE046
      dialogueChapter08WorldMap3 .include "text/dialogue/compiled/Chapter08/WorldMap3.dialogue.txt" ; 8FE0DA

      dialogueChapter09WorldMap1 .include "text/dialogue/compiled/Chapter09/WorldMap1.dialogue.txt" ; 8FE3DF
      dialogueChapter09WorldMap2 .include "text/dialogue/compiled/Chapter09/WorldMap2.dialogue.txt" ; 8FE4C5

      dialogueChapterFinalWorldMap1 .include "text/dialogue/compiled/ChapterFinal/WorldMap1.dialogue.txt" ; 8FE65F
      dialogueChapterFinalWorldMap2 .include "text/dialogue/compiled/ChapterFinal/WorldMap2.dialogue.txt" ; 8FE6CC
      dialogueChapterFinalWorldMap3 .include "text/dialogue/compiled/ChapterFinal/WorldMap3.dialogue.txt" ; 8FE6F5
      dialogueChapterFinalWorldMap4 .include "text/dialogue/compiled/ChapterFinal/WorldMap4.dialogue.txt" ; 8FE728

      aEventPointers .include "data/chapter/EventPointers.csv.asm"

      .include "events/General/EventDebug8FEF78.asm"
      .include "events/General/EventSigurdDeathReaction.asm"
      .include "events/General/EventGen1HomeCastleSeized.asm"
      .include "events/General/EventSeliphDeathReaction.asm"
      .include "events/General/EventGen2HomeCastleSeized.asm"

      .include "events/Chapter06/EventChapter06OifeySeliphTalk.asm"
      .include "events/Chapter06/EventChapter06LesterLanaTalk.asm"
      .include "events/Chapter06/EventChapter06FeeSeliphTalk.asm"
      .include "events/Chapter06/EventChapter06LanaMuirne_JuliaTalk.asm"
      .include "events/Chapter06/EventChapter06ScathachLarceiTalk.asm"
      .include "events/Chapter06/EventChapter06ArthurAmid_SeliphTalk.asm"
      .include "events/Chapter06/EventChapter06DeimneMuirneTalk.asm"
      .include "events/Chapter06/EventChapter06DalvinCreidneTalk.asm"
      .include "events/Chapter06/EventChapter06Seliph_LanaMuirneTalk.asm"
      .include "events/Chapter06/EventChapter06JuliaSeliphTalk.asm"

      .include "events/Chapter07/EventChapter07Shannan_PattyDaisyTalk.asm"
      .include "events/Chapter07/EventChapter07SeliphShannanTalk.asm"
      .include "events/Chapter07/EventChapter07Oifey_DiarmuidTristanTalk.asm"
      .include "events/Chapter07/EventChapter07LarceiCreidne_ShannanTalk.asm"
      .include "events/Chapter07/EventChapter07PattyDaisy_SeliphTalk.asm"
      .include "events/Chapter07/EventChapter07AresSeliphTalk.asm"
      .include "events/Chapter07/EventChapter07LeifSeliphTalk.asm"
      .include "events/Chapter07/EventChapter07DiarmuidNannaTalk.asm"
      .include "events/Chapter07/EventChapter07TristanJeanneTalk.asm"
      .include "events/Chapter07/EventChapter07TineLinda_SeliphTalk.asm"
      .include "events/Chapter07/EventChapter07LeneLaylea_SeliphTalk.asm"
      .include "events/Chapter07/EventChapter07FinnNannaTalk.asm"
      .include "events/Chapter07/EventChapter07FinnLanaTalk.asm"
      .include "events/Chapter07/EventChapter07FinnLarceiTalk.asm"

      .include "events/Chapter08/EventChapter08FebalAsaello_SeliphTalk.asm"
      .include "events/Chapter08/EventChapter08HerminaHawkTalk.asm"
      .include "events/Chapter08/EventChapter08FeeCedTalk.asm"
      .include "events/Chapter08/EventChapter08NannaAresTalk.asm"
      .include "events/Chapter08/EventChapter08CedSeliphTalk.asm"
      .include "events/Chapter08/EventChapter08Seliph_TineLindaTalk.asm"
      .include "events/Chapter08/EventChapter08JuliaSeliphTalk.asm"
      .include "events/Chapter08/EventChapter08ArthurAmid_FeeHerminaTalk.asm"
      .include "events/Chapter08/EventChapter08FinnLeifTalk.asm"

      .include "events/Chapter09/EventChapter09FebalPattyTalk.asm"
      .include "events/Chapter09/EventChapter09SeliphHannibalTalk.asm"
      .include "events/Chapter09/EventChapter09LeneCoirpreTalk.asm"
      .include "events/Chapter09/EventChapter09FinnAltenaTalk.asm"
      .include "events/Chapter09/EventChapter09HannibalAltenaTalk.asm"
      .include "events/Chapter09/EventChapter09PattyDaisy_CoirpreCharlotTalk.asm"
      .include "events/Chapter09/EventChapter09JuliaSeliphTalk.asm"

      .include "events/Chapter10/EventChapter10LeifAltenaTalk.asm"
      .include "events/Chapter10/EventChapter10ShannanSeliphTalk.asm"
      .include "events/Chapter10/EventChapter10OifeySeliphTalk.asm"
      .include "events/Chapter10/EventChapter10CoirpreCharlot_AltenaTalk.asm"
      .include "events/Chapter10/EventChapter10LesterDeimne_PattyDaisyTalk.asm"
      .include "events/Chapter10/EventChapter10NannaJeanne_LeifTalk.asm"
      .include "events/Chapter10/EventChapter10FebalAsaello_LanaMuirneTalk.asm"
      .include "events/Chapter10/EventChapter10SeliphLeneTalk.asm"
      .include "events/Chapter10/EventChapter10SeliphFeeTalk.asm"
      .include "events/Chapter10/EventChapter10SeliphTineTalk.asm"

      .include "events/ChapterFinal/EventChapterFinalTineLinda_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalTineLinda_CedHawkTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalTineLinda_LeifTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalDaisyDeimneTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalJeanneLeifTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalMuirneAsaelloTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLanaMuirne_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLanaFebalTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLanaMuirne_ScathachDalvinTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLarceiCreidne_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLarceiCreidne_IucharTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLarceiCreidne_IucharbaTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalLarceiCreidne_ShannanTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalPattyDaisy_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalPattyDaisy_ShannanTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalPattyLesterTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalNannaJeanne_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalNannaAresTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalNannaLeifTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalFeeHermina_SeliphTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalFeeHermina_ArthurAmidTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalFeeOifeyTalk.asm"

      .include "events/Chapter09/EventChapter09AsaelloDaisyTalk.asm"

      .include "events/ChapterFinal/EventChapterFinalArthurTineTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalAmidLindaTalk.asm"

      .include "events/Chapter09/EventChapter09LayleaCharlotTalk.asm"
      .include "events/Chapter06/EventChapter06HerminaSeliphTalk.asm"

      .dsection ModBank8FSection ; for mods: mod/mod.asm

      #END_BANK $8F

    .here

    ; Compressed streams: generated from gfx/build/D05673/D05673.streams by build.sh.
    .include "gfx/build/D05673/Layout.asm"

    * = $108000
    .logical $908000

      .dsection ChapterPrologueEventsSection
      .dsection ChapterPrologueEventDataSection

      .include "events/Chapter01/EventChapter01Opening.asm"
      .include "events/Chapter01/EventChapter01_021.asm"
      .include "events/Chapter01/EventChapter01EdainGroupSpawn.asm"
      .include "events/Chapter01/EventChapter01GenoaSeized.asm"
      .include "events/Chapter01/EventChapter01SigurdAyraTalk.asm"
      .include "events/Chapter01/EventChapter01EdainJamkeTalk.asm"
      .include "events/Chapter01/EventChapter01HeirheinSpawn.asm"
      .include "events/Chapter01/EventChapter01NordionSpawn.asm"
      .include "events/Chapter01/EventChapter01MarphaSeized.asm"
      .include "events/Chapter01/EventChapter01VerdaneSpawn.asm"
      .include "events/Chapter01/EventChapter01DeirdreSpawn.asm"
      .include "events/Chapter01/EventChapter01Ending.asm"
      .include "events/Chapter01/EventChapter01_02C.asm"
      .include "events/Chapter01/EventChapter01_02D.asm"
      .include "events/Chapter01/EventChapter01_02E.asm"
      .include "events/Chapter01/EventChapter01_02F.asm"
      .include "events/Chapter01/EventChapter01_030.asm"
      .include "events/Chapter01/EventChapter01_031.asm"
      .include "events/Chapter01/EventChapter01_032.asm"
      .include "events/Chapter01/EventChapter01_033.asm"
      .include "events/Chapter01/EventChapter01Village1.asm"
      .include "events/Chapter01/EventChapter01Village2.asm"
      .include "events/Chapter01/EventChapter01Village3.asm"
      .include "events/Chapter01/EventChapter01EldiganRetreat.asm"
      .include "events/Chapter01/EventChapter01MunnirRallyVanguard.asm"
      .include "events/Chapter01/EventChapter01AyraDestroysGenoa.asm"
      .include "events/Chapter01/EventChapter01AyraStartsMoving.asm"
      .include "events/Chapter01/EventChapter01GenoaSeizedAyraResponse.asm"
      .include "events/Chapter01/EventChapter01_03C.asm"
      .include "events/Chapter01/EventChapter01QuanDied.asm"
      .include "events/Chapter01/EventChapter01EthlynDied.asm"
      .include "events/Chapter01/EventChapter01FinnDied.asm"
      .include "events/Chapter01/EventChapter01ElliotRetreats.asm"
      .include "events/Chapter01/EventChapter01LexBraveAxe.asm"
      .include "events/Chapter01/EventChapter01CrossKnightTalk.asm"
      .include "events/Chapter01/EventChapter01_043.asm"

      dialogueChapter01Opening2 .include "text/dialogue/compiled/Chapter01/Opening2.dialogue.txt" ; 908D0A
      dialogueChapter01Opening1 .include "text/dialogue/compiled/Chapter01/Opening1.dialogue.txt" ; 908E8D
      dialogueChapter01Opening3 .include "text/dialogue/compiled/Chapter01/Opening3.dialogue.txt" ; 908ECC
      dialogueChapter01Opening4 .include "text/dialogue/compiled/Chapter01/Opening4.dialogue.txt" ; 909106
      dialogueChapter01EdainGroupSpawn1 .include "text/dialogue/compiled/Chapter01/EdainGroupSpawn1.dialogue.txt" ; 909132
      dialogueChapter01EdainGroupSpawn2 .include "text/dialogue/compiled/Chapter01/EdainGroupSpawn2.dialogue.txt" ; 909361
      dialogueChapter01EdainGroupSpawn3 .include "text/dialogue/compiled/Chapter01/EdainGroupSpawn3.dialogue.txt" ; 90938A
      dialogueChapter01SigurdAyraTalk .include "text/dialogue/compiled/Chapter01/SigurdAyraTalk.dialogue.txt" ; 909403
      dialogueChapter01AyraBattleQuote .include "text/dialogue/compiled/Chapter01/AyraBattleQuote.dialogue.txt" ; 90967E
      dialogueChapter01CimbaethBattleQuote .include "text/dialogue/compiled/Chapter01/CimbaethBattleQuote.dialogue.txt" ; 9096AC
      dialogueChapter01GenoaSeizedAyraAlive .include "text/dialogue/compiled/Chapter01/GenoaSeizedAyraAlive.dialogue.txt" ; 9096e0
      dialogueChapter01GenoaSeizedAyraDead .include "text/dialogue/compiled/Chapter01/GenoaSeizedAyraDead.dialogue.txt" ; 9099E1
      dialogueChapter01HeirheinSpawn1 .include "text/dialogue/compiled/Chapter01/HeirheinSpawn1.dialogue.txt" ; 909CCC
      dialogueChapter01HeirheinSpawn2 .include "text/dialogue/compiled/Chapter01/HeirheinSpawn2.dialogue.txt" ; 909D2D
      dialogueChapter01NordionSpawn1 .include "text/dialogue/compiled/Chapter01/NordionSpawn1.dialogue.txt" ; 909D60
      dialogueChapter01NordionSpawn2 .include "text/dialogue/compiled/Chapter01/NordionSpawn2.dialogue.txt" ; 909E43
      dialogueChapter01ElliotBattleQuote .include "text/dialogue/compiled/Chapter01/ElliotBattleQuote.dialogue.txt" ; 90A07D
      dialogueChapter01MunnirRallyVanguard .include "text/dialogue/compiled/Chapter01/MunnirRallyVanguard.dialogue.txt" ; 90a0c1
      dialogueChapter01MunnirBattleQuote .include "text/dialogue/compiled/Chapter01/MunnirBattleQuote.dialogue.txt" ; 90A113
      dialogueChapter01MarphaSeized1 .include "text/dialogue/compiled/Chapter01/MarphaSeized1.dialogue.txt" ; 90a151
      dialogueChapter01MarphaSeized2 .include "text/dialogue/compiled/Chapter01/MarphaSeized2.dialogue.txt" ; 90A437
      dialogueChapter01VerdaneSpawn1 .include "text/dialogue/compiled/Chapter01/VerdaneSpawn1.dialogue.txt" ; 90A640
      dialogueChapter01VerdaneSpawn2 .include "text/dialogue/compiled/Chapter01/VerdaneSpawn2.dialogue.txt" ; 90A8A9
      dialogueChapter01DeirdreSpawnSandimaAlive .include "text/dialogue/compiled/Chapter01/DeirdreSpawnSandimaAlive.dialogue.txt" ; 90AD08
      dialogueChapter01DeirdreSpawnSandimaDead .include "text/dialogue/compiled/Chapter01/DeirdreSpawnSandimaDead.dialogue.txt" ; 90AFA6
      dialogueChapter01SandimaBattleQuote .include "text/dialogue/compiled/Chapter01/SandimaBattleQuote.dialogue.txt" ; 90B3CE
      dialogueChapter01Ending .include "text/dialogue/compiled/Chapter01/Ending.dialogue.txt" ; 90B3FA
      dialogueChapter01UnusedEnding .include "text/dialogue/compiled/Chapter01/UnusedEnding.dialogue.txt" ; 90B6A0 - This one is very slightly different. Just 'protect the people', leaving out 'of this country'.
      dialogueChapter01EdainJamkeTalk .include "text/dialogue/compiled/Chapter01/EdainJamkeTalk.dialogue.txt" ; 90B93D
      dialogueChapter01Village1 .include "text/dialogue/compiled/Chapter01/Village1.dialogue.txt" ; 90BB5A
      dialogueChapter01Village2 .include "text/dialogue/compiled/Chapter01/Village2.dialogue.txt" ; 90BBFA
      dialogueChapter01Village3 .include "text/dialogue/compiled/Chapter01/Village3.dialogue.txt" ; 90BCD6
      dialogueChapter01EldiganRetreat .include "text/dialogue/compiled/Chapter01/EldiganRetreat.dialogue.txt" ; 90BEC5
      dialogueChapter01JamkeBattleQuote .include "text/dialogue/compiled/Chapter01/JamkeBattleQuote.dialogue.txt" ; 90BEFF
      dialogueChapter01UnusedJamkeEdainBattleQuote .include "text/dialogue/compiled/Chapter01/UnusedJamkeEdainBattleQuote.dialogue.txt" ; 90BF2D
      dialogueChapter01AyraDestroysGenoa .include "text/dialogue/compiled/Chapter01/AyraDestroysGenoa.dialogue.txt" ; 90BF4E
      dialogueChapter01AyraStartsMoving .include "text/dialogue/compiled/Chapter01/AyraStartsMoving.dialogue.txt" ; 90BF91
      dialogueChapter01GenoaSeizedAyraResponse .include "text/dialogue/compiled/Chapter01/GenoaSeizedAyraResponse.dialogue.txt" ; 90BFB9
      dialogueChapter01LexBraveAxe .include "text/dialogue/compiled/Chapter01/LexBraveAxe.dialogue.txt" ; 90BFF2

      dialogueChapter06Opening1 .include "text/dialogue/compiled/Chapter06/Opening1.dialogue.txt" ; 90C0E8
      dialogueChapter06Opening2 .include "text/dialogue/compiled/Chapter06/Opening2.dialogue.txt" ; 90C3C0
      dialogueChapter06OifeyGroupSpawn .include "text/dialogue/compiled/Chapter06/OifeyGroupSpawn.dialogue.txt" ; 90C970
      dialogueChapter06GaneishireSeized1 .include "text/dialogue/compiled/Chapter06/GaneishireSeized1.dialogue.txt" ; 90CA9D
      dialogueChapter06GaneishireSeized2 .include "text/dialogue/compiled/Chapter06/GaneishireSeized2.dialogue.txt" ; 90CF79
      dialogueChapter06FeeArthurSpawn .include "text/dialogue/compiled/Chapter06/FeeArthurSpawn.dialogue.txt" ; 90D04D
      dialogueChapter06SchmidtSpawn1 .include "text/dialogue/compiled/Chapter06/SchmidtSpawn1.dialogue.txt" ; 90D4DB
      dialogueChapter06SchmidtSpawn2 .include "text/dialogue/compiled/Chapter06/SchmidtSpawn2.dialogue.txt" ; 90D53E
      dialogueChapter06SchmidtSpawn3 .include "text/dialogue/compiled/Chapter06/SchmidtSpawn3.dialogue.txt" ; 90D583
      dialogueChapter06LarceiCreidne_IucharbaTalk .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharbaTalk.dialogue.txt" ; 90D5DF
      dialogueChapter06LarceiCreidne_IucharbaTalkIucharResponse .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharbaTalkIucharResponse.dialogue.txt" ; 90D7F5
      dialogueChapter06LarceiCreidne_IucharTalk .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharTalk.dialogue.txt" ; 90D843
      dialogueChapter06LarceiCreidne_IucharTalkIucharbaResponse .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharTalkIucharbaResponse.dialogue.txt" ; 90D9B4
      dialogueChapter06IsaachSeizedDanannAlive .include "text/dialogue/compiled/Chapter06/IsaachSeizedDanannAlive.dialogue.txt" ; 90DA0E
      dialogueChapter06IsaachSeizedDanannDead .include "text/dialogue/compiled/Chapter06/IsaachSeizedDanannDead.dialogue.txt" ; 90DC01
      dialogueChapter06SofalaSeizedDanannAlive .include "text/dialogue/compiled/Chapter06/SofalaSeizedDanannAlive.dialogue.txt" ; 90DC35
      dialogueChapter06SofalaSeizedDanannDead .include "text/dialogue/compiled/Chapter06/SofalaSeizedDanannDead.dialogue.txt" ; 90DD57
      dialogueChapter06BrotherRecruitedDanannResponse .include "text/dialogue/compiled/Chapter06/BrotherRecruitedDanannResponse.dialogue.txt" ; 90DD8B
      dialogueChapter06Ending .include "text/dialogue/compiled/Chapter06/Ending.dialogue.txt" ; 90DE0C
      dialogueChapter06Village1 .include "text/dialogue/compiled/Chapter06/Village1.dialogue.txt" ; 90E4A8
      dialogueChapter06Village2 .include "text/dialogue/compiled/Chapter06/Village2.dialogue.txt" ; 90E585
      dialogueChapter06VillageSkillRing .include "text/dialogue/compiled/Chapter06/VillageSkillRing.dialogue.txt" ; 90E5E0
      dialogueChapter06Village4 .include "text/dialogue/compiled/Chapter06/Village4.dialogue.txt" ; 90E659
      dialogueChapter06Village3 .include "text/dialogue/compiled/Chapter06/Village3.dialogue.txt" ; 90E6CE
      dialogueChapter06Village5 .include "text/dialogue/compiled/Chapter06/Village5.dialogue.txt" ; 90E735
      dialogueChapter06HaroldBattleQuote .include "text/dialogue/compiled/Chapter06/HaroldBattleQoute.dialogue.txt" ; 90E7E2
      dialogueChapter06IucharbaBattleQuote .include "text/dialogue/compiled/Chapter06/IucharbaBattleQuote.dialogue.txt" ; 90E800
      dialogueChapter06IucharBattleQuote .include "text/dialogue/compiled/Chapter06/IucharBattleQuote.dialogue.txt" ; 90E82E
      dialogueChapter06SchmidtBattleQuote .include "text/dialogue/compiled/Chapter06/SchmidtBattleQuote.dialogue.txt" ; 90E871
      dialogueChapter06DanannBattleQuote .include "text/dialogue/compiled/Chapter06/DanannBattleQuote.dialogue.txt" ; 90E8A1

      .dsection Data90E8CESection

      .dsection ASMCTestDemoAllowSkipFlagSection

    .here

    * = $118000
    .logical $918000

      .dsection DialogueEngineSection

      .dsection ResetEventEngineSection

      .dsection EventEngineMainLoopSection

      .dsection RunEventEngineStateSection

      .dsection Data91A405Section

      .dsection EventScriptEngineSection
      .dsection EventCleanupSection
      .dsection FadeProcClearSection
      .dsection EventMenuWindowListSection

      ; 91a7bc

      .dsection FillAndUploadBG3TilemapSection

      .dsection EnableMapMenuLayerFlagsSection

      .dsection Unreferenced91A7EASection

      .dsection PlanQueuedMapSpriteMovementSection

      .dsection DialogueEventCommandSection

      .dsection SetupConversationDialogueBoxesSection

      .dsection DialogueFontAndColorsSection

      .dsection InitEventSimpleMapMenuFrameSection

      .dsection SplitNumberIntoFiveDigitsSection

      .dsection DrawFiveDigitNumberSection

      .dsection DrawBlankDigitSection

      .dsection BuildChapterTitleStringSection

      .dsection BuildSaveSlotChapterStringSection

      .dsection GetSaveSlotChapterTitleSection

      .dsection CopyChapterNumberTextSection

      .dsection GetChapterTitleTextSection

      .dsection DeathQuoteSection

      .dsection ASMCDialogueSection

      .dsection ASMCCloseDialogueSection

      .dsection ScrollJugdralHistorySection

      .dsection JugdralHistoryLineStepsSection

      .dsection JugdralHistoryDrawEntrySection

      .dsection Data91B2D3Section

      .dsection JugdralHistoryStartTextSection
      .dsection JugdralHistoryEntriesSection

      .dsection JugdralHistoryClearLineSection
      .dsection JugdralHistoryBG2RowsSection

      .dsection SetJugdralHistoryTextColorsSection

      .dsection Data91BA6CSection

      .dsection EpilogueDialogueCodeSection

      ; 91bd42

      .dsection Unreferenced91BD42Section

      .dsection ASMCStatUpDisplaySection

      .dsection EventCommandFlowSection
      .dsection EventCommandPresentationSection
      .dsection EventCommandEventUnitsSection
      .dsection EventCommandScreenSection
      .dsection EventCommandScrollAndSlotsSection
      .dsection EventCommandConditionsSection
      .dsection EventCommandWorldMapSection
      .dsection EventCommandDemoSection

      .include "events/Chapter06/EventChapter06Opening.asm"
      .include "events/Chapter06/EventChapter06OifeyGroupSpawn.asm"
      .include "events/Chapter06/EventChapter06GaneishireSeized.asm"
      .include "events/Chapter06/EventChapter06FeeArthurSpawn.asm"
      .include "events/Chapter06/EventChapter06SchmidtSpawn.asm"
      .include "events/Chapter06/EventChapter06LarceiCreidne_IucharbaTalk.asm"
      .include "events/Chapter06/EventChapter06LarceiCreidne_IucharTalk.asm"
      .include "events/Chapter06/EventChapter06IsaachSeized.asm"
      .include "events/Chapter06/EventChapter06SofalaSeized.asm"
      .include "events/Chapter06/EventChapter06BrotherRecruitedDanannResponse.asm"
      .include "events/Chapter06/EventChapter06Ending.asm"
      .include "events/Chapter06/EventChapter06Village1.asm"
      .include "events/Chapter06/EventChapter06Village2.asm"
      .include "events/Chapter06/EventChapter06Village3.asm"
      .include "events/Chapter06/EventChapter06Village4.asm"
      .include "events/Chapter06/EventChapter06VillageSkillRing.asm"
      .include "events/Chapter06/EventChapter06Village5.asm"
      .include "events/Chapter06/EventChapter06_0EA.asm"
      .include "events/Chapter06/EventChapter06CreidneIucharbaAdjacent.asm"
      .include "events/Chapter06/EventChapter06CreidneIucharAdjacent.asm"
      .include "events/Chapter06/EventChapter06Village2Seliph.asm"
      .include "events/Chapter06/EventChapter06SofalaArmyTalk.asm"
      .include "events/Chapter06/EventChapter06IsaachArmyTalk.asm"
      .include "events/Chapter06/EventChapter06DeimneIsaachVisit.asm"
      .include "events/Chapter06/EventChapter06_0F5.asm"

      ; 91d616

      .dsection SaveMenuUpkeepSection

      .dsection SaveMenuStepsSection

      .dsection SaveMenuUnusedStepSection

      .dsection SaveMenuStartNewGameSection

      .dsection StartChapterWorldMapEventsSection

      .dsection SaveMenuIdleSection

      .dsection ChapterIntroStepsSection

      .dsection ChapterIntroSkipSection

      .dsection LoadSaveMenuScreenSection

      g2bppBlankTile .binary "gfx/ui/BlankTile.2bpp" ; 91D7E8

      .dsection SaveMenuCommandsStubSection

      .dsection SaveMenuBuildCommandRowsSection

      .dsection SaveMenuAddRowSection

      .dsection SaveMenuFileCommandsSection

      .dsection Data91D899Section

      .dsection SaveMenuSaveSlotsSection

      .dsection SaveMenuSaveCancelledFadeOutSection

      .dsection SaveMenuLeaveMapSaveSection

      .dsection SaveMenuLoadSlotsSection
      .dsection SaveMenuLoadedFadeOutSection

      .dsection SaveFileSection

      .dsection SaveMenuCopySlotsSection

      .dsection SaveMenuEraseSlotsSection

      .dsection SaveMenuSlotInputSection

      .dsection SaveMenuDrawConfirmWindowSection

      .dsection SaveMenuBuildSlotRowsSection

      .dsection SaveMenuStartLoadedMapSection

      .dsection SaveMenuReturnToMapSection

      .dsection SaveMenuDrawRowsSection

      .dsection SaveMenuRedrawRowsSection
      .dsection SaveMenuRedrawSlotTextSection
      .dsection SaveMenuWaitSlotTextSection
      .dsection SaveMenuRedrawSlotDetailsSection

      .dsection SaveMenuWaitSlotDetailsSection

      .dsection SaveMenuStartDrawingRowsSection

      .dsection SaveMenuScrollBackgroundSection

      .dsection SaveMenuDrawRowTilesSection

      .dsection SaveMenuRenderAllRowTextsSection

      .dsection SaveMenuRowTextTilesSection

      .dsection SaveMenuRenderRowTextSection

      .dsection SaveMenuEmptyTextSection

      .dsection SaveMenuEmptyTitleTextSection

      .dsection SaveMenuClearSlotTextTilesSection

      .dsection Unreferenced91DF08Section

      .dsection StartTextToTilesSection

      .dsection SetSaveMenuScreenRegistersSection

      .dsection CreateSaveMenuHDMASection

      .dsection SaveMenuHDMAInfoSection

      .dsection InitSaveMenuHDMASection

      .dsection SaveMenuHDMACodeSection

      .dsection SaveMenuMoveCommandCursorSection

      .dsection SaveMenuMoveSlotCursorSection

      .dsection SaveMenuRowSpritesSection

      .dsection SaveMenuDrawConfirmSpritesSection

      .dsection SaveMenuHandFramesSection

      .dsection Data91E4F3Section

      .dsection ResetEnginesForSaveMenuSection

      .dsection ReturnToFileMenuSection

      .dsection FileMenuReloadRegistersSection

      .dsection JugdralHistoryStepsSection

      .dsection JugdralHistoryHoldSection

      .dsection LoadAntiTamperScreenAgainSection

      .dsection ClearRAMAndResetHardwareSection

      .dsection FillSaveSlotDataBuffersSection

      .dsection CheckSaveSlotEmptySection

      .dsection CountUsedSaveSlotsSection

      .dsection SaveSlotSection

      .dsection ChapterIntroFadeInStepSection

      .dsection ChapterIntroFadeInPhasesSection

      .dsection ChapterIntroFadePaletteInSection

      .dsection Data91F872Section

      .dsection ChapterIntroFadeOutStepSection

      .dsection ChapterIntroFadeOutPhasesSection

      .dsection ChapterIntroDarkenSection

      .dsection ChapterIntroSkipToMapSection

      .dsection ChapterIntroUpdateSection

      .dsection FillChapterIntroBG2VOFSTableSection

      .dsection ChapterIntroWaveOffsetsSection

      .dsection FillChapterIntroBG1HOFSTableSection

      .dsection ChapterIntroTitleSlideOffsetsSection

      .dsection SlideChapterIntroTitleSection

      .dsection ChapterIntroFadePaletteStepSection

      .dsection ModBank91Section ; for mods: mod/mod.asm

      #END_BANK $91

    .here

    * = $128000
    .logical $928000

      g2bppDialogueFont .binary "gfx/fonts/DialogueFont.2bpp" ; 92/8000

    .here

    * = $138000
    .logical $938000

      g2bppDialogueFont2 .binary "gfx/fonts/DialogueFont2.2bpp" ; 93/8000

    .here

    * = $148000
    .logical $948000

      g2bppDialogueFont3 .binary "gfx/fonts/DialogueFont3.2bpp" ; 94/8000

      .dsection BackgroundPalettes94C000Section

    .here

    ; Compressed streams: generated from gfx/build/94C140/94C140.streams by build.sh.
    .include "gfx/build/94C140/Layout.asm"

    ; Compressed streams: generated from gfx/build/D50000/D50000.streams by build.sh.
    .include "gfx/build/D50000/Layout.asm"

    * = $158000
    .logical $958000

      .dsection BattleSceneInitSection

      .dsection BattleSceneCopyExperienceSection

      .dsection BattleSceneGetGenderSection

      .dsection BattleSceneRunFrameSection

      .dsection BattleSceneSetWaterFlagsSection

      .dsection BattleSceneBuildBG2VOFSTableSection

      .dsection Data95937CSection

      .dsection BattleSceneUpdateHP2Section

      .dsection BattleSceneDrawHP1Section

      .dsection BattleSceneDrawStatSection

      .dsection Unreferenced959650Section

      .dsection BattleSceneDrawTallNumberSection

      .dsection BattleSceneDrawHPBarSection

      .dsection BattleSceneHPBarTilesSection

      .dsection Data959894Section

      .dsection BattleSceneDrawStatsSection

      .dsection BattleSceneQueueHPUploadSection

      .dsection BattleSceneLoadHUDSection

      .dsection BattleSceneSetHUDColorsSection

      .dsection BattleSceneBlankMissingCombatantSection

      .dsection BattleSceneSetHUDColors1Section

      .dsection BattleSceneSetHUDColors2Section

      .dsection Unreferenced959BFESection

      .dsection BattleSceneReleaseHoldSection

      .dsection BattleSceneDivideSection

      .dsection BattleSceneStartKnockbackFromStrikeSection

      .dsection BattleSceneDarkenColorsStepSection

      .dsection BattleSceneBrightenColorsStepSection

      .dsection Unreferenced959E71Section

      .dsection BattleSceneStepColorsTowardSection

      .dsection Unreferenced959FEASection

      .dsection BattleSceneRunQueuedCopiesSection

      .dsection BattleSceneClearQueuedCopiesSection

      .dsection BattleSceneBuildBrightnessTableSection

      .dsection BattleSceneLoadCharacterColorsSection

      .dsection DecompressSingleSection

      .dsection BattleSceneCreateHUDBannerHDMASection

      .dsection BattleSceneUpdateFadeSection

      .dsection BattleSceneSetFlagsSection

      .dsection BattleSceneRunRoundsSection

      .dsection Unreferenced95AA8DSection

      .dsection BattleSceneQueueIdleActionSection
      .dsection BattleSceneDodgeActionsSection

      .dsection BattleSceneQueueAttackSection

      .dsection Data95AC3BSection

      .dsection BattleSceneQueueCriticalAttackSection

      .dsection Data95ACA8Section

      .dsection BattleSceneQueueSpecialCriticalAttackSection

      .dsection Data95ACF0Section

      .dsection BattleSceneQueueMagicSwordAttackSection

      .dsection Data95AD64Section
      .dsection BattleSceneMagicSwordSwingActionsSection

      .dsection BattleSceneQueueStaffActionSection

      .dsection BattleSceneApplyEffectStrikeSection

      .dsection BattleSceneApplyStrikeSection

      .dsection Unreferenced95B114Section

      .dsection BattleAnimationCompareCombatantXSection

      .dsection BattleAnimationMoves95B250Section

      .dsection BattleAnimationMoves95B2DFSection

      .dsection BattleAnimationMoves95B332Section

      .dsection BattleAnimationMoves95B362Section

      .dsection BattleAnimationMoves95B3AFSection

      .dsection BattleAnimationMoves95B475Section

      .dsection BattleAnimationMoves95B48DSection

      .dsection BattleAnimationGetTravelFramesSection

      .dsection BattleAnimationSetAdvanceSection

      .dsection BattleAnimationGetBodyWidthSection

      .dsection Unreferenced95B6A7Section

      .dsection BattleSceneGetStartGapSection

      .dsection Unreferenced95B7CFSection

      .dsection BattleSceneGetKnockbackStrengthSection

      .dsection BattleAnimationSetBodyIndicesSection

      .dsection BattleAnimationStartPoseSection

      .dsection BattleAnimationResetSlotsSection

      .dsection BattleAnimationResetSpawnSlotSection

      .dsection Unreferenced95C306Section

      .dsection BattleSceneRunUploadsSection

      .dsection BattleSceneQueueUploadSection

      .dsection BattleSceneClearKnockbackSection

      .dsection BattleSceneSetKnockbackSection

      .dsection BattleAnimationSetPathToOpponentSection

      .dsection BattleAnimationMoves95CF2ESection

      .dsection BattleAnimationSetPathToOpponentInFramesSection

      .dsection BattleAnimationMoves95D007Section

      .dsection BattleAnimationSetPathPastOpponentSection

      .dsection BattleAnimationMoves95D0E7Section

      .dsection BattleAnimationGetPathMeasuresSection

      .dsection Unreferenced95D200Section

      .dsection BattleAnimationMoves95D23CSection

      .dsection Unreferenced95D280Section

      .dsection BattleSceneScrollCameraRightSection

      .dsection BattleAnimationClearMoveQueuesSection

      .dsection BattleAnimationRunMoveQueueSection

      .dsection BattleAnimationEffectSetupsSection

      .dsection BattleAnimationSetupFlyingEffectSection

      .dsection BattleAnimationSetupPathScriptEffectSection

      .dsection BattleAnimationSpawnEffect1Section

      .dsection BattleAnimationEffectMotionsSection

      .dsection BattleAnimationFlyEffectSection

      .dsection BattleAnimationRunEffectPathScriptSection

      .dsection Unreferenced95E08CSection

      .dsection BattleAnimationMoveEffectRightSection

      .dsection BattleAnimationApplyEffectGravitySection

      .dsection BattleAnimationSetEffectPoseSection

      .dsection BattleSceneSetRolesSection

      .dsection BattleSceneGameStateSection

      .dsection BattleSceneWindowEffect2HDMAInfoSection

      .dsection BattleSceneHDMAInitNoOpSection

      .dsection BattleSceneHDMAHaltCodeSection

      .dsection BattleSceneScriptClearMessageWindowSection

      .dsection Unreferenced95E80DSection

      .dsection BattleSceneSetUpMessageDialogueSection

      .dsection Unreferenced95E877Section

      .dsection BattleSceneScriptRunMessageSection

      .dsection SetUpTitleIntroSection

      .dsection TitleIntroScene1PPUConfigSection

      .dsection TitleIntroScene6ShowSubBG3Section

      .dsection SetUpTitleIntroScene7Section

      .dsection Data95EDD0Section

      .dsection TitleIntroScene7ShowBG1Section

      .dsection Data95EE58Section

      .dsection DecompressTitleGraphicsSection

      .dsection LoadTitleGraphicsSection

      .dsection SetTitleScreenRegistersSection

      .dsection TitleScreenNoOpSection

      .dsection AllowTitleLoadSection

      .dsection StartTitleLoadDecompressionSection

      .dsection TitleIntroScene3StartPaletteEffectSection

      .dsection TitleScenes95F35DSection

      .dsection TitleIntroScene8StartPaletteEffect1Section

      .dsection Data95F41BSection

      .dsection TitleStartLogoPaletteEffectSection

      .dsection StartTitleIntroScene2FadeOAMPal0Section

      .dsection StepTitleIntroScene2FadeOAMPal0Section

      .dsection StartTitleIntroScene2FadeOAMPal4Section

      .dsection StepTitleIntroScene2FadeOAMPal4Section

      .dsection StartTitleIntroScene2FadeOAMPal5Section

      .dsection StepTitleIntroScene2FadeOAMPal5Section

      .dsection TitleScenes95F5D9Section

      .dsection StartTitleIntroScene3FadeBGPal34Section

      .dsection StepTitleIntroScene3FadeBGPal34Section

      .dsection TitleScenes95F681Section

      .dsection BattleSceneResetWindowEffect1Section

      .dsection TitleIntroScene5InitWindowEffect1Section

      .dsection TitleIntroScene6InitWindowEffect1Section

      .dsection BattleSceneResetWindowEffect2Section

      .dsection TitleIntroScene4InitWindowEffect2Section

      .dsection ClearTitleSpritesSection

      .dsection TitleScenes95F9B4Section

      .dsection TitleIntroScene2SpawnSpritePair1Section

      .dsection StepTitleIntroScene2SpriteRiseSection

      .dsection TitleIntroScene2SpriteRiseStatesSection

      .dsection StartTitleSceneFadeInSection

      .dsection StartTitleQuickFadeOutSection

      .dsection RunTitleBrightnessListSection

      .dsection TitleScenes95FDE4Section

      .dsection StartTitleIntroScene2ScrollSection

      .dsection TitleIntroScene2ScrollSection

      .dsection StartTitleIntroScene3ScrollSection

      .dsection TitleIntroScene3ScrollSection

      .dsection StartTitleIntroScene5ScrollSection

      .dsection TitleIntroScene5ScrollSection

      .dsection StartTitleIntroScene6ScrollSection

      .dsection TitleIntroScene6ScrollSection

      .dsection StartTitleIntroScene7ScrollSection

      .dsection TitleIntroScene7ScrollSection

      .dsection TitleScenes95FFACSection

      .dsection ModBank95Section ; for mods: mod/mod.asm

      #END_BANK $95

    .here

    * = $168000
    .logical $968000

      .dsection BattleSceneIRQ5SetupSection

      .dsection BattleSceneIRQ5HandlerSection

      .dsection BattleSceneIRQ5CodeSection

      .dsection BattleSceneIRQ2HandlerSection

      .dsection BattleSceneIRQ2CodeSection

      .dsection BattleSceneIRQ3HandlerSection

      .dsection BattleSceneIRQ3CodeSection

      .dsection BattleSceneIRQ4HandlerSection

      .dsection BattleSceneIRQ4CodeSection

      .dsection BattleSceneIRQ1HandlerSection

      .dsection BattleSceneIRQ1CodeSection

      .dsection TitleScreenIRQSection

      .dsection TitleScreenTopIRQSection

      .dsection TitleScreenTopIRQCodeSection

      .dsection TitleScreenBottomIRQSection

      .dsection BattleSceneLoadNamesSection

      .dsection Unreferenced9687B3Section

      .dsection BattleSceneShowBattleQuoteSection

      .dsection BattleSceneResetToNormalModeSection

      .dsection BattleSceneBlankWindowDisplaySection

      .dsection Unreferenced968DE1Section

      .dsection BattleSceneScriptFadeInWindow3Section

      .dsection Unreferenced968E8FSection

      .dsection BattleSceneScriptInitStatGainsSection

      .dsection Unreferenced9692F8Section

      .dsection BattleSceneStartStatGaugeSection

      .dsection BattleSceneRunIntroStepSection

      .dsection BattleSceneWaitForIntroSection

      .dsection BattleSceneRunEndStepSection

      .dsection BattleSceneInitWindowScrollVarsSection

      .dsection BattleSceneFadeMusicForJuliusSection

      .dsection BattleSceneScriptFadeOutMusicSection

      .dsection BattleSceneTrackCombatantSidesSection

      .dsection BattleSceneApplyPlacementSection

      .dsection BattleScenePlacementsSection

      .dsection BattleSceneGetWeaponPlacementSection

      .dsection BattleScenePlaceStrikerAloneSection
      .dsection BattleScenePlaceTogetherSection
      .dsection BattleSceneHideOtherSection
      .dsection BattleScenePlaceTogetherOnGroundSection
      .dsection BattleScenePlaceNoneSection

      .dsection Unreferenced969766Section

      .dsection BattleSceneGetFirstStrikerSection

      .dsection BattleSceneRestartRoundsSection

      .dsection BattleSceneBuildArenaBoutSection

      .dsection BattleSceneCheckArenaBoutSection

      .dsection BattleSceneClearMagicSwordFlagsSection

      .dsection Unreferenced969964Section

      .dsection BattleSceneRecolorHUDForType2Section

      .dsection Data969BE3Section

      .dsection BattleSceneDarkenColorSection

      .dsection BattleSceneStopHUDShakeSection

      .dsection BattleSceneCheckAlternatingRoundsSection

      .dsection BattleSceneScriptSaveOAMExtSection

      .dsection Unreferenced96A0EBSection

      .dsection BattleSceneEndStepJuliusSection

      .dsection BattleSceneScriptSection

      .dsection StartBattleSceneScriptSection

      .dsection BattleSceneInitEffectBuffersSection

      .dsection BattleSceneUpdateSpellWindowEffectsSection

      .dsection BattleSceneCommand96ABF6Section

      .dsection BattleSceneStartWindowEffect1Section

      .dsection BattleSceneClearWindowRegsSection

      .dsection Unreferenced96ACC5Section

      .dsection BattleSceneCreateSpellWindowHDMASection

      .dsection BattleSceneBuildSpellWindowHDMASection

      .dsection BattleSceneDrawWindowCircleSection

      .dsection Unreferenced96B08DSection

      .dsection BattleSceneDrawWindowCone8Section

      .dsection Unreferenced96B7E2Section

      .dsection BattleSceneInitEffectVerticalArcSection

      .dsection BattleSceneCommandDecompressToVRAMSection

      .dsection BattleSceneCommand96BA68Section

      .dsection BattleSceneCommandCopyToVRAMSection

      .dsection BattleSceneCommand96BB70Section

      .dsection BattleSceneCommandWaitSection

      .dsection BattleSceneScriptUpdateLoadingSection

      .dsection BattleSceneCommandPlaySoundSection

      .dsection BattleSceneCommand96BCAFSection

      .dsection StartBattleSceneScriptFarSection

      .dsection BattleSceneCommandWriteRAMSection

      .dsection BattleSceneWriteRAMSection

      .dsection BattleSceneClearHDMAEffectsSection

      .dsection BattleSceneRunHDMAEffectsSection

      .dsection BattleSceneInitBG3WaveHDMASection

      .dsection Unreferenced96C07FSection

      .dsection BattleSceneCreateBG2VScrollHDMA5Section

      .dsection BattleSceneStepWaveOffsetTableSection

      .dsection BattleSceneStopHDMAEffectSection

      .dsection BattleSceneScriptRunRoutineSection

      .dsection BattleSceneCommandSetRoutineSection

      .dsection BattleSceneUpdatePolygonWindowsSection

      .dsection Unreferenced96CD0ESection

      .dsection BattleScenePolygonWindowWait1Section

      .dsection BattleSceneCommand96CDB7Section

      .dsection BattleSceneFreePolygonWindowHDMASection

      .dsection BattleSceneRasterizePolygonWindowsSection

      .dsection BattleSceneRasterizeTriangleSection

      .dsection BattleSceneStepEdgeUpPreIncSection

      .dsection BattleSceneStepEdgeDownPreDecSection

      .dsection BattleSceneStepEdgeUpPostIncSection

      .dsection BattleSceneStepEdgeDownPostDecSection

      .dsection BattleSceneBuildGradientWindowHDMASection

      .dsection FreeBattleScenePaletteSlotsSection

      .dsection BattleSceneSavePaletteSection

      .dsection BattleSceneRunPaletteEffectsSection

      .dsection BattleScenePaletteEffectTypesSection

      .dsection BattleScenePaletteEffectFramesSection

      .dsection BattleScenePaletteEffectScrollInSection

      .dsection BattleScenePaletteEffectRotateSection
      .dsection BattleScenePaletteEffectRotateBackSection

      .dsection BattleScenePaletteEffectFadeToBlackSection

      .dsection BattleScenePaletteEffectFadeToWhiteSection

      .dsection BattleScenePaletteEffectFadeToColorsSection

      .dsection BattleScenePaletteEffectBlackSection
      .dsection BattleScenePaletteEffectWhiteSection
      .dsection BattleScenePaletteEffectSetColorsSection
      .dsection BattleScenePaletteEffectRestoreSection
      .dsection BattleScenePaletteEffectScrollInBrightSection
      .dsection BattleSceneBrightenColorBySection

      .dsection BattleSceneStopPaletteSlotSection

      .dsection BattleSceneCommandPaletteEffectSection

      .dsection BattleSceneStartPaletteEffectSection

      .dsection BattleSceneGetWeaponScriptSection

      .dsection Unreferenced96DCC8Section

      .dsection BattleSceneResetBGScrollsSection

      .dsection BattleSceneUpdateBGScrollsSection

      .dsection BattleSceneBGAnimSlotHandlersSection

      .dsection BattleSceneCommandBGScrollEffectSection

      .dsection BattleSceneBGScrollEffectInitsSection

      .dsection Unreferenced96DF98Section

      .dsection BattleSceneClearBGSlotOffsetSection

      .dsection BattleSceneInitBGSlotAttackerSection

      .dsection BattleSceneInitBGSlotAttackerAltSection

      .dsection BattleSceneInitBGSlotAttackerLowSection
      .dsection BattleSceneInitBGSlotAttackerLowFarSection
      .dsection BattleSceneInitBGSlotDefenderSection
      .dsection BattleSceneInitBGSlotDefenderOffsetSection
      .dsection BattleSceneInitBGSlotFixedCenterSection
      .dsection BattleSceneInitBGSlotFixedRightSection
      .dsection BattleSceneInitBGSlotFixedOriginSection
      .dsection BattleSceneInitBGSlotDefenderScreenSection
      .dsection BattleSceneInitBGSlotDefenderGroundSection
      .dsection BattleSceneInitBGSlotAttackerGroundSection
      .dsection BattleSceneInitBGSlotFixedLowSection
      .dsection BattleSceneInitBGSlotCameraSection
      .dsection BattleSceneStopBGSlotSection
      .dsection BattleSceneInitBGSlotDefenderLowSection
      .dsection BattleSceneInitBGSlotFromArgsSection
      .dsection BattleSceneAimBGSlotAtAttackerSection
      .dsection BattleSceneBGSlotNoOp1Section
      .dsection BattleSceneAimBGSlotAtDefenderHitSection
      .dsection BattleSceneAimBGSlotAtDefenderTopSection

      .dsection BattleSceneBGSlotNoOp2Section

      .dsection BattleSceneAimBGSlotWithPathSection
      .dsection BattleSceneStartBGScrollScriptSection
      .dsection BattleSceneSetBGSlotVelocitySection
      .dsection BattleSceneSetBGSlotVelocityOffset1Section
      .dsection BattleSceneSetBGSlotVelocityOffset2Section

      .dsection BattleSceneAimBGSlotAtDefenderFlatSection

      .dsection BattleSceneStepBGSlotMoveSection
      .dsection BattleSceneStepBGSlotIdleSection

      .dsection BattleSceneStepBGSlotMove2Section

      .dsection BattleSceneStepBGSlotPathYSection

      .dsection BattleSceneStepBGScrollScriptSection

      .dsection BattleSceneStepBGSlotMove3Section
      .dsection BattleSceneStepBGSlotGravitySection
      .dsection BattleSceneStepBGSlotBounceSection
      .dsection BattleSceneStepBGSlotMirrorSection

      .dsection BattleSceneApplyBGSlotVelocitySection

      .dsection BattleSceneClearBGScrollScriptSection

      .dsection BattleSceneCommandScrollToCombatantSection

      .dsection BattleSceneStepBG2ShakeSection

      .dsection BattleSceneCommand96EC4ASection

      .dsection BattleSceneStopBG2ShakeSection

      .dsection BattleSceneCommandPaletteOperationSection

      .dsection BattleScenePaletteOperationsSection

      .dsection BattleSceneTintPaletteRedSection
      .dsection BattleSceneDimPaletteHalfSection
      .dsection BattleSceneConvertPaletteLumaSection

      .dsection Data96ED67Section

      .dsection BattleSceneConvertPaletteLuma2Section

      .dsection BattleSceneColorToLumaSection

      .dsection Data96EDF2Section

      .dsection BattleSceneDimSpritePaletteHalfSection

      .dsection BattleSceneFillPaletteBlue1Section
      .dsection BattleSceneFillPaletteBlue2Section
      .dsection BattleSceneDimPaletteQuarterSection

      .dsection BattleSceneResetMosaicSection

      .dsection BattleSceneStepMosaicSection

      .dsection BattleSceneMosaicModeHandlersSection

      .dsection BattleSceneMosaicMode0NoOpSection
      .dsection BattleSceneCalcMosaicBoxBG3Section
      .dsection BattleSceneCalcMosaicBoxBG3CenterSection
      .dsection BattleSceneCalcMosaicBoxBG1Section

      .dsection BattleSceneCommand96F1C2Section

      .dsection BattleSceneCreateMosaicWindowHDMASection

      .dsection BattleSceneBuildMosaicWindowHDMASection

      .dsection BattleSceneEndStepDefeatScriptSection

      .dsection Unreferenced96F41ASection

      .dsection BattleSceneEndStepType2ScriptSection

      .dsection BattleSceneShowLevelUpBannerSection

      .dsection BattleSceneShowSkillSection

      .dsection BattleSceneFindDialoguePortraitSection

      .dsection BattleSceneUpdateEffectSpritesSection

      .dsection Unreferenced96F89BSection

      .dsection BattleSceneStepHitEffectSpritesSection

      .dsection Unreferenced96FA92Section

      .dsection BattleScenePlaySound6FPannedSection

      .dsection Unreferenced96FADASection

      .dsection BattleSceneResetAllEffectsSection

      .dsection Unreferenced96FC49Section

      .dsection BattleSceneRestoreHUDPalettesSection

      .dsection DemoBattles96Section

      .dsection ModBank96Section ; for mods: mod/mod.asm

      #END_BANK $96

    .here

    * = $170000
    .logical $D70000

      g4bppStandingMapSprites1 .binary "gfx/build/map_sprites/StandingMapSprites1.4bpp" ; D70000

    .here

    * = $176000
    .logical $D76000

      g2bppItemStatLabels .binary "gfx/ui/ItemStatLabels.2bpp" ; D76000

      g2bppShopLabels .binary "gfx/ui/ShopLabels.2bpp" ; D76800

      aCastleTownButtonTilemap .binary "gfx/build/ui/tilemaps/CastleTownButtonTilemap.bin" ; D77000

      gCastleCourtyardTilemap .binary "gfx/build/ui/tilemaps/CastleCourtyardTilemap.bin" ; D77800

    .here

    * = $178000
    .logical $978000

      .dsection BattleScenePlayHolyWeaponSoundSection

      .dsection Unreferenced978024Section

      .dsection BattleSceneClearWindowBuffersRegsSection

      .dsection BattleAnimationSheetsSection

      .dsection BattleAnimationExtrasSection

      .dsection BattleAnimationFramesSection
      .dsection Data978F3ASection

      .dsection BattleSceneDecompressionTablesSection

      .dsection Data97BDD4Section
      .dsection Data97BEACSection

      .dsection Data97C828Section

      .dsection BattleAnimationProgramsSection

      .dsection BattleAnimationMoveDataSection
      .dsection BattleAnimationBodyRecordsSection
      .dsection TitleTimelinesSection
      .dsection TitleLoadListsSection
      .dsection TitleSceneDataSection
      .dsection ASMCLoadFirstDemoBattleSection

    .here

    * = $180000
    .logical $D80000

      g4bppShopScreen .binary "gfx/ui/ShopScreen.4bpp" ; D80000

      g4bppItemIcons .binary "gfx/icons/ItemIcons.4bpp" ; D84000

    .here

    * = $188000
    .logical $988000

      .dsection Data988000Section

      .dsection BattleBackgroundsSection

      .dsection Data98AAA1Section

      .dsection BattleAnimationSoundEffectsSection

      .dsection Data98AD04Section
      .dsection Data98AD65Section
      .dsection Data98AFFDSection
      .dsection BattleSceneDodgeMissSpritesSection

      .dsection Data98B388Section

      .dsection BattleAnimationFrameData98Section

      .dsection DemoBattles98Section

      .dsection ModBank98Section ; for mods: mod/mod.asm

      #END_BANK $98

    .here

    * = $190000
    .logical $D90000

      g4bppMapTiles .binary "gfx/map/MapTiles.4bpp" ; D90000

      aBaseMapTileEntries .binary "gfx/map/BaseMapTileEntries.bin" ; D95000

      aUnusedD96800 .binary "gfx/map/UnusedD96800.bin" ; D96800, unreferenced

      gWorldMapTilemap .binary "gfx/build/ui/tilemaps/WorldMapTilemap.bin" ; D96C00

      gUnusedD97400 .binary "gfx/build/ui/tilemaps/UnusedD97400.bin" ; D97400, unreferenced

      gWorldMapDataD97940 .binary "gfx/build/ui/tilemaps/WorldMapDataD97940.bin" ; D97940

      gUnusedD97B00 .binary "gfx/build/ui/tilemaps/UnusedD97B00.bin" ; D97B00, unreferenced

      aFirstGenerationEndingBG2Tilemap .binary "gfx/build/ui/tilemaps/FirstGenerationEndingBG2Tilemap.bin" ; D97C00

    .here

    * = $198000
    .logical $998000

      .dsection Data998000Section

      .dsection BattleCharacterPiecesSection

      .dsection Data9982E3Section

      .dsection BattleWeaponGraphicsSection

      .dsection Data99892ASection
      .dsection Data998944Section
      .dsection BattleBannerTableSection
      .dsection Data998DD8Section

      .dsection Data998F02Section

      .dsection BattleAnimationFrameData99Section
      .dsection TitleSceneSpriteAnimationsSection
      .dsection TitleData99Section

      .dsection Data99FFE7Section

    .here

    * = $1A0000
    .logical $DA0000

      g4bppStandingMapSprites2 .binary "gfx/build/map_sprites/StandingMapSprites2.4bpp" ; DA0000

      g4bppUnusedDA45C0 .binary "gfx/map/UnusedDA45C0.4bpp" ; DA45C0, unreferenced: 250 tiles, mostly blank

      .dsection DataDA6500Section

      gUnusedDA6700 .binary "gfx/build/ui/tilemaps/UnusedDA6700.bin" ; DA6700, unreferenced

      gConversationLeftWindowTilemap .binary "gfx/build/ui/tilemaps/ConversationLeftWindowTilemap.bin" ; DA6800

      gConversationClosedWindowTilemap .binary "gfx/build/ui/tilemaps/ConversationClosedWindowTilemap.bin" ; DA6A40

      gUnusedDA6C80 .binary "gfx/build/ui/tilemaps/UnusedDA6C80.bin" ; DA6C80, unreferenced

      gConversationRightWindowTilemap .binary "gfx/build/ui/tilemaps/ConversationRightWindowTilemap.bin" ; DA6D00

      gUnusedDA6F40 .binary "gfx/build/ui/tilemaps/UnusedDA6F40.bin" ; DA6F40, unreferenced

      aCastleListBG3Template .binary "gfx/build/ui/tilemaps/CastleListBG3Template.bin" ; DA7000

      gUnusedDA7800 .binary "gfx/build/ui/tilemaps/UnusedDA7800.bin" ; DA7800, unreferenced

      g4bppConversationSprites .binary "gfx/ui/ConversationSprites.4bpp" ; DA7A00

    .here

    * = $1A8000
    .logical $9A8000

      .dsection Data9A8000Section

      .dsection BattleAnimationFrameData9ASection

      .dsection DemoBattles9ASection

      .dsection ModBank9ASection ; for mods: mod/mod.asm

      #END_BANK $9A

    .here

    * = $1B0000
    .logical $DB0000

      g4bppMapTileAnimations1 .binary "gfx/map/MapTileAnimations1.4bpp" ; DB0000

    .here

    * = $1B8000
    .logical $9B8000

      .dsection BattleAnimationFrameData9BSection
      .dsection BattleAnimationEffectData9BSection

      .dsection TitleScreenSetupSection

      .dsection TitleScreenRegistersSection

      .dsection StartOpeningEventSection

      .dsection StopTitleTimelineSlotSection

      .dsection InitTitleTopBorderHeightSection

      .dsection TitleIntroScene7SpawnOrbitSpritesSection

      .dsection TitleScenes9BE2E3Section

      .dsection TitleIntroScene7EnableTrailsFirst6Section

      .dsection TitleScenes9BE331Section

      .dsection StepTitleIntroScene7OrbitContractSection

      .dsection StepTitleIntroScene7OrbitDecelSection

      .dsection StepTitleIntroScene7OrbitExpandSection

      .dsection MirrorTitleIntroScene7OrbitSpritesSection

      .dsection StartTitleIntroScene1BG2WaveHDMASection

      .dsection StopTitleIntroScene1BG2WaveHDMASection

      .dsection TitleScenes9BE6DFSection

      .dsection StopTitleIntroScene7BG2WaveHDMASection

      .dsection StepTitleIntroScene7BG1WaveHDMASection

      .dsection TitleScenes9BE88ESection

      .dsection TitleScenes9BE8D7Section

      .dsection StartTitleIntroScene7CurtainHDMASection

      .dsection StepTitleIntroScene7CurtainHDMASection

      .dsection TitleScenes9BEA5CSection

      .dsection ClearTitleVBlankRoutinesSection

      .dsection RunTitleVBlankRoutinesSection

      .dsection DrawTitleSpriteAfterimageSection

      .dsection StartTitleSpriteAfterimageSection

      .dsection FadeTitleScreenTopEdgeSection

      .dsection SetTitleEdgeBrightnessSection

      .dsection TitleScenes9BF1F4Section

      .dsection TitleIntroScene8StartPaletteEffect2Section

      .dsection StartTitleIntroScene6ColdataFadeSection

      .dsection WaitForVBlankStartSection

      .dsection WaitForVBlankEndSection

      .dsection BuildTitleIntroScene7PaletteTableSection

      .dsection StartTitleIntroScene7PaletteFadeInSection

      .dsection TitleScenes9BF4BFSection

      .dsection TitleIntroScene7FlashWhiteSection

      .dsection Data9BF56CSection

      .dsection StartTitleIntroScene7PaletteFadeOutSection

      .dsection TitleScenes9BF59ESection

      .dsection StartTitleEdgeFadeSection

      .dsection TitleLogoGlintScrollPPUConfigSection

      .dsection StepTitleLogoGlintScrollSection

      .dsection TitleLogoBG3DriftPPUConfigSection

      .dsection StepTitleLogoBG3DriftSection

      .dsection StartTitleLogoBG2RevealSection

      .dsection TitleScenes9BF7A3Section

      .dsection TitleData9BF7E7Section

      .dsection TitleScenes9BF7F0Section

      .dsection TitleScenes9BF835Section

      .dsection TitleScenes9BF89ASection

      .dsection TitleScenes9BF8D9Section

      .dsection TitleScenes9BF918Section

      .dsection TitleScenes9BF957Section

      .dsection TitleScenes9BF996Section

      .dsection TitleScenes9BF9D5Section

      .dsection QueueTitleLogoBG2TilemapUploadSection

      .dsection TitleScenes9BF9FASection

      .dsection StartTitleIntroScene8BG1ScrollSection

      .dsection StepTitleIntroScene8BG1ScrollSection

      .dsection TitleFadeOutSetBG2SCSection

      .dsection TitleFadeOutSetBG2SCPPUConfigSection

      .dsection TitleFadeOutClearBG2TileBaseSection

      .dsection TitleFadeOutClearBG2TileBasePPUConfigSection

      .dsection TitleFadeOutShowBG2OnlySection

      .dsection TitleFadeOutShowBG2OnlyPPUConfigSection

      .dsection TitleFadeOutRestoreBG2SCSection

      .dsection TitleFadeOutRestoreBG2SCPPUConfigSection

      .dsection AllowStartOnTitleSection

      .dsection TitleDimmingPPUConfigSection

      .dsection FinishDimmingTitleSection

      .dsection EnterTitlePhaseSection

      .dsection PlayTitleIntroSongSection

      .dsection PlayTitleIntroSong2Section

      .dsection PlayTitleSongSection

      .dsection PlayTitleIntroSound5Section

      .dsection LoadOpeningLogoScreenSection

      .dsection FlashToTitleScreenSection

      .dsection StartTitleLogoSprite1Section

      .dsection TitleData9BFE13Section

    .here

    * = $1C0000
    .logical $DC0000

      g4bppMapTileAnimations2 .binary "gfx/map/MapTileAnimations2.4bpp" ; DC0000

    .here

    ; Compressed streams: generated from gfx/build/9C8000/9C8000.streams by build.sh.
    .include "gfx/build/9C8000/Layout.asm"

    ; Compressed streams: generated from gfx/build/DD0000/DD0000.streams by build.sh.
    .include "gfx/build/DD0000/Layout.asm"

    * = $1CF000
    .logical $9CF000

      g4bppMapBattleLevelUpText .binary "gfx/ui/MapBattleLevelUpText.4bpp" ; 9CF000

      g4bppMapBattleStatNames .binary "gfx/ui/MapBattleStatNames.4bpp" ; 9CF600

      .dsection Data9CFC00Section

    .here

    * = $1D6730
    .logical $DD6730

      gStatusScreenTilemap1 .binary "gfx/build/ui/tilemaps/StatusScreenTilemap1.bin" ; DD6730

      gStatusScreenTilemap2 .binary "gfx/build/ui/tilemaps/StatusScreenTilemap2.bin" ; DD69F0

      g4bppWindowFrames .binary "gfx/ui/WindowFrames.4bpp" ; DD72B0

      .dsection ChapterIntroAndUIBGPalettesSection
      .dsection ItemIconPaletteSection

    .here

    * = $1D8000
    .logical $9D8000

      dialogueChapterPrologueWorldMap1 .include "text/dialogue/compiled/ChapterPrologue/WorldMap1.dialogue.txt" ; 9D8000
      dialogueChapterPrologueWorldMap2 .include "text/dialogue/compiled/ChapterPrologue/WorldMap2.dialogue.txt" ; 9D833B
      dialogueChapterPrologueWorldMap3 .include "text/dialogue/compiled/ChapterPrologue/WorldMap3.dialogue.txt" ; 9D839C
      dialogueChapterPrologueWorldMap4 .include "text/dialogue/compiled/ChapterPrologue/WorldMap4.dialogue.txt" ; 9D8490
      dialogueChapterPrologueWorldMap5 .include "text/dialogue/compiled/ChapterPrologue/WorldMap5.dialogue.txt" ; 9D84BA
      dialogueChapterPrologueWorldMap6 .include "text/dialogue/compiled/ChapterPrologue/WorldMap6.dialogue.txt" ; 9D8504
      dialogueChapterPrologueWorldMapEmpty .include "text/dialogue/compiled/ChapterPrologue/WorldMapEmpty.dialogue.txt" ; 9D8702

      .include "events/Chapter03/EventChapter03Opening.asm"
      .include "events/Chapter03/EventChapter03MadinoSeized.asm"
      .include "events/Chapter03/EventChapter03SylvaleSpawn.asm"
      .include "events/Chapter03/EventChapter03_075.asm"
      .include "events/Chapter03/EventChapter03EldiganApproachesSigurd.asm"
      .include "events/Chapter03/EventChapter03SigurdApproachesEldigan.asm"
      .include "events/Chapter03/EventChapter03LachesisEldiganTalk.asm"
      .include "events/Chapter03/EventChapter03_079.asm"
      .include "events/Chapter03/EventChapter03EldiganDeathSigurdResponse.asm"
      .include "events/Chapter03/EventChapter03ThraciaSpawn.asm"
      .include "events/Chapter03/EventChapter03_07C.asm"
      .include "events/Chapter03/EventChapter03TravantLeave.asm"
      .include "events/Chapter03/EventChapter03SylvaleSeized.asm"
      .include "events/Chapter03/EventChapter03ClaudeTailtiuSpawn.asm"
      .include "events/Chapter03/EventChapter03OrgahilSpawn.asm"
      .include "events/Chapter03/EventChapter03_081.asm"
      .include "events/Chapter03/EventChapter03Ending.asm"
      .include "events/Chapter03/EventChapter03_083.asm"
      .include "events/Chapter03/EventChapter03_084.asm"
      .include "events/Chapter03/EventChapter03Village2.asm"
      .include "events/Chapter03/EventChapter03VillageWingclipper.asm"
      .include "events/Chapter03/EventChapter03VillageRestore.asm"
      .include "events/Chapter03/EventChapter03VillageDefense.asm"
      .include "events/Chapter03/EventChapter03Village4.asm"
      .include "events/Chapter03/EventChapter03Village3.asm"
      .include "events/Chapter03/EventChapter03VillageStrength.asm"
      .include "events/Chapter03/EventChapter03Village1.asm"
      .include "events/Chapter03/EventChapter03QuanDied.asm"
      .include "events/Chapter03/EventChapter03EthlynDied.asm"
      .include "events/Chapter03/EventChapter03FinnDied.asm"
      .include "events/Chapter03/EventChapter03_090.asm"
      .include "events/Chapter03/EventChapter03_091.asm"
      .include "events/Chapter03/EventChapter03_092.asm"
      .include "events/Chapter03/EventChapter03SylvaleCommanderTalk.asm"
      .include "events/Chapter03/EventChapter03DewBragiTower.asm"
      .include "events/Chapter03/EventChapter03_095.asm"

      dialogueChapter03Opening1 .include "text/dialogue/compiled/Chapter03/Opening1.dialogue.txt" ; 9D9381
      dialogueChapter03Opening2 .include "text/dialogue/compiled/Chapter03/Opening2.dialogue.txt" ; 9D9505
      dialogueChapter03Opening3 .include "text/dialogue/compiled/Chapter03/Opening3.dialogue.txt" ; 9D95AB
      dialogueChapter03Opening4 .include "text/dialogue/compiled/Chapter03/Opening4.dialogue.txt" ; 9D96B8
      dialogueChapter03MadinoSeized2 .include "text/dialogue/compiled/Chapter03/MadinoSeized2.dialogue.txt" ; 9D97B1
      dialogueChapter03Opening5 .include "text/dialogue/compiled/Chapter03/Opening5.dialogue.txt" ; 9D9D8D
      dialogueChapter03JacobiBattleQuote .include "text/dialogue/compiled/Chapter03/JacobiBattleQuote.dialogue.txt" ; 9D9FE0
      dialogueChapter03MadinoSeized1 .include "text/dialogue/compiled/Chapter03/MadinoSeized1.dialogue.txt" ; 9D9FFC
      dialogueChapter03SylvaleSpawn1 .include "text/dialogue/compiled/Chapter03/SylvaleSpawn1.dialogue.txt" ; 9DA0A2
      dialogueChapter03SylvaleSpawn2 .include "text/dialogue/compiled/Chapter03/SylvaleSpawn2.dialogue.txt" ; 9DA20F
      dialogueChapter03SylvaleSpawn3 .include "text/dialogue/compiled/Chapter03/SylvaleSpawn3.dialogue.txt" ; 9DA2B0
      dialogueChapter03SigurdEldiganCloseByTalk .include "text/dialogue/compiled/Chapter03/SigurdEldiganCloseByTalk.dialogue.txt" ; 9DA312
      dialogueChapter03LachesisEldiganTalk1 .include "text/dialogue/compiled/Chapter03/LachesisEldiganTalk1.dialogue.txt" ; 9DA412
      dialogueChapter03LachesisEldiganTalk2 .include "text/dialogue/compiled/Chapter03/LachesisEldiganTalk2.dialogue.txt" ; 9DA692
      dialogueChapter03EldiganDeathSigurdResponse .include "text/dialogue/compiled/Chapter03/EldiganDeathSigurdResponse.dialogue.txt" ; 9DA7D5
      dialogueChapter03ThraciaSpawn1 .include "text/dialogue/compiled/Chapter03/ThraciaSpawn1.dialogue.txt" ; 9DA894
      dialogueChapter03ThraciaSpawn2 .include "text/dialogue/compiled/Chapter03/ThraciaSpawn2.dialogue.txt" ; 9DA92D
      dialogueChapter03EldiganBattleQuote .include "text/dialogue/compiled/Chapter03/EldiganBattleQuote.dialogue.txt" ; 9DA98B
      dialogueChapter03LachesisEldiganBattleQuote .include "text/dialogue/compiled/Chapter03/LachesisEldiganBattleQuote.dialogue.txt" ; 9DA9CF
      dialogueChapter03PapillonBattleQuote .include "text/dialogue/compiled/Chapter03/PapillonBattleQuote.dialogue.txt" ; 9DA9F1
      dialogueChapter03ChagallBattleQuote .include "text/dialogue/compiled/Chapter03/ChagallBattleQuote.dialogue.txt" ; 9DAA21
      dialogueChapter03TravantLeave .include "text/dialogue/compiled/Chapter03/TravantLeave.dialogue.txt" ; 9DAA70
      dialogueChapter03SylvaleSeized .include "text/dialogue/compiled/Chapter03/SylvaleSeized.dialogue.txt" ; 9DAAC9
      dialogueChapter03ClaudeTailtiuSpawn .include "text/dialogue/compiled/Chapter03/ClaudeTailtiuSpawn.dialogue.txt" ; 9DACCF
      dialogueChapter03OrgahilSpawn1 .include "text/dialogue/compiled/Chapter03/OrgahilSpawn1.dialogue.txt" ; 9DAF38
      dialogueChapter03OrgahilSpawn2 .include "text/dialogue/compiled/Chapter03/OrgahilSpawn2.dialogue.txt" ; 9DB0CA
      dialogueChapter03OrgahilSpawn3 .include "text/dialogue/compiled/Chapter03/OrgahilSpawn3.dialogue.txt" ; 9DB142
      dialogueChapter03UnusedEdainBrigidTalk .include "text/dialogue/compiled/Chapter03/UnusedEdainBrigidTalk.dialogue.txt" ; 9DB16A - Has one more space and kana instead of one kanji.
      dialogueChapter03PisearBattleQuote .include "text/dialogue/compiled/Chapter03/PisearBattleQuote.dialogue.txt" ; 9DB454
      dialogueChapter03Ending1 .include "text/dialogue/compiled/Chapter03/Ending1.dialogue.txt" ; 9DB48D
      dialogueChapter03DobarBattleQuote .include "text/dialogue/compiled/Chapter03/DobarBattleQuote.dialogue.txt" ; 9DB4ED
      dialogueChapter03Ending2 .include "text/dialogue/compiled/Chapter03/Ending2.dialogue.txt" ; 9DB514
      dialogueChapter03Ending3 .include "text/dialogue/compiled/Chapter03/Ending3.dialogue.txt" ; 9DB5A3
      dialogueChapter03MadinoSeized3 .include "text/dialogue/compiled/Chapter03/MadinoSeized3.dialogue.txt" ; 9DB6B8
      dialogueChapter03MadinoSeized4 .include "text/dialogue/compiled/Chapter03/MadinoSeized4.dialogue.txt" ; 9DB7E0
      dialogueChapter03Ending4 .include "text/dialogue/compiled/Chapter03/Ending4.dialogue.txt" ; 9DB8CF
      dialogueChapter03Ending5 .include "text/dialogue/compiled/Chapter03/Ending5.dialogue.txt" ; 9DBA12
      dialogueChapter03VillageWingclipper .include "text/dialogue/compiled/Chapter03/VillageWingclipper.dialogue.txt" ; 9DBB4A
      dialogueChapter03VillageRestore .include "text/dialogue/compiled/Chapter03/VillageRestore.dialogue.txt" ; 9DBBB8
      dialogueChapter03Village2 .include "text/dialogue/compiled/Chapter03/Village2.dialogue.txt" ; 9DBC5C
      dialogueChapter03Village4SylvaleNotSeized .include "text/dialogue/compiled/Chapter03/Village4SylvaleNotSeized.dialogue.txt" ; 9DBCB2
      dialogueChapter03Village1 .include "text/dialogue/compiled/Chapter03/Village1.dialogue.txt" ; 9DBD1D
      dialogueChapter03Village3 .include "text/dialogue/compiled/Chapter03/Village3.dialogue.txt" ; 9DBD81
      dialogueChapter03VillageStrength .include "text/dialogue/compiled/Chapter03/VillageStrength.dialogue.txt" ; 9DBE06
      dialogueChapter03VillageDefense .include "text/dialogue/compiled/Chapter03/VillageDefense.dialogue.txt" ; 9DBE7E

      .include "events/Chapter05/EventChapter05Opening.asm"
      .include "events/Chapter05/EventChapter05SigurdByronTalk.asm"
      .include "events/Chapter05/EventChapter05AndreCharge.asm"
      .include "events/Chapter05/EventChapter05BelhallaConversation.asm"
      .include "events/Chapter05/EventChapter05RubeckSeized.asm"
      .include "events/Chapter05/EventChapter05FinolaSpawn.asm"
      .include "events/Chapter05/EventChapter05LeinsterSpawn.asm"
      .include "events/Chapter05/EventChapter05ThraciaSpawn.asm"
      .include "events/Chapter05/EventChapter05EthlynDied.asm"
      .include "events/Chapter05/EventChapter05QuanAndEthlynDead.asm"
      .include "events/Chapter05/EventChapter05FinolaSeized.asm"
      .include "events/Chapter05/EventChapter05ReptorCharge.asm"
      .include "events/Chapter05/EventChapter05AidaBetrayal.asm"
      .include "events/Chapter05/EventChapter05ReptorBetrayalResponse.asm"
      .include "events/Chapter05/EventChapter05Ending.asm"
      .include "events/Chapter05/EventChapter05AnyoneAidaTalk.asm"
      .include "events/Chapter05/EventChapter05Village1.asm"
      .include "events/Chapter05/EventChapter05Village2.asm"
      .include "events/Chapter05/EventChapter05Village3.asm"
      .include "events/Chapter05/EventChapter05Village4.asm"
      .include "events/Chapter05/EventChapter05Village5.asm"
      .include "events/Chapter05/EventChapter05Village6.asm"
      .include "events/Chapter05/EventChapter05VelthomerSeized.asm"
      .include "events/Chapter05/EventChapter05Village7.asm"
      .include "events/Chapter05/EventChapter05ReptorDied.asm"
      .include "events/Chapter05/EventChapter05ArdenOnCliff.asm"
      .include "events/Chapter05/EventChapter05_0D7.asm"
      .include "events/Chapter05/EventChapter05_0D8.asm"

      dialogueEpilogue_Seliph_JuliaDead .include "text/dialogue/compiled/Epilogue/Seliph_JuliaDead.dialogue.txt" ; 9DCB04
      dialogueEpilogue_Seliph_JuliaDead_WithLover .include "text/dialogue/compiled/Epilogue/Seliph_JuliaDead_WithLover.dialogue.txt" ; 9DCB0F
      dialogueEpilogue_Seliph_JuliaAlive .include "text/dialogue/compiled/Epilogue/Seliph_JuliaAlive.dialogue.txt" ; 9DCB1F
      dialogueEpilogue_Seliph_JuliaAlive_WithLover .include "text/dialogue/compiled/Epilogue/Seliph_JuliaAlive_WithLover.dialogue.txt" ; 9DCB39
      dialogueEpilogue_Piece_Seliph_Start .include "text/dialogue/compiled/Epilogue/Piece_Seliph_Start.dialogue.txt" ; 9DCB49
      dialogueEpilogue_Piece_Seliph_JuliaDead .include "text/dialogue/compiled/Epilogue/Piece_Seliph_JuliaDead.dialogue.txt" ; 9DCCF4
      dialogueEpilogue_Piece_Seliph_JuliaDead_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Seliph_JuliaDead_WithLover_Unused.dialogue.txt" ; 9DCE93
      dialogueEpilogue_Piece_Seliph_JuliaAlive .include "text/dialogue/compiled/Epilogue/Piece_Seliph_JuliaAlive.dialogue.txt" ; 9DCF22
      dialogueEpilogue_Piece_Seliph_JuliaAlive_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Seliph_JuliaAlive_WithLover_Unused.dialogue.txt" ; 9DD054
      dialogueEpilogue_BelhallaEnd .include "text/dialogue/compiled/Epilogue/BelhallaEnd.dialogue.txt" ; 9DD0F8
      dialogueEpilogue_Shannan .include "text/dialogue/compiled/Epilogue/Shannan.dialogue.txt" ; 9DD14D
      dialogueEpilogue_Shannan_WithLover .include "text/dialogue/compiled/Epilogue/Shannan_WithLover.dialogue.txt" ; 9DD158
      dialogueEpilogue_Piece_Shannan_Start .include "text/dialogue/compiled/Epilogue/Piece_Shannan_Start.dialogue.txt" ; 9DD168
      dialogueEpilogue_Piece_Shannan_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Shannan_WithLover_Unused.dialogue.txt" ; 9DD2F5
      dialogueEpilogue_Piece_Shannan_End .include "text/dialogue/compiled/Epilogue/Piece_Shannan_End.dialogue.txt" ; 9DD400
      dialogueEpilogue_Scathach_ShannanDead .include "text/dialogue/compiled/Epilogue/Scathach_ShannanDead.dialogue.txt" ; 9DD462
      dialogueEpilogue_Scathach_ShannanDead_WithLover .include "text/dialogue/compiled/Epilogue/Scathach_ShannanDead_WithLover.dialogue.txt" ; 9DD468
      dialogueEpilogue_Scathach_ShannanAlive .include "text/dialogue/compiled/Epilogue/Scathach_ShannanAlive.dialogue.txt" ; 9DD473
      dialogueEpilogue_Scathach_ShannanAlive_WithLover .include "text/dialogue/compiled/Epilogue/Scathach_ShannanAlive_WithLover.dialogue.txt" ; 9DD479
      dialogueEpilogue_Piece_Scathach_ShannanDead .include "text/dialogue/compiled/Epilogue/Piece_Scathach_ShannanDead.dialogue.txt" ; 9DD484
      dialogueEpilogue_Piece_Scathach_ShannanDead_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Scathach_ShannanDead_WithLover_Unused.dialogue.txt" ; 9DD538
      dialogueEpilogue_Piece_Scathach_ShannanAlive .include "text/dialogue/compiled/Epilogue/Piece_Scathach_ShannanAlive.dialogue.txt" ; 9DD5FF
      dialogueEpilogue_Piece_Scathach_ShannanAlive_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Scathach_ShannanAlive_WithLover_Unused.dialogue.txt" ; 9DD6BB
      dialogueEpilogue_Dalvin_ShannanDead .include "text/dialogue/compiled/Epilogue/Dalvin_ShannanDead.dialogue.txt" ; 9DD789
      dialogueEpilogue_Dalvin_ShannanDead_WithLover .include "text/dialogue/compiled/Epilogue/Dalvin_ShannanDead_WithLover.dialogue.txt" ; 9DD78F
      dialogueEpilogue_Dalvin_ShannanAlive .include "text/dialogue/compiled/Epilogue/Dalvin_ShannanAlive.dialogue.txt" ; 9DD79A
      dialogueEpilogue_Dalvin_ShannanAlive_WithLover .include "text/dialogue/compiled/Epilogue/Dalvin_ShannanAlive_WithLover.dialogue.txt" ; 9DD7A0
      dialogueEpilogue_Piece_Dalvin_ShannanDead .include "text/dialogue/compiled/Epilogue/Piece_Dalvin_ShannanDead.dialogue.txt" ; 9DD7AB
      dialogueEpilogue_Piece_Dalvin_ShannanAlive .include "text/dialogue/compiled/Epilogue/Piece_Dalvin_ShannanAlive.dialogue.txt" ; 9DD87E
      dialogueEpilogue_Larcei_ShannanDead .include "text/dialogue/compiled/Epilogue/Larcei_ShannanDead.dialogue.txt" ; 9DD92B
      dialogueEpilogue_CreidneLarcei_LoverDead .include "text/dialogue/compiled/Epilogue/CreidneLarcei_LoverDead.dialogue.txt" ; 9DD9FC
      dialogueEpilogue_Larcei_ShannanAlive_ScathachDead .include "text/dialogue/compiled/Epilogue/Larcei_ShannanAlive_ScathachDead.dialogue.txt" ; 9DDA8C
      dialogueEpilogue_CreidneLarcei_ShannanAlive_BrotherAlive .include "text/dialogue/compiled/Epilogue/CreidneLarcei_ShannanAlive_BrotherAlive.dialogue.txt" ; 9DDB14
      dialogueEpilogue_Piece_CreidneLarcei_End .include "text/dialogue/compiled/Epilogue/Piece_CreidneLarcei_End.dialogue.txt" ; 9DDB49
      dialogueEpilogue_Creidne_LoverDead .include "text/dialogue/compiled/Epilogue/Creidne_LoverDead.dialogue.txt" ; 9DDB77
      dialogueEpilogue_Creidne_ShannanAlive_DalvinDead .include "text/dialogue/compiled/Epilogue/Creidne_ShannanAlive_DalvinDead.dialogue.txt" ; 9DDB7D
      dialogueEpilogue_Creidne_ShannanAlive_DalvinAlive .include "text/dialogue/compiled/Epilogue/Creidne_ShannanAlive_DalvinAlive.dialogue.txt" ; 9DDC0D
      dialogueEpilogue_Deimne_MuirneDead .include "text/dialogue/compiled/Epilogue/Deimne_MuirneDead.dialogue.txt" ; 9DDC13
      dialogueEpilogue_Deimne_MuirneDead_WithLover .include "text/dialogue/compiled/Epilogue/Deimne_MuirneDead_WithLover.dialogue.txt" ; 9DDC19
      dialogueEpilogue_Deimne_MuirneAlive .include "text/dialogue/compiled/Epilogue/Deimne_MuirneAlive.dialogue.txt" ; 9DDC24
      dialogueEpilogue_Deimne_MuirneAlive_WithLover .include "text/dialogue/compiled/Epilogue/Deimne_MuirneAlive_WithLover.dialogue.txt" ; 9DDC2A
      dialogueEpilogue_Piece_Deimne_MuirneDead .include "text/dialogue/compiled/Epilogue/Piece_Deimne_MuirneDead.dialogue.txt" ; 9DDC35
      dialogueEpilogue_Piece_Deimne_MuirneDead_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Deimne_MuirneDead_WithLover_Unused.dialogue.txt" ; 9DDCFF
      dialogueEpilogue_Piece_Deimne_MuirneAlive .include "text/dialogue/compiled/Epilogue/Piece_Deimne_MuirneAlive.dialogue.txt" ; 9DDDBA
      dialogueEpilogue_Piece_Deimne_MuirneAlive_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Deimne_MuirneAlive_WithLover_Unused.dialogue.txt" ; 9DDE3F
      dialogueEpilogue_Muirne_LoverDead .include "text/dialogue/compiled/Epilogue/Muirne_LoverDead.dialogue.txt" ; 9DDEB7
      dialogueEpilogue_Muirne_DeimneDead .include "text/dialogue/compiled/Epilogue/Muirne_DeimneDead.dialogue.txt" ; 9DDF52
      dialogueEpilogue_Muirne_DeimneAlive .include "text/dialogue/compiled/Epilogue/Muirne_DeimneAlive.dialogue.txt" ; 9DDFD3

      dialogueEpilogue_IsaachEnd_Multiple .include "text/dialogue/compiled/Epilogue/IsaachEnd_Multiple.dialogue.txt" ; 9DE067
      dialogueEpilogue_IsaachEnd_Solo .include "text/dialogue/compiled/Epilogue/IsaachEnd_Solo.dialogue.txt" ; 9DE07E
      dialogueEpilogue_Piece_IsaachEnd_Start .include "text/dialogue/compiled/Epilogue/Piece_IsaachEnd_Start.dialogue.txt" ; 9DE089
      dialogueEpilogue_Piece_IsaachEnd_End .include "text/dialogue/compiled/Epilogue/Piece_IsaachEnd_End.dialogue.txt" ; 9DE0A4

      dialogueEpilogue_Piece_Region_Start .include "text/dialogue/compiled/Epilogue/Piece_Region_Start.dialogue.txt" ; 9DE0B3

      dialogueEpilogue_Leif_AltenaDead .include "text/dialogue/compiled/Epilogue/Leif_AltenaDead.dialogue.txt" ; 9DE0BB
      dialogueEpilogue_Leif_AltenaDead_WithLover .include "text/dialogue/compiled/Epilogue/Leif_AltenaDead_WithLover.dialogue.txt" ; 9DE0E4
      dialogueEpilogue_Leif_AltenaAlive .include "text/dialogue/compiled/Epilogue/Leif_AltenaAlive.dialogue.txt" ; 9DE112
      dialogueEpilogue_Leif_AltenaAlive_WithLover .include "text/dialogue/compiled/Epilogue/Leif_AltenaAlive_WithLover.dialogue.txt" ; 9DE138
      dialogueEpilogue_Piece_Leif_Start .include "text/dialogue/compiled/Epilogue/Piece_Leif_Start.dialogue.txt" ; 9DE163
      dialogueEpilogue_Piece_Leif_End .include "text/dialogue/compiled/Epilogue/Piece_Leif_End.dialogue.txt" ; 9DE1C5
      dialogueEpilogue_Piece_Leif_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Leif_WithLover_Unused.dialogue.txt" ; 9DE2C5
      dialogueEpilogue_Altena_LeifDead_ArionDead .include "text/dialogue/compiled/Epilogue/Altena_LeifDead_ArionDead.dialogue.txt" ; 9DE34F
      dialogueEpilogue_Altena_LeifDead_ArionAlive .include "text/dialogue/compiled/Epilogue/Altena_LeifDead_ArionAlive.dialogue.txt" ; 9DE386
      dialogueEpilogue_Altena_LeifAlive_ArionDead .include "text/dialogue/compiled/Epilogue/Altena_LeifAlive_ArionDead.dialogue.txt" ; 9DE391
      dialogueEpilogue_Altena_LeifAlive_ArionAlive .include "text/dialogue/compiled/Epilogue/Altena_LeifAlive_ArionAlive.dialogue.txt" ; 9DE3EE
      dialogueEpilogue_Piece_Altena_LeifDead .include "text/dialogue/compiled/Epilogue/Piece_Altena_LeifDead.dialogue.txt" ; 9DE3F9
      dialogueEpilogue_Piece_Altena_ArionAlive .include "text/dialogue/compiled/Epilogue/Piece_Altena_ArionAlive.dialogue.txt" ; 9DE4FF
      dialogueEpilogue_Piece_Altena_LeifAlive .include "text/dialogue/compiled/Epilogue/Piece_Altena_LeifAlive.dialogue.txt" ; 9DE547
      dialogueEpilogue_Finn_LeifDead .include "text/dialogue/compiled/Epilogue/Finn_LeifDead.dialogue.txt" ; 9DE5D5
      dialogueEpilogue_Finn_LeifAlive .include "text/dialogue/compiled/Epilogue/Finn_LeifAlive.dialogue.txt" ; 9DE6D0
      dialogueEpilogue_Piece_Finn .include "text/dialogue/compiled/Epilogue/Piece_Finn.dialogue.txt" ; 9DE786
      dialogueEpilogue_Hannibal_CharlotDead .include "text/dialogue/compiled/Epilogue/Hannibal_CharlotDead.dialogue.txt" ; 9DE812
      dialogueEpilogue_Hannibal_CharlotAlive .include "text/dialogue/compiled/Epilogue/Hannibal_CharlotAlive.dialogue.txt" ; 9DE823
      dialogueEpilogue_Hannibal_CoirpreDead .include "text/dialogue/compiled/Epilogue/Hannibal_CoirpreDead.dialogue.txt" ; 9DE82E
      dialogueEpilogue_Hannibal_CoirpreAlive .include "text/dialogue/compiled/Epilogue/Hannibal_CoirpreAlive.dialogue.txt" ; 9DE83E
      dialogueEpilogue_Piece_Hannibal_Start .include "text/dialogue/compiled/Epilogue/Piece_Hannibal_Start.dialogue.txt" ; 9DE849
      dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead .include "text/dialogue/compiled/Epilogue/Piece_Hannibal_CharlotCoirpreDead.dialogue.txt" ; 9DE897
      dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive .include "text/dialogue/compiled/Epilogue/Piece_Hannibal_CharlotCoirpreAlive.dialogue.txt" ; 9DE8F8
      dialogueEpilogue_CharlotCoirpre_HannibalDead .include "text/dialogue/compiled/Epilogue/CharlotCoirpre_HannibalDead.dialogue.txt" ; 9DE960
      dialogueEpilogue_CharlotCoirpre_HannibalDead_WithLover .include "text/dialogue/compiled/Epilogue/CharlotCoirpre_HannibalDead_WithLover.dialogue.txt" ; 9DE966
      dialogueEpilogue_CharlotCoirpre_HannibalAlive .include "text/dialogue/compiled/Epilogue/CharlotCoirpre_HannibalAlive.dialogue.txt" ; 9DE971
      dialogueEpilogue_CharlotCoirpre_HannibalAlive_WithLover .include "text/dialogue/compiled/Epilogue/CharlotCoirpre_HannibalAlive_WithLover.dialogue.txt" ; 9DE977
      dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead .include "text/dialogue/compiled/Epilogue/Piece_CharlotCoirpre_HannibalDead.dialogue.txt" ; 9DE982
      dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive .include "text/dialogue/compiled/Epilogue/Piece_CharlotCoirpre_HannibalAlive.dialogue.txt" ; 9DEA83
      dialogueEpilogue_Asaello_DaisyDead .include "text/dialogue/compiled/Epilogue/Asaello_DaisyDead.dialogue.txt" ; 9DEB28
      dialogueEpilogue_Asaello_DaisyDead_WithLover .include "text/dialogue/compiled/Epilogue/Asaello_DaisyDead_WithLover.dialogue.txt" ; 9DEB2E
      dialogueEpilogue_Asaello_DaisyAlive .include "text/dialogue/compiled/Epilogue/Asaello_DaisyAlive.dialogue.txt" ; 9DEB39
      dialogueEpilogue_Asaello_DaisyAlive_WithLover .include "text/dialogue/compiled/Epilogue/Asaello_DaisyAlive_WithLover.dialogue.txt" ; 9DEB3F
      dialogueEpilogue_Piece_Asaello_Start .include "text/dialogue/compiled/Epilogue/Piece_Asaello_Start.dialogue.txt" ; 9DEB4A
      dialogueEpilogue_Piece_Asaello_DaisyDead .include "text/dialogue/compiled/Epilogue/Piece_Asaello_DaisyDead.dialogue.txt" ; 9DEBCE
      dialogueEpilogue_Piece_Asaello_DaisyDead_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Asaello_DaisyDead_WithLover_Unused.dialogue.txt" ; 9DEC4F
      dialogueEpilogue_Piece_Asaello_DaisyAlive .include "text/dialogue/compiled/Epilogue/Piece_Asaello_DaisyAlive.dialogue.txt" ; 9DEC7D
      dialogueEpilogue_Daisy_LoverDead .include "text/dialogue/compiled/Epilogue/Daisy_LoverDead.dialogue.txt" ; 9DECDB
      dialogueEpilogue_Daisy_AsaelloDead .include "text/dialogue/compiled/Epilogue/Daisy_AsaelloDead.dialogue.txt" ; 9DECE1
      dialogueEpilogue_Daisy_AsaelloAlive .include "text/dialogue/compiled/Epilogue/Daisy_AsaelloAlive.dialogue.txt" ; 9DED32
      dialogueEpilogue_Piece_DaisyPatty_LoverDead .include "text/dialogue/compiled/Epilogue/Piece_DaisyPatty_LoverDead.dialogue.txt" ; 9DED84
      dialogueEpilogue_Piece_Daisy_End .include "text/dialogue/compiled/Epilogue/Piece_Daisy_End.dialogue.txt" ; 9DEEAB

      dialogueEpilogue_NewThraciaEnd_Multiple .include "text/dialogue/compiled/Epilogue/NewThraciaEnd_Multiple.dialogue.txt" ; 9DEF37
      dialogueEpilogue_NewThraciaEnd_Solo .include "text/dialogue/compiled/Epilogue/NewThraciaEnd_Solo.dialogue.txt" ; 9DEF6E
      dialogueEpilogue_Piece_NewThraciaEnd_End .include "text/dialogue/compiled/Epilogue/Piece_NewThraciaEnd_End.dialogue.txt" ; 9DEF8F

      dialogueEpilogueLover_Seliph_JuliaDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Seliph_JuliaDead_Peppy.dialogue.txt" ; 9DEFB6
      dialogueEpilogueLover_Seliph_JuliaDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_Seliph_JuliaDead_Noble.dialogue.txt" ; 9DF042
      dialogueEpilogueLover_Seliph_JuliaAlive_All .include "text/dialogue/compiled/Epilogue/Lover_Seliph_JuliaAlive_All.dialogue.txt" ; 9DF0D0
      dialogueEpilogueLover_Shannan_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Shannan_Peppy.dialogue.txt" ; 9DF173
      dialogueEpilogueLover_Shannan_Noble .include "text/dialogue/compiled/Epilogue/Lover_Shannan_Noble.dialogue.txt" ; 9DF27E
      dialogueEpilogueLover_DalvinScathach_ShannanDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_DalvinScathach_ShannanDead_Peppy.dialogue.txt" ; 9DF38D
      dialogueEpilogueLover_DalvinScathach_ShannanDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_DalvinScathach_ShannanDead_Noble.dialogue.txt" ; 9DF448
      dialogueEpilogueLover_DalvinScathach_ShannanDead_JeanneNanna .include "text/dialogue/compiled/Epilogue/Lover_DalvinScathach_ShannanDead_JeanneNanna.dialogue.txt" ; 9DF4FF
      dialogueEpilogueLover_DalvinScathach_ShannanAlive_All .include "text/dialogue/compiled/Epilogue/Lover_DalvinScathach_ShannanAlive_All.dialogue.txt" ; 9DF5B7
      dialogueEpilogueLover_DalvinScathach_ShannanAlive_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_DalvinScathach_ShannanAlive_MuirneLana.dialogue.txt" ; 9DF685
      dialogueEpilogueLover_Deimne_MuirneDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneDead_Peppy.dialogue.txt" ; 9DF737
      dialogueEpilogueLover_Deimne_MuirneDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneDead_Noble.dialogue.txt" ; 9DF7EA
      dialogueEpilogueLover_Deimne_MuirneDead_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneDead_CreidneLarcei.dialogue.txt" ; 9DF89F
      dialogueEpilogueLover_Deimne_MuirneAlive_All .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneAlive_All.dialogue.txt" ; 9DF966
      dialogueEpilogueLover_Deimne_MuirneAlive_LindaTine .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneAlive_LindaTine.dialogue.txt" ; 9DF9FC
      dialogueEpilogueLover_Deimne_MuirneAlive_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Deimne_MuirneAlive_CreidneLarcei.dialogue.txt" ; 9DFA95
      dialogueEpilogueLover_Leif_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Leif_Peppy.dialogue.txt" ; 9DFB4E
      dialogueEpilogueLover_Leif_AltenaDead_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Leif_AltenaDead_CreidneLarcei.dialogue.txt" ; 9DFBE3
      dialogueEpilogueLover_Leif_AltenaAlive_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Leif_AltenaAlive_CreidneLarcei.dialogue.txt" ; 9DFC84
      dialogueEpilogueLover_Leif_Noble .include "text/dialogue/compiled/Epilogue/Lover_Leif_Noble.dialogue.txt" ; 9DFD1A
      dialogueEpilogueLover_CharlotCoirpre_HannibalDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalDead_Peppy.dialogue.txt" ; 9DFDA4
      dialogueEpilogueLover_CharlotCoirpre_HannibalDead_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalDead_CreidneLarcei.dialogue.txt" ; 9DFE4A
      dialogueEpilogueLover_CharlotCoirpre_HannibalDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalDead_Noble.dialogue.txt" ; 9DFED4

      .dsection ModBank9DSection ; for mods: mod/mod.asm

      #END_BANK $9D

    .here

    ; Compressed streams: generated from gfx/build/DE6230/DE6230.streams by build.sh.
    .include "gfx/build/DE6230/Layout.asm"

    * = $1E0000
    .logical $DE0000

      .dsection WindowPaletteDE0000Section

      g4bppWeaponTypeIcons .binary "gfx/ui/WeaponTypeIcons.4bpp" ; DE0200

      g4bppStatusScreenHolyBloodIcons .binary "gfx/ui/StatusScreenHolyBloodIcons.4bpp" ; DE0A00

      gGenealogyWheelTilemap .binary "gfx/build/ui/tilemaps/GenealogyWheelTilemap.bin" ; DE1600

      gStatusScreenTilemap3 .binary "gfx/build/ui/tilemaps/StatusScreenTilemap3.bin" ; DE1A40

      gGenealogyWheelLoptousTilemap .binary "gfx/build/ui/tilemaps/GenealogyWheelLoptousTilemap.bin" ; DE1E80

      gUnitWindowListTilemap .binary "gfx/build/ui/tilemaps/UnitWindowListTilemap.bin" ; DE22C0

      gUnitWindowPage1Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage1Tilemap.bin" ; DE2480

      gUnitWindowPage2Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage2Tilemap.bin" ; DE25C0

      gUnitWindowPage3Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage3Tilemap.bin" ; DE2700

      gUnitWindowPage4Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage4Tilemap.bin" ; DE2840

      gUnitWindowPage5Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage5Tilemap.bin" ; DE2980

      .dsection WindowPaletteDE2AC0Section

      g4bppDialogueBoxFrames .binary "gfx/ui/DialogueBoxFrames.4bpp" ; DE2CC0

      g4bppSkillIcons .binary "gfx/ui/SkillIcons.4bpp" ; DE34C0

      g4bppCursorSprites .binary "gfx/ui/CursorSprites.4bpp" ; DE40C0

      g4bppMenuCursorSprites .binary "gfx/ui/MenuCursorSprites.4bpp" ; DE44C0

      g2bppMenuLabels .binary "gfx/ui/MenuLabels.2bpp" ; DE48C0

      gUnitWindowPage0Tilemap .binary "gfx/build/ui/tilemaps/UnitWindowPage0Tilemap.bin" ; DE60C0

      .dsection DataDE6200Section

    .here

    * = $1E8000
    .logical $9E8000

      .dsection ASMCStartDemoMapBattleSection

      .dsection StartMapBattleAnimationSection

      .dsection Unreferenced9E8035Section

      .dsection GetMapBattleFacingSection

      .dsection MapBattleFacingOffsetsSection

      .dsection GetMapBattleFacingByAngleSection

      .dsection SetMapMagicFlagsSection

      .dsection MapMagicEdgeMarginsSection

      .dsection GetVisibleMapTileBoundsSection

      .dsection MapBattleSetRoundSpriteScriptsSection

      .dsection GetMapBattleRoundScriptsSection

      .dsection InitMapBattleCombatantsSection

      .dsection GetMapBattleClassSpriteSection

      .dsection MapBattleFemaleClassSpritesSection

      .dsection GetMagicSwordMapEffectSection

      .dsection MagicSwordMapEffectItemsSection
      .dsection StatusSwordMapEffectItemsSection

      .dsection SelectMapBattleAttackerSpriteSection

      .dsection SelectMapBattleDefenderSpriteSection

      .dsection MapBattleSpriteBufferOffsetsSection

      .dsection MapBattleQueueSpriteDataSection

      .dsection InitMapBattleSpriteInfosSection

      .dsection MapBattleSpriteInfoTemplateSection

      .dsection QueueMapBattleSpriteGraphicsBodySection

      .dsection CreateMapBattleAttackerSpritesSection

      .dsection GetMapBattleUnitScreenPositionSection

      .dsection UploadMapBattleSideTilesSection

      .dsection MapBattleWeaponIconsSection
      .dsection MapBattleWeaponIconColorsSection

      .dsection MapBattleEndRoundScriptsSection

      .dsection MapBattleEndedRoundScriptTemplateSection

      .dsection EndMapBattleRestoreMapSection

      .dsection MapBattleRecoilOffsetsSection
      .dsection MapBattleNoDamageRecoilOffsetsSection

      .dsection MapBattleWhitenStruckSideSection

      .dsection MapBattleSelectActiveUnitIfIdleSection

      .dsection MapBattleStartLevelUpBannerSection

      .dsection LevelUpBannerXOffsetsSection
      .dsection LevelUpBannerYOffsetsSection
      .dsection LevelUpBannerSpacingSection
      .dsection LevelUpBannerTilesSection

      .dsection GetMapBattleShiftYOffsetSection

      .dsection MapBattleStatGainOrderSection

      .dsection LoadStatGainGraphicsSection

      .dsection StatGainYOffsetsSection
      .dsection StatGainNameTilesSection

      .dsection DrawStatGainPlusSection

      .dsection ObtainedItemTextSection

      .dsection ShowWeaponBrokeTextSection

      .dsection WeaponBrokeTextSection

      .dsection ShowObtainedGoldTextSection

      .dsection ObtainedGoldTextSection

      .dsection ShowGoldStolenTextSection

      .dsection GoldStolenTextSection

      .dsection ShowGoldAmountTextSection

      .dsection UploadMapBattleShadowTilesSection

      .dsection StartVillageRaidAnimationSection

      .dsection ProcScript9E9A43Section

      .dsection ProcVillageRaidInitSection

      .dsection VillageRaidFireTileOffsetsSection

      .dsection ProcVillageRaidWaitRoundStartSection

      .dsection ProcVillageRaidRunRoundSection

      .dsection ProcScript9E9BE1Section

      .dsection VillageRaidStartFireEffectSection

      .dsection Unreferenced9E9C94Section

      .dsection ProcVillageRaidQueueGraphicsSection

      .dsection MapActionQueueEffectGraphicsSection

      .dsection MapActionUploadEffectGraphicsSection

      .dsection MapActionEffectOAMPaletteSection

      .dsection ProcVillageRaidQueueSpriteDataSection

      .dsection VillageRaidCreateFireSpriteSection

      .dsection Unreferenced9E9ECFSection

      .dsection EndVillageRaidSpritesSection

      .dsection MapBattleDefeatBlinkTimesSection

      .dsection MapBattleStartBattleQuoteSection

      .dsection FreeMapBattleSpritesSection

      .dsection MapBattleNextRoundSection

      .dsection ProcScript9EA334Section

      .dsection ProcMapBattleBallistaBoltInitSection

      .dsection ProcScript9EA404Section

      .dsection CreateBallistaBoltSpriteSection

      .dsection BallistaBoltTileBasesSection
      .dsection BallistaBoltXOffsetsSection
      .dsection StepBallistaBoltSection

      .dsection SetBallistaBoltVelocitySection

      .dsection MapBattleCameraMarginsSection

      .dsection CheckMapMagicEffectsMoveCameraSection

      .dsection MapMagicEffectMovesCameraSection

      .dsection MapBattleMoveCameraSection

      .dsection MapBattleSkillPaletteEffectSection

      .dsection MapBattleSkillColorsSection

      .dsection MapBattleEndSkillEffectSection

      .dsection MapMagicEffectNoHPChangeSection

      .dsection CheckSideHasRoundSection

      .dsection SetMapMagicFlagsFromBit7Section

      .dsection StartMapActionRewardsSection

      .dsection ProcMapActionRewardsCodeSection

      .dsection ProcMapActionRewardsRestoreGraphicsSection

      .dsection ProcMapActionRewardsEndSection

      .dsection MapBattleOffsetShiftedSpritesSection

      .dsection MapBattleShiftSlideOutSection

      .dsection MapBattleSlideShiftedUnitBackSection

      .dsection MapBattleShiftSlideBackSection

      .dsection MapBattleStartWarpArrivalSection

      .dsection ProcScript9EAF98Section

      .dsection ProcMapBattleWarpArrivalInitSection

      .dsection ProcScript9EAFF8Section

      .dsection MapBattleCheckWarpDestinationShownSection

      .dsection MapBattleDefeatCrySoundsSection

      .dsection GetDefeatedUnitVoiceSection

      .dsection MapBattleChildCrySoundsSection

      .dsection MapBattlePlayHitSoundSection

      .dsection PlayMapBattleHitSFXSection

      .dsection MapBattlePlaySound48Section

      .dsection Unreferenced9EB3C8Section

      .dsection MapBattlePlaySound32Section

      .dsection PlayGoldObtainedJingleSection

      .dsection GetSoundPanFromXPixelSection

      .dsection MapBattleSideGraphicsOffsetsSection
      .dsection MapBattleWeaponTypeTileOffsetsSection
      .dsection MapBattleSideFrameVRAMSection
      .dsection MapBattleSideTileVRAMSection
      .dsection MapBattleSpriteDMATableSection

      .dsection BattleMapSpriteDataSection

      .dsection ProcMapBattleSection

      .dsection ProcMapBattleLoadCombatantsSection

      .dsection MapBattleWaitDecompressionSection

      .dsection ProcMapBattleQueueSpriteDataSection

      .dsection MapBattleWaitRoundStartSection

      .dsection MapBattleReadNextRoundEntrySection

      .dsection MapBattleOpenExperienceWindowSection

      .dsection MapBattleEndSetCameraSection

      .dsection QueueMapMagicBackgroundAllSection

      .dsection MapBattleReloadIconsSection

      .dsection ProcScript9ECAD2Section

      .dsection MapBattleCheckExperienceSection

      .dsection ProcScript9ECEDDSection

      .dsection ProcMapExperienceWindowEffectInitSection

      .dsection MapExperienceWindowEffectItemsSection

      .dsection ProcMapExperienceWindowEffectIdleSection

      .dsection ProcScript9ECF7BSection

      .dsection ProcMapExperienceWindowEffectTriggerMagicSection

      .dsection Unreferenced9ED006Section

      .dsection StartReturnHomeAnimationSection

      .dsection ProcReturnHomeSection

      .dsection ProcWaitMapMagicStartCycleSection

      .dsection ProcReturnHomeCodeSection

      .dsection ProcReturnHomeQueueGraphicsSection

      .dsection ProcReturnHomeQueueSpriteDataSection

      .dsection ReturnHomeStartMagicRoundSection

      .dsection EndReturnHomeSpritesSection

      .dsection ReturnHomeCopySpriteSlotsToDefenderSection

      .dsection Unreferenced9ED412Section

      .dsection StartHolyWeaponShineSection

      .dsection ProcHolyWeaponShineInitSection

      .dsection Unreferenced9ED528Section

      .dsection ProcHolyWeaponShineIdleSection

      .dsection ProcHolyWeaponShineQueueGraphicsSection

      .dsection ProcHolyWeaponShineQueueSpriteDataSection

      .dsection HolyWeaponShineClearRoundStateSection

      .dsection Unreferenced9ED72ASection

      .dsection MapBattleStartPaviseSection

      .dsection ProcScript9ED78BSection

      .dsection ProcMapBattlePaviseInitSection

      .dsection ProcScript9ED79FSection

      .dsection MapBattleLoadPaviseGraphicsSection

      .dsection MapBattlePaviseColorsSection

      .dsection MapBattleShowPaviseSection

      .dsection Data9ED900Section

      .dsection StartGiveGoldAnimationSection

      .dsection ProcScript9EDAF6Section

      .dsection ProcGiveGoldInitSection

      .dsection ProcScript9EDC15Section

      .dsection ProcGiveGoldQueueSpriteDataSection

      .dsection GiveGoldCoinOAMPaletteSection

      .dsection GiveGoldCreateCoinSpriteSection

      .dsection Data9EDE89Section

      .dsection StartScriptedCritEffectSection

      .dsection ProcScript9EDF8ESection

      .dsection ProcScriptedCritStartInitSection

      .dsection ScriptedCritStartWaitEffectSection

      .dsection ProcScript9EE011Section

      .dsection ScriptedCritStartBattleSection

      .dsection CreateScriptedCritEffectSection

      .dsection ProcScript9EE03CSection

      .dsection ProcScriptedCritEffectInitSection

      .dsection ProcScript9EE092Section

      .dsection DecompressScriptedCritSpritesSection

      .dsection MapBattleScriptedCritSpritesSection

      .dsection UploadScriptedCritSpritesSection

      .dsection ScriptedCritSaveColorsSection

      .dsection ScriptedCritEffectProcsSection

      .dsection ScriptedCritWaitTypeEffectSection

      .dsection StartEventBerserkMagicEffectSection

      .dsection ProcScript9EECA4Section

      .dsection ProcEventBerserkMagicEffectInitSection

      .dsection ProcScript9EED31Section

      .dsection SetEventBerserkMagicStartSection

      .dsection SetUpDemoBattleASection

      .dsection StartSoloMapBattleAnimationSection

      .dsection MapBattleSignalEventMarkerSection

      .dsection StartWarpAwayAnimationNoUnitSection

      .dsection StartWarpAwayAnimationSection

      .dsection StartWarpInAnimationSection

      .dsection ProcWarpInSection

      .dsection ProcWarpInCodeSection

      .dsection WaitWarpDecompressionAndTimerSection

      .dsection WaitMapAnimationSignalBit2Section

      .dsection StartBelhallaMagesAttackSection
      .dsection BelhallaMagesAttackSection

      .dsection ClearBelhallaMagesProcBit4Section

      .dsection SpawnNextBelhallaAttackingMageSection

      .dsection BelhallaAttackingMagePositionsSection

      .dsection BelhallaAttackingMageDirectionsSection

      .dsection ProcBelhallaAttackingMageInitSection

      .dsection ProcBelhallaAttackingMageCycle2Section

      .dsection ProcBelhallaAttackingMageCodeSection

      .dsection FillScriptedUnitMapActionSection

      .dsection GrayOutBelhallaBlastUnitsSection

      .dsection ModBank9ESection ; for mods: mod/mod.asm

      #END_BANK $9E

    .here

    ; Compressed streams: generated from gfx/build/DF0000/DF0000.streams by build.sh.
    .include "gfx/build/DF0000/Layout.asm"

    * = $1F8000
    .logical $9F8000

      .dsection Bank9FBuildStampSection

      .dsection StartMapMagicEffectSection

      .dsection ProcScript9F805DSection

      .dsection ProcMapMagicEffectCycleSection

      .dsection MapBattleMagicBackgroundsSection

      .dsection PlayMapMagicSoundSection

      .dsection SetMapMagicCasterFacingSection

      .dsection CreateMapMagicProcSection

      .dsection EndMapMagicEffectSection

      .dsection CreateMapMagicActiveSpriteInlineSection

      .dsection SetMapMagicWindowLinesSection

      .dsection SetMapMagicLayerBlendingSection

      .dsection SaveMapMagicScreenRegistersSection

      .dsection CheckMapMagicDecompressionDoneSection

      .dsection LoadMapMagicSpritesSection

      .dsection MapBattleMagicSpritesSection

      .dsection MapBattleMagicPalettes9F8800Section

      .dsection MapMagicSpritePalette9F88C0UnusedSection

      .dsection SelectMapMagicEffectForRoundSection

      .dsection QueueMapMagicDMAListSection

      .dsection MoveActiveSpriteByVelocitySection

      .dsection GetVectorAngleSection

      .dsection VectorAngleOctant0Section

      .dsection MultiplyByNegSinSection
      .dsection MapMagicSineTableSection
      .dsection CopyRAMColorsToPaletteBufferSection

      .dsection SavePaletteBufferColorsToRAMSection

      .dsection DarkenBGPaletteRangeSection

      .dsection FadePaletteToColorsSection

      .dsection FadePaletteToBlackSection

      .dsection FadeFromToColorByStepSection

      .dsection DarkenSNESColorSection

      .dsection DarkenMapMagicColorsSection

      .dsection RestoreMapMagicColorsSection

      .dsection SaveMapMagicColorsSection

      .dsection StartMapMagicVillageFireSection

      .dsection ProcMapMagicVillageFireSection

      .dsection MapMagicVillageFireInitSection

      .dsection MapMagicVillageFireWaitSection

      .dsection MapMagicFireProcInitSection

      .dsection MapMagicFireWaitHitSection

      .dsection MapMagicVillageFireSpawnEffectsSection

      .dsection MapMagicFireSpriteInfoSection

      .dsection MapMagicFireSpriteDummyInitSection

      .dsection MapMagicFireballSpriteSignalElfireSection

      .dsection MapMagicFireStepPaletteAnimSection

      .dsection StartMapMagicHealSection

      .dsection StartMapMagicMendSection

      .dsection StartMapMagicRecoverSection

      .dsection StartMapMagicPhysicSection

      .dsection MapMagicHealingInitBlendingAndHDMASection

      .dsection MapMagicHealingInitSection

      .dsection ProcMapMagicFortifySection

      .dsection MapMagicHealingStepPaletteAnimSection

      .dsection HDMAMapMagicNoOp1Section

      .dsection HDMAMapMagicSetOffsetType1Section

      .dsection HDMAMapMagicSetOffsetType2Section

      .dsection HDMAMapMagicSetOffsetType3Section

      .dsection HDMAMapMagicSetOffsetType4Section

      .dsection HDMAMapMagicCenterOnTargetInitSection

      .dsection HDMAMapMagicWaveInitSection

      .dsection HDMAMapMagicBuildWaveMed1Section

      .dsection MapMagicBuildForsetiWindowHDMASection

      .dsection MapMagicCalcStaffCircleRowSection

      .dsection MapMagicBuildCircleWindowHDMASection

      .dsection ProcMapMagicEffectInitSection

      .dsection MapMagicUnusedStubSection

      .dsection ProcScript9FEBA9Section

      .dsection MapMagicClearWindowBuffersSection

      .dsection MapMagicAuraWindowInitSection

      .dsection MapMagicCircleWindowInitSection

      .dsection MapMagicMjolnirWindowCycleSection

      .dsection MapMagicFireWindowCycleSection

      .dsection MapMagicStaffWindowInitSection

      .dsection MapMagicStaffWindowWaitGrowSection

      .dsection MapMagicForsetiWindowCycleSection

      .dsection MapMagicAuraDrawMaskSection

      .dsection MapMagicAuraDrawMaskRowsSection

      .dsection MapMagicGetOctantAngleSection

      .dsection MapMagicDivideAngleOctantJumpTableSection

      .dsection MapMagicAngleOctant0Section

      .dsection MapMagicAngleOctant4Section
      .dsection MapMagicAngleOctant5Section
      .dsection MapMagicAngleOctant6Section
      .dsection MapMagicAngleOctant7Section

      .dsection StartMapMagicCutsceneSeqSection

      .dsection ProcMapMagicCutsceneSeqSection

      .dsection ProcMapMagicCutsceneSeqInitSection

      .dsection ProcMapMagicCutsceneSeqCodeSection

      .dsection MapMagicCutscenePlayCastSoundSection

      .dsection MapMagicCutsceneWaitSoundSection

      .dsection Data9FF729Section

      .dsection MapMagicCutsceneSetupSpritesSection

      .dsection MapMagicColorRangesUnusedSection

      .dsection MapMagicCutsceneStartShakeSection

      .dsection ProcMapMagicCutsceneShakeSection

      .dsection ProcMapMagicCutsceneShakeInitSection

      .dsection Data9FFA78Section

      .dsection ProcMapMagicCutsceneShakeCodeSection

      .dsection MapMagicCutsceneSetScrollUnusedSection

      .dsection MapMagicCutsceneStopShakeSection

      g4bppMapBattlePavise .binary "gfx/ui/MapBattlePavise.4bpp", 0, $0400 ; 9F/FC00

    .here

    * = $200000
    .logical $E00000

      .dsection BackgroundPalettesE00000Section

      .dsection DataE00060Section

      .dsection BattleAnimationPalettesE001B8Section

      .dsection BattleAnimationPalettesE001D6Section

      .dsection BattleAnimationPalettesE001F4Section

      .dsection BattleAnimationPalettesE00212Section

      .dsection BattleAnimationPalettesE00230Section

      .dsection BattleAnimationPalettesE0024ESection

      .dsection BattleAnimationPalettesE0026CSection

      .dsection BattleAnimationPalettesE0028ASection

      .dsection BattleAnimationPalettesE002A8Section

      .dsection BattleAnimationPalettesE002C6Section

      .dsection BattleAnimationPalettesE002E4Section

      .dsection BattleAnimationPalettesE00302Section

      .dsection BattleAnimationPalettesE00320Section

      .dsection BattleAnimationPalettesE0037ASection

      .dsection BattleAnimationPalettesE003D4Section

      .dsection BattleAnimationPalettesE003F2Section

      .dsection BattleAnimationPalettesE00410Section

      .dsection BattleAnimationPalettesE0042ESection

      .dsection BattleAnimationPalettesE0044CSection

      .dsection BattleAnimationPalettesE0046ASection

      .dsection BattleAnimationPalettesE00488Section

      .dsection BattleAnimationPalettesE004A6Section

      .dsection BattleAnimationPalettesE004C4Section

      .dsection BattleAnimationPalettesE004E2Section

      .dsection BattleAnimationPalettesE00500Section

      .dsection BattleAnimationPalettesE0051ESection

      .dsection BattleAnimationPalettesE0053CSection

      .dsection BattleAnimationPalettesE0055ASection

      .dsection BattleAnimationPalettesE00578Section

      .dsection BattleAnimationPalettesE00596Section

      .dsection BattleAnimationPalettesE005B4Section

      .dsection BattleAnimationPalettesE005D2Section

      .dsection BattleAnimationPalettesE005F0Section

      .dsection BattleAnimationPalettesE0060ESection

      .dsection BattleAnimationPalettesE0062CSection

      .dsection BattleAnimationPalettesE0064ASection

      .dsection BattleAnimationPalettesE00668Section

      .dsection BattleAnimationPalettesE00686Section

      .dsection BattleAnimationPalettesE006A4Section

      .dsection BattleAnimationPalettesE006C2Section

      .dsection BattleAnimationPalettesE006E0Section

      .dsection BattleAnimationPalettesE006FESection

      .dsection BattleAnimationPalettesE0071CSection

      .dsection BattleAnimationPalettesE00778Section

      .dsection BattleAnimationPalettesE007B6Section

      .dsection BattleAnimationPalettesE00832Section

      .dsection BattleAnimationPalettesE00870Section

      .dsection BattleAnimationPalettesE008AESection

      .dsection BattleAnimationPalettesE008ECSection

      .dsection BattleAnimationPalettesE0092ASection

      .dsection BattleAnimationPalettesE00B68Section

      .dsection BattleAnimationPalettesE00B86Section

      .dsection BattleAnimationPalettesE00BA4Section

      .dsection BattleAnimationPalettesE00BC2Section

      .dsection BattleAnimationPalettesE00BE0Section

      .dsection BattleAnimationPalettesE00BFESection

      .dsection BattleAnimationPalettesE00C1CSection

      .dsection BattleAnimationPalettesE00C5ASection

      .dsection BattleAnimationPalettesE00C98Section

      .dsection BattleAnimationPalettesE00CD6Section

      .dsection BattleAnimationPalettesE00D14Section

      .dsection BattleAnimationPalettesE00D32Section

      ; Unreferenced: 448 zero bytes after the palettes above, written with a
      ; fixed size so that the palettes after them can move.
      .fill 448, 0

      .dsection BattleAnimationPalettesE00F30Section

      .dsection BattleAnimationPalettesE0155ASection

      .dsection BattleAnimationPalettesE01578Section

      .dsection BattleAnimationPalettesE01596Section

      .dsection BattleAnimationPalettesE015B4Section

      .dsection BattleAnimationPalettesE015D2Section

      .dsection BattleAnimationPalettesE015F0Section

      .dsection BattleAnimationPalettesE0160ESection

      .dsection BattleAnimationPalettesE0162CSection

      .dsection BattleAnimationPalettesE0164ASection

      .dsection BattleAnimationPalettesE01668Section

      .dsection BattleAnimationPalettesE01686Section

      .dsection BattleAnimationPalettesE016C2Section

      .dsection BattleAnimationPalettesE016E0Section

      .dsection BattleAnimationPalettesE016FESection

      .dsection BattleAnimationPalettesE0171CSection

      .dsection BattleAnimationPalettesE01758Section

      .dsection BattleAnimationPalettesE01796Section

      .dsection BattleAnimationPalettesE017D4Section

      .dsection BattleAnimationPalettesE01812Section

      .dsection BattleAnimationPalettesE0188ESection

      .dsection BattleAnimationPalettesE018CCSection

      .dsection BattleAnimationPalettesE0190ASection

      .dsection BattleAnimationPalettesE01948Section

      .dsection BattleAnimationPalettesE01986Section

      .dsection BattleAnimationPalettesE019C4Section

      .dsection BattleAnimationPalettesE01A02Section

      .dsection BattleAnimationPalettesE01A40Section

      .dsection BattleAnimationPalettesE01A7ESection

      .dsection BattleAnimationPalettesE01ABCSection

      .dsection BattleAnimationPalettesE01AFASection

      .dsection BattleAnimationPalettesE01B38Section

      .dsection BattleAnimationPalettesE01B76Section

      .dsection BattleAnimationPalettesE01BB4Section

      .dsection BattleAnimationPalettesE01BF2Section

      .dsection BattleAnimationPalettesE01C30Section

      .dsection BattleAnimationPalettesE01C6ESection

      .dsection BattleAnimationPalettesE01C8CSection

      .dsection BattleAnimationPalettesE01CAASection

      .dsection BattleAnimationPalettesE01CC8Section

      .dsection BattleAnimationPalettesE01CE6Section

      .dsection BattleAnimationPalettesE01D04Section

      .dsection BattleAnimationPalettesE01D22Section

      .dsection BattleAnimationPalettesE01D40Section

      .dsection BattleAnimationPalettesE01D5ESection

      .dsection BattleAnimationPalettesE01D7CSection

      .dsection BattleAnimationPalettesE01D9ASection

      .dsection BattleAnimationPalettesE01DB8Section

      .dsection BattleAnimationPalettesE01DD6Section

      .dsection BattleAnimationPalettesE01DF4Section

      .dsection BattleAnimationPalettesE01E12Section

      .dsection BattleAnimationPalettesE01E30Section

      .dsection BattleAnimationPalettesE01E4ESection

      .dsection BattleAnimationPalettesE01E8CSection

      .dsection BattleAnimationPalettesE01ECASection

      .dsection BattleAnimationPalettesE01F08Section

      .dsection BattleAnimationPalettesE01F46Section

      .dsection BattleAnimationPalettesE01F84Section

      .dsection BattleAnimationPalettesE01FC2Section

      .dsection BattleAnimationPalettesE02000Section

      .dsection BattleAnimationPalettesE0203ESection

      .dsection DataE0205CSection

      .dsection DataE02667Section

      .dsection BackgroundPalettesE027FFSection

      .dsection OpeningLogoPalette1Section

      .dsection DataE0285DSection

      .dsection BattleAnimationPalettesE0287BSection

      .dsection BattleAnimationPalettesE02AE5Section

      .dsection BattleAnimationPalettesE02B05Section

      .dsection BattleAnimationPalettesE02B23Section

      .dsection BattleAnimationPalettesE02B43Section

      .dsection BattleAnimationPalettesE02C35Section

      .dsection BattleAnimationPalettesE02C55Section

      .dsection BattleAnimationPalettesE02C73Section

      .dsection BattleAnimationPalettesE02C93Section

      .dsection BattleAnimationPalettesE02CB1Section

      .dsection BattleAnimationPalettesE02CD1Section

    .here

    ; Compressed streams: generated from gfx/build/E02EBD/E02EBD.streams by build.sh.
    .include "gfx/build/E02EBD/Layout.asm"

    ; Compressed streams: generated from gfx/build/A08000/A08000.streams by build.sh.
    .include "gfx/build/A08000/Layout.asm"

    * = $2DFF80
    .logical $ADFF80

      g4bppMapBattleShadow .binary "gfx/ui/MapBattleShadow.4bpp", 0, $0080 ; AD/FF80

    .here

    * = $2E8000
    .logical $AE8000

      dialogueChapterPrologueEthlynSigurdTalk .include "text/dialogue/compiled/ChapterPrologue/EthlynSigurdTalk.dialogue.txt" ; AE8272
      dialogueChapterPrologueAzelSigurdTalk .include "text/dialogue/compiled/ChapterPrologue/AzelSigurdTalk.dialogue.txt" ; AE8272
      dialogueChapterPrologueLexSigurdTalk .include "text/dialogue/compiled/ChapterPrologue/LexSigurdTalk.dialogue.txt" ; AE/84B7
      dialogueChapterPrologueUnusedAlecEthlynTalk .include "text/dialogue/compiled/ChapterPrologue/UnusedAlecEthlynTalk.dialogue.txt" ; AE/865F
      dialogueChapterPrologueQuanSigurdTalk .include "text/dialogue/compiled/ChapterPrologue/QuanSigurdTalk.dialogue.txt" ; AE/87E0
      dialogueChapterPrologueUnusedQuanSigurdTalkExpanded .include "text/dialogue/compiled/ChapterPrologue/UnusedQuanSigurdTalkExpanded.dialogue.txt" ; AE/8A14
      dialogueChapterPrologueUnusedMidirAzelTalk .include "text/dialogue/compiled/ChapterPrologue/UnusedMidirAzelTalk.dialogue.txt" ; AE/8AAB
      dialogueChapterPrologueUnusedNaoiseAlecTalk .include "text/dialogue/compiled/ChapterPrologue/UnusedNaoiseAlecTalk.dialogue.txt" ; AE/8BC8
      
      dialogueChapter01QuanFinnTalk .include "text/dialogue/compiled/Chapter01/QuanFinnTalk.dialogue.txt" ; AE8D28
      dialogueChapter01MidirEdainTalk .include "text/dialogue/compiled/Chapter01/MidirEdainTalk.dialogue.txt" ; AE8E25
      dialogueChapter01SigurdEdainTalk .include "text/dialogue/compiled/Chapter01/SigurdEdainTalk.dialogue.txt" ; AE8F3C
      dialogueChapter01AzelEdainTalk .include "text/dialogue/compiled/Chapter01/AzelEdainTalk.dialogue.txt" ; AE9169
      dialogueChapter01EdainEthlynTalk .include "text/dialogue/compiled/Chapter01/EdainEthlynTalk.dialogue.txt" ; AE92B8
      dialogueChapter01DewEdainTalk .include "text/dialogue/compiled/Chapter01/DewEdainTalk.dialogue.txt" ; AE938F
      dialogueChapter01AyraQuanTalk .include "text/dialogue/compiled/Chapter01/AyraQuanTalk.dialogue.txt" ; AE9488
      
      dialogueChapter02DewLachesisTalk .include "text/dialogue/compiled/Chapter02/DewLachesisTalk.dialogue.txt" ; AE98F4
      dialogueChapter02DeirdreEthlynTalk .include "text/dialogue/compiled/Chapter02/DeirdreEthlynTalk.dialogue.txt" ; AE9A14
      dialogueChapter02QuanFinnTalk .include "text/dialogue/compiled/Chapter02/QuanFinnTalk.dialogue.txt" ; AE9B71
      dialogueChapter02SigurdLewynTalk .include "text/dialogue/compiled/Chapter02/SigurdLewynTalk.dialogue.txt" ; AE9C8C
      dialogueChapter02BeowulfLachesisTalk .include "text/dialogue/compiled/Chapter02/BeowulfLachesisTalk.dialogue.txt" ; AE9F70
      dialogueChapter02AlecSilviaTalk .include "text/dialogue/compiled/Chapter02/AlecSilviaTalk.dialogue.txt" ; AEA173
      dialogueChapter02SilviaSigurdTalk .include "text/dialogue/compiled/Chapter02/SilviaSigurdTalk.dialogue.txt" ; AEA297
      dialogueChapter02ErinysSigurdTalk .include "text/dialogue/compiled/Chapter02/ErinysSigurdTalk.dialogue.txt" ; AEA3FA

      dialogueChapter03LexAyraTalk .include "text/dialogue/compiled/Chapter03/LexAyraTalk.dialogue.txt" ; AEA5C2
      dialogueChapter03ChulainnAyraTalk .include "text/dialogue/compiled/Chapter03/ChulainnAyraTalk.dialogue.txt" ; AEA74A
      dialogueChapter03SigurdBrigidTalk .include "text/dialogue/compiled/Chapter03/SigurdBrigidTalk.dialogue.txt" ; AEA838
      dialogueChapter03ClaudeSigurdTalk .include "text/dialogue/compiled/Chapter03/ClaudeSigurdTalk.dialogue.txt" ; AEA99E
      dialogueChapter03MidirBrigidTalk .include "text/dialogue/compiled/Chapter03/MidirBrigidTalk.dialogue.txt" ; AEACEC
      dialogueChapter03EthlynQuanTalk .include "text/dialogue/compiled/Chapter03/EthlynQuanTalk.dialogue.txt" ; AEAE09
      dialogueChapter03EdainBrigidTalk .include "text/dialogue/compiled/Chapter03/EdainBrigidTalk.dialogue.txt" ; AEB0D3

      dialogueChapter04SigurdClaudeTalk .include "text/dialogue/compiled/Chapter04/SigurdClaudeTalk.dialogue.txt" ; AEB3BD
      dialogueChapter04TailtiuAzelTalk .include "text/dialogue/compiled/Chapter04/TailtiuAzelTalk.dialogue.txt" ; AEB568
      dialogueChapter04EdainJamkeTalk .include "text/dialogue/compiled/Chapter04/EdainJamkeTalk.dialogue.txt" ; AEB7AD
      dialogueChapter04EdainMidirTalk .include "text/dialogue/compiled/Chapter04/EdainMidirTalk.dialogue.txt" ; AEB8A6
      dialogueChapter04EdainAzelTalk .include "text/dialogue/compiled/Chapter04/EdainAzelTalk.dialogue.txt" ; AEB9F0
      dialogueChapter04SilviaClaudeTalk .include "text/dialogue/compiled/Chapter04/SilviaClaudeTalk.dialogue.txt" ; AEBBFB
      dialogueChapter04LewynSigurdTalk .include "text/dialogue/compiled/Chapter04/LewynSigurdTalk.dialogue.txt" ; AEBF7F
      dialogueChapter04ErinysLewynTalk .include "text/dialogue/compiled/Chapter04/ErinysLewynTalk.dialogue.txt" ; AEC0F6
 
      dialogueChapter05EdainBrigidTalk .include "text/dialogue/compiled/Chapter05/EdainBrigidTalk.dialogue.txt" ; AEC1E7
      dialogueChapter05ClaudeEdainTalk .include "text/dialogue/compiled/Chapter05/ClaudeEdainTalk.dialogue.txt" ; AEC32E
      dialogueChapter05DewJamkeTalk .include "text/dialogue/compiled/Chapter05/DewJamkeTalk.dialogue.txt" ; AEC66C
      dialogueChapter05AlecNaoiseTalk .include "text/dialogue/compiled/Chapter05/AlecNaoiseTalk.dialogue.txt" ; AEC7D6
      dialogueChapter05LexAzelTalk .include "text/dialogue/compiled/Chapter05/LexAzelTalk.dialogue.txt" ; AEC858
      dialogueChapter05SigurdAyraTalk .include "text/dialogue/compiled/Chapter05/SigurdAyraTalk.dialogue.txt" ; AECA23
      dialogueChapter05TailtiuAzelTalk .include "text/dialogue/compiled/Chapter05/TailtiuAzelTalk.dialogue.txt" ; AECB70
      dialogueChapter05TailtiuClaudeTalk .include "text/dialogue/compiled/Chapter05/TailtiuClaudeTalk.dialogue.txt" ; AECC71
      dialogueChapter05TailtiuLexTalk .include "text/dialogue/compiled/Chapter05/TailtiuLexTalk.dialogue.txt" ; AECD78
      dialogueChapter05ErinysLewynTalk .include "text/dialogue/compiled/Chapter05/ErinysLewynTalk.dialogue.txt" ; AECEAD
      dialogueChapter05ErinysArdenTalk .include "text/dialogue/compiled/Chapter05/ErinysArdenTalk.dialogue.txt" ; AECFF4
      dialogueChapter05ErinysNaoiseTalk .include "text/dialogue/compiled/Chapter05/ErinysNaoiseTalk.dialogue.txt" ; AED100
      dialogueChapter05SilviaClaudeTalk .include "text/dialogue/compiled/Chapter05/SilviaClaudeTalk.dialogue.txt" ; AED1F8
      dialogueChapter05SilviaLewynTalk .include "text/dialogue/compiled/Chapter05/SilviaLewynTalk.dialogue.txt" ; AED2ED
      dialogueChapter05SilviaAlecTalk .include "text/dialogue/compiled/Chapter05/SilviaAlecTalk.dialogue.txt" ; AED3BA
      dialogueChapter05LachesisBeowulfTalk .include "text/dialogue/compiled/Chapter05/LachesisBeowulfTalk.dialogue.txt" ; AED4E4
      dialogueChapter05LachesisNaoiseTalk .include "text/dialogue/compiled/Chapter05/LachesisNaoiseTalk.dialogue.txt" ; AED611
      dialogueChapter05LachesisDewTalk .include "text/dialogue/compiled/Chapter05/LachesisDewTalk.dialogue.txt" ; AED799
      dialogueChapter05AyraLexTalk .include "text/dialogue/compiled/Chapter05/AyraLexTalk.dialogue.txt" ; AED8CA
      dialogueChapter05AyraChulainnTalk .include "text/dialogue/compiled/Chapter05/AyraChulainnTalk.dialogue.txt" ; AEDA62
      dialogueChapter05AyraArdenTalk .include "text/dialogue/compiled/Chapter05/AyraArdenTalk.dialogue.txt" ; AEDB64
      dialogueChapter05BrigidAlecTalk .include "text/dialogue/compiled/Chapter05/BrigidAlecTalk.dialogue.txt" ; AEDC86
      dialogueChapter05BrigidJamkeTalk .include "text/dialogue/compiled/Chapter05/BrigidJamkeTalk.dialogue.txt" ; AEDDC9
      dialogueChapter05BrigidMidirTalk .include "text/dialogue/compiled/Chapter05/BrigidMidirTalk.dialogue.txt" ; AEDF1E

      dialogueChapter06OifeySeliphTalk .include "text/dialogue/compiled/Chapter06/OifeySeliphTalk.dialogue.txt" ; AEE07D
      dialogueChapter06LesterLanaTalk .include "text/dialogue/compiled/Chapter06/LesterLanaTalk.dialogue.txt" ; AEE2C2
      dialogueChapter06FeeSeliphTalk .include "text/dialogue/compiled/Chapter06/FeeSeliphTalk.dialogue.txt" ; AEE472
      dialogueChapter06LanaMuirne_JuliaTalk .include "text/dialogue/compiled/Chapter06/LanaMuirne_JuliaTalk.dialogue.txt" ; AEE626
      dialogueChapter06ScathachLarceiTalk .include "text/dialogue/compiled/Chapter06/ScathachLarceiTalk.dialogue.txt" ; AEE76F
      dialogueChapter06ArthurAmid_SeliphTalk .include "text/dialogue/compiled/Chapter06/ArthurAmid_SeliphTalk.dialogue.txt" ; AEE93A
      dialogueChapter06DeimneMuirneTalk .include "text/dialogue/compiled/Chapter06/DeimneMuirneTalk.dialogue.txt" ; AEEA90
      dialogueChapter06DalvinCreidneTalk .include "text/dialogue/compiled/Chapter06/DalvinCreidneTalk.dialogue.txt" ; AEEC0D
      dialogueChapter06Seliph_LanaMuirneTalk .include "text/dialogue/compiled/Chapter06/Seliph_LanaMuirneTalk.dialogue.txt" ; AEED93
      dialogueChapter06JuliaSeliphTalkIsaachSeized .include "text/dialogue/compiled/Chapter06/JuliaSeliphTalkIsaachSeized.dialogue.txt" ; AEEE3D
      dialogueChapter06JuliaSeliphTalkSofalaSeized .include "text/dialogue/compiled/Chapter06/JuliaSeliphTalkSofalaSeized.dialogue.txt" ; AEEF0E

      dialogueChapter07Shannan_PattyDaisyTalk .include "text/dialogue/compiled/Chapter07/Shannan_PattyDaisyTalk.dialogue.txt" ; AEEFCC
      dialogueChapter07SeliphShannanTalk .include "text/dialogue/compiled/Chapter07/SeliphShannanTalk.dialogue.txt" ; AEF22F
      dialogueChapter07Oifey_DiarmuidTristanTalk .include "text/dialogue/compiled/Chapter07/Oifey_DiarmuidTristanTalk.dialogue.txt" ; AEF36C
      dialogueChapter07LarceiCreidne_ShannanTalk .include "text/dialogue/compiled/Chapter07/LarceiCreidne_ShannanTalk.dialogue.txt" ; AEF452
      dialogueChapter07PattyDaisy_SeliphTalk .include "text/dialogue/compiled/Chapter07/PattyDaisy_SeliphTalk.dialogue.txt" ; AEF550
      dialogueChapter07AresSeliphTalk .include "text/dialogue/compiled/Chapter07/AresSeliphTalk.dialogue.txt" ; AEF7E0

      .dsection ModBankAESection ; for mods: mod/mod.asm

      #END_BANK $AE

    .here

    * = $2F8000
    .logical $AF8000

      dialogueChapter09SeliphHannibalTalk .include "text/dialogue/compiled/Chapter09/SeliphHannibalTalk.dialogue.txt" ; AF8000
      dialogueChapter09LeneCoirpreTalk .include "text/dialogue/compiled/Chapter09/LeneCoirpreTalk.dialogue.txt" ; AF818B
      dialogueChapter09FinnAltenaTalk .include "text/dialogue/compiled/Chapter09/FinnAltenaTalk.dialogue.txt" ; AF8379
      dialogueChapter09HannibalAltenaTalk .include "text/dialogue/compiled/Chapter09/HannibalAltenaTalk.dialogue.txt" ; AF853B
      dialogueChapter09PattyDaisy_CoirpreCharlotTalk .include "text/dialogue/compiled/Chapter09/PattyDaisy_CoirpreCharlotTalk.dialogue.txt" ; AF86DF
      dialogueChapter09JuliaSeliphTalk .include "text/dialogue/compiled/Chapter09/JuliaSeliphTalk.dialogue.txt" ; AF879F

      dialogueChapter10LeifAltenaTalk .include "text/dialogue/compiled/Chapter10/LeifAltenaTalk.dialogue.txt" ; AF8AF2
      dialogueChapter10ShannanSeliphTalk .include "text/dialogue/compiled/Chapter10/ShannanSeliphTalk.dialogue.txt" ; AF8DA4
      dialogueChapter10OifeySeliphTalk .include "text/dialogue/compiled/Chapter10/OifeySeliphTalk.dialogue.txt" ; AF8EE2
      dialogueChapter10CoirpreCharlot_AltenaTalk .include "text/dialogue/compiled/Chapter10/CoirpreCharlot_AltenaTalk.dialogue.txt" ; AF9321
      dialogueChapter10LesterDeimne_PattyDaisyTalk .include "text/dialogue/compiled/Chapter10/LesterDeimne_PattyDaisyTalk.dialogue.txt" ; AF955C
      dialogueChapter10NannaJeanne_LeifTalk .include "text/dialogue/compiled/Chapter10/NannaJeanne_LeifTalk.dialogue.txt" ; AF96BF
      dialogueChapter10FebalAsaello_LanaMuirneTalk .include "text/dialogue/compiled/Chapter10/FebalAsaello_LanaMuirneTalk.dialogue.txt" ; AF98F8
      dialogueChapter10SeliphLeneTalk .include "text/dialogue/compiled/Chapter10/SeliphLeneTalk.dialogue.txt" ; AF9ABD
      dialogueChapter10SeliphFeeTalk .include "text/dialogue/compiled/Chapter10/SeliphFeeTalk.dialogue.txt" ; AF9CF4
      dialogueChapter10SeliphTineTalk .include "text/dialogue/compiled/Chapter10/SeliphTineTalk.dialogue.txt" ; AF9F99

      dialogueChapterFinalTineLinda_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/TineLinda_SeliphTalk.dialogue.txt" ; AFA258
      dialogueChapterFinalTineLinda_CedHawkTalk .include "text/dialogue/compiled/ChapterFinal/TineLinda_CedHawkTalk.dialogue.txt" ; AFA38E
      dialogueChapterFinalTineLinda_LeifTalk .include "text/dialogue/compiled/ChapterFinal/TineLinda_LeifTalk.dialogue.txt" ; AFA4AD
      dialogueChapterFinalDaisyDeimneTalk .include "text/dialogue/compiled/ChapterFinal/DaisyDeimneTalk.dialogue.txt" ; AFA5E7
      dialogueChapterFinalJeanneLeifTalk .include "text/dialogue/compiled/ChapterFinal/JeanneLeifTalk.dialogue.txt" ; AFA6DA
      dialogueChapterFinalMuirneAsaelloTalk .include "text/dialogue/compiled/ChapterFinal/MuirneAsaelloTalk.dialogue.txt" ; AFA7F9
      dialogueChapterFinalLanaMuirne_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/LanaMuirne_SeliphTalk.dialogue.txt" ; AFA97A
      dialogueChapterFinalLanaFebalTalk .include "text/dialogue/compiled/ChapterFinal/LanaFebalTalk.dialogue.txt" ; AFAAEC
      dialogueChapterFinalLanaMuirne_ScathachDalvinTalk .include "text/dialogue/compiled/ChapterFinal/LanaMuirne_ScathachDalvinTalk.dialogue.txt" ; AFAB91
      dialogueChapterFinalLarceiCreidne_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/LarceiCreidne_SeliphTalk.dialogue.txt" ; AFAC38
      dialogueChapterFinalLarceiCreidne_IucharTalk .include "text/dialogue/compiled/ChapterFinal/LarceiCreidne_IucharTalk.dialogue.txt" ; AFAD11
      dialogueChapterFinalLarceiCreidne_IucharbaTalk .include "text/dialogue/compiled/ChapterFinal/LarceiCreidne_IucharbaTalk.dialogue.txt" ; AFADF0
      dialogueChapterFinalLarceiCreidne_ShannanTalk .include "text/dialogue/compiled/ChapterFinal/LarceiCreidne_ShannanTalk.dialogue.txt" ; AFAF23
      dialogueChapterFinalPattyDaisy_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/PattyDaisy_SeliphTalk.dialogue.txt" ; AFB03E
      dialogueChapterFinalPattyDaisy_ShannanTalk .include "text/dialogue/compiled/ChapterFinal/PattyDaisy_ShannanTalk.dialogue.txt" ; AFB119
      dialogueChapterFinalPattyLesterTalk .include "text/dialogue/compiled/ChapterFinal/PattyLesterTalk.dialogue.txt" ; AFB28A
      dialogueChapterFinalNannaJeanne_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/NannaJeanne_SeliphTalk.dialogue.txt" ; AFB326
      dialogueChapterFinalNannaAresTalk .include "text/dialogue/compiled/ChapterFinal/NannaAresTalk.dialogue.txt" ; AFB437
      dialogueChapterFinalNannaLeifTalk .include "text/dialogue/compiled/ChapterFinal/NannaLeifTalk.dialogue.txt" ; AFB5F6
      dialogueChapterFinalFeeHermina_SeliphTalk .include "text/dialogue/compiled/ChapterFinal/FeeHermina_SeliphTalk.dialogue.txt" ; AFB719
      dialogueChapterFinalFeeHermina_ArthurAmidTalk .include "text/dialogue/compiled/ChapterFinal/FeeHermina_ArthurAmidTalk.dialogue.txt" ; AFB8A4
      dialogueChapterFinalFeeOifeyTalk .include "text/dialogue/compiled/ChapterFinal/FeeOifeyTalk.dialogue.txt" ; AFB9FC
      dialogueChapter09AsaelloDaisyTalk .include "text/dialogue/compiled/Chapter09/AsaelloDaisyTalk.dialogue.txt" ; AFBC4C
      dialogueChapterFinalArthurTineTalk .include "text/dialogue/compiled/ChapterFinal/ArthurTineTalk.dialogue.txt" ; AFBDB1
      dialogueChapterFinalAmidLindaTalk .include "text/dialogue/compiled/ChapterFinal/AmidLindaTalk.dialogue.txt" ; AFBF2E
      dialogueChapter09LayleaCharlotTalk .include "text/dialogue/compiled/Chapter09/LayleaCharlotTalk.dialogue.txt" ; AFC07C
      dialogueChapter06HerminaSeliphTalk .include "text/dialogue/compiled/Chapter06/HerminaSeliphTalk.dialogue.txt" ; AFC12D

      ; afc293

    .here

    * = $2FC400
    .logical $AFC400

      g4bppGiveGoldSprites .binary "gfx/ui/GiveGoldSprites.4bpp", 0, $0400 ; AF/C400

      .dsection BackgroundPalettesAFC800Section

    .here

    ; Compressed streams: generated from gfx/build/AFC8C0/AFC8C0.streams by build.sh.
    .include "gfx/build/AFC8C0/Layout.asm"

    * = $308000
    .logical $B08000

      .dsection Chapter10EventsSection
      .dsection Chapter10EventDataSection

      dialogueChapter05Opening1 .include "text/dialogue/compiled/Chapter05/Opening1.dialogue.txt" ; B084C7
      dialogueChapter05Opening2 .include "text/dialogue/compiled/Chapter05/Opening2.dialogue.txt" ; B0850C
      dialogueChapter05Opening3 .include "text/dialogue/compiled/Chapter05/Opening3.dialogue.txt" ; B086C4
      dialogueChapter05Opening4 .include "text/dialogue/compiled/Chapter05/Opening4.dialogue.txt" ; B087C1
      dialogueChapter05Opening5 .include "text/dialogue/compiled/Chapter05/Opening5.dialogue.txt" ; B0880F
      dialogueChapter05SigurdByronTalk .include "text/dialogue/compiled/Chapter05/SigurdByronTalk.dialogue.txt" ; B08903
      dialogueChapter05AndreCharge .include "text/dialogue/compiled/Chapter05/AndreCharge.dialogue.txt" ; B08B67
      dialogueChapter05BelhallaConversation .include "text/dialogue/compiled/Chapter05/BelhallaConversation.dialogue.txt" ; B08B98
      dialogueChapter05RubeckSeized1 .include "text/dialogue/compiled/Chapter05/RubeckSeized1.dialogue.txt" ; B09297
      dialogueChapter05RubeckSeized2 .include "text/dialogue/compiled/Chapter05/RubeckSeized2.dialogue.txt" ; B09817
      dialogueChapter05FinolaSpawn1 .include "text/dialogue/compiled/Chapter05/FinolaSpawn1.dialogue.txt" ; B09849
      dialogueChapter05FinolaSpawn2 .include "text/dialogue/compiled/Chapter05/FinolaSpawn2.dialogue.txt" ; B09DAE
      dialogueChapter05LeinsterSpawn .include "text/dialogue/compiled/Chapter05/LeinsterSpawn.dialogue.txt" ; B09E06
      dialogueChapter05ThraciaSpawn1 .include "text/dialogue/compiled/Chapter05/ThraciaSpawn1.dialogue.txt" ; B0A25F
      dialogueChapter05ThraciaSpawn2 .include "text/dialogue/compiled/Chapter05/ThraciaSpawn2.dialogue.txt" ; B0A2FF
      dialogueChapter05EthlynDiedQuanAlive1 .include "text/dialogue/compiled/Chapter05/EthlynDiedQuanAlive1.dialogue.txt" ; B0A487
      dialogueChapter05EthlynDiedQuanDead .include "text/dialogue/compiled/Chapter05/EthlynDiedQuanDead.dialogue.txt" ; B0A50E
      dialogueChapter05EthlynDiedQuanAlive2 .include "text/dialogue/compiled/Chapter05/EthlynDiedQuanAlive2.dialogue.txt" ; B0A624
      dialogueChapter05QuanAndEthlynDead .include "text/dialogue/compiled/Chapter05/QuanAndEthlynDead.dialogue.txt" ; B0A682
      dialogueChapter05FinolaSeized1 .include "text/dialogue/compiled/Chapter05/FinolaSeized1.dialogue.txt" ; B0A811
      dialogueChapter05FinolaSeized2 .include "text/dialogue/compiled/Chapter05/FinolaSeized2.dialogue.txt" ; B0A9E9
      dialogueChapter05FinolaSeized3 .include "text/dialogue/compiled/Chapter05/FinolaSeized3.dialogue.txt" ; B0AAD3
      dialogueChapter05FinolaSeized4 .include "text/dialogue/compiled/Chapter05/FinolaSeized4.dialogue.txt" ; B0AAFE
      dialogueChapter05ReptorCharge .include "text/dialogue/compiled/Chapter05/ReptorCharge.dialogue.txt" ; B0AB41
      dialogueChapter05AidaBetrayal .include "text/dialogue/compiled/Chapter05/AidaBetrayal.dialogue.txt" ; B0AB82
      dialogueChapter05ReptorBetrayalResponse .include "text/dialogue/compiled/Chapter05/ReptorBetrayalResponse.dialogue.txt" ; B0ABD0
      dialogueChapter05Ending1 .include "text/dialogue/compiled/Chapter05/Ending1.dialogue.txt" ; B0AC0B
      dialogueChapter05AnyoneAidaTalk .include "text/dialogue/compiled/Chapter05/AnyoneAidaTalk.dialogue.txt" ; B0AE59
      dialogueChapter05Ending2 .include "text/dialogue/compiled/Chapter05/Ending2.dialogue.txt" ; B0AE99
      dialogueChapter05Ending3 .include "text/dialogue/compiled/Chapter05/Ending3.dialogue.txt" ; B0B117
      dialogueChapter05Ending4SigurdAndParty .include "text/dialogue/compiled/Chapter05/Ending4SigurdAndParty.dialogue.txt" ; B0B2C7
      dialogueChapter05Ending4SigurdAlone .include "text/dialogue/compiled/Chapter05/Ending4SigurdAlone.dialogue.txt" ; B0B378
      dialogueChapter05Village1 .include "text/dialogue/compiled/Chapter05/Village1.dialogue.txt" ; B0B422
      dialogueChapter05Village2 .include "text/dialogue/compiled/Chapter05/Village2.dialogue.txt" ; B0B468
      dialogueChapter05Village3 .include "text/dialogue/compiled/Chapter05/Village3.dialogue.txt" ; B0B4B1
      dialogueChapter05Village4 .include "text/dialogue/compiled/Chapter05/Village4.dialogue.txt" ; B0B51F
      dialogueChapter05Village5 .include "text/dialogue/compiled/Chapter05/Village5.dialogue.txt" ; B0B588
      dialogueChapter05Village6 .include "text/dialogue/compiled/Chapter05/Village6.dialogue.txt" ; B0B5FC
      dialogueChapter05Village7 .include "text/dialogue/compiled/Chapter05/Village7.dialogue.txt" ; B0B66A
      dialogueChapter05RubeckSeizedByronDies .include "text/dialogue/compiled/Chapter05/RubeckSeizedByronDies.dialogue.txt" ; B0B726
      dialogueChapter05EdainAndreBattleQuote .include "text/dialogue/compiled/Chapter05/EdainAndreBattleQuote.dialogue.txt" ; B0B76E
      dialogueChapter05BrigidAndreBattleQuote .include "text/dialogue/compiled/Chapter05/BrigidAndreBattleQuote.dialogue.txt" ; B0B7E9
      dialogueChapter05SigurdLombardBattleQuote .include "text/dialogue/compiled/Chapter05/SigurdLombardBattleQuote.dialogue.txt" ; B0B8AE
      dialogueChapter05ByronSladeBattleQuote .include "text/dialogue/compiled/Chapter05/ByronSladeBattleQuote.dialogue.txt" ; B0B933
      dialogueChapter05ByronRubeckBattleQuote .include "text/dialogue/compiled/Chapter05/ByronRubeckBattleQuote.dialogue.txt" ; B0B968
      dialogueChapter05SladeBattleQuote .include "text/dialogue/compiled/Chapter05/SladeBattleQuote.dialogue.txt" ; B0B981
      dialogueChapter05AndreBattleQuote .include "text/dialogue/compiled/Chapter05/AndreBattleQuote.dialogue.txt" ; B0B9BA
      dialogueChapter05LombardBattleQuote .include "text/dialogue/compiled/Chapter05/LombardBattleQuote.dialogue.txt" ; B0B9DC
      dialogueChapter05VajaBattleQuote .include "text/dialogue/compiled/Chapter05/VajaBattleQuote.dialogue.txt" ; B0BA33
      dialogueChapter05EthlynThraciaBattleQuote .include "text/dialogue/compiled/Chapter05/EthlynThraciaBattleQuote.dialogue.txt" ; B0BA52
      dialogueChapter05QuanBattleQuoteEthlynAlive .include "text/dialogue/compiled/Chapter05/QuanBattleQuoteEthlynAlive.dialogue.txt" ; B0BA77
      dialogueChapter05QuanBattleQuoteEthlynDead .include "text/dialogue/compiled/Chapter05/QuanBattleQuoteEthlynDead.dialogue.txt" ; B0BAAC
      dialogueChapter05TravantBattleQuote .include "text/dialogue/compiled/Chapter05/TravantBattleQuote.dialogue.txt" ; B0BAC4
      dialogueChapter05MagonBattleQuote .include "text/dialogue/compiled/Chapter05/MagonBattleQuote.dialogue.txt" ; B0BB0C
      dialogueChapter05ReptorBattleQuotePostBetrayal .include "text/dialogue/compiled/Chapter05/ReptorBattleQuotePostBetrayal.dialogue.txt" ; B0BB36
      dialogueChapter05ReptorBattleQuotePreBetrayal .include "text/dialogue/compiled/Chapter05/ReptorBattleQuotePreBetrayal.dialogue.txt" ; B0BB5B

      dialogueEpilogue_Ares .include "text/dialogue/compiled/Epilogue/Ares.dialogue.txt" ; B0BB8B
      dialogueEpilogue_Ares_WithLover .include "text/dialogue/compiled/Epilogue/Ares_WithLover.dialogue.txt" ; B0BB91
      dialogueEpilogue_Piece_Ares .include "text/dialogue/compiled/Epilogue/Piece_Ares.dialogue.txt" ; B0BB9C
      dialogueEpilogue_LayleaLene_LoverDead .include "text/dialogue/compiled/Epilogue/LayleaLene_LoverDead.dialogue.txt" ; B0BD13
      dialogueEpilogue_LayleaLene_AresDead .include "text/dialogue/compiled/Epilogue/LayleaLene_AresDead.dialogue.txt" ; B0BDD5
      dialogueEpilogue_LayleaLene_AresAlive .include "text/dialogue/compiled/Epilogue/LayleaLene_AresAlive.dialogue.txt" ; B0BE2D
      dialogueEpilogue_Piece_LayleaLene_End .include "text/dialogue/compiled/Epilogue/Piece_LayleaLene_End.dialogue.txt" ; B0BE73
      dialogueEpilogue_Diarmuid_AresDead .include "text/dialogue/compiled/Epilogue/Diarmuid_AresDead.dialogue.txt" ; B0BF1B
      dialogueEpilogue_Diarmuid_AresDead_WithLover .include "text/dialogue/compiled/Epilogue/Diarmuid_AresDead_WithLover.dialogue.txt" ; B0BF21
      dialogueEpilogue_Diarmuid_AresAlive .include "text/dialogue/compiled/Epilogue/Diarmuid_AresAlive.dialogue.txt" ; B0BF2C
      dialogueEpilogue_Diarmuid_AresAlive_WithLover .include "text/dialogue/compiled/Epilogue/Diarmuid_AresAlive_WithLover.dialogue.txt" ; B0BF32
      dialogueEpilogue_Piece_Diarmuid_AresDead .include "text/dialogue/compiled/Epilogue/Piece_Diarmuid_AresDead.dialogue.txt" ; B0BF3D
      dialogueEpilogue_Piece_DiarmuidNanna_Mother .include "text/dialogue/compiled/Epilogue/Piece_DiarmuidNanna_Mother.dialogue.txt" ; B0BFA8
      dialogueEpilogue_Piece_DiarmuidNanna_End .include "text/dialogue/compiled/Epilogue/Piece_DiarmuidNanna_End.dialogue.txt" ; B0BFD9
      dialogueEpilogue_Piece_Diarmuid_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Diarmuid_WithLover_Unused.dialogue.txt" ; B0C043
      dialogueEpilogue_Piece_Diarmuid_AresAlive .include "text/dialogue/compiled/Epilogue/Piece_Diarmuid_AresAlive.dialogue.txt" ; B0C0E8
      dialogueEpilogue_Tristan_AresDead .include "text/dialogue/compiled/Epilogue/Tristan_AresDead.dialogue.txt" ; B0C15F
      dialogueEpilogue_Tristan_AresDead_WithLover .include "text/dialogue/compiled/Epilogue/Tristan_AresDead_WithLover.dialogue.txt" ; B0C165
      dialogueEpilogue_Tristan_AresAlive .include "text/dialogue/compiled/Epilogue/Tristan_AresAlive.dialogue.txt" ; B0C170
      dialogueEpilogue_Tristan_AresAlive_WithLover .include "text/dialogue/compiled/Epilogue/Tristan_AresAlive_WithLover.dialogue.txt" ; B0C176
      dialogueEpilogue_Piece_Tristan_AresDead .include "text/dialogue/compiled/Epilogue/Piece_Tristan_AresDead.dialogue.txt" ; B0C181
      dialogueEpilogue_Piece_Tristan_WithLover_Unused .include "text/dialogue/compiled/Epilogue/Piece_Tristan_WithLover_Unused.dialogue.txt" ; B0C223
      dialogueEpilogue_Piece_Tristan_AresAlive .include "text/dialogue/compiled/Epilogue/Piece_Tristan_AresAlive.dialogue.txt" ; B0C2BB
      dialogueEpilogue_Nanna_AresDead .include "text/dialogue/compiled/Epilogue/Nanna_AresDead.dialogue.txt" ; B0C352
      dialogueEpilogue_Nanna_LoverDead .include "text/dialogue/compiled/Epilogue/Nanna_LoverDead.dialogue.txt" ; B0C3C5
      dialogueEpilogue_Piece_JeanneNanna_LoverDead .include "text/dialogue/compiled/Epilogue/Piece_JeanneNanna_LoverDead.dialogue.txt" ; B0C41A
      dialogueEpilogue_Nanna_AresAlive_DiarmuidDead .include "text/dialogue/compiled/Epilogue/Nanna_AresAlive_DiarmuidDead.dialogue.txt" ; B0C488
      dialogueEpilogue_Nanna_AresAlive_DiarmuidAlive .include "text/dialogue/compiled/Epilogue/Nanna_AresAlive_DiarmuidAlive.dialogue.txt" ; B0C50E
      dialogueEpilogue_Jeanne_LoverDead .include "text/dialogue/compiled/Epilogue/Jeanne_LoverDead.dialogue.txt" ; B0C5E2
      dialogueEpilogue_Jeanne_TristanDead .include "text/dialogue/compiled/Epilogue/Jeanne_TristanDead.dialogue.txt" ; B0C62B
      dialogueEpilogue_Jeanne_TristanAlive .include "text/dialogue/compiled/Epilogue/Jeanne_TristanAlive.dialogue.txt" ; B0C76B

      dialogueEpilogue_AgustriaEnd_Multiple .include "text/dialogue/compiled/Epilogue/AgustriaEnd_Multiple.dialogue.txt" ; B0C825
      dialogueEpilogue_AgustriaEnd_Solo .include "text/dialogue/compiled/Epilogue/AgustriaEnd_Solo.dialogue.txt" ; B0C862
      dialogueEpilogue_Piece_AgustriaEnd_Start .include "text/dialogue/compiled/Epilogue/Piece_AgustriaEnd_Start.dialogue.txt" ; B0C887
      dialogueEpilogue_Piece_AgustriaEnd_End .include "text/dialogue/compiled/Epilogue/Piece_AgustriaEnd_End.dialogue.txt" ; B0C8C1

      dialogueEpilogue_JamkeSon .include "text/dialogue/compiled/Epilogue/JamkeSon.dialogue.txt" ; B0C8D1
      dialogueEpilogue_JamkeSon_WithLover .include "text/dialogue/compiled/Epilogue/JamkeSon_WithLover.dialogue.txt" ; B0C8D7
      dialogueEpilogue_Piece_JamkeChild .include "text/dialogue/compiled/Epilogue/Piece_JamkeChild.dialogue.txt" ; B0C8E2
      dialogueEpilogue_JamkeDaughter_BrotherDead .include "text/dialogue/compiled/Epilogue/JamkeDaughter_BrotherDead.dialogue.txt" ; B0CA2D
      dialogueEpilogue_JamkeDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/JamkeDaughter_BrotherAlive.dialogue.txt" ; B0CA33
      dialogueEpilogue_JamkeDaughter_BrotherAlive_LoverDead .include "text/dialogue/compiled/Epilogue/JamkeDaughter_BrotherAlive_LoverDead.dialogue.txt" ; B0CABE

      .if LANG != "jpn"
        ; Keep what follows at its Japanese address: pad the moved scripts' stubs
        ; out to the Japanese scripts' length.
        #FILL_TO dialogueChapter05Opening1 + ($B0CB5A - $B084C7)
      .endif

      .include "events/Chapter03/EventChapter03LexAyraTalk.asm"
      .include "events/Chapter03/EventChapter03ChulainnAyraTalk.asm"
      .include "events/Chapter03/EventChapter03SigurdBrigidTalk.asm"
      .include "events/Chapter03/EventChapter03ClaudeSigurdTalk.asm"
      .include "events/Chapter03/EventChapter03MidirBrigidTalk.asm"
      .include "events/Chapter03/EventChapter03EthlynQuanTalk.asm"
      .include "events/Chapter03/EventChapter03EdainBrigidTalk.asm"

      .include "events/Chapter04/EventChapter04SigurdClaudeTalk.asm"
      .include "events/Chapter04/EventChapter04TailtiuAzelTalk.asm"
      .include "events/Chapter04/EventChapter04EdainJamkeTalk.asm"
      .include "events/Chapter04/EventChapter04EdainMidirTalk.asm"
      .include "events/Chapter04/EventChapter04EdainAzelTalk.asm"
      .include "events/Chapter04/EventChapter04SilviaClaudeTalk.asm"
      .include "events/Chapter04/EventChapter04LewynSigurdTalk.asm"
      .include "events/Chapter04/EventChapter04ErinysLewynTalk.asm"

      .include "events/Chapter05/EventChapter05EdainBrigidTalk.asm"
      .include "events/Chapter05/EventChapter05ClaudeEdainTalk.asm"
      .include "events/Chapter05/EventChapter05DewJamkeTalk.asm"
      .include "events/Chapter05/EventChapter05AlecNaoiseTalk.asm"
      .include "events/Chapter05/EventChapter05LexAzelTalk.asm"
      .include "events/Chapter05/EventChapter05SigurdAyraTalk.asm"
      .include "events/Chapter05/EventChapter05_1CE.asm"
      .include "events/Chapter05/EventChapter05TailtiuAzelTalk.asm"
      .include "events/Chapter05/EventChapter05TailtiuClaudeTalk.asm"
      .include "events/Chapter05/EventChapter05TailtiuLexTalk.asm"
      .include "events/Chapter05/EventChapter05ErinysLewynTalk.asm"
      .include "events/Chapter05/EventChapter05ErinysArdenTalk.asm"
      .include "events/Chapter05/EventChapter05ErinysNaoiseTalk.asm"
      .include "events/Chapter05/EventChapter05SilviaClaudeTalk.asm"
      .include "events/Chapter05/EventChapter05SilviaLewynTalk.asm"
      .include "events/Chapter05/EventChapter05SilviaAlecTalk.asm"
      .include "events/Chapter05/EventChapter05LachesisBeowulfTalk.asm"
      .include "events/Chapter05/EventChapter05LachesisNaoiseTalk.asm"
      .include "events/Chapter05/EventChapter05LachesisDewTalk.asm"
      .include "events/Chapter05/EventChapter05AyraLexTalk.asm"
      .include "events/Chapter05/EventChapter05AyraChulainnTalk.asm"
      .include "events/Chapter05/EventChapter05AyraArdenTalk.asm"
      .include "events/Chapter05/EventChapter05BrigidAlecTalk.asm"
      .include "events/Chapter05/EventChapter05BrigidJamkeTalk.asm"
      .include "events/Chapter05/EventChapter05BrigidMidirTalk.asm"

      dialogueChapterPrologueMidirGerrardBattleQuote .include "text/dialogue/compiled/ChapterPrologue/MidirGerrardBattleQuote.dialogue.txt" ; B0CFE7
      
      dialogueChapter01MidirMunnirBattleQuote .include "text/dialogue/compiled/Chapter01/MidirMunnirBattleQuote.dialogue.txt" ; B0D03A
      dialogueChapter01AzelMunnirBattleQuote .include "text/dialogue/compiled/Chapter01/AzelMunnirBattleQuote.dialogue.txt" ; B0D09B
      dialogueChapter01DeirdreSandimaBattleQuote .include "text/dialogue/compiled/Chapter01/DeirdreSandimaBattleQuote.dialogue.txt" ; B0D0EB
      dialogueChapter01JamkeSandimaBattleQuote .include "text/dialogue/compiled/Chapter01/JamkeSandimaBattleQuote.dialogue.txt" ; B0D128
      dialogueChapter01UnusedEdainJamkeBattleQuote .include "text/dialogue/compiled/Chapter01/UnusedEdainJamkeBattleQuote.dialogue.txt" ; B0D17A

      dialogueChapter02ErinysChagallBattleQuote .include "text/dialogue/compiled/Chapter02/ErinysChagallBattleQuote.dialogue.txt" ; B0D1B5
      dialogueChapter02LachesisChagallBattleQuote .include "text/dialogue/compiled/Chapter02/LachesisChagallBattleQuote.dialogue.txt" ; B0D218
      dialogueChapter02LachesisElliotBattleQuote .include "text/dialogue/compiled/Chapter02/LachesisElliotBattleQuote.dialogue.txt" ; B0D280
      dialogueChapter02BeowulfWaltzBattleQuote .include "text/dialogue/compiled/Chapter02/BeowulfWaltzBattleQuote.dialogue.txt" ; B0D2F9
      dialogueChapter02LewynMacbethBattleQuote .include "text/dialogue/compiled/Chapter02/LewynMacbethBattleQuote.dialogue.txt" ; B0D362
      dialogueChapter02UnusedLewynErinysBattleQuote .include "text/dialogue/compiled/Chapter02/UnusedLewynErinysBattleQuote.dialogue.txt" ; B0D3B0

      dialogueChapter03SigurdEldiganBattleQuote .include "text/dialogue/compiled/Chapter03/SigurdEldiganBattleQuote.dialogue.txt" ; B0D3D2
      dialogueChapter03BrigidDobarBattleQuote .include "text/dialogue/compiled/Chapter03/BrigidDobarBattleQuote.dialogue.txt" ; B0D440
      dialogueChapter03LachesisChagallBattleQuote .include "text/dialogue/compiled/Chapter03/LachesisChagallBattleQuote.dialogue.txt" ; B0D48A
      dialogueChapter03SigurdChagallBattleQuote .include "text/dialogue/compiled/Chapter03/SigurdChagallBattleQuote.dialogue.txt" ; B0D4DB
      dialogueChapter03UnusedLachesisEldiganBattleQuote .include "text/dialogue/compiled/Chapter03/UnusedLachesisEldiganBattleQuote.dialogue.txt" ; B0D572

      dialogueChapter04LewynMyosBattleQuote .include "text/dialogue/compiled/Chapter04/LewynMyosBattleQuote.dialogue.txt" ; B0D59A
      dialogueChapter04LewynDecairBattleQuote .include "text/dialogue/compiled/Chapter04/LewynDecairBattleQuote.dialogue.txt" ; B0D602
      dialogueChapter04ErinysDithorbaBattleQuote .include "text/dialogue/compiled/Chapter04/ErinysDithorbaBattleQuote.dialogue.txt" ; B0D66D
      dialogueChapter04ErinysPamelaBattleQuote .include "text/dialogue/compiled/Chapter04/ErinysPamelaBattleQuote.dialogue.txt" ; B0D722
      dialogueChapter04LewynPamelaBattleQuote .include "text/dialogue/compiled/Chapter04/LewynPamelaBattleQuote.dialogue.txt" ; B0D7B0

      dialogueChapter05LexLombardBattleQuote .include "text/dialogue/compiled/Chapter05/LexLombardBattleQuote.dialogue.txt" ; B0D83C
      dialogueChapter05TailtiuReptorBattleQuote .include "text/dialogue/compiled/Chapter05/TailtiuReptorBattleQuote.dialogue.txt" ; B0D8B6
      dialogueChapter05SigurdMagonBattleQuote .include "text/dialogue/compiled/Chapter05/SigurdMagonBattleQuote.dialogue.txt" ; B0D990
      dialogueChapter05SigurdReptorBattleQuote .include "text/dialogue/compiled/Chapter05/SigurdReptorBattleQuote.dialogue.txt" ; B0D9B9
      dialogueChapter05AidaReptorBattleQuote .include "text/dialogue/compiled/Chapter05/AidaReptorBattleQuote.dialogue.txt" ; B0DB71

      dialogueChapter06IucharDanannBattleQuote .include "text/dialogue/compiled/Chapter06/IucharDanannBattleQuote.dialogue.txt" ; B0DBD0
      dialogueChapter06IucharbaDanannBattleQuote .include "text/dialogue/compiled/Chapter06/IucharbaDanannBattleQuote.dialogue.txt" ; B0DC39
      dialogueChapter06IucharIucharbaBattleQuote .include "text/dialogue/compiled/Chapter06/IucharIucharbaBattleQuote.dialogue.txt" ; B0DCBE
      dialogueChapter06LarceiCreidne_IucharBattleQuote .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharBattleQuote.dialogue.txt" ; B0DD49
      dialogueChapter06LarceiCreidne_IucharbaBattleQuote .include "text/dialogue/compiled/Chapter06/LarceiCreidne_IucharbaBattleQuote.dialogue.txt" ; B0DD77
      dialogueChapter06SeliphDanannBattleQuote .include "text/dialogue/compiled/Chapter06/SeliphDanannBattleQuote.dialogue.txt" ; B0DDA2

      dialogueChapter07ArthurAmid_TineLindaBattleQuote .include "text/dialogue/compiled/Chapter07/ArthurAmid_TineLindaBattleQuote.dialogue.txt" ; B0DE30
      dialogueChapter07AresBramselBattleQuote .include "text/dialogue/compiled/Chapter07/AresBramselBattleQuote.dialogue.txt" ; B0DE78
      dialogueChapter07AresJavarroBattleQuote .include "text/dialogue/compiled/Chapter07/AresJavarroBattleQuote.dialogue.txt" ; B0DEFA
      dialogueChapter07TineLinda_BloomBattleQuote .include "text/dialogue/compiled/Chapter07/TineLinda_BloomBattleQuote.dialogue.txt" ; B0DF4C
      dialogueChapter07ArthurAmid_BloomBattleQuote .include "text/dialogue/compiled/Chapter07/ArthurAmid_BloomBattleQuote.dialogue.txt" ; B0DF90
      dialogueChapter07LeifBloomBattleQuote .include "text/dialogue/compiled/Chapter07/LeifBloomBattleQuote.dialogue.txt" ; B0E01A

      dialogueChapter08FebalAsaello_BloomBattleQuote .include "text/dialogue/compiled/Chapter08/FebalAsaello_BloomBattleQuote.dialogue.txt" ; B0E09C
      dialogueChapter08TineLinda_IshtarBattleQuote .include "text/dialogue/compiled/Chapter08/TineLinda_IshtarBattleQuote.dialogue.txt" ; B0E115
      dialogueChapter08TineLinda_BloomBattleQuote .include "text/dialogue/compiled/Chapter08/TineLinda_BloomBattleQuote.dialogue.txt" ; B0E181
      dialogueChapter08SeliphBloomBattleQuote .include "text/dialogue/compiled/Chapter08/SeliphBloomBattleQuote.dialogue.txt" ; B0E1E8
      dialogueChapter08UnusedPattyFebalBattleQuote .include "text/dialogue/compiled/Chapter08/UnusedPattyFebalBattleQuote.dialogue.txt" ; B0E27D

      dialogueChapter09LeifAltenaBattleQuote .include "text/dialogue/compiled/Chapter09/LeifAltenaBattleQuote.dialogue.txt" ; B0E2A8
      dialogueChapter09FinnAltenaBattleQuote .include "text/dialogue/compiled/Chapter09/FinnAltenaBattleQuote.dialogue.txt" ; B0E317
      dialogueChapter09UnusedAltenaArionBattleQuote .include "text/dialogue/compiled/Chapter09/UnusedAltenaArionBattleQuote.dialogue.txt" ; B0E363
      dialogueChapter09LeifTravantBattleQuote .include "text/dialogue/compiled/Chapter09/LeifTravantBattleQuote.dialogue.txt" ; B0E3EC
      dialogueChapter09FinnTravantBattleQuote .include "text/dialogue/compiled/Chapter09/FinnTravantBattleQuote.dialogue.txt" ; B0E4F7
      dialogueChapter09SeliphArionBattleQuote .include "text/dialogue/compiled/Chapter09/SeliphArionBattleQuote.dialogue.txt" ; B0E58E
      dialogueChapter10TineLinda_HildaBattleQuote .include "text/dialogue/compiled/Chapter10/TineLinda_HildaBattleQuote.dialogue.txt" ; B0E61E
      dialogueChapter10SeliphHildaBattleQuote .include "text/dialogue/compiled/Chapter10/SeliphHildaBattleQuote.dialogue.txt" ; B0E72D

      dialogueChapterFinalIuchar_BrianBattleQuote .include "text/dialogue/compiled/ChapterFinal/Iuchar_BrianBattleQuote.dialogue.txt" ; B0E769
      dialogueChapterFinalIucharba_BrianBattleQuote .include "text/dialogue/compiled/ChapterFinal/Iucharba_BrianBattleQuote.dialogue.txt" ; B0E7F7
      dialogueChapterFinalTineLinda_HildaBattleQuote .include "text/dialogue/compiled/ChapterFinal/TineLinda_HildaBattleQuote.dialogue.txt" ; B0E889
      dialogueChapterFinalArthur_HildaBattleQuote .include "text/dialogue/compiled/ChapterFinal/Arthur_HildaBattleQuote.dialogue.txt" ; B0E906
      dialogueChapterFinalFebal_ScipioBattleQuote .include "text/dialogue/compiled/ChapterFinal/Febal_ScipioBattleQuote.dialogue.txt" ; B0E99D
      dialogueChapterFinalLester_ScipioBattleQuote .include "text/dialogue/compiled/ChapterFinal/Lester_ScipioBattleQuote.dialogue.txt" ; B0EA3C
      dialogueChapterFinalTineLinda_IshtarBattleQuote .include "text/dialogue/compiled/ChapterFinal/TineLinda_IshtarBattleQuote.dialogue.txt" ; B0EADE
      dialogueChapterFinalSeliph_ManfroyBattleQuote .include "text/dialogue/compiled/ChapterFinal/Seliph_ManfroyBattleQuote.dialogue.txt" ; B0EB80
      dialogueChapterFinalAltena_ArionBattleQuote .include "text/dialogue/compiled/ChapterFinal/Altena_ArionBattleQuote.dialogue.txt" ; B0ED61

      dialogueEpilogueLover_Diarmuid_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Diarmuid_Peppy.dialogue.txt" ; B0EDB3
      dialogueEpilogueLover_Diarmuid_Noble .include "text/dialogue/compiled/Epilogue/Lover_Diarmuid_Noble.dialogue.txt" ; B0EE5A
      dialogueEpilogueLover_Tristan_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Tristan_Peppy.dialogue.txt" ; B0EF04
      dialogueEpilogueLover_Tristan_Noble .include "text/dialogue/compiled/Epilogue/Lover_Tristan_Noble.dialogue.txt" ; B0EFB1
      dialogueEpilogueLover_JamkeSon_Peppy .include "text/dialogue/compiled/Epilogue/Lover_JamkeSon_Peppy.dialogue.txt" ; B0F049
      dialogueEpilogueLover_JamkeSon_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_JamkeSon_CreidneLarcei.dialogue.txt" ; B0F0F5
      dialogueEpilogueLover_JamkeSon_Noble .include "text/dialogue/compiled/Epilogue/Lover_JamkeSon_Noble.dialogue.txt" ; B0F1F1
      dialogueEpilogueLover_Febal_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Febal_Peppy.dialogue.txt" ; B0F2E5
      dialogueEpilogueLover_Febal_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Febal_CreidneLarcei.dialogue.txt" ; B0F36D
      dialogueEpilogueLover_Febal_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_Febal_MuirneLana.dialogue.txt" ; B0F3FA
      dialogueEpilogueLover_Febal_Noble .include "text/dialogue/compiled/Epilogue/Lover_Febal_Noble.dialogue.txt" ; B0F486
      dialogueEpilogueLover_Lester_BrigidChildrenDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Lester_BrigidChildrenDead_Peppy.dialogue.txt" ; B0F513
      dialogueEpilogueLover_Lester_BrigidChildrenDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_Lester_BrigidChildrenDead_Noble.dialogue.txt" ; B0F598
      dialogueEpilogueLover_Lester_BrigidChildrenAlive_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Lester_BrigidChildrenAlive_Peppy.dialogue.txt" ; B0F60D
      dialogueEpilogueLover_Lester_BrigidChildrenAlive_Noble .include "text/dialogue/compiled/Epilogue/Lover_Lester_BrigidChildrenAlive_Noble.dialogue.txt" ; B0F64E
      dialogueEpilogueLover_AmidArthur_Peppy .include "text/dialogue/compiled/Epilogue/Lover_AmidArthur_Peppy.dialogue.txt" ; B0F694
      dialogueEpilogueLover_AmidArthur_NobleA .include "text/dialogue/compiled/Epilogue/Lover_AmidArthur_NobleA.dialogue.txt" ; B0F6FF
      dialogueEpilogueLover_AmidArthur_NobleB .include "text/dialogue/compiled/Epilogue/Lover_AmidArthur_NobleB.dialogue.txt" ; B0F779
      dialogueEpilogueLover_LexSon_Peppy .include "text/dialogue/compiled/Epilogue/Lover_LexSon_Peppy.dialogue.txt" ; B0F7F4
      dialogueEpilogueLover_LexSon_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_LexSon_CreidneLarcei.dialogue.txt" ; B0F86D
      dialogueEpilogueLover_LexSon_Noble .include "text/dialogue/compiled/Epilogue/Lover_LexSon_Noble.dialogue.txt" ; B0F8F1
      dialogueEpilogueLover_Iuchar_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Iuchar_Peppy.dialogue.txt" ; B0F96A
      dialogueEpilogueLover_Iuchar_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Iuchar_CreidneLarcei.dialogue.txt" ; B0F9E5
      dialogueEpilogueLover_Iuchar_Noble .include "text/dialogue/compiled/Epilogue/Lover_Iuchar_Noble.dialogue.txt" ; B0FA6C
      dialogueEpilogueLover_Iucharba_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Iucharba_Peppy.dialogue.txt" ; B0FADF
      dialogueEpilogueLover_Iucharba_Noble .include "text/dialogue/compiled/Epilogue/Lover_Iucharba_Noble.dialogue.txt" ; B0FB80
      dialogueEpilogueLover_ClaudeSon_Peppy .include "text/dialogue/compiled/Epilogue/Lover_ClaudeSon_Peppy.dialogue.txt" ; B0FC20
      dialogueEpilogueLover_ClaudeSon_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_ClaudeSon_CreidneLarcei.dialogue.txt" ; B0FCA1
      dialogueEpilogueLover_ClaudeSon_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_ClaudeSon_MuirneLana.dialogue.txt" ; B0FD27
      dialogueEpilogueLover_ClaudeSon_LindaTine .include "text/dialogue/compiled/Epilogue/Lover_ClaudeSon_LindaTine.dialogue.txt" ; B0FDB0
      dialogueEpilogueLover_ClaudeSon_JeanneNanna .include "text/dialogue/compiled/Epilogue/Lover_ClaudeSon_JeanneNanna.dialogue.txt" ; B0FE32

      .dsection ModBankB0Section ; for mods: mod/mod.asm

      #END_BANK $B0

    .here

    * = $318000
    .logical $B18000

      .include "events/ChapterPrologue/EventPrologueOpening.asm"
      .include "events/ChapterPrologue/EventPrologueEdainAbduction.asm"
      .include "events/ChapterPrologue/EventPrologueQuanGroupSpawn.asm"
      .include "events/ChapterPrologue/EventPrologueLexAzelSpawn.asm"
      .include "events/ChapterPrologue/EventPrologueYngviSeized.asm"
      .include "events/ChapterPrologue/EventPrologueEvansSpawn.asm"
      .include "events/ChapterPrologue/EventPrologueArvisSpawn.asm"
      .include "events/ChapterPrologue/EventPrologueEnding.asm"
      .include "events/ChapterPrologue/EventPrologueSigurdHomeCastle.asm"
      .include "events/ChapterPrologue/EventPrologue00A.asm"
      .include "events/ChapterPrologue/EventPrologue00B.asm"
      .include "events/ChapterPrologue/EventPrologue00C.asm"
      .include "events/ChapterPrologue/EventPrologue00D.asm"
      .include "events/ChapterPrologue/EventPrologue00E.asm"
      .include "events/ChapterPrologue/EventPrologue00F.asm"
      .include "events/ChapterPrologue/EventPrologue010.asm"
      .include "events/ChapterPrologue/EventPrologue011.asm"
      .include "events/ChapterPrologue/EventPrologue012.asm"
      .include "events/ChapterPrologue/EventPrologueSigurdArvisTalk.asm"
      .include "events/ChapterPrologue/EventPrologueVillage1.asm"
      .include "events/ChapterPrologue/EventPrologueVillage2.asm"
      .include "events/ChapterPrologue/EventPrologueVillage4.asm"
      .include "events/ChapterPrologue/EventPrologueVillage3.asm"
      .include "events/ChapterPrologue/EventPrologueVillageSpeedRing.asm"
      .include "events/ChapterPrologue/EventPrologueQuanDied.asm"
      .include "events/ChapterPrologue/EventPrologueEthlynDied.asm"
      .include "events/ChapterPrologue/EventPrologueFinnDied.asm"
      .include "events/ChapterPrologue/EventPrologue01C.asm"
      .include "events/ChapterPrologue/EventPrologue01D.asm"
      .include "events/ChapterPrologue/EventPrologue01E.asm"
      .include "events/ChapterPrologue/EventPrologue01F.asm"

      dialogueChapterPrologueOpening1 .include "text/dialogue/compiled/ChapterPrologue/Opening1.dialogue.txt" ; B18771
      dialogueChapterPrologueOpening2 .include "text/dialogue/compiled/ChapterPrologue/Opening2.dialogue.txt" ; B18874
      dialogueChapterPrologueMunnirMidirBattleQuote .include "text/dialogue/compiled/ChapterPrologue/MunnirMidirBattleQuote.dialogue.txt" ; B18E93
      dialogueChapterPrologueMidirCutsceneDeath .include "text/dialogue/compiled/ChapterPrologue/MidirCutsceneDeath.dialogue.txt" ; B18ECD
      dialogueChapterPrologueMunnirEdainCaptured .include "text/dialogue/compiled/ChapterPrologue/MunnirEdainCaptured.dialogue.txt" ; B18EF7
      dialogueChapterPrologueMunnirLowerBridge .include "text/dialogue/compiled/ChapterPrologue/MunnirLowerBridge.dialogue.txt" ; B1901C
      dialogueChapterPrologueMunnirHurryUp .include "text/dialogue/compiled/ChapterPrologue/MunnirHurryUp.dialogue.txt" ; B19067
      dialogueChapterPrologueDaireYngviTakeover .include "text/dialogue/compiled/ChapterPrologue/DaireYngviTakeover.dialogue.txt" ; B190A5
      dialogueChapterPrologueQuanGroupSpawn .include "text/dialogue/compiled/ChapterPrologue/QuanGroupSpawn.dialogue.txt" ; B190DC
      dialogueChapterPrologueDaireBattleQuote .include "text/dialogue/compiled/ChapterPrologue/DaireBattleQuote.dialogue.txt" ; B19291
      dialogueChapterPrologueYngviSeized .include "text/dialogue/compiled/ChapterPrologue/YngviSeized.dialogue.txt" ; B192C5
      dialogueChapterPrologueEvansSpawn .include "text/dialogue/compiled/ChapterPrologue/EvansSpawn.dialogue.txt" ; B19403
      dialogueChapterPrologueEnding2 .include "text/dialogue/compiled/ChapterPrologue/Ending2.dialogue.txt" ; B1946F
      dialogueChapterPrologueMunnirAttackCastle .include "text/dialogue/compiled/ChapterPrologue/MunnirAttackCastle.dialogue.txt" ; B195BC
      dialogueChapterPrologueGerrardBattleQuote .include "text/dialogue/compiled/ChapterPrologue/GerrardBattleQuote.dialogue.txt" ; B195FA
      dialogueChapterPrologueMunnirGerrardConversation .include "text/dialogue/compiled/ChapterPrologue/MunnirGerrardConversation.dialogue.txt" ; B19616
      dialogueChapterPrologueLexAzelSpawn .include "text/dialogue/compiled/ChapterPrologue/LexAzelSpawn.dialogue.txt" ; B1978A
      dialogueChapterPrologueEnding1 .include "text/dialogue/compiled/ChapterPrologue/Ending1.dialogue.txt" ; B1998E
      dialogueChapterPrologueUnusedEnding1Copy .include "text/dialogue/compiled/ChapterPrologue/UnusedEnding1Copy.dialogue.txt" ; B19A5C

      dialogueChapterPrologueSigurdHomeCastle .include "text/dialogue/compiled/ChapterPrologue/SigurdHomeCastle.dialogue.txt" ; B19B2A
      dialogueChapterPrologueVillage1 .include "text/dialogue/compiled/ChapterPrologue/Village1.dialogue.txt" ; B19B9B
      dialogueChapterPrologueVillage2 .include "text/dialogue/compiled/ChapterPrologue/Village2.dialogue.txt" ; B19C32
      dialogueChapterPrologueVillage4 .include "text/dialogue/compiled/ChapterPrologue/Village4.dialogue.txt" ; B19CED
      dialogueChapterPrologueVillage3 .include "text/dialogue/compiled/ChapterPrologue/Village3.dialogue.txt" ; B19D8D
      dialogueChapterPrologueVillageSpeedRing .include "text/dialogue/compiled/ChapterPrologue/VillageSpeedRing.dialogue.txt" ; B19E87
      dialogueChapterPrologueArvisSpawn .include "text/dialogue/compiled/ChapterPrologue/ArvisSpawn.dialogue.txt" ; B19F26
      dialogueChapterPrologueArvisSigurdTalkAzelAlive .include "text/dialogue/compiled/ChapterPrologue/ArvisSigurdTalkAzelAlive.dialogue.txt" ; B19F88
      dialogueChapterPrologueArvisSigurdTalkAzelDead .include "text/dialogue/compiled/ChapterPrologue/ArvisSigurdTalkAzelDead.dialogue.txt" ; B1A1F1

      .dsection ChapterFinalEventsSection
      .dsection ChapterFinalEventDataSection

      dialogueChapter07Opening1 .include "text/dialogue/compiled/Chapter07/Opening1.dialogue.txt" ; B1AC01
      dialogueChapter07Opening2 .include "text/dialogue/compiled/Chapter07/Opening2.dialogue.txt" ; B1AE96
      dialogueChapter07Opening3 .include "text/dialogue/compiled/Chapter07/Opening3.dialogue.txt" ; B1AF75
      dialogueChapter07Opening4 .include "text/dialogue/compiled/Chapter07/Opening4.dialogue.txt" ; B1AFD0
      dialogueChapter07Opening5 .include "text/dialogue/compiled/Chapter07/Opening5.dialogue.txt" ; B1B061
      dialogueChapter07Opening6 .include "text/dialogue/compiled/Chapter07/Opening6.dialogue.txt" ; B1B18D
      dialogueChapter07BramselWaiting1 .include "text/dialogue/compiled/Chapter07/BramselWaiting1.dialogue.txt" ; B1B302
      dialogueChapter07BramselWaiting2 .include "text/dialogue/compiled/Chapter07/BramselWaiting2.dialogue.txt" ; B1B400
      dialogueChapter07AedSeized .include "text/dialogue/compiled/Chapter07/AedSeized.dialogue.txt" ; B1B609
      dialogueChapter07MergenSpawn1 .include "text/dialogue/compiled/Chapter07/MergenSpawn1.dialogue.txt" ; B1B7DE
      dialogueChapter07AresThreatensBramsel .include "text/dialogue/compiled/Chapter07/AresThreatensBramsel.dialogue.txt" ; B1B8C7
      dialogueChapter07MergenSpawn2 .include "text/dialogue/compiled/Chapter07/MergenSpawn2.dialogue.txt" ; B1BB67
      dialogueChapter07MergenSeized .include "text/dialogue/compiled/Chapter07/MergenSeized.dialogue.txt" ; B1BD20
      dialogueChapter07UlsterSpawn1 .include "text/dialogue/compiled/Chapter07/UlsterSpawn1.dialogue.txt" ; B1BEA3
      dialogueChapter07UlsterSpawn2 .include "text/dialogue/compiled/Chapter07/UlsterSpawn2.dialogue.txt" ; B1BF42
      dialogueChapter07UlsterSpawn3 .include "text/dialogue/compiled/Chapter07/UlsterSpawn3.dialogue.txt" ; B1C02F
      dialogueChapter07UlsterSpawn4 .include "text/dialogue/compiled/Chapter07/UlsterSpawn4.dialogue.txt" ; B1C058
      dialogueChapter07BloomCharge .include "text/dialogue/compiled/Chapter07/BloomCharge.dialogue.txt" ; B1C1FF
      dialogueChapter07AresRecruitment1 .include "text/dialogue/compiled/Chapter07/AresRecruitment1.dialogue.txt" ; B1C22C
      dialogueChapter07AresRecruitment2 .include "text/dialogue/compiled/Chapter07/AresRecruitment2.dialogue.txt" ; B1C321
      dialogueChapter07BanbaDialogue .include "text/dialogue/compiled/Chapter07/BanbaDialogue.dialogue.txt" ; B1C4F2
      dialogueChapter07TineLinda_Dialogue .include "text/dialogue/compiled/Chapter07/TineLinda_Dialogue.dialogue.txt" ; B1C557
      dialogueChapter07DahnaSeized1 .include "text/dialogue/compiled/Chapter07/DahnaSeized1.dialogue.txt" ; B1C5BF
      dialogueChapter07DahnaSeized2 .include "text/dialogue/compiled/Chapter07/DahnaSeized2.dialogue.txt" ; B1C776
      dialogueChapter07AresDahnaVisit .include "text/dialogue/compiled/Chapter07/AresDahnaVisit.dialogue.txt" ; B1C7A4
      dialogueChapter07ArthurAmid_TineLindaTalk .include "text/dialogue/compiled/Chapter07/ArthurAmid_TineLindaTalk.dialogue.txt" ; B1C8CB
      dialogueChapter07LeinsterSeized .include "text/dialogue/compiled/Chapter07/LeinsterSeized.dialogue.txt" ; B1CB51
      dialogueChapter07Ending .include "text/dialogue/compiled/Chapter07/Ending.dialogue.txt" ; B1CB9A
      dialogueChapter07KutuzovFenrirFound .include "text/dialogue/compiled/Chapter07/KutuzovFenrirFound.dialogue.txt" ; B1CCFF
      dialogueChapter07BanbaTriangleAttack .include "text/dialogue/compiled/Chapter07/BanbaTriangleAttack.dialogue.txt" ; B1CD7C

      .word $02C5

      dialogueChapter07FotlaTriangleAttack .include "text/dialogue/compiled/Chapter07/FotlaTriangleAttack.dialogue.txt" ; B1CDA8
      dialogueChapter07EriuTriangleAttack .include "text/dialogue/compiled/Chapter07/EriuTriangleAttack.dialogue.txt" ; B1CDD0
      dialogueChapter07VillageSpeedRing .include "text/dialogue/compiled/Chapter07/VillageSpeedRing.dialogue.txt" ; B1CDF9
      dialogueChapter07VillageWardbladeAnyone .include "text/dialogue/compiled/Chapter07/VillageWardbladeAnyone.dialogue.txt" ; B1CE7C
      dialogueChapter07Village1 .include "text/dialogue/compiled/Chapter07/Village1.dialogue.txt" ; B1CEBB
      dialogueChapter07Village2 .include "text/dialogue/compiled/Chapter07/Village2.dialogue.txt" ; B1CF4C
      dialogueChapter07Village3 .include "text/dialogue/compiled/Chapter07/Village3.dialogue.txt" ; B1CFFB
      dialogueChapter07VillageShieldRing .include "text/dialogue/compiled/Chapter07/VillageShieldRing.dialogue.txt" ; B1D08A
      dialogueChapter07KutuzovBattleQuote .include "text/dialogue/compiled/Chapter07/KutuzovBattleQuote.dialogue.txt" ; B1D216
      dialogueChapter07LizaBattleQuote .include "text/dialogue/compiled/Chapter07/LizaBattleQuote.dialogue.txt" ; B1D25B
      dialogueChapter07IshtoreBattleQuoteLizaDead .include "text/dialogue/compiled/Chapter07/IshtoreBattleQuoteLizaDead.dialogue.txt" ; B1D2AA
      dialogueChapter07IshtoreBattleQuoteLizaAlive .include "text/dialogue/compiled/Chapter07/IshtoreBattleQuoteLizaAlive.dialogue.txt" ; B1D2CC
      dialogueChapter07JavarroBattleQuote .include "text/dialogue/compiled/Chapter07/JavarroBattleQuote.dialogue.txt" ; B1D2EB
      dialogueChapter07BramselBattleQuote .include "text/dialogue/compiled/Chapter07/BramselBattleQuote.dialogue.txt" ; B1D307
      dialogueChapter07BanbaBattleQuote .include "text/dialogue/compiled/Chapter07/BanbaBattleQuote.dialogue.txt" ; B1D342
      dialogueChapter07FotlaBattleQuote .include "text/dialogue/compiled/Chapter07/FotlaBattleQuote.dialogue.txt" ; B1D35B
      dialogueChapter07EriuBattleQuote .include "text/dialogue/compiled/Chapter07/EriuBattleQuote.dialogue.txt" ; B1D372
      dialogueChapter07TineLinda_BattleQuote .include "text/dialogue/compiled/Chapter07/TineLinda_BattleQuote.dialogue.txt" ; B1D38C
      dialogueChapter07BloomBattleQuote .include "text/dialogue/compiled/Chapter07/BloomBattleQuote.dialogue.txt" ; B1D3A0

      .include "events/Chapter09/EventChapter09Opening.asm"
      .include "events/Chapter09/EventChapter09AltenaCharge.asm"
      .include "events/Chapter09/EventChapter09HannibalDefend.asm"
      .include "events/Chapter09/EventChapter09CoirpreHostage.asm"
      .include "events/Chapter09/EventChapter09LeifAltenaTalk.asm"
      .include "events/Chapter09/EventChapter09AltenaRespawn.asm"
      .include "events/Chapter09/EventChapter09TravantSpawnAltenaDead.asm"
      .include "events/Chapter09/EventChapter09HannibalCharge.asm"
      .include "events/Chapter09/EventChapter09SeliphAltenaTalk.asm"
      .include "events/Chapter09/EventChapter09HannibalNotRecruited.asm"
      .include "events/Chapter09/EventChapter09LutetiaSeized.asm"
      .include "events/Chapter09/EventChapter09CoirpreCharlot_HannibalTalk.asm"
      .include "events/Chapter09/EventChapter09GalatiaSpawn.asm"
      .include "events/Chapter09/EventChapter09GalatiaSeized.asm"
      .include "events/Chapter09/EventChapter09ThraciaSpawn.asm"
      .include "events/Chapter09/EventChapter09ArionCharge.asm"
      .include "events/Chapter09/EventChapter09ArionDied.asm"
      .include "events/Chapter09/EventChapter09ThraciaSeized.asm"
      .include "events/Chapter09/EventChapter09Village1.asm"
      .include "events/Chapter09/EventChapter09Village2.asm"
      .include "events/Chapter09/EventChapter09Village3.asm"
      .include "events/Chapter09/EventChapter09Village4.asm"
      .include "events/Chapter09/EventChapter09VillageBarrierRing.asm"
      .include "events/Chapter09/EventChapter09Village5.asm"
      .include "events/Chapter09/EventChapter09_161.asm"
      .include "events/Chapter09/EventChapter09CharlotHannibalAdjacent.asm"
      .include "events/Chapter09/EventChapter09Village4Special.asm"
      .include "events/Chapter09/EventChapter09HawkLutetiaVisit.asm"
      .include "events/Chapter09/EventChapter09_168.asm"

      .include "events/ChapterFinal/EventChapterFinalOpening.asm"
      .include "events/ChapterFinal/EventChapterFinalEddaSeized.asm"
      .include "events/ChapterFinal/EventChapterFinalDozelSpawn.asm"
      .include "events/ChapterFinal/EventChapterFinalDozelSeized.asm"
      .include "events/ChapterFinal/EventChapterFinalFrisiaSpawn.asm"
      .include "events/ChapterFinal/EventChapterFinalYngviSpawn.asm"
      .include "events/ChapterFinal/EventChapterFinalFrisiaSeized.asm"
      .include "events/ChapterFinal/EventChapterFinalBelhallaSpawn.asm"
      .include "events/ChapterFinal/EventChapterFinalThraciaSpawn.asm"
      .include "events/ChapterFinal/EventChapterFinal_197.asm"
      .include "events/ChapterFinal/EventChapterFinalSeliphJuliaTalkManfroyDead.asm"
      .include "events/ChapterFinal/EventChapterFinalAltenaArionTalk.asm"
      .include "events/ChapterFinal/EventChapterFinalVelthomerSeized.asm"
      .include "events/ChapterFinal/EventChapterFinalJuliaVelthomerVisit.asm"
      .include "events/ChapterFinal/EventChapterFinalEnding.asm"
      .include "events/ChapterFinal/EventChapterFinalVillage1.asm"
      .include "events/ChapterFinal/EventChapterFinalVillage2.asm"
      .include "events/ChapterFinal/EventChapterFinalSeliphJuliaTalkManfroyAlive.asm"
      .include "events/ChapterFinal/EventChapterFinalJuliusDied.asm"
      .include "events/ChapterFinal/EventChapterFinal_1A1.asm"
      .include "events/ChapterFinal/EventChapterFinal_1A2.asm"

      .dsection FinalChapterJuliaRecruitmentASMCSection

      dialogueEpilogue_Febal .include "text/dialogue/compiled/Epilogue/Febal.dialogue.txt" ; B1E8EF
      dialogueEpilogue_Febal_WithLover .include "text/dialogue/compiled/Epilogue/Febal_WithLover.dialogue.txt" ; B1E8F5
      dialogueEpilogue_Piece_Febal .include "text/dialogue/compiled/Epilogue/Piece_Febal.dialogue.txt" ; B1E900
      dialogueEpilogue_Patty_FebalDead .include "text/dialogue/compiled/Epilogue/Patty_FebalDead.dialogue.txt" ; B1E9E6
      dialogueEpilogue_Patty_FebalAlive .include "text/dialogue/compiled/Epilogue/Patty_FebalAlive.dialogue.txt" ; B1EAC3
      dialogueEpilogue_Patty_LoverDead .include "text/dialogue/compiled/Epilogue/Patty_LoverDead.dialogue.txt" ; B1EBB3
      dialogueEpilogue_Lester_BrigidChildrenDead .include "text/dialogue/compiled/Epilogue/Lester_BrigidChildrenDead.dialogue.txt" ; B1EBB9
      dialogueEpilogue_Lester_BrigidChildrenDead_WithLover .include "text/dialogue/compiled/Epilogue/Lester_BrigidChildrenDead_WithLover.dialogue.txt" ; B1EBBF
      dialogueEpilogue_Lester_BrigidChildrenAlive .include "text/dialogue/compiled/Epilogue/Lester_BrigidChildrenAlive.dialogue.txt" ; B1EBCA
      dialogueEpilogue_Lester_BrigidChildrenAlive_WithLover .include "text/dialogue/compiled/Epilogue/Lester_BrigidChildrenAlive_WithLover.dialogue.txt" ; B1EBD0
      dialogueEpilogue_Piece_Lester_BrigidChildrenDead .include "text/dialogue/compiled/Epilogue/Piece_Lester_BrigidChildrenDead.dialogue.txt" ; B1EBDB
      dialogueEpilogue_Piece_Lester_BrigidChildrenAlive .include "text/dialogue/compiled/Epilogue/Piece_Lester_BrigidChildrenAlive.dialogue.txt" ; B1ECB7
      dialogueEpilogue_Lana_YngviChildrenDead .include "text/dialogue/compiled/Epilogue/Lana_YngviChildrenDead.dialogue.txt" ; B1ED4E
      dialogueEpilogue_Lana_YngviChildrenAlive_LoverDead .include "text/dialogue/compiled/Epilogue/Lana_YngviChildrenAlive_LoverDead.dialogue.txt" ; B1EE15
      dialogueEpilogue_Lana_YngviChildrenAlive_LesterDead .include "text/dialogue/compiled/Epilogue/Lana_YngviChildrenAlive_LesterDead.dialogue.txt" ; B1EEB6
      dialogueEpilogue_Lana_YngviChildrenAlive_LesterAlive .include "text/dialogue/compiled/Epilogue/Lana_YngviChildrenAlive_LesterAlive.dialogue.txt" ; B1EED0
      dialogueEpilogue_Piece_Lana_Start .include "text/dialogue/compiled/Epilogue/Piece_Lana_Start.dialogue.txt" ; B1EEF3
      dialogueEpilogue_Piece_Lana_End .include "text/dialogue/compiled/Epilogue/Piece_Lana_End.dialogue.txt" ; B1EF23
      dialogueEpilogue_AmidArthur .include "text/dialogue/compiled/Epilogue/AmidArthur.dialogue.txt" ; B1EF75
      dialogueEpilogue_AmidArthur_WithLover .include "text/dialogue/compiled/Epilogue/AmidArthur_WithLover.dialogue.txt" ; B1EF7B
      dialogueEpilogue_Piece_AmidArthur .include "text/dialogue/compiled/Epilogue/Piece_AmidArthur.dialogue.txt" ; B1EF86
      dialogueEpilogue_LindaTine_BrotherDead .include "text/dialogue/compiled/Epilogue/LindaTine_BrotherDead.dialogue.txt" ; B1F069
      dialogueEpilogue_LindaTine_BrotherAlive_LoverDead .include "text/dialogue/compiled/Epilogue/LindaTine_BrotherAlive_LoverDead.dialogue.txt" ; B1F0FC
      dialogueEpilogue_LindaTine_BrotherAlive .include "text/dialogue/compiled/Epilogue/LindaTine_BrotherAlive.dialogue.txt" ; B1F178
      dialogueEpilogue_LexSon .include "text/dialogue/compiled/Epilogue/LexSon.dialogue.txt" ; B1F1F0
      dialogueEpilogue_LexSon_WithLover .include "text/dialogue/compiled/Epilogue/LexSon_WithLover.dialogue.txt" ; B1F1F6
      dialogueEpilogue_Piece_LexChild .include "text/dialogue/compiled/Epilogue/Piece_LexChild.dialogue.txt" ; B1F201
      dialogueEpilogue_LexDaughter_BrotherDead .include "text/dialogue/compiled/Epilogue/LexDaughter_BrotherDead.dialogue.txt" ; B1F2FF
      dialogueEpilogue_LexDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/LexDaughter_BrotherAlive.dialogue.txt" ; B1F305
      dialogueEpilogue_LexDaughter_BrotherAlive_LoverDead .include "text/dialogue/compiled/Epilogue/LexDaughter_BrotherAlive_LoverDead.dialogue.txt" ; B1F3A9
      dialogueEpilogue_Iuchar .include "text/dialogue/compiled/Epilogue/Iuchar.dialogue.txt" ; B1F45C
      dialogueEpilogue_Iuchar_WithLover .include "text/dialogue/compiled/Epilogue/Iuchar_WithLover.dialogue.txt" ; B1F462
      dialogueEpilogue_Piece_Iuchar .include "text/dialogue/compiled/Epilogue/Piece_Iuchar.dialogue.txt" ; B1F46D
      dialogueEpilogue_Iucharba .include "text/dialogue/compiled/Epilogue/Iucharba.dialogue.txt" ; B1F5CF
      dialogueEpilogue_Iucharba_WithLover .include "text/dialogue/compiled/Epilogue/Iucharba_WithLover.dialogue.txt" ; B1F5D5
      dialogueEpilogue_Piece_Iucharba .include "text/dialogue/compiled/Epilogue/Piece_Iucharba.dialogue.txt" ; B1F5E0
      dialogueEpilogue_ClaudeSon .include "text/dialogue/compiled/Epilogue/ClaudeSon.dialogue.txt" ; B1F6C8
      dialogueEpilogue_ClaudeSon_WithLover .include "text/dialogue/compiled/Epilogue/ClaudeSon_WithLover.dialogue.txt" ; B1F6CE
      dialogueEpilogue_Piece_ClaudeChild .include "text/dialogue/compiled/Epilogue/Piece_ClaudeChild.dialogue.txt" ; B1F6D9
      dialogueEpilogue_ClaudeDaughter_BrotherDead .include "text/dialogue/compiled/Epilogue/ClaudeDaughter_BrotherDead.dialogue.txt" ; B1F775
      dialogueEpilogue_ClaudeDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/ClaudeDaughter_BrotherAlive.dialogue.txt" ; B1F77B
      dialogueEpilogue_ClaudeDaughter_BrotherAlive_LoverDead .include "text/dialogue/compiled/Epilogue/ClaudeDaughter_BrotherAlive_LoverDead.dialogue.txt" ; B1F786
      dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/Piece_ClaudeDaughter_BrotherAlive.dialogue.txt" ; B1F7A1
      dialogueEpilogue_Piece_ClaudeDaughter_End .include "text/dialogue/compiled/Epilogue/Piece_ClaudeDaughter_End.dialogue.txt" ; B1F7E8
      dialogueEpilogueLover_AzelSon_Peppy .include "text/dialogue/compiled/Epilogue/Lover_AzelSon_Peppy.dialogue.txt" ; B1F82E
      dialogueEpilogueLover_AzelSon_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_AzelSon_CreidneLarcei.dialogue.txt" ; B1F89B
      dialogueEpilogueLover_AzelSon_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_AzelSon_MuirneLana.dialogue.txt" ; B1F915
      dialogueEpilogueLover_AzelSon_LindaTine .include "text/dialogue/compiled/Epilogue/Lover_AzelSon_LindaTine.dialogue.txt" ; B1F985
      dialogueEpilogueLover_AzelSon_JeanneNanna .include "text/dialogue/compiled/Epilogue/Lover_AzelSon_JeanneNanna.dialogue.txt" ; B1F9F1
      dialogueEpilogueLover_Oifey_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Oifey_Peppy.dialogue.txt" ; B1FA5E
      dialogueEpilogueLover_Oifey_Noble .include "text/dialogue/compiled/Epilogue/Lover_Oifey_Noble.dialogue.txt" ; B1FB1F
      dialogueEpilogueLover_Ced_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Ced_Peppy.dialogue.txt" ; B1FBE0
      dialogueEpilogueLover_Ced_Noble .include "text/dialogue/compiled/Epilogue/Lover_Ced_Noble.dialogue.txt" ; B1FC4B
      dialogueEpilogueLover_LewynSon_Peppy .include "text/dialogue/compiled/Epilogue/Lover_LewynSon_Peppy.dialogue.txt" ; B1FCB9
      dialogueEpilogueLover_LewynSon_Noble .include "text/dialogue/compiled/Epilogue/Lover_LewynSon_Noble.dialogue.txt" ; B1FD2B

      .dsection ModBankB1Section ; for mods: mod/mod.asm

      #END_BANK $B1

    .here

    * = $328000
    .logical $B28000

      .dsection Chapter06EventsSection
      .dsection Chapter06EventDataSection

      dialogueChapter01WorldMap1 .include "text/dialogue/compiled/Chapter01/WorldMap1.dialogue.txt" ; B284FB
      dialogueChapter01WorldMap2 .include "text/dialogue/compiled/Chapter01/WorldMap2.dialogue.txt" ; B28517
      dialogueChapter01WorldMap3 .include "text/dialogue/compiled/Chapter01/WorldMap3.dialogue.txt" ; B28543
      dialogueChapter01WorldMap4 .include "text/dialogue/compiled/Chapter01/WorldMap4.dialogue.txt" ; B28592
      dialogueChapter01WorldMap5 .include "text/dialogue/compiled/Chapter01/WorldMap5.dialogue.txt" ; B28639
      dialogueChapter01WorldMap6 .include "text/dialogue/compiled/Chapter01/WorldMap6.dialogue.txt" ; B286E8
      dialogueChapter01WorldMapUnused .include "text/dialogue/compiled/Chapter01/WorldMapUnused.dialogue.txt" ; B2876C

      .include "events/Chapter07/EventChapter07Opening.asm"
      .include "events/Chapter07/EventChapter07BramselWaiting.asm"
      .include "events/Chapter07/EventChapter07AedSeized.asm"
      .include "events/Chapter07/EventChapter07MergenSpawn.asm"
      .include "events/Chapter07/EventChapter07AresThreatensBramsel.asm"
      .include "events/Chapter07/EventChapter07_0FB.asm"
      .include "events/Chapter07/EventChapter07MergenSeized.asm"
      .include "events/Chapter07/EventChapter07UlsterSpawn.asm"
      .include "events/Chapter07/EventChapter07BloomCharge.asm"
      .include "events/Chapter07/EventChapter07AresRecruitment.asm"
      .include "events/Chapter07/EventChapter07BanbaDialogue.asm"
      .include "events/Chapter07/EventChapter07DahnaSeized.asm"
      .include "events/Chapter07/EventChapter07_102.asm"
      .include "events/Chapter07/EventChapter07Ending.asm"
      .include "events/Chapter07/EventChapter07ArthurAmid_TineLindaTalk.asm"
      .include "events/Chapter07/EventChapter07AresDahnaVisit.asm"
      .include "events/Chapter07/EventChapter07TineLinda_Dialogue.asm"
      .include "events/Chapter07/EventChapter07VillageSpeedRing.asm"
      .include "events/Chapter07/EventChapter07VillageWardbladeAnyone.asm"
      .include "events/Chapter07/EventChapter07Village1.asm"
      .include "events/Chapter07/EventChapter07Village2.asm"
      .include "events/Chapter07/EventChapter07Village3.asm"
      .include "events/Chapter07/EventChapter07VillageShieldRing.asm"
      .include "events/Chapter07/EventChapter07_10E.asm"
      .include "events/Chapter07/EventChapter07BanbaDied.asm"
      .include "events/Chapter07/EventChapter07FotlaDied.asm"
      .include "events/Chapter07/EventChapter07EriuDied.asm"
      .include "events/Chapter07/EventChapter07BloomDied.asm"
      .include "events/Chapter07/EventChapter07KutuzovFenrirFound.asm"
      .include "events/Chapter07/EventChapter07LeinsterSeized.asm"
      .include "events/Chapter07/EventChapter07_117.asm"
      .include "events/Chapter07/EventChapter07DahnaArmyTalk.asm"
      .include "events/Chapter07/EventChapter07VillageWardbladeLaylea.asm"
      .include "events/Chapter07/EventChapter07DaisyShannanAdjacent.asm"
      .include "events/Chapter07/EventChapter07DalvinTristanAdjacent.asm"

      .dsection EpilogueMovementSection

      dialogueChapterFinalOpening1 .include "text/dialogue/compiled/ChapterFinal/Opening1.dialogue.txt" ; B29916
      dialogueChapterFinalOpening2 .include "text/dialogue/compiled/ChapterFinal/Opening2.dialogue.txt" ; B29DC3
      dialogueChapterFinalOpening3 .include "text/dialogue/compiled/ChapterFinal/Opening3.dialogue.txt" ; B29E1D
      dialogueChapterFinalEddaSeized .include "text/dialogue/compiled/ChapterFinal/EddaSeized.dialogue.txt" ; B2A1B4
      dialogueChapterFinalEddaSeizedClaudeChildren .include "text/dialogue/compiled/ChapterFinal/EddaSeizedClaudeChildren.dialogue.txt" ; B2A22A
      dialogueChapterFinalEddaSeizedNoInheritor .include "text/dialogue/compiled/ChapterFinal/EddaSeizedNoInheritor.dialogue.txt" ; B2A275
      dialogueChapterFinalDozelSpawn .include "text/dialogue/compiled/ChapterFinal/DozelSpawn.dialogue.txt" ; B2A2BF
      dialogueChapterFinalDozelSeized .include "text/dialogue/compiled/ChapterFinal/DozelSeized.dialogue.txt" ; B2A344
      dialogueChapterFinalFrisiaSpawn .include "text/dialogue/compiled/ChapterFinal/FrisiaSpawn.dialogue.txt" ; B2A872
      dialogueChapterFinalYngviSpawn .include "text/dialogue/compiled/ChapterFinal/YngviSpawn.dialogue.txt" ; B2A963
      dialogueChapterFinalFrisiaSeized .include "text/dialogue/compiled/ChapterFinal/FrisiaSeized.dialogue.txt" ; B2A9C5
      dialogueChapterFinalBelhallaSpawn1 .include "text/dialogue/compiled/ChapterFinal/BelhallaSpawn1.dialogue.txt" ; B2ADBD
      dialogueChapterFinalThraciaSpawn .include "text/dialogue/compiled/ChapterFinal/ThraciaSpawn.dialogue.txt" ; B2B03B
      dialogueChapterFinalBelhallaSpawn2 .include "text/dialogue/compiled/ChapterFinal/BelhallaSpawn2.dialogue.txt" ; B2B0BD
      dialogueChapterFinalSeliphJuliaTalkManfroyDead .include "text/dialogue/compiled/ChapterFinal/SeliphJuliaTalkManfroyDead.dialogue.txt" ; B2B120
      dialogueChapterFinalAltenaArionTalk .include "text/dialogue/compiled/ChapterFinal/AltenaArionTalk.dialogue.txt" ; B2B2D1
      dialogueChapterFinalVelthomerSeized .include "text/dialogue/compiled/ChapterFinal/VelthomerSeized.dialogue.txt" ; B2B4AE
      dialogueChapterFinalJuliaVelthomerVisit .include "text/dialogue/compiled/ChapterFinal/JuliaVelthomerVisit.dialogue.txt" ; B2B5E6
      dialogueChapterFinalUnusedSeliphLewynTalk .include "text/dialogue/compiled/ChapterFinal/UnusedSeliphLewynTalk.dialogue.txt" ; B2B6B6
      dialogueChapterFinalSeliphJuliaTalkManfroyAlive .include "text/dialogue/compiled/ChapterFinal/SeliphJuliaTalkManfroyAlive.dialogue.txt" ; B2B6E8
      dialogueChapterFinalJuliusDiedManfroyDeath .include "text/dialogue/compiled/ChapterFinal/JuliusDiedManfroyDeath.dialogue.txt" ; B2B78B
      dialogueChapterFinalJuliusDiedJuliaRecruitment .include "text/dialogue/compiled/ChapterFinal/JuliusDiedJuliaRecruitment.dialogue.txt" ; B2B7E3
      dialogueChapterFinalRobertoBattleQuote .include "text/dialogue/compiled/ChapterFinal/RobertoBattleQuote.dialogue.txt" ; B2B84B
      dialogueChapterFinalBoeceBattleQuote .include "text/dialogue/compiled/ChapterFinal/BoeceBattleQuote.dialogue.txt" ; B2B878
      dialogueChapterFinalRodinBattleQuote .include "text/dialogue/compiled/ChapterFinal/RodinBattleQuote.dialogue.txt" ; B2B899
      dialogueChapterFinalUphirBattleQuote .include "text/dialogue/compiled/ChapterFinal/UphirBattleQuote.dialogue.txt" ; B2B8B6
      dialogueChapterFinalFisherBattleQuote .include "text/dialogue/compiled/ChapterFinal/FisherBattleQuote.dialogue.txt" ; B2B8E5
      dialogueChapterFinalBrianBattleQuote .include "text/dialogue/compiled/ChapterFinal/BrianBattleQuote.dialogue.txt" ; B2B908
      dialogueChapterFinalDagonBattleQuote .include "text/dialogue/compiled/ChapterFinal/DagonBattleQuote.dialogue.txt" ; B2B93E
      dialogueChapterFinalHildaBattleQuote .include "text/dialogue/compiled/ChapterFinal/HildaBattleQuote.dialogue.txt" ; B2B96D
      dialogueChapterFinalScipioBattleQuote .include "text/dialogue/compiled/ChapterFinal/ScipioBattleQuote.dialogue.txt" ; B2B98E
      dialogueChapterFinalBalanBattleQuote .include "text/dialogue/compiled/ChapterFinal/BalanBattleQuote.dialogue.txt" ; B2B9B9
      dialogueChapterFinalMengBattleQuote .include "text/dialogue/compiled/ChapterFinal/MengBattleQuote.dialogue.txt" ; B2B9E8
      dialogueChapterFinalMabelBattleQuote .include "text/dialogue/compiled/ChapterFinal/MabelBattleQuote.dialogue.txt" ; B2BA02
      dialogueChapterFinalBregBattleQuote .include "text/dialogue/compiled/ChapterFinal/BregBattleQuote.dialogue.txt" ; B2BA1C
      dialogueChapterFinalArionBattleQuote .include "text/dialogue/compiled/ChapterFinal/ArionBattleQuote.dialogue.txt" ; B2BA2F
      dialogueChapterFinalIshtarBattleQuote .include "text/dialogue/compiled/ChapterFinal/IshtarBattleQuote.dialogue.txt" ; B2BA41
      dialogueChapterFinalManfroyBattleQuote .include "text/dialogue/compiled/ChapterFinal/ManfroyBattleQuote.dialogue.txt" ; B2BA83
      dialogueChapterFinalJuliusBattleQuote .include "text/dialogue/compiled/ChapterFinal/JuliusBattleQuote.dialogue.txt" ; B2BABF
      dialogueChapterFinalJulia_JuliusBattleQuote .include "text/dialogue/compiled/ChapterFinal/Julia_JuliusBattleQuote.dialogue.txt" ; B2BAE9
      dialogueChapterFinalSeliph_JuliusBattleQuote .include "text/dialogue/compiled/ChapterFinal/Seliph_JuliusBattleQuote.dialogue.txt" ; B2BB14
      dialogueChapterFinalJuliaBattleQuote .include "text/dialogue/compiled/ChapterFinal/JuliaBattleQuote.dialogue.txt" ; B2BB68
      dialogueChapterFinalVillage1 .include "text/dialogue/compiled/ChapterFinal/Village1.dialogue.txt" ; B2BB7D
      dialogueChapterFinalVillage2 .include "text/dialogue/compiled/ChapterFinal/Village2.dialogue.txt" ; B2BD6F

      dialogueEpilogue_AzelSon .include "text/dialogue/compiled/Epilogue/AzelSon.dialogue.txt" ; B2BE13
      dialogueEpilogue_AzelSon_WithLover .include "text/dialogue/compiled/Epilogue/AzelSon_WithLover.dialogue.txt" ; B2BE19
      dialogueEpilogue_Piece_AzelChild .include "text/dialogue/compiled/Epilogue/Piece_AzelChild.dialogue.txt" ; B2BE24
      dialogueEpilogue_AzelDaughter_BrotherDead .include "text/dialogue/compiled/Epilogue/AzelDaughter_BrotherDead.dialogue.txt" ; B2BFA5
      dialogueEpilogue_AzelDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/AzelDaughter_BrotherAlive.dialogue.txt" ; B2BFAB
      dialogueEpilogue_AzelDaughter_BrotherAlive_LoverDead .include "text/dialogue/compiled/Epilogue/AzelDaughter_BrotherAlive_LoverDead.dialogue.txt" ; B2BFFC
      dialogueEpilogue_Piece_AzelDaughter_BrotherAlive .include "text/dialogue/compiled/Epilogue/Piece_AzelDaughter_BrotherAlive.dialogue.txt" ; B2C07C
      dialogueEpilogue_Oifey .include "text/dialogue/compiled/Epilogue/Oifey.dialogue.txt" ; B2C0E0
      dialogueEpilogue_Oifey_WithLover .include "text/dialogue/compiled/Epilogue/Oifey_WithLover.dialogue.txt" ; B2C0E6
      dialogueEpilogue_Piece_Oifey .include "text/dialogue/compiled/Epilogue/Piece_Oifey.dialogue.txt" ; B2C0F1
      dialogueEpilogue_HawkCed .include "text/dialogue/compiled/Epilogue/HawkCed.dialogue.txt" ; B2C3E5
      dialogueEpilogue_HawkCed_WithLover .include "text/dialogue/compiled/Epilogue/HawkCed_WithLover.dialogue.txt" ; B2C3EB
      dialogueEpilogue_Piece_HawkCed .include "text/dialogue/compiled/Epilogue/Piece_HawkCed.dialogue.txt" ; B2C3F6
      dialogueEpilogue_HerminaFee_LoverDead .include "text/dialogue/compiled/Epilogue/HerminaFee_LoverDead.dialogue.txt" ; B2C4CD
      dialogueEpilogue_HerminaFee .include "text/dialogue/compiled/Epilogue/HerminaFee.dialogue.txt" ; B2C55F
      dialogueEpilogue_HerminaFee_LoverDead_Start .include "text/dialogue/compiled/Epilogue/HerminaFee_LoverDead_Start.dialogue.txt" ; B2C654
      dialogueEpilogue_LewynSon_SisterDead .include "text/dialogue/compiled/Epilogue/LewynSon_SisterDead.dialogue.txt" ; B2C6B7
      dialogueEpilogue_LewynSon_SisterDead_WithLover .include "text/dialogue/compiled/Epilogue/LewynSon_SisterDead_WithLover.dialogue.txt" ; B2C769
      dialogueEpilogue_LewynSon_SisterAlive .include "text/dialogue/compiled/Epilogue/LewynSon_SisterAlive.dialogue.txt" ; B2C90C
      dialogueEpilogue_LewynSon_SisterAlive_WithLover .include "text/dialogue/compiled/Epilogue/LewynSon_SisterAlive_WithLover.dialogue.txt" ; B2C9EE
      dialogueEpilogue_Piece_LewynSon_Start2 .include "text/dialogue/compiled/Epilogue/Piece_LewynSon_Start2.dialogue.txt" ; B2CA24
      dialogueEpilogue_Piece_LewynSon_Start1 .include "text/dialogue/compiled/Epilogue/Piece_LewynSon_Start1.dialogue.txt" ; B2CA64
      dialogueEpilogue_Piece_LewynSon_NoLover .include "text/dialogue/compiled/Epilogue/Piece_LewynSon_NoLover.dialogue.txt" ; B2CAD2
      dialogueEpilogue_LewynDaughter_Priority .include "text/dialogue/compiled/Epilogue/LewynDaughter_Priority.dialogue.txt" ; B2CBA1
      dialogueEpilogue_LewynDaughter_NoPriority .include "text/dialogue/compiled/Epilogue/LewynDaughter_NoPriority.dialogue.txt" ; B2CD8D
      dialogueEpilogue_Piece_LewynDaughter_NoPriority_End .include "text/dialogue/compiled/Epilogue/Piece_LewynDaughter_NoPriority_End.dialogue.txt" ; B2CE45
      dialogueEpilogue_Ending .include "text/dialogue/compiled/Epilogue/Ending.dialogue.txt" ; B2CE76

      aEpiloguePointers .include "data/epilogue/EpiloguePointers.csv.asm"
      aEpilogueRegionEndDialoguePointers .include "data/epilogue/EpilogueRegionEndDialoguePointers.csv.asm"
      .dsection EpilogueDialoguePointersSection

      dialogueChapter03Village4SylvaleSeized .include "text/dialogue/compiled/Chapter03/Village4SylvaleSeized.dialogue.txt" ; B2D2AA
      dialogueChapter04VillageWallbladeSilvia1 .include "text/dialogue/compiled/Chapter04/VillageWallbladeSilvia1.dialogue.txt" ; B2D2FB
      dialogueChapter04VillageWallbladeSilvia2 .include "text/dialogue/compiled/Chapter04/VillageWallbladeSilvia2.dialogue.txt" ; B2D3C4
      dialogueChapter04VillageWallbladeSilvia3 .include "text/dialogue/compiled/Chapter04/VillageWallbladeSilvia3.dialogue.txt" ; B2D3D6
      dialogueChapter04VillageWallbladeSilvia4 .include "text/dialogue/compiled/Chapter04/VillageWallbladeSilvia4.dialogue.txt" ; B2D3E8
      dialogueChapter04VillageWallbladeSilvia5 .include "text/dialogue/compiled/Chapter04/VillageWallbladeSilvia5.dialogue.txt" ; B2D3F9
      dialogueChapter06CreidneIucharAdjacent .include "text/dialogue/compiled/Chapter06/CreidneIucharAdjacent.dialogue.txt" ; B2D497
      dialogueChapter06CreidneIucharbaAdjacent .include "text/dialogue/compiled/Chapter06/CreidneIucharbaAdjacent.dialogue.txt" ; B2D4B5
      dialogueChapter06Piece_CreidneBrotherAdjacent1 .include "text/dialogue/compiled/Chapter06/Piece_CreidneBrotherAdjacent1.dialogue.txt" ; B2D4D3
      dialogueChapter06Piece_CreidneIucharAdjacent .include "text/dialogue/compiled/Chapter06/Piece_CreidneIucharAdjacent.dialogue.txt" ; B2D4F7
      dialogueChapter06Piece_CreidneIucharbaAdjacent .include "text/dialogue/compiled/Chapter06/Piece_CreidneIucharbaAdjacent.dialogue.txt" ; B2D547
      dialogueChapter06Piece_CreidneBrotherAdjacent3 .include "text/dialogue/compiled/Chapter06/Piece_CreidneBrotherAdjacent3.dialogue.txt" ; B2D56F
      dialogueChapter06Village2Seliph .include "text/dialogue/compiled/Chapter06/Village2Seliph.dialogue.txt" ; B2D578
      dialogueChapter03DewBragiTower1 .include "text/dialogue/compiled/Chapter03/DewBragiTower1.dialogue.txt" ; B2D726
      dialogueChapter03DewBragiTower2 .include "text/dialogue/compiled/Chapter03/DewBragiTower2.dialogue.txt" ; B2D766
      dialogueChapter03DewBragiTower3 .include "text/dialogue/compiled/Chapter03/DewBragiTower3.dialogue.txt" ; B2D81C
      dialogueChapter02MountainArmorTalk .include "text/dialogue/compiled/Chapter02/MountainArmorTalk.dialogue.txt" ; B2D862
      dialogueChapter01CrossKnightTalk .include "text/dialogue/compiled/Chapter01/CrossKnightTalk.dialogue.txt" ; B2D8D3
      dialogueChapter03SylvaleCommanderTalk .include "text/dialogue/compiled/Chapter03/SylvaleCommanderTalk.dialogue.txt" ; B2D8D3
      dialogueChapter06SofalaArmyTalk .include "text/dialogue/compiled/Chapter06/SofalaArmyTalk.dialogue.txt" ; B2D92F
      dialogueChapter06IsaachArmyTalk .include "text/dialogue/compiled/Chapter06/IsaachArmyTalk.dialogue.txt" ; B2D998
      dialogueChapter07DahnaArmyTalk .include "text/dialogue/compiled/Chapter07/DahnaArmyTalk.dialogue.txt" ; B2DA08
      dialogueChapter07VillageWardbladeLaylea .include "text/dialogue/compiled/Chapter07/VillageWardbladeLaylea.dialogue.txt" ; B2DA44
      dialogueChapter08LeifNearMountain .include "text/dialogue/compiled/Chapter08/LeifNearMountain.dialogue.txt" ; B2DB86
      dialogueChapter05ArdenOnCliff .include "text/dialogue/compiled/Chapter05/ArdenOnCliff.dialogue.txt" ; B2DBC9
      dialogueChapter07DaisyShannanAdjacent .include "text/dialogue/compiled/Chapter07/DaisyShannanAdjacent.dialogue.txt" ; B2DC78
      dialogueChapter10SeliphAtSea .include "text/dialogue/compiled/Chapter10/SeliphAtSea.dialogue.txt" ; B2DDDC
      dialogueChapter08FeeOnMountain .include "text/dialogue/compiled/Chapter08/FeeOnMountain.dialogue.txt" ; B2E093
      dialogueChapter04ErinysSilviaAdjacent .include "text/dialogue/compiled/Chapter04/ErinysSilviaAdjacent.dialogue.txt" ; B2E187
      dialogueChapter09CharlotHannibalAdjacent .include "text/dialogue/compiled/Chapter09/CharlotHannibalAdjacent.dialogue.txt" ; B2E359
      dialogueChapter08MuirneSeliphAdjacent .include "text/dialogue/compiled/Chapter08/MuirneSeliphAdjacent.dialogue.txt" ; B2E53C
      dialogueChapter09Village4Special .include "text/dialogue/compiled/Chapter09/Village4Special.dialogue.txt" ; B2E7DA
      dialogueChapter08LindaOnTree .include "text/dialogue/compiled/Chapter08/LindaOnTree.dialogue.txt" ; B2EA49
      dialogueChapter09HawkLutetiaVisit .include "text/dialogue/compiled/Chapter09/HawkLutetiaVisit.dialogue.txt" ; B2EC7F
      dialogueChapter08Village3Asaello .include "text/dialogue/compiled/Chapter08/Village3Asaello.dialogue.txt" ; B2ED67
      dialogueChapter06DeimneIsaachVisit .include "text/dialogue/compiled/Chapter06/DeimneIsaachVisit.dialogue.txt" ; B2EE5F
      dialogueChapter07DalvinTristanAdjacent1 .include "text/dialogue/compiled/Chapter07/DalvinTristanAdjacent1.dialogue.txt" ; B2F174
      dialogueChapter07DalvinTristanAdjacent2 .include "text/dialogue/compiled/Chapter07/DalvinTristanAdjacent2.dialogue.txt" ; B2F3FF
      dialogueChapter07DalvinTristanAdjacent3 .include "text/dialogue/compiled/Chapter07/DalvinTristanAdjacent3.dialogue.txt" ; B2F40E
      dialogueChapter08AmidOnTree .include "text/dialogue/compiled/Chapter08/AmidOnTree.dialogue.txt" ; B2F41E
      dialogueChapter02ArdenPursuitRing .include "text/dialogue/compiled/Chapter02/ArdenPursuitRing.dialogue.txt" ; B2F6C3
      dialogueChapter02UnusedTired .include "text/dialogue/compiled/Chapter02/UnusedTired.dialogue.txt" ; B2F7BE

      .include "events/ChapterPrologue/EventPrologueEthlynSigurdTalk.asm"
      .include "events/ChapterPrologue/EventPrologueAzelSigurdTalk.asm"
      .include "events/ChapterPrologue/EventPrologueLexSigurdTalk.asm"
      .include "events/ChapterPrologue/EventPrologueUnusedAlecEthlynTalk.asm"
      .include "events/ChapterPrologue/EventPrologueQuanSigurdTalk.asm"
      .include "events/ChapterPrologue/EventPrologueUnusedMidirAzelTalk.asm"
      .include "events/ChapterPrologue/EventPrologueUnusedNaoiseAlecTalk.asm"
      .include "events/Chapter01/EventChapter01QuanFinnTalk.asm"
      .include "events/Chapter01/EventChapter01MidirEdainTalk.asm"
      .include "events/Chapter01/EventChapter01SigurdEdainTalk.asm"
      .include "events/Chapter01/EventChapter01AzelEdainTalk.asm"
      .include "events/Chapter01/EventChapter01EdainEthlynTalk.asm"
      .include "events/Chapter01/EventChapter01DewEdainTalk.asm"
      .include "events/Chapter01/EventChapter01AyraQuanTalk.asm"
      .include "events/Chapter02/EventChapter02DewLachesisTalk.asm"
      .include "events/Chapter02/EventChapter02DeirdreEthlynTalk.asm"
      .include "events/Chapter02/EventChapter02QuanFinnTalk.asm"
      .include "events/Chapter02/EventChapter02SigurdLewynTalk.asm"
      .include "events/Chapter02/EventChapter02BeowulfLachesisTalk.asm"
      .include "events/Chapter02/EventChapter02AlecSilviaTalk.asm"
      .include "events/Chapter02/EventChapter02SilviaSigurdTalk.asm"
      .include "events/Chapter02/EventChapter02ErinysSigurdTalk.asm"

      dialogueEpilogueLover_CharlotCoirpre_HannibalAlive_Peppy .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalAlive_Peppy.dialogue.txt" ; B2FA8D
      dialogueEpilogueLover_CharlotCoirpre_HannibalAlive_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalAlive_CreidneLarcei.dialogue.txt" ; B2FB06
      dialogueEpilogueLover_CharlotCoirpre_HannibalAlive_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalAlive_MuirneLana.dialogue.txt" ; B2FB7A
      dialogueEpilogueLover_CharlotCoirpre_HannibalAlive_LindaTine .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalAlive_LindaTine.dialogue.txt" ; B2FBF3
      dialogueEpilogueLover_CharlotCoirpre_HannibalAlive_JeanneNanna .include "text/dialogue/compiled/Epilogue/Lover_CharlotCoirpre_HannibalAlive_JeanneNanna.dialogue.txt" ; B2FC69
      dialogueEpilogueLover_Asaello_DaisyDead_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyDead_Peppy.dialogue.txt" ; B2FCE0
      dialogueEpilogueLover_Asaello_DaisyDead_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyDead_CreidneLarcei.dialogue.txt" ; B2FD85
      dialogueEpilogueLover_Asaello_DaisyDead_Noble .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyDead_Noble.dialogue.txt" ; B2FE52

      .dsection ModBankB2Section ; for mods: mod/mod.asm

      #END_BANK $B2

    .here

    * = $338000
    .logical $B38000

      dialogueChapter09Opening1 .include "text/dialogue/compiled/Chapter09/Opening1.dialogue.txt" ; B38000
      dialogueChapter09Opening2 .include "text/dialogue/compiled/Chapter09/Opening2.dialogue.txt" ; B38294
      dialogueChapter09Opening3 .include "text/dialogue/compiled/Chapter09/Opening3.dialogue.txt" ; B38396
      dialogueChapter09Opening4 .include "text/dialogue/compiled/Chapter09/Opening4.dialogue.txt" ; B386C6
      dialogueChapter09Opening5 .include "text/dialogue/compiled/Chapter09/Opening5.dialogue.txt" ; B38804
      dialogueChapter09Opening6 .include "text/dialogue/compiled/Chapter09/Opening6.dialogue.txt" ; B388CA
      dialogueChapter09Opening6OifeyAlive .include "text/dialogue/compiled/Chapter09/Opening6OifeyAlive.dialogue.txt" ; B38A1E
      dialogueChapter09Opening7LeifFinn .include "text/dialogue/compiled/Chapter09/Opening7LeifFinn.dialogue.txt" ; B38B6E
      dialogueChapter09AltenaCharge .include "text/dialogue/compiled/Chapter09/AltenaCharge.dialogue.txt" ; B38ED5
      dialogueChapter09HannibalDefend .include "text/dialogue/compiled/Chapter09/HannibalDefend.dialogue.txt" ; B38F07
      dialogueChapter09CoirpreHostage .include "text/dialogue/compiled/Chapter09/CoirpreHostage.dialogue.txt" ; B38FF6
      dialogueChapter09LeifAltenaTalk1 .include "text/dialogue/compiled/Chapter09/LeifAltenaTalk1.dialogue.txt" ; B390CE
      dialogueChapter09LeifAltenaTalk2 .include "text/dialogue/compiled/Chapter09/LeifAltenaTalk2.dialogue.txt" ; B392F5
      dialogueChapter09AltenaRespawn .include "text/dialogue/compiled/Chapter09/AltenaRespawn.dialogue.txt" ; B39744
      dialogueChapter09TravantSpawnAltenaDead .include "text/dialogue/compiled/Chapter09/TravantSpawnAltenaDead.dialogue.txt" ; B3999D
      dialogueChapter09HannibalCharge .include "text/dialogue/compiled/Chapter09/HannibalCharge.dialogue.txt" ; B39B4B
      dialogueChapter09SeliphAltenaTalk .include "text/dialogue/compiled/Chapter09/SeliphAltenaTalk.dialogue.txt" ; B39BA6
      dialogueChapter09HannibalNotRecruited .include "text/dialogue/compiled/Chapter09/HannibalNotRecruited.dialogue.txt" ; B39EE2
      dialogueChapter09LutetiaSeized .include "text/dialogue/compiled/Chapter09/LutetiaSeized.dialogue.txt" ; B39F67
      dialogueChapter09LutetiaSeizedNoCoirpre .include "text/dialogue/compiled/Chapter09/LutetiaSeizedNoCoirpre.dialogue.txt" ; B3A11B
      dialogueChapter09CoirpreCharlot_HannibalTalk .include "text/dialogue/compiled/Chapter09/CoirpreCharlot_HannibalTalk.dialogue.txt" ; B3A1E1
      dialogueChapter09UnusedJudahCappadociaSeizedResponse .include "text/dialogue/compiled/Chapter09/UnusedJudahCappadociaSeizedResponse.dialogue.txt" ; B3A303
      dialogueChapter09UnusedMusarCharge .include "text/dialogue/compiled/Chapter09/UnusedMusarCharge.dialogue.txt" ; B3A37C
      dialogueChapter09GalatiaSeized .include "text/dialogue/compiled/Chapter09/GalatiaSeized.dialogue.txt" ; B3A406
      dialogueChapter09GalatiaSeizedAltenaRecruited .include "text/dialogue/compiled/Chapter09/GalatiaSeizedAltenaRecruited.dialogue.txt" ; B3A4E8
      dialogueChapter09ThraciaSpawn .include "text/dialogue/compiled/Chapter09/ThraciaSpawn.dialogue.txt" ; B3A512
      dialogueChapter09ArionCharge .include "text/dialogue/compiled/Chapter09/ArionCharge.dialogue.txt" ; B3A591
      dialogueChapter09ArionDied .include "text/dialogue/compiled/Chapter09/ArionDied.dialogue.txt" ; B3A5E9
      dialogueChapter09Ending .include "text/dialogue/compiled/Chapter09/Ending.dialogue.txt" ; B3A622
      dialogueChapter09AltenaArionBattleQuote .include "text/dialogue/compiled/Chapter09/AltenaArionBattleQuote.dialogue.txt" ; B3A779
      dialogueChapter09UnusedAltenaArionDeathQuote .include "text/dialogue/compiled/Chapter09/UnusedAltenaArionDeathQuote.dialogue.txt" ; B3A803
      dialogueChapter09Village1 .include "text/dialogue/compiled/Chapter09/Village1.dialogue.txt" ; B3A82C
      dialogueChapter09Village2 .include "text/dialogue/compiled/Chapter09/Village2.dialogue.txt" ; B3A893
      dialogueChapter09Village3 .include "text/dialogue/compiled/Chapter09/Village3.dialogue.txt" ; B3A907
      dialogueChapter09Village4 .include "text/dialogue/compiled/Chapter09/Village4.dialogue.txt" ; B3A9A1
      dialogueChapter09VillageBarrierRing .include "text/dialogue/compiled/Chapter09/VillageBarrierRing.dialogue.txt" ; B3A9F1
      dialogueChapter09Village5MusarAlive .include "text/dialogue/compiled/Chapter09/Village5MusarAlive.dialogue.txt" ; B3AAAE
      dialogueChapter09Village5MusarDead .include "text/dialogue/compiled/Chapter09/Village5MusarDead.dialogue.txt" ; B3AB26
      dialogueChapter09AltenaBattleQuote .include "text/dialogue/compiled/Chapter09/AltenaBattleQuote.dialogue.txt" ; B3AB56
      dialogueChapter09HannibalBattleQuote .include "text/dialogue/compiled/Chapter09/HannibalBattleQuote.dialogue.txt" ; B3AB7A
      dialogueChapter09CnutBattleQuote .include "text/dialogue/compiled/Chapter09/CnutBattleQuote.dialogue.txt" ; B3ABAE
      dialogueChapter09DistlerBattleQuote .include "text/dialogue/compiled/Chapter09/DistlerBattleQuote.dialogue.txt" ; B3ABEE
      dialogueChapter09MusarBattleQuote .include "text/dialogue/compiled/Chapter09/MusarBattleQuote.dialogue.txt" ; B3AC14
      dialogueChapter09JudahBattleQuote .include "text/dialogue/compiled/Chapter09/JudahBattleQuote.dialogue.txt" ; B3AC45
      dialogueChapter09ArionBattleQuote .include "text/dialogue/compiled/Chapter09/ArionBattleQuote.dialogue.txt" ; B3AC94
      dialogueChapter09TravantBattleQuote .include "text/dialogue/compiled/Chapter09/TravantBattleQuote.dialogue.txt" ; B3ACCC

      dialogueChapter10Opening1 .include "text/dialogue/compiled/Chapter10/Opening1.dialogue.txt" ; B3AD0A
      dialogueChapter10Opening2 .include "text/dialogue/compiled/Chapter10/Opening2.dialogue.txt" ; B3B1EB
      dialogueChapter10CivilianRescued1 .include "text/dialogue/compiled/Chapter10/CivilianRescued1.dialogue.txt" ; B3B297
      dialogueChapter10CivilianRescued2 .include "text/dialogue/compiled/Chapter10/CivilianRescued2.dialogue.txt" ; B3B2BB
      dialogueChapter10CivilianRescued3 .include "text/dialogue/compiled/Chapter10/CivilianRescued3.dialogue.txt" ; B3B2DB
      dialogueChapter10CivilianRescued4 .include "text/dialogue/compiled/Chapter10/CivilianRescued4.dialogue.txt" ; B3B2FF
      dialogueChapter10CivilianRescued5 .include "text/dialogue/compiled/Chapter10/CivilianRescued5.dialogue.txt" ; B3B325
      dialogueChapter10CivilianRescued6 .include "text/dialogue/compiled/Chapter10/CivilianRescued6.dialogue.txt" ; B3B348
      dialogueChapter10Opening3 .include "text/dialogue/compiled/Chapter10/Opening3.dialogue.txt" ; B3B35F
      dialogueChapter10RiddellLeisurelyCharge .include "text/dialogue/compiled/Chapter10/RiddellLeisurelyCharge.dialogue.txt" ; B3B4BB
      dialogueChapter10Opening4 .include "text/dialogue/compiled/Chapter10/Opening4.dialogue.txt" ; B3B4EA
      dialogueChapter10Opening5 .include "text/dialogue/compiled/Chapter10/Opening5.dialogue.txt" ; B3B5A0
      dialogueChapter10KronosSeized .include "text/dialogue/compiled/Chapter10/KronosSeized.dialogue.txt" ; B3B6C0
      dialogueChapter10KronosSeizedBeforeRhodos .include "text/dialogue/compiled/Chapter10/KronosSeizedBeforeRhodos.dialogue.txt" ; B3B728
      dialogueChapter10RhodosSeized .include "text/dialogue/compiled/Chapter10/RhodosSeized.dialogue.txt" ; B3B78A
      dialogueChapter10RhodosSeizedAfterKronos .include "text/dialogue/compiled/Chapter10/RhodosSeizedAfterKronos.dialogue.txt" ; B3B859
      dialogueChapter10MiletosSpawn .include "text/dialogue/compiled/Chapter10/MiletosSpawn.dialogue.txt" ; B3B8D6
      dialogueChapter10MiletosSeized .include "text/dialogue/compiled/Chapter10/MiletosSeized.dialogue.txt" ; B3BFB2
      dialogueChapter10ChalphySpawn1 .include "text/dialogue/compiled/Chapter10/ChalphySpawn1.dialogue.txt" ; B3C0AB
      dialogueChapter10ChalphySpawn2 .include "text/dialogue/compiled/Chapter10/ChalphySpawn2.dialogue.txt" ; B3C5D9
      dialogueChapter10SeliphPalmarchTalk .include "text/dialogue/compiled/Chapter10/SeliphPalmarchTalk.dialogue.txt" ; B3C673
      dialogueChapter10Ending .include "text/dialogue/compiled/Chapter10/Ending.dialogue.txt" ; B3C837
      dialogueChapter10SeliphArvisBattleQuote .include "text/dialogue/compiled/Chapter10/SeliphArvisBattleQuote.dialogue.txt" ; B3CA04
      dialogueChapter10RiddellBattleQuote .include "text/dialogue/compiled/Chapter10/RiddellBattleQuote.dialogue.txt" ; B3CA88
      dialogueChapter10HildaBattleQuote .include "text/dialogue/compiled/Chapter10/HildaBattleQuote.dialogue.txt" ; B3CAAE
      dialogueChapter10MorriganBattleQuote .include "text/dialogue/compiled/Chapter10/MorriganBattleQuote.dialogue.txt" ; B3CADE
      dialogueChapter10JuliusBattleQuote .include "text/dialogue/compiled/Chapter10/JuliusBattleQuote.dialogue.txt" ; B3CB05
      dialogueChapter10IshtarBattleQuote .include "text/dialogue/compiled/Chapter10/IshtarBattleQuote.dialogue.txt" ; B3CB28
      dialogueChapter10IshtarDied .include "text/dialogue/compiled/Chapter10/IshtarDied.dialogue.txt" ; B3CB49
      dialogueChapter10IshtarKilledUnit .include "text/dialogue/compiled/Chapter10/IshtarKilledUnit.dialogue.txt" ; B3CB70
      dialogueChapter10JuliusKilledUnit .include "text/dialogue/compiled/Chapter10/JuliusKilledUnit.dialogue.txt" ; B3CBB1
      dialogueChapter10MiletosSeizedJuliusLeave .include "text/dialogue/compiled/Chapter10/MiletosSeizedJuliusLeave.dialogue.txt" ; B3CBED
      dialogueChapter10ZaganBattleQuote .include "text/dialogue/compiled/Chapter10/ZaganBattleQuote.dialogue.txt" ; B3CC23
      dialogueChapter10ArvisBattleQuote .include "text/dialogue/compiled/Chapter10/ArvisBattleQuote.dialogue.txt" ; B3CC48
      dialogueChapter10Village1 .include "text/dialogue/compiled/Chapter10/Village1.dialogue.txt" ; B3CC76
      dialogueChapter10Village2 .include "text/dialogue/compiled/Chapter10/Village2.dialogue.txt" ; B3CCD1
      dialogueChapter10VillageMagicRing .include "text/dialogue/compiled/Chapter10/VillageMagicRing.dialogue.txt" ; B3CD54
      dialogueChapter10Village3 .include "text/dialogue/compiled/Chapter10/Village3.dialogue.txt" ; B3CDE6
      dialogueChapter10Village4 .include "text/dialogue/compiled/Chapter10/Village4.dialogue.txt" ; B3CEAF
      dialogueChapter10Village5 .include "text/dialogue/compiled/Chapter10/Village5.dialogue.txt" ; B3CF42

      dialogueEpilogue_Belhalla .include "text/dialogue/compiled/Epilogue/Belhalla.dialogue.txt" ; B3CF9D
      dialogueEpilogue_Isaach .include "text/dialogue/compiled/Epilogue/Isaach.dialogue.txt" ; B3CFA8
      dialogueEpilogue_NewThracia .include "text/dialogue/compiled/Epilogue/NewThracia.dialogue.txt" ; B3CFB3
      dialogueEpilogue_Agustria .include "text/dialogue/compiled/Epilogue/Agustria.dialogue.txt" ; B3CFBE
      dialogueEpilogue_Verdane .include "text/dialogue/compiled/Epilogue/Verdane.dialogue.txt" ; B3CFC9
      dialogueEpilogue_Yngvi .include "text/dialogue/compiled/Epilogue/Yngvi.dialogue.txt" ; B3CFD4
      dialogueEpilogue_Frisia .include "text/dialogue/compiled/Epilogue/Frisia.dialogue.txt" ; B3CFDF
      dialogueEpilogue_Dozel .include "text/dialogue/compiled/Epilogue/Dozel.dialogue.txt" ; B3CFEA
      dialogueEpilogue_Edda .include "text/dialogue/compiled/Epilogue/Edda.dialogue.txt" ; B3CFF5
      dialogueEpilogue_Velthomer .include "text/dialogue/compiled/Epilogue/Velthomer.dialogue.txt" ; B3D000
      dialogueEpilogue_Chalphy .include "text/dialogue/compiled/Epilogue/Chalphy.dialogue.txt" ; B3D00B
      dialogueEpilogue_Silesse .include "text/dialogue/compiled/Epilogue/Silesse.dialogue.txt" ; B3D016

      dialogueChapter07LeneLaylea_SeliphTalk .include "text/dialogue/compiled/Chapter07/LeneLaylea_SeliphTalk.dialogue.txt" ; B3D021
      dialogueChapter07FinnNannaTalk .include "text/dialogue/compiled/Chapter07/FinnNannaTalk.dialogue.txt" ; B3D0CB
      dialogueChapter07FinnLanaTalk .include "text/dialogue/compiled/Chapter07/FinnLanaTalk.dialogue.txt" ; B3D1F5
      dialogueChapter07FinnLarceiTalk .include "text/dialogue/compiled/Chapter07/FinnLarceiTalk.dialogue.txt" ; B3D385

      dialogueChapter08FebalAsaello_SeliphTalk .include "text/dialogue/compiled/Chapter08/FebalAsaello_SeliphTalk.dialogue.txt" ; B3D507
      dialogueChapter08HerminaHawkTalk .include "text/dialogue/compiled/Chapter08/HerminaHawkTalk.dialogue.txt" ; B3D5E1
      dialogueChapter08FeeCedTalk .include "text/dialogue/compiled/Chapter08/FeeCedTalk.dialogue.txt" ; B3D79A
      dialogueChapter08NannaAresTalk .include "text/dialogue/compiled/Chapter08/NannaAresTalk.dialogue.txt" ; B3D982
      dialogueChapter08CedSeliphTalk .include "text/dialogue/compiled/Chapter08/CedSeliphTalk.dialogue.txt" ; B3DCCE
      dialogueChapter08Seliph_TineLindaTalk .include "text/dialogue/compiled/Chapter08/Seliph_TineLindaTalk.dialogue.txt" ; B3DF3B
      dialogueChapter08JuliaSeliphTalk .include "text/dialogue/compiled/Chapter08/JuliaSeliphTalk.dialogue.txt" ; B3E0B4
      dialogueChapter08ArthurAmid_FeeHerminaTalk .include "text/dialogue/compiled/Chapter08/ArthurAmid_FeeHerminaTalk.dialogue.txt" ; B3E1B7
      dialogueChapter08FinnLeifTalk .include "text/dialogue/compiled/Chapter08/FinnLeifTalk.dialogue.txt" ; B3E2C1

      dialogueChapter09FebalPattyTalk .include "text/dialogue/compiled/Chapter09/FebalPattyTalk.dialogue.txt" ; B3E4F6
      
      dialogueEpilogueLover_Asaello_DaisyAlive_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyAlive_Peppy.dialogue.txt" ; B3E7BA
      dialogueEpilogueLover_Asaello_DaisyAlive_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyAlive_CreidneLarcei.dialogue.txt" ; B3E86B
      dialogueEpilogueLover_Asaello_DaisyAlive_MuirneLana .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyAlive_MuirneLana.dialogue.txt" ; B3EA1B
      dialogueEpilogueLover_Asaello_DaisyAlive_LindaTine .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyAlive_LindaTine.dialogue.txt" ; B3EAA4
      dialogueEpilogueLover_Asaello_DaisyAlive_JeanneNanna .include "text/dialogue/compiled/Epilogue/Lover_Asaello_DaisyAlive_JeanneNanna.dialogue.txt" ; B3EB37
      dialogueEpilogueLover_Ares_Peppy .include "text/dialogue/compiled/Epilogue/Lover_Ares_Peppy.dialogue.txt" ; B3EBD1
      dialogueEpilogueLover_Ares_CreidneLarcei .include "text/dialogue/compiled/Epilogue/Lover_Ares_CreidneLarcei.dialogue.txt" ; B3EC75
      dialogueEpilogueLover_Ares_Noble .include "text/dialogue/compiled/Epilogue/Lover_Ares_Noble.dialogue.txt" ; B3ED26

      aEpilogueLoverGroups .binclude "data/epilogue/EpilogueLoverGroups.csv.asm"
      aEpilogueLoverPointersPeppy .binclude "data/epilogue/EpilogueLoverPointersPeppy.csv.asm" ; Daisy, Patty, Hermina, Fee, Laylea, Lene
      aEpilogueLoverPointersCreidneLarcei .binclude "data/epilogue/EpilogueLoverPointersCreidneLarcei.csv.asm"
      aEpilogueLoverPointersMuirneLana .binclude "data/epilogue/EpilogueLoverPointersMuirneLana.csv.asm"
      aEpilogueLoverPointersLindaTine .binclude "data/epilogue/EpilogueLoverPointersLindaTine.csv.asm"
      aEpilogueLoverPointersJeanneNanna .binclude "data/epilogue/EpilogueLoverPointersJeanneNanna.csv.asm"

      .dsection ModBankB3Section ; for mods: mod/mod.asm

      #END_BANK $B3

    .here

    ; The map movement sprites: generated from gfx/build/MapMovementSprites/sprites.streams by build.sh.
    .include "gfx/build/MapMovementSprites/Layout.asm"

    * = $348000
    .logical $B48000

      .dsection BackgroundPalettesB48000Section

    .here

    ; Compressed streams: generated from gfx/build/B48720/B48720.streams by build.sh.
    .include "gfx/build/B48720/Layout.asm"

    ; Unused space between blocks that cannot take a fill at their end (graphics,
    ; text and data placed by address). All zeros.

    * = $0BFFF2
    .logical $8BFFF2

      .fill 14, $00

    .here

    * = $0C8000
    .logical $8C8000

      .fill 5120, $00

    .here
    * = $146B27
    .logical $D46B27

      .fill 5337, $00

    .here

    * = $167F1B
    .logical $D67F1B

      .fill 229, $00

    .here

    * = $175E80
    .logical $D75E80

      .fill 384, $00

    .here

    * = $197E00
    .logical $D97E00

      .fill 512, $00

    .here

    * = $1A7E00
    .logical $DA7E00

      .fill 512, $00

    .here

    * = $1D6655
    .logical $DD6655

      .fill 219, $00

    .here

    * = $1E7F93
    .logical $DE7F93

      .fill 109, $00

    .here

    * = $1F7FF8
    .logical $DF7FF8

      .fill 8, $00

    .here

    * = $36FFFF
    .logical $B6FFFF

      .fill 1, $00

    .here

    * = $377BC8
    .logical $F77BC8

      .fill 56, $00

    .here

    * = $377C00
    .logical $F77C00

      .dsection SoundDataSection

    .here

    ; The rest of the last bank is free.
    #FILL_TO $400000

  .if LANG != "jpn"

    ; 8 MB ExHiROM: file $400000-$7DFFFF is banks $40-$7D (and the upper halves
    ; of $00-$3D). The CPU runs the vectors in bank $00, whose upper half is file
    ; $408000-$40FFFF, so build.py copies file $008000-$00FFFF (bank $80's upper
    ; half: rlReset, rlVBlank, rlIRQ, the header and vectors) there before the
    ; checksums are written. Keep that half free here.

    * = $400000
    .logical $400000

      ; Code of the localized builds (bank $40 lower half).
      .dsection VWFMenuTextSection
      .dsection VWFSlotsSection
      .dsection ChapterTitleCardsSection
      .dsection VWFLabelRunsSection
      .dsection SaveMenuTextSection
      .dsection SaveMenuFontSection
      .dsection PhaseBannerNamesSection
      .dsection FactionBannerNamesSection
      .dsection JugdralHistoryRowsSection
      .dsection TitleLogoLocalizedSection
      .dsection FirstGenerationEndingLocalizedSection
      .dsection DialogueLineSpacingSection
      .dsection ConversationTextOffsetSection
      .dsection VWFToneNamesSection

      #FILL_TO $408000

    .here

    * = $408000
    .logical $408000

      .fill $8000, 0          ; bank $00 = copy of bank $80's upper half (build.py)

    .here

    ; Banks $41-$4F: menu text strips (tools/menu_vwf.py), then free. File
    ; offset = CPU address in these banks, so no .logical.
    * = $410000

      .include "text/menutext/VWFStrips.asm"

      .cerror * > $500000, "menu text strips overflow banks $41-$4F"
      ; Free to $500000, a bank at a time (a fill across a bank makes 64tass warn).
      .fill ((* + $FFFF) & $FF0000) - *, 0
      .for _Bank := * >> 16, _Bank < (($500000) >> 16), _Bank += 1
        * = _Bank << 16
        .fill $10000, 0
      .endfor

    ; Banks $50-$6F: the language's dialogue that build.py moved out of the
    ; dialogue banks (each moved script's file there is a stub that runs it
    ; from here). File offset = CPU address in these banks, so no .logical.
    * = $500000

      .include "text/dialogue/ExHiROMLayout.asm"

      .cerror * > $700000, "dialogue overflows banks $50-$6F"
      ; Free to $700000, a bank at a time (a fill across a bank makes 64tass warn).
      .fill ((* + $FFFF) & $FF0000) - *, 0
      .for _Bank := * >> 16, _Bank < (($700000) >> 16), _Bank += 1
        * = _Bank << 16
        .fill $10000, 0
      .endfor

    ; Bank $70: localized graphics (the chapter title cards: tools/chapter_titles.py),
    ; then free. File offset = CPU address, so no .logical.
    * = $700000

      .include "gfx/ui/ChapterTitleCards/ChapterTitleCards.asm"

      #END_BANK $70

    ; Banks $71-$72: the compressed streams the language replaces (build.py
    ; lays them out in .build/<lang>.gen/gfx/build/localized/ with
    ; tools/stream_layout.py), in the lower halves: a stream that reaches
    ; $xx8000 is read on from the next bank's $0000, so stream_layout splits
    ; it there (gfx/build/localized/Localized.streams: start $710000, end
    ; $728000). Layout.asm places its own blocks; the rest of the last one's
    ; bank, and bank $72 if no stream reached it, are zeroed after them. A gap
    ; left in bank $71 when a stream goes on at $720000 is zero in the ROM too.
    * = $710000

      .include "gfx/build/localized/Layout.asm"

      .fill ((* + $FFFF) & $FF0000) - *, 0
      .if * < $730000
        .fill $730000 - *, 0
      .endif

    ; Bank $73: the save menu's dialogue face (tools/dialogue_font.py,
    ; font.json "faces"; engine/localization/save_menu_text.asm), its glyphs
    ; at the bank's start as the engine addresses them, then its widths.
    * = $730000

      .include "data/dialogue/SaveMenuFont.asm"

      #END_BANK $73

    ; Bank $74: the Jugdral history's rows, drawn at build time
    ; (tools/jugdral_history_render.py; engine/localization/jugdral_history.asm
    ; copies them to VRAM by DMA, so a row must not cross into bank $75).
    * = $740000

      .include "text/JugdralHistoryRows.asm"

      #END_BANK $74

    ; Banks $75-$7D: free, for mods (mod/mod.asm, docs/MODDING_DATA.md). Each
    ; bank has two slots: ModBank7xSection, the lower half, for data read with
    ; long addresses ($7x0000-$7x7FFF); and ModBank3xSection, the upper half,
    ; for code, assembled at the $35-$3D mirror ($3x8000-$3xFFFF), where low RAM
    ; and the registers are mapped.

    * = $750000
      .dsection ModBank75Section
      #FILL_TO $758000
    * = $758000
    .logical $358000
      .dsection ModBank35Section
      #FILL_TO $360000
    .here

    * = $760000
      .dsection ModBank76Section
      #FILL_TO $768000
    * = $768000
    .logical $368000
      .dsection ModBank36Section
      #FILL_TO $370000
    .here

    * = $770000
      .dsection ModBank77Section
      #FILL_TO $778000
    * = $778000
    .logical $378000
      .dsection ModBank37Section
      #FILL_TO $380000
    .here

    * = $780000
      .dsection ModBank78Section
      #FILL_TO $788000
    * = $788000
    .logical $388000
      .dsection ModBank38Section
      #FILL_TO $390000
    .here

    * = $790000
      .dsection ModBank79Section
      #FILL_TO $798000
    * = $798000
    .logical $398000
      .dsection ModBank39Section
      #FILL_TO $3A0000
    .here

    * = $7A0000
      .dsection ModBank7ASection
      #FILL_TO $7A8000
    * = $7A8000
    .logical $3A8000
      .dsection ModBank3ASection
      #FILL_TO $3B0000
    .here

    * = $7B0000
      .dsection ModBank7BSection
      #FILL_TO $7B8000
    * = $7B8000
    .logical $3B8000
      .dsection ModBank3BSection
      #FILL_TO $3C0000
    .here

    * = $7C0000
      .dsection ModBank7CSection
      #FILL_TO $7C8000
    * = $7C8000
    .logical $3C8000
      .dsection ModBank3CSection
      #FILL_TO $3D0000
    .here

    * = $7D0000
      .dsection ModBank7DSection
      #FILL_TO $7D8000
    * = $7D8000
    .logical $3D8000
      .dsection ModBank3DSection
      #FILL_TO $3E0000
    .here

    ; File $7E0000-$7FFFFF is reachable only through the upper halves of $3E-$3F.
    .for _Bank := $7E, _Bank < $80, _Bank += 1

      * = _Bank << 16
      .logical _Bank << 16

        .fill $10000, 0

      .here

    .endfor

  .endif
