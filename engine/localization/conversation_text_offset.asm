; The conversation boxes' text 2 px further left in localized builds (LANG !=
; "jpn"; build.asm assembles this file only there, in bank $40).
;
; The text of a DIALOGUE_WITH_BG conversation starts at tile column 2, x = 16.
; Localized map dialogue starts at x = 14 (dialogue_procs.asm), in a frame at
; the same place, so BG3 is scrolled 2 px here as well: both have a 5 px left
; margin, and a 232 px line ends clear of the right frame.
;
; The scroll is set when the conversation's text starts and cleared once the
; screen is blank on the way out. CONVERSATION_EXIT_MAP and _FADE_OUT need no
; clearing: what follows them writes its own BG3 scroll (the map's reload,
; map_display.asm; the next conversation's rlCastleScreenSetup; the epilogue's
; rlHardwareResetScreenPosMathHDMA).

    .section ConversationTextOffsetSection

      .al
      .xl

      rlConversationStartTextOffset

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlResetDialogueEngine in rsConversationStart.

        jsl rlResetDialogueEngine
        lda #2
        sta wBufferBG3HOFS
        rtl

        .databank 0

      rlConversationEndTextOffsetCourtyard

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlBuildCastleUnitList in rsConversationEnd.

        stz wBufferBG3HOFS
        jml rlBuildCastleUnitList

        .databank 0

      rlConversationEndTextOffsetTown

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlGetFactionSlotLocationID in rsConversationEnd; A is its input.

        stz wBufferBG3HOFS
        jml rlGetFactionSlotLocationID

        .databank 0

      rlConversationEndTextOffsetEpilogue

        .al
        .xl
        .autsiz
        .databank ?

        ; In place of rlShowNextEpilogueCharacterEnding in rsConversationFadeOut.

        stz wBufferBG3HOFS
        jml rlShowNextEpilogueCharacterEnding

        .databank 0

    .endsection ConversationTextOffsetSection
