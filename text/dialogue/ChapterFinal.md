# Final Chapter

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans north to Grannvale. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}セリスたちの長い旅もようやく
その最後の時を迎えようとしていた｡‖

解放軍の活躍は､
帝国の圧政にあえぐ人々を勇気づけ､‖

各地で住民が蜂起した｡
‖
<!-- lit: Seliph and his people's long journey was at last about to meet its final hour. The Liberation Army's exploits encouraged the people groaning under the Empire's oppression, and the residents rose up everywhere. -->

<!-- direction: The camera pans north; **Silesse lights up**. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Silesse}{font_0}まず最初にシレジアが住民の手に戻り､
{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: First of all, Silesse returned to the hands of its residents, -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Agustria}{font_0}そして次に､アグストリアが
解放軍に呼応して兵を挙げた｡{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: and next, Augustria took up arms in response to the Liberation Army. -->

<!-- direction: The camera pans back to Grannvale. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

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
<!-- lit: But in the Grannvale homeland still, the elite knight corps were preserved: the Axe Knights, the Grau Ritter, led by Prince Brian of Dozel; the Bow Knights, the Bairigitter, led by Prince Scipio of Yngvi; the Thunder Knights, the Gelb Ritter and others, led by Queen Hilda of Frisia. And in Belhalla, Ishtar and the demon prince Julius were keeping an eerie stillness, commanding the mysterious Twelve Demon Generals. More than a year since the uprising at Isaach, the Twelve Crusaders had been split into light and dark, and a tragic war went on with kin striking kin. And now, the last holy war has begun... -->

## The Opening
<!-- act: Edda -->
<!-- trigger: Chapter start -->
<!-- setting: INT. VELTHOMER CASTLE — HALLWAY BACKDROP -->
<!-- direction: The map reloads at Chalphy (red units arrive), the camera scrolls, song plays, and the castle name Chalphy is shown in blue before plays over the throne backdrop. -->

### Velthomer: Julius, Manfroy, Julia
#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Julius
@right PortraitDialogueManfroy
<!-- direction: Julius on the left, Manfroy on the right. The scene opens on this box. -->
**Julius:** 父上は死んだか･･･
<!-- lit: Has Father died... -->
**Manfroy:** {pause 16}皇帝などもはや無用の人間
殺す手間がはぶけたというものです
{wait_press}
<!-- lit: The Emperor is by now a person of no use. It's what you'd call the trouble of killing him being saved. -->
**Julius:** {scroll_all}
ふっ､父上も哀れなものよ
きさまに利用されるだけ利用されて
用が無くなれば無惨にすてられるか\
<!-- lit: Heh, Father too is a pitiable thing. Used for all he was worth by you, and when the use is gone, cruelly thrown away. -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}すべては殿下の御為です
‖‖

アルヴィス卿は
ロプトの血を受け継ぎながら
帝国の再興には反対されておりました‖

卿は炎の聖戦士ファラの気質を
強くお持ちでしたから
いずれは殿下に敵対されたでしょう‖
<!-- lit: It is all for His Highness's sake. Lord Arvis, though he inherited Loptous's blood, was opposed to restoring the Empire. The Lord had strongly the temperament of Fjalar, the crusader of fire, so sooner or later he would have been hostile to Your Highness. -->

<!-- direction: Julius on the left. -->
**Julius:** わかっているさ､ところで､
反乱軍はシアルフィまで来たそうだな
帝都の守りは大丈夫なのか？\
<!-- lit: I know. By the way, I hear the rebel army has come as far as Chalphy. Is the defence of the imperial capital all right? -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}ご安心ください､シアルフィの奪回は
エッダのロダン司祭と
ドズルのブリアン公子に命じてあります‖‖

ご心配にはおよびません
‖
<!-- lit: Please be at ease: the retaking of Chalphy I have ordered of Priest Rodin of Edda and Lord Brian of Dozel. There is no need to worry. -->

<!-- direction: Julius on the left. -->
**Julius:** そうか･･･
ところでユリアはどうしている？
<!-- lit: I see... By the way, what of Julia? -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}この城の牢にとらえております
だれか､ユリア皇女を連れてこい！
‖‖
<!-- lit: I have her caught in a cell of this castle. Someone, bring Princess Julia! -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait appears on the right, with no other portrait. -->
････････
<!-- lit: ........ -->
‖

<!-- direction: Julius on the left (the box opens before Julia's reply). -->
**Julius:** ユリア､久しぶりだな
私をおぼえているか
<!-- lit: Julia, it's been a while. Do you remember me? -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}ユリウス兄様････
<!-- lit: Brother Julius.... -->
{wait_press}
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ほおー､おぼえているのか
お前が消えてから
もう七年にもなるというのに\
<!-- lit: Oh? You remember. It's been seven years already since you vanished. -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}すべてを思い出しました
まるで､きのうのことのように･･･
{wait_press}
<!-- lit: I remembered everything. Just like it was yesterday... -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ふふふ､それはよかったな
優しかった母上のことも思い出したか
<!-- lit: Hee hee hee, that's good. Did you also remember our gentle mother? -->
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
<!-- lit: ...Who are you? When that time, Hierophant Manfroy brought the eerie black scripture... everything changed. My gentle brother vanished from that day on, and what was left behind was only a child of the devil with a terrible power. You took not only Mother but even my brother from me. Who on earth are you? Why do you torment us! -->

<!-- direction: Julius on the left. -->
**Julius:** 私はロプト一族の力を受け継ぐ者
この世界の支配者なのだ
‖

ユリアよ
わが宿敵ナーガの力を受け継ぐ者として
お前にはここで死んでもらわねばならぬ{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: I am one who inherits the power of the Loptous clan; I am the ruler of this world. Julia, as one who inherits the power of Naga, my mortal enemy, you must die here. -->
@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right, with no speaker tag after the swap. -->
お待ちくださいユリウス様
この娘にはまだ使いようがあります
あとのことは私めにおまかせください{wait_press}
<!-- lit: Please wait, Lord Julius. This girl still has uses. Leave the rest to me. -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
なにか面白いことでも
かんがえたようだな
わかった､私はバーハラに引き上げる‖

後のことはお前にまかそう
ただ⅛し油断はするなよ！
{wait_press}
<!-- lit: You seem to have thought of something amusing. Very well, I'll withdraw to Belhalla. I leave the rest to you. Just, don't be careless! -->

### Edda: Rodin's Orders
#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueRodin
<!-- direction: Rodin on the right, no other portrait. -->
{font_0}ユリウス殿下のご命令だ
僧兵隊､傭兵隊はこの地を死守せよ！
‖

混成騎士団は
シアルフィ城を奪回するのだ！！
{wait_press}
<!-- lit: It is Prince Julius's command. Monk troops and mercenary troops, hold this land to the death! The mixed knight corps, retake Chalphy Castle! -->

### Chalphy: Lewyn Tells Seliph the Secret of the Dragon Tribes
#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}いよいよだなセリス
最後の聖戦が始まる
<!-- lit: At last, Seliph. The final holy war begins. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖戦？　これが･･･
<!-- lit: The holy war? This is... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､
ユリウスはロプト一族の末裔として
暗黒帝国の再興をくわだてている‖

なんとしてもくい止めねばならない
<!-- lit: Yes. Julius, as a descendant of the Loptous clan, is plotting to rebuild the Dark Empire. We must stop it at any cost. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}レヴィン､
あなたは何もかも知っているのですね
‖‖

話してください
いったいどういう事なのです！
<!-- lit: Lewyn, you know everything, don't you. Tell me. What on earth is this about! -->
‖

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** すまないセリス
いままでおまえに隠していたことは謝る
‖

私はこの十数年､
世界の真理を探るために旅をしてきた
そして大きな秘密にたどり着いたのだ\
<!-- lit: I'm sorry, Seliph. I apologise for what I've hidden from you until now. For these ten-odd years I have travelled to search for the truth of the world, and I have reached a great secret. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}秘密･･･？
<!-- lit: A secret...? -->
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
<!-- lit: Bishop Gare, the founder of the Loptous Empire, in his youth is said to have crossed the sea and travelled the world. His purpose was to drink the living blood of a certain legendary creature and gain a power beyond humans. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}まさか古代竜族の生き血！？
でも､そんなのは迷信でしょう！
<!-- lit: Surely the living blood of the ancient dragon tribe!? But that's a superstition, isn't it! -->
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
<!-- lit: But... the Bishop Gare who came back from his journey had a strange power. Gare, who was an ambitious man by nature, used that power to sway the young people and built an army of devils that moved as he pleased. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では暗黒神⅛ロプトウスというのは？
<!-- lit: Then what is the dark god Loptous? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
たぶん古代竜族の一人なのだろう
そして､ガレの子孫には
その竜族の血が受け継がれている‖

ロプト族の悪しき力は
竜族の力に他ならない
<!-- lit: Probably one of the ancient dragon tribe. And Gare's descendants carry the blood of that tribe. The evil power of the Loptous people is nothing other than the power of the dragon tribe. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では､我々の先祖である聖戦士とは･･･
<!-- lit: Then the crusaders, who are our ancestors... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
伝説ではダーナの砦で
解放軍の十二人の戦士に
神々が降臨したといわれている‖

しか⅛し･･･
<!-- lit: In the legend it is said that at the fortress of Dana the gods descended upon the twelve warriors of the Liberation Army. But... -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}しか⅛し？
<!-- lit: But...? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリス､この続きはまた後にしよう
今は敵の攻撃に備えねばならない
<!-- lit: Seliph, let's leave the rest for later. Now we must prepare against the enemy's attack. -->
{wait_press}

## Edda Seized: Claude's Children
<!-- trigger: Seize: Edda -->
<!-- direction: Lewyn on the left, Seliph on the right. -->

#### `EddaSeized`
<!-- box: map/default (224px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}エッダか･･･
クロード神父が生きていれば
喜ばれただろうに･･･\
<!-- lit: Edda, huh... If Father Claude were alive, he would surely have been pleased. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ええ･･･クロード様も
父上を助ける為に亡くなられたのですね
でも神父さまの子は･･･{wait_press}
<!-- lit: Yes... Lord Claude, too, died to help Father. But Father's child... -->

#### `EddaSeizedClaudeChildren`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
{set_text dialogueChapterFinalEddaSeized}{left}{scroll_all}

{font_0}ああ､{asmc rlASMCChapterFinalEddaSeizedClaudeChildrenStart}{font_0}エッダを正しく導くだろう
‖

この国の住民にとっても､
これほどうれしいことはないだろうな
{wait_press}
<!-- lit: Yes, [the child / the children] will guide Edda rightly. It must be the greatest joy for the people of this country as well. -->

#### `EddaSeizedNoInheritor`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapterFinalEddaSeized}{left}{scroll_all}

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
残念だが
エッダ家を継げるものは誰もいない
‖

セリス､これからは
おまえが守ってやらねばならないのだぞ
{wait_press}
<!-- lit: It is regrettable, but there is no one who can succeed to the House of Edda. Seliph, from now on it is you who must protect it. -->

## Dozel Rises
<!-- act: Dozel -->
<!-- trigger: Any turn, Dozel phase, after Edda is seized; once -->
<!-- direction: The screen fades out while two ramparts are removed, and Dozel's units appear over the map before the box. Brian on the left, Fisher on the right. -->

#### `DozelSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Brian
@right Fisher
<!-- direction: Brian on the left. -->
**Brian:** {font_0}フィッシャー出陣するぞ
おまえはエッダに向かえ！
俺は一気にシアルフィを攻略してやる‖

ドズルの斧騎士団､
グラオリッターの総力をあげて
反乱軍を叩くのだ！\
<!-- lit: Fisher, we sortie. You go for Edda! I'll take Chalphy in one go. Raising the full strength of Dozel's Axe Knights, the Grau Ritter, strike the rebel army! -->
<!-- direction: Fisher on the right. -->
**Fisher:** {pause 16}はっ､おまかせを！
{wait_press}
<!-- lit: Yes, sir! Leave it to me! -->

## Dozel Castle Seized
<!-- trigger: Seize: Dozel -->
<!-- setting: INT. DOZEL CASTLE — HALLWAY BACKDROP -->

#### `DozelSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ドズルの家も聖戦士の一人なのに
まったくバカな話だ
‖

これもすべて
あのランゴバルト卿の責任だな･･･
<!-- lit: Dozel's house is also one of the crusaders, and it's an utterly foolish business. This too is all the responsibility of that Lord Lombard... -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}それでレヴィン､聖戦士の力は
誰から与えられたものなの？
神々とはいったい･･･{wait_press}
<!-- lit: Then, Lewyn, from whom was the crusaders' power given? What on earth are the gods... -->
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
<!-- lit: I don't know for certain, but someone who learned that the continent's turmoil came from the power of the dragon tribe seems to have come from another world to save us. They are said to have suddenly appeared at the fortress of Dana, close to falling. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖典にある
ナーガ神と十一の神々の降臨だね
<!-- lit: The descent of the god Naga and the eleven gods that's in the scriptures, right. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は人間に姿を変えていた
光神ナーガは幼い少女
火神サラマンドは老人の姿というふうに‖

そして選ばれた十二人の戦士達と
血の盟約を交わした
<!-- lit: The gods had changed their forms to humans. The god of light Naga a young girl, the god of fire Salamand the form of an old man, and so on. And they exchanged a blood covenant with the twelve chosen warriors. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}血の盟約？
<!-- lit: A blood covenant? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は指先に傷をつけて血を流し
その血を戦士達に与えたのだ
<!-- lit: The gods cut their fingertips, let blood flow, and gave that blood to the warriors. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}！？･･･
<!-- lit: !?... -->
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
<!-- lit: That is, the gods spoken of in the scriptures were also ancient dragons, like Loptous. The Liberation Army's warriors took the dragons' blood into their bodies and were reborn as crusaders. The dragons gave the newborn crusaders weapons in which they had sealed their own power, and then they left, saying a few warnings. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}そうだったのか･･･
聖戦士の力は竜族のもの･･･
<!-- lit: So that's how it was... The crusaders' power belonged to the dragon tribe... -->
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
<!-- lit: Loptous is the tribe that holds the most wicked and fearsome power among the dragons. The dragon king Naga gave his own blood to Priest Heim, the Liberation Army's leader, and tried to make him resist the power of Loptous. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}つまり他の竜族では
ロプトウスには勝てないということ？
<!-- lit: In other words, other dragon tribes can't beat Loptous? -->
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
<!-- lit: It would be quite difficult. Everyone must cooperate, and on top of that Naga's power would be needed. But the descendants of Heim who should inherit that power and are still alive today are only the three children of Princess Deirdre. But neither the first prince Seliph nor the second prince Julius has inherited Naga's blood. What inherited it, I only recently learned, is Julius's twin sister... Princess Julia alone. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}な､なんだって！？
<!-- lit: W-what did you say!? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､私も気づかなかったが
ユリアはユリウス皇子の双子の妹
そして､おまえの妹でもある･･･\
<!-- lit: Yes. I hadn't noticed either, but Julia is Prince Julius's twin sister. And she is also your sister... -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ユリアが妹･･･そんな･･･
<!-- lit: Julia is my sister... no way... -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
これでユリアがとらわれた謎もとけた
セリス､ユリアをなんとしても
助けなければならない‖

ユリウスと戦うためには
ユリアの力が絶対に必要なのだ！！
<!-- lit: Now the mystery of why Julia was caught is solved. Seliph, we must save Julia at any cost. To fight Julius, Julia's power is absolutely necessary!! -->
{wait_press}

## Frisia: Hilda's Trap and Scipio's Ambush
<!-- act: Frisia -->

### Hilda Sets the Trap
<!-- trigger: Frisia phase; if Dozel is seized -->

#### `FrisiaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: What!? Even Dozel has fallen, you say!? Hmph, every last one of them is a useless lot. Fine, I'll go out myself. I'll draw the rebel army to this castle and settle it in one go. Contact Scipio of Yngvi. My Gelb Ritter will draw the enemy in, and Scipio's Bairigitter is to attack from behind. Pin them in a pincer and kill them to the last one! -->
{wait_press}

### Scipio Springs the Ambush
<!-- trigger: Any turn, Yngvi phase, once a player unit nears Frisia or fights its army, if Frisia is not seized; once -->

#### `YngviSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialogueScipio
<!-- direction: Scipio alone on the right, no backdrop. His cavalry arrive from the south edge. -->
{font_0}ふっ､反乱軍め､罠にかかったか
よし､森を突っ切って
敵の背後に回り込め！‖

フリージ軍と協力して敵を包囲するのだ！
<!-- lit: Heh, the rebel army has fallen into the trap. Good, cut through the forest and circle round behind the enemy! Cooperate with the Frisia army and surround the enemy! -->
{wait_press}

## Frisia Seized: Filipe
<!-- trigger: Seize: Frisia -->

#### `FrisiaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left, Lewyn on the right. -->
**Seliph:** {font_0}レヴィン､
ついにフリージまで来たね
‖

でも､バーハラに送られた子供達は
大丈夫だろうか
無事だといいのだけど･･･\
<!-- lit: Lewyn, we've finally come as far as Frisia. But are the children who were sent to Belhalla all right? I hope they're safe... -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}うむ､その事について
この者が話をしたいそうだ
<!-- lit: Mm. About that, this person wants to tell you something. -->
{wait_press}
**Seliph:** {scroll_all}
{right}{close_box}{unload_portrait}
@right Filipe
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}あなたは？
<!-- lit: Who are you? -->
<!-- direction: Filipe on the right. -->
**Filipe:** {pause 16}私はアルヴィス皇帝の側近だった
フェリペと申します
‖‖

実は皇帝の密命を受けて
捕らえられていた子供達を
このフリージの街に保護しておりました‖
<!-- lit: I am Filipe, who was a close aide of the Emperor Arvis. In fact, under the Emperor's secret orders, I had been sheltering the captured children in this town of Frisia, in the monastery. -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}えっ！？　それは本当ですか！
子供達は全員無事なのですか！！
<!-- lit: What!? Is that true? Are all the children safe!? -->
**Filipe:** {pause 16}{font_0}はい､みんな元気で
街の修道院に隠れております
<!-- lit: Yes, everyone is well, and is hidden in the town's monastery. -->
{wait_press}
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
{font_0}でも､フリージは
あのヒルダが支配していたのに
よく無事でしたね\
<!-- lit: But Frisia was ruled by that Hilda, and yet they were kept safe. -->
**Filipe:** {pause 16}実は･･･イシュタル王女が
密かに助けて下さったのです
‖‖

兵士達は王女を恐れて､
修道院に近づく事すらできませんでした
<!-- lit: In fact... Princess Ishtar secretly helped them. The soldiers feared the Princess and could not even approach the monastery. -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}イシュタル王女が！？
でも､どうして････
<!-- lit: Princess Ishtar!? But why... -->
**Filipe:** {pause 16}{font_0}イシュタル様は
もともと､お優しいお方でした
‖‖

今回のことでも､
みずか⅛ら進んで協力して下さったのです
‖

バーハラ王宮から
子供達を連れ出したのも
イシュタル様ご自身でした･･･‖
<!-- lit: Lady Ishtar was originally a gentle person. In this matter too, she cooperated of her own accord. It was Lady Ishtar herself who took the children out of the Belhalla palace... -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}そうか･･･でも､よかった
子供達が無事だと知れば
人々は喜んでくれるでしょう‖

フェリペどの､礼を言います
<!-- lit: I see... but I'm glad. If people learn the children are safe, they will be glad. Sir Filipe, I thank you. -->
‖

{right}{close_box}{unload_portrait}
@right OldLewyn
<!-- speaker: Lewyn -->
{font_0}セリスよ､よかったな
これで目的のひとつは達成された
われらの戦いはムダではなかったのだ‖
<!-- lit: Seliph, that's good. With this, one of our aims has been achieved. Our fight was not in vain. -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}うん､でもレヴィン､
ユリアはまだ見つからないんだ
彼女は･･･どこにいるのだろう\
<!-- lit: Yes, but Lewyn, Julia still hasn't been found. Where could she be... -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､ここにもいないとなると
あとは帝都バーハラか
ヴェルトマーか､どちらかだな{wait_press}
<!-- lit: Mm. If she isn't here either, then it's either the imperial capital Belhalla or Velthomer. -->
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
バーハラにはユリウスがいる･･･
<!-- lit: Julius is in Belhalla... -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､彼と戦う前に
ユリアを見つけなければならない
‖‖

ユリアの力無くしては
とても勝ち目はないのだ
<!-- lit: Right. Before fighting him we must find Julia. Without Julia's power there's no chance of winning at all. -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** ユリアは戦えるのだろうか
双子の兄であるユリウスと･･･
<!-- lit: Can Julia fight? Against Julius, her twin elder brother... -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}それは･･･おまえしだいだな･･･
<!-- lit: That's... up to you. -->
{wait_press}

## Belhalla and Thracia Rise
<!-- act: Velthomer -->
<!-- setting: INT. BELHALLA CASTLE — HALLWAY BACKDROP -->

### Belhalla: Ishtar and Julius
<!-- trigger: Velthomer phase; if Frisia is seized -->
<!-- direction: The screen fades out, the Belhalla units appear, and plays over the hallway backdrop. Ishtar on the left, Julius on the right. -->

#### `BelhallaSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ishtar
@right Julius
<!-- direction: Ishtar on the left. -->
**Ishtar:** {font_0}ではユリウス様､
わたしはヴァイスリッターを率いて
帝都の守りを固めます‖

しばらくお側を離れることを
お許しください
<!-- lit: Then, Lord Julius, I will lead the Weissritter and firm up the defence of the imperial capital. Please forgive my leaving your side for a while. -->
**Julius:** {pause 16}フッ､どうしたイシュタル､
何をあわてている？
‖‖

奴等がどれほどの数で来ようとも､
私を倒すことなど不可能なのだ
わざわざおまえが出ることもなかろう‖
<!-- lit: Hm, what is it, Ishtar, what are you hurrying about? However many of them come, it is impossible to defeat me. There is no need for you to go out of your way. -->

**Ishtar:** はい･･･それはよくわかっています
しか⅛し､
私も誇りあるフリージ家の魔法戦士‖

両親や兄弟を殺されて
おめおめと生きてはおれません
どうか戦う機会をお与えください\
<!-- lit: Yes... I understand that well. But I too am a proud mage-warrior of House Frisia. With my parents and brothers killed, I cannot go on living shamelessly. Please give me a chance to fight. -->
**Julius:** {pause 16}おまえは死に急いでるようだな
なぜだ､イシュタル
私から逃げたくなったか{wait_press}
<!-- lit: You seem to be hurrying to your death. Why, Ishtar? Have you come to want to run from me? -->
**Ishtar:** {scroll_all}
いえ･･･そんなことは･･･
私はユリウス様を愛しております･･･
<!-- lit: No... that's not so... I love you, Lord Julius... -->
**Julius:** {pause 16}ふふっ､まあいいさ
戦いたくば戦え､止めはしない
<!-- lit: Hee hee, well, never mind. If you want to fight, fight. I won't stop you. -->
{wait_press}
**Ishtar:** {scroll_all}
<!-- direction: Ishtar is on the left. -->
はい･･･申し訳ありません
メング､ブレグ､メイベル､出陣するぞ
私とともに来い！{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: Yes... I am sorry. Meng, Breg, Mabel, we sortie! Come with me! -->
@right DialogueMeng
はっ､イシュタル様
<!-- lit: Yes, Lady Ishtar. -->
‖‖

{left}{close_box}{unload_portrait}{right}{close_box}{unload_portrait}
@right Julius
<!-- direction: Both side portraits are closed and Julius is loaded alone on the right. -->
では一気にけりをつけるとするか
十二魔将よ､おまえたちも出陣せよ！
アリオーンの傭兵部隊にも出撃を命じよ‖

遊びは終わった
総力をもって反乱軍を始末する！！
<!-- lit: Then let us settle it in one go. Twelve Dark Generals, you also, sortie! Order Arion's mercenary corps to sortie as well. The game is over. With all our strength we will dispose of the rebel army! -->
{wait_press}

#### `BelhallaSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left PortraitDialogueManfroy
@right JuliaEnemy
<!-- direction: Manfroy on the left, Julia in her hostile state on the right. -->
**Manfroy:** {font_0}ふぉふぉ･･･さわがしいことよの
ユリアよ､おまえの出番じゃ
帝国にあだなすものどもをしとめてこい\
<!-- lit: Fo fo... how noisy it is. Julia, it's your turn. Go and slay those who harm the Empire. -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}はい･･･マンフロイ大司教さま･･･
<!-- lit: Yes... Lord Archbishop Manfroy... -->
{wait_press}

### Thracia: Arion's Order
<!-- trigger: Any turn, Edda phase, once Belhalla's army has risen (Thracia's army arrives in Edda's place); once -->

#### `ThraciaSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: There is no place left for us to return to. All army, follow me. We will take Chalphy Castle and make it the foothold for retaking the homeland. Show those fellows, thoroughly, the last stubbornness of the Thracian Dragon Knights! -->
{wait_press}

## Altena and Arion
<!-- trigger: Talk: Altena → Arion; once, until Julius dies -->
<!-- setting: EXT. BELHALLA — MAP -->
<!-- direction: Altena on the left, Arion on the right. -->

#### `AltenaArionTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Altena
@right Arion
<!-- direction: Altena on the left. -->
**Altena:** 兄上！　もういいかげんにして！
なぜわたしのきもちを
分かってくれないのです！！\
<!-- lit: Brother! That's enough already! Why don't you understand my feelings?! -->
**Arion:** {pause 16}アルテナ！？
<!-- lit: Altena!? -->
{wait_press}
**Altena:** {scroll_all}
兄上はいくじなしだわ！
意地や見栄にこだわって
大切なものを見失ってる\
<!-- lit: Brother, you're a coward! You cling to stubbornness and vanity and have lost sight of what matters. -->
**Arion:** {pause 16}おまえは私に何をせよと？
<!-- lit: What do you want me to do? -->
{wait_press}
**Altena:** {scroll_all}
セリス皇子を見て！
‖

彼が何のために戦っているのか
誰のために苦しんでいるのか､
少しはかんがえてください\
<!-- lit: Look at Prince Seliph! Think a little about what he is fighting for, and for whom he is suffering. -->
**Arion:** {pause 16}正義はセリス皇子にあると言う事か･･･
<!-- lit: You mean that justice lies with Prince Seliph... -->
{wait_press}
**Altena:** {scroll_all}
兄上･･･わたしはもう戦えない
どうしても分かってくれないのなら
わたしを倒してから行って‖

わたしは･･･兄上の手にかかるなら
･･･悔いはありません
<!-- lit: Brother... I can't fight anymore. If you still won't understand, strike me down and then go. If it's by your hand, I have no regrets. -->
**Arion:** {pause 16}アルテナ･･･わかった･･･
もう何も言うな
私がまちがっていた･･･‖‖

傭兵としての最後の仕事はセリスの為､
いや･･･アルテナ､
おまえの為に働いて見せよう‖
<!-- lit: Altena... I understand... Say no more. I was wrong... As a mercenary, my last job I'll work for Seliph's sake... no... Altena, for your sake. -->

**Altena:** アリオーン･･･にいさま･･･
<!-- lit: Arion... brother... -->
{wait_press}

## Velthomer Seized
<!-- setting: INT. VELTHOMER CASTLE — HALLWAY BACKDROP -->

### Seize Velthomer: The Treasury and the Key
<!-- trigger: Seize: Velthomer -->
<!-- direction: Seliph on the left, Lewyn on the right; Filipe is loaded on the left in the middle of Lewyn's turn. -->

#### `VelthomerSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}レヴィン､ナーガの聖書が
この城に隠されているというのは
本当なのか\
<!-- lit: Lewyn, is it true that Naga's scripture is hidden in this castle? -->
<!-- direction: Two presses at the end of the second box, then the right-hand text goes on to Filipe, who appears on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ああ､アルヴィス皇帝が
バーハラ王宮から持ち出して
ここに隠したらしい‖‖

そうだな､フェリペどの
‖
<!-- lit: Yes, it seems Emperor Arvis took it out of the Belhalla palace and hid it here. Isn't that so, Lord Filipe? -->

{left}{close_box}{unload_portrait}
@left Filipe
<!-- direction: Lewyn's box closes, his portrait is unloaded on the left, and Filipe is loaded there. -->
はい､この宝物殿にあるはずです
しか⅛しカギがないと開けられません
<!-- lit: Yes, it should be in this treasure hall. But it cannot be opened without the key. -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}カギだと？　それはどこにあるのだ
<!-- lit: A key? Where is it? -->
{wait_press}
**Filipe:** {scroll_all}
皇帝はディアドラ王妃の形見であった
サークレットに
カギを仕込まれていました‖

あのサークレットさえあれば
開くことができるのですが･･･
<!-- lit: The Emperor had the key built into the circlet that was Queen Deirdre's keepsake. If only we had that circlet, it could be opened... -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ディアドラ王妃のサークレット･･･
<!-- lit: Queen Deirdre's circlet... -->
{wait_press}

### Julia Opens the Treasury
<!-- trigger: Enters castle: Julia at Velthomer -->
<!-- direction: The conversation plays over the hallway backdrop with Lewyn on the left and Julia on the right. -->

#### `JuliaVelthomerVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Julia
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ユリア､これが宝物殿だ
そのくぼみに
サークレットのかざりを当てて見ろ\
<!-- lit: Julia, this is the treasure hall. Put the circlet's ornament against that hollow and see. -->
**Julia:** {pause 16}はい･･･
<!-- lit: Yes... -->
{wait_press}{pause 15}{play_song $07}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{pause 70}やはり開いたな･･･あっ､あったぞ！
これがナーガの聖書だ！！
ユリア､ほら､受け取れ！{play_sfx2b $E0}\
<!-- lit: As expected, it opened... Ah, it's here! This is Naga's scripture! Julia, here, take it! -->
**Julia:** {pause 20}{play_song $08}これが･･･
ああっ､不思議なきもちがする
‖‖

なにかとてもなつか⅛しいような･･･
暖かいきもちが･･･
<!-- lit: This is... Ah, I feel a strange feeling. Something very nostalgic... a warm feeling... -->
{wait_press}

## Seliph and Julia
<!-- act: Belhalla -->

### If Manfroy Lives: Talk Seliph-Julia
<!-- trigger: Talk: Seliph → Julia; if Manfroy is alive; once, until Julius dies -->
<!-- direction: Seliph on the left, Julia on the right. -->

#### `SeliphJuliaTalkManfroyAlive`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right JuliaEnemy
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}ユリア､しっか⅛りしろ！
いったいどうしたんだ！！
<!-- lit: Julia, pull yourself together! What on earth has happened to you? -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}ククク･･･
マンフロイ様ニ　サカラウモノ､
ミナ殺ス･･･‖‖
<!-- lit: Kuku... Those who defy Lord Manfroy, I kill them all... -->

{close_box}{unload_portrait}{pause 8}\
@right OldLewyn
<!-- direction: The box closes and the right portrait is unloaded, then Lewyn is loaded on the right. -->
<!-- speaker: Lewyn -->
だめだセリス､
ユリアは暗黒魔法であやつられている
‖

マンフロイを倒してから
もう一度､語りかけるのだ！
<!-- lit: It's no use, Seliph. Julia is being controlled by dark magic. Defeat Manfroy, and then speak to her again! -->
{wait_press}

### If Manfroy Is Dead: Talk Seliph-Julia
<!-- trigger: Talk: Seliph → Julia; if Manfroy is dead; once, until Julius dies -->
<!-- direction: Seliph on the left, Julia on the right. In the first box, after her first line, runs and Julia's own portrait is loaded on the right. After the text, the Alive talk is opened, and Julia joins the player faction. -->

#### `SeliphJuliaTalkManfroyDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right JuliaEnemy
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}ユリア！！　しっか⅛りするんだ！
<!-- lit: Julia! Pull yourself together! -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}･･･{wait_press}{asmc rlASMCChapterFinalJuliaRecruitment}{load_portrait PortraitJulia}{pause 16}はっ･･･セリスさま！？
わたし･･･どうしたのです？
{wait_press}
<!-- lit: ... Huh... Lord Seliph!? What... what has happened to me? -->
**Seliph:** {scroll_all}
きみはマンフロイの術にかかって
あやつられていたんだ
<!-- lit: You were caught in Manfroy's spell and were being controlled. -->
**Julia:** {pause 16}マンフロイ･･･そうだわ
わたし､あの男に捕らえられて･･･
<!-- lit: Manfroy... that's right. I was caught by that man... -->
{wait_press}
**Seliph:** {scroll_all}
でも良かった
きみが無事でいてくれて
<!-- lit: But I'm glad. That you are safe. -->
**Julia:** {pause 16}セリス様､わたし･･･
<!-- lit: Lord Seliph, I... -->
{wait_press}
**Seliph:** {scroll_all}
もう何もいわなくていい
レヴィンからすべてをきいた
‖

ユリア･･･ごめん
ぼくがもっとしっか⅛りしてれば･･･
<!-- lit: You don't have to say anything more. I heard everything from Lewyn. Julia... I'm sorry. If I had been more steady... -->
**Julia:** {pause 16}いいえ､これで良かったの
わたし自分がこれまで生きてきた理由を
初めて知ったの‖‖

わたしは戦う
逃げたりはしないわ
‖
<!-- lit: No, it was good this way. I learned for the first time the reason I have lived until now. I will fight. I won't run away. -->

**Seliph:** そうか･･･ユリアは強いな
でも､きみの言うとおりだ
‖

悲しい運命だけど
逃げるわけにはいかない
ぼく達､最後まであきらめてはだめなんだ{wait_press}
<!-- lit: I see... Julia is strong. But you're right. It's a sad fate, but we can't run away. We must not give up till the end. -->

## Julius Falls: Manfroy's End and Julia's Release
<!-- trigger: Defeated: Julius; Manfroy's death scene if he is still alive; Julia joins if she is alive and Seliph has not talked her round -->

#### `JuliusDiedManfroyDeath`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}こ､これはどうしたことだ！
わしの生命を保っていた暗黒の力が
消えてゆく････‖

ぐあああ･･･
ロプト･･･ウスさ･･･ま････
{wait_press}
<!-- lit: Wh-what is this! The dark power that was keeping my life going... is disappearing... Gwaaah... Loptous... Lord... Lor...d... -->

#### `JuliusDiedJuliaRecruitment`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: Ah... What on earth have I... At that time... I was ruled by Manfroy's dark magic... But Lord Seliph helped me, didn't he... -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Arthur-Tine; Amid-Linda
<!-- trigger: Talk: Arthur → Tine; Amid → Linda; married couples only; until Hilda dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Arthur on the left, Tine on the right. : Amid on the left, Linda on the right. -->

#### `ArthurTineTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arthur
@right Tine
**Arthur:** {font_0}ティニー
もうすぐ母さんの祖国､フリージだな
<!-- lit: Tine. Soon it will be Frisia, Mother's homeland. -->
**Tine:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
<!-- lit: Yeah, but I don't have much of a good image of it. You don't either, do you, Brother. -->
{wait_press}
**Arthur:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: That's because... I kept on resenting the House of Frisia, which took you and Mother from me. I wanted to smash it flat with my own hands. -->
**Tine:** {pause 16}{font_0}でもね､ブルーム伯父様や
イシュタル､イシュトー姉弟は
それほど悪い人ではなかったの‖‖

少なくともわたしや母さまには
よくしてくれたわ
‖
<!-- lit: But you know, Uncle Blume, and Ishtar and Ishtoh, brother and sister, weren't such bad people. At least they were good to me and Mother. -->

**Arthur:** 母さんを死に追いやったのは
ヒルダだったな
<!-- lit: It was Hilda who drove Mother to her death, wasn't it. -->
**Tine:** {pause 16}{font_0}うん､あの人だけはわたしも許せない
できることなら
わたしの手でと思っていた･･･{wait_press}
<!-- lit: Yes. That person alone I can't forgive either. If it could be done, I'd been thinking, by my own hand... -->
**Arthur:** {scroll_all}
{font_0}ティニー､
もうおまえには悲しい思いはさせない
俺が守ってやる､いいな､ティニー！{wait_press}
<!-- lit: Tine, I won't let you feel sad any more. I'll protect you, all right, Tine! -->

#### `AmidLindaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Amid
@right Linda
<!-- direction: Amid on the left, Linda on the right. -->
**Amid:** {font_0}リンダ､
もうすぐ母さんの祖国､フリージだな
<!-- lit: Tine. Soon it will be Frisia, Mother's homeland. -->
**Linda:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
{wait_press}
<!-- lit: Yeah, but I don't have much of a good image of it. You don't either, do you, Brother. -->
**Amid:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: That's because... I kept on resenting the House of Frisia, which took you and Mother from me. I wanted to smash it flat with my own hands. -->
**Linda:** {pause 16}{font_0}ね､にいさま､私たちの母さまは
なぜ国を裏切って
シグルド軍に加わったの？{wait_press}
<!-- lit: Say, Brother, why did our mother betray the country and join Sigurd's army? -->
**Amid:** {scroll_all}
仲の良かった姉がシグルド軍に加わって
戦死されたか⅛らだよ
<!-- lit: Because her close elder sister joined Sigurd's army and was killed in battle. -->
**Linda:** {pause 16}私たちの伯母様？
<!-- lit: Our aunt? -->
{wait_press}
**Amid:** {scroll_all}
{font_0}うん､ティルテュという人らしい
<!-- lit: Yes. It seems she was a person called Tailtiu. -->
**Linda:** {pause 16}{font_0}そう･･･戦死されたの･･･
おかわいそうに･･･
{wait_press}
<!-- lit: I see... she was killed in battle... how pitiful... -->

### Talk Tine-Seliph; Tine-Ced; Tine-Leif
<!-- trigger: Talk: Tine → Seliph; Tine → Ced; Tine → Leif; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Tine is on the left and Seliph on the right; in the other two, Tine on the left, Ced or Leif on the right. -->

#### `TineLinda_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Seliph
**Tine:** {font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
**Seliph:** {pause 16}{child_name Tine}{font_0}！
気をつけろ､きみは前に出てはだめだ！
{wait_press}
<!-- lit: {child_name Tine}! Be careful, you mustn't go out in front! -->
**Tine:** {scroll_all}
{font_0}でも､わたしもお手伝いしたい
セリス様の力になりたいの！
<!-- lit: But I want to help too. I want to be of strength to you, Lord Seliph! -->
**Seliph:** {pause 16}{font_0}だけど･･･ボクはきみを失いたくない！
<!-- lit: But... I don't want to lose you! -->
{wait_press}
**Tine:** {scroll_all}
{font_0}わたしはセリス様のお側にいます
わたしはディアドラ様のような運命に
なりたくない‖

セリス様､お願いです
わたしをお側においてください！
<!-- lit: I will stay at your side, Lord Seliph. I don't want a fate like Lady Deirdre's. Lord Seliph, please, keep me at your side! -->
**Seliph:** {pause 16}{font_0}ごめん､そうだったね
ボク達は離れてはいけないんだ
‖‖

{child_name Tine}､一緒に行こう､
きみの力を与えてほしい
‖
<!-- lit: Sorry, you're right. We mustn't be apart. {child_name Tine}, let's go together. I want you to lend me your strength. -->

**Tine:** {font_0}はい！　セリス様･･･
{wait_press}
<!-- lit: Yes! Lord Seliph... -->

#### `TineLinda_CedHawkTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Ced
**Tine:** {child_name Ced}様､大丈夫ですか？
<!-- lit: Lord {child_name Ced}, are you all right? -->
**Ced:** {pause 16}{font_0}ああ､私の事は心配いらない
だが{child_name Tine}こそ気を付けろ
ここの敵は手強いぞ{wait_press}
<!-- lit: Yes, don't worry about me. But you are the one to be careful, {child_name Tine}. The enemy here are tough. -->
**Tine:** {scroll_all}
{font_0}はい､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: Yes, as long as you are there, I'll be all right. -->
**Ced:** {pause 16}{child_name Tine}{font_0}はかわいいな､
私の宝物だ･･･
{wait_press}
<!-- lit: {child_name Tine} is lovely, you know. My treasure... -->
**Tine:** {scroll_all}
{font_0}･･･{child_name Ced}様ったら､
そんなことを言われては
困ってしまいます\
<!-- lit: Lord {child_name Ced}, really... if you say things like that I won't know what to do. -->
**Ced:** {pause 16}{font_0}ははは､すまない
でも､言えるうちに言っておきたくてね
あとから後悔するのはいやだから･･･{wait_press}
<!-- lit: Ha ha, sorry. But I wanted to say it while I can. I don't want to regret it later... -->
**Tine:** {scroll_all}
{child_name Ced}様･･･どうかご無事で･･･
<!-- lit: Lord {child_name Ced}... please, stay safe... -->
{wait_press}

#### `TineLinda_LeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Leif
**Tine:** {font_0}リーフ様､大丈夫ですか？
<!-- lit: Lord Leif, are you all right? -->
**Leif:** {pause 16}{font_0}ああ､私の事は心配いらない
{child_name Tine}こそ気を付けろよ
ここの敵は手強いからな{wait_press}
<!-- lit: Yes, don't worry about me. You are the one to take care, {child_name Tine}. The enemy here are tough. -->
**Tine:** {scroll_all}
{font_0}はい､でも､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: Yes, but, as long as you are there, I'll be all right. -->
**Leif:** {pause 16}私たちにはトラキアの統一という
大きな仕事が待っているんだ
こんなところで死ぬわけにはいかないぞ{wait_press}
<!-- lit: A great task awaits us: the unification of Thracia. I can't afford to die in a place like this. -->
**Tine:** {scroll_all}
{font_0}はい､わたしもアルスターに帰って
みんなのために働きたい
<!-- lit: Yes, I too want to go back to Alster and work for everyone. -->
**Leif:** {pause 16}{font_0}うん､だけどアルスターだけじゃない
きみは新トラキア王国の王妃として
私を助けてくれなければね{wait_press}
<!-- lit: Yes, but not only Alster. As queen of the new Kingdom of Thracia you will have to help me. -->
**Tine:** {scroll_all}
{font_0}はい､リーフ様！
{wait_press}
<!-- lit: Yes, Lord Leif! -->

### Talk Daisy-Deimne
<!-- trigger: Talk: Daisy → Deimne; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Daisy on the left, Deimne on the right. -->

#### `DaisyDeimneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Daisy
@right Deimne
**Daisy:** {font_0}ディムナってば､なにしてるの？
<!-- lit: Deimne, honestly, what are you doing? -->
**Deimne:** {pause 16}{font_0}デイジーか･･･俺､なんかむなしい･･･
{wait_press}
<!-- lit: Daisy, is it... I feel somehow empty... -->
**Daisy:** {scroll_all}
{font_0}どうして？
<!-- lit: Why? -->
**Deimne:** {pause 16}俺たちって､影うすくないか･･･
{wait_press}
<!-- lit: Don't we have thin shadows... -->
**Daisy:** {scroll_all}
{font_0}そういえば･･･ほとんど影ないね
<!-- lit: Now that you say it... we really have almost no shadow. -->
**Deimne:** {pause 16}{font_0}だろ･･･俺､国に帰る･･･
イザーク⅛でふつうに働くよ･･･
{wait_press}
<!-- lit: Right... I'm going home. I'll go and work like an ordinary man in Isaach... -->
**Daisy:** {scroll_all}
{font_0}うん､この戦いが終わったら
二人で帰ろうか
あたしもつかれちゃったもの･･･\
<!-- lit: Yes, when this fight is over, shall we go back, the two of us? I'm tired, too. -->
**Deimne:** {pause 16}俺たち､み⅛じめだなぁ･･･
{wait_press}
<!-- lit: We're miserable, aren't we... -->

### Talk Jeanne-Leif; Muirne-Asaello
<!-- trigger: Talk: Jeanne → Leif; Muirne → Asaello; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Jeanne on the left, Leif on the right. : Muirne on the left, Asaello on the right. -->

#### `JeanneLeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Jeanne
@right Leif
**Jeanne:** {font_0}リーフ様！
<!-- lit: Lord Leif! -->
**Leif:** {pause 16}{font_0}ああ､ジャンヌか
きみは城に残れって言ったのに
{wait_press}
<!-- lit: Oh, Jeanne. I told you to stay in the castle. -->
**Jeanne:** {scroll_all}
{font_0}でも･･･
<!-- lit: But... -->
**Leif:** {pause 16}{font_0}この戦いは
聖戦士の血を持つ者でないと戦えない
きみでは無理だ{wait_press}
<!-- lit: In this fight only those with the blood of the crusaders can fight. It's impossible for you. -->
**Jeanne:** {scroll_all}
足手まといだとは知っています
でも､杖を使うくらいならいいでしょう？
<!-- lit: I know I'd be a hindrance. But using a staff is all right, isn't it? -->
**Leif:** {pause 16}{font_0}そうだな･･･でも絶対に無理はするなよ
きみには新トラキア王国の王妃として
私を助けてもらわねばならない‖‖

こんなところで死なれては困るからな
‖
<!-- lit: I suppose so... But don't strain yourself, whatever you do. I need you to help me as queen of the new Kingdom of Thracia. I can't have you die in a place like this. -->

**Jeanne:** {font_0}はい､リーフ様･･･
{wait_press}
<!-- lit: Yes, Lord Leif... -->

#### `MuirneAsaelloTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Muirne
@right Asaello
**Muirne:** {font_0}アサエロ､大丈夫？
あなたのきもちもわかるけど
あまり無理をしてはダメだわ\
<!-- lit: Asaello, are you all right? I understand how you feel, too, but you mustn't overdo it. -->
**Asaello:** {pause 16}俺にも聖戦士の力があれば
もっと働けるのに･･･
くそぉ､あんまりだぜ！{wait_press}
<!-- lit: If I too had the power of the crusaders, I could work harder... Damn, it's too much! -->
**Muirne:** {scroll_all}
{font_0}うん･･･わたしもそう思うけど
でもいいじゃない
‖

今までみんなと一緒に
がんばってきたんだし
‖

わたしたちにも
平民としての意地があるわ
<!-- lit: Yes... I think so too. But it's all right, isn't it? We've done our best with everyone until now, and we have our pride as commoners, too. -->
**Asaello:** {pause 16}平民かぁ･･･
回りはみんな王族､貴族だものなぁ･･･
いやな世界だぜ､まったく{wait_press}
<!-- lit: Commoners, huh... All around us are royalty and nobility. What an unpleasant world, truly. -->
**Muirne:** {scroll_all}
{font_0}そうね･･･でも､元気を出して！　
国にはあなたの帰りを待ちわびてる
大勢の子供達がいるわ\
<!-- lit: Yes... but cheer up! Back home, a great many children are waiting eagerly for you to come back. -->
**Asaello:** {pause 16}{font_0}そうだな､
グチをこぼしてるヒマはないか･･･
俺にはマナもいてくれるしな･･･{wait_press}
<!-- lit: You're right, I have no time to spill complaints, do I... I have Mana, too. -->
**Muirne:** {scroll_all}
{font_0}ふふっ､アサエロったら
<!-- lit: Hee hee, Asaello, really. -->
{wait_press}

### Talk Lana-Seliph; Lana-Febal; Lana-Scathach
<!-- trigger: Talk: Lana → Seliph; Lana → Febal; Lana → Scathach; married couples only; after Dozel is seized; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Staging: the first-named speaker on the left, the second on the right. -->

#### `LanaMuirne_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Seliph
**Lana:** {font_0}セリス様､もう少しですね
<!-- lit: Lord Seliph, just a little more, isn't it. -->
**Seliph:** {pause 16}{font_0}うん､{child_name Lana}もよくがんばってくれた
ありがとう
{wait_press}
<!-- lit: Yeah, [Lana/Muirne] also worked hard for us. Thank you. -->
**Lana:** {scroll_all}
{font_0}いいえ､わたしなんて
少しもお役に立てませんでした
‖

でも､
セリス様のおそばにいられただけでも
幸せです\
<!-- lit: No, someone like me couldn't be of any use at all. ‖ But, just being able to be by Lord Seliph's side is happiness. -->
**Seliph:** {pause 16}{child_name Lana}{font_0}とはもう長いつきあいだね
小さいころからずっと一緒だった
{wait_press}
<!-- lit: [Lana/Muirne] and I go back a long way, don't we. We were together all the time since we were little. -->
**Lana:** {scroll_all}
{font_0}ええ､よく一緒にあそびました
あのころの思い出は楽しいことばか⅛り
でも､まさかこんなことになるなんて･･･\
<!-- lit: Yes, we often played together. Memories of those days are only happy things. But, to think things would turn out like this... -->
**Seliph:** {pause 16}{font_0}でも私は小さいときから
{child_name Lana}が好きだったよ
{wait_press}
<!-- lit: But I liked [Lana/Muirne] from when we were little. -->
**Lana:** {scroll_all}
{font_0}セリス様･･･そんな事を言われては
心が弱くなってしまいます
わたしはユリア様に申し訳なくて･･･\
<!-- lit: Lord Seliph... if you say such things to me, my heart will grow weak. I feel so sorry toward Lady Julia... -->
**Seliph:** {pause 16}{child_name Lana}{font_0}････････
{wait_press}
<!-- lit: [Lana/Muirne]........ -->

#### `LanaFebalTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Febal
**Lana:** {font_0}ファバル･･･
<!-- lit: Febal... -->
**Febal:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: Hm...? -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: You are my pride. -->
**Febal:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: Hey, hey, what's gotten into you all of a sudden? -->
**Lana:** {scroll_all}
死なないでね､ファバル
<!-- lit: Don't die, okay, Febal. -->
**Febal:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: Yeah, I can't die leaving you behind. -->
**Lana:** {scroll_all}
{font_0}ファバル､わたしね
<!-- lit: Febal, you know, I... -->
**Febal:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: Yeah? -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: ......I love you. -->

#### `LanaMuirne_ScathachDalvinTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Scathach
**Lana:** {child_name Scathach}{font_0}･･･
<!-- lit: [Scathach/Dalvin]... -->
**Scathach:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: Hm...? -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: You are my pride. -->
**Scathach:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: Hey, hey, what's gotten into you all of a sudden? -->
**Lana:** {scroll_all}
死なないでね､{child_name Scathach}\
<!-- lit: Don't die, okay, [Scathach/Dalvin]. -->
**Scathach:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: Yeah, I can't die leaving you behind. -->
**Lana:** {scroll_all}
{font_0}･･･{child_name Scathach}､わたしね
<!-- lit: ...[Scathach/Dalvin], you know, I... -->
**Scathach:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: Yeah? -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: ......I love you. -->

### Talk Larcei-Seliph; Larcei-Iuchar; Larcei-Iucharba; Larcei-Shannan
<!-- trigger: Talk: Larcei → Seliph; Larcei → Iuchar; Larcei → Iucharba; Larcei → Shannan; married couples only; after Dozel is seized; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Staging: the first-named speaker on the left, the second on the right. -->

#### `LarceiCreidne_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Seliph
**Larcei:** {font_0}セリス様､待ってください！
<!-- lit: Lord Seliph, please wait! -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}････？
{wait_press}
<!-- lit: [Larcei/Creidne]....? -->
**Larcei:** {scroll_all}
私も一緒に行きます！
<!-- lit: I'm going together too! -->
**Seliph:** {pause 16}{font_0}うん？
それはいいけど､どうして？
{wait_press}
<!-- lit: Hm? That's fine, but why? -->
**Larcei:** {scroll_all}
{font_0}なんだか恐ろしくて･･･
<!-- lit: Somehow it's frightening, and... -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}がそんな事をいうなんて
めずらしいな
{wait_press}
<!-- lit: For [Larcei/Creidne] to say something like that—that's rare, isn't it. -->
**Larcei:** {scroll_all}
{font_0}わたしは･･･
<!-- lit: I... -->
**Seliph:** {pause 16}{font_0}わかっているさ､一緒に行こう
きみが側にいてくれるなら心強い
{wait_press}
<!-- lit: I understand—let's go together. If you're by my side for me, I feel reassured. -->
**Larcei:** {scroll_all}
{font_0}セリス様･･･
{wait_press}
<!-- lit: Lord Seliph... -->

#### `LarceiCreidne_IucharTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

{left}{open_box}{load_portrait Larcei}
@right Iuchar
<!-- speaker: Larcei -->
{left}{font_0}ヨハン､あなた大丈夫？
<!-- lit: Iuchar, are you alright? -->
**Iuchar:** {pause 16}{font_0}さすがの私も､
この戦いについて行くのは苦しいな
‖‖

だが､おまえの愛さえあれば
私はたえてみせるぞ
‖
<!-- lit: Even I find it hard to keep up with this battle. ‖‖ However, so long as I have your love, I shall endure it! -->

<!-- speaker: Larcei -->
{left}{font_0}あなたって人は･･･
でも､愛してしまったんだもの
しかたないわね･･･\
<!-- lit: Really, what a person you are... But, I've gone and fallen in love with you, so it can't be helped, can it... -->
**Iuchar:** {pause 16}愛に後悔など無用だ
{child_name Larcei}､笑って見送ってくれ
{wait_press}{left}{scroll_all}
<!-- lit: Regret and the like have no place in love. [Larcei/Creidne], see me off with a smile. -->

<!-- speaker: Larcei -->
{font_0}うん､がんばるのよ､ヨハン
<!-- lit: Yeah, do your best, Iuchar. -->
**Iuchar:** {pause 16}{font_0}ああ､{child_name Larcei}･･･
{wait_press}
<!-- lit: Ah, [Larcei/Creidne]... -->

#### `LarceiCreidne_IucharbaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Iucharba
**Larcei:** {font_0}ヨハルヴァ､大丈夫なの？
<!-- lit: Iucharba, are you alright? -->
**Iucharba:** {pause 16}{font_0}くぅ､さすがの俺も
この戦いは苦しいぜ
‖‖

だが､ドズル公国も取り戻したことだし
もう少しがんばってみるよ
‖
<!-- lit: Guh, even I find this battle tough. ‖‖ Still, now that we've taken back Duchy Dozel too, I'll try holding out a bit longer. -->

**Larcei:** {font_0}ええ､でもむちゃはだめよ
あなたには国を立て直す義務があるのよ
<!-- lit: Yes, but no being reckless, okay. You have a duty to rebuild your country. -->
**Iucharba:** {pause 16}{font_0}ああ､わかっているさ
‖‖

そうでなくっちゃ
死んだオヤジやアニキは
うかばれないからな‖

{child_name Larcei}､手伝ってくれるよな
‖
<!-- lit: Yeah, I know that. ‖‖ Otherwise, my dead old man and older brother won't be able to rest in peace. ‖ [Larcei/Creidne], you'll help me out, right? -->

**Larcei:** {font_0}ええ､あなたにはいろいろと
世話になったしね
<!-- lit: Yes, and besides, I've been indebted to you in various ways. -->
**Iucharba:** {pause 16}{font_0}うぉぉ､ありがたいぜ
好きだぁ､{child_name Larcei}！！
{wait_press}
<!-- lit: Whoa, I'm grateful! I love you, [Larcei/Creidne]!! -->
**Larcei:** {scroll_all}
{font_0}もうっ､ヨハルヴァったら､バカね！
{wait_press}
<!-- lit: Jeez, Iucharba, you dummy! -->

#### `LarceiCreidne_ShannanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Shannan
**Larcei:** {font_0}シャナン様､
ようやくここまで来ましたね
<!-- lit: Lord Shannan, we've finally come this far, haven't we. -->
**Shannan:** {pause 16}{font_0}うむ､長い道のりだったな
{wait_press}
<!-- lit: Mhm, it's been a long road. -->
**Larcei:** {scroll_all}
{font_0}イザークの人達は
今頃どうしているでしょう
変わった事がなければいいのだけど\
<!-- lit: I wonder how the people of Isaach are doing right about now. I hope nothing untoward has happened, though... -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}は国が恋しくなったか
{wait_press}
<!-- lit: Has [Larcei/Creidne] grown homesick for our country? -->
**Larcei:** {scroll_all}
{font_0}そんなことはありません！
私はもう子供ではないのですよ！
<!-- lit: That's not true! I am not a child anymore! -->
**Shannan:** {pause 16}{font_0}そうかな､私にはまだ子供に見えるが
{wait_press}
<!-- lit: Is that so? To me you still look like a child, though. -->
**Larcei:** {scroll_all}
{font_0}シャナン様！！
<!-- lit: Lord Shannan!! -->
**Shannan:** {pause 16}{font_0}ははは､そんな恐い顔をするな
美しい顔がだいなしだぞ
{wait_press}
<!-- lit: Hahaha, don't make such a scary face. It'll ruin your pretty face. -->
**Larcei:** {scroll_all}
{font_0}シ､シャナン様･･･
{wait_press}
<!-- lit: L-Lord Shannan... -->

### Talk Patty-Seliph
<!-- trigger: Talk: Patty → Seliph -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty (or Daisy) on the left, Seliph on the right. -->

#### `PattyDaisy_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Seliph
<!-- direction: Patty on the left, the first box of the talk (no pause before it). -->
**Patty:** {font_0}セリス様､これをどうぞ
<!-- lit: Lord Seliph, please, this. -->
<!-- direction: Seliph on the right first. -->
**Seliph:** {pause 16}{font_0}あれ､お弁当？
{child_name Patty}が作ってくれたの？
ありがとう{wait_press}
<!-- lit: Oh, a lunch box? Did {child_name Patty} make it for me? Thank you. -->
**Patty:** {scroll_all}
{font_0}セリス様､これも
<!-- lit: Lord Seliph, this too. -->
**Seliph:** {pause 16}{font_0}あれっ､
のみものまで用意してくれたのか
きみはよく気がつくな{wait_press}
<!-- lit: Oh! You even got drinks ready? You're very attentive. -->
**Patty:** {scroll_all}
{font_0}ついでにこれも･･･
<!-- lit: And this too, while I'm at it... -->
**Seliph:** {pause 16}{font_0}うっ･･･それは･･･
<!-- lit: Ugh... that is... -->
{wait_press}
**Patty:** {scroll_all}
{child_name Patty}手作りのスタミナドリンクよ
きっと元気がでるから
残さずにのんでね\
<!-- lit: It's {child_name Patty}'s hand-made stamina drink. It'll surely give you energy, so drink it all without leaving any. -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yes... -->
{wait_press}

### Talk Patty-Shannan
<!-- trigger: Talk: Patty → Shannan -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty (or Daisy) on the left, Shannan on the right. -->

#### `PattyDaisy_ShannanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Shannan
**Patty:** {font_0}シャナンさまぁ
<!-- lit: Lord Shannan-aaa. -->
**Shannan:** {pause 16}{font_0}うむっ･･･
<!-- lit: Hm... -->
{wait_press}
**Patty:** {scroll_all}
{font_0}うむっ､じゃないでしょ
ほら､お弁当､私の手作りなのよ
<!-- lit: It isn't "hm"! Look, a lunch box, and I made it myself. -->
**Shannan:** {pause 16}{font_0}おまえは･･･
まるでピクニックにでも来てるようだな
<!-- lit: You... it's as if you had come on a picnic. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}だってあたし､ヒマなんだもん
このところ､あまり出番もないし
<!-- lit: But I'm free, you see. And lately there haven't been many turns for me. -->
**Shannan:** {pause 16}{font_0}だからといって私のジャマをするな
ここは戦場なのだ
<!-- lit: Even so, don't get in my way. This is a battlefield. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}あっ､ひどい･･･
シャナン様まで
あたしをお荷物あつかいにするのね‖

せっかく心を込めて
お弁当を作ったのに･･･
いいわよ､もう！\
<!-- lit: Oh, how cruel... even Lord Shannan treats me as baggage. Though I made the lunch box with all my heart. Fine, then! -->
**Shannan:** {pause 16}{font_0}おい､{child_name Patty}･･･
すまぬ､少し言い過ぎた､許せ･･･
<!-- lit: Hey, {child_name Patty}... I'm sorry, I said a little too much. Forgive me. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}じゃあ､お弁当たべてくれる？
ホント？　ああ､よかった･･･
シャナン様､大好きよ！{wait_press}
<!-- lit: Then will you eat the lunch box? Really? Oh, good... Lord Shannan, I love you so much! -->

### Talk Patty-Lester
<!-- trigger: Talk: Patty → Lester; if married; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Patty on the left, Lester on the right. -->

#### `PattyLesterTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Lester
<!-- direction: Patty on the left, first box. -->
**Patty:** {child_name Lester}{font_0}､はい！
<!-- lit: Lester, here you are! -->
**Lester:** {pause 16}{font_0}おっ､{child_name Patty}､待っていたんだ
もう腹がへって目がまわりそうだぜ
<!-- lit: Oh, {child_name Patty}, I was waiting. I'm so hungry my eyes are about to spin. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}そうだと思って今日は大盛りにしたのよ
ねっ､おいしい？
<!-- lit: I thought so, so today I made a big serving. Hey, is it delicious? -->
**Lester:** {pause 16}{font_0}うまい！　{child_name Patty}の弁当は最高だな
<!-- lit: Delicious! {child_name Patty}'s lunch box is the best. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}ふふっ､もちろんよ！
<!-- lit: Hee hee, of course! -->
{wait_press}

### Talk Nanna-Seliph
<!-- trigger: Talk: Nanna → Seliph -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna (or Jeanne) on the left, Seliph on the right. -->

#### `NannaJeanne_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Seliph
<!-- direction: Nanna on the left, first box. -->
**Nanna:** {font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
**Seliph:** {pause 16}{child_name Nanna}{font_0}か､きびしい戦いが続くけど
きみはむちゃをするな
<!-- lit: {child_name Nanna}, is it? The fighting is hard and goes on, but you, don't overdo it. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､心得ています
でもセリス様が心配です
無理をしないでくださいね\
<!-- lit: Yes, I know. But I'm worried about you, Lord Seliph. Please don't push yourself. -->
**Seliph:** {pause 16}{font_0}うん､でもね､ここまで来たんだ
もう少しだからがんばるよ
<!-- lit: Yes, but you see, we've come this far. It's only a little more, so I'll do my best. -->
{wait_press}
**Nanna:** {scroll_all}
私はセリス様を見守る事くらいしか
できないけど､
ずっと､いのり続けていますから･･･\
<!-- lit: All I can do is watch over you, Lord Seliph, but I will keep praying always. -->
**Seliph:** {pause 16}{font_0}ありがとう{child_name Nanna}､きみの力を感じてる
私を見守っていてほしい
<!-- lit: Thank you, {child_name Nanna}. I feel your strength. I'd like you to keep watching over me. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､セリス様･･･
<!-- lit: Yes, Lord Seliph... -->
{wait_press}

### Talk Nanna-Ares
<!-- trigger: Talk: Nanna → Ares -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna on the left, Ares on the right. -->

#### `NannaAresTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Ares
**Nanna:** {font_0}アレス､むちゃはだめよ
あなたにはアグストリアの再建という
大きな仕事が残っているのだから\
<!-- lit: Ares, don't be reckless. You have the great task of rebuilding Augustria left to you. -->
**Ares:** {pause 16}{font_0}ああ､わかっているさ
こんな戦いで死ぬつもりはない
‖‖

俺は父上の遺志を継いで
アグストリアを立派な国にしてみせる
‖
<!-- lit: Yes, I know. I don't intend to die in a fight like this. I'll carry on Father's will and make Augustria a fine country. -->

**Nanna:** {font_0}よかった､それでこそアレスだわ
エルトシャン王もラケシス母さまも
きっとお喜んでくれると思います\
<!-- lit: I'm glad, that's just like you, Ares. I'm sure King Eldigan and Mother Lachesis will be pleased. -->
**Ares:** {pause 16}{font_0}だが{child_name Nanna}､俺一人ではダメだ
おまえにも手伝ってほしい
<!-- lit: But {child_name Nanna}, I can't do it alone. I want you to help me too. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､もちろんよ
私はあなたと生きて行くと決めた､
母のようなまちがいはしないわ\
<!-- lit: Yes, of course. I've decided to live with you; I won't make a mistake like my mother's. -->
**Ares:** {pause 16}{font_0}おば上はわが父エルトシャンを
愛しておられたのだろうか？･･･
<!-- lit: I wonder whether my aunt loved my father Eldigan...? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､異母兄妹ですもの
別に不思議はないでしょう
<!-- lit: Yes, they were half brother and sister, after all. It's not particularly strange, is it? -->
**Ares:** {pause 16}{font_0}そういえば俺達は従兄弟だったな
<!-- lit: Now that you say so, we two are cousins. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ふふっ､もっと不思議はないでしょう
<!-- lit: Hee hee, there's no more strangeness than that, is there? -->
{wait_press}

### Talk Nanna-Leif
<!-- trigger: Talk: Nanna → Leif -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Nanna on the left, Leif on the right. -->

#### `NannaLeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Leif
**Nanna:** {font_0}リーフ様､
この戦いはいつ終わるのでしょうか
<!-- lit: Lord Leif, when will this war end? -->
**Leif:** {pause 16}{font_0}それは私にもわからない
だが､勝利が目前に迫っていることだけは
まちがいないだろう{wait_press}
<!-- lit: I don't know that either. But that victory is close at hand is surely beyond doubt. -->
**Nanna:** {scroll_all}
{font_0}リーフ様は
レンスターに帰られるのでしょう？
<!-- lit: Lord Leif, you will return to Leinster, won't you? -->
**Leif:** {pause 16}{font_0}ああ､そのつもりだ
戦乱にあけくれたトラキア半島に
統一国家を作ることは父上のゆめだった‖‖

私はその遺志を受け継ぐつもりだ
{child_name Nanna}もそのつもりでいてほしい
‖
<!-- lit: Yes, that's my intention. Making a unified nation on the war-torn Thracian peninsula was Father's dream. I mean to inherit that will. I want {child_name Nanna} to have that intention too. -->

**Nanna:** {font_0}はい､私はどこまでも
リーフ様について行きます
たとえ地の果てまでも･･･{wait_press}
<!-- lit: Yes, I will follow Lord Leif anywhere, even to the ends of the earth... -->

### Talk Fee-Seliph
<!-- trigger: Talk: Fee → Seliph; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee (or Hermina) on the left, Seliph on the right. -->

#### `FeeHermina_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Seliph
<!-- direction: Fee on the left, first box. -->
**Fee:** {font_0}セリス様､
敵の様子を見てきましょうか？
<!-- lit: Lord Seliph, shall I go and see how the enemy is? -->
**Seliph:** {pause 16}{font_0}いや､むちゃはするな
この戦いは今までとはちがう
{child_name Fee}は私の側から離れるな{wait_press}
<!-- lit: No, don't be reckless. This fight is different from the ones until now. {child_name Fee} must not leave my side. -->
**Fee:** {scroll_all}
{font_0}はい･･･
<!-- lit: Yes... -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアが心配か？
<!-- lit: {child_name Fee}, are you worried about Silesse? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､少しね
あちらでも戦いが始まったのでしょう
<!-- lit: Yes, a little. The fighting has begun over there too, hasn't it? -->
**Seliph:** {pause 16}住民達が蜂起したようだ
戦いは有利に進んでいるそうだよ
<!-- lit: It seems the residents have risen up. They say the fighting is going in our favour. -->
{wait_press}
**Fee:** {scroll_all}
本当ですか！　ああ､よかった･･･
<!-- lit: Really?! Oh, that's good... -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアに帰りたい？
<!-- lit: {child_name Fee}, do you want to go back to Silesse? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}そんなことはありません！
わたしはセリス様のお側が一番いいです
<!-- lit: That's not so at all! I like being at your side, Lord Seliph, best. -->
**Seliph:** {pause 16}{font_0}そうか･･･ありがとう{child_name Fee}
私は{child_name Fee}がいてくれて心強いな
<!-- lit: I see... thank you, {child_name Fee}. I feel reassured that {child_name Fee} is with me. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}セリス様はわたしのゆめだから･･･
ずっとお側にいたいです･･･
<!-- lit: Because Lord Seliph is my dream... I want to be at your side always. -->
{wait_press}

### Talk Fee-Arthur
<!-- trigger: Talk: Fee → Arthur; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee (or Hermina) on the left, Arthur (or Amid) on the right. -->

#### `FeeHermina_ArthurAmidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Arthur
<!-- direction: Fee on the left, first box. -->
**Fee:** {child_name Arthur}{font_0}､何してるの？
<!-- lit: Arthur, what are you doing? -->
**Arthur:** {pause 16}何してるって､
戦ってるのに決まってるだろ
{child_name Fee}は気楽でいいな{wait_press}
<!-- lit: What am I doing? Fighting, of course. {child_name Fee} has it easy, doesn't she. -->
**Fee:** {scroll_all}
{font_0}まっ､ごあいさつね！
<!-- lit: Well, what a greeting! -->
**Arthur:** {pause 16}{font_0}ほらっ､またすぐふくれる
そんなことだからきみは･･･
<!-- lit: See, you swell up right away again. Because you're like that, you... -->
{wait_press}
**Fee:** {scroll_all}
可愛げがないって言いたいのでしょ
悪かったわねっ
<!-- lit: You want to say I'm not cute, don't you? Well, sorry! -->
**Arthur:** {pause 16}{font_0}ちがうよ､誤解されるって言いたいのさ
{child_name Fee}は可愛いよ､
ぼくの大事な人だもの{wait_press}
<!-- lit: No, I mean you get misunderstood. {child_name Fee} is cute. You're someone important to me. -->
**Fee:** {scroll_all}
{font_0}ア､{child_name Arthur}･･･､やめてよ！
<!-- lit: A-Arthur... stop it! -->
**Arthur:** {pause 16}{child_name Fee}{font_0}､ぼく達､一緒になろうよ
この戦争が終わったら
シレジアに帰って一緒にくらそう{wait_press}
<!-- lit: {child_name Fee}, let's be together. When this war is over, let's go back to Silesse and live together. -->
**Fee:** {scroll_all}
{child_name Arthur}{font_0}･･･本気なのね･･･
うん､うれしい･･･ありがとう･･･
<!-- lit: {child_name Arthur}... you're serious. Yes, I'm happy... thank you. -->
{wait_press}

### Talk Fee-Oifey
<!-- trigger: Talk: Fee → Oifey; married couples only; after Frisia is seized; until Julius dies -->
<!-- setting: INT. CASTLE TALK — MAP -->
<!-- direction: Fee on the left, Oifey on the right. -->

#### `FeeOifeyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Oifey
<!-- direction: Fee on the left, first box. -->
**Fee:** {font_0}オイフェさん､
敵の様子を見てきましょうか？
<!-- lit: Mr. Oifey, shall I go and see how the enemy is? -->
**Oifey:** {pause 16}{font_0}フィーか､やめておけ､
弓でうち落とされてしまうぞ
<!-- lit: Oh, Fee? Don't. You'd be shot down by arrows. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あのね､オイフェさん･･･
<!-- lit: You know, Mr. Oifey... -->
**Oifey:** {pause 16}{font_0}うん･･･？
<!-- lit: Hm...? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あなたってえらいと思うな
自分の人生を犠牲にして
皇子ために生きてきたのでしょう\
<!-- lit: I think you're admirable. You sacrificed your own life and have lived for the prince, haven't you? -->
**Oifey:** {pause 16}{font_0}うむ･･･私たちは前の戦争で
心ならずも生き残ってしまった
‖‖

そして､われらに残された使命は
死ぬこと以上に辛いことだった
それはきみの父上や母上も同じだ･･･‖
<!-- lit: Hm... in the last war we survived against our will. And the mission left to us was harder than dying. The same goes for your father and mother... -->

**Fee:** {font_0}このごろね､少しだけわかってきたの
父や母の生き方が･･･
‖

わたし､子供だった
オイフェさんとお話しするようになって
いろんなものが見えてきた\
<!-- lit: Lately, you know, I've begun to understand a little, how my father and mother lived. I was a child. Since I started talking with Mr. Oifey, I've come to see all sorts of things. -->
**Oifey:** {pause 16}{font_0}そうか･･･私も昔､
フュリーどのには世話になったからな
これで少しは恩返しができたかな{wait_press}
<!-- lit: I see... I too owed a debt long ago to Lady Erinys. I wonder if I've repaid a little of it. -->
**Fee:** {scroll_all}
{font_0}あの･･･オイフェさん､
これか⅛らもいろいろ教えてくださいね
わたしはもっと大人になりたいの\
<!-- lit: Um... Mr. Oifey, please teach me all sorts of things from now on too. I want to be more grown-up. -->
**Oifey:** {pause 16}{font_0}そんなに背のびをしなくていいよ
少しずつ大人になればいい
<!-- lit: You don't have to stretch up so. You can become an adult little by little. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}だめ！　それじゃオイフェさん
おじいさんになってしまうもの！
<!-- lit: No! Then Mr. Oifey would become an old man! -->
**Oifey:** {pause 16}{font_0}おいおい､フィー･･･
<!-- lit: Hey, hey, Fee... -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->
<!-- setting: EXT. VILLAGE — MAP -->

### Village 1: The Poem of the Crusaders
<!-- trigger: Visit: village 1 -->

#### `Village1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right CivilianOldMan
<!-- direction: The old man on the right. -->
<!-- speaker: Old Man -->
勇者の末裔達よ､
そなた達に聖戦士の詩をきかせよう
‖
<!-- lit: Descendants of the brave, I shall let you hear the poem of the crusaders. -->

<!-- speaker: Old Man -->
～黒騎士ヘズル､
　魔剣ミストルティンをもって闇を裂き
‖
<!-- lit: ~The black knight Hezul, with the demon sword Mystletainn, split the darkness, -->

<!-- speaker: Old Man -->
　聖剣士オード､
　神剣バルムンクをもって闇を打ち払い
‖
<!-- lit: the holy swordsman Odo, with the divine sword Balmung, struck away the darkness, -->

<!-- speaker: Old Man -->
　聖騎士バルド､
　聖剣ティルフィングをもって
　闇をてらす‖
<!-- lit: the holy knight Baldo, with the holy sword Tyrfing, lit the darkness, -->

<!-- speaker: Old Man -->
　そして最後に聖者ヘイム
　ナーガの聖書をもって天にいのる
‖
<!-- lit: and lastly the saint Heim prays to heaven with the scripture of Naga. -->

<!-- speaker: Old Man -->
　いのりは光､光は白い竜となり
　暗黒の竜に戦いを挑む
‖
<!-- lit: The prayer is light, the light becomes a white dragon, and challenges the dark dragon to battle. -->

<!-- speaker: Old Man -->
　白き竜と黒き竜
　光と闇の､
　いつ果てるともしれぬ長い戦い‖
<!-- lit: The white dragon and the black dragon, a long battle of light and dark that knows no end. -->

<!-- speaker: Old Man -->
　いきつくところは勝利か
　それとも死か
‖
<!-- lit: Where it ends up is victory, or else death. -->

<!-- speaker: Old Man -->
　だが私は恐れはしない
　たとえ我らの戦いが
　敗北に終わろうとも‖
<!-- lit: But I do not fear. Even if our battle ends in defeat, -->

<!-- speaker: Old Man -->
　我らが求めた光は
　決して失われはしない
‖
<!-- lit: the light we sought will surely never be lost. -->

<!-- speaker: Old Man -->
　私は信じる
　我らの心を受け継ぐ者を
‖
<!-- lit: I believe: in those who will inherit our hearts. -->

<!-- speaker: Old Man -->
　私は信じる
　我らの光をうけつぐものを～
‖

どうじゃな､心地よいひびきじゃろ
<!-- lit: I believe: in those who will carry on our light~ How about that, a pleasant sound, isn't it? -->
{wait_press}

### Village 2: The Old Man's Charge
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: Brave ones, descendants of the crusaders, whether this war is a true holy war is entrusted to your hands. Throw all the strength and courage you have stored up so far into this war. And believe that your future lies where those two lights shine! -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. BELHALLA REGION — MAP, BEFORE A FIGHT -->

### Battle Seliph-Julius; Julia-Julius
<!-- trigger: Combat: Seliph vs Julius; Julia vs Julius; once -->

#### `Seliph_JuliusBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{font_0}フッ､セリスか
･･･光の皇子だと？
わらわせるな‖

バルドの戦士など
私の相手にもならぬ！
死ぬのはおまえの方だ！！{wait_press}
<!-- lit: Hmph, Seliph, is it. A prince of light, you say? Don't make me laugh. A warrior of Baldr is no match for me. The one who dies is you! -->

#### `Julia_JuliusBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ユ､ユリア
･･･なぜおまえが･･･
マンフロイめ､ぬかったな！！{wait_press}
<!-- lit: Ju-Julia... why are you...! Manfroy, you slipped up! -->

### Battle Iuchar-Brian; Iucharba-Brian: Brian and His Brothers
<!-- trigger: Combat: Iuchar vs Brian; Iucharba vs Brian; once -->

#### `Iuchar_BrianBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Brian
@right Iuchar
**Brian:** {font_0}むっ､おまえはヨハンだな
この裏切り者め！
ドズル家を滅ぼすつもりか！\
<!-- lit: Hm, you're Johan. You traitor! Do you mean to destroy the house of Dozel! -->
<!-- direction: Iuchar on the right. -->
**Iuchar:** {pause 16}兄上､心配するな
ドズル家は私が立派に再建してみせる
もう兄上の出る幕はないのだ{wait_press}
<!-- lit: Brother, don't worry. I'll rebuild the house of Dozel splendidly. There's no more place for you to come out, brother. -->
**Brian:** {scroll_all}
<!-- direction: Brian on the left. -->
{font_0}き､きさま･･･
<!-- lit: Y-you... -->
{wait_press}

#### `Iucharba_BrianBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Brian
@right Iucharba
**Brian:** {font_0}ヨハルヴァ！！　このバカ弟め！
ドズル家をつぶすつもりか！！
<!-- lit: Iucharba! You foolish brother! Do you mean to crush the house of Dozel!! -->
<!-- direction: Iucharba on the right. -->
**Iucharba:** {pause 16}{font_0}ブリアン兄貴か
‖‖

ふん､心配するな
ドズル公国は俺が守ってやるよ
民もそれを望んでいるさ‖
<!-- lit: Brian, big brother, is it. Hmph, don't worry. I'll protect the duchy of Dozel. The people want it too. -->

<!-- direction: Brian on the left. -->
**Brian:** {font_0}な､なんだと！
きさま･･･ただではおかん！
<!-- lit: Wh-what! You... I won't let you off lightly! -->
{wait_press}

### Battle Tine-Hilda; Arthur-Hilda
<!-- trigger: Combat: Tine vs Hilda; Arthur vs Hilda; once -->

#### `TineLinda_HildaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left HildaChFinal
@right Tine
<!-- direction: Hilda on the left, Tine on the right. -->
<!-- speaker: Hilda -->
**HildaChFinal:** {font_0}ほほほ､来たね{child_name Tine}
待っていたよ
‖

おまえだけは
この手で殺してやろうと思っていたのさ
<!-- lit: Ho ho ho, you've come, [name]. I was waiting. You alone I thought I'd kill with this hand. -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}そうはいかないわ！
お母さま､見ていて下さい
ヒルダは私が殺します！！{wait_press}
<!-- lit: That won't happen! Mother, please watch! I will kill Hilda!! -->

#### `Arthur_HildaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left HildaChFinal
@right Arthur
<!-- direction: Hilda on the left, Arthur on the right. -->
<!-- speaker: Hilda -->
**HildaChFinal:** {font_0}ほほほ､
おまえはティルテュの息子だってね
‖

あの女はあたしがいじめ殺してやったが
そのかたきうちに来たのかい？
<!-- lit: Ho ho ho, so you're Tailtiu's son, they say. I bullied that woman to death; have you come to avenge her? -->
<!-- direction: Arthur on the right. -->
**Arthur:** {pause 16}{font_0}ああ､妹の手は汚したくないからな･･･
<!-- lit: Yes. Because I don't want to dirty my sister's hands... -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- direction: Hilda on the left. -->
<!-- speaker: Hilda -->
{font_0}そうか､
それなら地獄への道連れにしてやるよ！
<!-- lit: I see. Then I'll make you a companion on the road to hell! -->
{wait_press}

### Battle Febal-Scipio; Lester-Scipio
<!-- trigger: Combat: Febal vs Scipio; Lester vs Scipio; once -->

#### `Febal_ScipioBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Scipio
@right Febal
<!-- direction: Scipio on the left, Febal on the right. -->
**Scipio:** {font_0}なんだおまえは？
<!-- lit: Who are you? -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}俺はファバル､ブリギッドの子供だ
<!-- lit: I'm Febal, Brigid's child. -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　ブリギッド伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならば､ちょうどいい
ここで死んでもらおう！
<!-- lit: What? Aunt Brigid's!? I see... you're that traitor's child! Then it's just right. Die here. -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}{font_0}ふん､それは俺が言うセリフだ！
<!-- lit: Hmph, that's my line! -->
{wait_press}

#### `Lester_ScipioBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Scipio
@right Lester
<!-- direction: Scipio on the left, Lester on the right. -->
**Scipio:** {font_0}なんだおまえは･･･
<!-- lit: Who are you... -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}私はレスター･･･エーディンの子供だ
<!-- lit: I'm Lester... Edain's child. -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　エーディン伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならばちょうどいい
ここで死んでもらおう！
<!-- lit: What? Aunt Edain's!? I see... you're that traitor's child! Then it's just right. Die here. -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}{font_0}ふっ､それは私が言うセリフだな
<!-- lit: Hmph, that's my line. -->
{wait_press}

### Battle Tine-Ishtar
<!-- trigger: Combat: Tine vs Ishtar; once -->

#### `TineLinda_IshtarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left IshtarChFinal
@right Tine
<!-- direction: Ishtar on the left, Tine on the right. -->
<!-- speaker: Ishtar -->
**IshtarChFinal:** {child_name Tine}{font_0}･･･
<!-- lit: [Name]... -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}イシュタル姉様､もうやめて下さい！
姉様はわたしに優しくして下さいました
こんな戦いなど望まれていないはずです{wait_press}
<!-- lit: Sister Ishtar, please stop now! You were kind to me. You can't want a battle like this. -->
**IshtarChFinal:** {scroll_all}
<!-- direction: Ishtar on the left. -->
<!-- speaker: Ishtar -->
{font_0}･･･私はまちがっていたのかもしれない
だけど､もう後へはもどれないの･･･
許してね､{child_name Tine}･･･{wait_press}
<!-- lit: ...Perhaps I was wrong. But I can no longer go back. Forgive me, [name]... -->

### Battle Seliph-Manfroy
<!-- trigger: Combat: Seliph vs Manfroy; once -->

#### `Seliph_ManfroyBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Manfroy
@right Seliph
<!-- direction: Manfroy on the left, Seliph on the right. -->
**Manfroy:** {font_0}くくく･･･来たか小僧､待っていたぞ
<!-- lit: Heh heh heh... you've come, boy. I've been waiting. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ！
ユリアに術をかけたのはおまえだな！
<!-- lit: Manfroy! It was you who cast the spell on Julia! -->
{wait_press}
**Manfroy:** {scroll_all}
<!-- direction: Manfroy on the left. -->
{font_0}そうだ､わしを倒さぬ限り術は解けぬ
ふふふ､あの娘も母親と同じよ
わしの手の内で踊るのじゃ･･･\
<!-- lit: That's so. The spell won't undo unless you defeat me. Heh heh, that girl too is the same as her mother. She dances in the palm of my hand. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}そうか､やっぱりおまえが母上を･･･
くっ･･･そうか･･･すべてはおまえが･･･
<!-- lit: I see, so it was you after all who [did that to] Mother... Ugh... I see... all of it was you... -->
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
<!-- lit: Heh heh, you finally noticed... It was all in wishing for Loptous's rebirth. And our wish has been achieved. The great dark god has descended on Julius, and soon the world will be closed in darkness. There is no way to stop it now. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ･･･
‖‖

父の悲しみ､母の嘆き･･･
すべてはおまえのはか⅛りごと･･･
その邪悪な野心によるものか･･･‖

くっ･･･マンフロイ！！
私は許さない････
きさまだけは､絶対に許さない！！！{wait_press}
<!-- lit: Manfroy... Father's sorrow, Mother's grief... all of it your scheme... Is it from that wicked ambition... Ugh... Manfroy! I won't forgive... You alone I will never, never forgive!!! -->

### Battle Altena-Arion
<!-- trigger: Combat: Altena vs Arion; once -->

#### `Altena_ArionBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ArionCh09
@right Altena
<!-- direction: Arion on the left, Altena on the right. -->
<!-- speaker: Arion -->
**ArionCh09:** {font_0}アルテナか･･･
おまえだけには会いたくなかったな
私はまだ生き恥をさらしている･･･\
<!-- lit: Altena, is it... You alone I didn't want to meet. I'm still exposing my shame of living. -->
<!-- direction: Altena on the right. -->
**Altena:** {pause 16}兄上･･･
<!-- lit: Brother... -->
{wait_press}

### Battle Roberto
<!-- trigger: Combat: anyone vs Roberto (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `RobertoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Roberto
<!-- direction: Roberto on the right. -->
{font_0}これは絶好の賞金首だな
悪いが死んでもらうぞ！
<!-- lit: This is a perfect bounty head. Sorry, but you're going to die. -->
{wait_press}

### Battle Boece
<!-- trigger: Combat: anyone vs Boece (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BoeceBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Boece
<!-- direction: Boece on the right. -->
{font_0}またつまらぬものを
きらねばならぬのか･･･
<!-- lit: Must I cut another worthless thing again... -->
{wait_press}

### Battle Rodin
<!-- trigger: Combat: anyone vs Rodin (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `RodinBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Rodin
<!-- direction: Rodin on the right. -->
{font_0}な､なんとしたことだ･･･
おのれ！
<!-- lit: Wh-what has happened... Damn you! -->
{wait_press}

### Battle Uphir
<!-- trigger: Combat: anyone vs Uphir (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `UphirBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Uphir
<!-- direction: Uphir on the right. -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: Heh heh... foolish humans... become the prey of my dark magic. -->

### Battle Fisher
<!-- trigger: Combat: anyone vs Fisher (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `FisherBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}くそっ､その首､
たたき落としてやる！！
<!-- lit: Damn, I'll knock that head off! -->
{wait_press}

### Battle Brian
<!-- trigger: Combat: anyone vs Brian (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BrianBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Brian
<!-- direction: Brian on the right. -->
{font_0}よくも父を殺してくれたな
ドズル家三代にわたるうらみ
思い知れ！{wait_press}
<!-- lit: You killed my father so! Three generations of Dozel's grudge: feel it! -->

### Battle Dagon
<!-- trigger: Combat: anyone vs Dagon (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `DagonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueDagon
<!-- direction: Script and death quote named ) on the right. -->
<!-- speaker: Dagan -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: Heh heh... foolish humans... become the prey of my dark magic. -->

### Battle Hilda
<!-- trigger: Combat: anyone vs Hilda (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `HildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHildaChFinal
<!-- direction: Hilda on the right. -->
<!-- speaker: Hilda -->
{font_0}ふん､そう度々やられて
たまるものか！
<!-- lit: Hmph, I won't be beaten so often. -->
{wait_press}

### Battle Scipio
<!-- trigger: Combat: anyone vs Scipio (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ScipioBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueScipio
<!-- direction: Scipio on the right. -->
{font_0}わが父アンドレイのうらみ､
今こそ晴らしてくれる！！
<!-- lit: I'll avenge my father Andre's grudge right now!! -->
{wait_press}

### Battle Balan
<!-- trigger: Combat: anyone vs Balan (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BalanBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Balan2
<!-- direction: Baran on the right. -->
<!-- speaker: Baran -->
{font_0}くふふ･･･
ばかな人間どもよ･･･
わが暗黒魔法のえじきとなれ{wait_press}
<!-- lit: Heh heh... foolish humans... become the prey of my dark magic. -->

### Battle Meng
<!-- trigger: Combat: anyone vs Meng (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `MengBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}わるいね､死んでもらうよ！
<!-- lit: Sorry, but you're going to die. -->
{wait_press}

### Battle Meabel
<!-- trigger: Combat: anyone vs Meabel (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `MabelBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMabel
<!-- direction: Meabel on the right. -->
<!-- speaker: Meabel -->
{font_0}くらえっ　必殺の剣！！
<!-- lit: Take this! My killer sword! -->
{wait_press}

### Battle Breg
<!-- trigger: Combat: anyone vs Breg (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BregBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}･････しね！
<!-- lit: ...Die! -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ArionBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Arion
<!-- direction: Arion on the right. -->
{font_0}すまぬな･･･
<!-- lit: Forgive me... -->
{wait_press}

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
<!-- direction: Ishtar on the right. -->
{font_0}もはや言うべき言葉はない･･･
きさまに雷神イシュタルの
最後の戦いを見せてやろう！{wait_press}
<!-- lit: There are no words left to say. I'll show you the last battle of the thunder god Ishtar. -->

### Battle Julia
<!-- trigger: Combat: anyone vs Julia (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right JuliaEnemy
<!-- direction: Julia the possessed on the right. -->
<!-- speaker: Julia -->
{font_0}ククク･･･････
<!-- lit: Kuku... -->
{wait_press}

### Battle Manfroy
<!-- trigger: Combat: anyone vs Manfroy (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ManfroyBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}ばかな･･･わしが生涯をかけて
築いてきたものを･･･
くっ､きさま達､許さぬ！！{wait_press}
<!-- lit: Absurd... what I built over my whole life... Ugh, you lot, I won't forgive!! -->

### Battle Julius
<!-- trigger: Combat: anyone vs Julius (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliusBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ふふふ･･･血迷ったか
おまえごときに私は倒せぬ
<!-- lit: Heh heh heh... have you gone mad? A man like you can't defeat me. -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `DeathQuote/Gen2Player/JuliaEvil`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right JuliaEnemy
<!-- speaker: Julia -->
{font_0}ウウッ･･････････
{pause 64}{scroll}
<!-- lit: Uu... [she is possessed] -->

@right Julia
<!-- direction: (the real portrait) on the right. -->
ああ･･････セリス･･･さま･･･
<!-- lit: Ah... Seliph... sir... -->
{wait_press}

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalSeliph`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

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
<!-- lit: Guguu... Seliph... remember this... As long as humans have that base heart, I will revive again. ...Take heed... humans... guh. -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalJulia`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{set_speed 12}{font_0}グググ･･･ナーガヨ､
マタシテモ
ワシノジャマヲ　スルカ･･･{pause 200}\
<!-- lit: Guguu... Naga, again you get in my way... -->

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalDefault`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{play_song $30}{set_speed 12}{pause 15}{font_0}グワォォォォォォォォォォー
<!-- lit: Gwaooooooh— -->
{pause 200}\

### Death Quotes: Final Enemies
<!-- trigger: Defeated: Arion, Balan, Breg, Boece, Brian, Dagon, Fisher, Hilda, Ishtar, Uphir, Meabel, Manfroy, Meng, Roberto, Rodin or Scipio -->

#### `DeathQuote/Gen2EnemyNPC/ArionChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Arion
<!-- direction: Arion on the right. -->
{font_0}く･･･アルテナ･･･
<!-- lit: Ku... Altena... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Balan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Balan2
<!-- direction: Baran on the right. -->
<!-- speaker: Baran -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: Guguu... Lord Julius... forgive me... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Breg`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}イシュタル様･･･姉上･･･
<!-- lit: Lady Ishtar... elder sister... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Boece`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Boece
<!-- direction: Boece on the right. -->
{font_0}お･･･おそろしい奴だ･･･
<!-- lit: A fr-frightening fellow... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Brian`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Brian
<!-- direction: Brian on the right. -->
{font_0}スワンチカの斧が
こうもたやすく敗れるとは･･･
本当にこれで良かったのか･･･{pause 200}\
<!-- lit: To think Swanchika's axe would be beaten so easily... was this really right... -->

#### `DeathQuote/Gen2EnemyNPC/Dagon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDagon
<!-- direction: Dagan on the right. -->
<!-- speaker: Dagan -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: Guguu... Lord Julius... forgive me... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Fisher`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}な､なんてことだ･･･
<!-- lit: Wh-what a thing... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/HildaChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHildaChFinal
<!-- direction: Hilda on the right. -->
<!-- speaker: Hilda -->
{font_0}くうー､くやしい･･･
イシュタル･･･このうらみ
晴らしてくれ･･･{pause 200}\
<!-- lit: Gh, how galling... Ishtar... take revenge for this grudge... -->

#### `DeathQuote/Gen2EnemyNPC/IshtarChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ishtar
<!-- direction: Ishtar on the right. -->
{font_0}ユリウス様･･･わたしは･･･
<!-- lit: Lord Julius... I... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Uphir`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Uphir
<!-- direction: Uphir on the right. -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: Guguu... Lord Julius... forgive me... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Mabel`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMabel
<!-- direction: Meabel on the right. -->
<!-- speaker: Meabel -->
{font_0}イシュタル様､
お許しください･･･
<!-- lit: Lady Ishtar, please forgive me... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Manfroy`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}ユリウス様･･･
ロプト帝国をどうか･･･
<!-- lit: Lord Julius... the Loptous empire, please... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Meng`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}イシュタル様､ご武運を･･･
<!-- lit: Lady Ishtar, good luck in battle... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Roberto`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Roberto
<!-- direction: Roberto on the right. -->
{font_0}ぐふっ･･･そんなバカな･･･
<!-- lit: Gufh... how absurd... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Rodin`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Rodin
<!-- direction: Rodin on the right. -->
{font_0}く･･･これも天罰か･･･
<!-- lit: Ku... is this too Heaven's punishment... -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Scipio`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueScipio
<!-- direction: Scipio on the right. -->
{font_0}ちっ･･･なんてことだ･･･
<!-- lit: Tch... what a thing... -->
{pause 200}\

## Appendix — Unused and engine-only scripts
<!-- trigger: Not played -->

#### `EddaSeizedClaudeChildrenAloneStart`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: (splice) -->
{unit2_name}が{stack_nl}{stack_eof}
<!-- lit: [Unit's name] (SUBJ) -->
{no_eof}

#### `UnusedSeliphLewynTalk`
<!-- box: map/default (224px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリスよ､よくやった
よく苦しみにたえてここまで来たな
{wait_press}
<!-- lit: Seliph, well done. You have borne the suffering well and come this far. -->
