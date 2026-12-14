# Chapter 10

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans southeast to Thracia. -->
<!-- direction: Seliph's portrait fades in and a marker travels from Thracia to Peruluke. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot3, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot3, [112, 48]}{font_0}トラキア城を制圧したセリスは
{pause 10}{wmm [76, 107], WMM_Slot6, WMM_ThraciaToPeruluke}{pause 30}{font_0}一路､グランベルを目指して進軍した｡{pause 60}{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot3}{pause 20}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Seliph, who had overcome Thracia Castle, marched on in a single stretch, aiming for Grannvale. -->

<!-- direction: The camera pans west; **the Miletos region lights up**. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Miletos}帝国の南､ミ⅛レトス地方に到着した
セリスたちが見たものは､‖

かつて､貿易で巨大な富を築き
あらゆる勢力から自由だった都市群が､‖

{wm_clear_highlight}帝国と暗黒教団の支配によって
死に絶えようとする姿だった｡‖
<!-- lit: What Seliph and his companions, on arriving in the Miletos region in the south of the Empire, saw was
‖ the sight of a cluster of cities that had once built enormous wealth through trade and been free of every power,
‖ about to die out under the rule of the Empire and the dark cult. -->

<!-- direction: The portraits of Hilda, Manfroy and Morrigan fade in as each is named. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot1, [160, 96]}{font_0}クロノス城のヒルダ女王は､
‖

その狂気とも思える残虐さで
多くの市民を死に追いやり､‖
<!-- lit: Ruling Queen Hilda of Kronos Castle,
‖ with a cruelty that could even be thought madness, drove many citizens to their deaths, -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueManfroy}{wm_fade_in_portrait WM_PortraitSlot2, [96, 48]}{font_0}ミ⅛レトス城のマンフロイ大司教は､
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMorrigan}{wm_fade_in_portrait WM_PortraitSlot3, [32, 80]}{font_0}ラドス城のモリガン司教に命じて‖

容赦のない子供狩りを行っていた｡
<!-- lit: Hierophant Manfroy of Miletos Castle, ordering Bishop Morrigan of Rhodos Castle,
‖ was carrying out a merciless child hunt. -->
‖

富も､自由も､希望も､命さえも､
人々の手から失われていった｡‖
<!-- lit: Wealth, freedom, hope, even life were lost from the people's hands. -->

暗黒教団の儀式のいけにえとして
次々と殺されていく人々を､‖

セリスは見過ごすことなどできなかった｡
<!-- lit: The people being killed one after another as ritual sacrifices for the dark cult's rites,
‖ Seliph could not simply overlook. -->
‖

激しい戦いの末に帝国軍を追い払い
<!-- direction: Peruluke is marked and Seliph's portrait fades in; all four portraits fade out at the end. -->
{wmm [182, 84], WMM_Slot6, WMM_Peruluke}{pause 2}{wm_load_portrait WM_PortraitSlot4, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot4, [160, 24]}自由都市ペルルークを救った解放軍を､‖

市民達は歓呼をもって迎えた｡
<!-- lit: After a fierce struggle he drove off the imperial army, and the Liberation Army that had saved the free city of Peruluke,
‖ the citizens welcomed with cheers. -->
‖

失われつつあったミ⅛レトスの希望は､
解放軍の到来によって‖

ようやく､
息をふきかえそうとしていたのである｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Miletos's hope, which had been being lost, through the arrival of the Liberation Army
‖ was at last about to draw breath again. -->

{pause 32}\

## The Opening: Kronos, Rhodos and Peruluke
<!-- act: Kronos and Rhodos -->
<!-- trigger: Chapter start -->
<!-- setting: INT. CHRONOS CASTLE — HALLWAY -->
<!-- direction: The camera then crosses to Rhodos (castle name shown), the screen fades out, Riddell's and Morrigan's group arrive and plays over the hallway. -->

### Kronos: Julius, Ishtar and Hilda
#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}イシュタル､計画は進んでいるか？
<!-- lit: Ishtar, is the plan progressing? -->
**Ishtar:** {pause 16}はっ､着々と･･･
<!-- lit: Yes, sir! Steadily… -->
{wait_press}
**Julius:** {scroll_all}
ふっ･･･暗黒神へのいけにえか
住民どもは恐れているだろうな
<!-- lit: [wry] …A ritual sacrifice to the dark god, is it? The inhabitants {contempt} must be afraid, I suppose. -->
**Ishtar:** {pause 16}自分の子供が火に焼かれると知って
嘆かぬ親はおりませぬ
特に母親の悲しみは･･･{wait_press}
<!-- lit: [POL] Knowing that their own child is to be burned in fire, there is no parent who would not lament. The mother's sorrow in particular… -->
**Julius:** {scroll_all}
ふふっ･･･それでいい
奴らに絶望を与えよ
‖

生きる希望を失った人間は
人形のようにおとなしくなる
ロプト帝国の奴隷にちょうど良い\
<!-- lit: [amused] …That is fine. Give them {contempt} despair.
‖ A human who has lost the hope to live becomes docile like a doll. Just right for a slave of the Loptyr Empire. -->
**Ishtar:** {pause 16}それで集めた子供はどういたします？
すでにこの城に
入りきらないほどの数になっております{wait_press}
<!-- lit: [POL] And the children collected that way, what will you do with them [HON]? Already they have become a number that will not fit entirely into this castle. -->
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
<!-- lit: Each time, send them to Belhalla, the imperial capital. The children I will educate under me.
‖ Whether friends or brothers, I will make them hate one another and kill one another.
‖ Only those who survive will become the Empire's new subjects of the domain, as Loptous's faithful servants. -->
**Ishtar:** {pause 16}しか⅛しユリウス様
アルヴィス皇帝はいかがいたします？
‖‖

皇帝は子供狩りだけは
なにがあっても許さぬと･･･
<!-- lit: [POL] But, Julius-sama, Emperor Arvis, what will you do [HON]?
‖ The emperor, the child hunt alone, whatever happens, he will not permit, he said… -->
‖

**Julius:** 父上？
ふふふ･･･心配はいらぬ
私にまかせておけ･･･‖
<!-- lit: Father {-ue}? [smug] …There is no need to worry. Leave it to me… -->

{close_box}{unload_portrait}
**Ishtar:** ユリウス様･･･
<!-- lit: Julius-sama… -->
‖

{pause 16}\
@left DialogueHildaChFinal
<!-- speaker: Hilda -->
イシュタル､ユリウス殿下は？
<!-- lit: Ishtar, and His Highness Julius? -->
**Ishtar:** {pause 16}あ､母上･･･
皇子はバーハラにお帰りになりました
<!-- lit: [POL] Ah, Mother {-ue}… The imperial prince has returned [HON] to Belhalla. -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- speaker: Hilda -->
そうか･･･しか⅛しどうなのかねぇ
殿下はおまえをお好きなようだが
お妃にして下さるのかね\
<!-- lit: [CAS] I see… But how is it, I wonder. His Highness seems to like [HON] you {direct}, but will he make you his consort [HON]? -->
**Ishtar:** {pause 16}それは･･･
<!-- lit: That… -->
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
<!-- lit: [CAS] Get a grip.
‖ Our house of Frisia is a distinguished house of Grannvale. Besides, I too am from Velthomer, the same as the emperor's house.
‖ As a partner for His Highness, there is no one more fitting than you {direct}. -->
**Ishtar:** {pause 16}はい･･･
<!-- lit: Yes… -->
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
<!-- lit: [CAS] Anyway, Ishtar, my husband Bloom and my son Ishtore both were struck down by the rebel army,
‖ and Ulster's domain was taken by the enemy. Seliph, together with his father, is the hated enemy to be avenged of our House Frisia.
‖ I, in this Kronos Castle, will meet and strike the rebel army, but
‖ you {direct}, go back to Miletos and make the arrangements to send the collected children to the imperial capital. -->
**Ishtar:** {pause 16}はい､母上･･･
<!-- lit: [POL] Yes, Mother {-ue}… -->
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
<!-- lit: [POL] Hilda-sama, the mages' placement is finished.
‖ However, in the confusion some of the children seem to have fled outside the castle. What shall we do [HON]? -->

<!-- speaker: Hilda -->
**HildaChFinal:** なんだって！？
おろかなことを･･･ふん､まあいいさ
見せしめに､みんな殺すんだよ‖

ラドス城のリデール将軍に
逃げた子供の処刑をお命じ
<!-- lit: [CAS] What?! A foolish thing to do… [scornful] Well, that's fine. As a warning example, kill them all.
‖ To General Riddell of Rhodos Castle, order the execution of the children who fled. -->
{wait_press}

### Kronos: The Children Who Fled
#### `Opening2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left CivilianSmallGirl
@right CivilianSmallBoy
<!-- speaker: Girl -->
**CivilianSmallGirl:** {font_0}ねえ､どこに逃げればいいの？
<!-- lit: Hey, where should we flee to? {feminine} -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}そんなのわかんないよ
<!-- lit: [CAS] I don't know such a thing. -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
でも､それじゃわたしたち･･･
<!-- lit: But, in that case we… -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}泣くなよ･･･大丈夫だよ
聖戦士さまが､ぼくたちを助けてくれる
そう信じるんだよ{wait_press}
<!-- lit: Don't cry… It's all right. The holy warrior-sama will help us. Believe that. -->
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
うん･･･そうよね､聖戦士さま･･･
きっと､きてくれるよね･･･きっと･･･
<!-- lit: Yeah… that's right, isn't it, holy warrior-sama… Surely he will come for us, won't he… surely… -->
{wait_press}

### Rhodos: Riddell Receives the Order
#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMorrigan
@right DialogueRiddell
**Morrigan:** {font_0}リデール将軍
クロノスのヒルダ様から出撃のご命令だ
<!-- lit: General Riddell. From Hilda-sama of Kronos, an order [HON] to sortie. -->
**Riddell:** {pause 16}そうか､それはありがたいな
こんな仕事は
われら武人のやることではない‖‖

子供狩りは､もうあきあきだ
後はきさまらの好きにしろ
<!-- lit: I see, that is welcome. This kind of work is not what we men of war do.
‖ The child hunt, I am already sick of it. After this, do as you {contempt} lot please. -->
‖

**Morrigan:** それは残念だったな
今度の仕事は逃げた子供の処刑らしいぞ
<!-- lit: That was unfortunate. This time's job seems to be the execution of the children who fled. -->
**Riddell:** {pause 16}な､なんだと･･･
<!-- lit: Wh-what did you say… -->
{wait_press}
**Morrigan:** {scroll_all}
おまえも帝国の軍人なら
命令には従うしかあるまい
‖

それとも､アルヴィス皇帝を
裏切るつもりか
<!-- lit: If you {direct} too are a military man of the Empire, there will be nothing but to obey orders [ARC].
‖ Or else, do you intend to betray Emperor Arvis? -->
**Riddell:** {pause 16}･･･いや･･･それはできない
アルヴィス陛下だけは裏切れぬ･･･
わかった･･･やむをえぬ･･･‖‖
<!-- lit: …No… that I cannot do. His Majesty Arvis alone, I cannot betray [ARC]… Understood… it cannot be helped [ARC]… -->

{close_box}{unload_portrait}
**Morrigan:** ふっ･･･軍人とはおろかなものよ
<!-- lit: [wry] …Military men are foolish things. -->
{wait_press}

### Peruluke: Manfroy Takes Julia
#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left PortraitDialogueManfroy
@right Julia
**Manfroy:** {font_0}ユリア皇女､さがしたぞ･･･
<!-- lit: Imperial Princess Julia, I searched for you… -->
**Julia:** {pause 16}え？　あなたは誰･･･？
<!-- lit: Eh? Who are you {neutral}…? -->
{wait_press}
**Manfroy:** {scroll_all}
くくく･･･
ショックで記憶までなくしたようだな
まあいい､わしとともに来い\
<!-- lit: [sinister] …It seems you even lost your memory from the shock. Well, no matter; come with me [ARC]. -->
**Julia:** {pause 16}いやです､はなして下さい！
<!-- lit: [POL] I don't want that! Please let go! -->
{wait_press}
**Manfroy:** {scroll_all}
ふふふ･･･わしにあらがうことは
むだじゃ､あきらめよ
<!-- lit: [ARC] [smug] …Resisting me is futile; give up. -->
**Julia:** {pause 16}ああ･･･たすけて･･･セリス様･･･
<!-- lit: Ah… help… Seliph-sama… -->
{wait_press}{play_sfx2b $E2}\

### Peruluke: Lewyn and Seliph
#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､クロノスから
子供たちが逃げ出したようだ
このままでは殺されてしまうぞ\
<!-- lit: Seliph, from Kronos, the children seem to have run away. At this rate they will end up being killed. -->
**Seliph:** {pause 16}子供たちが！？
わかった､すぐに出撃しよう
一人でも多く助けるんだ{wait_press}
<!-- lit: The children?! Understood, let us sortie at once. Let us save even one more. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
だがセリス
ユリアの姿が見えないのだ
さっきから探しているのだが･･･\
<!-- lit: But, Seliph, Julia's figure cannot be seen. I have been looking since a little while ago, but… -->
**Seliph:** {pause 16}ユリアがいない？　どうしてなんだ！！
まさか･･･
<!-- lit: Julia isn't here? Why is that?! Surely not… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ
敵にとらわれたとしか
かんがえられない‖

奴等がなぜユリアをねらうのかは
わからないがな･･･
<!-- lit: That's right. I can think of nothing but that she was captured by the enemy.
‖ Why they {contempt} are targeting Julia, I do not know, though… -->
**Seliph:** {pause 16}くっ･･･ユリア
待っていてくれ､必ず助けに行く！
<!-- lit: [gritted] …Julia. Keep waiting; I will surely go to save you! -->
{wait_press}

## Riddell's Leisurely Charge
<!-- trigger: Any turn, Rhodos phase, when Riddell's group acts; once -->

#### `RiddellLeisurelyCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right DialogueRiddell
{font_0}まあ､急ぐ必要はあるまい
全軍､ゆるりと進撃せよ･･･
<!-- lit: Well, there is no need to hurry, surely [ARC]. Entire army, advance at leisure… -->
{wait_press}

## The Game of Julius and Ishtar
<!-- trigger: Julius or Ishtar defeats a unit (the first ends the contest); or Ishtar is defeated before either has -->

#### `JuliusKilledUnit`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Julius
@right Ishtar
<!-- direction: Julius on the left, Ishtar on the right. -->
**Julius:** {font_0}ふっ､イシュタル､わたしの勝ちだな
<!-- lit: [wry] Ishtar, it is my win. -->
**Ishtar:** {pause 16}さすがユリウスさま､お見事です
<!-- lit: [POL] As expected of Julius-sama, splendid. -->
{wait_press}

#### `IshtarKilledUnit`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Ishtar
@right Julius
<!-- direction: Ishtar on the left, Julius on the right. -->
**Ishtar:** {font_0}ふふっ､ユリウスさま､
わたしの勝ちですね
<!-- lit: [POL] [amused] Julius-sama, it is my win, isn't it. -->
**Julius:** {pause 16}ふっ･･･イシュタルめ､なかなかやる
<!-- lit: [wry] …That Ishtar {belittling}, she does rather well. -->
{wait_press}

#### `IshtarDied`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}おまえの負けだな､さあ､帰るぞ！
<!-- lit: It is your {direct} loss. Now, we are going home! -->
{wait_press}

## Kronos Seized
<!-- trigger: Seize: Kronos -->

#### `KronosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､捕らえられていた子供達は？
<!-- lit: Lewyn, the children who had been taken captive? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}すでにミ⅛レトスへ送られたようだ
セリス､ミ⅛レトスの解放を急ごう
子供達が危ない{wait_press}
<!-- lit: They seem to have already been sent to Miletos. Seliph, let us hurry Miletos's liberation. The children are in danger. -->

#### `KronosSeizedBeforeRhodos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10KronosSeized}{scroll_all}

<!-- speaker: Lewyn -->
{font_0}ただ⅛し､
ミ⅛レトスへ通じる城門を開けるには
ラドスの城を制圧しなければならないぞ‖
<!-- lit: However, to open the castle gate that leads to Miletos, Rhodos's castle must be overcome. -->

<!-- speaker: Seliph -->
{left}わかった
次の目標はラドス城の制圧だな
<!-- lit: Understood. The next objective is the overcoming of Rhodos Castle, isn't it. -->
{wait_press}

## Rhodos Seized
<!-- trigger: Seize: Rhodos -->

#### `RhodosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}･･･まるでゴーストタウンのようだ
<!-- lit: …It is just like a ghost town {loanword}. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}モリガン配下の魔道士が
抵抗した市民を虐殺したのだ･･･
<!-- lit: Morrigan's underling mages massacred the citizens who resisted… -->
{wait_press}
**Seliph:** {scroll_all}
なんということだ･･･
ひどい･･･ひどすぎる！
<!-- lit: What a thing… Terrible… too terrible! -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}セリス､
われらが戦わねばならない理由が
わかっただろう‖‖

帝国の支配では
善良な人々は生きてはいけない
これが､ロプト帝国のやり方なんだ･･･{wait_press}
<!-- lit: Seliph, the reason we must fight, you have understood it by now, I suppose.
‖ Under the Empire's rule, good people cannot live. This is the way of the Loptyr Empire… -->

#### `RhodosSeizedAfterKronos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10RhodosSeized}{scroll}

<!-- speaker: Lewyn -->
{font_0}ミ⅛レトスへ通じる城門も
間もなく開くだろう
どうする､セリス？‖
<!-- lit: The gate that leads to Miletos too will open before long, I expect. What will you do, Seliph? -->

<!-- speaker: Seliph -->
{left}もちろんミ⅛レトスへ進撃する
子供達が心配だし､
<!-- lit: Of course we advance on Miletos. The children are a worry, and -->
それにユリアのことも････\
<!-- lit: Besides, about Julia too…. -->

<!-- speaker: Lewyn -->
{right}{pause 16}そして､その次はグランベルだ！
<!-- lit: And then, next after that is Grannvale! -->
{wait_press}

## Miletos: Arvis, Julius, Manfroy
<!-- act: Miletos -->
<!-- trigger: Any turn, Miletos phase, after Kronos and Rhodos are seized; once -->
<!-- setting: INT. MILETOS CASTLE — HALLWAY -->
<!-- direction: The rest of the units walk in from with Miletos's castle unit. -->

### Arvis and Ishtar; Julius Overrules
#### `MiletosSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right Ishtar
<!-- speaker: Arvis -->
**OldArvis:** {font_0}イシュタル､
久しぶりだな､元気か？
<!-- lit: Ishtar, it has been a while, hasn't it. Are you well? -->
**Ishtar:** {pause 16}あっ､皇帝陛下！
どうしてこちらへ？
<!-- lit: Ah, His Majesty the Emperor! Why, here? -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
イシュタル､
この城に集めた子供達を解放しろ
この仕事はおまえとて本意ではあるまい\
<!-- lit: Ishtar, release the children gathered in this castle. This work, even for you {direct}, would not be your true intent [ARC]. -->
**Ishtar:** {pause 16}しか⅛し､ユリウス殿下のご命令が･･･
<!-- lit: But, His Highness Julius's order [HON]… -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリウスには私から言ってきかす
心配するな
<!-- lit: To Julius, I myself will talk and make him listen. Do not worry. -->
**Ishtar:** {pause 16}しか⅛し･･･
<!-- lit: But… -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
これは命令だ､イシュタル
それともおまえは皇帝である私の命令が
きけないとでも言うのか！\
<!-- lit: This is an order, Ishtar. Or are you {direct} even saying that you cannot heed the order of me, who am the emperor?! -->
**Ishtar:** {pause 16}いえ･･･そんな訳では･･･
<!-- lit: No… it is not a case like that… -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Julius
父上､勝手なことをされては困ります
イシュタルは私の部下なのですよ
<!-- lit: [POL] Father {-ue}, if you do arbitrary things [HON], I am put out. Ishtar is my subordinate, you see. -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリウス！　きさま･･･
<!-- lit: Julius! You {contempt}… -->
**Julius:** {pause 16}父上はまだお分か⅛りにならぬようだ
････もうお年だから､
そろそろ引退なされてはいかがです？‖‖

それともまだ私を追放しようとでも
思っておられるのですか？
<!-- lit: Father {-ue} still seems not to understand [HON] [ARC]. …Because you are already of an age, [POL] how about retiring [HON] soon?
‖ Or are you [HON] still thinking, even, of trying to banish me? -->
‖

<!-- speaker: Arvis -->
**OldArvis:** いや･･･お前に逆らってもムダなことは
わかっている
もう､なにも言わぬ･･･\
<!-- lit: No… that it is futile {emphatic} even to defy you {direct}, I know. Now, I will say nothing more [ARC]… -->
**Julius:** {pause 16}ならばこんなところで
うろうろしていないで
自分の城へ戻られよ‖‖

父上にはシアルフィ城の守備という
大事な仕事があるはずだ！
<!-- lit: In that case, without loitering about in a place like this, return [HON] to your own castle.
‖ For Father {-ue}, there should be the important work of the defense of Chalphy Castle! -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ああ･･････
<!-- lit: Ah… -->
‖

{play_sfx2b $E0}{close_box}{unload_portrait}{pause 32}{play_song $7A}\
@left PortraitDialogueManfroy

### Julius and Manfroy
<!-- direction: Manfory's portrait loads on the left. -->
ククク･･･皇帝とは名ばか⅛り･･･
アルヴィス陛下も哀れなものですな
<!-- lit: [POL] [sinister] …As for emperor, a name only… His Majesty Arvis too is a pitiable thing, is he not. -->
**Julius:** {pause 16}マンフロイか
ユリアの様子はどうだ
記憶は取り戻したのか？{wait_press}
<!-- lit: Manfroy, is it. How is Julia's condition? Has she regained her memory? -->
**Manfroy:** {scroll_all}
シアルフィ城にとらえておりますが
ユリアはすべて思い出したようです
‖

幼いとき､
双子の兄である殿下によって殺されかけ､
‖

そして母親の術によって
城外へとばされたことも･･･
<!-- lit: [POL] I am holding her captive [HON] in Chalphy Castle, but Julia seems to have remembered everything.
‖ That when she was young she was nearly killed by His Highness, her twin elder brother,
‖ and that she was sent flying outside the castle by her mother's art, too… -->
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
<!-- lit: That's right, Deirdre I disposed of. Knowing she would be killed by her own son, that woman docilely obeyed her fate.
‖ But wringing out her last strength, only her daughter she let escape.
‖ Julia has inherited from Deirdre the power of the god Naga.
‖ She must be killed. …Before it is too late. -->
‖

**Manfroy:** しか⅛し､ナーガの聖書は
バーハラに封印されているはず
‖

ユリアにナーガ神が宿るとは
思えませぬが･･･
<!-- lit: [POL] But, Naga's holy book should be sealed in Belhalla.
‖ That the god Naga dwells in Julia, I cannot think, though… -->
**Julius:** {pause 16}何度も同じ事を言わすな
ナーガの化身､ヘイム王家の血は
この世界から消し去らねばならぬのだ！{wait_press}
<!-- lit: Do not make me say the same thing again and again. The incarnation of Naga, the blood of the royal house of Heim, must be wiped away from this world [ARC]! -->
**Manfroy:** {scroll_all}
わか⅛りました
ではわが配下に命じて殺させましょう
<!-- lit: [POL] Understood. Then I will order my underlings and have them kill her. -->
**Julius:** {pause 16}うむ､ぬかるなよ
私はバーハラに戻らねばならぬのでな
<!-- lit: Yes. Do not slip up. I must return to Belhalla, you see. -->
{wait_press}
**Manfroy:** {scroll_all}
はっ､ではこの地は
我ら教団のものが総力をあげて守ります
‖

セリスをしとめて
殿下の御前に差し出しましょう
<!-- lit: [POL] Yes, sir! Then, this land, those of our order will defend with our total strength.
‖ Having brought Seliph down, we will present him before His Highness [HON]. -->
**Julius:** {pause 16}セリスか･･･
民は光の皇子と呼んでいるそうだな
ふっ､そして私は闇の皇子というわけだ‖‖

ともに皇女ディアドラの子として
グランベルの王位継承権を持っている
バカ者どもが喜びそうな話だな‖
<!-- lit: Seliph, is it… The people apparently call him the Prince of Light [SAY]. [wry] And so I am the Prince of Darkness, it follows.
‖ Both as children of Imperial Princess Deirdre, we hold the right of succession to the throne of Grannvale. A story the fools {contempt} would likely love, isn't it. -->

**Manfroy:** あの小僧は殺さねばなりません
生か⅛しておけば大きな災いとなります
<!-- lit: [POL] That brat must be killed. If left alive, he will become a great calamity. -->
**Julius:** {pause 16}奴は聖戦士バルドの力しか
受け継いでいないのだろう
‖‖

さほど心配することはあるまいが､
まあいい､おまえの好きにしろ
<!-- lit: He {contempt} has inherited only the power of the holy warrior Baldr, I suppose.
‖ There is probably not so much to worry about [ARC], but well, never mind; do as you {direct} please. -->
‖

**Manfroy:** はっ･･･
<!-- lit: Yes, sir… -->
‖

{close_box}{unload_portrait}{pause 16}\
@left Ishtar
ユリウスさま･･･
<!-- lit: Julius-sama… -->
**Julius:** {pause 16}イシュタル､
ここは暗黒司祭どもに任せて国へ帰ろう
‖‖

そうだ､
ついでにおまえと二人で遊びたいな
反逆者を一人血祭りに上げる‖

どちらが早く､しとめられるか
腕だめしだ
<!-- lit: Ishtar, let us leave this place to the dark priests {contempt} and go back to the country.
‖ That's right, while we're at it I would like to play with you {direct}, the two of us: raise one traitor to a blood festival {idiom: slaughter as a war offering},
‖ which of us can bring him down sooner, a test of skill. -->
‖

**Ishtar:** はい､わか⅛りました
そういうことなら喜んで！
<!-- lit: [POL] Yes, understood. If that is the case, gladly! -->
{wait_press}

## Julius and Ishtar Leave Miletos; Miletos Seized
<!-- trigger: Seize: Miletos -->
<!-- setting: MAP -->

### Julius Leaves
<!-- trigger: Seize: Miletos; only if neither Julius nor Ishtar has yet killed a unit or been defeated -->

#### `MiletosSeizedJuliusLeave`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** 遊びは終わりだ､帰るぞイシュタル
<!-- lit: The game is over; we are going home, Ishtar. -->
**Ishtar:** {pause 16}はい､ユリウスさま
<!-- lit: Yes, Julius-sama. -->
{wait_press}

### Seize Miletos: Seliph and Lewyn
#### `MiletosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､おそかったようだな
子供達はグランベルに
連れ去られたようだ\
<!-- lit: Seliph, it seems we were late. The children seem to have been taken away to Grannvale. -->
**Seliph:** {pause 16}なんてことだ･･･くっ･･･
<!-- lit: What a thing… [gritted] … -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
悔やんでいてもしかたがない
‖

ミ⅛レトス海峡の橋も
まもなく修復される
シアルフィに進撃しよう\
<!-- lit: There is no help in regretting.
‖ The bridge of the Miletos Strait too will be repaired before long. Let us advance on Chalphy. -->
**Seliph:** {pause 16}シアルフィ･･･父上の国･･･
<!-- lit: Chalphy… the country of Father {-ue}… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ､民はおまえが帰ってくるのを
待ち望んでいるはずだ
こんなところでグズグズしていられない\
<!-- lit: That's right. The people must be waiting longingly for you {direct} to come back. We cannot be dawdling in a place like this. -->
**Seliph:** {pause 16}そうだね
いこう､シアルフィへ！
<!-- lit: That's right. Let's go, to Chalphy! -->
{wait_press}

## Chalphy: Arvis, Palmarch and Julia
<!-- act: Chalphy -->
<!-- trigger: Any turn, Chalphy phase, after Miletos is seized; once -->
<!-- setting: INT. CHALPHY CASTLE — HALLWAY -->

### Arvis Frees the Children
#### `ChalphySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right DialoguePalmarch
<!-- speaker: Arvis -->
**OldArvis:** {font_0}パルマーク司祭
子供達をつれてこの城から逃げろ
<!-- lit: Father Palmarch, take the children and flee from this castle. -->
**Palmarch:** {pause 16}え！？　逃がしてくださるのですか！
<!-- lit: [POL] Eh?! You will let us escape [HON]?! -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
うむ､まもなくバーハラから
ユリウスの配下が来る
そうなれば手おくれだ､早く逃げろ\
<!-- lit: Yes. Before long, from Belhalla, Julius's underlings will come. If it comes to that, it will be too late; flee quickly. -->
**Palmarch:** {pause 16}は､はい！
ありがとうございます､アルヴィス陛下
<!-- lit: [POL] Y-yes! Thank you, Your Majesty Arvis. -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
それと､これをおまえに預けておく
<!-- lit: And also, this I will leave in your {direct} keeping. -->
**Palmarch:** {pause 16}こ､これは･･･
<!-- lit: Th-this is… -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
おまえはかつてシグルドの側近だったな
ならばこれが何を意味しているか
わかるだろう\
<!-- lit: You {direct} were once Sigurd's close aide, weren't you. In that case, what this means, you will understand, I expect. -->
**Palmarch:** {pause 16}は､はい･･･
<!-- lit: Y-yes… -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- direction: Julia's portrait loads on the right. -->
<!-- speaker: Arvis -->
ならば行け､子供達を頼ん⅛だぞ！
<!-- lit: In that case, go. The children, I leave to you! -->
{right}{close_box}{unload_portrait}{pause 16}\
@right Julia

### Arvis and Julia
おとうさま･･･
<!-- lit: Father {-sama}… -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリア､おまえにはすまない事をした
私を憎んでいるだろうな･･･許してくれ
<!-- lit: Julia, I did something I am sorry for to you {direct}. You must hate me, I suppose… forgive me. -->
**Julia:** {pause 16}そんな！　
わたしはおとうさまを
憎んだことなど一度だってありません‖‖

おとうさまはおやさしい方です！
<!-- lit: [POL] That's not so! I have never, not even once, done such a thing as hate Father {-sama}.
‖ Father {-sama} is a kind person [HON]! -->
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
<!-- lit: I was a fool, by Manfroy being used, without even knowing it…
‖ And when I noticed, it had already become something beyond my control.
‖ Julius is the rebirth of the dark god Loptous.
‖ He killed my dearest wife… …and then even you {direct}… -->
**Julia:** {pause 16}あのとき､おかあさまは
最後の力をふりしぼって､ワープの術で
わたしを逃がしてくださいました‖‖

わたしはその時のショックで記憶を失い､
そのあとレヴィンさんに助けられて･･･
‖

でも､おかあさまは
ユリウスにいさまに･･･
今でも思い出すのは辛いのです･･･‖
<!-- lit: [POL] At that time, Mother {-sama}, wringing out her last strength, with a warp art let me escape [HON].
‖ I, from the shock of that moment, lost my memory, and afterwards I was helped by Lewyn-san…
‖ But Mother {-sama}, by elder brother {-sama} Julius… Even now, remembering it is painful. -->

<!-- direction: Manfory's portrait loads on the right. -->
<!-- speaker: Arvis -->
**OldArvis:** ユリア､いろいろと話をしたいのだが
もう時間がない
‖

お前もパルマーク司祭と共に逃げなさい
ここにいては危険だ
<!-- lit: Julia, there are various things I want to talk about, but there is no more time.
‖ You {direct} too, flee together with Father Palmarch. To be here is dangerous. -->
{play_sfx2b $E0}{pause 16}{right}{close_box}{unload_portrait}{play_song $7A}\
@right PortraitDialogueManfroy

### Manfroy Takes Julia
そうはいきませぬな
ユリアどのは､わしとともに
ヴェルトマーにおいでいただく‖‖

もし皇帝陛下が
ユリウス殿下の命にそむけば
ユリアどのには死んでいただく‖
<!-- lit: [POL] That will not do. [PLN] As for Julia-dono, with me [ARC], we will have her come [HON] to Velthomer.
‖ If His Majesty the Emperor goes against His Highness Julius's command, as for Julia-dono, we will have her die [HON]. -->

<!-- speaker: Arvis -->
**OldArvis:** な､なんだと！
ユリアを人質にするとでも言うのか！
きさまは､わしを何だと思っている！\
<!-- lit: Wh-what?! Are you even saying you will make Julia a hostage?! You {contempt}, what do you think of me [ARC]?! -->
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
<!-- lit: [ARC] [smug] Until when do you {direct} intend to be the emperor?
‖ Already you {direct} are nothing but Julius-sama's servant.
‖ If you do not wish to taste any more pain, obey Julius-sama's orders in silence.
‖ The children you {direct} let escape too will all be made to die, no doubt. [gloating] … -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait loads on the right. -->
おとうさま！！
<!-- lit: Father {-sama}!! -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリア･･･
私にはおまえを守ってやる力がない･･･
だから･･･このサークレットを受け取れ‖

これはおまえの母の形見
そして･･･おまえを守る最後の･･･
<!-- lit: Julia… I do not have the power to protect you {direct}… So… take this circlet.
‖ This is your {direct} mother's memento of the dead. And… the last thing that protects you {direct}… -->
‖

{close_box}{unload_portrait}
@left PortraitDialogueManfroy
<!-- direction: Manfory's portrait is on the left. -->
なにをグダグダと言っておる！
さあ､はやく来るのだ！！
<!-- lit: What are you saying [ARC] so rambling on! Come now, quickly, come! -->
**Julia:** {pause 16}ああっ､おとうさま･･･
<!-- lit: Ah! Father {-sama}… -->
{wait_press}

### The Children on the Road
#### `ChalphySpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialoguePalmarch
<!-- direction: Palmarch's portrait on the right. -->
{font_0}は､はやくにげるのじゃ！
<!-- lit: [ARC] H-hurry and flee! -->
‖

@left CivilianSmallGirl
<!-- speaker: Girl -->
でも司祭様､これ以上はいけません！
<!-- lit: [POL] But, Your Reverence, any further is not possible! -->
‖

{close_box}{unload_portrait}
@left CivilianSmallBoy
<!-- direction: The boy's portrait loads on the left. -->
<!-- speaker: Boy -->
暗黒司祭が追いかけてくるよ
ぼくたち死んじゃうの！？
<!-- lit: [CAS] The dark priests are coming after us! Are we going to die?! -->
**Palmarch:** {pause 16}大丈夫じゃ
セリス様がきっと助けて下さる
聖戦士さまを信じるのじゃ！{wait_press}
<!-- lit: [ARC] It is all right. Seliph-sama will surely save us [HON]. Believe in the holy warrior-sama! -->

## Palmarch Gives Seliph Tyrfing
<!-- trigger: Talk: Seliph → Palmarch; once -->
<!-- setting: EXT. MAP — TALK -->

#### `SeliphPalmarchTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right DialoguePalmarch
**Seliph:** 司祭様､おけがはありませんか？
<!-- lit: [POL] Your Reverence, are you not injured [HON]? -->
**Palmarch:** {pause 16}おお､これはセリス様！
お待ちしておりましたぞ
‖‖

これをおわたしするまではと
がんばっておりました
さあ､これをお受け下さい‖
<!-- lit: [POL] Oh, this is Seliph-sama! I have been waiting for you [HON].
‖ Thinking, until I hand this over [HON]… I have been holding on [HON]. Now, please receive this [HON]. -->

**Seliph:** こ､これは！？
<!-- lit: Th-this is…?! -->
**Palmarch:** {pause 16}シアルフィ家の家宝
聖剣ティルフィングです
<!-- lit: [POL] The heirloom of House Chalphy, the holy sword Tyrfing. -->
{wait_press}
**Seliph:** {scroll_all}
でも､どうしてこれをあなたが･･･
<!-- lit: But why is it that you {neutral} have this… -->
**Palmarch:** {pause 16}それにはいろいろと訳があるのですが
ある方との約束で
申し上げられないのです･･･{wait_press}
<!-- lit: [POL] There are various reasons for that, but because of a promise with a certain person [HON] {=Arvis}, I cannot tell [HON] you… -->
**Seliph:** {scroll_all}
そうですか･･･わか⅛りました
でも感謝いたします
‖

これがティルフィングなのですね
確かに力がみなぎってくるようです･･･
<!-- lit: [POL] Is that so… Understood. But I give thanks [HON].
‖ So this is Tyrfing. Certainly, power seems to be surging in… -->
**Palmarch:** {pause 16}セリス様､一刻もはやく
シアルフィ城を取り戻して下さい
‖‖

街のものは皇子のお帰りになる日を
長い間心待ちにしていたのです
<!-- lit: [POL] Seliph-sama, as quickly as even a moment will allow, please take back Chalphy Castle [HON].
‖ Those of the town have long been waiting in their hearts for the day the imperial prince returns [HON]. -->
‖

**Seliph:** はい､この聖剣さえあれば
なにも恐れるものなどありません
ご安心下さい､司祭様！{wait_press}
<!-- lit: [POL] Yes, if only I have this holy sword, there is nothing at all to fear. Please set your mind at ease [HON], Your Reverence! -->

## Seliph at Sea: Deirdre and Sigurd
<!-- trigger: Reaches: one of three marked sea areas (Seliph), after Seliph has killed Arvis; once -->
<!-- setting: EXT. MAP — AT SEA -->
<!-- direction: The box opens on the left with no portrait, so the first speaker is a voice only. Sigurd's portrait appears after a close, a sound effect. -->

#### `SeliphAtSea`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Seliph
<!-- speaker: Voice (unseen; Deirdre) -->
{left}{open_box}{font_0}セリス･･･､セリス････
<!-- lit: Seliph…, Seliph… -->
**Seliph:** {pause 16}{font_0}だ､誰だ？　ぼくの名前を呼ぶのは？
<!-- lit: Wh-who is it? The one calling my name? -->
{wait_press}{left}{scroll_all}

<!-- speaker: Voice (unseen; Deirdre) -->
{font_0}･･･セリス･････大きくなって･･･
<!-- lit: …Seliph… having grown big… -->
**Seliph:** {pause 16}{font_0}も､もしか⅛して母上！？
母上なのですか？
<!-- lit: [POL] P-perhaps, Mother {-ue}?! Is it Mother {-ue}? -->
{wait_press}{play_song $54}{pause 20}{left}{scroll_all}

<!-- speaker: Deirdre -->
{load_portrait PortraitDialogueGhostDeirdre}{font_0}･･･こんなに立派に育って･･･
レヴィン様に感謝しなくては･････
‖

･･･セリス､仲間を､お友達を大切にね
･･･いつでも感謝のきもちを
忘れないように････\
<!-- lit: …Having grown up so splendidly… I must be grateful to Lewyn-sama…
‖ …Seliph, cherish your comrades, your friends. …So that you never forget a feeling of gratitude… -->
**Seliph:** {pause 16}{font_0}･･･は､はい････母上！
{pause 30}私はついにアルヴィス皇帝を倒しました！
{pause 20}父上の無念をはらしたのです！{wait_press}
<!-- lit: [POL] …Y-yes… Mother {-ue}! I have at last defeated Emperor Arvis! I have cleared Father {-ue}'s bitter regret! -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}そう････､
じゃあユリウスとユリアは････
<!-- lit: I see…, then Julius and Julia… -->
**Seliph:** {pause 25}{font_0}ユリウスとユリア！？
母上は､どうして二人を
ごぞんじなのですか？{wait_press}
<!-- lit: [POL] Julius and Julia?! Why does Mother {-ue} know [HON] the two of them? -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}･･････
<!-- lit: … -->
**Seliph:** {pause 25}母上･･･？
<!-- lit: Mother {-ue}…? -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 40}\
@left GhostSigurd
<!-- direction: Sigurd's portrait loads on the left. -->
<!-- speaker: Sigurd -->
{font_0}セリス
<!-- lit: Seliph. -->
{play_song $53}{pause 20}\
**Seliph:** {pause 30}{font_0}あなたは？
まさか･･･父上！？
<!-- lit: You {neutral}…? Surely not… Father {-ue}?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリス､思い上がってはならぬ
アルヴィスが倒れたのは
おまえの力ではない･･･\
<!-- lit: Seliph, you must not be conceited [ARC]. That Arvis fell is not your {direct} power… -->
**Seliph:** {pause 25}{font_0}えっ､父上･･･それはいったい！？
<!-- lit: Eh? Father {-ue}… what on earth is that?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリスよ､人の悲しみを知れ
真実は一つだけではない
‖

それがわからなければ
この戦いは無意味となろう･･･
<!-- lit: Seliph, know people's sorrow. The truth is not only one.
‖ If you do not understand that, this war will become meaningless [ARC], I suppose… -->
{pause 30}{unload_portrait}
**Seliph:** {pause 25}{font_0}ち､父上！　待って下さい！
<!-- lit: [POL] F-Father {-ue}! Please wait! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Deirdre (voice only) -->
{close_box}{pause 16}{open_box}{font_0}･･･からだには気をつけるのですよ･･･
<!-- lit: [POL] …Take care of your body, you see… -->
**Seliph:** {pause 25}母上･･･
<!-- lit: Mother {-ue}… -->
{wait_press}

## Chalphy Seized: the Ending
<!-- trigger: Seize: Chalphy -->

### Ending
#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､よくやった
ほら､みてみろ
<!-- lit: Seliph, you did well. Look, take a look. -->
‖

市民達がおまえの帰還をいわって
大勢つめかけてきている
みんな本当にうれしそうだぞ\
<!-- lit: The citizens, celebrating your {direct} return, are coming crowding in in great numbers. Everyone looks truly happy. -->
**Seliph:** {pause 16}うん､そうだね
これが祖国なんだね
とても暖かなきもちがする‖‖
<!-- lit: Yeah, that's right. This is the homeland, isn't it. I get a very warm feeling. -->

でもまだ心からは喜べない･･･
<!-- lit: But still, from the heart I cannot rejoice… -->
‖

**OldLewyn:** ユリアが心配なんだな
セリスは彼女のことが好きなのか？
<!-- lit: You're worried about Julia, aren't you. Seliph, do you like her? -->
**Seliph:** {pause 16}そんなのじゃないけど･･･
<!-- lit: It's not like that, but… -->
{wait_press}
**OldLewyn:** {scroll_all}
街の者の話では
彼女はマンフロイ司教に
連れられて行ったらしい‖
<!-- lit: According to the talk of the town's people, she was taken away by Hierophant Manfroy, apparently [SAY]. -->

たぶんグランベルのどこかに
連れ去られたのだろうな
<!-- lit: She was probably carried off somewhere in Grannvale, I suppose. -->
**Seliph:** {pause 16}レヴィン､アルヴィス皇帝は倒れ､
父上の無念も晴らすことができた
でも､なぜかむなしいんだ{wait_press}
<!-- lit: Lewyn, Emperor Arvis has fallen, and I was able to clear Father {-ue}'s bitter regret too. But, somehow, it feels empty. -->
**OldLewyn:** {scroll_all}
それはこの戦いが
まだ終わっていないからだ
<!-- lit: That is because this battle has not ended yet. -->
‖

それどころか
本当の戦いはこれから始まる
<!-- lit: Far from it, the real battle begins from now. -->
‖

そしてこの聖戦が終わったとき､
おまえは初めて
すべての真実を知ることになるだろう{wait_press}
<!-- lit: And when this Holy War ends, you {direct} will for the first time come to know all of the truth. -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Leif-Altena
<!-- trigger: Talk: Leif → Altena -->

#### `LeifAltenaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Leif
@right Altena
**Leif:** 姉上､どうされたのですか
少しおつかれのように見えますが
<!-- lit: [POL] Elder sister {-ue}, what has happened [HON]? You look a little tired, but… -->
**Altena:** {pause 16}{font_0}あ､リーフ･･･
いいえ､なんでもないの
気にしないで{wait_press}
<!-- lit: Ah, Leif… No, it's nothing. Don't mind it. {feminine} -->
**Leif:** {scroll_all}
{font_0}それならいいのですが･･･
‖

私でできることなら
どんな事でも言ってください
姉上のお力になりたいのです\
<!-- lit: [POL] If that is so, it is fine, but…
‖ If it is something I can do, please say anything. Elder sister {-ue}'s strength [HON], I want to be. -->
**Altena:** {pause 16}{font_0}ありがとう､リーフ･･･実はね､
アリオーンの事をかんがえていたの
<!-- lit: Thank you, Leif… The truth is, you see, I was thinking about Arion. {feminine} -->
{wait_press}
**Leif:** {scroll_all}
{font_0}やはり､そうでしたか･･･
アリオーン王子は
何者かに連れ去られたそうですね\
<!-- lit: [POL] As I thought, that was it… Prince Arion was carried off by someone, they say [SAY], is that right. -->
**Altena:** {pause 16}連れ去ったのは
ユリウス皇子だそうです･･･
<!-- lit: [POL] The one who carried him off is Imperial Prince Julius, I hear [SAY]… -->
{wait_press}
**Leif:** {scroll_all}
帝国のユリウス皇子が！？
でもいったい何のために？
<!-- lit: Imperial Prince Julius of the Empire?! But for what on earth? -->
**Altena:** {pause 16}{font_0}たぶん､味方に引き入れるためでしょう
<!-- lit: [POL] Probably it is in order to draw him over to our side as an ally, I suppose. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}それでは､
またトラキア騎士団との戦いに
なるのですか？\
<!-- lit: [POL] In that case, will it again become a fight with the Thracian knightly order? -->
**Altena:** {pause 16}{font_0}ええ､このままでは･･･
私は残念でなりません･･･
<!-- lit: [POL] Yes, if it stays as it is… I cannot but be regretful… -->
{wait_press}
**Leif:** {scroll_all}
{font_0}でも姉上､私はよかったと思います
<!-- lit: [POL] But, elder sister {-ue}, I think it was good. -->
**Altena:** {pause 16}{font_0}えっ･･･どうして？
<!-- lit: Eh… why? -->
{wait_press}
**Leif:** {scroll_all}
{font_0}だって
アリオーンは死んでいなかったのだし
それならまだ希望はあるでしょう‖

姉上､大丈夫ですよ
時がたてば､すべてうまくいきます
どうかあきらめないでください\
<!-- lit: [POL] Because Arion had not died, and in that case there is still hope, isn't there.
‖ Elder sister {-ue}, it will be all right. As time passes, everything will go well. Please, do not give up. -->
**Altena:** {pause 16}{font_0}リーフ･･･ありがとう､
なんだか元気がでてきました
<!-- lit: [POL] Leif… thank you. Somehow, I have started to feel energetic. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}よかった､姉上の悲しそうなお姿は
見ているだけでも辛いのです
‖

姉上には幸せになってほしい
そのためなら､
私はどんな事だっていたします！{wait_press}
<!-- lit: [POL] I'm glad. Elder sister {-ue}'s sad-looking figure [HON], even just to see it is painful.
‖ [PLN] I want elder sister {-ue} to become happy. [POL] If it is for that, I will do anything at all [HON]! -->

### Talk Shannan-Seliph
<!-- trigger: Talk: Shannan → Seliph -->

#### `ShannanSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Shannan
@right Seliph
**Shannan:** {font_0}セリスは強くなったな
さすがシグルド殿とディアドラ様の子だ
もう私など足下にもおよばない\
<!-- lit: Seliph has grown strong. As expected of the child of Sigurd-dono and Deirdre-sama. Now, someone like me does not even reach your feet {idiom: cannot compare}. -->
**Seliph:** {pause 16}{font_0}それもシャナンのおかげだよ
‖‖

小さいころに
あなたが剣を教えてくれたから
私はここまで強くなれたんだ‖
<!-- lit: That too is thanks to Shannan.
‖ Because when I was small you {neutral} taught me the sword, I was able to become this strong. -->

**Shannan:** {font_0}ふっ･･･おまえというヤツは･･･
<!-- lit: [CAS] [wry] …The type of guy that you {direct} are… -->
**Seliph:** {pause 16}{font_0}シャナンは少しつかれているようだ
私の力をわけてあげられると
いいのだけど･･･{wait_press}
<!-- lit: Shannan seems a little tired. If I could share my strength with you, it would be good, but… -->
**Shannan:** {scroll_all}
{font_0}おいおい､
私まで年寄り扱いするつもりか
これでもまだ若いのだぞ\
<!-- lit: Hey, hey, do you intend to treat even me as an old person? Even like this, I am still young, you know. -->
**Seliph:** {pause 16}{font_0}あっ､すまない､そんなつもりでは･･･
<!-- lit: Ah, sorry, I didn't mean it like that… -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}ふふっ､いいさ
そのきもちはありがたく
もらっておこう{wait_press}
<!-- lit: [amused] It's fine. That feeling, I will gratefully receive. -->

### Talk Coirpre-Altena
<!-- trigger: Talk: Coirpre → Altena -->

#### `CoirpreCharlot_AltenaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Coirpre
@right Altena
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様､おケガはありませんか
<!-- lit: [POL] Altena-sama, are you uninjured [HON]? -->
**Altena:** {pause 16}{font_0}あら､{child_name Coirpre}
ありがとう､私は大丈夫です
<!-- lit: [POL] Oh my {feminine}, [Coirpre/Charlot]. Thank you, I am fine. -->
‖‖

あなたこそ気を付けてね､
無理をしてはダメよ
<!-- lit: It is you {neutral} who should be careful, you know. Pushing yourself is no good. -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}あの･･･アルテナ様
<!-- lit: Um… Altena-sama. -->
**Altena:** {pause 16}えっ､なあに？
<!-- lit: Eh, what is it? -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}ボク､アルテナ様に
マジックシールドをかけてあげたい
<!-- lit: I want to cast Ochain on Altena-sama, for her. -->
**Altena:** {pause 16}私は魔法防御が低いから
心配してくれているのね
<!-- lit: Because my magic defense is low, you are worrying about me, aren't you. {feminine} -->
‖‖

でも､あの呪文は危険なのでしょう
いいのよ{child_name Coirpre}‖
<!-- lit: But that incantation is dangerous, is it not? It's all right, [Coirpre/Charlot]. {feminine} -->

きもちはうれしいけど､
あなたを危険な目にあわせたくありません
<!-- lit: As for your {neutral} feeling, I am happy, but [POL] I do not want to have you {neutral} meet a dangerous experience. -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様は母のいないボクを
可愛がってくださいました
<!-- lit: [POL] Altena-sama doted on [HON] me, who has no mother. -->
‖

<!-- speaker: Coirpre / Charlot -->
お願いです！
ボクにも何かお手伝いさせてください！！\
<!-- lit: [POL] Please! Please let me help with something too!! -->
**Altena:** {pause 16}{child_name Coirpre}{font_0}･･･わか⅛りました
あなたのきもち､ありがたくいただくわ
<!-- lit: [Coirpre/Charlot]… [POL] Understood. [PLN] Your {neutral} feeling, I will gratefully receive [HON]. {feminine} -->
‖‖

でも約束よ､絶対に無理はしないでね
約束を守れると誓える？
<!-- lit: But it's a promise, you know. Never push yourself, okay. Can you swear that you can keep the promise? {feminine} -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}はい！　約束します
絶対に無理はしませんから！
<!-- lit: [POL] Yes! I promise. Because I will absolutely not push myself! -->
**Altena:** {pause 16}{font_0}じゃあ､お願いします
よろしくね､{child_name Coirpre}{wait_press}
<!-- lit: [POL] Well then, please. I'm counting on you, [Coirpre/Charlot]. -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}はい､わか⅛りました
<!-- lit: [POL] Yes, understood. -->
‖

<!-- speaker: Coirpre / Charlot -->
･･･偉大なるブラギの神よ
この者に､
大いなる神の力を与えたまへ･･･{wait_press}
<!-- lit: [ARC] …O great god Bragi, to this person, deign to give the mighty power of the god… -->

### Talk Febal-Lana
<!-- trigger: Talk: Febal (or Asaello) → Lana (or Muirne) -->

#### `FebalAsaello_LanaMuirneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Febal
@right Lana
<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}おまえ･･･
きゃしゃな体して､大したヤツだな
恐くないのか？\
<!-- lit: [CAS] You {direct}… With a delicate body, you're quite a guy. Aren't you scared? -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}恐くないと言えばウソになるわ
でも､とらわれた子供達の事を思うと
じっとしてられないもの{wait_press}
<!-- lit: [CAS] To say I'm not scared would become a lie. But when I think of the captured children, I can't stay still. {feminine} -->
**Febal:** {scroll_all}
<!-- speaker: Febal / Asaello -->
{font_0}ふーん､子供が好きなのか
<!-- lit: Hmm, so you like children? -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}うん､大好きよ
<!-- lit: Yeah, I love them. -->
‖‖

<!-- speaker: Lana / Muirne -->
{child_name Febal}は親を失った子供達を
育てていたのだってね､
立派なことだと思うわ‖
<!-- lit: [Febal/Asaello] was raising children who had lost their parents, I hear [SAY]. I think it's an admirable thing. {feminine} -->

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}そんなんじゃないよ･･･
{child_name Patty}に言われてしかたなくさ
別に子供が好きなわけじゃない\
<!-- lit: [CAS] It's not like that… Because I was told by [Patty/Daisy], I had no choice, you know. It's not as if I particularly like children. -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}ふふっ､ウソばっか⅛り
わたし見たのよ
<!-- lit: [amused] Nothing but lies. I saw it, you know. {feminine} -->
‖‖

<!-- speaker: Lana / Muirne -->
あなたが解放軍に参加して国を出るとき
小さい子供達はみんな､
すがりついて泣いていたわ‖
<!-- lit: When you {neutral} joined the Liberation Army and left the country, all the little children were clinging to you and crying. {feminine} -->

<!-- speaker: Lana / Muirne -->
子供達は
あなたを父親のように思っていた
<!-- lit: The children thought of you {neutral} like a father. -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}よ､よせよ･･･
俺は､ただ･･･
俺はもう行くぜ､じゃあな！{pause 48}{scroll}
<!-- lit: S-stop it… I, just… I'm going now, bye! -->

{close_box}{unload_portrait}
<!-- speaker: Lana / Muirne -->
**Lana:** {font_0}ふふっ､{child_name Febal}ったら･･･
<!-- lit: [amused] [Febal/Asaello], honestly… -->
{wait_press}

### Talk Lester-Patty
<!-- trigger: Talk: Lester (or Deimne) → Patty (or Daisy) -->

#### `LesterDeimne_PattyDaisyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lester
@right Patty
<!-- speaker: Lester / Deimne -->
**Lester:** {font_0}よお､{child_name Patty}
あいかわらず元気だな
<!-- lit: Hey, [Patty/Daisy]. As ever, you're energetic, aren't you. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}あら､{child_name Lester}
大きなお世話だわ
<!-- lit: Oh my, [Lester/Deimne]. That's big meddling {idiom: none of your business}. {feminine} -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ほら､また突っかかる
おまえの悪いくせだぜ
<!-- lit: Look, you're snapping at me again. That's your {direct} bad habit, you know. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そういう{child_name Lester}こそ
あたしをか⅛らかってばか⅛りじゃない
<!-- lit: [Lester/Deimne], who says that, is the one who does nothing but tease me, isn't he? -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ､そうだっけ？
<!-- lit: [CAS] Huh, was it like that, now? -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そうよ､{child_name Lester}は
あたしを女だとは思ってないんでしょ
<!-- lit: [CAS] That's right, [Lester/Deimne] doesn't think that I'm a woman, right? -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ？
{child_name Patty}って女だったのか？
<!-- lit: [CAS] Huh? [Patty/Daisy], she was a woman? -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}！　･･･バカ！！
<!-- lit: ! …[RUD] Idiot!! -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ごめんごめん､ジョークだよ
ほら､怒るなって･･･
‖

俺､おまえのこと､気になるか⅛らさ
それでついな･･･すまん
<!-- lit: [CAS] Sorry, sorry, it's a joke. Look, I'm saying don't get angry…
‖ I, about you {direct}, I get concerned, you see. So, just, y'know… sorry. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}気になるってどういうことよ！
<!-- lit: What does "concerned" even mean! -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
鈍いヤツだな！
好きなんだよっ､おまえの事が！！
<!-- lit: [CAS] What a dense guy you are! I like you, you see; you {direct}!! -->
{wait_press}

### Talk Nanna-Leif
<!-- trigger: Talk: Nanna → Leif -->

#### `NannaJeanne_LeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Leif
<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}リーフ様､ミ⅛レトス地方の街々は
とても豊かなところだときいていたのに
こんなに荒れ果ててしまって･･･\
<!-- lit: Leif-sama, the towns of the Miletos region, though I had heard they were very rich places, have become so utterly ruined… -->
**Leif:** {pause 16}{font_0}うん･･･帝国の支配が
ここまでひどいとは思わなかった
‖‖

このあたりは
いろいろな品物が集まる商業都市だから､
‖

平和なときなら
きっとにぎやかだったろうな
<!-- lit: Yeah… I did not think the Empire's rule would be this terrible.
‖ This area, since it is a commercial city where various goods gather,
‖ in peaceful times it surely would have been lively, I suppose. -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}ええ､私は子供の頃あこがれていました
ミ⅛レトスの美しい街なみや
そこで売られるめずらしい品物･･･‖

きっとステキだろうなって･･･
<!-- lit: [POL] Yes, when I was a child I yearned. Miletos's beautiful townscape and the rare goods sold there…
‖ I thought it must surely be wonderful, and… -->
**Leif:** {pause 16}{child_name Nanna}{font_0}･･･この戦いが終わったら､
平和になったら､
二人でもう一度この街に来ようよ{wait_press}
<!-- lit: [Nanna/Jeanne]… when this battle ends, when it becomes peaceful, let's come to this town once more, the two of us! -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}え･･･？
<!-- lit: Eh…? -->
**Leif:** {pause 16}父上たちはね､二人でこの街に来て
パールでできたかわいいティアラを
母上に買ってあげられたそうだ{wait_press}
<!-- lit: Father {-ue} and the others, you see, came to this town the two of them, and a cute tiara made of pearl, they were able to buy for Mother {-ue}, I hear [SAY]. -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}はい･･･
<!-- lit: Yes… -->
**Leif:** {pause 16}{font_0}だから､きみにも･･･
<!-- lit: So, for you {familiar} too… -->
{wait_press}
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}リーフ様･･････
<!-- lit: Leif-sama… -->
**Leif:** {pause 16}{font_0}はは､私は何を言ってるのだろう
とにかく今は､
一日も早く帝国を倒さなければね‖‖

{child_name Nanna}､もう少しの辛抱だ
がんばってくれ！
<!-- lit: [CAS] Haha, what am I saying, I wonder. Anyway, now, we must defeat the Empire as early as even one day, right.
‖ [Nanna/Jeanne], it's just a little more patience. Do your best! -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}はい！　リーフ様！！
<!-- lit: Yes! Leif-sama!! -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Oifey
@right Seliph
**Oifey:** {font_0}セリス様､ミ⅛レトス海峡をわたれば
そこはもうシアルフィ公国です
<!-- lit: [POL] Seliph-sama, if we cross the Miletos Strait, there it is already the Duchy of Chalphy. -->
**Seliph:** {pause 16}{font_0}シアルフィ公国･･･父上の祖国か､
オイフェはなつか⅛しいだろう
<!-- lit: The Duchy of Chalphy… the homeland of Father {-ue}, is it. Oifey must feel nostalgic, I suppose. -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}ええ､もちろんです
シアルフィには
たくさんの思い出があります‖
<!-- lit: [POL] Yes, of course. In Chalphy there are many memories. -->

シグルド様やエスリン様のこと
それにノイッシュやアレクなど
若い騎士達ともよく遊びました‖
<!-- lit: [POL] Things about Sigurd-sama and Ethlyn-sama; and also, with the young knights, Naoise and Alec and so on, I often played, too. -->

みんなやさしい人達ばか⅛りでしたから
<!-- lit: [POL] Because they were all nothing but kind people. -->
**Seliph:** {pause 16}{font_0}ふーん･･･
でも私にはわからないな
一度も行ったことがないからね{wait_press}
<!-- lit: Hmm… But I don't understand it, you know. Because I have never gone even once. -->
**Oifey:** {scroll_all}
{font_0}そうですね
セリス様はアグストリアで生まれて
シレジアとイザークで成長されました‖
<!-- lit: [POL] That is so. Seliph-sama was born in Augustria and grew up [HON] in Silesse and Isaach. -->

かんがえてみればグランベルには
一度も足をふみ入れた事がないわけです
<!-- lit: [POL] If you think about it, into Grannvale, you have never once set foot, it follows. -->
**Seliph:** {pause 16}{font_0}うん､でもなんだか不思議だな
その私がグランベルの皇子だなんて･･･
なんだかみんなをだましているみたいだ{wait_press}
<!-- lit: Yeah, but somehow it's strange. That I should be an imperial prince of Grannvale, and such… Somehow it seems as if I am deceiving everyone. -->
**Oifey:** {scroll_all}
皇子のおきもちはわか⅛ります
しか⅛し力を持たない人々のきもちも
わかってあげるべきです‖
<!-- lit: [POL] I understand the imperial prince's feelings [HON]. However, the feelings of the people who do not hold power too, you ought to understand for them. -->

彼らは長い間､
帝国の圧政にもがき苦しみ
{play_sfx2b $E1}救世主が現れるのを待ち望んでいました\
<!-- lit: [POL] For a long time they struggled and suffered under the Empire's oppressive rule, and had been longing for a savior to appear. -->
**Seliph:** {pause 16}{font_0}その救世主が私だとでも？
<!-- lit: That savior, you're even saying it's me? -->
{wait_press}{play_song $87}\
**Oifey:** {scroll_all}
{font_0}ええ､人々は英雄シグルドの再来を願い
<!-- lit: [POL] Yes, the people hope for the hero Sigurd's return and -->
‖

彼が皇女ディアドラとの間に
もうけたという伝説の子に
そのイメージを重ねているのです\
<!-- lit: [POL] onto the legendary child that he is said [SAY] to have had with Imperial Princess Deirdre, that image they are overlaying. -->
**Seliph:** {pause 16}伝説の子か･･･
私は人々の熱狂がときどき恐くなる
まるで神を見るような目で私を見る･･･{wait_press}
<!-- lit: The legendary child, is it… I sometimes become afraid of the people's fervor. They look at me with eyes as if looking at a god… -->
**Oifey:** {scroll_all}
帝国の支配が
それだけ過酷だったと言うことです
<!-- lit: [POL] It is to say that the Empire's rule was that much harsh. -->
‖

たとえばこのミ⅛レトスでも､
幼い子供達は親から引き離され
逆らう者は皆殺しの目にあっている‖
<!-- lit: For example, even in this Miletos, young children are torn from their parents, and those who defy them meet slaughter to the last. -->

これは悪魔の仕業です
人間のすることではありません
<!-- lit: [POL] This is the work of devils. It is not something humans do. -->
**Seliph:** {pause 16}{font_0}オイフェもアルヴィス皇帝が
暗黒神⅛ロプトウスだと思っているのか
<!-- lit: Does Oifey too think that Emperor Arvis is the dark god Loptous? -->
{wait_press}
**Oifey:** {scroll_all}
人々はそう思っているようですが､
私はちがいます
<!-- lit: [POL] The people seem to think so, but I am different. -->
**Seliph:** {pause 16}{font_0}では､マンフロイがロプトウスと？
<!-- lit: Then, Manfroy is Loptous? -->
{wait_press}
**Oifey:** {scroll_all}
皇子･･･とにかく急がねばなりません
暗黒神は確実に目覚めつつあります
<!-- lit: [POL] Imperial prince… in any case, we must hurry. The dark god is surely in the course of awakening. -->
‖

人々が聖戦士として皇子をたたえるなら
皇子はそのさけびに応えねばなりません
<!-- lit: [POL] If the people praise the imperial prince as a holy warrior, the imperial prince must answer that cry. -->
{wait_press}

### Talk Seliph-Fee
<!-- trigger: Talk: Seliph → Fee -->

#### `SeliphFeeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {font_0}フィー､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: [CAS] Fee, Lewyn apparently has something to say to you {familiar} [SAY]. Since I'm going over there, you should talk at leisure. -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- direction: OldLewyn enters on left. -->
<!-- speaker: Lewyn -->
{font_0}フィー､おまえも強情なヤツだな
そんなところはフュリーにそっくりだ
<!-- lit: [CAS] Fee, you {direct} too are a stubborn fellow, aren't you. That kind of part is just like Erinys. -->
**Fee:** {pause 16}{font_0}！　････
<!-- lit: ! … -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}そう怒るな､
おまえを無視していたのは悪かった
あやまるよ\
<!-- lit: Don't get so angry. That I was ignoring you {direct} was bad of me. I'll apologize. -->
**Fee:** {pause 16}{font_0}お父さまは､ひどすぎます！！
リボーのお城で初めてお父さまを見た時
わたしは自分の目をうたがいました‖‖
<!-- lit: [POL] Father {-sama}, you are too cruel!! When I saw Father {-sama} for the first time at Ribaut's castle, I doubted my own eyes. -->

うれしくて･･･
涙が出てきて止まりませんでした･･･
<!-- lit: [POL] I was happy… tears came out and would not stop… -->
‖

それなのにお父さまは､
何ひとつ声をかけてくださらなかった
<!-- lit: Even so, Father {-sama} did not call out [HON] even a single word to me. -->
‖

わたしがどんなにさみしかったか
お父さまにわか⅛りますか！
<!-- lit: [POL] How lonely I was, can Father {-sama} understand?! -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}それでおまえも
気付かないふりをしていたのか
<!-- lit: And so you {direct} too were pretending not to notice? -->
**Fee:** {pause 16}{font_0}わたしは決めたの
お父さまから話してくださるまで
絶対にがまんしようって･･･{wait_press}
<!-- lit: I decided. Until Father {-sama} would speak to me [HON], I would absolutely endure it, I said… {feminine} -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ふっ･･･困ったヤツだ･･･
<!-- lit: [CAS] [wry] …What a troublesome fellow… -->
**Fee:** {pause 16}{font_0}まあ！　･･･そんな事を言うのなら
もう口をきいてあげないわ！！
<!-- lit: My! …If you're going to say things like that, I will no longer do you the favor of speaking! {feminine} -->
‖‖

お父さまがそんな人だから
フュリーおかあさまは･･･
<!-- lit: Because Father {-sama} is that kind of person, Mother {-sama} Erinys… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}フィー､
フュリーの事は悪かったと思っている
<!-- lit: Fee, about Erinys, I think it was wrong. -->
‖

<!-- speaker: Lewyn -->
だがな､それは俺達夫婦の問題だ
おまえたちが口を出すことではない！
<!-- lit: But, you see, that is a problem of us husband and wife. It is not something for you {direct} lot to put a word in! -->
**Fee:** {pause 16}{font_0}お父さま！！
<!-- lit: Father {-sama}!! -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
今はこの戦いに
勝ち抜くことだけをかんがえろ
わかったな､フィー！{wait_press}
<!-- lit: Now, think only of winning through this battle. Understood, Fee! -->

### Talk Seliph-Lene
<!-- trigger: Talk: Seliph → Lene -->

#### `SeliphLeneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Lene
**Seliph:** {font_0}リーン､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: [CAS] Lene, Lewyn apparently has something to say to you {familiar} [SAY]. Since I'm going over there, you should talk at leisure. -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}リーン､あまりむちゃはするなよ
美しい顔にキズでもつけたら
男どもが嘆くからな\
<!-- lit: Lene, don't do anything too reckless. If you even put a scar on your beautiful face, the men {belittling plural} would lament, you know. -->
**Lene:** {pause 16}{font_0}ねっ､レヴィンさん
あたしの母さんのこと､
ごぞんじありませんか？{wait_press}
<!-- lit: [POL] Hey, Lewyn-san, about my Mom {-san}, do you not know [HON] anything? -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん？
なぜ私がおまえの母親を知っていると？
<!-- lit: Hm? Why is it that I know your {direct} mother, you say? -->
**Lene:** {pause 16}{font_0}だってレヴィンさんは
何でもごぞんじだから
<!-- lit: Because Lewyn-san knows [HON] everything. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
母親のことが知りたいのか？
<!-- lit: You want to know about your {direct} mother? -->
**Lene:** {pause 16}{font_0}はい！　それに父さんのことも
<!-- lit: Yes! And also about Dad {-san}. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}リーン､おまえはおまえだ
両親のことなど気にするな
ただ､一つだけ教えてやろう‖
<!-- lit: Lene, you {direct} are you {direct}. Don't worry about things like your parents. Only, I'll tell you just one thing. -->

<!-- speaker: Lewyn -->
おまえの両親は本気で愛し合い
おまえという子をもうけた
その事にいつわりはない‖
<!-- lit: Your {direct} parents loved each other in earnest, and had a child called you {direct}. In that, there is no falsehood. -->

<!-- speaker: Lewyn -->
悲しい別れはあったが
今もおまえを見守っている
<!-- lit: There was a sad parting, but even now they are watching over you {direct}. -->
**Lene:** {pause 16}{font_0}あたし･･･
幼いころから､いつも誰かに
見守られているような気がしていた‖‖
<!-- lit: I… Since I was little, I always had the feeling of being watched over by someone. -->

あれはやはり､父さんだったの？
でも生きているのなら､
どうして姿を見せてくれないの！‖
<!-- lit: Was that, as I thought, Dad {-san}? {feminine} But if he's alive, why doesn't he show himself to me! -->

あたしはずっと待っているのに､
さみしくてたまらないのに･･･
<!-- lit: Though I have been waiting all along, though I'm so lonely I can't bear it… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}リーン･･･
<!-- lit: Lene… -->
{wait_press}

### Talk Seliph-Tine
<!-- trigger: Talk: Seliph → Tine -->

#### `SeliphTineTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {font_0}ティニー､
レヴィンがきみに話があるそうだ
<!-- lit: Tine, Lewyn apparently has something to say to you {familiar} [SAY]. -->
‖

私は向こうに行ってるから
ゆっくり話すといい
<!-- lit: [CAS] Since I'll be over there, you should talk at your leisure. -->
‖

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}ティニー､
ヒルダはおまえの伯母だったな
戦いは辛いか？\
<!-- lit: Tine, Hilda was your {direct} aunt, wasn't she? Is the fighting painful? -->
**Tine:** {pause 16}{font_0}いえ､ヒルダ様は
とても恐ろしい方でしたから･･･
<!-- lit: [POL] No, because Hilda-sama was a very terrifying person [HON]… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}しいたげられたのか？
<!-- lit: Were you mistreated? -->
**Tine:** {pause 16}{font_0}はい､何度も口汚くののしられて､
叩かれました
わたしの母さまを裏切り者だと言って･･･{wait_press}
<!-- lit: [POL] Yes, many times I was foully cursed at and beaten. Saying that my Mother {-sama} was a betrayer… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ティニーの母親はティルテュだったな･･･
<!-- lit: Tine's mother was Tailtiu, wasn't she… -->
**Tine:** {pause 16}{font_0}はい､バーハラの戦いのあと
アーサー兄様と共にシレジアに逃れて
そこでわたしを生みました‖‖
<!-- lit: [POL] Yes, after the Battle of Belhalla, together with elder brother {-sama} Arthur she fled to Silesse, and gave birth to me there. -->

父上は亡くなられたそうです･･･
<!-- lit: [POL] It seems Father {-ue} passed away [HON] [SAY]… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}そうか･･･そのあとアルスター王国に？
<!-- lit: I see… After that, to the Kingdom of Ulster? -->
**Tine:** {pause 16}{font_0}はい､ブルーム王の部下が
シレジアにやってきて
わたし達をむりやり連れ去ったのです‖‖
<!-- lit: [POL] Yes, King Bloom's subordinates came to Silesse and forcibly took us away. -->

そこで母さまは亡くなりました･･･
<!-- lit: [POL] There, Mother {-sama} passed away… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ずいぶんと辛い目にあったのだろうな･･･
<!-- lit: You must have gone through a terribly painful experience… -->
**Tine:** {pause 16}{font_0}はい･･･
ヒルダは母さまを目のかたきにして･･･
<!-- lit: Yes… Hilda {yobisute} made Mother {-sama} the enemy of her eyes {idiom: had it in for her}… -->
‖‖

母さまはわたしのために
たえておられたけど
涙のかわく日はなかったと思います･･･‖
<!-- lit: [POL] Mother {-sama} endured [HON] for my sake, but I think there was not a day her tears dried… -->

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ふぅ･･･そうか･･･
<!-- lit: [sigh] …I see… -->
**Tine:** {pause 16}{font_0}レヴィン様？　･･･どうかされましたか？
<!-- lit: [POL] Lewyn-sama? …Is something the matter [HON]? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん･･･どうしてだ？
<!-- lit: Hm… Why? -->
**Tine:** {pause 16}{font_0}だって､レヴィン様の目に･･･
<!-- lit: Because, in Lewyn-sama's eyes… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}あ､ああ･･･これか･･･
これは汗だ､気にするな･･･
<!-- lit: Ah, yeah… this… This is sweat, don't mind it… -->
{wait_press}

## Villages and Civilians
<!-- trigger: Rescue: civilians 1-6; Visit: villages -->

### Rescue 1
<!-- trigger: Rescue: civilians 1–6 -->

#### `CivilianRescued1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallBoy
{font_0}えっ､解放軍？
うわぁ､来てくれたんだね！
<!-- lit: [CAS] Eh, the Liberation Army? Whoa, you came for us! -->
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallBoy
{font_0}あっ解放軍だ！　うわぁ､かっこいい！！
<!-- lit: Ah, it's the Liberation Army! Whoa, so cool!! -->
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallBoy
{font_0}え？　あなたが聖戦士？
ホント？　ふーん･･･
<!-- lit: [CAS] Eh? You {neutral} are a holy warrior? Really? Hmm… -->
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallGirl
{font_0}あっ､聖戦士さまぁ･･･
あ～ん､恐かったよ～
<!-- lit: Ah, holy warrior-sama… Waaah, I was scared! {childish} -->
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallGirl
{font_0}あなたが解放軍なの？
へぇ～､すてきね･･･
<!-- lit: Are you {neutral} the Liberation Army? {feminine} Oh, how lovely… -->
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianSmallGirl
{font_0}たすけてくれてありがとう
<!-- lit: Thank you for saving me. -->
{wait_press}

### Village 1
<!-- trigger: Visit: villages 1–5 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}ああ､聖戦士様！　
どうか私たちの子供をお助け下さい！！
<!-- lit: [POL] Ah, holy warrior-sama! Please save [HON] our children!! -->
‖

<!-- speaker: Woman -->
子供達が､いけにえに･･･
暗黒神のいけにえにされてしまいます！
<!-- lit: [POL] The children, as ritual sacrifices… They will be made ritual sacrifices to the dark god! -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}クロノスのヒルダ王妃は恐ろしい女だ
<!-- lit: Queen Hilda of Kronos is a terrifying woman. -->
‖

<!-- speaker: Villager -->
暗黒司祭と手を組んで､
子どもたちをむりやり奪い､
泣きさけぶ母親を平気で殺す‖
<!-- lit: Joining hands with the dark priests, she forcibly snatches away the children, and nonchalantly kills the mothers who cry and scream. -->

<!-- speaker: Villager -->
奴は人間ではない
まるで悪魔のような女だ･･･
<!-- lit: She {contempt} is not human. She is a woman just like a devil… -->
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: [ARC] Long ago, the war between the Loptyr Empire and the Twelve Holy Warriors spanned the length of fifteen years,
‖ involving all of this continent, it was waged.
‖ And in the end, by Saint Heim, the incarnation of the dark god, Emperor Gair XVII, was defeated, and at last light returned.
‖ However… the dark god has revived again. O holy warrior, please protect us… -->
{wait_press}

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
{font_0}ユリウス皇子は恐ろしい方です
‖

あの目を見ると
まるで､すい寄せられるように
自分を失ってしまうのです‖

私の友達にも､ユリウス様をしたって
バーハラに行った子がたくさんいます
でも､みんな行方不明になって･･･{wait_press}
<!-- lit: [POL] Imperial Prince Julius is a terrifying person [HON].
‖ When one looks at those eyes, it is as if, like being drawn in, one ends up losing oneself.
‖ Among my friends too, there are many girls who adored Julius-sama and went to Belhalla. But everyone has gone missing… -->

#### `Village5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ユリウス皇子を倒すなど､
今のおまえたちには絶対に不可能じゃ
‖

可哀想だが､
時には犠牲も必要なのじゃよ･･･　
<!-- lit: [ARC] Doing such a thing as defeating Imperial Prince Julius is absolutely impossible for you {direct} now.
‖ It is pitiful, but at times sacrifice is also necessary… -->
{wait_press}

### Village (Magic Ring)
<!-- trigger: Visit: the Magic Ring village -->

#### `VillageMagicRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: [POL] That the rite of ritual sacrifice began is a recent thing.
‖ Until then, I have heard that Emperor Arvis did not permit [HON] it, but what on earth could have happened [HON] to him?
‖ I beg you, since I will present [HON] this Magic Ring to you, please save [HON] the children! -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Arvis
<!-- trigger: Combat: anyone vs Arvis; once (not after Seliph's own pre-fight scene) -->

#### `ArvisBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right OldArvis
{font_0}ふっ､哀れなものどもよ
わが地獄の炎に灼かれるのだ！
<!-- lit: [wry] Pitiable wretches! Be burned in my flames of hell! -->
{wait_press}

### Battle Hilda
<!-- trigger: Combat: anyone vs Hilda; once (not after Tine's, Linda's or Seliph's own scene) -->

#### `HildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}わが父､わが夫､
わが息子のうらみ
･･･思い知れ！！{wait_press}
<!-- lit: My father's, my husband's, my son's grudge… learn it to your cost!! -->

### Battle Morrigan
<!-- trigger: Combat: anyone vs Morrigan; once -->

#### `MorriganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}わが暗黒魔法の恐ろしさ
とくと思い知れ！
<!-- lit: The terror of my dark magic, learn thoroughly [ARC] to your cost! -->
{wait_press}

### Battle Julius
<!-- trigger: Combat: anyone vs Julius; once -->

#### `JuliusBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
{font_0}フフフ･･･イシュタルよ､
私の勝ちだな
<!-- lit: [smug] …Ishtar, it's my win, isn't it. -->
{wait_press}

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}ユリウスさま､
わたしの勝ちのようですね
<!-- lit: [POL] Julius-sama, it seems to be my win, doesn't it. -->
{wait_press}

### Battle Seliph-Arvis
<!-- trigger: Combat: Seliph vs Arvis -->

#### `SeliphArvisBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Seliph
@right OldArvis
**Seliph:** {font_0}アルヴィス皇帝！　
あなたはなぜ私の父を･･･
<!-- lit: Emperor Arvis! Why did you {neutral}… my father… -->
<!-- speaker: Arvis -->
**OldArvis:** {pause 16}セリスか･･･よく来たな
その勇気はほめてやろう
<!-- lit: Seliph, is it… You've done well to come. That courage, I shall praise. -->
‖‖

<!-- speaker: Arvis -->
だが､おまえも
わが炎に灼かれる運命にある
親子ともども哀れなものよ･･･{wait_press}
<!-- lit: However, you {direct} too are fated to be burned by my flames. Parent and child alike, what pitiable things… -->

### Battle Riddell
<!-- trigger: Combat: anyone vs Riddell; once -->

#### `RiddellBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueRiddell
久々にまともな戦ができそうだ
礼を言うぞ
<!-- lit: It looks like I'll be able to have a proper battle for the first time in a while. I thank you. -->
{wait_press}

### Battle Tine-Hilda
<!-- trigger: Combat: Tine (or Linda) vs Hilda, before the fight; once -->

#### `TineLinda_HildaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left HildaCh10
@right Tine
<!-- speaker: Hilda -->
**HildaCh10:** {font_0}ほほほ､これは{child_name Tine}じゃないか
やっぱりあの女の娘だねぇ
恩知らずなところはそっくりだ\
<!-- lit: [CAS] [gloating] Why, if it isn't [Tine/Linda]! Just as expected, you're the daughter of that woman {=Tailtiu or Linda's mother}, aren't you. The ungrateful part is an exact likeness. -->
**Tine:** {pause 16}{font_0}ヒルダ･･･あなたのためにお母さまは！
<!-- lit: Hilda {yobisute}… Because of you {neutral}, Mother {-sama}—! -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}ああ､あの女はめざわりだったからね
いじめて､いじめて､いじめぬいてやった
ほほほ､あの頃は楽しかったねえ･･･\
<!-- lit: [CAS] Ah, that woman was an eyesore, you see. I bullied, and bullied, and bullied her to the utmost. [gloating] Those days were fun, weren't they… -->
**Tine:** {pause 16}{font_0}！　･･･許せない･･･
<!-- lit: ! …Unforgivable… -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}一人前の口をきくんじゃないよ！
おまえのような小娘に何ができる
<!-- lit: [CAS] Don't talk like a grown-up! What can a little girl like you {direct} do? -->
‖

<!-- speaker: Hilda -->
おまえもあの女と同じように
このあたしが地獄に送ってやるよ！！
<!-- lit: You {direct} too, just like that woman, I myself will send to hell!! -->
{wait_press}

### Battle Seliph-Hilda
<!-- trigger: Combat: Seliph vs Hilda; once -->

#### `SeliphHildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right HildaCh10
<!-- speaker: Hilda -->
{font_0}おまえはセリスだね！
<!-- lit: You {direct} are Seliph, aren't you! -->
‖

<!-- speaker: Hilda -->
くっ･･･おまえのために
ブルームやイシュトーは･･･
許さないよ！！{wait_press}
<!-- lit: [gritted] …Because of you {direct}, Bloom and Ishtore… I won't forgive you!! -->

### Battle Zagan
<!-- trigger: Combat: anyone vs Zagan; once -->

#### `ZaganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Zagan
{font_0}ふふふ･･･
おのれの不幸を呪うのだな･･･
<!-- lit: [smug] …Curse your own [ARC] misfortune… -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Arvis
<!-- trigger: Defeated: Arvis -->

#### `DeathQuote/Gen2EnemyNPC/ArvisCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right OldArvis
<!-- speaker: Arvis -->
{font_0}･･･ディアドラ･･･ユリア･･･
<!-- lit: …Deirdre… Julia… -->
{pause 200}\

### Death Hilda
<!-- trigger: Defeated: Hilda -->

#### `DeathQuote/Gen2EnemyNPC/HildaCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}くうっ･･･なんてことだい･･･
ここはひとまず退却するか･･･
<!-- lit: [CAS] [gritted] …What a thing this is… Here, shall I retreat for now… -->
{pause 200}\

### Death Ishtar
<!-- trigger: Defeated: Ishtar -->

#### `DeathQuote/Gen2EnemyNPC/IshtarCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ishtar
{font_0}え？　なぜ･･･
<!-- lit: Eh? Why… -->
{pause 200}\

### Death Julius
<!-- trigger: Defeated: Julius -->

#### `DeathQuote/Gen2EnemyNPC/JuliusCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Julius
遊びは終わりだ､帰るぞ
<!-- lit: Playtime is over, we're going home. -->
{pause 200}\

### Death Morrigan
<!-- trigger: Defeated: Morrigan -->

#### `DeathQuote/Gen2EnemyNPC/Morrigan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}マンフロイ大司教･･･
お許しを･･･
<!-- lit: Hierophant Manfroy… Forgiveness [HON]… -->
{pause 200}\

### Death Riddell
<!-- trigger: Defeated: Riddell -->

#### `DeathQuote/Gen2EnemyNPC/Riddell`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueRiddell
{font_0}ふっ･･･これも天命か･･･
<!-- lit: [wry] …Is this too heaven's decree… -->
{pause 200}\

### Death Zagan
<!-- trigger: Defeated: Zagan -->

#### `DeathQuote/Gen2EnemyNPC/Zagan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Zagan
{font_0}マンフロイ大司教､
お許しあれ･･･
<!-- lit: Hierophant Manfroy, grant forgiveness [HON] [ARC]… -->
{pause 200}\
