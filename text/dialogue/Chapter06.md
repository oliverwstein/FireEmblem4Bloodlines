# Chapter 6

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans to the centre of the map. -->

#### `WorldMap1`

<!-- direction: A marker runs from Zaxon to Belhalla, and the portraits of Sigurd, Lombard, Reptor and Arvis fade in one by one before the first line. -->
{pause 32}{wmm [115, 44], WMM_Slot0, WMM_ZaxonToBelhalla}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [64, 4]}{pause 22}{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [188, 8]}{pause 22}{wm_load_portrait WM_PortraitSlot4, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot4, [96, 96]}{pause 22}{wm_load_portrait WM_PortraitSlot5, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot5, [38, 80]}{pause 10}王都バーハラでの激しい戦いは
有力諸公のほとんどを死においやり､{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot2}{pause 32}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}

{pause 10}{font_0}アルヴィス卿は自らが計画した通りに
{pause 16}{wm_fade_out_portrait WM_PortraitSlot1}{clear_wmm WMM_Slot0}王国の全権を手に入れることとなった｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans to Grannvale. -->

#### `WorldMap2`

<!-- direction: Belhalla is marked and Arvis's portrait fades in as the first line begins; **the united Grannvale lights up** as the first box ends. -->
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}{pause 2}{wm_load_portrait WM_PortraitSlot5, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot5, [96, 56]}彼は敵対するシレジア､レンスターの
{clear_wmm WMM_Slot0}両王国を滅亡させて大陸を統一し､{pause 10}{wm_highlight WMH_UnitedGrannvale}‖

国民の圧倒的な支持によって
‖

グランベル帝国初代皇帝と
なったのである｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{wm_clear_highlight}{scroll}
<!-- lit: TODO -->

#### `WorldMap3`

{font_0}そしてバーハラの戦いから
十七年の時が流れた｡‖
<!-- lit: TODO -->

<!-- direction: Belhalla is marked again, and the aged Arvis's portrait fades in. -->
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}{pause 20}{wm_load_portrait WM_PortraitSlot5, PortraitDialogueOldArvis}{wm_fade_in_portrait WM_PortraitSlot5, [100, 56]}{font_0}かつてはアルヴィス皇帝を
熱狂して迎えた人々も､{wait_press}{clear_wmm WMM_Slot0}{scroll}

今ではその圧政にあえぎ苦しみ､
‖

また､帝国の支配下にある
地方の国々では､‖

人々はまるで奴隷のような生活を
強いられていた｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans northeast; **Isaach lights up**. -->

#### `WorldMap4`

{pause 2}{wm_highlight WMH_Isaach}{font_0}ここイザークでも､
人々の苦しさは限界に達していた｡{wait_press}{wm_clear_highlight}{scroll}
<!-- lit: TODO -->

{pause 10}\

<!-- direction: The camera shifts slightly south. -->

#### `WorldMap5`

<!-- direction: Ribaut is marked and Danann's portrait fades in. -->
{wmm [116, 148], WMM_Slot0, WMM_RibautCh06}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitDialogueDanann}{wm_fade_in_portrait WM_PortraitSlot1, [62, 96]}{font_0}イザーク王ダナンは
父親であるランゴバルト公爵ににて､{wait_press}{clear_wmm WMM_Slot0}{scroll}

残虐な男であった｡
<!-- lit: TODO -->
‖

<!-- direction: Isaach is marked and Iuchar's portrait fades in; then Sofala with Iucharba's, and Ganeishire with General Harold's. -->
彼はイザークの民を奴隷身分に落とし
‖

みずからはリボーの王宮で
快楽におぼれながらも､‖

{wmm [180, 108], WMM_Slot0, WMM_Isaach}{pause 2}{wm_load_portrait WM_PortraitSlot2, PortraitIuchar}{wm_fade_in_portrait WM_PortraitSlot2, [144, 72]}次男ヨハンをイザーク城に､
{pause 20}{clear_wmm WMM_Slot0}{pause 2}{font_0}三男ヨハルヴァをソファラ城に､{pause 2}{wmm [108, 84], WMM_Slot0, WMM_Sofala}{pause 2}{wm_load_portrait WM_PortraitSlot3, PortraitIucharba}{wm_fade_in_portrait WM_PortraitSlot3, [91, 22]}{wait_press}{pause 8}{clear_wmm WMM_Slot0}{scroll}

{wmm [164, 28], WMM_Slot0, WMM_Ganeishire}{font_0}また辺境のガネーシャ城には
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueHarold}{wm_fade_in_portrait WM_PortraitSlot4, [188, 12]}腹心であるハロルド将軍をおいて､{wait_press}{pause 8}{clear_wmm WMM_Slot0}{scroll}

住民をきびしく弾圧していたのである｡
{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}
<!-- lit: TODO -->

#### `WorldMap6`

{font_0}だが､イザークの民には希望があった｡
‖
<!-- lit: TODO -->

<!-- direction: Tirnanog is marked and Shannan's portrait fades in. -->
{wmm [92, 12], WMM_Slot0, WMM_Tirnanog}{pause 10}{wm_load_portrait WM_PortraitSlot1, PortraitShannan}{wm_fade_in_portrait WM_PortraitSlot1, [48, 8]}北方の隠れ里｢ティルナノグ｣に
シャナン王子の解放軍が結成され､{wait_press}{clear_wmm WMM_Slot0}{scroll}

日に日に力をつけてきた｡
<!-- lit: TODO -->
{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: No marker or portrait is on screen. -->
{font_0}そして､彼ら若き戦士たちの中に
イザークの人々が光の公子とよび､‖

また､グランベルの皇子と敬う
一人の少年の姿があった｡‖
<!-- lit: TODO -->

<!-- direction: Tirnanog is marked again and Seliph's portrait fades in. -->
{wmm [92, 12], WMM_Slot0, WMM_Tirnanog}{pause 10}{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [92, 28]}解放軍の若き盟主､
その名を､セリスといった｡{wait_press}{pause 8}{clear_wmm WMM_Slot0}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{pause 10}{scroll}
<!-- lit: TODO -->

{pause 32}\

## The Opening: Danann's Order and Tirnanog
<!-- act: Ganeishire -->
<!-- trigger: Chapter start -->
<!-- setting: INT. A HALLWAY (Ganeishire and Ribaut) -->
<!-- direction: Danann then walks from down and left, and Ganeishire's units appear around one after another. After the camera scrolls, song plays, the castle name "Tirnanog" shows in blue, and Dalvin's sprite walks in. -->

### Danann and Harold
#### `Opening1`

@left DialogueDanann
@right DialogueHarold
<!-- direction: Danann on the left, Harold on the right. -->
**Danann:** {font_0}ハロルドよ､
反乱軍どもの捜さくはどうなっておる？
‖

いつまで奴らを
野放しにしておくつもりだ！
‖

シャナン王子の反乱軍は
年々大きくなって
ことあるごとにわしらのじゃまをしおる‖

その上､奴らのもとには､
反逆者シグルドの子まで
かくまわれておるというではないか‖

これではわしは､
イザーク王としての立場がない
‖

皇帝陛下に何と言って
おわびすればよいのだ！
<!-- lit: TODO -->
**Harold:** {pause 16}ははっ､申し訳ございません､ダナン様
しか⅛し､ご安心下さい
‖‖

反乱軍のアジトはすでに突きとめ
討伐隊も出撃させております
‖

奴らは､もはやふくろのネズミ
一人残らず討ち取ってごらんにいれます
‖
<!-- lit: TODO -->

**Danann:** うむっ､そうか･･･
しか⅛し言っておくが､油断するな
‖

ガキどもは良いが､
問題はオイフェとシャナンだ
‖

あの二人だけは､
侮ると手ひどい目にあうぞ
<!-- lit: TODO -->
**Harold:** {pause 16}はっ､承知しております
しか⅛し密かに調べたところ､
‖‖

オイフェもシャナンも､
ティルナノグのアジトにはおりません
どうやら外出している様です‖
<!-- lit: TODO -->

**Danann:** なに？　それはまことか！
ならばグズグズするな
すぐに攻撃の命令を出せ！‖

イザークの住民どもは
奴らを解放軍とよび英雄扱いだ
‖

見せしめのためにも手加減はいらぬ
殺せ！　皆殺しにせよ！！
‖

わしはリボーに帰るが､
良い知らせを待っておるぞ
<!-- lit: TODO -->
{wait_press}

### The Hideout Is Found
#### `Opening2`

@right Scathach
<!-- direction: Scathach on the right. -->
{font_0}セリス様､大変です！
この隠れアジトが
敵に知られてしまったようです‖

ガネーシャから
討伐隊が出たとの知らせが！！
‖
<!-- lit: TODO -->

@left Larcei
<!-- direction: Larcei appears on the left. -->
{child_name Scathach}､なにをあわてているのよ
このアジトも
いずれ知れるのは分かっていたこと､‖

向こうから来てくれるなら
手間がはぶけていいじゃない
‖

迎え討って､
ついでにガネーシャまで進撃しましょう
<!-- lit: TODO -->
**Scathach:** {pause 16}{child_name Larcei}､バカを言うな
‖‖

シャナン王子は
イード神殿に行かれたままだし､
オイフェさんたちもまだ帰ってこない‖

おれ達だけで
どうして戦えると言うんだ
‖
<!-- lit: TODO -->

**Larcei:** あら､{child_name Scathach}は恐いの
わたしは平気よ
それにチャンスじゃない‖

王子はわたしたちを子供扱いして､
なかなか実戦に加えてくれなかったけど
もう十分に修行は積んだわ\
<!-- lit: TODO -->
**Scathach:** {pause 16}だけど{child_name Larcei}･･･
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
わたし･･･もう逃げるのはいやなの
奴らはケダモノよ！
わたしのお友達もたくさん殺されたわ‖

帝国兵は
逃げまどう娘達を追いかけて次々と･･･
‖

あのとき､
シャナン王子が助けに来てくれなければ
わたしだって､死んでいた‖

･･･あの子たちの悲しみを､
わたし･･･忘れるもんか！
<!-- lit: TODO -->
**Scathach:** {pause 16}{child_name Larcei}･･･
おまえが悔しいのはわかるさ･･･
だけどな･･･‖‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
@right Seliph

### Seliph Decides
<!-- direction: Seliph appears on the right. -->
{child_name Scathach}は､
私のことを心配してるんだよ
‖

たぶん､
シャナンからきつく言われたんだろう
‖

そうでもなければ
彼が一番さきに飛び出してるはずだ
‖

{child_name Scathach}だって
戦いたくてうずうず⅛してるもの
‖
<!-- lit: TODO -->

<!-- direction: Larcei on the left. -->
**Larcei:** あ､･･･それは･･･そうでした･･･
確かに､セリス様まで
巻き込むわけには･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}あれ､{child_name Larcei}まで､そんなことを？
私だってもう子供じゃない
きみたちと一緒に戦えるさ‖‖

それにこのティルナノグは
大事なふるさとだし､
‖

世話になった人達をおいて
逃げるわけにはいかないよ
‖
<!-- lit: TODO -->

{left}{close_box}{unload_portrait}
@left Scathach
<!-- direction: Scathach on the left. -->
しか⅛し､それでは･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}グズグズしていては間に合わない
{child_name Lana}､街の人たちをたのむよ
私たちは西のくぼちで敵をむかえ討つ{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left Lana
<!-- direction: Lana appears on the left. -->
セリス様､わたしもまいります！
<!-- lit: TODO -->
**Seliph:** {pause 16}だめだ､
きみはシスターだし､戦いには向かない
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
シスターだって戦えます！
わたしもきもちは{child_name Larcei}と同じ､
‖

帝国兵の残虐さは
日をおうごとにひどくなって
‖

とくに女や子供は､
もう生きてはいけない
でも､このまま滅びるのはいや‖

わたしにはわたしの､
戦い方があります！
<!-- lit: TODO -->
**Seliph:** {pause 16}そうか･･･すまない､{child_name Lana}
確かに､きみの言うとおりだ
この戦いはみんなの戦いだものね‖‖

わかった､一緒に行こう
結果はわからないけど､
‖

今､私たちでできることを
せいいっぱいやってみよう
‖
<!-- lit: TODO -->

**Lana:** はい､セリス様！
でも･･･ごめんなさい､生意気いって
<!-- lit: TODO -->
**Seliph:** {pause 16}ははは･･･いいさ
じゃ､{child_name Scathach}､{child_name Larcei}､{child_name Lana}､
いこう！{wait_press}
<!-- lit: TODO -->

## Ganeishire Seized: Lewyn Leaves Julia
<!-- trigger: Seize: Ganeishire -->
<!-- setting: EXT. GANEISHIRE — AN ALLEY (backdrop) -->
<!-- direction: Then Julia is loaded as a player unit. -->

#### `GaneishireSeized1`

@right Seliph
<!-- direction: Seliph on the right, alone. After the press Lewyn appears on the left. -->
{font_0}これがガネーシャ･･･
ずいぶんと荒らされているな･･･
‖
<!-- lit: TODO -->

@left OldLewyn
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリスか､久しぶりだな
<!-- lit: TODO -->
**Seliph:** {pause 16}え？　･･･あっ､レヴィン！！
･･･いや､
･･･シレジアのレヴィン王･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
昔のように､レヴィンでいいさ
シレジアはあのバーハラの戦いの後､
帝国に占領された‖

私は今も
こうして生き恥をさらしているが､
‖

シレジアは母上とともに
誇りを持ったまま滅んだのだ
‖

私は今も昔も､間抜けな吟遊詩人
オイフェはどう言ったか知らないが､
まちがっても私を王などと呼ぶな！\
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィン･･･ごめんなさい･･･
{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ははは､これもシャレさ､気にするな
そんなことより､いよいよ始まったな
長い間､待っていたかいがあったぞ‖

反帝国の兵を挙げるのに
イザークほど都合の良い国はない
<!-- lit: TODO -->
**Seliph:** {pause 16}ええ､この国の人達は勇気があるし､
帝国を心から憎んでいます
‖‖

本当はシャナン王子がいてくれれば
もっと楽に戦えるのだけど
‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
**OldLewyn:** シャナンはイードの神殿に行ったのか？
<!-- lit: TODO -->
**Seliph:** {pause 16}ええ､
イザーク王家の家宝､神剣バルムンクが
イード神殿にあるという情報があって･･･‖‖

でも､あそこは
邪悪な暗黒司祭が支配しているというし､
みんな心配しています‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
**OldLewyn:** まあ､彼のことだ､心配はいらんさ
それよりもセリス､頼みがある
<!-- lit: TODO -->
**Seliph:** {pause 16}え？　なんでしょう
私にできることなら
喜んでお受けしますが{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- direction: Then the right box is closed, a sound effect plays and Julia's portrait appears on the right. -->
<!-- speaker: Lewyn -->
ユリア､来なさい
<!-- lit: TODO -->
{right}{play_sfx2b $E1}{pause 40}{close_box}{unload_portrait}
@right Julia
{play_song $84}\
<!-- speaker: Lewyn -->
**OldLewyn:** この子は､幼い頃に
バーハラの都で倒れているのを私が助け‖

今まではシレジアの辺境で
保護してきたのだが､
‖

そこもいよいよ危なくなってきたので
やむなく連れてきた
‖

だが､私はこれから
レンスターまで行かねばならん
少々足手まといなんだ‖

セリス､
{right}{close_box}{unload_portrait}
@right Seliph
**OldLewyn:** 悪いがしばらく
この子を預かってくれないか‖

この子はかわいそうな娘だ
なにかひどいショックを受けたのか､
‖

私が助けたときには､
何一つ記憶がなかった
いまも､まだ･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}！　･･･そんなことが･･･
わか⅛りました､私にお任せ下さい
‖‖

でも､
できるだけ早く迎えに来て下さいね
ユリアも･･･心細いでしょうから‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
**OldLewyn:** ああ､わかっている
おまえたちがイザーク全土を
制圧する頃には私も戻るさ‖

じゃ､がんばれよ　セリス
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィンも､気を付けて！
{wait_press}
<!-- lit: TODO -->

### Seize Ganeishire: Julia
<!-- direction: After a fade the second box plays with Seliph on the left and Julia on the right. -->

#### `GaneishireSeized2`

@left Seliph
@right Julia
<!-- direction: Seliph on the left, Julia on the right. -->
**Seliph:** {font_0}ユリア､
心細いだろうけど､心配はいらないよ
‖

レヴィンが戻るまで､
ぼくがきみを守るから･･･って､
‖

ほんとは
まだそんなに強くないんだけどね
‖

でも､ぼくはがんばって強くなる
みんなを守れるように､
‖

そして､
帝国の圧政からみんなを助けるために､
ぼくは父上のように､強くなるんだ･･･\
<!-- lit: TODO -->
**Julia:** {pause 16}セリス様･･･････
{wait_press}
<!-- lit: TODO -->

## Oifey's Group Arrives
<!-- act: Isaach and Sofala -->
<!-- trigger: Turn 3, player phase; once -->

#### `OifeyGroupSpawn`

@left Oifey
@right Lester
<!-- direction: Oifey spawns on the left, Lester on the right. -->
**Oifey:** {font_0}くっ･･･しまった
すでに戦いは始まっているのか
<!-- lit: TODO -->
**Lester:** {pause 16}われらが
諸国の状況を見て回っている間に､
ティルナノグの情報がもれたようですね‖‖

みんな無事だといいのですが
<!-- lit: TODO -->
‖

{left}{close_box}{unload_portrait}
@left Diarmuid
{child_name Lester}､
なにをひと事のように言ってる
‖

おまえの妹の{child_name Lana}だって､
戦いに巻き込まれているかも
知れないのだぞ‖
<!-- lit: TODO -->

{right}{close_box}{unload_portrait}
@right Oifey
**Diarmuid:** オイフェ様､急ぎましょう
セリス様が心配です！
<!-- lit: TODO -->
**Oifey:** {pause 16}そうだな､{child_name Diarmuid}､{child_name Lester}､
戦場まで一気に駆け抜けるぞ！
<!-- lit: TODO -->
{wait_press}

## Fee and Arthur Arrive
<!-- trigger: Any turn, player phase; if Ganeishire is seized; once -->

#### `FeeArthurSpawn`

@right Fee
<!-- direction: Fee appears on the right. -->
{font_0}ふーっ､ごめんねマーニャ
重たかったでしょ
<!-- lit: TODO -->
‖

@left Arthur
<!-- direction: Arthur appears on the left. -->
ふーん､
そのペガサスはマーニャっていうのか
<!-- lit: TODO -->
**Fee:** {pause 16}{child_name Arthur}､いいかげんにしてよ
もう少し､もう少しって､
結局イザークまできたじゃない！{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
無理を言って悪かったな､{child_name Fee}
もう少しなんだけど
まあ､いいや､あとは歩いてゆくさ\
<!-- lit: TODO -->
**Fee:** {pause 16}いったいどこに行くつもりなのよ
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
アルスター
<!-- lit: TODO -->
**Fee:** {pause 16}ア､アルスター！？
あんた､バカじゃない
<!-- lit: TODO -->
‖‖

アルスターっていったら
海をこえてさらに南､
<!-- lit: TODO -->
‖

ここからいったい
どれだけあると思っているのよ
歩いていけるわけないじゃない！‖
<!-- lit: TODO -->

**Arthur:** いいさ､別に急ぐ旅でもないし
<!-- lit: TODO -->
**Fee:** {pause 16}アルスターにいったい何があるのよ
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
そこに､
幼いときに生き別れた妹がいるらしい
<!-- lit: TODO -->
‖

おれは小さいときに母と妹を奪われて
シレジアの片いなかで､一人ぼっちで
暮らしてきたけど‖
<!-- lit: TODO -->

そんな話をきいちゃ､やっぱりなぁ･･･
会いたいよ･･･\
<!-- lit: TODO -->
**Fee:** {pause 16}ふーん､そうなんだ
わかるよ､そのきもち
あたしだって､お兄ちゃんに会いたいもの{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
きみも生き別れ？
<!-- lit: TODO -->
**Fee:** {pause 16}ううん､ずっとシレジア⅛で一緒だったよ
でも､お兄ちゃん､旅に出た
お父さんを捜すんだって言ってさ{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
父さんを？
<!-- lit: TODO -->
**Fee:** {pause 16}あたし達のお父さんね､行方不明なの
お母さん､ずっと待ってたけど
帰ってこなかった{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
それで､お母さんは？
<!-- lit: TODO -->
**Fee:** {pause 16}しんじゃった､病気で･･･
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
そうか･･･ごめん､
へんなこときいちゃったな
<!-- lit: TODO -->
**Fee:** {pause 16}いいの､
あなた､へんなヤツだと思ってたけど､
そう悪いひとでもないみたいね{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
ははは､これはどうも
見直してくれたってわけかい
<!-- lit: TODO -->
**Fee:** {pause 16}まあね
それで､ホントにこれからどうするの？
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
うん､そうだなぁ･･･
だけど､そういうきみは？
<!-- lit: TODO -->
**Fee:** {pause 16}あたしは､
イザークの解放軍に参加するの
<!-- lit: TODO -->
‖‖

小さい頃ね､お母さんからきいた
聖騎士シグルドと勇者達の物語
ずっとあこがれてたの‖
<!-- lit: TODO -->

そのシグルド様のご子息がね､
イザークで旗あげをしたのよ
<!-- lit: TODO -->
‖

これはあたしも
がんばんなくっちゃ､と思ってさ､
あわててシレジアを出てきたわけ‖
<!-- lit: TODO -->

**Arthur:** へぇー､面白そうだな
よし､俺もしばらく手伝うよ
乗せてもらった礼もあるしな\
<!-- lit: TODO -->
**Fee:** {pause 16}オッケー､そうこなくっちゃ､
がんばりましょうね､あいぼう！
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
ははは､元気なヤツだな
<!-- lit: TODO -->
{wait_press}

## Schmidt Arrives
<!-- trigger: Any turn, Ribaut phase; if Ganeishire is seized; once -->

#### `SchmidtSpawn1`

@right DialogueDanann
{font_0}ガネーシャが反乱軍の手におちただと？
ハロルドめ､ぬか⅛りおって！
‖

ワシの息子たちは何をしておるのだ！
さっさと反乱軍を討てと伝えろ！
{wait_press}
<!-- lit: TODO -->

#### `SchmidtSpawn2`

@right Iucharba
親父が攻撃命令を出してきただと？
{child_name Larcei}がいる軍と戦えってのか？
くそっ､どうすればいいんだよぉ{wait_press}
<!-- lit: TODO -->

#### `SchmidtSpawn3`

@right Iuchar
{font_0}ガネーシャを攻撃せよ､だと？
やれやれ､父上のご命令か
‖

しか⅛し､
私には{child_name Larcei}と戦うことなどできん
ああっ､いったいどうすれば･･･{wait_press}
<!-- lit: TODO -->

## Larcei and the Two Brothers
<!-- setting: EXT. ISAACH — MAP -->
<!-- direction: After a brother joins, if both Danann and the brothers' gap permit, Ribaut's phase plays once (see 5c). -->

### Talk Larcei-Iucharba: Iucharba Joins
<!-- trigger: Talk: Larcei (or Creidne) → Iucharba; once, instead of Iuchar -->

#### `LarceiCreidne_IucharbaTalk`

@left Iucharba
@right Larcei
<!-- direction: Iucharba on the left, Larcei on the right. -->
**Iucharba:** {child_name Larcei}{font_0}じゃねえか！
俺に会いたくなって､
ここまで来たのか？\
<!-- lit: TODO -->
**Larcei:** {pause 16}ふふっ､ヨハルヴァ･･･相変わらずね
あなたは荒くれだけど､
確かに悪い人じゃない‖‖

少なくとも､
女､子供に手出しはしなかったもの
‖

わたしだって､
できることなら戦いたくはないわ
‖
<!-- lit: TODO -->

**Iucharba:** おれは､
兄貴達みたいにクールじゃねえよ
力でごり押しするのは好きじゃねえんだ‖

それに､ロプト教団のやり方には､
もうがまんできねえ
‖

国じゃ､罪もない子供達を
いけにえにしているって言うし､
‖

それにモンク一つ言えねえオヤジにも
愛想が尽きた
‖

{child_name Larcei}が望むなら､
おれの部隊ごとおまえにくれてやらあ
<!-- lit: TODO -->
**Larcei:** {pause 16}え！　･･･本気なの？
ヨハルヴァ､あんたって人は･･･
‖‖

ごめんなさい
いままで少し誤解してたみたい
‖
<!-- lit: TODO -->

**Iucharba:** いいさ､確かに酷いこともやってきた
その罪滅ぼしもあるし､やってやるぜ
‖

おおしっ､今日からおれらは解放軍だ！
てめえら､愛と正義のために戦おうぜ！！
{wait_press}
<!-- lit: TODO -->

### Talk Larcei-Iucharba: Iuchar Answers
<!-- trigger: Talk: Larcei (or Creidne) → Iucharba; then Iuchar answers if alive -->

#### `LarceiCreidne_IucharbaTalkIucharResponse`

@right Iuchar
<!-- direction: Iuchar on the right. -->
{font_0}ヨハルヴァが解放軍についただと？
くっ･･･ヨハルヴァめ､
抜け駆けしおって！‖

ええい､全軍､攻撃開始だ！
<!-- lit: TODO -->
{wait_press}

### Talk Larcei-Iuchar: Iuchar Joins
<!-- trigger: Talk: Larcei (or Creidne) → Iuchar; once, instead of Iucharba; Iucharba then answers if alive -->

#### `LarceiCreidne_IucharTalk`

@left Iuchar
@right Larcei
<!-- direction: Iuchar on the left, Larcei on the right. -->
**Iuchar:** {font_0}ああ､{child_name Larcei}･･･わが愛しの人よ
ついに運命の日は来たり･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}ヨハン？　何を言っているの？
なにか悪い物でもたべたのか？
<!-- lit: TODO -->
{wait_press}
**Iuchar:** {scroll_all}
{child_name Larcei}･･･
きみの言葉は小鳥のさえずり
きみのひとみは､星のまたたき‖

ああ､もはや､
きみなしでは生きてはいけない･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}やめろ！､きもちが悪い！
ここは戦場なのだぞ
とても正気とは思えない{wait_press}
<!-- lit: TODO -->
**Iuchar:** {scroll_all}
私の心が､
いつわりではない証拠をみせる
愛は時に､人を狂わせるものなのだ‖

全軍に告ぐ､
これより我が軍は､解放軍に協力する！
‖

今日から我らは､愛と正義と､
{child_name Larcei}のために戦うのだ！！
<!-- lit: TODO -->
{wait_press}

#### `LarceiCreidne_IucharTalkIucharbaResponse`

@right Iucharba
<!-- direction: Iucharba on the right. -->
{font_0}ちくしょう､ヨハン兄貴め！
抜け駆けして
{child_name Larcei}の味方につきやがった‖

こうなったら､戦ってやるぜ！
全軍､攻撃にうつれ！
<!-- lit: TODO -->
{wait_press}

### Danann's Answer
<!-- trigger: Any turn, Ribaut phase; once a brother has joined via Larcei's talk; if Danann is alive -->

#### `BrotherRecruitedDanannResponse`

@left DialogueDanann
@right DialogueSchmidt
<!-- direction: Danann on the left, Schmidt on the right. -->
**Danann:** 何をしておるのだ！
あのバカ息子どもめ､
戦い方も知らんのか！‖

シュミット､お前が行け､
反乱軍にうばわれた城を取り戻すのだ！
<!-- lit: TODO -->
**Schmidt:** {pause 16}はい､ダナン様､おまかせください
{wait_press}
<!-- lit: TODO -->

### When the Brother Stands Next to Larcei
<!-- trigger: Within 1 tile: Iucharba or Iuchar and Creidne, on their 10th such action after joining; once -->

#### `Piece_CreidneBrotherAdjacent1`

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{left}{font_0}おい！
私のまわりをうろちょろするな！
うっとうしい！{right}{pause 16}\
<!-- lit: TODO -->

#### `Piece_CreidneIucharAdjacent`

<!-- direction: The brother (Iuchar) on the right. -->
<!-- speaker: Iuchar -->
{font_0}そう､つれない事を言うなよ
これが私の愛の表現なんだよ
‖‖

いつでも私が見守ってるという事を
忘れないでおくれ
‖
<!-- lit: TODO -->

{left}

#### `Piece_CreidneIucharbaAdjacent`

<!-- direction: The brother (Iucharba) on the right. -->
<!-- speaker: Iucharba -->
{font_0}うぅ･･･､
俺はお前を守ってやろうと思って･･･
{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

#### `Piece_CreidneBrotherAdjacent3`

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{font_0}･････
{wait_press}
<!-- lit: TODO -->

## Isaach Seized

### Seize Isaach: If Danann Lives
<!-- trigger: Seize: Isaach; if Danann is alive -->

#### `IsaachSeizedDanannAlive`

@left CivilianOldMan
@right Seliph
<!-- direction: The elder on the left, Seliph on the right. -->
<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}これはこれは､セリスさま
よくご無事で
<!-- lit: TODO -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
セリス様のおかげで､
イザークもようやく解放されるのだと\
<!-- lit: TODO -->
**Seliph:** {pause 16}いえ､私の力などびびたるもの
すべては
イザークの人達の力によるものです‖‖

わたしこそ長い間､
助けていただきました
‖
<!-- lit: TODO -->

<!-- speaker: Elder -->
**CivilianOldMan:** 思えば､不思議なめぐりあわせです
イザークの先王は､
シグルド公子の父上を信頼し‖

シグルド公子はシャナン王子を助け､
今またシャナン王子があなたを助ける
まさに､運命のいたずらというものか\
<!-- lit: TODO -->
**Seliph:** {pause 16}イザークは､私にとっても第二の祖国
シャナン王子とは
永遠の友でありたいと願っています{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
あなた様が､グランベル王家の
正当な後継者であることは､
‖

いまや､誰一人として
うたがうものはおりません
‖

どうか､正義の旗を
バーハラに押し進めてくださいませ
<!-- lit: TODO -->
{wait_press}

### Seize Isaach: If Danann Is Dead
<!-- trigger: Seize: Isaach; if Danann is dead -->

#### `IsaachSeizedDanannDead`

@right CivilianOldMan
<!-- direction: The elder alone, on the right. -->
<!-- speaker: Elder -->
{font_0}セリス様のおかげで
この国にも平和が戻りました
ありがとうございます{wait_press}
<!-- lit: TODO -->

## Sofala Seized

### Seize Sofala: If Danann Lives
<!-- trigger: Seize: Sofala; if Danann is alive -->

#### `SofalaSeizedDanannAlive`

@left CivilianOldMan
@right Seliph
<!-- direction: The elder on the left, Seliph on the right. -->
<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}セリス様､街を解放していただき
ありがとうございます
<!-- lit: TODO -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
<!-- lit: TODO -->
**Seliph:** {pause 16}もう少しご辛抱下ごさい
必ずリボーのダナン王を倒し､
イザーク全土を解放してみせます{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
これは､心強いお言葉
しか⅛しどうか無理はされぬよう
‖

セリス様はいまや､
世界の人達にとって唯一の希望
‖

この暗黒の世界を救えるのは､もはや
あなた様しかおられぬのですから･･･
{wait_press}
<!-- lit: TODO -->

### Seize Sofala: If Danann Is Dead
<!-- trigger: Seize: Sofala; if Danann is dead -->

#### `SofalaSeizedDanannDead`

@right CivilianOldMan
<!-- direction: The elder alone, on the right. -->
<!-- speaker: Elder -->
{font_0}セリス様のおかげで
この国にも平和が戻りました
ありがとうございます{wait_press}
<!-- lit: TODO -->

## The Ending: Lewyn's Charge to Seliph
<!-- act: Ribaut -->
<!-- trigger: Seize: Ribaut; if Julia was not captured -->
<!-- setting: EXT. A CASTLE GATE (backdrop) -->

#### `Ending`

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}みごとだセリス
イザークの解放は無事に終わったな
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィン､帰っていたんだね
{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ああ･･･今､戻ったばか⅛りだ
セリス､世界は今ゆれ動いている
{play_sfx2b $E1}なぜだかわかるか\
<!-- lit: TODO -->
**Seliph:** え？　いえ･･･私にはまだ･･･
<!-- lit: TODO -->
{wait_press}{pause 10}{play_song $86}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
アルヴィス卿によって世界が統一され､
グランベル帝国が生まれてすでに十五年
初めのころはそれほど悪くはなかった‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
アルヴィス皇帝は
絶対的な法治主義をもって世界に君臨し
‖

少々きゅうくつではあったが､
平和でおだやかな時間が流れた
‖

しか⅛し､ここ数年のあいだに､
皇帝のやり方は一変してしまった
力による支配､民への弾圧､‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
そして･･･邪教の復活､
ロプト教団の勢力は
今や世界をおおわんばか⅛り､‖

いけにえの儀式も復活し､
ロプト神の復活祭に向けて､
世界中で子供狩りが行われている‖

それに反抗したものはみな捕らえられて
奴隷となったり処刑されたり､
‖

まさに､あのいまわしいロプト帝国が
再建されようとしているのだ
<!-- lit: TODO -->
**Seliph:** {pause 16}そんな･･･！
うわさにはきいていたけど･･･
まさか本当だったとは･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
イザークはまだいいほうだ
ダナンの二人の息子は､
子供狩りだけは承知しなかったらしい\
<!-- lit: TODO -->
**Seliph:** {pause 16}･･････
<!-- lit: TODO -->
{wait_press}
<!-- speaker: Lewyn -->
**OldLewyn:** {scroll_all}
世界では今､
各地で反乱が起こっているが
どれもまとまりなく､‖

帝国の圧倒的な戦力の前に､
叩きつぶされている
{wait_press}{play_sfx2b $E0}{pause 15}{scroll}
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
{play_song $87}世界は､救世主を必要としているのだ
わかるか､セリスよ､
おまえが世界を救わねばならぬ‖

それができるのはおまえしかいないのだ
<!-- lit: TODO -->
**Seliph:** {pause 16}待って下さい
ぼくにはそんな力は･･･
{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえには､その義務がある
おまえは皇女ディアドラの第一子､
つまり､ユリウス皇子の兄に当たる‖

聖者ヘイムの直系として､
聖戦士たちをまとめ､
世界を闇から救う義務があるのだ\
<!-- lit: TODO -->
**Seliph:** {pause 16}それは･･･
{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
それに､力もある
まだ､目覚めてはいないが
おまえは聖騎士バルドの末裔､‖

聖剣ティルフィングを手にすれば
その力は天にもとどくはずだ
<!-- lit: TODO -->
**Seliph:** {pause 16}でも･･･
{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そして､最後に神の意志
‖

おまえは､
非業の死をとげたシグルドの子として
その遺志を継がねばならぬ‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
もはや､迷うときではない
わかるなセリス
<!-- lit: TODO -->
**Seliph:** {pause 16}はい･･･わか⅛りました
それが私の運命なら､私は行きます
神の御心のおもむくままに･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
運命は一つではない
お前だけのものでもない
それはいずれわかるときもくるだろう‖

シグルドはお前に多くのものを残した
その最たるものが､友､だ
私がおまえと共にあるのも､そのひとつ‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
多くの若者が､おまえのもとに集うのも
父の優しさゆえと､感謝するのだ
<!-- lit: TODO -->
**Seliph:** {pause 16}はい､父は多くの人から愛され､
信頼されました
私も､そうありたいと願っています{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ならばよし
では､次なる目的はレンスターだな
‖

シグルドの親友だったキュアンの子が､
レンスターで兵を挙げたが苦戦している
彼らを救わねばならない‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
イザークの守りは
この国の者たちにまかせて
すぐに出発だ‖

シャナン王子とは途中で合流すればいい
<!-- lit: TODO -->
**Seliph:** {pause 16}はい！
{wait_press}
<!-- lit: TODO -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Arthur-Seliph
<!-- trigger: Talk: Arthur ↔ Seliph -->

#### `ArthurAmid_SeliphTalk`

@left Arthur
@right Seliph
**Arthur:** {font_0}セリス様､初めまして
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
私は{child_name Arthur}､
シレジアから来ました
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}きみが{child_name Arthur}か！？
みんなを助けてくれたんだってね
ありがとう{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
{font_0}いいえ､どういたしまして
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}きみは魔法が使えるのか
すごいな
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
母が魔法戦士でしたから･･･
でも､私なんてまだまだです
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}それは私たちも同じだ
<!-- lit: TODO -->
‖‖

でも､みんなで力を合わせれば
世の中を変えられるかも知れない
そう思って私たちは立ち上がったんだ‖
<!-- lit: TODO -->

**Arthur:** {font_0}そうですね･･･私もおよばずながら､
お力になりましょう
セリス様､よろしくお願いします{wait_press}
<!-- lit: TODO -->

### Talk Dalvin-Creidne
<!-- trigger: Talk: Dalvin → Creidne -->

#### `DalvinCreidneTalk`

@left Dalvin
@right Creidne
**Dalvin:** {font_0}ラドネイ､大丈夫か？
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}ええ､なんとかね･･･
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}わかっているわよ
もう子供じゃないんだから
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}だけど不思議だよな
俺にはヨハンやヨハルヴァの
気がしれないよ\
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}あたしは迷惑してるの
男なんて大きらい！
ムシズがはしるわ{wait_press}
<!-- lit: TODO -->
**Dalvin:** {scroll_all}
{font_0}おまえの男ぎらいは
帝国兵が原因なんだろう
でもあんなヤツらばか⅛りが男じゃないぜ\
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}うん､それはわかってる
でも今はまだダメね･･･
そばにいるだけで､きもちが悪くなるの{wait_press}
<!-- lit: TODO -->
**Dalvin:** {scroll_all}
男なら誰でもか？
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}もちろんセリス様やロドルバンは別よ
<!-- lit: TODO -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ふっ､そしてシャナン様か
<!-- lit: TODO -->
**Creidne:** {pause 16}{font_0}ロ､ロドルバン！！
<!-- lit: TODO -->
{wait_press}

### Talk Deimne-Muirne
<!-- trigger: Talk: Deimne → Muirne -->

#### `DeimneMuirneTalk`

@left Deimne
@right Muirne
<!-- direction: Deimne on the left, Muirne on the right. -->
**Deimne:** {font_0}マナ！？
おまえまで戦いに加わっているのか？
<!-- lit: TODO -->
**Muirne:** {pause 16}{font_0}そうよ､ディムナ兄さん
だってセリス様が心配だもの
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}ふーん､やっぱりな･･･
<!-- lit: TODO -->
**Muirne:** {pause 16}{font_0}な､なによ･･･
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}うん･･･
まあ､いいさ､でも深入りはするな
<!-- lit: TODO -->
‖

セリス様はグランベル王家の血を引く
高貴な方なんだ
<!-- lit: TODO -->
‖

本当なら俺達のような平民は
近づくことさえできない
泣くことになるのはおまえだぞ\
<!-- lit: TODO -->
**Muirne:** {pause 16}{font_0}そんな･･･
兄さんは誤解しているわ
<!-- lit: TODO -->
‖‖

わたしはただ､
セリス様を守ってあげたいだけなのに
<!-- lit: TODO -->
‖

**Deimne:** {font_0}そうか･･･それならいいんだ
ごめんよマナ､
俺はおまえが心配だから･･･\
<!-- lit: TODO -->
**Muirne:** {pause 16}{font_0}うん､わかってる･･･
ありがとう､ディムナ兄さん･･･
<!-- lit: TODO -->
{wait_press}

### Talk Fee-Seliph
<!-- trigger: Talk: Fee → Seliph -->

#### `FeeSeliphTalk`

@left Fee
@right Seliph
**Fee:** {font_0}セリス様ですか！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}シレジアから来ました
{font_0}わたし､{child_name Fee}っていいます
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なの？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}ううん､まだ騎士じゃないけど･･･
でも､お母さまは天馬騎士だった
<!-- lit: TODO -->
‖

前の戦争では､
シグルド様と共に戦ったのですよ
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そうか･･･
父上にかわって礼を言います
でも､きみはどうして？{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: TODO -->
‖

セリス様が
帝国打倒の戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: TODO -->

セリス様､
わたしも解放軍に参加させて下さい
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: TODO -->

### Talk Hermina-Seliph
<!-- trigger: Talk: Hermina → Seliph -->

#### `HerminaSeliphTalk`

@left Hermina
@right Seliph
**Hermina:** {font_0}セリス様ですか！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}シレジアから来ました
わたし､フェミナっていいます
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なのか？
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､まだ修行中だけど･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そうか･･･
でもどうしてイザークに？
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: TODO -->
‖

セリス様が帝国打倒の
戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: TODO -->

セリス様､わたしも解放軍に
参加させて下さい
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: TODO -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: TODO -->

### Talk Julia-Seliph: Isaach Seized
<!-- trigger: Talk: Julia → Seliph; if Isaach is seized; once -->

#### `JuliaSeliphTalkIsaachSeized`

@left Seliph
@right Julia
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
イザークの城で見つけたんだ
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}リザイアという光の魔道書なんだって
きみには使えるよね
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}はい､光の魔道書なら
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}よかった
これならきみを守ってくれるはずだ
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}セリス様･･･
ありがとうございます
<!-- lit: TODO -->
{wait_press}

### The Isaach Army Speaks to Iuchar
<!-- trigger: Talk: Tristan, Deimne, Diarmuid or Lester → Isaach axe knight; until Schmidt arrives -->

#### `IsaachArmyTalk`

@right Soldier2
{font_0}はぁ､ヨハン様にもまいるよな
女にはからきし弱いのに
オレ達にはめちゃくちゃきびしいんだぜ‖
<!-- lit: TODO -->

@left Iuchar
何か言ったか？
<!-- lit: TODO -->
**Soldier2:** {pause 16}{font_0}い､いえ！
なんでもございませんです！　はい
<!-- lit: TODO -->
{wait_press}

### Talk Lester-Lana
<!-- trigger: Talk: Lester → Lana -->

#### `LesterLanaTalk`

@left Lester
@right Lana
<!-- direction: Lester on the left, Lana on the right. -->
**Lester:** {font_0}ラナ！？
おまえまで戦いに加わっているのか？
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}ええ､レスター兄様
セリス様が心配だから･･･
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか､やっぱりな･･･
‖

でも気を付けてくれよ
おまえにもしもの事でもあれば
母上が悲しまれる\
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}ええ､でもね､にいさま
エーディン母さまは言われました
‖‖

私たちは
イザークの人々に恩があるから､
できることはしましょうって‖
<!-- lit: TODO -->

**Lester:** {font_0}ああ､この国の人達が
助けてくれなかったら
俺たちは生きてこれなかった‖

･･･それで､母上は？
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}ティルナノグの修道院で
働いておられます
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか･･･ラナ､母上のためにも
そして､まだ見ぬ父上のためにも
俺たちはがんばろう‖

そしていつの日かきっと
母上のふるさと､ユングヴィに帰るんだ
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}はい､レスター兄様
<!-- lit: TODO -->
{wait_press}

### Talk Lana-Julia
<!-- trigger: Talk: Lana ↔ Julia -->

#### `LanaMuirne_JuliaTalk`

@left Lana
@right Julia
<!-- direction: Lana on the left, Julia on the right. -->
**Lana:** {font_0}こんにちは､ユリア
レヴィン様がいなくて
さみしいでしょう？\
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}あなたは{child_name Lana}ね
いいえ､わたしは大丈夫です
さみしくなんてありません{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}セリス様がね､
あなたの事をとても心配されていました
‖

なにか困ったことがあったら
わたしに言ってね
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}ええ､ありがとう･･･
<!-- lit: TODO -->
{wait_press}
**Lana:** {scroll_all}
{font_0}それと､これをあなたに
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}これは､リライブの杖ですか
<!-- lit: TODO -->
{wait_press}
**Lana:** {scroll_all}
{font_0}ええ､あなたなら使えるでしょう？
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}わたしにくださるの？
･･･ありがとう､{child_name Lana}‖‖

これでわたしも
みんなの役にたてます
<!-- lit: TODO -->
‖

**Lana:** {font_0}ユリア､わたしたち､
力を合わせてがんばりましょうね
<!-- lit: TODO -->
{wait_press}

### Talk Julia-Seliph: Sofala Seized
<!-- trigger: Talk: Julia → Seliph; after Sofala is seized, if Isaach is not seized; once -->

#### `JuliaSeliphTalkSofalaSeized`

@left Seliph
@right Julia
<!-- direction: Seliph on the left, Julia on the right. -->
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
ソファラの城で見つけたんだ
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}オーラという光の魔道書なんだって､
きみには使えるよね
<!-- lit: TODO -->
**Julia:** {pause 16}{font_0}オーラ･･･
なぜかなつか⅛しいひびきがします･･･
‖‖

セリス様､
ありがとうございます
<!-- lit: TODO -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`

@left Oifey
<!-- lit: TODO -->
@right Seliph
**Oifey:** {font_0}セリス様､ご無事でしたか！
**Seliph:** {pause 16}{font_0}オイフェ､戻ってくれたんだね
各国の様子はどうだった？
{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
{font_0}はい､状況はますますひどくなっています
世界中の人々が帝国の圧政にあえぎ
各地で反乱がおきています\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}やはりそうか･･･､
帝国の圧政は
イザークだけではなかったんだね‖‖

オイフェ､彼らを救えないだろうか？
‖
<!-- lit: TODO -->

**Oifey:** 残念ですが今の私達には､
帝国と戦えるほどの力はありません
<!-- lit: TODO -->
**Seliph:** {pause 16}でも､イザークの解放戦争は
始まってしまった
もう後戻りはできない･･･{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
ええ､
セリス様の所在が明らかになった以上
もう隠れているわけにはゆきません‖

少々無謀な戦いではありますが､
やむをえぬでしょう･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}かってに戦いを始めてしまって
すまないと思っている
‖‖

でもイザークの人々は､もうこれ以上
ダナンの圧政にはたえられないんだ
オイフェ､わかってほしい･･･‖
<!-- lit: TODO -->

**Oifey:** ええ､セリス様
このうえは一刻も早く
王都のリボーまで攻め上りましょう‖

グズグズしていては
帝国の援軍が来るかも知れません！
{wait_press}
<!-- lit: TODO -->

### Talk Scathach-Larcei
<!-- trigger: Talk: Scathach → Larcei -->

#### `ScathachLarceiTalk`

@left Scathach
<!-- lit: TODO -->
@right Larcei
**Scathach:** {font_0}ラクチェ､大丈夫か？
**Larcei:** {pause 16}{font_0}うん､なんとかね･･･
{wait_press}
<!-- lit: TODO -->
**Scathach:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}わかっているわ
もう子供じゃないんだから
{wait_press}
<!-- lit: TODO -->
**Scathach:** {scroll_all}
{font_0}シャナン王子はな､
おまえの気の強さは
母親にそっくりだと言っておられたぞ\
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}アイラ母様の事ね･･･
でも私はぜんぜんおぼえていない
スカサハは？{wait_press}
<!-- lit: TODO -->
**Scathach:** {scroll_all}
俺だっておぼえてないさ
‖

だっておまえと俺は双子なんだし､
俺達､まだふたつにも
なってなかったんだぞ‖

オイフェさんに連れられて
イザークに逃れてきたけど､
母さんは結局帰ってこなかった‖

やっぱり､
バーハラの戦いで死んだのかな･･･
<!-- lit: TODO -->
**Larcei:** {pause 16}{font_0}スカサハ！
それは言わない約束でしょう！
母様は生きているわ！！‖‖

そんな事は二度と言わないで！
‖
<!-- lit: TODO -->

**Scathach:** {font_0}･･･すまんラクチェ･･･
そうだった･･･ごめん
{wait_press}
<!-- lit: TODO -->

### Talk Seliph-Lana
<!-- trigger: Talk: Seliph ↔ Lana -->

#### `Seliph_LanaMuirneTalk`

@left Seliph
@right Lana
**Seliph:** {child_name Lana}{font_0}､こんなところにいては
危険だよ
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}あっ､はい､わたしは大丈夫です
{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}でも､気を付けて
{child_name Lana}はねらわれやすいから
前に出てはだめだ\
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}でも･･･
{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{child_name Lana}{font_0}･･･きみの事が心配なんだ
<!-- lit: TODO -->
**Lana:** {pause 16}{font_0}･･･はい､セリス様･･･
{wait_press}
<!-- lit: TODO -->

### The Sofala Army Speaks
<!-- trigger: Talk: anyone → Sofala fighter -->

#### `SofalaArmyTalk`

@left Soldier2
{right}{open_box}{load_slot_portrait}\
**Soldier2:** {font_0}ヨハルヴァ様も､もの好きだよな
あんな気の強い女のどこがいいのかねぇ
‖

オレだったらもっとこう･･･
な､なにを言わせるんだ！
<!-- lit: TODO -->
<!-- speaker: Right Soldier -->
{right}{pause 16}{font_0}･･････
{wait_press}
<!-- lit: TODO -->

## Events

### Deimne Visits Isaach
<!-- trigger: Enters castle: Deimne at Isaach -->

#### `DeimneIsaachVisit`

@right CivilianYoungWoman
<!-- speaker: Karen -->
{font_0}あれ？　あなたディムナ？
{pause 25}そうよ､ディムナでしょ！
<!-- lit: TODO -->
‖

@left Deimne
<!-- direction: Deimne enters on left. -->
{font_0}え？　カレン？　カレンじゃないか！
久しぶりだね
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ほんっと～っに久しぶりね！
あなたとマナがこの街を出ていってから
何年たつか⅛しら･･･‖‖
<!-- lit: TODO -->

<!-- speaker: Karen -->
でもよかったわ､元気そうで
<!-- lit: TODO -->
‖

**Deimne:** {font_0}うん､セリス様が帝国の支配から
世界を解放するために立ち上がられて
それでぼくも参加させてもらってるんだ‖
<!-- lit: TODO -->

まだ､あまりお役にたてないけどね
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフ､かっこいいわね
小さな頃は毎日のように
私に泣かされてたのに･･･{wait_press}
<!-- lit: TODO -->
**Deimne:** {scroll_all}
{font_0}ははは､それは言わない約束だろ
でも､もっともっと強くならなくちゃって
思ってるよ‖
<!-- lit: TODO -->

カレンや､世界のみんなが
平和で暮らせるようになるためにね
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}そう･･･､{pause 25}がんばってね･･･
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}どうしたの？　うつむいちゃって
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ううん､なんでもない･･･
これを持っていって､きっと役にたつわ
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}これは？
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}かあさんの形見のネックレスよ
これをつけると力がわいてくるの
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}えっ､そんなものもらえないよ！
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}いいえっ､あなたが持ってた方が
母さんも喜ぶわ､このネックレスの力を
発揮する時が来たって‖‖
<!-- lit: TODO -->

<!-- speaker: Karen -->
･･･ね､そうして
<!-- lit: TODO -->
‖

**Deimne:** {font_0}･･･ありがとう､もらっておくよ
でも､この戦争が終わったら
きっと返しにくるからね\
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフッ､ディムナらしいわね･･･
<!-- lit: TODO -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}じゃあ､みんなが待ってるからもう行くよ
カレンっ､元気でね！
<!-- lit: TODO -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ディムナも元気で！
<!-- lit: TODO -->
‖‖

{left}{close_box}{unload_portrait}
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 24}{font_0}ディムナ･････
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1
<!-- trigger: Visit: village 1; or village 2 by anyone but Seliph -->

#### `Village1`

<!-- speaker: Old Man -->
@right CivilianOldMan
{font_0}ダナン王には三人の子供がおっての
長男のブリアンはグランベルにおるが
下の二人はこの国に残っておる‖

ヨハンはイザークの領主､
ヨハルヴァはソファラの領主なんじゃが
‖

おもしろいことに二人とも
解放軍の{child_name Larcei}にほれておってな､
いがみあってばか⅛りいる‖

まあ､二人とも
根っからの悪人ではないから､
仲間にできる事もあるかもしれぬな･･･{wait_press}
<!-- lit: TODO -->

#### `Village2`

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}おおっ､あんたたちは解放軍！？
ついに立ち上がってくれたのか！
‖

やったぜ！
これでようやく､
帝国の奴らを追い出せるん⅛だな！{wait_press}
<!-- lit: TODO -->

### Village 2: Seliph
<!-- trigger: Visit: village 2 by Seliph -->

#### `Village2Seliph`

@left CivilianOldMan
@right Seliph
<!-- speaker: Old Man -->
**CivilianOldMan:** {font_0}おお！　あなたはセリス様！
助けていただいてありがとうございます
‖

お礼と言っては何ですが､
わしの孫娘を嫁にもらってくださいまし
‖

大切に育てた孫じゃて､
気立てよう育っとります
思えばこの子が幼い頃････{right}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}おじいちゃん！
やめてよ､もう､はずか⅛しいじゃない！
<!-- lit: TODO -->
‖‖

{left}{close_box}{unload_portrait}{pause 24}\
@left Seliph
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** ･･･ごめんなさいセリス様､
みっともない所を見せてしまって･･･
でもセリス様さえ良かったら私･･‖
<!-- lit: TODO -->

**Seliph:** {font_0}や､やめてください･･･､
ぼ､ぼくはまだそんな･････
<!-- lit: TODO -->
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {pause 16}{font_0}あはは､セリス様
冗談ですよ､じょ･う･だ･ん！
ふふ､あかくなっちゃって､かわいい♥{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
････
<!-- lit: TODO -->
{right}{pause 16}{close_box}{unload_portrait}{pause 16}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}わしは本気じゃよ
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}うーん､困ったなぁ･･･
<!-- lit: TODO -->
{wait_press}

### Village 3
<!-- trigger: Visit: village 3, 4 or 5 -->

#### `Village3`

@right Civilian2
<!-- speaker: Villager -->
私たちイザークの者は､
セリス様をおしたいしているのです
‖

セリス様のお父上は
シャナン王子を助けてくださった
そのご恩は､決して忘れはしません！{wait_press}
<!-- lit: TODO -->

#### `Village4`

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}シャナン王子は俺達の希望なのさ
王子の手に神剣バルムンクが
戻りさえすれば､‖

帝国の奴らなんて恐れることはない
この国から､
一人残らず追い出してやるさ！{wait_press}
<!-- lit: TODO -->

#### `Village5`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
他の国では､
子供狩りが行われているそうですね･･･
‖

イザークはあなたたちのおかげで
解放されましたが､
世界はまだ､闇の中･･･‖

帝国の圧政に苦しむ人達が
セリス様の助けを待っています
‖

どうか､一日も早く
グランベルにお戻り下さい！
<!-- lit: TODO -->
{wait_press}

### Village (Skill Ring)
<!-- trigger: Visit: the skill ring village -->

#### `VillageSkillRing`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
解放軍のセリス様は､
グランベルの正当な後継者なのでしょ
‖

だったら､
私達も助けて下さいますよね！
‖

お礼にこのスキルリングを差し上げます
どうか､がんばってくださいねっ
<!-- lit: TODO -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Danann
<!-- trigger: Combat: Danann vs anyone -->

#### `DanannBattleQuote`

@right DialogueDanann
{font_0}おのれ､反乱軍どもめ！
グランベル帝国を
あまく見るな！{wait_press}
<!-- lit: TODO -->

### Battle Harold
<!-- trigger: Combat: anyone vs Harold; once -->

#### `HaroldBattleQoute`

@right DialogueHarold
{font_0}くっ･･･
たかが反乱軍ごとき！
<!-- lit: TODO -->
{wait_press}

### Battle Iuchar
<!-- trigger: Combat: Iuchar vs anyone -->

#### `IucharBattleQuote`

@right Iuchar
{font_0}ふふふ･･･
私に勝てる者などいない
<!-- lit: TODO -->
‖

私の手にかかって死ねる事を
喜ぶがいい
<!-- lit: TODO -->
{wait_press}

### Battle Iucharba
<!-- trigger: Combat: Iucharba vs anyone -->

#### `IucharbaBattleQuote`

@right Iucharba
俺様の城はわたさねえぞ！
反乱軍どもめ､
ぶちのめしてやる！{wait_press}
<!-- lit: TODO -->

### Battle Iuchar-Danann
<!-- trigger: Combat: Iuchar vs Danann -->

#### `IucharDanannBattleQuote`

@left Danann
@right Iuchar
**Danann:** {font_0}くっ､ヨハン･･･
つまらぬ女にだまされおって！
<!-- lit: TODO -->
**Iuchar:** {pause 16}{font_0}ふっ･･･私は愛に生きると誓ったのだ
許せよ､父上･･･
<!-- lit: TODO -->
{wait_press}
**Danann:** {scroll_all}
{font_0}ば､ばかめ･･･
<!-- lit: TODO -->
{wait_press}

### Battle Iucharba-Danann
<!-- trigger: Combat: Iucharba vs Danann -->

#### `IucharbaDanannBattleQuote`

@left Danann
@right Iucharba
**Danann:** {font_0}きさまはヨハルヴァか！
親にたてつくとは
いったいどういうつもりだ！！\
<!-- lit: TODO -->
**Iucharba:** {pause 16}{font_0}すまねぇな
だが俺はもう悪事に手をかすのは
まっぴらなんだよ‖‖
<!-- lit: TODO -->

親父､悪く思うなよ
<!-- lit: TODO -->
‖

**Danann:** {font_0}く､くそ･･･ヨハルヴァ！
<!-- lit: TODO -->
{wait_press}

### Battle Iuchar-Iucharba
<!-- trigger: Combat: Iuchar vs Iucharba -->

#### `IucharIucharbaBattleQuote`

@left Iuchar
@right Iucharba
**Iuchar:** {font_0}ふっ､ヨハルヴァか､
おろかな弟をもって私は悲しいぞ
<!-- lit: TODO -->
**Iucharba:** {pause 16}{font_0}バカなのは貴様の方だが､まあいいや､
いつかこんな日がくると思っていたぜ！
今日こそ決着をつけてやろう！{wait_press}
<!-- lit: TODO -->
**Iuchar:** {scroll_all}
{font_0}おお､望むところだ！
<!-- lit: TODO -->
{wait_press}

### Battle Larcei-Iucharba
<!-- trigger: Combat: Larcei (or Creidne) vs Iucharba; once -->

#### `LarceiCreidne_IucharbaBattleQuote`

@right Iucharba
<!-- direction: Iucharba on the right. -->
{font_0}ま､待てよ{child_name Larcei}
俺はおまえとは
戦いたくないんだ！{wait_press}
<!-- lit: TODO -->

### Battle Larcei-Iuchar
<!-- trigger: Combat: Larcei vs Iuchar -->

#### `LarceiCreidne_IucharBattleQuote`

@right Iuchar
<!-- direction: Iuchar on the right. -->
{font_0}ま､待ってくれ､{child_name Larcei}！
私はお前とは戦いたくない！
<!-- lit: TODO -->
{wait_press}

### Battle Seliph-Danann
<!-- trigger: Combat: Seliph vs Danann -->

#### `SeliphDanannBattleQuote`

@left Danann
@right Seliph
**Danann:** {font_0}き､きさまがシグルドのこせがれか！
く､くそ！　わが父上のうらみ､
思い知らせてくれる！！\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ダナン王･･･あなたの支配によって
多くの人々が苦しみ､死んでいった
今こそ､その報いを受けるときだ{wait_press}
<!-- lit: TODO -->

### Battle Schmidt
<!-- trigger: Combat: Schmidt vs anyone -->

#### `SchmidtBattleQuote`

@right DialogueSchmidt
{font_0}ダナン様のご命令だ
貴様らをこれ以上､
行かせはせんぞ！{wait_press}
<!-- lit: TODO -->

## Deaths
<!-- trigger: Defeated -->

### Death Danann
<!-- trigger: Defeated: Danann -->

#### `DeathQuote/Gen2EnemyNPC/Danann`

@right DialogueDanann
{font_0}ぐふ･･･
アルヴィス陛下･･･
<!-- lit: TODO -->
{pause 200}\

### Death Harold
<!-- trigger: Defeated: Harold -->

#### `DeathQuote/Gen2EnemyNPC/Harold`

@right DialogueHarold
{font_0}ぐわ･･･なぜだ･･････
こんな寄せ集めの兵に
敗れるのか･･･！？{pause 200}\
<!-- lit: TODO -->

### Death Iuchar
<!-- trigger: Defeated: Iuchar -->

#### `DeathQuote/Gen2EnemyNPC/Iuchar`

@right Iuchar
{font_0}ああ､反乱軍ごときに
敗れるとは･･･{child_name Larcei}､
わが愛は､永遠なり･･･{pause 200}\
<!-- lit: TODO -->

### Death Iucharba
<!-- trigger: Defeated: Iucharba -->

#### `DeathQuote/Gen2EnemyNPC/Iucharba`

@right Iucharba
{font_0}うう･･･{child_name Larcei}･･･
すまねぇ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Schmidt
<!-- trigger: Defeated: Schmidt -->

#### `DeathQuote/Gen2EnemyNPC/Schmidt`

@right DialogueSchmidt
{font_0}ダナン様･･･お許しを！
<!-- lit: TODO -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `CreidneIucharbaAdjacent`

@left Larcei
@right Iucharba
{set_text dialogueChapter06Piece_CreidneBrotherAdjacent1}{set_text dialogueChapter06Piece_CreidneIucharbaAdjacent}{set_text dialogueChapter06Piece_CreidneBrotherAdjacent3}

#### `CreidneIucharAdjacent`

@left Larcei
@right Iuchar
{set_text dialogueChapter06Piece_CreidneBrotherAdjacent1}{set_text dialogueChapter06Piece_CreidneIucharAdjacent}{set_text dialogueChapter06Piece_CreidneBrotherAdjacent3}
