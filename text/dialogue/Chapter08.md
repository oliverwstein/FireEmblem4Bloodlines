# Chapter 8

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: The Generation 2 world-map song plays; the map fades in and the camera pans east to northern Thracia. -->

#### `WorldMap1`

{font_0}トラキア半島は二つの顔を持っている｡
<!-- direction: **The north, the Munster district, lights up.** -->
{wait_press}{wm_highlight WMH_Munster}{scroll}

北半島は豊かな大草原に
多くの小王国が分立し､{wm_clear_highlight}‖
<!-- lit: TODO -->

<!-- direction: The camera pans south; **Thracia lights up** on the second line, and later a marker runs from Thracia north to Munster. -->

#### `WorldMap2`

南半島は険しい山々と不毛の大地に
{wm_highlight WMH_Thracia}竜騎士で知られるトラキア王国がある｡‖
<!-- lit: TODO -->

蛮勇をもって知られるトラキアは､
{wait_press}{wm_clear_highlight}{scroll}

{wmm [148, 100], WMM_Slot6, WMM_ThraciaToMunster}北の豊かな土地を手にいれるため
過去より何度も侵入をくり返してきたが{wait_press}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans back north. -->

#### `WorldMap3`

<!-- direction: A marker for Leinster Castle appears at the start of the script. -->
{wmm [132, 28], WMM_Slot0, WMM_LeinsterCh08}{font_0}レンスター王家の抵抗によって
失敗をくりかえしてきた｡‖
<!-- lit: TODO -->

イード砂漠でレンスター軍を壊滅させ､
{clear_wmm WMM_Slot0}{font_0}ようやく野望は達成されたかに見えたが‖
<!-- lit: TODO -->

<!-- direction: Bloom's portrait fades in at the start and fades out after the end. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot1, [72, 48]}{font_0}フリージ家のブルーム公子が
大軍をもってこの地方を制圧､‖

以後､北トラキア王国として
帝国の支配下におかれたのである｡{wm_fade_out_portrait WM_PortraitSlot1}‖
<!-- lit: TODO -->

{font_0}それから十数年､
野心家のトラバント王も‖

帝国の武力の前には
なんら手出しのしようもなく､‖
<!-- lit: TODO -->

不思議な平和が保たれていた｡
<!-- lit: TODO -->
‖

しか⅛し､
解放軍による王都アルスターの制圧は‖

この地方の微妙なバランスに
変化を与えた｡‖
<!-- lit: TODO -->

<!-- direction: Ulster and Leinster are marked and Seliph's portrait fades in; then Connacht is marked and Bloom's portrait fades in. -->
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [64, 8]}{pause 2}{wmm [108, 92], WMM_Slot0, WMM_UlsterCh08}{pause 4}{font_0}アルスター城､レンスター城は
{pause 4}{wmm [132, 28], WMM_Slot6, WMM_LeinsterCh08}{pause 4}{font_0}セリスの解放軍が支配し､{pause 4}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}‖
<!-- lit: TODO -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot2, [192, 24]}{pause 2}{wmm [188, 20], WMM_Slot0, WMM_Connacht}{font_0}コノート城ではアルスターから
落ち延びたブルーム王が兵を集め､{clear_wmm WMM_Slot0}‖
<!-- lit: TODO -->

<!-- direction: Ishtar's portrait fades in and a marker appears over Munster. -->
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot3, [128, 40]}{pause 2}{wmm [172, 68], WMM_Slot0, WMM_Munster}{font_0}マンスター城では雷神の異名で知られる
イシュタル王女が､{clear_wmm WMM_Slot0}‖
<!-- lit: TODO -->

{font_0}トラキアに対する守りを固め､
<!-- lit: TODO -->
‖

<!-- direction: Travant's portrait fades in and a marker appears over Meath. -->
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot4, [184, 96]}{pause 2}{wmm [164, 116], WMM_Slot0, WMM_Meath}{font_0}トラキア領ミーズでは
国王トラバントが､{clear_wmm WMM_Slot0}‖

前線司令官のマイコフ将軍とともに､
不気味な沈黙を守っていた‖
<!-- lit: TODO -->

人々の願いはただ一つ､
‖

この地方が
再びレンスター王家の支配に戻ること｡‖
<!-- lit: TODO -->

<!-- direction: All four portraits fade out. -->
そして､戦いの幕は上がった｡
<!-- lit: TODO -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}

## The Opening
<!-- act: Connacht -->
<!-- trigger: Chapter start -->
<!-- setting: INT. CONNACHT CASTLE — HALLWAY -->

### Connacht: Bloom and Banba
#### `Opening1`

@left Bloom
@right Banba
**Bloom:** {font_0}くそっ､反乱軍のヤツらめ
いいきになりおって
‖

ヴァンパよ､おまえたちまで
逃げ帰るとは､みそこなったぞ
<!-- lit: TODO -->
**Banba:** {pause 16}はっ､申し訳ございません
ですが､もうご心配にはおよびません
‖‖

すでに
ムハマド将軍の軍団はアルスターに､
‖

オーヴォ将軍の騎士団は
レンスターに向けて進撃しており､
われわれも､いまから出撃いたします‖
<!-- lit: TODO -->

**Bloom:** そうか･･･頼ん⅛だぞ
ところで､トラキアのトラバント王は
どうした､まだ救援にはこないのか\
<!-- lit: TODO -->
**Banba:** {pause 16}はい､何度も援軍の要請を
出しているのですが･･･
<!-- lit: TODO -->
{wait_press}
**Bloom:** {scroll_all}
くっ･･･やつめ､
いったいどういうつもりだ
<!-- lit: TODO -->
**Banba:** {pause 16}トラバント王は野心家です
信用するのは危険かと･･･
<!-- lit: TODO -->
{wait_press}
**Bloom:** {scroll_all}
そうだな
ヤツの力をか⅛りずとも
反乱軍の制圧はできる‖

ヴァンパ､フェトラ､エリウ､出ろ
こんどこそ､ヤツらの首をあげてこい！
<!-- lit: TODO -->
**Banba:** {pause 16}はっ､かならずや！
<!-- lit: TODO -->
{wait_press}

### Munster: Ced and a Civilian
#### `Opening2`

@left Civilian2
@right Ced
**Civilian2:** {child_name Ced}様､一体いつになったら
マンスターは我々の手に戻るのですか
‖

ブルーム王の支配に苦しめられ
私たちはもう限界です！
<!-- lit: TODO -->
**Ced:** {pause 16}希望をすててはだめです
セリス様の解放軍は
すぐそこまで来ている‖‖

あと少しのがまんだと
皆に伝えてください
‖

きっと自由はきます
私を信じて下さい！
<!-- lit: TODO -->
{wait_press}

### Meath: Travant and Arion
#### `Opening3`

@left Arion
@right Travant
**Arion:** 父上､ブルーム王が
救援をもとめてきました
‖

帝国は反乱軍に､
レンスター城､アルスター城を
奪われたようです\
<!-- lit: TODO -->
**Travant:** {pause 16}セリスとかいう､
シグルドの小せがれか･･･
‖‖

あんな子供相手に苦戦するとは､
ブルームもおいぼれたか
アリオーンよ､ヤツらなどほおっておけ‖
<!-- lit: TODO -->

<!-- speaker: Travant (Beat 3b) -->
帝国軍と反乱軍を戦わせておいて､
両者が弱ったところを､
我がトラキア軍が叩く‖
<!-- lit: TODO -->

**Arion:** やはり･･･
そうではないかと思っていました
父上はまだあのときのことを･･･\
<!-- lit: TODO -->
**Travant:** {pause 16}忘れてたまるか！
‖‖

レンスターの騎士団を砂漠にほうむり､
ようやくトラキア半島の制圧を
なしえたかと思ったのに､‖

ブルームのヤツがよこどりしおった
あのときの腹立たしさは､今も忘れぬ
<!-- lit: TODO -->
‖

**Arion:** グランベルと正面から戦えるほど､
われらには力がない
･･･父上のおきもち､おさっしします\
<!-- lit: TODO -->
**Travant:** {pause 16}トラキア半島の統一はわれらが悲願
民をまず⅛しさから救うためには
北の豊かな土地が必要なのだ‖‖

われらがハイエナとさげすまれ､
‖

それでもなお他国に雇われて
戦ってきたのは､
それしか生きる道がなかったから‖
<!-- lit: TODO -->

アリオーン､俺は長い間がまんしてきた
だが､いまこそ立ち上がるときだ
‖

トラキアの運命は､
この一戦で決まるとおもえ
<!-- lit: TODO -->
‖

**Arion:** はっ･･･
<!-- lit: TODO -->
{wait_press}

### Ulster: Lewyn and Seliph
#### `Opening4`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､なにやら雲行きが怪しいな
レンスターの守りは大丈夫か
<!-- lit: TODO -->
**Seliph:** {pause 16}けっして十分だとはいえません
援軍を出すべきでしょうか
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
うむ､コノートのブルーム王もこのまま
手をこまねいてはいないだろう
‖

それに､マンスターの市民たちも
助けを求めているという
軍事行動は早い方がよい\
<!-- lit: TODO -->
**Seliph:** {pause 16}わか⅛りました
ただちに出撃いたしましょう
<!-- lit: TODO -->
{wait_press}

## Connacht's Army

### The Charges
<!-- trigger: Turn 1, Connacht phase (one charge per Connacht group) -->
<!-- direction: One box with the speaker's portrait on the right. -->

#### `MuhanoCharge`

@right DialogueMuhano
<!-- direction: Muhano on the right. -->
反乱軍など恐れるな！　
アルスター城を取り戻せ
‖

命令に従わぬ者は､首をはねる､
よいな！　
ヤツらを皆殺しにするのだ！{wait_press}
<!-- lit: TODO -->

#### `OveCharge`

@right DialogueOve
<!-- direction: Ovo on the right. -->
{font_0}よし､準備はととのった
レンスターまで､一気に駆け抜ける
ムハマド将軍の部隊におくれをとるな！{wait_press}
<!-- lit: TODO -->

#### `BanbaCharge`

@right Banba
<!-- direction: Banba on the right. -->
{font_0}いよいよだねぇ
フェトラ､エリウ､行くわよ
今度こそ､しくじるんじゃないよ{wait_press}
<!-- lit: TODO -->

### Febal and Asaello
<!-- trigger: Turn 3, Connacht phase -->

#### `FebalAsaello_Spawn`

@left Febal
@right Bloom
**Febal:** {font_0}ブルーム王､俺になにか用か
<!-- lit: TODO -->
**Bloom:** {pause 16}おおっ､{child_name Febal}､よく来てくれた
待っておったぞ
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
俺はいそがしい
用があるならさっさと言え！
<!-- lit: TODO -->
**Bloom:** {pause 16}ぐ･･･いや･･･他でもないが
ちょっと仕事を頼みたいのだ
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
仕事･･･？
<!-- lit: TODO -->
**Bloom:** {pause 16}うむっ､反乱軍のちんあつに
手をか⅛してほしいのだ
<!-- lit: TODO -->
{wait_press}
**Febal:** {scroll_all}
断る･･･俺は傭兵だが､
汚い仕事はしない
<!-- lit: TODO -->
**Bloom:** {pause 16}だが､おまえは金がほしいのだろう
みなしごを大勢世話しているときいた
‖‖

おまえの妹も金がほしくて
盗みを働いているというではないか
妹を盗賊にしておいてよいのか‖
<!-- lit: TODO -->

**Febal:** {child_name Patty}は･･･
子供達のために無理してる･･･
金は･･･確かにほしい･･･\
<!-- lit: TODO -->
**Bloom:** {pause 16}ならば迷うことはあるまい
セリスの首をあげてくれれば
好きなだけ金をやる､妹も喜ぶだろう{wait_press}
<!-- lit: TODO -->
**Febal:** {scroll_all}
･･･わかった
バカなことだが仕方がない･･･
今度だけは手伝ってやろう･･･{wait_press}
<!-- lit: TODO -->

### Ishtar
<!-- trigger: Turn 5, Connacht phase -->

#### `IshtarSpawn`

@left Ishtar
@right Bloom
**Ishtar:** 父上､お呼びとか､
なんのご用でしょう
<!-- lit: TODO -->
**Bloom:** {pause 16}おおっ､イシュタル､やっと来たか
解放軍が攻めてくるのだ
おまえの力がほしい､わしを守ってくれ{wait_press}
<!-- lit: TODO -->
**Ishtar:** {scroll_all}
これは､父上のお言葉とも思えません
反乱軍ごときに
何をあわてていらっしゃるのです\
<!-- lit: TODO -->
**Bloom:** {pause 16}だがな､すでにおまえの兄の
イシュトーも討たれ
その上､{child_name Tine}まで失った‖‖

ヴァンパ三姉妹もあてにはならぬ
この上はおまえの力を
借りるしかないのだ‖
<!-- lit: TODO -->

**Ishtar:** わか⅛りました､では､
私にトールハンマーをお与えください
‖

それさえあれば､
私一人でも敵を全滅させてみせます
<!-- lit: TODO -->
**Bloom:** {pause 16}な､なに？　トールハンマーだと･･･？！
うむむ､わかった･･･もって行け･･･
ただ⅛し､まちがいなくやってくれよ{wait_press}
<!-- lit: TODO -->
**Ishtar:** {scroll_all}
わかっています､おまかせ下さい
<!-- lit: TODO -->
{wait_press}

### Ishtar Is Taken Away
<!-- trigger: Defeated: Ishtar, or Turn 12, Connacht phase (if Ishtar is alive) -->

#### `IshtarLeave`

@left Julius
@right Ishtar
**Julius:** {font_0}イシュタルよ､
私とともにバーハラへ戻れ
おまえはこんなところで死んではならぬ\
<!-- lit: TODO -->
**Ishtar:** {pause 16}あっ､ユリウスさま･･･
でも､どうして･･･
<!-- lit: TODO -->
{wait_press}
**Julius:** {scroll_all}
私にはおまえが必要だ
私の力になってくれ
<!-- lit: TODO -->
**Ishtar:** {pause 16}は､はい！　喜んで･･･ユリウスさま
<!-- lit: TODO -->
{wait_press}

## Patty and Febal
<!-- trigger: Talk: Patty ↔ Febal; Talk: Daisy ↔ Asaello -->

#### `PattyDaisy_FebalAsaelloTalk`

@left Patty
@right Febal
<!-- speaker: Patty / Daisy -->
**Patty:** {font_0}おにいちゃん！？
こんなところで何してるのよ
‖

まさかブルームに
雇われてるのじゃないでしょうね！
<!-- lit: TODO -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}？
おまえこそどうして反乱軍に！？
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
もちろんみんなを助けるためよ
みんなで力をあわせて
ブルーム王をやっつけるの‖

おにいちゃん､忘れたの？
子供たちの両親は
帝国軍によって殺されたのよ‖

その帝国軍に協力するなんて､
おにいちゃん､
いったい何をかんがえてるのよ！\
<!-- lit: TODO -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}･･･すまん
おまえの言うとおりだ
俺･･･どうか⅛してた{wait_press}
<!-- lit: TODO -->
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
はんせいだけなら誰でもできるわ
悪いと思うならお兄ちゃんも協力してよ
みんなで平和をとりもどすの！\
<!-- lit: TODO -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}わかったよ､{child_name Patty}
しか⅛しおまえ､なんだか変わったなぁ･･･
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
ふふっ･･･まあね･･･
<!-- lit: TODO -->
{wait_press}

## Connacht Seized
<!-- trigger: Seize: Connacht -->

#### `ConnachtSeized`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}どうやら帝国の勢力はついえたようだな
残った兵士達もコノートの陥落をきいて
敗走したようだ\
<!-- lit: TODO -->
**Seliph:** {pause 16}ではマンスターの解放も
すぐに実現できますね
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだと良いのだがな
問題はトラキアだ･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}しか⅛しトラキアは中立を保っています
われらに敵対するとは思えないのですが
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえはトラバント王をしらないから
そんなことがいえる､リーフ王子は
トラバントに両親と姉を殺された‖

それも騎士にあるまじき卑劣な方法でな
油断してはならぬ､
ヤツはきっと何かたくらんでいる･･･{wait_press}
<!-- lit: TODO -->

## Meath Moves on Munster
<!-- act: Meath -->

### Travant Sends Altena
<!-- trigger: Any turn, Munster phase; once Connacht is seized -->

#### `MeathSpawn1`

@left Travant
@right Altena
**Travant:** {font_0}ふふふ･･･ブルームが死んだか
帝国の勢力はこれで一掃されたな
‖

よし､今がチャンスだ
手始めにマンスターを奪う
‖

アルテナ､コルータと共に
マンスターを攻略せよ
‖

手向かう者がいれば
市民とて容赦はいらぬ
皆殺しにせよ！\
<!-- lit: TODO -->
**Altena:** {pause 16}お待ちください､父上！
敵が帝国ならば喜んで戦いますが､
無力な民を殺すなど無意味なことです‖‖

解放軍とは協力しあえるはず
なぜ戦わねばならぬのです！
<!-- lit: TODO -->
‖

**Travant:** アルテナ！　わしに説教するつもりか
おまえはわしの言うとおりにすればよい
口答えは許さんぞ！\
<!-- lit: TODO -->
**Altena:** {pause 16}しか⅛し･･･
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Arion
アルテナ､父上の言われるとおりにしろ
私と父上は次の戦いに備えて
国にもどらねばならん‖

前線を守るのはおまえしかいないのだ
<!-- lit: TODO -->
**Altena:** {pause 16}兄上･･･わか⅛りました･･･
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
わかったならグズグズするな！　行け！！
<!-- lit: TODO -->
{wait_press}

### Travant Returns Home
#### `MeathSpawn2`

@left Travant
@right Arion
**Travant:** {font_0}アルテナめ､やっと出撃したか･･･
なんという気の強い娘だ
‖

あれの母親も､気丈な女だった
血は争えんな
<!-- lit: TODO -->
**Arion:** {pause 16}父上､アルテナに悪気はないのです
どうか､大目に見てやってください
<!-- lit: TODO -->
{wait_press}
**Travant:** {scroll_all}
わかっておる！
アリオーン､トラキア本城にもどるぞ
‖

大軍を率いて､
一気に半島を制圧するのだ
‖

マイコフ､{right}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right DialogueMaikov
<!-- direction: Maikov is now on the right. -->
**Travant:** ミーズ城はお前にまかせる
アルテナとともに､
我らがもどるまで死守せよ！\
<!-- lit: TODO -->
**Maikov:** {pause 16}はっ､か⅛しこまりました
<!-- lit: TODO -->
{wait_press}

### Munster's Civilians
#### `MeathSpawn3`

@left Civilian2
@right Ced
**Civilian2:** {child_name Ced}様､大変です！　ミーズの城から
トラキアの竜騎士団が出ました
この城に向かっています\
<!-- lit: TODO -->
**Ced:** {pause 16}えっ？　ようやく帝国の支配から
街を取り返したというのに､
今度はトラキアが！？‖‖

トラバント王がついに
本性をあらわしたのか！
<!-- lit: TODO -->
‖

**Civilian2:** 解放軍はまだ河をわたっていません
私たちはいったい
どうすればよいのでしょう\
<!-- lit: TODO -->
**Ced:** {pause 16}あなたたちはコノートへ逃げて下さい
しばらくの間なら､
私一人で敵をくい止めます{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left CivilianYoungWoman
<!-- speaker: Young Woman -->
{child_name Ced}様､それは無理です
一人でくいとめるなんて､そんなこと･･･
それではあなたが死んでしまいます\
<!-- lit: TODO -->
**Ced:** {pause 16}もとより覚悟の上
でも､心配はいらない
そうはむざむざとやられないよ‖‖

さあ､もう時間がない
早く行って下さい！
<!-- lit: TODO -->
‖

<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {child_name Ced}様･･･
<!-- lit: TODO -->
{wait_press}

### Coulter Against Altena
<!-- trigger: Any turn, Meath phase; once Altena is on the mountain -->

#### `CoulterCharge`

@left Coulter
@right Altena
**Coulter:** {font_0}アルテナ様､いかがなさいました？
マンスター城は目前です
すぐに攻撃を始めましょう\
<!-- lit: TODO -->
**Altena:** {pause 16}まて､コルータ･･･
相手はただの市民ではないか
殺す必要などなかろう‖‖

私が降伏するよう話をする
少し待て！
<!-- lit: TODO -->
‖

**Coulter:** そうはいきません
私は国王から固く言われています
‖

アルテナ様がどう言われようとも､
攻撃の手をゆるめてはならぬと
<!-- lit: TODO -->
**Altena:** {pause 16}指揮官は私だ
その私の命令がきけぬというのか！
<!-- lit: TODO -->
{wait_press}
**Coulter:** {scroll_all}
これは私の部隊です
アルテナ様がおいやなら
ここに残って見ていて下さい‖

われわれだけでまいります
全軍､突撃せよ！
ヤツらを皆殺しにする！\
<!-- lit: TODO -->
**Altena:** {pause 16}ま､まて！　コルータ！！
<!-- lit: TODO -->
{wait_press}

## Seliph and Ced
<!-- trigger: Talk: Seliph ↔ Ced -->

#### `Seliph_CedHawkTalk`

@left Seliph
@right Ced
**Seliph:** 勇者{child_name Ced}､
市民達を助けてくれて礼を言います
<!-- lit: TODO -->
**Ced:** {pause 16}セリス様･･･私は待っていました
ずっとこの時がくるのを
‖‖

セリス様､世界をお救い下さい
多くの民は絶望の中にあります
‖

このマンスターでも
多くの子供達が囚われ
ミ⅛レトスの神殿に送られました‖

私は･･･子供達を救えなかったのです
私は勇者などではない
ただの､おくびょう者です･･･‖
<!-- lit: TODO -->

**Seliph:** {child_name Ced}､それはちがう
私だって一人ではなにもできない
‖

みんなの力があって､
ここまで来たのです
‖

勇者{child_name Ced}､あなたの力がほしい
どうか私に力を与えて下さい
<!-- lit: TODO -->
**Ced:** {pause 16}はい､セリス様･･･
どこまでもご一緒にまいります！
<!-- lit: TODO -->
{wait_press}

## Maikov's Reaction
<!-- trigger: Any turn, Meath phase; if Seliph and Ced have talked and Maikov is alive -->

#### `MunsterSavedMaikovReaction`

@right DialogueMaikov
{font_0}マンスター城に反乱軍が到着しただと？
ぐぐっ･･･アルテナ様は
いったいなにをしておられるのだ！‖

やむをえん､全軍､守りを固めよ
トラバント様が戻られるまで
この城を死守するのだ！！{wait_press}
<!-- lit: TODO -->

## Meath Seized: the Ending
<!-- trigger: Seize: Meath -->

### Ending
<!-- trigger: Seize: Meath; Julia's return scene plays first if she was captured -->

#### `Ending`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､トラキア軍は
今まで戦ってきた相手とは全然ちがう
‖

彼らはなんのために､
あれほど必死になって戦うのだろう
<!-- lit: TODO -->
**OldLewyn:** {pause 16}トラキアはめぐまれない国だ
‖‖

国のほとんどは険しい山で
作物はほとんどとれず､
たべてゆくことすら容易ではない‖

だから男は傭兵として戦地におもむき､
女も辛い仕事につかねばならぬ
‖

トラバント王は
卑劣な男にはちがいないが
自らの為だけに戦っているのではない‖

トラキアの兵士が王に忠誠を誓うのは
彼こそが自分たちを救ってくれると
信じているからだ‖
<!-- lit: TODO -->

**Seliph:** そうか･･･
だから彼らはあれほどに･･･
<!-- lit: TODO -->
**OldLewyn:** {pause 16}しか⅛し､だからといって
他国を侵して良いわけではない
‖‖

トラバントの正義は
トラキアだけのものであって､
‖

平和にくらす北半島の人達にとっては
憎むべき侵略者なのだ
‖

セリス､つらいのはわかるが､
いまここで手をゆるめる訳にはいかない
‖

トラキア王家を滅ぼし､
この地方すべての人が助け合える
平和な国を作る‖

それがわれらに与えられた使命なのだ
<!-- lit: TODO -->
{wait_press}

### Ending: Altena
<!-- trigger: Seize: Meath; if Altena is alive -->

#### `EndingAltena`

@right Altena
{font_0}ミーズまで落ちた！？
私は･･･まちがっていたのか･･･
兄上･･････{wait_press}
<!-- lit: TODO -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Ced-Seliph: Ced and Lewyn
<!-- trigger: Talk: Ced → Seliph -->

#### `CedSeliphTalk`

@left Ced
@right Seliph
**Ced:** {font_0}あっ､セリス様！？
･･･あなたのお側にいる方は･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}やあ､セティ
彼はレヴィンさ､私の軍師なんだよ
<!-- lit: TODO -->
{wait_press}
**Ced:** {scroll_all}
<!-- direction: Seliph's portrait is unloaded and Lewyn's loaded on the right. -->
{font_0}レヴィン･･･やはり父上でしたか･･･
<!-- lit: TODO -->
{right}{close_box}{unload_portrait}{pause 24}\
@right OldLewyn
<!-- direction: It is Lewyn on the right. -->
<!-- speaker: Lewyn -->
{font_0}セティ､気がついたようだな
久しぶりだな､元気か？
<!-- lit: TODO -->
{wait_press}
**Ced:** {scroll_all}
元気かではありませんよ！！
ずっと捜していたのです
‖

国を出られて
もう何年になると思うのですか！
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そういえばもう何年になるかな
フュリーは元気でいるか？
<!-- lit: TODO -->
{wait_press}
**Ced:** {scroll_all}
{font_0}あなたと言う人は･･･
母上は亡くなりました！
‖

亡くなる前に､
なんとか一目でもお会いしてほしくて
私は父上を捜す旅に出たのです\
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そうか･･･フュリーが･･･
それは可哀想な事をした･･･
<!-- lit: TODO -->
{wait_press}
**Ced:** {scroll_all}
父上､あなたは冷たい人だ
母上の死をきいても
涙ひとつ流されない･･･\
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}･･････
<!-- lit: TODO -->
{wait_press}
**Ced:** {scroll_all}
{font_0}フィーもあなたをうらんでいました
自分からは口をきかないと
決めていたようです‖

父上はごぞんじなのでしょう
なぜ声をかけてやらないのです？
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}セティ､私には妻も子もいない
そう決めたのだ
おまえもそのつもりでいろ･･･{wait_press}
<!-- lit: TODO -->
**Ced:** {scroll_all}
父上･･･！？
<!-- lit: TODO -->
{wait_press}

### Talk Fee-Ced; Hermina-Hawk
<!-- trigger: Talk: Fee → Ced; Talk: Hermina → Hawk -->

#### `FeeCedTalk`

@left Fee
@right Ced
**Fee:** {font_0}セティ･･･
セティお兄ちゃんでしょ！
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}おまえは･･･フィーか！？
どうした！
おまえがなぜここに？{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}すまない･･･
父上を捜すうちに
マンスターに流れ着いたのだが‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: TODO -->
‖

**Fee:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}そうか･･･
やっぱりおまえも母上の子だな･･･
‖‖

困っている人を見ると
ほうっておけないようだ
<!-- lit: TODO -->
‖

**Fee:** {font_0}そういうお兄ちゃんだって･･･
でも､フュリー母さまはかわいそう
わたし､お父さまを許せない！\
<!-- lit: TODO -->
**Ced:** {pause 16}父上か･･･あの人は不思議な人だ
いったい何をかんがえているのか･･･
<!-- lit: TODO -->
{wait_press}

#### `HerminaHawkTalk`

@left Hermina
@right Hawk
**Hermina:** {font_0}お兄ちゃん･･･
ホークお兄にいちゃんでしょ！
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}おまえは･･･フェミナか！？
どうした！
なぜこんなところに？{wait_press}
<!-- lit: TODO -->
**Hermina:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}すまない･･･
オヤジを捜すうちに
マンスター国に流れ着いたんだけど‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: TODO -->
‖

**Hermina:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: TODO -->
**Hawk:** {pause 16}{font_0}そうか･･･フェミナは小さいころから
シグルド様にあこがれていたものな
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､あたしね､
フュリー様のような天馬騎士になるのが
ゆめだったの‖

お兄ちゃん､見ててね
あたし､がんばるからね！
<!-- lit: TODO -->
{wait_press}

### Talk Arthur-Fee
<!-- trigger: Talk: Arthur ↔ Fee -->

#### `ArthurAmid_FeeHerminaTalk`

@left Arthur
@right Fee
<!-- speaker: Arthur / Amid -->
**Arthur:** {child_name Fee}{font_0}､気を付けろよ
空を飛べるか⅛らって
一人で行っちゃダメだ\
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}あら､{child_name Arthur}
心配してくれてるの？
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}ま･･･まあな･･･
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}ふーん･･･
‖‖

{child_name Arthur}って
他人には関心ない人だと思ってたのに
やさしいところもあるんだ‖

少しだけ見直しちゃった
<!-- lit: TODO -->
‖

<!-- speaker: Arthur / Amid -->
**Arthur:** {child_name Fee}{font_0}は特別だからな･･･
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}えっ･･･？
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}とにかく､あまり危ないことはするな！
じゃあな･･･
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{child_name Arthur}{font_0}･･･
<!-- lit: TODO -->
{wait_press}

### Talk Febal-Seliph
<!-- trigger: Talk: Febal ↔ Seliph -->

#### `FebalAsaello_SeliphTalk`

@left Febal
@right Seliph
<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}セリス皇子､すまなかった
許してくれ
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Febal}{font_0}だね
{child_name Patty}から話はきいた
‖‖

いろいろと事情があったようだね
私は気にしていない
<!-- lit: TODO -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}いや､俺はまちがっていた
帝国にやとわれるなんて
なんてバカな事を･･･俺は恥ずか⅛しい‖

セリス皇子､
このつぐないはさせてもらうか⅛らな
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ありがとう{child_name Febal}､よろしくたのむよ
<!-- lit: TODO -->
{wait_press}

### Talk Finn-Leif
<!-- trigger: Talk: Finn → Leif -->

#### `FinnLeifTalk`

@left AdultFinn
@right Leif
<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ王子､
私達にはこの地方を守る義務があります
‖

苦しい戦いになるでしょうが
ご辛抱下さい
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}わかっているさ
私はこの日が来るのを
ずっと､ゆめ見ていた‖‖

ブルーム王の圧政から人々を救い
トラキア半島に平和を取り戻すことは
亡き父上の遺志でもある‖

たとえ戦場のつゆと消えようとも
悔いはないさ
<!-- lit: TODO -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
‖

やがては王にもなろうという方が､
そんな軽はずみな事をいっては
なりません！\
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}そうだったな､すまない
おまえは帝国のきびしい追求の中で
幼かった私を守り育ててくれた‖‖

自分はたべずとも､
私にはひもじい思いはさせなかった
‖

それがどんなに大変な事か
今になって､ようやくわかるよ
フィン､本当に感謝しているんだ‖
<!-- lit: TODO -->

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
戦乱にあけくれたトラキア半島の統一は
お父上が生涯のゆめとされた事です‖

どうかお父上のご遺志をお継ぎ下さい
それができる方は
もはや王子しかおられないのです{wait_press}
<!-- lit: TODO -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`

@left Julia
@right Seliph
**Julia:** {font_0}セリス様･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ユリア？　どうしたんだ？
<!-- lit: TODO -->
{wait_press}
**Julia:** {scroll_all}
{font_0}なんだか恐ろしいのです
このあたりには
邪悪な気配がただ⅛よっている気がします\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}えっ？　どういうことだ？
<!-- lit: TODO -->
{wait_press}{play_sfx2b $F7}\
**Julia:** {scroll_all}
{set_speed 8}{font_0}･･････セリス､気をつけなさい･･･
イシュタルは恐ろしい敵･･･
戦ってはなりません･･･‖
<!-- lit: TODO -->

{set_speed DS_Options}\
**Seliph:** {font_0}ユリア！？　･･･どうした！！
<!-- lit: TODO -->
{play_sfx2b $E8}{wait_press}
**Julia:** {scroll_all}
{font_0}ハッ･･･わたし･･･いったい何を･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ユリア･･･きみは･･･
<!-- lit: TODO -->
{wait_press}

### Talk Muirne-Seliph: Adjacent
<!-- trigger: Within 1 tile: Muirne and Seliph; after Meath spawns; if neither is married and no player unit died in Gen 2; once -->

#### `MuirneSeliphAdjacent`

@left Muirne
@right Seliph
**Muirne:** {font_0}セリスさま･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ああ､マナどうしたんだい？
<!-- lit: TODO -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさま､わたし恐いんです
イザークを出るときには
えらそうなことを言ったけど‖

みんなが戦っているのを見ていたら
そのうち､
誰か死んでしまうんじゃないかって･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}マナ･･･
<!-- lit: TODO -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさまは
あの女魔道士を見ましたか？
あの人､またたくまに姿が消えました‖

何か私たちには想像もつかないような
邪悪な力が働いてるような気がします
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}･･･マナ､
実を言うと私も恐いんだよ
恐くてねむれない夜もあるくらいだ･･･‖‖

できればいっそ
この世界から逃げ出せたら､と思うよ
でもねマナ､私は逃げたりしない‖

アルスターや
コノートの人々を見ただろう
‖

私たちが街を解放したとき
みんな涙を流して喜んでくれた
それほど帝国の支配はひどかったんだよ‖

世界をこのまま放ってはおけない
私たちには人々を救う義務があるんだ
<!-- lit: TODO -->
‖

**Muirne:** {font_0}･･･セリス様ごめんなさい
心配させてしまって､もう大丈夫です
わたしもがんばります‖

でも､絶対に無理はしないでくださいね
死んでしまっては何もならないから･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ありがとうマナ､
私にはきみが必要だ･･･
<!-- lit: TODO -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさま･･･
<!-- lit: TODO -->
{wait_press}

### Talk Nanna-Ares
<!-- trigger: Talk: Nanna → Ares -->

#### `NannaAresTalk`

@left Nanna
@right Ares
**Nanna:** {font_0}あなたがアレス？
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}ああ､そうだが､俺に何か用か？
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}あなたはエルトシャン王の子と
ききましたが本当ですか？
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}そうだが､なぜそんな事をきく？
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ああっ､やっぱり本当でしたか！
私はナンナ､エルトシャン王の妹
ラケシスの子です！\
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}な､なんだと！？
おば上の子だと言うのか！
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､母はあなたの事を
ずっと心配していました
‖

レンスターに来たのも
あなたを捜すためだったようです
<!-- lit: TODO -->
**Ares:** {pause 16}俺の父上はアグストリアが
戦乱になることを予期されて
‖‖

病弱の母と幼い俺を
レンスターの実家に預けられたそうだ
‖

しか⅛しそのレンスターも
帝国軍に侵略されて
戦火の中で母上は死んだ･･･‖
<!-- lit: TODO -->

**Nanna:** {font_0}それでジャバ⅛ローに？
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}ああ､ヤツは俺をひろって育ててくれた
俺はヤツの傭兵軍団と共に
世界をわたり歩いてきたのだ{wait_press}
<!-- lit: TODO -->
**Nanna:** {scroll_all}
{font_0}だから会えなかったのね･･･
アレス､ラケシス母様から
預かっていたものがあるの\
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}うん？　･･･こ､これは？
･･･父上の！？
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}そう､エルトシャン王から
あなたにあてた手紙です
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}！　･･････な､なんと･･･
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ねっ､わかったでしょう
エルトシャン王はシグルド様を
最後まで信頼されていたのよ‖

お二人は真の親友だったと思う
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}そうだったのか･･･
俺は･･･まちがっていたようだ･･･
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}アレス､セリス様を守ってあげて
あなたの力が必要なの！
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}･･･わかったよナンナ
‖‖

おまえには剣を教えてやろう
俺の力､とくとみるがいい
<!-- lit: TODO -->
{wait_press}

### Talk Seliph-Tine
<!-- trigger: Talk: Seliph ↔ Tine -->

#### `Seliph_TineLindaTalk`

@left Seliph
@right Tine
**Seliph:** {child_name Tine}{font_0}､
きみはイシュタル王女を
知っているのか？\
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､イシュタル様は
わたしを妹のように
可愛がって下さいました{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
彼女を迎えに来た少年は{play_sfx2b $E1}誰なのだろう
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}たぶん･･･ユリウス皇子です
<!-- lit: TODO -->
{wait_press}{play_song $83}\
**Seliph:** {scroll_all}
{font_0}えっ､ユリウス皇子だって！？
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､お二人は愛し合っておられます
だから､イシュタル様を･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}きみはユリウス皇子を知っているの？
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}バーハラの都で何度かお会いしました
何と言えばよいのか･･･
‖‖

人をひきつける不思議な力と､
･･･氷のような冷たさを持った
恐ろしい方です‖

まるで人間ではないような･･･
<!-- lit: TODO -->
{wait_press}

## Events

### Amid in the Tree
<!-- trigger: Reaches: Linda's tree (Amid), after Linda has; once -->

#### `AmidOnTree`

@left CivilianYoungMan
@right Amid
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}おおっ人間だ！　助かった！！
<!-- lit: TODO -->
**Amid:** {pause 16}{font_0}どうしたんです？
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
話せば長くなるんだが
いろいろあってな
‖

道に迷ってるところを
解放軍のリンダっていう子に
助けてもらったんだが､‖

なさけない事に
またこうして道に迷ってるんだ
<!-- lit: TODO -->
**Amid:** {pause 16}{font_0}そうですか､リンダは私の妹です
私はアミ⅛ッド
私に出来る事があればお助けしましょう{wait_press}
<!-- lit: TODO -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあ､あんた
リンダちゃんのお兄さんなのかい！
‖

ハハハ！　こんなところで会うなんて
{pause 16}･･･なさけない･･･
<!-- lit: TODO -->
**Amid:** {pause 16}{font_0}そう落ちこまないで､もう大丈夫､
しばらく私と一緒に行きましょう
敵が現れたら私の後ろに隠れて下さい{wait_press}
<!-- lit: TODO -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･あんた､いいひとだな･･･
しかも兄妹そろって･･･
<!-- lit: TODO -->
**Amid:** {pause 16}困った時は､おたがいさまですよ
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･いい人だ､あんたいい人だぁ･･･
‖

あんたにも､このまよけをやるよ
実はもしもって時の為に
もうひとつ持ってたんだ･･･､へへっ\
<!-- lit: TODO -->
**Amid:** {pause 16}{font_0}そうですか､
ありがたくもらっておきます
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}よーしっ､俺も帰ったら
アンナと一緒に
あんたらみたいな子供をつくるぞ！\
<!-- lit: TODO -->
**Amid:** {pause 16}{font_0}その前に､この山をこえなくてはね､
さあ行きますよ
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{right}{close_box}{unload_portrait}
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ちょっと待ってくれよ
俺はあんまり移動力がないんだからな！
<!-- lit: TODO -->
{wait_press}

### Fee on the Mountain
<!-- trigger: Reaches: the mountain (Fee); once -->

#### `FeeOnMountain`

@right Fee
{font_0}ふー､ずいぶん高い所まで来たわね
お兄ちゃんはどこにいるのか⅛しら？
マーニャ､大丈夫？　まだ飛べる？‖

お前にはシレジアの英雄と呼ばれている
おばさまの名前がついてるんだもの
これくらいじゃ､へこたれないわよね‖

平和になったら
一緒にシレジアへ帰ろうね
‖

それとも･･フフ､
誰かステキな人の所へでも
およめに行こうか⅛しら‖

どちらにしても､
もう少しがんばらなくっちゃね！
<!-- lit: TODO -->
{wait_press}

### Leif Near the Mountain
<!-- trigger: Reaches: Altena's mountain (Leif); once -->

#### `LeifNearMountain`

@right Leif
{font_0}ん？　･･･あそこに見えるのは
トラキアの女竜騎士！
･･･でも､なんだか悲しい目をしている･･･{wait_press}
<!-- lit: TODO -->

### Linda in the Tree
<!-- trigger: Reaches: the tree (Linda); once -->

#### `LindaOnTree`

@left CivilianYoungMan
@right Linda
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}おおっ人間だ！　助かった！！
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}どうしたの？
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}ああ､解放軍に加えてもらおうと思って
旅に出たんだが､道に迷ってしまって･･･
‖

あんた､どうしてこんな山の中に？
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}わたしはセリス様と共に
平和のために戦ってるのよ
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあ､あんた解放軍の人なのかい！
ハハハ！　こんなところで
解放軍に会えるなんて･･･‖

なさけない話だが､
おじけづいて
村へ帰ろうと思ってたところなんだ‖

恋人のアンナも心配してるだろうし･･･
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}そう･･･､
いっしょに戦えたらよかったのに･･･
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}まあ俺はシューターで
ほとんど身動きとれねえから
‖

仲間に入れてもらってても
足をひっぱるだけだっただろうしな
‖

そうだ､
あんたの名前を教えてくれるかい？
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}わたしはリンダ
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}リンダ？
どこかできいた名だな･････
‖

まぁいいや､
あんたにこのまよけをやるよ
俺にはもう必要ないからな\
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}ありがとう･･･
<!-- lit: TODO -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあな､がんばりなよ
あんたにナーガのご加護のあらんことを！
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians

### Rescue 1
<!-- trigger: Rescue: civilian 1, 2, 3, 4, 5 or 6 -->

#### `CivilianRescued1`

@right CivilianYoungMan
<!-- speaker: Civilian 1 -->
{font_0}セリス様の解放軍？
やっときてくれたのか！！
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued2`

@right CivilianYoungMan
<!-- speaker: Civilian 2 -->
{font_0}ありがたい､たすかったぜ！
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued3`

@right CivilianYoungMan
<!-- speaker: Civilian 3 -->
{font_0}セリス様､ばんざ～い
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued4`

@right CivilianYoungWoman
<!-- speaker: Civilian 4 -->
{font_0}ああ､戦士さま･･･
ありがとうございます！
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued5`

@right CivilianYoungWoman
<!-- speaker: Civilian 5 -->
{font_0}お願いです
{child_name Ced}さまをおたすけください
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued6`

@right CivilianYoungWoman
<!-- speaker: Civilian 6 -->
{font_0}トラキアの竜騎士がおそってきます
どうかお気をつけて･･･
<!-- lit: TODO -->
{wait_press}

### Village 1
<!-- trigger: Visit: village 1, 2 or 3 (village 3 by anyone but Asaello) -->

#### `Village1`

@right Civilian2
<!-- speaker: Villager -->
{font_0}マンスターの城でも
住民が反乱を計画しているそうだ
‖

指導者は{child_name PortraitCed}という若い魔道士でな
シレジア人らしいが
人々からとてもしたわれている‖

しか⅛し､マンスターは
トラキアからもねらわれているし､
大丈夫だろうか{wait_press}
<!-- lit: TODO -->

#### `Village2`

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}トラキアは､ずっと昔から
この地方をねらっていました
‖

レンスター王家はそのたびに､
聖槍ゲイボルグを手にして
私たちを守ってくれたのです‖

しか⅛し､そのゲイボルグは
キュアン様､エスリン様､
‖

そしてアルテナ様の命と共に
イードの砂漠に消えてしまいました･･･
<!-- lit: TODO -->
{wait_press}

#### `Village3`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}トラキアとレンスターは
昔は一つの国だったのです
‖

ところが､いつのころからか
憎み合うようになってしまって･･･
どうして仲良くくらせないのか⅛しら{wait_press}
<!-- lit: TODO -->

### Village 3: Asaello
<!-- trigger: Visit: village 3 (Asaello) -->

#### `Village3Asaello`

@left CivilianYoungMan
@right Asaello
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}うわぁー！
コノートのヒットマン､
アサエロが来たぞ！　みんな逃げろー！‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 16}\
**Asaello:** ･････････
<!-- lit: TODO -->
‖

{left}
@left CivilianSmallGirl
<!-- direction: Loads on the left. -->
<!-- speaker: Small Girl -->
･････
<!-- lit: TODO -->
**Asaello:** {pause 16}どうした･･･､お前は逃げないのか？
<!-- lit: TODO -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
･･･おにいちゃん､悲しい目をしてるね･･･
<!-- lit: TODO -->
**Asaello:** {pause 16}･･･俺は･･･
<!-- lit: TODO -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
はい､これあげる！
みんなであつめた木の実なんだよ
‖

たべると､きっと力がわいてくるから！
ね､元気だして！
<!-- lit: TODO -->
**Asaello:** {pause 16}･･･ありがとう
<!-- lit: TODO -->
{wait_press}

### Village 4
<!-- trigger: Visit: village 4 -->

#### `Village4`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}トラキア王国は
竜騎士ディーンがおこした国じゃ
‖

彼は天槍グングニルを手にして､
魔王と戦った
‖

レンスター王国の祖先である
聖騎士ノヴァは
ディーンの妹だと言われておるが･･･{wait_press}
<!-- lit: TODO -->

### Village (Power Ring)
<!-- trigger: Visit: the Power Ring village -->

#### `VillagePowerRing`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}ああっ､ありがとうございます
‖

解放軍のうわさをきいてからは
ずっとこの日がくるのを待っていました
セリス様は､私たちの希望の光です！‖

お礼にこのパワーリングを差し上げます
どうかお持ちになって下さいませ
<!-- lit: TODO -->
{wait_press}

### Village (Thief Band)
<!-- trigger: Visit: the Thief Band village -->

#### `VillageThiefBand`

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}ほっほー､こんなところまで来るとは
おまえさんも物好きじゃな
‖

まあ､せっかく来たのじゃから､
良いものをやろう
‖

これはシーフのうでわといってな､
盗賊の能力が身に付く
不思議なうでわじゃ‖

ふぉふぉふぉ､大事にしなされよ
<!-- lit: TODO -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Banba
<!-- trigger: Combat: anyone vs Banba; once -->

#### `BanbaBattleQuote`

@right Banba
{font_0}くらえ！　エルファイアー！！
<!-- lit: TODO -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`

@right Banba
{font_0}フェトラ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: TODO -->

### Battle Bloom
<!-- trigger: Combat: anyone vs Bloom; once -->

#### `BloomBattleQuote`

@right Bloom
{font_0}くっ･･･これはいったい
どうしたことだ
きさまら･･･ゆるさんぞ！{wait_press}
<!-- lit: TODO -->

### Battle Coulter
<!-- trigger: Combat: anyone vs Coulter; once -->

#### `CoulterBattleQuote`

@right Coulter
{font_0}ふふふ･･･
悪いが､死んでもらうぞ
<!-- lit: TODO -->
{wait_press}

### Battle Eriu
<!-- trigger: Combat: anyone vs Eriu; once -->

#### `EriuBattleQuote`

@right Eriu
{font_0}くらえ！　エルサ⅛ンダー！！
<!-- lit: TODO -->
{wait_press}

### Battle Eriu: Triangle Attack
<!-- trigger: Combat: Eriu lands a triangle attack -->

#### `EriuTriangleAttack`

@right Eriu
{font_0}ヴァンパ､フェトラ､
こんどこそいくわよ！　
トライアングルアターック！！{wait_press}
<!-- lit: TODO -->

### Battle Febal
<!-- trigger: Combat: anyone vs Febal (or Asaello); once -->

#### `FebalAsaello_BattleQuote`

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}すまない･･･
これも金のためだ･･･
<!-- lit: TODO -->
{wait_press}

### Battle Febal-Bloom
<!-- trigger: Combat: Febal vs Bloom, before the fight -->

#### `FebalAsaello_BloomBattleQuote`

@left BloomCh07
@right Febal
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}き､きさまは{child_name Febal}！
おのれ！　裏切ったな！！
<!-- lit: TODO -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{font_0}すまねぇな､よくかんがえてみれば
あんたに手をかすなんてまっぴらだ
悪いが死んでもらうぜ{wait_press}
<!-- lit: TODO -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､どいつもこいつも･･･
<!-- lit: TODO -->
{wait_press}

### Battle Fotla
<!-- trigger: Combat: anyone vs Fotla; once -->

#### `FotlaBattleQuote`

@right Fotla
{font_0}くらえ！　エルウインド！！
<!-- lit: TODO -->
{wait_press}

### Battle Fotla: Triangle Attack
<!-- trigger: Combat: Fotla lands a triangle attack -->

#### `FotlaTriangleAttack`

@right Fotla
{font_0}ヴァンパ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: TODO -->

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`

@right Ishtar
{font_0}すまない･･･死んでもらう！
トールハンマー！！
<!-- lit: TODO -->
{wait_press}

### Battle Maikov
<!-- trigger: Combat: anyone vs Maikov; once -->

#### `MaikovBattleQuote`

@right DialogueMaikov
{font_0}この土地はわれらのものだ
きさまたちに
奪われてたまるか{wait_press}
<!-- lit: TODO -->

### Battle Muhano
<!-- trigger: Combat: anyone vs Muhano; once -->

#### `MuhanoBattleQuote`

@right DialogueMuhano
{font_0}くっ･･･反乱軍め･･･
<!-- lit: TODO -->
{wait_press}

### Battle Ove
<!-- trigger: Combat: anyone vs Ove; once -->

#### `OveBattleQuote`

@right DialogueOve
{font_0}なかなかやるな
しか⅛しそれも､ここまでだ！
<!-- lit: TODO -->
{wait_press}

### Battle Patty-Febal
<!-- trigger: Combat: Patty vs Febal, or Daisy vs Asaello; once -->

#### `PattyDaisy_FebalAsaelloBattleQuote`

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}え？　{child_name Patty}･･･って､
そんなことはないよな
<!-- lit: TODO -->
{wait_press}

### Battle Seliph-Bloom
<!-- trigger: Combat: Seliph vs Bloom, before the fight -->

#### `SeliphBloomBattleQuote`

@left BloomCh07
@right Seliph
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}き､貴様がシグルドの･･･
小僧､貴様だけは生か⅛しておかん！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ブルーム王､それは私の言葉だ
もはや逃げられない､あきらめろ
<!-- lit: TODO -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}く､くそ･･･ほざくな小僧！
この上は貴様も道連れだ！
<!-- lit: TODO -->
{wait_press}

### Battle Tine-Bloom
<!-- trigger: Combat: Tine (or Linda) vs Bloom at range 1-2, before the fight; once -->

#### `TineLinda_BloomBattleQuote`

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {child_name Tine}{font_0}か･･･この恩知らずめ！
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}でも､お母さまを死に追いやったのは､
あなたです
忘れたとは言わせません！{wait_press}
<!-- lit: TODO -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､くそ･･･
<!-- lit: TODO -->
{wait_press}

### Battle Tine-Ishtar
<!-- trigger: Combat: Tine (or Linda) vs Ishtar, before the fight; once -->

#### `TineLinda_IshtarBattleQuote`

@left IshtarCh08
@right Tine
<!-- speaker: Ishtar -->
**IshtarCh08:** {font_0}あら､あなたは{child_name Tine}ね､
どうして敵に？
<!-- lit: TODO -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}イシュタル姉様！？
ご､ごめんなさい･･･
<!-- lit: TODO -->
{wait_press}
**IshtarCh08:** {scroll_all}
<!-- speaker: Ishtar -->
{font_0}そう､裏切ったのね･･･
見そこなったわ､{child_name Tine}！
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Banba
<!-- trigger: Defeated: Banba -->

#### `DeathQuote/Gen2EnemyNPC/BanbaCh08`

@right Banba
{font_0}ああ､無念だ･･･
フェトラ､エリウ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh08`

@right Bloom
{font_0}ぐぐっ･･･無念だ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Coulter
<!-- trigger: Defeated: Coulter -->

#### `DeathQuote/Gen2EnemyNPC/Coulter`

@right Coulter
{font_0}トラキアに栄光あれ！
･･･ぐふっ
<!-- lit: TODO -->
{pause 200}\

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh08`

@right Eriu
{font_0}ヴァンパ､フェトラ･･･
これまでだな･･･
<!-- lit: TODO -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh08`

@right Fotla
{font_0}くっ･･･反乱軍め･･･
<!-- lit: TODO -->
{pause 200}\

### Death Maikov
<!-- trigger: Defeated: Maikov -->

#### `DeathQuote/Gen2EnemyNPC/Maikov`

@right DialogueMaikov
{font_0}トラキアばんざい！
･･･ぐふっ
<!-- lit: TODO -->
{pause 200}\

### Death Muhano
<!-- trigger: Defeated: Muhano -->

#### `DeathQuote/Gen2EnemyNPC/Muhano`

@right DialogueMuhano
{font_0}われらがこうも
たやすく敗れるとは･･･
ブルーム王よ､お許しあれ･･･{pause 200}\
<!-- lit: TODO -->

### Death Ove
<!-- trigger: Defeated: Ove -->

#### `DeathQuote/Gen2EnemyNPC/Ove`

@right DialogueOve
{font_0}ば､ばかな･･･
<!-- lit: TODO -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `PlaceholderTitle`

{font_0}８章
<!-- lit: TODO -->
{no_eof}

#### `UnusedPattyFebalBattleQuote`

@right Febal
{font_0}ま､待てよ､{child_name PortraitPatty}
俺は兄ちゃんだ！
はやまるな！！{wait_press}
<!-- lit: TODO -->
