  ; ROM layout guards for build.asm.
  ;
  ; Every gap that build.asm fills up to a fixed address (the end of a bank,
  ; or a table placed by address) goes through FILL_TO, so that code or data
  ; grown past that address stops the build with the address and the size of
  ; the overflow, rather than with a negative .fill count. tools/check_bank_space.py
  ; counts these fills as free space.

  ; #FILL_TO End[, Byte]: fill with Byte (default 0) up to End, the address of
  ; the first byte that is not free; stop the build if * is already past it.

  FILL_TO .macro End, Byte=0
    .if * > (\End)
      .error format("overflow: $%06X is %d byte(s) past $%06X", *, * - (\End), \End)
    .else
      .fill (\End) - *, \Byte
    .endif
  .endmacro

  ; #END_BANK Bank[, Byte]: fill the rest of the 64 KB bank Bank (its upper
  ; half, for a LoROM-style $xx8000 bank) with Byte; stop the build if what is
  ; placed in it has overflowed into the next bank.

  END_BANK .macro Bank, Byte=0
    #FILL_TO ((\Bank) + 1) << 16, \Byte
  .endmacro
