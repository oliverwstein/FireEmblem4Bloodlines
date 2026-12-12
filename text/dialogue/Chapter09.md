# Chapter 9

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans southeast to Thracia. -->

#### `WorldMap1`

<!-- direction: Seliph's portrait fades in, and fades out as the box ends. -->
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [176, 64]}北半島を解放したセリスたちは
ミーズの城を前進基地として､‖

今後の進むべき道をもさくしていた｡
<!-- lit: TODO -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: **Thracia lights up** as the first box ends. -->
{font_0}ミーズ城から先は険しい山々が連なる
竜騎士の国､トラキアである｡{wm_highlight WMH_Thracia}‖
<!-- lit: TODO -->

<!-- direction: Travant's portrait fades in. -->
{font_0}トラキア王トラバントは
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot2, [176, 64]}{font_0}アルヴィス皇帝と結び､‖

グランベル帝国の唯一の同盟者として
この辺境の地を統治していた｡{wait_press}{wm_clear_highlight}{wm_fade_out_portrait WM_PortraitSlot2}{pause 30}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans south. -->

#### `WorldMap2`

<!-- direction: The portraits of Arion and Altena fade in as they are named, then Hannibal's, Distler's and Judah's, each with his castle. -->
{font_0}そして､王都トラキアには二人の子供
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueArion}{wm_fade_in_portrait WM_PortraitSlot1, [176, 16]}アリオーン王子とアルテナ王女を､{wm_load_portrait WM_PortraitSlot2, PortraitAltena}{wm_fade_in_portrait WM_PortraitSlot2, [160, 88]}‖

{font_0}カパトギア城にはトラキアの盾との
異名を持つ名将ハンニバルを､{wm_load_portrait WM_PortraitSlot3, PortraitHannibal}{wm_fade_in_portrait WM_PortraitSlot3, [96, 52]}‖

{font_0}ルテキア城には王の腹心である
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueDistler}{wm_fade_in_portrait WM_PortraitSlot4, [16, 8]}{font_0}ディスラー将軍を､‖

グルティア城には帝国より派遣された
{wm_load_portrait WM_PortraitSlot5, PortraitDialogueJudah1}{wm_fade_in_portrait WM_PortraitSlot5, [24, 96]}暗黒教団のジュダ司教を配して､‖

解放軍との全面対決を
準備していたのである｡‖
<!-- lit: TODO -->

トラキアの人々はセリスたちを
侵略者と恐れ､‖

みずから武器を取って戦おうとしていた｡
<!-- lit: TODO -->
‖

この戦いに正義はあるのか？
誰のためにわれらは戦うのか？‖
<!-- lit: TODO -->

<!-- direction: All five portraits fade out at the end. -->
それは､セリスたちにとって
初めての試練であった･･･｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: TODO -->

## The Opening: Travant's Tour of the Thracian Castles
<!-- act: Lutetia -->
<!-- trigger: Chapter start -->

### Thracia: Altena Is Rebuked
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Altena on the right; Travant on the left, Arion on the right. -->

#### `Opening1`

@left Travant
@right Altena
**Travant:** {font_0}アルテナ！　どうしたというのだ！
なぜマンスターを攻撃しなかった！？
<!-- lit: TODO -->
**Altena:** {pause 16}父上･･･ですが･･･
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
いいわけなどききたくないわ！
アルテナ､わしを見くびるなよ
‖

おまえは女でありながらも武技にひいで
アリオーンと共にわしの手足として
働いてくれるものと期待しておった‖

ところがどうだ､
わしの命令を無視し､部下だけを失って
のこのこと帰ってくるとは､‖

まったく･･･失望したぞ
<!-- lit: TODO -->
**Altena:** {pause 16}申し訳ありません､ですが､父上！
他国の民をしいたげて
豊かになることが､‖‖

トラキアの民にとって
幸せといえるのですか､
父上のなさりようは､あまりにも･･･‖
<!-- lit: TODO -->

{left}{close_box}{unload_portrait}
@left Arion
<!-- speaker: Arion (to Altena) -->
だまれ､アルテナ　
おまえなどが口を挟むことではない
今はだまって､父上に従え！‖
<!-- lit: TODO -->

{right}{close_box}{unload_portrait}
@right Travant
<!-- speaker: Arion (to Travant) -->
**Arion:** 父上､アルテナはまだ若い
実戦を前にして
気がたかぶっているのでしょう‖

今回だけは､どうか許してやって下さい
<!-- lit: TODO -->
**Travant:** {pause 16}アリオーン､
お前がそうやってあまやかすから､
アルテナがつけ上がるのだ‖‖
<!-- lit: TODO -->

<!-- direction: Altena's portrait now appears at the left (a speaker change: Arion's box is replaced by Altena's). -->
<!-- speaker: Travant (to Altena) -->
アルテナ､{left}{close_box}{unload_portrait}
@left Altena
**Travant:** もう一度だけチャンスをやる
竜騎士団を率いて
ミーズを取り戻してこい‖

今度失敗すれば､娘とて容赦はせぬぞ
わかったか！
<!-- lit: TODO -->
‖

**Altena:** はい･････
<!-- lit: TODO -->
{wait_press}

#### `Opening2`

@left Travant
@right Arion
<!-- direction: Travant on the left and Arion on the right. -->
**Travant:** {font_0}ふっ､血とは恐ろしいものよ･･･
あいつは､わしをきらっておる･･･
<!-- lit: TODO -->
**Arion:** {pause 16}父上､アルテナはまだ子供なのです
父上にあまえて､
感情のままに憎まれ口を･･･{wait_press}
<!-- lit: TODO -->
**Travant:** {scroll_all}
もうよい･･･私はカパトギア城へ行く
ハンニバルの奴め､
私のやり方が不服のようだ‖

奴が裏切らないように､
手をうっておかねばならぬ
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
**Arion:** {pause 32}･･･父上はおびえられている･･･
いったい､どうされたというのだ･･･
<!-- lit: TODO -->
{wait_press}

### Cappadocia: Hannibal's Son Is Taken Hostage
<!-- setting: INT. KAPATHOGIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Hannibal on the right. At the child's entrance the left box is closed and the child's portrait loads on the left; Travant then replaces it. -->

#### `Opening3`

@left Travant
@right Hannibal
**Travant:** {font_0}ハンニバル将軍､
反乱軍がミーズ城を占拠した
すでにアルテナが攻撃に向かっている‖

お前も装甲騎士団を出撃させろ
<!-- lit: TODO -->
**Hannibal:** {pause 16}陛下､何度も申し上げているように
この戦いは無意味です
‖‖

解放軍とは休戦し､
今は国力をたくわえるべきです
‖

帝国と手を組むなどもってのほか
それでは民を敵に回すことになります
<!-- lit: TODO -->
‖

**Travant:** ねぼけたことを言うな！
奴らは､わが部下を殺し､
ミーズ城を奪ったのだぞ！‖

いまさら休戦などできるものか！
<!-- lit: TODO -->
**Hannibal:** {pause 16}そうですか･･･いたしかたありませんな
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
裏切るつもりではあるまいな､
ハンニバル
<!-- lit: TODO -->
**Hannibal:** {pause 16}私も多少は名の知れた武人だ
裏切りなどあろうはずがない！
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
そうか､では､
その忠義のほどを見せてもらおう
‖

戦いが終わるまで､
お前の息子はわしがあずかる
<!-- lit: TODO -->
**Hannibal:** {pause 16}トラバント王！
私を信用して下さらないのですか！
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
裏切る気がないなら､
息子の命を心配する必要もあるまい
<!-- lit: TODO -->
**Hannibal:** {pause 16}なんと･･･
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
ハンニバルの息子を連れてこい！
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
@left Coirpre
父上･･･
<!-- lit: TODO -->
**Hannibal:** {pause 16}{child_name Coirpre}･･･すまぬ･･･
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
心配するな
この戦いが終われば返してやる
‖

しか⅛し､ハンニバルよ
実の子でもあるまいに､
それほどこの子が可愛いか\
<!-- lit: TODO -->
**Hannibal:** {pause 16}{child_name Coirpre}は私の宝だ
血のつながりなど関係ない･･･
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
はっはっは､トラキアの名将も､
子供には弱いとみえるな
では､頼ん⅛だぞ､ハンニバル！{wait_press}
<!-- lit: TODO -->

### Lutetia: Distler Is Told to Guard the Hostage
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->

#### `Opening4`

@left Travant
@right DialogueDistler
**Travant:** {font_0}ディスラー､戦いが始まるぞ
城の守備にぬか⅛りはないか
<!-- lit: TODO -->
**Distler:** {pause 16}これは､トラバント陛下
ようこそ､おこしくださいました
‖‖

ルテキア城の備えは万全です､
ご安心ください
<!-- lit: TODO -->
‖

**Travant:** 期待しているぞ
カパトギアのハンニバルは信用できん
‖

奴の息子を人質にとった
このルテキア城で､お前が見はっていろ
<!-- lit: TODO -->
**Distler:** {pause 16}はい､おまかせください
しか⅛し､もしもハンニバルが
裏切るようなことがあれば･･･{wait_press}
<!-- lit: TODO -->
**Travant:** {scroll_all}
そのときは､こいつを殺せ
子供だからといって､容赦はするな
<!-- lit: TODO -->
**Distler:** {pause 16}はっ､承知いたしました
<!-- lit: TODO -->
{wait_press}

### Galatia: Judah Is Asked for Reinforcements
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `Opening5`

@left Travant
@right Judah1
**Travant:** {font_0}ジュダ殿､かねてからの盟約どおり､
アルヴィス皇帝は
援軍をよこすのだろうな？\
<!-- lit: TODO -->
**Judah1:** {pause 16}トラバント王も用心深い方ですな
安心されよ､すでに帝国騎士団が
こちらに向かっています{wait_press}
<!-- lit: TODO -->
**Travant:** {scroll_all}
そうか､ならばよし
この城の守りは､貴公におまかせする
‖

反乱軍に足元をすくわれぬよう
注意されよ！
<!-- lit: TODO -->
{wait_press}

### Meath: Seliph Doubts the War
<!-- trigger: Chapter start; shorter version if Oifey is dead -->
<!-- setting: INT. MEATH CASTLE — THRONE BACKGROUND -->
<!-- direction: Lewyn on the left, Seliph on the right. -->

#### `Opening6`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}トラキアから竜騎士団が出たようだ
いよいよだな､セリス､油断をするなよ
<!-- lit: TODO -->
**Seliph:** {pause 16}だけどレヴィン
私たちの敵は帝国のはず
こんな戦いに意味があるのだろうか{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
意味があるかないかは､
おまえの戦い方しだいだ
‖

戦いはもはやさけられぬ
いまさら後へは戻れない
<!-- lit: TODO -->
**Seliph:** {pause 16}だが､マンスターの山で
私たちを見ていたあの竜騎士
･･･とても悲しそうだった‖‖

あの人とも
戦わねばいけないのかと思うと･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** セリス！　いいかげんにしろ！！
これは戦争なんだ
‖

戦うのがイヤになったのなら
ティルナノグに帰れ！
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィン･････
<!-- lit: TODO -->
{wait_press}

#### `Opening6OifeyAlive`

{set_text dialogueChapter09Opening6}{scroll_all}

{close_box}{unload_portrait}
@right Oifey
<!-- direction: Oifey's portrait loads on the right. -->
{font_0}レヴィンどの
殿下は少しつかれていらっしゃるのです
なにもそこまで言わずとも･･･‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
{left}わかっているさ
しか⅛し､苦しいのはみんな同じだ
我々に立ち止まっている時間はない‖

一日も早くグランベルに戻り､
ロプトウスの復活祭を止めねばならぬ
それができなければ､世界は破滅なのだ‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left Seliph
<!-- direction: Seliph's portrait loads on the left. -->
オイフェ､レヴィンの言うとおりなんだ
私がまちがっていた
‖

戦いがさけられないのなら
いかにして意味のある戦いにするか
それが私の役目なのだと思う‖

行こう､レヴィン､オイフェ
私はもう､ふりかえらない！
<!-- lit: TODO -->
{wait_press}

### A Gate Near Meath: Leif and Finn Speak of the Dragon Knight
<!-- trigger: Chapter start; if Leif and Finn are both alive -->
<!-- setting: EXT. MEATH — GATE BACKGROUND -->

#### `Opening7LeifFinn`

@left Leif
@right AdultFinn
**Leif:** {font_0}フィン､どうしたんだ
マンスターでの戦い以来､
何か､かんがえ込んでいるようだけど\
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ様･･･
あなたはマンスターの山にいた竜騎士を
ごらんになりましたか？{wait_press}
<!-- lit: TODO -->
**Leif:** {scroll_all}
ああ､見たさ､
トラキア⅛でも女の竜騎士は
めずらしいからね‖

でも､それがどうか⅛したのか？
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}あの女騎士が持っていた槍､
あれはゲイボルグ⅛です
‖‖

彼女の体はノヴァの聖光に包まれていた
まるでかつてのキュアン様のように･･･
<!-- lit: TODO -->
‖

**Leif:** なに！？
フィン､それはどういうことだ！
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}トラキア軍におそわれて
行方不明だったアルテナ様が
ご無事でいらしたのです‖‖

それも､
失われた筈のゲイボルグの槍と共に
<!-- lit: TODO -->
‖

**Leif:** 姉上が･･･本当に！？
でもどうして
トラキア軍の指揮官なんかに？\
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}おそらく､トラバントが連れ帰り､
自分の子として育てたのでしょう
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
トラバントは冷酷な男だときいていたが
少しは人間の心も持っていたのか
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}いいえ､そうではないでしょう
地神ノヴァの血はキュアン様から
アルテナ様に受け継がれた‖‖

いまやゲイボルグを使えるものは
アルテナ様しかおられないのです
‖

トラバントはその力がほしかっただけ
あの男がやりそうなことです
<!-- lit: TODO -->
‖

**Leif:** ならば姉上はだまされ､
利用されているのだな
トラバントめ､酷いことを･･･‖

フィン､姉上をおたすけしよう
真実を伝え､共に力を合わせて､
父上､母上の無念をはらしたい！\
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}それができるのは
リーフ様､あなただけです
‖‖

弟のあなたが説得すれば､
アルテナ様も
きっと心を開かれるでしょう‖

どうか王女を､お救いください･･･
<!-- lit: TODO -->
{wait_press}

## Thracia's Orders

### Altena's Order
<!-- trigger: Turn 1, Thracia phase -->
<!-- setting: EXT. MAP — MAP DIALOGUE BOX -->

#### `AltenaCharge`

@right Altena
{font_0}これより､ミーズ城を奪回する
全軍､反乱軍を攻撃せよ！
<!-- lit: TODO -->
{wait_press}

### Hannibal Holds the Castle
<!-- trigger: Turn 1, Cappadocia phase -->
<!-- setting: EXT. MAP — KAPATHOGIA -->

#### `HannibalDefend`

@left Hannibal
@right DialogueCnut
**Hannibal:** {font_0}む･･･反乱軍が進軍をはじめたようだな
<!-- lit: TODO -->
**Cnut:** {pause 16}ハンニバル様､
攻撃命令をお出しください
<!-- lit: TODO -->
{wait_press}
**Hannibal:** {scroll_all}
いや､待て､城の守備にてっするのだ
無用な戦いは､さけねばならん
<!-- lit: TODO -->
**Cnut:** {pause 16}しか⅛し､それでは･･･
<!-- lit: TODO -->
{wait_press}
**Hannibal:** {scroll_all}
息子のことはわかっておる
･････だがな､
･･･とにかくしばらくは様子を見よう‖

カナッツ､悪いが､
おまえは城を守ってくれ
<!-- lit: TODO -->
**Cnut:** {pause 16}はっ､おおせのままに！
<!-- lit: TODO -->
{wait_press}

### The Hostage in Lutetia
<!-- trigger: Turn 2, Lutetia phase -->
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->

#### `CoirpreHostage`

@left DialogueDistler
@right Coirpre
**Distler:** {font_0}このトシにもなって
ガキのおもりとはな･･･
<!-- lit: TODO -->
**Coirpre:** {pause 16}ディスラーさん､ぼくを返してよ
父さんは戦いたくないんだ
‖‖

ぼくのために
無理をして戦ってほしくない！
<!-- lit: TODO -->
‖

**Distler:** うるさい！　だまっていろ！！
‖

ヤツもトラキアの盾とまで言われた武人
今更にげようなどと､かたはらいたいわ
最後まで我らと共に戦ってもらうぞ！\
<!-- lit: TODO -->
**Coirpre:** {pause 16}とうさん･･･ごめんね
<!-- lit: TODO -->
{wait_press}

## Leif and Altena

### Talk Leif-Altena: Leif Meets Altena
<!-- trigger: Talk: Leif → Altena -->
<!-- setting: EXT. MAP — TALK -->

#### `LeifAltenaTalk1`

@left Leif
@right Altena
**Leif:** 待って下さい！　姉上！！
<!-- lit: TODO -->
**Altena:** {pause 16}姉上だと！？　･･･おまえは誰だ！
なぜ私を姉と呼ぶ！
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
私は･･･レンスターのリーフです
<!-- lit: TODO -->
**Altena:** {pause 16}リーフ？　そうか､
おまえがレンスターの王子なのだな
‖‖

私はトラバントの娘､アルテナだ
ねぼけてもらってはこまるな
<!-- lit: TODO -->
‖

**Leif:** あなたはわが両親､
キュアンとエスリンの子だ
十七年前､二人はトラバントに殺された‖

幼かった私の姉は､
レンスターの家宝ゲイボルグとともに
行方不明になった‖

あなたが手にしているその槍､
それこそが
レンスターのゲイボルグです\
<!-- lit: TODO -->
**Altena:** {pause 16}なんだと！？　
‖‖

では､私が父だと信じていた人は
実の父のかたきだったと言うのか･･･
まさか･･･そんな･･･‖
<!-- lit: TODO -->

**Leif:** 私を見て下さい
私が言ったことがウソかどうかは､
見ていただけばわかるはず‖

姉上､どうか･･･
<!-- lit: TODO -->
**Altena:** {pause 16}くっ･･･なぜだ！？
なぜおまえの言葉を
ウソだと言いきれない！！{wait_press}
<!-- lit: TODO -->
**Leif:** {scroll_all}
姉上･･･！！
<!-- lit: TODO -->
**Altena:** {pause 16}待て！　･･･父上に確かめてくる
すべてはそれからだ！！
<!-- lit: TODO -->
{wait_press}

### Talk Leif-Altena: Altena Confronts Travant
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Altena on the right; Arion replaces Travant on the left at his entrance; Travant replaces Altena on the right after the blow. -->

#### `LeifAltenaTalk2`

@left Travant
@right Altena
**Travant:** {font_0}アルテナ､いったいなんのつもりだ
またもや部下達を置き去りにして
一人で逃げ帰ってくるとは！\
<!-- lit: TODO -->
**Altena:** {pause 16}父上！　おききしたいことがあります
私が父上の娘ではないというのは､
本当ですか！？‖‖

私はキュアン王の娘なのですか！
<!-- lit: TODO -->
‖

**Travant:** フッ･･･ついに知ったか
まあ､よかろう
いずれこんな日もくると思っていた‖

確かにおまえはキュアンの娘だ
だがな､それが何だというのだ
‖

お前を育ててやったのは､このわしだ
その事実に変わりはあるまい
<!-- lit: TODO -->
**Altena:** {pause 16}･･･では､私の本当の両親は､
父上､あなたが･･･
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
ふふふ､そうだ､おまえの両親､
キュアンとエスリンはわしが殺した
しか⅛し､それがどうしたというのだ？‖

戦争とは殺し殺されるもの
いまさらそんなことを言っても始まるまい
<!-- lit: TODO -->
<!-- direction: Arion's portrait replaces Travant's on the left after this line. -->
**Altena:** {pause 16}くっ･･･
ゆるせない､私をだまして･･･
父上！　･･･いや､トラバント！！{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left Arion
<!-- direction: Arion on the left. -->
よせ！　アルテナ！
<!-- lit: TODO -->
**Altena:** {pause 16}兄上！　止めるな！
私はこの男を殺す
誰にも邪魔はさせない！{wait_press}
<!-- lit: TODO -->
**Arion:** {scroll_all}
そうはいかない！
父上に刃向かうなら､
この私が相手になる！\
<!-- lit: TODO -->
**Altena:** {pause 16}ま､待て！
私は兄上とは戦えない！！
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
もはやおそいな･･･
死ねっ､アルテナ！
<!-- lit: TODO -->
**Altena:** {pause 16}あ､兄上･････
<!-- lit: TODO -->
‖‖

{close_box}{unload_portrait}
@right Travant
<!-- direction: Travant's portrait loads on the right. -->
･･･アリオーン
アルテナを殺したのか？
なにもそこまでせずともよかろうに･･･‖

まあ､よい
アリオーンよ､こうなればわしが出る
もはやそれしかあるまい‖

城の守りはおまえに頼む
<!-- lit: TODO -->
‖

**Arion:** おまかせください､父上
<!-- lit: TODO -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: TODO -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: TODO -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: TODO -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
<!-- lit: TODO -->
{wait_press}

## Hannibal Charges
<!-- trigger: Any turn, Cappadocia phase; after Leif talks to Altena, or Travant takes the field because Altena died; if Hannibal lives and Cappadocia is not seized; once -->
<!-- setting: EXT. MAP — KAPATHOGIA -->

#### `HannibalCharge`

@right Hannibal
{font_0}そうか
トラバント王が出陣されたか･･･
わしも武人､もはや･･･やむをえまい･･･‖

全軍突撃せよ､侵略者を打ち払え！！
<!-- lit: TODO -->
{wait_press}

## Travant or Altena

### If Altena Is Dead: Travant Takes the Field
<!-- trigger: Any turn, Thracia phase; if Altena is dead and Leif has not talked with Altena -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `TravantSpawnAltenaDead`

@left Arion
@right Travant
**Arion:** 父上･･･アルテナが！
･･･戦死いたしました
<!-- lit: TODO -->
**Travant:** {pause 16}そうか･･･まあ､よい
アリオーンよ
こうなればわしが出る‖‖

もはやそれしかあるまい
城の守りはおまえに頼む
<!-- lit: TODO -->
‖

**Arion:** おまかせください､父上
<!-- lit: TODO -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
{wait_press}
<!-- lit: TODO -->
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: TODO -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: TODO -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: TODO -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
{wait_press}
<!-- lit: TODO -->

### Altena Returns
<!-- trigger: Any turn, Thracia phase; if Travant is dead and Leif has talked with Altena -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `AltenaRespawn`

@left Arion
@right Altena
**Arion:** {font_0}アルテナ､大丈夫か！
<!-- lit: TODO -->
**Altena:** {pause 16}！　･･････あ､兄上･･･
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
すまなかった
おまえにきりつけるフリをして
当て身をくらわせた‖

あの時は
そうするしかなかったのだ
<!-- lit: TODO -->
**Altena:** {pause 16}兄上･･･わかっています
でも､父上･･･いえ､トラバント王は？
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
戦死されたようだ
もはや､戻ってはこられぬだろう
<!-- lit: TODO -->
**Altena:** {pause 16}え？　･･･それはどういうことですか？
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
おまえはきかぬ方がよい
おまえには･･･父上の心はわか⅛らぬ･･･
<!-- lit: TODO -->
**Altena:** {pause 16}･･･兄上､
私はこれか⅛らどうすればよいのでしょう
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
リーフ王子が待っているだろう
彼のもとに行ってやれ
<!-- lit: TODO -->
**Altena:** {pause 16}でも､それでは兄上は･･･
<!-- lit: TODO -->
{wait_press}
**Arion:** {scroll_all}
アルテナ･･･
これも運命だ､仕方あるまい\
<!-- lit: TODO -->
**Altena:** {pause 16}兄上､休戦しましょう
トラバント王が亡くなったのなら､
もうなんの障害もないはずです‖‖

私は兄上と戦うなんていやです！
<!-- lit: TODO -->
‖

**Arion:** 父上の最後の言葉をきかなければ
私もそうしていたさ･･･
もういい､アルテナ､行け！‖

今度会うときは戦場だ
そのときは私も手加減はしない､
覚悟しておけよ､アルテナ！\
<!-- lit: TODO -->
**Altena:** {pause 16}兄上･･･
<!-- lit: TODO -->
{wait_press}

## Lutetia Seized
<!-- trigger: Seize: Lutetia; Coirpre (or Charlot) scene only if Cappadocia is not seized and Hannibal is alive -->
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Lewyn on the left, Seliph on the right. Lewyn's box is closed and the child's portrait loads on the left. -->

#### `LutetiaSeized`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､
地下牢に子供がとらわれていたそうだ
<!-- lit: TODO -->
‖

{pause 32}{close_box}{unload_portrait}
@left Coirpre
**Seliph:** きみは？
･･･いったいどうしたんだ？
<!-- lit: TODO -->
‖

**Coirpre:** ボクは{child_name Coirpre}､
ハンニバル将軍の息子です
あなたは･･･？‖

あっ､解放軍のセリス様なの！？
<!-- lit: TODO -->
**Seliph:** {pause 16}うん､そうだよ
きみはハンニバル将軍の息子なのか
でも､どうして地下牢なんかに？{wait_press}
<!-- lit: TODO -->
**Coirpre:** {scroll_all}
トラバント王がボクを人質にしたんだ
‖

父さんは
セリス様と戦いたくはなかったのに
ボクのために､むりやり･･･‖

セリス様､お願いです！
ボクを父さんのところに
連れていって下さい‖

ボクが無事だと知れば
父さんは戦いをやめるはずです
どうか父さんを救って下さい！！\
<!-- lit: TODO -->
**Seliph:** {pause 16}そうだったのか･･･
‖‖

わかった､
急いでハンニバル将軍の所へ行こう
今ならまだ間に合うはずだ！{wait_press}
<!-- lit: TODO -->

#### `LutetiaSeizedNoCoirpre`

@left OldLewyn
@right Seliph
<!-- direction: Used when no child joins (Cappadocia already seized, or Hannibal dead). -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､ハンニバル将軍の息子が､
人質として
この城にとらわれていたようだな\
<!-- lit: TODO -->
**Seliph:** {pause 16}ではハンニバルは､子供の為に仕方なく､
戦っていたのか！
なんということだ･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
その{child_name Coirpre}も､
父の死をきいて､姿を消したそうだ
‖

われわれを憎んでいるだろう
･･･あわれな事だな
<!-- lit: TODO -->
**Seliph:** {pause 16}くっ･･･
<!-- lit: TODO -->
{wait_press}

## Coirpre and Hannibal
<!-- act: Cappadocia -->
<!-- trigger: Talk: Coirpre (or Charlot) → Hannibal; once -->

#### `CoirpreCharlot_HannibalTalk`

@left Coirpre
@right Hannibal
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** 父さん､ぼくだよ､{child_name Coirpre}だよ
もう戦うのはやめて！
‖

解放軍がすでに
ルテキア城を制圧したんだ！
<!-- lit: TODO -->
**Hannibal:** {pause 16}{child_name Coirpre}！？
おまえ･･･無事だったのか！
<!-- lit: TODO -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん
ぼくは､セリス様の解放軍に加わりたい
‖

トラキアはもう､
昔のトラキアとはちがう
ぼくは皆のために戦いたいんだ！\
<!-- lit: TODO -->
**Hannibal:** {pause 16}そうか･･･おまえも大人になったのだな
わかった､{child_name Coirpre}
私もセリス様とともに戦おう{wait_press}
<!-- lit: TODO -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん！
トラキアを解放し､
みんなで帝国に立ち向かうんだ！{wait_press}
<!-- lit: TODO -->

## Cappadocia Seized: Hannibal, Not Recruited
<!-- trigger: Seize: Cappadocia; if Charlot (or Coirpre) has not talked to Hannibal; once -->

#### `HannibalNotRecruited`

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､ハンニバル将軍は､
子供を人質に取られて､
仕方なく我々と戦ったようだな\
<!-- lit: TODO -->
**Seliph:** {pause 16}そうだったのか･･･
ぼくは取り返しのつかないまちがいを
･･･許してください､ハンニバル将軍{wait_press}
<!-- lit: TODO -->

## Galatia: Judah and Musar
<!-- act: Galatia -->
<!-- trigger: Any turn, Galatia phase, after Cappadocia is seized; once -->
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `UnusedJudahCappadociaSeizedResponse`

@right Judah1
<!-- direction: One unit group is loaded before it. -->
{font_0}カパトギアが敵の手に落ちたと！？
ふん､トラキアの連中は腰抜けばか⅛りか！
‖

やむをえん､城の守りを固めよ
本国からの援軍が来るまで､
この城を死守するのだ！{wait_press}
<!-- lit: TODO -->

#### `UnusedMusarCharge`

@right DialogueMusar
<!-- direction: Musar's group enters at the top edge of the map. -->
{font_0}ここがトラキアか
･･･フッ､とんでもない荒れ地だな
‖

まあよい
反乱軍をこれ以上､ほうってはおけん
全軍､突撃するぞ‖

敵の首を取った者には
皇帝からごほうびがいただける
このチャンスをムダにするなよ！{wait_press}
<!-- lit: TODO -->

## Seliph and Altena
<!-- trigger: Talk: Seliph ↔ Altena -->
<!-- setting: EXT. MAP — TALK -->

#### `SeliphAltenaTalk`

@left Altena
@right Seliph
**Altena:** {font_0}セリス様､
私はレンスターのキュアンの娘､
アルテナです‖

弟のリーフ王子から真実をきかされて
もはやあなた達とは戦えなくなりました
どうか私も解放軍の一員にお加え下さい\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}アルテナ王女！？
ああっ､あなたが､
リーフ王子の姉上なのですね！‖‖

彼から話をきいて待っていたのです
ありがとう､
王子もきっと喜ぶことでしょう‖

よく決心して下さいました
<!-- lit: TODO -->
‖

**Altena:** {font_0}･･･まだ信じられないほどです
でも､リーフ王子の目を見たときに
全てを悟りました‖

あれは､やさしかった父の眼差し･･･
‖

そして､母の腕に抱かれていた
少女のころの記憶が
ハッキリとよみがえってきました\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}でも､トラバント王は
いったい､どういうつもりだったのでしょう
‖‖

ご両親を殺しておきながら
まだ幼かったあなたを
国に連れ帰るなんて･･･‖
<!-- lit: TODO -->

**Altena:** 兄には､ゲイボルグの槍を
自分のために使いたかったのだと
言っていたそうです‖

そのために私を･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}利用しただけだと？
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
{font_0}それは･･･私にもわか⅛りません
トラバントは恐ろしい男ですが
私は父親だと信じていました･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}トラバント王･･･
よくわか⅛らない人ですね
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
{font_0}セリス様､お願いがあります
アリオーンは･･･アリオーン王子だけは
助けてほしいのです\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ええ､王子は立派な人だときいています
私も戦いたくはありません
でも､彼はきいてくれるでしょうか{wait_press}
<!-- lit: TODO -->
**Altena:** {scroll_all}
私がもう一度､説得してみます
だから､もう少しだけ時間を下さい！
<!-- lit: TODO -->
{wait_press}

## Galatia Seized
<!-- trigger: Seize: Galatia; longer version if Altena is alive and has talked with Seliph -->
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `GalatiaSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､
アリオーンはまだ戦うつもりなのか
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}休戦の使者を何度も送ったが
耳を貸さない
‖‖

竜騎士の意地にかけて
最後まで戦うそうだ
‖

トラキアのアリオーン
もう少し利口な男だと思っていたが･･･
‖

セリスよ､もはや仕方あるまい
最後の決戦あるのみだ
<!-- lit: TODO -->
‖

**Seliph:** くっ･･･なぜだ
なぜそこまでして
戦わねばならないんだ･･･{wait_press}
<!-- lit: TODO -->

#### `GalatiaSeizedAltenaRecruited`

{set_text dialogueChapter09GalatiaSeized}{scroll}

<!-- speaker: Seliph (extra line; speaker inferred) -->
{font_0}アリオーン！
あなたにはアルテナの悲しみが
わからないのか！！{wait_press}
<!-- lit: TODO -->

## Thracia Mobilizes
<!-- act: Thracia -->
<!-- trigger: Any turn, Thracia phase; if Galatia is seized -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `ThraciaSpawn`

@right Arion
敵はついにグルティアに達したのだな
よし､｢三頭の竜｣作戦を決行する
保持していた竜騎士団をすべて投入せよ‖

これが最後のチャンスだ
トラキアの運命は､
この一戦で決まるのだ！{wait_press}
<!-- lit: TODO -->

## Arion Charges
<!-- trigger: Any turn, Thracia phase; if Arion alive, player near Thracia, and Thracia mobilized -->
<!-- setting: EXT. MAP — THRACIA -->

#### `ArionCharge`

@right Arion
来たか･･･よし､行くぞ！
勝利か､それとも死か･･･
それはおまえたちの戦い方しだいだ！‖

全軍､敵に突入せよ！！
<!-- lit: TODO -->
{wait_press}

## Death Arion: Julius
<!-- trigger: Defeated: Arion -->
<!-- setting: EXT. MAP — ARION'S DEFEAT -->

#### `ArionDied`

@right Julius
{font_0}アリオーン､
まだ死なせるわけにはいかぬ･･･
私のもとにこい･･･はっはっはっ･･･{wait_press}
<!-- lit: TODO -->

## Thracia Seized: Julius
<!-- trigger: Seize: Thracia -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `Ending`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､
アリオーンが消えたというのは
本当なのか\
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ
ユリウス皇子の姿を見た者がいる
彼が助け出して､連れ去ったようだ{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
ユリウス皇子？　アルヴィス皇帝の子？
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､そしておまえの異父弟にあたる
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
母親は私と同じ･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･皇女ディアドラ様
ユリウス皇子は母親から
シャーマンとしての力を受け継いだ‖‖

だからリターンもリカバーも､
思いのままだ
‖

しか⅛し､それだけではない･･･
ユリウス皇子の本当の力は･･･
<!-- lit: TODO -->
‖

**Seliph:** え･･･？
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}･･･暗黒神⅛ロプトウス･･･
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Asaello-Daisy
<!-- trigger: Talk: Asaello → Daisy -->

#### `AsaelloDaisyTalk`

@left Asaello
@right Daisy
**Asaello:** {font_0}おい､デイジー！
おまえ､まだ盗みを働いているのか！
<!-- lit: TODO -->
**Daisy:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: TODO -->
{wait_press}
**Asaello:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: TODO -->
**Daisy:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をかんがえると
しかたないでしょう！
<!-- lit: TODO -->
‖

**Asaello:** {font_0}だけどなぁ･･･
<!-- lit: TODO -->
**Daisy:** {pause 16}{font_0}それにコノートに残してきた子供達にも
仕送りをしなくっちゃいけないし
あたしも大変なのよ{wait_press}
<!-- lit: TODO -->
**Asaello:** {scroll_all}
{font_0}うん､そうだな･･･
あいつら､元気でやってるかな
<!-- lit: TODO -->
**Daisy:** {pause 16}{font_0}アサエロも協力してよね
闘技場で賞金を稼いでも､
ムダづかいしないでよ！{wait_press}
<!-- lit: TODO -->
**Asaello:** {scroll_all}
{font_0}げっ､これはやぶへびだったかな･･･
<!-- lit: TODO -->
{wait_press}

### Talk Charlot-Hannibal: Adjacent
<!-- trigger: Adjacent: Charlot and Hannibal; if Galatia is seized and they have talked -->

#### `CharlotHannibalAdjacent`

@left Hannibal
@right Charlot
**Hannibal:** {font_0}シャルロー･･･
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}え？　あ､父さんどうしたの？
<!-- lit: TODO -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}このあいだはすまないことをしたな､
私の為にひどいめにあわせてしまって･･･
‖

軍人の私などに育てられるより､
ふつうの家で育てられたほうが
お前にはよかったのかもしれん･･･\
<!-- lit: TODO -->
**Charlot:** {pause 16}父さん！　そんな事ないよ！
ボクは､今とてもみたされているんだ
‖‖

だって平和のために
ボクの力を役立てられるんだ
こんな幸せなことないよ‖
<!-- lit: TODO -->

**Hannibal:** {font_0}そうか･･･
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}それにね
<!-- lit: TODO -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}･･･ん？
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}ボクは父さんの事､誇りに思ってるよ
‖‖

カパトギアの民にはしたわれてるし
それに､孤児のボクを
育ててくれたんだもの‖
<!-- lit: TODO -->

**Hannibal:** {font_0}そうか･･･ありがとう､
立派に育ってくれた･･･
‖

そうだ､お前にこの杖をわたすんだった
城のおくにねむっていたのだが
お前なら使えるだろう\
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}へぇー､なんだかすごい杖だね
ありがとう､父さん
<!-- lit: TODO -->
{wait_press}

### Talk Febal-Patty
<!-- trigger: Talk: Febal → Patty -->

#### `FebalPattyTalk`

@left Febal
@right Patty
**Febal:** {font_0}おい､パティ！
おまえ､まだ盗みを働いているのか！
<!-- lit: TODO -->
**Patty:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: TODO -->
**Patty:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をおもうと
しかたないでしょう！
<!-- lit: TODO -->
‖

**Febal:** {font_0}だけどな･･･
｢海賊の子はやっぱり盗賊か｣とか言って
おもしろがるヤツもいるんだ‖

もちろん俺､ぶっとばしてやったけど･･･
<!-- lit: TODO -->
**Patty:** {pause 16}言いたい人には言わせておけばいいの､
{play_sfx2b $E1}あたしは気にしない
{wait_press}{play_song $5B}{scroll_all}

だってあたしたちの母さん､
聖戦士ウルの血を引く戦士だったのよ
‖

その話をレヴィンさんからきいたとき､
あたしうれしくて涙が出てきちゃった
<!-- lit: TODO -->
‖

**Febal:** {font_0}うん､俺もさ･･･
だって俺達､孤児だったし､
ずっとみ⅛じめに暮らしてきたから‖

まさか母さんが
そんな高貴な人だとは思わなかった
パティは母さんのこと､おぼえてるか？\
<!-- lit: TODO -->
**Patty:** {pause 16}{font_0}ううん､ぜんぜん･･･お兄ちゃんは？
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
俺は･･･少しだけ･･･
とてもきれいでさ･･･やさしい人だった･･･
<!-- lit: TODO -->
**Patty:** {pause 16}{font_0}それで母さんは･･･
ブリギッド母さんは死んじゃったの？
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
{font_0}それはわか⅛らない
パティ､この戦争が終わったら
二人で捜しに行こうよ‖

ブリギッド母さん･･･そして･･･
まだ､なまえもわからない父さんをさ･･･
<!-- lit: TODO -->
{wait_press}

### Talk Finn-Altena
<!-- trigger: Talk: Finn → Altena -->

#### `FinnAltenaTalk`

@left AdultFinn
@right Altena
<!-- speaker: Finn -->
**AdultFinn:** {font_0}アルテナ様
私はレンスターの騎士､フィンと申します
お見知りおき下さい\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}あなたがフィン殿ですね
リーフから話はきいています
‖‖

今まで弟を守ってくれてありがとう
礼を言います
<!-- lit: TODO -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}いえ､アルテナ様･･･
私はあなたに､わびねばなりません
‖

まさか生きておられたとも知らず
隣国にありながら､
救い出すこともできなかった‖

今はただ､悔やまれてなりません･･･
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}フィン殿･･･
あなたは泣いておられるのですか･･･
どうして･･･{wait_press}
<!-- lit: TODO -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}これは･･･
無様なところをお見せしました
申し訳ありません･･･\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}かすかに･･･記憶があります･･･フィン･･･
私はあなたが大好きでした･･･
あなたに甘えてばか⅛りいた･･･‖‖

そうですね､フィン殿･･･
<!-- lit: TODO -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}アルテナ様､私は･･･
<!-- lit: TODO -->
{wait_press}

### Talk Hannibal-Altena
<!-- trigger: Talk: Hannibal → Altena -->

#### `HannibalAltenaTalk`

@left Hannibal
@right Altena
**Hannibal:** {font_0}これはアルテナ様､
お話はうかがいました
あなたもお気の毒なことだ\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}ハンニバル将軍･･･
将軍も解放軍に協力されるのですね
‖‖

よかった･･･
あなたまで敵にしては､私は戦えません
<!-- lit: TODO -->
‖

**Hannibal:** {font_0}うむ､それでアリオーン殿は
どうされたのだ？
<!-- lit: TODO -->
**Altena:** {pause 16}兄･･･いや､アリオーンは
私のいうことに耳をかそうとしません､
できれば将軍から説得してほしいのです{wait_press}
<!-- lit: TODO -->
**Hannibal:** {scroll_all}
姫が言って無理なら他に方法はあるまい
‖

アリオーン殿は
武人として死にたいのだろう､
もはやあきらめることだ\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}しか⅛しハンニバル将軍！
<!-- lit: TODO -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}きもちはわかる･･･
だがな､男とはそういうものだ
‖

アリオーン殿は
姫に無様な姿を見せたくないのだろう､
わかってやることだ･･･アルテナ姫{wait_press}
<!-- lit: TODO -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`

@left Julia
@right Seliph
**Julia:** {font_0}セリス様､おけがはありませんか
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ああ､大丈夫だ
ユリアこそ､気をつけるんだよ
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん？　どうしたの？
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}いえ､何でもありません･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}今日のユリアは少しおか⅛しいよ
何か気になることでもあるの？
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}･･･なんだか不安なんです･･･
セリス様と離ればなれになって､
もう二度と会えないような気がします‖

わたし･･･恐いのです･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}大丈夫だよユリア
‖‖

前にも言っただろう
ボクはユリアを守る､そう決めたんだ
だから信じてほしい‖
<!-- lit: TODO -->

**Julia:** {font_0}ええ･･･信じています･･･
ごめんなさい､セリス様･･･
わたし､困らせてばか⅛りで\
<!-- lit: TODO -->
**Seliph:** {pause 16}長い旅で､つかれが出たんだよ
‖‖

この戦いが終われば
ミ⅛レトスの自由都市へ行くから
そこでしばらく休むといい‖

あっ､そうだ
二人で街へ買い物に行こうか､
ユリアが好きな物を買ってあげる‖

でも､あまり高い物はだめだよ
レヴィンにしかられるからね
<!-- lit: TODO -->
‖

**Julia:** {font_0}セリス様ったら･･･
でも､うれしい･･･ありがとう･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}やっと笑ってくれたね､よかった
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様､少しだけ目を閉じて･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん？　･･･どうしたの･･･？
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に魔法防御を高める
マジックシールドの呪文をかけます
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}えっ！？　でもその呪文を使うと
ユリアが危険じゃないのか？
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
大丈夫です･･･
わたしの最後のわがままだと思って
言うとおりにしてください
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ユリア･･･
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に､
どうか神のご加護がありますように･･･
<!-- lit: TODO -->
{wait_press}

### Talk Laylea-Charlot
<!-- trigger: Talk: Laylea → Charlot -->

#### `LayleaCharlotTalk`

@left Laylea
@right Charlot
**Laylea:** {font_0}あなた､シャルローって言うんだってね
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}えっ･･･お姉さんは？
<!-- lit: TODO -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}あたしはレイリアよ
シャルローは踊り子って見たことないの？
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}うん･･･ボクはまだ･･･
<!-- lit: TODO -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}うふっ､
またヒマな時にでもいらっしゃいね
あたしの踊りをみせてあげるから\
<!-- lit: TODO -->
**Charlot:** {pause 16}{font_0}う､うん･･･
<!-- lit: TODO -->
{wait_press}

### Talk Lene-Coirpre
<!-- trigger: Talk: Lene → Coirpre -->

#### `LeneCoirpreTalk`

@left Lene
@right Coirpre
**Lene:** {font_0}あなたはコープルでしょう
<!-- lit: TODO -->
**Coirpre:** {pause 16}{font_0}あっ､う､うん･･･
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルも孤児なんだってね
小さいころの記憶はないの？
<!-- lit: TODO -->
**Coirpre:** {pause 16}{font_0}うん､ぜんぜんない
父さんがダーナの街でひろってくれた時
ボクはまだ赤んぼうだったって･･･{wait_press}
<!-- lit: TODO -->
**Lene:** {scroll_all}
{font_0}あなたもダーナで！？
<!-- lit: TODO -->
**Coirpre:** {pause 16}{font_0}リーンさんはダーナを知っているの？
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
{font_0}わたしはあの街の修道院で育ったのよ
‖

二つくらいの時かな､
踊り子らしい若い女の人が
修道院に預けて行ったんだって‖

わたしが踊り子になったのはね､
‖

いつの日か
お母さまにめぐり会えるかも知れないと
思ったからなの‖

だから､恥ずか⅛しいけど､
自分でおぼえたのよ
<!-- lit: TODO -->
**Coirpre:** {pause 16}{font_0}ふーん､リーンさんってえらいんだね
ボク､少し誤解をしていたみたいだ
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルは踊り子がきらいなのね
<!-- lit: TODO -->
**Coirpre:** {pause 16}{font_0}うん､きらいだった
でも､リーンさんは好きだよ
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
{font_0}ふふっ､ありがと､コープル
<!-- lit: TODO -->
{wait_press}

### Talk Patty-Coirpre
<!-- trigger: Talk: Patty → Coirpre -->

#### `PattyDaisy_CoirpreCharlotTalk`

@left Patty
@right Coirpre
<!-- speaker: Patty / Daisy -->
**Patty:** {font_0}ふーん､あんたが{child_name Coirpre}？
‖

ハンニバル将軍の子だというから
どんなすごい人かと思ったら
なーんだ､ただの子供か･･･\
<!-- lit: TODO -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}きみだって子供じゃないか
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}あら､失礼しちゃうわね
あたしが子供に見えるとでも言うの
<!-- lit: TODO -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}うん､見えるよ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}うっ･･･あんた･･･かわいくない！
<!-- lit: TODO -->
{wait_press}

### Talk Seliph-Hannibal
<!-- trigger: Talk: Seliph → Hannibal -->

#### `SeliphHannibalTalk`

@left Seliph
@right Hannibal
**Seliph:** {font_0}ハンニバル将軍ですね
つまらぬ戦いをしてしまいました
おわびいたします\
<!-- lit: TODO -->
**Hannibal:** {pause 16}{font_0}セリス殿か･･･
息子を助けてくれたそうだな
わしこそ､わびねばならぬ･･･{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
将軍はトラキアの盾とまで言われた
名誉ある武人です
‖

それを人質を取ってまで戦わせるとは･･･
トラバント王のやり方は卑劣すぎます
<!-- lit: TODO -->
**Hannibal:** {pause 16}{font_0}あの男も哀れなのだ
人を裏切り続けてきたから
誰も信じることができなくなった‖‖

だがあれでは､
人の心はついては行くまい･･･
<!-- lit: TODO -->
‖

**Seliph:** 将軍､どうか若い私たちを
おみちびきください
私たちには将軍の力が必要なのです\
<!-- lit: TODO -->
**Hannibal:** {pause 16}{font_0}うむ､
わしのような老人でよければ力になろう
セリス殿､よろしくたのむぞ{wait_press}
<!-- lit: TODO -->

## Events

### Hawk Visits Lutetia
<!-- trigger: Enters castle: Hawk at Lutetia -->

#### `HawkLutetiaVisit`

@left CivilianYoungMan
@right Hawk
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ヘヘヘ･･･♥
<!-- lit: TODO -->
**Hawk:** {pause 16}･････？
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}オイラ､このあいだ広場の木の下で
女の子に告白されちゃってさ･･･
‖

あんたにも､
このハッピーな気分を分けてあげたいな
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}･･････
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}そうだ！　あんた解放軍の人だろ
村に伝わる秘伝の書とクスリをあげるよ！
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}ど､どうも･･･
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
恋っていいよね･･･
あんたも恋をしなよ
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1
<!-- trigger: Visit: village 1, 2, 3 or 4 (village 4 not by Jeanne or Hermina) -->

#### `Village1`

@right Civilian2
<!-- speaker: Villager -->
{font_0}このあたりの村々は
もともとレンスター王家の領土として
平和に暮らしておりました‖

ところが前の戦いの後､
トラキア軍に占領されてしまったのです
<!-- lit: TODO -->
{wait_press}

#### `Village2`

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}トラバント王は冷酷な男じゃが
アリオーン王子とアルテナ王女は
とてもやさしい子供達じゃ‖

二人は幼いときから仲が良くてのぉ
不幸なことにならなければよいが･･･
<!-- lit: TODO -->
{wait_press}

#### `Village3`

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}カパトギアのハンニバル将軍は
トラキア⅛でも一･二をあらそう名将でね
‖

若いときから戦場を駆け回っていたから
結婚はしていないけど､
十数年前に孤児を助けてね‖

実の子供のように育ててきたんだ
本当におやさしい方だよ
<!-- lit: TODO -->
{wait_press}

#### `Village4`

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}ルテキアのディスラー将軍は
トラバント王のこしぎんちゃくさ
‖

力もないくせにいばりちらす､
まったくイヤな野郎なんだ！
<!-- lit: TODO -->
{wait_press}

### Village 4: Special
<!-- trigger: Visit: village 4 by Jeanne or Hermina -->

#### `Village4Special`

@left Shannan
{right}{open_box}{load_unit1_portrait}\
<!-- speaker: Shannan Impostor -->
**Shannan:** 美しい･･･
<!-- lit: TODO -->
<!-- speaker: Visitor -->
{right}{pause 16}え････？
<!-- lit: TODO -->
{wait_press}
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}あっ､これは失礼
実は私は
イザークのシャナン王子という者だが‖

あなたがあまりに美しいので
つい声をかけてしまった
‖

ところで､もしよければ
ディナーでもご一緒にどうかな？
うまい店を知っているのだが･･･\
<!-- lit: TODO -->

<!-- speaker: Visitor -->
{right}{pause 16}{font_0}････････
<!-- lit: TODO -->
{wait_press}
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}どうしたのです？
私がシャナン王子と知って
かたくなっていらっしゃるのかな？‖

大丈夫､私はこう見えても
庶民とのふれあいを大切にしているから
<!-- lit: TODO -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}･･･そう･･･あなたが･･･
じゃ､バルムンクを見せてよ
一度､見てみたかったの{wait_press}
<!-- lit: TODO -->
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}えっ！　バ､バルムンク？
ああ､バルムンクね･･･
‖

こ､これさ･･･
竜をほってある盾なんだよ･･･
‖

それより､どうだい？
ディナーのほうは
<!-- lit: TODO -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}ばかね！
バルムンクは盾なんかじゃないわ
‖‖

それにシャナン様はもっとステキな方よ！
<!-- lit: TODO -->
‖

<!-- speaker: Shannan Impostor -->
**Shannan:** {font_0}ま､まさかお前･･･解放軍の戦士！！？
‖

ご､ごめんよ､
シャナン様のなまえを使うと
女の子はイチコロだったもんだからさ‖

この盾をやるから見逃してくれよっ
<!-- lit: TODO -->
{pause 30}{scroll}

<!-- speaker: Visitor -->
{close_box}{unload_portrait}{right}{font_0}まったく､なんて人なの！
でもまあ､いいわ
盾なら守備力のたしになるし･･･{wait_press}
<!-- lit: TODO -->

### Village 5: If Musar Lives
<!-- trigger: Visit: village 5; if Musar is alive -->

#### `Village5MusarAlive`

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}うわさできいたけど､
帝国から援軍がくるらしいぜ
‖

指揮官はムーサーという
シレジアの騎士で､
父親を反乱軍に殺されたそうだ‖

あんたたちを憎んでいるようだから､
気をつけなよ
<!-- lit: TODO -->
{wait_press}

### Village 5: If Musar Is Dead
<!-- trigger: Visit: village 5; if Musar is dead -->

#### `Village5MusarDead`

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}へぇー､あんたらすごいな
帝国からやってきた援軍を
やっつけたのかい{wait_press}
<!-- lit: TODO -->

### Village (Barrier Ring)
<!-- trigger: Visit: Barrier Ring village -->

#### `VillageBarrierRing`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}グルティアに暗黒教団の司祭が
来ているという話は本当じゃろうか
‖

トラバント王のきもちも
分か⅛らぬではな⅛いが､
‖

ロプト教団と手を結ぶことだけは
ぜったいにしてはならぬのに･･･
ああっ､王もはやまったことを！‖

おぬしにこのバリアリングをやるゆえ
たのむ､トラキアを救って下され！
<!-- lit: TODO -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Altena-Arion
<!-- trigger: Combat: Altena vs Arion -->

#### `AltenaArionBattleQuote`

@left Altena
@right Arion
**Altena:** 兄上､もうやめて下さい
こんな戦いになんの意味があるのです！
<!-- lit: TODO -->
**Arion:** {pause 16}アルテナか･･･元気そうだな
おまえと戦えるなら私も本望だ
手加減はしないぞ‖‖

さあ､かかってこい！！
<!-- lit: TODO -->
‖

**Altena:** 兄上･･･
<!-- lit: TODO -->
{wait_press}

### Battle Altena
<!-- trigger: Combat: anyone vs Altena; once (skipped if Leif or Finn's own pre-fight scene played) -->

#### `AltenaBattleQuote`

@right Altena
{font_0}やめろ！
お前などにこの私は倒せない！
<!-- lit: TODO -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion; once (skipped if Altena's or Seliph's own pre-fight scene played) -->

#### `ArionBattleQuote`

@right Arion
{font_0}ふっ･･･おろかな･･･
この天槍グングニルが､
目に入らないと見える･･･{wait_press}
<!-- lit: TODO -->

### Battle Distler
<!-- trigger: Combat: anyone vs Distler; once -->

#### `DistlerBattleQuote`

@right DialogueDistler
{font_0}なに･･･反乱軍か！？
くそ､油断したわ！
<!-- lit: TODO -->
{wait_press}

### Battle Finn-Altena
<!-- trigger: Combat: Finn vs Altena -->

#### `FinnAltenaBattleQuote`

@left Altena
@right AdultFinn
**Altena:** 悪いが死んでもらう､許せよ･･･
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}！　･･･ア､アルテナ様･･･！？
やはりあなたは･･･
<!-- lit: TODO -->
{wait_press}

### Battle Finn-Travant
<!-- trigger: Combat: Finn vs Travant -->

#### `FinnTravantBattleQuote`

@left TravantCh09
@right AdultFinn
<!-- speaker: Travant -->
**TravantCh09:** 貴様はフィンか､久しぶりだな
まだしぶとく生きていたか
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}トラバント王､わが主君のうらみ､
今日こそ晴らさせてもらうぞ！
<!-- lit: TODO -->
{wait_press}
**TravantCh09:** {scroll_all}
<!-- speaker: Travant -->
{font_0}ははは､笑わせるな
貴様のようなザコに何ができる！
死ぬのは貴様の方だ！！{wait_press}
<!-- lit: TODO -->

### Battle Hannibal
<!-- trigger: Combat: anyone vs Hannibal; once -->

#### `HannibalBattleQuote`

@right Hannibal
{font_0}やはり戦わねばならぬのか･･･
これもトラキアのため･･･
しかたあるまい･･･{wait_press}
<!-- lit: TODO -->

### Battle Judah
<!-- trigger: Combat: anyone vs Judah; once -->

#### `JudahBattleQuote`

@right Judah1
{font_0}おのれ･･･なにが解放軍だ･･･
この世に光など必要ない
‖

ロプトウス様の闇が､
全てを支配するのだ！
<!-- lit: TODO -->
{wait_press}

### Battle Cnut
<!-- trigger: Combat: anyone vs Cnut; once -->

#### `CnutBattleQuote`

@right DialogueCnut
{font_0}この城はハンニバル様より
お預か⅛りしたもの
‖

この命にかけても､
わたしはせぬぞ！
<!-- lit: TODO -->
{wait_press}

### Battle Leif-Altena
<!-- trigger: Combat: Leif vs Altena -->

#### `LeifAltenaBattleQuote`

@left Altena
@right Leif
**Altena:** {font_0}おまえはレンスターの王子だな
わが国を奪うつもりか！
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}ま､待ってください！
あなたと私は･･･
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
言うな！　戦場にざれ言は無用だ！！
<!-- lit: TODO -->
{wait_press}

### Battle Leif-Travant
<!-- trigger: Combat: Leif vs Travant -->

#### `LeifTravantBattleQuote`

@left TravantCh09
@right Leif
<!-- speaker: Travant -->
**TravantCh09:** {font_0}ククク･･･
貴様がキュアンのこせがれか
‖

ブルームも間抜けな男よ
さっさと殺しておけばよいものを
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}トラバント､やっとめぐり会えた･･･
私は･･･この日が来るのを
どんなに待ち望んだことか･･･‖‖

貴様をこの手で殺すことだけをゆめみて
私は生きてきたのだ！！
<!-- lit: TODO -->
‖

<!-- speaker: Travant -->
**TravantCh09:** {font_0}ふっ･･･おろかな･･･
ゲイボルグも使えぬおまえに
このわしが倒せるものか！‖

死ねっ小僧！
おまえもキュアンと同じようにな！
<!-- lit: TODO -->
{wait_press}

### Battle Musar
<!-- trigger: Combat: anyone vs Musar; once -->

#### `MusarBattleQuote`

@right DialogueMusar
死ね､反乱軍ども！
帝国に逆らう者は､
死あるのみだ！{wait_press}
<!-- lit: TODO -->

### Battle Seliph-Arion
<!-- trigger: Combat: Seliph vs Arion -->

#### `SeliphArionBattleQuote`

@left ArionCh09
@right Seliph
<!-- speaker: Arion -->
**ArionCh09:** {font_0}おまえがセリス皇子か､
うむ､相手にとって不足はない
お手合わせ願おうか･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}アリオーン王子！
あなたはまだわからないのか！！
<!-- lit: TODO -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
{font_0}もう何も言うな！
行くぞ､セリス
このグングニルを受けてみよ！{wait_press}
<!-- lit: TODO -->

### Battle Travant
<!-- trigger: Combat: anyone vs Travant; once (skipped if Leif or Finn's own pre-fight scene played) -->

#### `TravantBattleQuote`

@right Travant
{font_0}はっはっは､
反乱軍のざこどもよ
わしがトラバントだ‖

めいどのみやげに､
よくおぼえておけよ！
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Arion
<!-- trigger: Defeated: Arion -->

#### `DeathQuote/Gen2EnemyNPC/ArionCh09`

@right Arion
{font_0}な､なに･･･そんなことが･･･
くっ､無念だ･･･アルテナ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Distler
<!-- trigger: Defeated: Distler -->

#### `DeathQuote/Gen2EnemyNPC/Distler`

@right DialogueDistler
{font_0}トラバント様････
････おゆるしを･･･
<!-- lit: TODO -->
{pause 200}\

### Death Hannibal
<!-- trigger: Defeated: Hannibal -->

#### `DeathQuote/Gen2EnemyNPC/Hannibal`

@right Hannibal
息子よ･･･生きのびてくれ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Judah
<!-- trigger: Defeated: Judah -->

#### `DeathQuote/Gen2EnemyNPC/Judah`

@right Judah1
{font_0}ふはは･･･
ロプトウス様が復活なされば
･･･お前らなど･･･{pause 200}\
<!-- lit: TODO -->

### Death Cnut
<!-- trigger: Defeated: Cnut -->

#### `DeathQuote/Gen2EnemyNPC/Cnut`

@right DialogueCnut
{font_0}ハンニバル様･･･お許し下さい
<!-- lit: TODO -->
{pause 200}\

### Death Musar
<!-- trigger: Defeated: Musar -->

#### `DeathQuote/Gen2EnemyNPC/Musar`

@right DialogueMusar
{font_0}グランベル帝国･･･ばんざい！
<!-- lit: TODO -->
{pause 200}\

### Death Travant
<!-- trigger: Defeated: Travant -->

#### `DeathQuote/Gen2EnemyNPC/TravantCh09`

@right Travant
{font_0}トラキアよ･･･
わが愛しき大地よ･･･ぐふっ
<!-- lit: TODO -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `UnusedAltenaArionBattleQuote`

@left ArionCh09
@right Altena
<!-- speaker: Arion -->
**ArionCh09:** {font_0}アルテナよ､
えんりょなしにかかってこい
おまえと戦えるなら私も本望だ\
<!-- lit: TODO -->
**Altena:** {pause 16}兄上､どうしてもダメなのか！
<!-- lit: TODO -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
見苦しいぞアルテナ
おまえも騎士なら､いさぎよく戦え
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}くっ･･･兄上･･･
<!-- lit: TODO -->
{wait_press}

#### `UnusedAltenaArionDeathQuote`

@right Arion
{font_0}アルテナ､強くなったな･･･
おれは･･･アルテナ･･･
<!-- lit: TODO -->
{wait_press}
