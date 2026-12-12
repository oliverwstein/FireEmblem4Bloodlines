# Chapter 10

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans southeast to Thracia. -->
<!-- direction: Seliph's portrait fades in and a marker travels from Thracia to Peruluke. -->

#### `WorldMap1`

{wm_load_portrait WM_PortraitSlot3, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot3, [112, 48]}{font_0}トラキア城を制圧したセリスは
{pause 10}{wmm [76, 107], WMM_Slot6, WMM_ThraciaToPeruluke}{pause 30}{font_0}一路､グランベルを目指して進軍した｡{pause 60}{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot3}{pause 20}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans west; **the Miletos region lights up**. -->

#### `WorldMap2`

{wm_highlight WMH_Miletos}帝国の南､ミ⅛レトス地方に到着した
セリスたちが見たものは､‖

かつて､貿易で巨大な富を築き
あらゆる勢力から自由だった都市群が､‖

{wm_clear_highlight}帝国と暗黒教団の支配によって
死に絶えようとする姿だった｡‖
<!-- lit: TODO -->

<!-- direction: The portraits of Hilda, Manfroy and Morrigan fade in as each is named. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot1, [160, 96]}{font_0}クロノス城のヒルダ女王は､
‖

その狂気とも思える残虐さで
多くの市民を死に追いやり､‖
<!-- lit: TODO -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueManfroy}{wm_fade_in_portrait WM_PortraitSlot2, [96, 48]}{font_0}ミ⅛レトス城のマンフロイ大司教は､
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMorrigan}{wm_fade_in_portrait WM_PortraitSlot3, [32, 80]}{font_0}ラドス城のモリガン司教に命じて‖

容赦のない子供狩りを行っていた｡
<!-- lit: TODO -->
‖

富も､自由も､希望も､命さえも､
人々の手から失われていった｡‖
<!-- lit: TODO -->

暗黒教団の儀式のいけにえとして
次々と殺されていく人々を､‖

セリスは見過ごすことなどできなかった｡
<!-- lit: TODO -->
‖

激しい戦いの末に帝国軍を追い払い
<!-- direction: Peruluke is marked and Seliph's portrait fades in; all four portraits fade out at the end. -->
{wmm [182, 84], WMM_Slot6, WMM_Peruluke}{pause 2}{wm_load_portrait WM_PortraitSlot4, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot4, [160, 24]}自由都市ペルルークを救った解放軍を､‖

市民達は歓呼をもって迎えた｡
<!-- lit: TODO -->
‖

失われつつあったミ⅛レトスの希望は､
解放軍の到来によって‖

ようやく､
息をふきかえそうとしていたのである｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO -->

{pause 32}\

## The Opening: Kronos, Rhodos and Peruluke
<!-- act: Kronos and Rhodos -->
<!-- trigger: Chapter start -->
<!-- setting: INT. CHRONOS CASTLE — HALLWAY -->
<!-- direction: The camera then crosses to Rhodos (castle name shown), the screen fades out, Riddell's and Morrigan's group arrive and plays over the hallway. -->

### Kronos: Julius, Ishtar and Hilda
#### `Opening1`

@left Julius
@right Ishtar
**Julius:** {font_0}イシュタル､計画は進んでいるか？
<!-- lit: TODO -->
**Ishtar:** {pause 16}はっ､着々と･･･
<!-- lit: TODO -->
{wait_press}
**Julius:** {scroll_all}
ふっ･･･暗黒神へのいけにえか
住民どもは恐れているだろうな
<!-- lit: TODO -->
**Ishtar:** {pause 16}自分の子供が火に焼かれると知って
嘆かぬ親はおりませぬ
特に母親の悲しみは･･･{wait_press}
<!-- lit: TODO -->
**Julius:** {scroll_all}
ふふっ･･･それでいい
奴らに絶望を与えよ
‖

生きる希望を失った人間は
人形のようにおとなしくなる
ロプト帝国の奴隷にちょうど良い\
<!-- lit: TODO -->
**Ishtar:** {pause 16}それで集めた子供はどういたします？
すでにこの城に
入りきらないほどの数になっております{wait_press}
<!-- lit: TODO -->
**Julius:** {scroll_all}
そのつど､帝都バーハラに送るのだ
子供達は私のもとで教育する
‖

友であろうと､兄弟であろうと
たがいを憎ませ､殺しあわせる
‖

生き残ったものだけが
ロプトウスの忠実なしもべとして
帝国の新しい領民となるのだ\
<!-- lit: TODO -->
**Ishtar:** {pause 16}しか⅛しユリウス様
アルヴィス皇帝はいかがいたします？
‖‖

皇帝は子供狩りだけは
なにがあっても許さぬと･･･
<!-- lit: TODO -->
‖

**Julius:** 父上？
ふふふ･･･心配はいらぬ
私にまかせておけ･･･‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
**Ishtar:** ユリウス様･･･
<!-- lit: TODO -->
‖

{pause 16}\
@left DialogueHildaChFinal
<!-- speaker: Hilda -->
イシュタル､ユリウス殿下は？
<!-- lit: TODO -->
**Ishtar:** {pause 16}あ､母上･･･
皇子はバーハラにお帰りになりました
<!-- lit: TODO -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- speaker: Hilda -->
そうか･･･しか⅛しどうなのかねぇ
殿下はおまえをお好きなようだが
お妃にして下さるのかね\
<!-- lit: TODO -->
**Ishtar:** {pause 16}それは･･･
<!-- lit: TODO -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- speaker: Hilda -->
しっか⅛りおしよ
‖

わがフリージ家はグランベルの名門
それにあたしも皇帝家と同じ
ヴェルトマーの出身だ‖

殿下のお相手として
おまえ以上に相応しい者はいないんだよ
<!-- lit: TODO -->
**Ishtar:** {pause 16}はい･･･
<!-- lit: TODO -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- speaker: Hilda -->
とにかくイシュタル
わが夫ブルームも息子イシュトーも
反乱軍に討たれ､‖

アルスターの領地は敵に奪われた
セリスは父親ともども
わがフリージ家の憎いかたきなんだ‖

あたしはこのクロノス城で
反乱軍を迎え討つが
‖

おまえはミ⅛レトスに帰って
集めた子供を帝都に送る手配をおし
<!-- lit: TODO -->
**Ishtar:** {pause 16}はい､母上･･･
<!-- lit: TODO -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Sandima
<!-- direction: Sandima's portrait loads on the right. -->
ヒルダ様､
魔道士の配置は終わりました
‖

しか⅛し､混乱にまぎれて一部の子供が
城外へ逃げたようです
いかがいたしましょう？‖
<!-- lit: TODO -->

<!-- speaker: Hilda -->
**HildaChFinal:** なんだって！？
おろかなことを･･･ふん､まあいいさ
見せしめに､みんな殺すんだよ‖

ラドス城のリデール将軍に
逃げた子供の処刑をお命じ
<!-- lit: TODO -->
{wait_press}

### Kronos: The Children Who Fled
#### `Opening2`

@left CivilianSmallGirl
@right CivilianSmallBoy
<!-- speaker: Girl -->
**CivilianSmallGirl:** {font_0}ねえ､どこに逃げればいいの？
<!-- lit: TODO -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}そんなのわかんないよ
<!-- lit: TODO -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
でも､それじゃわたしたち･･･
<!-- lit: TODO -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}泣くなよ･･･大丈夫だよ
聖戦士さまが､ぼくたちを助けてくれる
そう信じるんだよ{wait_press}
<!-- lit: TODO -->
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
うん･･･そうよね､聖戦士さま･･･
きっと､きてくれるよね･･･きっと･･･
<!-- lit: TODO -->
{wait_press}

### Rhodos: Riddell Receives the Order
#### `Opening3`

@left DialogueMorrigan
@right DialogueRiddell
**Morrigan:** {font_0}リデール将軍
クロノスのヒルダ様から出撃のご命令だ
<!-- lit: TODO -->
**Riddell:** {pause 16}そうか､それはありがたいな
こんな仕事は
われら武人のやることではない‖‖

子供狩りは､もうあきあきだ
後はきさまらの好きにしろ
<!-- lit: TODO -->
‖

**Morrigan:** それは残念だったな
今度の仕事は逃げた子供の処刑らしいぞ
<!-- lit: TODO -->
**Riddell:** {pause 16}な､なんだと･･･
<!-- lit: TODO -->
{wait_press}
**Morrigan:** {scroll_all}
おまえも帝国の軍人なら
命令には従うしかあるまい
‖

それとも､アルヴィス皇帝を
裏切るつもりか
<!-- lit: TODO -->
**Riddell:** {pause 16}･･･いや･･･それはできない
アルヴィス陛下だけは裏切れぬ･･･
わかった･･･やむをえぬ･･･‖‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
**Morrigan:** ふっ･･･軍人とはおろかなものよ
<!-- lit: TODO -->
{wait_press}

### Peruluke: Manfroy Takes Julia
#### `Opening4`

@left PortraitDialogueManfroy
@right Julia
**Manfroy:** {font_0}ユリア皇女､さがしたぞ･･･
<!-- lit: TODO -->
**Julia:** {pause 16}え？　あなたは誰･･･？
<!-- lit: TODO -->
{wait_press}
**Manfroy:** {scroll_all}
くくく･･･
ショックで記憶までなくしたようだな
まあいい､わしとともに来い\
<!-- lit: TODO -->
**Julia:** {pause 16}いやです､はなして下さい！
<!-- lit: TODO -->
{wait_press}
**Manfroy:** {scroll_all}
ふふふ･･･わしにあらがうことは
むだじゃ､あきらめよ
<!-- lit: TODO -->
**Julia:** {pause 16}ああ･･･たすけて･･･セリス様･･･
<!-- lit: TODO -->
{wait_press}{play_sfx2b $E2}\

### Peruluke: Lewyn and Seliph
#### `Opening5`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､クロノスから
子供たちが逃げ出したようだ
このままでは殺されてしまうぞ\
<!-- lit: TODO -->
**Seliph:** {pause 16}子供たちが！？
わかった､すぐに出撃しよう
一人でも多く助けるんだ{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
だがセリス
ユリアの姿が見えないのだ
さっきから探しているのだが･･･\
<!-- lit: TODO -->
**Seliph:** {pause 16}ユリアがいない？　どうしてなんだ！！
まさか･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ
敵にとらわれたとしか
かんがえられない‖

奴等がなぜユリアをねらうのかは
わからないがな･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}くっ･･･ユリア
待っていてくれ､必ず助けに行く！
<!-- lit: TODO -->
{wait_press}

## Riddell's Leisurely Charge
<!-- trigger: Any turn, Rhodos phase, when Riddell's group acts; once -->

#### `RiddellLeisurelyCharge`

@right DialogueRiddell
{font_0}まあ､急ぐ必要はあるまい
全軍､ゆるりと進撃せよ･･･
<!-- lit: TODO -->
{wait_press}

## The Game of Julius and Ishtar
<!-- trigger: Julius or Ishtar defeats a unit (the first ends the contest); or Ishtar is defeated before either has -->

#### `JuliusKilledUnit`

@left Julius
@right Ishtar
<!-- direction: Julius on the left, Ishtar on the right. -->
**Julius:** {font_0}ふっ､イシュタル､わたしの勝ちだな
<!-- lit: TODO -->
**Ishtar:** {pause 16}さすがユリウスさま､お見事です
<!-- lit: TODO -->
{wait_press}

#### `IshtarKilledUnit`

@left Ishtar
@right Julius
<!-- direction: Ishtar on the left, Julius on the right. -->
**Ishtar:** {font_0}ふふっ､ユリウスさま､
わたしの勝ちですね
<!-- lit: TODO -->
**Julius:** {pause 16}ふっ･･･イシュタルめ､なかなかやる
<!-- lit: TODO -->
{wait_press}

#### `IshtarDied`

@left Julius
@right Ishtar
**Julius:** {font_0}おまえの負けだな､さあ､帰るぞ！
<!-- lit: TODO -->
{wait_press}

## Kronos Seized
<!-- trigger: Seize: Kronos -->

#### `KronosSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､捕らえられていた子供達は？
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}すでにミ⅛レトスへ送られたようだ
セリス､ミ⅛レトスの解放を急ごう
子供達が危ない{wait_press}
<!-- lit: TODO -->

#### `KronosSeizedBeforeRhodos`

{set_text dialogueChapter10KronosSeized}{scroll_all}

<!-- speaker: Lewyn -->
{font_0}ただ⅛し､
ミ⅛レトスへ通じる城門を開けるには
ラドスの城を制圧しなければならないぞ‖
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}わかった
次の目標はラドス城の制圧だな
<!-- lit: TODO -->
{wait_press}

## Rhodos Seized
<!-- trigger: Seize: Rhodos -->

#### `RhodosSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}･･･まるでゴーストタウンのようだ
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}モリガン配下の魔道士が
抵抗した市民を虐殺したのだ･･･
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
なんということだ･･･
ひどい･･･ひどすぎる！
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}セリス､
われらが戦わねばならない理由が
わかっただろう‖‖

帝国の支配では
善良な人々は生きてはいけない
これが､ロプト帝国のやり方なんだ･･･{wait_press}
<!-- lit: TODO -->

#### `RhodosSeizedAfterKronos`

{set_text dialogueChapter10RhodosSeized}{scroll}

<!-- speaker: Lewyn -->
{font_0}ミ⅛レトスへ通じる城門も
間もなく開くだろう
どうする､セリス？‖
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}もちろんミ⅛レトスへ進撃する
子供達が心配だし､
<!-- lit: TODO -->
それにユリアのことも････\
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
{right}{pause 16}そして､その次はグランベルだ！
<!-- lit: TODO -->
{wait_press}

## Miletos: Arvis, Julius, Manfroy
<!-- act: Miletos -->
<!-- trigger: Any turn, Miletos phase, after Kronos and Rhodos are seized; once -->
<!-- setting: INT. MILETOS CASTLE — HALLWAY -->
<!-- direction: The rest of the units walk in from with Miletos's castle unit. -->

### Arvis and Ishtar; Julius Overrules
#### `MiletosSpawn`

@left OldArvis
@right Ishtar
<!-- speaker: Arvis -->
**OldArvis:** {font_0}イシュタル､
久しぶりだな､元気か？
<!-- lit: TODO -->
**Ishtar:** {pause 16}あっ､皇帝陛下！
どうしてこちらへ？
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
イシュタル､
この城に集めた子供達を解放しろ
この仕事はおまえとて本意ではあるまい\
<!-- lit: TODO -->
**Ishtar:** {pause 16}しか⅛し､ユリウス殿下のご命令が･･･
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリウスには私から言ってきかす
心配するな
<!-- lit: TODO -->
**Ishtar:** {pause 16}しか⅛し･･･
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
これは命令だ､イシュタル
それともおまえは皇帝である私の命令が
きけないとでも言うのか！\
<!-- lit: TODO -->
**Ishtar:** {pause 16}いえ･･･そんな訳では･･･
<!-- lit: TODO -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Julius
父上､勝手なことをされては困ります
イシュタルは私の部下なのですよ
<!-- lit: TODO -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリウス！　きさま･･･
<!-- lit: TODO -->
**Julius:** {pause 16}父上はまだお分か⅛りにならぬようだ
････もうお年だから､
そろそろ引退なされてはいかがです？‖‖

それともまだ私を追放しようとでも
思っておられるのですか？
<!-- lit: TODO -->
‖

<!-- speaker: Arvis -->
**OldArvis:** いや･･･お前に逆らってもムダなことは
わかっている
もう､なにも言わぬ･･･\
<!-- lit: TODO -->
**Julius:** {pause 16}ならばこんなところで
うろうろしていないで
自分の城へ戻られよ‖‖

父上にはシアルフィ城の守備という
大事な仕事があるはずだ！
<!-- lit: TODO -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ああ･･････
<!-- lit: TODO -->
‖

{play_sfx2b $E0}{close_box}{unload_portrait}{pause 32}{play_song $7A}\
@left PortraitDialogueManfroy

### Julius and Manfroy
<!-- direction: Manfory's portrait loads on the left. -->
ククク･･･皇帝とは名ばか⅛り･･･
アルヴィス陛下も哀れなものですな
<!-- lit: TODO -->
**Julius:** {pause 16}マンフロイか
ユリアの様子はどうだ
記憶は取り戻したのか？{wait_press}
<!-- lit: TODO -->
**Manfroy:** {scroll_all}
シアルフィ城にとらえておりますが
ユリアはすべて思い出したようです
‖

幼いとき､
双子の兄である殿下によって殺されかけ､
‖

そして母親の術によって
城外へとばされたことも･･･
<!-- lit: TODO -->
**Julius:** {pause 16}そうだ､ディアドラは私が始末した
自分の息子に殺されると知って
あの女はおとなしく運命に従った‖‖

だが､最後の力をふりしぼって
娘だけは逃がしたのだ
‖

ユリアはディアドラから
ナーガ神の力を受け継いでいる
‖

殺さねばならん
･･･手おくれにならぬうちにな
<!-- lit: TODO -->
‖

**Manfroy:** しか⅛し､ナーガの聖書は
バーハラに封印されているはず
‖

ユリアにナーガ神が宿るとは
思えませぬが･･･
<!-- lit: TODO -->
**Julius:** {pause 16}何度も同じ事を言わすな
ナーガの化身､ヘイム王家の血は
この世界から消し去らねばならぬのだ！{wait_press}
<!-- lit: TODO -->
**Manfroy:** {scroll_all}
わか⅛りました
ではわが配下に命じて殺させましょう
<!-- lit: TODO -->
**Julius:** {pause 16}うむ､ぬかるなよ
私はバーハラに戻らねばならぬのでな
<!-- lit: TODO -->
{wait_press}
**Manfroy:** {scroll_all}
はっ､ではこの地は
我ら教団のものが総力をあげて守ります
‖

セリスをしとめて
殿下の御前に差し出しましょう
<!-- lit: TODO -->
**Julius:** {pause 16}セリスか･･･
民は光の皇子と呼んでいるそうだな
ふっ､そして私は闇の皇子というわけだ‖‖

ともに皇女ディアドラの子として
グランベルの王位継承権を持っている
バカ者どもが喜びそうな話だな‖
<!-- lit: TODO -->

**Manfroy:** あの小僧は殺さねばなりません
生か⅛しておけば大きな災いとなります
<!-- lit: TODO -->
**Julius:** {pause 16}奴は聖戦士バルドの力しか
受け継いでいないのだろう
‖‖

さほど心配することはあるまいが､
まあいい､おまえの好きにしろ
<!-- lit: TODO -->
‖

**Manfroy:** はっ･･･
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}{pause 16}\
@left Ishtar
ユリウスさま･･･
<!-- lit: TODO -->
**Julius:** {pause 16}イシュタル､
ここは暗黒司祭どもに任せて国へ帰ろう
‖‖

そうだ､
ついでにおまえと二人で遊びたいな
反逆者を一人血祭りに上げる‖

どちらが早く､しとめられるか
腕だめしだ
<!-- lit: TODO -->
‖

**Ishtar:** はい､わか⅛りました
そういうことなら喜んで！
<!-- lit: TODO -->
{wait_press}

## Julius and Ishtar Leave Miletos; Miletos Seized
<!-- trigger: Seize: Miletos -->
<!-- setting: MAP -->

### Julius Leaves
<!-- trigger: Seize: Miletos; only if neither Julius nor Ishtar has yet killed a unit or been defeated -->

#### `MiletosSeizedJuliusLeave`

@left Julius
@right Ishtar
**Julius:** 遊びは終わりだ､帰るぞイシュタル
<!-- lit: TODO -->
**Ishtar:** {pause 16}はい､ユリウスさま
<!-- lit: TODO -->
{wait_press}

### Seize Miletos: Seliph and Lewyn
#### `MiletosSeized`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､おそかったようだな
子供達はグランベルに
連れ去られたようだ\
<!-- lit: TODO -->
**Seliph:** {pause 16}なんてことだ･･･くっ･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
悔やんでいてもしかたがない
‖

ミ⅛レトス海峡の橋も
まもなく修復される
シアルフィに進撃しよう\
<!-- lit: TODO -->
**Seliph:** {pause 16}シアルフィ･･･父上の国･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ､民はおまえが帰ってくるのを
待ち望んでいるはずだ
こんなところでグズグズしていられない\
<!-- lit: TODO -->
**Seliph:** {pause 16}そうだね
いこう､シアルフィへ！
<!-- lit: TODO -->
{wait_press}

## Chalphy: Arvis, Palmarch and Julia
<!-- act: Chalphy -->
<!-- trigger: Any turn, Chalphy phase, after Miletos is seized; once -->
<!-- setting: INT. CHALPHY CASTLE — HALLWAY -->

### Arvis Frees the Children
#### `ChalphySpawn1`

@left OldArvis
@right DialoguePalmarch
<!-- speaker: Arvis -->
**OldArvis:** {font_0}パルマーク司祭
子供達をつれてこの城から逃げろ
<!-- lit: TODO -->
**Palmarch:** {pause 16}え！？　逃がしてくださるのですか！
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
うむ､まもなくバーハラから
ユリウスの配下が来る
そうなれば手おくれだ､早く逃げろ\
<!-- lit: TODO -->
**Palmarch:** {pause 16}は､はい！
ありがとうございます､アルヴィス陛下
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
それと､これをおまえに預けておく
<!-- lit: TODO -->
**Palmarch:** {pause 16}こ､これは･･･
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
おまえはかつてシグルドの側近だったな
ならばこれが何を意味しているか
わかるだろう\
<!-- lit: TODO -->
**Palmarch:** {pause 16}は､はい･･･
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- direction: Julia's portrait loads on the right. -->
<!-- speaker: Arvis -->
ならば行け､子供達を頼ん⅛だぞ！
<!-- lit: TODO -->
{right}{close_box}{unload_portrait}{pause 16}\
@right Julia

### Arvis and Julia
おとうさま･･･
<!-- lit: TODO -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリア､おまえにはすまない事をした
私を憎んでいるだろうな･･･許してくれ
<!-- lit: TODO -->
**Julia:** {pause 16}そんな！　
わたしはおとうさまを
憎んだことなど一度だってありません‖‖

おとうさまはおやさしい方です！
<!-- lit: TODO -->
‖

<!-- speaker: Arvis -->
**OldArvis:** 私はバカだった､マンフロイに
利用されているとも知らずに･･･
‖

そして気がついたときには
もはや私の手に負えない様になっていた
‖

ユリウスは
暗黒神⅛ロプトウスの生まれ変わりだ
‖

わが最愛の妻を殺し･･･
･････そしておまえまで･･･
<!-- lit: TODO -->
**Julia:** {pause 16}あのとき､おかあさまは
最後の力をふりしぼって､ワープの術で
わたしを逃がしてくださいました‖‖

わたしはその時のショックで記憶を失い､
そのあとレヴィンさんに助けられて･･･
‖

でも､おかあさまは
ユリウスにいさまに･･･
今でも思い出すのは辛いのです･･･‖
<!-- lit: TODO -->

<!-- direction: Manfory's portrait loads on the right. -->
<!-- speaker: Arvis -->
**OldArvis:** ユリア､いろいろと話をしたいのだが
もう時間がない
‖

お前もパルマーク司祭と共に逃げなさい
ここにいては危険だ
<!-- lit: TODO -->
{play_sfx2b $E0}{pause 16}{right}{close_box}{unload_portrait}{play_song $7A}\
@right PortraitDialogueManfroy

### Manfroy Takes Julia
そうはいきませぬな
ユリアどのは､わしとともに
ヴェルトマーにおいでいただく‖‖

もし皇帝陛下が
ユリウス殿下の命にそむけば
ユリアどのには死んでいただく‖
<!-- lit: TODO -->

<!-- speaker: Arvis -->
**OldArvis:** な､なんだと！
ユリアを人質にするとでも言うのか！
きさまは､わしを何だと思っている！\
<!-- lit: TODO -->
**Manfroy:** {pause 16}ふふふ､
いつまで皇帝のつもりでおるのじゃ
‖‖

もはやおまえは
ユリウス様のしもべにすぎぬ
‖

これ以上の苦痛を味わいたくなければ
だまってユリウス様の命令に従え
‖

おまえが逃がした子供達も
みな死んでもらうことになるじゃろうて
ふぉふぉふぉ･･･‖
<!-- lit: TODO -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait loads on the right. -->
おとうさま！！
<!-- lit: TODO -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリア･･･
私にはおまえを守ってやる力がない･･･
だから･･･このサークレットを受け取れ‖

これはおまえの母の形見
そして･･･おまえを守る最後の･･･
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
@left PortraitDialogueManfroy
<!-- direction: Manfory's portrait is on the left. -->
なにをグダグダと言っておる！
さあ､はやく来るのだ！！
<!-- lit: TODO -->
**Julia:** {pause 16}ああっ､おとうさま･･･
<!-- lit: TODO -->
{wait_press}

### The Children on the Road
#### `ChalphySpawn2`

@right DialoguePalmarch
<!-- direction: Palmarch's portrait on the right. -->
{font_0}は､はやくにげるのじゃ！
<!-- lit: TODO -->
‖

@left CivilianSmallGirl
<!-- speaker: Girl -->
でも司祭様､これ以上はいけません！
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
@left CivilianSmallBoy
<!-- direction: The boy's portrait loads on the left. -->
<!-- speaker: Boy -->
暗黒司祭が追いかけてくるよ
ぼくたち死んじゃうの！？
<!-- lit: TODO -->
**Palmarch:** {pause 16}大丈夫じゃ
セリス様がきっと助けて下さる
聖戦士さまを信じるのじゃ！{wait_press}
<!-- lit: TODO -->

## Palmarch Gives Seliph Tyrfing
<!-- trigger: Talk: Seliph → Palmarch; once -->
<!-- setting: EXT. MAP — TALK -->

#### `SeliphPalmarchTalk`

@left Seliph
@right DialoguePalmarch
**Seliph:** 司祭様､おけがはありませんか？
<!-- lit: TODO -->
**Palmarch:** {pause 16}おお､これはセリス様！
お待ちしておりましたぞ
‖‖

これをおわたしするまではと
がんばっておりました
さあ､これをお受け下さい‖
<!-- lit: TODO -->

**Seliph:** こ､これは！？
<!-- lit: TODO -->
**Palmarch:** {pause 16}シアルフィ家の家宝
聖剣ティルフィングです
<!-- lit: TODO -->
{wait_press}
**Seliph:** {scroll_all}
でも､どうしてこれをあなたが･･･
<!-- lit: TODO -->
**Palmarch:** {pause 16}それにはいろいろと訳があるのですが
ある方との約束で
申し上げられないのです･･･{wait_press}
<!-- lit: TODO -->
**Seliph:** {scroll_all}
そうですか･･･わか⅛りました
でも感謝いたします
‖

これがティルフィングなのですね
確かに力がみなぎってくるようです･･･
<!-- lit: TODO -->
**Palmarch:** {pause 16}セリス様､一刻もはやく
シアルフィ城を取り戻して下さい
‖‖

街のものは皇子のお帰りになる日を
長い間心待ちにしていたのです
<!-- lit: TODO -->
‖

**Seliph:** はい､この聖剣さえあれば
なにも恐れるものなどありません
ご安心下さい､司祭様！{wait_press}
<!-- lit: TODO -->

## Seliph at Sea: Deirdre and Sigurd
<!-- trigger: Reaches: one of three marked sea areas (Seliph), after Seliph has killed Arvis; once -->
<!-- setting: EXT. MAP — AT SEA -->
<!-- direction: The box opens on the left with no portrait, so the first speaker is a voice only. Sigurd's portrait appears after a close, a sound effect. -->

#### `SeliphAtSea`

@right Seliph
<!-- speaker: Voice (unseen; Deirdre) -->
{left}{open_box}{font_0}セリス･･･､セリス････
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}だ､誰だ？　ぼくの名前を呼ぶのは？
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Voice (unseen; Deirdre) -->
{font_0}･･･セリス･････大きくなって･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}も､もしか⅛して母上！？
母上なのですか？
<!-- lit: TODO -->
{wait_press}{play_song $54}{pause 20}{left}{scroll_all}

<!-- speaker: Deirdre -->
{load_portrait PortraitDialogueGhostDeirdre}{font_0}･･･こんなに立派に育って･･･
レヴィン様に感謝しなくては･････
‖

･･･セリス､仲間を､お友達を大切にね
･･･いつでも感謝のきもちを
忘れないように････\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}･･･は､はい････母上！
{pause 30}私はついにアルヴィス皇帝を倒しました！
{pause 20}父上の無念をはらしたのです！{wait_press}
<!-- lit: TODO -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}そう････､
じゃあユリウスとユリアは････
<!-- lit: TODO -->
**Seliph:** {pause 25}{font_0}ユリウスとユリア！？
母上は､どうして二人を
ごぞんじなのですか？{wait_press}
<!-- lit: TODO -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}･･････
<!-- lit: TODO -->
**Seliph:** {pause 25}母上･･･？
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 40}\
@left GhostSigurd
<!-- direction: Sigurd's portrait loads on the left. -->
<!-- speaker: Sigurd -->
{font_0}セリス
<!-- lit: TODO -->
{play_song $53}{pause 20}\
**Seliph:** {pause 30}{font_0}あなたは？
まさか･･･父上！？
<!-- lit: TODO -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリス､思い上がってはならぬ
アルヴィスが倒れたのは
おまえの力ではない･･･\
<!-- lit: TODO -->
**Seliph:** {pause 25}{font_0}えっ､父上･･･それはいったい！？
<!-- lit: TODO -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリスよ､人の悲しみを知れ
真実は一つだけではない
‖

それがわからなければ
この戦いは無意味となろう･･･
<!-- lit: TODO -->
{pause 30}{unload_portrait}
**Seliph:** {pause 25}{font_0}ち､父上！　待って下さい！
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Deirdre (voice only) -->
{close_box}{pause 16}{open_box}{font_0}･･･からだには気をつけるのですよ･･･
<!-- lit: TODO -->
**Seliph:** {pause 25}母上･･･
<!-- lit: TODO -->
{wait_press}

## Chalphy Seized: the Ending
<!-- trigger: Seize: Chalphy -->

### Ending
#### `Ending`

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､よくやった
ほら､みてみろ
<!-- lit: TODO -->
‖

市民達がおまえの帰還をいわって
大勢つめかけてきている
みんな本当にうれしそうだぞ\
<!-- lit: TODO -->
**Seliph:** {pause 16}うん､そうだね
これが祖国なんだね
とても暖かなきもちがする‖‖
<!-- lit: TODO -->

でもまだ心からは喜べない･･･
<!-- lit: TODO -->
‖

**OldLewyn:** ユリアが心配なんだな
セリスは彼女のことが好きなのか？
<!-- lit: TODO -->
**Seliph:** {pause 16}そんなのじゃないけど･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
街の者の話では
彼女はマンフロイ司教に
連れられて行ったらしい‖
<!-- lit: TODO -->

たぶんグランベルのどこかに
連れ去られたのだろうな
<!-- lit: TODO -->
**Seliph:** {pause 16}レヴィン､アルヴィス皇帝は倒れ､
父上の無念も晴らすことができた
でも､なぜかむなしいんだ{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
それはこの戦いが
まだ終わっていないからだ
<!-- lit: TODO -->
‖

それどころか
本当の戦いはこれから始まる
<!-- lit: TODO -->
‖

そしてこの聖戦が終わったとき､
おまえは初めて
すべての真実を知ることになるだろう{wait_press}
<!-- lit: TODO -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Leif-Altena
<!-- trigger: Talk: Leif → Altena -->

#### `LeifAltenaTalk`

@left Leif
@right Altena
**Leif:** 姉上､どうされたのですか
少しおつかれのように見えますが
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}あ､リーフ･･･
いいえ､なんでもないの
気にしないで{wait_press}
<!-- lit: TODO -->
**Leif:** {scroll_all}
{font_0}それならいいのですが･･･
‖

私でできることなら
どんな事でも言ってください
姉上のお力になりたいのです\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}ありがとう､リーフ･･･実はね､
アリオーンの事をかんがえていたの
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
{font_0}やはり､そうでしたか･･･
アリオーン王子は
何者かに連れ去られたそうですね\
<!-- lit: TODO -->
**Altena:** {pause 16}連れ去ったのは
ユリウス皇子だそうです･･･
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
帝国のユリウス皇子が！？
でもいったい何のために？
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}たぶん､味方に引き入れるためでしょう
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
{font_0}それでは､
またトラキア騎士団との戦いに
なるのですか？\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}ええ､このままでは･･･
私は残念でなりません･･･
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
{font_0}でも姉上､私はよかったと思います
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}えっ･･･どうして？
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
{font_0}だって
アリオーンは死んでいなかったのだし
それならまだ希望はあるでしょう‖

姉上､大丈夫ですよ
時がたてば､すべてうまくいきます
どうかあきらめないでください\
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}リーフ･･･ありがとう､
なんだか元気がでてきました
<!-- lit: TODO -->
{wait_press}
**Leif:** {scroll_all}
{font_0}よかった､姉上の悲しそうなお姿は
見ているだけでも辛いのです
‖

姉上には幸せになってほしい
そのためなら､
私はどんな事だっていたします！{wait_press}
<!-- lit: TODO -->

### Talk Shannan-Seliph
<!-- trigger: Talk: Shannan → Seliph -->

#### `ShannanSeliphTalk`

@left Shannan
@right Seliph
**Shannan:** {font_0}セリスは強くなったな
さすがシグルド殿とディアドラ様の子だ
もう私など足下にもおよばない\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}それもシャナンのおかげだよ
‖‖

小さいころに
あなたが剣を教えてくれたから
私はここまで強くなれたんだ‖
<!-- lit: TODO -->

**Shannan:** {font_0}ふっ･･･おまえというヤツは･･･
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}シャナンは少しつかれているようだ
私の力をわけてあげられると
いいのだけど･･･{wait_press}
<!-- lit: TODO -->
**Shannan:** {scroll_all}
{font_0}おいおい､
私まで年寄り扱いするつもりか
これでもまだ若いのだぞ\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}あっ､すまない､そんなつもりでは･･･
<!-- lit: TODO -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}ふふっ､いいさ
そのきもちはありがたく
もらっておこう{wait_press}
<!-- lit: TODO -->

### Talk Coirpre-Altena
<!-- trigger: Talk: Coirpre → Altena -->

#### `CoirpreCharlot_AltenaTalk`

@left Coirpre
@right Altena
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様､おケガはありませんか
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}あら､{child_name Coirpre}
ありがとう､私は大丈夫です
<!-- lit: TODO -->
‖‖

あなたこそ気を付けてね､
無理をしてはダメよ
<!-- lit: TODO -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}あの･･･アルテナ様
<!-- lit: TODO -->
**Altena:** {pause 16}えっ､なあに？
<!-- lit: TODO -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}ボク､アルテナ様に
マジックシールドをかけてあげたい
<!-- lit: TODO -->
**Altena:** {pause 16}私は魔法防御が低いから
心配してくれているのね
<!-- lit: TODO -->
‖‖

でも､あの呪文は危険なのでしょう
いいのよ{child_name Coirpre}‖
<!-- lit: TODO -->

きもちはうれしいけど､
あなたを危険な目にあわせたくありません
<!-- lit: TODO -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様は母のいないボクを
可愛がってくださいました
<!-- lit: TODO -->
‖

<!-- speaker: Coirpre / Charlot -->
お願いです！
ボクにも何かお手伝いさせてください！！\
<!-- lit: TODO -->
**Altena:** {pause 16}{child_name Coirpre}{font_0}･･･わか⅛りました
あなたのきもち､ありがたくいただくわ
<!-- lit: TODO -->
‖‖

でも約束よ､絶対に無理はしないでね
約束を守れると誓える？
<!-- lit: TODO -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}はい！　約束します
絶対に無理はしませんから！
<!-- lit: TODO -->
**Altena:** {pause 16}{font_0}じゃあ､お願いします
よろしくね､{child_name Coirpre}{wait_press}
<!-- lit: TODO -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}はい､わか⅛りました
<!-- lit: TODO -->
‖

<!-- speaker: Coirpre / Charlot -->
･･･偉大なるブラギの神よ
この者に､
大いなる神の力を与えたまへ･･･{wait_press}
<!-- lit: TODO -->

### Talk Febal-Lana
<!-- trigger: Talk: Febal (or Asaello) → Lana (or Muirne) -->

#### `FebalAsaello_LanaMuirneTalk`

@left Febal
@right Lana
<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}おまえ･･･
きゃしゃな体して､大したヤツだな
恐くないのか？\
<!-- lit: TODO -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}恐くないと言えばウソになるわ
でも､とらわれた子供達の事を思うと
じっとしてられないもの{wait_press}
<!-- lit: TODO -->
**Febal:** {scroll_all}
<!-- speaker: Febal / Asaello -->
{font_0}ふーん､子供が好きなのか
<!-- lit: TODO -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}うん､大好きよ
<!-- lit: TODO -->
‖‖

<!-- speaker: Lana / Muirne -->
{child_name Febal}は親を失った子供達を
育てていたのだってね､
立派なことだと思うわ‖
<!-- lit: TODO -->

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}そんなんじゃないよ･･･
{child_name Patty}に言われてしかたなくさ
別に子供が好きなわけじゃない\
<!-- lit: TODO -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}ふふっ､ウソばっか⅛り
わたし見たのよ
<!-- lit: TODO -->
‖‖

<!-- speaker: Lana / Muirne -->
あなたが解放軍に参加して国を出るとき
小さい子供達はみんな､
すがりついて泣いていたわ‖
<!-- lit: TODO -->

<!-- speaker: Lana / Muirne -->
子供達は
あなたを父親のように思っていた
<!-- lit: TODO -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}よ､よせよ･･･
俺は､ただ･･･
俺はもう行くぜ､じゃあな！{pause 48}{scroll}
<!-- lit: TODO -->

{close_box}{unload_portrait}
<!-- speaker: Lana / Muirne -->
**Lana:** {font_0}ふふっ､{child_name Febal}ったら･･･
<!-- lit: TODO -->
{wait_press}

### Talk Lester-Patty
<!-- trigger: Talk: Lester (or Deimne) → Patty (or Daisy) -->

#### `LesterDeimne_PattyDaisyTalk`

@left Lester
@right Patty
<!-- speaker: Lester / Deimne -->
**Lester:** {font_0}よお､{child_name Patty}
あいかわらず元気だな
<!-- lit: TODO -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}あら､{child_name Lester}
大きなお世話だわ
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ほら､また突っかかる
おまえの悪いくせだぜ
<!-- lit: TODO -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そういう{child_name Lester}こそ
あたしをか⅛らかってばか⅛りじゃない
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ､そうだっけ？
<!-- lit: TODO -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そうよ､{child_name Lester}は
あたしを女だとは思ってないんでしょ
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ？
{child_name Patty}って女だったのか？
<!-- lit: TODO -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}！　･･･バカ！！
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ごめんごめん､ジョークだよ
ほら､怒るなって･･･
‖

俺､おまえのこと､気になるか⅛らさ
それでついな･･･すまん
<!-- lit: TODO -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}気になるってどういうことよ！
<!-- lit: TODO -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
鈍いヤツだな！
好きなんだよっ､おまえの事が！！
<!-- lit: TODO -->
{wait_press}

### Talk Nanna-Leif
<!-- trigger: Talk: Nanna → Leif -->

#### `NannaJeanne_LeifTalk`

@left Nanna
@right Leif
<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}リーフ様､ミ⅛レトス地方の街々は
とても豊かなところだときいていたのに
こんなに荒れ果ててしまって･･･\
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}うん･･･帝国の支配が
ここまでひどいとは思わなかった
‖‖

このあたりは
いろいろな品物が集まる商業都市だから､
‖

平和なときなら
きっとにぎやかだったろうな
<!-- lit: TODO -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}ええ､私は子供の頃あこがれていました
ミ⅛レトスの美しい街なみや
そこで売られるめずらしい品物･･･‖

きっとステキだろうなって･･･
<!-- lit: TODO -->
**Leif:** {pause 16}{child_name Nanna}{font_0}･･･この戦いが終わったら､
平和になったら､
二人でもう一度この街に来ようよ{wait_press}
<!-- lit: TODO -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}え･･･？
<!-- lit: TODO -->
**Leif:** {pause 16}父上たちはね､二人でこの街に来て
パールでできたかわいいティアラを
母上に買ってあげられたそうだ{wait_press}
<!-- lit: TODO -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}はい･･･
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}だから､きみにも･･･
<!-- lit: TODO -->
{wait_press}
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}リーフ様･･････
<!-- lit: TODO -->
**Leif:** {pause 16}{font_0}はは､私は何を言ってるのだろう
とにかく今は､
一日も早く帝国を倒さなければね‖‖

{child_name Nanna}､もう少しの辛抱だ
がんばってくれ！
<!-- lit: TODO -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}はい！　リーフ様！！
<!-- lit: TODO -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`

@left Oifey
@right Seliph
**Oifey:** {font_0}セリス様､ミ⅛レトス海峡をわたれば
そこはもうシアルフィ公国です
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}シアルフィ公国･･･父上の祖国か､
オイフェはなつか⅛しいだろう
<!-- lit: TODO -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}ええ､もちろんです
シアルフィには
たくさんの思い出があります‖
<!-- lit: TODO -->

シグルド様やエスリン様のこと
それにノイッシュやアレクなど
若い騎士達ともよく遊びました‖
<!-- lit: TODO -->

みんなやさしい人達ばか⅛りでしたから
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}ふーん･･･
でも私にはわからないな
一度も行ったことがないからね{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
{font_0}そうですね
セリス様はアグストリアで生まれて
シレジアとイザークで成長されました‖
<!-- lit: TODO -->

かんがえてみればグランベルには
一度も足をふみ入れた事がないわけです
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}うん､でもなんだか不思議だな
その私がグランベルの皇子だなんて･･･
なんだかみんなをだましているみたいだ{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
皇子のおきもちはわか⅛ります
しか⅛し力を持たない人々のきもちも
わかってあげるべきです‖
<!-- lit: TODO -->

彼らは長い間､
帝国の圧政にもがき苦しみ
{play_sfx2b $E1}救世主が現れるのを待ち望んでいました\
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}その救世主が私だとでも？
<!-- lit: TODO -->
{wait_press}{play_song $87}\
**Oifey:** {scroll_all}
{font_0}ええ､人々は英雄シグルドの再来を願い
<!-- lit: TODO -->
‖

彼が皇女ディアドラとの間に
もうけたという伝説の子に
そのイメージを重ねているのです\
<!-- lit: TODO -->
**Seliph:** {pause 16}伝説の子か･･･
私は人々の熱狂がときどき恐くなる
まるで神を見るような目で私を見る･･･{wait_press}
<!-- lit: TODO -->
**Oifey:** {scroll_all}
帝国の支配が
それだけ過酷だったと言うことです
<!-- lit: TODO -->
‖

たとえばこのミ⅛レトスでも､
幼い子供達は親から引き離され
逆らう者は皆殺しの目にあっている‖
<!-- lit: TODO -->

これは悪魔の仕業です
人間のすることではありません
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}オイフェもアルヴィス皇帝が
暗黒神⅛ロプトウスだと思っているのか
<!-- lit: TODO -->
{wait_press}
**Oifey:** {scroll_all}
人々はそう思っているようですが､
私はちがいます
<!-- lit: TODO -->
**Seliph:** {pause 16}{font_0}では､マンフロイがロプトウスと？
<!-- lit: TODO -->
{wait_press}
**Oifey:** {scroll_all}
皇子･･･とにかく急がねばなりません
暗黒神は確実に目覚めつつあります
<!-- lit: TODO -->
‖

人々が聖戦士として皇子をたたえるなら
皇子はそのさけびに応えねばなりません
<!-- lit: TODO -->
{wait_press}

### Talk Seliph-Fee
<!-- trigger: Talk: Seliph → Fee -->

#### `SeliphFeeTalk`

@left Seliph
@right Fee
**Seliph:** {font_0}フィー､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- direction: OldLewyn enters on left. -->
<!-- speaker: Lewyn -->
{font_0}フィー､おまえも強情なヤツだな
そんなところはフュリーにそっくりだ
<!-- lit: TODO -->
**Fee:** {pause 16}{font_0}！　････
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}そう怒るな､
おまえを無視していたのは悪かった
あやまるよ\
<!-- lit: TODO -->
**Fee:** {pause 16}{font_0}お父さまは､ひどすぎます！！
リボーのお城で初めてお父さまを見た時
わたしは自分の目をうたがいました‖‖
<!-- lit: TODO -->

うれしくて･･･
涙が出てきて止まりませんでした･･･
<!-- lit: TODO -->
‖

それなのにお父さまは､
何ひとつ声をかけてくださらなかった
<!-- lit: TODO -->
‖

わたしがどんなにさみしかったか
お父さまにわか⅛りますか！
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}それでおまえも
気付かないふりをしていたのか
<!-- lit: TODO -->
**Fee:** {pause 16}{font_0}わたしは決めたの
お父さまから話してくださるまで
絶対にがまんしようって･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ふっ･･･困ったヤツだ･･･
<!-- lit: TODO -->
**Fee:** {pause 16}{font_0}まあ！　･･･そんな事を言うのなら
もう口をきいてあげないわ！！
<!-- lit: TODO -->
‖‖

お父さまがそんな人だから
フュリーおかあさまは･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}フィー､
フュリーの事は悪かったと思っている
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
だがな､それは俺達夫婦の問題だ
おまえたちが口を出すことではない！
<!-- lit: TODO -->
**Fee:** {pause 16}{font_0}お父さま！！
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
今はこの戦いに
勝ち抜くことだけをかんがえろ
わかったな､フィー！{wait_press}
<!-- lit: TODO -->

### Talk Seliph-Lene
<!-- trigger: Talk: Seliph → Lene -->

#### `SeliphLeneTalk`

@left Seliph
@right Lene
**Seliph:** {font_0}リーン､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: TODO -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}リーン､あまりむちゃはするなよ
美しい顔にキズでもつけたら
男どもが嘆くからな\
<!-- lit: TODO -->
**Lene:** {pause 16}{font_0}ねっ､レヴィンさん
あたしの母さんのこと､
ごぞんじありませんか？{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん？
なぜ私がおまえの母親を知っていると？
<!-- lit: TODO -->
**Lene:** {pause 16}{font_0}だってレヴィンさんは
何でもごぞんじだから
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
母親のことが知りたいのか？
<!-- lit: TODO -->
**Lene:** {pause 16}{font_0}はい！　それに父さんのことも
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}リーン､おまえはおまえだ
両親のことなど気にするな
ただ､一つだけ教えてやろう‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
おまえの両親は本気で愛し合い
おまえという子をもうけた
その事にいつわりはない‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
悲しい別れはあったが
今もおまえを見守っている
<!-- lit: TODO -->
**Lene:** {pause 16}{font_0}あたし･･･
幼いころから､いつも誰かに
見守られているような気がしていた‖‖
<!-- lit: TODO -->

あれはやはり､父さんだったの？
でも生きているのなら､
どうして姿を見せてくれないの！‖
<!-- lit: TODO -->

あたしはずっと待っているのに､
さみしくてたまらないのに･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}リーン･･･
<!-- lit: TODO -->
{wait_press}

### Talk Seliph-Tine
<!-- trigger: Talk: Seliph → Tine -->

#### `SeliphTineTalk`

@left Seliph
@right Tine
**Seliph:** {font_0}ティニー､
レヴィンがきみに話があるそうだ
<!-- lit: TODO -->
‖

私は向こうに行ってるから
ゆっくり話すといい
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}ティニー､
ヒルダはおまえの伯母だったな
戦いは辛いか？\
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}いえ､ヒルダ様は
とても恐ろしい方でしたから･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}しいたげられたのか？
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}はい､何度も口汚くののしられて､
叩かれました
わたしの母さまを裏切り者だと言って･･･{wait_press}
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ティニーの母親はティルテュだったな･･･
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}はい､バーハラの戦いのあと
アーサー兄様と共にシレジアに逃れて
そこでわたしを生みました‖‖
<!-- lit: TODO -->

父上は亡くなられたそうです･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}そうか･･･そのあとアルスター王国に？
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}はい､ブルーム王の部下が
シレジアにやってきて
わたし達をむりやり連れ去ったのです‖‖
<!-- lit: TODO -->

そこで母さまは亡くなりました･･･
<!-- lit: TODO -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ずいぶんと辛い目にあったのだろうな･･･
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}はい･･･
ヒルダは母さまを目のかたきにして･･･
<!-- lit: TODO -->
‖‖

母さまはわたしのために
たえておられたけど
涙のかわく日はなかったと思います･･･‖
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ふぅ･･･そうか･･･
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}レヴィン様？　･･･どうかされましたか？
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん･･･どうしてだ？
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}だって､レヴィン様の目に･･･
<!-- lit: TODO -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}あ､ああ･･･これか･･･
これは汗だ､気にするな･･･
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- trigger: Rescue: civilians 1-6; Visit: villages -->

### Rescue 1
<!-- trigger: Rescue: civilians 1–6 -->

#### `CivilianRescued1`

@right CivilianSmallBoy
{font_0}えっ､解放軍？
うわぁ､来てくれたんだね！
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued2`

@right CivilianSmallBoy
{font_0}あっ解放軍だ！　うわぁ､かっこいい！！
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued3`

@right CivilianSmallBoy
{font_0}え？　あなたが聖戦士？
ホント？　ふーん･･･
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued4`

@right CivilianSmallGirl
{font_0}あっ､聖戦士さまぁ･･･
あ～ん､恐かったよ～
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued5`

@right CivilianSmallGirl
{font_0}あなたが解放軍なの？
へぇ～､すてきね･･･
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescued6`

@right CivilianSmallGirl
{font_0}たすけてくれてありがとう
<!-- lit: TODO -->
{wait_press}

### Village 1
<!-- trigger: Visit: villages 1–5 -->

#### `Village1`

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}ああ､聖戦士様！　
どうか私たちの子供をお助け下さい！！
<!-- lit: TODO -->
‖

<!-- speaker: Woman -->
子供達が､いけにえに･･･
暗黒神のいけにえにされてしまいます！
<!-- lit: TODO -->
{wait_press}

#### `Village2`

@right Civilian2
<!-- speaker: Villager -->
{font_0}クロノスのヒルダ王妃は恐ろしい女だ
<!-- lit: TODO -->
‖

<!-- speaker: Villager -->
暗黒司祭と手を組んで､
子どもたちをむりやり奪い､
泣きさけぶ母親を平気で殺す‖
<!-- lit: TODO -->

<!-- speaker: Villager -->
奴は人間ではない
まるで悪魔のような女だ･･･
<!-- lit: TODO -->
{wait_press}

#### `Village3`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}かつてロプト帝国と十二聖戦士の戦いは
十五年のながきにわたり､
‖

この大陸のすべてを巻き込んで
くり広げられた
‖

そして最後に聖者ヘイムによって
暗黒神の化身､皇帝ガレ十七世が倒され
ようやく光が戻ったのじゃ‖

だが･･･暗黒神は再びよみがえった
聖戦士よ､どうか我らを守りたまえ･･･
<!-- lit: TODO -->
{wait_press}

#### `Village4`

@right CivilianYoungWoman
{font_0}ユリウス皇子は恐ろしい方です
‖

あの目を見ると
まるで､すい寄せられるように
自分を失ってしまうのです‖

私の友達にも､ユリウス様をしたって
バーハラに行った子がたくさんいます
でも､みんな行方不明になって･･･{wait_press}
<!-- lit: TODO -->

#### `Village5`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ユリウス皇子を倒すなど､
今のおまえたちには絶対に不可能じゃ
‖

可哀想だが､
時には犠牲も必要なのじゃよ･･･　
<!-- lit: TODO -->
{wait_press}

### Village (Magic Ring)
<!-- trigger: Visit: the Magic Ring village -->

#### `VillageMagicRing`

@right Civilian2
<!-- speaker: Villager -->
{font_0}いけにえの儀式が始まったのは
最近のことです
‖

それまではアルヴィス皇帝が
許されなかったときいていますが､
いったいどうされたのでしょう‖

お願いです､
このマジックリングを差し上げますから
どうか子供達をお救い下さい！{wait_press}
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Arvis
<!-- trigger: Combat: anyone vs Arvis; once (not after Seliph's own pre-fight scene) -->

#### `ArvisBattleQuote`

@right OldArvis
{font_0}ふっ､哀れなものどもよ
わが地獄の炎に灼かれるのだ！
<!-- lit: TODO -->
{wait_press}

### Battle Hilda
<!-- trigger: Combat: anyone vs Hilda; once (not after Tine's, Linda's or Seliph's own scene) -->

#### `HildaBattleQuote`

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}わが父､わが夫､
わが息子のうらみ
･･･思い知れ！！{wait_press}
<!-- lit: TODO -->

### Battle Morrigan
<!-- trigger: Combat: anyone vs Morrigan; once -->

#### `MorriganBattleQuote`

@right DialogueMorrigan
{font_0}わが暗黒魔法の恐ろしさ
とくと思い知れ！
<!-- lit: TODO -->
{wait_press}

### Battle Julius
<!-- trigger: Combat: anyone vs Julius; once -->

#### `JuliusBattleQuote`

@right Julius
{font_0}フフフ･･･イシュタルよ､
私の勝ちだな
<!-- lit: TODO -->
{wait_press}

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`

@right Ishtar
{font_0}ユリウスさま､
わたしの勝ちのようですね
<!-- lit: TODO -->
{wait_press}

### Battle Seliph-Arvis
<!-- trigger: Combat: Seliph vs Arvis -->

#### `SeliphArvisBattleQuote`

@left Seliph
@right OldArvis
**Seliph:** {font_0}アルヴィス皇帝！　
あなたはなぜ私の父を･･･
<!-- lit: TODO -->
<!-- speaker: Arvis -->
**OldArvis:** {pause 16}セリスか･･･よく来たな
その勇気はほめてやろう
<!-- lit: TODO -->
‖‖

<!-- speaker: Arvis -->
だが､おまえも
わが炎に灼かれる運命にある
親子ともども哀れなものよ･･･{wait_press}
<!-- lit: TODO -->

### Battle Riddell
<!-- trigger: Combat: anyone vs Riddell; once -->

#### `RiddellBattleQuote`

@right DialogueRiddell
久々にまともな戦ができそうだ
礼を言うぞ
<!-- lit: TODO -->
{wait_press}

### Battle Tine-Hilda
<!-- trigger: Combat: Tine (or Linda) vs Hilda, before the fight; once -->

#### `TineLinda_HildaBattleQuote`

@left HildaCh10
@right Tine
<!-- speaker: Hilda -->
**HildaCh10:** {font_0}ほほほ､これは{child_name Tine}じゃないか
やっぱりあの女の娘だねぇ
恩知らずなところはそっくりだ\
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}ヒルダ･･･あなたのためにお母さまは！
<!-- lit: TODO -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}ああ､あの女はめざわりだったからね
いじめて､いじめて､いじめぬいてやった
ほほほ､あの頃は楽しかったねえ･･･\
<!-- lit: TODO -->
**Tine:** {pause 16}{font_0}！　･･･許せない･･･
<!-- lit: TODO -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}一人前の口をきくんじゃないよ！
おまえのような小娘に何ができる
<!-- lit: TODO -->
‖

<!-- speaker: Hilda -->
おまえもあの女と同じように
このあたしが地獄に送ってやるよ！！
<!-- lit: TODO -->
{wait_press}

### Battle Seliph-Hilda
<!-- trigger: Combat: Seliph vs Hilda; once -->

#### `SeliphHildaBattleQuote`

@right HildaCh10
<!-- speaker: Hilda -->
{font_0}おまえはセリスだね！
<!-- lit: TODO -->
‖

<!-- speaker: Hilda -->
くっ･･･おまえのために
ブルームやイシュトーは･･･
許さないよ！！{wait_press}
<!-- lit: TODO -->

### Battle Zagan
<!-- trigger: Combat: anyone vs Zagan; once -->

#### `ZaganBattleQuote`

@right Zagan
{font_0}ふふふ･･･
おのれの不幸を呪うのだな･･･
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Arvis
<!-- trigger: Defeated: Arvis -->

#### `DeathQuote/Gen2EnemyNPC/ArvisCh10`

@right OldArvis
<!-- speaker: Arvis -->
{font_0}･･･ディアドラ･･･ユリア･･･
<!-- lit: TODO -->
{pause 200}\

### Death Hilda
<!-- trigger: Defeated: Hilda -->

#### `DeathQuote/Gen2EnemyNPC/HildaCh10`

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}くうっ･･･なんてことだい･･･
ここはひとまず退却するか･･･
<!-- lit: TODO -->
{pause 200}\

### Death Ishtar
<!-- trigger: Defeated: Ishtar -->

#### `DeathQuote/Gen2EnemyNPC/IshtarCh10`

@right Ishtar
{font_0}え？　なぜ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Julius
<!-- trigger: Defeated: Julius -->

#### `DeathQuote/Gen2EnemyNPC/JuliusCh10`

@right Julius
遊びは終わりだ､帰るぞ
<!-- lit: TODO -->
{pause 200}\

### Death Morrigan
<!-- trigger: Defeated: Morrigan -->

#### `DeathQuote/Gen2EnemyNPC/Morrigan`

@right DialogueMorrigan
{font_0}マンフロイ大司教･･･
お許しを･･･
<!-- lit: TODO -->
{pause 200}\

### Death Riddell
<!-- trigger: Defeated: Riddell -->

#### `DeathQuote/Gen2EnemyNPC/Riddell`

@right DialogueRiddell
{font_0}ふっ･･･これも天命か･･･
<!-- lit: TODO -->
{pause 200}\

### Death Zagan
<!-- trigger: Defeated: Zagan -->

#### `DeathQuote/Gen2EnemyNPC/Zagan`

@right Zagan
{font_0}マンフロイ大司教､
お許しあれ･･･
<!-- lit: TODO -->
{pause 200}\
