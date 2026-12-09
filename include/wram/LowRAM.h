  ; Low RAM: $00:0000-$00:1FFF, the first 8 KB of work RAM ($7E:0000-$7E:1FFF),
  ; which every bank $00-$3F and $80-$BF also maps at $0000-$1FFF. The engine
  ; addresses it with 16-bit (absolute) and direct-page operands whatever the data
  ; bank, so anything read from more than one bank lives here. The stack and the
  ; direct page are here too. Blocks are in address order; a block at the same
  ; address as the one before it shares that RAM in another part of the game.

  .virtual $000000

    wR0  .word ? ; $000000
    wR1  .word ? ; $000002
    wR2  .word ? ; $000004
    wR3  .word ? ; $000006
    wR4  .word ? ; $000008
    wR5  .word ? ; $00000A
    wR6  .word ? ; $00000C
    wR7  .word ? ; $00000E
    wR8  .word ? ; $000010
    wR9  .word ? ; $000012
    wR10 .word ? ; $000014
    wR11 .word ? ; $000016
    wR12 .word ? ; $000018
    wR13 .word ? ; $00001A
    wR14 .word ? ; $00001C
    wR15 .word ? ; $00001E
    wR16 .word ? ; $000020
    wR17 .word ? ; $000022

    lR18 .long ? ; $000024
    lR19 .long ? ; $000027
    lR20 .long ? ; $00002A
    lR21 .long ? ; $00002D
    lR22 .long ? ; $000030
    lR23 .long ? ; $000033
    lR24 .long ? ; $000036
    lR25 .long ? ; $000039

    wR26 .word ? ; $00003C
    wR27 .word ? ; $00003E
    wR28 .word ? ; $000040
    wR29 .word ? ; $000042
    wR30 .word ? ; $000044
    wR31 .word ? ; $000046
    wR32 .word ? ; $000048
    wR33 .word ? ; $00004A
    wR34 .word ? ; $00004C
    wR35 .word ? ; $00004E
    wR36 .word ? ; $000050
    wR37 .word ? ; $000052

    lR38 .long ? ; $000054
    lR39 .long ? ; $000057

    wR40 .word ? ; $00005A
    wR41 .word ? ; $00005C
    wR42 .word ? ; $00005E
    wR43 .word ? ; $000060

    lR44 .long ? ; $000062
    lR45 .long ? ; $000065

    wR46 .word ? ; $000068

    lR47 .long ? ; $00006A
    lR48 .long ? ; $00006D

    bBufferINIDISP    .byte ? ; $000070
    bBufferOBSEL      .byte ? ; $000071
    wBufferOAMADD     .word ? ; $000072
    bBufferBGMODE     .byte ? ; $000074
    bBufferMOSAIC     .byte ? ; $000075
    bBufferBG1SC      .byte ? ; $000076
    bBufferBG2SC      .byte ? ; $000077
    bBufferBG3SC      .byte ? ; $000078
    bBufferBG4SC      .byte ? ; $000079
    bBufferBG12NBA    .byte ? ; $00007A
    bBufferBG34NBA    .byte ? ; $00007B
    bBufferM7SEL      .byte ? ; $00007C
    bBufferW12SEL     .byte ? ; $00007D
    bBufferW34SEL     .byte ? ; $00007E
    wBufferBG1HOFS    .word ? ; $00007F
    wBufferBG1VOFS    .word ? ; $000081
    wBufferBG2HOFS    .word ? ; $000083
    wBufferBG2VOFS    .word ? ; $000085
    wBufferBG3HOFS    .word ? ; $000087
    wBufferBG3VOFS    .word ? ; $000089
    wBufferBG4HOFS    .word ? ; $00008B
    wBufferBG4VOFS    .word ? ; $00008D
    bBufferWOBJSEL    .byte ? ; $00008F
    bBufferWH0        .byte ? ; $000090
    bBufferWH1        .byte ? ; $000091
    bBufferWH2        .byte ? ; $000092
    bBufferWH3        .byte ? ; $000093
    bBufferWBGLOG     .byte ? ; $000094
    bBufferWOBJLOG    .byte ? ; $000095
    bBufferTM         .byte ? ; $000096
    bBufferTS         .byte ? ; $000097
    bBufferTMW        .byte ? ; $000098
    bBufferTSW        .byte ? ; $000099
    bBufferCGWSEL     .byte ? ; $00009A
    bBufferCGADSUB    .byte ? ; $00009B
    bBufferCOLDATA_0  .byte ? ; $00009C
    bBufferCOLDATA_1  .byte ? ; $00009D
    bBufferCOLDATA_2  .byte ? ; $00009E
    bBufferCOLDATA_3  .byte ? ; $00009F
    bBufferSETINI     .byte ? ; $0000A0

  .endvirtual

  .virtual $0000B1

    bBufferNMITIMEN   .byte ? ; $0000B1
    bBufferVTIMEL     .byte ? ; $0000B2
    bBufferVTIMEH     .byte ? ; $0000B3
    bBufferHTIMEL     .byte ? ; $0000B4
    bBufferHTIMEH     .byte ? ; $0000B5
    bBufferHDMAEN     .byte ? ; $0000B6
    bBufferMEMSEL     .byte ? ; $0000B7

  .endvirtual

  .virtual $0000C8

    DecompressionVariables .block ; $0000C8
      lSource .long ?             ; $0000C8
      .union
        lDest .long ?             ; $0000CB
        .struct
          bVar0 .byte ?           ; $0000CB
          bVar1 .byte ?           ; $0000CC
          bMethodCount .byte ?    ; $0000CD
        .endstruct
      .endunion
      lTemp .long ?               ; $0000CE
      bCount .byte ?              ; $0000D1
      bFlag .byte ?               ; $0000D2
    .endblock

    wVBlankPointer            .word ? ; $0000D3
    wIRQPointer               .word ? ; $0000D5
    wMainLoopPointer          .word ? ; $0000D7
    wVBlankFlag               .word ? ; $0000D9
      ; Bit 15 is set while rlVBlank runs the routine at wVBlankPointer. An NMI that
      ; finds it still set is a lag frame: rlVBlank takes its short path and returns
      ; to the routine it interrupted.
    wVBlankEnabledFramecount  .word ? ; $0000DB
      ; Frames whose VBlank routine finished. rlHaltUntilVBlank (the main loop's wait)
      ; waits for it to change; a few effects read it as a frame timer.
    wVBlankDisabledFramecount .word ? ; $0000DD
      ; Lag frames (rlVBlank's short path). Nothing reads it.

  .endvirtual

  .virtual $0000E0

    wJoyRepeatDelay    .word ? ; $0000E0
      ; This is the time before
      ; an input is set to automatically
      ; repeat.
    wJoyRepeatInterval .word ? ; $0000E2
      ; This is the time between
      ; automatically-repeated inputs.
    wJoy1Input         .word ? ; $0000E4
    wJoy2Input         .word ? ; $0000E6
      ; These are the inputs
      ; being read from the joypads.
    wJoy1New           .word ? ; $0000E8
    wJoy2New           .word ? ; $0000EA
      ; These are the strictly-new
      ; button presses this frame.
    wJoy1Repeated      .word ? ; $0000EC
    wJoy2Repeated      .word ? ; $0000EE
      ; These are the buttons that
      ; are being automatically
      ; repeated.
    wJoy1Old           .word ? ; $0000F0
      ; This is the previous frame's
      ; inputs for joypad 1.
                       .fill 4 ; $0000F2
    wJoy1RepeatTimer   .word ? ; $0000F6
      ; This timer is decremented
      ; every frame while a button
      ; combination is held. Starts
      ; at wJoyRepeatDelay and is
      ; reset to wJoyRepeatInterval
      ; when it reaches 0.
    wJoy2Old           .word ? ; $0000F8
      ; This is the previous frame's
      ; inputs for joypad 2.
                       .fill 4 ; $0000FA
    wJoy2RepeatTimer   .word ? ; $0000FE
      ; This timer is decremented
      ; every frame while a button
      ; combination is held. Starts
      ; at wJoyRepeatDelay and is
      ; reset to wJoyRepeatInterval
      ; when it reaches 0.

    aBGPaletteBuffer .block      ; $000100 0.01
      aPalette0 .dstruct Palette ; $000100 0.01
      aPalette1 .dstruct Palette ; $000120 0.01
      aPalette2 .dstruct Palette ; $000140 0.01
      aPalette3 .dstruct Palette ; $000160 0.01
      aPalette4 .dstruct Palette ; $000180 0.01
      aPalette5 .dstruct Palette ; $0001A0 0.01
      aPalette6 .dstruct Palette ; $0001C0 0.01
      aPalette7 .dstruct Palette ; $0001E0 0.01
    .endblock

    aOAMPaletteBuffer .block     ; $000200 0.01
      aPalette0 .dstruct Palette ; $000200 0.01
      aPalette1 .dstruct Palette ; $000220 0.01
      aPalette2 .dstruct Palette ; $000240 0.01
      aPalette3 .dstruct Palette ; $000260 0.01
      aPalette4 .dstruct Palette ; $000280 0.01
      aPalette5 .dstruct Palette ; $0002A0 0.01
      aPalette6 .dstruct Palette ; $0002C0 0.01
      aPalette7 .dstruct Palette ; $0002E0 0.01
    .endblock

  .endvirtual

  .virtual $000300

    wGameStateRoutine2 .word ? ; $000300
    wGameStateRoutine1 .word ? ; $000302
      ; Every frame, rlRunGameStateRoutines runs the routine at index
      ; wGameStateRoutine1 in aGameStateRoutines and then the one at index
      ; wGameStateRoutine2. An entry with bank $7D instead sets wGameStateRoutine1.
    wGameStateStep .word ?     ; $000304
      ; A step counter for the current game state. The routines that set up a
      ; state clear it, and state routines advance it as they go.
    lTaskJumpPointer .long ?   ; $000306
      ; Indirect target jumped to by rlRunVBlankHookInit / rlRunVBlankHookCycle.
    aTaskTable .block          ; $000309 ($30 bytes: 16 x 3-byte long pointers)
      ; The per-frame engines' routines (rlRegisterVBlankHook), run every frame by
      ; rlRunVBlankHooks from slot 15 down. Boot registers five: procs, active
      ; sprites, HDMA, the IRQ engine (a routine that does nothing) and events.
      lEntry0 .long ?          ; $000309
      .fill 45                 ; $00030C-$000338
    .endblock

  .endvirtual

  .virtual $000339

    wScreenFadingTimeIncrement .word ?  ; $000339
    wScreenFadingTimer         .word ?  ; $00033B
    wScreenFadingFlag          .word ?  ; $00033D
    wScreenFadingProcInput     .word ?  ; $00033F
    bDMAPendingChannels        .byte ?  ; $000341
    bHDMAPendingChannels       .byte ?  ; $000342
    wDMAArrayPosition .word ?           ; $000343
    bDMAArrayFlag .byte ?               ; $000345
    aDMAArray .fill $100                ; $000346
      ; The DMA queue: entries of a type byte and its fields (1 CGRAM, 7 bytes; 2 to
      ; VRAM and 3 from VRAM, 9 bytes; 4 any register, 11 bytes), ended by a 0.
      ; rlProcessDMAStructArray sends it in VBlank on channel 1; nothing checks for
      ; overflow when adding, and the sender hangs if it reads past $100 bytes.
    wDecompressionArrayPosition .word ? ; $000446
    bDecompressionArrayFlag .byte ?     ; $000448
    aDecompressionArray .fill $20       ; $000449
      ; The decompression queue: 6-byte entries (source, destination), ended by a 0
      ; source. Five fit; the fifth's end marker spills onto bFrameCounterByOnes and bFrameCounterByThrees.
    bFrameCounterByOnes .byte ?         ; $000469
      ; +1 a frame (rlIncreaseFrameCounters). Its only reader is rlInitRNArray, which
      ; runs before the first VBlank, so it reads 0.
    bFrameCounterByThrees .byte ?       ; $00046A
      ; +3 a frame (rlIncreaseFrameCounters). Nothing reads it.
    aRNArray .fill 55                   ; $00046B
    wRNIndex .word ?                    ; $0004A2
    bRNGTemp1 .byte ?                ; $0004A4
    bRNGTemp2 .byte ?                ; $0004A5

  .endvirtual

  .virtual $0004A6

    lBlockCopySource .long ?      ; $0004A6
    lBlockCopyDestination .long ? ; $0004A9
    wBlockCopySize .word ?        ; $0004AC
    rsBlockCopyMVNRAM .block      ; $0004AE
      mvn #$00,#$00
      rts
    .endblock
    rsBlockCopyMVPRAM .block      ; $0004B2
      mvp #$00,#$00
      rts
    .endblock

  .endvirtual

  .virtual $0004B6

    ; The sound loader's variables (rlInitSound clears $04B6-$0515). A script
    ; channel's values are at +0 for channel 0 and +2 for channel 1.
    wSoundHeaderAddress .word ?   ; $0004B6
      ; <>aSoundHeader.
    .union
      wSoundDataBankHigh .word ?  ; $0004B8
        ; (`aSoundHeader) << 8. Added to a pointer's high byte, it gives the
        ; high byte and bank of an address in the sound data.
      .struct
        .byte ?
        bSoundDataBank .byte ?    ; $0004B9
      .endstruct
    .endunion
    wMusicID .word ?              ; $0004BA
      ; The song script channel 0 plays (1-160, aSoundScripts; 0 none), set by
      ; the code that changes the music (the debug menu's sound test too).
      ; Bit 15: upload with VBlank off. A request: rsStepSoundScript sets it back
      ; to 0 when the script ends (the song plays on in the APU) and keeps the
      ; number in aSoundScriptPrevious, so code waits for 0 to know a song started.
    wSoundScript1ID .word ?       ; $0004BC
      ; The same for channel 1; nothing in the build sets it.
    aSoundScriptPositions .fill 4 ; $0004BE
      ; Per channel: offset of the next word of the script.
    aSoundScriptWaits .fill 4     ; $0004C2
      ; Per channel: frames left before the next command.
    aSoundScriptRunning .fill 4   ; $0004C6
      ; Per channel: the script ID being run; a different wMusicID restarts.
    aSoundChannelFadeState .block ; $0004CA: Ch0 fade state; +3 ($0004CD) Ch1
      bMode  .byte ?              ; $0004CA
      bLevel .byte ?              ; $0004CB
      bFlags .byte ?              ; $0004CC
    .endblock
    aSoundChannelFadeState2  .fill 3 ; $0004CD
    aSoundChannelFadeTarget  .fill 3 ; $0004D0: Ch0 target; +3 ($0004D3) Ch1
    aSoundChannelFadeTarget2 .fill 3 ; $0004D3

  .endvirtual

  .virtual $0004D6

    ; Values for the APU's ports 0 and 2, sent by rlSendSoundQueuesToAPU: the
    ; one being sent, then up to four waiting (0 = empty).
    wSoundEffectCurrent .word ?   ; $0004D6
    aSoundEffectQueue .fill 8     ; $0004D8
      ; Filled by rlPlaySoundEffect and rlSendSoundCommand.
    wSoundEffect2Current .word ?  ; $0004E0
    aSoundEffect2Queue .fill 8    ; $0004E2
      ; Filled by rlPlaySoundEffect2.
    bSoundFlags .byte ?           ; $0004EA
      ; Bit 0: rlPlaySoundEffect does nothing. Bit 2: rlPlaySoundEffect2 does
      ; nothing. Bit 4: rlQueueSoundCommand drops values $C8-$DF. rlUpdateSound
      ; acts when bits 4 and 6 change.
    bSoundResendCommand .byte ?   ; $0004EB
      ; The last command $CB-$CD rlQueueSoundCommand queued;
      ; rlSoundOnFlag10Cleared queues it again.
    bSoundFlagsApplied .byte ?    ; $0004EC
      ; Bits 4 and 6 of bSoundFlags as rlUpdateSound last acted on them.
    .byte ?                       ; $0004ED
    wSoundScriptChannel .word ?   ; $0004EE
      ; The channel rsStepSoundScript is stepping (0 or 2).
    wSoundTemp .word ?            ; $0004F0
      ; Scratch for the upload code: the word being run, a count of words.
    wSoundUploadDestination .word ? ; $0004F2
      ; The SPC address the next chunk goes to.
    bAPUUploading .byte ?         ; $0004F4
      ; Nonzero while data is being uploaded to the APU; the sound queues wait.
      ; The value is sent on port 0 as the kind of upload ($FE the driver, $FA-$FD
      ; uploads from scripts).
    bSoundUploadNoVBlank .byte ?  ; $0004F5
      ; Nonzero: rlRunSoundUploadList turns VBlank off while it uploads.
    bAPUStatus .byte ?            ; $0004F6
      ; Read from APU port 3 every frame.
    bSoundUpdateSlot .byte ?      ; $0004F7
      ; Cycles 0, 3, 6 (+3 mod 9) each frame in rlUpdateSound.
    wSoundScriptCommand .word ?   ; $0004F8
      ; The script word being run; its low 10 bits are the frames to wait.
    wSoundDeferredUpload .word ?  ; $0004FA
      ; An upload list script commands 11-14 left for rlRunDeferredSoundUpload
      ; (0 none), sent with bSoundDeferredUploadMode as bAPUUploading.
    bSoundDeferredUploadMode .byte ? ; $0004FC
    bSoundIndirectStep .byte ?    ; $0004FD
      ; Which entry of an indirect upload list rsGetIndirectSoundUpload returns
      ; next (0 starts again).
    aSoundIndirectLast .fill 2    ; $0004FE
      ; The last indirect upload ID from $3C up (+0) and below $3C (+1): asked
      ; for again at the start of its list, it uploads nothing.
    wSoundIndirectPending .word ? ; $000500
      ; Nonzero forces script command 17 to resend the sound upload command.

  .endvirtual

  .virtual $000502

    wSoundBuffer1Chunk .word ?    ; $000502
      ; The chunk table entry decompressed into the buffer at $7E5358, so it is
      ; not decompressed again.
    wSoundBuffer2Chunk .word ?    ; $000504
      ; The same for the buffer at $7E6358 (SOUND_CHUNK_BUFFER2).
    bAPUPort1 .byte ?             ; $000506
      ; Read from APU port 1 by rlSendSoundQueuesToAPU.
    bSoundBufferFirstByte .byte ? ; $000507
      ; The first byte of the chunk last decompressed; script command 17
      ; compares it with bAPUPort1.
    wSoundUploadBusyFlag .word ?  ; $000508
      ; Nonzero pauses script command 17.
    wSoundQueueFlags .word ?      ; $00050A
      ; ORed into commands queued by rsSoundScriptQueueCommand and cleared.

  .endvirtual

  .virtual $00050C

    aSoundTerrain .fill 4         ; $00050C
      ; Two offsets into aSoundTerrainUploads, from the terrain of the battle's
      ; units (rsSoundUploadCommandReadTerrain).
    aSoundScriptPrevious .fill 4  ; $000510
      ; Per channel: the script ID that ran last, saved when its script ends.

  .endvirtual

  ; Map menus: the windows drawn on BG3 over the map (engine/menus/map_menu/).
  ; rlInitMapMenus clears $000516-$00053F.

  .virtual $000516

    wMapMenuVRAMTilemap .word ?   ; $000516 ; VRAM word address of BG3's tilemap
    lMapMenuBGBuffer .long ?      ; $000518 ; the BG3 tilemap buffer the menus are drawn into (aBG3TilemapBuffer)
    .fill 6                       ; $00051B
    bMapMenuFlags .byte ?         ; $000521
      ; Bitfield
      ; $02, $04, $08, $10 = something changed: upload the dirty rows in VBlank
      ; $20 = hold the uploads
      ; $40 = rlDrawMapMenuBG3 also draws the menus in front of the current one
      ; $80 = uploads on (rlEnableMapMenuUploads)
    lMapMenuListHead .long ?      ; $000522 ; the first open map menu; each links the next (structMapMenu.Next), back to front
    ; $000525

  .endvirtual

  .virtual $00052A

    wMapMenuDirtyTop .word ?                ; $00052A ; first BG3 row to upload (32 = none)
    wMapMenuDirtyBottom .word ?             ; $00052C ; last BG3 row to upload
    lMapMenuRAMEntryPointer .long ?         ; $00052E
    lMapMenuTilemapRAMEntryPointer .long ?  ; $000531
    wMapMenuNewPosition .word ?             ; $000534 ; argument of rlMoveMapMenu: column, row; bit 15 hides the menu
    bMapMenuDMABusyFlags .byte ?            ; $000536
      ; rlHandleMapMenuDecompressionDMA's one slot. Any bit set: the slot is taken,
      ; and other callers get carry set. Cleared when the request finishes.
      ; $0001 = busy decompressing
      ; $0002 = busy dma-ing
      ; $0080 = taken by the caller whose return address is in lMapMenuDMADataPointer
    lMapMenuDMADataPointer .long ?          ; $000537 ; the caller's return address (its inline data), which identifies the request

    aCurrentTilemapInfo .block 
      wBaseTile .word ?                     ; $00053A
    .bend
    wMapMenuClearTile .word ?               ; $00053C ; what rlClearMapMenuTiles fills a menu with
    wMapMenuTransparentTile .word ?         ; $00053E ; not copied to BG3; cleared BG3 rows are filled with it
    lMenuOptionPointer .long ?                    ; $000540 ; the menu option list template (rlPushMenuOptionList), option definition (rlAddMenuOption) or selected option (rlSelectMenuOptionByIndex)
    wMenuOptionX .word ?                  ; $000543 ; X of the option rlAddMenuOption adds
    wMenuOptionY .word ?                  ; $000545 ; Y of the option rlAddMenuOption adds
    lMenuOptionListTop .long ?         ; $000547 ; the current (top) menu option list; each list block keeps the previous top at +2, so the lists form a stack

  .endvirtual

  .virtual $00054A

    lStructPointer1 .long ?       ; $00054A
    ; For saving, this is the data source.
    ; For loading, this is the destination.
    lPendingStructEntryPointer .long ? ; $00054D ; staged 24-bit entry pointer copied to lStructPointer1

  .endvirtual

  .virtual $000550

    wStructIndex .word ?          ; $000550
    ; Is 1 indexed instead of 0 indexed.
    wStructCurrentCount .word ?   ; $000552 ; current struct count
    wStructSize .word ?           ; $000554
    wStructIndexAlternate .word ? ; $000556
    wStructMultiplyTemp1 .word ?  ; $000558 ; multiplicand shifted left in rsGetRAMStructOffset
    wStructMultiplyTemp2 .word ?  ; $00055A ; struct size added per bit in rsGetRAMStructOffset
    lStructPointer2 .long ?       ; $00055C
    ; For saving, this is the destination.
    ; For loading, this is the data source.

  .endvirtual

  .virtual $000565

    lRAMAreaPointer .long ?             ; $000565
    lRAMAreaPointerBuffer .long ?       ; $000568
    wRAMAreaHandlesPerBlock .word ?              ; $00056B
    wLoadedUnitCount .word ?            ; $00056D
    wSelectedUnitDataRAMPointer .word ? ; $00056F
    lRoutineVariable .long ?            ; $000571
    wRoutineVariable1 .word ?           ; $000574
      ; Used for basically everything
    wRoutineVariable2 .word ?           ; $000576
    wRoutineVariable3 .word ?           ; $000578
    wCurrentClassDataROMPointer .word ? ; $00057A
    wMapActionTargetType .word ?        ; $00057C ; jump table index into aMapActionRoutines
    wSelectedInventorySlot .word ?      ; $00057E
    wTargetEventLocationEntry .word ?   ; $000580 ; castle/location event entry passed between map, AI, and return
    .byte ? ; $000582

  .endvirtual

  .virtual $000583

    wCurrentItemDataROMPointer .word ?  ; $000583
    wTempItemDataROMPointer .word ?     ; $000585 ; scratch item ROM pointer / stat sum
    wCurrentItemDataRAMPointer .word ?  ; $000587
    wLoadedFactionCount .word ?         ; $000589
    wDeployedUnitsCount .word ?         ; $00058B
    lRAMBufferPointer .long ?           ; $00058D
    wEventLocationEntry .word ?         ; $000590
    wMenuState .word ?                  ; $000592 ; active arena/shop/castle menu substate jump index
    wNextMenuState .word ?              ; $000594 ; pending wMenuState or wGameStateStep applied after fade/wait

  .endvirtual

  .virtual $000596

    wMapTileIDMask .word ?    ; $000596
      ; ANDed with each aMapData word to get the tile ID ($03FF on the chapter map).
    wMapScrollXPixels .word ? ; $000598
    wMapScrollYPixels .word ? ; $00059A
    aMapColumnUploadBuffer .fill $40          ; $00059C
    aMapRowUploadBuffer .fill $80             ; $0005DC
    aMapSecondaryRowUploadBuffer .fill $40    ; $00065C
    aRangeOverlayColumnUploadBuffer .fill $40 ; $00069C
    aRangeOverlayRowUploadBuffer .fill $40    ; $0006DC

  .endvirtual

  .virtual $00071C

    wMovementMapWindowLeft .word ?          ; $00071C
    wMovementMapWindowTop .word ?           ; $00071E
    wMovementMapWindowRight .word ?         ; $000720
    wMovementMapWindowBottom .word ?        ; $000722
      ; The map tiles aMovementMap covers: 64x64 around the selected unit
      ; (rsSetMovementMapWindowAndRedraw). Right and bottom are left + 64 and
      ; top + 64 before clamping and are also the origin for the index.
    wTilemapRedrawOffset .word ?            ; $000724
      ; Where the next row goes in aBG2TilemapBuffer/aBG3TilemapBuffer while the
      ; whole map or range overlay is redrawn.
    wMapScrollSpeed .word ?                 ; $000726
    wMapPixelScrollDistance .word ?         ; $000728
    wMapTileBufferWrapped .word ?           ; $00072A ; set when a row or column being built wraps to the start of its buffer
    wMapColumnUploadFlag .word ?            ; $00072C ; rlUploadMapRowAndColumn copies the column buffer when set
    wMapRowUploadFlag .word ?               ; $00072E ; rlUploadMapRowAndColumn copies the row buffer when set
    wMapColumnUploadVRAMOffset .word ?      ; $000730
    wMapRowUploadVRAMOffset .word ?         ; $000732
    wMapSavedScrollXPixels .word ?          ; $000734
    wMapSavedScrollYPixels .word ?          ; $000736
    wMapScrollCurrentPixelDistance .word ?  ; $000738
    wMapScrollingFlag .word ?               ; $00073A ; set while the camera scrolls (rlContinueMapScroll)
    wMapEnableXScrollFlag .word ?           ; $00073C
    wMapEnableYScrollFlag .word ?           ; $00073E
    wMapMinXScroll .word ?                  ; $000740
    wMapMaxXScroll .word ?                  ; $000742
    wMapMinYScroll .word ?                  ; $000744
    wMapMaxYScroll .word ?                  ; $000746
    ; $000748

  .endvirtual

  .virtual $000750

    wMapScrollDirectionIdentifier .word ? ; $000750
    .word ? ; $000752
    .word ? ; $000754
    .word ? ; $000756
    wMapCursorResting .word ? ; $000758 ; set for a frame when the cursor comes to rest on a tile
    wMapDisplayFlags .word ?    ; $00075A
    wMapWidthMode .word ?     ; $00075C
      ; 4: aMapData rows are 64 tiles; anything else (8): 128 tiles.
    .word ? ; $00075E
    wMapXOffset .word ?       ; $000760
    wMapYOffset .word ?       ; $000762
    wMapCursorMoved .word ?   ; $000764 ; bit 0: the cursor moved this step (rlMoveMapCursorInDirection)
    wMapCursorStepping .word ? ; $000766 ; set while the cursor or a walking unit is partway through a 16-pixel step
    wCursorXOffset .word ?    ; $000768
    wCursorYOffset .word ?    ; $00076A
    wMovingUnitXPixel .word ? ; $00076C ; where the moving unit sprite is drawn in state 1 (map pixels)
    wMovingUnitYPixel .word ? ; $00076E
    wUnitSelectedFlag .word ? ; $000770 ; nonzero while a unit is picked up and its range overlay shown

  .endvirtual

  .virtual $000772

    wActiveUnitDeploymentOffset .word ? ; $000772
      ; The deployment offset of the unit the map code is acting with: set when a
      ; unit is chosen for an action, and read wherever that unit is needed.
    wMapTargetDeploymentOffset .word ? ; $000774 ; selected target unit deployment offset
    wMapTargetSearchIndex .word ?      ; $000776 ; $0000-$03FF index into aTargetDistanceMap
    wMapCursorXTile .word ?            ; $000778 ; selected destination X tile / camera pan X tile delta
    wMapCursorYTile .word ?            ; $00077A ; selected destination Y tile / camera pan Y tile delta
    wMapCursorOriginXTile .word ?      ; $00077C ; saved unit origin X tile for move cancel
    wMapCursorOriginYTile .word ?      ; $00077E ; saved unit origin Y tile for move cancel
    wMapSavedCursorXPixel .word ?      ; $000780 ; cursor absolute X pixel saved across move
    wMapSavedCursorYPixel .word ?      ; $000782 ; cursor absolute Y pixel saved across move
    wMapPanTargetDeploymentOffset .word ? ; $000784 ; unit deployment offset targeted by camera pan
    wMapReturnFlags .word ?            ; $000786
      ; What the map does on return from a menu or the castle (MAP_RETURN_* in
      ; include/Map.h): send the cursor to the active unit, start a castle staff's
      ; target selection, and whether that selection is running or came from the
      ; castle grid.
    wMapSystemFlags .word ?            ; $000788 ; bitfield:
      ; $0001 = JOY_Y held (recomputed per frame by rsUpdateMapSystemFlags)
      ; $0002 = a unit is selected, or wMapReturnFlags or wMapActionMode is nonzero
      ; $0004 = wMapCursorState is not 0
      ; $0008 = map cursor / unit action HUD update
      ; $0010 = an event is running (wEventEngineFlags nonzero)
      ; $0020 = the minimap is open
      ; $0040 = faction phase setup active
      ; $0080 = unit window / map menu open (rlHideMapWindows/D5)
      ; $4000 = a warp castle was chosen on the minimap
      ; $8000 = sets wMapCursorResting for a frame
    wDeployedUnitScanCounter .word ?   ; $00078A ; deployed unit iteration count vs wDeployedUnitsCount

  .endvirtual

  .virtual $00078C

    wTempVariable1 .word ? ; $00078C
    wTempVariable2 .word ? ; $00078E
      ; Temporary values used by many unrelated routines: prices, portrait IDs,
      ; weapons and their ranges, map coordinates and more.
    wMapScratch .word ? ; $000790 ; tilemap / path helper scratch
    ; Skip $000792 (multi-purposed in the map code).

  .endvirtual

  .virtual $000794

    aMovementPath .fill $40 ; $000794
      ; The walking path rsBuildMovementPath writes, one word per step from the
      ; destination back to the unit: 1 down, 2 up, 3 right, 4 left.
      ; wMapScrollScriptOffset indexes it as the unit walks.

  .endvirtual

  .virtual $0007D4

    wMapScrollScriptOffset .word ?      ; $0007D4
    wSavedMapScrollScriptOffset .word ? ; $0007D6 ; saves wMapScrollScriptOffset around movement-arrow calc
    wMapCursorState .word ?             ; $0007D8
      ; What the map cursor is doing (MAP_CURSOR_* in include/Map.h); see
      ; engine/map/map_cursor.asm.
    wMovingUnitSpriteState .word ?      ; $0007DA ; 0 idle, 1 selected, 2 moving/acting
    wMovingUnitSpriteFrame .word ?      ; $0007DC ; moving map sprite frame index
    wMovingUnitSpriteTimer .word ?      ; $0007DE ; countdown timer reloaded from aMapSpriteWalkFrameDelays
    wMapActionMode .word ?              ; $0007E0 ; MAP_ACTION_MODE_* (include/Map.h): how the active unit's move began, for undoing it

  .endvirtual

  .virtual $0007E2

    wMovingUnitSpriteFacing .word ? ; $0007E2 ; 0 left, 8 right, $10 up, $18 down
    wMapSpriteFrameCounter .word ?        ; $0007E4 ; incremented after map sprite VRAM DMA cycles
    wMapSpriteFrameByteOffset .word ?     ; $0007E6 ; animation frame byte offset added to lMapSpriteGraphicsPointer
    wMapSpriteAnimationPauseFlags .word ? ; $0007E8 ; $8000 disables map sprite DMA, $0001 disables tile anim/mouth
    lMapSpriteGraphicsPointer .long ?     ; $0007EA ; 24-bit base pointer to map sprite GFX

    aDynamicMapSpriteDMASources .block ; $0007ED ($30 bytes: 8 x 6-byte top/bottom .long pairs)
      lTopHalf    .long ?              ; $0007ED
      lBottomHalf .long ?              ; $0007F0
      .fill 42                         ; $0007F3-$00081C
    .endblock

    aDynamicMapSpriteVRAMDestinations .block ; $00081D ($30 bytes: 8 x 6-byte stride matching DMASources)
      wTopHalf    .word ?              ; $00081D
      .byte ?                          ; $00081F
      wBottomHalf .word ?              ; $000820
      .fill 43                         ; $000822-$00084C
    .endblock

  .endvirtual

  .virtual $000867

    aMovingMapSpritesMapSprites .fill (size(word) * 4) ; $000867
      ; If bit $8000 is set, its a tall sprite.
    wMapActionActiveFlag .word ?               ; $00086F ; 0 idle, 1 active, $FFFF AI/scripted map move
    wActiveActionUnit1DeploymentOffset .word ? ; $000871 ; acting unit deployment offset
    wActiveActionUnit2DeploymentOffset .word ? ; $000873 ; target unit deployment offset ($FFFF none)
    wActiveActionDestinationX .word ?          ; $000875 ; destination X in pixels (tile << 4)
    wActiveActionDestinationY .word ?          ; $000877 ; destination Y in pixels (tile << 4)
    wActiveActionID .word ?                    ; $000879 ; action type (e.g. 4 seize, 11+ scripted)

    wCastleSubMenuStep .word ?                 ; $00087B ; castle/map sub-action step
    wCastleCursorX .word ?                     ; $00087D ; castle menu cursor X
    wCastleCursorY .word ?                     ; $00087F ; castle menu cursor Y
    .fill 4                                    ; $000881
    wStatusScreenTemp0885 .word ?                     ; $000885
    .fill 2                                    ; $000887

    wCastleListSubCount .word ?                ; $000889 ; items in the unit's inventory (0-7)
    wCastleScreenHandler .word ?               ; $00088B ; CASTLE_SCREEN_* (include/Castle.h)
    wCastleGridCursorXPixel .word ?            ; $00088D ; courtyard cursor X
    wCastleGridCursorYPixel .word ?            ; $00088F ; courtyard cursor Y
    wCastleCursorState .word ?                 ; $000891 ; CASTLE_CURSOR_* (include/Castle.h)
    wCastleUnitCommand .word ?                 ; $000893 ; CASTLE_COMMAND_* (include/Castle.h)
    wCastleTownFacility .word ?                ; $000895 ; CASTLE_TOWN_* (include/Castle.h)
    wCastleGridSlot .word ?                    ; $000897 ; 0-23, slot on the 4x6 courtyard grid
    wCastleGridSavedSlot .word ?               ; $000899 ; wCastleGridSlot kept while choosing a target
    wCastleSavedUnitRAMPointer .word ?         ; $00089B ; the unit that entered the castle ($FFFF none): set by
      ; rlEndUnitAction for every action, so a unit entering an allied castle is already here;
      ; $FFFF when the cursor opens the home castle; the arena saves its unit here
    wLoverHomeCastleConversationPending .word ? ; $00089D ; nonzero: rlBuildLoverHomeCastleConversation builds the next conversation's text
    wEnteredCastleLocationID .word ?           ; $00089F ; location ID of the castle entered
    wCastleMenuOptionIndex .word ?             ; $0008A1 ; the keeper option under the cursor
    wCastleConfirmCursorIndex .word ?          ; $0008A3 ; yes/no cursor (0 yes, 1 no)
    wCastleListWindowRow .word ?               ; $0008A5 ; cursor row 0-7 in a scrolling list
    wCastleListSelectedIndex .word ?           ; $0008A7 ; the list entry under the cursor
    wCastleListItemState .word ?               ; $0008A9 ; ItemState a stock list collects
    wCastleListItemCount .word ?               ; $0008AB ; entries in the stock list

    wConversationFlags .word ?                 ; $0008AD ; the conversation scene's portraits:
      ; $0001 = left portrait shown (cleared when it has faded out)
      ; $0002 = right portrait shown
      ; $0004 = draw the left window frame sprite (rsPushConversationLeftFrame)
      ; $0008 = draw the right window frame sprite
      ; $0010 = load the left portrait and fade it in (rsConversationLoadPortraits)
      ; $0020 = load the right portrait and fade it in
      ; $0040 = send the left window's tiles (rsConversationDrawWindows)
      ; $0080 = send the right window's tiles
    lConversationDialoguePointer .long ?       ; $0008AF ; the dialogue the scene shows
    wConversationLeftUnit .word ?              ; $0008B2 ; left portrait: unit pointer, character or portrait ID, by step
    wConversationRightUnit .word ?             ; $0008B4 ; right portrait: likewise
    wConversationBackground .word ?            ; $0008B6 ; dialogue background (aDialogueBackgroundPointers)
    wConversationExitMode .word ?              ; $0008B8 ; CONVERSATION_EXIT_* (include/Castle.h)
    wCastleEventUnit .word ?                   ; $0008BA ; the unit whose castle entry event is running

  .endvirtual

  .virtual $0008BC

    ; Faithful: toggles weapon stats <-> full item description view (0 = stats, 1 = description/popup)
    ; in Status Screen, Castle Lists, Item Window, and Map Attack weapon picker (mutually exclusive).
    wItemDescViewMode .word ? ; $0008BC

  .endvirtual

  .virtual $0008DA

    wEpiloguePart .word ?       ; $0008DA ; EPILOGUE_PART_*: where rsOpenEpilogueScreen starts
    wEpilogueCharacter .word ?  ; $0008DC ; the character whose ending scene plays (25-63)

  .endvirtual

  .virtual $0008DE

    aOAMYBandCounters .block ; $0008DE (12 x .byte counters under sep #$20 in rlScanSpriteLineOverflow)
      bBand0  .byte ? ; $0008DE
      bBand1  .byte ? ; $0008DF
      bBand2  .byte ? ; $0008E0
      bBand3  .byte ? ; $0008E1
      bBand4  .byte ? ; $0008E2
      bBand5  .byte ? ; $0008E3
      bBand6  .byte ? ; $0008E4
      bBand7  .byte ? ; $0008E5
      bBand8  .byte ? ; $0008E6
      bBand9  .byte ? ; $0008E7
      bBand10 .byte ? ; $0008E8
      bBand11 .byte ? ; $0008E9
    .endblock
    .fill 6                                    ; $0008EA-$0008EF
    bOAMRenderedSpriteCount .byte ?            ; $0008F0 ; active OAM entry count >> 2

  .endvirtual

  .virtual $0008F1

    aMovingMapSpriteAnimFrame .fill (size(word) * 4) ; $0008F1
    .fill (size(word) * 4)                ; $0008F9
    aMovingMapSpriteAnimTimer .fill (size(word) * 4) ; $000901
    .fill (size(word) * 4)                ; $000909
    aMovingMapSpriteFacing .fill (size(word) * 4) ; $000911
      ; Holds movement direction of a map sprite
    .fill (size(word) * 4)                ; $000919
    wMovingMapSpriteActiveMask .word ?                ; $000921
      ; Is a bitfield

  .endvirtual

  .virtual $000923

    ; The units' map sprites as rlDrawDeployedUnitMapSprites draws them in VBlank
    ; (engine/map/map_sprites.asm): a word for each of the 72 deployment slots,
    ; written every frame on the map.

    aDeployedUnitSpriteXPositions .fill 72 * size(word) ; $000923
      ; Screen X (the unit's map X less wMapScrollXPixels).
    aDeployedUnitSpriteYPositions .fill 72 * size(word) ; $0009B3
      ; Screen Y.
    aDeployedUnitSpriteAttributes .fill 72 * size(word) ; $000A43
      ; The OAM tile and attributes (palette by allegiance, or grey $0E00);
      ; 0 when the unit has no sprite on screen.

  .endvirtual

  .virtual $000AD3

    wEpilogueRecordCharacter .word ? ; $000AD3 ; the play record's current character (rlASMCRecordNextGeneration1Unit)

  .endvirtual

  .virtual $000AD7

    wArenaFightsWithOpponent .word ? ; $000AD7 ; fights started against the opponent at $2100 (rsArenaMenuStepFadeAndStartBattle);
      ; 0 when the arena opens and after a win. Nonzero after a yield: the opponent is still built,
      ; so leaving runs rlHandleArenaExitEvent to free it, and the weapon list returns to the yield menu.
    wArenaMoneyCounter .word ?       ; $000AD9 ; the money shown while the prize counts up: the unit's money
      ; before the fight, raised 100 a frame to its money after it (rsArenaMenuStepCountUpGold)

  .endvirtual

  .virtual $000ADD

    ; The battle scene (include/BattleScene.h). Its names are used only in the
    ; battle scene files.

    bBattleSceneLetterboxINIDISP .byte ? ; $000ADD ; INIDISP for the top 15 lines ($8F: blank)
    bBattleSceneQueuesIdle .byte ?       ; $000ADE ; bit 0 combatant 1's move queue is empty, bit 1 combatant 2's (rlBattleAnimationRunMoveQueue)
    .byte ?                              ; $000ADF
    bBattleSceneRoundState    .byte ? ; $000AE0 ; BattleSceneRoundMayRun ...
    lBattleSceneRoundPointer  .long ? ; $000AE1 ; the next entry of aBattleRoundsData
    bBattleSceneStrikeFlags   .byte ? ; $000AE4 ; $08 miss, $10 struck, $20 an effect near the defender, $40 critical, $80 a fatal strike was read: no more rounds
    .byte ?                           ; $000AE5
    bBattleSceneRanged        .byte ? ; $000AE6 ; bit 0 is meant to be the round's ranged bit, but the set is never stored
    bBattleSceneRoundDamage .byte ? ; $000AE7 ; the high byte of the round entry: the damage
    bBattleSceneAttackerSide  .byte ? ; $000AE8 ; $80: combatant 2 attacks

  .endvirtual

  .virtual $000AE9
    wBattleAnimationAttackerOffset .word ? ; $000AE9 ; $0000 or $0043
    wBattleAnimationDefenderOffset .word ? ; $000AEB ; $0043 or $0000
  .endvirtual

  .virtual $000AF1

    ; The defender's knockback (rlBattleSceneSetKnockback, rlBattleSceneRunKnockback).
    bBattleSceneKnockback      .byte ? ; $000AF1 ; bit 7 combatant 2, bit 6 pushed right, bits 0-5 strength
    bBattleSceneKnockbackShake .byte ? ; $000AF2 ; bit 6 the shake's side, bits 0-5 frames left ($18 to start)

  .endvirtual

  .virtual $000AF3

    ; Battle animation combatants: two records of $43 bytes, the first from
    ; $0AF3 and the second from $0B36; code indexes them with X = 0 or $43.
    ; Positions are 8.8 pixels (engine/battle_scene/animation_moves.asm).
    ; Names used only in the battle scene files.

    bBattleAnimationStateFlags      .byte ? ; $000AF3 ; $01 active, $02 paused, $04 busy, $08 airborne, $20 cleared by leap, $80 slot enabled
    bBattleAnimationFacingFlags     .byte ? ; $000AF4 ; $06 variant mask, $08 flip/dir, $60 cleared on sequence start
    bBattleAnimationCombatantFlags  .byte ? ; $000AF5 ; bits 0-1 the action variant, $04 a magic sword strike, bits 3-5 its spell row, $40 hidden (not drawn), $80 set by leap
    bBattleAnimationMotionFlags     .byte ? ; $000AF6 ; $01 free X motion
    bBattleAnimationRole            .byte ? ; $000AF7 ; 1 cast, 2/3 attacker/defender

    wBattleAnimationXFixed          .byte ? ; $000AF8: X in 8.8 (with wBattleAnimationX)
    wBattleAnimationX               .word ? ; $000AF9: whole pixels, 9 bits
    wBattleAnimationYAnchor         .word ? ; $000AFB: baseline Y subtracted by wBattleAnimationYFixed
    wBattleAnimationYFixed          .byte ? ; $000AFD: Y in 8.8 (with bBattleAnimationY)
    bBattleAnimationY               .byte ? ; $000AFE: whole pixels; the ground is $58
    wBattleAnimationTargetXFixed    .byte ? ; $000AFF: target X in 8.8
    wBattleAnimationTargetX         .word ? ; $000B00
                                    .fill 2
    wBattleAnimationTargetY         .word ? ; $000B04
                                    .fill 2
    wBattleAnimationXSpeed          .word ? ; $000B08: 8.8 pixels a frame, bit 15 leftward
    wBattleAnimationXDeceleration   .word ? ; $000B0A: $FFFF halves the speed each frame
    wBattleAnimationXStartSpeed     .word ? ; $000B0C
    wBattleAnimationYVelocity       .word ? ; $000B0E
    wBattleAnimationGravity         .word ? ; $000B10
                                    .fill 1
    wBattleAnimationYStep           .word ? ; $000B13

    bBattleAnimationDelayMultiplier1 .byte ? ; $000B15 ; 8.8 frame delay multiplier low/high
    bBattleAnimationDelayMultiplier2 .byte ? ; $000B16
    bBattleAnimationDrawOffsetX      .byte ? ; $000B17 ; signed X sprite draw offset
    bBattleAnimationDrawOffsetY      .byte ? ; $000B18 ; unsigned Y sprite draw offset
    lBattleAnimationFrameDataPointer .long ? ; $000B19 ; 24-bit animation/frame bank+table ptr
    bBattleAnimationSequenceID       .byte ? ; $000B1C ; current sequence ID
    bBattleAnimationPoseID           .byte ? ; $000B1D ; current frame/pose ID ($FE = hidden)
    bBattleAnimationPoseOffset       .byte ? ; $000B1E ; added to sequence/pose lookup
    wBattleAnimationScriptLoopOffset .word ? ; $000B1F ; start offset of animation sequence
    wBattleAnimationScriptOffset     .word ? ; $000B21 ; current animation script offset (+2 per command)
    bBattleAnimationFrameTimer       .byte ? ; $000B23 ; countdown frames for current pose
    wBattleAnimationBaseTile         .word ? ; $000B24 ; OAM base tile + bit 15 H-flip
    bBattleAnimationAttributes       .byte ? ; $000B26 ; OAM attributes (bit 3 $08 palette swap)
    lBattleAnimationSecondaryPointer1 .long ? ; $000B27 ; $0B27-$0B29
    lBattleAnimationSecondaryPointer2 .long ? ; $000B2A ; $0B2A-$0B2C
    wBattleAnimationSecondaryOffset  .word ? ; $000B2D ; $0B2D-$0B2E
    lBattleAnimationMoveListPointer  .long ? ; $000B2F ; $0B2F-$0B31 (move program pointer)
    wBattleAnimationMoveListLoopOffset .word ? ; $000B32 ; $0B32-$0B33
    wBattleAnimationMoveListOffset   .word ? ; $000B34 ; $0B34-$0B35

    ; Combatant 2 ($0B36-$0B78, mirror at +$43 accessed directly without X index)
    bBattleAnimation2StateFlags      .byte ? ; $000B36
    bBattleAnimation2FacingFlags     .byte ? ; $000B37
    bBattleAnimation2CombatantFlags  .byte ? ; $000B38
                                     .fill 1 ; $000B39
    bBattleAnimation2Role            .byte ? ; $000B3A
    wBattleAnimation2XFixed          .byte ? ; $000B3B
    wBattleAnimation2X               .word ? ; $000B3C
    wBattleAnimation2YAnchor         .word ? ; $000B3E
    wBattleAnimation2YFixed          .byte ? ; $000B40
    bBattleAnimation2Y               .byte ? ; $000B41
                                     .fill 7 ; $000B42-$000B48
                                     .fill 2 ; $000B49-$000B4A
    wBattleAnimation2XSpeed          .word ? ; $000B4B
                                     .fill 4 ; $000B4D-$000B50
    wBattleAnimation2YVelocity       .word ? ; $000B51
                                     .fill 3 ; $000B53-$000B55
    wBattleAnimation2YStep           .word ? ; $000B56
                                     .fill 4 ; $000B58-$000B5B
    lBattleAnimation2FrameDataPointer .long ? ; $000B5C
                                     .fill 10 ; $000B5F-$000B68
    bBattleAnimation2Attributes      .byte ? ; $000B69
                                     .fill 15 ; $000B6A-$000B78

  .endvirtual

  .virtual $000BFF

    ; The spawn slot: a fifth record of $43 bytes after the four slots, with
    ; the same fields. rlBattleAnimationResetSpawnSlot fills it from
    ; aBattleAnimationSpawnSlotTemplate, the spawning code sets its position,
    ; motion and sequence, and rlBattleAnimationCopySpawnSlot copies it into a
    ; slot (an effect slot, rsBattleAnimationSpawnEffect1/2).

    bBattleAnimationSpawnStateFlags .byte ? ; $000BFF
    bBattleAnimationSpawnFacingFlags     .byte ? ; $000C00
    bBattleAnimationSpawnCombatantFlags  .byte ? ; $000C01
    bBattleAnimationSpawnMotionFlags     .byte ? ; $000C02
    bBattleAnimationSpawnRole       .byte ? ; $000C03

    wBattleAnimationSpawnXFixed     .byte ? ; $000C04
    wBattleAnimationSpawnX          .word ? ; $000C05
    wBattleAnimationSpawnYAnchor    .word ? ; $000C07
    wBattleAnimationSpawnYFixed     .byte ? ; $000C09
    bBattleAnimationSpawnY          .byte ? ; $000C0A
    wBattleAnimationSpawnTargetXFixed    .byte ? ; $000C0B
    wBattleAnimationSpawnTargetX    .word ? ; $000C0C
                                    .fill 2
    wBattleAnimationSpawnTargetY    .word ? ; $000C10
                                    .fill 2
    wBattleAnimationSpawnXSpeed     .word ? ; $000C14
    wBattleAnimationSpawnXDeceleration   .word ? ; $000C16
    wBattleAnimationSpawnXStartSpeed     .word ? ; $000C18
    wBattleAnimationSpawnYVelocity  .word ? ; $000C1A
    wBattleAnimationSpawnGravity    .word ? ; $000C1C
                                    .fill 1
    wBattleAnimationSpawnYStep      .word ? ; $000C1F

    bBattleAnimationSpawnDelayMultiplier1 .byte ? ; $000C21
    bBattleAnimationSpawnDelayMultiplier2 .byte ? ; $000C22
    bBattleAnimationSpawnDrawOffsetX .byte ? ; $000C23
    bBattleAnimationSpawnDrawOffsetY .byte ? ; $000C24
    lBattleAnimationSpawnFrameDataPointer .long ? ; $000C25
    bBattleAnimationSpawnSequenceID  .byte ? ; $000C28
    bBattleAnimationSpawnPoseID      .byte ? ; $000C29
    bBattleAnimationSpawnPoseOffset  .byte ? ; $000C2A
    wBattleAnimationSpawnScriptLoopOffset .word ? ; $000C2B
    wBattleAnimationSpawnScriptOffset     .word ? ; $000C2D
    bBattleAnimationSpawnFrameTimer  .byte ? ; $000C2F
    wBattleAnimationSpawnBaseTile    .word ? ; $000C30
    bBattleAnimationSpawnAttributes  .byte ? ; $000C32
    lBattleAnimationSpawnSecondaryPointer1 .long ? ; $000C33
    lBattleAnimationSpawnSecondaryPointer2 .long ? ; $000C36
    wBattleAnimationSpawnSecondaryOffset  .word ? ; $000C39
    lBattleAnimationSpawnMoveListPointer  .long ? ; $000C3B
    wBattleAnimationSpawnMoveListLoopOffset .word ? ; $000C3E
    wBattleAnimationSpawnMoveListOffset   .word ? ; $000C40



  .endvirtual

  .virtual $000C45

    aBattleSceneAfterimages .dstruct structBattleSceneAfterimage ; $000C45
                            .dstruct structBattleSceneAfterimage ; $000C78

  .endvirtual

  .virtual $000CC2

    wDemoBattlePair .word ? ; $000CC2
      ; Which pair of battle scenes the opening plays (aDemoBattlesPointerTable
      ; holds two per entry): counts down after each opening, and from 0
      ; starts again at the highest completion count, at most 15
      ; (rlASMCLoadNextDemoBattle).

  .endvirtual

  .virtual $000CC4

    ; Uploads to VRAM queued by rlBattleSceneQueueUpload and sent in VBlank by
    ; rlBattleSceneRunUploads, at most wBattleSceneUploadBudget bytes a frame
    ; (the title screen uses them too).
    bBattleSceneUploadCount  .byte ? ; $000CC4 ; at most 16
    wBattleSceneUploadBudget .word ? ; $000CC5 ; bytes left this VBlank ($0C00)
    wBattleSceneUploadTotal  .word ? ; $000CC7 ; bytes queued
    aBattleSceneUploads .dstruct structBattleSceneUpload ; $000CC9
                        .fill 15 * size(structBattleSceneUpload)

  .endvirtual

  .virtual $000D44

    wBattleSceneAttackerTerrain .word ? ; $000D44 ; the initiator's terrain
    wBattleSceneDefenderTerrain .word ? ; $000D46
    bBattleSceneDistance        .byte ? ; $000D48
    wBattleSceneExperience      .word ? ; $000D49 ; aActionStructUnit1's, before the battle
    wBattleSceneExperienceGained .word ? ; $000D4B
    bBattleSceneLevel           .byte ? ; $000D4D ; level plus levels gained
    aBattleSceneCombatant1 .dstruct structBattleSceneCombatant ; $000D4E
    aBattleSceneCombatant2 .dstruct structBattleSceneCombatant ; $000D5C

  .endvirtual

  .virtual $000D6A

    wCurrentChapter .word ?             ; $000D6A
    lChapterEventDataPointer .long ?    ; $000D6C
    wOptionSettings .word ?             ; $000D6F
      ; 0001 = autocursor off
      ; 0002 = terrain window off
      ; 0004 = unit window off
      ; 0008 / 0010 / 0020 = text speed
      ; 0040 = enemies fast
      ; 0080 = mono audio
      ; 0100 = audio off
      ; 0200 = autosave enabled
      ; 0400 / 0800 = autosave slot ID
      ; 1000 = clever mode enabled
      ; 2000 = animations off
      ; 4000 = animations by unit
      ; 8000 = not used?
    wAreaRestrictionBitfield .word ?  ; $000D71
    wDestroyedLocationsCount .word ?  ; $000D73
    bSavedPlayerCursorXTile .byte ?   ; $000D75 ; cursor X tile saved when entering castle / checked on turn 2+
    bSavedPlayerCursorYTile .byte ?   ; $000D76 ; cursor Y tile saved alongside bSavedPlayerCursorXTile
    wMainGameMode .word ?             ; $000D77
      ; How rsReturnToMapMainLoop rebuilds the map and how map step 11 shows it:
      ; 0 = redraw the display (rlSetUpChapterMapDisplay), fade in: the castle screen and
      ;     its conversations, the map menu, the options, the skill and data windows;
      ; 1 = redraw with every standing sprite frame at once, full brightness at once:
      ;     the status screen, the unit and item windows;
      ; 2 = reload the layout from ROM and reapply map changes, fade in, then handle a
      ;     defeated unit and resume the phase music: the battle scene, the save menu,
      ;     the demo and the epilogue;
      ; 3 = as 2, but no fade-in (the caller fades in): a battle scene with
      ;     BattleSceneFlagToMapMode3, RELOAD_MAP_SCREEN with bit 7.

  .endvirtual

  .virtual $000D79

    wChapterFlags .word ?        ; $000D79
      ; Flags of the chapter in progress, cleared by rlResetChapterProgress and
      ; rlAdvanceToNextChapter (rlMapSetup keeps only $4005). Bits:
      ; $0001 = the dialogue boxes' tilemaps have been drawn (rlRedrawDialogueBoxTilemaps)
      ; $0002 = a dialogue box changed: redraw their tilemaps next frame
      ; $0004 = deployment states changed: copy the state buffers next frame (rlApplyBufferedDeploymentStates)
      ; $0008 = rsMapVBlank skipped the animated tiles this frame (DMA queue busy, or $0200); nothing reads it
      ; $0010 = set while a battle's rounds are built (engine/battle/battle.asm)
      ; $0020 = the castle screen is open: relocations refresh its units, battles are type 3
      ; $0040 = open the castle screen after the unit goes into the castle (rsRelocateIntoCastle)
      ; $0080 = the AI queued an event for the unit about to act (rsRunQueuedAIUnitEvent)
      ; $0100 = the chapter is resumed from a map save (rsSaveMenuStartLoadedMap, the map menu's reload): rsStartChapterMap enters at map step 7
      ; $0200 = map step 7 does not move the cursor or the camera, and rsMapVBlank skips the
      ;         animated tiles; only rsPauseMapProcsAndHDMAUnused sets it, so it is always clear
      ; $0400 = the chapter has ended (rlSaveChapterTurncount); no seize popup
      ; $0800 = the minimap is choosing a Warp destination
      ; $1000 = a unit of the army acted this phase; disables the map save command
      ; $2000 = the active unit has a canto move to make (rsResumeCantoMove)
      ; $4000 = this chapter's first phase song has played (rlStartPhaseMusic)
      ; $8000 = set with $2000 by rlCheckActiveUnitCanto and by bank $9E; cleared by rsRunActionEndedEvents
    wSavedMapStep .word ?      ; $000D7B ; saved event/turn cycle state
    wDeployedUNITGroupID .word ?        ; $000D7D ; set by rlRunEvents

  .endvirtual

    ; - $0004 update deployment status?
    ; - $0400 turncount saved?

  .virtual $000D7F

    wUnitRelocationDeploymentOffset .word ? ; $000D7F
    wUnitRelocationType             .word ? ; $000D81
    wUnitRelocationLocationID       .word ? ; $000D83
      ; What the map step does next for a unit after an action (UNIT_RELOCATION_*
      ; in include/Map.h): rlRunQueuedUnitRelocation runs it and sets the
      ; deployment offset back to $FFFF. Rescue stores type 9 and the player's
      ; castle, capture type 2 and the location where it happened.

  .endvirtual

  .virtual $000D85

    wDefeatedUnitDeploymentOffset .word ? ; $000D85
    wMapStateFlags .word ?                ; $000D87 ; bitfield:
      ; $0003 = post-action dispatch index into aQueuedUnitMenuOpeners
      ; $0004 = cursor hovering selectable unit/tile in rlGetMapMenuPosition
      ; $0008 = the unit menu was opened in mode 1 (rlOpenUnitMenuMode1); cleared when the action ends
      ; $0010 = the unit menu was opened in mode 2 (rlOpenUnitMenuMode2); cleared by B or when the action ends
      ; $0020 = the phase is over (End Turn, or the AI has no group left); rsMapStepPhase clears it and moves on
      ; $8000 = pending post-action handler dispatch
    wInventoryFullDeploymentOffset .word ?           ; $000D89 ; inventory-full & turn setup scratch
    wActionEndedDeploymentOffset .word ?           ; $000D8B ; the unit whose action just ended (rlFinishUnitAction), announced as event action 3 by rsRunActionEndedEvents; $FFFF none
    wVillageGoldPopUpAmount .word ?           ; $000D8D ; phase state word

  .endvirtual

  .virtual $000D8F

    wCurrentTurn .word ?    ; $000D8F
    wActiveFactionSlot .word ?  ; $000D91
    aChapterTurncounts .fill 12 * size(word) ; $000D93

  .endvirtual

  .virtual $000DAB

    wPhaseSongID .word ?          ; $000DAB ; the active army's phase song (rlStartPhaseMusic)
    wPhaseMusicFadeTimer .word ?  ; $000DAD ; rsMapStepFadeOutMusic: $FFFF start the fade, then frames left

  .endvirtual

  ; The map battle HP windows' requests (engine/battle/map_battle_hud.asm): $4000 + n
  ; lose n HP, $0800 + n gain n HP, $1000 close, $0100 experience; the window sets
  ; $2000 while it works on one and 0 when done.

  .virtual $000DAF

    wMapBattleHPWindowLeftRequest .word ?  ; $000DAF
    wMapBattleHPWindowRightRequest .word ? ; $000DB1

  .endvirtual

  ; procMapExperienceWindow's counters, in the same place.

  .virtual $000DB1

    bMapExperienceWindowStepTimer .byte ?  ; $000DB1 ; frames to the next point
    bMapExperienceWindowSoundTimer .byte ? ; $000DB2 ; frames to the next tick sound

  .endvirtual

  .virtual $000DB3

    aOAMStripTailOffsets      .fill 32 ; $000DB3 ; 16 words: sprite buffer write/head offsets per Y-band
    aOAMStripReadOffsets      .fill 32 ; $000DD3 ; 16 words: cyclic read offsets per Y-band
    aOAMStripActiveCapacities .fill 32 ; $000DF3 ; 16 words: active per-band OAM quotas
    aOAMStripOverflowOffsets  .fill 32 ; $000E13 ; 16 words: overflow/secondary offsets
    aOAMStripTargetCapacities .fill 32 ; $000E33 ; 16 words: target per-band OAM quotas
    aOAMStripCooldownTimers   .fill 32 ; $000E53 ; 16 words: hysteresis countdowns
    wOAMStripFrameCounter     .word ?  ; $000E73 ; toggled lsr a each frame to alternate sprite priority
    wOAMStripCooldownReload   .word ?  ; $000E75 ; cooldown reload value (1 or $30)
    wOAMStripOverflowMode     .word ?  ; $000E77 ; 0 or 1

  .endvirtual 

  .virtual $000E7B

    bAIEngineFlags .byte ?            ; $000E7B
      ; $01 = a map action started by the AI (or SET_SCRIPTED_ACTION) is running; the action's
      ;       end clears it (aAIActionRoutines, the battle scene's exit)
      ; $02 = the computer-phase cursor move is a pan to a unit (rlStartCursorToUnit), not an AI
      ;       unit's move: no walk is started; cleared by cycle 4
      ; $10 = an AI cycle step is in progress. The step runs in the main loop and can outlast a
      ;       frame; the map's VBlank handler then leaves the sprite buffer alone, because the AI's
      ;       maps share RAM with aMovingMapSpriteBuffers
      ; $20 = inside rlRunAIEngineCycle; rsRunQueuedAIUnitEvent waits for it to clear
      ; $40 = the AI cycle is enabled (rlEnableAIEngineCycle, a computer phase)
      ; $80 = stops the cycle; nothing sets it
    wAIEngineCycleType .word ?        ; $000E7C
    wAIActiveFaction .word ?          ; $000E7E
    wAICurrentAISetting .word ?         ; $000E80
    wAISelectedAIUnitOffset .word ?   ; $000E82
    wAISelectedAITargetOffset .word ? ; $000E84
    wAICurrentAIUnitCounter .word ?   ; $000E86
    wAITargetXPosition .word ?        ; $000E88
    wAITargetYPosition .word ?        ; $000E8A
    wAIQueuedActionTarget .word ?     ; $000E8C ; deployment offset of the queued action's other unit, or $FFFF
    wAIQueuedActionID .word ?         ; $000E8E ; the action run after the move (rlAIExecuteQueuedAction), 0 to 15
    lAITemp000E90 .long ?             ; $000E90
    lAITemp000E93 .long ?             ; $000E93
    wAITemp000E96 .word ?             ; $000E96
      ; Sometimes target x coord, sometimes a counter
    wAITemp000E98 .word ?             ; $000E98
      ; Sometimes target y coord, sometimes a counter
    wAITemp000E9A .word ?             ; $000E9A
      ; infliced damage
    wAITemp000E9C .word ?             ; $000E9C
      ; battle defense
    wAITemp000E9E .word ?             ; $000E9E
      ; battle hit
    wAITemp000EA0 .word ?             ; $000EA0
      ; weapon triangle bonus
    wAITemp000EA2 .word ?             ; $000EA2
      ; field movement / item effectiveness
    wAITemp000EA4 .word ?             ; $000EA4
      ; Item min+max range

    bEventStatus .byte ?                          ; $000EA6
      ; $0001 = a chapter's opening list is running (rlBeginChapterEvents)
      ; $0002 = a map condition list is running (rlGetAndRunChapterMapEventConditions)
      ; Either bit makes rlGetAndRunChapterMapEventConditions return at once.
    wEventUnit1Pointer .word ?                    ; $000EA7
    wEventUnit2Pointer .word ?                    ; $000EA9
    lEventPointer .long ?                         ; $000EAB
    wEventEngineParameter1 .word ?                ; $000EAE
    wEventEngineParameter2 .word ?                ; $000EB0
    wEventEngineParameter3 .word ?                ; $000EB2
    wEventEngineParameter4 .word ?                ; $000EB4
    wEventCommandLength .word ?                   ; $000EB6
    wEventEngineGen2CharacterID1 .word ?          ; $000EB8
    wEventEngineGen2CharacterID2 .word ?          ; $000EBA
    bEventActionIdentifier .byte ?                ; $000EBC
      ; The action being announced to the chapter's condition list, with
      ; wEventEngineArgument1-4. Every value the code writes (arguments in parentheses):
      ; $01 = a castle's takeover finished (new owner's army, location; rlRunCastleSeizeEventOrResumeMusic)
      ; $02 = a computer unit destroyed a village (raider's army, location; rlUnitRaidVillage)
      ; $03 = a unit's action ended (character, X, Y, army; rsRunActionEndedEvents)
      ; $04 = a unit went into a castle from the map (character, its home castle; rsRelocateIntoCastle)
      ; $06 = the castle screen opens its town (character, castle; rlResumeCastleTown, rlCastleOpenTown)
      ; $08 = the town command (character, location; rlUnitVisitTown)
      ; $09 = a village visit (character, location; rlUnitVisitVillage)
      ; $0A = a talk (initiator, target, talk table money rule; map_actions.asm, rsAIActionTalk)
      ; $11 = two units became lovers (woman, man; lovers.asm)
      ; $14 = a battle's rounds are built, before it is shown; not staves (attacker army,
      ;       attacker character, defender army, defender character; battle.asm)
      ; $17 = a defeated unit is removed, or a unit escapes (character, army; map_step.asm)
      ; $18 = a strike brought a unit to 0 HP, during round building (dead character, attacker;
      ;       rlActionStructHandleUnitDeath)
      ; $1A = the help command rescued a civilian (rescuer, formation + 1)
      ; $1B = a seize freed a captured player unit (character; rsReviveCapturedPlayerCharacters)
      ; $1C = a unit won an arena fight, announced after every win (character, location, opponent; rlHandleArenaExitEvent)
      ; $1D = a lover, sibling or triangle crit (crit type, character; battle.asm)
      ; $20 = the end of a turn (the turn just ended; rsMapStepEndTurn)
      ; $21 = a phase starts (turn, army, 0, 0; rsMapStepPhaseStartEvents), or a computer unit
      ;       is about to act (turn, army, AI setting, character; rsRunQueuedAIUnitEvent)
      ; Nothing announces $05, $07, $25 or $26, though conditions for them exist.
    wEventEngineArgument1 .word ?                 ; $000EBD
    wEventEngineArgument2 .word ?                 ; $000EBF
    wEventEngineArgument3 .word ?                 ; $000EC1
    wEventEngineArgument4 .word ?                 ; $000EC3
    lChapterEventRAMDataEntryPointer .long ?      ; $000EC5

    aProcSystem .block                            ; $000EC8
      ; The proc engine (engine/core/proc.asm): 16 slots, each field an array of 16
      ; words indexed by slot * 2 (wOffset while a proc runs). wFlag bit 15 is set
      ; while rlProcEngineMainProcLoop steps the procs. lPointer is scratch for jumps.
      ; wInput0-wInput3 pass arguments to a proc's init routine.
      ; aHeaderBitfield: $0800 on-cycle changed by PROC_SET_ONCYCLE, $1000 skip the
      ; proc (only rsPauseMapProcsAndHDMAUnused sets it, and nothing calls that),
      ; $2000 ended, $4000 created this frame; the low bits are the proc's own, set by
      ; its routines and tested by PROC_JUMP_IF_BITS_*.
      wFlag .word ?                               ; $000EC8
      wOffset .word ?                             ; $000ECA
      lPointer .long ?                            ; $000ECC
      wInput0 .word ?                             ; $000ECF
      wInput1 .word ?                             ; $000ED1
      wInput2 .word ?                             ; $000ED3
      wInput3 .word ?                             ; $000ED5
      aHeaderTypeOffset .fill (size(word) * 16)   ; $000ED7
      aHeaderTypeBank .fill (size(word) * 16)     ; $000EF7
      aHeaderName .fill (size(word) * 16)         ; $000F17
      aHeaderBitfield .fill (size(word) * 16)     ; $000F37
      aHeaderOnCycle .fill (size(word) * 16)      ; $000F57
      aHeaderCodeOffset .fill (size(word) * 16)   ; $000F77
      aHeaderSleepTimer .fill (size(word) * 16)   ; $000F97
      aHeaderLoopCounter .fill (size(word) * 16) ; $000FB7 ; PROC_SET_LOOP_COUNTER, PROC_JUMP_WHILE_LOOP_COUNTER
      aBody0 .fill (size(word) * 16)              ; $000FD7
      aBody1 .fill (size(word) * 16)              ; $000FF7
      aBody2 .fill (size(word) * 16)              ; $001017
      aBody3 .fill (size(word) * 16)              ; $001037
      aBody4 .fill (size(word) * 16)              ; $001057
      aBody5 .fill (size(word) * 16)              ; $001077
      aBody6 .fill (size(word) * 16)              ; $001097
      aBody7 .fill (size(word) * 16)              ; $0010B7
      aLastFrameBitfield .fill (size(word) * 16)    ; $0010D7 ; each slot's bitfield as the last frame ended (rlProcEngineCheckProcEnded)
    .endblock

    aActiveSpriteSystem .block
      ; The active sprite engine (engine/core/display/active_sprites.asm): 16 slots,
      ; each field an array of 16 words indexed by slot * 2. wFlag: $8000 the engine
      ; runs, $4000 draw only sprites whose X and Y are 0-255, $2000 chooses between
      ; two flushes of the render queue that do the same thing, $0001 skip the
      ; scripts (nothing sets it).
      wFlag .word ?                           ; $0010F7
      wOffset .word ?                         ; $0010F9
      .word ?                                 ; $0010FB
      lPointer .long ?                        ; $0010FD
      aTypeOffset     .fill (size(word) * 16) ; $001100
      aBanks          .fill (size(word) * 16) ; $001120
      aLoopCounter    .fill (size(word) * 16) ; $001140 ; counted down by command $02; no command in the table sets it
      aOnCycle        .fill (size(word) * 16) ; $001160
      aFrameTimer     .fill (size(word) * 16) ; $001180
      aCodeOffset     .fill (size(word) * 16) ; $0011A0
      aFrameOffset    .fill (size(word) * 16) ; $0011C0 ; the sprite array drawn each frame (structSpriteArray), in the sprite's bank
      aXSubpixel      .fill (size(word) * 16) ; $0011E0 ; high byte: X's fraction (rlMoveActiveSpriteByVelocity)
      aXPosition      .fill (size(word) * 16) ; $001200 ; screen X; X at creation
      aYSubpixel      .fill (size(word) * 16) ; $001220 ; high byte: Y's fraction
      aYPosition      .fill (size(word) * 16) ; $001240 ; screen Y; Y at creation
      aTileBase       .fill (size(word) * 16) ; $001260 ; added to each entry's tile (wR4 for the renderer)
      aTileBaseHigh   .fill (size(word) * 16) ; $001280 ; tile base for tiles $40 and up with rlPushToOAMBufferDualTileBase (wR6)
      aPalette        .fill (size(word) * 16) ; $0012A0 ; OAM palette ORed into each entry (<< 9, wR5)
      ; aBody0-aBody7 belong to whoever made the sprite: the engine clears them at
      ; creation and its own code never reads them, except the map battle's script
      ; commands. Each user's names for them follow the block.
      aBody0          .fill (size(word) * 16) ; $0012C0
      aBody1          .fill (size(word) * 16) ; $0012E0
      aBody2          .fill (size(word) * 16) ; $001300
      aBody3          .fill (size(word) * 16) ; $001320
      aBody4          .fill (size(word) * 16) ; $001340
      aBody5          .fill (size(word) * 16) ; $001360
      aBody6          .fill (size(word) * 16) ; $001380
      aBody7          .fill (size(word) * 16) ; $0013A0
      aXVelocity      .fill (size(word) * 16) ; $0013C0 ; signed 8.8 pixels a frame, added by rlMoveActiveSpriteByVelocity
      aYVelocity      .fill (size(word) * 16) ; $0013E0

    .bend

    ; What each user keeps in aActiveSpriteSystem's body. A slot left out here
    ; means different things in different routines of that user (or is unused),
    ; and the code names it aActiveSpriteSystem.aBodyN.

    ; Event movers (engine/map/map_sprites.asm, rsStepMovingMapSprite and the
    ; event script commands that wait for movers to halt).
    aMoverSpriteSlot           = aActiveSpriteSystem.aBody0 ; the mover's offset in aMovingMapSprites
    aMoverSpriteFlags          = aActiveSpriteSystem.aBody1 ; wMapSpriteFlags | $8000; $0001 the camera follows
    aMoverSpriteDirection      = aActiveSpriteSystem.aBody2 ; the move (1-10, indexes aMovingMapSpritePositionRoutines); bit 7 set: no position change
    aMoverSpriteStepTimer      = aActiveSpriteSystem.aBody3 ; frames left in the current move
    aMoverSpriteSubpixelAccum  = aActiveSpriteSystem.aBody4 ; fraction of a pixel carried between frames
    aMoverSpriteSubpixelStep   = aActiveSpriteSystem.aBody6 ; speed: fraction of a pixel a frame
    aMoverSpritePixelStep      = aActiveSpriteSystem.aBody7 ; speed: whole pixels a frame

    ; Map battle combatants and their extra sprites (engine/battle/map_battle.asm,
    ; map_action_animations.asm, and active sprite commands $03, $09-$0C and $0E).
    aMapBattleSpriteGraphicsSide = aActiveSpriteSystem.aBody0 ; whose frame tiles command $03 uploads, and where (0 or 1)
    aMapBattleSpriteTall         = aActiveSpriteSystem.aBody1 ; aMapAction.wSideTallSprite: which frame DMA table command $03 uses
    aMapBattleSpriteSide         = aActiveSpriteSystem.aBody3 ; 0 attacker, 1 defender: whose scripts the side commands jump to

    ; Map magic effect sprites (engine/battle/map_magic_effects.asm). aBody3-aBody6
    ; vary by effect: a flag the sprite's script waits for (Fenrir, Thief, Wind,
    ; Valflame orbs, Elthunder's ready flag), palette animation timers and steps
    ; (Thunder, Light, Tornado, Valflame), a proc offset (Thoron).
    aMapMagicSpriteTimer = aActiveSpriteSystem.aBody0 ; frames left in the current stage, counted down by its on-cycle routine
    aMapMagicSpriteAngle = aActiveSpriteSystem.aBody1 ; direction for rsMapMagicCalcSpriteVelocityFromAngle (256 steps)
    aMapMagicSpriteSpeed = aActiveSpriteSystem.aBody2 ; magnitude for the same (Nosferatu uses aBody2 as a palette step)
    aMapMagicSpritePhase = aActiveSpriteSystem.aBody7 ; set to 1 or 2 as a stage ends; the effect's script waits for it

    aActiveSpriteOAMQueue .fill (40 * 12) ; $001400
      ; A deferred render queue: 12-byte entries (sprite array, X, Y, tile base,
      ; attributes, bank) flushed through rlPushToOAMBuffer after the sprites are
      ; drawn. Only rlQueueActiveSpriteOAM fills it, and nothing calls that.
    wActiveSpriteOAMQueuePosition .word ? ; $0015E0
    wActiveSpriteOAMQueueCount .word ?    ; $0015E2
    lActiveSpriteRenderer .long ?         ; $0015E4
      ; The routine that draws each active sprite (Y = its sprite array, wR0/wR1 its
      ; position, wR4/wR6 tile bases, wR5 its palette). rlActiveSpriteEngineReset puts
      ; rlPushToOAMBuffer here; the map battle, map actions and cutscenes install
      ; rlPushToOAMBufferDualTileBase.

  .endvirtual

  .virtual $0015E7

    aHDMASystem .block                   ; $0015E7
      ; The HDMA engine (engine/core/display/hdma.asm): 8 entries, entry n on DMA
      ; channel n, each field an array of 8 words indexed by entry * 2. aOffset is
      ; the table the channel reads (HDMA_YIELD sets it); aTimer the loop counter.
      ; aBitfield: $0800 on-cycle changed, $1000 skip (only the unused
      ; rsPauseMapProcsAndHDMAUnused sets it), $2000 ended; low bits the entry's own.
      wFlag .word ?                      ; $0015E7
      wOffset .word ?                    ; $0015E9
      lPointer .long ?                   ; $0015EB
      bPendingChannels .byte ?           ; $0015EE
      aTypeOffset .fill (size(word) * 8) ; $0015EF
      aTypeBank .fill (size(word) * 8)   ; $0015FF
      aBitfield .fill (size(word) * 8)   ; $00160F
      aOnCycle .fill (size(word) * 8)    ; $00161F
      aCodeOffset .fill (size(word) * 8) ; $00162F
      aSleepTimer .fill (size(word) * 8) ; $00163F
      aTimer .fill (size(word) * 8)      ; $00164F
      aOffset .fill (size(word) * 8)     ; $00165F
      aBankAndBBADx .brept 8             ; $00166F
        bBank .byte ?                    ; $00166F
        bBBADx .byte ?                   ; $001670
      .endrept
      aDMAPxAndIndirectBank .brept 8     ; $00167F
        bDMAPx .byte ?                   ; $00167F
        bIndirectBank .byte ?            ; $001680
      .endrept
    .bend

    aIRQSystem .block                    ; $00168F
      ; The IRQ engine (engine/core/display/irq.asm). Seven entries, kept sorted by
      ; their V time with the lowest scanline at the highest index; the eighth word
      ; of each array is the scratch space rsIRQEngineSwapEntries swaps through.
      wFlag .word ?                      ; $00168F ; $8000: the engine is off (rlDisableIRQEngine)
      wOffset .word ?                    ; $001691 ; the entry whose IRQ comes next, * 2
      wSortedCount .word ?               ; $001693 ; wCount when the entries were last sorted
      wCount .word ?                     ; $001695 ; live entries, 0-7
      lRoutine .long ?                   ; $001697 ; the routine the next IRQ calls
      aTypeOffset .fill (size(word) * 8) ; $00169A ; the entry's definition; 0 = free
      aTypeBank .fill (size(word) * 8)   ; $0016AA ; its bank: the routine's and script's
      aBitfield .fill (size(word) * 8)   ; $0016BA ; tested by the script's bit jumps; nothing sets it
      aHTime .fill (size(word) * 8)      ; $0016CA ; HTIME for the IRQ
      aVTime .fill (size(word) * 8)      ; $0016DA ; VTIME for the IRQ; the script can change it
      aRoutine .fill (size(word) * 8)    ; $0016EA ; called at the IRQ
      aCodeOffset .fill (size(word) * 8) ; $0016FA
      aSleepTimer .fill (size(word) * 8) ; $00170A
    .bend

  .endvirtual

  .virtual $00171A

    wEventEngineFlags .word ? ; $00171A
      ; Nonzero while an event script runs (rlStartEventScript sets 9). Bit 0 the
      ; engine runs the script (rsRunEventEngineState). $0002 set by the proc poll
      ; when none of the event's blocking procs is still alive (rsEventEnginePollBlockingProcs),
      ; $0004 the event has started procs (rlEventEngineCreateProc),
      ; $0008 a script was started and hasn't begun running (rlEventEngineBeginScript
      ; clears it; rlGetAndRunChapterMapEventConditions and rlBeginChapterEvents return
      ; carry set while it is set), $8000 the event is fading out. The map step and many
      ; map routines do nothing while it is nonzero.
    wEventEngineState .word ? ; $00171C
      ; 0 begin the script, 1 run its commands, 2 end it (aEventEngineStateRoutines).
    wEventEngineState171E .word ? ; $00171E
    wMapCurrentlyScrollingFlag .word ? ; $001720
    wEventUnitSlot1Pointer .word ? ; $001722
      ; The unit in the script's slot 1 (FILL_EVENT_UNIT_SLOT): its RAM pointer, or 0.
    wEventUnitSlot2Pointer .word ? ; $001724
    wEventUnitSlot1XCoordinate .word ? ; $001726
    wEventUnitSlot1YCoordinate .word ? ; $001728
    wEventUnitSlot2XCoordinate .word ? ; $00172A
    wEventUnitSlot2YCoordinate .word ? ; $00172C
    wEventEngineTruthFlag      .word ? ; $00172E
      ; The script's condition: set by the TEST_ commands and some ASMCs, read by
      ; JUMP_TRUE, JUMP_FALSE and the relative jumps.
    wEventSavedGameStateRoutine1 .word ? ; $001730
      ; wGameStateRoutine1 when the script began (rlEventEngineBeginScript); nothing reads it.
    wEventChapterIDTemp .word ? ; $001732

  .endvirtual

  .virtual $001736

    wActiveEventOffset  .word ?       ; $001736
    lActiveEventPointer .long ?       ; $001738
    wActiveEventLength  .word ?       ; $00173B
      ; Offset just after the script's SKIP_POINT, or 0 (rsGetEventLength).
    .byte ?                           ; $00173D
    wEventMapScrollScript .long ?     ; $00173E
    wEventMapScrollSpeed .word ?      ; $001741

  .endvirtual

  .virtual $001745

    aEpilogue .block
      wCurrentEpilogueID .word ?        ; $001745
      wNextEpilogueID .word ?           ; $001747
        ; When current epilogue ID = this value, end dialogue
        ; and let the event code call the next epilogue dialogue.
      .union
        wRegionID .word ?               ; $001749
        wRegionEpilogueCounter .word ?  ; $001749
        ; Lower byte region ID, high byte counter for how many
        ; units of that region displayed their epilogue.
      .endunion
      wEpilogueDialogueFlags .word ?            ; $00174B
      wEpilogueDialogueVar1 .word ?            ; $00174D
      wEpilogueDialogueVar2 .word ?            ; $00174F
      wChosenDialogueID .word ?         ; $001751
    .bend

  .endvirtual

  .virtual $00176D

    wEventProcOffsets .fill (size(word) * 16) ; $00176D
    wEventProcBanks   .fill (size(word) * 16) ; $00178D
    ; $0017AD

  .endvirtual

  .virtual $0017BE

    aMovingMapSprites .block  ; $0017BE

      wOffset .word ?  ; $0017BE
      wMapSpriteOverrideID .word ?      ; $0017C0 ; map sprite ID, if 0 use characters map sprite
      wMapSpriteFlags .word ?      ; $0017C2 ; $10 = DisappearOffscreenFlag
      wActiveSpriteOffset .fill (size(word) * 4)    ; $0017C4
      aMovingMapSpriteUnitSlot .fill (size(word) * 4)         ; $0017CC
      wXPixelPosition .fill (size(word) * 4)        ; $0017D4
      wYPixelPosition .fill (size(word) * 4)        ; $0017DC
      wPathScriptAddress .fill (size(word) * 4)     ; $0017E4
      wPathScriptBank .fill (size(word) * 4)        ; $0017EC
      wPathScriptOffset .fill (size(word) * 4)      ; $0017F4
      wSpeed .fill (size(word) * 4)                 ; $0017FC
      aMovingMapSpriteArrayOffset .fill (size(word) * 4)         ; $001804
        ; Sprite color
      wMovingSound .fill (size(word) * 4)           ; $00180C
        ; Low byte is sound ID, high byte is volume?
      aMovingMapSpriteClassID .fill (size(word) * 4)         ; $001814
      wSoundChannelCounter .word ?                        ; $00181C
      wState .word ?                                ; $00181E
        ; 0 = nothing to do
        ; 1 = movement queued
        ; 2 = movement script done
      wEntryIndex    .word ?                        ; $001820
      wLoadUnitMoverOffset .word ?                        ; $001822
      wLoadUnitFlags .word ?                        ; $001824
      wCharacterID   .word ?                        ; $001826
      wSpawnXCoordinate .word ?                     ; $001828
      wSpawnYCoordinate .word ?                     ; $00182A
      wDestinationXCoordinate .word ?               ; $00182C
      wDestinationYCoordinate .word ?               ; $00182E
      wQueuedMoverParam .word ?                        ; $001830 
        ; 0 or 1?

    .bend

      .word ?                                       ; $001832
    aEventScriptBuffer .fill $22                    ; $001834
      ; May be bigger

  .endvirtual

  .virtual $001854

    ; The save menu screen's variables (engine/save/save_menu.asm). The menu is a
    ; list of rows: on the title file menu the commands, on a slot list a heading
    ; row and the four slots. The Jugdral history scroll reuses two of them.

    wSaveMenuNextStep .word ?       ; $001854
      ; The step to go to once the rows are drawn (rsSaveMenuDrawRows).
    wSaveMenuRowsDrawn .word ?      ; $001856
      ; Rows drawn so far; also the row type whose text is being rendered.
    wSaveMenuRowCount .word ?       ; $001858
    wSaveMenuCommandRow .word ?     ; $00185A
      ; The file menu's cursor row. The history scroll: the entry being drawn.
    aSaveMenuRowTypes .fill 6       ; $00185C
      ; One byte per row: 1-9 a command or heading (aSaveMenuRowTexts), 10 an
      ; empty slot, 11-14 a used slot 1-4.
    wSaveMenuWindowPosition .word ? ; $001862
      ; Low byte the column, high byte the row (tiles).
    wSaveMenuSlotRow .word ?        ; $001864
      ; The slot list's cursor row (1-4), $FFFF while the command rows show.
      ; The history scroll: lines scrolled.
    wSaveMenuConfirm .word ?        ; $001866
      ; The yes/no window: 0 closed, 1 yes, 2 no.

  .endvirtual

  .virtual $001868

    aDialogue .block ; $001868

      wSlotOffset               .word ? ; $001868
      lActivePointer            .long ? ; $00186A
      lActivePointerStack1      .long ? ; $00186D
      lActivePointerStack2      .long ? ; $001870
      lActivePointerStack3      .long ? ; $001873
      lActivePointerStack4      .long ? ; $001876
      lActivePointerStack5      .long ? ; $001879
      lActivePointerStack6      .long ? ; $00187C
        ; Some commands can change the active pointer temporarily
        ; and the original one is then pushed into the next slot.
        ; This can be done up to 6 times before the dialogue system
        ; skips commands that change the pointer further.
      lFontTilesPointer            .long ? ; $00187F
      wStatus                   .word ? ; $001882
      wCommandCycle             .word ? ; $001884
      wDialogueUnused1886            .word ? ; $001886 ; nothing reads or writes it
      wTextSpeed                .word ? ; $001888
      wPauseTimer               .word ? ; $00188A
      wSlowScrollRate           .word ? ; $00188C
        ; Frames per pixel of a slow scroll (the credits, the records, the first
        ; generation's ending); 0 in ordinary dialogue, where a line scrolls 2
        ; pixels a frame.
      wSlowScrollTimer          .word ? ; $00188E
        ; Counts up to wSlowScrollRate. Bit 15 is set by a newline while
        ; DialogueStatusAutoscroll is on.
      wCharCounter            .word ? ; $001890
      wCharLimit            .word ? ; $001892
      bFontPage                 .byte ? ; $001894
      wCurrentCharacter         .word ? ; $001895
      wGraphicBufferPixelOffset .word ? ; $001897
        ; Gets adjusted to 0-7 pixel range
      wStringPixelLength        .word ? ; $001899
      wTextSound                .word ? ; $00189B
      wClearTile                .word ? ; $00189D
      wBaseTile                 .word ? ; $00189F ; X indexed?
      wFreeHDMATable            .word ? ; $0018A1
      wSlot0MouthFrame          .word ? ; $0018A3
      wSlot1MouthFrame          .word ? ; $0018A5
        ; Mouth overlay frame (0 closed, 1, 2) of each slot's portrait, from
        ; aDialogueMouthAnimationFrames; read as a pair indexed by slot.
      wMouthTimer               .word ? ; $0018A7
        ; Set to 15 on each frame a character other than ･ is drawn and counted
        ; down; the mouth moves while it is 8 or more, so it stops about 7
        ; frames after the last character.
      wUnit1                    .word ? ; $0018A9
      wUnit2                    .word ? ; $0018AB
      wNumber1                  .word ? ; $0018AD
      wNumber2                  .word ? ; $0018AF
      wItemID                   .word ? ; $0018B1
      wClassID                  .word ? ; $0018B3

      .fill $0018C3 - *

      lFontGraphics             .long ? ; $0018C3
      lFontWidthTable           .long ? ; $0018C6
      wPendingTileBytes         .word ? ; $0018C9
        ; Bytes of aCharacterGraphicsBuffer drawn this frame, to upload; callers
        ; wait for it and wStatus to be 0 before they reuse the screen.
      wPendingTileVRAMAddress   .word ? ; $0018CB ; their VRAM destination
      lHDMARoutine              .long ? ; $0018CD
      wMode                     .word ? ; $0018D0
        ; DIALOGUE_MODE_* (include/Dialogue.h): which boxes the text opens and
        ; how portraits are shown. Set by rlDialogueStartText.

      _Slot .brept 2

        wHandledCharFlag        .word ? ; $0018D2 ; handled a character flag?
        lBGBufferPosition     .long ? ; $0018D4
        wVRAMAddress          .word ? ; $0018D7
        wBG3TilemapPos        .word ? ; $0018D9
        .union
          wDisplayArea        .word ? ; $0018DB
          .struct
            bDisplayWidth     .byte ? ; $0018DB
            bDisplayHeight    .byte ? ; $0018DC
          .endstruct
        .endunion
        wBGBufferOffset       .word ? ; $0018DD
        wVRAMTileOffset       .word ? ; $0018DF
        wScrollOffset         .word ? ; $0018E1
          ; Pixels the slot's text has scrolled up. A newline adds 2 and the
          ; scroll step (rsDialogueStepAutoscroll) adds 2 a frame until the next
          ; multiple of 16, so one line takes 8 frames; the BG3 HDMA
          ; (rlDialogueUpdateHDMATable) scrolls the box by it once the text
          ; passes the box's last line. Cleared when the slot is reset.
        wPortraitSlotVar1        .word ? ; $0018E3
        wPortraitID           .word ? ; $0018E5 ; can also be portrait RAM address?
        wPortraitSlotVar2        .word ? ; $0018E7
        wMouthAnimState        .word ? ; $0018E9

      .endrept

      .fill $001907 - * ; $001904

      aCharacterGraphicsBuffer .fill $200 ; $001907
      ; $001B07

    .bend

  .endvirtual

  .virtual $001B09

    aSave .block
      wSaveTemp1B09 .word ?            ; $001B09
      wMenuOperation .word ?            ; $001B0B
        ; 1 indexed
        ; $8000 flag set = load, else save
      wActiveSlot .word ?               ; $001B0D
      wActiveSaveData .word ?           ; $001B0F
        ; $00000111 = save ID
        ; $01111000 = completion count
      aSlotDataBuffer .brept 4          ; $001B11
        .word ?
      .endrept
      wGameTimerLow .word ?             ; $001B19
      wGameTimerHigh .word ?            ; $001B1B
      wCharacterID .word ?              ; $001B1D
      wCharacterDeploymentState .word ? ; $001B1F
      wCharacterXPosition .word ?       ; $001B21
      wCharacterYPosition .word ?       ; $001B23
      wStructIndex .word ?              ; $001B25
      wStructCount .word ?              ; $001B27
      wSlotDataToMatch .word ?          ; $001B29
        ; rlRecordUnitLoss: this save's slot data word (chapter and save ID).
      aFactionEntryOffsets .brept 7     ; $001B2B
        .word ?
      .endrept
      wCreatedUnitType .word ?          ; $001B39
        ; The unit type (0 static, 1 dynamic, 2 holy, 3 enemy) of the unit
        ; rlCreateUnitFromBuffers is building.
      wCurrentBitOffset .word ?         ; $001B3B
      wActiveSaveSlotOffset .word ?     ; $001B3D
      wDataBitLength .word ?            ; $001B3F
    .bend

    aPaletteFading .block
      wMaxSteps .word ?                   ; $001B41
      wDesiredColor .word ?               ; $001B43
      wCurrentStep .word ?                ; $001B45
      wCurrentPaletteBufferOffset .word ? ; $001B47
    .bend

    wDemoIndex .word ?        ; $001B49 ; the attract demo to show (rlSetDemoIndexFromRanking)
    wDemoRestartIndex .word ? ; $001B4B ; where wDemoIndex starts again

  .endvirtual

  .virtual $001C00

    aSpriteBuffer .fill (128 * size(structPPUOAMEntry)) ; $001C00
    aSpriteExtBuffer .fill ((128 * 2) / 8)              ; $001E00
    wNextFreeSpriteOffset .word ?                       ; $001E20

  .endvirtual
