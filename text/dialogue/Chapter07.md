# Chapter 7

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans east to northern Thracia. -->

#### `WorldMap1`

{font_0}セリス皇子率いる解放軍の活躍は
帝国の圧政に苦しむ人々を勇気づけ､‖

各地で住民の反乱が相次いだ｡
<!-- lit: TODO -->
‖

だが､その多くは
まとまりのないまま簡単に撃破され､‖

大勢の人々が
帝国兵の犠牲となっていた｡‖
<!-- lit: TODO -->

<!-- direction: Leinster is marked; Leif's portrait fades in, then Finn's, and both fade out with the scroll. -->
トラキア半島のレンスター王国では
{wmm [132, 84], WMM_Slot0, WMM_LeinsterCh07}‖

{wm_load_portrait WM_PortraitSlot1, PortraitLeif}{wm_fade_in_portrait WM_PortraitSlot1, [140, 20]}{font_0}キュアンの子､リーフ王子が
{wm_load_portrait WM_PortraitSlot2, PortraitAdultFinn}{wm_fade_in_portrait WM_PortraitSlot2, [88, 80]}{font_0}フィンにたすけられて挙兵したが､‖

ブルーム王の大軍の前に惨敗をきっし､
敵地の中に孤立していた｡{wait_press}{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: TODO -->

<!-- direction: The Aed is marked and Kutuzov's portrait fades in; then Dahna, with Bramsel's and Javarro's portraits as they are named. -->
{wmm [60, 20], WMM_Slot0, WMM_Aed}{font_0}イード砂漠を支配する神殿には
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKutuzov}{wm_fade_in_portrait WM_PortraitSlot1, [100, 7]}{font_0}ロプト教団のクトゥーゾフ､{clear_wmm WMM_Slot0}‖

{wmm [20, 76], WMM_Slot0, WMM_Dahna}{font_0}オアシスの街ダーナには
‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBramsel}{wm_fade_in_portrait WM_PortraitSlot2, [62, 68]}商人上がりのブラムセルと
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJavarro}{wm_fade_in_portrait WM_PortraitSlot3, [10, 91]}傭兵隊長ジャバ⅛ロー､{clear_wmm WMM_Slot0}‖
<!-- lit: TODO -->

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 28}\

<!-- direction: The camera pans south to Mergen. -->

#### `WorldMap2`

<!-- direction: Mergen is marked, and Ishtore's and Liza's portraits fade in with their names; then Ulster, with Bloom's portrait and his niece's (Tine's or Linda's). -->
{wmm [52, 124], WMM_Slot0, WMM_Mergen}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitDialogueIshtore}{wm_fade_in_portrait WM_PortraitSlot1, [24, 59]}{font_0}メルゲン城にはイシュトー王子と
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLiza}{wm_fade_in_portrait WM_PortraitSlot2, [75, 96]}有能なる女将軍ライザ､{clear_wmm WMM_Slot0}‖

{wmm [124, 100], WMM_Slot0, WMM_UlsterCh07}王都アルスターには
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot3, [117, 32]}{font_0}レプトール公爵の息子､ブルームと‖

{asmc rlASMCLoadTineOrSubUnit}{asmc rlASMCLoadDialogueUnit1Portrait}{wm_fade_in_portrait WM_PortraitSlot4, [163, 82]}{font_0}その姪である､女魔道士{clear_wmm WMM_Slot0}{unit1_name}‖
<!-- lit: TODO -->

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{pause 28}\

<!-- direction: The camera pans north. -->

#### `WorldMap3`

<!-- direction: Ribaut is marked; Seliph's portrait fades in as the first box ends. -->
{wmm [140, 52], WMM_Slot0, WMM_RibautCh07}{font_0}そして､リボーの街ではセリスを
始めとするイザーク解放軍の戦士達が､{clear_wmm WMM_Slot0}{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [100, 48]}‖

{font_0}はるか彼方にあるレンスターの仲間を
救うべく旅立とうとしていたのである｡‖
<!-- lit: TODO -->

それぞれのむねに思いを秘めて
‖

今､セリスたちの新たなる戦いが
始まろうとしていた｡‖
<!-- lit: TODO -->

{wm_fade_out_portrait WM_PortraitSlot1}{pause 20}\

## The Opening: Leinster, Ulster, Aed, Ribaut
<!-- act: Aed -->
<!-- trigger: Chapter start -->
<!-- setting: MULTIPLE — LEONSTER, ULSTER, AED, RIBAUT -->

### Leinster
<!-- setting: INT. LEONSTER CASTLE — THRONE ROOM -->
<!-- direction: The map opens on Leinster with Finn walking up the map to the castle gate; the castle name Leinster appears (green), then plays over the throne-room background, with the map exited. Afterwards Finn, Nanna (or Jeanne) and Leif walk in from the south in turn, as the player's units. -->

#### `Opening1`

@left Leif
@right AdultFinn
**Leif:** {font_0}フィン､状況はどうだ？
先発した部隊からの連絡はまだか
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}･･･残念ながら反乱は失敗しました
アルスターの攻略に向かった部隊は全滅
‖‖

もはやわれらの兵は､
一人も残っていません
<!-- lit: TODO -->
‖

**Leif:** そんな･･･
やっとチャンスが来たというのに､
すべてはムダだったのか･･･‖

くそっ､ブルームめ､
次は私が相手になってやる！
<!-- lit: TODO -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ王子､落ちついて下さい
まだ終わったわけではありません
レヴィン様との約束があるのです‖‖

セリス様の解放軍が
レンスターに向かうから､それまでは､
なんとしても持ちこたえるのだと‖
<!-- lit: TODO -->

**Leif:** セリス皇子･･･
父上の親友だったシグルド公子と
皇女ディアドラ様の遺児だという･･･‖

お会いしたい･･･彼と力をあわせれば､
帝国の圧政に苦しむ人々を
救えるかもしれない{right}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right Nanna
<!-- direction: The words are the same). -->
<!-- speaker: Nanna (or Jeanne) -->
そうですよ､リーフ様､いまここで
あなたまで失えば､兵士達はそれこそ
犬死となってしまいます‖‖

とりあえず今はこの城を捨てて､
西の教会あたりに身を隠しましょうよ
<!-- lit: TODO -->
‖

**Leif:** そうだな････
それも一つの手かもしれない
‖

わかった､いずれにしても､
もう少しがんばってみよう
せめて､セリス皇子と会うまではな･･･{wait_press}
<!-- lit: TODO -->

### Ulster
<!-- setting: INT. ULSTER CASTLE — HALLWAY -->
<!-- direction: The castle name Ulster appears (red). -->

#### `Opening2`

@left Bloom
@right Philip
**Bloom:** {font_0}どうしたというのだ
なぜあんな､小さな城も攻略できぬ？
きさまら､まじめにやっておるのか！\
<!-- lit: TODO -->
**Philip:** {pause 16}はぁ･･･しか⅛し､
敵の防衛線を突破するのは､
きわめて困難で･･･‖‖
<!-- lit: TODO -->

**Bloom:** ばかもの！
言い訳などききたくもないわ
さっさとレンスター城を落とすのだ！‖

グズグズしてると
イザークの反乱軍がやってくるぞ！
<!-- lit: TODO -->
**Philip:** {pause 16}はっ､すぐに出撃いたします
<!-- lit: TODO -->
{wait_press}

### Aed: The Thief
<!-- setting: INT. AED SHRINE — TREASURY -->
<!-- direction: Patty (or Daisy) walks in as a thief by a scripted route. -->

#### `Opening3`

@right Patty
<!-- speaker: Patty (or Daisy) -->
{font_0}ウワサどおり､宝物がいっぱいあったな
ひさびさに､いい仕事できちゃった
‖

なーんて､ゆっくり見てる場合じゃないか！
さっさと逃げようっと
<!-- lit: TODO -->
{wait_press}

#### `Opening4`

@left Shannan
@right Patty
**Shannan:** {font_0}おい､待て､他のものは良いが､
その剣だけは私によこせ
<!-- lit: TODO -->
<!-- speaker: Patty (or Daisy) -->
**Patty:** {pause 16}なによあんた
人の稼ぎをよこどりするつもり？
‖‖

いやだよ､この剣は
いちばん苦労したんだからね
ばーか､ほしかったらここまでおいで‖
<!-- lit: TODO -->

**Shannan:** ま､まて！
<!-- lit: TODO -->
{wait_press}

### Aed: Kutuzov
<!-- setting: INT. AED SHRINE — HALLWAY -->
<!-- direction: Afterwards the Aed units appear at the shrine (20, 5), and the Aed leader at (20, 3). -->

#### `Opening5`

@left DialogueKutuzov
@right Sandima
**Kutuzov:** {font_0}なに？
宝物殿が盗賊に荒らされただと？
‖

バルムンクまで奪われたというのか！？
ばかものっ､すぐに後を追え！
<!-- lit: TODO -->
**Sandima:** {pause 16}ははっ､
しか⅛しクトゥーゾフ様
‖‖

あなたの暗黒魔道なら
盗賊など一撃のもとに
ほうむりされるのでは？‖
<!-- lit: TODO -->

**Kutuzov:** フェンリルの魔法か･･･
わかっておるが､見あたらぬのじゃ
部下に命じて探させておるが･･･\
<!-- lit: TODO -->
**Sandima:** {pause 16}わか⅛りました
では､われわれと傭兵どもとで､
おいかけましょう‖‖

ご心配はいりません
奪われた宝物は
すぐに取り返してまいります{wait_press}
<!-- lit: TODO -->

### Ribaut
<!-- setting: INT. RIBAUT CASTLE — THRONE ROOM -->

#### `Opening6`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レンスターに行くには､
この広大な砂漠を
こえなければならないのか\
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･その上､イードの神殿は
ロプト教団に支配され､
‖‖

暗黒魔道士どもが､
砂漠を行く者を容赦なくおそうという
‖

いまやイード砂漠は､
死の砂漠と呼ばれている
<!-- lit: TODO -->
‖

**Seliph:** それでは旅人達が困っているだろう
なんとかイードの神殿を
制圧できないものだろうか\
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふっ･･･そう言うと思った
方法はあるさ､だが､容易なことでない
かなりの犠牲を覚悟せねばならないぞ‖‖
<!-- lit: TODO -->

**Seliph:** それはわかっている
でも､すててはおけないよ
‖

シャナンのことも気がか⅛りだし､
まずはイードの攻略をめざそう
すべてはそれからだ！{wait_press}
<!-- lit: TODO -->

## Bramsel Waits

### Bramsel Waits
<!-- trigger: Turn 2, Dahna phase; once -->

#### `BramselWaiting1`

@left Soldier2
@right DialogueBramsel
<!-- direction: Castle banner appears. -->
**Soldier2:** {font_0}ブラムセル様
イザークの反乱軍が動き出したようです
<!-- lit: TODO -->
**Bramsel:** {pause 16}反乱軍だと？
れいのセリスとかいう小僧か？
ふふふ･･･これは面白い‖‖

ヤツの首には
高い賞金がかかっているからな､
なんとしてもわが手でしとめたいものよ‖
<!-- lit: TODO -->

よし､良い方法がある､しばらくは
国境をとざして､ようすをみよ
ヤツらが戦いつかれたときがチャンスだ‖

ジャバ⅛ローの傭兵隊に､
準備をおこたるなと言っておけ！
{wait_press}
<!-- lit: TODO -->

### Bramsel Waits Again
<!-- trigger: Turn 2, Dahna phase; once, right after the first Bramsel scene -->

#### `BramselWaiting2`

@left Lene
@right Ares
**Lene:** {font_0}なんだか､さわがしくなってきたわね
もしか⅛して､戦争でも始まったの？
<!-- lit: TODO -->
**Ares:** {pause 16}そんなたいそうなものじゃない
イザークの反乱軍にそなえて､
準備をしているだけだ‖‖
<!-- lit: TODO -->

**Lene:** そう､良かった
アレスも行くのかなって､
ちょっと心配しちゃった\
<!-- lit: TODO -->
**Ares:** {pause 16}戦いになれば俺も行く､傭兵だからな
それに､反乱軍を指揮してるのは
あのシグルドの息子だというし･･･‖‖

できれば俺の手で､倒したいと思ってる
父上のかたきだからな･･･
<!-- lit: TODO -->
‖

**Lene:** あはは､まだそんな事を言ってる
バカね､
‖

あなたのお父さんも､
そのシグルドっていう人も
騎士だったんでしょ‖

だったら人殺しが仕事じゃない
‖

あたしだって､いやらしい男達の前で
踊るのはイヤだけど
これも仕事だからとガマンしてるの‖

生きて行くためにはしかたないじゃない
それを逆うらみするなんて､
男らしくないと思うな\
<!-- lit: TODO -->
**Ares:** {pause 16}{child_name Lene}{font_0}･･･わかったよ
もう少しかんがえてみる
俺だって･･･わかっているさ･･･{wait_press}
<!-- lit: TODO -->

## Aed Seized
<!-- trigger: Seize: Aed -->
<!-- setting: INT. AED SHRINE — HALLWAY -->

#### `AedSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}ここがイードの神殿･･･
すごい荒れようだ･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ロプト帝国の末裔は長い間､
この神殿の地下に隠れ住んでいた
‖‖

地上に出れば迫害され､
火あぶりにされてしまうからだ
‖

彼らとて最初から
悪人ではなかったのだろうが､
長い年月が彼らを悪魔に変えた‖
<!-- lit: TODO -->

**Seliph:** ･･･先祖が帝国に協力したとしても､
その子孫にまで
罪がおよぶなんてひどすぎる‖

それなのに､
暗黒教団とか､邪神の一族とか言われて
辛かっただろうな‖

このカベの落書き､
子供が書いたようだけど
暗黒神の復活を願っている‖

彼らにとっては
ロプトウスこそが唯一の神なのか･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､セリス
善悪はそう簡単にはかれるものではない
‖‖

憎むべきは悪しき心であって人ではない
そのことだけは忘れるなよ･･･
<!-- lit: TODO -->
{wait_press}

## Mergen Reinforcements
<!-- act: Mergen -->
<!-- trigger: Dahna phase; if Aed is seized; once -->

#### `MergenSpawn1`

@left DialogueBramsel
@right DialogueJavarro
<!-- direction: Bramsel on the left, Javarro on the right. -->
**Bramsel:** {font_0}イードが落ちたか
ふふふ･･･これは都合がよい
よし､国境をあけろ‖
<!-- lit: TODO -->

ヤツらを先に進ませるのだ
どのみちメルゲンは落とせまい
つかれたところをわれらが背後から叩く‖
<!-- lit: TODO -->

ククク､これほど簡単な話はあるまい
のお､ジャバ⅛ローよ
<!-- lit: TODO -->
**Javarro:** {pause 16}ふっ､あいかわらずですな
ブラムセルどのは･･･
<!-- lit: TODO -->
‖‖

まあ､われらも傭兵
金さえいただければ不服はない
ぞんぶんに働いて見せましょう{wait_press}
<!-- lit: TODO -->

#### `MergenSpawn2`

@left DialogueIshtore
@right DialogueLiza
<!-- direction: Ishtore on the left, Liza on the right. -->
**Ishtore:** {font_0}なに､反乱軍がイードを制圧しただと？
うむ､ライザ､おまえはどう思う？
<!-- lit: TODO -->
**Liza:** {pause 16}彼らは､
レンスターの救援に向かうと思われます
<!-- lit: TODO -->
‖‖

お父上はレンスター攻略に
かか⅛りきりのご様子､
<!-- lit: TODO -->
‖

アルスターの背後に
敵をいれるのは危険です
<!-- lit: TODO -->
‖

ここは､われらが全軍をもって､
このメルゲンで迎え討つべきでしょう
<!-- lit: TODO -->
‖

**Ishtore:** そうだな･･･私は父上を
おたすけせねばならない､ライザ､
兵を指揮して守りを固めてくれるか\
<!-- lit: TODO -->
**Liza:** {pause 16}はい､おまかせ下さい！
<!-- lit: TODO -->
‖‖

**Ishtore:** おまえを危険な目にはあわせたくないが
他には信頼できる者がいない
すまないな､ライザ\
<!-- lit: TODO -->
**Liza:** {pause 16}これは･･･恐れ入ります
でも､私のことなど気にしてはなりません
<!-- lit: TODO -->
‖‖

イシュトー様こそ､どうかお気をつけて
それでは･･･
{pause 24}ライザ隊､出撃します！{wait_press}
<!-- lit: TODO -->

## Ares Threatens Bramsel
<!-- trigger: Dahna phase; if Mergen has spawned; once -->

#### `AresThreatensBramsel`

@left DialogueBramsel
@right Lene
**Bramsel:** {font_0}ほっほっほー､{child_name Lene}よ､
なかなかよい踊りだった
ほうびをやるからこっちへこい\
<!-- lit: TODO -->
**Lene:** {pause 16}しつれいね
用があるならあんたから来なさいよ！
{wait_press}
<!-- lit: TODO -->
**Bramsel:** {scroll_all}
ほほっ､気の強いところもまた可愛い
だが､口のきき方もおぼえねばならんぞ
{pause 8}おい､あの小娘をひっぱってこい！\
<!-- lit: TODO -->
**Lene:** {pause 16}な､なにをするのさ！
はなしてよ！　バカ！！
‖‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{play_sfx2b $E0}{pause 20}{play_song $41}{pause 15}\
@right Ares
やめろ！　きさまら！！
彼女から手を離せ
‖
<!-- lit: TODO -->

**Bramsel:** なんだ？　きさまは！？
たかが傭兵ふぜいで
わしにたてつくと言うのか！\
<!-- lit: TODO -->
**Ares:** {pause 16}{child_name Lene}に手出しをする者は､
この俺が許さない！
{wait_press}
<!-- lit: TODO -->
**Bramsel:** {scroll_all}
な､なんだと､くっ､くそぉ･･･
おい､だれか､こいつを始末しろ！
<!-- lit: TODO -->
**Ares:** {pause 16}おまえたちには
この剣が見えないのか
魔剣ミストルティンは人の血をほしがる‖‖

むざむざとえじきになりたいか
‖
<!-- lit: TODO -->

**Bramsel:** ま､魔剣ミストルティンだと！？
･･･き､きさま･･･まさか･･･
<!-- lit: TODO -->
**Ares:** {pause 16}そうだ
黒騎士アレスとは､俺のことだ
{wait_press}
<!-- lit: TODO -->
**Bramsel:** {scroll_all}
わ､わかった･･･すまん
ちょっとした冗談じゃ､もう二度と
この娘には手をださんから許してくれ\
<!-- lit: TODO -->
**Ares:** {pause 16}わかればいい
{child_name Lene}､大丈夫か？
‖‖
<!-- lit: TODO -->

{left}{close_box}{unload_portrait}
@left Lene
<!-- direction: Lene appears on left. -->
うん･･･アレス､ありがとう･･･
{pause 32}{scroll}
<!-- lit: TODO -->

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right DialogueBramsel
くっ､くそっ､バカにしおって､
いまにみておれよ･･･
{wait_press}
<!-- lit: TODO -->

## Mergen Seized
<!-- trigger: Seize: Mergen -->
<!-- setting: INT. MELGEN — GATE -->

#### `MergenSeized`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ようやくメルゲンまで来たな
セリス､レンスターはもうすぐだ
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィン､
こんな戦いが､いつまで続くのだろう
‖‖

あの女将軍も､イシュトー王子も
別に悪い人間ではないだろうに･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** だが､彼らは
民を苦しめるブルーム王を助けていた
‖

われらにとって
敵であることはまちがいない
‖

セリス､我々は
憎しみだけで戦っているのではないのだ
これは戦争なん⅛だぞ‖
<!-- lit: TODO -->

**Seliph:** {pause 16}そうだけど･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** ははは､まあいいさ
それがおまえのよいところだ
だが､いつまでも気にするな‖

今のわれらにはレンスター救出という
大きな目的があるのだからな
<!-- lit: TODO -->
**Seliph:** {pause 16}そうだったね､わかったよ､レヴィン
レンスターに行こう
すべては､それからだ{wait_press}
<!-- lit: TODO -->

## Ulster Reinforcements
<!-- act: Dahna -->
<!-- trigger: Any turn, Dahna phase, after Mergen is seized; once -->

#### `UlsterSpawn1`

@left DialogueBramsel
@right DialogueJavarro
**Bramsel:** {font_0}なんだと､メルゲンが落ちただと？
しまった､でおくれてしまったか！
だが､ヤツらもまだ立ち直ってはいまい‖

よし､今がチャンスだ
ジャバ⅛ロー隊出撃せよ！
‖

背後からすきをつき､
ヤツらを一人残らず､殺すのだ！
<!-- lit: TODO -->
**Javarro:** {pause 16}承知した！
<!-- lit: TODO -->
{wait_press}

#### `UlsterSpawn2`

@left Lene
@right Ares
**Lene:** {font_0}どうしても行くの？
あたしがこれほど頼んでも･･･
<!-- lit: TODO -->
**Ares:** {pause 16}ジャバ⅛ローには借りがある
ヤツは､おれをひろって､
育ててくれた･･･‖‖
<!-- lit: TODO -->

**Lene:** あの人は､あなたを利用しているだけよ
あたしは･･･アイツ､きらいよ
<!-- lit: TODO -->
**Ares:** {pause 16}･･･{child_name Lene}･･･だけどな･･･
<!-- lit: TODO -->
‖‖

**Lene:** もう､いいわよ･･･
そんなに､アイツがいいのなら
好きにしたらいいわ‖

あたし､もう知らないから！
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
**Ares:** {pause 16}{child_name Lene}･･･
<!-- lit: TODO -->
{wait_press}

#### `UlsterSpawn3`

@right DialogueBramsel
{font_0}くくく･･･アレスめ､行ったか･･･
バカなやつめ･･･
<!-- lit: TODO -->
{wait_press}

#### `UlsterSpawn4`

@left Bloom
@right Banba
**Bloom:** {font_0}ヴァンパ､フェトラ､エリウ！
出撃せよ
‖

おまえたちの恐ろしさを
ヤツらにたっぷりと見せてやれ！
<!-- lit: TODO -->
**Banba:** {pause 16}はっ､おまかせください､ブルーム様！
<!-- lit: TODO -->
‖‖

{close_box}{unload_portrait}
@right Fotla
ご期待にこたえてごらんにいれます
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
@right Eriu
反乱軍を撃滅せず⅛して､
おめおめ生きのびるつもりは
ございません！‖
<!-- lit: TODO -->

**Bloom:** うむっ､頼ん⅛だぞ
{child_name Tine}､{right}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right Tine
**Bloom:** お前も行ってくれるな
<!-- lit: TODO -->
**Tine:** {pause 16}･･･おじさまが望まれるなら･･･
<!-- lit: TODO -->
‖‖

**Bloom:** うむ､母親に先立たれ､
孤児になったおまえを
わしがひろって育ててやったのだ‖

その恩を忘れた訳ではあるまいな
<!-- lit: TODO -->
**Tine:** {pause 16}はい･･･
<!-- lit: TODO -->
‖‖

**Bloom:** よし､では行け､ヤツらは
わが息子のイシュトーまで殺した
恋人のライザもろともな‖

そのうらみ､おまえが晴らすのだ
<!-- lit: TODO -->
{wait_press}

## Ulster's Army: Bloom, Banba and Tine

### Bloom Charges
<!-- trigger: Any turn, Ulster phase, when Bloom's group acts; after Ulster has spawned; once -->

#### `BloomCharge`

@right Bloom
{font_0}よし､きさまらも行け
敵を一人残らず片付けるのだ！
{wait_press}
<!-- lit: TODO -->

### Banba
<!-- trigger: Any turn, Ulster phase, when Banba's group acts; once -->

#### `BanbaDialogue`

@right Banba
{font_0}フェトラ､エリウ､わかっているね
三人で協力するのを忘れるんじゃないよ
‖

セリスの首をあげるのは
あたしたちなんだ！
{child_name Tine}の部隊になんか､負けるものか{wait_press}
<!-- lit: TODO -->

### Tine (or Linda) Speaks
<!-- trigger: Any turn, Ulster phase, when her group acts; once -->

#### `TineLinda_Dialogue`

@right Tine
街の人達は彼らを解放軍とよぶ･･･
でも､イシュトー兄様は
殺されてしまった‖‖

わたしには､わからない･･･
どうすればいいの･･･
教えて､おかあさま･･･{wait_press}
<!-- lit: TODO -->

## Arthur and Tine
<!-- trigger: Talk: Arthur ↔ Tine; once -->
<!-- setting: EXT. — MAP, ARTHUR AND TINE -->
<!-- direction: Afterwards Tine (or Linda) joins the player and Tine/Linda is set as Seliph's talk target. -->

#### `ArthurAmid_TineLindaTalk`

@left Arthur
@right Tine
<!-- speaker: Arthur (or Amid) -->
**Arthur:** {font_0}まってくれ･･･
きみのそのペンダントは･･･
<!-- lit: TODO -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ？　これはかあさまの形見だけど･･･
<!-- lit: TODO -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** そうか！　きみは{child_name Tine}だね！
ああ､やっと会えた
<!-- lit: TODO -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ　あなたは？
<!-- lit: TODO -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** ほら､これを見て
きみと同じペンダント
幼いときから身につけていたものだ\
<!-- lit: TODO -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}あっ､ホント･･･でも､どうしてなの？
<!-- lit: TODO -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** おれの母は解放軍の戦士だった
戦いのあと､
おれを連れてシレジアに逃れたが‖

生まれたばか⅛りの妹とともに
何者かに連れ去られ､
おれにはこのペンダントだけが残った‖

最近になって､
連れ去ったのはアルスターの
ブルーム王だと知らされ､‖

母もすでに亡くなったときいた
でも､妹は･･･
{child_name Tine}は生きているはずだから‖

俺はお前に会いたくて､
･･･ここまできたんだ
<!-- lit: TODO -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}そんな･･･かあさまは
ブルームおじさまにムリヤリに･･･
知らなかった･･･‖‖

でも､それでわか⅛りました
かあさまの記憶は､あまりないけど､
いつも悲しげだったのはおぼえてる‖

あなたがにいさま･･･ああ･･･
<!-- lit: TODO -->
‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** {child_name Tine}､とにかく戦いはやめて､
俺達のところに来てほしい
話したいことはいっぱいあるんだ\
<!-- lit: TODO -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}はい､わたしも戦いたくはないもの
にいさまの言われるとおりにします
<!-- lit: TODO -->
{wait_press}

## Ares' Recruitment
<!-- trigger: Player phase; if Ulster has spawned; once -->

#### `AresRecruitment1`

@left DialogueBramsel
@right Lene
**Bramsel:** 小娘､先日は
よくもわしに恥をかかせてくれたな
たっぷりと礼をしてやるぞ\
<!-- lit: TODO -->
**Lene:** {pause 16}なによ､
あたしをどうするつもりよ
‖‖
<!-- lit: TODO -->

アレスがいなくなったら
急に強気になって､
あいかわらず卑劣な男ね‖
<!-- lit: TODO -->

でも､あんたの好きになんか､
させないわよ！
‖
<!-- lit: TODO -->

**Bramsel:** くっ､こいつめ！　まあいい
あとでたっぷりと思い知らせてやる
牢にでもぶちこんでおけ！\
<!-- lit: TODO -->
**Lene:** {pause 16}ああ･･････アレス･･･
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}\
<!-- lit: TODO -->

#### `AresRecruitment2`

@left DialogueJavarro
@right Ares
**Javarro:** {font_0}アレスよ､おまえほどの男が
あんな女にうつつを抜かすとは､
いったいどうしたことだ‖
<!-- lit: TODO -->

しか⅛し･･･まあいい
もうすんだことだ､忘れてやろう
<!-- lit: TODO -->
**Ares:** {pause 16}すんだこと？
ジャバ⅛ロー､それはどういう意味だ？
‖‖
<!-- lit: TODO -->

**Javarro:** フフフ･･･あの女はいまごろ､
ブラムセルにな･･･
<!-- lit: TODO -->
**Ares:** {pause 16}ま､まさか･･･ジャバ⅛ロー！
あんたはそれを知ってて
だまっていたのか！‖‖
<!-- lit: TODO -->

**Javarro:** 女は遊ぶだけにしておけ
おまえにはにあわん
<!-- lit: TODO -->
**Ares:** {pause 16}きさま！　･･･みそこなったぞ､
俺はダーナにもどる！
･････{child_name Lene}を取り戻す！‖‖
<!-- lit: TODO -->

**Javarro:** そうはいかぬ
俺の命令にそむく者は
誰であろうと容赦はしない‖
<!-- lit: TODO -->

アレス､たとえお前であろうとな
<!-- lit: TODO -->
**Ares:** {pause 16}くっ･･･あんたには世話になった
しか⅛し､それもこれまでだ
‖‖
<!-- lit: TODO -->

俺は行く､邪魔する者は
このミストルティンが相手になる！
‖
<!-- lit: TODO -->

**Javarro:** フッ､小僧！　つけあがるなよ！！
{wait_press}
<!-- lit: TODO -->

## Dahna Seized
<!-- trigger: Seize: Dahna; extra Ares scene if Ares is alive -->
<!-- setting: EXT. DAHNA — ALLEY -->

#### `DahnaSeized1`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}これがダーナの街･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}かつて､聖戦の時､
この地には自由解放軍の砦があった
‖‖

帝国の圧倒的な戦力の前に､
解放軍は敗退をかさね､
‖

最後にわずかばか⅛りの
兵士達が砦に立てこもった
‖

彼らは傷つき､
すでに最後の戦いを決意していた
だが､そのとき､奇跡がおこる‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
神が天よりまいおりて､
十二人の若者に不思議な武器と
力を授けたのだ‖

彼らはやがて十二聖戦士とよばれ､
解放軍を率いて戦うことになる
<!-- lit: TODO -->
‖

**Seliph:** 伝説の･･･ダーナ砦の奇跡だね
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､
そしていま､また奇跡はおこった
‖‖

ロプトウスの復活をまえにして､
聖戦士はふたたび､
よみがえりつつある･･･‖
<!-- lit: TODO -->

**Seliph:** え･･･？
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふふふ･･･まあいいさ､
今にわかる･･･
<!-- lit: TODO -->
{wait_press}

#### `DahnaSeized2`

@right Ares
{font_0}リーンは無事だろうか
はやくダーナの街へ行かなくては･･･
<!-- lit: TODO -->
{wait_press}

## Leinster Seized
<!-- act: Leinster and Ulster -->
<!-- trigger: Seize: Leinster -->
<!-- setting: EXT. LEONSTER -->

#### `LeinsterSeized`

@right Seliph
{font_0}よし､レンスター城は取り戻した
あとはアルスターだけだ
‖

みんな､もう少しの辛抱だ
がんばってくれ！
<!-- lit: TODO -->
{wait_press}

## Kutuzov Finds Fenrir
<!-- trigger: Turn 12, Aed phase; if Kutuzov is alive; once -->

#### `KutuzovFenrirFound`

@left Sandima
@right DialogueKutuzov
<!-- direction: Sandima (reused portrait for Kutuzov's Loptr subordinate) on the left, Kutuzov on the right. -->
**Sandima:** {font_0}クトゥーゾフ様､
フェンリルの魔道書がみつか⅛りました
<!-- lit: TODO -->
**Kutuzov:** {pause 16}なに？　やっとみつけたか！
ふふふ･･･これで奴等もおしまいじゃ
<!-- lit: TODO -->
‖‖

フェンリルの恐ろしさ､
とくと思い知るがよいわ
<!-- lit: TODO -->
{wait_press}

## Ulster Seized: The Chapter's End
<!-- trigger: Seize: Ulster -->
<!-- setting: INT. ULSTER CASTLE — HALLWAY -->

#### `Ending`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､みごとだった
アルスターはついに解放されたな
<!-- lit: TODO -->
**Seliph:** {pause 16}でも､ブルーム王は
コノートに逃れたようです
<!-- lit: TODO -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** やむをえんさ
まだ戦いは終わったわけではない
‖

われらはやっと､トラキア半島への
足がか⅛りを得たにすぎない
<!-- lit: TODO -->
**Seliph:** {pause 16}だけど､人々は熱狂して迎えてくれる
みんな､あんなにうれしそうに･･･
<!-- lit: TODO -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** それだけ帝国の支配が
ひどかったということだ
‖

人々はおまえに期待している
大変なのはこれからだな
<!-- lit: TODO -->
**Seliph:** {pause 16}ええ･･･
でも私にはすばらしい仲間がいてくれる
‖‖

たとえ､どんなに辛くても､
彼らとなら､のりこえて行けます
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** そうだな･･･おまえたちなら･･･
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Shannan-Patty
<!-- trigger: Talk: Shannan ↔ Patty -->
<!-- setting: EXT. — MAP, SHANNAN AND PATTY -->

#### `Shannan_PattyDaisyTalk`

@left Patty
@right Shannan
<!-- speaker: Patty (or Daisy) -->
**Patty:** {font_0}きゃー､やめて！
お嫁にいけなくなっちゃう！
<!-- lit: TODO -->
**Shannan:** {pause 16}バカをいうな､私はなにもしない
その剣をかえしてほしいだけだ
<!-- lit: TODO -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** 返すって･･･これ､あなたのなの？
<!-- lit: TODO -->
**Shannan:** {pause 16}そうだ､
代々わが家に伝わる神剣バルムンクだ
‖‖

私以外のものには使えぬ
おまえが持っていても意味はない
<!-- lit: TODO -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でもさ､その神剣なんとかが､
なんでイードにあるの
<!-- lit: TODO -->
**Shannan:** {pause 16}グランベルのイザーク遠征の時に
わが父が倒れ､
剣はいずこかに持ち去られた‖‖

イードにあるときいたのは最近のことだ
だから取り返しに来た
<!-- lit: TODO -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あんたってもしか⅛して､
イザークのシャナン王子とか？
<!-- lit: TODO -->
**Shannan:** {pause 16}そうだ･･･
<!-- lit: TODO -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** ええーっ､ほんとにぃ？
うわぁ､ラッキー！
<!-- lit: TODO -->
**Shannan:** {pause 16}･･････
<!-- lit: TODO -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あたしさ､シャナン様にあこがれてたの
一度でいいからお会いしたいなぁ･･･
なんてさ\
<!-- lit: TODO -->
**Shannan:** {pause 16}･･････
<!-- lit: TODO -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でも､ホントにあえるなんて､
なんてステキなのか⅛しら
<!-- lit: TODO -->
**Shannan:** {pause 16}･･･もうそれはわかった
だから私の剣を
<!-- lit: TODO -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あ､ごめんなさい､これね､はい
<!-- lit: TODO -->
**Shannan:** {pause 16}バルムンク･･･やっと私の手に･･･
これが･･･神剣の･･･
ああ､なんという力だ･･･‖‖
<!-- lit: TODO -->

<!-- speaker: Patty (or Daisy) -->
**Patty:** ああ､うっとり･･･
<!-- lit: TODO -->
{wait_press}

### Talk Seliph-Shannan
<!-- trigger: Talk: Seliph → Shannan -->
<!-- setting: EXT. — MAP, SELIPH AND SHANNAN -->

#### `SeliphShannanTalk`

@left Seliph
@right Shannan
**Seliph:** {font_0}シャナン！
よかった､無事だったんだね
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}ああ､心配をかけた
‖‖

私がいない間に
イザークを取り戻してくれたそうだな
礼を言うぞ､セリス‖
<!-- lit: TODO -->

**Seliph:** {font_0}いや､それもみんなシャナンの力だよ
シャナンがいてくれたから
みんながんばれたんだ\
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}セリスはたくましくなったな
そうか･･･､これでやっと･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}シャナン･･･？
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}うん？
･･･いや､何でもない
気にするな{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}シャナン､ボクは帝国と戦う！
いいよね？
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}ふふっ､むろんだ､セリス
私もこの日を待っていた
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}シャナン､ありがとう！
<!-- lit: TODO -->
{wait_press}

### Talk Oifey-Diarmuid
<!-- trigger: Talk: Oifey ↔ Diarmuid -->
<!-- setting: EXT. — MAP, OIFEY AND DIARMUID -->

#### `Oifey_DiarmuidTristanTalk`

@left Oifey
@right Diarmuid
**Oifey:** {child_name Diarmuid}{font_0}､おまえの妹は
レンスターにいるときいたが？
<!-- lit: TODO -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､幼いときに別れたのですが
最近になってレンスターの騎士､
フィン殿のもとにいると知りました{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
{font_0}そうか､フィン殿がな･･･
それなら会いたいだろう
<!-- lit: TODO -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､一日も早く！
<!-- lit: TODO -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}うむ､ならばおまえもがんばることだ
少し剣の手ほどきをしてやろう
<!-- lit: TODO -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい！　お願いします！！
<!-- lit: TODO -->
{wait_press}

### Talk Larcei-Shannan
<!-- trigger: Talk: Larcei ↔ Shannan -->
<!-- setting: EXT. — MAP, LARCEI AND SHANNAN -->

#### `LarceiCreidne_ShannanTalk`

@left Larcei
@right Shannan
<!-- speaker: Larcei (or Creidne) -->
**Larcei:** {font_0}シャナン王子！！
よかった･･･ご無事だったのですね！
<!-- lit: TODO -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}か､
いろいろと大変だったようだな
留守をしてすまなかった{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}いえ､シャナン様さえご無事なら
私は･･･
<!-- lit: TODO -->
**Shannan:** {pause 16}少しは剣の腕をあげたか？
<!-- lit: TODO -->
{wait_press}
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}まだ王子の足下にもおよびません
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}ならば少し手ほどきをしてやろう
おまえは力がたりないようだ
もっと気合いをいれてふりおろせ{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}あ､はい！　こうですか･･･
<!-- lit: TODO -->
{wait_press}

### Talk Patty-Seliph
<!-- trigger: Talk: Patty ↔ Seliph -->
<!-- setting: EXT. — MAP, PATTY AND SELIPH -->

#### `PattyDaisy_SeliphTalk`

@left Patty
@right Seliph
<!-- speaker: Patty (or Daisy) -->
**Patty:** {font_0}きゃー､セリス様だ！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}えっ？　きみは･･･？
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{child_name Patty}{font_0}よ､シャナン様の恋人でーす
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}シャナンの･･･うそだろ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あはっ､ばれた？
あたしね､盗賊だったけど
足をあらうことにしたの‖

だから解放軍に協力してあげる
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ええっ､きみがかい？
でもここは軍隊だから､あぶな⅛いよ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あら､そんな事をいっていいの？
あなた達はお金な⅛いんでしょ
それじゃ戦えないわ‖

あたしがいればさ､
いくらでも稼いであげるのに
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}でも､盗むのはよくないよ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}セリス様は何もしらないのね
帝国兵のもってるゴールドは
人々からむりやり奪ったものなのよ‖

それを取り戻そうとすることが
なぜいけないの！
‖

あたしはただ､
みんなに返してあげたいだけなのに･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･すまない､{child_name Patty}{wait_press}
<!-- lit: TODO -->
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}ううん･･･シクシク･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Patty}{font_0}､私たちに力をか⅛してほしい
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}え､いいの？　･･･ホントに！？
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ああ､もちろん
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}セリス様！　あたし､がんばりますね
‖

あっ､そうだ！
お近づきのしるしに
この剣を差し上げます\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}これは･･･すごい剣だね
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
勇者の剣って言うの
セリス様に､あ･⅛げ･⅛る⅛♥
<!-- lit: TODO -->
{wait_press}

### Talk Ares-Seliph
<!-- trigger: Talk: Ares → Seliph -->
<!-- setting: EXT. — MAP, ARES AND SELIPH -->

#### `AresSeliphTalk`

@left Ares
@right Seliph
**Ares:** {font_0}おまえがセリスか･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: TODO -->
{wait_press}
**Ares:** {scroll_all}
黒騎士アレス･･･だがおまえには
エルトシャンの子と言った方が
わかるだろう\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}え！？
･･･まさか､ノディオン王
エルトシャンの･･･！？{wait_press}
<!-- lit: TODO -->
**Ares:** {scroll_all}
{font_0}そうだ！
おまえの父に殺されたエルトシャンが､
わが父だ！‖

俺の母上は
シグルドをうらみ続けて死んだ･･･
おまえにはその悔しさがわかるか！\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･
でもアレス､きみの父上と
わが父シグルドは親友だったんだ‖‖

不幸な結末にはなったけど
たがいにうらんでなどないはずだ
<!-- lit: TODO -->
‖

**Ares:** {font_0}ばかな･･･
シグルドはわが父のかたき
俺はそう信じて生きてきた！\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}アレス､少しだけ時間をくれ､
しばらくこの軍にとどまってほしい
そうすれば､ごかいもとけると思う‖‖

私は父上と同じように
エルトシャン王を尊敬しているんだ
アレス､頼む､わかってほしい‖
<!-- lit: TODO -->

**Ares:** {font_0}セリス･･･わかった･･･
しばらく様子をみよう
‖

だが､もしおまえの言うことが
うそだとわかったら､そのときは覚悟しろ､
シグルドの代わりにおまえの命をもらう‖

いいな､セリス！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そのときはきみの好きにするといい
‖‖

アレス･･･きみとめぐり会えたことは､
父上たちが一番喜んでいると思う
私にはそんな気がしてならないんだ･･･{wait_press}
<!-- lit: TODO -->

### Talk Leif-Seliph
<!-- trigger: Talk: Leif → Seliph -->
<!-- setting: EXT. — MAP, LEIF AND SELIPH -->

#### `LeifSeliphTalk`

@left Leif
@right Seliph
**Leif:** {font_0}セリス様､お目にかかれて光栄です
私は､レンスター王キュアンの子です
<!-- lit: TODO -->
**Seliph:** {pause 16}リーフ王子ですね､あえて良かった
ご無事でなによりです
<!-- lit: TODO -->
‖‖

**Leif:** バーハラの戦いでわが父母は､
トラキアのだまし討ちによって倒れ
‖

祖国レンスターも
ブルーム公爵の帝国軍によって
占領されてしまいました‖

私は騎士フィンに助けられ､
地方の村にかくまわれつつ
祖国解放の日が来るのを待ち続けました‖

そして､
ようやくその機会が来たのですが･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}･･･王子とともに立ち上がった
多くの人達が､ブルーム王によって
殺されたとききました‖‖

私たちが
もう少し早く来ていればと思うと､
悔やまれてなりません‖
<!-- lit: TODO -->

**Leif:** いえ､セリス様
私の力が足りなかったのです
‖

ですが私も
ノヴァの騎士とよばれたキュアンの子
‖

父上に恥じることのないよう
生きて行きたい
‖

どうか､
セリス様の解放軍に加えて下さい
‖

グランベルに光を取り戻すために､
私もおよばずなが⅛ら
お力になりたいのです\
<!-- lit: TODO -->
**Seliph:** {pause 16}ありがとう､リーフ王子
‖‖

私たちの父上は
生死を分かち合った親友だったと
きいています‖

そしてあなたの母上は
私のおばにあたる方
‖

しか⅛し､お二人とも
わが父上を助ける為に命をおとされた･･･
‖

リーフ王子､本当に申し訳ありません
父上に代わっておわびします･･･
<!-- lit: TODO -->
‖

**Leif:** セリス様､
私は両親を誇りに思っています
そしてシグルド様を尊敬しています‖

憎いのはアルヴィス皇帝と､
あのトラバント王なのです！！
<!-- lit: TODO -->
**Seliph:** {pause 16}そのきもちは私も同じ･･･
‖‖

リーフ王子､私は父上たちの遺志を継ぎ
この世界に光を取り戻したい
どうか私に力をか⅛して下さい‖
<!-- lit: TODO -->

**Leif:** はい！　セリス様！！
<!-- lit: TODO -->
{wait_press}

### Talk Diarmuid-Nanna; Tristan-Jeanne
<!-- trigger: Talk: Diarmuid → Nanna; Tristan → Jeanne -->
<!-- setting: EXT. — MAP, DIARMUID AND NANNA -->

#### `DiarmuidNannaTalk`

@left Diarmuid
@right Nanna
**Diarmuid:** {font_0}きみは･･･ナンナ？
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: TODO -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はデルムッド､
きみの兄だよ\
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}えっ？　･･･まさか･･･
<!-- lit: TODO -->
{wait_press}
**Diarmuid:** {scroll_all}
俺もレヴィン様からきかされるまで
知らなかったんだ
‖

前の戦争で､
俺達子供はイザークへ逃れたけど､
‖

生まれたばか⅛りのきみは､
母上と一緒にレンスターに行ったそうだ
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}あなたが･･･おにいさま･･･
じゃ､お母さまは！？
<!-- lit: TODO -->
{wait_press}
**Diarmuid:** {scroll_all}
母上？
･･･ナンナ､それはどういうことだ？
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}わたしが三才になったとき
‖‖

お母さまは､デルムッド兄様を
迎えに行くと言われて
イザークへ旅立たれました‖

でも､それきり帰ってはこられなかった
わたしはずっと待っていたのに･･･
<!-- lit: TODO -->
‖

**Diarmuid:** {font_0}でも､母上は来られていないぞ！
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}そんな･･･では､お母さまは･･･
<!-- lit: TODO -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}イードは魔の砂漠だ
一人で行かれるなんてムチャだよ
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}ああ･･･ラケシス母さま･･･
<!-- lit: TODO -->
{wait_press}

#### `TristanJeanneTalk`

@left Tristan
@right Jeanne
**Tristan:** {font_0}きみは･･･ジャンヌ？
<!-- lit: TODO -->
**Jeanne:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: TODO -->
{wait_press}
**Tristan:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はトリスタン､きみの兄だ
<!-- lit: TODO -->
**Jeanne:** {pause 16}{font_0}えっ？　･･･まさか･･･うそでしょ！
<!-- lit: TODO -->
{wait_press}
**Tristan:** {scroll_all}
{font_0}うそじゃないさ
俺達の父はノディオン王国の騎士だった
‖

でもアグストリアの動乱で戦死して
幼かった俺達は
シグルド軍に保護されたんだ‖

その後､イザークへ逃れたけど
きみは途中でいなくなってしまった
<!-- lit: TODO -->
**Jeanne:** {pause 16}{font_0}そうなの･･･それでわかったわ
養父は旅の商人だったし
私をイザークでひろったと言っていた{wait_press}
<!-- lit: TODO -->
**Tristan:** {scroll_all}
{font_0}うん､たぶん迷子になった
きみを救ってくれたんだろうな
<!-- lit: TODO -->
**Jeanne:** {pause 16}{font_0}でもその養父も帝国兵に殺された
フィンに助けられたのは
七才のときだったわ{wait_press}
<!-- lit: TODO -->
**Tristan:** {scroll_all}
{font_0}そうか､苦労をさせてしまったな
ごめんよ､ジャンヌ･･･
<!-- lit: TODO -->
**Jeanne:** {pause 16}{font_0}ううん､いいのよ
私はうれしい､
だって私にも兄がいたんだもの‖‖

もうどこにも行かないでね､
トリスタン兄さん･･･
<!-- lit: TODO -->
{wait_press}

### Talk Tine-Seliph
<!-- trigger: Talk: Tine ↔ Seliph -->
<!-- setting: EXT. — MAP, TINE AND SELIPH -->

#### `TineLinda_SeliphTalk`

@left Tine
@right Seliph
<!-- speaker: Tine (or Linda) -->
**Tine:** {font_0}あの･･･セリス様･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん？　･･･きみは？
<!-- lit: TODO -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{child_name Tine}{font_0}です･･･{child_name Arthur}の妹の･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ああ､きみが{child_name Tine}か
話はきいている
<!-- lit: TODO -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}あの･･･ごめんなさい！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}いいよ､気にしなくても
ブルーム王はきみの伯父なんだし
敵対したのはしかたのないことさ{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
許して下さるのですか？
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}もちろんだよ
きみは悪い人じゃない
<!-- lit: TODO -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様はきいていたとおりの方ですね
わたし､もっと早くお会いしたかった
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ありがとう､{child_name Tine}
でも肉親と戦うのは辛いだろう
きみは無理をしないでいいからね{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様･･･
<!-- lit: TODO -->
{wait_press}

### Talk Lene-Seliph
<!-- trigger: Talk: Lene ↔ Seliph -->
<!-- setting: EXT. — MAP, LENE AND SELIPH -->

#### `LeneLaylea_SeliphTalk`

@left Lene
@right Seliph
<!-- speaker: Lene (or Laylea) -->
**Lene:** {font_0}セリス様ですね､初めまして
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}あっ･･･き､きみは･･･
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
踊り子の{child_name Lene}です
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}きみが･･･{child_name Lene}･･･
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}あら､セリス様は
踊り子を見るのが初めてなんですか？
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: TODO -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}ふふっ､セリス様ったら･･･
<!-- lit: TODO -->
{wait_press}

### Talk Finn-Nanna; Finn-Lana; Finn-Larcei: Finn and His Daughters
<!-- trigger: Talk: Finn → Nanna, Lana or Larcei -->
<!-- setting: EXT. — MAP, FINN AND NANNA / LANA / LARCEI -->

#### `FinnNannaTalk`

@left AdultFinn
@right Nanna
<!-- speaker: Finn -->
**AdultFinn:** {font_0}ナンナ､大丈夫か？
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}ええ､お父さま､
私のことならご心配いりません
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえは相変わらず⅛気が強いな
ますますラケシスににてくる
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}お父さまは､お母さまを
愛していらっしゃったのでしょう
どうして一人で行かせてしまったのです！{wait_press}
<!-- lit: TODO -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ラケシスがイザークに行った事か･･･
もうそれは言うな
‖

子供と言えども夫婦の事には
立ち入ってほしくない
<!-- lit: TODO -->
**Nanna:** {pause 16}{font_0}でも･･･
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえにもいずれわかる時がくる
大人になればな･･･
<!-- lit: TODO -->
{wait_press}

#### `FinnLanaTalk`

@left AdultFinn
@right Lana
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！･･･きみは･･･！？
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}えっ､わたしはラナですが･･･
あなたはフィン様ですね
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}きみは･･･
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}どうされたのですか？
そんなに見つめられては困ります
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}えっ？　わたしが･･･
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}･･･恥ずか⅛しい話だが､
私が昔､愛した人に､きみはそっくりだ
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}あなたの恋人だった方ですか？
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ･･･
だが戦争で生き別れてしまった
ずっと捜しているのだが･･･\
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}そう･･･お可哀想に･･･
それで､おなまえは･･･？
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}エーディン･･･
きみにそっくりの美しい人だった･･･
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}エーディン！？　･･･お母さま･･･！？
<!-- lit: TODO -->
{wait_press}

#### `FinnLarceiTalk`

@left AdultFinn
@right Larcei
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！　･･･きみは･･･！？
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}えっ？　私はラクチェだが･･･
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ま､まさか･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}どうか⅛したのか？
そんなに見つめられては困る
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}えっ？　私が･･･？
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}うむ･･･恥ずか⅛しい話だが
私が昔､愛した人に､きみはそっくりだ
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}あなたの恋人だったのか？
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ､だが戦争で生き別れてしまった
ずっと捜しているのだが･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}そうか､気の毒な事だな･･･
それで､なまえは･･･？
<!-- lit: TODO -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}アイラ･･･
きみにそっくりの美しい人だった･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}なに､アイラだと！？
･･･ま､まさか･･･
<!-- lit: TODO -->
{wait_press}

### The Dahna Army Speaks
<!-- trigger: Talk: anyone → Dahna gate soldier; once -->

#### `DahnaArmyTalk`

@right Soldier2
{font_0}ブラムセル様の命令で
ここを通らせる訳にはいかん
早々に立ち去るがいい{wait_press}
<!-- lit: TODO -->

### Talk Daisy-Shannan: Adjacent
<!-- trigger: Daisy next to Shannan; once -->

#### `DaisyShannanAdjacent`

{left}{open_box}
@right Shannan
<!-- speaker: Daisy -->
{left}{font_0}だぁ～れだ？
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}うっ！
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Daisy -->
{load_portrait PortraitDaisy}{font_0}ははっ！
シャナン様ったらビックリしてる～
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}デ､デイジー！
ふー､あやうく
お前を殺すところだった･･･‖‖

冗談はよせ！
<!-- lit: TODO -->
‖

**Daisy:** {font_0}だって～､わたし弱くて戦えないから
ひまなんだも～ん
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}だったら俺が剣術を教えてやる
時間がないから本格的には無理だが
少しはマシになるはずだ{wait_press}
<!-- lit: TODO -->
**Daisy:** {scroll_all}
{font_0}きゃ～！　うれしぃ～！
シャナン様の個人授業なんて！
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}まじめにしなければ教えないぞ
<!-- lit: TODO -->
{wait_press}
**Daisy:** {scroll_all}
{font_0}は～い♥　真剣にやりま～す♥
<!-- lit: TODO -->
**Shannan:** {pause 16}･･････
よし！　じゃあまずは､かまえからだ
おいっ､きいてるのか！{wait_press}
<!-- lit: TODO -->
**Daisy:** {scroll_all}
{font_0}うっとり♥
<!-- lit: TODO -->
{wait_press}

### Talk Dalvin-Tristan: Adjacent
<!-- trigger: Within 1 tile: Dalvin and Tristan; after Mergen is seized; if both are below level 11 and armed; once -->

#### `DalvinTristanAdjacent1`

@left Dalvin
@right Tristan
**Dalvin:** {font_0}おいっトリスタン､ちょっときいてくれよ
<!-- lit: TODO -->
**Tristan:** {pause 16}{font_0}なんだロドルバンか､何か用か？
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}なんだはないだろ､なんだは！
‖

まぁいいや､ところでさぁ
俺達って､けっこう
セリス様の足をひっぱってないか？\
<!-- lit: TODO -->
**Tristan:** {pause 20}俺達？　もしか⅛して俺も入ってるのか？
冗談はよしてくれ
俺は立派に役にたってるゼ{wait_press}
<!-- lit: TODO -->
**Dalvin:** {scroll_all}
{font_0}なにおぅ､
じゃあお前､今まで何やったんだ？
言ってみろよ！\
<!-- lit: TODO -->
**Tristan:** {pause 16}{font_0}えっ､それはだな･･･えーっと･･･
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}それみろ､
{pause 15}思いださなきゃいけないって事は
大した事やってねえって証拠だろ？\
<!-- lit: TODO -->
**Tristan:** {pause 16}{font_0}わかったよ､認めるよ！
･･･で､俺にどうしろって言うんだ
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ちょっとニ人で剣の修行をしないか？
{pause 20}俺だって本当はやなんだぜ
お前なんかとやるのは‖

でも､しょうがないだろ､
俺は前線で戦いたいんだ！
城の守備なんてまっぴらだ！\
<!-- lit: TODO -->
**Tristan:** {pause 16}{font_0}お前はものの頼み方も知らんのか
イヤイヤやるなら俺はやらんぞ
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}わ､わかったよ
‖

お･ね･が･い･し･ま･す
あ･い･て･に･な･っ･て･く･だ･さ･い
{pause 15}これでいいだろ！\
<!-- lit: TODO -->
**Tristan:** {pause 16}{font_0}いちいち､一言多い奴だな
まあいいさ､俺の強さがわかれば
そんな口はきけなくなる‖‖

じゃあ､さっそくいくぞ！
<!-- lit: TODO -->
{wait_press}

#### `DalvinTristanAdjacent2`

@left Dalvin
{font_0}てやっ！
<!-- lit: TODO -->
{wait_press}

#### `DalvinTristanAdjacent3`

@right Tristan
{font_0}たりゃっ！
<!-- lit: TODO -->
{wait_press}

## Events

### Ares Visits Dahna
<!-- trigger: Enters castle: Ares at Dahna; once -->

#### `AresDahnaVisit`

@right Ares
{child_name Lene}{font_0}！　どこだ！　どこにいる！！
‖
<!-- lit: TODO -->

@left Lene
アレス･･･
<!-- lit: TODO -->
**Ares:** {pause 16}あっ､{child_name Lene}！　大丈夫なのか！
‖‖
<!-- lit: TODO -->

**Lene:** あんまり大丈夫じゃない･･･
でも､解放軍の人が助けてくれたの
アレス､戻ってきてくれたんだ･･･\
<!-- lit: TODO -->
**Ares:** {pause 16}すまない･･･俺は･･･バカだった･･･
{child_name Lene}の言うこともきかずに､
おまえをこんなめに･･･‖‖
<!-- lit: TODO -->

**Lene:** いいの･･･もう･･･
アレス､戻ってくれたから･･･
<!-- lit: TODO -->
**Ares:** {pause 16}俺は･･･もう二度と･･･
‖‖
<!-- lit: TODO -->

**Lene:** ･･･あたしももう､生意気言わない
だからアレス､
もうどこにも行かないでね{wait_press}
<!-- lit: TODO -->

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village (Wardblade)
<!-- trigger: Visit: Wardblade village -->

#### `VillageWardbladeAnyone`

@right CivilianWoman
<!-- speaker: Woman -->
私たちはこれ以上､
帝国の支配にたえられません
どうか私たちをお救い下さい･･･{wait_press}
<!-- lit: TODO -->

### Village 1
<!-- trigger: Visit: village 1, 2 or 3 -->

#### `Village1`

@right CivilianYoungMan
{font_0}ブルーム王はレプトール公爵の息子でね
前の戦争のあと､
この地方を征服したんだ‖

しか⅛し奴の支配はひどかった･･･
その上､最近では
子供達まで奪おうとしている‖

もう俺達はがまんができないんだ！
<!-- lit: TODO -->
{wait_press}

#### `Village2`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ブルーム王にはヒルダ王妃との間に
イシュタルとイシュトーという
二人の子供がいる‖

イシュタルはマンスターの領主､
イシュトーはメルゲンの領主として､
ブルームを助けているのだが‖

親ににず､なかなか優れた若者たちじゃ
いずれ戦わねばならぬと思うが､
注意しなされよ{wait_press}
<!-- lit: TODO -->

#### `Village3`

@right Civilian2
<!-- speaker: Villager -->
{font_0}ブルームの配下で恐ろしいのは､
ヴァンパ､フェトラ､エリウの三姉妹と
魔道士の
{child_name Tine}､‖

ただ
{child_name Tine}は
ブルームの姪ながら優しい娘でな
‖

今までも何度となく
わしらを助けてくれた
あの娘だけはなんとか･･･{wait_press}
<!-- lit: TODO -->

### Village (Wardblade): Laylea
<!-- trigger: Visit: Wardblade village (Laylea) -->

#### `VillageWardbladeLaylea`

@left Anna
@right Laylea
**Anna:** {font_0}わたし､戦争に行った恋人を待ってるの
{pause 30}ふふっ､あなたも好きな人がいるのね
その人のために戦ってるんだ･･‖

わたしはあなたみたいに強くないから
待つことしかできないの･･･
<!-- lit: TODO -->
‖

そうだ､あなたにいいものをあげるわ
これは魔法防御が上がる聖なる剣
‖

これを装備して
わたしの分までがんばってね
<!-- lit: TODO -->
**Laylea:** {pause 16}{font_0}ありがとう､大切にするわ
あなた､名前はなんていうの？
<!-- lit: TODO -->
{wait_press}
**Anna:** {scroll_all}
{font_0}わたし？
わたしはアンナ､
恋人はジェイクっていうの‖

もし出会ったら
アンナが心配してたって言ってね
<!-- lit: TODO -->
**Laylea:** {pause 16}{font_0}ジェイク･･･？
<!-- lit: TODO -->
{wait_press}

### Village (Shield Ring)
<!-- trigger: Visit: Shield Ring village -->

#### `VillageShieldRing`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}ダーナの領主､
ブラムセル伯爵なんてもーサイテーよ
‖

グランベルの役人には
ぺこぺこするくせに
私たちの前では王様きどりなの‖
<!-- lit: TODO -->

<!-- speaker: Young Woman -->
あんなイヤミ⅛でやらしい男､
はやいとこ､
片付けちゃってほしいわよ､ふん！‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 32}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}じゃがの､
ブラムセルに雇われている
傭兵騎士団は手強いぞ‖

中でもアレスという男は恐ろしい
<!-- lit: TODO -->
‖

<!-- speaker: Old Man -->
まだ若い騎士だが､
ミストルティンと呼ばれる魔剣を
もっておってな‖

子供の頃､傭兵隊長のジャバ⅛ローに
ひろわれたらしいが､
今では奴の腹心なのじゃ‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
まともに戦っては勝ち目はないぞ
‖

だからと言うわけではないが､
おまえにこのシールドリングをやろう
少しは役に立つじゃろう､ほっほっほー{wait_press}
<!-- lit: TODO -->

### Village (Speed Ring)
<!-- trigger: Visit: Speed Ring village -->

#### `VillageSpeedRing`

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}ああ､解放軍が･･･
リーフ王子がついに立ち上がられた･･･
‖

キュアン様･･･エスリン様･･･
およろこび下さい･･･
<!-- lit: TODO -->
‖

<!-- speaker: Old Woman -->
あなたさまに
このスピードリングを差し上げます
どうかお持ち下さいませ{wait_press}
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Ares-Bramsel
<!-- trigger: Combat: Ares vs Bramsel -->

#### `AresBramselBattleQuote`

@left Bramsel
@right Ares
**Bramsel:** {font_0}なにっ､貴様はアレスか！？
おのれ､裏切ったな！！
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}ブラムセル！
{child_name Lene}を返せ！！
<!-- lit: TODO -->
{wait_press}
**Bramsel:** {scroll_all}
{font_0}もう､おそいわ！
あの女はいまごろ･･･ふふふ･･･
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}き､きさま！　･･･許さん！！
<!-- lit: TODO -->
{wait_press}

### Battle Ares-Javarro
<!-- trigger: Combat: Ares vs Javarro -->

#### `AresJavarroBattleQuote`

@left Javarro
@right Ares
**Javarro:** {font_0}アレス！　この恩知らずめ！！
ただではおかんぞ！
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}あんたには愛想がつきた
悪いが死んでもらう･･･
<!-- lit: TODO -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`

@right Banba
{font_0}フェトラ､エリウ､いくわよ！
トライアングルアターック！！
{pause 200}\
<!-- lit: TODO -->

### Battle Arthur-Tine
<!-- trigger: Combat: Arthur vs Tine -->

#### `ArthurAmid_TineLindaBattleQuote`

@left Tine
@right Arthur
**Tine:** {font_0}ごめんなさい･･･
戦いたくはないのだけど･･･
<!-- lit: TODO -->
**Arthur:** {pause 16}{font_0}あっ､待ってくれ！
きみはもしや･･･
{wait_press}
<!-- lit: TODO -->

### Battle Arthur-Bloom
<!-- trigger: Combat: Arthur vs Bloom -->

#### `ArthurAmid_BloomBattleQuote`

@left BloomCh07
@right Arthur
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}なに？　･･･お､おまえは･･･
<!-- lit: TODO -->
**Arthur:** {pause 16}{font_0}ブルーム､俺はこの日を待っていた！
わが母上と妹を奪ったうらみ
今こそ思い知いしれ！！{wait_press}
<!-- lit: TODO -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､ほざけ小僧！
おまえなどにわしが倒せるものか！
{wait_press}
<!-- lit: TODO -->

### Battle Bramsel
<!-- trigger: Combat: Bramsel vs anyone -->

#### `BramselBattleQuote`

@right DialogueBramsel
{font_0}なに！？　ジャバ⅛ローめ
しくじりおって
‖

ダーナはワシのものだ､
誰にもわたさんぞ！
{wait_press}
<!-- lit: TODO -->

### Battle Banba
<!-- trigger: Combat: Banba vs anyone -->

#### `BanbaBattleQuote`

@right Banba
{font_0}くらえ！　エルファイアー！！
{wait_press}
<!-- lit: TODO -->

### Battle Bloom
<!-- trigger: Combat: Bloom vs anyone -->

#### `BloomBattleQuote`

@right Bloom
{font_0}ふふふ･･･こわっぱどもめ
このトールハンマーがあれば
貴様達など恐れはしない！{wait_press}
<!-- lit: TODO -->

### Battle Eriu
<!-- trigger: Combat: Eriu vs anyone -->

#### `EriuBattleQuote`

@right Eriu
{font_0}くらえ！　エルサ⅛ンダー！！{wait_press}
<!-- lit: TODO -->

### Battle Eriu: Triangle Attack
<!-- trigger: Combat: Eriu triangle attack -->

#### `EriuTriangleAttack`

@right Eriu
{font_0}ヴァンパ､フェトラ､いくわよ！
トライアングルアターック！！
<!-- lit: TODO -->
{wait_press}

### Battle Fotla
<!-- trigger: Combat: Fotla vs anyone -->

#### `FotlaBattleQuote`

@right Fotla
{font_0}くらえ！　エルウインド！！{wait_press}
<!-- lit: TODO -->

### Battle Fotla: Triangle Attack
<!-- trigger: Combat: Fotla triangle attack -->

#### `FotlaTriangleAttack`

@right Fotla
{font_0}ヴァンパ､エリウ､いくわよ！
トライアングルアターック！！
<!-- lit: TODO -->
{wait_press}

### Battle Leif-Bloom
<!-- trigger: Combat: Leif vs Bloom -->

#### `LeifBloomBattleQuote`

@left BloomCh07
@right Leif
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}ほほう､
おまえはキュアンのこせがれだな
まだ生きておったか\
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}ブルーム王､わが民を苦しめた罪､
その死をもってつぐなってもらうぞ
<!-- lit: TODO -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}ふんっ､バカめ！
死ぬのはおまえの方だ！！
<!-- lit: TODO -->
{wait_press}

### Battle Kutuzov
<!-- trigger: Combat: Kutuzov vs anyone -->

#### `KutuzovBattleQuote`

@right DialogueKutuzov
反乱軍め･･･
神聖なイード神殿を
汚しおって！‖
<!-- lit: TODO -->

おのれ､暗黒魔法で
ほうむりさってくれるわ！{wait_press}
<!-- lit: TODO -->

### Battle Liza
<!-- trigger: Combat: Liza vs anyone -->

#### `LizaBattleQuote`

@right DialogueLiza
反乱軍か･･･残念だが､
お前達の進軍もここまでだ
<!-- lit: TODO -->
‖

このライザがいる限り､
メルゲン城には行かせないよ
<!-- lit: TODO -->
{wait_press}

### Battle Javarro
<!-- trigger: Combat: Javarro vs anyone -->

#### `JavarroBattleQuote`

@right DialogueJavarro
{font_0}フッ･･･これまでだな
死ね！
<!-- lit: TODO -->
{wait_press}

### Battle Tine
<!-- trigger: Combat: Tine vs anyone -->

#### `TineLinda_BattleQuote`

@right Tine
{font_0}ごめんなさい･･･
<!-- lit: TODO -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is alive -->

#### `IshtoreBattleQuoteLizaAlive`

@right DialogueIshtore
{font_0}フッ､よくここまでこれたな
ほめてやろう
<!-- lit: TODO -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is dead -->

#### `IshtoreBattleQuoteLizaDead`

@right DialogueIshtore
{font_0}きさまら･･･
よくもライザを･･･
ゆるさん！{wait_press}
<!-- lit: TODO -->

### Battle Tine-Bloom
<!-- trigger: Combat: Tine vs Bloom -->

#### `TineLinda_BloomBattleQuote`

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}おまえは{child_name Tine}！？
わ､わしを裏切るのか･･･
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}ごめんなさい､伯父様･･･
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Banba
<!-- trigger: Defeated: Banba -->

#### `DeathQuote/Gen2EnemyNPC/BanbaCh07`

@right Banba
{font_0}ち､ここはひとまず退却だな
<!-- lit: TODO -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh07`

@right Bloom
{font_0}くっ､なんということだ･･･
やむをえん･･･ひとまず
コノートに退却だ･･･{pause 200}\
<!-- lit: TODO -->

### Death Bramsel
<!-- trigger: Defeated: Bramsel -->

#### `DeathQuote/Gen2EnemyNPC/Bramsel`

@right DialogueBramsel
{font_0}うう･･･
ダーナはワシのものだ
･･･ワシのものだ･･･{pause 200}\
<!-- lit: TODO -->

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh07`

@right Eriu
{font_0}ち､ここはひとまず退却だな
<!-- lit: TODO -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh07`

@right Fotla
{font_0}ち､ここはひとまず退却だな
<!-- lit: TODO -->
{pause 200}\

### Death Ishtore: If Liza Is Dead
<!-- trigger: Defeated: Ishtore; if Liza is dead -->

#### `DeathQuote/Gen2EnemyNPC/IshtoreLizaDead`

@right DialogueIshtore
{font_0}ライザ･･･俺は･･･
<!-- lit: TODO -->
{pause 200}\

### Death Javarro
<!-- trigger: Defeated: Javarro -->

#### `DeathQuote/Gen2EnemyNPC/Javarro`

@right DialogueJavarro
{font_0}くそっ･･･アレスめ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Kutuzov
<!-- trigger: Defeated: Kutuzov (on foot or on Fenrir) -->

#### `DeathQuote/Gen2EnemyNPC/Kutuzov`

@right DialogueKutuzov
{font_0}ロプト帝国に･･･
栄光あれ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Liza
<!-- trigger: Defeated: Liza -->

#### `DeathQuote/Gen2EnemyNPC/Liza`

@right DialogueLiza
{font_0}ああ､イシュトー様･･･
<!-- lit: TODO -->
{wait_press}
