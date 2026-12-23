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
<!-- lit: The Thracian Peninsula has two faces. The northern peninsula, on rich great grasslands, many small kingdoms stand separately, -->

<!-- direction: The camera pans south; **Thracia lights up** on the second line, and later a marker runs from Thracia north to Munster. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

南半島は険しい山々と不毛の大地に
{wm_highlight WMH_Thracia}竜騎士で知られるトラキア王国がある｡‖
<!-- lit: The southern peninsula, with steep mountains and barren land, has the Kingdom of Thracia, known for its dragon knights. -->

蛮勇をもって知られるトラキアは､
{wait_press}{wm_clear_highlight}{scroll}

{wmm [148, 100], WMM_Slot6, WMM_ThraciaToMunster}北の豊かな土地を手にいれるため
過去より何度も侵入をくり返してきたが{wait_press}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Thracia, known for its reckless valor, in order to get hold of the rich land of the north, has repeated invasions many times since the past, but -->

<!-- direction: The camera pans back north. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: A marker for Leinster Castle appears at the start of the script. -->
{wmm [132, 28], WMM_Slot0, WMM_LeinsterCh08}{font_0}レンスター王家の抵抗によって
失敗をくりかえしてきた｡‖
<!-- lit: Through the resistance of the Leinster royal house, it has repeatedly failed. -->

イード砂漠でレンスター軍を壊滅させ､
{clear_wmm WMM_Slot0}{font_0}ようやく野望は達成されたかに見えたが‖
<!-- lit: Having annihilated the Leinster army in the Aed Desert, at last its ambition seemed to have been achieved, but -->

<!-- direction: Bloom's portrait fades in at the start and fades out after the end. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot1, [72, 48]}{font_0}フリージ家のブルーム公子が
大軍をもってこの地方を制圧､‖

以後､北トラキア王国として
帝国の支配下におかれたのである｡{wm_fade_out_portrait WM_PortraitSlot1}‖
<!-- lit: Young Lord Bloom of the house of Frisia, with a great army, overcame this region,
‖ and from then on, as the Kingdom of North Thracia, it was placed under the Empire's rule. -->

{font_0}それから十数年､
野心家のトラバント王も‖

帝国の武力の前には
なんら手出しのしようもなく､‖
<!-- lit: Ten-odd years from then, even King Travant, a grasping man,
‖ before the Empire's military might, having no way of laying a hand on it at all, -->

不思議な平和が保たれていた｡
<!-- lit: a strange peace was maintained. -->
‖

しか⅛し､
解放軍による王都アルスターの制圧は‖

この地方の微妙なバランスに
変化を与えた｡‖
<!-- lit: But the Liberation Army's overcoming of the royal capital Ulster
‖ gave a change to this region's delicate balance. -->

<!-- direction: Ulster and Leinster are marked and Seliph's portrait fades in; then Connacht is marked and Bloom's portrait fades in. -->
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [64, 8]}{pause 2}{wmm [108, 92], WMM_Slot0, WMM_UlsterCh08}{pause 4}{font_0}アルスター城､レンスター城は
{pause 4}{wmm [132, 28], WMM_Slot6, WMM_LeinsterCh08}{pause 4}{font_0}セリスの解放軍が支配し､{pause 4}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}‖
<!-- lit: Ulster Castle and Leinster Castle are ruled by Seliph's Liberation Army, and -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot2, [192, 24]}{pause 2}{wmm [188, 20], WMM_Slot0, WMM_Connacht}{font_0}コノート城ではアルスターから
落ち延びたブルーム王が兵を集め､{clear_wmm WMM_Slot0}‖
<!-- lit: at Connacht Castle King Bloom, who has fled from Ulster, gathers troops, and -->

<!-- direction: Ishtar's portrait fades in and a marker appears over Munster. -->
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot3, [128, 40]}{pause 2}{wmm [172, 68], WMM_Slot0, WMM_Munster}{font_0}マンスター城では雷神の異名で知られる
イシュタル王女が､{clear_wmm WMM_Slot0}‖
<!-- lit: at Munster Castle Princess Ishtar, known by the epithet of the thunder goddess, -->

{font_0}トラキアに対する守りを固め､
<!-- lit: firms up the defense against Thracia, -->
‖

<!-- direction: Travant's portrait fades in and a marker appears over Meath. -->
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot4, [184, 96]}{pause 2}{wmm [164, 116], WMM_Slot0, WMM_Meath}{font_0}トラキア領ミーズでは
国王トラバントが､{clear_wmm WMM_Slot0}‖

前線司令官のマイコフ将軍とともに､
不気味な沈黙を守っていた‖
<!-- lit: in Meath, in Thracian territory, the reigning king Travant,
‖ together with General Maikov, the front-line commander, was keeping an eerie silence. -->

人々の願いはただ一つ､
‖

この地方が
再びレンスター王家の支配に戻ること｡‖
<!-- lit: The people's wish is only one:
‖ that this region return once more to the rule of the Leinster royal house. -->

<!-- direction: All four portraits fade out. -->
そして､戦いの幕は上がった｡
<!-- lit: And so, the curtain of battle rose. -->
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
<!-- lit: [RUD] Damn, those rebel army fellows, getting so full of themselves.
‖ [PLN] Banba, you {direct} lot too running back, I misjudged you. -->
**Banba:** {pause 16}はっ､申し訳ございません
ですが､もうご心配にはおよびません
‖‖

すでに
ムハマド将軍の軍団はアルスターに､
‖

オーヴォ将軍の騎士団は
レンスターに向けて進撃しており､
われわれも､いまから出撃いたします‖
<!-- lit: [POL] Yes, sir! I am sorry [HON]. But you need not worry [HON] any longer.
‖ Already, General Muhano's legion is toward Ulster,
‖ General Ove's knightly order is advancing toward Leinster, and we too will sortie [HON] from now. -->

**Bloom:** そうか･･･頼ん⅛だぞ
ところで､トラキアのトラバント王は
どうした､まだ救援にはこないのか\
<!-- lit: I see… I am counting on you. By the way, King Travant of Thracia, what has he done; is he still not coming to our relief? -->
**Banba:** {pause 16}はい､何度も援軍の要請を
出しているのですが･･･
<!-- lit: [POL] Yes, I have been sending out requests for reinforcements many times, but… -->
{wait_press}
**Bloom:** {scroll_all}
くっ･･･やつめ､
いったいどういうつもりだ
<!-- lit: [gritted] … That fellow, what on earth is his intention? -->
**Banba:** {pause 16}トラバント王は野心家です
信用するのは危険かと･･･
<!-- lit: [POL] King Travant is a grasping man. To trust him is dangerous, I think… -->
{wait_press}
**Bloom:** {scroll_all}
そうだな
ヤツの力をか⅛りずとも
反乱軍の制圧はできる‖

ヴァンパ､フェトラ､エリウ､出ろ
こんどこそ､ヤツらの首をあげてこい！
<!-- lit: That's so. Even without borrowing that fellow's strength, overcoming the rebel army can be done.
‖ Banba, Fotla, Eriu, go out. This time for certain, bring back their {contempt} heads! -->
**Banba:** {pause 16}はっ､かならずや！
<!-- lit: Yes, sir! Without fail [ARC]! -->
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
<!-- lit: [POL] [Ced/Hawk]-sama, on earth when will Munster return to our hands?
‖ Tormented by King Bloom's rule, we are already at our limit! -->
**Ced:** {pause 16}希望をすててはだめです
セリス様の解放軍は
すぐそこまで来ている‖‖

あと少しのがまんだと
皆に伝えてください
‖

きっと自由はきます
私を信じて下さい！
<!-- lit: [POL] You must not throw away hope. Seliph-sama's Liberation Army has come right up close.
‖ Please tell everyone it is only a little more endurance.
‖ Freedom will surely come. Please believe in me! -->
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
<!-- lit: [POL] Father {-ue}, King Bloom has come seeking relief.
‖ It seems the Empire has had Leinster Castle and Ulster Castle taken by the rebel army. -->
**Travant:** {pause 16}セリスとかいう､
シグルドの小せがれか･･･
‖‖

あんな子供相手に苦戦するとは､
ブルームもおいぼれたか
アリオーンよ､ヤツらなどほおっておけ‖
<!-- lit: Seliph or whatever he's called, Sigurd's little brat?
‖ To struggle against an opponent like that child, has Bloom grown decrepit too? Arion, leave them {contempt} alone, and the like. -->

<!-- speaker: Travant (Beat 3b) -->
帝国軍と反乱軍を戦わせておいて､
両者が弱ったところを､
我がトラキア軍が叩く‖
<!-- lit: Having the imperial army and the rebel army fight, at the point where both have weakened, our Thracian army strikes. -->

**Arion:** やはり･･･
そうではないかと思っていました
父上はまだあのときのことを･･･\
<!-- lit: As I thought… I had been thinking it might be so. Father {-ue}, still that time's matter… -->
**Travant:** {pause 16}忘れてたまるか！
‖‖

レンスターの騎士団を砂漠にほうむり､
ようやくトラキア半島の制圧を
なしえたかと思ったのに､‖

ブルームのヤツがよこどりしおった
あのときの腹立たしさは､今も忘れぬ
<!-- lit: [CAS] As if I'd forget it!
‖ Having buried the Leinster knightly order in the desert, I thought I had at last been able to accomplish the overcoming of the Thracian Peninsula,
‖ and that fellow Bloom, he grabbed it [ARC]. The anger of that time, even now I do not forget [ARC]. -->
‖

**Arion:** グランベルと正面から戦えるほど､
われらには力がない
･･･父上のおきもち､おさっしします\
<!-- lit: We do not have the strength to the extent of fighting Grannvale head-on… [POL] Father {-ue}'s feelings [HON], I understand [HON]. -->
**Travant:** {pause 16}トラキア半島の統一はわれらが悲願
民をまず⅛しさから救うためには
北の豊かな土地が必要なのだ‖‖

われらがハイエナとさげすまれ､
‖

それでもなお他国に雇われて
戦ってきたのは､
それしか生きる道がなかったから‖
<!-- lit: The unification of the Thracian Peninsula is our cherished wish. In order to save the people from poverty, the rich land of the north is necessary.
‖ That we were scorned as hyenas,
‖ and even so, hired by other countries, have fought, was because there was no other way to live. -->

アリオーン､俺は長い間がまんしてきた
だが､いまこそ立ち上がるときだ
‖

トラキアの運命は､
この一戦で決まるとおもえ
<!-- lit: Arion, I have endured for a long time. But now is the very time to rise.
‖ Think that Thracia's fate is decided by this one battle. -->
‖

**Arion:** はっ･･･
<!-- lit: Yes, sir… -->
{wait_press}

### Ulster: Lewyn and Seliph
#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､なにやら雲行きが怪しいな
レンスターの守りは大丈夫か
<!-- lit: Seliph, somehow the course of the clouds is suspicious {idiom: situation looks bad}. Is Leinster's defense all right? -->
**Seliph:** {pause 16}けっして十分だとはいえません
援軍を出すべきでしょうか
<!-- lit: [POL] I cannot by any means say it is sufficient. Ought we to send reinforcements? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
うむ､コノートのブルーム王もこのまま
手をこまねいてはいないだろう
‖

それに､マンスターの市民たちも
助けを求めているという
軍事行動は早い方がよい\
<!-- lit: Yes; King Bloom of Connacht too will probably not stay with his arms folded {idiom: idle} as things are.
‖ Besides, the citizens of Munster too are said [SAY] to be seeking help. Military action is better early. -->
**Seliph:** {pause 16}わか⅛りました
ただちに出撃いたしましょう
<!-- lit: [POL] Understood. Let us sortie [HON] at once. -->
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
<!-- lit: Do not fear the likes of the rebel army! Take Ulster Castle back.
‖ Those who do not obey [ARC] orders, their heads are cut off. Understood? Slaughter them {contempt} to the last! -->

#### `OveCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right DialogueOve
<!-- direction: Ovo on the right. -->
{font_0}よし､準備はととのった
レンスターまで､一気に駆け抜ける
ムハマド将軍の部隊におくれをとるな！{wait_press}
<!-- lit: Good, preparations are complete. As far as Leinster, in one go we will ride through. Do not fall behind General Muhano's unit! -->

#### `BanbaCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Banba
<!-- direction: Banba on the right. -->
{font_0}いよいよだねぇ
フェトラ､エリウ､行くわよ
今度こそ､しくじるんじゃないよ{wait_press}
<!-- lit: [CAS] At last it's time, isn't it. Fotla, Eriu, we're going. {feminine} This time for certain, don't you botch it. -->

### Febal and Asaello
<!-- trigger: Turn 3, Connacht phase -->

#### `FebalAsaello_Spawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Febal
@right Bloom
**Febal:** {font_0}ブルーム王､俺になにか用か
<!-- lit: King Bloom, do you have some business with me? -->
**Bloom:** {pause 16}おおっ､{child_name Febal}､よく来てくれた
待っておったぞ
<!-- lit: Oh! [Febal/Asaello], you did well to come. I was waiting [ARC] for you. -->
{wait_press}
**Febal:** {scroll_all}
俺はいそがしい
用があるならさっさと言え！
<!-- lit: I am busy. If you have business, say it quickly! -->
**Bloom:** {pause 16}ぐ･･･いや･･･他でもないが
ちょっと仕事を頼みたいのだ
<!-- lit: [groan] … No… it is nothing else, but I would like to ask you for a bit of work. -->
{wait_press}
**Febal:** {scroll_all}
仕事･･･？
<!-- lit: Work…? -->
**Bloom:** {pause 16}うむっ､反乱軍のちんあつに
手をか⅛してほしいのだ
<!-- lit: Yes. To the suppression of the rebel army, I want you to lend a hand. -->
{wait_press}
**Febal:** {scroll_all}
断る･･･俺は傭兵だが､
汚い仕事はしない
<!-- lit: I refuse… I am a sellsword, but dirty work I do not do. -->
**Bloom:** {pause 16}だが､おまえは金がほしいのだろう
みなしごを大勢世話しているときいた
‖‖

おまえの妹も金がほしくて
盗みを働いているというではないか
妹を盗賊にしておいてよいのか‖
<!-- lit: But you {direct} want money, don't you. I heard you look after many orphans.
‖ Your {direct} sister too, wanting money, is committing theft, isn't it said? Is it all right, having made your sister a thief? -->

**Febal:** {child_name Patty}は･･･
子供達のために無理してる･･･
金は･･･確かにほしい･･･\
<!-- lit: [CAS] [Patty/Daisy] is… straining herself for the children… Money… I certainly want it… -->
**Bloom:** {pause 16}ならば迷うことはあるまい
セリスの首をあげてくれれば
好きなだけ金をやる､妹も喜ぶだろう{wait_press}
<!-- lit: Then there should be nothing to hesitate over. If you take Seliph's head for me, I will give money as much as you like; your sister too will probably be glad. -->
**Febal:** {scroll_all}
･･･わかった
バカなことだが仕方がない･･･
今度だけは手伝ってやろう･･･{wait_press}
<!-- lit: … Understood. It is a foolish thing, but it cannot be helped… Just this once I will help you out… -->

### Ishtar
<!-- trigger: Turn 5, Connacht phase -->

#### `IshtarSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ishtar
@right Bloom
**Ishtar:** 父上､お呼びとか､
なんのご用でしょう
<!-- lit: [POL] Father {-ue}, I hear [SAY] you have summoned [HON] me; what business [HON] is it? -->
**Bloom:** {pause 16}おおっ､イシュタル､やっと来たか
解放軍が攻めてくるのだ
おまえの力がほしい､わしを守ってくれ{wait_press}
<!-- lit: Oh! Ishtar, you have finally come. The Liberation Army is coming to attack. I want your {direct} strength; protect me [ARC]. -->
**Ishtar:** {scroll_all}
これは､父上のお言葉とも思えません
反乱軍ごときに
何をあわてていらっしゃるのです\
<!-- lit: [POL] I cannot even think these are Father {-ue}'s words [HON]. Over the likes of the rebel army, what are you [HON] flustered about? -->
**Bloom:** {pause 16}だがな､すでにおまえの兄の
イシュトーも討たれ
その上､{child_name Tine}まで失った‖‖

ヴァンパ三姉妹もあてにはならぬ
この上はおまえの力を
借りるしかないのだ‖
<!-- lit: But, you see, already your {direct} elder brother Ishtore too has been struck down, and moreover, even [Tine/Linda] I have lost.
‖ The three Banba sisters too are not to be counted on [ARC]. From here on, your {direct} strength, there is nothing but to borrow. -->

**Ishtar:** わか⅛りました､では､
私にトールハンマーをお与えください
‖

それさえあれば､
私一人でも敵を全滅させてみせます
<!-- lit: [POL] Understood. Then, please give [HON] me Mjolnir.
‖ If there is only that, even I alone will show you I annihilate the enemy. -->
**Bloom:** {pause 16}な､なに？　トールハンマーだと･･･？！
うむむ､わかった･･･もって行け･･･
ただ⅛し､まちがいなくやってくれよ{wait_press}
<!-- lit: Wh-what? Mjolnir, you say…?! [torn] Yes, understood… take it and go… However, do it without mistake. -->
**Ishtar:** {scroll_all}
わかっています､おまかせ下さい
<!-- lit: [POL] I understand. Please leave it to me [HON]. -->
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
<!-- lit: Ishtar, return to Belhalla together with me. You {direct} must not die [ARC] in a place like this. -->
**Ishtar:** {pause 16}あっ､ユリウスさま･･･
でも､どうして･･･
<!-- lit: Ah! Julius-sama… but, why… -->
{wait_press}
**Julius:** {scroll_all}
私にはおまえが必要だ
私の力になってくれ
<!-- lit: To me, you {direct} are necessary. Become my strength. -->
**Ishtar:** {pause 16}は､はい！　喜んで･･･ユリウスさま
<!-- lit: Y-yes! Gladly… Julius-sama. -->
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
<!-- lit: [CAS] Big brother {-chan}?! In a place like this, what are you doing? {feminine}
‖ Surely you aren't being hired by Bloom, are you?! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}？
おまえこそどうして反乱軍に！？
<!-- lit: [Patty/Daisy]? You {direct} yourself, why in the rebel army?! -->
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
<!-- lit: [CAS] Of course, to save everyone. Everyone, joining strength, will beat King Bloom. {feminine}
‖ Big brother {-chan}, did you forget? The children's parents were killed by the imperial army.
‖ Cooperating with that imperial army, of all things—big brother {-chan}, what on earth are you thinking?! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{child_name Patty}･･･すまん
おまえの言うとおりだ
俺･･･どうか⅛してた{wait_press}
<!-- lit: [Patty/Daisy]… I'm sorry. It's just as you {direct} say. I… [CAS] had gone wrong somehow. -->
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
はんせいだけなら誰でもできるわ
悪いと思うならお兄ちゃんも協力してよ
みんなで平和をとりもどすの！\
<!-- lit: If it is only remorse, anyone can do it. If you think it is bad, big brother {-chan} too, cooperate with us! Everyone, we will take back peace! {feminine} -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}わかったよ､{child_name Patty}
しか⅛しおまえ､なんだか変わったなぁ･･･
<!-- lit: Got it, [Patty/Daisy]. [CAS] But you {direct}, somehow you've changed, huh… -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
ふふっ･･･まあね･･･
<!-- lit: [CAS] [amused] … Well, kind of… -->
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
<!-- lit: It seems the Empire's forces have collapsed. The common soldiers who remained too, hearing of Connacht's fall, seem to have fled in defeat. -->
**Seliph:** {pause 16}ではマンスターの解放も
すぐに実現できますね
<!-- lit: [POL] Then Munster's liberation too can be realized soon, right? -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
そうだと良いのだがな
問題はトラキアだ･･･
<!-- lit: It would be good if that were so, but. The problem is Thracia… -->
**Seliph:** {pause 16}しか⅛しトラキアは中立を保っています
われらに敵対するとは思えないのですが
<!-- lit: [POL] But Thracia is maintaining neutrality. I cannot think it would be hostile to us, though… -->
{wait_press}
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
おまえはトラバント王をしらないから
そんなことがいえる､リーフ王子は
トラバントに両親と姉を殺された‖

それも騎士にあるまじき卑劣な方法でな
油断してはならぬ､
ヤツはきっと何かたくらんでいる･･･{wait_press}
<!-- lit: You {direct} can say such a thing because you do not know King Travant. Prince Leif had his parents and elder sister killed by Travant
‖ and moreover by a base method unbecoming [ARC] of a knight. Do not let down your guard [ARC]; that fellow is surely plotting something… -->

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
<!-- lit: [smug] … Bloom has died, has he? The Empire's forces have been swept away with this.
‖ Good, now is the chance. As a start, we take Munster.
‖ Altena, together with Coulter, capture Munster by assault.
‖ If there is anyone who raises a hand against us, even for citizens no quarter is needed [ARC]. Slaughter them to the last! -->
**Altena:** {pause 16}お待ちください､父上！
敵が帝国ならば喜んで戦いますが､
無力な民を殺すなど無意味なことです‖‖

解放軍とは協力しあえるはず
なぜ戦わねばならぬのです！
<!-- lit: [POL] Please wait [HON], Father {-ue}! If the enemy is the Empire I will gladly fight, but killing powerless people and the like is a meaningless thing.
‖ With the Liberation Army we should be able to cooperate with each other. Why must [ARC] we fight?! -->
‖

**Travant:** アルテナ！　わしに説教するつもりか
おまえはわしの言うとおりにすればよい
口答えは許さんぞ！\
<!-- lit: Altena! Do you intend to preach to me [ARC]? You {direct} need only do as I say. I will not permit talking back! -->
**Altena:** {pause 16}しか⅛し･･･
<!-- lit: But… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Arion
アルテナ､父上の言われるとおりにしろ
私と父上は次の戦いに備えて
国にもどらねばならん‖

前線を守るのはおまえしかいないのだ
<!-- lit: Altena, do as Father {-ue} says [HON]. Father {-ue} and I must return to the country to prepare for the next battle.
‖ To defend the front line, there is only you {direct}. -->
**Altena:** {pause 16}兄上･･･わか⅛りました･･･
<!-- lit: Elder brother {-ue}… I understand [POL]… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
わかったならグズグズするな！　行け！！
<!-- lit: If you understand, don't dawdle! Go!! -->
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
<!-- lit: That Altena {chiding}, has she sortied at last… What a strong-spirited daughter.
‖ That one's mother too was a steadfast woman. Blood cannot be contended with {idiom: blood will tell}. -->
**Arion:** {pause 16}父上､アルテナに悪気はないのです
どうか､大目に見てやってください
<!-- lit: [POL] Father {-ue}, Altena has no ill intent. Please turn a large eye to it {idiom: overlook it}. -->
{wait_press}
**Travant:** {scroll_all}
わかっておる！
アリオーン､トラキア本城にもどるぞ
‖

大軍を率いて､
一気に半島を制圧するのだ
‖

マイコフ､{right}{close_box}{unload_portrait}
<!-- lit: I know [ARC]! Arion, we are returning to the Thracian main castle.
‖ Leading a great army, in one go we will overcome the peninsula.
‖ Maikov, -->
@right DialogueMaikov
<!-- direction: Maikov is now on the right. -->
**Travant:** ミーズ城はお前にまかせる
アルテナとともに､
我らがもどるまで死守せよ！\
<!-- lit: Meath Castle, to you {direct} I entrust. Together with Altena, until we return, hold it to the death! -->
**Maikov:** {pause 16}はっ､か⅛しこまりました
<!-- lit: [POL] Yes, sir! Understood [HON]. -->
{wait_press}

### Munster's Civilians
#### `MeathSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** {child_name Ced}様､大変です！　ミーズの城から
トラキアの竜騎士団が出ました
この城に向かっています\
<!-- lit: [POL] [Ced/Hawk]-sama, it is serious! From Meath's castle, Thracia's dragon knightly order has come out. It is heading toward this castle. -->
**Ced:** {pause 16}えっ？　ようやく帝国の支配から
街を取り返したというのに､
今度はトラキアが！？‖‖

トラバント王がついに
本性をあらわしたのか！
<!-- lit: Eh? Even though we had at last taken the town back from the Empire's rule, this time it's Thracia?!
‖ Has King Travant at last shown his true nature? -->
‖

**Civilian2:** 解放軍はまだ河をわたっていません
私たちはいったい
どうすればよいのでしょう\
<!-- lit: [POL] The Liberation Army has not yet crossed the river. What on earth should we do, I wonder? -->
**Ced:** {pause 16}あなたたちはコノートへ逃げて下さい
しばらくの間なら､
私一人で敵をくい止めます{wait_press}{left}{scroll_all}
<!-- lit: [POL] Please flee to Connacht, you {neutral} all. For a while, alone, I will hold the enemy back. -->

{close_box}{unload_portrait}
@left CivilianYoungWoman
<!-- speaker: Young Woman -->
{child_name Ced}様､それは無理です
一人でくいとめるなんて､そんなこと･･･
それではあなたが死んでしまいます\
<!-- lit: [POL] [Ced/Hawk]-sama, that is impossible. Holding them back alone, such a thing… In that case you {neutral} will die. -->
**Ced:** {pause 16}もとより覚悟の上
でも､心配はいらない
そうはむざむざとやられないよ‖‖

さあ､もう時間がない
早く行って下さい！
<!-- lit: I was prepared from the first. But there is no need to worry. I won't be done in so readily, you know.
‖ [POL] Now, there is no more time. Please go quickly! -->
‖

<!-- speaker: Young Woman -->
**CivilianYoungWoman:** {child_name Ced}様･･･
<!-- lit: [Ced/Hawk]-sama… -->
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
<!-- lit: [POL] Altena-sama, what has happened [HON]? Munster Castle is before our eyes. Let us begin the attack at once. -->
**Altena:** {pause 16}まて､コルータ･･･
相手はただの市民ではないか
殺す必要などなかろう‖‖

私が降伏するよう話をする
少し待て！
<!-- lit: Wait, Coulter… the opponent is only citizens, is it not? There is probably no need [ARC] even to kill.
‖ I will speak so that they surrender. Wait a little! -->
‖

**Coulter:** そうはいきません
私は国王から固く言われています
‖

アルテナ様がどう言われようとも､
攻撃の手をゆるめてはならぬと
<!-- lit: [POL] It will not go that way. I have been firmly told by the reigning king,
‖ however Altena-sama may say [HON], not to loosen [ARC] the hand of attack. -->
**Altena:** {pause 16}指揮官は私だ
その私の命令がきけぬというのか！
<!-- lit: The commander is I. Are you saying you cannot [ARC] obey my orders?! -->
{wait_press}
**Coulter:** {scroll_all}
これは私の部隊です
アルテナ様がおいやなら
ここに残って見ていて下さい‖

われわれだけでまいります
全軍､突撃せよ！
ヤツらを皆殺しにする！\
<!-- lit: [POL] This is my unit. If Altena-sama dislikes [HON] it, please stay here and watch.
‖ [PLN] We alone will go [HON]. The entire army, charge! We will slaughter them {contempt} to the last! -->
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
<!-- lit: [POL] Hero [Ced/Hawk], having helped the citizens, I say my thanks. -->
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
<!-- lit: [POL] Seliph-sama… I was waiting. All along, for this time to come.
‖ Seliph-sama, please save [HON] the world. Many of the people are in despair.
‖ Even here in Munster, many children were captured and sent to the god-hall of Miletos.
‖ I… could not save the children. I am not a hero or the like. I am just a coward… -->

**Seliph:** {child_name Ced}､それはちがう
私だって一人ではなにもできない
‖

みんなの力があって､
ここまで来たのです
‖

勇者{child_name Ced}､あなたの力がほしい
どうか私に力を与えて下さい
<!-- lit: [Ced/Hawk], that is wrong. Even I can do nothing alone.
‖ [POL] Having everyone's strength, we have come this far.
‖ [PLN] Hero [Ced/Hawk], I want your {neutral} strength. [POL] Please give [HON] me strength. -->
**Ced:** {pause 16}はい､セリス様･･･
どこまでもご一緒にまいります！
<!-- lit: [POL] Yes, Seliph-sama… I will go together with you [HON] however far! -->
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
<!-- lit: The rebel army has arrived at Munster Castle, you say? [groan] … Altena-sama, what on earth is she doing [HON]!
‖ It cannot be helped. All forces, strengthen your defense. Until Travant-sama returns [HON], hold this castle to the death!! -->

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
<!-- lit: Lewyn, the Thracian army is completely different from the opponents we have fought until now.
‖ For what purpose do they, becoming so desperate to that extent, fight, I wonder? -->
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
<!-- lit: Thracia is an unblessed country.
‖ Most of the country is steep mountains, and crops can hardly be harvested, and even getting on by eating is not easy.
‖ So the men go off to the battlefield as sellswords, and the women too must [ARC] take up hard work.
‖ King Travant is without doubt a base man, but he is not fighting only for his own sake.
‖ That Thracia's common soldiers swear fealty to the king is because they believe that he, above all, will save them. -->

**Seliph:** そうか･･･
だから彼らはあれほどに･･･
<!-- lit: I see… So that is why they, to that extent… -->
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
<!-- lit: However, even so, it is not that it is good to invade other countries.
‖ Travant's justice is something belonging only to Thracia,
‖ and to the people of the northern peninsula who live in peace, he is an invader to be hated.
‖ Seliph, I know it is painful, but there is no way we can loosen our hand here and now.
‖ Destroying the Thracian royal house, we make a peaceful country where all the people of this region can help one another.
‖ That is the mission given to us. -->
{wait_press}

### Ending: Altena
<!-- trigger: Seize: Meath; if Altena is alive -->

#### `EndingAltena`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Altena
{font_0}ミーズまで落ちた！？
私は･･･まちがっていたのか･･･
兄上･･････{wait_press}
<!-- lit: Even Meath has fallen?! Was I… mistaken…? Elder brother {-ue}… -->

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
<!-- lit: Ah, Seliph-sama!? … The person [HON] beside you {neutral} [HON]… -->
**Seliph:** {pause 16}{font_0}やあ､セティ
彼はレヴィンさ､私の軍師なんだよ
<!-- lit: Hey, Ced. He is Lewyn, my strategist, you see. -->
{wait_press}
**Ced:** {scroll_all}
<!-- direction: Seliph's portrait is unloaded and Lewyn's loaded on the right. -->
{font_0}レヴィン･･･やはり父上でしたか･･･
<!-- lit: [POL] Lewyn… was it Father {-ue} after all…? -->
{right}{close_box}{unload_portrait}{pause 24}\
@right OldLewyn
<!-- direction: It is Lewyn on the right. -->
<!-- speaker: Lewyn -->
{font_0}セティ､気がついたようだな
久しぶりだな､元気か？
<!-- lit: Ced, it seems you have noticed. It has been a long time, hasn't it. Are you well? -->
{wait_press}
**Ced:** {scroll_all}
元気かではありませんよ！！
ずっと捜していたのです
‖

国を出られて
もう何年になると思うのですか！
<!-- lit: [POL] It is not a matter of "are you well"!! I had been searching all along.
‖ Since you left [HON] the country, how many years do you think it has been already?! -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そういえばもう何年になるかな
フュリーは元気でいるか？
<!-- lit: Now that you mention it, I wonder how many years it has been already. Is Erinys well? -->
{wait_press}
**Ced:** {scroll_all}
{font_0}あなたと言う人は･･･
母上は亡くなりました！
‖

亡くなる前に､
なんとか一目でもお会いしてほしくて
私は父上を捜す旅に出たのです\
<!-- lit: [POL] A person such as you {neutral}… Mother {-ue} has died!
‖ Before she passed away [HON], somehow wanting you to meet [HON] her even for a glance, I set out on a journey to search for Father {-ue}. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}そうか･･･フュリーが･･･
それは可哀想な事をした･･･
<!-- lit: I see… Erinys… That was a pitiable thing I did… -->
{wait_press}
**Ced:** {scroll_all}
父上､あなたは冷たい人だ
母上の死をきいても
涙ひとつ流されない･･･\
<!-- lit: Father {-ue}, you {neutral} are a cold person. Even hearing of Mother {-ue}'s death, not a single tear do you shed [HON]… -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}･･････
<!-- lit: … -->
{wait_press}
**Ced:** {scroll_all}
{font_0}フィーもあなたをうらんでいました
自分からは口をきかないと
決めていたようです‖

父上はごぞんじなのでしょう
なぜ声をかけてやらないのです？
<!-- lit: [POL] Fee too was resenting you {neutral}. She seemed to have decided not to speak of her own accord.
‖ Father {-ue} is aware [HON], surely. Why is it that you do not call out to her? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}{font_0}セティ､私には妻も子もいない
そう決めたのだ
おまえもそのつもりでいろ･･･{wait_press}
<!-- lit: Ced, I have neither wife nor child. I decided so. You too, be with that intention… -->
**Ced:** {scroll_all}
父上･･･！？
<!-- lit: Father {-ue}…!? -->
{wait_press}

### Talk Fee-Ced; Hermina-Hawk
<!-- trigger: Talk: Fee → Ced; Talk: Hermina → Hawk -->

#### `FeeCedTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Fee
@right Ced
**Fee:** {font_0}セティ･･･
セティお兄ちゃんでしょ！
<!-- lit: [CAS] Ced… It's big brother {-chan} Ced, isn't it! -->
**Ced:** {pause 16}{font_0}おまえは･･･フィーか！？
どうした！
おまえがなぜここに？{wait_press}
<!-- lit: You {direct}… are you Fee!? What happened! Why are you here? -->
**Fee:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: [CAS] I came to look for big brother {-chan}. Because, since you left Silesse, you haven't come back! {feminine} -->
**Ced:** {pause 16}{font_0}すまない･･･
父上を捜すうちに
マンスターに流れ着いたのだが‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: I'm sorry… While searching for Father {-ue}, I drifted ashore in Munster, but
‖ the people of this country were so pitiable that I became unable to go back… -->
‖

**Fee:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: Like big brother {-chan}, isn't it… It's fine, I, because I love such a big brother {-chan} very much. {feminine} -->
**Ced:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: Did you {direct} join the Liberation Army? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: [CAS] Yeah, wanting to be a strength to Seliph-sama. -->
**Ced:** {pause 16}{font_0}そうか･･･
やっぱりおまえも母上の子だな･･･
‖‖

困っている人を見ると
ほうっておけないようだ
<!-- lit: I see… As expected, you {direct} too are Mother {-ue}'s child…
‖ When you see a person in trouble, you seem unable to leave them alone. -->
‖

**Fee:** {font_0}そういうお兄ちゃんだって･･･
でも､フュリー母さまはかわいそう
わたし､お父さまを許せない！\
<!-- lit: Even big brother {-chan}, being like that… But Mother {-sama} Erinys is pitiful. I can't forgive Father {-sama}! -->
**Ced:** {pause 16}父上か･･･あの人は不思議な人だ
いったい何をかんがえているのか･･･
<!-- lit: Father {-ue}, huh… that person is a strange person. What on earth is he thinking… -->
{wait_press}

#### `HerminaHawkTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hermina
@right Hawk
**Hermina:** {font_0}お兄ちゃん･･･
ホークお兄にいちゃんでしょ！
<!-- lit: [CAS] Big brother {-chan}… It's big brother {-chan} Hawk, isn't it! -->
**Hawk:** {pause 16}{font_0}おまえは･･･フェミナか！？
どうした！
なぜこんなところに？{wait_press}
<!-- lit: You {direct}… are you Hermina!? What happened! Why in a place like this? -->
**Hermina:** {scroll_all}
{font_0}お兄ちゃんを捜しに来たの
だってシレジアを出たきり
帰ってこないんだもの！\
<!-- lit: [CAS] I came to look for big brother {-chan}. Because, since you left Silesse, you haven't come back! {feminine} -->
**Hawk:** {pause 16}{font_0}すまない･･･
オヤジを捜すうちに
マンスター国に流れ着いたんだけど‖‖

この国の人達があまりに哀れで
帰れなくなってしまった･･･
<!-- lit: [CAS] I'm sorry… While searching for the old man, I drifted ashore in the country of Munster, but
‖ the people of this country were so pitiable that I became unable to go back… -->
‖

**Hermina:** {font_0}お兄ちゃんらしいね･･･
いいのよ､あたしは
そんなお兄ちゃんが大好きだから\
<!-- lit: Like big brother {-chan}, isn't it… It's fine, I, because I love such a big brother {-chan} very much. {feminine} -->
**Hawk:** {pause 16}{font_0}おまえは解放軍に参加したのか？
<!-- lit: Did you {direct} join the Liberation Army? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､セリス様の力になりたくて
<!-- lit: [CAS] Yeah, wanting to be a strength to Seliph-sama. -->
**Hawk:** {pause 16}{font_0}そうか･･･フェミナは小さいころから
シグルド様にあこがれていたものな
<!-- lit: [CAS] I see… Hermina, from when she was small, she was longing for Sigurd-sama, wasn't she. -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}うん､あたしね､
フュリー様のような天馬騎士になるのが
ゆめだったの‖

お兄ちゃん､見ててね
あたし､がんばるからね！
<!-- lit: Yeah, you know, becoming an Air Knight like Erinys-sama was my dream. {feminine}
‖ Big brother {-chan}, watch me, okay. I'll do my best, you know! -->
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
<!-- lit: [CAS] [Fee/Hermina], be careful. Just because you can fly in the sky, going alone is no good. -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}あら､{child_name Arthur}
心配してくれてるの？
<!-- lit: [CAS] Oh, [Arthur/Amid]. Are you worrying about me? {feminine} -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}ま･･･まあな･･･
<!-- lit: W-well, I guess… -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}ふーん･･･
‖‖

{child_name Arthur}って
他人には関心ない人だと思ってたのに
やさしいところもあるんだ‖

少しだけ見直しちゃった
<!-- lit: [CAS] Hmm…
‖ That [Arthur/Amid], I'd been thinking he was a person with no interest in others, and yet he has a gentle side too.
‖ I ended up thinking better of him, only a little. -->
‖

<!-- speaker: Arthur / Amid -->
**Arthur:** {child_name Fee}{font_0}は特別だからな･･･
<!-- lit: Because [Fee/Hermina] is special, you see… -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{font_0}えっ･･･？
<!-- lit: Huh…? -->
{wait_press}
**Arthur:** {scroll_all}
<!-- speaker: Arthur / Amid -->
{font_0}とにかく､あまり危ないことはするな！
じゃあな･･･
<!-- lit: Anyway, don't do anything too dangerous! See you… -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 16}{child_name Arthur}{font_0}･･･
<!-- lit: [Arthur/Amid]… -->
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
<!-- lit: Imperial Prince Seliph, I am sorry. Forgive me. -->
**Seliph:** {pause 16}{child_name Febal}{font_0}だね
{child_name Patty}から話はきいた
‖‖

いろいろと事情があったようだね
私は気にしていない
<!-- lit: You are [Febal/Asaello], aren't you. I heard the story from [Patty/Daisy].
‖ It seems there were various circumstances. I am not minding it. -->
‖

<!-- speaker: Febal / Asaello -->
**Febal:** {font_0}いや､俺はまちがっていた
帝国にやとわれるなんて
なんてバカな事を･･･俺は恥ずか⅛しい‖

セリス皇子､
このつぐないはさせてもらうか⅛らな
<!-- lit: No, I was mistaken. To be hired by the Empire, of all things—what a foolish thing… I am ashamed.
‖ Imperial Prince Seliph, I will make amends for this, mind you. -->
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
<!-- lit: [POL] Prince Leif, we have a duty to protect this region.
‖ It will probably be a hard fight, but please endure it [HON]. -->
**Leif:** {pause 16}{font_0}わかっているさ
私はこの日が来るのを
ずっと､ゆめ見ていた‖‖

ブルーム王の圧政から人々を救い
トラキア半島に平和を取り戻すことは
亡き父上の遺志でもある‖

たとえ戦場のつゆと消えようとも
悔いはないさ
<!-- lit: I know, you know. I have been dreaming, all along, of this day coming.
‖ Saving the people from King Bloom's oppressive rule and taking back peace to the Thracian Peninsula is also my late Father {-ue}'s dying will.
‖ Even if I vanish as the dew of the battlefield {idiom: die in battle}, I have no regrets, you know. -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
‖

やがては王にもなろうという方が､
そんな軽はずみな事をいっては
なりません！\
<!-- lit: [POL] Leif-sama,
‖ a person who is, in time, even to become king, saying such a rash thing, must not do so! -->
**Leif:** {pause 16}{font_0}そうだったな､すまない
おまえは帝国のきびしい追求の中で
幼かった私を守り育ててくれた‖‖

自分はたべずとも､
私にはひもじい思いはさせなかった
‖

それがどんなに大変な事か
今になって､ようやくわかるよ
フィン､本当に感謝しているんだ‖
<!-- lit: That's right, I'm sorry. You {direct}, amid the Empire's severe pursuit, protected and raised me when I was young.
‖ Even if you did not eat yourself, you did not let me feel hungry.
‖ How hard a thing that was, only now, at last, I understand. Finn, I am truly grateful. -->

<!-- speaker: Finn -->
**AdultFinn:** {font_0}リーフ様､
戦乱にあけくれたトラキア半島の統一は
お父上が生涯のゆめとされた事です‖

どうかお父上のご遺志をお継ぎ下さい
それができる方は
もはや王子しかおられないのです{wait_press}
<!-- lit: [POL] Leif-sama, the unification of the Thracian Peninsula, spent in the turmoil of war, was what your father [HON] made his lifelong dream [HON].
‖ Please inherit [HON] your father's dying will [HON]. The one who can do that, now, there is none but the prince [HON]. -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}セリス様･･･
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{font_0}ユリア？　どうしたんだ？
<!-- lit: Julia? What happened? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}なんだか恐ろしいのです
このあたりには
邪悪な気配がただ⅛よっている気がします\
<!-- lit: [POL] Somehow I am frightened. Around here, I feel that an evil presence is drifting. -->
**Seliph:** {pause 16}{font_0}えっ？　どういうことだ？
<!-- lit: Eh? What do you mean? -->
{wait_press}{play_sfx2b $F7}\
**Julia:** {scroll_all}
{set_speed 8}{font_0}･･････セリス､気をつけなさい･･･
イシュタルは恐ろしい敵･･･
戦ってはなりません･･･‖
<!-- lit: … Seliph, be careful… Ishtar is a fearsome enemy… [POL] You must not fight… -->

{set_speed DS_Options}\
**Seliph:** {font_0}ユリア！？　･･･どうした！！
<!-- lit: Julia!? … What happened!! -->
{play_sfx2b $E8}{wait_press}
**Julia:** {scroll_all}
{font_0}ハッ･･･わたし･･･いったい何を･･･
<!-- lit: Ah… I… what on earth did I… -->
**Seliph:** {pause 16}{font_0}ユリア･･･きみは･･･
<!-- lit: Julia… you {familiar}… -->
{wait_press}

### Talk Muirne-Seliph: Adjacent
<!-- trigger: Within 1 tile: Muirne and Seliph; after Meath spawns; if neither is married and no player unit died in Gen 2; once -->

#### `MuirneSeliphAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Muirne
@right Seliph
**Muirne:** {font_0}セリスさま･･･
<!-- lit: Seliph-sama… -->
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
<!-- lit: [POL] Seliph-sama, I'm scared. When leaving Isaach, I said grand-sounding things, but
‖ [CAS] watching everyone fighting, before long, I wonder if someone might end up dying… -->
**Seliph:** {pause 16}{font_0}マナ･･･
<!-- lit: Muirne… -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさまは
あの女魔道士を見ましたか？
あの人､またたくまに姿が消えました‖

何か私たちには想像もつかないような
邪悪な力が働いてるような気がします
<!-- lit: [POL] Seliph-sama, did you see that woman mage? That person, in an instant, her figure vanished.
‖ I feel as if some evil power, such as even we cannot imagine, is at work. -->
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
<!-- lit: … Muirne, to tell the truth, I too am scared. To the extent that there are even nights I can't sleep from fear…
‖ If possible, rather, if I could run away from this world, I think so. But you know, Muirne, I won't run away.
‖ The people of Ulster and Connacht, you {familiar} saw them, didn't you?
‖ When we liberated the towns, everyone shed tears and was happy for us. That is how terrible the Empire's rule was.
‖ We cannot leave the world as it is. We have a duty to save the people. -->
‖

**Muirne:** {font_0}･･･セリス様ごめんなさい
心配させてしまって､もう大丈夫です
わたしもがんばります‖

でも､絶対に無理はしないでくださいね
死んでしまっては何もならないから･･･
<!-- lit: … Seliph-sama, I'm sorry. [POL] Having made you worry, I'm all right now. I will do my best too.
‖ But please absolutely don't push yourself, okay. Because dying would accomplish nothing… -->
**Seliph:** {pause 16}{font_0}ありがとうマナ､
私にはきみが必要だ･･･
<!-- lit: Thank you, Muirne. To me, you {familiar} are necessary… -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}セリスさま･･･
<!-- lit: Seliph-sama… -->
{wait_press}

### Talk Nanna-Ares
<!-- trigger: Talk: Nanna → Ares -->

#### `NannaAresTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Nanna
@right Ares
**Nanna:** {font_0}あなたがアレス？
<!-- lit: Are you {neutral} Ares? -->
**Ares:** {pause 16}{font_0}ああ､そうだが､俺に何か用か？
<!-- lit: Yeah, that's so, but do you have some business with me? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}あなたはエルトシャン王の子と
ききましたが本当ですか？
<!-- lit: [POL] I heard that you {neutral} are King Eldigan's child, but is it true? -->
**Ares:** {pause 16}{font_0}そうだが､なぜそんな事をきく？
<!-- lit: That's so, but why do you ask such a thing? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ああっ､やっぱり本当でしたか！
私はナンナ､エルトシャン王の妹
ラケシスの子です！\
<!-- lit: [POL] Ah! As I thought, it was true! I am Nanna, the child of Lachesis, King Eldigan's younger sister! -->
**Ares:** {pause 16}{font_0}な､なんだと！？
おば上の子だと言うのか！
<!-- lit: Wh-what?! You say you are my aunt {-ue}'s child?! -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}はい､母はあなたの事を
ずっと心配していました
‖

レンスターに来たのも
あなたを捜すためだったようです
<!-- lit: [POL] Yes, Mother was worried about you {neutral} all along.
‖ Even coming to Leinster seems to have been in order to search for you {neutral}. -->
**Ares:** {pause 16}俺の父上はアグストリアが
戦乱になることを予期されて
‖‖

病弱の母と幼い俺を
レンスターの実家に預けられたそうだ
‖

しか⅛しそのレンスターも
帝国軍に侵略されて
戦火の中で母上は死んだ･･･‖
<!-- lit: My Father {-ue}, foreseeing [HON] that Augustria would go into turmoil of war,
‖ entrusted [HON] my sickly mother and young me to her family home in Leinster, I hear [SAY].
‖ But that Leinster too, being invaded by the imperial army, amid the fires of war Mother {-ue} died… -->

**Nanna:** {font_0}それでジャバ⅛ローに？
<!-- lit: And so, to Javarro? -->
**Ares:** {pause 16}{font_0}ああ､ヤツは俺をひろって育ててくれた
俺はヤツの傭兵軍団と共に
世界をわたり歩いてきたのだ{wait_press}
<!-- lit: Yeah, that fellow picked me up and raised me. I, together with that fellow's sellsword legion, have walked about across the world. -->
**Nanna:** {scroll_all}
{font_0}だから会えなかったのね･･･
アレス､ラケシス母様から
預かっていたものがあるの\
<!-- lit: That's why she couldn't meet you… Ares, there is something I have been keeping in trust from Mother {-sama} Lachesis. {feminine} -->
**Ares:** {pause 16}{font_0}うん？　･･･こ､これは？
･･･父上の！？
<!-- lit: Hm? … Th-this is? … Father {-ue}'s!? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}そう､エルトシャン王から
あなたにあてた手紙です
<!-- lit: That's right, it is a letter addressed to you {neutral} from King Eldigan. -->
**Ares:** {pause 16}{font_0}！　･･････な､なんと･･･
<!-- lit: ! … Wh-what… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}ねっ､わかったでしょう
エルトシャン王はシグルド様を
最後まで信頼されていたのよ‖

お二人は真の親友だったと思う
<!-- lit: See, you understood, didn't you. King Eldigan trusted [HON] Sigurd-sama to the very end. {feminine}
‖ I think the two [HON] were true close friends. -->
**Ares:** {pause 16}{font_0}そうだったのか･･･
俺は･･･まちがっていたようだ･･･
<!-- lit: So that's how it was… I… seem to have been mistaken… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}アレス､セリス様を守ってあげて
あなたの力が必要なの！
<!-- lit: Ares, protect Seliph-sama {as a favor}. Your {neutral} strength is necessary! {feminine} -->
**Ares:** {pause 16}{font_0}･･･わかったよナンナ
‖‖

おまえには剣を教えてやろう
俺の力､とくとみるがいい
<!-- lit: … All right, Nanna.
‖ To you {direct}, I will teach the sword. My strength, you should look at it closely. -->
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
<!-- lit: [Tine/Linda], do you {familiar} know Princess Ishtar? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､イシュタル様は
わたしを妹のように
可愛がって下さいました{wait_press}
<!-- lit: [POL] Yes, Ishtar-sama treated me fondly [HON] like a younger sister. -->
**Seliph:** {scroll_all}
彼女を迎えに来た少年は{play_sfx2b $E1}誰なのだろう
<!-- lit: Who could the boy who came to meet her be, I wonder? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}たぶん･･･ユリウス皇子です
<!-- lit: [POL] Probably… it is Imperial Prince Julius. -->
{wait_press}{play_song $83}\
**Seliph:** {scroll_all}
{font_0}えっ､ユリウス皇子だって！？
<!-- lit: Eh, Imperial Prince Julius, you say?! -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}はい､お二人は愛し合っておられます
だから､イシュタル様を･･･
<!-- lit: [POL] Yes, the two of them love each other [HON]. So, Ishtar-sama… -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}きみはユリウス皇子を知っているの？
<!-- lit: Do you {familiar} know Imperial Prince Julius? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}バーハラの都で何度かお会いしました
何と言えばよいのか･･･
‖‖

人をひきつける不思議な力と､
･･･氷のような冷たさを持った
恐ろしい方です‖

まるで人間ではないような･･･
<!-- lit: [POL] I met [HON] him several times in the capital of Belhalla. How should I say it…
‖ He is a fearsome person [HON] who has a strange power that attracts people, and… a coldness like ice.
‖ As if he were not human… -->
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
<!-- lit: Oh, a human! I'm saved!! -->
**Amid:** {pause 16}{font_0}どうしたんです？
<!-- lit: [POL] What happened? -->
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
<!-- lit: [CAS] If I tell it, it gets long, but; various things happened, you see.
‖ While I was lost on the road, a girl called Linda of the Liberation Army helped me, but
‖ shamefully, once again I am lost on the road like this. -->
**Amid:** {pause 16}{font_0}そうですか､リンダは私の妹です
私はアミ⅛ッド
私に出来る事があればお助けしましょう{wait_press}
<!-- lit: [POL] Is that so. Linda is my younger sister. I am Amid. If there is something I can do, let me help you [HON]. -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあ､あんた
リンダちゃんのお兄さんなのかい！
‖

ハハハ！　こんなところで会うなんて
{pause 16}･･･なさけない･･･
<!-- lit: [CAS] Then, you {blunt}, are Linda-chan's elder brother {-san}, is that it?!
‖ Hahaha! To meet in a place like this… how pathetic… -->
**Amid:** {pause 16}{font_0}そう落ちこまないで､もう大丈夫､
しばらく私と一緒に行きましょう
敵が現れたら私の後ろに隠れて下さい{wait_press}
<!-- lit: [POL] Don't be so down, it's all right now. For a while, let us go together with me. If an enemy appears, please hide behind me. -->
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･あんた､いいひとだな･･･
しかも兄妹そろって･･･
<!-- lit: … You {blunt}, you are a good person… And what's more, brother and sister both… -->
**Amid:** {pause 16}困った時は､おたがいさまですよ
<!-- lit: [POL] When in trouble, it is mutual {idiom: we help one another}. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}･･･いい人だ､あんたいい人だぁ･･･
‖

あんたにも､このまよけをやるよ
実はもしもって時の為に
もうひとつ持ってたんだ･･･､へへっ\
<!-- lit: [CAS] … You're a good person, you {blunt} are a good person…
‖ To you {blunt} too, I'll give this charm. In fact, for the time of "just in case," I was carrying one more… [cheeky] -->
**Amid:** {pause 16}{font_0}そうですか､
ありがたくもらっておきます
<!-- lit: [POL] Is that so. I will accept it gratefully. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}よーしっ､俺も帰ったら
アンナと一緒に
あんたらみたいな子供をつくるぞ！\
<!-- lit: [CAS] All right! When I too go home, together with Anna, I'll make children like you {blunt} two! -->
**Amid:** {pause 16}{font_0}その前に､この山をこえなくてはね､
さあ行きますよ
<!-- lit: [POL] Before that, we must cross this mountain, mustn't we. Come, let's go. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{right}{close_box}{unload_portrait}
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ちょっと待ってくれよ
俺はあんまり移動力がないんだからな！
<!-- lit: [CAS] Wait a moment! I don't have much movement, you know! -->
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
<!-- lit: [CAS] Whew, we've come quite high up, haven't we. Where is big brother {-chan}, I wonder? Manya, are you all right? Can you still fly? {feminine}
‖ To you {direct}, the name of my aunt {-sama}, who is called the hero of Silesse, is attached, after all. With only this much, you won't give in, right?
‖ When it becomes peaceful, let's go back to Silesse together, okay.
‖ Or else… [amused] shall I go as a bride to some nice person's place, or something?
‖ Either way, we have to try a little more! -->
{wait_press}

### Leif Near the Mountain
<!-- trigger: Reaches: Altena's mountain (Leif); once -->

#### `LeifNearMountain`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Leif
{font_0}ん？　･･･あそこに見えるのは
トラキアの女竜騎士！
･･･でも､なんだか悲しい目をしている･･･{wait_press}
<!-- lit: Hm? … What can be seen over there is a female dragon knight of Thracia! … But somehow she has sad eyes… -->

### Linda in the Tree
<!-- trigger: Reaches: the tree (Linda); once -->

#### `LindaOnTree`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left CivilianYoungMan
@right Linda
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}おおっ人間だ！　助かった！！
<!-- lit: Oh, a human! I'm saved!! -->
**Linda:** {pause 16}{font_0}どうしたの？
<!-- lit: What happened? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}ああ､解放軍に加えてもらおうと思って
旅に出たんだが､道に迷ってしまって･･･
‖

あんた､どうしてこんな山の中に？
<!-- lit: [CAS] Ah, thinking of getting myself added to the Liberation Army, I set out on a journey, but ended up lost…
‖ You {blunt}, why in the middle of mountains like this? -->
**Linda:** {pause 16}{font_0}わたしはセリス様と共に
平和のために戦ってるのよ
<!-- lit: [CAS] I, together with Seliph-sama, am fighting for peace, you know. {feminine} -->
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
<!-- lit: [CAS] Then you {blunt} are a person of the Liberation Army, is that it?! Hahaha! In a place like this, to be able to meet the Liberation Army…
‖ It's a pathetic story, but, having lost my nerve, I was just thinking of going back to the village.
‖ And my sweetheart Anna is probably worried too… -->
**Linda:** {pause 16}{font_0}そう･･･､
いっしょに戦えたらよかったのに･･･
<!-- lit: I see… It would have been good if we could have fought together, but… -->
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
<!-- lit: [CAS] Well, I'm a ballista, so I can barely move,
‖ even if I'd been taken in as a companion, I'd only have dragged your feet {idiom: held you back}, probably.
‖ That's right, will you tell me your {blunt} name? -->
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
<!-- lit: Linda? A name I've heard somewhere…
‖ [CAS] Well, fine, to you {blunt} I'll give this charm. I don't need it anymore, you see. -->
**Linda:** {pause 16}{font_0}ありがとう･･･
<!-- lit: Thank you… -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}じゃあな､がんばりなよ
あんたにナーガのご加護のあらんことを！
<!-- lit: [CAS] See you; do your best. May [ARC] Naga's blessing be upon you {blunt}! -->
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
<!-- lit: Seliph-sama's Liberation Army? Have you finally come for us!! -->
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Civilian 2 -->
{font_0}ありがたい､たすかったぜ！
<!-- lit: I'm grateful, I'm saved! -->
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Civilian 3 -->
{font_0}セリス様､ばんざ～い
<!-- lit: Seliph-sama, long live~! -->
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 4 -->
{font_0}ああ､戦士さま･･･
ありがとうございます！
<!-- lit: [POL] Ah, warrior-sama… thank you very much! -->
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 5 -->
{font_0}お願いです
{child_name Ced}さまをおたすけください
<!-- lit: [POL] Please. Please save [HON] [Ced/Hawk]-sama. -->
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Civilian 6 -->
{font_0}トラキアの竜騎士がおそってきます
どうかお気をつけて･･･
<!-- lit: [POL] Thracia's dragon knights are coming to attack. Please, be careful [HON]… -->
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
<!-- lit: At Munster's castle too, the inhabitants are planning a rebellion, I hear [SAY].
‖ The leader is a young mage called [Ced/Hawk]; he seems to be a Silessean, but he is very much adored by the people.
‖ But Munster is being targeted by Thracia too, so, will it be all right? -->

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
<!-- lit: [POL] Thracia has been aiming at this region since long ago.
‖ Each time, the Leinster royal house took the holy lance Gae Bolg in hand and protected us.
‖ But that Gae Bolg, with Quan-sama and Ethlyn-sama,
‖ and together with the life of Altena-sama, vanished into the Aed Desert… -->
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
<!-- lit: [POL] Thracia and Leinster were one country in the old days.
‖ [PLN] But, from some time or other, they came to hate one another… Why can't they live on friendly terms, I wonder? {feminine} -->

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
<!-- lit: [CAS] Waaah! Connacht's hitman {slangy loanword} Asaello has come! Everyone, run away! -->

{close_box}{unload_portrait}{pause 16}\
**Asaello:** ･････････
<!-- lit: … -->
‖

{left}
@left CivilianSmallGirl
<!-- direction: Loads on the left. -->
<!-- speaker: Small Girl -->
･････
<!-- lit: … -->
**Asaello:** {pause 16}どうした･･･､お前は逃げないのか？
<!-- lit: What's wrong… you {direct}, aren't you running away? -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
･･･おにいちゃん､悲しい目をしてるね･･･
<!-- lit: [CAS] … Big brother {-chan}, you have sad eyes, huh… -->
**Asaello:** {pause 16}･･･俺は･･･
<!-- lit: … I… -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
<!-- speaker: Small Girl -->
はい､これあげる！
みんなであつめた木の実なんだよ
‖

たべると､きっと力がわいてくるから！
ね､元気だして！
<!-- lit: [CAS] Here, I'll give you this! They're nuts we all gathered, you know.
‖ If you eat them, strength will surely well up! Hey, cheer up! -->
**Asaello:** {pause 16}･･･ありがとう
<!-- lit: … Thank you. -->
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
<!-- lit: The Kingdom of Thracia is a country founded by the dragon knight Dain [ARC].
‖ He, taking the lance of heaven Gungnir in hand, fought the demon king.
‖ The Holy Knight Njörun, who is the ancestor of the Kingdom of Leinster, is said [SAY] to be Dain's younger sister, but… -->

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
<!-- lit: [POL] Ah! Thank you very much.
‖ Ever since I heard rumors of the Liberation Army, I have been waiting all along for this day to come. Seliph-sama is our light of hope!
‖ In thanks, I offer [HON] you this Power Ring. Please do take it [HON]. -->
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
<!-- lit: [gloating] Coming as far as such a place, you {direct} too are one of odd tastes, aren't you [ARC].
‖ Well, since you went to the trouble of coming [ARC], I'll give you something good.
‖ This is, you see, called a Thief Band; a mysterious armband [ARC] that gives you a thief's abilities.
‖ [gloating] Treasure it well [ARC]. -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Banba
<!-- trigger: Combat: anyone vs Banba; once -->

#### `BanbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}くらえ！　エルファイアー！！
<!-- lit: Take this! Elfire!! -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}フェトラ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: Fotla, Eriu, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Bloom
<!-- trigger: Combat: anyone vs Bloom; once -->

#### `BloomBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bloom
{font_0}くっ･･･これはいったい
どうしたことだ
きさまら･･･ゆるさんぞ！{wait_press}
<!-- lit: [gritted] … What on earth has happened with this! You {contempt} lot… I will not forgive you! -->

### Battle Coulter
<!-- trigger: Combat: anyone vs Coulter; once -->

#### `CoulterBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Coulter
{font_0}ふふふ･･･
悪いが､死んでもらうぞ
<!-- lit: [smug] … Sorry, but I'll have you die. -->
{wait_press}

### Battle Eriu
<!-- trigger: Combat: anyone vs Eriu; once -->

#### `EriuBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}くらえ！　エルサ⅛ンダー！！
<!-- lit: Take this! Elthunder!! -->
{wait_press}

### Battle Eriu: Triangle Attack
<!-- trigger: Combat: Eriu lands a triangle attack -->

#### `EriuTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}ヴァンパ､フェトラ､
こんどこそいくわよ！　
トライアングルアターック！！{wait_press}
<!-- lit: Banba, Fotla, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Febal
<!-- trigger: Combat: anyone vs Febal (or Asaello); once -->

#### `FebalAsaello_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}すまない･･･
これも金のためだ･･･
<!-- lit: Sorry… This too is for the money… -->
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
<!-- lit: Y-you {contempt} are [Febal/Asaello]! Curse you! You betrayed me!! -->
<!-- speaker: Febal / Asaello -->
**Febal:** {pause 16}{font_0}すまねぇな､よくかんがえてみれば
あんたに手をかすなんてまっぴらだ
悪いが死んでもらうぜ{wait_press}
<!-- lit: [CAS] Sorry, you know, now that I think it over carefully, lending a hand to you {blunt} is out of the question. Sorry, but I'll have you die. -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､どいつもこいつも･･･
<!-- lit: [gritted] … every single one of them… -->
{wait_press}

### Battle Fotla
<!-- trigger: Combat: anyone vs Fotla; once -->

#### `FotlaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}くらえ！　エルウインド！！
<!-- lit: Take this! Elwind!! -->
{wait_press}

### Battle Fotla: Triangle Attack
<!-- trigger: Combat: Fotla lands a triangle attack -->

#### `FotlaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}ヴァンパ､エリウ､
こんどこそいくわよ！
トライアングルアターック！！{wait_press}
<!-- lit: Banba, Eriu, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Ishtar
<!-- trigger: Combat: anyone vs Ishtar; once -->

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}すまない･･･死んでもらう！
トールハンマー！！
<!-- lit: Sorry… I'll have you die! Mjolnir!! -->
{wait_press}

### Battle Maikov
<!-- trigger: Combat: anyone vs Maikov; once -->

#### `MaikovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMaikov
{font_0}この土地はわれらのものだ
きさまたちに
奪われてたまるか{wait_press}
<!-- lit: This land is ours. [CAS] As if it'd be taken by you {contempt} lot! -->

### Battle Muhano
<!-- trigger: Combat: anyone vs Muhano; once -->

#### `MuhanoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMuhano
{font_0}くっ･･･反乱軍め･･･
<!-- lit: [gritted] … Those rebel army {disparaging}… -->
{wait_press}

### Battle Ove
<!-- trigger: Combat: anyone vs Ove; once -->

#### `OveBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueOve
{font_0}なかなかやるな
しか⅛しそれも､ここまでだ！
<!-- lit: Not bad. But even that ends here! -->
{wait_press}

### Battle Patty-Febal
<!-- trigger: Combat: Patty vs Febal, or Daisy vs Asaello; once -->

#### `PattyDaisy_FebalAsaelloBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
<!-- speaker: Febal / Asaello -->
{font_0}え？　{child_name Patty}･･･って､
そんなことはないよな
<!-- lit: [CAS] Huh? [Patty/Daisy]… I mean, such a thing isn't the case, right? -->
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
<!-- lit: Y-you {contempt}, Sigurd's… Brat, you {contempt} alone I will not leave alive! -->
**Seliph:** {pause 16}{font_0}ブルーム王､それは私の言葉だ
もはや逃げられない､あきらめろ
<!-- lit: King Bloom, those are my words. You can no longer escape; give up. -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}く､くそ･･･ほざくな小僧！
この上は貴様も道連れだ！
<!-- lit: [RUD] D-damn… Don't spout nonsense, brat! In this extremity, you {contempt} too are my traveling companion {idiom: dragged down with me}! -->
{wait_press}

### Battle Tine-Bloom
<!-- trigger: Combat: Tine (or Linda) vs Bloom at range 1-2, before the fight; once -->

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {child_name Tine}{font_0}か･･･この恩知らずめ！
<!-- lit: [Tine/Linda], is it… You ungrateful wretch! -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}でも､お母さまを死に追いやったのは､
あなたです
忘れたとは言わせません！{wait_press}
<!-- lit: [POL] But the one who drove Mother {-sama} to her death is you {neutral}. I will not let you say that you forgot! -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､くそ･･･
<!-- lit: [gritted] Damn… -->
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
<!-- lit: Oh, you {neutral} are [Tine/Linda], aren't you. Why with the enemy? -->
<!-- speaker: Tine / Linda -->
**Tine:** {pause 16}{font_0}イシュタル姉様！？
ご､ごめんなさい･･･
<!-- lit: Elder sister {-sama} Ishtar?! I-I'm sorry… -->
{wait_press}
**IshtarCh08:** {scroll_all}
<!-- speaker: Ishtar -->
{font_0}そう､裏切ったのね･･･
見そこなったわ､{child_name Tine}！
<!-- lit: So… you betrayed, huh… I misjudged you, [Tine/Linda]! {feminine} -->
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
<!-- lit: Ah, bitter regret… Fotla, Eriu… -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}ぐぐっ･･･無念だ･･･
<!-- lit: [groan] … Bitter regret… -->
{pause 200}\

### Death Coulter
<!-- trigger: Defeated: Coulter -->

#### `DeathQuote/Gen2EnemyNPC/Coulter`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Coulter
{font_0}トラキアに栄光あれ！
･･･ぐふっ
<!-- lit: May [ARC] glory be upon Thracia! … [groan] -->
{pause 200}\

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}ヴァンパ､フェトラ･･･
これまでだな･･･
<!-- lit: Banba, Fotla… This is as far as it goes… -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}くっ･･･反乱軍め･･･
<!-- lit: [gritted] … The rebel army {disparaging}… -->
{pause 200}\

### Death Maikov
<!-- trigger: Defeated: Maikov -->

#### `DeathQuote/Gen2EnemyNPC/Maikov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMaikov
{font_0}トラキアばんざい！
･･･ぐふっ
<!-- lit: Long live Thracia! … [groan] -->
{pause 200}\

### Death Muhano
<!-- trigger: Defeated: Muhano -->

#### `DeathQuote/Gen2EnemyNPC/Muhano`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMuhano
{font_0}われらがこうも
たやすく敗れるとは･･･
ブルーム王よ､お許しあれ･･･{pause 200}\
<!-- lit: That we, even so easily, should be defeated… King Bloom, grant [ARC] your pardon [HON]… -->

### Death Ove
<!-- trigger: Defeated: Ove -->

#### `DeathQuote/Gen2EnemyNPC/Ove`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueOve
{font_0}ば､ばかな･･･
<!-- lit: A-absurd… -->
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
<!-- lit: [CAS] Wa-wait, hey, [Patty/Daisy]! I am big brother {-chan}! Don't act rashly!! -->
