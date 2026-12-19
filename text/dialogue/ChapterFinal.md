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
<!-- lit: Seliph and the others' long journey was at last about to meet its final time.
‖ The Liberation Army's exploits gave courage to the people gasping under the Empire's oppression,
‖ and the inhabitants rose up in various places. -->

<!-- direction: The camera pans north; **Silesse lights up**. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Silesse}{font_0}まず最初にシレジアが住民の手に戻り､
{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: First, Silesse returned to the hands of its inhabitants, -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Agustria}{font_0}そして次に､アグストリアが
解放軍に呼応して兵を挙げた｡{wait_press}{wm_clear_highlight}{pause 30}{scroll}
<!-- lit: and then, Augustria raised troops in response to the Liberation Army. -->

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
<!-- lit: But, in the Grannvale homeland still,
‖ the axe knightly order, the Grauritter, led by Young Lord Brian of Dozel,
‖ the bow knightly order, the Beigeritter, led by Young Lord Scipio of Yngvi,
‖ the thunder knightly order, the Gelbritter, and others, led by Ruling Queen Hilda of Frisia,
‖ elite knightly orders were kept in reserve,
‖ and, in Belhalla, Ishtar and the Demon Prince Julius,
‖ commanding the mysterious Twelve Deadlords, kept an eerie silence.
‖ Already more than a year since the uprising in Isaach,
‖ the Twelve Holy Warriors had been divided into light and dark, and a wretched fighting of kin striking kin went on.
‖ And now, the last Holy War had begun… -->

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
<!-- lit: Has Father {-ue} died… -->
**Manfroy:** {pause 16}皇帝などもはや無用の人間
殺す手間がはぶけたというものです
{wait_press}
<!-- lit: [POL] An emperor and the like is by now a useless person. It is something you could call the trouble of killing him being saved. -->
**Julius:** {scroll_all}
ふっ､父上も哀れなものよ
きさまに利用されるだけ利用されて
用が無くなれば無惨にすてられるか\
<!-- lit: [wry] Father {-ue} too is a pitiable thing. Used by you {contempt} for all that he could be used, and when the use is gone, cruelly thrown away? -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}すべては殿下の御為です
‖‖

アルヴィス卿は
ロプトの血を受け継ぎながら
帝国の再興には反対されておりました‖

卿は炎の聖戦士ファラの気質を
強くお持ちでしたから
いずれは殿下に敵対されたでしょう‖
<!-- lit: [POL] It is all for His Highness's sake [HON].
‖ Lord Arvis, while inheriting Loptyr's blood, was opposed [HON] to the restoration of the Empire.
‖ The Lord had strongly [HON] the temperament of Vala, the holy warrior of fire, so sooner or later he would have become hostile [HON] to His Highness. -->

<!-- direction: Julius on the left. -->
**Julius:** わかっているさ､ところで､
反乱軍はシアルフィまで来たそうだな
帝都の守りは大丈夫なのか？\
<!-- lit: I know. By the way, the rebel army has come as far as Chalphy, I hear [SAY]. Is the defense of the imperial capital all right? -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}ご安心ください､シアルフィの奪回は
エッダのロダン司祭と
ドズルのブリアン公子に命じてあります‖‖

ご心配にはおよびません
‖
<!-- lit: [POL] Please be at ease. The recapture of Chalphy, I have ordered of Priest Rodin of Edda and Young Lord Brian of Dozel.
‖ There is no need for you to worry [HON]. -->

<!-- direction: Julius on the left. -->
**Julius:** そうか･･･
ところでユリアはどうしている？
<!-- lit: I see… By the way, what is Julia doing? -->
<!-- direction: Manfroy on the right. -->
**Manfroy:** {pause 16}この城の牢にとらえております
だれか､ユリア皇女を連れてこい！
‖‖
<!-- lit: [POL] I am holding her caught in a cell of this castle. [PLN] Someone, bring Imperial Princess Julia! -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
<!-- direction: Julia's portrait appears on the right, with no other portrait. -->
････････
<!-- lit: … -->
‖

<!-- direction: Julius on the left (the box opens before Julia's reply). -->
**Julius:** ユリア､久しぶりだな
私をおぼえているか
<!-- lit: Julia, it has been a long while. Do you remember me? -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}ユリウス兄様････
<!-- lit: Elder brother {-sama} Julius… -->
{wait_press}
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ほおー､おぼえているのか
お前が消えてから
もう七年にもなるというのに\
<!-- lit: Hoo, you remember? Since you {direct} disappeared, it has already been as much as seven years, though. -->
<!-- direction: Julia on the right. -->
**Julia:** {pause 16}すべてを思い出しました
まるで､きのうのことのように･･･
{wait_press}
<!-- lit: [POL] I remembered everything. Just as if it were yesterday… -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
ふふふ､それはよかったな
優しかった母上のことも思い出したか
<!-- lit: [smug] Well, that is good. Did you remember too about Mother {-ue}, who was gentle? -->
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
<!-- lit: …Who are you {neutral}? {feminine}
‖ At that time… when Archbishop Manfroy brought the eerie black holy book… everything changed.
‖ My brother, who was gentle, was gone, with that day as the last,
‖ and what was left after was only a child of a devil with a terrible power.
‖ You {neutral} took from me not only Mother {-sama}, but even elder brother {-sama}.
‖ Who on earth are you {neutral}?! Why do you torment us!! -->

<!-- direction: Julius on the left. -->
**Julius:** 私はロプト一族の力を受け継ぐ者
この世界の支配者なのだ
‖

ユリアよ
わが宿敵ナーガの力を受け継ぐ者として
お前にはここで死んでもらわねばならぬ{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: I am one who inherits the power of the Loptyr clan, the ruler of this world.
‖ Julia, as one who inherits the power of Naga, my sworn foe, I must have you {direct} die here. -->
@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right, with no speaker tag after the swap. -->
お待ちくださいユリウス様
この娘にはまだ使いようがあります
あとのことは私めにおまかせください{wait_press}
<!-- lit: [POL] Please wait, Julius-sama. This girl still has a way of being used. The rest, please leave to me [HON]. -->
<!-- direction: Julius on the left. -->
**Julius:** {scroll_all}
なにか面白いことでも
かんがえたようだな
わかった､私はバーハラに引き上げる‖

後のことはお前にまかそう
ただ⅛し油断はするなよ！
{wait_press}
<!-- lit: You seem to have thought of something interesting or the like. Understood; I will withdraw to Belhalla.
‖ The rest I will leave to you {direct}. However, do not let down your guard! -->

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
<!-- lit: It is His Highness Julius's command [HON]. Warrior-monk company, sellsword company, hold this land to the death!
‖ Mixed knightly order, you are to recapture Chalphy Castle!! -->

### Chalphy: Lewyn Tells Seliph the Secret of the Dragon Tribes
#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}いよいよだなセリス
最後の聖戦が始まる
<!-- lit: At last, it is, Seliph. The last Holy War begins. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖戦？　これが･･･
<!-- lit: The Holy War? This is… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､
ユリウスはロプト一族の末裔として
暗黒帝国の再興をくわだてている‖

なんとしてもくい止めねばならない
<!-- lit: That is so. Julius, as a scion of the Loptyr clan, is plotting the restoration of the dark empire.
‖ We must stop it by whatever means. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}レヴィン､
あなたは何もかも知っているのですね
‖‖

話してください
いったいどういう事なのです！
<!-- lit: [POL] Lewyn, you {neutral} know everything, don't you.
‖ Please tell me. What on earth is this about! -->
‖

<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** すまないセリス
いままでおまえに隠していたことは謝る
‖

私はこの十数年､
世界の真理を探るために旅をしてきた
そして大きな秘密にたどり着いたのだ\
<!-- lit: I am sorry, Seliph. I apologize for what I have hidden from you {direct} until now.
‖ For these ten-odd years I have been traveling to probe the truth of the world. And I have arrived at a great secret. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}秘密･･･？
<!-- lit: A secret…? -->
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
<!-- lit: Bishop Gair, the founder of the Loptyr Empire, in his youth crossed the sea and traveled the world, they say [SAY].
‖ His purpose was, drinking the living blood of a certain legendary creature,
‖ to obtain a power beyond anything humans could reach. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}まさか古代竜族の生き血！？
でも､そんなのは迷信でしょう！
<!-- lit: [POL] Surely not, the living blood of the ancient dragons!? But, such a thing is a superstition, surely! -->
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
<!-- lit: But… on Bishop Gair, who had returned from the journey, a strange power was bestowed.
‖ Gair, who was a grasping man from the start, used that power to influence the young people,
‖ and built up a legion of devils that moved as he wished. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では暗黒神⅛ロプトウスというのは？
<!-- lit: Then, this thing called the dark god Loptous? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
たぶん古代竜族の一人なのだろう
そして､ガレの子孫には
その竜族の血が受け継がれている‖

ロプト族の悪しき力は
竜族の力に他ならない
<!-- lit: Probably he is one of the ancient dragons. And, in Gair's descendants, the blood of that dragonkind is inherited.
‖ The evil power of the Loptyr people is nothing other than the power of dragonkind. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}では､我々の先祖である聖戦士とは･･･
<!-- lit: Then, the holy warriors who are our ancestors… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
伝説ではダーナの砦で
解放軍の十二人の戦士に
神々が降臨したといわれている‖

しか⅛し･･･
<!-- lit: In the legend, at the stronghold of Dahna, upon the twelve warriors of the Liberation Army the gods descended, it is said [SAY].
‖ But… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}しか⅛し？
<!-- lit: But…? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリス､この続きはまた後にしよう
今は敵の攻撃に備えねばならない
<!-- lit: Seliph, let us leave the continuation of this for later. Now we must prepare for the enemy's attack. -->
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
<!-- lit: Edda, is it… If Father Claude were alive, he would have been pleased [HON], and yet… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ええ･･･クロード様も
父上を助ける為に亡くなられたのですね
でも神父さまの子は･･･{wait_press}
<!-- lit: [POL] Yes… Claude-sama too died [HON] to help Father {-ue}, didn't he. But the child of Father {-sama} {cleric}… -->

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
<!-- lit: Yes, [Claude's children] will guide Edda rightly.
‖ For the inhabitants of this country too, there is probably nothing so happy as this. -->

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
<!-- lit: It is regrettable, but there is no one who can succeed to the house of Edda.
‖ Seliph, from now on, you {direct} must protect it. -->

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
<!-- lit: Fisher, we go forth to battle! You {direct}, head for Edda! I will capture Chalphy by assault in one go.
‖ Raising the total strength of Dozel's axe knightly order, the Grauritter, we strike the rebel army! -->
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
<!-- lit: The house of Dozel too is one of the holy warriors, and yet, it is an utterly foolish story.
‖ This too is all the responsibility of that Lord Lombard… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}それでレヴィン､聖戦士の力は
誰から与えられたものなの？
神々とはいったい･･･{wait_press}
<!-- lit: Then, Lewyn, the holy warriors' power, was it given by whom? The gods, what on earth are they… -->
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
<!-- lit: I do not know clearly, but this continent's turmoil being due to the power of dragonkind, someone who knew that
‖ seems to have come from another world to save us.
‖ Those people suddenly appeared, they say [SAY], at the stronghold of Dahna, close to falling. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}聖典にある
ナーガ神と十一の神々の降臨だね
<!-- lit: The descent of the god Naga and the eleven gods, which is in the scripture, right? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は人間に姿を変えていた
光神ナーガは幼い少女
火神サラマンドは老人の姿というふうに‖

そして選ばれた十二人の戦士達と
血の盟約を交わした
<!-- lit: The gods had changed their forms into humans. The light god Naga a young girl, the fire god Salamand in the form of an old man, in that manner.
‖ And with the twelve chosen warriors, they exchanged a blood-oath. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}血の盟約？
<!-- lit: A blood-oath? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
神々は指先に傷をつけて血を流し
その血を戦士達に与えたのだ
<!-- lit: The gods made wounds on their fingertips, let blood flow, and gave that blood to the warriors. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}！？･･･
<!-- lit: !?… -->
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
<!-- lit: That is, the gods the scripture speaks of too were ancient dragons, the same as Loptous.
‖ The warriors of the Liberation Army took dragonkind's blood into their bodies and were reborn as holy warriors.
‖ The dragonkind gave the newly born holy warriors weapons in which they had sealed their own power,
‖ and then, leaving behind some admonitions, went away. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}そうだったのか･･･
聖戦士の力は竜族のもの･･･
<!-- lit: So it was… The holy warriors' power was dragonkind's… -->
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
<!-- lit: Loptous is the clan that holds the most evil and fearsome power among dragonkind.
‖ The dragon king Naga gave his own blood to Priest Heim, who had been the leader of the Liberation Army,
‖ and tried to make him set himself against the power of Loptyr. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}つまり他の竜族では
ロプトウスには勝てないということ？
<!-- lit: In other words, with other dragonkind, Loptous cannot be beaten, that is the meaning? -->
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
<!-- lit: It would probably be quite difficult. On top of everyone cooperating with one another, Naga's power would probably be needed.
‖ But… those descendants of Heim who should inherit that power and who are still alive even now
‖ are only the three children of Imperial Princess Deirdre.
‖ But neither Seliph, the first imperial prince, nor Julius, the second imperial prince, has inherited Naga's blood.
‖ The one who inherited it is Julius's twin younger sister… Imperial Princess Julia alone, I learned recently. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}な､なんだって！？
<!-- lit: W-what did you say?! -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
そうだ､私も気づかなかったが
ユリアはユリウス皇子の双子の妹
そして､おまえの妹でもある･･･\
<!-- lit: That is so. I too did not notice, but Julia is Imperial Prince Julius's twin younger sister. And, she is also your {direct} younger sister… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}ユリアが妹･･･そんな･･･
<!-- lit: Julia is my younger sister… Such a thing… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
これでユリアがとらわれた謎もとけた
セリス､ユリアをなんとしても
助けなければならない‖

ユリウスと戦うためには
ユリアの力が絶対に必要なのだ！！
<!-- lit: With this, the mystery of Julia having been captured is also solved. Seliph, Julia we must save by whatever means.
‖ To fight Julius, Julia's power is absolutely necessary!! -->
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
<!-- lit: [CAS] What!? You say even Dozel has fallen?!
‖ [scornful] Every one of them, nothing but spineless fellows. Fine, I will go out myself.
‖ Draw the rebel army to this castle, and settle the contest in one go.
‖ Contact Scipio of Yngvi. My Gelbritter will draw the enemy in, so
‖ Scipio's Beigeritter is to attack from the rear, you tell him.
‖ Take them {contempt} in a pincer, and kill every last one! -->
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
<!-- lit: [wry] The rebel army {contempt} has fallen into the trap, has it. Good, cut straight through the forest and circle round to the enemy's rear!
‖ Cooperate with the Frisia army and surround the enemy! -->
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
<!-- lit: Lewyn, at last we have come as far as Frisia, haven't we.
‖ But the children who were sent to Belhalla, are they all right, I wonder. It would be good if they were safe, but… -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}うむ､その事について
この者が話をしたいそうだ
<!-- lit: Mm, about that matter, this person wants to talk, I hear [SAY]. -->
{wait_press}
**Seliph:** {scroll_all}
{right}{close_box}{unload_portrait}
@right Filipe
<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}あなたは？
<!-- lit: Who are you {neutral}? -->
<!-- direction: Filipe on the right. -->
**Filipe:** {pause 16}私はアルヴィス皇帝の側近だった
フェリペと申します
‖‖

実は皇帝の密命を受けて
捕らえられていた子供達を
このフリージの街に保護しておりました‖
<!-- lit: [POL] I, who was Emperor Arvis's close aide, am called [HON] Filipe.
‖ In truth, having received the Emperor's secret orders, the children who had been captured, in this town of Frisia, I had been protecting. -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}えっ！？　それは本当ですか！
子供達は全員無事なのですか！！
<!-- lit: [POL] What?! Is that true? Are all the children safe?! -->
**Filipe:** {pause 16}{font_0}はい､みんな元気で
街の修道院に隠れております
<!-- lit: [POL] Yes, everyone is well, and is hiding in the town's abbey. -->
{wait_press}
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
{font_0}でも､フリージは
あのヒルダが支配していたのに
よく無事でしたね\
<!-- lit: [POL] But Frisia, even though that Hilda was ruling it, they managed to be safe, didn't they. -->
**Filipe:** {pause 16}実は･･･イシュタル王女が
密かに助けて下さったのです
‖‖

兵士達は王女を恐れて､
修道院に近づく事すらできませんでした
<!-- lit: [POL] In truth… Princess Ishtar secretly helped [HON] them.
‖ The soldiers, fearing the princess, could not even approach the abbey. -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}イシュタル王女が！？
でも､どうして････
<!-- lit: Princess Ishtar?! But why… -->
**Filipe:** {pause 16}{font_0}イシュタル様は
もともと､お優しいお方でした
‖‖

今回のことでも､
みずか⅛ら進んで協力して下さったのです
‖

バーハラ王宮から
子供達を連れ出したのも
イシュタル様ご自身でした･･･‖
<!-- lit: [POL] Ishtar-sama was originally a gentle [HON] person [HON].
‖ In this matter too, of her own accord she cooperated [HON].
‖ From the Belhalla palace, taking out the children was also Ishtar-sama herself [HON]… -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}そうか･･･でも､よかった
子供達が無事だと知れば
人々は喜んでくれるでしょう‖

フェリペどの､礼を言います
<!-- lit: I see… but, it is good. [POL] If they learn the children are safe, the people will be glad.
‖ Filipe-dono, I give you thanks. -->
‖

{right}{close_box}{unload_portrait}
@right OldLewyn
<!-- speaker: Lewyn -->
{font_0}セリスよ､よかったな
これで目的のひとつは達成された
われらの戦いはムダではなかったのだ‖
<!-- lit: Seliph, that is good. With this, one of our aims has been achieved. Our battle was not in vain. -->

<!-- direction: Seliph on the left. -->
**Seliph:** {font_0}うん､でもレヴィン､
ユリアはまだ見つからないんだ
彼女は･･･どこにいるのだろう\
<!-- lit: Yes, but Lewyn, Julia has not been found yet. She… where is she, I wonder. -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､ここにもいないとなると
あとは帝都バーハラか
ヴェルトマーか､どちらかだな{wait_press}
<!-- lit: Mm, if it comes to her not being here either, the rest is the imperial capital Belhalla, or Velthomer, one or the other. -->
**Seliph:** {scroll_all}
<!-- direction: Seliph on the left. -->
バーハラにはユリウスがいる･･･
<!-- lit: Julius is in Belhalla… -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､彼と戦う前に
ユリアを見つけなければならない
‖‖

ユリアの力無くしては
とても勝ち目はないのだ
<!-- lit: That is so. Before fighting him, we must find Julia.
‖ Without Julia's power, there is not at all a chance of victory. -->
‖

<!-- direction: Seliph on the left. -->
**Seliph:** ユリアは戦えるのだろうか
双子の兄であるユリウスと･･･
<!-- lit: Is Julia able to fight, I wonder? Against Julius, her twin elder brother… -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}それは･･･おまえしだいだな･･･
<!-- lit: That… depends on you {direct}… -->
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
<!-- lit: [POL] Then, Julius-sama, I will lead the Weissritter and strengthen the defense of the imperial capital.
‖ Please permit [HON] my leaving your side for a while. -->
**Julius:** {pause 16}フッ､どうしたイシュタル､
何をあわてている？
‖‖

奴等がどれほどの数で来ようとも､
私を倒すことなど不可能なのだ
わざわざおまえが出ることもなかろう‖
<!-- lit: [wry] What is it, Ishtar, what are you flustered about?
‖ However great a number they {contempt} come in, defeating me is impossible. There is not even a need for you {direct} to go out of your way. -->

**Ishtar:** はい･･･それはよくわかっています
しか⅛し､
私も誇りあるフリージ家の魔法戦士‖

両親や兄弟を殺されて
おめおめと生きてはおれません
どうか戦う機会をお与えください\
<!-- lit: [POL] Yes… I understand that well. But,
‖ I too am a mage warrior of the proud house of Frisia. With my parents and brothers killed, I cannot go on living shamelessly. Please grant [HON] me the chance to fight. -->
**Julius:** {pause 16}おまえは死に急いでるようだな
なぜだ､イシュタル
私から逃げたくなったか{wait_press}
<!-- lit: [CAS] You {direct} seem to be rushing to your death. Why, Ishtar? Have you come to want to run away from me? -->
**Ishtar:** {scroll_all}
いえ･･･そんなことは･･･
私はユリウス様を愛しております･･･
<!-- lit: [POL] No… such a thing… I love Julius-sama… -->
**Julius:** {pause 16}ふふっ､まあいいさ
戦いたくば戦え､止めはしない
<!-- lit: [amused] Well, never mind. If you want to fight [ARC], fight; I will not stop you. -->
{wait_press}
**Ishtar:** {scroll_all}
<!-- direction: Ishtar is on the left. -->
はい･･･申し訳ありません
メング､ブレグ､メイベル､出陣するぞ
私とともに来い！{right}{pause 16}{close_box}{unload_portrait}
<!-- lit: [POL] Yes… I am sorry. [PLN] Meng, Breg, Meabel, we go forth to battle! Come with me! -->
@right DialogueMeng
はっ､イシュタル様
<!-- lit: Yes, Ishtar-sama. -->
‖‖

{left}{close_box}{unload_portrait}{right}{close_box}{unload_portrait}
@right Julius
<!-- direction: Both side portraits are closed and Julius is loaded alone on the right. -->
では一気にけりをつけるとするか
十二魔将よ､おまえたちも出陣せよ！
アリオーンの傭兵部隊にも出撃を命じよ‖

遊びは終わった
総力をもって反乱軍を始末する！！
<!-- lit: Then, shall we settle it in one go? Twelve Deadlords, you {direct} too, go forth to battle! Order Arion's sellsword unit too to sortie.
‖ The playing is over. With total strength, we will dispose of the rebel army!! -->
{wait_press}

#### `BelhallaSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left PortraitDialogueManfroy
@right JuliaEnemy
<!-- direction: Manfroy on the left, Julia in her hostile state on the right. -->
**Manfroy:** {font_0}ふぉふぉ･･･さわがしいことよの
ユリアよ､おまえの出番じゃ
帝国にあだなすものどもをしとめてこい\
<!-- lit: [ARC] [gloating] …How noisy it is, indeed. Julia, it is your {direct} turn. Go and bring down those who do harm to the Empire. -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}はい･･･マンフロイ大司教さま･･･
<!-- lit: Yes… Archbishop Manfroy-sama… -->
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
<!-- lit: There is no longer a place for us to return to. Entire army, follow me.
‖ Capturing Chalphy Castle by assault, we will make it a foothold for recapturing the homeland.
‖ The last stubborn pride of the Thracian dragon knightly order, show it to them {contempt} thoroughly!! -->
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
<!-- lit: Elder brother {-ue}! Enough already! [POL] Why will you not understand my feelings!! -->
**Arion:** {pause 16}アルテナ！？
<!-- lit: Altena?! -->
{wait_press}
**Altena:** {scroll_all}
兄上はいくじなしだわ！
意地や見栄にこだわって
大切なものを見失ってる\
<!-- lit: Elder brother {-ue} is spineless! {feminine} [CAS] Clinging to stubborn pride and vanity, you are losing sight of what is important. -->
**Arion:** {pause 16}おまえは私に何をせよと？
<!-- lit: You {direct}, what are you saying I should do? -->
{wait_press}
**Altena:** {scroll_all}
セリス皇子を見て！
‖

彼が何のために戦っているのか
誰のために苦しんでいるのか､
少しはかんがえてください\
<!-- lit: Look at Imperial Prince Seliph!
‖ [POL] Please think a little about what he is fighting for, for whom he is suffering. -->
**Arion:** {pause 16}正義はセリス皇子にあると言う事か･･･
<!-- lit: That justice lies with Imperial Prince Seliph, is that what you are saying… -->
{wait_press}
**Altena:** {scroll_all}
兄上･･･わたしはもう戦えない
どうしても分かってくれないのなら
わたしを倒してから行って‖

わたしは･･･兄上の手にかかるなら
･･･悔いはありません
<!-- lit: Elder brother {-ue}… I can no longer fight. If you will not understand no matter what, strike me down and then go.
‖ [POL] As for me… if it is by elder brother's hand… I have no regrets. -->
**Arion:** {pause 16}アルテナ･･･わかった･･･
もう何も言うな
私がまちがっていた･･･‖‖

傭兵としての最後の仕事はセリスの為､
いや･･･アルテナ､
おまえの為に働いて見せよう‖
<!-- lit: Altena… understood… Say no more. I was mistaken…
‖ My last job as a sellsword, for Seliph's sake, no… Altena, for your {direct} sake, I will work and show you. -->

**Altena:** アリオーン･･･にいさま･･･
<!-- lit: Arion… elder brother {-sama}… -->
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
<!-- lit: Lewyn, that Naga's holy book is hidden in this castle, is that true? -->
<!-- direction: Two presses at the end of the second box, then the right-hand text goes on to Filipe, who appears on the left. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ああ､アルヴィス皇帝が
バーハラ王宮から持ち出して
ここに隠したらしい‖‖

そうだな､フェリペどの
‖
<!-- lit: Yes, it seems Emperor Arvis took it out of the Belhalla palace and hid it here.
‖ That is so, is it not, Filipe-dono. -->

{left}{close_box}{unload_portrait}
@left Filipe
<!-- direction: Lewyn's box closes, his portrait is unloaded on the left, and Filipe is loaded there. -->
はい､この宝物殿にあるはずです
しか⅛しカギがないと開けられません
<!-- lit: [POL] Yes, it should be in this vault. But it cannot be opened without the key. -->
<!-- direction: Lewyn on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}カギだと？　それはどこにあるのだ
<!-- lit: A key, you say? Where is that? -->
{wait_press}
**Filipe:** {scroll_all}
皇帝はディアドラ王妃の形見であった
サークレットに
カギを仕込まれていました‖

あのサークレットさえあれば
開くことができるのですが･･･
<!-- lit: [POL] The Emperor, in the circlet that had been Queen Deirdre's memento of the dead, had a key built in [HON].
‖ If only there is that circlet, it can be opened, but… -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ディアドラ王妃のサークレット･･･
<!-- lit: Queen Deirdre's circlet… -->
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
<!-- lit: Julia, this is the vault. To that hollow, the circlet's ornament, apply it and see. -->
**Julia:** {pause 16}はい･･･
<!-- lit: Yes… -->
{wait_press}{pause 15}{play_song $07}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{pause 70}やはり開いたな･･･あっ､あったぞ！
これがナーガの聖書だ！！
ユリア､ほら､受け取れ！{play_sfx2b $E0}\
<!-- lit: As I thought, it opened… Ah, there it is! This is Naga's holy book!! Julia, here, take it! -->
**Julia:** {pause 20}{play_song $08}これが･･･
ああっ､不思議なきもちがする
‖‖

なにかとてもなつか⅛しいような･･･
暖かいきもちが･･･
<!-- lit: This is… Ah, I feel a strange feeling.
‖ Something very nostalgic… a warm feeling… -->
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
<!-- lit: Julia, get a grip! What on earth has happened?! -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}ククク･･･
マンフロイ様ニ　サカラウモノ､
ミナ殺ス･･･‖‖
<!-- lit: [sinister] Those who oppose Manfroy-sama, all, kill… {robotic} -->

{close_box}{unload_portrait}{pause 8}\
@right OldLewyn
<!-- direction: The box closes and the right portrait is unloaded, then Lewyn is loaded on the right. -->
<!-- speaker: Lewyn -->
だめだセリス､
ユリアは暗黒魔法であやつられている
‖

マンフロイを倒してから
もう一度､語りかけるのだ！
<!-- lit: It is no good, Seliph. Julia is being manipulated by dark magic.
‖ Defeat Manfroy, and then once more, speak to her! -->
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
<!-- lit: Julia!! Pull yourself together! -->
<!-- speaker: Julia -->
**JuliaEnemy:** {pause 16}･･･{wait_press}{asmc rlASMCChapterFinalJuliaRecruitment}{load_portrait PortraitJulia}{pause 16}はっ･･･セリスさま！？
わたし･･･どうしたのです？
{wait_press}
<!-- lit: [POL] …Ah… Seliph-sama!? I… what has become of me? -->
**Seliph:** {scroll_all}
きみはマンフロイの術にかかって
あやつられていたんだ
<!-- lit: You {familiar} were caught in Manfroy's spell and were being manipulated. -->
**Julia:** {pause 16}マンフロイ･･･そうだわ
わたし､あの男に捕らえられて･･･
<!-- lit: Manfroy… that is right. {feminine} I, by that man, was captured… -->
{wait_press}
**Seliph:** {scroll_all}
でも良かった
きみが無事でいてくれて
<!-- lit: But it is good. That you {familiar} are safe. -->
**Julia:** {pause 16}セリス様､わたし･･･
<!-- lit: Seliph-sama, I… -->
{wait_press}
**Seliph:** {scroll_all}
もう何もいわなくていい
レヴィンからすべてをきいた
‖

ユリア･･･ごめん
ぼくがもっとしっか⅛りしてれば･･･
<!-- lit: You need not say anything more. I heard everything from Lewyn.
‖ [CAS] Julia… sorry. If I had been steadier… -->
**Julia:** {pause 16}いいえ､これで良かったの
わたし自分がこれまで生きてきた理由を
初めて知ったの‖‖

わたしは戦う
逃げたりはしないわ
‖
<!-- lit: No, with this it was good. {feminine} The reason that I myself have lived until now, I learned for the first time.
‖ I will fight. I will not run away or the like. -->

**Seliph:** そうか･･･ユリアは強いな
でも､きみの言うとおりだ
‖

悲しい運命だけど
逃げるわけにはいかない
ぼく達､最後まであきらめてはだめなんだ{wait_press}
<!-- lit: I see… Julia is strong. But, it is as you {familiar} say.
‖ It is a sad fate, but we cannot run away. We, until the end, giving up will not do. -->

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
<!-- lit: [ARC] Wh-what is this! The dark power that was sustaining my [ARC] life is disappearing…
‖ Gwaaah… Loptous… -sa… ma… -->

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
<!-- lit: [POL] Ah… I, what on earth… At that time… ruled by Manfroy's dark magic…
‖ But Seliph-sama helped [HON] me, didn't he… -->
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
<!-- lit: Tine. Soon it is Mom {-san}'s homeland, Frisia, isn't it. -->
**Tine:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
<!-- lit: Yeah, but I do not have much of a good image of it. {feminine} [POL] Elder brother {-sama} too, right? -->
{wait_press}
**Arthur:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: Well, that is… The house of Frisia that took you {direct} and Mom {-san}, I kept on resenting, you know.
‖ By my own hand, I wanted to smash it flat. -->
**Tine:** {pause 16}{font_0}でもね､ブルーム伯父様や
イシュタル､イシュトー姉弟は
それほど悪い人ではなかったの‖‖

少なくともわたしや母さまには
よくしてくれたわ
‖
<!-- lit: But, you know, uncle {-sama} Bloom, and Ishtar and Ishtore, the siblings, were not such bad people. {feminine}
‖ At least to me and Mother {-sama}, they were good to us. -->

**Arthur:** 母さんを死に追いやったのは
ヒルダだったな
<!-- lit: It was Hilda who drove Mom {-san} to her death, wasn't it. -->
**Tine:** {pause 16}{font_0}うん､あの人だけはわたしも許せない
できることなら
わたしの手でと思っていた･･･{wait_press}
<!-- lit: Yes, that person alone I cannot forgive either. If it could be done, I had been thinking, by my own hand… -->
**Arthur:** {scroll_all}
{font_0}ティニー､
もうおまえには悲しい思いはさせない
俺が守ってやる､いいな､ティニー！{wait_press}
<!-- lit: Tine, I will not let you {direct} have sad thoughts any more. I will protect you, all right, Tine! -->

#### `AmidLindaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Amid
@right Linda
<!-- direction: Amid on the left, Linda on the right. -->
**Amid:** {font_0}リンダ､
もうすぐ母さんの祖国､フリージだな
<!-- lit: Linda, soon it is Mom {-san}'s homeland, Frisia, isn't it. -->
**Linda:** {pause 16}{font_0}うん､でもあまりいいイメージはないわ
にいさまもでしょう
{wait_press}
<!-- lit: Yeah, but I do not have much of a good image of it. {feminine} [POL] Elder brother {-sama} too, right? -->
**Amid:** {scroll_all}
{font_0}それはな･･･
おまえや母さんを奪ったフリージ家を､
俺はうらみ続けたさ‖

俺の手で叩きつぶしてやりたかった
<!-- lit: Well, that is… The house of Frisia that took you {direct} and Mom {-san}, I kept on resenting, you know.
‖ By my own hand, I wanted to smash it flat. -->
**Linda:** {pause 16}{font_0}ね､にいさま､私たちの母さまは
なぜ国を裏切って
シグルド軍に加わったの？{wait_press}
<!-- lit: Say, elder brother {-sama}, our Mother {-sama}, why did she betray the country and join Sigurd's army? -->
**Amid:** {scroll_all}
仲の良かった姉がシグルド軍に加わって
戦死されたか⅛らだよ
<!-- lit: Because the elder sister with whom she was on good terms joined Sigurd's army and was killed in battle [HON]. -->
**Linda:** {pause 16}私たちの伯母様？
<!-- lit: Our aunt {-sama}? -->
{wait_press}
**Amid:** {scroll_all}
{font_0}うん､ティルテュという人らしい
<!-- lit: Yes, it seems she was a person called Tailtiu. -->
**Linda:** {pause 16}{font_0}そう･･･戦死されたの･･･
おかわいそうに･･･
{wait_press}
<!-- lit: I see… she was killed in battle [HON]… How pitiable [HON]… -->

### Talk Tine-Seliph; Tine-Ced; Tine-Leif
<!-- trigger: Talk: Tine → Seliph; Tine → Ced; Tine → Leif; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Tine is on the left and Seliph on the right; in the other two, Tine on the left, Ced or Leif on the right. -->

#### `TineLinda_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Seliph
**Tine:** {font_0}セリス様･･･
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{child_name Tine}{font_0}！
気をつけろ､きみは前に出てはだめだ！
{wait_press}
<!-- lit: [Tine/Linda]! Be careful, you {familiar} must not go out in front! -->
**Tine:** {scroll_all}
{font_0}でも､わたしもお手伝いしたい
セリス様の力になりたいの！
<!-- lit: But, I too want to help. I want to become Seliph-sama's strength! {feminine} -->
**Seliph:** {pause 16}{font_0}だけど･･･ボクはきみを失いたくない！
<!-- lit: But… I do not want to lose you {familiar}! -->
{wait_press}
**Tine:** {scroll_all}
{font_0}わたしはセリス様のお側にいます
わたしはディアドラ様のような運命に
なりたくない‖

セリス様､お願いです
わたしをお側においてください！
<!-- lit: [POL] I will be at Seliph-sama's side. [PLN] I do not want to have a fate like Deirdre-sama's.
‖ [POL] Seliph-sama, I ask you. Please keep me at your side! -->
**Seliph:** {pause 16}{font_0}ごめん､そうだったね
ボク達は離れてはいけないんだ
‖‖

{child_name Tine}､一緒に行こう､
きみの力を与えてほしい
‖
<!-- lit: Sorry, it was so, wasn't it. We must not be apart.
‖ [Tine/Linda], let us go together; I want you {familiar} to give me your strength. -->

**Tine:** {font_0}はい！　セリス様･･･
{wait_press}
<!-- lit: Yes! Seliph-sama… -->

#### `TineLinda_CedHawkTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Ced
**Tine:** {child_name Ced}様､大丈夫ですか？
<!-- lit: [POL] [Ced/Hawk]-sama, are you all right? -->
**Ced:** {pause 16}{font_0}ああ､私の事は心配いらない
だが{child_name Tine}こそ気を付けろ
ここの敵は手強いぞ{wait_press}
<!-- lit: Yes, about me there is no need to worry. But it is [Tine/Linda] who should be careful. The enemies here are tough. -->
**Tine:** {scroll_all}
{font_0}はい､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: [POL] Yes, as for me, if you {loving} would be [HON] here, I will be all right. -->
**Ced:** {pause 16}{child_name Tine}{font_0}はかわいいな､
私の宝物だ･･･
{wait_press}
<!-- lit: [Tine/Linda] is cute, isn't she. My treasure… -->
**Tine:** {scroll_all}
{font_0}･･･{child_name Ced}様ったら､
そんなことを言われては
困ってしまいます\
<!-- lit: [POL] …[Ced/Hawk]-sama, really, if such things are said to me, I become troubled. -->
**Ced:** {pause 16}{font_0}ははは､すまない
でも､言えるうちに言っておきたくてね
あとから後悔するのはいやだから･･･{wait_press}
<!-- lit: Haha, I am sorry. But, I wanted to say it while it can be said. Because I dislike being the one who regrets afterward… -->
**Tine:** {scroll_all}
{child_name Ced}様･･･どうかご無事で･･･
<!-- lit: [Ced/Hawk]-sama… please be safe [HON]… -->
{wait_press}

#### `TineLinda_LeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Leif
**Tine:** {font_0}リーフ様､大丈夫ですか？
<!-- lit: [POL] Leif-sama, are you all right? -->
**Leif:** {pause 16}{font_0}ああ､私の事は心配いらない
{child_name Tine}こそ気を付けろよ
ここの敵は手強いからな{wait_press}
<!-- lit: Yes, about me there is no need to worry. It is [Tine/Linda] who should be careful, you know. Because the enemies here are tough. -->
**Tine:** {scroll_all}
{font_0}はい､でも､
わたしはあなたがいてくだされば
大丈夫です\
<!-- lit: [POL] Yes, but, as for me, if you {loving} would be [HON] here, it is all right. -->
**Leif:** {pause 16}私たちにはトラキアの統一という
大きな仕事が待っているんだ
こんなところで死ぬわけにはいかないぞ{wait_press}
<!-- lit: For us, a great job called the unification of Thracia is waiting. I cannot afford to die in a place like this. -->
**Tine:** {scroll_all}
{font_0}はい､わたしもアルスターに帰って
みんなのために働きたい
<!-- lit: Yes, I too, returning to Ulster, want to work for everyone. -->
**Leif:** {pause 16}{font_0}うん､だけどアルスターだけじゃない
きみは新トラキア王国の王妃として
私を助けてくれなければね{wait_press}
<!-- lit: Yes, but not only Ulster. You {familiar}, as the queen of the new Kingdom of Thracia, must help me, you know. -->
**Tine:** {scroll_all}
{font_0}はい､リーフ様！
{wait_press}
<!-- lit: Yes, Leif-sama! -->

### Talk Daisy-Deimne
<!-- trigger: Talk: Daisy → Deimne; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Daisy on the left, Deimne on the right. -->

#### `DaisyDeimneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Daisy
@right Deimne
**Daisy:** {font_0}ディムナってば､なにしてるの？
<!-- lit: [CAS] Deimne, come on, what are you doing? -->
**Deimne:** {pause 16}{font_0}デイジーか･･･俺､なんかむなしい･･･
{wait_press}
<!-- lit: [CAS] It's Daisy, is it… I, kind of empty… -->
**Daisy:** {scroll_all}
{font_0}どうして？
<!-- lit: Why? -->
**Deimne:** {pause 16}俺たちって､影うすくないか･･･
{wait_press}
<!-- lit: [CAS] We, I mean, have a thin shadow, don't we… {idiom: lacking presence} -->
**Daisy:** {scroll_all}
{font_0}そういえば･･･ほとんど影ないね
<!-- lit: Now that you mention it… we have almost no shadow, do we. -->
**Deimne:** {pause 16}{font_0}だろ･･･俺､国に帰る･･･
イザーク⅛でふつうに働くよ･･･
{wait_press}
<!-- lit: [CAS] Right… I am going back to my country… I will work ordinarily in Isaach… -->
**Daisy:** {scroll_all}
{font_0}うん､この戦いが終わったら
二人で帰ろうか
あたしもつかれちゃったもの･･･\
<!-- lit: [CAS] Yeah, once this battle is over, shall we go back, the two of us? I too have gotten tired, you see… {feminine} -->
**Deimne:** {pause 16}俺たち､み⅛じめだなぁ･･･
{wait_press}
<!-- lit: [CAS] We are wretched, aren't we… -->

### Talk Jeanne-Leif; Muirne-Asaello
<!-- trigger: Talk: Jeanne → Leif; Muirne → Asaello; married couples only; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Jeanne on the left, Leif on the right. : Muirne on the left, Asaello on the right. -->

#### `JeanneLeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Jeanne
@right Leif
**Jeanne:** {font_0}リーフ様！
<!-- lit: Leif-sama! -->
**Leif:** {pause 16}{font_0}ああ､ジャンヌか
きみは城に残れって言ったのに
{wait_press}
<!-- lit: Oh, it's Jeanne. I told you {familiar} to stay in the castle, though. -->
**Jeanne:** {scroll_all}
{font_0}でも･･･
<!-- lit: But… -->
**Leif:** {pause 16}{font_0}この戦いは
聖戦士の血を持つ者でないと戦えない
きみでは無理だ{wait_press}
<!-- lit: In this battle, if one is not a person with the blood of the holy warriors, one cannot fight. For you {familiar}, it is impossible. -->
**Jeanne:** {scroll_all}
足手まといだとは知っています
でも､杖を使うくらいならいいでしょう？
<!-- lit: [POL] That I am a hindrance, I do know. But as much as using a staff is all right, isn't it? -->
**Leif:** {pause 16}{font_0}そうだな･･･でも絶対に無理はするなよ
きみには新トラキア王国の王妃として
私を助けてもらわねばならない‖‖

こんなところで死なれては困るからな
‖
<!-- lit: That is so… But whatever you do, do not overdo it. You {familiar}, as the queen of the new Kingdom of Thracia, I must have help from.
‖ Since I would be troubled if you died in a place like this. -->

**Jeanne:** {font_0}はい､リーフ様･･･
{wait_press}
<!-- lit: Yes, Leif-sama… -->

#### `MuirneAsaelloTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Muirne
@right Asaello
**Muirne:** {font_0}アサエロ､大丈夫？
あなたのきもちもわかるけど
あまり無理をしてはダメだわ\
<!-- lit: Asaello, are you all right? I understand your {loving} feelings too, but you must not push yourself too much. {feminine} -->
**Asaello:** {pause 16}俺にも聖戦士の力があれば
もっと働けるのに･･･
くそぉ､あんまりだぜ！{wait_press}
<!-- lit: [CAS] If I too had the holy warriors' power, I could work more, and yet… Damn it, this is too much! -->
**Muirne:** {scroll_all}
{font_0}うん･･･わたしもそう思うけど
でもいいじゃない
‖

今までみんなと一緒に
がんばってきたんだし
‖

わたしたちにも
平民としての意地があるわ
<!-- lit: Yes… I think so too, but, isn't it fine? {feminine}
‖ Until now, we have done our best together with everyone.
‖ We too have the stubborn pride of commoners. -->
**Asaello:** {pause 16}平民かぁ･･･
回りはみんな王族､貴族だものなぁ･･･
いやな世界だぜ､まったく{wait_press}
<!-- lit: [CAS] Commoners, huh… Everyone around is royalty and nobility, after all… A nasty world, really. -->
**Muirne:** {scroll_all}
{font_0}そうね･･･でも､元気を出して！　
国にはあなたの帰りを待ちわびてる
大勢の子供達がいるわ\
<!-- lit: [CAS] That is so… but, cheer up! In the country, there are a great many children eagerly waiting for your {loving} return. {feminine} -->
**Asaello:** {pause 16}{font_0}そうだな､
グチをこぼしてるヒマはないか･･･
俺にはマナもいてくれるしな･･･{wait_press}
<!-- lit: [CAS] That is so. I have no time to spill complaints, do I… For me, Muirne is there too… -->
**Muirne:** {scroll_all}
{font_0}ふふっ､アサエロったら
<!-- lit: [amused] Asaello, really. -->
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
<!-- lit: [POL] Seliph-sama, just a little more now, isn't it. -->
**Seliph:** {pause 16}{font_0}うん､{child_name Lana}もよくがんばってくれた
ありがとう
{wait_press}
<!-- lit: Yeah, [Lana/Muirne] too did her best for me. Thank you. -->
**Lana:** {scroll_all}
{font_0}いいえ､わたしなんて
少しもお役に立てませんでした
‖

でも､
セリス様のおそばにいられただけでも
幸せです\
<!-- lit: [POL] No, someone like me, I was not even a little able to be of use.
‖ But, even just being able to be by Seliph-sama's side, I am happy. -->
**Seliph:** {pause 16}{child_name Lana}{font_0}とはもう長いつきあいだね
小さいころからずっと一緒だった
{wait_press}
<!-- lit: With [Lana/Muirne], it is already a long acquaintance, isn't it. Together all the time since we were small. -->
**Lana:** {scroll_all}
{font_0}ええ､よく一緒にあそびました
あのころの思い出は楽しいことばか⅛り
でも､まさかこんなことになるなんて･･･\
<!-- lit: [POL] Yes, we often played together. The memories of that time are nothing but happy things. But, to think it would come to this… -->
**Seliph:** {pause 16}{font_0}でも私は小さいときから
{child_name Lana}が好きだったよ
{wait_press}
<!-- lit: But I, since I was small, liked [Lana/Muirne]. -->
**Lana:** {scroll_all}
{font_0}セリス様･･･そんな事を言われては
心が弱くなってしまいます
わたしはユリア様に申し訳なくて･･･\
<!-- lit: [POL] Seliph-sama… if such a thing is said to me, my heart ends up becoming weak. I have no excuse before Julia-sama… -->
**Seliph:** {pause 16}{child_name Lana}{font_0}････････
{wait_press}
<!-- lit: [Lana/Muirne]… -->

#### `LanaFebalTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Febal
**Lana:** {font_0}ファバル･･･
<!-- lit: Febal… -->
**Febal:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: Hm…? -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: You {loving} are my pride. -->
**Febal:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: Hey, hey, what is it all of a sudden? -->
**Lana:** {scroll_all}
死なないでね､ファバル
<!-- lit: Don't die, okay, Febal. -->
**Febal:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: Yes, with you {familiar} left behind, I cannot die. -->
**Lana:** {scroll_all}
{font_0}ファバル､わたしね
<!-- lit: Febal, you know, I… -->
**Febal:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: Yeah? -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: …… I like you {loving}. -->

#### `LanaMuirne_ScathachDalvinTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Scathach
**Lana:** {child_name Scathach}{font_0}･･･
<!-- lit: [Scathach/Dalvin]… -->
**Scathach:** {pause 16}{font_0}うん･･･？
{wait_press}
<!-- lit: Hm…? -->
**Lana:** {scroll_all}
{font_0}あなたはわたしの誇りよ
<!-- lit: You {loving} are my pride. -->
**Scathach:** {pause 16}{font_0}おいおい､急にどうしたんだ？
{wait_press}
<!-- lit: Hey, hey, what is it all of a sudden? -->
**Lana:** {scroll_all}
死なないでね､{child_name Scathach}\
<!-- lit: Don't die, okay, [Scathach/Dalvin]. -->
**Scathach:** {pause 16}{font_0}ああ､きみをおいては死ねないよ
{wait_press}
<!-- lit: Yes, with you {familiar} left behind, I cannot die. -->
**Lana:** {scroll_all}
{font_0}･･･{child_name Scathach}､わたしね
<!-- lit: …[Scathach/Dalvin], you know, I… -->
**Scathach:** {pause 16}{font_0}うん？
{wait_press}
<!-- lit: Yeah? -->
**Lana:** {scroll_all}
{font_0}･･････あなたが好きよ
{wait_press}
<!-- lit: …… I like you {loving}. -->

### Talk Larcei-Seliph; Larcei-Iuchar; Larcei-Iucharba; Larcei-Shannan
<!-- trigger: Talk: Larcei → Seliph; Larcei → Iuchar; Larcei → Iucharba; Larcei → Shannan; married couples only; after Dozel is seized; until Julius dies -->
<!-- setting: EXT. MAP — TALK COMMANDS -->
<!-- direction: Staging: the first-named speaker on the left, the second on the right. -->

#### `LarceiCreidne_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Seliph
**Larcei:** {font_0}セリス様､待ってください！
<!-- lit: [POL] Seliph-sama, please wait! -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}････？
{wait_press}
<!-- lit: [Larcei/Creidne]…? -->
**Larcei:** {scroll_all}
私も一緒に行きます！
<!-- lit: [POL] I too will go together with you! -->
**Seliph:** {pause 16}{font_0}うん？
それはいいけど､どうして？
{wait_press}
<!-- lit: Hm? That is fine, but why? -->
**Larcei:** {scroll_all}
{font_0}なんだか恐ろしくて･･･
<!-- lit: Somehow, it is frightening… -->
**Seliph:** {pause 16}{child_name Larcei}{font_0}がそんな事をいうなんて
めずらしいな
{wait_press}
<!-- lit: For [Larcei/Creidne] to say such a thing, it is rare, isn't it. -->
**Larcei:** {scroll_all}
{font_0}わたしは･･･
<!-- lit: I… -->
**Seliph:** {pause 16}{font_0}わかっているさ､一緒に行こう
きみが側にいてくれるなら心強い
{wait_press}
<!-- lit: I understand. Let us go together. If you {familiar} are by my side for me, it is heartening. -->
**Larcei:** {scroll_all}
{font_0}セリス様･･･
{wait_press}
<!-- lit: Seliph-sama… -->

#### `LarceiCreidne_IucharTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

{left}{open_box}{load_portrait Larcei}
@right Iuchar
<!-- speaker: Larcei -->
{left}{font_0}ヨハン､あなた大丈夫？
<!-- lit: Iuchar, you {loving}, are you all right? -->
**Iuchar:** {pause 16}{font_0}さすがの私も､
この戦いについて行くのは苦しいな
‖‖

だが､おまえの愛さえあれば
私はたえてみせるぞ
‖
<!-- lit: Even I, to keep up with this battle is hard.
‖ But, if only I have your {direct} love, I will show that I can endure it. -->

<!-- speaker: Larcei -->
{left}{font_0}あなたって人は･･･
でも､愛してしまったんだもの
しかたないわね･･･\
<!-- lit: Such a person you {loving} are… But, I ended up loving you, you see, so it cannot be helped, can it… {feminine} -->
**Iuchar:** {pause 16}愛に後悔など無用だ
{child_name Larcei}､笑って見送ってくれ
{wait_press}{left}{scroll_all}
<!-- lit: For love, regret and the like is unnecessary. [Larcei/Creidne], laugh and see me off. -->

<!-- speaker: Larcei -->
{font_0}うん､がんばるのよ､ヨハン
<!-- lit: Yes, do your best, Iuchar. {feminine} -->
**Iuchar:** {pause 16}{font_0}ああ､{child_name Larcei}･･･
{wait_press}
<!-- lit: Yes, [Larcei/Creidne]… -->

#### `LarceiCreidne_IucharbaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Iucharba
**Larcei:** {font_0}ヨハルヴァ､大丈夫なの？
<!-- lit: Iucharba, are you all right? {feminine} -->
**Iucharba:** {pause 16}{font_0}くぅ､さすがの俺も
この戦いは苦しいぜ
‖‖

だが､ドズル公国も取り戻したことだし
もう少しがんばってみるよ
‖
<!-- lit: [gritted] Even I, this battle is hard.
‖ But, since we also took back the Duchy of Dozel, I will try holding out a little more. -->

**Larcei:** {font_0}ええ､でもむちゃはだめよ
あなたには国を立て直す義務があるのよ
<!-- lit: Yes, but do not be reckless. You {loving} have a duty to rebuild the country. {feminine} -->
**Iucharba:** {pause 16}{font_0}ああ､わかっているさ
‖‖

そうでなくっちゃ
死んだオヤジやアニキは
うかばれないからな‖

{child_name Larcei}､手伝ってくれるよな
‖
<!-- lit: Yeah, I know.
‖ [CAS] If it is not so, my dead old man and big brother {rough} cannot rest in peace.
‖ [Larcei/Creidne], you will help me, right? -->

**Larcei:** {font_0}ええ､あなたにはいろいろと
世話になったしね
<!-- lit: Yes, I have been looked after by you {loving} in various ways, and so on, you know. -->
**Iucharba:** {pause 16}{font_0}うぉぉ､ありがたいぜ
好きだぁ､{child_name Larcei}！！
{wait_press}
<!-- lit: Whoa, I am grateful! I like you, [Larcei/Creidne]!! -->
**Larcei:** {scroll_all}
{font_0}もうっ､ヨハルヴァったら､バカね！
{wait_press}
<!-- lit: Geez, Iucharba, you fool! -->

#### `LarceiCreidne_ShannanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Shannan
**Larcei:** {font_0}シャナン様､
ようやくここまで来ましたね
<!-- lit: [POL] Shannan-sama, we have finally come this far, haven't we. -->
**Shannan:** {pause 16}{font_0}うむ､長い道のりだったな
{wait_press}
<!-- lit: Mm, it was a long road, wasn't it. -->
**Larcei:** {scroll_all}
{font_0}イザークの人達は
今頃どうしているでしょう
変わった事がなければいいのだけど\
<!-- lit: [POL] The people of Isaach, how are they doing about now, I wonder. I hope there have been no changes, though… -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}は国が恋しくなったか
{wait_press}
<!-- lit: Has [Larcei/Creidne] come to long for the country? -->
**Larcei:** {scroll_all}
{font_0}そんなことはありません！
私はもう子供ではないのですよ！
<!-- lit: [POL] That is not so! I am no longer a child! -->
**Shannan:** {pause 16}{font_0}そうかな､私にはまだ子供に見えるが
{wait_press}
<!-- lit: Is that so… To me, you still look like a child, though. -->
**Larcei:** {scroll_all}
{font_0}シャナン様！！
<!-- lit: Shannan-sama!! -->
**Shannan:** {pause 16}{font_0}ははは､そんな恐い顔をするな
美しい顔がだいなしだぞ
{wait_press}
<!-- lit: Hahaha, do not make such a scary face. Your beautiful face will be ruined, you know. -->
**Larcei:** {scroll_all}
{font_0}シ､シャナン様･･･
{wait_press}
<!-- lit: Sh-Shannan-sama… -->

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
<!-- lit: Seliph-sama, please, this. -->
<!-- direction: Seliph on the right first. -->
**Seliph:** {pause 16}{font_0}あれ､お弁当？
{child_name Patty}が作ってくれたの？
ありがとう{wait_press}
<!-- lit: Oh, a lunch box? [Patty/Daisy] made it for me? Thank you. -->
**Patty:** {scroll_all}
{font_0}セリス様､これも
<!-- lit: Seliph-sama, this too. -->
**Seliph:** {pause 16}{font_0}あれっ､
のみものまで用意してくれたのか
きみはよく気がつくな{wait_press}
<!-- lit: Oh!? You even prepared drinks for me? You {familiar} are very attentive. -->
**Patty:** {scroll_all}
{font_0}ついでにこれも･･･
<!-- lit: While I am at it, this too… -->
**Seliph:** {pause 16}{font_0}うっ･･･それは･･･
<!-- lit: [groan] …that is… -->
{wait_press}
**Patty:** {scroll_all}
{child_name Patty}手作りのスタミナドリンクよ
きっと元気がでるから
残さずにのんでね\
<!-- lit: It is [Patty/Daisy]'s handmade stamina drink. {feminine} It will surely give you energy, so drink it without leaving any, okay. -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yes… -->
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
<!-- lit: Shannan-samaaa -->
**Shannan:** {pause 16}{font_0}うむっ･･･
<!-- lit: Mm… -->
{wait_press}
**Patty:** {scroll_all}
{font_0}うむっ､じゃないでしょ
ほら､お弁当､私の手作りなのよ
<!-- lit: [CAS] It is not "mm", is it. Look, a lunch box, it is my handmade, you know. {feminine} -->
**Shannan:** {pause 16}{font_0}おまえは･･･
まるでピクニックにでも来てるようだな
<!-- lit: [CAS] You {direct}… it is just as if you had come to a picnic or the like. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}だってあたし､ヒマなんだもん
このところ､あまり出番もないし
<!-- lit: [CAS] But I, I am free, you know. {feminine} Recently, I do not have much of a turn to appear either, and… -->
**Shannan:** {pause 16}{font_0}だからといって私のジャマをするな
ここは戦場なのだ
<!-- lit: Even so, do not be a hindrance to me. This is a battlefield. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}あっ､ひどい･･･
シャナン様まで
あたしをお荷物あつかいにするのね‖

せっかく心を込めて
お弁当を作ったのに･･･
いいわよ､もう！\
<!-- lit: [CAS] Ah, how cruel… even Shannan-sama treats me as baggage. {feminine}
‖ Even though I went to the trouble of making the lunch box putting my heart in… Fine, already! -->
**Shannan:** {pause 16}{font_0}おい､{child_name Patty}･･･
すまぬ､少し言い過ぎた､許せ･･･
<!-- lit: Hey, [Patty/Daisy]… I am sorry [ARC], I said a little too much; forgive me… -->
{wait_press}
**Patty:** {scroll_all}
{font_0}じゃあ､お弁当たべてくれる？
ホント？　ああ､よかった･･･
シャナン様､大好きよ！{wait_press}
<!-- lit: Then, will you eat the lunch box? Really? Ah, I am glad… Shannan-sama, I like you very much! -->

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
<!-- lit: [Lester/Deimne], here! -->
**Lester:** {pause 16}{font_0}おっ､{child_name Patty}､待っていたんだ
もう腹がへって目がまわりそうだぜ
<!-- lit: Oh, [Patty/Daisy], I was waiting. I am so hungry my eyes are about to spin, man. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}そうだと思って今日は大盛りにしたのよ
ねっ､おいしい？
<!-- lit: Thinking so, today I made a big serving. {feminine} Hey, is it tasty? -->
**Lester:** {pause 16}{font_0}うまい！　{child_name Patty}の弁当は最高だな
<!-- lit: Tasty! [Patty/Daisy]'s lunch box is the best. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}ふふっ､もちろんよ！
<!-- lit: [amused] Of course! -->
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
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{child_name Nanna}{font_0}か､きびしい戦いが続くけど
きみはむちゃをするな
<!-- lit: It is [Nanna/Jeanne], is it. The fighting is harsh and continues, but you {familiar}, do not push yourself. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､心得ています
でもセリス様が心配です
無理をしないでくださいね\
<!-- lit: [POL] Yes, I am aware. But I am worried about Seliph-sama. Please do not overdo it, won't you. -->
**Seliph:** {pause 16}{font_0}うん､でもね､ここまで来たんだ
もう少しだからがんばるよ
<!-- lit: Yes, but, you know, we have come this far. It is only a little more, so I will do my best. -->
{wait_press}
**Nanna:** {scroll_all}
私はセリス様を見守る事くらいしか
できないけど､
ずっと､いのり続けていますから･･･\
<!-- lit: [POL] As for me, all I can do is watch over Seliph-sama, but, all along, I am continuing to pray, so… -->
**Seliph:** {pause 16}{font_0}ありがとう{child_name Nanna}､きみの力を感じてる
私を見守っていてほしい
<!-- lit: Thank you, [Nanna/Jeanne]. [CAS] I am feeling your {familiar} strength. I want you to be watching over me. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､セリス様･･･
<!-- lit: Yes, Seliph-sama… -->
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
<!-- lit: Ares, do not be reckless. {feminine} Because the great job called the rebuilding of Augustria remains for you {loving}. -->
**Ares:** {pause 16}{font_0}ああ､わかっているさ
こんな戦いで死ぬつもりはない
‖‖

俺は父上の遺志を継いで
アグストリアを立派な国にしてみせる
‖
<!-- lit: Yeah, I know. I do not intend to die in a fight like this.
‖ I, inheriting Father {-ue}'s dying will, will show I make Augustria a splendid country. -->

**Nanna:** {font_0}よかった､それでこそアレスだわ
エルトシャン王もラケシス母さまも
きっとお喜んでくれると思います\
<!-- lit: I am glad; that is precisely Ares. {feminine} [POL] I think King Eldigan and Mother {-sama} Lachesis too will surely be pleased [HON]. -->
**Ares:** {pause 16}{font_0}だが{child_name Nanna}､俺一人ではダメだ
おまえにも手伝ってほしい
<!-- lit: But [Nanna/Jeanne], I alone is no good. I want you {direct} to help me too. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､もちろんよ
私はあなたと生きて行くと決めた､
母のようなまちがいはしないわ\
<!-- lit: Yes, of course. I decided to live with you {loving}; a mistake like Mother's, I will not make. {feminine} -->
**Ares:** {pause 16}{font_0}おば上はわが父エルトシャンを
愛しておられたのだろうか？･･･
<!-- lit: Aunt {-ue}, did she love [HON] my father Eldigan, I wonder?… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ええ､異母兄妹ですもの
別に不思議はないでしょう
<!-- lit: [POL] Yes, they were half brother and sister, after all. {feminine} There is nothing especially strange, is there? -->
**Ares:** {pause 16}{font_0}そういえば俺達は従兄弟だったな
<!-- lit: Now that you mention it, we two were cousins. -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ふふっ､もっと不思議はないでしょう
<!-- lit: [amused] [POL] There is no more strangeness than that, is there? -->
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
<!-- lit: [POL] Leif-sama, when will this battle end, I wonder? -->
**Leif:** {pause 16}{font_0}それは私にもわからない
だが､勝利が目前に迫っていることだけは
まちがいないだろう{wait_press}
<!-- lit: That I do not know either. But, that victory is closing in right before our eyes alone, there is surely no mistake, I think. -->
**Nanna:** {scroll_all}
{font_0}リーフ様は
レンスターに帰られるのでしょう？
<!-- lit: [POL] Leif-sama, you will return [HON] to Leinster, will you not? -->
**Leif:** {pause 16}{font_0}ああ､そのつもりだ
戦乱にあけくれたトラキア半島に
統一国家を作ることは父上のゆめだった‖‖

私はその遺志を受け継ぐつもりだ
{child_name Nanna}もそのつもりでいてほしい
‖
<!-- lit: Yes, that is my intention. Making a unified nation on the Thracian peninsula, which spent its days in turmoil of war, was Father {-ue}'s dream.
‖ I intend to inherit that dying will. [Nanna/Jeanne] too, I want you to hold that intention. -->

**Nanna:** {font_0}はい､私はどこまでも
リーフ様について行きます
たとえ地の果てまでも･･･{wait_press}
<!-- lit: [POL] Yes, I, however far it goes, will follow Leif-sama. Even to the end of the earth… -->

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
<!-- lit: [POL] Seliph-sama, shall I go and take a look at the enemy's state? -->
**Seliph:** {pause 16}{font_0}いや､むちゃはするな
この戦いは今までとはちがう
{child_name Fee}は私の側から離れるな{wait_press}
<!-- lit: No, do not be reckless. This battle is different from those up to now. As for [Fee/Hermina], do not leave my side. -->
**Fee:** {scroll_all}
{font_0}はい･･･
<!-- lit: Yes… -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアが心配か？
<!-- lit: Is [Fee/Hermina] worried about Silesse? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､少しね
あちらでも戦いが始まったのでしょう
<!-- lit: Yeah, a little. [POL] The fighting has begun over there too, hasn't it? -->
**Seliph:** {pause 16}住民達が蜂起したようだ
戦いは有利に進んでいるそうだよ
<!-- lit: It seems the inhabitants have risen up. The battle is proceeding in our favor, I hear [SAY]. -->
{wait_press}
**Fee:** {scroll_all}
本当ですか！　ああ､よかった･･･
<!-- lit: [POL] Really?! Ah, that is good… -->
**Seliph:** {pause 16}{child_name Fee}{font_0}はシ⅛レジアに帰りたい？
<!-- lit: Does [Fee/Hermina] want to go back to Silesse? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}そんなことはありません！
わたしはセリス様のお側が一番いいです
<!-- lit: [POL] That is not so at all! As for me, Seliph-sama's side is the best. -->
**Seliph:** {pause 16}{font_0}そうか･･･ありがとう{child_name Fee}
私は{child_name Fee}がいてくれて心強いな
<!-- lit: I see… thank you, [Fee/Hermina]. As for me, with [Fee/Hermina] being there for me, it is heartening. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}セリス様はわたしのゆめだから･･･
ずっとお側にいたいです･･･
<!-- lit: [POL] Because Seliph-sama is my dream… I want to be at your side all along… -->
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
<!-- lit: [CAS] [Arthur/Amid], what are you doing? -->
**Arthur:** {pause 16}何してるって､
戦ってるのに決まってるだろ
{child_name Fee}は気楽でいいな{wait_press}
<!-- lit: [CAS] What am I doing, you say? It is obvious, I am fighting. [Fee/Hermina] has it carefree and nice, doesn't she. -->
**Fee:** {scroll_all}
{font_0}まっ､ごあいさつね！
<!-- lit: Well, what a greeting! {feminine} -->
**Arthur:** {pause 16}{font_0}ほらっ､またすぐふくれる
そんなことだからきみは･･･
<!-- lit: See, again, right away, you puff up. Since that is how it is, you {familiar}… -->
{wait_press}
**Fee:** {scroll_all}
可愛げがないって言いたいのでしょ
悪かったわねっ
<!-- lit: [CAS] You want to say I have nothing cute about me, don't you? Well, sorry! {feminine} -->
**Arthur:** {pause 16}{font_0}ちがうよ､誤解されるって言いたいのさ
{child_name Fee}は可愛いよ､
ぼくの大事な人だもの{wait_press}
<!-- lit: No, I want to say you get misunderstood. [Fee/Hermina] is cute, because you are a person important to me. -->
**Fee:** {scroll_all}
{font_0}ア､{child_name Arthur}･･･､やめてよ！
<!-- lit: A-[Arthur/Amid]…, stop it! -->
**Arthur:** {pause 16}{child_name Fee}{font_0}､ぼく達､一緒になろうよ
この戦争が終わったら
シレジアに帰って一緒にくらそう{wait_press}
<!-- lit: [Fee/Hermina], let us become one, we. When this war ends, let us go back to Silesse and live together. -->
**Fee:** {scroll_all}
{child_name Arthur}{font_0}･･･本気なのね･･･
うん､うれしい･･･ありがとう･･･
<!-- lit: [Arthur/Amid]… you are serious, aren't you… {feminine} Yes, I am happy… thank you… -->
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
<!-- lit: [POL] Oifey-san, shall I go and take a look at the enemy's state? -->
**Oifey:** {pause 16}{font_0}フィーか､やめておけ､
弓でうち落とされてしまうぞ
<!-- lit: It is Fee, is it. Leave it; you will end up being shot down by arrows. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あのね､オイフェさん･･･
<!-- lit: You know, Oifey-san… -->
**Oifey:** {pause 16}{font_0}うん･･･？
<!-- lit: Hm…? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}あなたってえらいと思うな
自分の人生を犠牲にして
皇子ために生きてきたのでしょう\
<!-- lit: I think you {loving} are admirable. Sacrificing your own life, you have lived for the imperial prince, [POL] haven't you. -->
**Oifey:** {pause 16}{font_0}うむ･･･私たちは前の戦争で
心ならずも生き残ってしまった
‖‖

そして､われらに残された使命は
死ぬこと以上に辛いことだった
それはきみの父上や母上も同じだ･･･‖
<!-- lit: Hm… we, in the previous war, against our will, ended up surviving.
‖ And, the mission left to us was harder than even dying. That is the same for your {familiar} Father {-ue} and Mother {-ue} too… -->

**Fee:** {font_0}このごろね､少しだけわかってきたの
父や母の生き方が･･･
‖

わたし､子供だった
オイフェさんとお話しするようになって
いろんなものが見えてきた\
<!-- lit: Lately, you know, I have come to understand a little. How father and mother lived… {feminine}
‖ I was a child. Since I came to talk with Oifey-san, various things have come to be visible. -->
**Oifey:** {pause 16}{font_0}そうか･･･私も昔､
フュリーどのには世話になったからな
これで少しは恩返しができたかな{wait_press}
<!-- lit: I see… I too, long ago, was looked after by Erinys-dono. With this, I wonder if I have been able to repay a little of the favor. -->
**Fee:** {scroll_all}
{font_0}あの･･･オイフェさん､
これか⅛らもいろいろ教えてくださいね
わたしはもっと大人になりたいの\
<!-- lit: [POL] Um… Oifey-san, please teach me various things from now on as well. I want to become more of an adult. {feminine} -->
**Oifey:** {pause 16}{font_0}そんなに背のびをしなくていいよ
少しずつ大人になればいい
<!-- lit: You need not stretch up so much {idiom: overreach}. It is good if you become an adult little by little. -->
{wait_press}
**Fee:** {scroll_all}
{font_0}だめ！　それじゃオイフェさん
おじいさんになってしまうもの！
<!-- lit: No! In that case, Oifey-san would end up becoming an old man, you see! {feminine} -->
**Oifey:** {pause 16}{font_0}おいおい､フィー･･･
<!-- lit: Hey, hey, Fee… -->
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
<!-- lit: Scions of heroes, I shall let you {archaic} hear the poem of the holy warriors. -->

<!-- speaker: Old Man -->
～黒騎士ヘズル､
　魔剣ミストルティンをもって闇を裂き
‖
<!-- lit: ~The Black Knight Hodr, with the demon sword Mystletainn, splits the darkness, -->

<!-- speaker: Old Man -->
　聖剣士オード､
　神剣バルムンクをもって闇を打ち払い
‖
<!-- lit: the Sword Saint Odo, with the divine sword Balmung, strikes away the darkness, -->

<!-- speaker: Old Man -->
　聖騎士バルド､
　聖剣ティルフィングをもって
　闇をてらす‖
<!-- lit: the Holy Knight Baldr, with the holy sword Tyrfing, illuminates the darkness, -->

<!-- speaker: Old Man -->
　そして最後に聖者ヘイム
　ナーガの聖書をもって天にいのる
‖
<!-- lit: and lastly the Saint Heim, with Naga's holy book, prays to heaven. -->

<!-- speaker: Old Man -->
　いのりは光､光は白い竜となり
　暗黒の竜に戦いを挑む
‖
<!-- lit: The prayer is light, the light becomes a white dragon, and picks a fight with the dark dragon. -->

<!-- speaker: Old Man -->
　白き竜と黒き竜
　光と闇の､
　いつ果てるともしれぬ長い戦い‖
<!-- lit: The white dragon and the black dragon, of light and dark, a long battle that knows not when it will end. -->

<!-- speaker: Old Man -->
　いきつくところは勝利か
　それとも死か
‖
<!-- lit: Where it arrives is victory? Or else death? -->

<!-- speaker: Old Man -->
　だが私は恐れはしない
　たとえ我らの戦いが
　敗北に終わろうとも‖
<!-- lit: But I do not fear. Even if our battle ends in defeat, -->

<!-- speaker: Old Man -->
　我らが求めた光は
　決して失われはしない
‖
<!-- lit: the light we sought will never be lost. -->

<!-- speaker: Old Man -->
　私は信じる
　我らの心を受け継ぐ者を
‖
<!-- lit: I believe, those who inherit our hearts. -->

<!-- speaker: Old Man -->
　私は信じる
　我らの光をうけつぐものを～
‖

どうじゃな､心地よいひびきじゃろ
<!-- lit: I believe, those who carry on our light~
‖ [ARC] How is it, a pleasant sound, isn't it? -->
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
<!-- lit: Heroes, scions of the holy warriors, whether this battle is a true Holy War is entrusted [ARC] to your {archaic} hands.
‖ All the strength and courage that you have stored up until now, hurl it at this battle.
‖ And, believe that where those two lights shine, there is your {archaic} future! -->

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
<!-- lit: [wry] It's Seliph, is it. …The Prince of Light, you say? Do not make me laugh.
‖ Warriors of Baldr and the like are not even a match [ARC] for me! The one to die is your {direct} side!! -->

#### `Julia_JuliusBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ユ､ユリア
･･･なぜおまえが･･･
マンフロイめ､ぬかったな！！{wait_press}
<!-- lit: Ju-Julia… why you {direct}… Manfroy {contempt}, you slipped up!! -->

### Battle Iuchar-Brian; Iucharba-Brian: Brian and His Brothers
<!-- trigger: Combat: Iuchar vs Brian; Iucharba vs Brian; once -->

#### `Iuchar_BrianBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Brian
@right Iuchar
**Brian:** {font_0}むっ､おまえはヨハンだな
この裏切り者め！
ドズル家を滅ぼすつもりか！\
<!-- lit: Hm, you {direct} are Iuchar. You betrayer {contempt}! Do you intend to destroy the house of Dozel! -->
<!-- direction: Iuchar on the right. -->
**Iuchar:** {pause 16}兄上､心配するな
ドズル家は私が立派に再建してみせる
もう兄上の出る幕はないのだ{wait_press}
<!-- lit: Elder brother {-ue}, do not worry. The house of Dozel, I will show I rebuild splendidly. There is no longer a curtain for elder brother {-ue} to come out {idiom: no role}. -->
**Brian:** {scroll_all}
<!-- direction: Brian on the left. -->
{font_0}き､きさま･･･
<!-- lit: Y-you {contempt}… -->
{wait_press}

#### `Iucharba_BrianBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Brian
@right Iucharba
**Brian:** {font_0}ヨハルヴァ！！　このバカ弟め！
ドズル家をつぶすつもりか！！
<!-- lit: Iucharba!! You stupid younger brother {contempt}! Do you intend to crush the house of Dozel!! -->
<!-- direction: Iucharba on the right. -->
**Iucharba:** {pause 16}{font_0}ブリアン兄貴か
‖‖

ふん､心配するな
ドズル公国は俺が守ってやるよ
民もそれを望んでいるさ‖
<!-- lit: Big brother {rough} Brian, is it.
‖ [scornful] Do not worry. The duchy of Dozel, I will protect. The people too wish for that. -->

<!-- direction: Brian on the left. -->
**Brian:** {font_0}な､なんだと！
きさま･･･ただではおかん！
<!-- lit: Wh-what did you say! You {contempt}… I will not let you off lightly! -->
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
<!-- lit: [gloating] You have come, [Tine/Linda]. I was waiting.
‖ You {direct} alone, I had been thinking I would kill with this hand. -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}そうはいかないわ！
お母さま､見ていて下さい
ヒルダは私が殺します！！{wait_press}
<!-- lit: That will not happen! {feminine} [POL] Mother {-sama}, please watch. Hilda, I will kill!! -->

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
<!-- lit: [CAS] [gloating] You {direct} are Tailtiu's son [SAY], eh.
‖ That woman, I bullied to death, but have you come to avenge that? -->
<!-- direction: Arthur on the right. -->
**Arthur:** {pause 16}{font_0}ああ､妹の手は汚したくないからな･･･
<!-- lit: Yes, because I do not want to dirty my younger sister's hands… -->
{wait_press}
**HildaChFinal:** {scroll_all}
<!-- direction: Hilda on the left. -->
<!-- speaker: Hilda -->
{font_0}そうか､
それなら地獄への道連れにしてやるよ！
<!-- lit: I see, then I will make you a companion on the road to hell! -->
{wait_press}

### Battle Febal-Scipio; Lester-Scipio
<!-- trigger: Combat: Febal vs Scipio; Lester vs Scipio; once -->

#### `Febal_ScipioBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Scipio
@right Febal
<!-- direction: Scipio on the left, Febal on the right. -->
**Scipio:** {font_0}なんだおまえは？
<!-- lit: Who are you {direct}? -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}俺はファバル､ブリギッドの子供だ
<!-- lit: I am Febal, Brigid's child. -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　ブリギッド伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならば､ちょうどいい
ここで死んでもらおう！
<!-- lit: What? Aunt {-ue} Brigid's!? I see… You {direct} are that betrayer's child!
‖ If so, that is just right. I will have you die here! -->
<!-- direction: Febal on the right. -->
**Febal:** {pause 16}{font_0}ふん､それは俺が言うセリフだ！
<!-- lit: [scornful] That is the line for me to say! -->
{wait_press}

#### `Lester_ScipioBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Scipio
@right Lester
<!-- direction: Scipio on the left, Lester on the right. -->
**Scipio:** {font_0}なんだおまえは･･･
<!-- lit: Who are you {direct}… -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}私はレスター･･･エーディンの子供だ
<!-- lit: I am Lester… Edain's child. -->
{wait_press}
**Scipio:** {scroll_all}
<!-- direction: Scipio on the left. -->
{font_0}なに？　エーディン伯母上の！？
そうか･･･
おまえがあの裏切り者の子供か！‖

ならばちょうどいい
ここで死んでもらおう！
<!-- lit: What? Aunt {-ue} Edain's!? I see… You {direct} are that betrayer's child!
‖ If so, that is just right. I will have you die here! -->
<!-- direction: Lester on the right. -->
**Lester:** {pause 16}{font_0}ふっ､それは私が言うセリフだな
<!-- lit: [wry] That is the line for me to say. -->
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
<!-- lit: [Tine/Linda]… -->
<!-- direction: Tine on the right. -->
**Tine:** {pause 16}{font_0}イシュタル姉様､もうやめて下さい！
姉様はわたしに優しくして下さいました
こんな戦いなど望まれていないはずです{wait_press}
<!-- lit: [POL] Elder sister {-sama} Ishtar, please stop now! Elder sister {-sama} was kind [HON] to me. A battle like this, you should not be wishing [HON] for. -->
**IshtarChFinal:** {scroll_all}
<!-- direction: Ishtar on the left. -->
<!-- speaker: Ishtar -->
{font_0}･･･私はまちがっていたのかもしれない
だけど､もう後へはもどれないの･･･
許してね､{child_name Tine}･･･{wait_press}
<!-- lit: …I might have been wrong. But, I can no longer turn back… {feminine} Forgive me, [Tine/Linda]… -->

### Battle Seliph-Manfroy
<!-- trigger: Combat: Seliph vs Manfroy; once -->

#### `Seliph_ManfroyBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Manfroy
@right Seliph
<!-- direction: Manfroy on the left, Seliph on the right. -->
**Manfroy:** {font_0}くくく･･･来たか小僧､待っていたぞ
<!-- lit: [sinister] …Have you come, brat, I have been waiting. -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ！
ユリアに術をかけたのはおまえだな！
<!-- lit: Manfroy! The one who cast the spell on Julia is you {direct}! -->
{wait_press}
**Manfroy:** {scroll_all}
<!-- direction: Manfroy on the left. -->
{font_0}そうだ､わしを倒さぬ限り術は解けぬ
ふふふ､あの娘も母親と同じよ
わしの手の内で踊るのじゃ･･･\
<!-- lit: [ARC] That is right; so long as you do not defeat me, the spell will not be undone. [smug] That girl too is the same as her mother. She dances in the palm of my hand… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}そうか､やっぱりおまえが母上を･･･
くっ･･･そうか･･･すべてはおまえが･･･
<!-- lit: I see, after all you {direct}, Mother {-ue}… [gritted] …I see… all of it, you {direct}… -->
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
<!-- lit: [amused] You finally noticed… Everything was in wishing for Loptous-sama's rebirth.
‖ And, our wish has been achieved. The great [ARC] dark god has made his divine descent upon Julius-sama, and before long this world will be closed in darkness.
‖ [ARC] There is no longer any way to stop it… -->
<!-- direction: Seliph on the right. -->
**Seliph:** {pause 16}{font_0}マンフロイ･･･
‖‖

父の悲しみ､母の嘆き･･･
すべてはおまえのはか⅛りごと･･･
その邪悪な野心によるものか･･･‖

くっ･･･マンフロイ！！
私は許さない････
きさまだけは､絶対に許さない！！！{wait_press}
<!-- lit: Manfroy…
‖ Father's sorrow, Mother's grief… All of it was your {direct} scheming… Was it due to those wicked designs…
‖ [gritted] …Manfroy!! I will not forgive… You {contempt} alone, I will absolutely not forgive!!! -->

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
<!-- lit: Altena, is it… You {direct} alone, I did not want to meet. I am still exposing the shame of living… {idiom: living on in disgrace} -->
<!-- direction: Altena on the right. -->
**Altena:** {pause 16}兄上･･･
<!-- lit: Elder brother {-ue}… -->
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
<!-- lit: This is an ideal bounty head. Sorry, but I will have you die! -->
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
<!-- lit: [ARC] Must I cut a worthless thing again… -->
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
<!-- lit: Wh-what a thing to happen… Damn you! -->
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
<!-- lit: [sinister] …Foolish humans {contempt}… Become the prey of my [ARC] dark magic. -->

### Battle Fisher
<!-- trigger: Combat: anyone vs Fisher (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `FisherBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}くそっ､その首､
たたき落としてやる！！
<!-- lit: Damn, that head, I will knock off!! -->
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
<!-- lit: How dare you kill my father. The grudge of the house of Dozel spanning three generations, feel it! -->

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
<!-- lit: [sinister] …Foolish humans {contempt}… Become the prey of my [ARC] dark magic. -->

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
<!-- lit: [scornful] As if I could stand being beaten so often! -->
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
<!-- lit: My [ARC] father Andre's grudge, right now I will clear!! -->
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
<!-- lit: [sinister] …Foolish humans {contempt}… Become the prey of my [ARC] dark magic. -->

### Battle Meng
<!-- trigger: Combat: anyone vs Meng (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `MengBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}わるいね､死んでもらうよ！
<!-- lit: Sorry, I will have you die! -->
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
<!-- lit: Take this, the sword of certain death!! -->
{wait_press}

### Battle Breg
<!-- trigger: Combat: anyone vs Breg (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `BregBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}･････しね！
<!-- lit: …Die! -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `ArionBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Arion
<!-- direction: Arion on the right. -->
{font_0}すまぬな･･･
<!-- lit: I am sorry [ARC]… -->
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
<!-- lit: There are no longer words to say… I will show you {contempt} the last battle of the thunder goddess Ishtar! -->

### Battle Julia
<!-- trigger: Combat: anyone vs Julia (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right JuliaEnemy
<!-- direction: Julia the possessed on the right. -->
<!-- speaker: Julia -->
{font_0}ククク･･･････
<!-- lit: [sinister] … -->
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
<!-- lit: Absurd… What I [ARC] staked my whole life to build… [gritted] You {contempt} lot, I will not forgive [ARC]!! -->

### Battle Julius
<!-- trigger: Combat: anyone vs Julius (range 1-2); once -->
<!-- setting: EXT. BELHALLA REGION — MAP, BATTLE WINDOW -->

#### `JuliusBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{font_0}ふふふ･･･血迷ったか
おまえごときに私は倒せぬ
<!-- lit: [smug] …Have you gone mad? The likes of you {direct} cannot defeat [ARC] me. -->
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
<!-- lit: [groan] … -->

@right Julia
<!-- direction: (the real portrait) on the right. -->
ああ･･････セリス･･･さま･･･
<!-- lit: Ah… Seliph… -sama… -->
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
<!-- lit: [ARC] [groan] …Seliph… …Remember this… So long as humans have that base heart… I will revive again. …Take heed… humans {contempt}… {inhuman voice} [groan] -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalJulia`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{set_speed 12}{font_0}グググ･･･ナーガヨ､
マタシテモ
ワシノジャマヲ　スルカ･･･{pause 200}\
<!-- lit: [ARC] [groan] …Naga, once again do you get in my way… {inhuman voice} -->

#### `DeathQuote/Gen2EnemyNPC/JuliusChFinalDefault`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Julius
<!-- direction: Julius on the right. -->
{play_song $30}{set_speed 12}{pause 15}{font_0}グワォォォォォォォォォォー
<!-- lit: Gwaaoooh— {monstrous roar} -->
{pause 200}\

### Death Quotes: Final Enemies
<!-- trigger: Defeated: Arion, Balan, Breg, Boece, Brian, Dagon, Fisher, Hilda, Ishtar, Uphir, Meabel, Manfroy, Meng, Roberto, Rodin or Scipio -->

#### `DeathQuote/Gen2EnemyNPC/ArionChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Arion
<!-- direction: Arion on the right. -->
{font_0}く･･･アルテナ･･･
<!-- lit: [gritted] …Altena… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Balan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Balan2
<!-- direction: Baran on the right. -->
<!-- speaker: Baran -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: [groan] …Julius-sama… Your forgiveness [HON]… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Breg`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueBreg
<!-- direction: Breg on the right. -->
{font_0}イシュタル様･･･姉上･･･
<!-- lit: Ishtar-sama… elder sister {-ue}… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Boece`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Boece
<!-- direction: Boece on the right. -->
{font_0}お･･･おそろしい奴だ･･･
<!-- lit: A f-frightening fellow… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Brian`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Brian
<!-- direction: Brian on the right. -->
{font_0}スワンチカの斧が
こうもたやすく敗れるとは･･･
本当にこれで良かったのか･･･{pause 200}\
<!-- lit: To think the axe Swanway would be defeated so easily… Was this truly right… -->

#### `DeathQuote/Gen2EnemyNPC/Dagon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDagon
<!-- direction: Dagan on the right. -->
<!-- speaker: Dagan -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: [groan] …Julius-sama… Your forgiveness [HON]… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Fisher`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fisher
<!-- direction: Fisher on the right. -->
{font_0}な､なんてことだ･･･
<!-- lit: Wh-what a thing… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/HildaChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHildaChFinal
<!-- direction: Hilda on the right. -->
<!-- speaker: Hilda -->
{font_0}くうー､くやしい･･･
イシュタル･･･このうらみ
晴らしてくれ･･･{pause 200}\
<!-- lit: [gritted] How galling… Ishtar… This grudge, clear it for me… -->

#### `DeathQuote/Gen2EnemyNPC/IshtarChFinal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ishtar
<!-- direction: Ishtar on the right. -->
{font_0}ユリウス様･･･わたしは･･･
<!-- lit: Julius-sama… I… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Uphir`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Uphir
<!-- direction: Uphir on the right. -->
{font_0}ぐぐぐ･･･ユリウス様･･･
お許しを･･･
<!-- lit: [groan] …Julius-sama… Your forgiveness [HON]… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Mabel`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMabel
<!-- direction: Meabel on the right. -->
<!-- speaker: Meabel -->
{font_0}イシュタル様､
お許しください･･･
<!-- lit: [POL] Ishtar-sama, please forgive [HON] me… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Manfroy`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueManfroy
<!-- direction: Manfroy on the right. -->
{font_0}ユリウス様･･･
ロプト帝国をどうか･･･
<!-- lit: Julius-sama… the Loptyr Empire, please… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Meng`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMeng
<!-- direction: Meng on the right. -->
{font_0}イシュタル様､ご武運を･･･
<!-- lit: Ishtar-sama, fortune [HON] go with you… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Roberto`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Roberto
<!-- direction: Roberto on the right. -->
{font_0}ぐふっ･･･そんなバカな･･･
<!-- lit: [groan] …How absurd… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Rodin`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Rodin
<!-- direction: Rodin on the right. -->
{font_0}く･･･これも天罰か･･･
<!-- lit: [gritted] …Is this too Heaven's punishment… -->
{pause 200}\

#### `DeathQuote/Gen2EnemyNPC/Scipio`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueScipio
<!-- direction: Scipio on the right. -->
{font_0}ちっ･･･なんてことだ･･･
<!-- lit: [annoyed] …What a thing… -->
{pause 200}\

## Appendix — Unused and engine-only scripts
<!-- trigger: Not played -->

#### `EddaSeizedClaudeChildrenAloneStart`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: (splice) -->
{unit2_name}が{stack_nl}{stack_eof}
<!-- lit: [Unit2] {subject} -->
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
