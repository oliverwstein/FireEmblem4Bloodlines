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
<!-- lit: The fierce battle at the royal capital Belhalla drove most of the powerful lords to their deaths, and Lord Arvis came to hold the full power of the kingdom just as he himself had planned. -->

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
<!-- lit: He destroyed the two hostile kingdoms, Silesse and Leinster, and unified the continent, and by the overwhelming support of the people became the first emperor of the Grannvale Empire. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}そしてバーハラの戦いから
十七年の時が流れた｡‖
<!-- lit: And seventeen years passed since the battle of Belhalla. -->

<!-- direction: Belhalla is marked again, and the aged Arvis's portrait fades in. -->
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}{pause 20}{wm_load_portrait WM_PortraitSlot5, PortraitDialogueOldArvis}{wm_fade_in_portrait WM_PortraitSlot5, [100, 56]}{font_0}かつてはアルヴィス皇帝を
熱狂して迎えた人々も､{wait_press}{clear_wmm WMM_Slot0}{scroll}

今ではその圧政にあえぎ苦しみ､
‖

また､帝国の支配下にある
地方の国々では､‖

人々はまるで奴隷のような生活を
強いられていた｡{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: The people who once welcomed Emperor Arvis with fervor now gasp and suffer under his tyranny, and in the regions under imperial rule they were being made to live like slaves. -->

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
<!-- lit: Danann, king of Isaach, took after his father Duke Lombard and was a cruel man. -->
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
<!-- lit: He dropped the people of Isaach to the status of slaves, and while he himself wallowed in pleasure in the palace at Ribaut, he put his second son Iuchar in Isaach Castle, his third son Iucharba in Sofala Castle, and his trusted aide General Harold in the frontier Ganeishire Castle, and oppressed the inhabitants harshly. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}だが､イザークの民には希望があった｡
‖
<!-- lit: But the people of Isaach had a hope. -->

<!-- direction: Tirnanog is marked and Shannan's portrait fades in. -->
{wmm [92, 12], WMM_Slot0, WMM_Tirnanog}{pause 10}{wm_load_portrait WM_PortraitSlot1, PortraitShannan}{wm_fade_in_portrait WM_PortraitSlot1, [48, 8]}北方の隠れ里｢ティルナノグ｣に
シャナン王子の解放軍が結成され､{wait_press}{clear_wmm WMM_Slot0}{scroll}

日に日に力をつけてきた｡
<!-- lit: In the hidden village of the north, "Tirnanog", Prince Shannan's Liberation Army had been formed, and was growing stronger day by day. -->
{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: No marker or portrait is on screen. -->
{font_0}そして､彼ら若き戦士たちの中に
イザークの人々が光の公子とよび､‖

また､グランベルの皇子と敬う
一人の少年の姿があった｡‖
<!-- lit: And among those young warriors was a boy whom the people of Isaach called the Prince of Light, and also revered as a prince of Grannvale. -->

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
<!-- lit: Harold, how is the search for the rebel army going? How long do you mean to leave them at large? Prince Shannan's rebel army grows bigger year by year and gets in our way at every turn. On top of that, they say even the child of the traitor Sigurd is being sheltered among them, don't they? Like this I have no standing as King of Isaach. What am I to say to apologize to His Majesty the Emperor! -->
**Harold:** {pause 16}ははっ､申し訳ございません､ダナン様
しか⅛し､ご安心下さい
‖‖

反乱軍のアジトはすでに突きとめ
討伐隊も出撃させております
‖

奴らは､もはやふくろのネズミ
一人残らず討ち取ってごらんにいれます
‖
<!-- lit: Hah, I am very sorry, Lord Danann. But please be reassured. We have already found the rebel army's hideout and have sent out a punitive force. They are now rats in a sack. I will have every last one of them killed and show you. -->

**Danann:** うむっ､そうか･･･
しか⅛し言っておくが､油断するな
‖

ガキどもは良いが､
問題はオイフェとシャナンだ
‖

あの二人だけは､
侮ると手ひどい目にあうぞ
<!-- lit: Hm, is that so... But I'll tell you, don't let your guard down. The kids are fine, but the problem is Oifey and Shannan. Those two alone: if you slight them you'll be dealt with harshly. -->
**Harold:** {pause 16}はっ､承知しております
しか⅛し密かに調べたところ､
‖‖

オイフェもシャナンも､
ティルナノグのアジトにはおりません
どうやら外出している様です‖
<!-- lit: Yes, understood. But on a secret inquiry, neither Oifey nor Shannan is at the Tirnanog hideout. It seems they have gone out. -->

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
<!-- lit: What? Is that true? Then don't dawdle. Issue the order to attack at once! The people of Isaach call them the Liberation Army and treat them as heroes. As an example, I will have no mercy. Kill them! Kill them all! I will go back to Ribaut, but I'll be waiting for good news. -->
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
<!-- lit: Lord Seliph, it's terrible! It seems our hidden hideout has become known to the enemy. The news is that a punitive force has come out of Ganeishire!! -->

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
<!-- lit: Why are you flustering, Scathach? We knew this hideout would be found sooner or later. If they come to us, that saves the trouble, doesn't it? Let's meet them and, while we're at it, advance as far as Ganeishire. -->
**Scathach:** {pause 16}{child_name Larcei}､バカを言うな
‖‖

シャナン王子は
イード神殿に行かれたままだし､
オイフェさんたちもまだ帰ってこない‖

おれ達だけで
どうして戦えると言うんだ
‖
<!-- lit: Larcei, don't talk nonsense. Prince Shannan is still away at the Aed Shrine, and Oifey and the others haven't come back yet. How can you say we could fight with just us? -->

**Larcei:** あら､{child_name Scathach}は恐いの
わたしは平気よ
それにチャンスじゃない‖

王子はわたしたちを子供扱いして､
なかなか実戦に加えてくれなかったけど
もう十分に修行は積んだわ\
<!-- lit: Oh, is Scathach afraid? I'm not. And besides, it's a chance, isn't it? The prince treated us as children and wouldn't let us into real fighting for ages, but we've done enough training by now. -->
**Scathach:** {pause 16}だけど{child_name Larcei}･･･
{wait_press}
<!-- lit: But, Larcei... -->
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
<!-- lit: I... I don't want to run away any more. They're beasts! A lot of my friends were killed too. The imperial soldiers chased the fleeing girls and, one after another... If Prince Shannan hadn't come to help at that time, I'd have died too. Those girls' sorrow... I... will not forget it! -->
**Scathach:** {pause 16}{child_name Larcei}･･･
おまえが悔しいのはわかるさ･･･
だけどな･･･‖‖
<!-- lit: Larcei... I understand how mortified you are... But, you know... -->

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
<!-- lit: Scathach is worried about me. Probably Shannan told him off sharply. If not, he'd be the first one to have rushed out. Scathach too is itching to fight, you know. -->

<!-- direction: Larcei on the left. -->
**Larcei:** あ､･･･それは･･･そうでした･･･
確かに､セリス様まで
巻き込むわけには･･･\
<!-- lit: Oh... that's... true, it was so... Indeed, I can't get even Lord Seliph caught up in it... -->
**Seliph:** {pause 16}あれ､{child_name Larcei}まで､そんなことを？
私だってもう子供じゃない
きみたちと一緒に戦えるさ‖‖

それにこのティルナノグは
大事なふるさとだし､
‖

世話になった人達をおいて
逃げるわけにはいかないよ
‖
<!-- lit: Oh, even you, Larcei, saying that? I'm no longer a child either. I can fight alongside you. And besides, this Tirnanog is my dear home, and I can't run away and leave the people who have looked after me. -->

{left}{close_box}{unload_portrait}
@left Scathach
<!-- direction: Scathach on the left. -->
しか⅛し､それでは･･･
<!-- lit: But, then... -->
**Seliph:** {pause 16}グズグズしていては間に合わない
{child_name Lana}､街の人たちをたのむよ
私たちは西のくぼちで敵をむかえ討つ{wait_press}{left}{scroll_all}
<!-- lit: If we dawdle we won't be in time. Lana, I'm counting on you to look after the townspeople. We'll meet the enemy in the hollow to the west. -->

{close_box}{unload_portrait}
@left Lana
<!-- direction: Lana appears on the left. -->
セリス様､わたしもまいります！
<!-- lit: Lord Seliph, I will come too! -->
**Seliph:** {pause 16}だめだ､
きみはシスターだし､戦いには向かない
{wait_press}
<!-- lit: No. You are a sister, and not suited to fighting. -->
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
<!-- lit: Even a sister can fight! My feelings are the same as Larcei's. The cruelty of the imperial soldiers gets worse day by day. Especially women and children can't go on living any more. But I don't want to perish like this. I have my own way of fighting! -->
**Seliph:** {pause 16}そうか･･･すまない､{child_name Lana}
確かに､きみの言うとおりだ
この戦いはみんなの戦いだものね‖‖

わかった､一緒に行こう
結果はわからないけど､
‖

今､私たちでできることを
せいいっぱいやってみよう
‖
<!-- lit: I see... I'm sorry, Lana. You're right. This fight is everyone's fight. All right, let's go together. We don't know the result, but let's do all we can now, as we are. -->

**Lana:** はい､セリス様！
でも･･･ごめんなさい､生意気いって
<!-- lit: Yes, Lord Seliph! But... I'm sorry for being cheeky. -->
**Seliph:** {pause 16}ははは･･･いいさ
じゃ､{child_name Scathach}､{child_name Larcei}､{child_name Lana}､
いこう！{wait_press}
<!-- lit: Ha ha... that's all right. Well then, Scathach, Larcei, Lana, let's go! -->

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
<!-- lit: So this is Ganeishire... It's been thoroughly ransacked... -->

@left OldLewyn
<!-- direction: Lewyn on the left. -->
<!-- speaker: Lewyn -->
セリスか､久しぶりだな
<!-- lit: Seliph? Been a long time. -->
**Seliph:** {pause 16}え？　･･･あっ､レヴィン！！
･･･いや､
･･･シレジアのレヴィン王･･･{wait_press}
<!-- lit: Huh? ...Ah, Lewyn!! ...No, ...King Lewyn of Silesse... -->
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
<!-- lit: You can just call me Lewyn, like before. After the battle of Belhalla, Silesse was occupied by the Empire. I'm still going about, parading my living shame, but Silesse perished with Mother, with its pride kept. I am, now and always, a fool of a minstrel. I don't know what Oifey told you, but don't you ever call me a king! -->
**Seliph:** {pause 16}レヴィン･･･ごめんなさい･･･
{wait_press}
<!-- lit: Lewyn... I'm sorry... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ははは､これもシャレさ､気にするな
そんなことより､いよいよ始まったな
長い間､待っていたかいがあったぞ‖

反帝国の兵を挙げるのに
イザークほど都合の良い国はない
<!-- lit: Ha ha, that's a joke too, don't mind it. More importantly, it's finally begun. The wait was worth it. There's no country as convenient as Isaach for raising an anti-imperial army. -->
**Seliph:** {pause 16}ええ､この国の人達は勇気があるし､
帝国を心から憎んでいます
‖‖

本当はシャナン王子がいてくれれば
もっと楽に戦えるのだけど
‖
<!-- lit: Yes, the people of this country are brave, and they hate the Empire from the heart. Truly, if Prince Shannan were here, we could fight more easily. -->

<!-- speaker: Lewyn -->
**OldLewyn:** シャナンはイードの神殿に行ったのか？
<!-- lit: Did Shannan go to the Aed Shrine? -->
**Seliph:** {pause 16}ええ､
イザーク王家の家宝､神剣バルムンクが
イード神殿にあるという情報があって･･･‖‖

でも､あそこは
邪悪な暗黒司祭が支配しているというし､
みんな心配しています‖
<!-- lit: Yes, there's information that the Isaach royal family's treasure, the divine sword Balmung, is at the Aed Shrine... But that place is said to be ruled by an evil dark priest, and everyone is worried. -->

<!-- speaker: Lewyn -->
**OldLewyn:** まあ､彼のことだ､心配はいらんさ
それよりもセリス､頼みがある
<!-- lit: Well, it's him we're talking about, no need to worry. More than that, Seliph, I have a favor to ask. -->
**Seliph:** {pause 16}え？　なんでしょう
私にできることなら
喜んでお受けしますが{wait_press}
<!-- lit: Huh? What is it? If it's something I can do, I'll gladly accept. -->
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
<!-- lit: This child, when she was little, I helped when she was lying fallen in the capital of Belhalla, and till now I've been protecting her in the frontier of Silesse, but even there it has finally got dangerous, so I had no choice but to bring her. But I must go to Leinster from here, and she's a bit of a burden. Seliph, I'm sorry, but would you look after this child for a while? She's a pitiable girl. Whether she had some terrible shock, when I helped her she had no memory of anything. And even now, still... -->
**Seliph:** {pause 16}！　･･･そんなことが･･･
わか⅛りました､私にお任せ下さい
‖‖

でも､
できるだけ早く迎えに来て下さいね
ユリアも･･･心細いでしょうから‖
<!-- lit: !... Such a thing... I understand, leave it to me. But please come to fetch her as soon as you can. Julia too... must be anxious. -->

<!-- speaker: Lewyn -->
**OldLewyn:** ああ､わかっている
おまえたちがイザーク全土を
制圧する頃には私も戻るさ‖

じゃ､がんばれよ　セリス
<!-- lit: Yes, I know. By the time you've taken control of the whole of Isaach, I'll be back. Well then, do your best, Seliph. -->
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
<!-- lit: Julia, you must be anxious, but there's nothing to worry about. Till Lewyn comes back, I'll protect you... though in truth I'm not that strong yet. But I'll do my best and get strong, so that I can protect everyone, and so that I can save everyone from the Empire's tyranny. I'll become strong like Father... -->
**Julia:** {pause 16}セリス様･･･････
{wait_press}
<!-- lit: Lord Seliph...... -->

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
<!-- lit: Kuh... damn it / Has the battle already begun? -->
**Lester:** {pause 16}われらが
諸国の状況を見て回っている間に､
ティルナノグの情報がもれたようですね‖‖

みんな無事だといいのですが
<!-- lit: While we / were going around observing the situation of the various countries, / it seems information on Tirnanog leaked.‖I hope everyone is safe, though. -->
‖

{left}{close_box}{unload_portrait}
@left Diarmuid
{child_name Lester}､
なにをひと事のように言ってる
‖

おまえの妹の{child_name Lana}だって､
戦いに巻き込まれているかも
知れないのだぞ‖
<!-- lit: [Lester], / what are you talking about as if it's someone else's affair?‖Even your younger sister [Lana], / might be caught up in the battle, / you know! -->

{right}{close_box}{unload_portrait}
@right Oifey
**Diarmuid:** オイフェ様､急ぎましょう
セリス様が心配です！
<!-- lit: Lord Oifey, let us hurry. / I am worried about Lord Seliph! -->
**Oifey:** {pause 16}そうだな､{child_name Diarmuid}､{child_name Lester}､
戦場まで一気に駆け抜けるぞ！
<!-- lit: Right, [Diarmuid], [Lester], / we'll gallop straight through to the battlefield! -->
{wait_press}

## Fee and Arthur Arrive
<!-- trigger: Any turn, player phase; if Ganeishire is seized; once -->

#### `FeeArthurSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Fee
<!-- direction: Fee appears on the right. -->
{font_0}ふーっ､ごめんねマーニャ
重たかったでしょ
<!-- lit: Whew, sorry, Mahnya / That was heavy, wasn't it? -->
‖

@left Arthur
<!-- direction: Arthur appears on the left. -->
ふーん､
そのペガサスはマーニャっていうのか
<!-- lit: Hmm, / that pegasus is called Mahnya? -->
**Fee:** {pause 16}{child_name Arthur}､いいかげんにしてよ
もう少し､もう少しって､
結局イザークまできたじゃない！{wait_press}
<!-- lit: , give me a break! / Saying "just a little more, just a little more," / in the end we came all the way to Isaach, didn't we! -->
**Arthur:** {scroll_all}
無理を言って悪かったな､{child_name Fee}
もう少しなんだけど
まあ､いいや､あとは歩いてゆくさ\
<!-- lit: Sorry for asking the unreasonable, / It's just a little further, though / Well, never mind, from here I'll go on foot. -->
**Fee:** {pause 16}いったいどこに行くつもりなのよ
<!-- lit: Where on earth are you planning to go? -->
{wait_press}
**Arthur:** {scroll_all}
アルスター
<!-- lit: Ulster. -->
**Fee:** {pause 16}ア､アルスター！？
あんた､バカじゃない
<!-- lit: U-Ulster!? / Are you an idiot?! -->
‖‖

アルスターっていったら
海をこえてさらに南､
<!-- lit: Speaking of Ulster, / it's across the sea and even further south, -->
‖

ここからいったい
どれだけあると思っているのよ
歩いていけるわけないじゃない！‖
<!-- lit: From here, on earth / how far do you think it is? / There's no way you can walk there! -->

**Arthur:** いいさ､別に急ぐ旅でもないし
<!-- lit: It's fine, it's not a journey in any hurry anyway. -->
**Fee:** {pause 16}アルスターにいったい何があるのよ
<!-- lit: What on earth is in Ulster? -->
{wait_press}
**Arthur:** {scroll_all}
そこに､
幼いときに生き別れた妹がいるらしい
<!-- lit: There, / it seems there is a younger sister I was separated from when I was little. -->
‖

おれは小さいときに母と妹を奪われて
シレジアの片いなかで､一人ぼっちで
暮らしてきたけど‖
<!-- lit: When I was small, my mother and younger sister were taken away from me, / and in a remote corner of Silesse, all alone, / I lived, but... -->

そんな話をきいちゃ､やっぱりなぁ･･･
会いたいよ･･･\
<!-- lit: Hearing a story like that, well, of course... / I want to meet her... -->
**Fee:** {pause 16}ふーん､そうなんだ
わかるよ､そのきもち
あたしだって､お兄ちゃんに会いたいもの{wait_press}
<!-- lit: Hmm, so that's how it is / I understand that feeling / Because even I want to see my big brother. -->
**Arthur:** {scroll_all}
きみも生き別れ？
<!-- lit: Were you separated [from him] too? -->
**Fee:** {pause 16}ううん､ずっとシレジア⅛で一緒だったよ
でも､お兄ちゃん､旅に出た
お父さんを捜すんだって言ってさ{wait_press}
<!-- lit: Nope, we were together in Silesse the whole time / But my big brother went on a journey / Saying he's going to search for Father. -->
**Arthur:** {scroll_all}
父さんを？
<!-- lit: Your father? -->
**Fee:** {pause 16}あたし達のお父さんね､行方不明なの
お母さん､ずっと待ってたけど
帰ってこなかった{wait_press}
<!-- lit: Our father, you see, is missing / Mother waited the whole time, but / he didn't come back. -->
**Arthur:** {scroll_all}
それで､お母さんは？
<!-- lit: And then, what about your mother? -->
**Fee:** {pause 16}しんじゃった､病気で･･･
<!-- lit: She died, from illness... -->
{wait_press}
**Arthur:** {scroll_all}
そうか･･･ごめん､
へんなこときいちゃったな
<!-- lit: I see... sorry, / I asked something awkward, didn't I. -->
**Fee:** {pause 16}いいの､
あなた､へんなヤツだと思ってたけど､
そう悪いひとでもないみたいね{wait_press}
<!-- lit: It's fine, / I thought you were a strange guy, but / it seems you're not such a bad person after all. -->
**Arthur:** {scroll_all}
ははは､これはどうも
見直してくれたってわけかい
<!-- lit: Hahaha, why thank you / So you've come to think better of me, have you? -->
**Fee:** {pause 16}まあね
それで､ホントにこれからどうするの？
<!-- lit: Well, yeah / So, really, what are you going to do from here? -->
{wait_press}
**Arthur:** {scroll_all}
うん､そうだなぁ･･･
だけど､そういうきみは？
<!-- lit: Yeah, let's see... / But, what about you, for that matter? -->
**Fee:** {pause 16}あたしは､
イザークの解放軍に参加するの
<!-- lit: As for me, / I'm joining Isaach's liberation army. -->
‖‖

小さい頃ね､お母さんからきいた
聖騎士シグルドと勇者達の物語
ずっとあこがれてたの‖
<!-- lit: When I was small, you see, I heard from Mother / the tale of Holy Knight Sigurd and the heroes / I've admired it the whole time. -->

そのシグルド様のご子息がね､
イザークで旗あげをしたのよ
<!-- lit: That Lord Sigurd's son, you see, / raised his banner in Isaach. -->
‖

これはあたしも
がんばんなくっちゃ､と思ってさ､
あわててシレジアを出てきたわけ‖
<!-- lit: "I have to do my best too!" I thought, y'know, / and that's why I hurried out of Silesse. -->

**Arthur:** へぇー､面白そうだな
よし､俺もしばらく手伝うよ
乗せてもらった礼もあるしな\
<!-- lit: Ohh, that sounds interesting / Alright, I'll help out for a while too / There's also the debt of gratitude for letting me ride. -->
**Fee:** {pause 16}オッケー､そうこなくっちゃ､
がんばりましょうね､あいぼう！
<!-- lit: Okay, that's the spirit! / Let's do our best, partner! -->
{wait_press}
**Arthur:** {scroll_all}
ははは､元気なヤツだな
<!-- lit: Hahaha, what an energetic one you are. -->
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
<!-- lit: Ganeishire fell into the rebels' hands, you say? / That damned Harold, blundering like that!‖What are my sons doing! / Tell them to hurry up and strike down the rebels! -->

#### `SchmidtSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iucharba
親父が攻撃命令を出してきただと？
{child_name Larcei}がいる軍と戦えってのか？
くそっ､どうすればいいんだよぉ{wait_press}
<!-- lit: My old man issued an attack order, you say? / Telling me to fight the army {Larcei} is in? / Damn it, what am I supposed to do?! -->

#### `SchmidtSpawn3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Iuchar
{font_0}ガネーシャを攻撃せよ､だと？
やれやれ､父上のご命令か
‖

しか⅛し､
私には{child_name Larcei}と戦うことなどできん
ああっ､いったいどうすれば･･･{wait_press}
<!-- lit: "Attack Ganeishire," is it? / Good grief, an order from Father, huh.‖However, / I cannot do such a thing as fight {Larcei}. / Ah, whatever am I to do... -->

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
<!-- lit: Larcei, isn't it! Did you want to see me and come all the way here? -->
**Larcei:** {pause 16}ふふっ､ヨハルヴァ･･･相変わらずね
あなたは荒くれだけど､
確かに悪い人じゃない‖‖

少なくとも､
女､子供に手出しはしなかったもの
‖

わたしだって､
できることなら戦いたくはないわ
‖
<!-- lit: Ha, Iucharba... you haven't changed. You're a ruffian, but you're certainly not a bad person. At least you never laid a hand on women and children. I too, if I can help it, don't want to fight. -->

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
<!-- lit: I'm not cool like my brothers. I don't like forcing things by strength. And besides, I can't stand the ways of the Loptous cult any more. They say that in the country they use innocent children as sacrifices, and I've also had enough of Dad, who can't say a word of complaint. If Larcei wants it, I'll hand over my unit and all to you. -->
**Larcei:** {pause 16}え！　･･･本気なの？
ヨハルヴァ､あんたって人は･･･
‖‖

ごめんなさい
いままで少し誤解してたみたい
‖
<!-- lit: What! ...Are you serious? Iucharba, you are a person... I'm sorry. I seem to have misunderstood you a little till now. -->

**Iucharba:** いいさ､確かに酷いこともやってきた
その罪滅ぼしもあるし､やってやるぜ
‖

おおしっ､今日からおれらは解放軍だ！
てめえら､愛と正義のために戦おうぜ！！
{wait_press}
<!-- lit: It's all right. I certainly did cruel things too. There's the atonement as well, so I'll do it. All right! From today we're the Liberation Army! You lot, let's fight for love and justice!! -->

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
<!-- lit: Iucharba has gone over to the Liberation Army? Damn... that Iucharba, jumping ahead! Well, all forces, begin the attack! -->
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
<!-- lit: Ah, Larcei... my beloved. At last the day of fate has come... -->
**Larcei:** {pause 16}ヨハン？　何を言っているの？
なにか悪い物でもたべたのか？
<!-- lit: Iuchar? What are you saying? Did you eat something bad? -->
{wait_press}
**Iuchar:** {scroll_all}
{child_name Larcei}･･･
きみの言葉は小鳥のさえずり
きみのひとみは､星のまたたき‖

ああ､もはや､
きみなしでは生きてはいけない･･･
<!-- lit: Larcei... your words are a small bird's twitter, your eyes are the twinkling of stars. Ah, I can no longer live without you... -->
**Larcei:** {pause 16}やめろ！､きもちが悪い！
ここは戦場なのだぞ
とても正気とは思えない{wait_press}
<!-- lit: Stop it! You make me sick! This is a battlefield! I can't think you're in your right mind. -->
**Iuchar:** {scroll_all}
私の心が､
いつわりではない証拠をみせる
愛は時に､人を狂わせるものなのだ‖

全軍に告ぐ､
これより我が軍は､解放軍に協力する！
‖

今日から我らは､愛と正義と､
{child_name Larcei}のために戦うのだ！！
<!-- lit: I will show you proof that my heart is not false. Love sometimes drives a person mad. I tell all forces: from now our army will cooperate with the Liberation Army! From today we fight for love and justice and for Larcei!! -->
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
<!-- lit: Damn it, brother Iuchar! Jumping ahead and siding with Larcei! If it comes to this, I'll fight! All forces, go to the attack! -->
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
<!-- lit: What are you doing! Those idiot sons of mine, don't they even know how to fight! Schmidt, you go. Take back the castle taken by the rebel army! -->
**Schmidt:** {pause 16}はい､ダナン様､おまかせください
{wait_press}
<!-- lit: Yes, Lord Danann, leave it to me. -->

### When the Brother Stands Next to Larcei
<!-- trigger: Within 1 tile: Iucharba or Iuchar and Creidne, on their 10th such action after joining; once -->

#### `Piece_CreidneBrotherAdjacent1`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{left}{font_0}おい！
私のまわりをうろちょろするな！
うっとうしい！{right}{pause 16}\
<!-- lit: Hey! Don't hang about around me! It's annoying! -->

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
<!-- lit: No, don't say such cold things. This is my expression of love. Please don't forget that I'm always watching over you. -->

{left}

#### `Piece_CreidneIucharbaAdjacent`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: The brother (Iucharba) on the right. -->
<!-- speaker: Iucharba -->
{font_0}うぅ･･･､
俺はお前を守ってやろうと思って･･･
{wait_press}{left}{scroll_all}
<!-- lit: Ugh... I just wanted to protect you... -->

#### `Piece_CreidneBrotherAdjacent3`
<!-- box: map/default (224px, 3 rows) -->

<!-- direction: Larcei on the left. -->
<!-- speaker: Larcei -->
{font_0}･････
{wait_press}
<!-- lit: ..... -->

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
<!-- lit: Well, well, Lord Seliph. I'm glad you're safe. -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: Elder, are the townspeople safe? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
セリス様のおかげで､
イザークもようやく解放されるのだと\
<!-- lit: Yes, everyone is glad too. Thanks to Lord Seliph, Isaach is at last to be liberated. -->
**Seliph:** {pause 16}いえ､私の力などびびたるもの
すべては
イザークの人達の力によるものです‖‖

わたしこそ長い間､
助けていただきました
‖
<!-- lit: No, my own strength is a trifle. Everything is due to the strength of the people of Isaach. It is I who have long been helped. -->

<!-- speaker: Elder -->
**CivilianOldMan:** 思えば､不思議なめぐりあわせです
イザークの先王は､
シグルド公子の父上を信頼し‖

シグルド公子はシャナン王子を助け､
今またシャナン王子があなたを助ける
まさに､運命のいたずらというものか\
<!-- lit: Come to think of it, it's a strange coincidence. The former king of Isaach trusted Prince Sigurd's father, Prince Sigurd helped Prince Shannan, and now Prince Shannan helps you. Truly, the mischief of fate, one might say. -->
**Seliph:** {pause 16}イザークは､私にとっても第二の祖国
シャナン王子とは
永遠の友でありたいと願っています{wait_press}
<!-- lit: For me too Isaach is a second homeland. I wish to be an eternal friend of Prince Shannan. -->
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
<!-- lit: That you are the rightful heir of the Grannvale royal house, now nobody at all doubts. Please, advance the banner of justice to Belhalla. -->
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
<!-- lit: Thanks to Lord Seliph, peace has returned to this country too. Thank you. -->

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
<!-- lit: Lord Seliph, thank you for liberating the town. -->
**Seliph:** {pause 16}長老､街の方達はご無事ですか？
{wait_press}
<!-- lit: Elder, are the townspeople safe? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
はい､みなも喜んでおります
<!-- lit: Yes, everyone is glad too. -->
**Seliph:** {pause 16}もう少しご辛抱下ごさい
必ずリボーのダナン王を倒し､
イザーク全土を解放してみせます{wait_press}
<!-- lit: Please bear it a little longer. I will surely defeat King Danann of Ribaut and liberate the whole of Isaach. -->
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
<!-- lit: These are encouraging words. But please do not overstrain yourself. Lord Seliph is now the only hope of the people of the world. The only one who can save this dark world is you, after all... -->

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
<!-- lit: Thanks to Lord Seliph, peace has returned to this country too. Thank you. -->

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
<!-- lit: Splendid, Seliph. The liberation of Isaach has ended without incident. -->
**Seliph:** {pause 16}レヴィン､帰っていたんだね
{wait_press}
<!-- lit: Lewyn, you had come back. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ああ･･･今､戻ったばか⅛りだ
セリス､世界は今ゆれ動いている
{play_sfx2b $E1}なぜだかわかるか\
<!-- lit: Yes... I've just come back. Seliph, the world is now shaking. Do you know why? -->
**Seliph:** え？　いえ･･･私にはまだ･･･
<!-- lit: Huh? No... I don't yet... -->
{wait_press}{pause 10}{play_song $86}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
アルヴィス卿によって世界が統一され､
グランベル帝国が生まれてすでに十五年
初めのころはそれほど悪くはなかった‖
<!-- lit: Lord Arvis unified the world and fifteen years have already passed since the Grannvale Empire was born. In the beginning it wasn't so bad. -->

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
<!-- lit: Emperor Arvis reigned over the world with absolute rule by law. It was a little cramped, but a peaceful and calm time flowed. But in the last few years the Emperor's ways have changed completely. Rule by force, oppression of the people... -->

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
<!-- lit: And... the revival of the evil religion; the power of the Loptous sect is about to cover the world. The rite of sacrifice has revived too, and toward the festival of Loptous's revival child-hunting is being carried out throughout the world. All who resisted are caught and become slaves or are executed. Truly, that accursed Loptous Empire is about to be rebuilt. -->
**Seliph:** {pause 16}そんな･･･！
うわさにはきいていたけど･･･
まさか本当だったとは･･･{wait_press}
<!-- lit: Such... I'd heard rumors, but... I never thought it was true... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
イザークはまだいいほうだ
ダナンの二人の息子は､
子供狩りだけは承知しなかったらしい\
<!-- lit: Isaach is still the better off. They say Danann's two sons would have no part in the child-hunting. -->
**Seliph:** {pause 16}･･････
<!-- lit: ...... -->
{wait_press}
<!-- speaker: Lewyn -->
**OldLewyn:** {scroll_all}
世界では今､
各地で反乱が起こっているが
どれもまとまりなく､‖

帝国の圧倒的な戦力の前に､
叩きつぶされている
{wait_press}{play_sfx2b $E0}{pause 15}{scroll}
<!-- lit: In the world now, rebellions are rising in every region, but none of them is united, and they're being crushed in front of the empire's overwhelming force. -->

<!-- speaker: Lewyn -->
{play_song $87}世界は､救世主を必要としているのだ
わかるか､セリスよ､
おまえが世界を救わねばならぬ‖

それができるのはおまえしかいないのだ
<!-- lit: The world needs a savior. Do you understand, Seliph? You must save the world. And you are the only one who can. -->
**Seliph:** {pause 16}待って下さい
ぼくにはそんな力は･･･
{wait_press}
<!-- lit: Wait, please. I don't have such strength... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえには､その義務がある
おまえは皇女ディアドラの第一子､
つまり､ユリウス皇子の兄に当たる‖

聖者ヘイムの直系として､
聖戦士たちをまとめ､
世界を闇から救う義務があるのだ\
<!-- lit: You have the duty. You are the first child of Princess Deirdre, that is, you are the elder brother of Prince Julius. As a direct descendant of the saint Heim, you have the duty to unite the crusaders and save the world from darkness. -->
**Seliph:** {pause 16}それは･･･
{wait_press}
<!-- lit: That is... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
それに､力もある
まだ､目覚めてはいないが
おまえは聖騎士バルドの末裔､‖

聖剣ティルフィングを手にすれば
その力は天にもとどくはずだ
<!-- lit: Besides, you have power too. It hasn't awakened yet, but you are a descendant of the Holy Knight Baldo, and if you take up the holy sword Tyrfing, that power should reach to the heavens. -->
**Seliph:** {pause 16}でも･･･
{wait_press}
<!-- lit: But... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そして､最後に神の意志
‖

おまえは､
非業の死をとげたシグルドの子として
その遺志を継がねばならぬ‖
<!-- lit: And lastly, the will of God. You must take up the will of Sigurd's child, who met an unnatural death. -->

<!-- speaker: Lewyn -->
もはや､迷うときではない
わかるなセリス
<!-- lit: It's no longer the time to hesitate. You understand, Seliph. -->
**Seliph:** {pause 16}はい･･･わか⅛りました
それが私の運命なら､私は行きます
神の御心のおもむくままに･･･{wait_press}
<!-- lit: Yes... I understand. If that is my fate, I will go. As God's will leads... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
運命は一つではない
お前だけのものでもない
それはいずれわかるときもくるだろう‖

シグルドはお前に多くのものを残した
その最たるものが､友､だ
私がおまえと共にあるのも､そのひとつ‖
<!-- lit: Fate is not one. It is not yours alone either. The time will come when you understand that. Sigurd left you much. The greatest of those things is friends. That I am with you is one of them. That many young people gather to you is thanks, you should know, to your father's kindness. -->

<!-- speaker: Lewyn -->
多くの若者が､おまえのもとに集うのも
父の優しさゆえと､感謝するのだ
<!-- lit: That many young people gather around you is thanks to your father's kindness; be thankful. -->
**Seliph:** {pause 16}はい､父は多くの人から愛され､
信頼されました
私も､そうありたいと願っています{wait_press}
<!-- lit: Yes, my father was loved and trusted by many people. I too wish to be so. -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
ならばよし
では､次なる目的はレンスターだな
‖

シグルドの親友だったキュアンの子が､
レンスターで兵を挙げたが苦戦している
彼らを救わねばならない‖
<!-- lit: Then it's good. So the next objective is Leinster. The child of Quan, who was Sigurd's close friend, has raised troops in Leinster but is struggling. We must save them. -->

<!-- speaker: Lewyn -->
イザークの守りは
この国の者たちにまかせて
すぐに出発だ‖

シャナン王子とは途中で合流すればいい
<!-- lit: Leave the defense of Isaach to the people of this country, and set out at once. We can join up with Prince Shannan on the way. -->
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
<!-- lit: Lord Seliph, nice to meet you for the first time. -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: You are...? -->
{wait_press}
**Arthur:** {scroll_all}
私は{child_name Arthur}､
シレジアから来ました
<!-- lit: I [am {child_name Arthur}], / I came from Silesse. -->
**Seliph:** {pause 16}{font_0}きみが{child_name Arthur}か！？
みんなを助けてくれたんだってね
ありがとう{wait_press}
<!-- lit: You are [{child_name Arthur}]!? / I hear you helped everyone, didn't you. / Thank you. -->
**Arthur:** {scroll_all}
{font_0}いいえ､どういたしまして
<!-- lit: No, you are welcome. -->
**Seliph:** {pause 16}{font_0}きみは魔法が使えるのか
すごいな
<!-- lit: You can use magic? / That's amazing. -->
{wait_press}
**Arthur:** {scroll_all}
母が魔法戦士でしたから･･･
でも､私なんてまだまだです
<!-- lit: Because my mother was a mage fighter... / But someone like me still has a long way to go. -->
**Seliph:** {pause 16}{font_0}それは私たちも同じだ
<!-- lit: That is the same for us too. -->
‖‖

でも､みんなで力を合わせれば
世の中を変えられるかも知れない
そう思って私たちは立ち上がったんだ‖
<!-- lit: But if everyone joins their strength together, / we might be able to change the world. / Thinking so, we stood up. -->

**Arthur:** {font_0}そうですね･･･私もおよばずながら､
お力になりましょう
セリス様､よろしくお願いします{wait_press}
<!-- lit: That's right... I too, inadequate as I am, / shall become your strength. / Lord Seliph, please treat me favorably. -->

### Talk Dalvin-Creidne
<!-- trigger: Talk: Dalvin → Creidne -->

#### `DalvinCreidneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dalvin
@right Creidne
**Dalvin:** {font_0}ラドネイ､大丈夫か？
<!-- lit: Creidne, are you all right? -->
**Creidne:** {pause 16}{font_0}ええ､なんとかね･･･
<!-- lit: Yeah, somehow or other... -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: Don't push yourself too hard. / Because you're reckless. -->
**Creidne:** {pause 16}{font_0}わかっているわよ
もう子供じゃないんだから
<!-- lit: I know that! / Because I'm not a child anymore. -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}だけど不思議だよな
俺にはヨハンやヨハルヴァの
気がしれないよ\
<!-- lit: Still, it's strange, isn't it. / To me, Iuchar and Iucharba's / mindset is beyond understanding. -->
**Creidne:** {pause 16}{font_0}あたしは迷惑してるの
男なんて大きらい！
ムシズがはしるわ{wait_press}
<!-- lit: I'm annoyed by it! / I hate men! / They make my skin crawl. -->
**Dalvin:** {scroll_all}
{font_0}おまえの男ぎらいは
帝国兵が原因なんだろう
でもあんなヤツらばか⅛りが男じゃないぜ\
<!-- lit: Your hatred of men / is probably because of the Imperial soldiers, right? / But guys like them aren't all there is to men. -->
**Creidne:** {pause 16}{font_0}うん､それはわかってる
でも今はまだダメね･･･
そばにいるだけで､きもちが悪くなるの{wait_press}
<!-- lit: Yeah, I know that. / But right now it's still no good... / Just having them nearby makes me feel sick. -->
**Dalvin:** {scroll_all}
男なら誰でもか？
<!-- lit: Any man at all? -->
**Creidne:** {pause 16}{font_0}もちろんセリス様やロドルバンは別よ
<!-- lit: Of course Lord Seliph and Dalvin are exceptions. -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ふっ､そしてシャナン様か
<!-- lit: Heh, and Lord Shannan? -->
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
<!-- lit: Mana!? / Even you are joining the battle? -->
**Muirne:** {pause 16}{font_0}そうよ､ディムナ兄さん
だってセリス様が心配だもの
<!-- lit: That's right, Big Brother Deimne / Because I'm worried about Lord Seliph. -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}ふーん､やっぱりな･･･
<!-- lit: Hmm, just as I thought... -->
**Muirne:** {pause 16}{font_0}な､なによ･･･
<!-- lit: Wh-what is it... -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}うん･･･
まあ､いいさ､でも深入りはするな
<!-- lit: Yeah... / Well, it's fine, but don't get too deeply involved. -->
‖

セリス様はグランベル王家の血を引く
高貴な方なんだ
<!-- lit: Lord Seliph is a noble person who draws the blood of the Grannvale royal family. -->
‖

本当なら俺達のような平民は
近づくことさえできない
泣くことになるのはおまえだぞ\
<!-- lit: Normally, commoners like us / cannot even approach [him] / The one who will end up crying is you, you know. -->
**Muirne:** {pause 16}{font_0}そんな･･･
兄さんは誤解しているわ
<!-- lit: No way... / Brother, you are misunderstanding. -->
‖‖

わたしはただ､
セリス様を守ってあげたいだけなのに
<!-- lit: I just / only want to protect Lord Seliph, and yet... -->
‖

**Deimne:** {font_0}そうか･･･それならいいんだ
ごめんよマナ､
俺はおまえが心配だから･･･\
<!-- lit: Is that so... if so, it's fine / Sorry, Mana, / because I'm worried about you... -->
**Muirne:** {pause 16}{font_0}うん､わかってる･･･
ありがとう､ディムナ兄さん･･･
<!-- lit: Yeah, I know... / Thank you, Big Brother Deimne... -->
{wait_press}

### Talk Fee-Seliph
<!-- trigger: Talk: Fee → Seliph -->

#### `FeeSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Seliph
**Fee:** {font_0}セリス様ですか！
<!-- lit: Are you Lord Seliph! -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: Yeah, that's right, but who are you? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}シレジアから来ました
{font_0}わたし､{child_name Fee}っていいます
<!-- lit: I came from Silesse. / I am called [Fee]. -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なの？
<!-- lit: Silesse? / Are you a pegasus knight? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}ううん､まだ騎士じゃないけど･･･
でも､お母さまは天馬騎士だった
<!-- lit: Nuh-uh, I'm not a knight yet, though... / But my mother was a pegasus knight. -->
‖

前の戦争では､
シグルド様と共に戦ったのですよ
<!-- lit: In the previous war, / she fought together with Lord Sigurd, you know. -->
**Seliph:** {pause 16}{font_0}そうか･･･
父上にかわって礼を言います
でも､きみはどうして？{wait_press}
<!-- lit: Is that so... / On my father's behalf, I give thanks. / But why are you [here]? -->
**Fee:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: Actually, with the intention of searching for my older brother, / I left the country, but... -->
‖

セリス様が
帝国打倒の戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: Hearing that Lord Seliph / began the battle to overthrow the Empire, / I just couldn't hold back... -->

セリス様､
わたしも解放軍に参加させて下さい
<!-- lit: Lord Seliph, / please let me join the Liberation Army too. -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: That's fine, but / what about your older brother? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: Yes, if I am in Lord Seliph's Liberation Army, / I think I will be able to meet my brother too. / I have such a premonition... -->

### Talk Hermina-Seliph
<!-- trigger: Talk: Hermina → Seliph -->

#### `HerminaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hermina
@right Seliph
**Hermina:** {font_0}セリス様ですか！
<!-- lit: Are you Lord Seliph! -->
**Seliph:** {pause 16}{font_0}うん､そうだけど､きみは？
<!-- lit: Yeah, that's right, but who are you? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}シレジアから来ました
わたし､フェミナっていいます
<!-- lit: I came from Silesse. / I am called Hermina. -->
**Seliph:** {pause 16}{font_0}シレジア？
きみは天馬騎士なのか？
<!-- lit: Silesse? / Are you a pegasus knight? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､まだ修行中だけど･･･
<!-- lit: Yeah, I'm still in training, though... -->
**Seliph:** {pause 16}{font_0}そうか･･･
でもどうしてイザークに？
<!-- lit: Is that so... / But why to Isaach? -->
{wait_press}
**Hermina:** {scroll_all}
本当は兄を捜すつもりで
国を出てきたのだけど
<!-- lit: Actually, with the intention of searching for my older brother, / I left the country, but... -->
‖

セリス様が帝国打倒の
戦いを始められたときいて
もう､たまらずに･･･‖
<!-- lit: Hearing that Lord Seliph / began the battle to overthrow the Empire, / I just couldn't hold back... -->

セリス様､わたしも解放軍に
参加させて下さい
<!-- lit: Lord Seliph, please let me join / the Liberation Army too. -->
**Seliph:** {pause 16}{font_0}それはいいけど
お兄さんはいいの？
<!-- lit: That's fine, but / what about your older brother? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}はい､セリス様の解放軍にいれば
兄にも会えると思います
そんな予感がするのです･･･{wait_press}
<!-- lit: Yes, if I am in Lord Seliph's Liberation Army, / I think I will be able to meet my brother too. / I have such a premonition... -->

### Talk Julia-Seliph: Isaach Seized
<!-- trigger: Talk: Julia → Seliph; if Isaach is seized; once -->

#### `JuliaSeliphTalkIsaachSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Julia
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: Julia, are you all right? -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: Ah, Lord Seliph... -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
イザークの城で見つけたんだ
<!-- lit: I'll give this to you, Julia. / I found it in Isaach Castle. -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: What is this...? -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}リザイアという光の魔道書なんだって
きみには使えるよね
<!-- lit: They say it's a light magic tome called Nosferatu. / You can use it, right? -->
**Julia:** {pause 16}{font_0}はい､光の魔道書なら
<!-- lit: Yes, if it's a light magic tome. -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}よかった
これならきみを守ってくれるはずだ
<!-- lit: That's good. / With this, it ought to protect you. -->
**Julia:** {pause 16}{font_0}セリス様･･･
ありがとうございます
<!-- lit: Lord Seliph... / Thank you very much. -->
{wait_press}

### The Isaach Army Speaks to Iuchar
<!-- trigger: Talk: Tristan, Deimne, Diarmuid or Lester → Isaach axe knight; until Schmidt arrives -->

#### `IsaachArmyTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
{font_0}はぁ､ヨハン様にもまいるよな
女にはからきし弱いのに
オレ達にはめちゃくちゃきびしいんだぜ‖
<!-- lit: Sigh, Lord Iuchar really wears you out, doesn't he. / Even though he's utterly weak when it comes to women, / he's ridiculously strict with us! -->

@left Iuchar
何か言ったか？
<!-- lit: Did you say something? -->
**Soldier2:** {pause 16}{font_0}い､いえ！
なんでもございませんです！　はい
<!-- lit: N-no! / It is nothing at all, sir! Yes! -->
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
<!-- lit: Lana!? / Even you have joined the battle? -->
**Lana:** {pause 16}{font_0}ええ､レスター兄様
セリス様が心配だから･･･
<!-- lit: Yes, Brother Lester. / Because I am worried about Lord Seliph... -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか､やっぱりな･･･
‖

でも気を付けてくれよ
おまえにもしもの事でもあれば
母上が悲しまれる\
<!-- lit: I see, just as I thought...‖But be careful, okay? / If anything untoward were to happen to you, / Mother would grieve. -->
**Lana:** {pause 16}{font_0}ええ､でもね､にいさま
エーディン母さまは言われました
‖‖

私たちは
イザークの人々に恩があるから､
できることはしましょうって‖
<!-- lit: Yes, but you know, Brother, / Mother Edain said:‖"Because we / owe a debt of gratitude to the people of Isaach, / let us do what we can," she said. -->

**Lester:** {font_0}ああ､この国の人達が
助けてくれなかったら
俺たちは生きてこれなかった‖

･･･それで､母上は？
<!-- lit: Yeah, if the people of this country / hadn't helped us, / we couldn't have survived up to now.‖...And so, how is Mother? -->
**Lana:** {pause 16}{font_0}ティルナノグの修道院で
働いておられます
<!-- lit: She is working / at the abbey in Tirnanog. -->
{wait_press}
**Lester:** {scroll_all}
{font_0}そうか･･･ラナ､母上のためにも
そして､まだ見ぬ父上のためにも
俺たちはがんばろう‖

そしていつの日かきっと
母上のふるさと､ユングヴィに帰るんだ
<!-- lit: I see... Lana, for Mother's sake too, / and for the sake of Father whom we have never seen, / let us do our best.‖And someday surely, / we will return to Mother's homeland, Yngvi. -->
**Lana:** {pause 16}{font_0}はい､レスター兄様
<!-- lit: Yes, Brother Lester. -->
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
<!-- lit: Hello, Julia. / With Lord Lewyn gone, / you must be lonely, aren't you? -->
**Julia:** {pause 16}{font_0}あなたは{child_name Lana}ね
いいえ､わたしは大丈夫です
さみしくなんてありません{wait_press}
<!-- lit: You are [Lana/Muirne], right? / No, I am fine. / I am not lonely at all. -->
**Lana:** {scroll_all}
{font_0}セリス様がね､
あなたの事をとても心配されていました
‖

なにか困ったことがあったら
わたしに言ってね
<!-- lit: Lord Seliph, you know, / was very worried about you.‖If there is anything troubling you, / tell me, okay? -->
**Julia:** {pause 16}{font_0}ええ､ありがとう･･･
<!-- lit: Yes, thank you... -->
{wait_press}
**Lana:** {scroll_all}
{font_0}それと､これをあなたに
<!-- lit: And also, this for you. -->
**Julia:** {pause 16}{font_0}これは､リライブの杖ですか
<!-- lit: Is this a Recover staff? -->
{wait_press}
**Lana:** {scroll_all}
{font_0}ええ､あなたなら使えるでしょう？
<!-- lit: Yes, someone like you can use it, right? -->
**Julia:** {pause 16}{font_0}わたしにくださるの？
･･･ありがとう､{child_name Lana}‖‖

これでわたしも
みんなの役にたてます
<!-- lit: You are giving it to me? / ...Thank you, [Lana/Muirne].‖With this, I too / can be of use to everyone. -->
‖

**Lana:** {font_0}ユリア､わたしたち､
力を合わせてがんばりましょうね
<!-- lit: Julia, let us / join our strength and do our best, okay? -->
{wait_press}

### Talk Julia-Seliph: Sofala Seized
<!-- trigger: Talk: Julia → Seliph; after Sofala is seized, if Isaach is not seized; once -->

#### `JuliaSeliphTalkSofalaSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Julia
<!-- direction: Seliph on the left, Julia on the right. -->
**Seliph:** {font_0}ユリア､大丈夫？
<!-- lit: Julia, are you okay? -->
**Julia:** {pause 16}{font_0}あ､セリス様･･･
<!-- lit: Ah, Lord Seliph... -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}ユリアにこれをあげる
ソファラの城で見つけたんだ
<!-- lit: I'll give this to you, Julia. / I found it at Sophara Castle. -->
**Julia:** {pause 16}{font_0}これは･･･？
<!-- lit: This is...? -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}オーラという光の魔道書なんだって､
きみには使えるよね
<!-- lit: They say it's a light tome called Aura; / you can use it, right? -->
**Julia:** {pause 16}{font_0}オーラ･･･
なぜかなつか⅛しいひびきがします･･･
‖‖

セリス様､
ありがとうございます
<!-- lit: Aura... / For some reason, it has a nostalgic ring to it...‖Lord Seliph, / thank you very much. -->
{wait_press}

### Talk Oifey-Seliph
<!-- trigger: Talk: Oifey → Seliph -->

#### `OifeySeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Oifey
@right Seliph
**Oifey:** {font_0}セリス様､ご無事でしたか！
<!-- lit: Lord Seliph, were you safe! -->
**Seliph:** {pause 16}{font_0}オイフェ､戻ってくれたんだね
各国の様子はどうだった？
{wait_press}
<!-- lit: Oifey, you came back for us, didn't you. / How was the state of each country? -->
**Oifey:** {scroll_all}
{font_0}はい､状況はますますひどくなっています
世界中の人々が帝国の圧政にあえぎ
各地で反乱がおきています\
<!-- lit: Yes, the situation is becoming worse and worse. / People all over the world are gasping under the Empire's tyranny, / and rebellions are breaking out in every region. -->
**Seliph:** {pause 16}{font_0}やはりそうか･･･､
帝国の圧政は
イザークだけではなかったんだね‖‖

オイフェ､彼らを救えないだろうか？
‖
<!-- lit: So it really is like that... / The Empire's tyranny / wasn't only in Isaach, was it.‖Oifey, couldn't we save them? -->

**Oifey:** 残念ですが今の私達には､
帝国と戦えるほどの力はありません
<!-- lit: It is regrettable, but to us as we are now, / there is not strength enough to be able to fight the Empire. -->
**Seliph:** {pause 16}でも､イザークの解放戦争は
始まってしまった
もう後戻りはできない･･･{wait_press}
<!-- lit: Even so, Isaach's war of liberation / has already begun. / There is no turning back anymore... -->
**Oifey:** {scroll_all}
ええ､
セリス様の所在が明らかになった以上
もう隠れているわけにはゆきません‖

少々無謀な戦いではありますが､
やむをえぬでしょう･･･
<!-- lit: Yes, / now that Lord Seliph's whereabouts have become clear, / we can no longer go on hiding.‖Though it is a somewhat reckless battle, / it cannot be helped... -->
**Seliph:** {pause 16}かってに戦いを始めてしまって
すまないと思っている
‖‖

でもイザークの人々は､もうこれ以上
ダナンの圧政にはたえられないんだ
オイフェ､わかってほしい･･･‖
<!-- lit: Having started the battle on my own, / I feel sorry.‖But the people of Isaach, any more than this, / cannot endure Danann's tyranny. / Oifey, I want you to understand... -->

**Oifey:** ええ､セリス様
このうえは一刻も早く
王都のリボーまで攻め上りましょう‖

グズグズしていては
帝国の援軍が来るかも知れません！
{wait_press}
<!-- lit: Yes, Lord Seliph. / Now that it has come to this, as soon as possible, / let us march up to the royal capital Ribaut.‖If we dawdle, / Imperial reinforcements may come! -->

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
<!-- lit: Yeah, somehow... -->
**Scathach:** {scroll_all}
{font_0}あまり無理はするなよ
おまえは向こう見ずだからな
<!-- lit: Don't push yourself too hard. / Because you're reckless, you know. -->
**Larcei:** {pause 16}{font_0}わかっているわ
もう子供じゃないんだから
{wait_press}
<!-- lit: I know. / Because I'm not a child anymore. -->
**Scathach:** {scroll_all}
{font_0}シャナン王子はな､
おまえの気の強さは
母親にそっくりだと言っておられたぞ\
<!-- lit: Prince Shannan, you know, / was saying that your strong spirit / is the spitting image of our mother's. -->
**Larcei:** {pause 16}{font_0}アイラ母様の事ね･･･
でも私はぜんぜんおぼえていない
スカサハは？{wait_press}
<!-- lit: You mean Mother Ayra... / But I don't remember her at all. / What about you, Scathach? -->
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
<!-- lit: I don't remember either.‖After all, you and I are twins, / and we hadn't even / turned two yet.‖We were brought by Oifey / and fled to Isaach, / but Mother never came back after all.‖I guess, / did she die in the Battle of Belhalla...? -->
**Larcei:** {pause 16}{font_0}スカサハ！
それは言わない約束でしょう！
母様は生きているわ！！‖‖

そんな事は二度と言わないで！
‖
<!-- lit: Scathach! / That was a promise not to say that, wasn't it! / Mother is alive!!‖Don't ever say such a thing again! -->

**Scathach:** {font_0}･･･すまんラクチェ･･･
そうだった･･･ごめん
{wait_press}
<!-- lit: ...Sorry, Larcei... / That's right... I'm sorry. -->

### Talk Seliph-Lana
<!-- trigger: Talk: Seliph ↔ Lana -->

#### `Seliph_LanaMuirneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Lana
**Seliph:** {child_name Lana}{font_0}､こんなところにいては
危険だよ
<!-- lit: {Lana}, being in a place like this / is dangerous. -->
**Lana:** {pause 16}{font_0}あっ､はい､わたしは大丈夫です
{wait_press}
<!-- lit: Ah, yes, I am all right. -->
**Seliph:** {scroll_all}
{font_0}でも､気を付けて
{child_name Lana}はねらわれやすいから
前に出てはだめだ\
<!-- lit: Still, be careful. / Because {Lana} is easy to target, / you mustn't go out to the front. -->
**Lana:** {pause 16}{font_0}でも･･･
{wait_press}
<!-- lit: But... -->
**Seliph:** {scroll_all}
{child_name Lana}{font_0}･･･きみの事が心配なんだ
<!-- lit: {Lana}... I'm worried about you. -->
**Lana:** {pause 16}{font_0}･･･はい､セリス様･･･
{wait_press}
<!-- lit: ...Yes, Lord Seliph... -->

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
<!-- lit: Lord Iucharba sure has peculiar tastes, doesn't he. / What could be good about such a strong-willed woman, huh?‖If it were me, more like... / Wh-what are you making me say! -->
<!-- speaker: Right Soldier -->
{right}{pause 16}{font_0}･･････
{wait_press}
<!-- lit: ...... -->

## Events

### Deimne Visits Isaach
<!-- trigger: Enters castle: Deimne at Isaach -->

#### `DeimneIsaachVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Karen -->
{font_0}あれ？　あなたディムナ？
{pause 25}そうよ､ディムナでしょ！
<!-- lit: Huh? Are you Deimne? / Yes, you're Deimne, aren't you! -->
‖

@left Deimne
<!-- direction: Deimne enters on left. -->
{font_0}え？　カレン？　カレンじゃないか！
久しぶりだね
<!-- lit: Eh? Karen? Isn't that Karen! / It's been a long time, hasn't it. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ほんっと～っに久しぶりね！
あなたとマナがこの街を出ていってから
何年たつか⅛しら･･･‖‖
<!-- lit: It's reeeally been a long time! / Since you and Muirne left this town, / I wonder how many years have passed... -->

<!-- speaker: Karen -->
でもよかったわ､元気そうで
<!-- lit: But I'm glad, you look well. -->
‖

**Deimne:** {font_0}うん､セリス様が帝国の支配から
世界を解放するために立ち上がられて
それでぼくも参加させてもらってるんだ‖
<!-- lit: Yeah, Lord Seliph rose up to liberate the world / from the Empire's rule, / and so I'm being allowed to take part too. -->

まだ､あまりお役にたてないけどね
<!-- lit: Though I can't be of much use yet. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフ､かっこいいわね
小さな頃は毎日のように
私に泣かされてたのに･･･{wait_press}
<!-- lit: Hehe, how cool of you. / Even though when we were little, almost every day / you were being made to cry by me... -->
**Deimne:** {scroll_all}
{font_0}ははは､それは言わない約束だろ
でも､もっともっと強くならなくちゃって
思ってるよ‖
<!-- lit: Hahaha, we promised not to bring that up, didn't we. / But I'm thinking I have to become / stronger and stronger. -->

カレンや､世界のみんなが
平和で暮らせるようになるためにね
<!-- lit: So that Karen and everyone in the world / can come to live in peace. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}そう･･･､{pause 25}がんばってね･･･
<!-- lit: I see... do your best... -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}どうしたの？　うつむいちゃって
<!-- lit: What's wrong? Looking down like that. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ううん､なんでもない･･･
これを持っていって､きっと役にたつわ
<!-- lit: No, it's nothing... / Take this with you, it will surely be useful. -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}これは？
<!-- lit: What is this? -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}かあさんの形見のネックレスよ
これをつけると力がわいてくるの
<!-- lit: It's my mother's keepsake necklace. / When you put this on, strength wells up in you. -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}えっ､そんなものもらえないよ！
<!-- lit: Wha— I can't accept something like that! -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}いいえっ､あなたが持ってた方が
母さんも喜ぶわ､このネックレスの力を
発揮する時が来たって‖‖
<!-- lit: No, if you are the one holding it, / Mother will be happy too—saying the time to demonstrate / this necklace's power has come. -->

<!-- speaker: Karen -->
･･･ね､そうして
<!-- lit: ...Please, do that. -->
‖

**Deimne:** {font_0}･･･ありがとう､もらっておくよ
でも､この戦争が終わったら
きっと返しにくるからね\
<!-- lit: ...Thank you, I'll accept it for now. / But when this war is over, / I'll definitely come back to return it, okay. -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}フフッ､ディムナらしいわね･･･
<!-- lit: Hehe, that's just like you, Deimne... -->
{wait_press}
**Deimne:** {scroll_all}
{font_0}じゃあ､みんなが待ってるからもう行くよ
カレンっ､元気でね！
<!-- lit: Well then, everyone's waiting so I'm going now. / Karen, take care! -->
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 16}{font_0}ディムナも元気で！
<!-- lit: You take care too, Deimne! -->
‖‖

{left}{close_box}{unload_portrait}
<!-- speaker: Karen -->
**CivilianYoungWoman:** {pause 24}{font_0}ディムナ･････
<!-- lit: Deimne..... -->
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
<!-- lit: King Danann has three children, you see. / The eldest son Brian is in Grannvale, / while the younger two remain in this country.‖Iuchar is the lord of Isaach, / and Iucharba is the lord of Sophara, but‖amusingly enough, both of them / have fallen for {Larcei} of the Liberation Army, you see, / and do nothing but bicker with each other.‖Well, neither of them / is a villain to the bone, so / it may be possible to make one an ally... -->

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
<!-- lit: Oh, you lot are the Liberation Army!? / You've finally risen up for us!‖Awesome! / With this, at last, / we'll be able to drive out those Empire bastards, won't we! -->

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
<!-- lit: Oh! You are Lord Seliph! / Thank you for saving us.‖It's hardly much of a thank-you, / but please take my granddaughter as your bride.‖She's a grandchild I raised with great care, / she's grown up good-natured. / Come to think of it, when this child was little.... -->
@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}おじいちゃん！
やめてよ､もう､はずか⅛しいじゃない！
<!-- lit: Grandpa! / Stop it already, it's embarrassing! -->
‖‖

{left}{close_box}{unload_portrait}{pause 24}\
@left Seliph
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** ･･･ごめんなさいセリス様､
みっともない所を見せてしまって･･･
でもセリス様さえ良かったら私･･‖
<!-- lit: ...I'm sorry, Lord Seliph, / for showing you such an unseemly side... / But if it's alright with you, Lord Seliph, I.. -->

**Seliph:** {font_0}や､やめてください･･･､
ぼ､ぼくはまだそんな･････
<!-- lit: St-please stop... / I-I'm not yet at that kind of..... -->
<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {pause 16}{font_0}あはは､セリス様
冗談ですよ､じょ･う･だ･ん！
ふふ､あかくなっちゃって､かわいい♥{wait_press}
<!-- lit: Ahaha, Lord Seliph, / it's a joke, a j-o-k-e! / Hehe, turning all red, how cute♥ -->
**Seliph:** {scroll_all}
････
<!-- lit: .... -->
{right}{pause 16}{close_box}{unload_portrait}{pause 16}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}わしは本気じゃよ
<!-- lit: I'm serious, you know. -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}うーん､困ったなぁ･･･
<!-- lit: Hmm, what a predicament... -->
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
<!-- lit: We people of Isaach / look up to and adore Lord Seliph.‖Lord Seliph's father / saved Prince Shannan. / That debt of gratitude, we will never forget! -->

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
<!-- lit: Prince Shannan is our hope, you know. / If only the divine sword Balmung / returns to the Prince's hand,‖there's nothing to fear from those Empire bastards. / From this country, / we'll drive them out down to the last man! -->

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
<!-- lit: In other countries, / child hunts are being carried out, I hear...‖Isaach has been liberated thanks to you all, / but / the world is still in darkness...‖People suffering under the Empire's tyranny / are waiting for Lord Seliph's help.‖Please, even a day sooner, / return to Grannvale! -->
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
<!-- lit: Lord Seliph of the Liberation Army / is the rightful heir to Grannvale, isn't he?‖If so, / you'll help us too, won't you!‖In thanks, I'll present you with this Skill Ring. / Please, do your best! -->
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
<!-- lit: Curse you, rebel rabble! / Do not / underestimate the Grannvale Empire! -->

### Battle Harold
<!-- trigger: Combat: anyone vs Harold; once -->

#### `HaroldBattleQoute`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHarold
{font_0}くっ･･･
たかが反乱軍ごとき！
<!-- lit: Kuh... / Mere rebels like you! -->
{wait_press}

### Battle Iuchar
<!-- trigger: Combat: Iuchar vs anyone -->

#### `IucharBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iuchar
{font_0}ふふふ･･･
私に勝てる者などいない
<!-- lit: Heh heh heh... / There is no one who can defeat me. -->
‖

私の手にかかって死ねる事を
喜ぶがいい
<!-- lit: Rejoice in being able to die / at my hand. -->
{wait_press}

### Battle Iucharba
<!-- trigger: Combat: Iucharba vs anyone -->

#### `IucharbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iucharba
俺様の城はわたさねえぞ！
反乱軍どもめ､
ぶちのめしてやる！{wait_press}
<!-- lit: I won't hand over my castle! / You damn rebels, / I'll beat you to a pulp! -->

### Battle Iuchar-Danann
<!-- trigger: Combat: Iuchar vs Danann -->

#### `IucharDanannBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Danann
@right Iuchar
**Danann:** {font_0}くっ､ヨハン･･･
つまらぬ女にだまされおって！
<!-- lit: Kuh, Iuchar... / To be deceived by a worthless woman! -->
**Iuchar:** {pause 16}{font_0}ふっ･･･私は愛に生きると誓ったのだ
許せよ､父上･･･
<!-- lit: Heh... I swore to live for love. / Forgive me, Father... -->
{wait_press}
**Danann:** {scroll_all}
{font_0}ば､ばかめ･･･
<!-- lit: Y-you fool... -->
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
<!-- lit: You're Iucharba! / To defy your own parent— / what on earth do you think you're doing!! -->
**Iucharba:** {pause 16}{font_0}すまねぇな
だが俺はもう悪事に手をかすのは
まっぴらなんだよ‖‖
<!-- lit: Sorry about that. / But I'm sick and tired of lending a hand / to your dirty deeds. -->

親父､悪く思うなよ
<!-- lit: Old man, don't hold it against me. -->
‖

**Danann:** {font_0}く､くそ･･･ヨハルヴァ！
<!-- lit: D-damn it... Iucharba! -->
{wait_press}

### Battle Iuchar-Iucharba
<!-- trigger: Combat: Iuchar vs Iucharba -->

#### `IucharIucharbaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Iuchar
@right Iucharba
**Iuchar:** {font_0}ふっ､ヨハルヴァか､
おろかな弟をもって私は悲しいぞ
<!-- lit: Heh, so it's Iucharba. / I am sad to have such a foolish younger brother. -->
**Iucharba:** {pause 16}{font_0}バカなのは貴様の方だが､まあいいや､
いつかこんな日がくると思っていたぜ！
今日こそ決着をつけてやろう！{wait_press}
<!-- lit: You're the one who's the idiot, but whatever. / I knew a day like this would come someday! / Today of all days, let's settle this! -->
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
<!-- lit: W-wait, [Larcei/Creidne]! / I don't want / to fight with you! -->

### Battle Larcei-Iuchar
<!-- trigger: Combat: Larcei vs Iuchar -->

#### `LarceiCreidne_IucharBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Iuchar
<!-- direction: Iuchar on the right. -->
{font_0}ま､待ってくれ､{child_name Larcei}！
私はお前とは戦いたくない！
<!-- lit: W-wait, [Larcei/Creidne]! / I do not wish to fight with you! -->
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
<!-- lit: Y-you are Sigurd's brat! / D-damn it! My father's grudge, / I'll make you feel it!! -->
**Seliph:** {pause 16}{font_0}ダナン王･･･あなたの支配によって
多くの人々が苦しみ､死んでいった
今こそ､その報いを受けるときだ{wait_press}
<!-- lit: King Danann... through your rule, / many people suffered and died. / Now is the very time to receive that retribution. -->

### Battle Schmidt
<!-- trigger: Combat: Schmidt vs anyone -->

#### `SchmidtBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueSchmidt
{font_0}ダナン様のご命令だ
貴様らをこれ以上､
行かせはせんぞ！{wait_press}
<!-- lit: It is Lord Danann's command. / Any further than this, / I will not let the likes of you pass! -->

## Deaths
<!-- trigger: Defeated -->

### Death Danann
<!-- trigger: Defeated: Danann -->

#### `DeathQuote/Gen2EnemyNPC/Danann`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDanann
{font_0}ぐふ･･･
アルヴィス陛下･･･
<!-- lit: Guh... / Your Majesty Arvis... -->
{pause 200}\

### Death Harold
<!-- trigger: Defeated: Harold -->

#### `DeathQuote/Gen2EnemyNPC/Harold`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHarold
{font_0}ぐわ･･･なぜだ･･････
こんな寄せ集めの兵に
敗れるのか･･･！？{pause 200}\
<!-- lit: Guwah... Why...... / To a ragtag bunch of soldiers like this / am I defeated...!? -->

### Death Iuchar
<!-- trigger: Defeated: Iuchar -->

#### `DeathQuote/Gen2EnemyNPC/Iuchar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Iuchar
{font_0}ああ､反乱軍ごときに
敗れるとは･･･{child_name Larcei}､
わが愛は､永遠なり･･･{pause 200}\
<!-- lit: Ah, to be defeated by the likes of / a rebel army..., / my love is eternal... -->

### Death Iucharba
<!-- trigger: Defeated: Iucharba -->

#### `DeathQuote/Gen2EnemyNPC/Iucharba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Iucharba
{font_0}うう･･･{child_name Larcei}･･･
すまねぇ･･･
<!-- lit: Ugh...... / Sorry... -->
{pause 200}\

### Death Schmidt
<!-- trigger: Defeated: Schmidt -->

#### `DeathQuote/Gen2EnemyNPC/Schmidt`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueSchmidt
{font_0}ダナン様･･･お許しを！
<!-- lit: Lord Danann... forgive me! -->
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
