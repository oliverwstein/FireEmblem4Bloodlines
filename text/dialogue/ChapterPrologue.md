# Prologue

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map centred on Grannvale. -->

#### `WorldMap1`

<!-- direction: Grannvale lights up as the first line prints. -->
{wm_highlight WMH_Grannvale}{font_0}ユグドラル大陸の中央に位置する大国
グランベルは､十二聖戦士の一人､{wait_press}{pause 40}{scroll}

聖者ヘイムによって建国された｡
<!-- lit: TODO -->
{wm_clear_highlight}{pause 10}‖

<!-- direction: A marker appears on Belhalla. The six duchies are marked. -->
{font_0}この国には
ヘイムの子孫である王家の他に､{wmm [140, 28], WMM_Slot0, WMM_Belhalla}‖

{font_0}やはり聖戦士の血をひく
{wmm [164, 124], WMM_Slot6, WMM_GrannvaleDuchies}{font_0}六つの公爵家があり､‖

広大な領地と軍隊を有する
公国の当主として､‖

王国に従属しつつも独自性を保っていた｡
<!-- lit: TODO -->
{wait_press}{clear_wmm WMM_Slot6}{scroll}

<!-- direction: King Azmur's portrait fades in and fades out. Prince Kurth's fades in on the next line. Chalphy is marked; Lord Byron's portrait fades in with his name. Yngvi is marked; Lord Rhing's portrait fades in. Kurth, Byron and Rhing fade together at the end. -->
王国の政治は
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueAzmur1}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}老いたアズムール王に代わって､{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot2, [152, 28]}才知あふれるクルト王子が取り仕切り､
{wait_press}{clear_wmm WMM_Slot0}{scroll}

{wmm [124, 132], WMM_Slot6, WMM_Chalphy}王子の信任厚い
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot3, [100, 72]}{font_0}シアルフィ家の当主バイロン卿が､{clear_wmm WMM_Slot6}‖

{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{font_0}ユングヴィ家のリング卿とともに､
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueRing}{wm_fade_in_portrait WM_PortraitSlot4, [48, 96]}{font_0}これをたすけていた｡{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}
<!-- lit: TODO -->

<!-- direction: Frisia is marked; Lord Reptor's portrait fades in. Dozel is marked; Lord Lombard's portrait fades in. -->
{wmm [76, 20], WMM_Slot6, WMM_Frisia}宰相の任にあった
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot1, [64, 32]}{font_0}フリージ家のレプトール卿は､{clear_wmm WMM_Slot6}‖

自分の地位がおびやかされることに
危機感をおぼえ､‖

{wmm [116, 52], WMM_Slot6, WMM_Dozel}強欲でしられる
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [132, 56]}{font_0}ドズル家のランゴバルト卿をさそって{clear_wmm WMM_Slot6}‖

反王子勢力を形成｡
<!-- lit: TODO -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

<!-- direction: Velthomer is marked; Arvis's portrait fades in with his name. Edda is marked; Claude's portrait fades in on the second line. -->
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{font_0}ヴェルトマー家の若き当主
{wm_load_portrait WM_PortraitSlot1, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot1, [184, 4]}アルヴィス卿は､{clear_wmm WMM_Slot6}‖

国王を守る近衛軍指揮官の立場から
政治には関与せず､‖

{wmm [190, 100], WMM_Slot6, WMM_Edda}{font_0}エッダ家のクロード神父だけが､一人､
{wm_load_portrait WM_PortraitSlot2, PortraitClaude}{wm_fade_in_portrait WM_PortraitSlot2, [144, 80]}国の危険な状況に不安をおぼえていた｡{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: TODO -->

{font_0}そんなおり､
東方より危急の知らせがとどく｡‖
<!-- lit: TODO -->

<!-- direction: The camera scrolls east to Isaach and the Aed. -->

#### `WorldMap2`

{wmm [114, 120], WMM_Slot0, WMM_RibautToDahna}{pause 60}{font_0}イード砂漠の友好都市ダーナが
東の蛮族イザークによって侵略され､{pause 10}{wait_press}{pause 10}{scroll}

住民が虐殺されたというのである｡
<!-- lit: TODO -->
{pause 10}{wait_press}{pause 10}{clear_wmm WMM_Slot0}{scroll}

<!-- direction: The camera returns to Grannvale. -->

#### `WorldMap3`

蛮族､罰するべしとの声が国中に満ち､
やがて､イザーク討伐の決定が下された｡‖
<!-- lit: TODO -->

<!-- direction: Prince Kurth's portrait fades in on the first line. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}クルト王子は､
年老いた父王アズムールに代わり､‖

国中の諸公を率いて出陣｡
<!-- lit: TODO -->
‖

<!-- direction: Lord Byron's portrait fades in on the third line, with his name. -->
そのかたわらにはつねに､
勇壮な武人として知られる‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot2, [100, 72]}{font_0}バイロン卿の姿があった｡
<!-- lit: TODO -->
‖

<!-- direction: Kurth's and Byron's portraits fade out. -->
{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}遠征軍が出た後のグランベルには
わずかな兵しか残らなかったが､‖
<!-- lit: TODO -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap4`

{pause 30}国境を接する西のアグストリアと
<!-- lit: TODO -->
{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

{pause 20}\

<!-- direction: The camera pans southwest; **Verdane lights up**. -->

#### `WorldMap5`

{pause 30}南西のヴェルダン王国とは
同盟の関係にあり､{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

後顧のうれいはない筈であった｡
<!-- lit: TODO -->
{pause 10}‖

<!-- direction: The camera pans to the Grannvale–Verdane border. -->

#### `WorldMap6`

{font_0}しか⅛しその期待は､
あっけなく裏切られた｡‖
<!-- lit: TODO -->

<!-- direction: A marker arrow is drawn from Evans to Yngvi. Munnir's portrait fades in on the second line, with his name. -->
{wmm [97, 58], WMM_Slot0, WMM_EvansToYngvi}{font_0}ヴェルダン王国の大軍が
{wm_load_portrait WM_PortraitSlot3, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot3, [32, 64]}王子ガンドルフに率いられて､‖

突然､国境を突破し､
ユングヴィ城を包囲したのである｡‖
<!-- lit: TODO -->

<!-- direction: Edain's portrait fades in on the second line. -->
ユングヴィ家の留守をまもっていたのは
{wm_load_portrait WM_PortraitSlot1, PortraitEdain}{wm_fade_in_portrait WM_PortraitSlot1, [136, 24]}{font_0}その娘､エーディンただ一人｡‖
<!-- lit: TODO -->

<!-- direction: Sigurd's portrait fades in. -->
父､バイロン卿から国の守りを託され
わずかな部下とともに城に残った{wm_fade_out_portrait WM_PortraitSlot1}‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [180, 6]}{font_0}シアルフィ公国のシグルド公子は､
この知らせに､がくぜんとする｡‖
<!-- lit: TODO -->

エーディン公女とは幼なじみであった｡
<!-- lit: TODO -->
‖

<!-- speaker: Sigurd (voiced by the narration) -->
｢彼女を蛮族の手に
½わたすわけにはいかない｣‖
<!-- lit: TODO -->

シグルド公子は､
すぐさま出陣の決意をした｡‖
<!-- lit: TODO -->

<!-- direction: As the line ends, a marker arrow is drawn from Chalphy to Yngvi. -->
グラン暦　７５７年･･･
こうして運命の扉は開かれた｡{wmm [198, 74], WMM_Slot6, WMM_ChalphyToYngvi}‖
<!-- lit: TODO -->

{font_0}それがやがて
恐ろしい出来事のまえぶれとなる事も､‖

{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}{font_0}この時は誰一人として
知る由もなかったのである｡{pause 40}‖
<!-- lit: TODO -->

## Yngvi Under Siege
<!-- act: Yngvi -->
<!-- trigger: Chapter start -->
<!-- setting: INT. YNGVI CASTLE — THRONE ROOM — UNDER SIEGE -->
<!-- direction: The chapter map fades in on Yngvi. -->

#### `Opening1`

@left Midir
@right Edain
**Midir:** {font_0}エーディン様､敵に城を包囲されました
姫様をお守りすべき我々が､
ふがいないばか⅛りに･･･\
<!-- lit: TODO -->
**Edain:** {pause 16}よいのです､ミデェール
･････皆よく戦ってくれました
私のことは､もういいのです‖‖

今は一人でも多く､生き延びてください
<!-- lit: TODO -->
‖

**Midir:** いいえ､エーディン様
皆､最後まで
姫様をお守りする覚悟です‖‖

命にかえても､お守りいたします\
<!-- lit: TODO -->
**Edain:** {pause 8}ありがとう､ミデェール
･････ごめんなさい
<!-- lit: TODO -->
{wait_press}

## Chalphy: Sigurd Rides Out
<!-- trigger: Chapter start -->
<!-- setting: INT. CHALPHY CASTLE — THRONE ROOM -->
<!-- direction: Back on the map, Midir appears (green) at the gate of Yngvi and more Verdane units load. More Verdane units appear in the northeast. -->

#### `Opening2`

@left Sigurd
@right Naoise
**Sigurd:** {font_0}ユングヴィの城が
ガンドルフ軍に包囲された
このままではエーディンが危ない‖

ノイッシュ､私は彼女を助けに行く
あとのことは頼ん⅛だぞ！
<!-- lit: TODO -->
**Naoise:** {pause 16}待って下さい､シグルド様
まさか一人で行かれるつもりでは？
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
我が軍の主力は
父上と共にイザークへ遠征して
ここに残っている者はわずか⅛しかいない‖

ヴェルダン軍は蛮族とはいえ大軍だ
死ぬことがわかっている戦いに
お前達をまきこめない\
<!-- lit: TODO -->
**Naoise:** {pause 16}バカなことを言わないで下さい
騎士として生まれた以上
戦いで死ぬのはあたりまえ‖‖

主君一人を死なせて
おめおめと生きてはおれません
私たちも共にまいります‖

アレク､おまえも同じかんがえだろ
<!-- lit: TODO -->
‖

@swap right Alec
<!-- direction: Alec's portrait opens on the right. -->
ああ､もちろんだ
しか⅛しユングヴィの城も大事だが
村を助けるのが先じゃないのかな‖

蛮族どもは行く先々の村をおそって
奪い､殺し､焼きつくしているという
‖

手おくれにならないうちに
村々をまわって､守りを固めるように
言わなければならないだろ‖
<!-- lit: TODO -->

**Sigurd:** 確かにそうだ
民を守ることはわれら騎士の義務だ
アレク､よく言ってくれた\
<!-- lit: TODO -->
**Alec:** {pause 16}いや､本当はオイフェの意見なんです
‖‖

さすがは名軍師といわれた
スサール卿の孫､まだ子供なのに
いろんな事に良く気がつきます‖
<!-- lit: TODO -->

**Sigurd:** オイフェが王宮に来ているのか？
オイフェ､いるなら来なさい
<!-- lit: TODO -->
@swap right YoungOifey
<!-- direction: Young Oifey's portrait opens on the right. -->
<!-- speaker: Oifey -->
シグルド様､勝手に来てごめんなさい
でも出撃されるなら､
ぼくも一緒に連れていって下さい‖‖

城で留守番なんていやです
<!-- lit: TODO -->
‖

**Sigurd:** しか⅛し､おまえはまだ子供だ
大丈夫なのか
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}ぼくも､もう十四才になりました
まだ戦うことはできませんが
シグルド様のお世話くらいならできます‖‖

おねがいです
どうか､おそばにおいて下さい
<!-- lit: TODO -->
‖

**Sigurd:** わかったよ､オイフェ
おまえが騎士みならいとして
私のところに来てから､もう二年になる‖

そろそろ戦場を経験するのも
悪くはないだろう
ただ⅛し､戦うのはまだ早い‖

しばらくは私のそばにいて
相談相手になってくれ
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい！　ありがとうございます
<!-- lit: TODO -->
‖‖

@swap right Naoise
<!-- direction: Naoise's portrait reopens on the right. -->
シグルド様､
この城の守りはどうしますか？
‖

誰か一人は守備に上がらないと危険です
もし本拠地であるこの城が
敵に奪われたら､われらは全滅します‖
<!-- lit: TODO -->

@swap left Alec
<!-- direction: Alec opens on the left, opposite Naoise. -->
ノイッシュ､城の守りなら
コイツしかいないぜ！　なっ､アーダン！
<!-- lit: TODO -->
@swap right Arden
<!-- direction: Arden opens on the right. -->
アレクっ､なんで俺なんだよ
<!-- lit: TODO -->
{wait_press}
**Alec:** {scroll_all}
固い､強い､おそい！
三拍子そろってるのは
おまえしかいないだろう\
<!-- lit: TODO -->
**Arden:** {pause 16}固い､強いってのはいいけど
おそいってのは気にいらねぇな
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

@swap left Sigurd
<!-- direction: Sigurd reopens on the left. -->
いや､アーダン､私からも頼む
城の守りを任せられるのはおまえだけだ
<!-- lit: TODO -->
**Arden:** {pause 16}はぁ､わか⅛りました
そんなら､取りあえず守備に上がります
でもたまには私も出陣させて下さいよ{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
よし､それでは行こう
とりあえず村を助ける
そしてユングヴィへ！{wait_press}
<!-- lit: TODO -->

## Munnir Takes Yngvi
<!-- trigger: Turn 1, Verdane phase; once -->

### Outside the Walls
<!-- setting: EXT. YNGVI CASTLE — MAP -->

#### `MunnirAttackCastle`

@right Munnir
{font_0}てめえら､こんなちっぽけな城に
いつまでかかってやがるんでぇ
しゃあねえな･････おれがやってやる{wait_press}
<!-- lit: TODO -->

### Battle Munnir-Midir: The Duel at the Gate
<!-- trigger: Combat: Munnir vs Midir -->

#### `MunnirMidirBattleQuote`

@right Munnir
<!-- speaker: Munnir (pre-battle) -->
{font_0}ふふふ･････あんちゃんよぉ
一人でよくがんばったな
だがそれもこれまでだ､{pause 16}くらえ！{wait_press}
<!-- lit: TODO -->

#### `MidirCutsceneDeath`

@right Midir
<!-- speaker: Midir (falling) -->
{font_0}くっ･････エーディン様
･････お許し下さい
<!-- lit: TODO -->
{wait_press}

### The Prize
<!-- setting: EXT. YNGVI CASTLE — MAP -->

#### `MunnirEdainCaptured`

@left Edain
@right Munnir
**Edain:** {font_0}ああっ､ミデェール･････
<!-- lit: TODO -->
**Munnir:** {pause 16}おおっ､これは上玉だな
ユングヴィの姫君か･････ふふ････
よし､おれはこの女を連れて国に帰る‖‖
<!-- lit: TODO -->
<!-- direction: Daire's portrait opens on the left. Munnir, still on the right, turns to him. -->

@swap left Daire
**Munnir:** あとのことは､
おまえとゲラルドの二人でなんとか⅛しろ
<!-- lit: TODO -->
‖

**Daire:** へぇ･･･
<!-- lit: TODO -->
**Munnir:** {pause 16}心配するな
弟のキンボイスの軍と一緒に戻る
‖‖

そうすりゃバーハラまで
攻め上ってやるぜ､なんてったって
この国には今､軍隊はいないんだ‖

俺達のしたいほうだいだぜ
<!-- lit: TODO -->
‖

**Daire:** へい､わか⅛りやした､お任せを！
<!-- lit: TODO -->
{wait_press}

### The March West
#### `MunnirHurryUp`

@left Munnir
@right Edain
**Munnir:** {font_0}てめぇ､グズグズするんじゃねぇ！
さっさと歩くんだ！！
<!-- lit: TODO -->
**Edain:** {pause 16}･････････
<!-- lit: TODO -->
{wait_press}

#### `MunnirLowerBridge`

@left Munnir
@right Cimbaeth
**Munnir:** {font_0}グランベルの連中が入って来ねぇように
橋を落としておけ！
<!-- lit: TODO -->
<!-- speaker: Soldier -->
**Cimbaeth:** {pause 16}へい､わか⅛りました
<!-- lit: TODO -->
{wait_press}

### Evans Castle
#### `MunnirGerrardConversation`

@left Munnir
@right Gerrard
**Munnir:** {font_0}おい､ゲラルド
おれはマーファ城に帰る
この城はおまえに任すからしっか⅛り守れよ\
<!-- lit: TODO -->
**Gerrard:** {pause 16}へい､分か⅛りました
しか⅛しガンドルフ王子､
その女は誰なんです？{wait_press}
<!-- lit: TODO -->
**Munnir:** {scroll_all}
おれの戦利品よ
マーファに連れ帰って妻にする
どうだ､いい女だろう\
<!-- lit: TODO -->
**Gerrard:** {pause 16}へえ､
思わずよだれがでそうになりますぜ
<!-- lit: TODO -->
{wait_press}
**Munnir:** {scroll_all}
ばかめ､ものほしそうな顔をするな
グランベルを占領したら
おまえにも､好きなだけくれてやる‖

それまではがまんしろ
<!-- lit: TODO -->
<!-- direction: Edain's portrait opens on the right. -->
@swap right Edain
あなた達はケダモノ⅛です
･･･神よ､どうかこの者たちに
人間としての心を･･･{wait_press}
<!-- lit: TODO -->
**Munnir:** {scroll_all}
なにをぶつぶつ言ってやがるんでぇ
さあ､行くぜ！　グズグズするな！！
<!-- lit: TODO -->
{wait_press}

### Yngvi Falls
#### `DaireYngviTakeover`

@right Daire
行け､野郎ども！
つぎはシアルフィだ！
ついでに村のお宝もまきあげてこい！{wait_press}
<!-- lit: TODO -->

## Azel and Lex Arrive
<!-- trigger: Turn 2, player phase; once -->
<!-- setting: EXT. NORTHERN ROAD — MAP -->
<!-- direction: Azel and Lex ride in from the top of the map. -->

#### `LexAzelSpawn`

@left Azel
@right Lex
**Azel:** {font_0}レックス､なんとか間にあったようだね
<!-- lit: TODO -->
**Lex:** {pause 16}ああ､シグルド公子も
ヴェルダンの大軍を相手に
苦戦しているようだな‖‖

俺達が行けばきっと喜ぶだろう
しか⅛しおまえも物好きな奴だ
別に､ほうっておけば良いものを‖
<!-- lit: TODO -->

**Azel:** 我が国の主力部隊はイザークへの遠征で
国にはほとんど残っていない
‖

シグルド公子は
シアルフィに残ったわずかな兵だけで
決死の戦いをしようとしている‖

見捨ててはおけないよ
<!-- lit: TODO -->
**Lex:** {pause 16}ふっ･･･
お前もあいかわらず､すなおじゃねえな
理由はそれだけじゃないだろう{wait_press}
<!-- lit: TODO -->
**Azel:** {scroll_all}
な､なんだよ！
<!-- lit: TODO -->
**Lex:** {pause 16}ユングヴィのエーディン公女が
心配なんだろう､おまえが彼女の事を
好きなのは知ってるぜ{wait_press}
<!-- lit: TODO -->
**Azel:** {scroll_all}
バ､バカを言うな！
<!-- lit: TODO -->
**Lex:** {pause 16}ほら､もう顔が赤くなってる
はは､可愛い奴だ
<!-- lit: TODO -->
{wait_press}
**Azel:** {scroll_all}
レ､レックス！　いい加減にしろよ！
ぼくはもう行くぞ
<!-- lit: TODO -->
**Lex:** {pause 16}ははは､わかったよ､ここはひとつ
俺様の力を見せてやるとするか
<!-- lit: TODO -->
{wait_press}

## Quan, Ethlyn and Finn Arrive
<!-- trigger: Turn 3, player phase; once -->
<!-- setting: EXT. EAST ROAD BY CHALPHY — MAP -->
<!-- direction: Quan, Finn and Ethlyn ride in from the east edge, four frames apart, and halt beside the castle. -->

#### `QuanGroupSpawn`

@left Quan
@right Ethlyn
**Quan:** 間にあったようだな､シグルドは無事か？
<!-- lit: TODO -->
**Ethlyn:** {pause 16}ええ､兄ならきっと大丈夫
でも､兄の側には
魔法を使える者がいないから､‖‖

きっと困っていると思います
私のライブで助けてあげたい･･･
‖

ごめんなさい　キュアン
あなたまで､戦わせて‖

私はレンスター家に嫁いだ身､
もうシアルフィの人間ではないけれど､
黙って見ているのがつらくて･･･‖

兄に代わって､お礼を言います
<!-- lit: TODO -->
‖

**Quan:** 礼など無用だ､エスリン
シグルドは私にとっても､大切な親友
‖

まして､おまえを妻にした今では､
彼は私の義兄でもある
おまえ一人を戦わせはしない\
<!-- lit: TODO -->
**Ethlyn:** {pause 16}ありがとう･･･キュアン
<!-- lit: TODO -->
<!-- direction: Finn's portrait opens on the right. -->
‖‖

@swap right Finn
急ぎましょう､
キュアン様､エスリン様
おそらく､このすぐ先が戦場でしょう{wait_press}
<!-- lit: TODO -->

## Yngvi Retaken
<!-- trigger: Seize: Yngvi -->
<!-- setting: EXT. YNGVI CASTLE GATE -->

#### `YngviSeized`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
若い騎士が倒れています！
<!-- lit: TODO -->
<!-- direction: Midir opens on the left. -->
‖

@swap left Midir
**Sigurd:** ん･････？
あっ､きみはミデェールじゃないか
どうした､しっか⅛りしろ！‖
<!-- lit: TODO -->

**Midir:** ううっ･････あなたは･･･
･････シグルド様
<!-- lit: TODO -->
**Sigurd:** {pause 16}ミデェール､大丈夫か！？
エーディンはどうしたんだ？
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
わか⅛りません､たぶんガンドルフに････
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか･････心配するなミデェール
エーディンは､私が取り返す
きみは安心して体をいやせ{wait_press}
<!-- lit: TODO -->
**Midir:** {scroll_all}
いえ､シグルド様､私も行きます
エーディン様が気がか⅛りで
とても休んでなどおれません！{wait_press}
<!-- lit: TODO -->
<!-- direction: Back on the map, Midir appears at Yngvi as Sigurd's unit. -->

## Gerrard Counterattacks
<!-- act: Evans -->
<!-- trigger: Any turn, Verdane phase; if Yngvi is seized; once -->
<!-- setting: EXT. EVANS CASTLE — MAP -->

#### `EvansSpawn`

@right Gerrard
{font_0}なに､デマジオがしくじっただと！？
ガンドルフ王子に城を任されていながら､
なんの役にも立たねぇ奴だ！‖

くそ､ユン川の橋をなおして
もう一度攻め込むぞ！{wait_press}
<!-- lit: TODO -->

## Arvis Arrives
<!-- trigger: Any turn, Arvis phase; if Yngvi is seized; once -->
<!-- setting: EXT. NORTHERN ROAD — MAP -->
<!-- direction: Arvis rides in from the top of the map and halts. -->

#### `ArvisSpawn`

@right Arvis
<!-- speaker: Arvis (to himself) -->
国王陛下から
様子を見てくるように言われたが
蛮族相手に､こうも手こずるとはな‖

シグルド･･･
貴様もしょせんはそのていどの男か･･･
<!-- lit: TODO -->
{wait_press}

## Arvis and Sigurd
<!-- trigger: Talk: Sigurd ↔ Arvis -->
<!-- setting: EXT. FIELD — MAP -->

### If Azel Lives
<!-- trigger: Talk: Sigurd ↔ Arvis; if Azel is alive -->

#### `ArvisSigurdTalkAzelAlive`

@left Arvis
@right Sigurd
**Arvis:** {font_0}シグルド公子､久しぶりだな
<!-- lit: TODO -->
**Sigurd:** {pause 16}アルヴィス卿！？　どうしてあなたが･･･
<!-- lit: TODO -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､
これは陛下からくだされたものだ
受け取ってくれ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: TODO -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが君の軍に
加わっているときいたが本当なのか\
<!-- lit: TODO -->
**Sigurd:** {pause 16}すみません､黙って来たようでしたが
追い返せなかった
‖‖

できればしばらく
わが軍にいてほしいのですが
<!-- lit: TODO -->
‖

**Arvis:** そうか･･･いや､無事ならいいんだ
アゼルは母親こそちがうが
私にとって､たった一人の大事な弟‖

できれば側にいてほしいが､
やむをえぬだろう･･･
‖

シグルド､アゼルの事をたのむ
いろいろと教えてやってくれ
<!-- lit: TODO -->
**Sigurd:** {pause 16}お任せ下さい
この戦いが終われば私からも
戻るように説得してみます{wait_press}
<!-- lit: TODO -->
**Arvis:** {scroll_all}
それをきいて安心した
では私は王都バーハラにもどる
陛下をお守りせねばならぬからな‖

シグルド､あとは頼ん⅛だぞ
<!-- lit: TODO -->
{wait_press}

### If Azel Is Dead
<!-- trigger: Talk: Sigurd ↔ Arvis; if Azel is dead -->

#### `ArvisSigurdTalkAzelDead`

@left Arvis
@right Sigurd
**Arvis:** {font_0}シグルド公子､久しぶりだな
<!-- lit: TODO -->
**Sigurd:** {pause 16}アルヴィス卿！？
････どうしてあなたが･･･
<!-- lit: TODO -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､これは陛下がくだされたものだ
受け取ってくれ
<!-- lit: TODO -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: TODO -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが､きみの軍に
加わっているときいたが無事でいるか\
<!-- lit: TODO -->
**Sigurd:** {pause 16}それが･･･アゼルは･･･
<!-- lit: TODO -->
{wait_press}
**Arvis:** {scroll_all}
戦死したということか
<!-- lit: TODO -->
**Sigurd:** {pause 16}すみません
私の力が足りないばか⅛りに･･･
<!-- lit: TODO -->
{wait_press}
**Arvis:** {scroll_all}
アゼル･･･ばかな弟だ･･･
<!-- lit: TODO -->
{wait_press}

## Evans Taken: the Ending
<!-- trigger: Seize: Evans -->

### Not Here
#### `Ending1`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
城内くまなく探したのですが
エーディン様の姿は見あたりません\
<!-- lit: TODO -->
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
<!-- lit: TODO -->
{wait_press}
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
<!-- lit: TODO -->
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}
<!-- lit: TODO -->

### The King's Envoy
<!-- direction: The camera moves to Evans and fades in. Two green riders, the envoy's party, ride in from the north while the camera follows. -->

#### `Ending2`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
バーハラから国王の使者がこられました
<!-- lit: TODO -->
<!-- direction: The old envoy opens on the left. -->
{wait_press}{clear}

@swap left OldEmissary
<!-- speaker: Envoy -->
シグルド殿､
このたびの戦い見事でありました
‖

国王もいたく喜ばれ
そなたに王国聖騎士の称号を下された
<!-- lit: TODO -->
**Sigurd:** {pause 16}身にあまる光栄､
陛下へのさらなる忠誠をちかいます
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
それと､これは重要なことですが､
城を敵に奪われてはなりません
最後まで城が残っていれば､‖

あなた達は軍用金を得られますが､
敵によって破壊されるごとに､
その額は少なくなってしまいます‖

今後の戦いにおいても､
どうかお気をつけ下さい
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Ethlyn-Sigurd
<!-- trigger: Talk: Ethlyn → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `EthlynSigurdTalk`

@left Ethlyn
@right Sigurd
**Ethlyn:** 兄上､ご無事でしたか！！
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}エスリンか､久しぶりだな
よくきてくれた
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}ヴェルダンが攻め込んできたときいて
もう心配で心配で･･･でも良かった
お元気そうで\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}エスリンは私がヴェルダンごときに
負けるとでも思ったのか？
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}だってシアルフィには
わずかな兵士しか残っていないと
きいていましたから‖

兄上は昔から
向こう見ずなところがありました
‖

遠征中の父上に代わって
わたしがお助けしなければと思って･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}ふふっ､
おまえは昔からしっか⅛り者だった
‖‖

幼いときに亡くなられた母上に代わって
父上や私の面倒を見てくれた
‖

レンスター王家に嫁いで
少しは女らしくなったかと思ったが
今も少しも変わっていない‖

キュアンも大変だろうな､ははは･･･
<!-- lit: TODO -->
‖

**Ethlyn:** 兄上･･･！
私が口うるさくなったのは
兄上や父上のせいです‖

二人ともだらしないから･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}はは､そうかも知れないな
エスリン･･･おまえには感謝してるんだ
‖‖

今度のことでも
本当にすまないと思ってる
何と礼を言えばよいのか･･･‖
<!-- lit: TODO -->

**Ethlyn:** 兄上･･･
<!-- lit: TODO -->
{wait_press}

### Talk Quan-Sigurd
<!-- trigger: Talk: Quan → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanSigurdTalk`

@left Quan
@right Sigurd
**Quan:** {font_0}シグルド､無事だったか！
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}キュアン王子！　どうしてきみが･･･
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
{font_0}ヴェルダンとの戦いときいて
ほうっておけなくなった
私も協力させてもらいたい\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}しか⅛し､レンスター王国は大丈夫なのか
トラキアがねらっているときいたが？
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
{font_0}そうだ
だからフィンしか連れてこれなかった
私のランスリッターは父上にお任せした\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}そうか･･･すまないキュアン
きみにまで迷惑をかけて
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
何を言うんだシグルド
これは我々の約束だろう
<!-- lit: TODO -->
**Sigurd:** {pause 16}え･･･？
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
少年の頃､我々三人･･･きみと､
ノディオン王国のエルトシャン､
そして私は､‖

王都バーハラの士官学校で
知り合った
‖

そして､たがいにゆめを語りあい､
どんな時でも助け合っていこうと
誓いあったはずだ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうだった･･･
私も忘れてはいない･･･
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
ヴェルダンの蛮族など
われらが協力すれば
すぐにでも追い払えるさ‖

シグルド､忘れるなよ
きみをこんな戦いで失う事など
私はぜったいに許さないぞ{wait_press}
<!-- lit: TODO -->

### Talk Azel-Sigurd
<!-- trigger: Talk: Azel → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `AzelSigurdTalk`

@left Azel
@right Sigurd
**Azel:** {font_0}シグルド公子､ご無事で何よりです
<!-- lit: TODO -->
**Sigurd:** {pause 16}きみはヴェルトマー家のアゼル公子？
どうしてここへ？
<!-- lit: TODO -->
{wait_press}
**Azel:** {scroll_all}
ヴェルダンとの戦いに
少しでもお役に立ちたいと
レックスと共に駆けつけました‖

ぼく達も共に戦うことをお許し下さい
<!-- lit: TODO -->
**Sigurd:** {pause 16}むろん願ってもない事だが､きみの兄上
･･･アルヴィス卿はご承知なのか
<!-- lit: TODO -->
{wait_press}
**Azel:** {scroll_all}
いえ･･･兄は国王側近として
近衛軍の指揮を任されています
‖

ぼくも王都バーハラを離れてはならぬと
きつく言われておりました
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうだろうな､しか⅛しそれでは
後からおしか⅛りを受けるのではないか
<!-- lit: TODO -->
{wait_press}
**Azel:** {scroll_all}
言いにくいことですが
･･･ぼくは兄が恐ろしいのです
あの人の側にいると息がつまりそうで･･･‖

それに･･･できの悪い弟など
あの人にとっても､
足手まといなだけですから･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか･･･いろいろと訳がありそうだね
でも私はきみが来てくれて心強いよ
きみさえよければいつまでもいてほしい{wait_press}
<!-- lit: TODO -->
**Azel:** {scroll_all}
はい！
<!-- lit: TODO -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Azel (alone) -->
**Azel:** {pause 64}やっぱりうわさ通りの人だな
兄とは全然ちがう･･･
<!-- lit: TODO -->
{wait_press}

### Talk Lex-Sigurd
<!-- trigger: Talk: Lex → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `LexSigurdTalk`

@left Lex
@right Sigurd
**Lex:** {font_0}シグルド公子､久しぶりです
<!-- lit: TODO -->
**Sigurd:** {pause 16}レックス！
きみも応援に来てくれたのか
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
アゼルにむりやり連れてこられましてね
まったく､いい迷惑ですよ
<!-- lit: TODO -->
**Sigurd:** {pause 16}はは､相変わらず口の悪い奴だな
でも､お父上のランゴバルト卿は
この事を知っておられるのかい？{wait_press}
<!-- lit: TODO -->
**Lex:** {scroll_all}
まさか､あなたの父上を
目の敵にしてるオヤジが､
‖

シアルフィを助ける事など
許すはずがないでしょう､
俺が勝手に来たんです‖
<!-- lit: TODO -->

ごかいのないように言っときますが
あんたの為じゃないですよ
親友のアゼルが頼むから俺は来たんだ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ふっ､これはてきびしいな
･･･でも感謝するよ､
本当にありがとう{wait_press}
<!-- lit: TODO -->
**Lex:** {scroll_all}
･･･まあ､できるだけの事はしますよ
ヴェルダンの蛮族なんぞに
勝手なまねはさせられませんからね{wait_press}
<!-- lit: TODO -->

## Events

### Sigurd Returns to Chalphy
<!-- trigger: Enters castle: Sigurd at Chalphy -->

#### `SigurdHomeCastle`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､お休みになりましたら
街の人々ともお会いになって下さい
‖

シグルド様の元気なお姿を見れば
街の人々も安心すると思います
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians

### Village 1: The Gold
<!-- trigger: Visit: village 1 -->

#### `Village1`

@right Civilian2
<!-- speaker: Villager -->
{font_0}ああ､これはよくおいで下さいました
これでこの村も救われます
‖

この金は村人達から集めたもの､
わずか⅛ですが戦いのお役に立てて下さい
‖

他の村も助ける事ができれば
きっとあなた達に協力すると思いますよ
<!-- lit: TODO -->
{wait_press}

### Village 2: The Weapon Triangle
<!-- trigger: Visit: village 2 -->

#### `Village2`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}よくききなされ､剣は斧には強く､
斧は槍には強く､槍は剣に強い
‖

この組み合わせを
よく､かんがえて戦いなされよ
‖

そして､もし傷ついたら
教会へいくとよい
少し休むだけでたちまち完治するぞ‖

ただ⅛し､タダというわけにはいかぬ
１Ｈ⅛Ｐにつき､５ゴールド必要じゃ
<!-- lit: TODO -->
{wait_press}

### Village 3: The House of Yngvi
<!-- trigger: Visit: village 3 -->

#### `Village3`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}このユングヴィは､弓にたけた家柄
公爵家の方々は､弓神ウルの子孫じゃ
‖

リング公爵には双子の姉妹と
その下に男の子がいたが､
‖

双子の姉の方は幼いときに
海賊にさらわれて今も行方不明だという
‖

エーディン様の弟君のアンドレイ様は
父君リング公爵とともに遠征中だが
あまりよいうわさはきかんのぉ‖

親子の関係も冷めているらしいぞ･･･
<!-- lit: TODO -->
{wait_press}

### Village 4: The House of Chalphy
<!-- trigger: Visit: village 4 -->

#### `Village4`

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}この地を治めるシアルフィ公爵家は､
代々､剣の使い手として有名なんだよ
‖

なにしろ､
光神バルドの血をひいておられるからね
‖

ヴェルダンの蛮族なんて､バイロン様の
聖剣ティルフィングさえあれば
あっという間にやっつけられるのにねぇ{wait_press}
<!-- lit: TODO -->

### Village (Speed Ring)
<!-- trigger: Visit: village with the Speed Ring -->

#### `VillageSpeedRing`

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}おおっ､やっと助けにきてくれたのかえ
もうだめかとおもっとったぞ
お礼にこのリングをそなたにやろう‖

これはスピードリングと言ってな
身につけるだけですばやさがあがる
不思議なうでわなのじゃ‖

ほれ､つけてごらん､これで敵の攻撃も
当たりにくくなる筈じゃよ
<!-- lit: TODO -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Daire: At Yngvi
<!-- trigger: Combat: anyone vs Daire; once; at Yngvi -->

#### `DaireBattleQuote`

@right Daire
来やがったな､
グランベルの腰抜けどもめ
俺様がまとめて片付けてやる！{wait_press}
<!-- lit: TODO -->

### Battle Gerrard: At Evans
<!-- trigger: Combat: anyone vs Gerrard; once; at Evans -->

#### `GerrardBattleQuote`

@right Gerrard
{font_0}グランベルの犬め､
くたばれ！
<!-- lit: TODO -->
{wait_press}

### Battle Midir-Gerrard: Midir Finds Gerrard
<!-- trigger: Combat: Midir vs Gerrard -->

#### `MidirGerrardBattleQuote`

@left Gerrard
@right Midir
**Gerrard:** {font_0}ま､待て！
飛び道具とはひきょうだぞ！
<!-- lit: TODO -->
**Midir:** {pause 16}{font_0}だまれ！　エーディン様をどこにやった！
早く返せ！！
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Retreat Quan
<!-- trigger: Defeated: Quan -->

#### `DeathQuote/Gen1Player/QuanLeave`

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}キュアン！　しっか⅛りして！！
兄上には悪いけど､
ひとまず国へ帰りましょう\
<!-- lit: TODO -->
**Quan:** {pause 16}すまない･･･エスリン･･･
<!-- lit: TODO -->
{wait_press}

### Retreat Ethlyn
<!-- trigger: Defeated: Ethlyn -->

#### `DeathQuote/Gen1Player/EthlynLeave`

@left Quan
@right Ethlyn
**Quan:** {font_0}エスリン！　大丈夫か！？
シグルドには悪いが､
ひとまず国へ帰ろう\
<!-- lit: TODO -->
**Ethlyn:** {pause 16}え､ええ･･･ごめんなさい････
<!-- lit: TODO -->
{wait_press}

### Death Daire
<!-- trigger: Defeated: Daire -->

#### `DeathQuote/Gen1EnemyNPC/Daire`

@right Daire
<!-- speaker: Daire (dying) -->
{font_0}こんなはずじゃあ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Gerrard
<!-- trigger: Defeated: Gerrard -->

#### `DeathQuote/Gen1EnemyNPC/Gerrard`

@right Gerrard
<!-- speaker: Gerrard (dying) -->
残念だったな･･･
あの女はここにはいねえよ
今頃は､ガンドルフ王子に･･･{pause 200}\
<!-- lit: TODO -->

## Appendix — Unused Scripts
<!-- trigger: Not played -->

### Talk Alec-Ethlyn

#### `UnusedAlecEthlynTalk`

@left Alec
@right Ethlyn
**Alec:** {font_0}エスリン様､
もう戦うのはおやめください
‖

ヴェルダン国内に入れば､
戦いはもっと激しくなります
<!-- lit: TODO -->
**Ethlyn:** {pause 16}まあ､アレクね､なつか⅛しいわ
心配してくれてありがとう
‖‖

私なら大丈夫よ
お父様を心配させるほどの､
おてんばだったんだから‖
<!-- lit: TODO -->

**Alec:** しか⅛し･･･
**Ethlyn:** {pause 16}エーディンとは､
子供の頃からの親友で
私もエーディンのことが心配なの‖‖

つらい思いをしているエーディンを､
一刻も早く助けてあげたいのよ
<!-- lit: TODO -->
‖

**Alec:** ･･･言い出したらゆずらないところは
シグルド様によくにておられる
‖

我々も､せいいっぱい
お守りいたしますが､
無理をなさらないでくださいよ\
<!-- lit: TODO -->
**Ethlyn:** {pause 16}ありがとう､気を付けるわ､アレク
<!-- lit: TODO -->
{wait_press}

### Talk Midir-Azel

#### `UnusedMidirAzelTalk`

@left Midir
@right Azel
**Midir:** {font_0}アゼル様･･･
**Azel:** {pause 16}{font_0}ミデェールか､久しぶりだな
{wait_press}
**Midir:** {scroll_all}
{font_0}エーディン様のことは申し訳ありません
私がついていながらおめおめと･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}いや､きみのせいじゃない
そんなに気にするな
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}しか⅛し､エーディン様は
アゼル様の大事な方なのに･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}それは､きみだって同じだろう
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}えっ！？
**Azel:** {pause 16}{font_0}おたがい辛いよね･･･
でもミデェール､とにかく今は､
力を合わせてエーディンを取り返そう{wait_press}
<!-- lit: TODO -->
**Midir:** {scroll_all}
{font_0}はい､アゼル様･･･
{wait_press}

### Talk Naoise-Alec

#### `UnusedNaoiseAlecTalk`

@left Naoise
@right Alec
**Naoise:** {font_0}この先は､
ヴェルダン領内での戦いになる
気をひきしめておけよ､アレク\
<!-- lit: TODO -->
**Alec:** {pause 16}おいおい､
そう固くなるなよ､ノイッシュ
‖‖

おまえときたら
何をするにもマジメすぎるぜ！
<!-- lit: TODO -->
‖

**Naoise:** 騎士たるもの､
つねに死を覚悟して主君に仕えるべきだ
<!-- lit: TODO -->
**Alec:** {pause 16}おお､言ってくれるな！
‖‖

でもなノイッシュ､シグルド様は､
俺たちが死んで大義を守ることなんて
お望みじゃない‖

シグルド様に忠誠を誓う気なら
どんなときにも絶対に生き延びろよ
<!-- lit: TODO -->
‖

**Naoise:** ･･･おまえに言われなくても
わかっているよ！
‖

人の事を気にしてばか⅛りいて
おまえこそ死ぬなよ､アレク
<!-- lit: TODO -->
{wait_press}

### Talk Quan-Sigurd: The Expanded Ending
<!-- trigger: Not played -->

#### `UnusedQuanSigurdTalkExpanded`

{set_text dialogueChapterPrologueQuanSigurdTalk}{scroll}

<!-- speaker: Quan -->
{font_0}はは､
それにエスリンの願いでもあるしな
‖

私は彼女を愛している
離れることなどできないよ
<!-- lit: TODO -->
<!-- speaker: Sigurd -->
{right}{pause 16}{font_0}ふふっ､それがホンネか
エスリンも幸せなヤツだな
きみほどの男はなかなかいない{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Quan -->
{font_0}からかうなよシグルド
さあ､もう行こう
戦いはこれからだ{wait_press}
<!-- lit: TODO -->

## Unused
<!-- trigger: Not played -->

#### `UnusedEnding1Copy`

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}シグルド様､
城内くまなく探したのですが
エーディン様の姿は見あたりません\
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
{wait_press}
**YoungOifey:** {scroll_all}
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}

#### `WorldMapEmpty`
