  ; Build options. Each is a .weak default here; build.py overrides one with
  ; --define NAME=VALUE (64tass -D), and the source tests it with .if.
  ;
  ; LANG: the language being built. build.py passes -D LANG="..." for other
  ; languages; jpn builds the original ROM. See locales/eng/README.md.
  ;
  ; VANILLA_JEALOUSY: 1 keeps the original jealousy: a man standing next to
  ; another woman has his adjacent love points go to her (rsAddAdjacentLovePoints,
  ; engine/units/factions.asm). 0, the default, fixes it.
  ;
  ; A mod adds its own options below, each with the default that keeps the
  ; mod's intended behaviour, and documents each one here:
  ;
  ;   SOME_OPTION = 0 ; 1: what it changes
  ;
  ; and builds the other value with python3 build.py --define SOME_OPTION=1.

  .weak

    LANG = "jpn"
    VANILLA_JEALOUSY = 0

  .endweak
