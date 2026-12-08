# Epilogue world map

### `WorldMapAgustria`

{set_speed 2}{font_0}After its civil war, Agustria
{wm_highlight WMH_Agustria}{font_0}was annexed by Grannvale
and fell under harsh tyranny.
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

### `WorldMapGrannvale`

{set_speed 2}{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}In Belhalla, royal seat
of Grannvale,
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Prince Seliph was acclaimed
{wm_highlight WMH_Grannvale}and crowned king by the will
of all the realm.
As king, Seliph bent his strength
{wm_clear_highlight}to healing the land and securing
peace across the continent,
striving for a thriving world
free of bondage and scorn.
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}{set_speed 5}Men of later ages say:
In Jugdral’s chronicle there lived
a Holy King,
and his name was Seliph…
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

### `WorldMapIsaach`

{set_speed 2}{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

### `WorldMapNewThracia`

{set_speed 2}{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

### `WorldMapSilesse`

{set_speed 2}{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

### `WorldMapVerdane`

{set_speed 2}{font_0}Even under imperial rule,
{wm_highlight WMH_Verdane}the Kingdom of Verdane was
all but forsaken and left
to ruin.
{wm_clear_highlight}Warring clans tore the land,
order collapsed, and brigands
roamed unchecked.
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}Verdane, land of wood and lake—
its fair green is Sigurd’s prayer,
its clear water Deirdre’s tears,
so its people believe…
{scroll}

### `WorldMap_Agustria_Inherited`

{font_0}Hence the hope of one united
realm lived in every heart,
entrusted to House Nordion,
line of the hero Eldigan.
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}The people hailed {unit1_name}’s
homecoming with wild joy.{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
For in {unit1_name} they beheld
the very image of young
King Eldigan.{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
Under {unit1_name}’s rule, Agustria
grew into Grannvale’s truest
ally, rising to prosperity
never known before.

### `WorldMap_Agustria_NoInheritors`

{font_0}Thus the Liberation Army’s
triumph brought Agustria joy,
and its people freely asked to
enter under King Seliph’s rule.
For in their hearts still lived
the memory of Lord Sigurd—
a conqueror in name, yet gentle
to the folk he governed.
To his son Seliph, they felt,
they might safely trust their
country’s fate.
So their wish was granted:
joined to the United Kingdom
of Grannvale, Agustria entered
a calm age under King Seliph.

### `WorldMap_Agustria_Piece_DiarmuidTristan`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the knight {unit1_name},{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristansLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Agustria_Piece_DiarmuidTristansLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Agustria_Piece_End`

{nl}
{font_0}all working as one to rebuild
a united Agustria.\

### `WorldMap_Agustria_Piece_LayleaLene`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Agustria_Piece_NannaJeanne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Agustria_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Agustria_Piece_Start`

{nl}
With {unit1_name} returned\

### `WorldMap_Grannvale_Piece_Chalphy_Oifey`

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Chalphy, Holy Knight Oifey,{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeysLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Chalphy_OifeysLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Iuchar`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iuchar,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharsLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_Iucharba`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iucharba,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbasLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_IucharbasLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_IucharsLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Ruler`

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Dozel, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_Ruler`

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Edda, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Edda_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Frisia_Ruler`

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Friege, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Frisia_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Frisia_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_NoQueenAndJulia`

stood Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

### `WorldMap_Grannvale_Piece_PrepareQueen`

{font_0}And ever at his side

### `WorldMap_Grannvale_Piece_QueenAndJulia`

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him,
and Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

### `WorldMap_Grannvale_Piece_SoloQueen`

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Start`

{font_0}Home to Grannvale’s duchies
returned its heirs:{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzellesChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
{nl}
{font_0}each taking up the charge
of their ancestral house.

### `WorldMap_Grannvale_Piece_Velthomer_AzellesChildren`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Velthomer_AzellesSonLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Velthomer_Ruler`

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Velthomer, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzellesSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lana`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and Lana,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lester`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Lester,{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLestersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_LestersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_Ruler`

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}To Yngvi, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Inherited`

{font_0}First of all lands to throw off
{wm_highlight WMH_Isaach}imperial rule, Isaach yet lived
in anxious days with none to
claim its throne.
{wm_clear_highlight}{font_0}So victory in the Holy War
and the homecoming of
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{font_0}
{asmc rlASMCEpilogueWorldMapIsaachPieceRulerNoLover}filled Isaach with rejoicing.
Ascending the throne, {unit1_name}
labored to rebuild the land.{asmc rlASMCEpilogueWorldMapIsaachPieceRulersLover}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndInherited}
Opening roads to other realms,
Isaach sought lasting plenty.
Once scorned as a wild frontier
of the east, Isaach blossomed
under {unit1_name}’s reign,
reborn at last as a great power
yielding to none in Jugdral.

### `WorldMap_Isaach_NoInheritors`

{font_0}Having lost
{wm_highlight WMH_Isaach}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}{font_0}To Seliph, who held Isaach as
his second homeland, its people’s
grief was hard to bear.
They clung to him and begged
that he not forsake them.
Seliph heeded their plea
and took up the rule of Isaach.{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors}
By just governance he brought
to this poor land a wealth
to rival Jugdral’s heartland.
In time, Isaach chose its path
as a province of Grannvale,
walking beside Seliph ever after.

### `WorldMap_Isaach_Piece_Deimne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Deimne,{asmc rlASMCEpilogueWorldMapIsaachPieceDeimnesLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_DeimnesLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

### `WorldMap_Isaach_Piece_EndInherited`

{nl}
{font_0}and the people as one
labored to raise the realm.\

### `WorldMap_Isaach_Piece_EndNoInheritors`

{nl}
{font_0}and the people as one
lent their strength to his rule.\

### `WorldMap_Isaach_Piece_LarceiCreidne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Piece_Muirne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Muirne,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Piece_NoInheritorsChildren`

{font_0}Prince Shannan, Scathach, and
Larcei alike, Isaach lay in
despair, lacking an heir.

### `WorldMap_Isaach_Piece_NoInheritorsSubstitutes`

{font_0}Prince Shannan, Isaach lay in
despair, lacking an heir.

- `WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Isaach_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}His beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_ScathachDalvin`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinsLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_ScathachDalvinsLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

### `WorldMap_NewThracia_Inherited`

{font_0}The Thracian Peninsula
was made one.
{wm_highlight WMH_UnifiedThracia}{font_0}Long divided into rival realms
and worn by endless strife,
the land found peace at last
with Leonster’s restoration
and old Thracia’s fall.
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}By the ardent wish of the people,
{unit1_name} was chosen first
sovereign of the new realm.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifsLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}This new kingdom born upon
the peninsula was named
the New Kingdom of Thracia.

### `WorldMap_NewThracia_NoInheritors`

{font_0}Having lost both Prince Leif
{wm_highlight WMH_UnifiedThracia}{font_0}and Princess Altena, its rightful
heirs, the Thracian Peninsula
lost its chance to stand as one.
{wm_clear_highlight}{pause 10}Turning to Seliph for deliverance,
its people asked to be joined
to the Kingdom of Grannvale.
For Seliph was Queen Ethlyn’s
nephew, trusted by all as
the liberator of their land.
Seliph heeded their plea.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpresLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaellosLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}Thereafter, as Grannvale’s
Thracian march, the peninsula
entered an age of peace.

### `WorldMap_Piece_NewThracia_Asaello`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Asaello the bowman,{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaellosLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Piece_NewThracia_AsaellosLover`

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}and his beloved, {unit1_name},\

### `WorldMap_Piece_NewThracia_CharlotCoirpre`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}young priest {unit1_name},{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpresLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Piece_NewThracia_CharlotCoirpresLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Piece_NewThracia_Daisy`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Daisy, thief no more,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Piece_NewThracia_EndInherited`

{nl}
{font_0}who joined forces to raise
this new realm from the dust.

### `WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}At King Leif’s bidding, Altena
took up the rebuilding of
the old Thracian south.{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}And all her days, men say,
she cherished the harsh Thracian
earth that had raised her.

### `WorldMap_Piece_NewThracia_EndNoInheritors`

{nl}
{font_0}into whose keeping Seliph
placed the future of the land.

### `WorldMap_Piece_NewThracia_Finn`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Finn, the lance knight,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Piece_NewThracia_Hannibal`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}General Hannibal,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Piece_NewThracia_LeifsLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}Leif’s beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

- `WorldMap_Piece_NewThracia_Start`: {font_0}Beside the realm stood

### `WorldMap_Silesse_Inherited`

Long held under imperial yoke,
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Silesse welcomed {unit1_name} home
to the throne, to restore
its ravaged lands.
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHerimna}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}Fair earth, and a people
who loved peace.
The Silesse Prince Lewyn gave
his life to defend was at last
made whole.

### `WorldMap_Silesse_NoInheritors`

Long held under imperial yoke,
{wm_highlight WMH_Silesse}Silesse rose up town by town,
and after victory in the Holy War
all Silesse stood free at last.
Yet with no heir left to wear
its crown, the people asked
King Seliph to join them
to Grannvale.
Fair earth, and a people
who loved peace.
Seliph loved the Silesse his
father had loved, and poured all
his strength into restoring
its ruined lands.
{wm_clear_highlight}{pause 10}{font_0}Perhaps it was the least amends
he could make to Prince Lewyn,
who shared his father’s fate—
and to Forseti, warrior of a
distant land, who stayed in this
world to carry on his will…

### `WorldMap_Silesse_Piece_CedHawk`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the wind mage {unit1_name},{asmc rlASMCEpilogueWorldMapSilessePieceCedHawksLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Silesse_Piece_CedHawksLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Silesse_Piece_End`

{nl}
{font_0}their faces bright with smiles
full of hope.

### `WorldMap_Silesse_Piece_FeeHermina`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the pegasus knight {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Silesse_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Silesse_Piece_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Princess {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Silesse_Piece_Start`: {font_0}And beside the throne stood

### `WorldMap_Verdane_Inherited`

{font_0}Amid such ruin, the return
of {unit1_name}, heir to the blood
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}of heroic Prince Jamke,{asmc rlASMCEpilogueWorldMapVerdanePieceJamkesSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkesSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler}{font_0}
gave heart to the people, and
youths rallied to {unit1_name}.
Verdane’s war of union ended
before a year was out, and
{unit1_name} ascended the throne.
Aided by Grannvale and Agustria,
{unit1_name} rebuilt the realm,
winning back the Verdane
Grandfather Batu once built.

### `WorldMap_Verdane_NoInheritors`

After the Holy War, Seliph led
an army west to restore peace
to the troubled land.
Learning he was Deirdre’s son,
the folk of Verdane rejoiced;
to them, Deirdre was legend—
a saint in living memory.
They begged for Seliph’s direct
rule, and Seliph too held deep
love for his mother’s land.
Joined to Grannvale, Verdane
was known thereafter as
the Royal March of Verdane.

### `WorldMap_Verdane_Piece_JamkesSonLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

- `WorldMap_Verdane_Piece_JamkesSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
- `WorldMap_WaitFrame`: {pause 1}
