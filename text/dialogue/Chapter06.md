# Chapter 6

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans to the centre of the map. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: A marker runs from Zaxon to Belhalla, and the portraits of Sigurd, Lombard, Reptor and Arvis fade in one by one before the first line. -->
{pause 32}{wmm [115, 44], WMM_Slot0, WMM_ZaxonToBelhalla}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [64, 4]}{pause 22}{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [188, 8]}{pause 22}{wm_load_portrait WM_PortraitSlot4, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot4, [96, 96]}{pause 22}{wm_load_portrait WM_PortraitSlot5, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot5, [38, 80]}{pause 10}王都バーハラでの激しい戦いは
有力諸公のほとんどを死においやり､{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot2}{pause 32}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}

{pause 10}{font_0}アルヴィス卿は自らが計画した通りに
{pause 16}{wm_fade_out_portrait WM_PortraitSlot1}{clear_wmm WMM_Slot0}王国の全権を手に入れることとなった｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: The fierce battle at the royal capital Belhalla drove most of the powerful lords to their deaths, and Lord Arvis came to obtain full authority over the kingdom, exactly as he himself had planned. -->

<!-- direction: The camera pans to Grannvale. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Belhalla is marked and Arvis's portrait fades in as the first line begins; **the united Grannvale lights up** as the first box ends. -->
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}{pause 2}{wm_load_portrait WM_PortraitSlot5, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot5, [96, 56]}彼は敵対するシレジア､レンスターの
{clear_wmm WMM_Slot0}両王国を滅亡させて大陸を統一し､{pause 10}{wm_highlight WMH_UnitedGrannvale}‖

国民の圧倒的な支持によって
‖

グランベル帝国初代皇帝と
なったのである｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{wm_clear_highlight}{scroll}
<!-- lit: He destroyed both of the hostile kingdoms, Silesse and Leinster, and unified the continent,
‖ by the overwhelming support of the nation's people
‖ became the first emperor of the Grannvale Empire. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}そしてバーハラの戦いから
十七年の時が流れた｡‖
<!-- lit: And from the Battle of Belhalla, seventeen years of time flowed by. -->

<!-- direction: Belhalla is marked again, and the aged Arvis's portrait fades in. -->
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}{pause 20}{wm_load_portrait WM_PortraitSlot5, PortraitDialogueOldArvis}{wm_fade_in_portrait WM_PortraitSlot5, [100, 56]}{font_0}かつてはアルヴィス皇帝を
熱狂して迎えた人々も､{wait_press}{clear_wmm WMM_Slot0}{scroll}

今ではその圧政にあえぎ苦しみ､
‖

また､帝国の支配下にある
地方の国々では､‖

人々はまるで奴隷のような生活を
強いられていた｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: The people who once welcomed Emperor Arvis with fervor now gasp and suffer under his oppressive rule,
‖ and also, in the countries of the regions under the Empire's control,
‖ people were being forced to live a life like slaves. -->

<!-- direction: The camera pans northeast; **Isaach lights up**. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 2}{wm_highlight WMH_Isaach}{font_0}ここイザークでも､
人々の苦しさは限界に達していた｡{wait_press}{wm_clear_highlight}{scroll}
<!-- lit: Here in Isaach too, the people's suffering had reached its limit. -->

{pause 10}\

<!-- direction: The camera shifts slightly south. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Ribaut is marked and Danann's portrait fades in. -->
{wmm [116, 148], WMM_Slot0, WMM_RibautCh06}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitDialogueDanann}{wm_fade_in_portrait WM_PortraitSlot1, [62, 96]}{font_0}イザーク王ダナンは
父親であるランゴバルト公爵ににて､{wait_press}{clear_wmm WMM_Slot0}{scroll}

残虐な男であった｡
<!-- lit: Danann, king of Isaach, resembling his father Duke Lombard, was a cruel man. -->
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
<!-- lit: He dropped the people of Isaach to slave status,
‖ and while he himself, in the palace at Ribaut, was sunk in pleasure,
‖ he placed his second son Iuchar in Isaach Castle, his third son Iucharba in Sofala Castle, and in Ganeishire Castle on the borderland his confidant General Harold, and was oppressing the inhabitants severely. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}だが､イザークの民には希望があった｡
‖
<!-- lit: But the people of Isaach had hope. -->

<!-- direction: Tirnanog is marked and Shannan's portrait fades in. -->
{wmm [92, 12], WMM_Slot0, WMM_Tirnanog}{pause 10}{wm_load_portrait WM_PortraitSlot1, PortraitShannan}{wm_fade_in_portrait WM_PortraitSlot1, [48, 8]}北方の隠れ里｢ティルナノグ｣に
シャナン王子の解放軍が結成され､{wait_press}{clear_wmm WMM_Slot0}{scroll}

日に日に力をつけてきた｡
<!-- lit: In the hidden village of the north, "Tirnanog", Prince Shannan's Liberation Army had been formed, and was gaining strength day by day. -->
{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: No marker or portrait is on screen. -->
{font_0}そして､彼ら若き戦士たちの中に
イザークの人々が光の公子とよび､‖

また､グランベルの皇子と敬う
一人の少年の姿があった｡‖
<!-- lit: And among those young warriors there was the figure of one boy whom the people of Isaach called the Duke's Son of Light,
‖ and also revered as an imperial prince of Grannvale. -->

<!-- direction: Tirnanog is marked again and Seliph's portrait fades in. -->
{wmm [92, 12], WMM_Slot0, WMM_Tirnanog}{pause 10}{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [92, 28]}解放軍の若き盟主､
その名を､セリスといった｡{wait_press}{pause 8}{clear_wmm WMM_Slot0}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{pause 10}{scroll}
<!-- lit: The young leader of the Liberation Army: his name was Seliph. -->

{pause 32}\

## The Opening: Danann's Order and Tirnanog
<!-- act: Ganeishire -->
<!-- trigger: Chapter start -->
<!-- setting: INT. A HALLWAY (Ganeishire and Ribaut) -->
<!-- direction: Danann then walks from down and left, and Ganeishire's units appear around one after another. After the camera scrolls, song plays, the castle name "Tirnanog" shows in blue, and Dalvin's sprite walks in. -->

### Danann and Harold
#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: Harold, how is it going with the search for the rebel army?
‖ How long do you intend to leave them at large?!
‖ Prince Shannan's rebel army grows larger year by year, and obstructs us whenever anything comes up.
‖ On top of that, they say even the child of the traitor Sigurd is being sheltered [ARC] with them, do they not?
‖ Like this, I [ARC] have no standing as king of Isaach.
‖ What am I to say to His Majesty the Emperor to apologize?! -->
**Harold:** {pause 16}ははっ､申し訳ございません､ダナン様
しか⅛し､ご安心下さい
‖‖

反乱軍のアジトはすでに突きとめ
討伐隊も出撃させております
‖

奴らは､もはやふくろのネズミ
一人残らず討ち取ってごらんにいれます
‖
<!-- lit: [POL] Yes, my lord! I am sorry, Danann-sama. However, please set your mind at ease [HON].
‖ We have already pinpointed the rebel army's hideout {slangy loanword} and have sent out a punitive force.
‖ They are now rats in a sack {idiom: trapped}. I will strike down every last one and show you [HON]. -->

**Danann:** うむっ､そうか･･･
しか⅛し言っておくが､油断するな
‖

ガキどもは良いが､
問題はオイフェとシャナンだ
‖

あの二人だけは､
侮ると手ひどい目にあうぞ
<!-- lit: Yes, is that so… However, I tell you, do not let your guard down.
‖ The brats are fine, but the problem is Oifey and Shannan.
‖ Those two alone, if you underestimate them, you will meet with a harsh experience. -->
**Harold:** {pause 16}はっ､承知しております
しか⅛し密かに調べたところ､
‖‖

オイフェもシャナンも､
ティルナノグのアジトにはおりません
どうやら外出している様です‖
<!-- lit: [POL] Yes, sir! I understand [HON]. However, when I investigated secretly,
‖ neither Oifey nor Shannan is at the hideout in Tirnanog. It seems they are out. -->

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
<!-- lit: What? Is that true?! Then don't dawdle. Immediately issue the order to attack!
‖ The inhabitants of Isaach call them the Liberation Army and treat them as heroes.
‖ Even for the sake of an example, no going easy is needed. Kill them! Slaughter them to the last!!
‖ I [ARC] will return to Ribaut, but I will be waiting for good news. -->
{wait_press}

### The Hideout Is Found
#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Scathach
<!-- direction: Scathach on the right. -->
{font_0}セリス様､大変です！
この隠れアジトが
敵に知られてしまったようです‖

ガネーシャから
討伐隊が出たとの知らせが！！
‖
<!-- lit: [POL] Seliph-sama, it's terrible! It seems this hidden hideout {slangy loanword} has become known to the enemy.
‖ A report that a punitive force has come out of Ganeishire!! -->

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
<!-- lit: [Scathach/Dalvin], why are you flustered? {feminine} It was a thing we knew, that this hideout too would be known sooner or later,
‖ and if they come from their side, it saves the trouble, doesn't it?
‖ Let's meet and strike them, and while we're at it, advance as far as Ganeishire. -->
**Scathach:** {pause 16}{child_name Larcei}､バカを言うな
‖‖

シャナン王子は
イード神殿に行かれたままだし､
オイフェさんたちもまだ帰ってこない‖

おれ達だけで
どうして戦えると言うんだ
‖
<!-- lit: [Larcei/Creidne], don't say stupid things.
‖ Prince Shannan has gone [HON] to the Aed god-hall and is still there, and Oifey-san and the others haven't come back yet.
‖ With just us, how can you say we could fight? -->

**Larcei:** あら､{child_name Scathach}は恐いの
わたしは平気よ
それにチャンスじゃない‖

王子はわたしたちを子供扱いして､
なかなか実戦に加えてくれなかったけど
もう十分に修行は積んだわ\
<!-- lit: Oh, is [Scathach/Dalvin] afraid? I'm not. {feminine} And besides, isn't it a chance?
‖ The prince treated us as children and wouldn't let us join in real fighting for a long time, but we have already accumulated enough training. -->
**Scathach:** {pause 16}だけど{child_name Larcei}･･･
{wait_press}
<!-- lit: But, [Larcei/Creidne]… -->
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
<!-- lit: I… I don't want to run away any more. They {contempt} are beasts! {feminine} A lot of my friends were killed too.
‖ The imperial soldiers chased the girls fleeing in confusion and one after another…
‖ At that time, if Prince Shannan hadn't come to help, I too would have died.
‖ …Those girls' sorrow, I… as if I'd forget it! -->
**Scathach:** {pause 16}{child_name Larcei}･･･
おまえが悔しいのはわかるさ･･･
だけどな･･･‖‖
<!-- lit: [Larcei/Creidne]… I understand that you {direct} are frustrated… But, you know… -->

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
<!-- lit: [Scathach/Dalvin] is worried about me.
‖ Probably, he was told sharply by Shannan.
‖ If it were not so, he should be the first one to have rushed out.
‖ Even [Scathach/Dalvin] is itching to fight, after all. -->

<!-- direction: Larcei on the left. -->
**Larcei:** あ､･･･それは･･･そうでした･･･
確かに､セリス様まで
巻き込むわけには･･･\
<!-- lit: [POL] Ah… that… was so… Indeed, to drag even Seliph-sama into it, there is no way to… -->
**Seliph:** {pause 16}あれ､{child_name Larcei}まで､そんなことを？
私だってもう子供じゃない
きみたちと一緒に戦えるさ‖‖

それにこのティルナノグは
大事なふるさとだし､
‖

世話になった人達をおいて
逃げるわけにはいかないよ
‖
<!-- lit: Huh, even [Larcei/Creidne], saying such a thing? I too am no longer a child. I can fight together with you {familiar}.
‖ Besides, this Tirnanog is a precious hometown,
‖ and I can't possibly run away, leaving the people who looked after me. -->

{left}{close_box}{unload_portrait}
@left Scathach
<!-- direction: Scathach on the left. -->
しか⅛し､それでは･･･
<!-- lit: But, in that case… -->
**Seliph:** {pause 16}グズグズしていては間に合わない
{child_name Lana}､街の人たちをたのむよ
私たちは西のくぼちで敵をむかえ討つ{wait_press}{left}{scroll_all}
<!-- lit: If we dawdle, we won't make it in time. [Lana/Muirne], I am asking you to look after the people of the town. We will meet and strike the enemy in the hollow to the west. -->

{close_box}{unload_portrait}
@left Lana
<!-- direction: Lana appears on the left. -->
セリス様､わたしもまいります！
<!-- lit: [POL] Seliph-sama, I too will go [HON]! -->
**Seliph:** {pause 16}だめだ､
きみはシスターだし､戦いには向かない
{wait_press}
<!-- lit: It's no good. You {familiar} are a sister, and not suited to battle. -->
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
<!-- lit: [POL] Even a sister can fight! My feelings are the same as [Larcei/Creidne]'s.
‖ The imperial soldiers' cruelty gets worse as each day passes,
‖ [PLN] especially women and children can't go on living any more. But I don't want to perish just like this.
‖ [POL] For me, there is my own way of fighting! -->
**Seliph:** {pause 16}そうか･･･すまない､{child_name Lana}
確かに､きみの言うとおりだ
この戦いはみんなの戦いだものね‖‖

わかった､一緒に行こう
結果はわからないけど､
‖

今､私たちでできることを
せいいっぱいやってみよう
‖
<!-- lit: I see… I'm sorry, [Lana/Muirne]. Indeed, it is as you {familiar} say. This fight is everyone's fight, after all, isn't it.
‖ All right, let's go together. We don't know the result, but
‖ let's try to do, with all our might, what we can do now. -->

**Lana:** はい､セリス様！
でも･･･ごめんなさい､生意気いって
<!-- lit: [POL] Yes, Seliph-sama! But… I'm sorry, for having said something cheeky. -->
**Seliph:** {pause 16}ははは･･･いいさ
じゃ､{child_name Scathach}､{child_name Larcei}､{child_name Lana}､
いこう！{wait_press}
<!-- lit: Hahaha… that's fine. Well then, [Scathach/Dalvin], [Larcei/Creidne], [Lana/Muirne], let's go! -->

## Ganeishire Seized: Lewyn Leaves Julia
<!-- trigger: Seize: Ganeishire -->
<!-- setting: EXT. GANEISHIRE — AN ALLEY (backdrop) -->
<!-- direction: Then Julia is loaded as a player unit. -->

#### `GaneishireSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Seliph
<!-- direction: Seliph on the right, alone. After the press Lewyn appears on the left. -->
{font_0}これがガネーシャ･･･
ずいぶんと荒らされているな･･･
‖
<!-- lit: So this is Ganeishire… It has been quite thoroughly ravaged, hasn't it… -->

@left OldLewyn
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリスか､久しぶりだな
<!-- lit: Seliph, is it? It's been a long time. -->
**Seliph:** {pause 16}え？　･･･あっ､レヴィン！！
･･･いや､
･･･シレジアのレヴィン王･･･{wait_press}
<!-- lit: Eh? …Ah, Lewyn!! …No, …King Lewyn of Silesse… -->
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
<!-- lit: Like in the past, "Lewyn" is fine. Silesse, after that Battle of Belhalla, was occupied by the Empire.
‖ I, even now, am exposing my living shame like this, but
‖ Silesse perished together with Mother {-ue}, keeping its pride.
‖ I, now and in the past, am a foolish wandering singer. I don't know what Oifey said, but even by mistake, do not call me something like king! -->
**Seliph:** {pause 16}レヴィン･･･ごめんなさい･･･
{wait_press}
<!-- lit: Lewyn… I'm sorry… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ははは､これもシャレさ､気にするな
そんなことより､いよいよ始まったな
長い間､待っていたかいがあったぞ‖

反帝国の兵を挙げるのに
イザークほど都合の良い国はない
<!-- lit: Hahaha, this too is a jest, you know; don't mind it. More than that, at last it has begun, hasn't it. It was worth waiting such a long time.
‖ For raising an anti-imperial army, there is no country as convenient as Isaach. -->
**Seliph:** {pause 16}ええ､この国の人達は勇気があるし､
帝国を心から憎んでいます
‖‖

本当はシャナン王子がいてくれれば
もっと楽に戦えるのだけど
‖
<!-- lit: [POL] Yes, the people of this country have courage, and hate the Empire from their hearts.
‖ In truth, if Prince Shannan were here for us, we could fight more easily, but… -->

<!-- speaker: Lewyn -->
**OldLewyn:** シャナンはイードの神殿に行ったのか？
<!-- lit: Did Shannan go to the Aed god-hall? -->
**Seliph:** {pause 16}ええ､
イザーク王家の家宝､神剣バルムンクが
イード神殿にあるという情報があって･･･‖‖

でも､あそこは
邪悪な暗黒司祭が支配しているというし､
みんな心配しています‖
<!-- lit: [POL] Yes, there was information that the Isaach royal house's heirloom, the divine sword Balmung, is at the Aed god-hall…
‖ But, as for that place, they say [SAY] an evil dark priest rules it, and so everyone is worried. -->

<!-- speaker: Lewyn -->
**OldLewyn:** まあ､彼のことだ､心配はいらんさ
それよりもセリス､頼みがある
<!-- lit: Well, it's him we're talking about, there's no need to worry. More than that, Seliph, I have a request. -->
**Seliph:** {pause 16}え？　なんでしょう
私にできることなら
喜んでお受けしますが{wait_press}
<!-- lit: [POL] Eh? What might it be? If it is something I can do, I will gladly accept it, but… -->
**OldLewyn:** {scroll_all}
<!-- direction: Then the right box is closed, a sound effect plays and Julia's portrait appears on the right. -->
<!-- speaker: Lewyn -->
ユリア､来なさい
<!-- lit: Julia, come here. -->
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
<!-- lit: This child, when she was young, I helped her when she was collapsed in the city of Belhalla,
‖ and until now I had been protecting her in the borderland of Silesse, but
‖ that place too finally became dangerous, so I brought her out of necessity.
‖ But I must go as far as Leinster from now. She is a bit of a burden.
‖ Seliph, I'm sorry, but would you take charge of this child for a while?
‖ This child is a pitiable girl. Perhaps she received some terrible shock,
‖ when I helped her, she had no memory of a single thing. Even now, still… -->
**Seliph:** {pause 16}！　･･･そんなことが･･･
わか⅛りました､私にお任せ下さい
‖‖

でも､
できるだけ早く迎えに来て下さいね
ユリアも･･･心細いでしょうから‖
<!-- lit: ! …Such a thing… [POL] Understood, please leave it to me [HON].
‖ But please come to pick her up as early as you can. Julia too… must be feeling forlorn, so. -->

<!-- speaker: Lewyn -->
**OldLewyn:** ああ､わかっている
おまえたちがイザーク全土を
制圧する頃には私も戻るさ‖

じゃ､がんばれよ　セリス
<!-- lit: Yes, I know. By the time you {direct} have overcome the whole of Isaach, I will be back too.
‖ Well then, do your best, Seliph. -->
**Seliph:** {pause 16}レヴィンも､気を付けて！
{wait_press}
<!-- lit: Lewyn, be careful too! -->

### Seize Ganeishire: Julia
<!-- direction: After a fade the second box plays with Seliph on the left and Julia on the right. -->

#### `GaneishireSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: Julia, you must be feeling forlorn, but there is no need to worry.
‖ Until Lewyn returns, I will protect you… or so I say, but
‖ in truth I'm still not that strong, you know.
‖ But I will do my best and become strong, so that I can protect everyone,
‖ and, in order to help everyone from the Empire's oppressive rule, I will become strong, like Father {-ue}… -->
**Julia:** {pause 16}セリス様･･･････
{wait_press}
<!-- lit: Seliph-sama… -->

## Oifey's Group Arrives
<!-- act: Isaach and Sofala -->
<!-- trigger: Turn 3, player phase; once -->

#### `OifeyGroupSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Oifey
@right Lester
<!-- direction: Oifey spawns on the left, Lester on the right. -->
**Oifey:** {font_0}くっ･･･しまった
すでに戦いは始まっているのか
<!-- lit: [gritted] …Damn. Has the battle already begun? -->
**Lester:** {pause 16}われらが
諸国の状況を見て回っている間に､
ティルナノグの情報がもれたようですね‖‖

みんな無事だといいのですが
<!-- lit: [POL] While we were going around looking at the situation of the various countries, it seems the information about Tirnanog leaked.
‖ I hope everyone is safe, but… -->
‖

{left}{close_box}{unload_portrait}
@left Diarmuid
{child_name Lester}､
なにをひと事のように言ってる
‖

おまえの妹の{child_name Lana}だって､
戦いに巻き込まれているかも
知れないのだぞ‖
<!-- lit: [Lester/Deimne], what are you saying as if it were someone else's affair?
‖ Even your {direct} younger sister [Lana/Muirne] may be caught up in the battle, you know! -->

{right}{close_box}{unload_portrait}
@right Oifey
**Diarmuid:** オイフェ様､急ぎましょう
セリス様が心配です！
<!-- lit: [POL] Oifey-sama, let us hurry. I am worried about Seliph-sama! -->
**Oifey:** {pause 16}そうだな､{child_name Diarmuid}､{child_name Lester}､
戦場まで一気に駆け抜けるぞ！
<!-- lit: That's right, [Diarmuid/Tristan], [Lester/Deimne], we will gallop all the way through to the battlefield in one go! -->
{wait_press}

## Fee and Arthur Arrive
<!-- trigger: Any turn, player phase; if Ganeishire is seized; once -->

#### `FeeArthurSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Fee
<!-- direction: Fee appears on the right. -->
{font_0}ふーっ､ごめんねマーニャ
重たかったでしょ
<!-- lit: Whew, I'm sorry, Manya. You must have been heavy, right? -->
‖

@left Arthur
<!-- direction: Arthur appears on the left. -->
ふーん､
そのペガサスはマーニャっていうのか
<!-- lit: [CAS] Hmm, that pegasus is called Manya, is it? -->
**Fee:** {pause 16}{child_name Arthur}､いいかげんにしてよ
もう少し､もう少しって､
結局イザークまできたじゃない！{wait_press}
<!-- lit: [Arthur/Amid], cut it out. "A little more, a little more," you say, and in the end we've come as far as Isaach, haven't we! -->
**Arthur:** {scroll_all}
無理を言って悪かったな､{child_name Fee}
もう少しなんだけど
まあ､いいや､あとは歩いてゆくさ\
<!-- lit: Sorry for saying unreasonable things, [Fee/Hermina]. It's just a little more, but… well, never mind, from here I'll go on foot. -->
**Fee:** {pause 16}いったいどこに行くつもりなのよ
<!-- lit: Where on earth are you intending to go? {feminine} -->
{wait_press}
**Arthur:** {scroll_all}
アルスター
<!-- lit: Ulster. -->
**Fee:** {pause 16}ア､アルスター！？
あんた､バカじゃない
<!-- lit: A-Ulster!? [CAS] You {blunt} are an idiot, aren't you? -->
‖‖

アルスターっていったら
海をこえてさらに南､
<!-- lit: [CAS] Speaking of Ulster, it's across the sea and further south, -->
‖

ここからいったい
どれだけあると思っているのよ
歩いていけるわけないじゃない！‖
<!-- lit: From here, how much is there, on earth, do you think? It can't be that you can walk there, can it! -->

**Arthur:** いいさ､別に急ぐ旅でもないし
<!-- lit: It's fine; it's not particularly a journey to hurry on, either. -->
**Fee:** {pause 16}アルスターにいったい何があるのよ
<!-- lit: What on earth is in Ulster? {feminine} -->
{wait_press}
**Arthur:** {scroll_all}
そこに､
幼いときに生き別れた妹がいるらしい
<!-- lit: There, it seems there is a younger sister I was separated from in life when we were small. -->
‖

おれは小さいときに母と妹を奪われて
シレジアの片いなかで､一人ぼっちで
暮らしてきたけど‖
<!-- lit: When I was small, my mother and younger sister were taken from me, and in a remote backwater of Silesse, all alone, I had lived, but -->

そんな話をきいちゃ､やっぱりなぁ･･･
会いたいよ･･･\
<!-- lit: [CAS] Hearing that kind of story, well, after all, hmm… I want to see her… -->
**Fee:** {pause 16}ふーん､そうなんだ
わかるよ､そのきもち
あたしだって､お兄ちゃんに会いたいもの{wait_press}
<!-- lit: Hmm, is that so. I understand, that feeling. Even I want to see my big brother {-chan}, you see. -->
**Arthur:** {scroll_all}
きみも生き別れ？
<!-- lit: You {familiar} too, separated in life? -->
**Fee:** {pause 16}ううん､ずっとシレジア⅛で一緒だったよ
でも､お兄ちゃん､旅に出た
お父さんを捜すんだって言ってさ{wait_press}
<!-- lit: [CAS] No, we were together in Silesse the whole time. But my big brother {-chan} went out on a journey. Saying he'd search for Dad {-san}, you know. -->
**Arthur:** {scroll_all}
父さんを？
<!-- lit: Dad {-san}? -->
**Fee:** {pause 16}あたし達のお父さんね､行方不明なの
お母さん､ずっと待ってたけど
帰ってこなかった{wait_press}
<!-- lit: [CAS] Our Dad {-san}, you see, is missing. {feminine} Mom {-san} waited the whole time, but he didn't come back. -->
**Arthur:** {scroll_all}
それで､お母さんは？
<!-- lit: And then, Mom {-san}? -->
**Fee:** {pause 16}しんじゃった､病気で･･･
<!-- lit: [CAS] She died, of illness… -->
{wait_press}
**Arthur:** {scroll_all}
そうか･･･ごめん､
へんなこときいちゃったな
<!-- lit: [CAS] I see… sorry, I went and asked something strange, didn't I. -->
**Fee:** {pause 16}いいの､
あなた､へんなヤツだと思ってたけど､
そう悪いひとでもないみたいね{wait_press}
<!-- lit: [CAS] It's all right. {feminine} You {neutral}, I thought you were a strange guy, but you don't seem to be such a bad person either, do you. -->
**Arthur:** {scroll_all}
ははは､これはどうも
見直してくれたってわけかい
<!-- lit: [CAS] Hahaha, well, thanks for that. Is it that you've come to think better of me? -->
**Fee:** {pause 16}まあね
それで､ホントにこれからどうするの？
<!-- lit: Well, yeah. So, really {emphatic}, what will you do from now? -->
{wait_press}
**Arthur:** {scroll_all}
うん､そうだなぁ･･･
だけど､そういうきみは？
<!-- lit: Yeah, that's right… But, you {familiar} who say that, what about you? -->
**Fee:** {pause 16}あたしは､
イザークの解放軍に参加するの
<!-- lit: As for me, I'm joining the Liberation Army of Isaach. {feminine} -->
‖‖

小さい頃ね､お母さんからきいた
聖騎士シグルドと勇者達の物語
ずっとあこがれてたの‖
<!-- lit: [CAS] When I was little, you know, the tale of Holy Knight Sigurd and the heroes that I heard from Mom {-san}, I've admired it the whole time. -->

そのシグルド様のご子息がね､
イザークで旗あげをしたのよ
<!-- lit: The son [HON] of that Sigurd-sama, you see, has raised his banner in Isaach. -->
‖

これはあたしも
がんばんなくっちゃ､と思ってさ､
あわててシレジアを出てきたわけ‖
<!-- lit: [CAS] "I have to do my best too," I thought, you know, and so I hurriedly came out of Silesse. -->

**Arthur:** へぇー､面白そうだな
よし､俺もしばらく手伝うよ
乗せてもらった礼もあるしな\
<!-- lit: Oh, that sounds interesting. Right, I'll help for a while too. There's also thanks for having me ride, you know. -->
**Fee:** {pause 16}オッケー､そうこなくっちゃ､
がんばりましょうね､あいぼう！
<!-- lit: [CAS] Okay, it has to come like that! [POL] Let's do our best, partner! -->
{wait_press}
**Arthur:** {scroll_all}
ははは､元気なヤツだな
<!-- lit: Hahaha, you're an energetic fellow. -->
{wait_press}

## Schmidt Arrives
<!-- trigger: Any turn, Ribaut phase; if Ganeishire is seized; once -->

#### `SchmidtSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueDanann
{font_0}ガネーシャが反乱軍の手におちただと？
ハロルドめ､ぬか⅛りおって！
‖

ワシの息子たちは何をしておるのだ！
さっさと反乱軍を討てと伝えろ！
{wait_press}
<!-- lit: Ganeishire has fallen into the rebel army's hands, you say? Damn Harold, slipping up like that!
‖ What are my [ARC] sons doing! Tell them to strike down the rebel army at once! -->

#### `SchmidtSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iucharba
親父が攻撃命令を出してきただと？
{child_name Larcei}がいる軍と戦えってのか？
くそっ､どうすればいいんだよぉ{wait_press}
<!-- lit: [CAS] My old man {rough} has sent down an attack order, you say? Are you telling me to fight the army [Larcei/Creidne] is in? Damn it, what should I do?! -->

#### `SchmidtSpawn3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iuchar
{font_0}ガネーシャを攻撃せよ､だと？
やれやれ､父上のご命令か
‖

しか⅛し､
私には{child_name Larcei}と戦うことなどできん
ああっ､いったいどうすれば･･･{wait_press}
<!-- lit: "Attack Ganeishire," you say? Good grief, Father {-ue}'s command [HON], is it.
‖ However, as for me, fighting [Larcei/Creidne], such a thing I cannot do. Ah, what on earth should I do… -->

## Larcei and the Two Brothers
<!-- setting: EXT. ISAACH — MAP -->
<!-- direction: After a brother joins, if both Danann and the brothers' gap permit, Ribaut's phase plays once (see 5c). -->

### Talk Larcei-Iucharba: Iucharba Joins
<!-- trigger: Talk: Larcei (or Creidne) → Iucharba; once, instead of Iuchar -->

#### `LarceiCreidne_IucharbaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Iucharba
@right Larcei
<!-- direction: Iucharba on the left, Larcei on the right. -->
**Iucharba:** {child_name Larcei}{font_0}じゃねえか！
俺に会いたくなって､
ここまで来たのか？\
<!-- lit: [CAS] Isn't it [Larcei/Creidne]! Did you come to want to see me, and come all the way here? -->
**Larcei:** {pause 16}ふふっ､ヨハルヴァ･･･相変わらずね
あなたは荒くれだけど､
確かに悪い人じゃない‖‖

少なくとも､
女､子供に手出しはしなかったもの
‖

わたしだって､
できることなら戦いたくはないわ
‖
<!-- lit: [amused] Iucharba… same as ever. You {neutral} are a roughneck, but certainly not a bad person.
‖ At least, you didn't lay hands on women and children, after all. {feminine}
‖ I too, if it can be done, don't want to fight. -->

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
<!-- lit: [CAS] As for me, I'm not cool {slangy loanword} like my big brothers {rough}. I don't like to force things through with strength.
‖ Besides, the ways of the Loptyr cult, I can't stand any more.
‖ In the country, they say they're making ritual sacrifices of innocent children, too,
‖ and I've also lost all my liking for the old man {rough}, who can't say a single word of complaint.
‖ If [Larcei/Creidne] wishes, I'll give my unit and all to you {direct}. -->
**Larcei:** {pause 16}え！　･･･本気なの？
ヨハルヴァ､あんたって人は･･･
‖‖

ごめんなさい
いままで少し誤解してたみたい
‖
<!-- lit: Eh! …Are you serious? Iucharba, you {blunt}, as a person…
‖ [CAS] I'm sorry. It seems I've misunderstood you a little until now. -->

**Iucharba:** いいさ､確かに酷いこともやってきた
その罪滅ぼしもあるし､やってやるぜ
‖

おおしっ､今日からおれらは解放軍だ！
てめえら､愛と正義のために戦おうぜ！！
{wait_press}
<!-- lit: [CAS] It's fine; indeed I have done cruel things too. There's the atonement for that as well, so I'll do it!
‖ All right! From today, we {rough} are the Liberation Army! [RUD] You {coarse} lot, let's fight for love and justice!! -->

### Talk Larcei-Iucharba: Iuchar Answers
<!-- trigger: Talk: Larcei (or Creidne) → Iucharba; then Iuchar answers if alive -->

#### `LarceiCreidne_IucharbaTalkIucharResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iuchar
<!-- direction: Iuchar on the right. -->
{font_0}ヨハルヴァが解放軍についただと？
くっ･･･ヨハルヴァめ､
抜け駆けしおって！‖

ええい､全軍､攻撃開始だ！
<!-- lit: Iucharba has sided with the Liberation Army, you say? [gritted] …Damn Iucharba, stealing a march on me [ARC]!
‖ Argh, entire army, begin the attack! -->
{wait_press}

### Talk Larcei-Iuchar: Iuchar Joins
<!-- trigger: Talk: Larcei (or Creidne) → Iuchar; once, instead of Iucharba; Iucharba then answers if alive -->

#### `LarceiCreidne_IucharTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Iuchar
@right Larcei
<!-- direction: Iuchar on the left, Larcei on the right. -->
**Iuchar:** {font_0}ああ､{child_name Larcei}･･･わが愛しの人よ
ついに運命の日は来たり･･･
<!-- lit: [ARC] Ah, [Larcei/Creidne]… my beloved one. At last the day of fate has come… -->
**Larcei:** {pause 16}ヨハン？　何を言っているの？
なにか悪い物でもたべたのか？
<!-- lit: Iuchar? What are you saying? Did you perhaps eat something bad? -->
{wait_press}
**Iuchar:** {scroll_all}
{child_name Larcei}･･･
きみの言葉は小鳥のさえずり
きみのひとみは､星のまたたき‖

ああ､もはや､
きみなしでは生きてはいけない･･･
<!-- lit: [Larcei/Creidne]… Your {familiar} words are a small bird's twittering, your {familiar} eyes are the twinkling of stars.
‖ Ah, no longer, without you {familiar}, can I go on living… -->
**Larcei:** {pause 16}やめろ！､きもちが悪い！
ここは戦場なのだぞ
とても正気とは思えない{wait_press}
<!-- lit: Stop it! It makes me feel sick! This is a battlefield, you know! I can't think you're in your right mind at all. -->
**Iuchar:** {scroll_all}
私の心が､
いつわりではない証拠をみせる
愛は時に､人を狂わせるものなのだ‖

全軍に告ぐ､
これより我が軍は､解放軍に協力する！
‖

今日から我らは､愛と正義と､
{child_name Larcei}のために戦うのだ！！
<!-- lit: That my heart is not false, proof I will show. Love is a thing that, at times, drives people mad.
‖ I proclaim [ARC] to the entire army: from now, my army will cooperate with the Liberation Army!
‖ From today, we will fight for love, and justice, and for [Larcei/Creidne]!! -->
{wait_press}

#### `LarceiCreidne_IucharTalkIucharbaResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iucharba
<!-- direction: Iucharba on the right. -->
{font_0}ちくしょう､ヨハン兄貴め！
抜け駆けして
{child_name Larcei}の味方につきやがった‖

こうなったら､戦ってやるぜ！
全軍､攻撃にうつれ！
<!-- lit: [RUD] Damn it, Iuchar big brother {rough}! Stealing a march and siding with [Larcei/Creidne]!
‖ If it comes to this, I'll fight! Entire army, move to the attack! -->
{wait_press}

### Danann's Answer
<!-- trigger: Any turn, Ribaut phase; once a brother has joined via Larcei's talk; if Danann is alive -->

#### `BrotherRecruitedDanannResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueDanann
@right DialogueSchmidt
<!-- direction: Danann on the left, Schmidt on the right. -->
**Danann:** 何をしておるのだ！
あのバカ息子どもめ､
戦い方も知らんのか！‖

シュミット､お前が行け､
反乱軍にうばわれた城を取り戻すのだ！
<!-- lit: What are they doing! Those idiot sons, damn them, do they not even know how to fight!
‖ Schmidt, you {direct} go. You are to take back the castle taken by the rebel army! -->
**Schmidt:** {pause 16}はい､ダナン様､おまかせください
{wait_press}
<!-- lit: [POL] Yes, Danann-sama, please leave it to me [HON]. -->

### When the Brother Stands Next to Larcei
<!-- trigger: Within 1 tile: Iucharba or Iuchar and Creidne, on their 10th such action after joining; once -->

#### `Piece_CreidneBrotherAdjacent1`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{left}{font_0}おい！
私のまわりをうろちょろするな！
うっとうしい！{right}{pause 16}\
<!-- lit: [CAS] Hey! Don't hang about around me! It's annoying! -->

#### `Piece_CreidneIucharAdjacent`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: The brother (Iuchar) on the right. -->
<!-- speaker: Iuchar -->
{font_0}そう､つれない事を言うなよ
これが私の愛の表現なんだよ
‖‖

いつでも私が見守ってるという事を
忘れないでおくれ
‖
<!-- lit: [CAS] So, don't say such cold things. This is the expression of my love.
‖ That I am always watching over you, please do not forget. -->

{left}

#### `Piece_CreidneIucharbaAdjacent`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: The brother (Iucharba) on the right. -->
<!-- speaker: Iucharba -->
{font_0}うぅ･･･､
俺はお前を守ってやろうと思って･･･
{wait_press}{left}{scroll_all}
<!-- lit: [groan] …I was thinking I'd protect you {direct}… -->

#### `Piece_CreidneBrotherAdjacent3`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{font_0}･････
{wait_press}
<!-- lit: … -->

## Isaach Seized

### Seize Isaach: If Danann Lives
<!-- trigger: Seize: Isaach; if Danann is alive -->

#### `IsaachSeizedDanannAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianOldMan
@right Seliph
<!-- direction: The elder on the left, Seliph on the right. -->
<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}これはこれは､セリスさま
よくご無事で
<!-- lit: Well, well, Seliph-sama. Well that you are safe [HON]. -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: [POL] Elder, the people [HON] of the town, are they safe [HON]? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
セリス様のおかげで､
イザークもようやく解放されるのだと\
<!-- lit: [POL] Yes, everyone too is rejoicing [HON]. Thanks to Seliph-sama, that Isaach too will at last be liberated. -->
**Seliph:** {pause 16}いえ､私の力などびびたるもの
すべては
イザークの人達の力によるものです‖‖

わたしこそ長い間､
助けていただきました
‖
<!-- lit: [POL] No, my strength and such is a trifle. Everything is due to the strength of the people of Isaach.
‖ It is I, for a long time, who have been helped [HON]. -->

<!-- speaker: Elder -->
**CivilianOldMan:** 思えば､不思議なめぐりあわせです
イザークの先王は､
シグルド公子の父上を信頼し‖

シグルド公子はシャナン王子を助け､
今またシャナン王子があなたを助ける
まさに､運命のいたずらというものか\
<!-- lit: [POL] Come to think of it, it is a strange coincidence. The late king of Isaach trusted Young Lord Sigurd's father [HON],
‖ Young Lord Sigurd helped Prince Shannan, and now again Prince Shannan helps you {neutral}. Truly, is it what is called the mischief of fate. -->
**Seliph:** {pause 16}イザークは､私にとっても第二の祖国
シャナン王子とは
永遠の友でありたいと願っています{wait_press}
<!-- lit: [POL] For me too, Isaach is a second homeland. With Prince Shannan, I wish to be eternal friends. -->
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
<!-- lit: [POL] That you {neutral} [HON] are the rightful successor of the Grannvale royal house,
‖ now there is no one at all who doubts it.
‖ Please advance the banner of justice to Belhalla [HON]. -->
{wait_press}

### Seize Isaach: If Danann Is Dead
<!-- trigger: Seize: Isaach; if Danann is dead -->

#### `IsaachSeizedDanannDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right CivilianOldMan
<!-- direction: The elder alone, on the right. -->
<!-- speaker: Elder -->
{font_0}セリス様のおかげで
この国にも平和が戻りました
ありがとうございます{wait_press}
<!-- lit: [POL] Thanks to Seliph-sama, peace has returned to this country too. Thank you. -->

## Sofala Seized

### Seize Sofala: If Danann Lives
<!-- trigger: Seize: Sofala; if Danann is alive -->

#### `SofalaSeizedDanannAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianOldMan
@right Seliph
<!-- direction: The elder on the left, Seliph on the right. -->
<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}セリス様､街を解放していただき
ありがとうございます
<!-- lit: [POL] Seliph-sama, thank you for liberating [HON] the town. -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: [POL] Elder, the people [HON] of the town, are they safe [HON]? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
<!-- lit: [POL] Yes, everyone too is rejoicing [HON]. -->
**Seliph:** {pause 16}もう少しご辛抱下ごさい
必ずリボーのダナン王を倒し､
イザーク全土を解放してみせます{wait_press}
<!-- lit: [POL] Please bear with it [HON] a little longer. I will surely defeat King Danann of Ribaut and liberate the whole of Isaach, I will show you. -->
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
<!-- lit: [POL] These are heartening words [HON]. However, please, so that you do not [ARC] overexert yourself [HON]
‖ Seliph-sama is now the sole hope for the people of the world.
‖ As for who can save this dark world, there is no longer anyone but you {neutral} [HON], for… -->

### Seize Sofala: If Danann Is Dead
<!-- trigger: Seize: Sofala; if Danann is dead -->

#### `SofalaSeizedDanannDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right CivilianOldMan
<!-- direction: The elder alone, on the right. -->
<!-- speaker: Elder -->
{font_0}セリス様のおかげで
この国にも平和が戻りました
ありがとうございます{wait_press}
<!-- lit: [POL] Thanks to Seliph-sama, peace has returned to this country too. Thank you. -->

## The Ending: Lewyn's Charge to Seliph
<!-- act: Ribaut -->
<!-- trigger: Seize: Ribaut; if Julia was not captured -->
<!-- setting: EXT. A CASTLE GATE (backdrop) -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Lewyn on the left, Seliph on the right. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}みごとだセリス
イザークの解放は無事に終わったな
<!-- lit: Splendid, Seliph. The liberation of Isaach has ended safely, hasn't it. -->
**Seliph:** {pause 16}レヴィン､帰っていたんだね
{wait_press}
<!-- lit: Lewyn, you had come back, hadn't you. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ああ･･･今､戻ったばか⅛りだ
セリス､世界は今ゆれ動いている
{play_sfx2b $E1}なぜだかわかるか\
<!-- lit: Yes… I have only just now returned. Seliph, the world is now swaying. Do you know why? -->
**Seliph:** え？　いえ･･･私にはまだ･･･
<!-- lit: Eh? No… to me, not yet… -->
{wait_press}{pause 10}{play_song $86}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
アルヴィス卿によって世界が統一され､
グランベル帝国が生まれてすでに十五年
初めのころはそれほど悪くはなかった‖
<!-- lit: Since the world was unified by Lord Arvis and the Grannvale Empire was born, already fifteen years. In the early days it wasn't that bad. -->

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
<!-- lit: Emperor Arvis, with an absolute principle of rule by law, reigned over the world,
‖ it was somewhat confining, but a peaceful, calm time flowed.
‖ But in these last several years, the Emperor's ways have changed completely. Rule by force, oppression of the people, -->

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
<!-- lit: And… the resurrection of the heretical faith; the power of the Loptyr cult now is all but covering the world,
‖ the rite of ritual sacrifice has also been resurrected, and toward the resurrection festival of the god Loptous, child hunts are being carried out all over the world.
‖ All who resisted it are caught and become slaves or are executed,
‖ truly, that abominable Loptyr Empire is about to be rebuilt. -->
**Seliph:** {pause 16}そんな･･･！
うわさにはきいていたけど･･･
まさか本当だったとは･･･{wait_press}
<!-- lit: Such a thing…! I had heard it in rumors, but… I never thought it would be true… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
イザークはまだいいほうだ
ダナンの二人の息子は､
子供狩りだけは承知しなかったらしい\
<!-- lit: Isaach is still on the better side. Danann's two sons, the child hunt alone they apparently did not consent to. -->
**Seliph:** {pause 16}･･････
<!-- lit: … -->
{wait_press}
<!-- speaker: Lewyn -->
**OldLewyn:** {scroll_all}
世界では今､
各地で反乱が起こっているが
どれもまとまりなく､‖

帝国の圧倒的な戦力の前に､
叩きつぶされている
{wait_press}{play_sfx2b $E0}{pause 15}{scroll}
<!-- lit: In the world now, in various places rebellions are occurring, but all are without cohesion,
‖ and in front of the Empire's overwhelming military strength, they are being smashed flat. -->

<!-- speaker: Lewyn -->
{play_song $87}世界は､救世主を必要としているのだ
わかるか､セリスよ､
おまえが世界を救わねばならぬ‖

それができるのはおまえしかいないのだ
<!-- lit: The world needs a savior. Do you understand, Seliph? You {direct} must [ARC] save the world.
‖ The one who can do that is none but you {direct}. -->
**Seliph:** {pause 16}待って下さい
ぼくにはそんな力は･･･
{wait_press}
<!-- lit: [POL] Please wait. For me, such strength… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえには､その義務がある
おまえは皇女ディアドラの第一子､
つまり､ユリウス皇子の兄に当たる‖

聖者ヘイムの直系として､
聖戦士たちをまとめ､
世界を闇から救う義務があるのだ\
<!-- lit: You {direct} have that duty. You are Imperial Princess Deirdre's first child, that is, you stand as the elder brother of Imperial Prince Julius.
‖ As a direct descendant of the Saint Heim, you have the duty to bring the holy warriors together and save the world from darkness. -->
**Seliph:** {pause 16}それは･･･
{wait_press}
<!-- lit: That is… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
それに､力もある
まだ､目覚めてはいないが
おまえは聖騎士バルドの末裔､‖

聖剣ティルフィングを手にすれば
その力は天にもとどくはずだ
<!-- lit: Besides, you have power too. It has not awakened yet, but you are a scion of Holy Knight Baldr,
‖ and if you take the holy sword Tyrfing in hand, that power should reach even to the heavens. -->
**Seliph:** {pause 16}でも･･･
{wait_press}
<!-- lit: But… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そして､最後に神の意志
‖

おまえは､
非業の死をとげたシグルドの子として
その遺志を継がねばならぬ‖
<!-- lit: And, lastly, the will of the god.
‖ You {direct}, as the child of Sigurd, who met an unnatural death, must [ARC] inherit his dying will. -->

<!-- speaker: Lewyn -->
もはや､迷うときではない
わかるなセリス
<!-- lit: It is no longer a time to waver. You understand, Seliph. -->
**Seliph:** {pause 16}はい･･･わか⅛りました
それが私の運命なら､私は行きます
神の御心のおもむくままに･･･{wait_press}
<!-- lit: [POL] Yes… I understand. If that is my fate, I will go. Wherever the god's heart [HON] leads… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
運命は一つではない
お前だけのものでもない
それはいずれわかるときもくるだろう‖

シグルドはお前に多くのものを残した
その最たるものが､友､だ
私がおまえと共にあるのも､そのひとつ‖
<!-- lit: Fate is not one. It is not yours {direct} alone, either. The time will also come, in due course, when you understand that.
‖ Sigurd left you {direct} many things. The foremost of them is friends. That I am with you {direct} is one of them. -->

<!-- speaker: Lewyn -->
多くの若者が､おまえのもとに集うのも
父の優しさゆえと､感謝するのだ
<!-- lit: That many young people gather about you {direct} too, because of your father's kindness, give thanks. -->
**Seliph:** {pause 16}はい､父は多くの人から愛され､
信頼されました
私も､そうありたいと願っています{wait_press}
<!-- lit: [POL] Yes, my father was loved by many people, and was trusted. I too wish to be so. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ならばよし
では､次なる目的はレンスターだな
‖

シグルドの親友だったキュアンの子が､
レンスターで兵を挙げたが苦戦している
彼らを救わねばならない‖
<!-- lit: Then, good. Well then, the next objective is Leinster, isn't it.
‖ Quan's child, who was Sigurd's close friend, has raised troops in Leinster, but is struggling hard. We must save them. -->

<!-- speaker: Lewyn -->
イザークの守りは
この国の者たちにまかせて
すぐに出発だ‖

シャナン王子とは途中で合流すればいい
<!-- lit: As for Isaach's defense, leave it to the people of this country, and depart immediately.
‖ With Prince Shannan, it will do to join up on the way. -->
**Seliph:** {pause 16}はい！
{wait_press}
<!-- lit: Yes! -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Arthur-Seliph
<!-- trigger: Talk: Arthur ↔ Seliph -->

#### `ArthurAmid_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arthur
@right Seliph
**Arthur:** {font_0}セリス様､初めまして
<!-- lit: [POL] Seliph-sama, nice to meet you. -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: You {familiar}…? -->
{wait_press}
**Arthur:** {scroll_all}
私は{child_name Arthur}､
シレジアから来ました
<!-- lit: [POL] I am [Arthur/Amid]. I came from Silesse. -->
**Seliph:** {pause 16}{font_0}きみが{child_name Arthur}か！？
みんなを助けてくれたんだってね
ありがとう{wait_press}
<!-- lit: You {familiar} are [Arthur/Amid]!? They say [SAY] you helped everyone, right? Thank you. -->
**Arthur:** {scroll_all}
{font_0}いいえ､どういたしまして
<!-- lit: [POL] No, you're welcome. -->
**Seliph:** {pause 16}{font_0}きみは魔法が使えるのか
すごいな
<!-- lit: You {familiar} can use magic? Amazing. -->
{wait_press}
**Arthur:** {scroll_all}
母が魔法戦士でしたから･･･
でも､私なんてまだまだです
<!-- lit: [POL] Because my mother was a mage warrior… But as for someone like me, still far from it. -->
**Seliph:** {pause 16}{font_0}それは私たちも同じだ
<!-- lit: That is the same for us too. -->
‖‖

でも､みんなで力を合わせれば
世の中を変えられるかも知れない
そう思って私たちは立ち上がったんだ‖
<!-- lit: But if everyone joins their strength together, we might be able to change the world. Thinking so, we stood up. -->

**Arthur:** {font_0}そうですね･･･私もおよばずながら､
お力になりましょう
セリス様､よろしくお願いします{wait_press}
<!-- lit: [POL] That's right… I too, though I fall short, will become your strength [HON]. Seliph-sama, please treat me kindly [HON]. -->

### Talk Dalvin-Creidne
<!-- trigger: Talk: Dalvin → Creidne -->

#### `DalvinCreidneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dalvin
@right Creidne
**Dalvin:** {font_0}ラドネイ､大丈夫か？
<!-- lit: Creidne, are you all right? -->
**Creidne:** {pause 16}{font_0}ええ､なんとかね･･･
<!-- lit: Yes, somehow or other… -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: Don't overdo it too much. Because you {direct} are reckless. -->
**Creidne:** {pause 16}{font_0}わかっているわよ
もう子供じゃないんだから
<!-- lit: I know. {feminine} Because I'm not a child any more. -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}だけど不思議だよな
俺にはヨハンやヨハルヴァの
気がしれないよ\
<!-- lit: But it's strange, isn't it. To me, the mind of Iuchar and Iucharba, I can't understand. -->
**Creidne:** {pause 16}{font_0}あたしは迷惑してるの
男なんて大きらい！
ムシズがはしるわ{wait_press}
<!-- lit: [CAS] I'm bothered by it. {feminine} Men, I utterly hate them! Bile runs through me {idiom: revulsion}. -->
**Dalvin:** {scroll_all}
{font_0}おまえの男ぎらいは
帝国兵が原因なんだろう
でもあんなヤツらばか⅛りが男じゃないぜ\
<!-- lit: Your {direct} hatred of men is caused by the imperial soldiers, isn't it? But it's not that only such fellows {contempt} are men, you know. -->
**Creidne:** {pause 16}{font_0}うん､それはわかってる
でも今はまだダメね･･･
そばにいるだけで､きもちが悪くなるの{wait_press}
<!-- lit: [CAS] Yeah, I know that. But right now it's still no good… Just by being nearby, I start to feel sick. -->
**Dalvin:** {scroll_all}
男なら誰でもか？
<!-- lit: If it's a man, anyone at all? -->
**Creidne:** {pause 16}{font_0}もちろんセリス様やロドルバンは別よ
<!-- lit: Of course Seliph-sama and Dalvin are a separate matter. -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ふっ､そしてシャナン様か
<!-- lit: [wry] And Shannan-sama, then? -->
**Creidne:** {pause 16}{font_0}ロ､ロドルバン！！
<!-- lit: D-Dalvin!! -->
{wait_press}

### Talk Deimne-Muirne
<!-- trigger: Talk: Deimne → Muirne -->

#### `DeimneMuirneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deimne
@right Muirne
<!-- direction: Deimne on the left, Muirne on the right. -->
**Deimne:** {font_0}マナ！？
おまえまで戦いに加わっているのか？
<!-- lit: Mana!? Even you {direct}, joining the fighting? -->
**Muirne:** {pause 16}{font_0}そうよ､ディムナ兄さん
だってセリス様が心配だもの
<!-- lit: That's right, elder brother {-san} Deimne. Because I'm worried about Seliph-sama, you see. {feminine} -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}ふーん､やっぱりな･･･
<!-- lit: [CAS] Hmm, as I thought… -->
**Muirne:** {pause 16}{font_0}な､なによ･･･
<!-- lit: W-what do you mean… -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}うん･･･
まあ､いいさ､でも深入りはするな
<!-- lit: Yeah… Well, it's fine, but don't get in too deep. -->
‖

セリス様はグランベル王家の血を引く
高貴な方なんだ
<!-- lit: Seliph-sama is a noble person [HON] of the Grannvale royal house's blood. -->
‖

本当なら俺達のような平民は
近づくことさえできない
泣くことになるのはおまえだぞ\
<!-- lit: Properly, commoners like us can't even go near him. The one who will end up crying is you {direct}. -->
**Muirne:** {pause 16}{font_0}そんな･･･
兄さんは誤解しているわ
<!-- lit: Such a thing… Elder brother {-san}, you are misunderstanding. {feminine} -->
‖‖

わたしはただ､
セリス様を守ってあげたいだけなのに
<!-- lit: I just only want to protect Seliph-sama, and yet… -->
‖

**Deimne:** {font_0}そうか･･･それならいいんだ
ごめんよマナ､
俺はおまえが心配だから･･･\
<!-- lit: I see… if that's so, it's fine. Sorry, Mana, it's because I'm worried about you {direct}… -->
**Muirne:** {pause 16}{font_0}うん､わかってる･･･
ありがとう､ディムナ兄さん･･･
<!-- lit: [CAS] Yeah, I know… Thank you, elder brother {-san} Deimne… -->
{wait_press}

### Talk Fee-Seliph
<!-- trigger: Talk: Fee → Seliph -->

#### `FeeSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Seliph
**Fee:** {font_0}セリス様ですか！
<!-- lit: [POL] Are you Seliph-sama! -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: Yeah, that's right, but you {familiar}? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}シレジアから来ました
{font_0}わたし､{child_name Fee}っていいます
<!-- lit: [POL] I came from Silesse. I am called [Fee/Hermina]. -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なの？
<!-- lit: Silesse? You {familiar}, are you an Air Knight? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}ううん､まだ騎士じゃないけど･･･
でも､お母さまは天馬騎士だった
<!-- lit: No, I'm not a knight yet, but… But Mother {-sama} was an Air Knight. -->
‖

前の戦争では､
シグルド様と共に戦ったのですよ
<!-- lit: [POL] In the previous war, she fought together with Sigurd-sama, you know. -->
**Seliph:** {pause 16}{font_0}そうか･･･
父上にかわって礼を言います
でも､きみはどうして？{wait_press}
<!-- lit: I see… [POL] On behalf of Father {-ue}, I give thanks. [PLN] But why, you {familiar}? -->
**Fee:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: Actually, with the intention of searching for my elder brother, I came out of the country, but -->
‖

セリス様が
帝国打倒の戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: Hearing that Seliph-sama began [HON] the battle to overthrow the Empire, I, unable to bear it any longer… -->

セリス様､
わたしも解放軍に参加させて下さい
<!-- lit: [POL] Seliph-sama, please let me, too, join the Liberation Army. -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: That's fine, but is elder brother {-san} all right? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: [POL] Yes, if I am in Seliph-sama's Liberation Army, I think I can meet my elder brother too. I have that kind of premonition… -->

### Talk Hermina-Seliph
<!-- trigger: Talk: Hermina → Seliph -->

#### `HerminaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hermina
@right Seliph
**Hermina:** {font_0}セリス様ですか！
<!-- lit: [POL] Are you Seliph-sama! -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: Yeah, that's right, but you {familiar}? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}シレジアから来ました
わたし､フェミナっていいます
<!-- lit: [POL] I came from Silesse. I am called Hermina. -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なのか？
<!-- lit: Silesse? You {familiar}, are you an Air Knight? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､まだ修行中だけど･･･
<!-- lit: Yeah, I'm still in training, though… -->
**Seliph:** {pause 16}{font_0}そうか･･･
でもどうしてイザークに？
<!-- lit: I see… But why to Isaach? -->
{wait_press}
**Hermina:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: Actually, with the intention of searching for my elder brother, I came out of the country, but -->
‖

セリス様が帝国打倒の
戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: Hearing that Seliph-sama began [HON] the battle to overthrow the Empire, I, unable to bear it any longer… -->

セリス様､わたしも解放軍に
参加させて下さい
<!-- lit: [POL] Seliph-sama, please let me, too, join the Liberation Army. -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: That's fine, but is elder brother {-san} all right? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: [POL] Yes, if I am in Seliph-sama's Liberation Army, I think I can meet my elder brother too. I have that kind of premonition… -->

### Talk Julia-Seliph: Isaach Seized
<!-- trigger: Talk: Julia → Seliph; if Isaach is seized; once -->

#### `JuliaSeliphTalkIsaachSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Julia
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: Julia, are you all right? -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: Ah, Seliph-sama… -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
イザークの城で見つけたんだ
<!-- lit: I'll give this to Julia. I found it in a castle of Isaach. -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: This is…? -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}リザイアという光の魔道書なんだって
きみには使えるよね
<!-- lit: It's a light tome called Nosferatu, they say [SAY]. You {familiar} can use it, right? -->
**Julia:** {pause 16}{font_0}はい､光の魔道書なら
<!-- lit: Yes, if it's a light tome. -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}よかった
これならきみを守ってくれるはずだ
<!-- lit: Good. With this, it should protect you {familiar}. -->
**Julia:** {pause 16}{font_0}セリス様･･･
ありがとうございます
<!-- lit: [POL] Seliph-sama… Thank you. -->
{wait_press}

### The Isaach Army Speaks to Iuchar
<!-- trigger: Talk: Tristan, Deimne, Diarmuid or Lester → Isaach axe knight; until Schmidt arrives -->

#### `IsaachArmyTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
{font_0}はぁ､ヨハン様にもまいるよな
女にはからきし弱いのに
オレ達にはめちゃくちゃきびしいんだぜ‖
<!-- lit: [CAS] [sigh] Even with Iuchar-sama, you're worn out, aren't you. Though he's utterly weak against women, he's ridiculously strict with us, you know! -->

@left Iuchar
何か言ったか？
<!-- lit: Did you say something? -->
**Soldier2:** {pause 16}{font_0}い､いえ！
なんでもございませんです！　はい
<!-- lit: [POL] N-no! It is nothing at all! Yes! -->
{wait_press}

### Talk Lester-Lana
<!-- trigger: Talk: Lester → Lana -->

#### `LesterLanaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lester
@right Lana
<!-- direction: Lester on the left, Lana on the right. -->
**Lester:** {font_0}ラナ！？
おまえまで戦いに加わっているのか？
<!-- lit: Lana!? Even you {direct}, joining the fighting? -->
**Lana:** {pause 16}{font_0}ええ､レスター兄様
セリス様が心配だから･･･
<!-- lit: Yes, elder brother {-sama} Lester. Because I'm worried about Seliph-sama… -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか､やっぱりな･･･
‖

でも気を付けてくれよ
おまえにもしもの事でもあれば
母上が悲しまれる\
<!-- lit: I see, as I thought…
‖ But be careful, will you. If even something unexpected should happen to you {direct}, Mother {-ue} would be grieved [HON]. -->
**Lana:** {pause 16}{font_0}ええ､でもね､にいさま
エーディン母さまは言われました
‖‖

私たちは
イザークの人々に恩があるから､
できることはしましょうって‖
<!-- lit: [POL] Yes, but you know, elder brother {-sama}, Mother Edain said [HON]
‖ "We have a debt of gratitude to the people of Isaach, so let's do what we can," she said. -->

**Lester:** {font_0}ああ､この国の人達が
助けてくれなかったら
俺たちは生きてこれなかった‖

･･･それで､母上は？
<!-- lit: Yeah, if the people of this country hadn't helped us, we couldn't have come to live.
‖ …And so, Mother {-ue}? -->
**Lana:** {pause 16}{font_0}ティルナノグの修道院で
働いておられます
<!-- lit: [POL] She is working [HON] at the abbey in Tirnanog. -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか･･･ラナ､母上のためにも
そして､まだ見ぬ父上のためにも
俺たちはがんばろう‖

そしていつの日かきっと
母上のふるさと､ユングヴィに帰るんだ
<!-- lit: I see… Lana, for Mother {-ue}'s sake too, and for the sake of Father {-ue}, whom we have not yet seen, let's do our best.
‖ And one day, surely, we will return to Mother {-ue}'s hometown, Yngvi. -->
**Lana:** {pause 16}{font_0}はい､レスター兄様
<!-- lit: Yes, elder brother {-sama} Lester. -->
{wait_press}

### Talk Lana-Julia
<!-- trigger: Talk: Lana ↔ Julia -->

#### `LanaMuirne_JuliaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lana
@right Julia
<!-- direction: Lana on the left, Julia on the right. -->
**Lana:** {font_0}こんにちは､ユリア
レヴィン様がいなくて
さみしいでしょう？\
<!-- lit: [POL] Hello, Julia. Without Lewyn-sama, you must be lonely, mustn't you? -->
**Julia:** {pause 16}{font_0}あなたは{child_name Lana}ね
いいえ､わたしは大丈夫です
さみしくなんてありません{wait_press}
<!-- lit: You {neutral} are [Lana/Muirne], right? {feminine} [POL] No, I am all right. Lonely or anything, I am not. -->
**Lana:** {scroll_all}
{font_0}セリス様がね､
あなたの事をとても心配されていました
‖

なにか困ったことがあったら
わたしに言ってね
<!-- lit: [POL] Seliph-sama, you know, was very worried [HON] about you {neutral}.
‖ [PLN] If there is anything troubling you, tell me, OK? -->
**Julia:** {pause 16}{font_0}ええ､ありがとう･･･
<!-- lit: Yes, thank you… -->
{wait_press}
**Lana:** {scroll_all}
{font_0}それと､これをあなたに
<!-- lit: And also, this, to you {neutral}. -->
**Julia:** {pause 16}{font_0}これは､リライブの杖ですか
<!-- lit: [POL] Is this a Mend staff? -->
{wait_press}
**Lana:** {scroll_all}
{font_0}ええ､あなたなら使えるでしょう？
<!-- lit: [POL] Yes, if it's you {neutral}, you can use it, can't you? -->
**Julia:** {pause 16}{font_0}わたしにくださるの？
･･･ありがとう､{child_name Lana}‖‖

これでわたしも
みんなの役にたてます
<!-- lit: Are you giving [HON] it to me? …Thank you, [Lana/Muirne].
‖ [POL] With this, I too can be of use to everyone. -->
‖

**Lana:** {font_0}ユリア､わたしたち､
力を合わせてがんばりましょうね
<!-- lit: [POL] Julia, we, let's join our strength and do our best, shall we. -->
{wait_press}

### Talk Julia-Seliph: Sofala Seized
<!-- trigger: Talk: Julia → Seliph; after Sofala is seized, if Isaach is not seized; once -->

#### `JuliaSeliphTalkSofalaSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Julia
<!-- direction: Seliph on the left, Julia on the right. -->
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: Julia, are you all right? -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: Ah, Seliph-sama… -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
ソファラの城で見つけたんだ
<!-- lit: I'll give this to Julia. I found it in the castle of Sofala. -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: This is…? -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}オーラという光の魔道書なんだって､
きみには使えるよね
<!-- lit: It's a light tome called Aura, they say [SAY]; you {familiar} can use it, right? -->
**Julia:** {pause 16}{font_0}オーラ･･･
なぜかなつか⅛しいひびきがします･･･
‖‖

セリス様､
ありがとうございます
<!-- lit: [POL] Aura… for some reason, there is a nostalgic ring to it…
‖ Seliph-sama, thank you. -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Oifey
@right Seliph
**Oifey:** {font_0}セリス様､ご無事でしたか！
<!-- lit: [POL] Seliph-sama, were you safe [HON]! -->
**Seliph:** {pause 16}{font_0}オイフェ､戻ってくれたんだね
各国の様子はどうだった？
{wait_press}
<!-- lit: Oifey, you came back for us, didn't you. How was the state of each country? -->
**Oifey:** {scroll_all}
{font_0}はい､状況はますますひどくなっています
世界中の人々が帝国の圧政にあえぎ
各地で反乱がおきています\
<!-- lit: [POL] Yes, the situation is getting worse and worse. People all over the world gasp under the Empire's oppressive rule, and rebellions are occurring in each region. -->
**Seliph:** {pause 16}{font_0}やはりそうか･･･､
帝国の圧政は
イザークだけではなかったんだね‖‖

オイフェ､彼らを救えないだろうか？
‖
<!-- lit: As I thought, is it so… The Empire's oppressive rule was not only in Isaach, was it.
‖ Oifey, could we not save them? -->

**Oifey:** 残念ですが今の私達には､
帝国と戦えるほどの力はありません
<!-- lit: [POL] It is regrettable, but we as we are now do not have strength enough to fight the Empire. -->
**Seliph:** {pause 16}でも､イザークの解放戦争は
始まってしまった
もう後戻りはできない･･･{wait_press}
<!-- lit: But the war of liberation of Isaach has gone and begun. We can no longer turn back… -->
**Oifey:** {scroll_all}
ええ､
セリス様の所在が明らかになった以上
もう隠れているわけにはゆきません‖

少々無謀な戦いではありますが､
やむをえぬでしょう･･･
<!-- lit: [POL] Yes, since Seliph-sama's whereabouts have become clear, there is no way we can keep hiding any more.
‖ It is a somewhat reckless battle, but it will be unavoidable [ARC], I suppose… -->
**Seliph:** {pause 16}かってに戦いを始めてしまって
すまないと思っている
‖‖

でもイザークの人々は､もうこれ以上
ダナンの圧政にはたえられないんだ
オイフェ､わかってほしい･･･‖
<!-- lit: Having gone and started the battle of my own accord, I think I'm in the wrong.
‖ But the people of Isaach can no longer, beyond this, endure Danann's oppressive rule. Oifey, I want you to understand… -->

**Oifey:** ええ､セリス様
このうえは一刻も早く
王都のリボーまで攻め上りましょう‖

グズグズしていては
帝国の援軍が来るかも知れません！
{wait_press}
<!-- lit: [POL] Yes, Seliph-sama. Since it has come to this, let us attack up as quickly as possible, as far as Ribaut, the royal capital.
‖ If we dawdle, the Empire's reinforcements may come! -->

### Talk Scathach-Larcei
<!-- trigger: Talk: Scathach → Larcei -->

#### `ScathachLarceiTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Scathach
@right Larcei
**Scathach:** {font_0}ラクチェ､大丈夫か？
<!-- lit: Larcei, are you all right? -->
**Larcei:** {pause 16}{font_0}うん､なんとかね･･･
{wait_press}
<!-- lit: Yeah, somehow or other… -->
**Scathach:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: Don't overdo it too much. Because you {direct} are reckless, you know. -->
**Larcei:** {pause 16}{font_0}わかっているわ
もう子供じゃないんだから
{wait_press}
<!-- lit: I know. {feminine} Since I'm not a child any more. -->
**Scathach:** {scroll_all}
{font_0}シャナン王子はな､
おまえの気の強さは
母親にそっくりだと言っておられたぞ\
<!-- lit: Prince Shannan, you know, has said [HON] that your {direct} strength of spirit is the spitting image of your mother's. -->
**Larcei:** {pause 16}{font_0}アイラ母様の事ね･･･
でも私はぜんぜんおぼえていない
スカサハは？{wait_press}
<!-- lit: You mean Mother Ayra, don't you… {feminine} But I don't remember her at all. What about you, Scathach? -->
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
<!-- lit: I don't remember either, you know.
‖ Because you {direct} and I are twins, and we hadn't even turned two yet.
‖ Taken by Oifey-san, we fled to Isaach, but Mom {-san} in the end didn't come back.
‖ As I thought, did she die in the Battle of Belhalla, I wonder… -->
**Larcei:** {pause 16}{font_0}スカサハ！
それは言わない約束でしょう！
母様は生きているわ！！‖‖

そんな事は二度と言わないで！
‖
<!-- lit: Scathach! That was a promise not to say it, wasn't it! Mother {-sama} is alive!! {feminine}
‖ Never say such a thing again! -->

**Scathach:** {font_0}･･･すまんラクチェ･･･
そうだった･･･ごめん
{wait_press}
<!-- lit: …Sorry, Larcei… That's right… I'm sorry. -->

### Talk Seliph-Lana
<!-- trigger: Talk: Seliph ↔ Lana -->

#### `Seliph_LanaMuirneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Lana
**Seliph:** {child_name Lana}{font_0}､こんなところにいては
危険だよ
<!-- lit: [Lana/Muirne], being in a place like this is dangerous. -->
**Lana:** {pause 16}{font_0}あっ､はい､わたしは大丈夫です
{wait_press}
<!-- lit: [POL] Ah, yes, I am all right. -->
**Seliph:** {scroll_all}
{font_0}でも､気を付けて
{child_name Lana}はねらわれやすいから
前に出てはだめだ\
<!-- lit: But, be careful. Because [Lana/Muirne] is easy to target, you mustn't go out to the front. -->
**Lana:** {pause 16}{font_0}でも･･･
{wait_press}
<!-- lit: But… -->
**Seliph:** {scroll_all}
{child_name Lana}{font_0}･･･きみの事が心配なんだ
<!-- lit: [Lana/Muirne]… I'm worried about you {familiar}. -->
**Lana:** {pause 16}{font_0}･･･はい､セリス様･･･
{wait_press}
<!-- lit: …Yes, Seliph-sama… -->

### The Sofala Army Speaks
<!-- trigger: Talk: anyone → Sofala fighter -->

#### `SofalaArmyTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Soldier2
{right}{open_box}{load_slot_portrait}\
**Soldier2:** {font_0}ヨハルヴァ様も､もの好きだよな
あんな気の強い女のどこがいいのかねぇ
‖

オレだったらもっとこう･･･
な､なにを言わせるんだ！
<!-- lit: [CAS] Iucharba-sama too has odd tastes, doesn't he. What's good about such a strong-willed woman, I wonder.
‖ If it were me, it'd be more, like… W-what are you making me say! -->
<!-- speaker: Right Soldier -->
{right}{pause 16}{font_0}･･････
{wait_press}
<!-- lit: … -->

## Events

### Deimne Visits Isaach
<!-- trigger: Enters castle: Deimne at Isaach -->

#### `DeimneIsaachVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Karen -->
{font_0}あれ？　あなたディムナ？
{pause 25}そうよ､ディムナでしょ！
<!-- lit: Huh? You {neutral}, Deimne? That's right, you're Deimne, aren't you! -->
‖

@left Deimne
<!-- direction: Deimne enters on left. -->
{font_0}え？　カレン？　カレンじゃないか！
久しぶりだね
<!-- lit: Eh? Karen? Isn't it Karen! It's been a long time, hasn't it. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ほんっと～っに久しぶりね！
あなたとマナがこの街を出ていってから
何年たつか⅛しら･･･‖‖
<!-- lit: It's really, truly been a long time! {feminine} Since you {neutral} and Mana left this town, how many years have passed, I wonder… -->

<!-- speaker: Karen -->
でもよかったわ､元気そうで
<!-- lit: But I'm glad, you look well. {feminine} -->
‖

**Deimne:** {font_0}うん､セリス様が帝国の支配から
世界を解放するために立ち上がられて
それでぼくも参加させてもらってるんだ‖
<!-- lit: [CAS] Yeah, Seliph-sama rose up [HON] to liberate the world from the Empire's rule, and so I'm being allowed to take part too. -->

まだ､あまりお役にたてないけどね
<!-- lit: I can't be of much use [HON] yet, though. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフ､かっこいいわね
小さな頃は毎日のように
私に泣かされてたのに･･･{wait_press}
<!-- lit: [CAS] [amused] How cool of you. {feminine} Even though when we were little, almost every day you were made to cry by me… -->
**Deimne:** {scroll_all}
{font_0}ははは､それは言わない約束だろ
でも､もっともっと強くならなくちゃって
思ってるよ‖
<!-- lit: [CAS] Hahaha, we promised not to say that, didn't we. But I'm thinking I have to become stronger and stronger. -->

カレンや､世界のみんなが
平和で暮らせるようになるためにね
<!-- lit: So that Karen and everyone in the world can come to live in peace. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}そう･･･､{pause 25}がんばってね･･･
<!-- lit: I see…, do your best… -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}どうしたの？　うつむいちゃって
<!-- lit: [CAS] What's wrong? Looking down like that. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ううん､なんでもない･･･
これを持っていって､きっと役にたつわ
<!-- lit: No, it's nothing… Take this with you, it will surely be useful. {feminine} -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}これは？
<!-- lit: What is this? -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}かあさんの形見のネックレスよ
これをつけると力がわいてくるの
<!-- lit: It's a necklace, Mom {-san}'s memento of the dead. When you put this on, strength wells up. {feminine} -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}えっ､そんなものもらえないよ！
<!-- lit: Eh? I can't accept something like that! -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}いいえっ､あなたが持ってた方が
母さんも喜ぶわ､このネックレスの力を
発揮する時が来たって‖‖
<!-- lit: [CAS] No, if you {neutral} are the one holding it, Mom {-san} will be happy too, saying the time to demonstrate this necklace's power has come. {feminine} -->

<!-- speaker: Karen -->
･･･ね､そうして
<!-- lit: …Please, do that. -->
‖

**Deimne:** {font_0}･･･ありがとう､もらっておくよ
でも､この戦争が終わったら
きっと返しにくるからね\
<!-- lit: …Thank you, I'll accept it for now. But when this war is over, I'll surely come back to return it, okay. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフッ､ディムナらしいわね･･･
<!-- lit: [amused] That's just like Deimne… {feminine} -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}じゃあ､みんなが待ってるからもう行くよ
カレンっ､元気でね！
<!-- lit: [CAS] Well then, everyone's waiting so I'm going now. Karen, stay well! -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ディムナも元気で！
<!-- lit: Deimne too, stay well! -->
‖‖

{left}{close_box}{unload_portrait}
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 24}{font_0}ディムナ･････
<!-- lit: Deimne… -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1
<!-- trigger: Visit: village 1; or village 2 by anyone but Seliph -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: King Danann has three children, you see. {old-man speech} The eldest son Brian is in Grannvale, but the younger two remain in this country.
‖ Iuchar is the lord of Isaach, and Iucharba is the lord of Sofala, but
‖ amusingly enough, both of them have fallen for [Larcei/Creidne] of the Liberation Army, you see, and do nothing but bicker with each other.
‖ Well, neither of them is a villain to the bone, so it might even be possible to make them allies… -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}おおっ､あんたたちは解放軍！？
ついに立ち上がってくれたのか！
‖

やったぜ！
これでようやく､
帝国の奴らを追い出せるん⅛だな！{wait_press}
<!-- lit: Oh! You {blunt; plural} are the Liberation Army!? You've finally risen up for us!
‖ Yes! With this, at last, we can drive out those {contempt} of the Empire, won't we! -->

### Village 2: Seliph
<!-- trigger: Visit: village 2 by Seliph -->

#### `Village2Seliph`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: [POL] Oh! You {neutral} are Seliph-sama! Thank you for saving [HON] us.
‖ It is hardly much of a thank-you, but please take my granddaughter as your bride. {old-man speech}
‖ She is a grandchild I raised with great care, so she has grown up good-natured. Come to think of it, when this child was little… -->
@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}おじいちゃん！
やめてよ､もう､はずか⅛しいじゃない！
<!-- lit: Grandpa! Stop it already, it's embarrassing, isn't it! -->
‖‖

{left}{close_box}{unload_portrait}{pause 24}\
@left Seliph
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** ･･･ごめんなさいセリス様､
みっともない所を見せてしまって･･･
でもセリス様さえ良かったら私･･‖
<!-- lit: [POL] …I'm sorry, Seliph-sama, for showing you an unseemly side… But if only it's alright with Seliph-sama, I… -->

**Seliph:** {font_0}や､やめてください･･･､
ぼ､ぼくはまだそんな･････
<!-- lit: [POL] St-stop, please…, I-I'm not yet at that kind of… -->
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {pause 16}{font_0}あはは､セリス様
冗談ですよ､じょ･う･だ･ん！
ふふ､あかくなっちゃって､かわいい♥{wait_press}
<!-- lit: [POL] Ahaha, Seliph-sama, it's a joke, a j-o-k-e! [CAS] [amused] Turning red, how cute♥ -->
**Seliph:** {scroll_all}
････
<!-- lit: … -->
{right}{pause 16}{close_box}{unload_portrait}{pause 16}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}わしは本気じゃよ
<!-- lit: I'm serious, you know. {old-man speech} -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}うーん､困ったなぁ･･･
<!-- lit: Hmm, what a predicament… -->
{wait_press}

### Village 3
<!-- trigger: Visit: village 3, 4 or 5 -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
私たちイザークの者は､
セリス様をおしたいしているのです
‖

セリス様のお父上は
シャナン王子を助けてくださった
そのご恩は､決して忘れはしません！{wait_press}
<!-- lit: [POL] We people of Isaach look up to [HON] Seliph-sama.
‖ Seliph-sama's Father {-ue} [HON] saved [HON] Prince Shannan. That debt of kindness [HON], we will never forget! -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}シャナン王子は俺達の希望なのさ
王子の手に神剣バルムンクが
戻りさえすれば､‖

帝国の奴らなんて恐れることはない
この国から､
一人残らず追い出してやるさ！{wait_press}
<!-- lit: Prince Shannan is our hope, you know. If only the divine sword Balmung returns to the prince's hand,
‖ there is nothing to fear from the likes of those {contempt} of the Empire. From this country, we'll drive out every last one! -->

#### `Village5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: [POL] In other countries, it seems child hunts are being carried out [SAY]…
‖ Isaach has been liberated thanks to you {neutral; plural}, but the world is still in darkness…
‖ People suffering under the Empire's oppressive rule are waiting for Seliph-sama's help.
‖ Please, even a day sooner, return [HON] to Grannvale! -->
{wait_press}

### Village (Skill Ring)
<!-- trigger: Visit: the skill ring village -->

#### `VillageSkillRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: [POL] Seliph-sama of the Liberation Army is the legitimate rightful successor of Grannvale, isn't he.
‖ If so, you will help [HON] us too, won't you!
‖ In thanks, I will present [HON] this Skill Ring. Please, do your best! -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Danann
<!-- trigger: Combat: Danann vs anyone -->

#### `DanannBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDanann
{font_0}おのれ､反乱軍どもめ！
グランベル帝国を
あまく見るな！{wait_press}
<!-- lit: [RUD] Curse you, rebel army wretches! Do not underestimate the Grannvale Empire! -->

### Battle Harold
<!-- trigger: Combat: anyone vs Harold; once -->

#### `HaroldBattleQoute`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHarold
{font_0}くっ･･･
たかが反乱軍ごとき！
<!-- lit: [gritted]… The mere likes of a rebel army! -->
{wait_press}

### Battle Iuchar
<!-- trigger: Combat: Iuchar vs anyone -->

#### `IucharBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iuchar
{font_0}ふふふ･･･
私に勝てる者などいない
<!-- lit: [smug]… There is no one who can defeat me. -->
‖

私の手にかかって死ねる事を
喜ぶがいい
<!-- lit: You should rejoice in being able to die at my hand. -->
{wait_press}

### Battle Iucharba
<!-- trigger: Combat: Iucharba vs anyone -->

#### `IucharbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iucharba
俺様の城はわたさねえぞ！
反乱軍どもめ､
ぶちのめしてやる！{wait_press}
<!-- lit: [RUD] My {boastful} castle, I won't hand over! You rebel army wretches, I'll thrash you! -->

### Battle Iuchar-Danann
<!-- trigger: Combat: Iuchar vs Danann -->

#### `IucharDanannBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Danann
@right Iuchar
**Danann:** {font_0}くっ､ヨハン･･･
つまらぬ女にだまされおって！
<!-- lit: [ARC] [gritted] Iuchar… To be deceived by a worthless woman! -->
**Iuchar:** {pause 16}{font_0}ふっ･･･私は愛に生きると誓ったのだ
許せよ､父上･･･
<!-- lit: [wry]… I vowed to live for love. Forgive me, Father {-ue}… -->
{wait_press}
**Danann:** {scroll_all}
{font_0}ば､ばかめ･･･
<!-- lit: [RUD] F-fool… -->
{wait_press}

### Battle Iucharba-Danann
<!-- trigger: Combat: Iucharba vs Danann -->

#### `IucharbaDanannBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Danann
@right Iucharba
**Danann:** {font_0}きさまはヨハルヴァか！
親にたてつくとは
いったいどういうつもりだ！！\
<!-- lit: You {contempt} are Iucharba?! To defy your parent, what on earth do you intend!! -->
**Iucharba:** {pause 16}{font_0}すまねぇな
だが俺はもう悪事に手をかすのは
まっぴらなんだよ‖‖
<!-- lit: [CAS] Sorry about that. But I want no more of lending a hand to evil deeds. -->

親父､悪く思うなよ
<!-- lit: Old man, don't think ill of me. -->
‖

**Danann:** {font_0}く､くそ･･･ヨハルヴァ！
<!-- lit: [RUD] D-damn it… Iucharba! -->
{wait_press}

### Battle Iuchar-Iucharba
<!-- trigger: Combat: Iuchar vs Iucharba -->

#### `IucharIucharbaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Iuchar
@right Iucharba
**Iuchar:** {font_0}ふっ､ヨハルヴァか､
おろかな弟をもって私は悲しいぞ
<!-- lit: [wry] Iucharba, is it? Having a foolish younger brother, I am sad. -->
**Iucharba:** {pause 16}{font_0}バカなのは貴様の方だが､まあいいや､
いつかこんな日がくると思っていたぜ！
今日こそ決着をつけてやろう！{wait_press}
<!-- lit: The one who's the idiot is you {contempt}, but oh well, I thought a day like this would come someday! Today of all days, I'll settle this! -->
**Iuchar:** {scroll_all}
{font_0}おお､望むところだ！
<!-- lit: Oh, that is just what I wish! -->
{wait_press}

### Battle Larcei-Iucharba
<!-- trigger: Combat: Larcei (or Creidne) vs Iucharba; once -->

#### `LarceiCreidne_IucharbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iucharba
<!-- direction: Iucharba on the right. -->
{font_0}ま､待てよ{child_name Larcei}
俺はおまえとは
戦いたくないんだ！{wait_press}
<!-- lit: W-wait, [Larcei/Creidne], I don't want to fight with you {direct}! -->

### Battle Larcei-Iuchar
<!-- trigger: Combat: Larcei vs Iuchar -->

#### `LarceiCreidne_IucharBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iuchar
<!-- direction: Iuchar on the right. -->
{font_0}ま､待ってくれ､{child_name Larcei}！
私はお前とは戦いたくない！
<!-- lit: W-wait, [Larcei/Creidne]! I do not want to fight with you {direct}! -->
{wait_press}

### Battle Seliph-Danann
<!-- trigger: Combat: Seliph vs Danann -->

#### `SeliphDanannBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Danann
@right Seliph
**Danann:** {font_0}き､きさまがシグルドのこせがれか！
く､くそ！　わが父上のうらみ､
思い知らせてくれる！！\
<!-- lit: [RUD] Y-you {contempt} are Sigurd's brat?! D-damn it! [PLN] My Father {-ue}'s grudge, I will make you feel it!! -->
**Seliph:** {pause 16}{font_0}ダナン王･･･あなたの支配によって
多くの人々が苦しみ､死んでいった
今こそ､その報いを受けるときだ{wait_press}
<!-- lit: King Danann… through your {neutral} rule, many people suffered and died. Now is the very time to receive that retribution. -->

### Battle Schmidt
<!-- trigger: Combat: Schmidt vs anyone -->

#### `SchmidtBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueSchmidt
{font_0}ダナン様のご命令だ
貴様らをこれ以上､
行かせはせんぞ！{wait_press}
<!-- lit: It is Danann-sama's command [HON]. I will not [ARC] let you {contempt} lot go any further than this! -->

## Deaths
<!-- trigger: Defeated -->

### Death Danann
<!-- trigger: Defeated: Danann -->

#### `DeathQuote/Gen2EnemyNPC/Danann`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDanann
{font_0}ぐふ･･･
アルヴィス陛下･･･
<!-- lit: [groan]… Your Majesty Arvis… -->
{pause 200}\

### Death Harold
<!-- trigger: Defeated: Harold -->

#### `DeathQuote/Gen2EnemyNPC/Harold`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHarold
{font_0}ぐわ･･･なぜだ･･････
こんな寄せ集めの兵に
敗れるのか･･･！？{pause 200}\
<!-- lit: [groan]… Why… To such a motley bunch of soldiers, am I defeated…!? -->

### Death Iuchar
<!-- trigger: Defeated: Iuchar -->

#### `DeathQuote/Gen2EnemyNPC/Iuchar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Iuchar
{font_0}ああ､反乱軍ごときに
敗れるとは･･･{child_name Larcei}､
わが愛は､永遠なり･･･{pause 200}\
<!-- lit: Ah, to be defeated by the likes of a rebel army… [Larcei/Creidne], my love is [ARC] eternal… -->

### Death Iucharba
<!-- trigger: Defeated: Iucharba -->

#### `DeathQuote/Gen2EnemyNPC/Iucharba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Iucharba
{font_0}うう･･･{child_name Larcei}･･･
すまねぇ･･･
<!-- lit: [CAS] [groan]… [Larcei/Creidne]… Sorry… -->
{pause 200}\

### Death Schmidt
<!-- trigger: Defeated: Schmidt -->

#### `DeathQuote/Gen2EnemyNPC/Schmidt`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueSchmidt
{font_0}ダナン様･･･お許しを！
<!-- lit: Danann-sama… your forgiveness [HON]! -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `CreidneIucharbaAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Iucharba
{set_text dialogueChapter06Piece_CreidneBrotherAdjacent1}{set_text dialogueChapter06Piece_CreidneIucharbaAdjacent}{set_text dialogueChapter06Piece_CreidneBrotherAdjacent3}

#### `CreidneIucharAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Iuchar
{set_text dialogueChapter06Piece_CreidneBrotherAdjacent1}{set_text dialogueChapter06Piece_CreidneIucharAdjacent}{set_text dialogueChapter06Piece_CreidneBrotherAdjacent3}
