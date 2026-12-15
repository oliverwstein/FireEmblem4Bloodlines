# Chapter 8

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: The Generation 2 world-map song plays; the map fades in and the camera pans east to northern Thracia. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}トラキア半島は二つの顔を持っている｡
<!-- direction: **The north, the Munster district, lights up.** -->
{wait_press}{wm_highlight WMH_Munster}{scroll}

北半島は豊かな大草原に
多くの小王国が分立し､{wm_clear_highlight}‖
<!-- lit: The Thracian peninsula has two faces. In the northern peninsula, many small kingdoms stand apart on rich great grasslands, -->

<!-- direction: The camera pans south; **Thracia lights up** on the second line, and later a marker runs from Thracia north to Munster. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

南半島は険しい山々と不毛の大地に
{wm_highlight WMH_Thracia}竜騎士で知られるトラキア王国がある｡‖
<!-- lit: In the southern peninsula, on steep mountains and barren land, there is the Kingdom of Thracia, known for its dragon knights. -->

蛮勇をもって知られるトラキアは､
{wait_press}{wm_clear_highlight}{scroll}

{wmm [148, 100], WMM_Slot6, WMM_ThraciaToMunster}北の豊かな土地を手にいれるため
過去より何度も侵入をくり返してきたが{wait_press}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Thracia, known for its rash valor, has since long ago repeated incursions many times in order to take the rich land of the north, but -->

<!-- direction: The camera pans back north. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: A marker for Leinster Castle appears at the start of the script. -->
{wmm [132, 28], WMM_Slot0, WMM_LeinsterCh08}{font_0}レンスター王家の抵抗によって
失敗をくりかえしてきた｡‖
<!-- lit: Through the resistance of the Leinster royal house, it has kept failing. -->

イード砂漠でレンスター軍を壊滅させ､
{clear_wmm WMM_Slot0}{font_0}ようやく野望は達成されたかに見えたが‖
<!-- lit: Having annihilated the Leinster army in the Aed desert, at last it seemed that its ambition had been achieved, but -->

<!-- direction: Bloom's portrait fades in at the start and fades out after the end. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot1, [72, 48]}{font_0}フリージ家のブルーム公子が
大軍をもってこの地方を制圧､‖

以後､北トラキア王国として
帝国の支配下におかれたのである｡{wm_fade_out_portrait WM_PortraitSlot1}‖
<!-- lit: The Frisia house's Prince Bloom, with a great army, subdued this region, and thereafter, as the Kingdom of North Thracia, it was placed under the Empire's rule. -->

{font_0}それから十数年､
野心家のトラバント王も‖

帝国の武力の前には
なんら手出しのしようもなく､‖
<!-- lit: For ten-odd years after that, even the ambitious King Travant, before the Empire's military force, having no way of laying a hand on it at all, -->

不思議な平和が保たれていた｡
<!-- lit: A strange peace was kept. -->
‖

しか⅛し､
解放軍による王都アルスターの制圧は‖

この地方の微妙なバランスに
変化を与えた｡‖
<!-- lit: But the Liberation Army's seizure of the royal capital Ulster gave change to this region's delicate balance. -->

<!-- direction: Ulster and Leinster are marked and Seliph's portrait fades in; then Connacht is marked and Bloom's portrait fades in. -->
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [64, 8]}{pause 2}{wmm [108, 92], WMM_Slot0, WMM_UlsterCh08}{pause 4}{font_0}アルスター城､レンスター城は
{pause 4}{wmm [132, 28], WMM_Slot6, WMM_LeinsterCh08}{pause 4}{font_0}セリスの解放軍が支配し､{pause 4}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}‖
<!-- lit: Ulster Castle and Leinster Castle are ruled by Seliph's Liberation Army, and -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot2, [192, 24]}{pause 2}{wmm [188, 20], WMM_Slot0, WMM_Connacht}{font_0}コノート城ではアルスターから
落ち延びたブルーム王が兵を集め､{clear_wmm WMM_Slot0}‖
<!-- lit: In Connacht Castle, King Bloom, who has fled from Ulster, gathers troops, and -->

<!-- direction: Ishtar's portrait fades in and a marker appears over Munster. -->
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot3, [128, 40]}{pause 2}{wmm [172, 68], WMM_Slot0, WMM_Munster}{font_0}マンスター城では雷神の異名で知られる
イシュタル王女が､{clear_wmm WMM_Slot0}‖
<!-- lit: In Munster Castle, Princess Ishtar, known by the epithet of the thunder god, -->

{font_0}トラキアに対する守りを固め､
<!-- lit: strengthens the defence against Thracia, -->
‖

<!-- direction: Travant's portrait fades in and a marker appears over Meath. -->
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot4, [184, 96]}{pause 2}{wmm [164, 116], WMM_Slot0, WMM_Meath}{font_0}トラキア領ミーズでは
国王トラバントが､{clear_wmm WMM_Slot0}‖

前線司令官のマイコフ将軍とともに､
不気味な沈黙を守っていた‖
<!-- lit: In Meath, in Thracian territory, King Travant, together with General Maikov the front-line commander, was keeping an eerie silence. -->

人々の願いはただ一つ､
‖

この地方が
再びレンスター王家の支配に戻ること｡‖
<!-- lit: The people's wish was only one: that this region return again to the Leinster royal house's rule. -->

<!-- direction: All four portraits fade out. -->
そして､戦いの幕は上がった｡
<!-- lit: And the curtain of battle rose. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}

## The Opening
<!-- act: Connacht -->
<!-- trigger: Chapter start -->
<!-- setting: INT. CONNACHT CASTLE — HALLWAY -->

### Connacht: Bloom and Banba
#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bloom
@right Banba
**Bloom:** {font_0}くそっ､反乱軍のヤツらめ
いいきになりおって
‖

ヴァンパよ､おまえたちまで
逃げ帰るとは､みそこなったぞ
<!-- lit: Damn those rebel fellows, getting so pleased with themselves. Banba, even you all running back home, I misjudged you. -->
**Banba:** {pause 16}はっ､申し訳ございません
ですが､もうご心配にはおよびません
‖‖

すでに
ムハマド将軍の軍団はアルスターに､
‖

オーヴォ将軍の騎士団は
レンスターに向けて進撃しており､
われわれも､いまから出撃いたします‖
<!-- lit: Yes, sir. I have no excuse. But you need no longer worry. Already General Muhano's corps is advancing on Ulster, General Ovo's corps is advancing toward Leinster, and we too sortie from now. -->

**Bloom:** そうか･･･頼ん⅛だぞ
ところで､トラキアのトラバント王は
どうした､まだ救援にはこないのか\
<!-- lit: I see. I'm counting on you. By the way, what of King Travant of Thracia? Is he still not coming to our relief? -->
**Banba:** {pause 16}はい､何度も援軍の要請を
出しているのですが･･･
<!-- lit: Yes, I have made requests for reinforcements many times, but... -->
{wait_press}
**Bloom:** {scroll_all}
くっ･･･やつめ､
いったいどういうつもりだ
<!-- lit: Ngh... that fellow. What on earth does he intend? -->
**Banba:** {pause 16}トラバント王は野心家です
信用するのは危険かと･･･
<!-- lit: King Travant is an ambitious man. I think it dangerous to trust him... -->
{wait_press}
**Bloom:** {scroll_all}
そうだな
ヤツの力をか⅛りずとも
反乱軍の制圧はできる‖

ヴァンパ､フェトラ､エリウ､出ろ
こんどこそ､ヤツらの首をあげてこい！
<!-- lit: That's so. Even without borrowing his strength, suppressing the rebel army can be done. Banba, Fotla, Eriu, go out. This time bring back their heads! -->
**Banba:** {pause 16}はっ､かならずや！
<!-- lit: Yes, sir, without fail! -->
{wait_press}

### Munster: Ced and a Civilian
#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** {child_name Ced}様､一体いつになったら
マンスターは我々の手に戻るのですか
‖

ブルーム王の支配に苦しめられ
私たちはもう限界です！
<!-- lit: Lord Ced, when on earth will Munster come back into our hands? Tormented by King Bloom's rule, we are already at our limit! -->
**Ced:** {pause 16}希望をすててはだめです
セリス様の解放軍は
すぐそこまで来ている‖‖

あと少しのがまんだと
皆に伝えてください
‖

きっと自由はきます
私を信じて下さい！
<!-- lit: You must not throw away hope. Lord Seliph's Liberation Army is coming, right up close. Please tell everyone it is only a little more endurance. Freedom will surely come. Please believe me! -->
{wait_press}

### Meath: Travant and Arion
#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Travant
**Arion:** 父上､ブルーム王が
救援をもとめてきました
‖

帝国は反乱軍に､
レンスター城､アルスター城を
奪われたようです\
<!-- lit: Father, King Bloom has come seeking relief. The Empire seems to have had Leinster Castle and Ulster Castle taken from it by the rebel army. -->
**Travant:** {pause 16}セリスとかいう､
シグルドの小せがれか･･･
‖‖

あんな子供相手に苦戦するとは､
ブルームもおいぼれたか
アリオーンよ､ヤツらなどほおっておけ‖
<!-- lit: The one called Seliph, Sigurd's little brat? To struggle against a child like that, has Bloom grown senile too? Arion, leave them alone. -->

<!-- speaker: Travant (Beat 3b) -->
帝国軍と反乱軍を戦わせておいて､
両者が弱ったところを､
我がトラキア軍が叩く‖
<!-- lit: Make the Imperial army and the rebel army fight, and when both have weakened, our Thracian army strikes. -->

**Arion:** やはり･･･
そうではないかと思っていました
父上はまだあのときのことを･･･\
<!-- lit: As I thought... I was thinking that might be so. Father, you still ... that time... -->
**Travant:** {pause 16}忘れてたまるか！
‖‖

レンスターの騎士団を砂漠にほうむり､
ようやくトラキア半島の制圧を
なしえたかと思ったのに､‖

ブルームのヤツがよこどりしおった
あのときの腹立たしさは､今も忘れぬ
<!-- lit: Forget it? I won't! Having buried the Leinster knights in the desert, I thought I had at last achieved the conquest of the Thracian peninsula, and that fellow Bloom snatched it. The anger of that time I do not forget even now. -->
‖

**Arion:** グランベルと正面から戦えるほど､
われらには力がない
･･･父上のおきもち､おさっしします\
<!-- lit: We do not have the strength to fight Grannvale head-on. ... I understand your feelings, Father. -->
**Travant:** {pause 16}トラキア半島の統一はわれらが悲願
民をまず⅛しさから救うためには
北の豊かな土地が必要なのだ‖‖

われらがハイエナとさげすまれ､
‖

それでもなお他国に雇われて
戦ってきたのは､
それしか生きる道がなかったから‖
<!-- lit: The unification of the Thracian peninsula is our cherished wish. To save the people first from poverty, the rich land of the north is necessary. That we were scorned as hyenas and, even so, kept on fighting, hired by other countries, was because there was no other way to live. -->

アリオーン､俺は長い間がまんしてきた
だが､いまこそ立ち上がるときだ
‖

トラキアの運命は､
この一戦で決まるとおもえ
<!-- lit: Arion, I have endured for a long time. But now is the time to rise. Think that Thracia's fate is decided by this one battle. -->
‖

**Arion:** はっ･･･
<!-- lit: Yes... -->
{wait_press}

### Ulster: Lewyn and Seliph
#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､なにやら雲行きが怪しいな
レンスターの守りは大丈夫か
<!-- lit: Seliph, somehow the way the clouds are going looks suspicious. Is Leinster's defence all right? -->
**Seliph:** {pause 16}けっして十分だとはいえません
援軍を出すべきでしょうか
<!-- lit: I cannot say it is by any means sufficient. Should we send reinforcements? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
うむ､コノートのブルーム王もこのまま
手をこまねいてはいないだろう
‖

それに､マンスターの市民たちも
助けを求めているという
軍事行動は早い方がよい\
<!-- lit: Hm, King Bloom of Connacht too will probably not sit with folded arms as things are. Besides, they say the citizens of Munster are also seeking help. It is better that military action be early. -->
**Seliph:** {pause 16}わか⅛りました
ただちに出撃いたしましょう
<!-- lit: Understood. Let us sortie at once. -->
{wait_press}

## Connacht's Army

### The Charges
<!-- trigger: Turn 1, Connacht phase (one charge per Connacht group) -->
<!-- direction: One box with the speaker's portrait on the right. -->

#### `MuhanoCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right DialogueMuhano
<!-- direction: Muhano on the right. -->
反乱軍など恐れるな！　
アルスター城を取り戻せ
‖

命令に従わぬ者は､首をはねる､
よいな！　
ヤツらを皆殺しにするのだ！{wait_press}
<!-- lit: Do not fear things like the rebel army! Take Ulster Castle back. Those who do not obey orders, I cut off their heads, understood? Massacre them all! -->

#### `OveCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right DialogueOve
<!-- direction: Ovo on the right. -->
{font_0}よし､準備はととのった
レンスターまで､一気に駆け抜ける
ムハマド将軍の部隊におくれをとるな！{wait_press}
<!-- lit: Good, preparations are complete. We will ride through to Leinster in one go. Do not fall behind General Muhano's unit! -->

#### `BanbaCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Banba
<!-- direction: Banba on the right. -->
{font_0}いよいよだねぇ
フェトラ､エリウ､行くわよ
今度こそ､しくじるんじゃないよ{wait_press}
<!-- lit: At last, isn't it. Fotla, Eriu, let's go. This time, don't botch it. -->

### Febal and Asaello
<!-- trigger: Turn 3, Connacht phase -->

#### `FebalAsaello_Spawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Febal
@right Bloom
**Febal:** {font_0}ブルーム王､俺になにか用か
<!-- lit: King Bloom, do you want something with me? -->
**Bloom:** {pause 16}おおっ､{child_name Febal}､よく来てくれた
待っておったぞ
<!-- lit: Oh, Febal, you came well. I was waiting for you. -->
{wait_press}
**Febal:** {scroll_all}
俺はいそがしい
用があるならさっさと言え！
<!-- lit: I'm busy. If you have business, say it quickly! -->
**Bloom:** {pause 16}ぐ･･･いや･･･他でもないが
ちょっと仕事を頼みたいのだ
<!-- lit: Ugh... no... it is nothing else, but I want to ask you for a little job. -->
{wait_press}
**Febal:** {scroll_all}
仕事･･･？
<!-- lit: A job...? -->
**Bloom:** {pause 16}うむっ､反乱軍のちんあつに
手をか⅛してほしいのだ
<!-- lit: Yes. I want you to lend a hand to the suppression of the rebel army. -->
{wait_press}
**Febal:** {scroll_all}
断る･･･俺は傭兵だが､
汚い仕事はしない
<!-- lit: I refuse. I am a mercenary, but I do not do dirty work. -->
**Bloom:** {pause 16}だが､おまえは金がほしいのだろう
みなしごを大勢世話しているときいた
‖‖

おまえの妹も金がほしくて
盗みを働いているというではないか
妹を盗賊にしておいてよいのか‖
<!-- lit: But you want money, don't you. I heard you look after many orphans. And your sister too, wanting money, is committing theft, they say. Is it all right to leave your sister a thief? -->

**Febal:** {child_name Patty}は･･･
子供達のために無理してる･･･
金は･･･確かにほしい･･･\
<!-- lit: Patty... is overextending herself for the children. Money... I certainly want it. -->
**Bloom:** {pause 16}ならば迷うことはあるまい
セリスの首をあげてくれれば
好きなだけ金をやる､妹も喜ぶだろう{wait_press}
<!-- lit: Then you have nothing to hesitate about. If you take Seliph's head for me, I will give you as much money as you like, and your sister will be glad too. -->
**Febal:** {scroll_all}
･･･わかった
バカなことだが仕方がない･･･
今度だけは手伝ってやろう･･･{wait_press}
<!-- lit: ...All right. It's a foolish thing, but it can't be helped. Just this once I will help you. -->

### Ishtar
<!-- trigger: Turn 5, Connacht phase -->

#### `IshtarSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ishtar
@right Bloom
**Ishtar:** 父上､お呼びとか､
なんのご用でしょう
<!-- lit: Father, I hear you have summoned me; what business is it? -->
**Bloom:** {pause 16}おおっ､イシュタル､やっと来たか
解放軍が攻めてくるのだ
おまえの力がほしい､わしを守ってくれ{wait_press}
<!-- lit: Oh, Ishtar, at last you've come. The Liberation Army is attacking. I want your strength; protect me. -->
**Ishtar:** {scroll_all}
これは､父上のお言葉とも思えません
反乱軍ごときに
何をあわてていらっしゃるのです\
<!-- lit: I cannot think these are words of Father's. Why are you flustered by the likes of a rebel army? -->
**Bloom:** {pause 16}だがな､すでにおまえの兄の
イシュトーも討たれ
その上､{child_name Tine}まで失った‖‖

ヴァンパ三姉妹もあてにはならぬ
この上はおまえの力を
借りるしかないのだ‖
<!-- lit: But, you see, your brother Ishtoh too has already been killed, and moreover I have lost even Tine. The Banba sisters too are not to be relied on. From here on there is nothing for it but to borrow your strength. -->

**Ishtar:** わか⅛りました､では､
私にトールハンマーをお与えください
‖

それさえあれば､
私一人でも敵を全滅させてみせます
<!-- lit: Understood. Then please give me Thor's Hammer. If I have only that, I will show you that I can annihilate the enemy even alone. -->
**Bloom:** {pause 16}な､なに？　トールハンマーだと･･･？！
うむむ､わかった･･･もって行け･･･
ただ⅛し､まちがいなくやってくれよ{wait_press}
<!-- lit: Wh-what? Thor's Hammer, you say? Hmm... all right. Take it and go. But do it without mistake. -->
**Ishtar:** {scroll_all}
わかっています､おまかせ下さい
<!-- lit: I know. Please leave it to me. -->
{wait_press}

### Ishtar Is Taken Away
<!-- trigger: Defeated: Ishtar, or Turn 12, Connacht phase (if Ishtar is alive) -->

#### `IshtarLeave`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}イシュタルよ､
私とともにバーハラへ戻れ
おまえはこんなところで死んではならぬ\
<!-- lit: Ishtar, return to Belhalla together with me. You must not die in a place like this. -->
**Ishtar:** {pause 16}あっ､ユリウスさま･･･
でも､どうして･･･
<!-- lit: Ah, Lord Julius... but why... -->
{wait_press}
**Julius:** {scroll_all}
私にはおまえが必要だ
私の力になってくれ
<!-- lit: I need you. Become my strength. -->
**Ishtar:** {pause 16}は､はい！　喜んで･･･ユリウスさま
<!-- lit: Y-yes! Gladly... Lord Julius. -->
{wait_press}

## Patty and Febal
<!-- trigger: Talk: Patty ↔ Febal; Talk: Daisy ↔ Asaello -->

#### `PattyDaisy_FebalAsaelloTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Febal
<!-- speaker: Patty / Daisy -->
**Patty:** {font_0}おにいちゃん！？
こんなところで何してるのよ
‖

まさかブルームに
雇われてるのじゃないでしょうね！
<!-- lit: Big brother?! What are you doing in a place like this?! You aren't hired by Bloom, are you?! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}？
おまえこそどうして反乱軍に！？
<!-- lit: [Patty/Daisy]? Why are you of all people in the rebel army?! -->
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
<!-- lit: Of course to save everyone! Together we'll combine our strength and defeat King Bloom. Big brother, did you forget? The children's parents were killed by the Imperial army! Cooperating with that Imperial army—Big brother, what on earth are you thinking?! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}･･･すまん
おまえの言うとおりだ
俺･･･どうか⅛してた{wait_press}
<!-- lit: [Patty/Daisy]... I'm sorry. It's just as you say. I... wasn't in my right mind. -->
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
はんせいだけなら誰でもできるわ
悪いと思うならお兄ちゃんも協力してよ
みんなで平和をとりもどすの！\
<!-- lit: Anyone can just feel sorry. If you think it's wrong, Big Brother, help us too! Together we'll bring back peace! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}わかったよ､{child_name Patty}
しか⅛しおまえ､なんだか変わったなぁ･･･
<!-- lit: Got it, [Patty/Daisy]. Still, you've somehow changed, huh... -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
ふふっ･･･まあね･･･
<!-- lit: Hehe... Well, yeah... -->
{wait_press}

## Connacht Seized
<!-- trigger: Seize: Connacht -->

#### `ConnachtSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}どうやら帝国の勢力はついえたようだな
残った兵士達もコノートの陥落をきいて
敗走したようだ\
<!-- lit: Apparently the Empire's power has collapsed. The soldiers who remained also seem to have fled in defeat on hearing of Connacht's fall. -->
**Seliph:** {pause 16}ではマンスターの解放も
すぐに実現できますね
<!-- lit: Then the liberation of Munster too can soon be realized. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだと良いのだがな
問題はトラキアだ･･･
<!-- lit: It would be good if that were so. The problem is Thracia... -->
**Seliph:** {pause 16}しか⅛しトラキアは中立を保っています
われらに敵対するとは思えないのですが
<!-- lit: But Thracia is keeping neutrality. I cannot think it will be hostile to us. -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえはトラバント王をしらないから
そんなことがいえる､リーフ王子は
トラバントに両親と姉を殺された‖

それも騎士にあるまじき卑劣な方法でな
油断してはならぬ､
ヤツはきっと何かたくらんでいる･･･{wait_press}
<!-- lit: You can say such a thing because you do not know King Travant. Prince Leif had his parents and elder sister killed by Travant, and by a base method unbecoming of a knight. You must not let down your guard; that fellow is surely plotting something... -->

## Meath Moves on Munster
<!-- act: Meath -->

### Travant Sends Altena
<!-- trigger: Any turn, Munster phase; once Connacht is seized -->

#### `MeathSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: Heh heh heh... so Bloom is dead. The Empire's power is swept away with that. Good, now is the chance. As a start, we take Munster. Altena, together with Coulter, conquer Munster. If there are any who resist, no mercy is needed even for citizens. Massacre them all! -->
**Altena:** {pause 16}お待ちください､父上！
敵が帝国ならば喜んで戦いますが､
無力な民を殺すなど無意味なことです‖‖

解放軍とは協力しあえるはず
なぜ戦わねばならぬのです！
<!-- lit: Please wait, Father! If the enemy is the Empire I will gladly fight, but killing powerless people is a meaningless thing. We should be able to cooperate with the Liberation Army. Why must we fight? -->
‖

**Travant:** アルテナ！　わしに説教するつもりか
おまえはわしの言うとおりにすればよい
口答えは許さんぞ！\
<!-- lit: Altena! Do you mean to preach to me? You have only to do as I say. I do not permit talking back! -->
**Altena:** {pause 16}しか⅛し･･･
<!-- lit: But... -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Arion
アルテナ､父上の言われるとおりにしろ
私と父上は次の戦いに備えて
国にもどらねばならん‖

前線を守るのはおまえしかいないのだ
<!-- lit: Altena, do as Father says. Father and I must return to the country to prepare for the next battle. There is no one but you to defend the front line. -->
**Altena:** {pause 16}兄上･･･わか⅛りました･･･
<!-- lit: Brother... I understand. -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
わかったならグズグズするな！　行け！！
<!-- lit: If you understand, don't dawdle! Go! -->
{wait_press}

### Travant Returns Home
#### `MeathSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Arion
**Travant:** {font_0}アルテナめ､やっと出撃したか･･･
なんという気の強い娘だ
‖

あれの母親も､気丈な女だった
血は争えんな
<!-- lit: That Altena, she has sortied at last. What a strong-willed daughter. Her mother too was a strong-willed woman. Blood will tell. -->
**Arion:** {pause 16}父上､アルテナに悪気はないのです
どうか､大目に見てやってください
<!-- lit: Father, Altena means no harm. Please overlook it. -->
{wait_press}
**Travant:** {scroll_all}
わかっておる！
アリオーン､トラキア本城にもどるぞ
‖

大軍を率いて､
一気に半島を制圧するのだ
‖

マイコフ､{right}{close_box}{unload_portrait}
<!-- lit: I know! Arion, we return to the Thracian main castle. Leading a great army, we conquer the peninsula in one go. Maikov, -->
@right DialogueMaikov
<!-- direction: Maikov is now on the right. -->
**Travant:** ミーズ城はお前にまかせる
アルテナとともに､
我らがもどるまで死守せよ！\
<!-- lit: I entrust Meath Castle to you. Together with Altena, defend it to the death until we return! -->
**Maikov:** {pause 16}はっ､か⅛しこまりました
<!-- lit: Yes, sir, understood. -->
{wait_press}

### Munster's Civilians
#### `MeathSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** {child_name Ced}様､大変です！　ミーズの城から
トラキアの竜騎士団が出ました
この城に向かっています\
<!-- lit: Lord Ced, it is serious! The Thracian dragon-knight corps has come out of Meath Castle. It is heading for this castle. -->
**Ced:** {pause 16}えっ？　ようやく帝国の支配から
街を取り返したというのに､
今度はトラキアが！？‖‖

トラバント王がついに
本性をあらわしたのか！
<!-- lit: What? Even though we had at last taken the town back from the Empire's rule, now it is Thracia!? Has King Travant at last shown his true nature? -->
‖

**Civilian2:** 解放軍はまだ河をわたっていません
私たちはいったい
どうすればよいのでしょう\
<!-- lit: The Liberation Army has not yet crossed the river. What on earth should we do? -->
**Ced:** {pause 16}あなたたちはコノートへ逃げて下さい
しばらくの間なら､
私一人で敵をくい止めます{wait_press}{left}{scroll_all}
<!-- lit: Please flee to Connacht, all of you. For a short while, I can hold the enemy back alone. -->

{close_box}{unload_portrait}
@left CivilianYoungWoman
<!-- speaker: Young Woman -->
{child_name Ced}様､それは無理です
一人でくいとめるなんて､そんなこと･･･
それではあなたが死んでしまいます\
<!-- lit: Lord Ced, that is impossible. Holding them back alone, such a thing... then you will die. -->
**Ced:** {pause 16}もとより覚悟の上
でも､心配はいらない
そうはむざむざとやられないよ‖‖

さあ､もう時間がない
早く行って下さい！
<!-- lit: I was prepared from the start. But no need to worry, I will not be done in so easily. Now, there is no more time. Please go quickly! -->
‖

<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {child_name Ced}様･･･
<!-- lit: Lord Ced... -->
{wait_press}

### Coulter Against Altena
<!-- trigger: Any turn, Meath phase; once Altena is on the mountain -->

#### `CoulterCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Coulter
@right Altena
**Coulter:** {font_0}アルテナ様､いかがなさいました？
マンスター城は目前です
すぐに攻撃を始めましょう\
<!-- lit: Lady Altena, what has happened? Munster Castle is before our eyes. Let us begin the attack at once. -->
**Altena:** {pause 16}まて､コルータ･･･
相手はただの市民ではないか
殺す必要などなかろう‖‖

私が降伏するよう話をする
少し待て！
<!-- lit: Wait, Coulter... the opponent is only citizens, isn't it? There can be no need to kill. I will talk so that they surrender. Wait a little! -->
‖

**Coulter:** そうはいきません
私は国王から固く言われています
‖

アルテナ様がどう言われようとも､
攻撃の手をゆるめてはならぬと
<!-- lit: It will not go that way. I have been firmly told by the king that, whatever Lady Altena may say, I must not loosen the hand of attack. -->
**Altena:** {pause 16}指揮官は私だ
その私の命令がきけぬというのか！
<!-- lit: The commander is I. Do you say you cannot obey my orders? -->
{wait_press}
**Coulter:** {scroll_all}
これは私の部隊です
アルテナ様がおいやなら
ここに残って見ていて下さい‖

われわれだけでまいります
全軍､突撃せよ！
ヤツらを皆殺しにする！\
<!-- lit: This is my unit. If Lady Altena dislikes it, please stay here and watch. We will go by ourselves. The whole army, charge! We will massacre them! -->
**Altena:** {pause 16}ま､まて！　コルータ！！
<!-- lit: W-wait! Coulter!! -->
{wait_press}

## Seliph and Ced
<!-- trigger: Talk: Seliph ↔ Ced -->

#### `Seliph_CedHawkTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Ced
**Seliph:** 勇者{child_name Ced}､
市民達を助けてくれて礼を言います
<!-- lit: Hero Ced, I thank you for saving the citizens. -->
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
<!-- lit: Lord Seliph... I have been waiting. All along, for this time to come. Lord Seliph, please save the world. Many people are in despair. Here in Munster too, many children were captured and sent to Miletos's temple. I could not save the children. I am not a hero. I am only a coward... -->

**Seliph:** {child_name Ced}､それはちがう
私だって一人ではなにもできない
‖

みんなの力があって､
ここまで来たのです
‖

勇者{child_name Ced}､あなたの力がほしい
どうか私に力を与えて下さい
<!-- lit: Ced, that is wrong. Even I cannot do anything alone. It is because of everyone's strength that we have come this far. Hero Ced, I want your strength. Please give me strength. -->
**Ced:** {pause 16}はい､セリス様･･･
どこまでもご一緒にまいります！
<!-- lit: Yes, Lord Seliph... I will go with you wherever it may be! -->
{wait_press}

## Maikov's Reaction
<!-- trigger: Any turn, Meath phase; if Seliph and Ced have talked and Maikov is alive -->

#### `MunsterSavedMaikovReaction`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialogueMaikov
{font_0}マンスター城に反乱軍が到着しただと？
ぐぐっ･･･アルテナ様は
いったいなにをしておられるのだ！‖

やむをえん､全軍､守りを固めよ
トラバント様が戻られるまで
この城を死守するのだ！！{wait_press}
<!-- lit: The rebel army has arrived at Munster Castle, you say? Ngh... what on earth is Lady Altena doing! It cannot be helped. All forces, strengthen the defence. Defend this castle to the death until Lord Travant returns! -->

## Meath Seized: the Ending
<!-- trigger: Seize: Meath -->

### Ending
<!-- trigger: Seize: Meath; Julia's return scene plays first if she was captured -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､トラキア軍は
今まで戦ってきた相手とは全然ちがう
‖

彼らはなんのために､
あれほど必死になって戦うのだろう
<!-- lit: Lewyn, the Thracia army is completely different from the opponents we've fought up to now. For what purpose are they fighting so desperately like that, I wonder? -->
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
<!-- lit: Thracia is an unblessed country. Most of the country is steep mountains, crops can barely be harvested, and even getting enough to eat is not easy. Therefore the men go off to battlefields as mercenaries, and the women too must take on harsh labor. King Travant is without doubt a despicable man, yet he is not fighting solely for his own sake. The reason Thracia's soldiers swear loyalty to the king is that they believe he alone will save them. -->

**Seliph:** そうか･･･
だから彼らはあれほどに･･･
<!-- lit: I see... That's why they are so... -->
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
<!-- lit: However, even so, that does not mean it is right to invade other countries. Travant's justice belongs only to Thracia, and to the people living in peace on the northern peninsula, he is a hateful invader. Seliph, I know it is painful, but we cannot slacken our hand here and now. Destroy the Thracia royal house, and build a peaceful country where all people of this region can help one another. That is the mission given to us. -->
{wait_press}

### Ending: Altena
<!-- trigger: Seize: Meath; if Altena is alive -->

#### `EndingAltena`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Altena
{font_0}ミーズまで落ちた！？
私は･･･まちがっていたのか･･･
兄上･･････{wait_press}
<!-- lit: Even Meath has fallen?! Was I... mistaken...? Brother...... -->

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Ced-Seliph: Ced and Lewyn
<!-- trigger: Talk: Ced → Seliph -->

#### `CedSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ced
@right Seliph
**Ced:** {font_0}あっ､セリス様！？
･･･あなたのお側にいる方は･･･
<!-- lit: Ah, Lord Seliph!? ... the person beside you... -->
**Seliph:** {pause 16}{font_0}やあ､セティ
彼はレヴィンさ､私の軍師なんだよ
<!-- lit: Hey, Ced. He is Lewyn; he is my strategist. -->
{wait_press}
**Ced:** {scroll_all}
<!-- direction: Seliph's portrait is unloaded and Lewyn's loaded on the right. -->
{font_0}レヴィン･･･やはり父上でしたか･･･
<!-- lit: Lewyn... so it was Father, as I thought... -->
{right}{close_box}{unload_portrait}{pause 24}\
@right OldLewyn
<!-- direction: It is Lewyn on the right. -->
<!-- speaker: Lewyn -->
{font_0}セティ､気がついたようだな
久しぶりだな､元気か？
<!-- lit: Ced, it seems you have noticed. It's been a long time. Are you well? -->
{wait_press}
**Ced:** {scroll_all}
元気かではありませんよ！！
ずっと捜していたのです
‖

国を出られて
もう何年になると思うのですか！
<!-- lit: It is not a matter of "are you well"! I have been searching all along. How many years do you think it has been since you left the country! -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そういえばもう何年になるかな
フュリーは元気でいるか？
<!-- lit: Now that you say so, how many years has it been, I wonder. Is Erinys well? -->
{wait_press}
**Ced:** {scroll_all}
{font_0}あなたと言う人は･･･
母上は亡くなりました！
‖

亡くなる前に､
なんとか一目でもお会いしてほしくて
私は父上を捜す旅に出たのです\
<!-- lit: You are the kind of person... Mother has died! Before she died, I wanted somehow for you to meet her even once, so I set out on a journey to search for Father. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そうか･･･フュリーが･･･
それは可哀想な事をした･･･
<!-- lit: I see... Erinys... I did a pitiable thing. -->
{wait_press}
**Ced:** {scroll_all}
父上､あなたは冷たい人だ
母上の死をきいても
涙ひとつ流されない･･･\
<!-- lit: Father, you are a cold person. Even hearing of Mother's death, you do not shed a single tear... -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}･･････
<!-- lit: ...... -->
{wait_press}
**Ced:** {scroll_all}
{font_0}フィーもあなたをうらんでいました
自分からは口をきかないと
決めていたようです‖

父上はごぞんじなのでしょう
なぜ声をかけてやらないのです？
<!-- lit: Fee too was resenting you. She seemed to have decided not to speak first of her own accord. Father, you know, surely. Why do you not call out to her? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}セティ､私には妻も子もいない
そう決めたのだ
おまえもそのつもりでいろ･･･{wait_press}
<!-- lit: Ced, I have no wife and no child. I have decided so. You too, be with that intention... -->
**Ced:** {scroll_all}
父上･･･！？
<!-- lit: Father...!? -->
{wait_press}

### Talk Fee-Ced; Hermina-Hawk
<!-- trigger: Talk: Fee → Ced; Talk: Hermina → Hawk -->

#### `FeeCedTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Ced
**Fee:** {font_0}セティ･･･
セティお兄ちゃんでしょ！
<!-- lit: Ced... You're big brother Ced, aren't you! -->
**Ced:** {pause 16}{font_0}おまえは･･･フィーか！？
どうした！
おまえがなぜここに？{wait_press}
<!-- lit: You... is it Fee!? What happened! Why are you here? -->
**Fee:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: I came to look for you, big brother. Because you left Silesse and have not come back at all! -->
**Ced:** {pause 16}{font_0}すまない･･･
父上を捜すうちに
マンスターに流れ着いたのだが‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: I'm sorry... While searching for Father I drifted ashore in Munster, but the people of this country were so pitiable that I could not go back. -->
‖

**Fee:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: That's just like you, big brother. It's all right; I love a brother like that. -->
**Ced:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: Did you join the Liberation Army? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: Yes, because I wanted to be of help to Lord Seliph. -->
**Ced:** {pause 16}{font_0}そうか･･･
やっぱりおまえも母上の子だな･･･
‖‖

困っている人を見ると
ほうっておけないようだ
<!-- lit: I see. As I thought, you too are Mother's child. When you see a troubled person, you seem unable to leave them alone. -->
‖

**Fee:** {font_0}そういうお兄ちゃんだって･･･
でも､フュリー母さまはかわいそう
わたし､お父さまを許せない！\
<!-- lit: You too, big brother, are like that... But Mother Erinys is pitiable. I cannot forgive Father! -->
**Ced:** {pause 16}父上か･･･あの人は不思議な人だ
いったい何をかんがえているのか･･･
<!-- lit: Father, huh... that person is a strange person. What on earth is he thinking... -->
{wait_press}

#### `HerminaHawkTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hermina
@right Hawk
**Hermina:** {font_0}お兄ちゃん･･･
ホークお兄にいちゃんでしょ！
<!-- lit: Big brother... You're big brother Hawk, aren't you! -->
**Hawk:** {pause 16}{font_0}おまえは･･･フェミナか！？
どうした！
なぜこんなところに？{wait_press}
<!-- lit: You... is it Hermina!? What happened! Why in a place like this? -->
**Hermina:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: I came to look for you, big brother. Because you left Silesse and have not come back at all! -->
**Hawk:** {pause 16}{font_0}すまない･･･
オヤジを捜すうちに
マンスター国に流れ着いたんだけど‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: I'm sorry... While searching for my old man I drifted ashore in the country of Munster, but the people of this country were so pitiable that I could not go back. -->
‖

**Hermina:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: That's just like you, big brother. It's all right; I love a brother like that. -->
**Hawk:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: Did you join the Liberation Army? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: Yes, because I wanted to be of help to Lord Seliph. -->
**Hawk:** {pause 16}{font_0}そうか･･･フェミナは小さいころから
シグルド様にあこがれていたものな
<!-- lit: I see. Hermina has admired Lord Sigurd since she was small, hasn't she. -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､あたしね､
フュリー様のような天馬騎士になるのが
ゆめだったの‖

お兄ちゃん､見ててね
あたし､がんばるからね！
<!-- lit: Yes, you know, it was my dream to become a Pegasus Knight like Lady Erinys. Watch me, big brother. I'll do my best, you know! -->
{wait_press}

### Talk Arthur-Fee
<!-- trigger: Talk: Arthur ↔ Fee -->

#### `ArthurAmid_FeeHerminaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arthur
@right Fee
<!-- speaker: Arthur / Amid -->
**Arthur:** {child_name Fee}{font_0}､気を付けろよ
空を飛べるか⅛らって
一人で行っちゃダメだ\
<!-- lit: [Fee/Hermina], be careful. Just because you can fly in the sky, you mustn't go alone. -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}あら､{child_name Arthur}
心配してくれてるの？
<!-- lit: Oh, [Arthur/Amid], are you worrying about me? -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}ま･･･まあな･･･
<!-- lit: W-well, yeah... -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}ふーん･･･
‖‖

{child_name Arthur}って
他人には関心ない人だと思ってたのに
やさしいところもあるんだ‖

少しだけ見直しちゃった
<!-- lit: Hmm... I thought [Arthur/Amid] was someone who had no interest in other people, yet you have a gentle side too. I've come to think a little better of you. -->
‖

<!-- speaker: Arthur / Amid -->
**Arthur:** {child_name Fee}{font_0}は特別だからな･･･
<!-- lit: Because [Fee/Hermina] is special... -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}えっ･･･？
<!-- lit: Huh...? -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}とにかく､あまり危ないことはするな！
じゃあな･･･
<!-- lit: Anyway, don't do anything too dangerous! See you... -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{child_name Arthur}{font_0}･･･
<!-- lit: [Arthur/Amid]... -->
{wait_press}

### Talk Febal-Seliph
<!-- trigger: Talk: Febal ↔ Seliph -->

#### `FebalAsaello_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Febal
@right Seliph
<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}セリス皇子､すまなかった
許してくれ
<!-- lit: Prince Seliph, I was wrong. Forgive me. -->
**Seliph:** {pause 16}{child_name Febal}{font_0}だね
{child_name Patty}から話はきいた
‖‖

いろいろと事情があったようだね
私は気にしていない
<!-- lit: You're [Febal/Asaello], right? I heard about it from [Patty/Daisy]. It seems there were various circumstances. I don't mind. -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}いや､俺はまちがっていた
帝国にやとわれるなんて
なんてバカな事を･･･俺は恥ずか⅛しい‖

セリス皇子､
このつぐないはさせてもらうか⅛らな
<!-- lit: No, I was mistaken. To be hired by the Empire... what a foolish thing... I am ashamed. Prince Seliph, let me make up for this, you hear? -->
**Seliph:** {pause 16}{font_0}ありがとう{child_name Febal}､よろしくたのむよ
<!-- lit: Thank you, [Febal/Asaello]. I'm counting on you. -->
{wait_press}

### Talk Finn-Leif
<!-- trigger: Talk: Finn → Leif -->

#### `FinnLeifTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Leif
<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ王子､
私達にはこの地方を守る義務があります
‖

苦しい戦いになるでしょうが
ご辛抱下さい
<!-- lit: Prince Leif, we have a duty to protect this region. It will likely be a bitter fight, but please endure it. -->
**Leif:** {pause 16}{font_0}わかっているさ
私はこの日が来るのを
ずっと､ゆめ見ていた‖‖

ブルーム王の圧政から人々を救い
トラキア半島に平和を取り戻すことは
亡き父上の遺志でもある‖

たとえ戦場のつゆと消えようとも
悔いはないさ
<!-- lit: I know. I have long dreamed of this day coming. Saving the people from King Bloom's tyranny and restoring peace to the Thracia Peninsula is also my late father's dying wish. Even if I vanish like dew on the battlefield, I have no regrets. -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
‖

やがては王にもなろうという方が､
そんな軽はずみな事をいっては
なりません！\
<!-- lit: Lord Leif! One who is to become king before long must not speak such reckless words! -->
**Leif:** {pause 16}{font_0}そうだったな､すまない
おまえは帝国のきびしい追求の中で
幼かった私を守り育ててくれた‖‖

自分はたべずとも､
私にはひもじい思いはさせなかった
‖

それがどんなに大変な事か
今になって､ようやくわかるよ
フィン､本当に感謝しているんだ‖
<!-- lit: That's right, I'm sorry. Amid the Empire's harsh pursuit, you protected and raised me when I was little. Even going without eating yourself, you never let me go hungry. Only now do I finally understand how hard that was. Finn, I am truly grateful. -->

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
戦乱にあけくれたトラキア半島の統一は
お父上が生涯のゆめとされた事です‖

どうかお父上のご遺志をお継ぎ下さい
それができる方は
もはや王子しかおられないのです{wait_press}
<!-- lit: Lord Leif, the unification of the war-torn Thracia Peninsula was what your father made his lifelong dream. Please inherit your father's dying wish. The only one who can do that is now Your Highness alone. -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
**Seliph:** {pause 16}{font_0}ユリア？　どうしたんだ？
<!-- lit: Julia? What's wrong? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}なんだか恐ろしいのです
このあたりには
邪悪な気配がただ⅛よっている気がします\
<!-- lit: Somehow I feel frightened. I feel an evil presence drifting around here. -->
**Seliph:** {pause 16}{font_0}えっ？　どういうことだ？
<!-- lit: Huh? What do you mean? -->
{wait_press}{play_sfx2b $F7}\
**Julia:** {scroll_all}
{set_speed 8}{font_0}･･････セリス､気をつけなさい･･･
イシュタルは恐ろしい敵･･･
戦ってはなりません･･･‖
<!-- lit: ......Seliph, be careful... Ishtar is a terrifying foe... You must not fight her... -->

{set_speed DS_Options}\
**Seliph:** {font_0}ユリア！？　･･･どうした！！
<!-- lit: Julia?! ...What's wrong?! -->
{play_sfx2b $E8}{wait_press}
**Julia:** {scroll_all}
{font_0}ハッ･･･わたし･･･いったい何を･･･
<!-- lit: Ah... I... what on earth did I...? -->
**Seliph:** {pause 16}{font_0}ユリア･･･きみは･･･
<!-- lit: Julia... you are... -->
{wait_press}

### Talk Muirne-Seliph: Adjacent
<!-- trigger: Within 1 tile: Muirne and Seliph; after Meath spawns; if neither is married and no player unit died in Gen 2; once -->

#### `MuirneSeliphAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Muirne
@right Seliph
**Muirne:** {font_0}セリスさま･･･
<!-- lit: Lord Seliph... -->
**Seliph:** {pause 16}{font_0}ああ､マナどうしたんだい？
<!-- lit: Ah, Muirne, what's the matter? -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさま､わたし恐いんです
イザークを出るときには
えらそうなことを言ったけど‖

みんなが戦っているのを見ていたら
そのうち､
誰か死んでしまうんじゃないかって･･･\
<!-- lit: Lord Seliph, I'm scared. When we left Isaach I said high-and-mighty things, yet watching everyone fight, I worry that before long someone might end up dying... -->
**Seliph:** {pause 16}{font_0}マナ･･･
<!-- lit: Muirne... -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさまは
あの女魔道士を見ましたか？
あの人､またたくまに姿が消えました‖

何か私たちには想像もつかないような
邪悪な力が働いてるような気がします
<!-- lit: Lord Seliph, did you see that female mage? In the blink of an eye, her figure vanished. I feel as though some evil power beyond anything we can imagine is at work. -->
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
<!-- lit: ...Muirne, to tell the truth, I'm scared too. So scared there are even nights I can't sleep... If I could, I think I'd almost rather run away from this world. Yet you know, Muirne, I won't run away. You saw the people of Ulster and Connacht, didn't you? When we liberated the towns, everyone wept tears of joy for us. That's how terrible the Empire's rule was. We can't leave the world like this. We have a duty to save the people. -->
‖

**Muirne:** {font_0}･･･セリス様ごめんなさい
心配させてしまって､もう大丈夫です
わたしもがんばります‖

でも､絶対に無理はしないでくださいね
死んでしまっては何もならないから･･･
<!-- lit: ...Lord Seliph, I'm sorry. I ended up making you worry; I'm all right now. I will do my best too. But please never push yourself too hard, okay? Because if you die, it will all be for nothing... -->
**Seliph:** {pause 16}{font_0}ありがとうマナ､
私にはきみが必要だ･･･
<!-- lit: Thank you, Muirne. I need you... -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさま･･･
<!-- lit: Lord Seliph... -->
{wait_press}

### Talk Nanna-Ares
<!-- trigger: Talk: Nanna → Ares -->

#### `NannaAresTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Ares
**Nanna:** {font_0}あなたがアレス？
<!-- lit: Are you Ares? -->
**Ares:** {pause 16}{font_0}ああ､そうだが､俺に何か用か？
<!-- lit: Yeah, that's right, but do you have some business with me? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}あなたはエルトシャン王の子と
ききましたが本当ですか？
<!-- lit: I heard that you are King Eldigan's child; is that true? -->
**Ares:** {pause 16}{font_0}そうだが､なぜそんな事をきく？
<!-- lit: That's right, but why do you ask such a thing? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ああっ､やっぱり本当でしたか！
私はナンナ､エルトシャン王の妹
ラケシスの子です！\
<!-- lit: Ah, so it really was true! I am Nanna, the child of Lachesis, King Eldigan's younger sister! -->
**Ares:** {pause 16}{font_0}な､なんだと！？
おば上の子だと言うのか！
<!-- lit: Wh-what did you say?! You mean you're my aunt's child?! -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､母はあなたの事を
ずっと心配していました
‖

レンスターに来たのも
あなたを捜すためだったようです
<!-- lit: Yes, Mother was worried about you all along. Coming to Leinster, too, seems to have been in order to search for you. -->
**Ares:** {pause 16}俺の父上はアグストリアが
戦乱になることを予期されて
‖‖

病弱の母と幼い俺を
レンスターの実家に預けられたそうだ
‖

しか⅛しそのレンスターも
帝国軍に侵略されて
戦火の中で母上は死んだ･･･‖
<!-- lit: My father, foreseeing that Augustria would fall into war, supposedly entrusted my sickly mother and young me to her family home in Leinster. However, that Leinster too was invaded by the Imperial army, and amid the flames of war Mother died... -->

**Nanna:** {font_0}それでジャバ⅛ローに？
<!-- lit: And so by Javarro? -->
**Ares:** {pause 16}{font_0}ああ､ヤツは俺をひろって育ててくれた
俺はヤツの傭兵軍団と共に
世界をわたり歩いてきたのだ{wait_press}
<!-- lit: Yeah, that guy picked me up and raised me. Together with his mercenary band, I've wandered across the world. -->
**Nanna:** {scroll_all}
{font_0}だから会えなかったのね･･･
アレス､ラケシス母様から
預かっていたものがあるの\
<!-- lit: That's why she couldn't meet you... Ares, there is something I was entrusted with by Mother Lachesis. -->
**Ares:** {pause 16}{font_0}うん？　･･･こ､これは？
･･･父上の！？
<!-- lit: Hm? ...Th-this is? ...Father's?! -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}そう､エルトシャン王から
あなたにあてた手紙です
<!-- lit: Yes, it is a letter addressed to you from King Eldigan. -->
**Ares:** {pause 16}{font_0}！　･･････な､なんと･･･
<!-- lit: ! ......Wh-what...! -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ねっ､わかったでしょう
エルトシャン王はシグルド様を
最後まで信頼されていたのよ‖

お二人は真の親友だったと思う
<!-- lit: See, you understand now, don't you? King Eldigan trusted Lord Sigurd to the very end. I think the two of them were true best friends. -->
**Ares:** {pause 16}{font_0}そうだったのか･･･
俺は･･･まちがっていたようだ･･･
<!-- lit: So that's how it was... It seems I... was mistaken... -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}アレス､セリス様を守ってあげて
あなたの力が必要なの！
<!-- lit: Ares, protect Lord Seliph for him. He needs your strength! -->
**Ares:** {pause 16}{font_0}･･･わかったよナンナ
‖‖

おまえには剣を教えてやろう
俺の力､とくとみるがいい
<!-- lit: ...All right, Nanna. I'll teach you the sword. Take a good look at my strength. -->
{wait_press}

### Talk Seliph-Tine
<!-- trigger: Talk: Seliph ↔ Tine -->

#### `Seliph_TineLindaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {child_name Tine}{font_0}､
きみはイシュタル王女を
知っているのか？\
<!-- lit: [Tine/Linda], do you know Princess Ishtar? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､イシュタル様は
わたしを妹のように
可愛がって下さいました{wait_press}
<!-- lit: Yes, Lady Ishtar treated me fondly like a younger sister. -->
**Seliph:** {scroll_all}
彼女を迎えに来た少年は{play_sfx2b $E1}誰なのだろう
<!-- lit: Who could the boy who came to fetch her be, I wonder? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}たぶん･･･ユリウス皇子です
<!-- lit: Probably... it is Prince Julius. -->
{wait_press}{play_song $83}\
**Seliph:** {scroll_all}
{font_0}えっ､ユリウス皇子だって！？
<!-- lit: Huh, Prince Julius, you say?! -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､お二人は愛し合っておられます
だから､イシュタル様を･･･
<!-- lit: Yes, the two of them love each other. So, Lady Ishtar... -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}きみはユリウス皇子を知っているの？
<!-- lit: Do you know Prince Julius? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}バーハラの都で何度かお会いしました
何と言えばよいのか･･･
‖‖

人をひきつける不思議な力と､
･･･氷のような冷たさを持った
恐ろしい方です‖

まるで人間ではないような･･･
<!-- lit: I met him several times in the capital of Belhalla. How should I put it... He is a terrifying person who possesses a strange power that draws people in, and... a coldness like ice. Almost as if he were not human... -->
{wait_press}

## Events

### Amid in the Tree
<!-- trigger: Reaches: Linda's tree (Amid), after Linda has; once -->

#### `AmidOnTree`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left CivilianYoungMan
@right Amid
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}おおっ人間だ！　助かった！！
<!-- lit: Oh, a human being! I'm saved! -->
**Amid:** {pause 16}{font_0}どうしたんです？
<!-- lit: What happened? -->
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
<!-- lit: It's a long story if I tell it, and various things happened, you see. While I was lost, a girl in the Liberation Army called Linda helped me out, but, shamefully enough, I'm lost like this again. -->
**Amid:** {pause 16}{font_0}そうですか､リンダは私の妹です
私はアミ⅛ッド
私に出来る事があればお助けしましょう{wait_press}
<!-- lit: Is that so? Linda is my younger sister. I am Amid. If there is anything I can do, let me help you. -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあ､あんた
リンダちゃんのお兄さんなのかい！
‖

ハハハ！　こんなところで会うなんて
{pause 16}･･･なさけない･･･
<!-- lit: Then you're Linda-chan's big brother! Hahaha! Meeting in a place like this... how pathetic... -->
**Amid:** {pause 16}{font_0}そう落ちこまないで､もう大丈夫､
しばらく私と一緒に行きましょう
敵が現れたら私の後ろに隠れて下さい{wait_press}
<!-- lit: Don't feel so down, it's all right now. Come with me for a while. If enemies appear, please hide behind me. -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･あんた､いいひとだな･･･
しかも兄妹そろって･･･
<!-- lit: ...You're a good person... And both brother and sister together... -->
**Amid:** {pause 16}困った時は､おたがいさまですよ
<!-- lit: When in trouble, we help each other out. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･いい人だ､あんたいい人だぁ･･･
‖

あんたにも､このまよけをやるよ
実はもしもって時の為に
もうひとつ持ってたんだ･･･､へへっ\
<!-- lit: ...You're a good person, you're a good person... I'll give you this charm too. Actually, just in case, I had one more... heheh. -->
**Amid:** {pause 16}{font_0}そうですか､
ありがたくもらっておきます
<!-- lit: Is that so? Then I will gratefully take it. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}よーしっ､俺も帰ったら
アンナと一緒に
あんたらみたいな子供をつくるぞ！\
<!-- lit: All right! When I get back too, with Anna, I'll make kids like you two! -->
**Amid:** {pause 16}{font_0}その前に､この山をこえなくてはね､
さあ行きますよ
<!-- lit: Before that, we have to cross this mountain, right? Come on, let's go. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{right}{close_box}{unload_portrait}
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ちょっと待ってくれよ
俺はあんまり移動力がないんだからな！
<!-- lit: Wait a second! I don't have much movement, you know! -->
{wait_press}

### Fee on the Mountain
<!-- trigger: Reaches: the mountain (Fee); once -->

#### `FeeOnMountain`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: Whew, we've come up to quite a high place, haven't we? I wonder where Big Brother is? Mahnya, are you okay? Can you still fly? After all, you bear the name of my aunt who's called the hero of Silesse; something like this won't break you, right? When peace comes, let's go back to Silesse together. Or else... hehe, maybe I'll go marry some wonderful person. Either way, we have to try just a little harder! -->
{wait_press}

### Leif Near the Mountain
<!-- trigger: Reaches: Altena's mountain (Leif); once -->

#### `LeifNearMountain`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Leif
{font_0}ん？　･･･あそこに見えるのは
トラキアの女竜騎士！
･･･でも､なんだか悲しい目をしている･･･{wait_press}
<!-- lit: Hm? ...What I see over there is a female dragon knight of Thracia! ...Yet somehow she has sad eyes... -->

### Linda in the Tree
<!-- trigger: Reaches: the tree (Linda); once -->

#### `LindaOnTree`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left CivilianYoungMan
@right Linda
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}おおっ人間だ！　助かった！！
<!-- lit: Oh, a human being! I'm saved! -->
**Linda:** {pause 16}{font_0}どうしたの？
<!-- lit: What happened? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}ああ､解放軍に加えてもらおうと思って
旅に出たんだが､道に迷ってしまって･･･
‖

あんた､どうしてこんな山の中に？
<!-- lit: Yeah, I set out on a journey thinking I'd ask to join the Liberation Army, but I got lost... Why are you in the middle of mountains like this? -->
**Linda:** {pause 16}{font_0}わたしはセリス様と共に
平和のために戦ってるのよ
<!-- lit: Together with Lord Seliph, I'm fighting for peace. -->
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
<!-- lit: Then you're someone from the Liberation Army! Hahaha! To meet the Liberation Army in a place like this... It's a pathetic story, but I lost my nerve and was just thinking of going back to the village. My sweetheart Anna is probably worried too... -->
**Linda:** {pause 16}{font_0}そう･･･､
いっしょに戦えたらよかったのに･･･
<!-- lit: I see... It would have been nice if we could have fought together... -->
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
<!-- lit: Well, I'm a ballista soldier and can barely move around, so even if you'd let me join, I would've just dragged you down. Oh right, will you tell me your name? -->
**Linda:** {pause 16}{font_0}わたしはリンダ
<!-- lit: I'm Linda. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}リンダ？
どこかできいた名だな･････
‖

まぁいいや､
あんたにこのまよけをやるよ
俺にはもう必要ないからな\
<!-- lit: Linda? That's a name I've heard somewhere..... Oh well, I'll give you this charm. I don't need it anymore anyway. -->
**Linda:** {pause 16}{font_0}ありがとう･･･
<!-- lit: Thank you... -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあな､がんばりなよ
あんたにナーガのご加護のあらんことを！
<!-- lit: See ya, do your best. May Naga's blessing be upon you! -->
{wait_press}

## Villages and Civilians

### Rescue 1
<!-- trigger: Rescue: civilian 1, 2, 3, 4, 5 or 6 -->

#### `CivilianRescued1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Civilian 1 -->
{font_0}セリス様の解放軍？
やっときてくれたのか！！
<!-- lit: Lord Seliph's Liberation Army? You've finally come for us!! -->
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Civilian 2 -->
{font_0}ありがたい､たすかったぜ！
<!-- lit: Thank goodness, I'm saved! -->
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Civilian 3 -->
{font_0}セリス様､ばんざ～い
<!-- lit: Long live Lord Seliph! -->
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 4 -->
{font_0}ああ､戦士さま･･･
ありがとうございます！
<!-- lit: Ah, warrior... thank you very much! -->
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 5 -->
{font_0}お願いです
{child_name Ced}さまをおたすけください
<!-- lit: Please, save Lord [Ced/Hawk]. -->
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 6 -->
{font_0}トラキアの竜騎士がおそってきます
どうかお気をつけて･･･
<!-- lit: Thracia's dragon knights are attacking. Please be careful... -->
{wait_press}

### Village 1
<!-- trigger: Visit: village 1, 2 or 3 (village 3 by anyone but Asaello) -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: At Munster Castle too, they say the residents are planning a rebellion. The leader is a young mage named [Ced/Hawk]; he seems to be Silessean, and is deeply loved by the people. However, Munster is also being targeted by Thracia—will they be all right, I wonder? -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: Thracia has been targeting this region since long ago. Each time, the Leinster royal house took the holy lance Gáe Bolg in hand and protected us. However, that Gáe Bolg vanished into the Aed Desert along with the lives of Lord Quan, Lady Ethlyn, and Lady Altena... -->
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}トラキアとレンスターは
昔は一つの国だったのです
‖

ところが､いつのころからか
憎み合うようになってしまって･･･
どうして仲良くくらせないのか⅛しら{wait_press}
<!-- lit: Thracia and Leinster were one country long ago. Yet from some time or other they came to hate one another... Why can't they live together on good terms, I wonder? -->

### Village 3: Asaello
<!-- trigger: Visit: village 3 (Asaello) -->

#### `Village3Asaello`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left CivilianYoungMan
@right Asaello
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}うわぁー！
コノートのヒットマン､
アサエロが来たぞ！　みんな逃げろー！‖
<!-- lit: Waaah! Connacht's hitman Asaello is here! Everybody run! -->

{close_box}{unload_portrait}{pause 16}\
**Asaello:** ･････････
<!-- lit: ......... -->
‖

{left}
@left CivilianSmallGirl
<!-- direction: Loads on the left. -->
<!-- speaker: Small Girl -->
･････
<!-- lit: ..... -->
**Asaello:** {pause 16}どうした･･･､お前は逃げないのか？
<!-- lit: What's wrong..., aren't you going to run? -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
･･･おにいちゃん､悲しい目をしてるね･･･
<!-- lit: ...Big brother, you have sad eyes... -->
**Asaello:** {pause 16}･･･俺は･･･
<!-- lit: ...I am... -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
はい､これあげる！
みんなであつめた木の実なんだよ
‖

たべると､きっと力がわいてくるから！
ね､元気だして！
<!-- lit: Here, I'll give you this! They're nuts we all gathered together. When you eat them, strength will surely well up! Come on, cheer up! -->
**Asaello:** {pause 16}･･･ありがとう
<!-- lit: ...Thank you. -->
{wait_press}

### Village 4
<!-- trigger: Visit: village 4 -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: The Kingdom of Thracia is a country founded by the dragon knight Dáinn. Taking the heavenly lance Gungnir in hand, he fought the Dark Lord. Saint Knight Njörun, the ancestor of the Kingdom of Leinster, is said to be Dáinn's younger sister, yet... -->

### Village (Power Ring)
<!-- trigger: Visit: the Power Ring village -->

#### `VillagePowerRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}ああっ､ありがとうございます
‖

解放軍のうわさをきいてからは
ずっとこの日がくるのを待っていました
セリス様は､私たちの希望の光です！‖

お礼にこのパワーリングを差し上げます
どうかお持ちになって下さいませ
<!-- lit: Ah, thank you very much! Ever since hearing rumors of the Liberation Army, I have been waiting all along for this day to come. Lord Seliph is our light of hope! In thanks, I present this Power Ring. Please do take it with you. -->
{wait_press}

### Village (Thief Band)
<!-- trigger: Visit: the Thief Band village -->

#### `VillageThiefBand`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: Ho-ho, coming all the way out to a place like this—you're quite a curious one, aren't you? Well, since you came all this way, I'll give you something good. This is called the Thief Band, you see—a mysterious armband that grants a thief's abilities. Fo-fo-fo, treasure it well! -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Banba
<!-- trigger: Combat: anyone vs Banba; once -->

#### `BanbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}くらえ！　エルファイアー！！
<!-- lit: Take this! Elfire! -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}フェトラ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: Fotla, Eriu, this time we're going! Triangle Attack! -->

### Battle Bloom
<!-- trigger: Combat: anyone vs Bloom; once -->

#### `BloomBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bloom
{font_0}くっ･･･これはいったい
どうしたことだ
きさまら･･･ゆるさんぞ！{wait_press}
<!-- lit: Kuh... What on earth has happened?! You bastards... I will not forgive you! -->

### Battle Coulter
<!-- trigger: Combat: anyone vs Coulter; once -->

#### `CoulterBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Coulter
{font_0}ふふふ･･･
悪いが､死んでもらうぞ
<!-- lit: Hehehe... Sorry, but I'll have you die. -->
{wait_press}

### Battle Eriu
<!-- trigger: Combat: anyone vs Eriu; once -->

#### `EriuBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}くらえ！　エルサ⅛ンダー！！
<!-- lit: Take this! Elthunder! -->
{wait_press}

### Battle Eriu: Triangle Attack
<!-- trigger: Combat: Eriu lands a triangle attack -->

#### `EriuTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}ヴァンパ､フェトラ､
こんどこそいくわよ！　
トライアングルアターック！！{wait_press}
<!-- lit: Banba, Fotla, this time we're going! Triangle Attack! -->

### Battle Febal
<!-- trigger: Combat: anyone vs Febal (or Asaello); once -->

#### `FebalAsaello_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}すまない･･･
これも金のためだ･･･
<!-- lit: Sorry... This too is for the money... -->
{wait_press}

### Battle Febal-Bloom
<!-- trigger: Combat: Febal vs Bloom, before the fight -->

#### `FebalAsaello_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Febal
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}き､きさまは{child_name Febal}！
おのれ！　裏切ったな！！
<!-- lit: Y-you bastard, [Febal/Asaello]! Damn you! You betrayed me!! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{font_0}すまねぇな､よくかんがえてみれば
あんたに手をかすなんてまっぴらだ
悪いが死んでもらうぜ{wait_press}
<!-- lit: Sorry, pal, thinking it over carefully, lending a hand to the likes of you is out of the question. Sorry, but I'll have to ask you to die. -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､どいつもこいつも･･･
<!-- lit: Kuh, every last one of you... -->
{wait_press}

### Battle Fotla
<!-- trigger: Combat: anyone vs Fotla; once -->

#### `FotlaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}くらえ！　エルウインド！！
<!-- lit: Take this! Elwind! -->
{wait_press}

### Battle Fotla: Triangle Attack
<!-- trigger: Combat: Fotla lands a triangle attack -->

#### `FotlaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}ヴァンパ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: Banba, Eriu, this time we're going! Triangle Attack! -->

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}すまない･･･死んでもらう！
トールハンマー！！
<!-- lit: Forgive me... I'll have you die! Mjölnir! -->
{wait_press}

### Battle Maikov
<!-- trigger: Combat: anyone vs Maikov; once -->

#### `MaikovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMaikov
{font_0}この土地はわれらのものだ
きさまたちに
奪われてたまるか{wait_press}
<!-- lit: This land is ours. Do you think we'll let the likes of you take it from us?! -->

### Battle Muhano
<!-- trigger: Combat: anyone vs Muhano; once -->

#### `MuhanoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMuhano
{font_0}くっ･･･反乱軍め･･･
<!-- lit: Kuh... Damn rebel army... -->
{wait_press}

### Battle Ove
<!-- trigger: Combat: anyone vs Ove; once -->

#### `OveBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueOve
{font_0}なかなかやるな
しか⅛しそれも､ここまでだ！
<!-- lit: Not bad at all. However, that ends here! -->
{wait_press}

### Battle Patty-Febal
<!-- trigger: Combat: Patty vs Febal, or Daisy vs Asaello; once -->

#### `PattyDaisy_FebalAsaelloBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}え？　{child_name Patty}･･･って､
そんなことはないよな
<!-- lit: Huh? [Patty/Daisy]...? No, that couldn't be, right? -->
{wait_press}

### Battle Seliph-Bloom
<!-- trigger: Combat: Seliph vs Bloom, before the fight -->

#### `SeliphBloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Seliph
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}き､貴様がシグルドの･･･
小僧､貴様だけは生か⅛しておかん！
<!-- lit: Y-you're Sigurd's...! Brat, you alone I will not let live! -->
**Seliph:** {pause 16}{font_0}ブルーム王､それは私の言葉だ
もはや逃げられない､あきらめろ
<!-- lit: King Bloom, those are my words. You can no longer escape; give up. -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}く､くそ･･･ほざくな小僧！
この上は貴様も道連れだ！
<!-- lit: D-damn... Don't spout nonsense, brat! At this point I'll drag you down with me! -->
{wait_press}

### Battle Tine-Bloom
<!-- trigger: Combat: Tine (or Linda) vs Bloom at range 1-2, before the fight; once -->

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {child_name Tine}{font_0}か･･･この恩知らずめ！
<!-- lit: [Tine/Linda], is it... You ungrateful wretch! -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}でも､お母さまを死に追いやったのは､
あなたです
忘れたとは言わせません！{wait_press}
<!-- lit: Still, the one who drove Mother to her death is you! I won't let you say you forgot! -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､くそ･･･
<!-- lit: Kuh, damn... -->
{wait_press}

### Battle Tine-Ishtar
<!-- trigger: Combat: Tine (or Linda) vs Ishtar, before the fight; once -->

#### `TineLinda_IshtarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left IshtarCh08
@right Tine
<!-- speaker: Ishtar -->
**IshtarCh08:** {font_0}あら､あなたは{child_name Tine}ね､
どうして敵に？
<!-- lit: Oh, it's you, [Tine/Linda]. Why are you on the enemy's side? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}イシュタル姉様！？
ご､ごめんなさい･･･
<!-- lit: Lady Ishtar?! I-I'm sorry... -->
{wait_press}
**IshtarCh08:** {scroll_all}
<!-- speaker: Ishtar -->
{font_0}そう､裏切ったのね･･･
見そこなったわ､{child_name Tine}！
<!-- lit: So you betrayed us... I misjudged you, [Tine/Linda]! -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Banba
<!-- trigger: Defeated: Banba -->

#### `DeathQuote/Gen2EnemyNPC/BanbaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Banba
{font_0}ああ､無念だ･･･
フェトラ､エリウ･･･
<!-- lit: Ah, how bitter... Fotla, Eriu... -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}ぐぐっ･･･無念だ･･･
<!-- lit: Guh... How bitter... -->
{pause 200}\

### Death Coulter
<!-- trigger: Defeated: Coulter -->

#### `DeathQuote/Gen2EnemyNPC/Coulter`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Coulter
{font_0}トラキアに栄光あれ！
･･･ぐふっ
<!-- lit: Glory to Thracia! ...Guh. -->
{pause 200}\

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}ヴァンパ､フェトラ･･･
これまでだな･･･
<!-- lit: Banba, Fotla... This is as far as I go... -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}くっ･･･反乱軍め･･･
<!-- lit: Kuh... Damn rebel army... -->
{pause 200}\

### Death Maikov
<!-- trigger: Defeated: Maikov -->

#### `DeathQuote/Gen2EnemyNPC/Maikov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMaikov
{font_0}トラキアばんざい！
･･･ぐふっ
<!-- lit: Long live Thracia! ...Guh. -->
{pause 200}\

### Death Muhano
<!-- trigger: Defeated: Muhano -->

#### `DeathQuote/Gen2EnemyNPC/Muhano`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMuhano
{font_0}われらがこうも
たやすく敗れるとは･･･
ブルーム王よ､お許しあれ･･･{pause 200}\
<!-- lit: That we should be defeated so easily... King Bloom, forgive us... -->

### Death Ove
<!-- trigger: Defeated: Ove -->

#### `DeathQuote/Gen2EnemyNPC/Ove`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueOve
{font_0}ば､ばかな･･･
<!-- lit: I-impossible... -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `PlaceholderTitle`
<!-- box: map/default (224px, 3 rows) -->

{font_0}８章
<!-- lit: Chapter 8 -->
{no_eof}

#### `UnusedPattyFebalBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Febal
{font_0}ま､待てよ､{child_name PortraitPatty}
俺は兄ちゃんだ！
はやまるな！！{wait_press}
<!-- lit: W-wait, [Patty/Daisy]! I'm your big brother! Don't do anything rash!! -->
