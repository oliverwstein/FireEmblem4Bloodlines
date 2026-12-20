; SNES HiROM cartridge header, extended header, and native/emulation interrupt vectors.
; Non-jpn builds are 8 MB ExHiROM: the CPU reads this header and the vectors
; from file $40FFB0, where build.py copies bank $80's upper half (build.asm).
; The checksum words are rewritten by tools/checksums.py in those builds.


    .section SNESHeaderSection

      .al
      .xl

      .enc "proc"

      aSNESExtendedHeader ; 80/FFB0
        .text "01A32J"
        .fill 10, 0

      aSNESHeader ; 80/FFC0
        .text "FIREEMBLEM4          "
        .if LANG == "jpn"
          .byte $31               ; HiROM, FastROM
        .else
          .byte $35               ; ExHiROM, FastROM (8 MB builds; see build.asm)
        .endif
        .byte $02                 ; ROM + SRAM + Battery
        .if LANG == "jpn"
          .byte $0C               ; 4MB ROM
        .else
          .byte $0D               ; 8MB ROM
        .endif
        .byte $04                 ; 16KB SRAM: the second 8KB holds Bloodlines' save extension (mod/save_extension.asm)
        .if LANG == "jpn"
          .byte $00               ; Japan
        .else
          .byte $01               ; North America
        .endif
        .byte $33                 ; Extended header
        .byte $00                 ; Version 0
        .word $7B6A               ; Checksum complement
        .word $8495               ; Checksum

      aSNESNativeVectors ; 80/FFE0
        .word $8000, $8000, $8000, $8000
        .word $8000, <>rlVBlank, $8000, <>rlIRQ

      aSNESEmulationVectors ; 80/FFF0
        .word $8000, $8000, $8000, $8000
        .word $8000, $8000, <>rlReset, $8000

      .enc "none"

    .endsection SNESHeaderSection


