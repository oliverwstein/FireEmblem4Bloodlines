# Final Chapter

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans north to Grannvale. -->

#### `WorldMap1`

{font_0}セリスたちの長い旅もようやく
その最後の時を迎えようとしていた｡‖

解放軍の活躍は､
帝国の圧政にあえぐ人々を勇気づけ､‖

各地で住民が蜂起した｡
‖
<!-- lit: TODO -->

<!-- direction: The camera pans north; **Silesse lights up**. -->

#### `WorldMap2`

{wm_highlight WMH_Silesse}{font_0}まず最初にシレジアが住民の手に戻り､
{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap3`

{wm_highlight WMH_Agustria}{font_0}そして次に､アグストリアが
解放軍に呼応して兵を挙げた｡{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans back to Grannvale. -->

#### `WorldMap4`

<!-- direction: The portraits of Brian, Scipio and Hilda fade in as each is named, then Ishtar's and Julius's; all five fade out at the end. -->
{font_0}だが､グランベル本国にはまだ､
‖

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueBrian}{wm_fade_in_portrait WM_PortraitSlot3, [64, 72]}{pause 32}{font_0}ドズルのブリアン公子率いる
斧騎士団､グラオリッター､‖

{wm_load_portrait WM_PortraitSlot5, PortraitDialogueScipio}{wm_fade_in_portrait WM_PortraitSlot5, [16, 104]}{font_0}ユングヴィのスコピオ公子率いる
弓騎士団､バイゲリッター､‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot4, [8, 16]}{font_0}フリージのヒルダ女王率いる
雷騎士団､ゲルプリッターなどの､‖

精鋭騎士団が温存され､
‖

そして､バーハラには
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot2, [176, 8]}{font_0}イシュタルと魔皇子ユリウスが､{wm_load_portrait WM_PortraitSlot1, PortraitDialogueJulius}{wm_fade_in_portrait WM_PortraitSlot1, [120, 48]}{pause 32}‖

謎の十二魔将を従えて､
不気味な沈黙を守っていた｡‖

イザークでの蜂起からすでに一年余､
‖

十二聖戦士は光と闇に分断され
肉親同士が相打つ悲惨な戦いが続いた｡‖

そして今､最後の聖戦が始まった･･･｡
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: TODO -->

## The Opening
<!-- act: Edda -->
<!-- trigger: Chapter start -->
<!-- setting: INT. VELTHOMER CASTLE — HALLWAY BACKDROP -->
<!-- direction: The map reloads at Chalphy (red units arrive), the camera scrolls, song plays, and the castle name Chalphy is shown in blue before plays over the throne backdrop. -->

### Velthomer: Julius, Manfroy, Julia
#### `Opening1`

@left Julius
@right PortraitDialogueManfroy
<!-- direction: Julius on the left, Manfroy on the right. The scene opens on this box. -->
**Julius:** 父上は死んだか･･･
<!-- lit: TODO -->
**Manfroy:** {pause 16}皇帝などもはや無用の人間
殺す手間がはぶけたというものです
{wait_press}
<!-- lit: TODO -->
**Julius:** {scroll_all}
ふっ､父上も哀れなものよ
きさまに利用されるだけ利用されて
用が無くなれば無惨にすてられるか\
<!-- lit: TODO -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}すべては殿下の御為です
‖‖

アルヴィス卿は
ロプトの血を受け継ぎながら
帝国の再興には反対されておりました‖

卿は炎の聖戦士ファラの気質を
強くお持ちでしたから
いずれは殿下に敵対されたでしょう‖
<!-- lit: TODO -->

<!-- direction: Julius on the left. -->
**Julius:** わかっているさ､ところで､
反乱軍はシアルフィまで来たそうだな
帝都の守りは大丈夫なのか？\
<!-- lit: TODO -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}ご安心ください､シアルフィの奪回は
エッダのロダン司祭と
ドズルのブリアン公子に命じてあります‖‖

ご心配にはおよびません
‖
<!-- lit: TODO -->

<!-- direction: Julius on the left. -->
**Julius:** そうか･･･
ところでユリアはどうしている？
<!-- lit: TODO -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}この城の牢にとらえております
だれか､ユリア皇女を連れてこい！
‖‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait appears on the right, with no other portrait. -->
････････
<!-- lit: TODO -->
‖

<!-- direction: Julius on the left (the box opens before Julia's reply). -->
**Julius:** ユリア､久しぶりだな
私をおぼえているか
<!-- lit: TODO -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}ユリウス兄様････
<!-- lit: TODO -->
{wait_press}
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ほおー､おぼえているのか
お前が消えてから
もう七年にもなるというのに\
<!-- lit: TODO -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}すべてを思い出しました
まるで､きのうのことのように･･･
{wait_press}
<!-- lit: TODO -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ふふふ､それはよかったな
優しかった母上のことも思い出したか
<!-- lit: TODO -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}･･･あなたは誰なの？
‖‖

あのとき･･･マンフロイ大司教が
不気味な黒い聖書を持ってきたとき･･･
何もかもが変わってしまったわ‖

優しかったわたしの兄は
その日を限りにいなくなって
‖

あとに残ったのは恐ろしい力を持った
悪魔の子だけだった
‖

あなたは母様だけでなく
にいさままでわたしから奪った
‖

あなたはいったい誰！？
なぜ､わたし達を苦しめるの！！
‖
<!-- lit: TODO -->

<!-- direction: Julius on the left. -->
**Julius:** 私はロプト一族の力を受け継ぐ者
この世界の支配者なのだ
‖

ユリアよ
わが宿敵ナーガの力を受け継ぐ者として
お前にはここで死んでもらわねばならぬ{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right, with no speaker tag after the swap. -->
お待ちくださいユリウス様
この娘にはまだ使いようがあります
あとのことは私めにおまかせください{wait_press}
<!-- lit: TODO -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
なにか面白いことでも
かんがえたようだな
わかった､私はバーハラに引き上げる‖

後のことはお前にまかそう
ただ⅛し油断はするなよ！
{wait_press}
<!-- lit: TODO -->

### Edda: Rodin's Orders
#### `Opening2`

@right PortraitDialogueRodin
<!-- direction: Rodin on the right, no other portrait. -->
{font_0}ユリウス殿下のご命令だ
僧兵隊､傭兵隊はこの地を死守せよ！
‖

混成騎士団は
シアルフィ城を奪回するのだ！！
{wait_press}
<!-- lit: TODO -->

### Chalphy: Lewyn Tells Seliph the Secret of the Dragon Tribes
#### `Opening3`

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}いよいよだなセリス
最後の聖戦が始まる
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖戦？　これが･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､
ユリウスはロプト一族の末裔として
暗黒帝国の再興をくわだてている‖

なんとしてもくい止めねばならない
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}レヴィン､
あなたは何もかも知っているのですね
‖‖

話してください
いったいどういう事なのです！
<!-- lit: TODO -->
‖

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** すまないセリス
いままでおまえに隠していたことは謝る
‖

私はこの十数年､
世界の真理を探るために旅をしてきた
そして大きな秘密にたどり着いたのだ\
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}秘密･･･？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
ロプト帝国の創始者であるガレ司教は
若いときに､海をわたって
世界を旅したという‖

その目的は
ある伝説の生き物の生き血をのんで
‖

人間にはおよびもつかない力を
手に入れることだった
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}まさか古代竜族の生き血！？
でも､そんなのは迷信でしょう！
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
だが･･･､
旅から帰ってきたガレ司教には
不思議な力が備わっていた‖

もともと野心家だったガレは
その力を利用して若者達を感化させ､
‖

自分の思いのままに動く
悪魔の軍団を作り上げたのだ
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では暗黒神⅛ロプトウスというのは？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
たぶん古代竜族の一人なのだろう
そして､ガレの子孫には
その竜族の血が受け継がれている‖

ロプト族の悪しき力は
竜族の力に他ならない
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では､我々の先祖である聖戦士とは･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
伝説ではダーナの砦で
解放軍の十二人の戦士に
神々が降臨したといわれている‖

しか⅛し･･･
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}しか⅛し？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリス､この続きはまた後にしよう
今は敵の攻撃に備えねばならない
<!-- lit: TODO -->
{wait_press}

## Edda Seized: Claude's Children
<!-- trigger: Seize: Edda -->
<!-- direction: Lewyn on the left, Seliph on the right. -->

#### `EddaSeized`

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}エッダか･･･
クロード神父が生きていれば
喜ばれただろうに･･･\
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ええ･･･クロード様も
父上を助ける為に亡くなられたのですね
でも神父さまの子は･･･{wait_press}
<!-- lit: TODO -->

#### `EddaSeizedClaudeChildren`

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
{set_text dialogueChapterFinalEddaSeized}{left}{scroll_all}

{font_0}ああ､{asmc rlASMCChapterFinalEddaSeizedClaudeChildrenStart}{font_0}エッダを正しく導くだろう
‖

この国の住民にとっても､
これほどうれしいことはないだろうな
{wait_press}
<!-- lit: TODO -->

#### `EddaSeizedNoInheritor`

{set_text dialogueChapterFinalEddaSeized}{left}{scroll_all}

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
残念だが
エッダ家を継げるものは誰もいない
‖

セリス､これからは
おまえが守ってやらねばならないのだぞ
{wait_press}
<!-- lit: TODO -->

## Dozel Rises
<!-- act: Dozel -->
<!-- trigger: Any turn, Dozel phase, after Edda is seized; once -->
<!-- direction: The screen fades out while two ramparts are removed, and Dozel's units appear over the map before the box. Brian on the left, Fisher on the right. -->

#### `DozelSpawn`

@left Brian
@right Fisher
<!-- direction: Brian on the left. -->
**Brian:** {font_0}フィッシャー出陣するぞ
おまえはエッダに向かえ！
俺は一気にシアルフィを攻略してやる‖

ドズルの斧騎士団､
グラオリッターの総力をあげて
反乱軍を叩くのだ！\
<!-- lit: TODO -->
<!-- direction: Fisher on the right. -->
**Fisher:** {pause 16}はっ､おまかせを！
{wait_press}
<!-- lit: TODO -->

## Dozel Castle Seized
<!-- trigger: Seize: Dozel -->
<!-- setting: INT. DOZEL CASTLE — HALLWAY BACKDROP -->

#### `DozelSeized`

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ドズルの家も聖戦士の一人なのに
まったくバカな話だ
‖

これもすべて
あのランゴバルト卿の責任だな･･･
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}それでレヴィン､聖戦士の力は
誰から与えられたものなの？
神々とはいったい･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
はっきりとは分からないが
この大陸の混乱が
竜族の力によるものだと知った何者かが‖

我々を救うために
他の世界からやってきたようだ
‖

その者たちは陥落間近いダーナの砦に
突然現れたという
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖典にある
ナーガ神と十一の神々の降臨だね
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は人間に姿を変えていた
光神ナーガは幼い少女
火神サラマンドは老人の姿というふうに‖

そして選ばれた十二人の戦士達と
血の盟約を交わした
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}血の盟約？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は指先に傷をつけて血を流し
その血を戦士達に与えたのだ
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}！？･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
つまり､聖典に言う神々も
ロプトウスと同じく古代竜族だった
‖

解放軍の戦士は
竜族の血を体内に取り入れて
聖戦士に生まれ変わったのだ‖

竜族達は生まれたばか⅛りの聖戦士たちに
自分たちの力を封印した武器を与え､
‖

そして､
いくつかのいましめを言い残して
去っていったのだ\
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}そうだったのか･･･
聖戦士の力は竜族のもの･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
ロプトウスは竜族の中で
最も邪悪で恐ろしい力を持つ一族だ
‖

竜王ナーガは
解放軍の指導者だったヘイム司祭に
自分の血を与え､‖

ロプトの力に対抗させようとしたのだ
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}つまり他の竜族では
ロプトウスには勝てないということ？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
かなり難しいだろうな
みんなが協力しあった上に
ナーガの力が必要だろう‖

しか⅛し･･･その力を受け継ぐべき
ヘイムの子孫で
今も生き残っているのは‖

ディアドラ皇女の三人の子供達だけだ
‖

だが第一皇子のセリスも
第二皇子のユリウスも
ナーガの血は受け継いではいない‖

受け継いだのはユリウスの双子の妹･･･
ユリア皇女だけと最近知った
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}な､なんだって！？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､私も気づかなかったが
ユリアはユリウス皇子の双子の妹
そして､おまえの妹でもある･･･\
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ユリアが妹･･･そんな･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
これでユリアがとらわれた謎もとけた
セリス､ユリアをなんとしても
助けなければならない‖

ユリウスと戦うためには
ユリアの力が絶対に必要なのだ！！
<!-- lit: TODO -->
{wait_press}

## Frisia: Hilda's Trap and Scipio's Ambush
<!-- act: Frisia -->

### Hilda Sets the Trap
<!-- trigger: Frisia phase; if Dozel is seized -->

#### `FrisiaSpawn`

@right DialogueHildaChFinal
<!-- direction: Hilda alone on the right. Trigger: a Frisia-faction phase after Dozel is seized: song, the camera scrolls, the castle name Frisia is shown in red, the screen fades out and Frisia's units appear on the map. -->
<!-- speaker: Hilda -->
{font_0}なんだって！　
ドズルまで落ちたと言うのかい！
‖

ふん､どいつもこいつも
ふがいない奴ばか⅛りだ
いいよ､あたしが出てやるよ‖

反乱軍をこの城に引きつけて
一気に勝負を決めてやる
‖

ユングヴィのスコピオに連絡するんだよ
わがゲルプリッターが
敵を引きつけるから､‖

スコピオのバイゲリッターは
後方からおそいかかれと
‖

奴等を挟み撃ちにして､
一人残らず殺すんだよ！
<!-- lit: TODO -->
{wait_press}

### Scipio Springs the Ambush
<!-- trigger: Any turn, Yngvi phase, once a player unit nears Frisia or fights its army, if Frisia is not seized; once -->

#### `YngviSpawn`

@right DialogueScipio
<!-- direction: Scipio alone on the right, no backdrop. His cavalry arrive from the south edge. -->
{font_0}ふっ､反乱軍め､罠にかかったか
よし､森を突っ切って
敵の背後に回り込め！‖

フリージ軍と協力して敵を包囲するのだ！
<!-- lit: TODO -->
{wait_press}

## Frisia Seized: Felipe
<!-- trigger: Seize: Frisia -->

#### `FrisiaSeized`

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left, Lewyn on the right. -->
**Seliph:** {font_0}レヴィン､
ついにフリージまで来たね
‖

でも､バーハラに送られた子供達は
大丈夫だろうか
無事だといいのだけど･･･\
<!-- lit: TODO -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}うむ､その事について
この者が話をしたいそうだ
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
{right}{close_box}{unload_portrait}
@right Felipe
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}あなたは？
<!-- lit: TODO -->
<!-- direction: Felipe on the right. -->
**Felipe:** {pause 16}私はアルヴィス皇帝の側近だった
フェリペと申します
‖‖

実は皇帝の密命を受けて
捕らえられていた子供達を
このフリージの街に保護しておりました‖
<!-- lit: TODO -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}えっ！？　それは本当ですか！
子供達は全員無事なのですか！！
<!-- lit: TODO -->
**Felipe:** {pause 16}{font_0}はい､みんな元気で
街の修道院に隠れております
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
{font_0}でも､フリージは
あのヒルダが支配していたのに
よく無事でしたね\
<!-- lit: TODO -->
**Felipe:** {pause 16}実は･･･イシュタル王女が
密かに助けて下さったのです
‖‖

兵士達は王女を恐れて､
修道院に近づく事すらできませんでした
<!-- lit: TODO -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}イシュタル王女が！？
でも､どうして････
<!-- lit: TODO -->
**Felipe:** {pause 16}{font_0}イシュタル様は
もともと､お優しいお方でした
‖‖

今回のことでも､
みずか⅛ら進んで協力して下さったのです
‖

バーハラ王宮から
子供達を連れ出したのも
イシュタル様ご自身でした･･･‖
<!-- lit: TODO -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}そうか･･･でも､よかった
子供達が無事だと知れば
人々は喜んでくれるでしょう‖

フェリペどの､礼を言います
<!-- lit: TODO -->
‖

{right}{close_box}{unload_portrait}
@right OldLewyn
<!-- speaker: Lewyn -->
{font_0}セリスよ､よかったな
これで目的のひとつは達成された
われらの戦いはムダではなかったのだ‖
<!-- lit: TODO -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}うん､でもレヴィン､
ユリアはまだ見つからないんだ
彼女は･･･どこにいるのだろう\
<!-- lit: TODO -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､ここにもいないとなると
あとは帝都バーハラか
ヴェルトマーか､どちらかだな{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
バーハラにはユリウスがいる･･･
<!-- lit: TODO -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､彼と戦う前に
ユリアを見つけなければならない
‖‖

ユリアの力無くしては
とても勝ち目はないのだ
<!-- lit: TODO -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** ユリアは戦えるのだろうか
双子の兄であるユリウスと･･･
<!-- lit: TODO -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}それは･･･おまえしだいだな･･･
<!-- lit: TODO -->
{wait_press}

## Belhalla and Thracia Rise
<!-- act: Velthomer -->
<!-- setting: INT. BELHALLA CASTLE — HALLWAY BACKDROP -->

### Belhalla: Ishtar and Julius
<!-- trigger: Velthomer phase; if Frisia is seized -->
<!-- direction: The screen fades out, the Belhalla units appear, and plays over the hallway backdrop. Ishtar on the left, Julius on the right. -->

#### `BelhallaSpawn1`

@left Ishtar
@right Julius
<!-- direction: Ishtar on the left. -->
**Ishtar:** {font_0}ではユリウス様､
わたしはヴァイスリッターを率いて
帝都の守りを固めます‖

しばらくお側を離れることを
お許しください
<!-- lit: TODO -->
**Julius:** {pause 16}フッ､どうしたイシュタル､
何をあわてている？
‖‖

奴等がどれほどの数で来ようとも､
私を倒すことなど不可能なのだ
わざわざおまえが出ることもなかろう‖
<!-- lit: TODO -->

**Ishtar:** はい･･･それはよくわかっています
しか⅛し､
私も誇りあるフリージ家の魔法戦士‖

両親や兄弟を殺されて
おめおめと生きてはおれません
どうか戦う機会をお与えください\
<!-- lit: TODO -->
**Julius:** {pause 16}おまえは死に急いでるようだな
なぜだ､イシュタル
私から逃げたくなったか{wait_press}
<!-- lit: TODO -->
**Ishtar:** {scroll_all}
いえ･･･そんなことは･･･
私はユリウス様を愛しております･･･
<!-- lit: TODO -->
**Julius:** {pause 16}ふふっ､まあいいさ
戦いたくば戦え､止めはしない
<!-- lit: TODO -->
{wait_press}
**Ishtar:** {scroll_all}
<!-- direction: Ishtar is on the left. -->
はい･･･申し訳ありません
メング､ブレグ､メイベル､出陣するぞ
私とともに来い！{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: TODO -->
@right DialogueMeng
はっ､イシュタル様
<!-- lit: TODO -->
‖‖

{left}{close_box}{unload_portrait}{right}{close_box}{unload_portrait}
@right Julius
<!-- direction: Both side portraits are closed and Julius is loaded alone on the right. -->
では一気にけりをつけるとするか
十二魔将よ､おまえたちも出陣せよ！
アリオーンの傭兵部隊にも出撃を命じよ‖

遊びは終わった
総力をもって反乱軍を始末する！！
<!-- lit: TODO -->
{wait_press}

#### `BelhallaSpawn2`

@left PortraitDialogueManfroy
@right JuliaEnemy
<!-- direction: Manfroy on the left, Julia in her hostile state on the right. -->
**Manfroy:** {font_0}ふぉふぉ･･･さわがしいことよの
ユリアよ､おまえの出番じゃ
帝国にあだなすものどもをしとめてこい\
<!-- lit: TODO -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}はい･･･マンフロイ大司教さま･･･
<!-- lit: TODO -->
{wait_press}

### Thracia: Arion's Order
<!-- trigger: Any turn, Edda phase, once Belhalla's army has risen (Thracia's army arrives in Edda's place); once -->

#### `ThraciaSpawn`

@right Arion
<!-- direction: The camera scrolls and the Thracia faction is loaded at the east edge. Arion on the right. -->
{font_0}もはや我らには帰る場所はない
全軍､私に続け
‖

シアルフィ城を攻略して
祖国奪回の足がか⅛りにする
‖

トラキア竜騎士団の最後の意地､
奴等にとくと見せてやれ！！
<!-- lit: TODO -->
{wait_press}

## Altena and Arion
<!-- trigger: Talk: Altena → Arion; once, until Julius dies -->
<!-- setting: EXT. BELHALLA — MAP -->
<!-- direction: Altena on the left, Arion on the right. -->

#### `AltenaArionTalk`

@left Altena
@right Arion
<!-- direction: Altena on the left. -->
**Altena:** 兄上！　もういいかげんにして！
なぜわたしのきもちを
分かってくれないのです！！\
<!-- lit: TODO -->
**Arion:** {pause 16}アルテナ！？
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
兄上はいくじなしだわ！
意地や見栄にこだわって
大切なものを見失ってる\
<!-- lit: TODO -->
**Arion:** {pause 16}おまえは私に何をせよと？
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
セリス皇子を見て！
‖

彼が何のために戦っているのか
誰のために苦しんでいるのか､
少しはかんがえてください\
<!-- lit: TODO -->
**Arion:** {pause 16}正義はセリス皇子にあると言う事か･･･
<!-- lit: TODO -->
{wait_press}
**Altena:** {scroll_all}
兄上･･･わたしはもう戦えない
どうしても分かってくれないのなら
わたしを倒してから行って‖

わたしは･･･兄上の手にかかるなら
･･･悔いはありません
<!-- lit: TODO -->
**Arion:** {pause 16}アルテナ･･･わかった･･･
もう何も言うな
私がまちがっていた･･･‖‖

傭兵としての最後の仕事はセリスの為､
いや･･･アルテナ､
おまえの為に働いて見せよう‖
<!-- lit: TODO -->

**Altena:** アリオーン･･･にいさま･･･
<!-- lit: TODO -->
{wait_press}

## Velthomer Seized
<!-- setting: INT. VELTHOMER CASTLE — HALLWAY BACKDROP -->

### Seize Velthomer: The Treasury and the Key
<!-- trigger: Seize: Velthomer -->
<!-- direction: Seliph on the left, Lewyn on the right; Felipe is loaded on the left in the middle of Lewyn's turn. -->

#### `VelthomerSeized`

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}レヴィン､ナーガの聖書が
この城に隠されているというのは
本当なのか\
<!-- lit: TODO -->
<!-- direction: Two presses at the end of the second box, then the right-hand text goes on to Felipe, who appears on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ああ､アルヴィス皇帝が
バーハラ王宮から持ち出して
ここに隠したらしい‖‖

そうだな､フェリペどの
‖
<!-- lit: TODO -->

{left}{close_box}{unload_portrait}
@left Felipe
<!-- direction: Lewyn's box closes, his portrait is unloaded on the left, and Felipe is loaded there. -->
はい､この宝物殿にあるはずです
しか⅛しカギがないと開けられません
<!-- lit: TODO -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}カギだと？　それはどこにあるのだ
<!-- lit: TODO -->
{wait_press}
**Felipe:** {scroll_all}
皇帝はディアドラ王妃の形見であった
サークレットに
カギを仕込まれていました‖

あのサークレットさえあれば
開くことができるのですが･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ディアドラ王妃のサークレット･･･
<!-- lit: TODO -->
{wait_press}

### Julia Opens the Treasury
<!-- trigger: Enters castle: Julia at Velthomer -->
<!-- direction: The conversation plays over the hallway backdrop with Lewyn on the left and Julia on the right. -->

#### `JuliaVelthomerVisit`

@left OldLewyn
@right Julia
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ユリア､これが宝物殿だ
そのくぼみに
サークレットのかざりを当てて見ろ\
<!-- lit: TODO -->
**Julia:** {pause 16}はい･･･
<!-- lit: TODO -->
{wait_press}{pause 15}{play_song $07}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{pause 70}やはり開いたな･･･あっ､あったぞ！
これがナーガの聖書だ！！
ユリア､ほら､受け取れ！{play_sfx2b $E0}\
<!-- lit: TODO -->
**Julia:** {pause 20}{play_song $08}これが･･･
ああっ､不思議なきもちがする
‖‖

なにかとてもなつか⅛しいような･･･
暖かいきもちが･･･
<!-- lit: TODO -->
{wait_press}

## Seliph and Julia
<!-- act: Belhalla -->

### If Manfroy Lives: Talk Seliph-Julia
<!-- trigger: Talk: Seliph → Julia; if Manfroy is alive; once, until Julius dies -->
<!-- direction: Seliph on the left, Julia on the right. -->

#### `SeliphJuliaTalkManfroyAlive`

@left Seliph
@right JuliaEnemy
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}ユリア､しっか⅛りしろ！
いったいどうしたんだ！！
<!-- lit: TODO -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}ククク･･･
マンフロイ様ニ　サカラウモノ､
ミナ殺ス･･･‖‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 8}\
@right OldLewyn
<!-- direction: The box closes and the right portrait is unloaded, then Lewyn is loaded on the right. -->
<!-- speaker: Lewyn -->
だめだセリス､
ユリアは暗黒魔法であやつられている
‖

マンフロイを倒してから
もう一度､語りかけるのだ！
<!-- lit: TODO -->
{wait_press}

### If Manfroy Is Dead: Talk Seliph-Julia
<!-- trigger: Talk: Seliph → Julia; if Manfroy is dead; once, until Julius dies -->
<!-- direction: Seliph on the left, Julia on the right. In the first box, after her first line, runs and Julia's own portrait is loaded on the right. After the text, the Alive talk is opened, and Julia joins the player faction. -->

#### `SeliphJuliaTalkManfroyDead`

@left Seliph
@right JuliaEnemy
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}ユリア！！　しっか⅛りするんだ！
<!-- lit: TODO -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}･･･{wait_press}{asmc rlASMCChapterFinalJuliaRecruitment}{load_portrait PortraitJulia}{pause 16}はっ･･･セリスさま！？
わたし･･･どうしたのです？
{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
きみはマンフロイの術にかかって
あやつられていたんだ
<!-- lit: TODO -->
**Julia:** {pause 16}マンフロイ･･･そうだわ
わたし､あの男に捕らえられて･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
でも良かった
きみが無事でいてくれて
<!-- lit: TODO -->
**Julia:** {pause 16}セリス様､わたし･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
もう何もいわなくていい
レヴィンからすべてをきいた
‖

ユリア･･･ごめん
ぼくがもっとしっか⅛りしてれば･･･
<!-- lit: TODO -->
**Julia:** {pause 16}いいえ､これで良かったの
わたし自分がこれまで生きてきた理由を
初めて知ったの‖‖

わたしは戦う
逃げたりはしないわ
‖
<!-- lit: TODO -->

**Seliph:** そうか･･･ユリアは強いな
でも､きみの言うとおりだ
‖

悲しい運命だけど
逃げるわけにはいかない
ぼく達､最後まであきらめてはだめなんだ{wait_press}
<!-- lit: TODO -->

## Julius Falls: Manfroy's End and Julia's Release
<!-- trigger: Defeated: Julius; Manfroy's death scene if he is still alive; Julia joins if she is alive and Seliph has not talked her round -->

#### `JuliusDiedManfroyDeath`

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}こ､これはどうしたことだ！
わしの生命を保っていた暗黒の力が
消えてゆく････‖

ぐあああ･･･
ロプト･･･ウスさ･･･ま････
{wait_press}
<!-- lit: TODO -->

#### `JuliusDiedJuliaRecruitment`

@right JuliaEnemy
<!-- direction: Julia in her possessed state on the right. -->
<!-- speaker: Julia -->
{font_0}はっ･･･
{wait_press}{asmc rlASMCChapterFinalJuliaRecruitment}\
@right Julia
{scroll}

わたしはいったい･･･
あのとき･･･
マンフロイの暗黒魔法に支配されて･･･‖

でも､セリスさまが
助けて下さったのですね･･･
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Arthur-Tine; Amid-Linda
<!-- trigger: Talk: Arthur → Tine; Amid → Linda; married couples only; until Hilda dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Arthur on the left, Tine on the right. : Amid on the left, Linda on the right. -->

#### `ArthurTineTalk`

@left Arthur
@right Tine
**Arthur:** {font_0}ティニー
もうすぐ母さんの祖国､フリージだな
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
<!-- lit: TODO -->
{wait_press}
**Arthur:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}でもね､ブルーム伯父様や
イシュタル､イシュトー姉弟は
それほど悪い人ではなかったの‖‖

少なくともわたしや母さまには
よくしてくれたわ
‖
<!-- lit: TODO -->

**Arthur:** 母さんを死に追いやったのは
ヒルダだったな
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}うん､あの人だけはわたしも許せない
できることなら
わたしの手でと思っていた･･･{wait_press}
<!-- lit: TODO -->
**Arthur:** {scroll_all}
{font_0}ティニー､
もうおまえには悲しい思いはさせない
俺が守ってやる､いいな､ティニー！{wait_press}
<!-- lit: TODO -->

#### `AmidLindaTalk`

@left Amid
@right Linda
<!-- direction: Amid on the left, Linda on the right. -->
**Amid:** {font_0}リンダ､
もうすぐ母さんの祖国､フリージだな
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
{wait_press}
<!-- lit: TODO -->
**Amid:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}ね､にいさま､私たちの母さまは
なぜ国を裏切って
シグルド軍に加わったの？{wait_press}
<!-- lit: TODO -->
**Amid:** {scroll_all}
仲の良かった姉がシグルド軍に加わって
戦死されたか⅛らだよ
<!-- lit: TODO -->
**Linda:** {pause 16}私たちの伯母様？
<!-- lit: TODO -->
{wait_press}
**Amid:** {scroll_all}
{font_0}うん､ティルテュという人らしい
<!-- lit: TODO -->
**Linda:** {pause 16}{font_0}そう･･･戦死されたの･･･
おかわいそうに･･･
{wait_press}
<!-- lit: TODO -->

### Talk Tine-Seliph; Tine-Ced; Tine-Leif
<!-- trigger: Talk: Tine → Seliph; Tine → Ced; Tine → Leif; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Tine is on the left and Seliph on the right; in the other two, Tine on the left, Ced or Leif on the right. -->

#### `TineLinda_SeliphTalk`

@left Tine
@right Seliph
**Tine:** {font_0}セリス様･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Tine}{font_0}！
気をつけろ､きみは前に出てはだめだ！
{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}でも､わたしもお手伝いしたい
セリス様の力になりたいの！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}だけど･･･ボクはきみを失いたくない！
<!-- lit: TODO -->
{wait_press}
**Tine:** {scroll_all}
{font_0}わたしはセリス様のお側にいます
わたしはディアドラ様のような運命に
なりたくない‖

セリス様､お願いです
わたしをお側においてください！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ごめん､そうだったね
ボク達は離れてはいけないんだ
‖‖

{child_name Tine}､一緒に行こう､
きみの力を与えてほしい
‖
<!-- lit: TODO -->

**Tine:** {font_0}はい！　セリス様･･･
{wait_press}
<!-- lit: TODO -->

#### `TineLinda_CedHawkTalk`

@left Tine
@right Ced
**Tine:** {child_name Ced}様､大丈夫ですか？
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}ああ､私の事は心配いらない
だが{child_name Tine}こそ気を付けろ
ここの敵は手強いぞ{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}はい､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: TODO -->
**Ced:** {pause 16}{child_name Tine}{font_0}はかわいいな､
私の宝物だ･･･
{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}･･･{child_name Ced}様ったら､
そんなことを言われては
困ってしまいます\
<!-- lit: TODO -->
**Ced:** {pause 16}{font_0}ははは､すまない
でも､言えるうちに言っておきたくてね
あとから後悔するのはいやだから･･･{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{child_name Ced}様･･･どうかご無事で･･･
<!-- lit: TODO -->
{wait_press}

#### `TineLinda_LeifTalk`

@left Tine
@right Leif
**Tine:** {font_0}リーフ様､大丈夫ですか？
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}ああ､私の事は心配いらない
{child_name Tine}こそ気を付けろよ
ここの敵は手強いからな{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}はい､でも､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: TODO -->
**Leif:** {pause 16}私たちにはトラキアの統一という
大きな仕事が待っているんだ
こんなところで死ぬわけにはいかないぞ{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}はい､わたしもアルスターに帰って
みんなのために働きたい
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}うん､だけどアルスターだけじゃない
きみは新トラキア王国の王妃として
私を助けてくれなければね{wait_press}
<!-- lit: TODO -->
**Tine:** {scroll_all}
{font_0}はい､リーフ様！
{wait_press}
<!-- lit: TODO -->

### Talk Daisy-Deimne
<!-- trigger: Talk: Daisy → Deimne; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Daisy on the left, Deimne on the right. -->

#### `DaisyDeimneTalk`

@left Daisy
@right Deimne
**Daisy:** {font_0}ディムナってば､なにしてるの？
<!-- lit: TODO -->
**Deimne:** {pause 16}{font_0}デイジーか･･･俺､なんかむなしい･･･
{wait_press}
<!-- lit: TODO -->
**Daisy:** {scroll_all}
{font_0}どうして？
<!-- lit: TODO -->
**Deimne:** {pause 16}俺たちって､影うすくないか･･･
{wait_press}
<!-- lit: TODO -->
**Daisy:** {scroll_all}
{font_0}そういえば･･･ほとんど影ないね
<!-- lit: TODO -->
**Deimne:** {pause 16}{font_0}だろ･･･俺､国に帰る･･･
イザーク⅛でふつうに働くよ･･･
{wait_press}
<!-- lit: TODO -->
**Daisy:** {scroll_all}
{font_0}うん､この戦いが終わったら
二人で帰ろうか
あたしもつかれちゃったもの･･･\
<!-- lit: TODO -->
**Deimne:** {pause 16}俺たち､み⅛じめだなぁ･･･
{wait_press}
<!-- lit: TODO -->

### Talk Jeanne-Leif; Muirne-Asaello
<!-- trigger: Talk: Jeanne → Leif; Muirne → Asaello; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Jeanne on the left, Leif on the right. : Muirne on the left, Asaello on the right. -->

#### `JeanneLeifTalk`

@left Jeanne
@right Leif
**Jeanne:** {font_0}リーフ様！
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}ああ､ジャンヌか
きみは城に残れって言ったのに
{wait_press}
<!-- lit: TODO -->
**Jeanne:** {scroll_all}
{font_0}でも･･･
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}この戦いは
聖戦士の血を持つ者でないと戦えない
きみでは無理だ{wait_press}
<!-- lit: TODO -->
**Jeanne:** {scroll_all}
足手まといだとは知っています
でも､杖を使うくらいならいいでしょう？
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}そうだな･･･でも絶対に無理はするなよ
きみには新トラキア王国の王妃として
私を助けてもらわねばならない‖‖

こんなところで死なれては困るからな
‖
<!-- lit: TODO -->

**Jeanne:** {font_0}はい､リーフ様･･･
{wait_press}
<!-- lit: TODO -->

#### `MuirneAsaelloTalk`

@left Muirne
@right Asaello
**Muirne:** {font_0}アサエロ､大丈夫？
あなたのきもちもわかるけど
あまり無理をしてはダメだわ\
<!-- lit: TODO -->
**Asaello:** {pause 16}俺にも聖戦士の力があれば
もっと働けるのに･･･
くそぉ､あんまりだぜ！{wait_press}
<!-- lit: TODO -->
**Muirne:** {scroll_all}
{font_0}うん･･･わたしもそう思うけど
でもいいじゃない
‖

今までみんなと一緒に
がんばってきたんだし
‖

わたしたちにも
平民としての意地があるわ
<!-- lit: TODO -->
**Asaello:** {pause 16}平民かぁ･･･
回りはみんな王族､貴族だものなぁ･･･
いやな世界だぜ､まったく{wait_press}
<!-- lit: TODO -->
**Muirne:** {scroll_all}
{font_0}そうね･･･でも､元気を出して！　
国にはあなたの帰りを待ちわびてる
大勢の子供達がいるわ\
<!-- lit: TODO -->
**Asaello:** {pause 16}{font_0}そうだな､
グチをこぼしてるヒマはないか･･･
俺にはマナもいてくれるしな･･･{wait_press}
<!-- lit: TODO -->
**Muirne:** {scroll_all}
{font_0}ふふっ､アサエロったら
<!-- lit: TODO -->
{wait_press}

### Talk Lana-Seliph; Lana-Febal; Lana-Scathach
<!-- trigger: Talk: Lana → Seliph; Lana → Febal; Lana → Scathach; married couples only; after Dozel is seized; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Staging: the first-named speaker on the left, the second on the right. -->

#### `LanaMuirne_SeliphTalk`

@left Lana
@right Seliph
**Lana:** {font_0}セリス様､もう少しですね
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん､{child_name Lana}もよくがんばってくれた
ありがとう
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}いいえ､わたしなんて
少しもお役に立てませんでした
‖

でも､
セリス様のおそばにいられただけでも
幸せです\
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Lana}{font_0}とはもう長いつきあいだね
小さいころからずっと一緒だった
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}ええ､よく一緒にあそびました
あのころの思い出は楽しいことばか⅛り
でも､まさかこんなことになるなんて･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}でも私は小さいときから
{child_name Lana}が好きだったよ
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}セリス様･･･そんな事を言われては
心が弱くなってしまいます
わたしはユリア様に申し訳なくて･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Lana}{font_0}････････
{wait_press}
<!-- lit: TODO -->

#### `LanaFebalTalk`

@left Lana
@right Febal
**Lana:** {font_0}ファバル･･･
<!-- lit: TODO -->
**Febal:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: TODO -->
**Febal:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
死なないでね､ファバル
<!-- lit: TODO -->
**Febal:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}ファバル､わたしね
<!-- lit: TODO -->
**Febal:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: TODO -->

#### `LanaMuirne_ScathachDalvinTalk`

@left Lana
@right Scathach
**Lana:** {child_name Scathach}{font_0}･･･
<!-- lit: TODO -->
**Scathach:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: TODO -->
**Scathach:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
死なないでね､{child_name Scathach}\
<!-- lit: TODO -->
**Scathach:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}･･･{child_name Scathach}､わたしね
<!-- lit: TODO -->
**Scathach:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: TODO -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: TODO -->

### Talk Larcei-Seliph; Larcei-Iuchar; Larcei-Iucharba; Larcei-Shannan
<!-- trigger: Talk: Larcei → Seliph; Larcei → Iuchar; Larcei → Iucharba; Larcei → Shannan; married couples only; after Dozel is seized; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Staging: the first-named speaker on the left, the second on the right. -->

#### `LarceiCreidne_SeliphTalk`

@left Larcei
@right Seliph
**Larcei:** {font_0}セリス様､待ってください！
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}････？
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
私も一緒に行きます！
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん？
それはいいけど､どうして？
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}なんだか恐ろしくて･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}がそんな事をいうなんて
めずらしいな
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}わたしは･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}わかっているさ､一緒に行こう
きみが側にいてくれるなら心強い
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}セリス様･･･
{wait_press}
<!-- lit: TODO -->

#### `LarceiCreidne_IucharTalk`

{left}{open_box}{load_portrait Larcei}
@right Iuchar
<!-- speaker: Larcei -->
{left}{font_0}ヨハン､あなた大丈夫？
<!-- lit: TODO -->
**Iuchar:** {pause 16}{font_0}さすがの私も､
この戦いについて行くのは苦しいな
‖‖

だが､おまえの愛さえあれば
私はたえてみせるぞ
‖
<!-- lit: TODO -->

<!-- speaker: Larcei -->
{left}{font_0}あなたって人は･･･
でも､愛してしまったんだもの
しかたないわね･･･\
<!-- lit: TODO -->
**Iuchar:** {pause 16}愛に後悔など無用だ
{child_name Larcei}､笑って見送ってくれ
{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Larcei -->
{font_0}うん､がんばるのよ､ヨハン
<!-- lit: TODO -->
**Iuchar:** {pause 16}{font_0}ああ､{child_name Larcei}･･･
{wait_press}
<!-- lit: TODO -->

#### `LarceiCreidne_IucharbaTalk`

@left Larcei
@right Iucharba
**Larcei:** {font_0}ヨハルヴァ､大丈夫なの？
<!-- lit: TODO -->
**Iucharba:** {pause 16}{font_0}くぅ､さすがの俺も
この戦いは苦しいぜ
‖‖

だが､ドズル公国も取り戻したことだし
もう少しがんばってみるよ
‖
<!-- lit: TODO -->

**Larcei:** {font_0}ええ､でもむちゃはだめよ
あなたには国を立て直す義務があるのよ
<!-- lit: TODO -->
**Iucharba:** {pause 16}{font_0}ああ､わかっているさ
‖‖

そうでなくっちゃ
死んだオヤジやアニキは
うかばれないからな‖

{child_name Larcei}､手伝ってくれるよな
‖
<!-- lit: TODO -->

**Larcei:** {font_0}ええ､あなたにはいろいろと
世話になったしね
<!-- lit: TODO -->
**Iucharba:** {pause 16}{font_0}うぉぉ､ありがたいぜ
好きだぁ､{child_name Larcei}！！
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}もうっ､ヨハルヴァったら､バカね！
{wait_press}
<!-- lit: TODO -->

#### `LarceiCreidne_ShannanTalk`

@left Larcei
@right Shannan
**Larcei:** {font_0}シャナン様､
ようやくここまで来ましたね
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}うむ､長い道のりだったな
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}イザークの人達は
今頃どうしているでしょう
変わった事がなければいいのだけど\
<!-- lit: TODO -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}は国が恋しくなったか
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}そんなことはありません！
私はもう子供ではないのですよ！
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}そうかな､私にはまだ子供に見えるが
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}シャナン様！！
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}ははは､そんな恐い顔をするな
美しい顔がだいなしだぞ
{wait_press}
<!-- lit: TODO -->
**Larcei:** {scroll_all}
{font_0}シ､シャナン様･･･
{wait_press}
<!-- lit: TODO -->

### Talk Patty-Seliph
<!-- trigger: Talk: Patty → Seliph -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty (or Daisy) on the left, Seliph on the right. -->

#### `PattyDaisy_SeliphTalk`

@left Patty
@right Seliph
<!-- direction: Patty on the left, the first box of the talk (no pause before it). -->
**Patty:** {font_0}セリス様､これをどうぞ
<!-- lit: TODO -->
<!-- direction: Seliph on the right first. -->
**Seliph:** {pause 16}{font_0}あれ､お弁当？
{child_name Patty}が作ってくれたの？
ありがとう{wait_press}
<!-- lit: TODO -->
**Patty:** {scroll_all}
{font_0}セリス様､これも
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}あれっ､
のみものまで用意してくれたのか
きみはよく気がつくな{wait_press}
<!-- lit: TODO -->
**Patty:** {scroll_all}
{font_0}ついでにこれも･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うっ･･･それは･･･
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{child_name Patty}手作りのスタミナドリンクよ
きっと元気がでるから
残さずにのんでね\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: TODO -->
{wait_press}

### Talk Patty-Shannan
<!-- trigger: Talk: Patty → Shannan -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty (or Daisy) on the left, Shannan on the right. -->

#### `PattyDaisy_ShannanTalk`

@left Patty
@right Shannan
**Patty:** {font_0}シャナンさまぁ
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}うむっ･･･
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}うむっ､じゃないでしょ
ほら､お弁当､私の手作りなのよ
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}おまえは･･･
まるでピクニックにでも来てるようだな
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}だってあたし､ヒマなんだもん
このところ､あまり出番もないし
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}だからといって私のジャマをするな
ここは戦場なのだ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}あっ､ひどい･･･
シャナン様まで
あたしをお荷物あつかいにするのね‖

せっかく心を込めて
お弁当を作ったのに･･･
いいわよ､もう！\
<!-- lit: TODO -->
**Shannan:** {pause 16}{font_0}おい､{child_name Patty}･･･
すまぬ､少し言い過ぎた､許せ･･･
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}じゃあ､お弁当たべてくれる？
ホント？　ああ､よかった･･･
シャナン様､大好きよ！{wait_press}
<!-- lit: TODO -->

### Talk Patty-Lester
<!-- trigger: Talk: Patty → Lester; if married; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty on the left, Lester on the right. -->

#### `PattyLesterTalk`

@left Patty
@right Lester
<!-- direction: Patty on the left, first box. -->
**Patty:** {child_name Lester}{font_0}､はい！
<!-- lit: TODO -->
**Lester:** {pause 16}{font_0}おっ､{child_name Patty}､待っていたんだ
もう腹がへって目がまわりそうだぜ
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}そうだと思って今日は大盛りにしたのよ
ねっ､おいしい？
<!-- lit: TODO -->
**Lester:** {pause 16}{font_0}うまい！　{child_name Patty}の弁当は最高だな
<!-- lit: TODO -->
{wait_press}
**Patty:** {scroll_all}
{font_0}ふふっ､もちろんよ！
<!-- lit: TODO -->
{wait_press}

### Talk Nanna-Seliph
<!-- trigger: Talk: Nanna → Seliph -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna (or Jeanne) on the left, Seliph on the right. -->

#### `NannaJeanne_SeliphTalk`

@left Nanna
@right Seliph
<!-- direction: Nanna on the left, first box. -->
**Nanna:** {font_0}セリス様･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Nanna}{font_0}か､きびしい戦いが続くけど
きみはむちゃをするな
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､心得ています
でもセリス様が心配です
無理をしないでくださいね\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん､でもね､ここまで来たんだ
もう少しだからがんばるよ
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
私はセリス様を見守る事くらいしか
できないけど､
ずっと､いのり続けていますから･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ありがとう{child_name Nanna}､きみの力を感じてる
私を見守っていてほしい
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､セリス様･･･
<!-- lit: TODO -->
{wait_press}

### Talk Nanna-Ares
<!-- trigger: Talk: Nanna → Ares -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna on the left, Ares on the right. -->

#### `NannaAresTalk`

@left Nanna
@right Ares
**Nanna:** {font_0}アレス､むちゃはだめよ
あなたにはアグストリアの再建という
大きな仕事が残っているのだから\
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}ああ､わかっているさ
こんな戦いで死ぬつもりはない
‖‖

俺は父上の遺志を継いで
アグストリアを立派な国にしてみせる
‖
<!-- lit: TODO -->

**Nanna:** {font_0}よかった､それでこそアレスだわ
エルトシャン王もラケシス母さまも
きっとお喜んでくれると思います\
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}だが{child_name Nanna}､俺一人ではダメだ
おまえにも手伝ってほしい
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､もちろんよ
私はあなたと生きて行くと決めた､
母のようなまちがいはしないわ\
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}おば上はわが父エルトシャンを
愛しておられたのだろうか？･･･
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､異母兄妹ですもの
別に不思議はないでしょう
<!-- lit: TODO -->
**Ares:** {pause 16}{font_0}そういえば俺達は従兄弟だったな
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ふふっ､もっと不思議はないでしょう
<!-- lit: TODO -->
{wait_press}

### Talk Nanna-Leif
<!-- trigger: Talk: Nanna → Leif -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna on the left, Leif on the right. -->

#### `NannaLeifTalk`

@left Nanna
@right Leif
**Nanna:** {font_0}リーフ様､
この戦いはいつ終わるのでしょうか
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}それは私にもわからない
だが､勝利が目前に迫っていることだけは
まちがいないだろう{wait_press}
<!-- lit: TODO -->
**Nanna:** {scroll_all}
{font_0}リーフ様は
レンスターに帰られるのでしょう？
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}ああ､そのつもりだ
戦乱にあけくれたトラキア半島に
統一国家を作ることは父上のゆめだった‖‖

私はその遺志を受け継ぐつもりだ
{child_name Nanna}もそのつもりでいてほしい
‖
<!-- lit: TODO -->

**Nanna:** {font_0}はい､私はどこまでも
リーフ様について行きます
たとえ地の果てまでも･･･{wait_press}
<!-- lit: TODO -->

### Talk Fee-Seliph
<!-- trigger: Talk: Fee → Seliph; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee (or Hermina) on the left, Seliph on the right. -->

#### `FeeHermina_SeliphTalk`

@left Fee
@right Seliph
<!-- direction: Fee on the left, first box. -->
**Fee:** {font_0}セリス様､
敵の様子を見てきましょうか？
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}いや､むちゃはするな
この戦いは今までとはちがう
{child_name Fee}は私の側から離れるな{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{font_0}はい･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアが心配か？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､少しね
あちらでも戦いが始まったのでしょう
<!-- lit: TODO -->
**Seliph:** {pause 16}住民達が蜂起したようだ
戦いは有利に進んでいるそうだよ
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
本当ですか！　ああ､よかった･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアに帰りたい？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}そんなことはありません！
わたしはセリス様のお側が一番いいです
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}そうか･･･ありがとう{child_name Fee}
私は{child_name Fee}がいてくれて心強いな
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}セリス様はわたしのゆめだから･･･
ずっとお側にいたいです･･･
<!-- lit: TODO -->
{wait_press}

### Talk Fee-Arthur
<!-- trigger: Talk: Fee → Arthur; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee (or Hermina) on the left, Arthur (or Amid) on the right. -->

#### `FeeHermina_ArthurAmidTalk`

@left Fee
@right Arthur
<!-- direction: Fee on the left, first box. -->
**Fee:** {child_name Arthur}{font_0}､何してるの？
<!-- lit: TODO -->
**Arthur:** {pause 16}何してるって､
戦ってるのに決まってるだろ
{child_name Fee}は気楽でいいな{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{font_0}まっ､ごあいさつね！
<!-- lit: TODO -->
**Arthur:** {pause 16}{font_0}ほらっ､またすぐふくれる
そんなことだからきみは･･･
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
可愛げがないって言いたいのでしょ
悪かったわねっ
<!-- lit: TODO -->
**Arthur:** {pause 16}{font_0}ちがうよ､誤解されるって言いたいのさ
{child_name Fee}は可愛いよ､
ぼくの大事な人だもの{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{font_0}ア､{child_name Arthur}･･･､やめてよ！
<!-- lit: TODO -->
**Arthur:** {pause 16}{child_name Fee}{font_0}､ぼく達､一緒になろうよ
この戦争が終わったら
シレジアに帰って一緒にくらそう{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{child_name Arthur}{font_0}･･･本気なのね･･･
うん､うれしい･･･ありがとう･･･
<!-- lit: TODO -->
{wait_press}

### Talk Fee-Oifey
<!-- trigger: Talk: Fee → Oifey; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee on the left, Oifey on the right. -->

#### `FeeOifeyTalk`

@left Fee
@right Oifey
<!-- direction: Fee on the left, first box. -->
**Fee:** {font_0}オイフェさん､
敵の様子を見てきましょうか？
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}フィーか､やめておけ､
弓でうち落とされてしまうぞ
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あのね､オイフェさん･･･
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}うん･･･？
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あなたってえらいと思うな
自分の人生を犠牲にして
皇子ために生きてきたのでしょう\
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}うむ･･･私たちは前の戦争で
心ならずも生き残ってしまった
‖‖

そして､われらに残された使命は
死ぬこと以上に辛いことだった
それはきみの父上や母上も同じだ･･･‖
<!-- lit: TODO -->

**Fee:** {font_0}このごろね､少しだけわかってきたの
父や母の生き方が･･･
‖

わたし､子供だった
オイフェさんとお話しするようになって
いろんなものが見えてきた\
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}そうか･･･私も昔､
フュリーどのには世話になったからな
これで少しは恩返しができたかな{wait_press}
<!-- lit: TODO -->
**Fee:** {scroll_all}
{font_0}あの･･･オイフェさん､
これか⅛らもいろいろ教えてくださいね
わたしはもっと大人になりたいの\
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}そんなに背のびをしなくていいよ
少しずつ大人になればいい
<!-- lit: TODO -->
{wait_press}
**Fee:** {scroll_all}
{font_0}だめ！　それじゃオイフェさん
おじいさんになってしまうもの！
<!-- lit: TODO -->
**Oifey:** {pause 16}{font_0}おいおい､フィー･･･
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->
<!-- setting: EXT. VILLAGE — MAP -->

### Village 1: The Poem of the Crusaders
<!-- trigger: Visit: village 1 -->

#### `Village1`

@right CivilianOldMan
<!-- direction: The old man on the right. -->
<!-- speaker: Old Man -->
勇者の末裔達よ､
そなた達に聖戦士の詩をきかせよう
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
～黒騎士ヘズル､
　魔剣ミストルティンをもって闇を裂き
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　聖剣士オード､
　神剣バルムンクをもって闇を打ち払い
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　聖騎士バルド､
　聖剣ティルフィングをもって
　闇をてらす‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　そして最後に聖者ヘイム
　ナーガの聖書をもって天にいのる
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　いのりは光､光は白い竜となり
　暗黒の竜に戦いを挑む
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　白き竜と黒き竜
　光と闇の､
　いつ果てるともしれぬ長い戦い‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　いきつくところは勝利か
　それとも死か
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　だが私は恐れはしない
　たとえ我らの戦いが
　敗北に終わろうとも‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　我らが求めた光は
　決して失われはしない
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　私は信じる
　我らの心を受け継ぐ者を
‖
<!-- lit: TODO -->

<!-- speaker: Old Man -->
　私は信じる
　我らの光をうけつぐものを～
‖

どうじゃな､心地よいひびきじゃろ
<!-- lit: TODO -->
{wait_press}

### Village 2: The Old Man's Charge
<!-- trigger: Visit: village 2 -->

#### `Village2`

@right CivilianOldMan
<!-- direction: The old man on the right. -->
<!-- speaker: Old Man -->
勇者よ､聖戦士の末裔たちよ
この戦いが､真の聖戦であるかどうかは
そなた達の手に委ねられておる‖

これまでにたくわえてきた
力と勇気のすべてを､
この戦いにぶつけるのだ‖

そして､あの二つの光がさすところに､
そなた達の未来があると信じよ！
{wait_press}
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. BELHALLA REGION — MAP, BEFORE A FIGHT -->

### Battle Seliph-Julius; Julia-Julius
<!-- trigger: Combat: Seliph vs Julius; Julia vs Julius; once -->

#### `Seliph_JuliusBattleQuote`

@right Julius
<!-- direction: Julius on the right. -->
{font_0}フッ､セリスか
･･･光の皇子だと？
わらわせるな‖

バルドの戦士など
私の相手にもならぬ！
死ぬのはおまえの方だ！！{wait_press}
<!-- lit: TODO -->

#### `Julia_JuliusBattleQuote`

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ユ､ユリア
･･･なぜおまえが･･･
マンフロイめ､ぬかったな！！{wait_press}
<!-- lit: TODO -->

### Battle Iuchar-Brian; Iucharba-Brian: Brian and His Brothers
<!-- trigger: Combat: Iuchar vs Brian; Iucharba vs Brian; once -->

#### `Iuchar_BrianBattleQuote`

@left Brian
@right Iuchar
**Brian:** {font_0}むっ､おまえはヨハンだな
この裏切り者め！
ドズル家を滅ぼすつもりか！\
<!-- lit: TODO -->
<!-- direction: Iuchar on the right. -->
**Iuchar:** {pause 16}兄上､心配するな
ドズル家は私が立派に再建してみせる
もう兄上の出る幕はないのだ{wait_press}
<!-- lit: TODO -->
**Brian:** {scroll_all}
<!-- direction: Brian on the left. -->
{font_0}き､きさま･･･
<!-- lit: TODO -->
{wait_press}

#### `Iucharba_BrianBattleQuote`

@left Brian
@right Iucharba
**Brian:** {font_0}ヨハルヴァ！！　このバカ弟め！
ドズル家をつぶすつもりか！！
<!-- lit: TODO -->
<!-- direction: Iucharba on the right. -->
**Iucharba:** {pause 16}{font_0}ブリアン兄貴か
‖‖

ふん､心配するな
ドズル公国は俺が守ってやるよ
民もそれを望んでいるさ‖
<!-- lit: TODO -->

<!-- direction: Brian on the left. -->
**Brian:** {font_0}な､なんだと！
きさま･･･ただではおかん！
<!-- lit: TODO -->
{wait_press}

### Battle Tine-Hilda; Arthur-Hilda
<!-- trigger: Combat: Tine vs Hilda; Arthur vs Hilda; once -->

#### `TineLinda_HildaBattleQuote`

@left HildaChFinal
@right Tine
<!-- direction: Hilda on the left, Tine on the right. -->
<!-- speaker: Hilda -->
**HildaChFinal:** {font_0}ほほほ､来たね{child_name Tine}
待っていたよ
‖

おまえだけは
この手で殺してやろうと思っていたのさ
<!-- lit: TODO -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}そうはいかないわ！
お母さま､見ていて下さい
ヒルダは私が殺します！！{wait_press}
<!-- lit: TODO -->

#### `Arthur_HildaBattleQuote`

@left HildaChFinal
@right Arthur
<!-- direction: Hilda on the left, Arthur on the right. -->
<!-- speaker: Hilda -->
**HildaChFinal:** {font_0}ほほほ､
おまえはティルテュの息子だってね
‖

あの女はあたしがいじめ殺してやったが
そのかたきうちに来たのかい？
<!-- lit: TODO -->
<!-- direction: Arthur on the right. -->
**Arthur:** {pause 16}{font_0}ああ､妹の手は汚したくないからな･･･
<!-- lit: TODO -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- direction: Hilda on the left. -->
<!-- speaker: Hilda -->
{font_0}そうか､
それなら地獄への道連れにしてやるよ！
<!-- lit: TODO -->
{wait_press}

### Battle Febal-Scipio; Lester-Scipio
<!-- trigger: Combat: Febal vs Scipio; Lester vs Scipio; once -->

#### `Febal_ScipioBattleQuote`

@left Scipio
@right Febal
<!-- direction: Scipio on the left, Febal on the right. -->
**Scipio:** {font_0}なんだおまえは？
<!-- lit: TODO -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}俺はファバル､ブリギッドの子供だ
<!-- lit: TODO -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　ブリギッド伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならば､ちょうどいい
ここで死んでもらおう！
<!-- lit: TODO -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}{font_0}ふん､それは俺が言うセリフだ！
<!-- lit: TODO -->
{wait_press}

#### `Lester_ScipioBattleQuote`

@left Scipio
@right Lester
<!-- direction: Scipio on the left, Lester on the right. -->
**Scipio:** {font_0}なんだおまえは･･･
<!-- lit: TODO -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}私はレスター･･･エーディンの子供だ
<!-- lit: TODO -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　エーディン伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならばちょうどいい
ここで死んでもらおう！
<!-- lit: TODO -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}{font_0}ふっ､それは私が言うセリフだな
<!-- lit: TODO -->
{wait_press}

### Battle Tine-Ishtar
<!-- trigger: Combat: Tine vs Ishtar; once -->

#### `TineLinda_IshtarBattleQuote`

@left IshtarChFinal
@right Tine
<!-- direction: Ishtar on the left, Tine on the right. -->
<!-- speaker: Ishtar -->
**IshtarChFinal:** {child_name Tine}{font_0}･･･
<!-- lit: TODO -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}イシュタル姉様､もうやめて下さい！
姉様はわたしに優しくして下さいました
こんな戦いなど望まれていないはずです{wait_press}
<!-- lit: TODO -->
**IshtarChFinal:** {scroll_all}
<!-- direction: Ishtar on the left. -->
<!-- speaker: Ishtar -->
{font_0}･･･私はまちがっていたのかもしれない
だけど､もう後へはもどれないの･･･
許してね､{child_name Tine}･･･{wait_press}
<!-- lit: TODO -->

### Battle Seliph-Manfroy
<!-- trigger: Combat: Seliph vs Manfroy; once -->

#### `Seliph_ManfroyBattleQuote`

@left Manfroy
@right Seliph
<!-- direction: Manfroy on the left, Seliph on the right. -->
**Manfroy:** {font_0}くくく･･･来たか小僧､待っていたぞ
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ！
ユリアに術をかけたのはおまえだな！
<!-- lit: TODO -->
{wait_press}
**Manfroy:** {scroll_all}
<!-- direction: Manfroy on the left. -->
{font_0}そうだ､わしを倒さぬ限り術は解けぬ
ふふふ､あの娘も母親と同じよ
わしの手の内で踊るのじゃ･･･\
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}そうか､やっぱりおまえが母上を･･･
くっ･･･そうか･･･すべてはおまえが･･･
<!-- lit: TODO -->
{wait_press}
**Manfroy:** {scroll_all}
<!-- direction: Manfroy on the left. -->
{font_0}ふふ､やっと気付いたか･･･
全てはロプトウス様の再生を願っての事
‖

そして､われらの願いは達成された
偉大なる暗黒神はユリウス様に降臨し､
やがてこの世界は闇に閉ざされる‖

もはや止める方法はないのじゃよ･･･
<!-- lit: TODO -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ･･･
‖‖

父の悲しみ､母の嘆き･･･
すべてはおまえのはか⅛りごと･･･
その邪悪な野心によるものか･･･‖

くっ･･･マンフロイ！！
私は許さない････
きさまだけは､絶対に許さない！！！{wait_press}
<!-- lit: TODO -->

### Battle Altena-Arion
<!-- trigger: Combat: Altena vs Arion; once -->

#### `Altena_ArionBattleQuote`

@left ArionCh09
@right Altena
<!-- direction: Arion on the left, Altena on the right. -->
<!-- speaker: Arion -->
**ArionCh09:** {font_0}アルテナか･･･
おまえだけには会いたくなかったな
私はまだ生き恥をさらしている･･･\
<!-- lit: TODO -->
<!-- direction: Altena on the right. -->
**Altena:** {pause 16}兄上･･･
<!-- lit: TODO -->
{wait_press}

### Battle Roberto
<!-- trigger: Combat: anyone vs Roberto (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `RobertoBattleQuote`

@right Roberto
<!-- direction: Roberto on the right. -->
{font_0}これは絶好の賞金首だな
悪いが死んでもらうぞ！
<!-- lit: TODO -->
{wait_press}

### Battle Boece
<!-- trigger: Combat: anyone vs Boece (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BoeceBattleQuote`

@right Boece
<!-- direction: Boece on the right. -->
{font_0}またつまらぬものを
きらねばならぬのか･･･
<!-- lit: TODO -->
{wait_press}

### Battle Rodin
<!-- trigger: Combat: anyone vs Rodin (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `RodinBattleQuote`

@right Rodin
<!-- direction: Rodin on the right. -->
{font_0}な､なんとしたことだ･･･
おのれ！
<!-- lit: TODO -->
{wait_press}

### Battle Uphir
<!-- trigger: Combat: anyone vs Uphir (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `UphirBattleQuote`

@right Uphir
<!-- direction: Uphir on the right. -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: TODO -->

### Battle Fisher
<!-- trigger: Combat: anyone vs Fisher (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `FisherBattleQuote`

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}くそっ､その首､
たたき落としてやる！！
<!-- lit: TODO -->
{wait_press}

### Battle Brian
<!-- trigger: Combat: anyone vs Brian (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BrianBattleQuote`

@right Brian
<!-- direction: Brian on the right. -->
{font_0}よくも父を殺してくれたな
ドズル家三代にわたるうらみ
思い知れ！{wait_press}
<!-- lit: TODO -->

### Battle Dagon
<!-- trigger: Combat: anyone vs Dagon (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `DagonBattleQuote`

@right PortraitDialogueDagon
<!-- direction: Script and death quote named ) on the right. -->
<!-- speaker: Dagan -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: TODO -->

### Battle Hilda
<!-- trigger: Combat: anyone vs Hilda (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `HildaBattleQuote`

@right DialogueHildaChFinal
<!-- direction: Hilda on the right. -->
<!-- speaker: Hilda -->
{font_0}ふん､そう度々やられて
たまるものか！
<!-- lit: TODO -->
{wait_press}

### Battle Scipio
<!-- trigger: Combat: anyone vs Scipio (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ScipioBattleQuote`

@right DialogueScipio
<!-- direction: Scipio on the right. -->
{font_0}わが父アンドレイのうらみ､
今こそ晴らしてくれる！！
<!-- lit: TODO -->
{wait_press}

### Battle Balan
<!-- trigger: Combat: anyone vs Balan (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BalanBattleQuote`

@right Balan2
<!-- direction: Baran on the right. -->
<!-- speaker: Baran -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: TODO -->

### Battle Meng
<!-- trigger: Combat: anyone vs Meng (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `MengBattleQuote`

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}わるいね､死んでもらうよ！
<!-- lit: TODO -->
{wait_press}

### Battle Meabel
<!-- trigger: Combat: anyone vs Meabel (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `MabelBattleQuote`

@right DialogueMabel
<!-- direction: Meabel on the right. -->
<!-- speaker: Meabel -->
{font_0}くらえっ　必殺の剣！！
<!-- lit: TODO -->
{wait_press}

### Battle Breg
<!-- trigger: Combat: anyone vs Breg (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BregBattleQuote`

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}･････しね！
<!-- lit: TODO -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ArionBattleQuote`

@right Arion
<!-- direction: Arion on the right. -->
{font_0}すまぬな･･･
<!-- lit: TODO -->
{wait_press}

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `IshtarBattleQuote`

@right Ishtar
<!-- direction: Ishtar on the right. -->
{font_0}もはや言うべき言葉はない･･･
きさまに雷神イシュタルの
最後の戦いを見せてやろう！{wait_press}
<!-- lit: TODO -->

### Battle Julia
<!-- trigger: Combat: anyone vs Julia (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliaBattleQuote`

@right JuliaEnemy
<!-- direction: Julia the possessed on the right. -->
<!-- speaker: Julia -->
{font_0}ククク･･･････
<!-- lit: TODO -->
{wait_press}

### Battle Manfroy
<!-- trigger: Combat: anyone vs Manfroy (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ManfroyBattleQuote`

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}ばかな･･･わしが生涯をかけて
築いてきたものを･･･
くっ､きさま達､許さぬ！！{wait_press}
<!-- lit: TODO -->

### Battle Julius
<!-- trigger: Combat: anyone vs Julius (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliusBattleQuote`

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ふふふ･･･血迷ったか
おまえごときに私は倒せぬ
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `DeathQuote/Gen2Player/JuliaEvil`

@right JuliaEnemy
<!-- speaker: Julia -->
{font_0}ウウッ･･････････
{pause 64}{scroll}
<!-- lit: TODO -->

@right Julia
<!-- direction: (the real portrait) on the right. -->
ああ･･････セリス･･･さま･･･
<!-- lit: TODO -->
{wait_press}

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalSeliph`

@right Julius
<!-- direction: Julius on the right. -->
{set_speed 12}{font_0}グググ･･･セリスヨ･･･
････オボエテオケ･･･
{pause 96}{scroll}

人間ニ､
ソノ卑シイ心アル限リ･･･
ワシハ再ビヨミガエル{pause 96}{scroll}

･･･心セヨ･･･
人間ドモ･･･グフッ
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalJulia`

@right Julius
<!-- direction: Julius on the right. -->
{set_speed 12}{font_0}グググ･･･ナーガヨ､
マタシテモ
ワシノジャマヲ　スルカ･･･{pause 200}\
<!-- lit: TODO -->

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalDefault`

@right Julius
<!-- direction: Julius on the right. -->
{play_song $30}{set_speed 12}{pause 15}{font_0}グワォォォォォォォォォォー
<!-- lit: TODO -->
{pause 200}\

### Death Quotes: Final Enemies
<!-- trigger: Defeated: Arion, Balan, Breg, Boece, Brian, Dagon, Fisher, Hilda, Ishtar, Uphir, Meabel, Manfroy, Meng, Roberto, Rodin or Scipio -->

#### `DeathQuote/Gen2EnemyNPC/ArionChFinal`

@right Arion
<!-- direction: Arion on the right. -->
{font_0}く･･･アルテナ･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Balan`

@right Balan2
<!-- direction: Baran on the right. -->
<!-- speaker: Baran -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Breg`

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}イシュタル様･･･姉上･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Boece`

@right Boece
<!-- direction: Boece on the right. -->
{font_0}お･･･おそろしい奴だ･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Brian`

@right Brian
<!-- direction: Brian on the right. -->
{font_0}スワンチカの斧が
こうもたやすく敗れるとは･･･
本当にこれで良かったのか･･･{pause 200}\
<!-- lit: TODO -->

#### `DeathQuote/Gen2EnemyNPC/Dagon`

@right PortraitDialogueDagon
<!-- direction: Dagan on the right. -->
<!-- speaker: Dagan -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Fisher`

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}な､なんてことだ･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/HildaChFinal`

@right DialogueHildaChFinal
<!-- direction: Hilda on the right. -->
<!-- speaker: Hilda -->
{font_0}くうー､くやしい･･･
イシュタル･･･このうらみ
晴らしてくれ･･･{pause 200}\
<!-- lit: TODO -->

#### `DeathQuote/Gen2EnemyNPC/IshtarChFinal`

@right Ishtar
<!-- direction: Ishtar on the right. -->
{font_0}ユリウス様･･･わたしは･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Uphir`

@right Uphir
<!-- direction: Uphir on the right. -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Mabel`

@right DialogueMabel
<!-- direction: Meabel on the right. -->
<!-- speaker: Meabel -->
{font_0}イシュタル様､
お許しください･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Manfroy`

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}ユリウス様･･･
ロプト帝国をどうか･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Meng`

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}イシュタル様､ご武運を･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Roberto`

@right Roberto
<!-- direction: Roberto on the right. -->
{font_0}ぐふっ･･･そんなバカな･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Rodin`

@right Rodin
<!-- direction: Rodin on the right. -->
{font_0}く･･･これも天罰か･･･
<!-- lit: TODO -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Scipio`

@right DialogueScipio
<!-- direction: Scipio on the right. -->
{font_0}ちっ･･･なんてことだ･･･
<!-- lit: TODO -->
{pause 200}\

## Appendix — Unused and engine-only scripts
<!-- trigger: Not played -->

#### `EddaSeizedClaudeChildrenAloneStart`

<!-- speaker: (splice) -->
{unit2_name}が{stack_nl}{stack_eof}
<!-- lit: TODO -->
{no_eof}

#### `UnusedSeliphLewynTalk`

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリスよ､よくやった
よく苦しみにたえてここまで来たな
{wait_press}
<!-- lit: TODO -->
