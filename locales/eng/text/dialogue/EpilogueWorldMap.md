# Epilogue world map

### `WorldMapAgustria`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{font_0}After its civil war, Augustria
{wm_highlight WMH_Agustria}{font_0}was annexed by Grannvale
and fell under harsh tyranny.
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

### `WorldMapGrannvale`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}In Belhalla, royal seat
of Grannvale,
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Prince Seliph was acclaimed
{wm_highlight WMH_Grannvale}and crowned king by the will
of all the realm.
As king, Seliph bent his strength
{wm_clear_highlight}to healing the land and securing
peace across the continent,
striving for a world of plenty,
free of bondage and scorn.
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}{set_speed 5}Men of later ages say:
In Jugdral’s chronicle there lived
a Holy King,
and his name was Seliph…
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

### `WorldMapIsaach`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

### `WorldMapNewThracia`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

### `WorldMapSilesse`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

### `WorldMapVerdane`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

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
<!-- box: world-map (240px, 2 rows) -->

{font_0}Hence the hope of one united
realm lived in every heart,
entrusted to House Nordion,
line of the hero Eldigan.
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}The people hailed {unit1_name}’s
homecoming with wild joy.{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
For in {unit1_name} they beheld
the very image of
King Eldigan in his youth.{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
Under {unit1_name}’s rule, Augustria
grew into Grannvale’s truest
ally, rising to prosperity
never known before.

### `WorldMap_Agustria_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Thus the Liberation Army’s
triumph brought Augustria joy,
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
of Grannvale, Augustria
entered a calm age
under King Seliph.

### `WorldMap_Agustria_Piece_DiarmuidTristan`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the knight {unit1_name},{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristanLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Agustria_Piece_DiarmuidTristanLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Agustria_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}to labor side by side
for a united Augustria.\

### `WorldMap_Agustria_Piece_LayleaLene`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Agustria_Piece_NannaJeanne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Agustria_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Agustria_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

{nl}
Home with {unit1_name} came\

### `WorldMap_Grannvale_Piece_Chalphy_Oifey`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Chalphy, Holy Knight Oifey,{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeyLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Chalphy_OifeyLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Iuchar`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iuchar,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_Iucharba`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iucharba,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbaLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_IucharbaLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_IucharLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Dozel, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Dozel_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Dozel_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Edda, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Edda_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Edda_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Frisia_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Frisia, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Frisia_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Frisia_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_NoQueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

stood Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

### `WorldMap_Grannvale_Piece_PrepareQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}And ever at his side

### `WorldMap_Grannvale_Piece_QueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him,
and Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

### `WorldMap_Grannvale_Piece_SoloQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Home to Grannvale’s duchies
returned its heirs:{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
{nl}
{font_0}each taking up the charge
of their ancestral house.

### `WorldMap_Grannvale_Piece_Velthomer_AzelChildren`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Velthomer_AzelSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Velthomer_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Velthomer, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lana`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and Lana,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_Lester`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Lester,{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLesterLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_LesterLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Yngvi, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Grannvale_Piece_Yngvi_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Grannvale_Piece_Yngvi_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}First of all lands to throw off
{wm_highlight WMH_Isaach}imperial rule, Isaach still lived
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
<!-- box: world-map (240px, 2 rows) -->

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
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Deimne,{asmc rlASMCEpilogueWorldMapIsaachPieceDeimneLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_DeimneLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

### `WorldMap_Isaach_Piece_EndInherited`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}and the people as one
labored to raise the realm.\

### `WorldMap_Isaach_Piece_EndNoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}and the people as one
lent their strength to his rule.\

### `WorldMap_Isaach_Piece_LarceiCreidne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Piece_Muirne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Muirne,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Isaach_Piece_NoInheritorsChildren`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Prince Shannan, Scathach, and
Larcei alike, Isaach lay in
despair, lacking an heir.

### `WorldMap_Isaach_Piece_NoInheritorsSubstitutes`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Prince Shannan, Isaach lay in
despair, lacking an heir.

- `WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Isaach_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}His beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_ScathachDalvin`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Isaach_Piece_ScathachDalvinLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

### `WorldMap_NewThracia_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}The Thracian Peninsula
was made one.
{wm_highlight WMH_UnifiedThracia}{font_0}Long divided into rival realms
and worn by endless strife,
the land found peace at last
with Leinster’s restoration
and old Thracia’s fall.
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}By the ardent wish of the people,
{unit1_name} was chosen first
sovereign of the new realm.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}This new kingdom born upon
the peninsula was named
the New Kingdom of Thracia.

### `WorldMap_NewThracia_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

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
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}Thereafter, as Grannvale’s
Thracian march, the peninsula
entered an age of peace.

### `WorldMap_Piece_NewThracia_Asaello`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Asaello the bowman,{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Piece_NewThracia_AsaelloLover`
<!-- box: world-map (240px, 2 rows) -->

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}and his beloved, {unit1_name},\

### `WorldMap_Piece_NewThracia_CharlotCoirpre`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}young priest {unit1_name},{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Piece_NewThracia_CharlotCoirpreLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Piece_NewThracia_Daisy`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Daisy, thief no more,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Piece_NewThracia_EndInherited`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}who joined forces to raise
this new realm from the dust.

### `WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`
<!-- box: world-map (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}At King Leif’s bidding, Altena
took up the rebuilding of
the old Thracian south.{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}And all her days, men say,
she cherished the harsh Thracian
earth that had raised her.

### `WorldMap_Piece_NewThracia_EndNoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}into whose keeping Seliph
placed the future of the land.

### `WorldMap_Piece_NewThracia_Finn`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Finn, the lance knight,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

### `WorldMap_Piece_NewThracia_Hannibal`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}General Hannibal,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Piece_NewThracia_LeifLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}Leif’s beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

- `WorldMap_Piece_NewThracia_Start`: {font_0}Beside the throne stood

### `WorldMap_Silesse_Inherited`
<!-- box: world-map (240px, 2 rows) -->

Long held under imperial yoke,
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Silesse welcomed {unit1_name} home
to the throne, to restore
its ravaged lands.
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHermina}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}Fair earth, and a people
who loved peace.
The Silesse Prince Lewyn gave
his life to defend was at last
made whole.

### `WorldMap_Silesse_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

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
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the wind mage {unit1_name},{asmc rlASMCEpilogueWorldMapSilessePieceCedHawkLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Silesse_Piece_CedHawkLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

### `WorldMap_Silesse_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}bright of face
and full of hope.

### `WorldMap_Silesse_Piece_FeeHermina`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the pegasus knight {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### `WorldMap_Silesse_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

### `WorldMap_Silesse_Piece_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Princess {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

- `WorldMap_Silesse_Piece_Start`: {font_0}And beside the throne stood

### `WorldMap_Verdane_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Amid such ruin, the return
of {unit1_name}, heir to the blood
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}of heroic Prince Jamke,{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler}{font_0}
gave heart to the people, and
youths rallied to {unit1_name}.
Verdane’s war of union ended
before a year was out, and
{unit1_name} ascended the throne.
Aided by Grannvale
and Augustria, {unit1_name}
rebuilt the realm,
winning back the Verdane
that old King Batu once built.

### `WorldMap_Verdane_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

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

### `WorldMap_Verdane_Piece_JamkeSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

- `WorldMap_Verdane_Piece_JamkeSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
- `WorldMap_WaitFrame`: {pause 1}
