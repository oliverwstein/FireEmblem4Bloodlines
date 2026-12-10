# Epilogue world map

## Scene 14 — 世界地図 The Epilogue World Map
<!-- setting: WORLD MAP -->
<!-- direction: Narration only, no speaker. -->

### 14a. New Thracia (トラキア)

#### `WorldMap_NewThracia_Inherited`

<!-- direction: Then and the portrait fades in. -->
{font_0}トラキア半島は統一された｡
{wm_highlight WMH_UnifiedThracia}{font_0}かつては多くの小国が乱立し
戦いにあけくれたこの地方も､
レンスター王国の再興と
トラキア王国の滅亡によって､
ようやく平和が訪れたのである｡
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}新しい国の初代国王には､
{unit1_name}が人々の熱い希望によって
選ばれた｡
<!-- lit: The Thracian peninsula was unified. This region, which once had many small states standing up in disorder and spent its days in war, at last had peace come, through the revival of the Kingdom of Leinster and the fall of the Kingdom of Thracia. As the first king of the new country, [name₁] was chosen by the people's ardent hope. -->
<!-- direction: The closing lines of the script, after all pieces. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}トラキア半島に生まれた新しい国､
その名を､新トラキア王国といった｡
<!-- lit: The new country born on the Thracian peninsula: its name was the Kingdom of New Thracia. -->

<!-- direction: No portrait. -->
- `WorldMap_Piece_NewThracia_Start`: {font_0}そして､
<!-- lit: And then, -->

#### `WorldMap_Piece_NewThracia_LeifLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}リーフの恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Leif's lover, [name₁], -->

#### `WorldMap_Piece_NewThracia_Finn`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}槍騎士フィン{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Lance Knight Finn, -->

#### `WorldMap_Piece_NewThracia_Hannibal`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ハンニバル将軍{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: General Hannibal, -->

#### `WorldMap_Piece_NewThracia_CharlotCoirpre`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}若き司祭{unit1_name}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: The young priest [name₁], -->

#### `WorldMap_Piece_NewThracia_CharlotCoirpreLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: Their lover, [name₁], -->

#### `WorldMap_Piece_NewThracia_Asaello`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}弓戦士アサエロ{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Bow-warrior Asaello, -->

#### `WorldMap_Piece_NewThracia_AsaelloLover`

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}その恋人{unit1_name}\
<!-- lit: His lover, [name₁], -->

#### `WorldMap_Piece_NewThracia_Daisy`

{nl}
<!-- direction: No lover piece for Daisy in this scene. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}足をあらった盗賊デイジー{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: The thief Daisy, who washed her feet, -->

#### `WorldMap_Piece_NewThracia_EndInherited`

{font_0}たちも協力して
新しい国の建設に力を尽くした｡
<!-- lit: And the others too cooperated, and gave their strength to building the new country. -->

#### `WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}アルテナは､王となったリーフの願いで､
旧トラキア領の復興を託された｡{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}そして彼女は自分をいつくしみ､
育ててくれたこのトラキアの大地を
生涯､愛し続けたという｡
<!-- lit: Altena, at the wish of Leif who had become king, was entrusted with the restoration of the former Thracian territory. And she is said to have kept loving, all her life, this land of Thracia that had cherished and raised her. -->

#### `WorldMap_NewThracia_NoInheritors`

<!-- direction: No portraits until the pieces. -->
{font_0}トラキア半島は､その後を継ぐべき
{wm_highlight WMH_UnifiedThracia}{font_0}リーフ王子とアルテナ王女を失い､
統一の機会を失った｡
{wm_clear_highlight}{pause 10}人々はセリスに救いを求め､
グランベル王国と
統合される事を望んだ｡
セリスが王妃エスリンの甥であり､
また､この地方の解放者として
人々から信頼されていたからである｡
セリスはこの願いをきき入れる｡
<!-- lit: The Thracian peninsula, having lost Prince Leif and Princess Altena who were to succeed to it, lost its chance at unification. The people sought salvation from Seliph and wished to be merged with the Kingdom of Grannvale. It was because Seliph was the nephew of Queen Ethlyn and was also trusted by the people as this region's liberator. Seliph accepts the wish. -->
<!-- direction: The closing lines of the script. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}この後､トラキア半島は
グランベル王国トラキア地方として､
平和な時代を迎えることになる｡
<!-- lit: After this, the Thracian peninsula, as the Thracia region of the Kingdom of Grannvale, will come to meet an era of peace. -->

#### `WorldMap_Piece_NewThracia_EndNoInheritors`

{font_0}たちに､
この国の未来を託したのである｡
<!-- lit: He entrusted the future of this country to them and the others. -->

### 14b. Isaach (イザーク)

#### `WorldMap_Isaach_Inherited`

<!-- direction: There is and the portrait fades in before the name. -->
{font_0}イザーク王国は､いちはやく
{wm_highlight WMH_Isaach}帝国の圧政から解放されたが
王位継承者不在のまま､
人々は不安な日々を送っていた｡
{wm_clear_highlight}{font_0}それゆえに
解放戦争の勝利と
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{font_0}の帰国は､
{asmc rlASMCEpilogueWorldMapIsaachPieceRulerNoLover}イザーク国民を歓喜させた｡
王位についた{unit1_name}は{asmc rlASMCEpilogueWorldMapIsaachPieceRulersLover}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndInherited}
<!-- lit: Isaach was freed earliest from the Empire's oppression, but with no successor to the throne the people spent anxious days. Therefore the victory of the Liberation War and [name₁]'s return home made the citizens of Isaach rejoice. [name₁], who took the throne, ... -->
<!-- direction: The rest of the script after the pieces. No highlight or portrait. -->
国の復興につとめ､
また他の国々との交流を進んで行い
豊かな国作りをめざした｡
かつては東方の蛮土とよばれた
イザークであったが､
{unit1_name}王の治世のもと
空前の発展をとげ､
やがて､他の国々に勝るとも劣らない
一大強国に生まれ変わるのである｡
<!-- lit: He worked at the restoration of the country, and also eagerly carried out exchange with other countries and aimed at building a rich country. Isaach, which was once called the barbarian land of the East, under the reign of King [name₁] achieved unprecedented development and before long is reborn as one great power no less than other countries. -->

#### `WorldMap_Isaach_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Their lover, [name₁], -->

#### `WorldMap_Isaach_Piece_ScathachDalvin`

{nl}
<!-- direction: Only the name. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: [name₁] -->

#### `WorldMap_Isaach_Piece_ScathachDalvinLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: That one's lover, [name₁], -->

#### `WorldMap_Isaach_Piece_LarceiCreidne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `WorldMap_Isaach_Piece_Deimne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ディムナ{asmc rlASMCEpilogueWorldMapIsaachPieceDeimneLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Deimne -->

#### `WorldMap_Isaach_Piece_DeimneLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: That one's lover, [name₁], -->

#### `WorldMap_Isaach_Piece_Muirne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}マナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Muirne -->

- `WorldMap_Isaach_Piece_EndInherited`: {font_0}などとともに
<!-- lit: Along with the likes of -->

#### `WorldMap_Isaach_NoInheritors`

{font_0}イザークは王位を継ぐべき
<!-- lit: Isaach, the one who ought to inherit the throne, -->
<!-- direction: No portrait. -->
{wm_highlight WMH_Isaach}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}{font_0}この国を第二の祖国と信じる
セリスにとって､
人々の悲しみはこらえようもなかった｡
人々はセリスに願った｡
この国を見捨てないでと
彼にすがったのである｡
セリスは人々の願いをきき入れて､{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors}
<!-- lit: For Seliph, who believed this country to be a second homeland, the people's sorrow was beyond bearing. The people begged Seliph: they clung to him, saying "do not abandon this country". Seliph, heeding the people's wish, ... -->
<!-- direction: The last lines of the script. -->
この国を統治した｡
そして､まずしかったこの国に
善政をしき､やがて､
大陸中央と変わらぬほどの豊かさを
もたらすことになるのである｡
のちにイザークは
グランベル王国の一地方として､
セリスと共に生きる道を選ぶのである｡
<!-- lit: He ruled this country. And then he laid down good government for this once-poor country and before long will bring a wealth no different from the centre of the continent. Later Isaach, as one region of the Kingdom of Grannvale, chooses the road of living together with Seliph. -->

#### `WorldMap_Isaach_Piece_NoInheritorsSubstitutes`

{font_0}シャナン王子を失い､絶望の中にあった｡
<!-- lit: having lost Prince Shannan, was in despair. -->

#### `WorldMap_Isaach_Piece_NoInheritorsChildren`

<!-- direction: The checks are on the unit state of Scathach, not on the children as a group. -->
{font_0}シャナン王子､スカサハ､ラクチェたちの
すべてを失い､絶望の中にあった｡
<!-- lit: having lost all of Prince Shannan, Scathach, Larcei and the others, was in despair. -->

- `WorldMap_Isaach_Piece_EndNoInheritors`: {font_0}などの協力を得て､
<!-- lit: Having gained the cooperation of the likes of -->

### 14c. Augustria (アグストリア)

#### `WorldMapAgustria`

{font_0}アグストリアは内乱のあと
{wm_highlight WMH_Agustria}{font_0}グランベルに併合されて
きびしい圧政のもとにあった｡
<!-- lit: After the civil war, Augustria had been annexed by Grannvale and was under harsh oppression. -->
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

#### `WorldMap_Agustria_Inherited`

{font_0}それゆえに､新しい統一国家の建設は
人々すべての願いであり､
その願いは英雄エルトシャンの
ノディオン王家に託されていた｡
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}人々は{unit1_name}の帰国を
熱狂して迎えた｡{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
それは､{unit1_name}の中に
若き日のエルトシャン王の姿を
見いだしたからである｡{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
<!-- lit: Therefore the building of a new unified state was the wish of all the people, and that wish had been entrusted to the Nodion royal house of the hero Eltshan. The people welcomed [name₁]'s return home with fervour. That was because they found in [name₁] the figure of King Eltshan in his youth. -->
<!-- direction: The end of the script, after the pieces. -->
やがてアグストリアは
{unit1_name}王のもと
グランベルの最も有力なパートナーとして
空前の発展をとげるのである｡
<!-- lit: Before long, Augustria, under King [name₁], as Grannvale's most powerful partner, will achieve unprecedented development. -->

#### `WorldMap_Agustria_Piece_Start`

{nl}
<!-- direction: Read from the code). -->
{unit1_name}{font_0}は､ともに帰国した\
<!-- lit: [name₁] returned home together with -->

#### `WorldMap_Agustria_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: lover [name₁], -->

#### `WorldMap_Agustria_Piece_LayleaLene`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `WorldMap_Agustria_Piece_DiarmuidTristan`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}騎士{unit1_name}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristanLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Knight [name₁] -->

#### `WorldMap_Agustria_Piece_DiarmuidTristanLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: that one's lover, [name₁] -->

#### `WorldMap_Agustria_Piece_NannaJeanne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `WorldMap_Agustria_Piece_End`

{font_0}などとともに､
統一アグストリアの再建に力を尽くす｡\
<!-- lit: together with the likes of them, he exerts his strength on rebuilding a unified Augustria. -->

#### `WorldMap_Agustria_NoInheritors`

<!-- direction: No portrait or highlight. No pieces are called from this script. -->
{font_0}ゆえに､解放軍の勝利は
アグストリア国民を歓喜させ
セリス王の統治下に入ることを
自ら望んだ｡
彼らの心にはかつて征服者として
君臨しながらも､
自分たちに優しく接してくれた
シグルド公子の思い出があった｡
その子であるセリスにならば
自分たちの国を託しても良いと
かんがえたのである｡
やがて人々の願いは実現する｡
アグストリアは
グランベル連合王国の一国家として､
聖王セリスのもとで
おだやかな時代を迎えることとなる｡
<!-- lit: Therefore the Liberation Army's victory made the citizens of Augustria rejoice, and they themselves wished to come under King Seliph's rule. In their hearts was the memory of Prince Sigurd, who, though he had reigned as a conqueror, had dealt with them kindly. If it were Seliph, his child, they thought it would be good to entrust their own country to him. Before long the people's wish is realized. Augustria, as a state of the United Kingdom of Grannvale, under the Holy King Seliph, will come to meet a calm era. -->

### 14d. Verdane (ヴェルダン)

#### `WorldMapVerdane`

{font_0}ヴェルダン王国は
{wm_highlight WMH_Verdane}帝国の圧政下においても､
ほとんどかえりみられる事なく
打ち捨てられていたという｡
{wm_clear_highlight}各部族は争いをくり返し
治安はみだれ､
盗賊団があばれ回っていた｡
<!-- lit: The Kingdom of Verdane, even under the Empire's oppression, is said to have been almost never looked after, left cast aside. Each tribe repeated its strife, public order was disturbed, and bands of bandits were rampaging. -->
<!-- direction: After the Inherited/NoInheritors text. -->
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}森と湖の国ヴェルダン
その美しい緑はシグルドのいのり､
そのすきとおった水は
ディアドラの涙だと
この国の人達は信じている･･･｡
<!-- lit: Verdane, land of forest and lakes: its beautiful green is Sigurd's prayer, its transparent water is Deirdre's tears, the people of this country believe. -->
{scroll}

#### `WorldMap_Verdane_Inherited`

{font_0}そんな中で､
英雄ジャムカ王子の血を引く
<!-- lit: Amid all that, [name₁], who carries the blood of the hero Prince Jamke, -->
<!-- direction: The rest of the script after the pieces. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler}{font_0}の帰国は､
人々を勇気づけ､多くの若者たちが
{unit1_name}のもとに集った｡
ヴェルダンの統一戦争は
１年を待たずして終結し､
{unit1_name}は王位についた｡
{unit1_name}はグランベル､
アグストリアの協力を得て国を復興し､
祖父バトゥが作り上げた
ヴェルダンを再び取り戻したのである｡
<!-- lit: ...'s return gave the people courage, and many young people gathered to [name₁]. Verdane's war of unification ended without waiting one year, and [name₁] took the throne. [name₁], gaining the cooperation of Grannvale and Augustria, restored the country and took back again the Verdane that his/her grandfather Batu built up. -->

#### `WorldMap_Verdane_Piece_JamkeSonLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: and his lover, [name₁], -->

#### `WorldMap_Verdane_NoInheritors`

<!-- direction: No portrait or highlight. -->
聖戦の後､セリスは一軍を率いて遠征し
この国の治安を回復した｡
人々は､セリスが
ディアドラの子と知って歓喜した｡
ディアドラは
ヴェルダンの民にとって伝説の人､
いまや聖女と言われていた｡
ヴェルダンの民は
セリスの直接統治を願った｡
セリスも母が生まれ育ったこの国に
深い愛着を持っていた｡
ヴェルダンはグランベルに統合され､
以後､王国領ヴェルダンと呼ばれた｡
<!-- lit: After the Holy War Seliph led an army on an expedition and restored order in this country. The people rejoiced on learning that Seliph was Deirdre's child. Deirdre was for the Verdane people a person of legend, and was now called a holy woman. The Verdane people wished for Seliph's direct rule. Seliph too had a deep attachment to this country where his mother was born and raised. Verdane was merged into Grannvale, and thereafter was called the Royal Domain of Verdane. -->

### 14e. Silesse (シレジア)

#### `WorldMap_Silesse_Inherited`

長らく帝国の支配下にあったシレジアでは､
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}帰国した{unit1_name}が王位につき､
荒れ果てた国土の復興に力を注いでいた｡
<!-- lit: In Silesse, which had long been under the Empire's rule, [name₁], who had returned home, took the throne and was pouring effort into the restoration of the ruined land. -->
<!-- direction: The close of the script, after the pieces. -->
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHermina}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}美しい大地と､平和を愛する人々｡
レヴィンがその命をかけて守ろうとした
シレジア王国は､ここにようやく､
完成されようとしていた｡
<!-- lit: A beautiful land and a people who love peace. The Kingdom of Silesse, which Lewyn tried to protect by staking his life, was here at last about to be completed. -->

- `WorldMap_Silesse_Piece_Start`: {font_0}そのかたわらには､
<!-- lit: At his side, -->

#### `WorldMap_Silesse_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: that lover, [name₁], -->

#### `WorldMap_Silesse_Piece_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}王女{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Princess [name₁], -->

#### `WorldMap_Silesse_Piece_CedHawk`

{nl}
<!-- direction: Fades out both. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}風の魔道士{unit1_name}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawkLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: The wind mage [name₁] -->

#### `WorldMap_Silesse_Piece_CedHawkLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: that one's lover [name₁] -->

#### `WorldMap_Silesse_Piece_FeeHermina`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}天馬騎士{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: The Pegasus Knight [name₁], -->

#### `WorldMap_Silesse_Piece_End`

{font_0}たちの､
希望に満ちた笑顔があった｡
<!-- lit: there were smiling faces of them and the others, full of hope. -->

#### `WorldMap_Silesse_NoInheritors`

<!-- direction: No portrait. -->
長らく帝国の支配下にあったシレジアでは
{wm_highlight WMH_Silesse}住民による蜂起が相次ぎ､
聖戦の勝利の後
ようやく王国全土が解放された｡
だが､すでに王位を継ぐ者はなく､
人々はセリス王に
グランベルへの統合を願い出た｡
美しい大地と､平和を愛する人々｡
セリスは､父が愛したシレジアを愛し､
荒れ果てた国土の復興に全力をつくした｡
{wm_clear_highlight}{pause 10}{font_0}それは､
父と運命を共にしたレヴィン王子と､
そして､彼の遺志を継ぐべく､
この世界へとどまった
異国の戦士､フォルセティへの､
せめてものつぐないであったのだろうか
<!-- lit: In Silesse, long under the Empire's rule, uprisings by the residents followed one after another, and after the Holy War's victory the whole kingdom was at last liberated. But there was already no one to inherit the throne, and the people petitioned King Seliph for merger with Grannvale. A beautiful land and a people who love peace. Seliph loved the Silesse his father loved, and exerted all his strength on the restoration of the ruined land. Was that, perhaps, the least of amends toward Prince Lewyn, who shared his father's fate, and toward Forseti, a warrior from a foreign land who stayed in this world to carry on Lewyn's will? -->

### 14f. Grannvale (グランベル)

#### `WorldMap_Grannvale_Piece_Start`

<!-- direction: The opening of the list. -->
{font_0}そしてグランベルには{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
<!-- lit: And in Grannvale -->
{font_0}が､それぞれ戻り
<!-- lit: ...each returned, -->

#### `WorldMap_Grannvale_Piece_Velthomer_Ruler`

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヴェルトマーに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Velthomer, [name₁] -->

#### `WorldMap_Grannvale_Piece_Velthomer_AzelSonLover`

{nl}
<!-- direction: This formula is the same in every "…RulersLover" piece below. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Velthomer_AzelChildren`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `WorldMap_Grannvale_Piece_Frisia_Ruler`

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}フリージに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Frisia, [name₁] -->

#### `WorldMap_Grannvale_Piece_Frisia_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Frisia_RulersSister`

{nl}
<!-- direction: Arthur's sister (Tine/Linda). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `WorldMap_Grannvale_Piece_Edda_Ruler`

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}エッダに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Edda, [name₁] -->

#### `WorldMap_Grannvale_Piece_Edda_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Edda_RulersSister`

{nl}
<!-- direction: Claude's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `WorldMap_Grannvale_Piece_Dozel_Ruler`

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ドズルに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Dozel, [name₁] -->

#### `WorldMap_Grannvale_Piece_Dozel_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Dozel_RulersSister`

{nl}
<!-- direction: Lex's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `WorldMap_Grannvale_Piece_Dozel_Iuchar`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハン{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Iuchar -->

#### `WorldMap_Grannvale_Piece_Dozel_IucharLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Dozel_Iucharba`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハルヴァ{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbaLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Iucharba -->

#### `WorldMap_Grannvale_Piece_Dozel_IucharbaLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Yngvi_Ruler`

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ユングヴィに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Yngvi, [name₁] -->

#### `WorldMap_Grannvale_Piece_Yngvi_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Yngvi_RulersSister`

{nl}
<!-- direction: Febal's sister (Patty). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `WorldMap_Grannvale_Piece_Yngvi_Lester`

{nl}
<!-- direction: Name written directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}レスター{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLesterLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Lester -->

#### `WorldMap_Grannvale_Piece_Yngvi_LesterLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMap_Grannvale_Piece_Yngvi_Lana`

{nl}
<!-- direction: Name directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､ラナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then Lana -->

#### `WorldMap_Grannvale_Piece_Chalphy_Oifey`

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}シアルフィに聖騎士オイフェ{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeyLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Chalphy, the Holy Knight Oifey -->

#### `WorldMap_Grannvale_Piece_Chalphy_OifeyLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `WorldMapGrannvale`

<!-- direction: After another the portrait fades in. -->
{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}グランベル王国のバーハラ王朝には､
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}セリス皇子が国民の圧倒的な支持によって
{wm_highlight WMH_Grannvale}国王として正式に迎えられた｡
王となったセリスは国の復興と
{wm_clear_highlight}大陸の平和に力を注ぎ
差別や支配のない､
豊かな世界の実現をめざした｡
<!-- lit: In the Belhalla dynasty of the Kingdom of Grannvale, Prince Seliph was formally welcomed as king by the overwhelming support of the citizens. Seliph, who had become king, poured his strength into the restoration of the country and the peace of the continent, and aimed at the realization of a rich world without discrimination or domination. -->
<!-- direction: The last text of the sequence. -->
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}のちの人は言う
ユグドラルの歴史に聖王ありき
その名はセリス･･･と
<!-- lit: Later people say: in the history of Yggdrasil there was a holy king, and his name was Seliph. -->
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

#### `WorldMap_Grannvale_Piece_PrepareQueen`

{font_0}そして､そのかたわらには､
<!-- lit: And at his side, -->

#### `WorldMap_Grannvale_Piece_SoloQueen`

{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿があった｡
<!-- lit: there was the figure of Queen [name₁], always smiling as if nestling close. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `WorldMap_Grannvale_Piece_QueenAndJulia`

<!-- direction: Both fade out after. -->
{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿と
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}皇女ユリアの姿があった｡
<!-- lit: there was the figure of Queen [name₁], always smiling as if nestling close, and the figure of Princess Julia, who watched over Seliph with a gentle gaze. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `WorldMap_Grannvale_Piece_NoQueenAndJulia`

<!-- direction: Fades out after 40. -->
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}皇女ユリアの姿があった｡
<!-- lit: there was the figure of Princess Julia, who watched over Seliph with a gentle gaze. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

## Unused

#### `WorldMapIsaach`

{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

#### `WorldMapNewThracia`

{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

#### `WorldMapSilesse`

{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

- `WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

- `WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

- `WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

- `WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

- `WorldMap_Verdane_Piece_JamkeSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

- `WorldMap_WaitFrame`: {pause 1}
