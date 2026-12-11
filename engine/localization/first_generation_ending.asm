; The first-generation ending's "fate unknown" header in localized builds
; (LANG != "jpn"; build.asm assembles this file only there, in bank $40).
;
; rlASMCFirstGenerationEndingMissingHeader pushes
; dialogueEpilogueMemorial88EBFD by its low word alone, keeping the bank left
; in lR18+2. In jpn that is $88, where the header is. A localized build runs
; the memorial from its copy in another bank, so the push reached into that
; bank at the stub's offset and the header began part-way through some text
; (in English, "t at Belhalla,"). The vanilla routine jumps here from a
; fixed-size hook (first_generation_ending.asm).

    .section FirstGenerationEndingLocalizedSection

      .al
      .xl

      rlLocalizedFirstGenerationEndingMissingHeader

        .al
        .xl
        .autsiz
        .databank ?

        ; Pushes dialogueEpilogueMemorial88EBFD by its full address and returns
        ; to rlASMCFirstGenerationEndingMissingHeader's caller.

        lda #(`dialogueEpilogueMemorial88EBFD)<<8
        sta lR18+1
        lda #<>dialogueEpilogueMemorial88EBFD
        sta lR18
        jsl rlDialoguePushToActivePointerStack
        rtl

        .databank 0

    .endsection FirstGenerationEndingLocalizedSection
