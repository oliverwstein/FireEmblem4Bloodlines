# Epilogue world map

### `WorldMapAgustria`

{set_speed 2}{font_0}The aftermath of Agustria’s
civil war
{wm_highlight $01}left it to be annexed by
Grannvale, and so the land fell
to harsh tyranny.
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

### `WorldMapGrannvale`

{set_speed 2}{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], $0C, $0C}{pause 20}In the royal capital Belhalla
itself,
{wm_load_portrait $02, $0019}{clear_wmm $0C}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{wm_highlight $08}with overwhelming support
from the public, Seliph was
officially hailed as their king.
{wm_clear_highlight}The newly anointed King Seliph
devoted himself to rebuilding
his land and bringing peace to
all, his goal nothing short of a
prosperous world free of
oppression and bigotry.
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}{set_speed 5}In ages to come, the people of
Jugdral tell legends of a divine
king of ages past. None shall
ever forget his name: Seliph.
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

### `WorldMapIsaach`

{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

### `WorldMapNewThracia`

{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

### `WorldMapSilesse`

{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

### `WorldMapVerdane`

{set_speed 2}{font_0}Even at its peak, the Empire
had
{wm_highlight $00}shunned and ignored Verdane.
Uninterested in seizing the
region within its iron fist, it
completely abandoned the old
kingdom.
{wm_clear_highlight}Instead, Verdane was left to
the mercy of constantly
warring clans, and brigands ran
rampant. Nobody had any hope
of peace.
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}Verdane is a land of natural
beauty. Its verdant forests
are Sigurd’s prayers… Its
sparkling, crystal-clear water
is Deirdre’s tears… And these
are its people’s emblems of
hope and faith…
{scroll}

### `WorldMap_Agustria_Inherited`

{font_0}After years of abuse, its
people dearly wished for the
rise of a unified nation, one led
by House Nordion, heirs of the
legendary hero Eldigan.
{pause 20}{wm_fade_in_portrait $02, [152, 28]}And so the people eagerly
welcomed the homecoming of
{unit1_name}.{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover} In {unit1_name}, the
people saw the very same aura
Eldigan himself had borne in his
youth.{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd} Under the reign of
{unit1_name}, Agustria will soon
become Grannvale’s most
crucial partner and will grow to
be greater than ever before.

### `WorldMap_Agustria_NoInheritors`

{font_0}As such, the liberators’
victory in Belhalla was met in
Agustria with much rejoicing,
and they dearly wished for
nothing more than to come
under King Seliph’s rule. Even
after all these years, the
people still remembered well
the kind rule of a man who was
their conqueror only in name:
Lord Sigurd. Agustria’s
citizens thus believed that to
entrust the great Sigurd’s son
with their land’s fate would be
a wise decision. And so the
Royal Province of Agustria, a
territory of the United
Kingdom of Grannvale under the
rule of King Seliph, shall soon
welcome an era of great peace.

### `WorldMap_Agustria_Piece_DiarmuidTristan`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{unit1_name}, the charming knight,{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristansLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Agustria_Piece_DiarmuidTristansLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, {child_name $0036}’s wife,\

### `WorldMap_Agustria_Piece_End`

{font_0}and worked with them to unite
Agustria.\

### `WorldMap_Agustria_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, his wife,{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Agustria_Piece_Start`

{unit1_name} was accompanied
home by\

### `WorldMap_Grannvale_Piece_Chalphy_Oifey`

{clear_wmm $0C}
{wmm [124, 132], $0C, $10}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Chalphy’s new lord, Oifey,{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeysLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Chalphy_OifeysLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Iuchar`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and Iuchar,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharsLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_Iucharba`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and Iucharba,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbasLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_IucharbasLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_IucharsLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Ruler`

{clear_wmm $0C}
{wmm [116, 52], $0C, $16}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Dozel’s new lord, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and his sister, {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_Ruler`

{clear_wmm $0C}
{wmm [190, 100], $0C, $1A}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Edda’s new lord, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Edda_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and his sister, {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Grannvale_Piece_Friege_Ruler`

{clear_wmm $0C}
{wmm [76, 20], $0C, $14}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Friege’s new lord, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceFriegeRulersLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Friege_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Friege_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and his sister, {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Grannvale_Piece_NoQueenAndJulia`

{wm_load_portrait $06, $00B7}
{pause 20}{wm_fade_in_portrait $06, [72, 44]}{font_0}his sister, Princess Julia,
regarding his toil with the
warmest of eyes…
{pause 40}{wm_fade_out_portrait $06}{pause 40}\

### `WorldMap_Grannvale_Piece_PrepareQueen`

{font_0}And by his side, one would
always find

### `WorldMap_Grannvale_Piece_QueenAndJulia`

{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}his loving, ever-smiling wife,
Queen {unit1_name}…
{wm_load_portrait $06, $00B7}
{pause 20}{wm_fade_in_portrait $06, [56, 44]}his sister, Princess Julia,
regarding his toil with the
warmest of eyes…
{pause 40}{wm_fade_out_portrait $04}{wm_fade_out_portrait $06}{pause 40}\

### `WorldMap_Grannvale_Piece_SoloQueen`

{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}his loving, ever-smiling wife,
Queen {unit1_name}… regarding his
toil with the warmest of eyes…
{pause 40}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Start`

{set_speed 2}{font_0}And in Grannvale itself,{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzellesChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFriegeRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFriegeRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm $0C}
{font_0}and others all returned to their
lands.

### `WorldMap_Grannvale_Piece_Velthomer_AzellesChildren`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and his sister, {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Grannvale_Piece_Velthomer_AzellesSonLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Velthomer_Ruler`

{nl}
{wmm [180, 12], $0C, $18}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Velthomer’s new lord,
{unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzellesSonLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lana`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and Lana,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lester`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and Lester,{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLestersLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_LestersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_Ruler`

{clear_wmm $0C}
{wmm [52, 148], $0C, $12}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}Yngvi’s new lord, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}and his wife, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}and his sister, {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Isaach_Inherited`

{set_speed 2}{font_0}The Kingdom of Isaach may have
found its
{wm_highlight $04}freedom from Imperial abuse
the quickest, yet its people
could not rest easy while its
heir was absent fighting in the
war.
{wm_clear_highlight}This changed with the final
victory of the liberation army,
{pause 20}{wm_fade_in_portrait $02, [152, 28]}and when {unit1_name} returned
from battle, the
{asmc rlASMCEpilogueWorldMapIsaachPieceRulerNoLover}people greeted their liege with
raucous cheers. And so, with
{unit1_name} assuming the crown,{asmc rlASMCEpilogueWorldMapIsaachPieceRulersLover}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndInherited}
and others by his side to
restore the land, they also
strove for a new age of
diplomacy and trade, seeking to
build a wealthy nation. Isaach
was once reviled by others as
little more than a barbarous
eastern land, but under the
reign of {unit1_name}, Isaach will
grow like never before and
shall one day be reborn as a
mighty nation, every bit the
equal of other realms.

### `WorldMap_Isaach_NoInheritors`

{set_speed 2}{font_0}{wm_highlight $04}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}The loss of the rightful heirs
to its throne has plunged
Isaach into grief and despair.
Even then, Seliph still
considered Isaach to be his
true home, and he so found its
people’s sorrow to be
unbearable. The people implored
Seliph for something to be done
to save Isaach from
abandonment and ruin. Aided
by, among others,{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors} Seliph
assumed control of Isaach. He
set to work forging a good
government for this
impoverished land, which
someday will amass incredible
wealth and become one of
Jugdral’s most central powers.
And so, together with Seliph,
the people of Isaach chose to
become one with the new
Kingdom of Grannvale.

### `WorldMap_Isaach_Piece_Deimne`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Deimne, the aspiring archer,{asmc rlASMCEpilogueWorldMapIsaachPieceDeimnesLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Isaach_Piece_DeimnesLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, Deimne’s wife,\

- `WorldMap_Isaach_Piece_EndInherited`: {font_0}, and others,
- `WorldMap_Isaach_Piece_EndNoInheritors`: {font_0}, and others,

### `WorldMap_Isaach_Piece_Muirne`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Muirne, the optimistic cleric,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Isaach_Piece_NoInheritorsChildren`

{font_0}Shannan… Scathach… And
Larcei…

### `WorldMap_Isaach_Piece_NoInheritorsSubstitutes`

{font_0}Shannan…

### `WorldMap_Isaach_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, Shannan’s wife,{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Isaach_Piece_ScathachDalvinsLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, {child_name $0032}’s wife\

### `WorldMap_NewThracia_Inherited`

{set_speed 2}{font_0}At long last, Thracia has been
unified.
{wm_highlight $0A}A region once swamped with
countless small nations
constantly warring among
themselves, with the
restoration of House Leonster
and the downfall of the
Thracian kingdom, the Thracian
Peninsula finally knows peace.
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait $02, [152, 28]}And as the first ruler of this
new Thracia, the people
ardently desired for the throne
to be taken by {unit1_name}.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifsLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}The Thracian peninsula thus
gave rise to a new realm: the
Kingdom of New Thracia.

### `WorldMap_NewThracia_NoInheritors`

{set_speed 2}{font_0}The Thracia Peninsula has lost
both of its
{wm_highlight $0A}rightful heirs, Lord Leif and
Lady Altena, and with them
died any hope of unification.
{wm_clear_highlight}{pause 10}Instead, the people turned to
Seliph for their salvation,
wishing to join with the
Kingdom of Grannvale. Seliph,
as the nephew of Queen Ethlyn
and as the peninsula’s
liberating hero, had earned the
trust of its people. Seliph
granted the Thracians their
wish,
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpresLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaellosLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}and so the Thracian peninsula
became Grannvale’s Royal
Province of Thracia, and was
blessed with an era of peace.

### `WorldMap_Piece_NewThracia_Asaello`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Asaello, the Connacht Hitman,{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaellosLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

- `WorldMap_Piece_NewThracia_AsaellosLover`: {pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, his wife,

### `WorldMap_Piece_NewThracia_CharlotCoirpre`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{unit1_name}, the holy youth,{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpresLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Piece_NewThracia_CharlotCoirpresLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, his wife,\

### `WorldMap_Piece_NewThracia_Daisy`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Daisy, the repentant thief,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Piece_NewThracia_EndInherited`

{font_0}to build a new nation for
Thracia’s people.

### `WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`

{wm_load_portrait $02, $002C}{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}At Leif’s behest, the old
Thracia’s former lands were
entrusted to his sister,
Altena.{pause 20}{wm_fade_out_portrait $02}{pause 40} Legends tell of
Altena’s love for and
dedication to the very soil
that raised her, and this love
never died so long as she lived.

### `WorldMap_Piece_NewThracia_EndNoInheritors`

{font_0}

### `WorldMap_Piece_NewThracia_Finn`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Finn, the lance knight,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Piece_NewThracia_Hannibal`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}the great General Hannibal,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Piece_NewThracia_LeifsLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{unit1_name}, Leif’s wife,{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Piece_NewThracia_Start`

{font_0}entrusting the fate of their
land to\

### `WorldMap_Silesse_Inherited`

{set_speed 2}{font_0}Silesse had long dwelt under
the empire’s
{wm_highlight $02}{pause 2}{wm_fade_in_portrait $02, [152, 28]}cruel hand, and so {unit1_name}
devoted their life to rebuilding
the ruined land.
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHerimna}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}A breathtaking land… A
peaceful people… Lewyn had
devoted his life to protecting
the Kingdom of Silesse, and at
long last, his decades of work
came to fruition.

### `WorldMap_Silesse_NoInheritors`

{set_speed 2}{font_0}Silesse had long dwelt under
the empire’s
{wm_highlight $02}cruel hand, provoking revolt
after revolt, and with the
victory of the crusaders the
entire kingdom was free at long
last. But nobody remained to
take the throne, and so the
people sought to become part
of Grannvale under Seliph’s
rule. A breathtaking land… A
peaceful people… Seliph loved
Silesse as his father once had,
and devoted himself to
restoring the land.
{wm_clear_highlight}{pause 10}This, he felt, was the least he
could do to honor the last
wishes of Prince Lewyn, the
man who shared his father’s
tragic fate, and for Forseti,
the warrior of a distant land
who nonetheless stayed in this
world.

### `WorldMap_Silesse_Piece_CedHawk`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{font_0}{unit1_name}, the heroic wind
mage,{asmc rlASMCEpilogueWorldMapSilessePieceCedHawksLover}{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Silesse_Piece_CedHawksLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}{unit1_name}, {child_name $0035}’s wife,\

### `WorldMap_Silesse_Piece_End`

{font_0}all bearing hope-filled smiles.

### `WorldMap_Silesse_Piece_FeeHermina`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{unit1_name}, the pegasus knight,{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Silesse_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}{font_0}{unit1_name}, his wife,{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\

### `WorldMap_Silesse_Piece_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait $02, [152, 28]}Princess {unit1_name},{pause 40}{wm_fade_out_portrait $02}{pause 40}\

### `WorldMap_Silesse_Piece_Start`

{font_0}Assisting them was

### `WorldMap_Verdane_Inherited`

Into the fray came
{pause 20}{wm_fade_in_portrait $02, [152, 28]}{unit1_name}, the child and heir of
the heroic Prince Jamke,{asmc rlASMCEpilogueWorldMapVerdanePieceJamkesSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkesSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler} whose
long-awaited return rallied the
people’s spirits. Youths
flocked to join this new battle.
Within a year, the fight for
Verdane’s reunification had
come to an end, and {unit1_name}
took their rightful throne.
With the support of Grannvale
and Agustria, {unit1_name} worked
ceaselessly to rebuild the
peaceful Verdane their
grandfather, Batu, had once
forged.

### `WorldMap_Verdane_NoInheritors`

{set_speed 2}{font_0}With the holy war’s end, Seliph
led an expedition to restore
peace to Verdane. The people
were overjoyed to, at last, be
saved by Seliph, the son of
Deirdre. Deirdre had long since
passed into the legends and
folklore of Verdane, now
revered there as a saint, and
now Verdane’s people clamored
to come under the rule of
Deirdre’s son. Seliph, too, held
a deep love for the land of his
mother’s youth, and so Verdane
joined Grannvale’s lands,
becoming the Royal Province of
Verdane.

### `WorldMap_Verdane_Piece_JamkesSonLover`

{nl}
{pause 20}{wm_fade_in_portrait $04, [104, 60]}and his wife {unit1_name},{pause 40}{wm_fade_out_portrait $02}{wm_fade_out_portrait $04}{pause 40}\
