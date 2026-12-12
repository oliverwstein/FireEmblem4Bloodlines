# Chapter 5

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: The world-map song plays and the map fades in; the camera pans to the centre of the map. -->

#### `WorldMap`

{font_0}シレジアの内乱をしずめたシグルドを
グランベルの大軍が待ち受けていた｡‖
<!-- lit: TODO -->

<!-- direction: A marker is drawn over Zaxon Castle. Sigurd's portrait fades in and the Zaxon marker clears there. Then a marker for the road Zaxon to Rubeck is drawn. -->
{wmm [108, 12], WMM_Slot6, WMM_ZaxonCh05}{font_0}ザクソン城を制圧したのち
{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [40, 4]}{font_0}シグルド達は休む間もなく､{clear_wmm WMM_Slot6}‖

{wmm [116, 19], WMM_Slot6, WMM_ZaxonToRubeck}{font_0}リューベック城のグランベル軍と
向き合うことになった｡‖
<!-- lit: TODO -->

<!-- direction: Lombard's portrait fades in. -->
軍を率いるのは､父のかたきの一人
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [188, 8]}ランゴバルト卿である｡‖
<!-- lit: TODO -->

父バイロン卿をおとしいれた
ランゴバルトとの戦いは､‖

シグルドにとって父への弔いでもあった｡
{clear_wmm WMM_Slot6}‖
<!-- lit: TODO -->

<!-- direction: Finola is marked; Vaja's portrait fades in as the marker clears. Then Velthomer is marked, and Aida's portrait fades in as that marker clears. -->
{wmm [148, 60], WMM_Slot6, WMM_Finola}砂漠の街フィノーラには､
アルヴィス卿の有能なる部下‖

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueVaja1}{wm_fade_in_portrait WM_PortraitSlot3, [112, 40]}{clear_wmm WMM_Slot6}{font_1}魔道剣士ヴァハが駐留し､
{wmm [92, 124], WMM_Slot6, WMM_VelthomerCh05}{font_0}ヴェルトマーには､‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueAida}{wm_fade_in_portrait WM_PortraitSlot4, [62, 68]}{clear_wmm WMM_Slot6}{font_0}アルヴィスの右腕とまでいわれた
アイーダ将軍が城を守っていた｡‖
<!-- lit: TODO -->

<!-- direction: A marker is drawn over Belhalla at the start. Reptor's portrait fades in and the marker clears. -->
{wmm [60, 148], WMM_Slot6, WMM_BelhallaCh05}{font_0}そして､王都バーハラでは､
‖

老いて病床にあったアズムール王を
アルヴィス卿がたすけ､‖

{wm_load_portrait WM_PortraitSlot5, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot5, [16, 96]}{clear_wmm WMM_Slot6}宰相のレプトール卿が
国の治安にあたっている｡‖
<!-- lit: TODO -->

<!-- direction: A marker for the road from Zaxon to Belhalla is drawn at the start. -->
{wmm [115, 44], WMM_Slot0, WMM_ZaxonToBelhalla}王都バーハラへの道のりは遠く､
討伐隊との戦いはさけられない｡‖

これ以上､世話になったシレジアを
戦いに巻き込むわけにはいかない｡‖
<!-- lit: TODO -->

シグルドたちは最後の戦いを決意した｡
グラン暦　７６０年　早春､‖

{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{font_0}シレジアの山野は
いまだ深い雪におおわれていた｡‖
<!-- lit: TODO -->

## The Opening: Byron's Flight, Rubeck, Zaxon
<!-- act: Finola -->
<!-- trigger: Chapter start -->
<!-- setting: EXT. EASTERN MAP, THEN INT. LUBECK CASTLE — HALL, THEN INT. ZAXON CASTLE — THRONE ROOM -->
<!-- direction: Byron (a green, allied sprite) rides in from by a scripted path (left, up, left, then slowing). The camera returns, the castle name Rubeck is shown in red, and Slade (red) rides in and stops facing up. -->

### Byron Flees
#### `Opening1`

@right DialogueByron
{font_0}ううっ､シグルドよ
･･･私はまだ死ねぬ･･･
‖

おまえにこの聖剣ティルフィングを
わたすまでは･･･
<!-- lit: TODO -->
{wait_press}

### Lombard and Slade
#### `Opening2`

@left DialogueSlade
@right LombardCh05
**Slade:** {font_0}ランゴバルト様､
‖

逃亡中のバイロン卿を発見しましたが
あと一息のところで
逃げられてしまいました‖

どうやら､シレジアに
逃げ込むつもりのようです
<!-- lit: TODO -->
<!-- speaker: Lombard -->
**LombardCh05:** {pause 16}なんだと､ばかめ！
すぐにおいかけんか！！
‖‖

シアルフィの聖騎士団､
グリューンリッターは
我らのだまし討ちで壊滅させたが‖

バイロンが生きていたのでは
なんにもならんではないか！
‖
<!-- lit: TODO -->

**Slade:** はっ､しか⅛し
相当の手傷を負っていますので
そう長くはもたないかと･･･\
<!-- lit: TODO -->
<!-- speaker: Lombard -->
**LombardCh05:** {pause 16}だから貴様は甘いと言うのだ
‖‖

バイロンは最後の力をふりしぼって
聖剣ティルフィングを
息子にわたそうとしている‖

あの剣がシグルドの手にわたれば
後々まで面倒なことになるのが
わからないのか！‖

すぐに出撃しろ､バイロンを殺すのだ！！
‖
<!-- lit: TODO -->

**Slade:** はっ､か⅛しこまりました
{wait_press}
<!-- lit: TODO -->

### Lombard and Andre
#### `Opening3`

@left LombardCh05
@right AndreCh05
<!-- speaker: Lombard -->
**LombardCh05:** {font_0}くそ､ダナンのやつめ
まだ援軍に来られぬのか
‖

精鋭の斧騎士団､
グラオリッターを率いていながら
イザークの反乱一つおさえられぬとは･･･‖

レックスといいダナンといい､
役に立たぬ息子どもめ
<!-- lit: TODO -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ランゴバルト卿､ご心配めさるな
わがバイゲリッターがあるかぎり
反逆者など恐れるものではない{wait_press}
<!-- lit: TODO -->
<!-- speaker: Lombard -->
**LombardCh05:** {scroll_all}
すまぬな､アンドレイ卿
いざというときは力をか⅛してくれ
<!-- lit: TODO -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ふふっ､まかせておけ･･･
{wait_press}
<!-- lit: TODO -->

#### `Opening4`

@right LombardCh05
<!-- direction: Lombard alone on the right. -->
<!-- speaker: Lombard -->
{font_0}くそっ､なまいきな小僧め
父親を殺しておきながら
まったく悪びれたようすもない‖

リング卿もあわれなものよ･･･
<!-- lit: TODO -->
{wait_press}

### Sigurd's Camp
#### `Opening5`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､東の方から騎士が一騎で
こちらへ向かってくるようです
<!-- lit: TODO -->
**Sigurd:** {pause 16}なに？　敵か！？
{wait_press}
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
いえ､リューベックの城から
追撃軍が出たようですから
たぶん味方だと思います\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか､ならば助けなければならないな
･･････いずれにしても
ランゴバルト軍との戦いはさけられない‖‖

よし､敵の前線を一気に撃破する
最初の一戦ですべては決まるぞ！
{wait_press}
<!-- lit: TODO -->

## The Throne Room in Belhalla
<!-- trigger: Turn 1, Belhalla phase; once -->
<!-- setting: INT. BELHALLA — THRONE ROOM -->
<!-- direction: Azmur on the left, Arvis on the right. -->

#### `BelhallaConversation`

@left Azmur1
@right ArvisChPrologue
<!-- direction: Azmur on the left, Arvis on the right. -->
**Azmur1:** {font_0}アルヴィス卿よ､
シグルドの手勢がバーハラに向かって
進撃しているというのは本当なのか\
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はい､しか⅛しご心配にはおよびません
‖‖

すでにランゴバルト卿の軍団が
リューベックに展開しており
反乱軍の討伐も､もはや時間の問題かと‖
<!-- lit: TODO -->

**Azmur1:** だがのぉ､
わしはいまだに信じられぬのじゃ
‖

あのバイロン卿がクルトを暗殺した事も
シグルドが反乱を起こした事ものぉ･･･
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}陛下､まだそのようなことを･･･
バイロン卿が
ユングヴィのリング卿とはかって‖‖

クルト殿下を害したことは
レプトール､ランゴバルトの両公爵が
見とどけているのです‖

彼らは王家のさんだつをねらい､
それを殿下に知られたことで
お命まで奪いました･･･‖

むろんシグルド公子も
反乱にくみしています
‖

それが証拠に､彼は､
敵国のイザークの王子をかくまっている
‖

これは明らかに､
国家に対する反逆です
‖

クルト殿下は､
今では私にとっても義父･･･
‖

愛する妃･･･ディアドラのためにも
私は､逆賊シグルドを
許すわけにはまいりません‖

もしランゴバルト卿が
破れるようなことになれば
‖

わがヴェルトマー家の炎騎士団､
ロートリッターが
彼ら反乱軍を討伐してごらんに入れます‖
<!-- lit: TODO -->

**Azmur1:** そうか･･･そなたがそこまでいうのなら､
やむをえまいのぉ･･･
‖

アルヴィスよ
ディアドラのことを･･･ごほごほ･･･
<!-- lit: TODO -->
@swap right Deirdre
おじいさま！　大丈夫ですか
ご無理をなさってはいけません
もうお休みになってください{wait_press}
<!-- lit: TODO -->
**Azmur1:** {scroll_all}
ああ､ディアドラ･･･
おまえは優しい子じゃのお
‖

老い先短いわしにとって､
おまえが唯一の希望じゃ
‖

クルトがいつ
おまえのような娘を得たのかは知らぬが
‖

おまえが､わがバーハラ王家の
直系であることは
その額のしるしをみれば明らかじゃ‖

いままで､どこでどうして
暮らしておったのか･･･
<!-- lit: TODO -->
**Deirdre:** {pause 16}ごめんなさい､おじいさま･･･
わたし､なにも思い出せないの
‖‖

何一つとして､
わたしには記憶がないのです･･･
‖
<!-- lit: TODO -->

**Azmur1:** ああ､これはすまぬことを･･･
おまえが一番苦しんでおることなのに
<!-- lit: TODO -->
@swap right ArvisChPrologue
<!-- speaker: Arvis -->
姫は･･･わが城下で倒れているのを
発見されたときには､
すでに記憶を失なっておられました‖‖

なまえ以外は
何一つ覚えていなかったのです
‖

はじめは同情心から
面倒をみていたのですが
そのうちに深く愛するようになって･･･‖

まさかクルト殿下の姫君だとは
思いもよらず
恐れ多いことをいたしました‖
<!-- lit: TODO -->

**Azmur1:** おまえが､妻にしたい娘がいるからと
姫を王宮に連れてきたとき､
わしは､わが目をうたがったぞ‖

同族のみが知る直感とでもいおうかのぉ
そして､やはりサークレットの下には
ナーガのしるしがあった‖

アルヴィス卿よ､わかるか
‖

ナーガの聖書を手に取り
その力を解放できるのは
ヘイムの末裔たるわが王家のものだけ‖

そして､そのナーガの力が唯一､
暗黒神⅛ロプトウスに対抗できるのじゃ
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はっ､承知しております
<!-- lit: TODO -->
{wait_press}
**Azmur1:** {scroll_all}
ナーガ神の･･･聖者ヘイムの血を
絶やしてはならぬ
おまえたち二人は､早く子をもうけよ‖

そして､
もしナーガの力を受け継ぐ子ができれば
‖

その子を王子となし､
わしがなきあとのグランベル王とせよ
‖

王子が成人するまでは､アルヴィス卿よ､
そなたが仮の王となり､
王子を正しく導くのじゃ‖

わかったな･･･ごほごほごほ･･･
<!-- lit: TODO -->
{wait_press}

## Byron's Last Words
<!-- trigger: Talk: Sigurd ↔ Byron -->
<!-- setting: EXT. MAP — BYRON REACHES SIGURD -->
<!-- direction: Sigurd on the left, Byron on the right. -->

#### `SigurdByronTalk`

@left Sigurd
@right DialogueByron
**Sigurd:** {font_0}ち･･･父上ではありませんか！　
よかった！　ご無事だったのですね
<!-- lit: TODO -->
**Byron:** {pause 16}シグルド･･･立派になったな
･･･ごほっ､ごほっ･･･
{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
父上！　しっか⅛りなさって下さい！！
<!-- lit: TODO -->
**Byron:** {pause 16}いや､わしはもうだめだ
シグルド､良くきけ
クルト殿下はランゴバルトに殺された‖‖

裏であやつっているのはレプトールだ
陛下にこの事をお伝えしてくれ
‖

わしは･･･死はいとわぬが､
反逆者の汚名をきたままでは
死に切れぬ･･･‖
<!-- lit: TODO -->

**Sigurd:** やはりそうだったのですね･･･
わか⅛りました､父上！
私が必ず､父上の汚名をはらします‖

どうかご安心下さい
<!-- lit: TODO -->
**Byron:** {pause 16}すまぬな･･･
わしが油断したばか⅛りに
おまえにも苦労をかける‖‖

シグルド､これを受け取れ
聖剣ティルフィングだ･･･
‖
<!-- lit: TODO -->

**Sigurd:** ティルフィング･･･
しか⅛しこれはまだ父上が･･･
<!-- lit: TODO -->
**Byron:** {pause 16}シグルド､頼ん⅛だぞ
わが無念､はらしてくれ･･･
{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** あっ､父上！　しっか⅛りして下さい！！
父上･･･
<!-- lit: TODO -->
<!-- speaker: Oifey -->
@right YoungOifey
シグルド様･･･
{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
なんてことだ･･･
くっ･･･レプトール､ランゴバルト！
きさまたちだけは絶対に許さない･･･{wait_press}
<!-- lit: TODO -->

## Finola Seized
<!-- trigger: Seize: Finola -->
<!-- setting: INT. PHINORA — HALL, THEN EXT. THE MAP AT THRACIA'S CAMP, THEN EXT. NEAR VELTHOMER — MAP -->
<!-- direction: Aida appears by a scripted move (face down, then left 3, up 1, face up), the camera scrolls, the song starts and plays on the map. -->

### The Elder of Finola
#### `FinolaSeized1`

@right Sigurd
<!-- direction: Sigurd's portrait on the right, alone. -->
{font_0}ようやくフィノーラまで来たか
わが祖国はもうすぐだな
‖

オイフェたちは･･･
セリスは元気でいるだろうか･･･
‖
<!-- lit: TODO -->

@left CivilianOldMan
<!-- direction: The elder's portrait appears on the left at the start of the box. -->
<!-- speaker: Elder -->
これはシグルドさま
よくおいで下さいました
<!-- lit: TODO -->
**Sigurd:** {pause 16}ああ､この街の長老ですね
こんなオアシスの街まで
戦争に巻き込んで申し訳ありません{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､しかたのないことじゃ･･･
さきほどまでは砂漠の南でも
戦争があったときく‖

ぶっそうな世の中になったものじゃ
<!-- lit: TODO -->
**Sigurd:** {pause 16}南でも戦争が･･･それはいったい？
{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
きくところによると､
レンスターの槍騎士軍団が北上する途中
{wait_press}{play_sfx2b $E1}{pause 10}{scroll}

{pause 10}トラキアの竜騎士団におそわれて
全滅したそうじゃ
{pause 20}{play_song $5D}\
<!-- lit: TODO -->
**Sigurd:** {pause 20}え！？　それは本当ですか！！
{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､レンスター軍には
若い娘もおったようで
可哀想なことじゃとみな話しておる\
<!-- lit: TODO -->
**Sigurd:** {pause 16}それは･･･エスリン･･･
キュアン､許せ･･･許してくれ･･･
{wait_press}
<!-- lit: TODO -->

### Travant and Magon
<!-- trigger: Seize: Finola, unless already played; or when Quan is defeated after Ethlyn; once -->

#### `QuanAndEthlynDead`

@left TravantCh05
@right Magon
<!-- speaker: Travant -->
**TravantCh05:** {font_0}キュアンめ､死んだか･･･
よし､マゴーネ､
貴様は部下を率いてシグルド軍をおそえ‖

ヤツらの首には高い賞金がかかっている
一人も討ちもらすなよ
<!-- lit: TODO -->
**Magon:** {pause 16}はっ､ところであの子供はどうします？
ひどく泣きさけぶもので､
みな手を焼いております‖‖

ひと思いに殺しますか？
‖

<!-- lit: TODO -->
<!-- speaker: Travant -->
**TravantCh05:** それにはおよばん､わしによこせ
わしがゲイボルグの槍と共に､
トラキアへ連れて帰る\
<!-- lit: TODO -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: TODO -->
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: TODO -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
<!-- lit: TODO -->
{wait_press}
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
うむっ､たのん⅛だぞ！
<!-- lit: TODO -->
{wait_press}

### Aida and Reptor
#### `FinolaSeized2`

@left DialogueAida
@right ReptorCh05
**Aida:** {font_0}レプトール卿､手はずどおり頼みますよ
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}わかっておる､しか⅛しアルヴィスは
本当に出撃するのだろうな
‖‖

われらだけを
犠牲にするつもりではあるまいな
<!-- lit: TODO -->
‖

**Aida:** アルヴィス様はすでに
出撃の手はずをととのえておられます
どうか､ご安心下さい\
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか､ならばよいのだが
<!-- lit: TODO -->
{wait_press}
**Aida:** {scroll_all}
では､私はヴェルトマー城の守備を
おおせつかっておりますので
これにて失礼いたします{wait_press}
<!-- lit: TODO -->

#### `FinolaSeized3`

@right DialogueAida
<!-- direction: Aida alone on the right. -->
{font_0}ふふふ･･･なにも知らずに､
･････あわれな男･･･
<!-- lit: TODO -->
{wait_press}

#### `FinolaSeized4`

@right ReptorCh05
<!-- direction: Reptor alone on the right, on the map. -->
<!-- speaker: Reptor -->
{font_0}よし､アルヴィスの救援がくるまで
もちこたえろ
‖

敵が十分に近づくまで､
動いてはならぬぞ
<!-- lit: TODO -->
{wait_press}

## Andre Charges
<!-- act: Rubeck -->
<!-- trigger: Rubeck phase, any turn; once, if Slade is dead and Andre is alive -->
<!-- setting: EXT. LÜBECK FRONT — MAP -->
<!-- direction: The camera scrolls to Andre and the box opens on the right. -->

#### `AndreCharge`

@right AndreCh05
<!-- direction: Andre on the right. -->
<!-- speaker: Andre -->
{font_0}ゆくぞ！　
わがバイゲリッターの恐ろしさ
ヤツらにとくと見せてやれ！！{wait_press}
<!-- lit: TODO -->

## Rubeck Seized: Oifey and Shannan Take Seliph Away
<!-- trigger: Seize: Rubeck -->
<!-- setting: EXT. LUBECK CASTLE — MAP -->
<!-- direction: After the conversation Oifey and Shannan appear as blue map sprites and walk eight tiles to the right (off the scene), Oifey first and Shannan. -->

### Seize Rubeck: If Byron Lives
<!-- trigger: Seize: Rubeck; if Byron is alive -->

#### `RubeckSeizedByronDies`

@right DialogueByron
<!-- direction: Byron is the only portrait, on the right. -->
{font_0}な､なんという事だ･･･シグルド！！
あと一歩というところで･･･
･････天は我を見放したか･･･！{wait_press}
<!-- lit: TODO -->

### Seize Rubeck: Sigurd Asks Oifey to Take Seliph
#### `RubeckSeized1`

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､激しい戦いでしたね
<!-- lit: TODO -->
**Sigurd:** {pause 16}うむ､グランベルの正規軍との戦いだ
これからはもっと苦しくなるだろう
‖‖

そこでだ･･･オイフェ
おまえに頼みがある
‖
<!-- lit: TODO -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､なんでしょう？
<!-- lit: TODO -->
**Sigurd:** {pause 16}このリューベックから北東に行けば
イザークの領内に入る
‖‖

イザークはグランベルとの戦いに敗れ
今はランゴバルトの長子､
ダナンが駐留しているときくが､‖

まだ地方までは手はのびていないだろう
だから･･･
‖
<!-- lit: TODO -->

<!-- speaker: Oifey -->
**YoungOifey:** 待って下さい！
まさか私に落ちのびろと！？
それはいやです！‖

私は､さいごまで
シグルド様のおそばにいます！！
<!-- lit: TODO -->
**Sigurd:** {pause 16}オイフェ､
勝手なことをと思うかもしれないが
わかってほしい‖‖

私はセリスを失いたくないのだ
この子はまだ二才にもならない
こんな幼い子を連れて､私は戦えない･･･‖

オイフェ､どうか頼む
セリスを守ってほしい
‖

こんなことを頼めるのは
おまえしかいないのだ･･･
‖
<!-- lit: TODO -->

<!-- speaker: Oifey -->
**YoungOifey:** シグルド様･･･
そうですか･･････わか⅛りました
‖

セリス様は､
私が命に代えてもお守りします
しか⅛し､お約束下さい‖

この戦いが終われば､必ず迎えにくると､
そのお約束がなければ､
私は去るわけにはまいりません\
<!-- lit: TODO -->
**Sigurd:** {pause 16}わかった､約束しよう
必ず迎えに行く
{wait_press}
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
はい･･･そのお言葉を信じております
‖
<!-- lit: TODO -->

@swap left YoungShannan

### Seize Rubeck: Shannan Insists
<!-- direction: They take their speaker from the swapped-in portrait. -->
<!-- speaker: Shannan -->
待ってよ
セリスを守るのは､ぼくの役目だ
ディアドラと約束したんだ‖

ディアドラがいいって言うまでは
オイフェになんかわたさないぞ！
<!-- lit: TODO -->
**Sigurd:** {pause 16}シャナン･･･もういいんだ･･･
‖‖

おまえはディアドラのことを
まだ､悔やんでいるようだが､
もういい､気にするな‖
<!-- lit: TODO -->

<!-- speaker: Shannan -->
**YoungShannan:** いやだ！　セリスはぼくが守る
イザークの民は
グランベルを憎んでるから､‖

オイフェたちが行っても
守ってなんかくれないぞ
‖

ぼくはイザークの王子だ
ぼくならセリスを守れる
ディアドラとの･･･約束だもの･･･‖
<!-- lit: TODO -->

@swap left YoungOifey
<!-- speaker: Oifey -->
シグルド様､私も､
シャナンがいてくれた方が心強いです
‖

シグルド様は幼いシャナンを
巻き込みたくないと
かんがえておられるのでしょうが､‖

彼はもう立派な戦士です
イザークの人々の協力を得るためにも､
シャナンの力は必要だと思います\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか･･･
{wait_press}{left}{scroll_all}

@swap left YoungShannan
**Sigurd:** ･･･すまないな､シャナン
セリスを頼む･･･守ってやってくれ
‖
<!-- lit: TODO -->

<!-- speaker: Shannan -->
**YoungShannan:** うん！　任せておいて
ぼく､もっと強くなって
セリスを守るから‖

そして､ディアドラのこと･･･
セリスに許してもらうから･･･
‖
<!-- lit: TODO -->

@swap left YoungOifey
<!-- speaker: Oifey -->
では､シグルド様､私たちは行きます
どうか､ご無事で､
‖

勝利の日が
一日も早く来ることをいのっています
<!-- lit: TODO -->
**Sigurd:** {pause 16}うむ､オイフェも元気でな
{wait_press}
<!-- lit: TODO -->
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
はい！
<!-- lit: TODO -->
{wait_press}

### Seize Rubeck: After They Leave
#### `RubeckSeized2`

@right Sigurd
<!-- direction: Sigurd alone on the right. -->
{font_0}セリス､父を許せよ･･･
どうか･･･立派に育ってくれ･･･
<!-- lit: TODO -->
{wait_press}

## Finola Spawn: Arvis, Reptor and Manfroy
<!-- act: The Ambush -->
<!-- trigger: Finola phase, any turn; after Rubeck is seized; once -->
<!-- setting: INT. HALLWAY (DIALOGUE_BG_HALLWAY) -->
<!-- direction: After the dialogue the Finola units appear red at the castle and, and are deployed. -->

### Arvis, Reptor and Manfroy
#### `FinolaSpawn1`

@left ArvisChPrologue
@right ReptorCh05
<!-- direction: Arvis on the left, Reptor on the right. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}ランゴバルト卿が死んだか･･･
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}ど､どうするのだ！　アルヴィス！
‖‖

シグルドなど
たいしたことはないと言ったのは
貴公ではないか‖

だからランゴバルトもわしも
兵力の大半を息子達にまかせて
地方の討伐に向かわせた‖

これでは約束がちがうではないか！
‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** レプトール卿､
そうあわてることもあるまい
‖

わがヴェルトマーの手勢を
すでにイード砂漠の守りにつかせてある
‖

それに､トラキアの傭兵軍団も
まもなく到着するころだ
敵がつかれた頃を見計らって‖

公爵と私の軍団が攻撃をしかければ
シグルドの反乱軍など､
たやすく撃破できる\
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}アルヴィス､約束は守れよ
貴公がアズムールなき後の
グランベル王となるのはかまわぬ‖‖

しか⅛し我らもまた･･･
‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** わかっている
この戦いが終われば貴殿のフリージ家は
アグストリアの王家となり､‖

ランゴバルト卿のドズル家は
イザークの王家となる
約束はきっと守る､心配するな\
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか･･･わかった
ならばわしも､全力で戦おう･･･
<!-- lit: TODO -->
{wait_press}{play_sfx2b $E0}{scroll_all}

@swap right PortraitDialogueManfroy
{play_song $7A}くくくっ･･･アルヴィス卿よ
計画は着々と進んでおりますな
‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** マンフロイか･･･
何度も言ったが貴様たちは表に出るなよ
‖

私が実権を得るまでは､
ロプト教団の影は見せてはならぬ
<!-- lit: TODO -->
**Manfroy:** {pause 16}わかっております
レプトールやランゴバルトが
いくら欲のふかい男であっても､‖‖

我らの存在だけは
許しはしないでしょうな
‖

ヤツらは利用するだけ利用して
捨てるのがもとよりの計画
あとはヤツらの息子を使えばよいと･･･‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** うむ･･･しか⅛しマンフロイ､
これだけは言っておく
‖

私はロプト帝国を
再建するつもりなど毛頭ない
‖

お前達ロプト教団の存在はみとめるが
世界を暗黒神に委ねたりはしない
忘れるなよ‖

私の血の中にロプト一族の血が
流れていたとしても
‖

それは､人間のために戦った
聖騎士マイラの血なのだ
‖

私は､炎の聖戦士ファラと
聖騎士マイラの血を受け継ぐ者として
‖

この世界を､差別のない､
だれもが住み易いものに変える
‖

シグルドには悪いが､
彼にはそのための犠牲となってもらう
<!-- lit: TODO -->
**Manfroy:** {pause 16}ほほほ･･･
それもまた､ディアドラ殿の為ですかな
アルヴィス卿は恐れておられる‖‖

お妃の記憶がもどることを･･･
‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** 言うな！　マンフロイ！！
私たちは愛し合っている
もはや誰にも､じゃまはさせない！\
<!-- lit: TODO -->
**Manfroy:** {pause 16}くくく･･･
はやくお子をもうけられることですな
‖‖

きっと立派な王になられるでしょう
･･･くくくっ･･･
<!-- lit: TODO -->
{wait_press}

### Vaja at Finola
#### `FinolaSpawn2`

@right Vaja
<!-- direction: Vaja alone on the right, no speaker label and no pause. -->
反逆者どもが来たか
くくくっ･･･近寄れば容赦なく
メティオをお見舞いしてやれ‖

この砂漠をヤツらの墓場にしてやるのだ
<!-- lit: TODO -->
{wait_press}

## Leinster and Thracia Arrive
<!-- setting: EXT. IDO DESERT — MAP -->

### Quan and Ethlyn on the March
<!-- trigger: Any turn, Byron phase, after Rubeck is seized; once -->

#### `LeinsterSpawn`

<!-- direction: Quan on the right. -->
@right Quan
{font_0}みんな､もう少しの辛抱だ
がんばってくれ
‖

シグルド軍はこのイード砂漠を
南下しているときく
‖

我らが北上すれば
砂漠のどこか⅛で合流できるはずだ
‖
<!-- lit: TODO -->

<!-- direction: Ethlyn appears on the left. -->
@left Ethlyn
キュアン､本当にごめんなさいね
‖

父上は病身でありながら
兄上を助けるために兵を出すことを
こころよく承知して下さった‖

でも､大国グランベルを敵にして
レンスター国の将来は
いったいどうなるのかと思うと､‖

とても心配で･･･
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン､レンスターは小国といえども
聖戦士ノヴァの血を引く勇者の家だ
‖‖

これが正義の戦いならば
たとえ滅びようとも悔いはない
心置きなく戦えと父上はおおせだ‖

エスリン､心配するな
私にはこのゲイボルグの槍がある
この槍がある限り､私は負けはしない‖

シグルドをきっと助けてみせる
‖
<!-- lit: TODO -->

**Ethlyn:** はい､そうですね･･･
あなたならきっと･･･
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン､もうそろそろ国へもどれ
このあたりは敵の勢力下にある､
いつ戦いが始まるかも知れない{wait_press}
<!-- lit: TODO -->
**Ethlyn:** {scroll_all}
キュアン･･･
いろいろとかんがえたのだけど
やっぱり､わたしも行くことにしたの‖

兄上にもお会いしたいし､
それに･･･あなたの側をはなれたくない
<!-- lit: TODO -->
**Quan:** {pause 16}それはだめだ！
途中まで見送るだけだと言うから
アルテナを連れての同行を許した‖‖

それでは約束がちがうぞ
アルテナはまだ三才､
今も君のひざの上でねむっているだけだ‖

もし戦いにでもなったらどうする！
‖
<!-- lit: TODO -->

**Ethlyn:** アルテナは､わたしのそばを
片時もはなれないの
‖

この遠征にも
連れてくるつもりはなかったけれど
‖

泣きさけぶアルテナを
おいて来れなかった
‖

でも確かに
あなたが言われるとおりですね
わか⅛りました､私は国へ戻ります\
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン､すまない
きみのきもちはよくわかるが､
国には生まれたばか⅛りのリーフもいる‖‖

子供達には母親が必要だ
国の守りに残したフィンとともに
私の帰りを待っていてくれ‖
<!-- lit: TODO -->

**Ethlyn:** はい､でもあと少しだけ･･･
少しだけでいいから･･･
おそばにいさせてください‖

おねがい､キュアン･･･
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン･･･わかったよ
あと､少しだけなら
{wait_press}
<!-- lit: TODO -->

### Travant
<!-- trigger: Thracia phase, any turn, after Rubeck is seized; once -->

#### `ThraciaSpawn1`

<!-- direction: Travant on the right. -->
<!-- speaker: Travant -->
@right TravantCh05
{font_0}くくくっ･･･キュアンめ
われらが後をつけてるとも知らず
女連れとはのんきなものよ‖

レンスターのランスリッターも
もはやこれまでだな
‖

砂漠に足を取られては､
やつらも満足に戦えまい
‖

よし､行くぞ！
トラキアのゆめは
今や我らが手中にある！{wait_press}
<!-- lit: TODO -->

### The Ambush Is Seen
<!-- trigger: Thracia phase, any turn, after Rubeck is seized; once -->

#### `ThraciaSpawn2`

<!-- direction: Quan on the right. -->
@right Quan
{font_0}なに！？　トラキアの竜騎士団だと！
くっ､しまった！
トラバントに後をつけられたか！‖
<!-- lit: TODO -->

@left Ethlyn
<!-- direction: Ethlyn appears on the left. -->
**Quan:** エスリン！！　逃げろ！
砂漠の中では､我らは戦えない！
‖
<!-- lit: TODO -->

**Ethlyn:** で､でも･･･あなた･･･
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン､ヤツらはハイエナだ
女子供と言えども容赦はない
‖‖

トラキアは以前から
わが国をねらっていた
‖

今回の遠征にも兵力の半分を
フィンに委ねて国に残したのは､
トラキアの動きにそなえての事だった‖

しか⅛しまさか､
我らの後を追ってくるとは
思いもしなかった‖

これは･･･私のあやまりだ
‖
<!-- lit: TODO -->

**Ethlyn:** キュアン､あきらめないで､大丈夫よ
みんなで戦えばなんとかなります
さいごまでがんばりましょう\
<!-- lit: TODO -->
**Quan:** {pause 16}エスリン･･･すまない･･･
{wait_press}
<!-- lit: TODO -->

## Ethlyn Dies
<!-- trigger: Defeated: Ethlyn; once -->
<!-- setting: EXT. MAP — THRACIA'S COMMANDER LEARNS OF ALTENA -->
<!-- direction: Alive branch: Travant alone on the right for. Dead branch: Travant on the left, Magon on the right. -->

### Death Ethlyn: If Quan Lives
<!-- trigger: Defeated: Ethlyn; if Quan is alive -->

#### `EthlynDiedQuanAlive1`

@right TravantCh05
<!-- speaker: Travant -->
{font_0}なに？
敵の女が､子供を連れていただと･･･
キュアンの娘だな･･･これは面白い‖

ヤツに言え､
ゲイボルグを捨てろ､
さもないと娘を殺すとな‖

･･･ふふふっ
あの男のことだ､イヤとは言えまいよ
{wait_press}
<!-- lit: TODO -->

#### `EthlynDiedQuanAlive2`

@right Quan
{font_0}なに！　アルテナが･･･
そうか･･･エスリンは･･･
わかった･･･もはやこれまでだな･･･‖

ゲイボルグは捨てる
だから､娘に手をふれるなと言え！
{wait_press}
<!-- lit: TODO -->

### Death Ethlyn: If Quan Is Dead
<!-- trigger: Defeated: Ethlyn; if Quan is dead -->

#### `EthlynDiedQuanDead`

@left TravantCh05
@right Magon
<!-- speaker: Travant -->
**TravantCh05:** {font_0}なに？　敵の女が､
小さな子供を連れていただと･･･
キュアンの娘だな･･･これは面白い‖

わしによこせ
わしがゲイボルグの槍とともに､
トラキアへ連れて帰る\
<!-- lit: TODO -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: TODO -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: TODO -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
{wait_press}
<!-- lit: TODO -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
うむっ､たのん⅛だぞ！
{wait_press}
<!-- lit: TODO -->

## Reptor and Aida
<!-- act: Belhalla -->
<!-- setting: EXT. VELTHOMER — MAP -->

### Reptor Orders the Charge
<!-- trigger: Any turn, Frisia phase, once the army nears Velthomer or fights Frisia; before Aida's betrayal -->

#### `ReptorCharge`

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}ようし､今がチャンスだ！
ヴェルトマーの炎魔道士とも協力して
一気に敵を撃破せよ！{wait_press}
<!-- lit: TODO -->

### Aida Turns on Reptor
<!-- trigger: Player phase start, after Reptor's charge -->

#### `AidaBetrayal`

<!-- direction: Aida on the right, on the corridor background. -->
@right DialogueAida
{font_0}よし､手はず通り
レプトールの軍団を攻撃する
‖

皆殺しにするんだ
一人も生か⅛しておくんじゃないよ
{wait_press}
<!-- lit: TODO -->

### Reptor Learns of the Betrayal
<!-- trigger: Frisia phase after the betrayal; if Reptor is alive -->

#### `ReptorBetrayalResponse`

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}なっ､なんだと！
ヴェルトマーが裏切っただと！？
くっ･･･アルヴィスに謀られたか･･･{wait_press}
<!-- lit: TODO -->

## The Ending: Belhalla
<!-- trigger: Talk: Sigurd → Aida; once Reptor is dead -->
<!-- setting: EXT. VELTHOMER — MAP -->
<!-- direction: The screen fades in on Belhalla; the surviving units appear in a column from (twelve of them one by one seven more placed at once). A Velthomer fire mage (guard) and Deirdre walk in from. -->

### Aida's Welcome
#### `Ending1`

@left DialogueAida
@right Sigurd
<!-- direction: Aida on the left, Sigurd on the right. -->
**Aida:** {font_0}これはシグルド様
よくご無事でいらっしゃいました
<!-- lit: TODO -->
**Sigurd:** {pause 16}これはいったいどういうことだ
なぜヴェルトマーが私を助けてくれる？
{wait_press}
<!-- lit: TODO -->
**Aida:** {scroll_all}
シグルド様が無実であることは
アルヴィス様もごぞんじなのです
‖

すべてはレプトール､
ランゴバルト両公爵のはか⅛りごとだと
アルヴィス様はおっしゃっていました‖

ただ､今までは両公爵の勢力も強く､
アルヴィス様も手が出せなかったのです
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうだったのか
･･･それはありがたいことだ
‖‖

これでわが父の汚名も
晴らすことができるのだな
‖
<!-- lit: TODO -->

**Aida:** はい､アルヴィス様は国王陛下と共に､
バーハラでシグルド様が
おいでになるのを待っておられます‖

どうか､
王都バーハラにおいでください
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか､わかった､すぐに行こう
{wait_press}
<!-- lit: TODO -->
**Aida:** {scroll_all}
アルヴィス様はバーハラの全軍をもって
シグルド様をお迎えなされるはず
‖

シグルド様の凱旋式として､
国を挙げての､おいわいとなるでしょう
<!-- lit: TODO -->
**Sigurd:** {pause 16}ありがとう
これでわれらの苦しい戦いも
ようやく終わる‖‖

ともに戦ってくれた部下達にも､
やっと報いることができるのだな
‖
<!-- lit: TODO -->

**Aida:** はい･･･
<!-- lit: TODO -->
{wait_press}

### Arvis at Belhalla
#### `Ending2`

@left ArvisChPrologue
@right Sigurd
<!-- direction: Arvis on the left, Sigurd on the right; song as the scene opens on Belhalla. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}シグルドどの､
晴れての凱旋､めでたいことだ
<!-- lit: TODO -->
**Sigurd:** {pause 16}これはアルヴィス卿､
わざわざお迎えいただきおそれいります
ところで､陛下はどちらに？{wait_press}
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
陛下はおもいご病気で､
もはや身を起こすこともかなわぬ
‖

よって､今では私が
政務のすべてを代行している
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうだったのですか
それはお気の毒なことです
‖‖

私のことでも､陛下にはずいぶん
ご心痛をおかけしました
‖

後ほど王宮にまいり､
おわびをいたします
‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** それにはおよばぬよ
<!-- lit: TODO -->
**Sigurd:** {play_sfx2b $E2}{pause 16}えっ？
{wait_press}{play_song $8D}{pause 16}\
<!-- lit: TODO -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
卿には反逆者としてここで死んでもらう
王に目通りはかなわぬ
<!-- lit: TODO -->
**Sigurd:** {pause 16}な､なんと･･･アルヴィス卿､
それはどういうことです！
{wait_press}
<!-- lit: TODO -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
ふふふ･･･いまごろ気づくとは､
貴公も甘いな
‖

貴公は父親のバイロン卿と共謀して､
王家のさんだつを謀った
その事実になんら変わりはないのだよ‖

私は王女ディアドラの夫として､
貴公を討伐せねばならぬ
シグルドよ､悪く思うなよ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}王女ディアドラ！？
･･････それは･･･
{wait_press}
<!-- lit: TODO -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
そうか､貴公はまだ知らなかったな
めいどのみやげに､
わが妻をしょうかいしておこう‖

ディアドラ､来なさい
{wait_press}
<!-- lit: TODO -->

### Deirdre
#### `Ending3`

@left ArvisChPrologue
@right Deirdre
<!-- direction: Arvis on the left, Deirdre on the right. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}ディアドラ､この男が君の父上を殺した
バイロン卿の息子､シグルドだ
うらみ言の一つでも言ってやれ‖
<!-- lit: TODO -->

@swap left Sigurd
<!-- direction: Deirdre stays on the right. -->
**Deirdre:** この方が･･･シグルド･･･さま･･･
‖
<!-- lit: TODO -->

**Sigurd:** え？　ディアドラ！？･･････まさか･･･
<!-- lit: TODO -->
**Deirdre:** {pause 16}･･････なぜそのように･･･わたしを･･･
{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
ディアドラ､そうだね！　きみなんだね！！
ああっ･･･
<!-- lit: TODO -->
**Deirdre:** {pause 16}わたしを･･･ごぞんじなのですか･････
{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
きみは！　きみは私の･･･
‖
<!-- lit: TODO -->

@swap left ArvisChPrologue
<!-- speaker: Arvis -->
{font_0}もういい
ディアドラ､下がっていなさい
‖

この男は危険だ
反逆者として処罰しなければならない
<!-- lit: TODO -->
**Deirdre:** {pause 16}でも･･･この方は･･･
おねがい､もう少しお話を･･･
{wait_press}
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
だめだ､おい誰か､姫を安全な場所へ！
<!-- lit: TODO -->
**Deirdre:** {pause 16}待って！　アルヴィス様
･･･もう少しだけ･･･
{wait_press}
<!-- lit: TODO -->

### Arvis Gives the Order
<!-- trigger: Ending; if any of Naoise through Brigid is alive, else Sigurd alone -->

#### `Ending4SigurdAndParty`

@left Sigurd
@right ArvisChPrologue
<!-- direction: Sigurd on the left, Arvis on the right. -->
**Sigurd:** {font_0}ま､待て！！　ディアドラ！！
アルヴィス､頼む！
あのひとは､私の･･･\
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドとその一党を捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: TODO -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: TODO -->
{wait_press}

#### `Ending4SigurdAlone`

@left Sigurd
@right ArvisChPrologue
**Sigurd:** {font_0}ま､待て！！　ディアドラ！！
アルヴィス､頼む！
あのひとは､私の･･･\
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドを捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: TODO -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: TODO -->
{wait_press}

## The Memorial
<!-- trigger: The Chapter 5 ending, after Arvis's attack: the fallen and the missing, over the map -->

#### `Epilogue/Memorial88ED92`

{font_0}シレジアの王子､レヴィン
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitLewyn}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDAD`

{font_0}シレジアの天馬騎士､フュリー
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitErinys}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDCC`

旅の踊り子､シルヴィア
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitSilvia}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDE9`

{font_0}エッダの司祭､クロード
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitClaude}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EE03`

{font_0}フリージの公女､ティルテュ
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitTailtiu}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EE1F`

{font_0}ユングヴィの公女､ブリギッド
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitBrigid}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88E9E5`

<!-- direction: Portraits of Quan, Ethlyn, Sigurd (and dynamically any fallen/missing Gen 1 units via ASMC) fade in and out. -->
{font_0}かくして､ひとつの時代は終わった
{nl}
イザークへの遠征に端を発した
グランベルの動乱は
一人の若者を数奇な運命へと導き
そして､いくたの悲しい物語と共に
はかなくも消えた
{play_sfx2b $E7}
{nl}
{play_song $0B}戦い途上において､傷つき倒れた者
{nl}
レンスターの王子､キュアン
{wm_load_portrait $02, PortraitQuan}
{nl}
{wm_fade_out_portrait $02}{font_0}その妻､エスリン
{wm_load_portrait $02, PortraitEthlyn}
{nl}
{wm_fade_out_portrait $02}{asmc rlASMCFirstGenerationEndingFallenNaoise}{asmc rlASMCFirstGenerationEndingFallenAlec}{asmc rlASMCFirstGenerationEndingFallenArden}{asmc rlASMCFirstGenerationEndingFallenLex}{asmc rlASMCFirstGenerationEndingFallenAzel}{asmc rlASMCFirstGenerationEndingFallenAyra}{asmc rlASMCFirstGenerationEndingFallenEdain}{asmc rlASMCFirstGenerationEndingFallenMidir}{asmc rlASMCFirstGenerationEndingFallenJamke}{asmc rlASMCFirstGenerationEndingFallenLachesis}{asmc rlASMCFirstGenerationEndingFallenBeowulf}{asmc rlASMCFirstGenerationEndingFallenChulainn}{asmc rlASMCFirstGenerationEndingFallenDew}{asmc rlASMCFirstGenerationEndingFallenLewyn}{asmc rlASMCFirstGenerationEndingFallenErinys}{asmc rlASMCFirstGenerationEndingFallenSilvia}{asmc rlASMCFirstGenerationEndingFallenClaude}{asmc rlASMCFirstGenerationEndingFallenTailtiu}{asmc rlASMCFirstGenerationEndingFallenBrigid}
{font_0}そしてシアルフィの公子､シグルド
{wm_load_portrait $02, PortraitSigurd}
{nl}
{wm_fade_out_portrait $02}
{asmc rlASMCFirstGenerationEndingMissingHeader}{asmc rlASMCFirstGenerationEndingMissingNaoise}{asmc rlASMCFirstGenerationEndingMissingAlec}{asmc rlASMCFirstGenerationEndingMissingArden}{asmc rlASMCFirstGenerationEndingMissingLex}{asmc rlASMCFirstGenerationEndingMissingAzel}{asmc rlASMCFirstGenerationEndingMissingAyra}{asmc rlASMCFirstGenerationEndingMissingEdain}{asmc rlASMCFirstGenerationEndingMissingMidir}{asmc rlASMCFirstGenerationEndingMissingJamke}{asmc rlASMCFirstGenerationEndingMissingLachesis}{asmc rlASMCFirstGenerationEndingMissingBeowulf}{asmc rlASMCFirstGenerationEndingMissingChulainn}{asmc rlASMCFirstGenerationEndingMissingDew}{asmc rlASMCFirstGenerationEndingMissingLewyn}{asmc rlASMCFirstGenerationEndingMissingErinys}{asmc rlASMCFirstGenerationEndingMissingSilvia}{asmc rlASMCFirstGenerationEndingMissingClaude}{asmc rlASMCFirstGenerationEndingMissingTailtiu}{asmc rlASMCFirstGenerationEndingMissingBrigid}
若者達は､理想を求めて戦った
しかし､そのゆめもかなわぬまま
戦場に散った
{nl}
彼らの戦いが
いったい何であったのか
{nl}
そして､光は････････
<!-- lit: TODO -->
{nl}
{nl}
{pause 100}\

#### `Epilogue/Memorial88EBFD`

{font_0}また､最後まで
シグルドとともにありながら
バーハラでの戦いに敗れて､
生死不明の者
<!-- lit: TODO -->
{nl}

#### `Epilogue/Memorial88EC34`

<!-- direction: Naoise's portrait fades in and out. -->
{font_0}シアルフィの騎士､ノイッシュ
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitNaoise}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC51`

<!-- direction: Alec's portrait fades in and out. -->
{font_0}シアルフィの騎士､アレク
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitAlec}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC6C`

<!-- direction: Arden's portrait fades in and out. -->
{font_0}シアルフィの重騎士､アーダン
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitArden}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC8A`

<!-- direction: Lex's portrait fades in and out. -->
{font_0}ドズルの公子､レックス
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitLex}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECA4`

<!-- direction: Azel's portrait fades in and out. -->
{font_0}ヴェルトマーの公子､アゼル
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitAzel}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECC0`

<!-- direction: Ayra's portrait fades in and out. -->
{font_0}イザークの王女､アイラ
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitAyra}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECDA`

<!-- direction: Edain's portrait fades in and out. -->
{font_0}ユングヴィの公女､エーディン
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitEdain}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECF7`

<!-- direction: Midir's portrait fades in and out. -->
{font_0}ユングヴィの弓騎士､ミデェール
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitMidir}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED16`

<!-- direction: Jamke's portrait fades in and out. -->
{font_0}ヴェルダンの王子､ジャムカ
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitJamke}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED32`

<!-- direction: Lachesis's portrait fades in and out. -->
{font_0}ノディオンの王女､ラケシス
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitLachesis}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED4E`

<!-- direction: Beowulf's portrait fades in and out. -->
自由騎士､ベオウルフ
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitBeowulf}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED68`

<!-- direction: Chulainn's portrait fades in and out. -->
剣闘士､ホリン
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitChulainn}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED7D`

<!-- direction: Dew's portrait fades in and out. -->
盗賊､デュー
<!-- lit: TODO -->
{wm_load_portrait $02, PortraitDew}
{nl}
{wm_fade_out_portrait $02}\

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: EXT. MAP — FIELD CONVERSATIONS -->

### Talk Anyone-Aida
<!-- trigger: Talk: anyone → Aida -->

#### `AnyoneAidaTalk`

@left DialogueAida
{right}{open_box}{load_slot_portrait}\
**Aida:** 話をしているときではありません
レプトールを倒してから､
シグルド様がおいで下さい{wait_press}
<!-- lit: TODO -->

### Talk Edain-Brigid
<!-- trigger: Talk: Edain → Brigid; until Andre dies -->

#### `EdainBrigidTalk`

@left Edain
@right Brigid
**Edain:** {font_0}お姉様､どうかされたのですか？
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}エーディン､アンドレイのことは
あなたもきいたでしょう
{wait_press}
<!-- lit: TODO -->
**Edain:** {scroll_all}
{font_0}はい､父上を手にかけたうえ､
シレジアのマーニャ様まで･･･
‖

アンドレイは
悪魔にみいられたのでしょうか
<!-- lit: TODO -->
**Brigid:** {pause 16}私はアンドレイを殺します
彼にこれ以上罪をおかさせないためにも
しかたのないことです‖‖

エーディンはわかってくれますね
‖
<!-- lit: TODO -->

**Edain:** {font_0}お姉様･･･
<!-- lit: TODO -->
**Brigid:** {pause 16}辛いけどがまんしてね
彼の罪は私たちの罪でもあるの
‖‖

私の手は血に汚れるけれど
エーディンだけにはわかってほしい
‖
<!-- lit: TODO -->

**Edain:** {font_0}はい･･･ブリギッド姉様･･･
{wait_press}
<!-- lit: TODO -->

### Talk Claude-Edain
<!-- trigger: Talk: Claude → Edain; if married; until Reptor dies -->

#### `ClaudeEdainTalk`

@left Claude
@right Edain
**Claude:** {font_0}エーディン､いよいよ最後の戦いですね
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}はい､クロード様･･･
{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
{font_0}これをあなたにわたしておきます
若い兵士たちを助けてあげなさい
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}これは､レスキューの杖ですね
でもどうして･･･
{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
{font_0}これは誰にも話していないことですが
妻であるあなただけには話しておきます
‖

よくききなさい
この戦いは私たちの敗北で終わります
主だったものはすべて死にます\
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}え･･･！？
{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
{font_0}ブラギの塔で神の声をきいたときには
私も信じられませんでした
‖

しか⅛し､これが運命なのです
むろん私も死ぬでしょう
だから､あなたにこの杖を託すのです\
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}そんな･･･ウソです！！
そんなことは信じられません！！
‖‖

どうか･･･
どうかウソだとおっしゃって下さい･･･
‖
<!-- lit: TODO -->

**Claude:** {font_0}エーディン､悲しむことはありません
私たちの死で
すべてが終わるわけではない‖

生あるものが死に､
形あるものが失われるのは仕方のない事､
しか⅛し無になるわけではない‖

より完全なものへと形を変えるのです
死を恐れてはいけない
失うことを恐れてはいけません\
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}でも､クロード様･･･
{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
私は死んだとしても､また生まれます
‖

ほら､すでにあなたの中にも
新しい命が･･･
それが私かもしれないのです‖

だから､エーディンは生きねばなりません
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}そんな･･･クロード様はずるい
わたし一人で生きて行けと言うのですか！
{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
{font_0}エーディン､
私はあなたとめぐりあえて幸せでした
どうか許してくださいね･･･\
<!-- lit: TODO -->
**Edain:** {pause 16}{font_0}クロード様･･･
{wait_press}
<!-- lit: TODO -->

### Talk Dew-Jamke
<!-- trigger: Talk: Dew → Jamke; after Rubeck is seized -->

#### `DewJamkeTalk`

@left Dew
@right Jamke
**Dew:** {font_0}ジャムカ･･･
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}なんだデュー､まだいたのか
もうおまえの出番はないんだよ
はやくどこへでも消えちまいな{wait_press}
<!-- lit: TODO -->
**Dew:** {scroll_all}
{font_0}ジャムカまでそんなことを言うんだね
なんだかみんなおか⅛しいよ
‖

勝利は近いはずなのに
みんなピリピリしてる
どうしてなのさ\
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}あっ､ごめん･･･
そうだな､確かにイライラしてる
どうしてなのかな･･･{wait_press}
<!-- lit: TODO -->
**Dew:** {scroll_all}
{font_0}･･･ジャムカ､
おいらさ､ジャムカのこと好きだよ
‖

いろいろとからかったりしたけど
ごめんね
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}おいおい､急になにを言い出すんだ
デューだっておか⅛しいぞ
{wait_press}
<!-- lit: TODO -->
**Dew:** {scroll_all}
{font_0}いや､ただ､ちょっとね･･･
じゃ､おいら行く､またね
{pause 32}{scroll}
<!-- lit: TODO -->

{close_box}{unload_portrait}
**Jamke:** {font_0}デューも何かを感じてる･･･
{wait_press}
<!-- lit: TODO -->

### Talk Alec-Naoise
<!-- trigger: Talk: Alec → Naoise -->

#### `AlecNaoiseTalk`

@left Alec
@right Naoise
**Alec:** {font_0}ノイッシュ､いよいよだな
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}ああ･･･
{wait_press}
<!-- lit: TODO -->
**Alec:** {scroll_all}
{font_0}いろいろと世話になった
<!-- lit: TODO -->
**Naoise:** {pause 16}俺もな･･･
{wait_press}
<!-- lit: TODO -->
**Alec:** {scroll_all}
{font_0}たのしかったぜ
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}そうだな･･･
{wait_press}
<!-- lit: TODO -->
**Alec:** {scroll_all}
{font_0}じゃあ､元気でな
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}おまえもな･･･
{wait_press}
<!-- lit: TODO -->

### Talk Lex-Azel
<!-- trigger: Talk: Lex → Azel; after Rubeck is seized -->

#### `LexAzelTalk`

@left Lex
@right Azel
**Lex:** {font_0}アゼル､元気ないな､どうした？
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}レックス･･･きみは平気なのか？
{wait_press}
<!-- lit: TODO -->
**Lex:** {scroll_all}
{font_0}ん？　･･･ああ､オヤジのことか･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}うん･･･
{wait_press}
<!-- lit: TODO -->
**Lex:** {scroll_all}
{font_0}そうだな･･･
なんともないと言えばウソになるけど
しかたないよ‖

オヤジは罪もないおおぜいの人を殺した
当然のむくいだと思う･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}レックスは強いな､ボクはだめだよ
兄のことを思うと体がふるえてしまう
{wait_press}
<!-- lit: TODO -->
**Lex:** {scroll_all}
{font_0}アルヴィス卿は不思議な人だ
俺達にはやさしかったし
決して悪人だとは思えないのになぜ･･･\
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}うん･･･
ボクにとっては父親以上の人だった
‖‖

でも､ときどき
人が変わったように恐ろしくなった
だから･･･‖
<!-- lit: TODO -->

**Lex:** {font_0}だからアルヴィス卿のところから
逃げだしてきたんだろ
‖

それでいいのさ､アゼル
おまえにはおまえの生き方がある
あまり気にするな\
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}そうだね･･･
{wait_press}
<!-- lit: TODO -->

### Talk Sigurd-Ayra
<!-- trigger: Talk: Sigurd → Ayra; after Rubeck is seized -->

#### `SigurdAyraTalk`

@left Sigurd
@right Ayra
**Sigurd:** {font_0}アイラ！？　なぜここにいる？
シャナンたちと一緒に
イザークに行けと言ったはずだ\
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}きもちはうれしいが
それでは私の気がすまない
悪いが最後まで残らせてもらう{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{font_0}バカな･･･きみが行かないでどうする
きみはシャナンを守ると誓ったのだろう
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}ああ､死んだ兄に約束したからな･･･
‖‖

だが､シャナンは
もう一人でも立派に生きて行ける
私のつとめは終わった‖
<!-- lit: TODO -->

**Sigurd:** {font_0}しか⅛し･･･
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}イザークには帰る
ただ⅛し､この戦いが終わってからだ
‖‖

そして､シグルドどの･･･
その時はあなたも一緒だ
{wait_press}
<!-- lit: TODO -->

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Azel on the right. -->

#### `TailtiuAzelTalk`

@left Tailtiu
@right Azel
**Tailtiu:** {font_0}アゼル､行かないで！
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}ティルテュ､約束だろ
きみはシレジアに行け
ボクもあとからきっと行く{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}でも･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}きみはフリージ軍とは戦えない
それともティルテュは自分の父親を
本当に殺せると思っているのか！{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}それは･･･できないわ･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}それでいいんだよ
平気で父親を殺せるような人なら
ボクは愛してはいない‖‖

ティルテュ､子供達をたのんだよ
‖
<!-- lit: TODO -->

**Tailtiu:** {font_0}アゼル！！
{wait_press}
<!-- lit: TODO -->

### Talk Tailtiu-Claude
<!-- trigger: Talk: Tailtiu → Claude; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Claude on the right. -->

#### `TailtiuClaudeTalk`

@left Tailtiu
@right Claude
**Tailtiu:** {font_0}クロード様､わたしどうしたらいいの
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}きみはフリージ軍とは戦えないはず
実の父と戦うなんてあんまりです
‖‖

きみはシレジアに行きなさい
あの国で平和にくらすのですよ
‖
<!-- lit: TODO -->

**Tailtiu:** {font_0}でもクロード様は？
<!-- lit: TODO -->
**Claude:** {pause 16}私は最後まで
見とどけなければなりません
それが私のつとめです{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}そんなのひどい！
それじゃ子供達は･･･
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}あなたには苦労をかけますが
どうか､お願いします
{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}クロード様！！
<!-- lit: TODO -->
{wait_press}

### Talk Tailtiu-Lex
<!-- trigger: Talk: Tailtiu → Lex; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Lex on the right. -->

#### `TailtiuLexTalk`

@left Tailtiu
@right Lex
**Tailtiu:** {font_0}レックス､どうしても戦うの？
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}ああ､きみはシレジアへ行け
あの国ならきっと
平和にくらせるはずだ{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}ひどい､一人で行けだなんて･･･
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}フリージ家はきみを連れ戻そうと
必死でさがすだろう
‖‖

でも俺の子は
フリージにもドズルにもわたしたくない
ティルテュ､俺のきもちをわかってくれ！‖
<!-- lit: TODO -->

**Tailtiu:** {font_0}だけど･･･
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}おたがい､
つまらない運命のもとに生まれたけど
‖‖

最後にティルテュとめぐりあえて
幸せだったぜ
短い間だったけど楽しかったよ‖
<!-- lit: TODO -->

**Tailtiu:** {font_0}ああ､レックス･･･
{wait_press}
<!-- lit: TODO -->

### Talk Erinys-Lewyn
<!-- trigger: Talk: Erinys → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Lewyn on the right. -->

#### `ErinysLewynTalk`

@left Erinys
@right Lewyn
**Erinys:** {font_0}レヴィン様､いよいよですね
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}そうだな､
でもフュリー､約束は守れよ
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}ええ､必ず生きてシレジアに帰る､
そうですよね
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}ああ､俺は死なない
だからフュリーもぜったい死ぬな！
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}はい！　約束します
‖

やっと､
幼いときからのゆめがかなったのに
戦争で死ぬなんていやです！‖

わたしは
レヴィン様のお側をはなれません
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}シレジアには母上が待っている
母上は俺よりフュリーの帰りを
たのしみにしているから{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}はい､ラーナ様･･･いえ､おかあさまには
幸せになっていただかなければ･･･
{wait_press}
<!-- lit: TODO -->

### Talk Erinys-Arden
<!-- trigger: Talk: Erinys → Arden; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Arden on the right. -->

#### `ErinysArdenTalk`

@left Erinys
@right Arden
**Erinys:** {font_0}アーダン､大丈夫？
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}もうまいるよ､砂漠はイヤだ！
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}ふふっ､
あなたもペガサスに乗れればいいのにね
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}ああ､あと１００キロくらい軽くなればな
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}アーダン･･･死なないでね
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}もちろんさ
やっとフュリーみたいな可愛い子を
嫁さんにできたのに死んでたまるか！‖‖

この戦いが終わったら
一緒にシレジアへ行こう
二人で小さな店でも持とうぜ‖
<!-- lit: TODO -->

**Erinys:** {font_0}ええ､本当にそうなればいいのにね･･･
{wait_press}
<!-- lit: TODO -->

### Talk Erinys-Naoise
<!-- trigger: Talk: Erinys → Naoise; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Naoise on the right. -->

#### `ErinysNaoiseTalk`

@left Erinys
@right Naoise
**Erinys:** {font_0}ああっ､ノイッシュ､やっと会えた！
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}フュリー､大丈夫か
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}ええ､わたしは大丈夫です
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}そうか･･･よかった
フュリー､無理をしないでくれよ
きみはもう一人じゃないんだから{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}ええ､でもシレジアに残した子供達､
元気でいるか⅛しら､はやく会いたいな
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}そのためにも
早くこの戦争を終わらせよう
{wait_press}
<!-- lit: TODO -->
**Erinys:** {scroll_all}
{font_0}はい､でもノイッシュ
無理をしないでね･･･
{wait_press}
<!-- lit: TODO -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Claude on the right. -->

#### `SilviaClaudeTalk`

@left Silvia
@right Claude
**Silvia:** {font_0}クロード様､大丈夫？
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}はい､私は大丈夫です
シルヴィアこそ､もう行きなさい
軍にいてはだめです{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}でも･･･
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}もうこれ以上､
私のそばにいてはなりません
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}わたしはクロード様を愛しています
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}それは私とて同じ､しか⅛し･･･
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}いやです！
ずっとお側においてください
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}それはできません･･･　
シルヴィア､わかってください･･･
{wait_press}
<!-- lit: TODO -->

### Talk Silvia-Lewyn
<!-- trigger: Talk: Silvia → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Lewyn on the right. -->

#### `SilviaLewynTalk`

@left Silvia
@right Lewyn
**Silvia:** {font_0}ねぇ､レヴィン･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}うん？　どうしたシルヴィア
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}レヴィンさ､あたしのこと好き？
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}なんだよ急に！？
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}ねぇ､どうなのよ
<!-- lit: TODO -->
**Lewyn:** {pause 16}好きだよ､だから一緒になったんだろ
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}そう･･･よかった
‖

あたしもレヴィンのこと､
大好きだからね･･･
ずっと忘れないからね･･･\
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}シルヴィア･･･おまえ･･･
{wait_press}
<!-- lit: TODO -->

### Talk Silvia-Alec
<!-- trigger: Talk: Silvia → Alec; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Alec on the right. -->

#### `SilviaAlecTalk`

@left Silvia
@right Alec
**Silvia:** {font_0}アレク､やっと見つけた
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}シルヴィア？　
おまえ､まだこんなところにいるのか
だめだよ､早く城にもどれ！{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}だってアレクのこと､心配なんだもん
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}いつまでも子供みたいなことを言うなよ
おまえも､もう母親なんだから
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}ひと事みたいに言わないでよ
アレクのせいなんだからね
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}そ､それはさぁ･･･
{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}アレク､帰ってきてね
あなたがいなければ
あたしもリーンも生きてゆけない‖

ねっ､お願いだから
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}シルヴィア･･･わかっている
俺はきっともどるから･･･
{wait_press}
<!-- lit: TODO -->

### Talk Lachesis-Beowulf
<!-- trigger: Talk: Lachesis → Beowulf; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Beowulf on the right. -->

#### `LachesisBeowulfTalk`

@left Lachesis
@right Beowulf
**Lachesis:** {font_0}ベオ⅛ウルフ･･･
<!-- lit: TODO -->
**Beowulf:** {pause 16}{font_0}ラケシス､もし俺になにかあれば
レンスターに行ってくれ
‖‖

レンスターには
フィンと､キュアンの子がいる
俺に代わって彼らを助けてやってくれ‖
<!-- lit: TODO -->

**Lachesis:** {font_0}そんなことを言わないで！
行くときはあなたも一緒です！
<!-- lit: TODO -->
**Beowulf:** {pause 16}{font_0}ラケシス､
おまえにはすまなかったと思ってる
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
{font_0}え？　どうして･･･
<!-- lit: TODO -->
**Beowulf:** {pause 16}{font_0}おまえのきもちは知っていた･･･
<!-- lit: TODO -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}！･･････
<!-- lit: TODO -->
**Beowulf:** {pause 16}{font_0}ラケシス､元気でな
短い間だったが､楽しかったぜ
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
待って！　ベオ⅛ウルフ！！
{wait_press}
<!-- lit: TODO -->

### Talk Lachesis-Naoise
<!-- trigger: Talk: Lachesis → Naoise; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Naoise on the right. -->

#### `LachesisNaoiseTalk`

@left Lachesis
@right Naoise
**Lachesis:** {font_0}ノイッシュ､待って！
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}ラケシス！？　まだいたのか！
きみはレンスターに行けと言ったのに
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
子供達は行かせました
でもわたしは最後まで戦います
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}それでは約束がちがう
‖‖

子供達には母親が必要だ
それに､きみにもしもの事でもあったら
エルトシャンの子供はどうするのだ！‖
<!-- lit: TODO -->

**Lachesis:** {font_0}アレスは･･･
どこにいるのかもわか⅛りません
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}シグルド様は
両親をなくしたアレス王子を
心配しておられた‖‖

きみにとってもアレスは特別なはずだ
‖
<!-- lit: TODO -->

**Lachesis:** {font_0}いえ･･･
もう･･･いいのです･･･
わたしはあなたの妻なのですよ\
<!-- lit: TODO -->
**Naoise:** {pause 16}{font_0}むろんだ､私はきみを愛している
それだけは忘れてくれるなよ
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
{font_0}はい､あなた･･･ごめんなさい
<!-- lit: TODO -->
{wait_press}

### Talk Lachesis-Dew
<!-- trigger: Talk: Lachesis → Dew; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Dew on the right. -->

#### `LachesisDewTalk`

@left Lachesis
@right Dew
**Lachesis:** {font_0}デュー､こんなところでなにをしてるの！
<!-- lit: TODO -->
**Dew:** {pause 16}{font_0}それはないっす
おいらもずいぶん強くなったんだよ
少しは見直してよ{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
{font_0}わかっています
でも､これからの戦いは
今までとはちがう‖

あなたでは無理よ
<!-- lit: TODO -->
**Dew:** {pause 16}{font_0}ラケシスまでそんな事を言うのか
おいら､もう子供じゃないぞ
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
{font_0}ふふっ､子供だなんて思ってないわ
だって･･･
<!-- lit: TODO -->
**Dew:** {pause 16}{font_0}あれれ､ラケシス､赤くなってる
<!-- lit: TODO -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}もうっ､デューったら！
<!-- lit: TODO -->
**Dew:** {pause 16}{font_0}ラケシス､おいら楽しかったよ
やさしくしてくれてありがとう
{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
{font_0}デュー､わたしもよ･･･
<!-- lit: TODO -->
{wait_press}

### Talk Ayra-Lex
<!-- trigger: Talk: Ayra → Lex; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Lex on the right. -->

#### `AyraLexTalk`

@left Ayra
@right Lex
**Ayra:** {font_0}レックス､いよいよ最後だな
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}ああ･･･しか⅛しおまえも強情なヤツだ
どうしてもイザークへは行かないのか
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}なぜだ？　私が女だからか？
もしそうならレックスとて許さない
子供達への責任は二人とも同じはずだ\
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}そうだな･･･すまない
ただ､イザークへ逃れた
子供達のことを思うと･･･{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}だから二人で迎えに行こうと言ってる
むろん､この戦いを終わらせてからだが
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}わかったよアイラ､じゃあ行くか！
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}レックス･･･すまない
私にはこんな生き方しか⅛できない･･･
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}ははは､わかっているさ
だから俺はアイラが好きなんだ
‖‖

どうなるかはわからないが
二人で行けるところまでいこう
‖
<!-- lit: TODO -->

**Ayra:** {font_0}はい･･･
{wait_press}
<!-- lit: TODO -->

### Talk Ayra-Chulainn
<!-- trigger: Talk: Ayra → Chulainn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Chulainn on the right. -->

#### `AyraChulainnTalk`

@left Ayra
@right Chulainn
**Ayra:** {font_0}ホリン､いよいよだな
<!-- lit: TODO -->
**Chulainn:** {pause 16}{font_0}うむ･･･
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
最後に一つだけきいておきたい
いいか？
<!-- lit: TODO -->
**Chulainn:** {pause 16}{font_0}うん？　なんだ
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}ホリンはなぜ私を守ってくれる？
なにか訳があるのだろう
<!-- lit: TODO -->
**Chulainn:** {pause 16}俺はおまえを幼いときから知っている
おまえを守ることが俺のすべてだ
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}え･･･！？
ホリン･･･あなたはまさか･･･
<!-- lit: TODO -->
**Chulainn:** {pause 16}俺はソファラの領主の子､
そして一人の美しい少女に心を奪われた
バカな男さ･･･{wait_press}
<!-- lit: TODO -->

### Talk Ayra-Arden
<!-- trigger: Talk: Ayra → Arden; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Arden on the right. -->

#### `AyraArdenTalk`

@left Ayra
@right Arden
**Ayra:** {font_0}アーダン､大丈夫か
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}ふうっ､つかれたぜ
このよろいは重くてたまらん
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}ふふっ､でも男らしくて私は好きだ
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}おっ､うれしいことを言ってくれる
俺もよ､アイラは女らしくて好きだぜ
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
私が女らしい･･･バカな事を言うな
<!-- lit: TODO -->
**Arden:** {pause 16}俺にはわかるさ
アイラほど可愛いヤツはいないぜ
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}どうしたアーダン､熱でもあるのか
<!-- lit: TODO -->
**Arden:** {pause 16}{font_0}まあ､最後ぐらい俺にも言わせてくれよ
アイラ･･･愛してるぜ
{wait_press}
<!-- lit: TODO -->
**Ayra:** {scroll_all}
{font_0}な､なにを･･･バカね･･･
<!-- lit: TODO -->
{wait_press}

### Talk Brigid-Alec
<!-- trigger: Talk: Brigid → Alec; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Alec on the right. -->

#### `BrigidAlecTalk`

@left Brigid
@right Alec
**Brigid:** {font_0}アレク､バーハラはもうすぐだな
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}ああ､ようやく祖国に帰ってきた
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
私も生まれた国にかえれるのか
ユングヴィ･･･どんなところかな
<!-- lit: TODO -->
**Alec:** {pause 16}美しい国だぜ､美人も多いし
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}アレク､うわきは許さないよ！
<!-- lit: TODO -->
**Alec:** {pause 16}{font_0}ははは､わかってるさ
俺はまだ死にたくないからな
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}そうよ､死んではだめ
あなたには､まだまだ生きて
がんばってもらいます‖

子供達のためにも､
ぜったいに死なせない･･･
<!-- lit: TODO -->
**Alec:** {pause 16}大丈夫さ､俺はツイてる
おまえみたいな美人を
妻にでき⅛たんだから{wait_press}
<!-- lit: TODO -->
**Brigid:** {scroll_all}
{font_0}アレクったら･･･
<!-- lit: TODO -->
{wait_press}

### Talk Brigid-Jamke
<!-- trigger: Talk: Brigid → Jamke; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Jamke on the right. -->

#### `BrigidJamkeTalk`

@left Brigid
@right Jamke
**Brigid:** {font_0}ジャムカ､大丈夫？
つかれてない？
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}ああ､俺は平気だ
きみこそ大丈夫か
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ええ､あなたがいてくれるから･･･
<!-- lit: TODO -->
**Jamke:** {pause 16}本当はブリギッドには戦ってほしくない
やっぱりダメなのか？
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}まだそんな事を言ってるの
ダメよ､ジャムカ
もう後にはひけないわ\
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}そうか･･･
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ジャムカ･･･本当にこれでよかったの？
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}うん？
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
私でよかったの？
本当はエーディンのことが･･･
<!-- lit: TODO -->
**Jamke:** {pause 16}{font_0}ブリギッド！　バカを言うな！！
俺はきみを愛した
その心にいつわりはない！！{wait_press}
<!-- lit: TODO -->
**Brigid:** {scroll_all}
{font_0}ご､ごめんなさい･･･
でも･･･きいてよかった･･･
<!-- lit: TODO -->
{wait_press}

### Talk Brigid-Midir
<!-- trigger: Talk: Brigid → Midir; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Midir on the right. -->

#### `BrigidMidirTalk`

@left Brigid
@right Midir
**Brigid:** {font_0}ミデェール､大丈夫？
<!-- lit: TODO -->
**Midir:** {pause 16}{font_0}ええ､平気です
でもブリギッドは？
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
私なら大丈夫
ミデェールがいてくれるもの
<!-- lit: TODO -->
**Midir:** {pause 16}{font_0}ボクはブリギッドに会えて幸せでした
感謝しています
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}どうしてそんな事を言うの
いやだわミデェール
なんだか別れの言葉みたい\
<!-- lit: TODO -->
**Midir:** {pause 16}{font_0}ごめんなさい
でもこれだけは言っておきたくて･･･
<!-- lit: TODO -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ミデェールは
エーディンが好きだったのでしょ
本当に私でよかったの･･･\
<!-- lit: TODO -->
**Midir:** {pause 16}{font_0}エーディン様は好きでした
でもそれは愛じゃない
ボクが愛したのはあなただけです！{wait_press}
<!-- lit: TODO -->
**Brigid:** {scroll_all}
{font_0}ミデェール､ありがとう･･･
私を最後まで見守ってね･･･
<!-- lit: TODO -->
{wait_press}

## Events

### Arden on the Cliff
<!-- trigger: Reaches: the cliff (Arden); if Arden is married; once -->
<!-- setting: EXT. CLIFF — MAP -->
<!-- direction: Arden on the right. -->

#### `ArdenOnCliff`

@right Arden
{font_0}･･･こんな俺でも結婚して子供もできた
これからは家族の為にもがんばらねば､
まだしばらく死ぬわけにはいかんな･･･‖

ん？　何だこの古びた本は？
なにを書いているのか
ちんぷんかんぷんだぞ･･･‖

ん･･･むむ･･･！
な､なんだこの感じは！
五感がとぎすまされていく･･･{wait_press}
<!-- lit: TODO -->

## Villages and Civilians
<!-- trigger: Visit: villages; any unit, every visit -->
<!-- setting: EXT. SILESSE — MAP -->

### Village 1: West
<!-- trigger: Visit: village 1 -->

#### `Village1`

@right CivilianWoman
<!-- direction: A woman on the right. -->
<!-- speaker: Villager (woman) -->
{font_0}グランベルの大軍がリューベックに
進撃してきたって言うじゃないか
シレジアもこれで終わりなのかねぇ･･･{wait_press}
<!-- lit: TODO -->

### Village 2
<!-- trigger: Visit: village 2 -->

#### `Village2`

@right CivilianYoungMan
<!-- direction: A young man on the right. -->
<!-- speaker: Villager (young Man) -->
俺達のシレジアは､
ずっと平和な国だった
‖

いったい､いつの間に
こんな世の中になったのだろう･･･
<!-- lit: TODO -->
{wait_press}

### Village 3
<!-- trigger: Visit: village 3 -->

#### `Village3`

@right CivilianOldMan
<!-- direction: An old man on the right. -->
<!-- speaker: Villager (old Man) -->
両親の能力は子供に引き継がれる
‖

多くの場合､男の子が父親の力を
女の子が母親の力を
より多く受け継ぐと言われておるがな{wait_press}
<!-- lit: TODO -->

### Village 4
<!-- trigger: Visit: village 4 -->

#### `Village4`

@right CivilianWoman
<!-- direction: A woman on the right. -->
<!-- speaker: Villager (woman) -->
{font_0}ランゴバルトの兵隊は
村々から略奪しほうだい
‖

それでも､わずか⅛ですが
お金を隠しておきました
‖

これは私たちのきもちです
どうか､お持ち下さい
<!-- lit: TODO -->
{wait_press}

### Village 5
<!-- trigger: Visit: village 5 -->

#### `Village5`

@right CivilianYoungWoman
<!-- direction: A young woman on the right. -->
<!-- speaker: Villager (young Woman) -->
{font_0}ノディオン王のエルトシャン様には
亡くなられたお妃様との間に
子供がおられたそうよ‖

なんでもアレス様とかいうおなまえで
まだ三つか四つくらいだって･･･
おかわいそうにねぇ･･･{wait_press}
<!-- lit: TODO -->

### Village 6
<!-- trigger: Visit: village 6 -->

#### `Village6`

@right CivilianYoungMan
<!-- direction: A young man on the right. -->
<!-- speaker: Villager (young Man) -->
{font_0}イザークはグランベルに
征服されてしまったけど､
地方ではまだ戦いが続いてるらしいぜ‖

イザークの民は
シャナン王子が帰ってくるのを
心待ちにしているという話だ{wait_press}
<!-- lit: TODO -->

### Village 7: East
<!-- trigger: Visit: village 7 -->

#### `Village7`

@right Civilian2
<!-- direction: A civilian on the right. -->
<!-- speaker: Villager -->
平和を愛したグランベルは､
いまや完全に失われました
‖

グランベル軍は各国に出兵し
他の国々を滅ぼしています
‖

クルト王子がいらしたら､
こんなことは許されなかった
どうかお願いです‖

一日も早く国にお戻りになり
グランベルを悪い奴らの手から
取り戻して下さい{wait_press}
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. — BATTLE -->

### Battle Byron-Slade
<!-- trigger: Combat: Slade vs Byron; anyone vs Slade; Rubeck's army vs Byron; each once -->

#### `ByronSladeBattleQuote`

<!-- direction: Slade on the right. -->
@right DialogueSlade
{font_0}バイロン卿､申し訳ないが､
これも主命だ
ここで死んでもらうぞ！{wait_press}
<!-- lit: TODO -->

#### `SladeBattleQuote`

<!-- direction: Slade on the right. -->
@right DialogueSlade
{font_0}なに､なぜおまえたちが
ここにいる？
‖

すでに前線は
突破されたというのか！？
<!-- lit: TODO -->
{wait_press}

#### `ByronRubeckBattleQuote`

<!-- direction: Byron on the right. -->
@right DialogueByron
{font_0}くっ､もはやこれまでか･･･
{wait_press}
<!-- lit: TODO -->

### Battle Lombard
<!-- trigger: Combat: Lex or Sigurd vs Lombard; generic only if no pair quote yet -->

#### `LexLombardBattleQuote`

<!-- direction: Lombard on the left, Lex on the right. -->
<!-- speaker: Lombard -->
@left LombardCh05
@right Lex
**LombardCh05:** {font_0}お､おまえは
レックスだな･･･この裏切り者め！
父親に刃向かうとは､恥を知れ！！\
<!-- lit: TODO -->
**Lex:** {pause 16}{font_0}だから俺はいやだと言ったのに･･･
オヤジ､これも運命だ
許せよ･･･{wait_press}
<!-- lit: TODO -->

#### `SigurdLombardBattleQuote`

@left LombardCh05
@right Sigurd
<!-- direction: Lombard on the left, Sigurd on the right. -->
<!-- speaker: Lombard -->
**LombardCh05:** {font_0}がっはっはっ･･･来たか小僧
ちょうどよいわ､
きさまもバイロンのもとへ送ってやろう‖

ヤツも一人ではさみしかろうよ
<!-- lit: TODO -->
**Sigurd:** {pause 16}ランゴバルト！　きさまだけは許さない
わが父の無念､思い知れ！
{wait_press}
<!-- lit: TODO -->

#### `LombardBattleQuote`

<!-- direction: Lombard on the right. -->
<!-- speaker: Lombard -->
@right LombardCh05
{font_0}がっはっはっ･･･ざこどもよ
わしにこの
スワンチカの斧があるかぎり‖

きさまたちなど
何人来ても同じこと
死にたくなければ近よるな！{wait_press}
<!-- lit: TODO -->

### Battle Reptor: Before and After the Betrayal
<!-- trigger: Combat: Tailtiu, Sigurd or Aida vs Reptor; Reptor vs anyone, pre or post betrayal -->

#### `TailtiuReptorBattleQuote`

@left ReptorCh05
@right Tailtiu
<!-- direction: Reptor on the left, Tailtiu on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ティ､ティルテュ･･･
お前なのか･･･
‖

反乱軍にいるとはきいたが､
まさかわしの前にあらわれるとは･･･
<!-- lit: TODO -->
**Tailtiu:** {pause 16}{font_0}お父さま･･･ごめんなさい･･･
{wait_press}
<!-- lit: TODO -->
<!-- speaker: Reptor -->
**ReptorCh05:** {scroll_all}
{font_0}くっ､クロードめ！
娘をたぶらか⅛しおって･･･
‖

やむをえぬな･･･
フリージ家の名誉を守るために
ティルテュよ､お前には死んでもらうぞ\
<!-- lit: TODO -->
**Tailtiu:** {pause 16}{font_0}！　･･････お父さま･･･
{wait_press}
<!-- lit: TODO -->

#### `SigurdReptorBattleQuote`

@left ReptorCh05
@right Sigurd
<!-- direction: Reptor on the left, Sigurd on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}シグルド！？　･･･この反逆者め！
聖地をおかすつもりか！
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}レプトール卿､反逆者はあなただ！
‖‖

わが父をおとしいれ､
クルト皇子を手にかけた
身におぼえがあるだろう！‖
<!-- lit: TODO -->

<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ふん､バカめ！　政治とは力だ！
おまえの父は力がなかったから
死んだまでの事‖

おまえも騎士なら､
それくらいはわかるだろう
<!-- lit: TODO -->
**Sigurd:** {pause 16}騎士は正義と名誉を重んじる者､
あなたのやり方に正義などはない
‖‖

私はグランベルの名誉を取り戻すために
祖国に帰ってきたのだ！
<!-- lit: TODO -->
‖

<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ご苦労なことだが､それもここまでだな
おまえもバイロンと同じように
反逆者として死ぬのだよ‖

わがトールハンマーの前には
おまえの力など通用しない
‖

シグルドよ､自分の無力を思い知れ
わっはっは･･･
{wait_press}
<!-- lit: TODO -->

#### `AidaReptorBattleQuote`

@left ReptorCh05
@right Aida
<!-- direction: Reptor on the left, Aida on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}アイーダ･･･
きさま､よくも裏切ったな･･･
<!-- lit: TODO -->
**Aida:** {pause 16}{font_0}ほっほっほ･･･
レプトール卿もおうじょうぎわが悪い
もはやあきらめる事ですね{wait_press}
<!-- lit: TODO -->

#### `ReptorBattleQuotePreBetrayal`

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}くくく･･･
トールハンマーの恐ろしさ､
とくと思い知るがよい！{wait_press}
<!-- lit: TODO -->

#### `ReptorBattleQuotePostBetrayal`

@right ReptorCh05
<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
{font_0}この上は､きさまも道連れだ！
死ね！！
{wait_press}
<!-- lit: TODO -->

### Battle Andre: Andre and His Sisters
<!-- trigger: Combat: Edain or Brigid vs Andre; generic Andre only if no pair quote yet -->

#### `EdainAndreBattleQuote`

@left AndreCh05
@right Edain
<!-- direction: Andre on the left, Edain on the right. -->
<!-- speaker: Andre -->
**AndreCh05:** {font_0}ほぉー､裏切り者の姉上と
こんなところで会えるとはな
‖

わがユングヴィの名を汚した罪､
自らの命でつぐなってもらおうか
<!-- lit: TODO -->
**Edain:** {pause 16}アンドレイ･･･かわいそうな人･･･
{wait_press}
<!-- lit: TODO -->

#### `BrigidAndreBattleQuote`

@left AndreCh05
@right Brigid
<!-- direction: Andre on the left, Brigid on the right. -->
<!-- speaker: Andre -->
**AndreCh05:** {font_0}なんと！？　まさかブリギッド姉上？
海賊に身を落としたとはきいていたが
その上､反逆者に荷担とはな･･･‖

いずれにしてもわが家の恥､
死んでもらわねばなるまいな
<!-- lit: TODO -->
**Brigid:** {pause 16}だまれ！　父上を殺した不孝者め
貴様こそ､ユングヴィ家の恥さらし
聖戦士ウリルの名を汚す者だ！！{wait_press}
<!-- lit: TODO -->

#### `AndreBattleQuote`

<!-- direction: Andre on the right. -->
<!-- speaker: Andre -->
@right AndreCh05
{font_0}ふふふ･･･おろか者め
･･･死ね！！
{wait_press}
<!-- lit: TODO -->

### Battle Ethlyn: Thracia and Leinster
<!-- trigger: Combat: Ethlyn (Leinster) vs Thracia; Quan (Leinster) vs Thracia; Sigurd vs Magon; otherwise anyone vs Magon -->

#### `EthlynThraciaBattleQuote`

<!-- direction: Ethlyn on the right. -->
@right Ethlyn
{font_0}アルテナ､あなただけは､
この私が守ります！
{wait_press}
<!-- lit: TODO -->

#### `QuanBattleQuoteEthlynAlive`

<!-- direction: Quan on the right. -->
@right Quan
{font_0}しね！　ハイエナどもめ！！
このゲイボルグあるかぎり
お前達には､負けはしない{wait_press}
<!-- lit: TODO -->

#### `QuanBattleQuoteEthlynDead`

<!-- direction: Quan on the right. -->
@right Quan
{font_0}くっ･･･もはやこれまでか
{wait_press}
<!-- lit: TODO -->

#### `SigurdMagonBattleQuote`

<!-- direction: Magon on the right. -->
@right Magon
{font_0}･･･おまえがシグルドだな
ふふふ･･･あわれなヤツよ･･･
{wait_press}
<!-- lit: TODO -->

#### `MagonBattleQuote`

<!-- direction: Magon on the right. -->
@right Magon
{font_0}これも我らの仕事なのでな
･･･悪く思うなよ
{wait_press}
<!-- lit: TODO -->

### Battle Vaja-Travant
<!-- trigger: Combat: anyone vs Vaja; anyone vs Travant; each once -->

#### `VajaBattleQuote`

<!-- direction: Vaja on the right. -->
@right Vaja
{font_0}くらえ､天の怒り！
メティオ！！
{wait_press}
<!-- lit: TODO -->

#### `TravantBattleQuote`

<!-- direction: Travant on the right. -->
<!-- speaker: Travant -->
@right TravantCh05
{font_0}これが世に名高い
グングニルの槍だ
‖

ふふふっ､きさまは幸せだな
死ぬ前に
とくとおがんでおけよ{wait_press}
<!-- lit: TODO -->

## Deaths
<!-- trigger: Defeated: Andre, Byron, Ethlyn, Lombard, Magon, Quan, Slade, Vaja; Reptor after Aida's betrayal -->
<!-- setting: DEATH QUOTES -->
<!-- direction: The dying unit's portrait on the right. -->

### Death Andre
<!-- trigger: Defeated: Andre -->

#### `DeathQuote/Gen1EnemyNPC/AndreCh05`

@right AndreCh05
<!-- direction: AndreCh05 on the right. -->
<!-- speaker: Andre -->
{font_0}ば､ばかな･･･スコピオ･･･
父のかたきを討ってくれ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Byron
<!-- trigger: Defeated: Byron -->

#### `DeathQuote/Gen1EnemyNPC/Byron`

@right DialogueByron
<!-- direction: DialogueByron on the right. -->
{font_0}シグルド･･･すまぬ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Ethlyn
<!-- trigger: Defeated: Ethlyn -->

#### `DeathQuote/Gen1EnemyNPC/Ethlyn`

@right Ethlyn
<!-- direction: Ethlyn on the right. -->
{font_0}ああ､アルテナ･･･許して･･･
キュアン､ごめんなさい･･･
<!-- lit: TODO -->
{pause 200}\

### Death Lombard
<!-- trigger: Defeated: Lombard -->

#### `DeathQuote/Gen1EnemyNPC/LombardCh05`

@right LombardCh05
<!-- direction: LombardCh05 on the right. -->
<!-- speaker: Lombard -->
{font_0}ま､まさか･･･
このわしが敗れるとは･･･
ダナン･･･あとはたのん⅛だぞ{pause 200}\
<!-- lit: TODO -->

### Death Magon
<!-- trigger: Defeated: Magon -->

#### `DeathQuote/Gen1EnemyNPC/Magon`

@right Magon
<!-- direction: Magon on the right. -->
{font_0}ぐっ･･･トラキアに栄光あれ！
<!-- lit: TODO -->
{pause 200}\

### Death Quan
<!-- trigger: Defeated: Quan -->

#### `DeathQuote/Gen1EnemyNPC/Quan`

@right Quan
<!-- direction: Quan on the right. -->
{font_0}エスリン･･･すまない･･･
フィン､リーフを頼むぞ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Reptor
<!-- trigger: Defeated: Reptor; after Aida's betrayal -->

#### `DeathQuote/Gen1EnemyNPC/ReptorCh05`

@right ReptorCh05
<!-- direction: ReptorCh05 on the right. -->
<!-- speaker: Reptor -->
{font_0}くっ･･･アルヴィスめ
･･･ヤツはいったい･･･ぐふっ
<!-- lit: TODO -->
{pause 200}\

### Death Slade
<!-- trigger: Defeated: Slade -->

#### `DeathQuote/Gen1EnemyNPC/Slade`

@right DialogueSlade
<!-- direction: DialogueSlayder on the right. -->
{font_0}くそっ､ぬかったわ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Vaja
<!-- trigger: Defeated: Vaja -->

#### `DeathQuote/Gen1EnemyNPC/Vaja`

@right Vaja
<!-- direction: Vaja on the right. -->
{font_0}ううっ･･･アルヴィス様､
お許しを･･･
<!-- lit: TODO -->
{pause 200}\
