# Chapter 10

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans southeast to Thracia. -->
<!-- direction: Seliph's portrait fades in and a marker travels from Thracia to Peruluke. -->

#### `WorldMap1`

{wm_load_portrait WM_PortraitSlot3, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot3, [112, 48]}{font_0}トラキア城を制圧したセリスは
{pause 10}{wmm [76, 107], WMM_Slot6, WMM_ThraciaToPeruluke}{pause 30}{font_0}一路､グランベルを目指して進軍した｡{pause 60}{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot3}{pause 20}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO: Seliph, who had subdued Thracia Castle, marched straight on, aiming for Grannvale. -->

<!-- direction: The camera pans west; **the Miletos region lights up**. -->

#### `WorldMap2`

{wm_highlight WMH_Miletos}帝国の南､ミ⅛レトス地方に到着した
セリスたちが見たものは､‖

かつて､貿易で巨大な富を築き
あらゆる勢力から自由だった都市群が､‖

{wm_clear_highlight}帝国と暗黒教団の支配によって
死に絶えようとする姿だった｡‖
<!-- lit: TODO: What Seliph and his companions saw on reaching the Miletos region, in the south of the Empire, was the sight of the cluster of cities that had once built enormous wealth through trade and been free of every power, about to die out under the rule of the Empire and the Dark Cult. -->

<!-- direction: The portraits of Hilda, Manfroy and Morrigan fade in as each is named. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot1, [160, 96]}{font_0}クロノス城のヒルダ女王は､
‖

その狂気とも思える残虐さで
多くの市民を死に追いやり､‖
<!-- lit: TODO: Queen Hilda of Kronos Castle, with a cruelty that seemed even like madness, drove many citizens to their deaths, -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueManfroy}{wm_fade_in_portrait WM_PortraitSlot2, [96, 48]}{font_0}ミ⅛レトス城のマンフロイ大司教は､
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMorrigan}{wm_fade_in_portrait WM_PortraitSlot3, [32, 80]}{font_0}ラドス城のモリガン司教に命じて‖

容赦のない子供狩りを行っていた｡
<!-- lit: TODO: Archbishop Manfory of Miletos Castle, ordering Bishop Morrigan of Rhodos Castle, was carrying out a merciless child hunt. -->
‖

富も､自由も､希望も､命さえも､
人々の手から失われていった｡‖
<!-- lit: TODO: Wealth, freedom, hope, even life were lost from the people's hands. -->

暗黒教団の儀式のいけにえとして
次々と殺されていく人々を､‖

セリスは見過ごすことなどできなかった｡
<!-- lit: TODO: Seliph could not overlook the people who were being killed one after another as sacrifices in the Dark Cult's rituals. -->
‖

激しい戦いの末に帝国軍を追い払い
<!-- direction: Peruluke is marked and Seliph's portrait fades in; all four portraits fade out at the end. -->
{wmm [182, 84], WMM_Slot6, WMM_Peruluke}{pause 2}{wm_load_portrait WM_PortraitSlot4, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot4, [160, 24]}自由都市ペルルークを救った解放軍を､‖

市民達は歓呼をもって迎えた｡
<!-- lit: TODO: After a fierce battle, having driven off the imperial army, the citizens welcomed with cheers the Liberation Army that had saved the free city of Peruluke. -->
‖

失われつつあったミ⅛レトスの希望は､
解放軍の到来によって‖

ようやく､
息をふきかえそうとしていたのである｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO: Miletos's hope, which had been slipping away, was at last about to draw breath again through the Liberation Army's arrival. -->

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
<!-- lit: TODO: Ishtar, is the plan progressing? -->
**Ishtar:** {pause 16}はっ､着々と･･･
<!-- lit: TODO: Yes, sir. Steadily... -->
{wait_press}
**Julius:** {scroll_all}
ふっ･･･暗黒神へのいけにえか
住民どもは恐れているだろうな
<!-- lit: TODO: Heh... sacrifices to the dark god, then. The residents must be afraid. -->
**Ishtar:** {pause 16}自分の子供が火に焼かれると知って
嘆かぬ親はおりませぬ
特に母親の悲しみは･･･{wait_press}
<!-- lit: TODO: There is no parent who would not grieve on learning that their own child is to be burned by fire. The mother's sorrow, especially... -->
**Julius:** {scroll_all}
ふふっ･･･それでいい
奴らに絶望を与えよ
‖

生きる希望を失った人間は
人形のようにおとなしくなる
ロプト帝国の奴隷にちょうど良い\
<!-- lit: TODO: Heh heh... that is fine. Give them despair. A human who has lost the hope to live becomes docile like a doll. Just right for slaves of the Loptous Empire. -->
**Ishtar:** {pause 16}それで集めた子供はどういたします？
すでにこの城に
入りきらないほどの数になっております{wait_press}
<!-- lit: TODO: And what shall be done with the children collected? Already they have become a number too great to fit into this castle. -->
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
<!-- lit: TODO: Send them to the imperial capital Barhara each time. The children I will educate under me. Even if friends, even if brothers, I will make them hate each other and kill each other. Only those who survive will become the Empire's new subjects as faithful servants of Loptous. -->
**Ishtar:** {pause 16}しか⅛しユリウス様
アルヴィス皇帝はいかがいたします？
‖‖

皇帝は子供狩りだけは
なにがあっても許さぬと･･･
<!-- lit: TODO: But, Lord Julius, what about Emperor Arvis? The Emperor, the child hunt alone, whatever happens, will not permit, he said... -->
‖

**Julius:** 父上？
ふふふ･･･心配はいらぬ
私にまかせておけ･･･‖
<!-- lit: TODO: Father? Heh heh heh... no need to worry. Leave it to me. -->

{close_box}{unload_portrait}
**Ishtar:** ユリウス様･･･
<!-- lit: TODO: Lord Julius... -->
‖

{pause 16}\
@left DialogueHildaChFinal
<!-- speaker: Hilda -->
イシュタル､ユリウス殿下は？
<!-- lit: TODO: Ishtar, where is Prince Julius? -->
**Ishtar:** {pause 16}あ､母上･･･
皇子はバーハラにお帰りになりました
<!-- lit: TODO: Oh, Mother... The prince has returned to Barhara. -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- speaker: Hilda -->
そうか･･･しか⅛しどうなのかねぇ
殿下はおまえをお好きなようだが
お妃にして下さるのかね\
<!-- lit: TODO: I see... But how is it, I wonder. The prince seems fond of you, but will he make you his consort? -->
**Ishtar:** {pause 16}それは･･･
<!-- lit: TODO: That... -->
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
<!-- lit: TODO: Pull yourself together. Our House Frisia is a distinguished house of Grannvale. Besides, I too am from Velthomer, the same as the imperial house. There is no one more suitable than you as the prince's partner. -->
**Ishtar:** {pause 16}はい･･･
<!-- lit: TODO: Yes... -->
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
<!-- lit: TODO: Anyway, Ishtar, my husband Blume and my son Ishtoh were slain by the rebel army, and Ulster's territory was taken by the enemy. Seliph, together with his father, is the hated enemy of our House Frisia. I will meet and strike the rebel army here at Kronos, but you go back to Miletos and make arrangements to send the collected children to the imperial capital. -->
**Ishtar:** {pause 16}はい､母上･･･
<!-- lit: TODO: Yes, Mother... -->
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
<!-- lit: TODO: Lady Hilda, the mages' deployment is finished. But, slipping away in the confusion, some of the children seem to have fled outside the castle. What shall we do? -->

<!-- speaker: Hilda -->
**HildaChFinal:** なんだって！？
おろかなことを･･･ふん､まあいいさ
見せしめに､みんな殺すんだよ‖

ラドス城のリデール将軍に
逃げた子供の処刑をお命じ
<!-- lit: TODO: What did you say?! What a foolish thing... hmph, well, it's fine. As an example, kill them all. Command General Riddell of Rhodos Castle to execute the children who fled. -->
{wait_press}

### Kronos: The Children Who Fled
#### `Opening2`

@left CivilianSmallGirl
@right CivilianSmallBoy
<!-- speaker: Girl -->
**CivilianSmallGirl:** {font_0}ねえ､どこに逃げればいいの？
<!-- lit: TODO: Hey, where should we run to? -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}そんなのわかんないよ
<!-- lit: TODO: I don't know that. -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
でも､それじゃわたしたち･･･
<!-- lit: TODO: But then we... -->
<!-- speaker: Boy -->
**CivilianSmallBoy:** {pause 16}泣くなよ･･･大丈夫だよ
聖戦士さまが､ぼくたちを助けてくれる
そう信じるんだよ{wait_press}
<!-- lit: TODO: Don't cry... it's all right. The Crusader will help us. Believe that. -->
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Girl -->
うん･･･そうよね､聖戦士さま･･･
きっと､きてくれるよね･･･きっと･･･
<!-- lit: TODO: Yeah... that's right, isn't it, Crusader... Surely he'll come for us, won't he... surely... -->
{wait_press}

### Rhodos: Riddell Receives the Order
#### `Opening3`

@left DialogueMorrigan
@right DialogueRiddell
**Morrigan:** {font_0}リデール将軍
クロノスのヒルダ様から出撃のご命令だ
<!-- lit: TODO: General Riddell. An order to sortie from Lady Hilda of Kronos. -->
**Riddell:** {pause 16}そうか､それはありがたいな
こんな仕事は
われら武人のやることではない‖‖

子供狩りは､もうあきあきだ
後はきさまらの好きにしろ
<!-- lit: TODO: I see, that is welcome. This kind of work is not what we warriors do. I am sick of child-hunting. Do as you please with the rest. -->
‖

**Morrigan:** それは残念だったな
今度の仕事は逃げた子供の処刑らしいぞ
<!-- lit: TODO: That is too bad. This time's job is apparently the execution of the children who fled. -->
**Riddell:** {pause 16}な､なんだと･･･
<!-- lit: TODO: Wh-what did you say... -->
{wait_press}
**Morrigan:** {scroll_all}
おまえも帝国の軍人なら
命令には従うしかあるまい
‖

それとも､アルヴィス皇帝を
裏切るつもりか
<!-- lit: TODO: If you too are a soldier of the Empire, you can only obey orders. Or do you intend to betray Emperor Arvis? -->
**Riddell:** {pause 16}･･･いや･･･それはできない
アルヴィス陛下だけは裏切れぬ･･･
わかった･･･やむをえぬ･･･‖‖
<!-- lit: TODO: ...No... that I cannot do. His Majesty Arvis alone I cannot betray... Understood... there is no help for it... -->

{close_box}{unload_portrait}
**Morrigan:** ふっ･･･軍人とはおろかなものよ
<!-- lit: TODO: Heh... soldiers are foolish things. -->
{wait_press}

### Peruluke: Manfroy Takes Julia
#### `Opening4`

@left PortraitDialogueManfroy
@right Julia
**Manfroy:** {font_0}ユリア皇女､さがしたぞ･･･
<!-- lit: TODO: Princess Julia, I have found you... -->
**Julia:** {pause 16}え？　あなたは誰･･･？
<!-- lit: TODO: Eh? Who are you...? -->
{wait_press}
**Manfroy:** {scroll_all}
くくく･･･
ショックで記憶までなくしたようだな
まあいい､わしとともに来い\
<!-- lit: TODO: Heh heh heh... it seems you even lost your memory from the shock. Well, no matter, come with me. -->
**Julia:** {pause 16}いやです､はなして下さい！
<!-- lit: TODO: No! Please let go! -->
{wait_press}
**Manfroy:** {scroll_all}
ふふふ･･･わしにあらがうことは
むだじゃ､あきらめよ
<!-- lit: TODO: Heh heh heh... resisting me is useless; give up. -->
**Julia:** {pause 16}ああ･･･たすけて･･･セリス様･･･
<!-- lit: TODO: Ah... help... Lord Seliph... -->
{wait_press}{play_sfx2b $E2}\

### Peruluke: Lewyn and Seliph
#### `Opening5`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､クロノスから
子供たちが逃げ出したようだ
このままでは殺されてしまうぞ\
<!-- lit: TODO: Seliph, it seems children have escaped from Kronos. As things stand, they will end up killed. -->
**Seliph:** {pause 16}子供たちが！？
わかった､すぐに出撃しよう
一人でも多く助けるんだ{wait_press}
<!-- lit: TODO: The children?! Understood, let us sortie at once. Save as many as even one more. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
だがセリス
ユリアの姿が見えないのだ
さっきから探しているのだが･･･\
<!-- lit: TODO: But, Seliph, Julia is nowhere to be seen. I have been looking since a while ago, but... -->
**Seliph:** {pause 16}ユリアがいない？　どうしてなんだ！！
まさか･･･
<!-- lit: TODO: Julia is not there? Why is that?! Surely not... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ
敵にとらわれたとしか
かんがえられない‖

奴等がなぜユリアをねらうのかは
わからないがな･･･
<!-- lit: TODO: That's right. I can only think she was captured by the enemy. Why they would target Julia, I do not know, but... -->
**Seliph:** {pause 16}くっ･･･ユリア
待っていてくれ､必ず助けに行く！
<!-- lit: TODO: Gh... Julia. Wait for me; I will surely go to save you! -->
{wait_press}

## Riddell's Leisurely Charge
<!-- trigger: Any turn, Rhodos phase, when Riddell's group acts; once -->

#### `RiddellLeisurelyCharge`

@right DialogueRiddell
{font_0}まあ､急ぐ必要はあるまい
全軍､ゆるりと進撃せよ･･･
<!-- lit: TODO: Well, there is no need to hurry. All army, advance at leisure... -->
{wait_press}

## The Game of Julius and Ishtar
<!-- trigger: Julius or Ishtar defeats a unit (the first ends the contest); or Ishtar is defeated before either has -->

#### `JuliusKilledUnit`

@left Julius
@right Ishtar
<!-- direction: Julius on the left, Ishtar on the right. -->
**Julius:** {font_0}ふっ､イシュタル､わたしの勝ちだな
<!-- lit: TODO: Heh, Ishtar, it is my win. -->
**Ishtar:** {pause 16}さすがユリウスさま､お見事です
<!-- lit: TODO: As expected of Lord Julius, splendid. -->
{wait_press}

#### `IshtarKilledUnit`

@left Ishtar
@right Julius
<!-- direction: Ishtar on the left, Julius on the right. -->
**Ishtar:** {font_0}ふふっ､ユリウスさま､
わたしの勝ちですね
<!-- lit: TODO: Heh heh, Lord Julius, it is my win, isn't it. -->
**Julius:** {pause 16}ふっ･･･イシュタルめ､なかなかやる
<!-- lit: TODO: Heh... that Ishtar, she does quite well. -->
{wait_press}

#### `IshtarDied`

@left Julius
@right Ishtar
**Julius:** {font_0}おまえの負けだな､さあ､帰るぞ！
<!-- lit: TODO: It is your loss. Now, we are going home! -->
{wait_press}

## Kronos Seized
<!-- trigger: Seize: Kronos -->

#### `KronosSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､捕らえられていた子供達は？
<!-- lit: TODO: Lewyn, what of the children who were being held? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}すでにミ⅛レトスへ送られたようだ
セリス､ミ⅛レトスの解放を急ごう
子供達が危ない{wait_press}
<!-- lit: TODO: They seem to have already been sent to Miletos. Seliph, let us hurry the liberation of Miletos. The children are in danger. -->

#### `KronosSeizedBeforeRhodos`

{set_text dialogueChapter10KronosSeized}{scroll_all}

<!-- speaker: Lewyn -->
{font_0}ただ⅛し､
ミ⅛レトスへ通じる城門を開けるには
ラドスの城を制圧しなければならないぞ‖
<!-- lit: TODO: However, to open the castle gate that leads to Miletos, we must subdue Rhodos Castle. -->

<!-- speaker: Seliph -->
{left}わかった
次の目標はラドス城の制圧だな
<!-- lit: TODO: Understood. The next objective is the seizure of Rhodos Castle, then. -->
{wait_press}

## Rhodos Seized
<!-- trigger: Seize: Rhodos -->

#### `RhodosSeized`

@left Seliph
@right OldLewyn
**Seliph:** {font_0}･･･まるでゴーストタウンのようだ
<!-- lit: TODO: ...It is just like a ghost town. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}モリガン配下の魔道士が
抵抗した市民を虐殺したのだ･･･
<!-- lit: TODO: Mages under Morrigan massacred the citizens who resisted... -->
{wait_press}
**Seliph:** {scroll_all}
なんということだ･･･
ひどい･･･ひどすぎる！
<!-- lit: TODO: What a thing... Terrible... it is too terrible! -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}セリス､
われらが戦わねばならない理由が
わかっただろう‖‖

帝国の支配では
善良な人々は生きてはいけない
これが､ロプト帝国のやり方なんだ･･･{wait_press}
<!-- lit: TODO: Seliph, you must have understood the reason we must fight. Under the Empire's rule, good people cannot live. This is the Loptous Empire's way... -->

#### `RhodosSeizedAfterKronos`

{set_text dialogueChapter10RhodosSeized}{scroll}

<!-- speaker: Lewyn -->
{font_0}ミ⅛レトスへ通じる城門も
間もなく開くだろう
どうする､セリス？‖
<!-- lit: TODO: The gate leading to Miletos too will open before long. What will you do, Seliph? -->

<!-- speaker: Seliph -->
{left}もちろんミ⅛レトスへ進撃する
子供達が心配だし､
<!-- lit: TODO: Of course we advance on Miletos. We're worried about the children, and -->
それにユリアのことも････\
<!-- lit: TODO: And also about Julia.... -->

<!-- speaker: Lewyn -->
{right}{pause 16}そして､その次はグランベルだ！
<!-- lit: TODO: And after that, Grannvale! -->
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
<!-- lit: TODO: Ishtar. It has been a while. Are you well? -->
**Ishtar:** {pause 16}あっ､皇帝陛下！
どうしてこちらへ？
<!-- lit: TODO: Oh, Your Majesty the Emperor! Why are you here? -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
イシュタル､
この城に集めた子供達を解放しろ
この仕事はおまえとて本意ではあるまい\
<!-- lit: TODO: Ishtar, release the children gathered in this castle. This work is not your true wish either. -->
**Ishtar:** {pause 16}しか⅛し､ユリウス殿下のご命令が･･･
<!-- lit: TODO: But, Prince Julius's order... -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリウスには私から言ってきかす
心配するな
<!-- lit: TODO: I myself will make Julius listen. Do not worry. -->
**Ishtar:** {pause 16}しか⅛し･･･
<!-- lit: TODO: But... -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
これは命令だ､イシュタル
それともおまえは皇帝である私の命令が
きけないとでも言うのか！\
<!-- lit: TODO: This is an order, Ishtar. Or are you saying that you cannot obey the order of me, who am the Emperor?! -->
**Ishtar:** {pause 16}いえ･･･そんな訳では･･･
<!-- lit: TODO: No... it is not that... -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Julius
父上､勝手なことをされては困ります
イシュタルは私の部下なのですよ
<!-- lit: TODO: Father, I cannot have you doing things on your own. Ishtar is my subordinate. -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリウス！　きさま･･･
<!-- lit: TODO: Julius! You... -->
**Julius:** {pause 16}父上はまだお分か⅛りにならぬようだ
････もうお年だから､
そろそろ引退なされてはいかがです？‖‖

それともまだ私を追放しようとでも
思っておられるのですか？
<!-- lit: TODO: It seems Father still does not understand. ... Being already of an age, how about retiring soon? Or do you still think to banish me? -->
‖

<!-- speaker: Arvis -->
**OldArvis:** いや･･･お前に逆らってもムダなことは
わかっている
もう､なにも言わぬ･･･\
<!-- lit: TODO: No... I know that defying you is futile. I will say nothing more. -->
**Julius:** {pause 16}ならばこんなところで
うろうろしていないで
自分の城へ戻られよ‖‖

父上にはシアルフィ城の守備という
大事な仕事があるはずだ！
<!-- lit: TODO: In that case, do not wander about in a place like this; return to your own castle. Father has the important work of defending Chalphy Castle! -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ああ･･････
<!-- lit: TODO: Ah...... -->
‖

{play_sfx2b $E0}{close_box}{unload_portrait}{pause 32}{play_song $7A}\
@left PortraitDialogueManfroy

### Julius and Manfroy
<!-- direction: Manfory's portrait loads on the left. -->
ククク･･･皇帝とは名ばか⅛り･･･
アルヴィス陛下も哀れなものですな
<!-- lit: TODO: Heh heh heh... emperor in name only... His Majesty Arvis too is a pitiful thing. -->
**Julius:** {pause 16}マンフロイか
ユリアの様子はどうだ
記憶は取り戻したのか？{wait_press}
<!-- lit: TODO: Manfory, is it? How is Julia? Has she regained her memory? -->
**Manfroy:** {scroll_all}
シアルフィ城にとらえておりますが
ユリアはすべて思い出したようです
‖

幼いとき､
双子の兄である殿下によって殺されかけ､
‖

そして母親の術によって
城外へとばされたことも･･･
<!-- lit: TODO: I hold her in Chalphy Castle, but Julia seems to have remembered everything: that when she was small she was nearly killed by His Highness, her twin elder brother, and that she was sent flying out of the castle by her mother's magic... -->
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
<!-- lit: TODO: That's right, I disposed of Deirdre. Knowing she would be killed by her own son, that woman submitted docilely to her fate. But wringing out her last strength, she let only her daughter escape. Julia has inherited the power of the god Naga from Deirdre. She must be killed. ...Before it becomes too late. -->
‖

**Manfroy:** しか⅛し､ナーガの聖書は
バーハラに封印されているはず
‖

ユリアにナーガ神が宿るとは
思えませぬが･･･
<!-- lit: TODO: But the holy book of Naga should be sealed in Barhara. I cannot think that the god Naga dwells in Julia... -->
**Julius:** {pause 16}何度も同じ事を言わすな
ナーガの化身､ヘイム王家の血は
この世界から消し去らねばならぬのだ！{wait_press}
<!-- lit: TODO: Do not make me say the same thing again and again. The incarnation of Naga, the blood of the House of Heim, must be wiped from this world! -->
**Manfroy:** {scroll_all}
わか⅛りました
ではわが配下に命じて殺させましょう
<!-- lit: TODO: Understood. Then I shall order my subordinates to have her killed. -->
**Julius:** {pause 16}うむ､ぬかるなよ
私はバーハラに戻らねばならぬのでな
<!-- lit: TODO: Yes, make no mistake. I must return to Barhara. -->
{wait_press}
**Manfroy:** {scroll_all}
はっ､ではこの地は
我ら教団のものが総力をあげて守ります
‖

セリスをしとめて
殿下の御前に差し出しましょう
<!-- lit: TODO: Yes, sir. Then this land we of the cult will defend with all our strength. We will bring Seliph down and present him before His Highness. -->
**Julius:** {pause 16}セリスか･･･
民は光の皇子と呼んでいるそうだな
ふっ､そして私は闇の皇子というわけだ‖‖

ともに皇女ディアドラの子として
グランベルの王位継承権を持っている
バカ者どもが喜びそうな話だな‖
<!-- lit: TODO: Seliph, is it... The people are said to call him the Prince of Light. Heh, and so I am the Prince of Darkness. Both of us, as children of Princess Deirdre, hold the right to the throne of Grannvale. A story the fools would love. -->

**Manfroy:** あの小僧は殺さねばなりません
生か⅛しておけば大きな災いとなります
<!-- lit: TODO: That brat must be killed. If left alive, he will become a great calamity. -->
**Julius:** {pause 16}奴は聖戦士バルドの力しか
受け継いでいないのだろう
‖‖

さほど心配することはあるまいが､
まあいい､おまえの好きにしろ
<!-- lit: TODO: He has probably inherited only the power of the Crusader Baldo. There is no great need to worry, but never mind, do as you like. -->
‖

**Manfroy:** はっ･･･
<!-- lit: TODO: Yes... -->
‖

{close_box}{unload_portrait}{pause 16}\
@left Ishtar
ユリウスさま･･･
<!-- lit: TODO: Lord Julius... -->
**Julius:** {pause 16}イシュタル､
ここは暗黒司祭どもに任せて国へ帰ろう
‖‖

そうだ､
ついでにおまえと二人で遊びたいな
反逆者を一人血祭りに上げる‖

どちらが早く､しとめられるか
腕だめしだ
<!-- lit: TODO: Ishtar, let us leave this place to the dark priests and return to our country. Oh yes, while we're at it, I would like to play with you, the two of us: offer up one rebel as a blood sacrifice. Which of us can bring one down sooner: a test of skill. -->
‖

**Ishtar:** はい､わか⅛りました
そういうことなら喜んで！
<!-- lit: TODO: Yes, understood. If that is the case, gladly! -->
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
<!-- lit: TODO: The game is over; we are going home, Ishtar. -->
**Ishtar:** {pause 16}はい､ユリウスさま
<!-- lit: TODO: Yes, Lord Julius. -->
{wait_press}

### Seize Miletos: Seliph and Lewyn
#### `MiletosSeized`

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､おそかったようだな
子供達はグランベルに
連れ去られたようだ\
<!-- lit: TODO: Seliph, it seems we were too late. The children seem to have been taken away to Grannvale. -->
**Seliph:** {pause 16}なんてことだ･･･くっ･･･
<!-- lit: TODO: What a thing... gh... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
悔やんでいてもしかたがない
‖

ミ⅛レトス海峡の橋も
まもなく修復される
シアルフィに進撃しよう\
<!-- lit: TODO: Regretting will not help. The bridge of the Miletos kaibaku will also be repaired before long. Let us advance on Chalphy. -->
**Seliph:** {pause 16}シアルフィ･･･父上の国･･･
<!-- lit: TODO: Chalphy... my father's country... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだ､民はおまえが帰ってくるのを
待ち望んでいるはずだ
こんなところでグズグズしていられない\
<!-- lit: TODO: That's right. The people must be waiting eagerly for you to return. We can't dawdle in a place like this. -->
**Seliph:** {pause 16}そうだね
いこう､シアルフィへ！
<!-- lit: TODO: Yes. Let us go, to Chalphy! -->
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
<!-- lit: TODO: Priest Palmarch, take the children and flee from this castle. -->
**Palmarch:** {pause 16}え！？　逃がしてくださるのですか！
<!-- lit: TODO: Eh?! You will let us escape?! -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
うむ､まもなくバーハラから
ユリウスの配下が来る
そうなれば手おくれだ､早く逃げろ\
<!-- lit: TODO: Yes. Before long Julius's men will come from Barhara. If that happens it will be too late. Flee quickly. -->
**Palmarch:** {pause 16}は､はい！
ありがとうございます､アルヴィス陛下
<!-- lit: TODO: Y-yes! Thank you, Your Majesty Arvis. -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
それと､これをおまえに預けておく
<!-- lit: TODO: And also, I leave this in your keeping. -->
**Palmarch:** {pause 16}こ､これは･･･
<!-- lit: TODO: Th-this is... -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
おまえはかつてシグルドの側近だったな
ならばこれが何を意味しているか
わかるだろう\
<!-- lit: TODO: You were formerly Sigurd's close aide. In that case you will understand what this means. -->
**Palmarch:** {pause 16}は､はい･･･
<!-- lit: TODO: Y-yes... -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- direction: Julia's portrait loads on the right. -->
<!-- speaker: Arvis -->
ならば行け､子供達を頼ん⅛だぞ！
<!-- lit: TODO: Then go. I leave the children to you! -->
{right}{close_box}{unload_portrait}{pause 16}\
@right Julia

### Arvis and Julia
おとうさま･･･
<!-- lit: TODO: Father... -->
{wait_press}
**OldArvis:** {scroll_all}
<!-- speaker: Arvis -->
ユリア､おまえにはすまない事をした
私を憎んでいるだろうな･･･許してくれ
<!-- lit: TODO: Julia, I have done you a wrong. You must hate me... forgive me. -->
**Julia:** {pause 16}そんな！　
わたしはおとうさまを
憎んだことなど一度だってありません‖‖

おとうさまはおやさしい方です！
<!-- lit: TODO: No! I have never hated Father, not even once. Father is a kind person! -->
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
<!-- lit: TODO: I was a fool, not knowing that I was being used by Manfory. And when I noticed, it had already become beyond my control. Julius is the reincarnation of the dark god Loptous. He killed my dearest wife... and even you... -->
**Julia:** {pause 16}あのとき､おかあさまは
最後の力をふりしぼって､ワープの術で
わたしを逃がしてくださいました‖‖

わたしはその時のショックで記憶を失い､
そのあとレヴィンさんに助けられて･･･
‖

でも､おかあさまは
ユリウスにいさまに･･･
今でも思い出すのは辛いのです･･･‖
<!-- lit: TODO: At that time, Mother, wringing out her last strength, let me escape with warp magic. I lost my memory from the shock of that moment, and was afterwards helped by Mr. Lewyn... But Mother... by Brother Julius... even now it is painful to remember. -->

<!-- direction: Manfory's portrait loads on the right. -->
<!-- speaker: Arvis -->
**OldArvis:** ユリア､いろいろと話をしたいのだが
もう時間がない
‖

お前もパルマーク司祭と共に逃げなさい
ここにいては危険だ
<!-- lit: TODO: Julia, I would like to talk with you about many things, but there is no more time. You too, flee together with Priest Palmarch. It is dangerous to stay here. -->
{play_sfx2b $E0}{pause 16}{right}{close_box}{unload_portrait}{play_song $7A}\
@right PortraitDialogueManfroy

### Manfroy Takes Julia
そうはいきませぬな
ユリアどのは､わしとともに
ヴェルトマーにおいでいただく‖‖

もし皇帝陛下が
ユリウス殿下の命にそむけば
ユリアどのには死んでいただく‖
<!-- lit: TODO: That will not do. Lady Julia will come with me to Velthomer. If His Majesty the Emperor defies Prince Julius's command, Lady Julia will have to die. -->

<!-- speaker: Arvis -->
**OldArvis:** な､なんだと！
ユリアを人質にするとでも言うのか！
きさまは､わしを何だと思っている！\
<!-- lit: TODO: Wh-what! Do you mean to make Julia a hostage?! What do you think I am?! -->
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
<!-- lit: TODO: Heh heh heh, until when do you intend to be emperor? You are already nothing but Lord Julius's servant. If you do not wish to taste more pain, obey Lord Julius's orders silently. The children you let escape will all have to die too, no doubt. Ho ho ho... -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait loads on the right. -->
おとうさま！！
<!-- lit: TODO: Father!! -->
‖

<!-- speaker: Arvis -->
**OldArvis:** ユリア･･･
私にはおまえを守ってやる力がない･･･
だから･･･このサークレットを受け取れ‖

これはおまえの母の形見
そして･･･おまえを守る最後の･･･
<!-- lit: TODO: Julia... I do not have the strength to protect you. Therefore... take this circlet. It is your mother's keepsake. And... the last thing that protects you... -->
‖

{close_box}{unload_portrait}
@left PortraitDialogueManfroy
<!-- direction: Manfory's portrait is on the left. -->
なにをグダグダと言っておる！
さあ､はやく来るのだ！！
<!-- lit: TODO: What are you rambling about! Come now, quickly! -->
**Julia:** {pause 16}ああっ､おとうさま･･･
<!-- lit: TODO: Ah, Father... -->
{wait_press}

### The Children on the Road
#### `ChalphySpawn2`

@right DialoguePalmarch
<!-- direction: Palmarch's portrait on the right. -->
{font_0}は､はやくにげるのじゃ！
<!-- lit: TODO: H-hurry, flee quickly! -->
‖

@left CivilianSmallGirl
<!-- speaker: Girl -->
でも司祭様､これ以上はいけません！
<!-- lit: TODO: But Lord Priest, we cannot go any further! -->
‖

{close_box}{unload_portrait}
@left CivilianSmallBoy
<!-- direction: The boy's portrait loads on the left. -->
<!-- speaker: Boy -->
暗黒司祭が追いかけてくるよ
ぼくたち死んじゃうの！？
<!-- lit: TODO: The dark priests are coming after us. Are we going to die?! -->
**Palmarch:** {pause 16}大丈夫じゃ
セリス様がきっと助けて下さる
聖戦士さまを信じるのじゃ！{wait_press}
<!-- lit: TODO: It is all right. Lord Seliph will surely save us. Believe in the Crusader! -->

## Palmarch Gives Seliph Tyrfing
<!-- trigger: Talk: Seliph → Palmarch; once -->
<!-- setting: EXT. MAP — TALK -->

#### `SeliphPalmarchTalk`

@left Seliph
@right DialoguePalmarch
**Seliph:** 司祭様､おけがはありませんか？
<!-- lit: TODO: Lord Priest, are you not hurt? -->
**Palmarch:** {pause 16}おお､これはセリス様！
お待ちしておりましたぞ
‖‖

これをおわたしするまではと
がんばっておりました
さあ､これをお受け下さい‖
<!-- lit: TODO: Oh, this is Lord Seliph! I have been waiting for you. I held out, thinking, until I hand this over. Now, please accept this. -->

**Seliph:** こ､これは！？
<!-- lit: TODO: Th-this is...?! -->
**Palmarch:** {pause 16}シアルフィ家の家宝
聖剣ティルフィングです
<!-- lit: TODO: The family treasure of House Chalphy: the holy sword Tyrfing. -->
{wait_press}
**Seliph:** {scroll_all}
でも､どうしてこれをあなたが･･･
<!-- lit: TODO: But why do you have this... -->
**Palmarch:** {pause 16}それにはいろいろと訳があるのですが
ある方との約束で
申し上げられないのです･･･{wait_press}
<!-- lit: TODO: There are various reasons for it, but because of a promise with a certain person, I cannot tell you... -->
**Seliph:** {scroll_all}
そうですか･･･わか⅛りました
でも感謝いたします
‖

これがティルフィングなのですね
確かに力がみなぎってくるようです･･･
<!-- lit: TODO: Is that so... I understand. But I am grateful. So this is Tyrfing. Certainly power seems to be surging into me... -->
**Palmarch:** {pause 16}セリス様､一刻もはやく
シアルフィ城を取り戻して下さい
‖‖

街のものは皇子のお帰りになる日を
長い間心待ちにしていたのです
<!-- lit: TODO: Lord Seliph, please retake Chalphy Castle as quickly as you can. The townspeople have long been awaiting the day of the prince's return. -->
‖

**Seliph:** はい､この聖剣さえあれば
なにも恐れるものなどありません
ご安心下さい､司祭様！{wait_press}
<!-- lit: TODO: Yes, as long as I have this holy sword there is nothing to fear. Please rest easy, Lord Priest! -->

## Seliph at Sea: Deirdre and Sigurd
<!-- trigger: Reaches: one of three marked sea areas (Seliph), after Seliph has killed Arvis; once -->
<!-- setting: EXT. MAP — AT SEA -->
<!-- direction: The box opens on the left with no portrait, so the first speaker is a voice only. Sigurd's portrait appears after a close, a sound effect. -->

#### `SeliphAtSea`

@right Seliph
<!-- speaker: Voice (unseen; Deirdre) -->
{left}{open_box}{font_0}セリス･･･､セリス････
<!-- lit: TODO: Seliph..., Seliph.... -->
**Seliph:** {pause 16}{font_0}だ､誰だ？　ぼくの名前を呼ぶのは？
<!-- lit: TODO: Wh-who is it? Who is calling my name? -->
{wait_press}{left}{scroll_all}

<!-- speaker: Voice (unseen; Deirdre) -->
{font_0}･･･セリス･････大きくなって･･･
<!-- lit: TODO: ...Seliph..... you have grown... -->
**Seliph:** {pause 16}{font_0}も､もしか⅛して母上！？
母上なのですか？
<!-- lit: TODO: P-perhaps... Mother?! Is it Mother? -->
{wait_press}{play_song $54}{pause 20}{left}{scroll_all}

<!-- speaker: Deirdre -->
{load_portrait PortraitDialogueGhostDeirdre}{font_0}･･･こんなに立派に育って･･･
レヴィン様に感謝しなくては･････
‖

･･･セリス､仲間を､お友達を大切にね
･･･いつでも感謝のきもちを
忘れないように････\
<!-- lit: TODO: ...You have grown up so splendidly... I must thank Lord Lewyn..... Seliph, cherish your comrades, your friends. Always do not forget a feeling of gratitude.... -->
**Seliph:** {pause 16}{font_0}･･･は､はい････母上！
{pause 30}私はついにアルヴィス皇帝を倒しました！
{pause 20}父上の無念をはらしたのです！{wait_press}
<!-- lit: TODO: Y-yes... Mother! I have at last defeated Emperor Arvis! I have avenged Father's bitter regret! -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}そう････､
じゃあユリウスとユリアは････
<!-- lit: TODO: I see...., then Julius and Julia.... -->
**Seliph:** {pause 25}{font_0}ユリウスとユリア！？
母上は､どうして二人を
ごぞんじなのですか？{wait_press}
<!-- lit: TODO: Julius and Julia?! Why does Mother know the two of them? -->
**GhostDeirdre:** {scroll_all}
<!-- speaker: Deirdre -->
{font_0}･･････
<!-- lit: TODO: ...... -->
**Seliph:** {pause 25}母上･･･？
<!-- lit: TODO: Mother...? -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 40}\
@left GhostSigurd
<!-- direction: Sigurd's portrait loads on the left. -->
<!-- speaker: Sigurd -->
{font_0}セリス
<!-- lit: TODO: Seliph. -->
{play_song $53}{pause 20}\
**Seliph:** {pause 30}{font_0}あなたは？
まさか･･･父上！？
<!-- lit: TODO: Who are you? Surely... Father?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリス､思い上がってはならぬ
アルヴィスが倒れたのは
おまえの力ではない･･･\
<!-- lit: TODO: Seliph, you must not be conceited. That Arvis fell is not by your power... -->
**Seliph:** {pause 25}{font_0}えっ､父上･･･それはいったい！？
<!-- lit: TODO: Eh, Father... what on earth is that?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
<!-- speaker: Sigurd -->
{font_0}セリスよ､人の悲しみを知れ
真実は一つだけではない
‖

それがわからなければ
この戦いは無意味となろう･･･
<!-- lit: TODO: Seliph, know the sorrow of people. The truth is not only one. If you do not understand that, this war will become meaningless... -->
{pause 30}{unload_portrait}
**Seliph:** {pause 25}{font_0}ち､父上！　待って下さい！
<!-- lit: TODO: F-Father! Please wait! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Deirdre (voice only) -->
{close_box}{pause 16}{open_box}{font_0}･･･からだには気をつけるのですよ･･･
<!-- lit: TODO: ...Take care of your body... -->
**Seliph:** {pause 25}母上･･･
<!-- lit: TODO: Mother... -->
{wait_press}

## Chalphy Seized: the Ending
<!-- trigger: Seize: Chalphy -->

### Ending
#### `Ending`

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､よくやった
ほら､みてみろ
<!-- lit: TODO: Seliph, well done. Look, try looking. -->
‖

市民達がおまえの帰還をいわって
大勢つめかけてきている
みんな本当にうれしそうだぞ\
<!-- lit: TODO: The citizens, celebrating your return, have come crowding in great numbers. Everyone really looks happy. -->
**Seliph:** {pause 16}うん､そうだね
これが祖国なんだね
とても暖かなきもちがする‖‖
<!-- lit: TODO: Yeah, that's right. This is [our] homeland, isn't it. I have a very warm feeling. -->

でもまだ心からは喜べない･･･
<!-- lit: TODO: But I still cannot rejoice from the heart... -->
‖

**OldLewyn:** ユリアが心配なんだな
セリスは彼女のことが好きなのか？
<!-- lit: TODO: You're worried about Julia, aren't you. Seliph, do you like her? -->
**Seliph:** {pause 16}そんなのじゃないけど･･･
<!-- lit: TODO: It's not something like that, but... -->
{wait_press}
**OldLewyn:** {scroll_all}
街の者の話では
彼女はマンフロイ司教に
連れられて行ったらしい‖
<!-- lit: TODO: According to the townspeople's talk, she was apparently taken away by Bishop Manfroy. -->

たぶんグランベルのどこかに
連れ去られたのだろうな
<!-- lit: TODO: She was probably abducted to somewhere in Grannvale, I suppose. -->
**Seliph:** {pause 16}レヴィン､アルヴィス皇帝は倒れ､
父上の無念も晴らすことができた
でも､なぜかむなしいんだ{wait_press}
<!-- lit: TODO: Lewyn, Emperor Arvis has fallen, and I was also able to clear Father's bitter regret. Yet, for some reason, it feels hollow. -->
**OldLewyn:** {scroll_all}
それはこの戦いが
まだ終わっていないからだ
<!-- lit: TODO: That is because this battle has not yet ended. -->
‖

それどころか
本当の戦いはこれから始まる
<!-- lit: TODO: Far from it— the true battle begins from here on. -->
‖

そしてこの聖戦が終わったとき､
おまえは初めて
すべての真実を知ることになるだろう{wait_press}
<!-- lit: TODO: And when this holy war has ended, you will for the first time come to know all of the truth. -->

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
<!-- lit: TODO: Elder Sister, what is the matter? You look a little tired, but... -->
**Altena:** {pause 16}{font_0}あ､リーフ･･･
いいえ､なんでもないの
気にしないで{wait_press}
<!-- lit: TODO: Oh, Leif... no, it is nothing. Don't worry about it. -->
**Leif:** {scroll_all}
{font_0}それならいいのですが･･･
‖

私でできることなら
どんな事でも言ってください
姉上のお力になりたいのです\
<!-- lit: TODO: If that is so, it is fine, but... If it is something I can do, please tell me anything. I want to be of help to you, Elder Sister. -->
**Altena:** {pause 16}{font_0}ありがとう､リーフ･･･実はね､
アリオーンの事をかんがえていたの
<!-- lit: TODO: Thank you, Leif... the truth is, I was thinking about Arion. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}やはり､そうでしたか･･･
アリオーン王子は
何者かに連れ去られたそうですね\
<!-- lit: TODO: As I thought, that was it... I hear Prince Arion was taken away by someone. -->
**Altena:** {pause 16}連れ去ったのは
ユリウス皇子だそうです･･･
<!-- lit: TODO: The one who took him away is, I hear, Prince Julius... -->
{wait_press}
**Leif:** {scroll_all}
帝国のユリウス皇子が！？
でもいったい何のために？
<!-- lit: TODO: The Empire's Prince Julius?! But what on earth for? -->
**Altena:** {pause 16}{font_0}たぶん､味方に引き入れるためでしょう
<!-- lit: TODO: Probably in order to draw him in as an ally. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}それでは､
またトラキア騎士団との戦いに
なるのですか？\
<!-- lit: TODO: Then will it become a fight with the Thracian knights again? -->
**Altena:** {pause 16}{font_0}ええ､このままでは･･･
私は残念でなりません･･･
<!-- lit: TODO: Yes, if things go on as they are... I cannot help feeling regret... -->
{wait_press}
**Leif:** {scroll_all}
{font_0}でも姉上､私はよかったと思います
<!-- lit: TODO: But, Elder Sister, I think it is good. -->
**Altena:** {pause 16}{font_0}えっ･･･どうして？
<!-- lit: TODO: Eh... why? -->
{wait_press}
**Leif:** {scroll_all}
{font_0}だって
アリオーンは死んでいなかったのだし
それならまだ希望はあるでしょう‖

姉上､大丈夫ですよ
時がたてば､すべてうまくいきます
どうかあきらめないでください\
<!-- lit: TODO: Because Arion was not dead, was he; so there is still hope. Elder Sister, it will be all right. Everything will go well as time passes. Please do not give up. -->
**Altena:** {pause 16}{font_0}リーフ･･･ありがとう､
なんだか元気がでてきました
<!-- lit: TODO: Leif... thank you. Somehow I have begun to feel better. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}よかった､姉上の悲しそうなお姿は
見ているだけでも辛いのです
‖

姉上には幸せになってほしい
そのためなら､
私はどんな事だっていたします！{wait_press}
<!-- lit: TODO: I'm glad. Even just seeing your sad figure is painful. I want you to be happy, Elder Sister. For that, I will do anything! -->

### Talk Shannan-Seliph
<!-- trigger: Talk: Shannan → Seliph -->

#### `ShannanSeliphTalk`

@left Shannan
@right Seliph
**Shannan:** {font_0}セリスは強くなったな
さすがシグルド殿とディアドラ様の子だ
もう私など足下にもおよばない\
<!-- lit: TODO: Seliph has grown strong. As expected of the child of Lord Sigurd and Lady Deirdre. I am no longer even at your feet. -->
**Seliph:** {pause 16}{font_0}それもシャナンのおかげだよ
‖‖

小さいころに
あなたが剣を教えてくれたから
私はここまで強くなれたんだ‖
<!-- lit: TODO: That too is thanks to Shannan. Because you taught me the sword when I was small, I was able to become this strong. -->

**Shannan:** {font_0}ふっ･･･おまえというヤツは･･･
<!-- lit: TODO: Heh... you are quite a fellow... -->
**Seliph:** {pause 16}{font_0}シャナンは少しつかれているようだ
私の力をわけてあげられると
いいのだけど･･･{wait_press}
<!-- lit: TODO: Shannan seems a little tired. I wish I could share my strength with you... -->
**Shannan:** {scroll_all}
{font_0}おいおい､
私まで年寄り扱いするつもりか
これでもまだ若いのだぞ\
<!-- lit: TODO: Hey, hey, do you intend to treat even me as an old man? I am still young, I will have you know. -->
**Seliph:** {pause 16}{font_0}あっ､すまない､そんなつもりでは･･･
<!-- lit: TODO: Oh, sorry, I did not mean it like that... -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}ふふっ､いいさ
そのきもちはありがたく
もらっておこう{wait_press}
<!-- lit: TODO: Heh heh, it is fine. That feeling I will gratefully take. -->

### Talk Coirpre-Altena
<!-- trigger: Talk: Coirpre → Altena -->

#### `CoirpreCharlot_AltenaTalk`

@left Coirpre
@right Altena
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様､おケガはありませんか
<!-- lit: TODO: Lady Altena, do you have any injuries? -->
**Altena:** {pause 16}{font_0}あら､{child_name Coirpre}
ありがとう､私は大丈夫です
<!-- lit: TODO: Oh my, [Coirpre/Charlot]. Thank you, I am fine. -->
‖‖

あなたこそ気を付けてね､
無理をしてはダメよ
<!-- lit: TODO: You especially be careful, okay? Pushing yourself is no good. -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}あの･･･アルテナ様
<!-- lit: TODO: Um... Lady Altena. -->
**Altena:** {pause 16}えっ､なあに？
<!-- lit: TODO: Eh, what is it? -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}ボク､アルテナ様に
マジックシールドをかけてあげたい
<!-- lit: TODO: I want to cast Magic Shield on you, Lady Altena. -->
**Altena:** {pause 16}私は魔法防御が低いから
心配してくれているのね
<!-- lit: TODO: Because my magic defense is low, you are worrying for me, aren't you. -->
‖‖

でも､あの呪文は危険なのでしょう
いいのよ{child_name Coirpre}‖
<!-- lit: TODO: But that spell is dangerous, isn't it? It's fine, [Coirpre/Charlot]. -->

きもちはうれしいけど､
あなたを危険な目にあわせたくありません
<!-- lit: TODO: Your feelings make me happy, but I do not want to put you in harm's way. -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}アルテナ様は母のいないボクを
可愛がってくださいました
<!-- lit: TODO: Lady Altena, you cherished me, who has no mother. -->
‖

<!-- speaker: Coirpre / Charlot -->
お願いです！
ボクにも何かお手伝いさせてください！！\
<!-- lit: TODO: Please! Let me also help with something!! -->
**Altena:** {pause 16}{child_name Coirpre}{font_0}･･･わか⅛りました
あなたのきもち､ありがたくいただくわ
<!-- lit: TODO: [Coirpre/Charlot]... I understand. Your feelings, I will gratefully accept. -->
‖‖

でも約束よ､絶対に無理はしないでね
約束を守れると誓える？
<!-- lit: TODO: But it's a promise, okay? Never overdo it, alright? Can you swear that you can keep the promise? -->
‖

<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {font_0}はい！　約束します
絶対に無理はしませんから！
<!-- lit: TODO: Yes! I promise. Because I will never overdo it! -->
**Altena:** {pause 16}{font_0}じゃあ､お願いします
よろしくね､{child_name Coirpre}{wait_press}
<!-- lit: TODO: Well then, please do. I'm counting on you, [Coirpre/Charlot]. -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
{font_0}はい､わか⅛りました
<!-- lit: TODO: Yes, I understand. -->
‖

<!-- speaker: Coirpre / Charlot -->
･･･偉大なるブラギの神よ
この者に､
大いなる神の力を与えたまへ･･･{wait_press}
<!-- lit: TODO: ...O great god Bragi, upon this person, deign to bestow the great power of the god... -->

### Talk Febal-Lana
<!-- trigger: Talk: Febal (or Asaello) → Lana (or Muirne) -->

#### `FebalAsaello_LanaMuirneTalk`

@left Febal
@right Lana
<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}おまえ･･･
きゃしゃな体して､大したヤツだな
恐くないのか？\
<!-- lit: TODO: You... Having such a slender body, you're quite something. Aren't you scared? -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}恐くないと言えばウソになるわ
でも､とらわれた子供達の事を思うと
じっとしてられないもの{wait_press}
<!-- lit: TODO: If I said I'm not scared, it would be a lie. But when I think of the captured children, I just can't sit still. -->
**Febal:** {scroll_all}
<!-- speaker: Febal / Asaello -->
{font_0}ふーん､子供が好きなのか
<!-- lit: TODO: Hmm, so you like children? -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}うん､大好きよ
<!-- lit: TODO: Yeah, I love them. -->
‖‖

<!-- speaker: Lana / Muirne -->
{child_name Febal}は親を失った子供達を
育てていたのだってね､
立派なことだと思うわ‖
<!-- lit: TODO: [Febal/Asaello] was raising children who lost their parents, I heard— I think that's an admirable thing. -->

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}そんなんじゃないよ･･･
{child_name Patty}に言われてしかたなくさ
別に子供が好きなわけじゃない\
<!-- lit: TODO: It's not like that... [Patty/Daisy] told me to, so I had no choice. It's not like I particularly like kids. -->
<!-- speaker: Lana / Muirne -->
**Lana:** {pause 16}{font_0}ふふっ､ウソばっか⅛り
わたし見たのよ
<!-- lit: TODO: Hehe, nothing but lies. I saw it, you know. -->
‖‖

<!-- speaker: Lana / Muirne -->
あなたが解放軍に参加して国を出るとき
小さい子供達はみんな､
すがりついて泣いていたわ‖
<!-- lit: TODO: When you joined the Liberation Army and left the country, all the little children were clinging to you and crying. -->

<!-- speaker: Lana / Muirne -->
子供達は
あなたを父親のように思っていた
<!-- lit: TODO: The children thought of you like a father. -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}よ､よせよ･･･
俺は､ただ･･･
俺はもう行くぜ､じゃあな！{pause 48}{scroll}
<!-- lit: TODO: S-stop it... I just... I'm going now, see ya! -->

{close_box}{unload_portrait}
<!-- speaker: Lana / Muirne -->
**Lana:** {font_0}ふふっ､{child_name Febal}ったら･･･
<!-- lit: TODO: Hehe, [Febal/Asaello], honestly... -->
{wait_press}

### Talk Lester-Patty
<!-- trigger: Talk: Lester (or Deimne) → Patty (or Daisy) -->

#### `LesterDeimne_PattyDaisyTalk`

@left Lester
@right Patty
<!-- speaker: Lester / Deimne -->
**Lester:** {font_0}よお､{child_name Patty}
あいかわらず元気だな
<!-- lit: TODO: Hey, [Patty/Daisy], as usual [you're] energetic, aren't you. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}あら､{child_name Lester}
大きなお世話だわ
<!-- lit: TODO: Oh my, [Lester/Deimne], [that's] big meddling (none of your business). -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ほら､また突っかかる
おまえの悪いくせだぜ
<!-- lit: TODO: Look, [you] snap back again [it's] your bad habit, y'know. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そういう{child_name Lester}こそ
あたしをか⅛らかってばか⅛りじゃない
<!-- lit: TODO: Saying that, [Lester/Deimne] yourself are only ever teasing me, aren't you! -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ､そうだっけ？
<!-- lit: TODO: Huh, was that so? -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}そうよ､{child_name Lester}は
あたしを女だとは思ってないんでしょ
<!-- lit: TODO: That's right, [Lester/Deimne] doesn't think of me as a woman, right? -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}あれ？
{child_name Patty}って女だったのか？
<!-- lit: TODO: Huh? [Patty/Daisy] was a woman? -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}{font_0}！　･･･バカ！！
<!-- lit: TODO: ! ...Idiot!! -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
{font_0}ごめんごめん､ジョークだよ
ほら､怒るなって･･･
‖

俺､おまえのこと､気になるか⅛らさ
それでついな･･･すまん
<!-- lit: TODO: Sorry, sorry, [it's] a joke! Come on, don't get mad... I, [about] you, [you're] on my mind, y'know so unconsciously... sorry. -->
<!-- speaker: Patty / Daisy -->
**Patty:** {pause 16}気になるってどういうことよ！
<!-- lit: TODO: What do [you] mean by "on [your] mind"! -->
{wait_press}
**Lester:** {scroll_all}
<!-- speaker: Lester / Deimne -->
鈍いヤツだな！
好きなんだよっ､おまえの事が！！
<!-- lit: TODO: [You're] a dense one, aren't you! [I] love [you], you!! -->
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
<!-- lit: TODO: Lord Leif, the towns of the Miletos region, even though [I] had heard [they] were very prosperous places, have become so utterly desolate... -->
**Leif:** {pause 16}{font_0}うん･･･帝国の支配が
ここまでひどいとは思わなかった
‖‖

このあたりは
いろいろな品物が集まる商業都市だから､
‖

平和なときなら
きっとにぎやかだったろうな
<!-- lit: TODO: Yeah... the Empire's rule, [I] didn't think [it] was this terrible. Around here is a commercial city where various goods gather, so, if [it] were a peaceful time, [it] would surely have been lively, wouldn't it. -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}ええ､私は子供の頃あこがれていました
ミ⅛レトスの美しい街なみや
そこで売られるめずらしい品物･･･‖

きっとステキだろうなって･･･
<!-- lit: TODO: Yes, when I was a child [I] was yearning [for it]: Miletos's beautiful townscape and the rare goods sold there... [thinking] "it must surely be wonderful..." -->
**Leif:** {pause 16}{child_name Nanna}{font_0}･･･この戦いが終わったら､
平和になったら､
二人でもう一度この街に来ようよ{wait_press}
<!-- lit: TODO: [Nanna/Jeanne]... when this battle ends, when [it] becomes peaceful, let's come to this town once more, the two of us! -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}え･･･？
<!-- lit: TODO: Huh...? -->
**Leif:** {pause 16}父上たちはね､二人でこの街に来て
パールでできたかわいいティアラを
母上に買ってあげられたそうだ{wait_press}
<!-- lit: TODO: Father and the others, you see, came to this town as a pair, and a cute tiara made of pearl, [he] apparently bought for Mother. -->
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}はい･･･
<!-- lit: TODO: Yes... -->
**Leif:** {pause 16}{font_0}だから､きみにも･･･
<!-- lit: TODO: So, for you too... -->
{wait_press}
**Nanna:** {scroll_all}
<!-- speaker: Nanna / Jeanne -->
{font_0}リーフ様･･････
<!-- lit: TODO: Lord Leif...... -->
**Leif:** {pause 16}{font_0}はは､私は何を言ってるのだろう
とにかく今は､
一日も早く帝国を倒さなければね‖‖

{child_name Nanna}､もう少しの辛抱だ
がんばってくれ！
<!-- lit: TODO: Haha, what am I saying, I wonder. Anyway, right now, [we] must defeat the Empire even one day sooner, right. [Nanna/Jeanne], [it's] just a little more endurance. Hang in there! -->
‖

<!-- speaker: Nanna / Jeanne -->
**Nanna:** {font_0}はい！　リーフ様！！
<!-- lit: TODO: Yes! Lord Leif!! -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`

@left Oifey
@right Seliph
**Oifey:** {font_0}セリス様､ミ⅛レトス海峡をわたれば
そこはもうシアルフィ公国です
<!-- lit: TODO: Lord Seliph, if we cross the Miletos Strait, there is already the Duchy of Chalphy. -->
**Seliph:** {pause 16}{font_0}シアルフィ公国･･･父上の祖国か､
オイフェはなつか⅛しいだろう
<!-- lit: TODO: The Duchy of Chalphy... Father's homeland, huh— Oifey must feel nostalgic. -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}ええ､もちろんです
シアルフィには
たくさんの思い出があります‖
<!-- lit: TODO: Yes, of course. In Chalphy, there are many memories. -->

シグルド様やエスリン様のこと
それにノイッシュやアレクなど
若い騎士達ともよく遊びました‖
<!-- lit: TODO: Things of Lord Sigurd and Lady Ethlyn, and also Naoise and Alec and such— I often played with the young knights too. -->

みんなやさしい人達ばか⅛りでしたから
<!-- lit: TODO: Because everyone was nothing but kind people. -->
**Seliph:** {pause 16}{font_0}ふーん･･･
でも私にはわからないな
一度も行ったことがないからね{wait_press}
<!-- lit: TODO: Hmm... But I don't understand it, you know— because I've never been there even once. -->
**Oifey:** {scroll_all}
{font_0}そうですね
セリス様はアグストリアで生まれて
シレジアとイザークで成長されました‖
<!-- lit: TODO: That is so. Lord Seliph was born in Augustria and grew up in Silesse and Isaach. -->

かんがえてみればグランベルには
一度も足をふみ入れた事がないわけです
<!-- lit: TODO: Come to think of it, into Grannvale, it is the case that you have never set foot even once. -->
**Seliph:** {pause 16}{font_0}うん､でもなんだか不思議だな
その私がグランベルの皇子だなんて･･･
なんだかみんなをだましているみたいだ{wait_press}
<!-- lit: TODO: Yeah, but somehow it's strange— that I of all people am a prince of Grannvale... somehow it feels like I'm deceiving everyone. -->
**Oifey:** {scroll_all}
皇子のおきもちはわか⅛ります
しか⅛し力を持たない人々のきもちも
わかってあげるべきです‖
<!-- lit: TODO: I understand the Prince's feelings. However, the feelings of the people who do not hold power as well, you ought to understand for them. -->

彼らは長い間､
帝国の圧政にもがき苦しみ
{play_sfx2b $E1}救世主が現れるのを待ち望んでいました\
<!-- lit: TODO: For a long time, they writhed and suffered under the Empire's tyranny, and had been eagerly awaiting a savior to appear. -->
**Seliph:** {pause 16}{font_0}その救世主が私だとでも？
<!-- lit: TODO: Are you saying that savior is me? -->
{wait_press}{play_song $87}\
**Oifey:** {scroll_all}
{font_0}ええ､人々は英雄シグルドの再来を願い
<!-- lit: TODO: Yes—the people wish for the return of the hero Sigurd, -->
‖

彼が皇女ディアドラとの間に
もうけたという伝説の子に
そのイメージを重ねているのです\
<!-- lit: TODO: onto the legendary child whom he is said to have begotten with Princess Deirdre, they are superimposing that image. -->
**Seliph:** {pause 16}伝説の子か･･･
私は人々の熱狂がときどき恐くなる
まるで神を見るような目で私を見る･･･{wait_press}
<!-- lit: TODO: The legendary child, huh... Sometimes I grow afraid of the people's fervor— they look at me with eyes as if looking at a god... -->
**Oifey:** {scroll_all}
帝国の支配が
それだけ過酷だったと言うことです
<!-- lit: TODO: It means that the Empire's rule was just that harsh. -->
‖

たとえばこのミ⅛レトスでも､
幼い子供達は親から引き離され
逆らう者は皆殺しの目にあっている‖
<!-- lit: TODO: For example, even in this Miletos, young children are torn away from their parents, and those who defy them meet a fate of wholesale slaughter. -->

これは悪魔の仕業です
人間のすることではありません
<!-- lit: TODO: This is the work of demons; it is not something human beings do. -->
**Seliph:** {pause 16}{font_0}オイフェもアルヴィス皇帝が
暗黒神⅛ロプトウスだと思っているのか
<!-- lit: TODO: Does Oifey also think that Emperor Arvis is the Dark God Loptous? -->
{wait_press}
**Oifey:** {scroll_all}
人々はそう思っているようですが､
私はちがいます
<!-- lit: TODO: The people seem to think so, but I am different [i.e., I think otherwise]. -->
**Seliph:** {pause 16}{font_0}では､マンフロイがロプトウスと？
<!-- lit: TODO: Then, that Manfroy is Loptous? -->
{wait_press}
**Oifey:** {scroll_all}
皇子･･･とにかく急がねばなりません
暗黒神は確実に目覚めつつあります
<!-- lit: TODO: Prince... at any rate, we must hurry. The Dark God is surely awakening. -->
‖

人々が聖戦士として皇子をたたえるなら
皇子はそのさけびに応えねばなりません
<!-- lit: TODO: If the people praise the Prince as a Crusader, the Prince must answer that cry. -->
{wait_press}

### Talk Seliph-Fee
<!-- trigger: Talk: Seliph → Fee -->

#### `SeliphFeeTalk`

@left Seliph
@right Fee
**Seliph:** {font_0}フィー､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: TODO: Fee, it seems Lewyn has something to talk to you about. Since I'll be going over there, you should take your time talking. -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- direction: OldLewyn enters on left. -->
<!-- speaker: Lewyn -->
{font_0}フィー､おまえも強情なヤツだな
そんなところはフュリーにそっくりだ
<!-- lit: TODO: Fee, you're a stubborn one too, aren't you. That sort of part is the spitting image of Erinys. -->
**Fee:** {pause 16}{font_0}！　････
<!-- lit: TODO: ! .... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}そう怒るな､
おまえを無視していたのは悪かった
あやまるよ\
<!-- lit: TODO: Don't get so angry— ignoring you was my fault. I apologize. -->
**Fee:** {pause 16}{font_0}お父さまは､ひどすぎます！！
リボーのお城で初めてお父さまを見た時
わたしは自分の目をうたがいました‖‖
<!-- lit: TODO: Father, you are way too cruel!! When I saw Father for the first time at Ribaut Castle, I doubted my own eyes. -->

うれしくて･･･
涙が出てきて止まりませんでした･･･
<!-- lit: TODO: I was so happy... tears came out and wouldn't stop... -->
‖

それなのにお父さまは､
何ひとつ声をかけてくださらなかった
<!-- lit: TODO: Even so, Father didn't say even a single word to me. -->
‖

わたしがどんなにさみしかったか
お父さまにわか⅛りますか！
<!-- lit: TODO: How lonely I was— does Father understand?! -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}それでおまえも
気付かないふりをしていたのか
<!-- lit: TODO: And so you too were pretending not to notice? -->
**Fee:** {pause 16}{font_0}わたしは決めたの
お父さまから話してくださるまで
絶対にがまんしようって･･･{wait_press}
<!-- lit: TODO: I decided— until Father spoke to me first, I would absolutely endure it... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ふっ･･･困ったヤツだ･･･
<!-- lit: TODO: Heh... what a troublesome one... -->
**Fee:** {pause 16}{font_0}まあ！　･･･そんな事を言うのなら
もう口をきいてあげないわ！！
<!-- lit: TODO: Oh! ...If you're going to say things like that, I won't speak to you anymore!! -->
‖‖

お父さまがそんな人だから
フュリーおかあさまは･･･
<!-- lit: TODO: Because Father is that kind of person, Mother Erinys... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}フィー､
フュリーの事は悪かったと思っている
<!-- lit: TODO: Fee, I do feel sorry about Erinys. -->
‖

<!-- speaker: Lewyn -->
だがな､それは俺達夫婦の問題だ
おまえたちが口を出すことではない！
<!-- lit: TODO: Listen though—that is a matter between us as husband and wife. It is not something for you children to butt into! -->
**Fee:** {pause 16}{font_0}お父さま！！
<!-- lit: TODO: Father!! -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
今はこの戦いに
勝ち抜くことだけをかんがえろ
わかったな､フィー！{wait_press}
<!-- lit: TODO: Right now, think only of winning through this battle. Got it, Fee! -->

### Talk Seliph-Lene
<!-- trigger: Talk: Seliph → Lene -->

#### `SeliphLeneTalk`

@left Seliph
@right Lene
**Seliph:** {font_0}リーン､レヴィンがきみに話があるそうだ
私は向こうに行ってるから
ゆっくり話すといい‖
<!-- lit: TODO: Lene, it seems Lewyn has something to talk to you about. Since I'll be over there, you should talk at your leisure. -->

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}リーン､あまりむちゃはするなよ
美しい顔にキズでもつけたら
男どもが嘆くからな\
<!-- lit: TODO: Lene, don't do anything too reckless, okay? If you were to even get a scratch on that beautiful face, the menfolk would lament, you know. -->
**Lene:** {pause 16}{font_0}ねっ､レヴィンさん
あたしの母さんのこと､
ごぞんじありませんか？{wait_press}
<!-- lit: TODO: Hey, Lewyn-san, about my mother, don't you know anything? -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん？
なぜ私がおまえの母親を知っていると？
<!-- lit: TODO: Hm? Why [do you think] that I know your mother? -->
**Lene:** {pause 16}{font_0}だってレヴィンさんは
何でもごぞんじだから
<!-- lit: TODO: Because Lewyn-san knows everything. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
母親のことが知りたいのか？
<!-- lit: TODO: Do you want to know about your mother? -->
**Lene:** {pause 16}{font_0}はい！　それに父さんのことも
<!-- lit: TODO: Yes! And about my father too. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}リーン､おまえはおまえだ
両親のことなど気にするな
ただ､一つだけ教えてやろう‖
<!-- lit: TODO: Lene, you are you. Don't worry about things like your parents. Only, I'll tell you just one thing. -->

<!-- speaker: Lewyn -->
おまえの両親は本気で愛し合い
おまえという子をもうけた
その事にいつわりはない‖
<!-- lit: TODO: Your parents genuinely loved each other and had a child called you. In that fact there is no falsehood. -->

<!-- speaker: Lewyn -->
悲しい別れはあったが
今もおまえを見守っている
<!-- lit: TODO: Though there was a sad parting, even now they are watching over you. -->
**Lene:** {pause 16}{font_0}あたし･･･
幼いころから､いつも誰かに
見守られているような気がしていた‖‖
<!-- lit: TODO: I... Since I was little, always by someone I had the feeling of being watched over. -->

あれはやはり､父さんだったの？
でも生きているのなら､
どうして姿を見せてくれないの！‖
<!-- lit: TODO: Was that really my father after all? But if he's alive, why won't he show himself to me! -->

あたしはずっと待っているのに､
さみしくてたまらないのに･･･
<!-- lit: TODO: Even though I've been waiting all this time, even though I'm so lonely I can't bear it... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}リーン･･･
<!-- lit: TODO: Lene... -->
{wait_press}

### Talk Seliph-Tine
<!-- trigger: Talk: Seliph → Tine -->

#### `SeliphTineTalk`

@left Seliph
@right Tine
**Seliph:** {font_0}ティニー､
レヴィンがきみに話があるそうだ
<!-- lit: TODO: Tine, it seems Lewyn has something to talk to you about. -->
‖

私は向こうに行ってるから
ゆっくり話すといい
<!-- lit: TODO: Since I'll be over there, you should talk at your leisure. -->
‖

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{font_0}ティニー､
ヒルダはおまえの伯母だったな
戦いは辛いか？\
<!-- lit: TODO: Tine, Hilda was your aunt, wasn't she? Is the fighting painful? -->
**Tine:** {pause 16}{font_0}いえ､ヒルダ様は
とても恐ろしい方でしたから･･･
<!-- lit: TODO: No, because Lady Hilda was a very terrifying person... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}しいたげられたのか？
<!-- lit: TODO: Were you mistreated/oppressed? -->
**Tine:** {pause 16}{font_0}はい､何度も口汚くののしられて､
叩かれました
わたしの母さまを裏切り者だと言って･･･{wait_press}
<!-- lit: TODO: Yes, many times I was foul-mouthedly cursed at, and beaten. Saying that my mother was a traitor... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}ティニーの母親はティルテュだったな･･･
<!-- lit: TODO: Tine's mother was Tailtiu, wasn't she... -->
**Tine:** {pause 16}{font_0}はい､バーハラの戦いのあと
アーサー兄様と共にシレジアに逃れて
そこでわたしを生みました‖‖
<!-- lit: TODO: Yes, after the Battle of Belhalla, together with elder brother Arthur she fled to Silesse, and gave birth to me there. -->

父上は亡くなられたそうです･･･
<!-- lit: TODO: It seems Father passed away... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}そうか･･･そのあとアルスター王国に？
<!-- lit: TODO: I see... After that, to the Kingdom of Ulster? -->
**Tine:** {pause 16}{font_0}はい､ブルーム王の部下が
シレジアにやってきて
わたし達をむりやり連れ去ったのです‖‖
<!-- lit: TODO: Yes, King Bloom's subordinates came to Silesse and forcibly took us away. -->

そこで母さまは亡くなりました･･･
<!-- lit: TODO: There, Mother passed away... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ずいぶんと辛い目にあったのだろうな･･･
<!-- lit: TODO: You must have gone through terribly painful experiences... -->
**Tine:** {pause 16}{font_0}はい･･･
ヒルダは母さまを目のかたきにして･･･
<!-- lit: TODO: Yes... Hilda made Mother her bitter target... -->
‖‖

母さまはわたしのために
たえておられたけど
涙のかわく日はなかったと思います･･･‖
<!-- lit: TODO: Mother, for my sake, endured it, but I think there was not a day her tears dried... -->

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ふぅ･･･そうか･･･
<!-- lit: TODO: *Sigh*... Is that so... -->
**Tine:** {pause 16}{font_0}レヴィン様？　･･･どうかされましたか？
<!-- lit: TODO: Lord Lewyn? ...Has something happened? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}うん･･･どうしてだ？
<!-- lit: TODO: Hm... Why [do you ask]? -->
**Tine:** {pause 16}{font_0}だって､レヴィン様の目に･･･
<!-- lit: TODO: Because, in Lord Lewyn's eyes... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}あ､ああ･･･これか･･･
これは汗だ､気にするな･･･
<!-- lit: TODO: Ah, yeah... this?... This is sweat, don't mind it... -->
{wait_press}

## Villages and Civilians
<!-- trigger: Rescue: civilians 1-6; Visit: villages -->

### Rescue 1
<!-- trigger: Rescue: civilians 1–6 -->

#### `CivilianRescued1`

@right CivilianSmallBoy
{font_0}えっ､解放軍？
うわぁ､来てくれたんだね！
<!-- lit: TODO: Huh, the Liberation Army? Whoa, you came for us! -->
{wait_press}

#### `CivilianRescued2`

@right CivilianSmallBoy
{font_0}あっ解放軍だ！　うわぁ､かっこいい！！
<!-- lit: TODO: Ah, it's the Liberation Army! Whoa, so cool!! -->
{wait_press}

#### `CivilianRescued3`

@right CivilianSmallBoy
{font_0}え？　あなたが聖戦士？
ホント？　ふーん･･･
<!-- lit: TODO: Huh? You're a Crusader? Really? Hmm... -->
{wait_press}

#### `CivilianRescued4`

@right CivilianSmallGirl
{font_0}あっ､聖戦士さまぁ･･･
あ～ん､恐かったよ～
<!-- lit: TODO: Ah, Sir/Lady Crusader... Waaah, I was scared~ -->
{wait_press}

#### `CivilianRescued5`

@right CivilianSmallGirl
{font_0}あなたが解放軍なの？
へぇ～､すてきね･･･
<!-- lit: TODO: Are you the Liberation Army? Ohh~, how lovely... -->
{wait_press}

#### `CivilianRescued6`

@right CivilianSmallGirl
{font_0}たすけてくれてありがとう
<!-- lit: TODO: Thank you for saving me. -->
{wait_press}

### Village 1
<!-- trigger: Visit: villages 1–5 -->

#### `Village1`

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}ああ､聖戦士様！　
どうか私たちの子供をお助け下さい！！
<!-- lit: TODO: Ah, Holy Crusader! Please save our children!! -->
‖

<!-- speaker: Woman -->
子供達が､いけにえに･･･
暗黒神のいけにえにされてしまいます！
<!-- lit: TODO: The children, as sacrifices... They will be made sacrifices to the Dark God! -->
{wait_press}

#### `Village2`

@right Civilian2
<!-- speaker: Villager -->
{font_0}クロノスのヒルダ王妃は恐ろしい女だ
<!-- lit: TODO: Queen Hilda of Kronos is a terrifying woman. -->
‖

<!-- speaker: Villager -->
暗黒司祭と手を組んで､
子どもたちをむりやり奪い､
泣きさけぶ母親を平気で殺す‖
<!-- lit: TODO: Joining hands with the Dark Priests, she forcibly snatches away the children, and nonchalantly kills the mothers who cry and scream. -->

<!-- speaker: Villager -->
奴は人間ではない
まるで悪魔のような女だ･･･
<!-- lit: TODO: That creature is not human. She's a woman just like a demon... -->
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
<!-- lit: TODO: Long ago, the war between the Loptrian Empire and the Twelve Crusaders spanned the length of fifteen years, involving everything on this continent, it was waged. And at the end, by Saint Heim, the incarnation of the Dark God, Emperor Galle XVII, was felled, and at last light returned. But... the Dark God has revived again. O Crusaders, please protect us... -->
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
<!-- lit: TODO: Prince Julius is a terrifying person. When one looks at those eyes, it is as if, like being drawn in, one ends up losing oneself. Among my friends too, there are many girls who adored Lord Julius and went to Belhalla. But everyone has gone missing... -->

#### `Village5`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ユリウス皇子を倒すなど､
今のおまえたちには絶対に不可能じゃ
‖

可哀想だが､
時には犠牲も必要なのじゃよ･･･　
<!-- lit: TODO: Doing something like defeating Prince Julius is absolutely impossible for you as you are now. It is pitiful, but at times sacrifices are also necessary... -->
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
<!-- lit: TODO: That the ritual of sacrifice began is a recent thing. Until then, I hear that Emperor Arvis did not permit it, but what on earth could have happened to him? I beg you, since I will present this Magic Ring to you, please save the children! -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Arvis
<!-- trigger: Combat: anyone vs Arvis; once (not after Seliph's own pre-fight scene) -->

#### `ArvisBattleQuote`

@right OldArvis
{font_0}ふっ､哀れなものどもよ
わが地獄の炎に灼かれるのだ！
<!-- lit: TODO: Hmph, pitiful wretches! Be burned in my hellfire! -->
{wait_press}

### Battle Hilda
<!-- trigger: Combat: anyone vs Hilda; once (not after Tine's, Linda's or Seliph's own scene) -->

#### `HildaBattleQuote`

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}わが父､わが夫､
わが息子のうらみ
･･･思い知れ！！{wait_press}
<!-- lit: TODO: My father's, my husband's, my son's grudge ...feel it to your core!! -->

### Battle Morrigan
<!-- trigger: Combat: anyone vs Morrigan; once -->

#### `MorriganBattleQuote`

@right DialogueMorrigan
{font_0}わが暗黒魔法の恐ろしさ
とくと思い知れ！
<!-- lit: TODO: The terror of my dark magic, thoroughly learn [it] to your cost! -->
{wait_press}

### Battle Julius
<!-- trigger: Combat: anyone vs Julius; once -->

#### `JuliusBattleQuote`

@right Julius
{font_0}フフフ･･･イシュタルよ､
私の勝ちだな
<!-- lit: TODO: Hehehe... Ishtar, [it's] my win, isn't it. -->
{wait_press}

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`

@right Ishtar
{font_0}ユリウスさま､
わたしの勝ちのようですね
<!-- lit: TODO: Lord Julius, [it] seems to be my win, doesn't it. -->
{wait_press}

### Battle Seliph-Arvis
<!-- trigger: Combat: Seliph vs Arvis -->

#### `SeliphArvisBattleQuote`

@left Seliph
@right OldArvis
**Seliph:** {font_0}アルヴィス皇帝！　
あなたはなぜ私の父を･･･
<!-- lit: TODO: Emperor Arvis! Why did you [do that to] my father... -->
<!-- speaker: Arvis -->
**OldArvis:** {pause 16}セリスか･･･よく来たな
その勇気はほめてやろう
<!-- lit: TODO: Seliph, is it... You've done well to come. I shall praise that courage of yours. -->
‖‖

<!-- speaker: Arvis -->
だが､おまえも
わが炎に灼かれる運命にある
親子ともども哀れなものよ･･･{wait_press}
<!-- lit: TODO: However, you too are fated to be burned by my flames. Father and son alike, what pitiful things... -->

### Battle Riddell
<!-- trigger: Combat: anyone vs Riddell; once -->

#### `RiddellBattleQuote`

@right DialogueRiddell
久々にまともな戦ができそうだ
礼を言うぞ
<!-- lit: TODO: It looks like I'll be able to have a proper battle for the first time in a while. I thank you. -->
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
<!-- lit: TODO: Hohoho, if it isn't [Tine/Linda]! Just as expected, you're that woman's daughter, aren't you? The ungrateful part is an exact likeness. -->
**Tine:** {pause 16}{font_0}ヒルダ･･･あなたのためにお母さまは！
<!-- lit: TODO: Hilda... Because of you, Mother—! -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}ああ､あの女はめざわりだったからね
いじめて､いじめて､いじめぬいてやった
ほほほ､あの頃は楽しかったねえ･･･\
<!-- lit: TODO: Ah, that woman was an eyesore, you see. I bullied, and bullied, and bullied her to the utmost. Hohoho, those days were fun, weren't they... -->
**Tine:** {pause 16}{font_0}！　･･･許せない･･･
<!-- lit: TODO: ! ...Unforgivable... -->
{wait_press}
**HildaCh10:** {scroll_all}
<!-- speaker: Hilda -->
{font_0}一人前の口をきくんじゃないよ！
おまえのような小娘に何ができる
<!-- lit: TODO: Don't talk like a grown-up! What can a little girl like you do? -->
‖

<!-- speaker: Hilda -->
おまえもあの女と同じように
このあたしが地獄に送ってやるよ！！
<!-- lit: TODO: You too, just like that woman, I myself will send you to hell!! -->
{wait_press}

### Battle Seliph-Hilda
<!-- trigger: Combat: Seliph vs Hilda; once -->

#### `SeliphHildaBattleQuote`

@right HildaCh10
<!-- speaker: Hilda -->
{font_0}おまえはセリスだね！
<!-- lit: TODO: You're Seliph, aren't you! -->
‖

<!-- speaker: Hilda -->
くっ･･･おまえのために
ブルームやイシュトーは･･･
許さないよ！！{wait_press}
<!-- lit: TODO: Kh... Because of you, Bloom and Ishtore... I won't forgive you!! -->

### Battle Zagan
<!-- trigger: Combat: anyone vs Zagan; once -->

#### `ZaganBattleQuote`

@right Zagan
{font_0}ふふふ･･･
おのれの不幸を呪うのだな･･･
<!-- lit: TODO: Hahaha... Curse your own misfortune... -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Arvis
<!-- trigger: Defeated: Arvis -->

#### `DeathQuote/Gen2EnemyNPC/ArvisCh10`

@right OldArvis
<!-- speaker: Arvis -->
{font_0}･･･ディアドラ･･･ユリア･･･
<!-- lit: TODO: ...Deirdre... Julia... -->
{pause 200}\

### Death Hilda
<!-- trigger: Defeated: Hilda -->

#### `DeathQuote/Gen2EnemyNPC/HildaCh10`

@right DialogueHildaChFinal
<!-- speaker: Hilda -->
{font_0}くうっ･･･なんてことだい･･･
ここはひとまず退却するか･･･
<!-- lit: TODO: Kuu... What a thing this is... Shall I retreat for now here... -->
{pause 200}\

### Death Ishtar
<!-- trigger: Defeated: Ishtar -->

#### `DeathQuote/Gen2EnemyNPC/IshtarCh10`

@right Ishtar
{font_0}え？　なぜ･･･
<!-- lit: TODO: Eh? Why... -->
{pause 200}\

### Death Julius
<!-- trigger: Defeated: Julius -->

#### `DeathQuote/Gen2EnemyNPC/JuliusCh10`

@right Julius
遊びは終わりだ､帰るぞ
<!-- lit: TODO: Playtime is over, we're going home. -->
{pause 200}\

### Death Morrigan
<!-- trigger: Defeated: Morrigan -->

#### `DeathQuote/Gen2EnemyNPC/Morrigan`

@right DialogueMorrigan
{font_0}マンフロイ大司教･･･
お許しを･･･
<!-- lit: TODO: Archbishop Manfroy... Forgiveness... -->
{pause 200}\

### Death Riddell
<!-- trigger: Defeated: Riddell -->

#### `DeathQuote/Gen2EnemyNPC/Riddell`

@right DialogueRiddell
{font_0}ふっ･･･これも天命か･･･
<!-- lit: TODO: Hmph... Is this also heaven's decree... -->
{pause 200}\

### Death Zagan
<!-- trigger: Defeated: Zagan -->

#### `DeathQuote/Gen2EnemyNPC/Zagan`

@right Zagan
{font_0}マンフロイ大司教､
お許しあれ･･･
<!-- lit: TODO: Archbishop Manfroy, please forgive me... -->
{pause 200}\
