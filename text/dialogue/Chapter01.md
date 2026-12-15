# Chapter 1

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans south to the Grannvale–Verdane border. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}エバンス城にエーディンの姿はなかった｡
<!-- lit: At Evans Castle there was no sign of Edain. -->
‖

<!-- direction: The camera pans west to Verdane. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}すでに公女はヴェルダン国内へと､
連れ去られた後だったのだ｡‖
<!-- lit: Already the princess had been carried off into Verdane's territory. -->

<!-- direction: **Verdane lights up**. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}ヴェルダンは､深い森におおわれた国｡
<!-- lit: Verdane is a country covered by deep forest. -->
‖

たびたび　国境を荒らしたヴェルダンを
グランベルの人々は蛮族と呼んでいる｡‖
<!-- lit: Verdane, which time and again ravaged the border, the people of Grannvale call barbarians. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: As the second line begins, Batu's portrait fades in at the top left of the map. -->
今のヴェルダン王バトゥの代になって､
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBatu1}{pause 4}{wm_fade_in_portrait WM_PortraitSlot1, [32, 2]}国境での戦いは止んでいた｡‖
<!-- lit: Since the reign of the present Verdane king, Batu, the fighting at the border had stopped. -->

おだやかな性格のバトゥ王は､
野望にもえる息子たちをなだめ‖

グランベルとの和平を保っていたのだ｡
<!-- lit: King Batu, of a gentle character, soothed his sons, who burned with ambition, and kept the peace with Grannvale. -->
‖

しか⅛し､その和平は
他ならぬバトゥ自身によって破られた｡‖
<!-- lit: However, that peace was broken by none other than Batu himself. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}バトゥ王は､三人の息子たちに
グランベル侵略の命を下した｡‖
<!-- lit: King Batu handed down to his three sons the order to invade Grannvale. -->

<!-- direction: The portraits of Cimbaeth (right), Munnir (bottom left) and Jamke (centre) fade in as each is named. -->
ジェノア城の次男キンボイス{pause 4}{wm_load_portrait WM_PortraitSlot3, PortraitCimbaeth}{wm_fade_in_portrait WM_PortraitSlot3, [184, 58]}‖

{font_0}マーファ城には､長兄ガンドルフ
{pause 4}{wm_load_portrait WM_PortraitSlot4, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot4, [64, 96]}{font_0}そして末弟ジャムカ{pause 4}{wm_load_portrait WM_PortraitSlot5, PortraitJamke}{wm_fade_in_portrait WM_PortraitSlot5, [112, 64]}‖

森にひそむ蛮族たちが
シグルドを待ち受けている｡‖
<!-- lit: The second son Cimbaeth of Genoa Castle; at Marpha Castle, the eldest brother Munnir, and the youngest brother Jamke: the barbarians lurking in the forest lie in wait for Sigurd. -->

<!-- direction: Batu's and his sons' portraits fade out. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}エーディンは一体､どこにいるのか､
バトゥ王はなぜ､戦いを望むのか･･･｡‖
<!-- lit: Where on earth is Edain? Why does King Batu want war…? -->

目の前にひろがるのは､
昼なお暗い､ヴェルダンの大森林｡‖

精霊が住むという森に､
シグルドは足をふみいれようとしていた｡‖
<!-- lit: What spreads before his eyes is the great forest of Verdane, dark even at midday. Into the forest where spirits are said to live, Sigurd was about to set foot. -->

## The Opening: Nordion, Evans, Genoa
<!-- act: Genoa -->
<!-- trigger: Chapter start -->

### Nordion's Border
<!-- setting: EXT. NORDION — MAP -->
<!-- direction: Fade in on the north edge of the map. -->

#### `Opening1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left EldiganCh01
@right Soldier2
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}ごくろうだな､
国境の守りはたのん⅛だぞ
<!-- lit: Good work. I'm counting on you for the guarding of the border. -->
<!-- speaker: Cross Knight -->
**Soldier2:** {pause 16}はっ､エルトシャン様！
<!-- lit: Yes sir, Lord Eldigan! -->
{wait_press}

### Evans: Eldigan and Sigurd
<!-- setting: INT. EVANS CASTLE — THRONE ROOM -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right Sigurd
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}シグルド､久しぶりだな
エバンスを制圧するとは､
どういうわけだ？‖

ヴェルダンに
攻めこもうとでもいうのか？
<!-- lit: Sigurd, it's been a long time. Subduing Evans: what is the reason? Do you mean to invade Verdane or something? -->
**Sigurd:** {pause 16}エルトシャン､よく来てくれた
ユングヴィのエーディン公女が､
連れ去られた‖‖

ヴェルダンがどうしても
公女を返さないのなら､
戦うよりほかに仕方がないのだ‖
<!-- lit: Eldigan, good of you to come. Princess Edain of Yngvi has been carried off. If Verdane will not return the princess no matter what, there is no way but to fight. -->

<!-- speaker: Eldigan -->
**EldiganCh01:** なるほど､そういうことか
しか⅛し､今エバンス城をあければ､
‖

アグストリアの諸公が､
いらぬ野心を起こしかねんな･･･
わかった､おまえの背後は､俺が守ろう\
<!-- lit: I see, so that's how it is. But if you leave Evans Castle empty now, the lords of Augustria may well get needless ambitions… All right. Your back, I will guard. -->
**Sigurd:** {pause 16}すまない､エルトシャン
戦いが終わったら､また会おう
‖‖

昔のように､おまえとワイン⅛でも
くみかわしたいものだ
<!-- lit: Sorry, Eldigan. When the fighting is over, let's meet again. I'd like to share wine or something with you, as in the old days. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** 楽しみにしているぞ､シグルド
武運をいのっている！
<!-- lit: I'm looking forward to it, Sigurd. I am praying for your fortunes in war! -->
{wait_press}

### Genoa: Cimbaeth and Ayra
<!-- setting: INT. GENOA CASTLE — HALL -->

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Cimbaeth
@right Ayra
**Cimbaeth:** {font_0}アイラよ､わかっているだろうな
おれが城を留守にするあいだ
しっか⅛り守れよ‖

もし､おか⅛しなマネをすれば
ガキの命はないと思え
<!-- lit: Ayra, you understand, I suppose. While I'm away from the castle, guard it well. If you do anything funny, consider the brat's life gone. -->
‖

@swap left YoungShannan
<!-- direction: Cimbaeth's portrait is swapped out for Shannan's, on the left. -->
<!-- speaker: Shannan -->
アイラ､ぼくは大丈夫だ
だからこんな奴等の
いいなりになっちゃだめだよ！\
<!-- lit: Ayra, I'm all right. So you mustn't do whatever these guys say! -->
**Ayra:** {pause 16}シャナン･･･
<!-- lit: Shannan… -->
‖‖

@swap left Cimbaeth
<!-- direction: Shannan's portrait is swapped back out for Cimbaeth's. -->
**Ayra:** キンボイス､約束は守る
だからシャナンには手出しはするな
‖

だが､この戦いが終われば
本当にこの子を返してくれるのだろうな
<!-- lit: Cimbaeth, I will keep the promise. So don't lay a hand on Shannan. But when this fight is over, you will really give this child back to me, won't you? -->
{wait_press}
**Cimbaeth:** {scroll_all}
ああ､心配するな､エバンスの城さえ
取り戻せば返してやるよ
<!-- lit: Yeah, don't worry. If only you take back Evans Castle, I'll give him back. -->
**Ayra:** {pause 16}わかった
しか⅛し､もし約束を破れば
ただではおかない‖‖

地獄のそこまでも追いかけて
おまえの首をたたき落としてやる
その事､忘れるなよ！‖
<!-- lit: Understood. But if you break the promise, I won't leave you be. I'll chase you even to the bottom of hell and knock your head off. Don't forget that! -->

**Cimbaeth:** おお､こええ！　可愛い顔をして
恐ろしいことを言う女だぜ
‖

まあしか⅛し､
剣のうでは確かにすげぇからな
敵にするつもりはねぇよ､安心しな‖
<!-- lit: Ooh, scary! A woman who says frightening things with a pretty face. Well, but your skill with the sword really is amazing, so I've no intention of making you an enemy. Relax. -->

@swap left YoungShannan
<!-- direction: Cimbaeth's portrait is swapped out for Shannan's. -->
**Ayra:** シャナン､まっててね
少しの間だけ辛抱して
<!-- lit: Shannan, wait for me, okay? Bear it for just a little while. -->
‖

**YoungShannan:** アイラ､だめだよ！{right}{unload_portrait}{close_box}{pause 12}\
<!-- speaker: Shannan -->
**YoungShannan:** 　行っちゃだめだ！！
<!-- lit: Ayra, no! You mustn't go!! -->
{wait_press}

### Cimbaeth Marches
<!-- setting: EXT. GENOA — MAP -->
<!-- direction: A Genoa guard comes out and the guard commander appears on the castle tile. -->

#### `Opening4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Cimbaeth
{font_0}ふっ､よしてめえら､でかけるぜ
エバンスを取り戻すんだよ！
<!-- lit: Heh. Right, you lot, we're heading out. We're taking back Evans! -->
{wait_press}

## Edain Escapes Marpha
<!-- trigger: Turn 2, player phase -->
<!-- setting: EXT. MARPHA CASTLE — MAP -->

### At the Gate
#### `EdainGroupSpawn1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Jamke
@right Edain
**Jamke:** {font_0}エーディン､
そのガキを連れて早く逃げろ
‖

グズグズしてたら
ガンドルフの兄貴に見つかっちまうぜ
<!-- lit: Edain, take that kid and run, quickly. If you dawdle, my brother Munnir will find you. -->
**Edain:** {pause 16}ジャムカ王子､
あなたは一緒にきてくださらないの
<!-- lit: Prince Jamke, will you not come with us? -->
{wait_press}
**Jamke:** {scroll_all}
兄貴達のきたないやり方は
がまんならないが
それでも親父は裏切れない‖

俺はヴェルダン城に戻って
もう一度､親父を説得してみる
<!-- lit: My brothers' dirty ways I can't stand, but even so I can't betray my old man. I'll go back to Verdane Castle and try once more to persuade my old man. -->
**Edain:** {pause 16}そうね､こんな争いは
一日も早く終わるべきです
‖‖

ジャムカ王子､あなただけが頼り
どうか､バトゥ王に
戦争をやめるよう説得して下さい{wait_press}{left}{scroll_all}
<!-- lit: That's right. A conflict like this should end even one day sooner. Prince Jamke, you are my only hope. Please, persuade King Batu to stop the war. -->

@swap left Dew
<!-- direction: Jamke's portrait on the left is swapped out for Dew's. -->
エーディン､早く行こうよ
‖

マジにやばいよ
おいら､こんど捕まったら
ガンドルフに角をぬかれちまうよ\
<!-- lit: Edain, let's go, quick. It's seriously bad. If I get caught this time, Munnir'll pull my horns out. -->
@swap right Jamke
<!-- direction: Edain's portrait on the right is swapped out for Jamke's. -->
デュー､おまえが捕まったのは
盗みを働いたからで､
いわば自業自得というやつだ‖‖

エーディンがどうしてもと言うから
一緒に逃がしてやったが
約束は守るんだろうな‖
<!-- lit: Dew, you were caught because you committed theft; it's what you call getting what you deserve, so to speak. Because Edain insisted, I let you escape with her, but you'll keep your promise, won't you? -->

**Dew:** わかってるよ
エーディンとも約束したし
こんどこそ盗賊から足をあらうよ\
<!-- lit: I know. I promised Edain too, and this time for sure I'll wash my feet of thieving. -->
**Jamke:** {pause 16}そうか､それなら何も言わん
もう行け！
<!-- lit: I see. Then I'll say nothing more. Go now! -->
{wait_press}

### Jamke Looks Back
#### `EdainGroupSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Jamke
{font_0}エーディン､きみとはもう一度あいたい
その時は･･･
<!-- lit: Edain, I want to meet you once more. When that time comes… -->
{wait_press}

### Munnir Hears
<!-- setting: INT. MARPHA CASTLE — HALL -->

#### `EdainGroupSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Munnir
何！？　ジャムカがエーディンを逃がして
ヴェルダン本城に帰っただと？
くっ､･･･バカな弟め！‖

てめえら､
あの女と盗賊のガキを取り戻してこい
抵抗すれば殺してもかまわねぇぞ{wait_press}
<!-- lit: What?! Jamke let Edain escape and went back to Verdane's main castle? Tch… stupid little brother! You lot, go and get back that woman and the thief brat. If they resist, it doesn't matter if you kill them. -->

## Munnir Rallies His Vanguard
<!-- trigger: Marpha phase; if Munnir's vanguard is incomplete -->
<!-- setting: EXT. MARPHA — MAP -->

#### `MunnirRallyVanguard`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Munnir
{font_0}おらおら､なにをしてやがる！
準備のできた奴から､
どんどん出撃するんだ！‖

奴等をこの城に近づけてはならんぞ！！
<!-- lit: Hey, hey, what the hell are you doing! Whoever's ready, sortie, one after another! You mustn't let them near this castle!! -->
{wait_press}

## Ayra Stirs
<!-- trigger: Verdane phase; if foes are near Genoa -->
<!-- setting: EXT. GENOA — MAP -->

#### `AyraStartsMoving`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Ayra
{font_0}いよいよか･･･
私に近づく者はあわれだな･･･{wait_press}
<!-- lit: So it's come at last… Pitiful are those who come near me… -->

## Genoa Taken: Shannan
<!-- trigger: Seize: Genoa -->

### Seize Genoa: If Ayra Lives
<!-- trigger: Seize: Genoa; if Ayra is alive -->
<!-- setting: INT. GENOA CASTLE — HALL -->

#### `GenoaSeizedAyraAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､城内の牢に
幼い子供が捕らえられていました
<!-- lit: Lord Sigurd, in the castle's prison a young child was being held captive. -->
‖

@swap left YoungShannan
<!-- direction: Oifey's portrait on the left is swapped out for Shannan's. -->
<!-- speaker: Shannan -->
･････
<!-- lit: … -->
**Sigurd:** {pause 16}どうした､なぜ黙っている？
捕らえられた訳を話してほしい
<!-- lit: What's wrong, why are you silent? I'd like you to tell me why you were captured. -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
･･･おまえは
キンボイスの仲間じゃないのか
<!-- lit: …Aren't you one of Cimbaeth's gang? -->
**Sigurd:** {pause 16}キンボイスは私たちが倒した
もう何も恐れることはない
<!-- lit: Cimbaeth, we defeated. There is nothing to fear any more. -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
え！　それじゃアイラは
もう戦わなくていいんだね
‖

アイラ姉さんは､ぼくのために
むりやり戦わされていたんだ
おねがい！　アイラをたすけて！！\
<!-- lit: Eh! Then Ayra doesn't have to fight any more, right? Big sister Ayra was being made to fight by force, for my sake. Please! Save Ayra!! -->
**Sigurd:** {pause 16}あの女剣士､なにか訳があって
戦っているように見えたが
やっぱりそうだったか･･･‖‖

わかった､彼女にきみがぶじだった事を
知らせてこよう､きみの名は？
<!-- lit: That woman swordsman: it looked as though she was fighting for some reason, and it was so after all… All right. I'll go and let her know that you were safe. Your name? -->
‖

<!-- speaker: Shannan -->
**YoungShannan:** シャナン､
･･･イザーク王国の王子､シャナンだ･･･
<!-- lit: Shannan. …The prince of the kingdom of Isaach, Shannan… -->
**Sigurd:** {pause 16}イザークの王子･･･そうだったか
‖‖

いろいろと事情があるのだろうが
しばらくは､わが軍と
行動を共にするといい‖

今は辛抱するんだ
いずれ国に帰れる日もあるだろうから
<!-- lit: The prince of Isaach… so that's how it was. There are probably all sorts of circumstances, but for a while you should act together with our army. Be patient for now. Since some day there will surely be a day you can go home to your country. -->
{wait_press}{left}{scroll_all}

@swap left YoungOifey
<!-- direction: Shannan's portrait is swapped out for Oifey's. -->
<!-- speaker: Oifey -->
しか⅛しシグルド様
我が国は今イザーク王国と
戦争の真っ最中です‖

国王にご報告しなくともよいのですか
<!-- lit: But Lord Sigurd, our country is now in the very middle of a war with the kingdom of Isaach. Is it all right not to report this to the king? -->
**Sigurd:** {pause 16}オイフェ､イザークとは
確かに戦争をしている
しか⅛し子供には関係のないことだ‖‖

しばらくは私が預か⅛り
いずれ機会を見つけて
国に帰してあげようと思う‖
<!-- lit: Oifey, with Isaach we are certainly at war. But it is something that has nothing to do with a child. For a while I'll take him in my keeping, and in time, finding a chance, I mean to send him home to his country. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､わか⅛りました
<!-- lit: Yes, understood. -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Oifey (aside) -->
**YoungOifey:** {pause 64}やっぱり､シグルド様は
おやさしい方だな･･･
<!-- lit: As I thought, Lord Sigurd is a kind person… -->
{wait_press}

### Seize Genoa: If Ayra Is Dead
<!-- trigger: Seize: Genoa; if Ayra is dead -->
<!-- setting: INT. GENOA CASTLE — HALL -->

#### `GenoaSeizedAyraDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､城内の牢に
幼い子供が捕らえられていました
<!-- lit: Lord Sigurd, in the castle's prison a young child was being held captive. -->
‖

@swap left YoungShannan
<!-- direction: Oifey's portrait is swapped out for Shannan's. -->
**Sigurd:** きみは誰だ？　なまえはなんという？
<!-- lit: Who are you? What is your name? -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
シャナン･･･イザークの王子シャナン､
･･･お前達は
キンボイスの仲間じゃないのか\
<!-- lit: Shannan… Shannan, prince of Isaach. …Aren't you lot Cimbaeth's gang? -->
**Sigurd:** {pause 16}え､イザークの王子！？
･･･これは失礼した
私はグランベルの聖騎士シグルドという‖‖

キンボイスは私たちが倒した
もう何も心配はいらない
<!-- lit: Eh, the prince of Isaach?! …I beg your pardon. I am called Sigurd, holy knight of Grannvale. Cimbaeth, we defeated. There's nothing to worry about any more. -->
‖

<!-- speaker: Shannan -->
**YoungShannan:** え！　それじゃアイラは
もう戦わなくていいんだね
‖

アイラはぼくのために
むりやり戦わされていたんだ
おねがい！　アイラをたすけて！！\
<!-- lit: Eh! Then Ayra doesn't have to fight any more, right? Ayra was being made to fight by force, for my sake. Please! Save Ayra!! -->
**Sigurd:** {pause 16}アイラ！？　あの女剣士の事か･･･
･･･しか⅛し彼女は･････
<!-- lit: Ayra?! You mean that woman swordsman… …But she… -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
まさか･･･しんじゃったの？
･･･お前達が殺したのか！？
<!-- lit: Surely not… did she die? …Did you lot kill her?! -->
**Sigurd:** {pause 16}すまない､
そんな事情があったとは知らなくて･･･
<!-- lit: I'm sorry. I didn't know there were such circumstances… -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
ああ､アイラ姉さん･･･
<!-- lit: Ah, big sister Ayra… -->
‖

@swap left YoungOifey
<!-- direction: Shannan's portrait is swapped out for Oifey's. -->
**Sigurd:** オイフェ､
この子のきもちが落ちつくまで
おまえが面倒をみてやってくれ‖
<!-- lit: Oifey, until this child's feelings settle, you look after him for me. -->

<!-- speaker: Oifey -->
**YoungOifey:** しか⅛しシグルド様
我が国は今イザーク王国と
戦争の真っ最中です‖

国王にご報告しなくともよいのですか
<!-- lit: But Lord Sigurd, our country is now in the very middle of a war with the kingdom of Isaach. Is it all right not to report this to the king? -->
**Sigurd:** {pause 16}オイフェ､
イザークとは確かに戦争をしている
しか⅛し子供には関係のないことだ‖‖

しばらくは私が預か⅛り､
いずれ機会を見つけて
国に返してあげようと思う‖
<!-- lit: Oifey, with Isaach we are certainly at war. But it is something that has nothing to do with a child. For a while I'll take him in my keeping, and in time, finding a chance, I mean to return him to his country. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､わか⅛りました
<!-- lit: Yes, understood. -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Oifey (aside) -->
**YoungOifey:** {pause 64}やっぱり､シグルド様は
おやさしい方だな･･･
<!-- lit: As I thought, Lord Sigurd is a kind person… -->
{wait_press}

## Ayra Learns of Genoa
<!-- act: Marpha -->

### The News
<!-- trigger: Verdane phase; after Genoa falls; if Ayra lives and has not talked to Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `GenoaSeizedAyraResponse`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Ayra
{font_0}なに！？　ジェノア城が
グランベルに奪われただと？
くっ､シャナンを助けねば･･･{wait_press}
<!-- lit: What?! Genoa Castle has been taken by Grannvale, you say? Tch, I must save Shannan… -->

### Ayra Retakes Genoa
<!-- trigger: Seize: Genoa by Ayra's army (Verdane); once -->
<!-- setting: EXT. GENOA — MAP -->

#### `AyraDestroysGenoa`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Ayra
{font_0}シャナンがいない！？
くっ､グランベルの連中が連れ去ったか
奴等､生か⅛してはおかぬ！{wait_press}
<!-- lit: Shannan isn't here?! Tch, the Grannvale lot carried him off, did they? Those men, I won't leave them alive! -->

## Sigurd and Ayra
<!-- trigger: Talk: Sigurd → Ayra; once, after Genoa is seized -->
<!-- setting: EXT. FIELD — MAP -->
<!-- direction: Afterwards Ayra joins Sigurd's army, the response in 9a is closed, and Ayra's talk to Quan is opened. -->

#### `SigurdAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Ayra
**Sigurd:** {font_0}まて､アイラ！
シャナン王子は私たちが取り戻した
もう戦わなくていいんだ\
<!-- lit: Wait, Ayra! Prince Shannan, we have taken back. You don't have to fight any more. -->
**Ayra:** {pause 16}なに！？　シャナンを助けてくれた？
それは本当なのか！
<!-- lit: What?! You saved Shannan? Is that true?! -->
{wait_press}
**Sigurd:** {scroll_all}
ああ､きみがイザーク王の妹である事も
シャナン王子からきいた
‖

きみがグランベルを憎み
我らに敵対するのもわかる
‖

しか⅛し､きみはあの幼い王子を
守らねばならない筈だ
‖

こんなつまらない戦いで
命を落としていいのか
<!-- lit: Yes. That you are the King of Isaach's sister, I also heard from Prince Shannan. That you hate Grannvale and oppose us, I understand too. But you are supposed to have to protect that young prince. Is it all right to lose your life in a worthless fight like this? -->
**Ayra:** {pause 16}私は死を決意した兄王から
シャナンを託されて
この国まで落ちのびてきた‖‖

確かにヴェルダンなどのために
死にたくはない
‖

シャナンが成人し､立派な王となるまで
私は死ぬわけにはいかない
<!-- lit: I was entrusted with Shannan by my brother the king, who had resolved to die, and fled as far as this country. Certainly, I do not want to die for the likes of Verdane. Until Shannan comes of age and becomes a fine king, I cannot die. -->
‖

**Sigurd:** ならば剣をおさめよ
私も光の戦士バルドの末裔
きみの信頼を裏切るようなことはしない\
<!-- lit: Then sheathe your sword. I too am a descendant of Baldr, warrior of light. I will not do anything that betrays your trust. -->
**Ayra:** {pause 16}わかった･･･それなら私も恩にむくいる
それがイザークの戦士の掟だ
しばらくは､あなたにこの剣をささげよう‖‖

だがグランベルが
憎い敵である事は､今も変わらぬ
‖

いずれ剣を交える日も来る事を
覚悟しておいてほしい
<!-- lit: Understood… Then I too will repay the debt. That is the law of an Isaach warrior. For a while I will dedicate this sword to you. But that Grannvale is a hated enemy does not change, even now. I want you to be prepared that one day the day will come when we cross swords. -->
‖

**Sigurd:** 戦争とは残酷なものだ
イザークの剣士アイラ､
･･･私はきみを敵にはしたくない{wait_press}
<!-- lit: War is a cruel thing. Ayra, swordswoman of Isaach… I do not want to make you an enemy. -->

## Heirhein Marches
<!-- trigger: Heirhein phase; after Genoa or Marpha falls -->
<!-- direction: Heirhein's army rides in from the top edge in waves of three, Elliot last. -->

### Elliot
<!-- setting: EXT. NORTH BORDER — MAP -->

#### `HeirheinSpawn1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}ふっ､グランベルめ
わずかな兵でヴェルダンに攻め込むとは
バカなヤツらよ‖

よし､今がチャンスだ
エバンスを制圧し､
一気に国境を突破する！{wait_press}
<!-- lit: Heh, Grannvale, damn them. Invading Verdane with only a few soldiers: what fools. Right, now's the chance. We'll subdue Evans and break through the border in one stroke! -->

### The Cross Knight Sees Them
<!-- setting: EXT. NORDION BORDER — MAP -->

#### `HeirheinSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Soldier2
<!-- speaker: Cross Knight -->
{font_0}････あれは！？
ハイライン軍！！
エルトシャン様にお知らせせねば！{wait_press}
<!-- lit: …That is?! The Heirhein army!! I must inform Lord Eldigan! -->

## Nordion Rides Out
<!-- trigger: Nordion phase; after Heirhein appears -->

### The Throne Room
<!-- setting: INT. NORDION CASTLE — THRONE ROOM -->

#### `NordionSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right EldiganCh01
<!-- direction: As he says "Lachesis, take care of the castle", her portrait loads on the left. -->
<!-- speaker: Eldigan -->
{font_0}なに？　ハイライン軍が
エバンスに向けて出撃しただと！？
‖

うむ･･･
やはりエリオットの軍が動いたか
ラケシス､城をたのむ{left}
@left Lachesis
**EldiganCh01:** ‖

俺はシグルドを助けねばならん
<!-- lit: What? The Heirhein army has sortied toward Evans, you say?! Hmm… So Elliot's army has moved, as I thought. Lachesis, I'm counting on you for the castle. I must help Sigurd. -->
‖

**Lachesis:** ええ､兄上､わかっています
どうかシグルド様の
お力になってあげて下さい\
<!-- lit: Yes, Brother, I understand. Please, be a strength to Lord Sigurd. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}よし！　クロスナイツ出撃する！
敵はハイライン国の王子エリオット
つまらぬ戦だが油断はするなよ{wait_press}
<!-- lit: Right! The Cross Knights sortie! The enemy is Elliot, prince of the kingdom of Heirhein. It's a worthless battle, but don't be careless! -->

### Eldigan Meets Elliot
<!-- setting: EXT. NORTH BORDER — MAP -->

#### `NordionSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left EldiganCh01
@right ElliotCh02
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}エリオット･･･空き巣ねらいとは
騎士の風上にもおけぬな
‖

ここは黙って軍を引け
貴公も俺とは戦いたくなかろう
<!-- lit: Elliot… aiming at an empty house: you are not fit to stand upwind of a knight. Here, withdraw your army without a word. You too would not want to fight me. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}狂ったか､エルトシャン！
グランベルに味方するつもりか！
<!-- lit: Have you gone mad, Eldigan? Do you intend to side with Grannvale?! -->
{wait_press}
**EldiganCh01:** {scroll_all}
<!-- speaker: Eldigan -->
貴公こそ主命に背いているのが
分からないのか
‖

我らが盟主とあおぐアグスティ王は
グランベルとの戦いを
望んではおられない\
<!-- lit: Can you not see that you are the one defying your lord's command? The King at Augusta, whom we look up to as our sovereign, does not wish for war with Grannvale. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}バカめ､おいぼれのたわごとを
真に受けているのは
もはや貴様ぐらいのものだ‖‖

アグストリア諸公連合は
すでに反グランベルで統一されている
<!-- lit: Fool. The only one still taking the old dotard's drivel seriously is you and you alone. The League of Augustrian Lords is already united against Grannvale. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** いや､ちがう！
グランベルとの戦いは
双方に大きな犠牲を生むだけだ‖

それは､過去のいくたびかの戦いで
分かっている
苦しむのは､我ら貴族ではない‖

力を持たない市民が嘆き悲しむだけだ
俺にはそれが許せない
<!-- lit: No, you're wrong! War with Grannvale only gives birth to great sacrifice on both sides. That is known from several past wars. The ones who suffer are not we nobles. It is only the powerless citizens who lament and grieve. I cannot allow that. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}相変わらずあまいことを言う
まあいい､
貴様とはいつかこうなる運命だった‖‖

今日こそ片を付けてやる
よし全軍､突撃せよ！　敵はノディオン！
エルトシャンの首をあげよ！！{wait_press}
<!-- lit: You say soft things as ever. Well, fine. It was fated that you and I would come to this some day. Today, for sure, I'll settle it. Right, all troops, charge! The enemy is Nordion! Take Eldigan's head!! -->

## Eldigan Withdraws
<!-- trigger: Nordion phase; once Heirhein's army is destroyed -->
<!-- setting: EXT. NORTH BORDER — MAP -->

#### `EldiganRetreat`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}エリオットは逃げたか
･･･かまわん､ほうっておけ
俺達は城に引き上げるぞ！{wait_press}
<!-- lit: Elliot has run away, has he. …Never mind, leave him. We're pulling back to the castle! -->

## Marpha Taken: Deirdre
<!-- trigger: Seize: Marpha -->

### At the Gate
<!-- setting: EXT. MARPHA CASTLE — GATE -->

#### `MarphaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right Daire
**Deirdre:** {font_0}いやっ､はなして下さい！
<!-- lit: No! Please let go of me! -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}へへー､いいじゃねえか
ちょっとくらいつき合ってくれてもよぉ
<!-- lit: Heh heh, what's the harm? Even if you keep me company for just a bit, eh. -->
{wait_press}
**Deirdre:** {scroll_all}
わたしは早く村へ帰りたいの
おねがいです､わたしにかまわないで
<!-- lit: I want to go back to my village quickly. Please, leave me alone. -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}うるせえな！
ごちゃごちゃ言ってると
ひどいめにあわすぞ！{wait_press}{left}{scroll_all}
<!-- lit: Shut up! If you keep fussing, I'll give you a bad time! -->

@swap left Sigurd
<!-- direction: Deirdre's portrait on the left is swapped out for Sigurd's. -->
おい､おまえ達､何をしてる
その娘を放せ
<!-- lit: Hey, you lot, what are you doing? Let that girl go. -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}なんだよ､貴様！
･･･げっ､もしやあんた､
グランベルの聖騎士！？{wait_press}
<!-- lit: What's it to you, you bastard! …Yikes, could it be you're… the holy knight of Grannvale?! -->
**Sigurd:** {scroll_all}
わかったなら早く行け
私はきさまらの様な連中が
一番きらいだ‖

その娘にあやまって
早く私の前から失せろ！
<!-- lit: If you understand, go, quickly. People like you lot are what I hate most. Apologise to that girl and get out of my sight, quickly! -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}わ､わかったよぉ･･･
すまんな､ねえちゃん
‖‖

ちょっとからかっただけなんだ
許してくれよ
<!-- lit: O-okay, I get it… Sorry, miss. I was just teasing a bit. Forgive me, eh. -->
‖

@swap right Deirdre
<!-- direction: The bandit's portrait on the right is swapped out for Deirdre's. -->
**Sigurd:** 大丈夫かい､ケガはない？
<!-- lit: Are you all right? You're not hurt? -->
**Deirdre:** {pause 16}はい･･･ありがとうございました
シグルド様･･･
<!-- lit: Yes… thank you very much… Lord Sigurd… -->
{wait_press}
**Sigurd:** {scroll_all}
えっ　私の事を知っているのかい？
<!-- lit: Eh? You know me? -->
**Deirdre:** {pause 16}少しまえ､このお城で
エーディンという女の人とお会いして･･･
<!-- lit: A little while ago, in this castle, I met a woman called Edain… -->
{wait_press}
**Sigurd:** {scroll_all}
エーディンが私の事を話したのか
<!-- lit: Edain talked about me? -->
**Deirdre:** {pause 16}はい､だからすぐにわか⅛りました
想像していた通りの方だから･･･
<!-- lit: Yes, so I knew at once. Because you are just as I had imagined… -->
{wait_press}
**Sigurd:** {scroll_all}
きみは･･･名はなんと言う？
<!-- lit: You… what is your name? -->
**Deirdre:** {pause 16}･･･ごめんなさい
･･･わたし･･･もう行かなく⅛ては･･･
<!-- lit: …I'm sorry. …I… I have to go now… -->
{wait_press}
**Sigurd:** {scroll_all}
あ､待ってくれ！　もう少しだけ話を
<!-- lit: Ah, wait! Just a little more talk… -->
**Deirdre:** {pause 16}･･･ホントにごめんなさい
お会いできてうれしかった･･･
<!-- lit: …I'm truly sorry. I was happy to be able to meet you… -->
{wait_press}
**Sigurd:** {scroll_all}
え､いったいどういうことだ？
待ってくれ！
<!-- lit: Eh, what on earth does this mean? Wait! -->
{right}{unload_portrait}{close_box}
**Sigurd:** あっ･･･{wait_press}
<!-- lit: Ah… -->

### The Elder of Marpha
<!-- setting: EXT. MARPHA CASTLE — GATE -->

#### `MarphaSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianOldMan
@right Sigurd
<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}シグルドどの､どうかされたのかな？
<!-- lit: Lord Sigurd, has something happened? -->
**Sigurd:** {pause 16}あ･･･あなたはこの街の長老！
今､走り去っていった女性は誰なのです？
<!-- lit: Ah… you're this town's elder! Who is the woman who just ran off? -->
{wait_press}
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
ああ､あの娘はディアドラといってな
精霊の森の巫女じゃ
<!-- lit: Ah, that girl is called Deirdre, you see. She is a shrine maiden of the Spirit Forest. -->
**Sigurd:** {pause 16}ディアドラ･･･美しい人ですね･･･
<!-- lit: Deirdre… she is a beautiful person… -->
{wait_press}
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
ほぉー､あなたほどの方でも
美人には弱いと見える
もしや､ひとめぼれというやつですかな\
<!-- lit: Oho, even a man of your calibre, it seems, is weak to a beauty. Could it be what they call love at first sight? -->
**Sigurd:** {pause 16}長老､からかわないでください
しか⅛し本当に美しい人だった
できればもう一度会いたい{wait_press}
<!-- lit: Elder, please don't tease me. But she really was a beautiful person. If I can, I want to meet her once more. -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
それはちと難しいのう
もともと精霊の村の者は
外界とはかかわりをもたないし､‖

そのうえ､あの娘は
人と交わってはならぬという
宿命をせおっておる‖

もし破ればこの世界に大いなる災いが
ふりかかると村の者は信じておるのじゃ
‖

悪いことはいわん
あの娘にかかわるのはおよしなされ
<!-- lit: That's a bit difficult. From the start, the people of the spirit village have no dealings with the outside world, and on top of that, that girl bears a fate that she must not mix with people. If she breaks it, great calamity will fall on this world, the villagers believe. I'm not saying anything bad: do give up involving yourself with that girl. -->
**Sigurd:** {pause 16}いや､私はそんな迷信は信じない
それではあの娘が哀れです
ディアドラ･･･もう一度あいたい{wait_press}
<!-- lit: No, I don't believe such superstitions. Then that girl would be pitiable. Deirdre… I want to meet her once more. -->

## Verdane Castle: the King and the Priest
<!-- act: Verdane -->
<!-- trigger: Verdane phase; once Genoa and Marpha are seized -->

### Jamke and His Father
<!-- setting: INT. VERDANE CASTLE — HALL -->

#### `VerdaneSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Jamke
@right Batu1
**Jamke:** 親父､これだけ言っても
まだきいてはくれないのか
‖

すでに兄貴達は倒され､
敵がこの城に攻めてくるのは
時間の問題だ‖

グランベルの指揮官､シグルド公子は
決して悪い人間ではない
もうこれ以上戦うのはやめてくれ\
<!-- lit: Father, even after I've said this much, you still won't listen? My brothers have already been defeated, and the enemy attacking this castle is a matter of time. Grannvale's commander, Lord Sigurd, is by no means a bad man. Please stop fighting any more. -->
**Batu1:** {pause 16}しか⅛しのう､もともとは
グランベルが攻め込んでくるというから
ガンドルフの出撃を許したのだ‖‖

わしは最初から戦うつもりなどなかった
<!-- lit: But you see, in the first place, it was because they said Grannvale was going to invade that I permitted Munnir's sortie. I had no intention of fighting from the start. -->
‖

**Jamke:** それもあのサンディマとかいう
魔法使いの話だろ
‖

親父も兄貴達もあいつを信用しすぎる
みんな奴にだまされているんだ
<!-- lit: That's also the story of that sorcerer, Sandima or whatever he's called, right? You and my brothers trust him too much. Everyone's being fooled by him. -->
‖

@swap right Sandima
<!-- direction: Batu's portrait on the right is swapped out for Sandima's. -->
これはこれはジャムカ王子
ちと言葉がすぎるのではありませんかな
‖

王子には兵を率いて出撃するという
お役目がある筈､
‖

こんなところで
グズグズしてもらっては困りますな
<!-- lit: Well, well, Prince Jamke. Aren't your words going a little too far? The prince is supposed to have the duty of leading soldiers out to sortie; we'd be troubled to have you dawdling in a place like this. -->
‖

**Jamke:** サンディマ！　きさま！！
<!-- lit: Sandima! You bastard!! -->
@swap right Batu1
<!-- direction: Sandima's portrait is swapped out for Batu's. -->
もうよい､ジャムカ
サンディマの言うとおり
兵達を率いて出陣せよ{wait_press}
<!-- lit: Enough, Jamke. As Sandima says, lead the soldiers and go out to battle. -->
**Jamke:** {scroll_all}
親父！　･･･わかった･･･
････これほど言ってもだめなら
俺も覚悟をきめる‖

しか⅛し､この戦いに勝って戻ったら
サンディマ､
貴様だけは生か⅛してはおかぬ！{wait_press}
<!-- lit: Father! …All right… …If it's no good even after saying this much, I'll make up my mind too. But when I come back having won this battle, Sandima, you alone I will not leave alive! -->

### Sandima, Batu and Manfroy
<!-- setting: INT. VERDANE CASTLE — HALL -->

#### `VerdaneSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Batu1
@right Sandima
**Batu1:** {font_0}サンディマよ､
おまえが今まで話してきたことは
まことだろうな‖

グランベルがわが国に
野心をもっているとおまえは言ったが･･･
<!-- lit: Sandima, what you have told me until now is the truth, I trust? You said Grannvale has ambitions on our country, but… -->
**Sandima:** {pause 16}ふっ･･･いまごろ何を言っている
ヴェルダンも少しは役に立つかと思ったが
やはり辺境の蛮族よ‖‖

まったく使い物にもならぬ
もう､おまえにも用はないわ！
今後は兵士どもにはわしが直接命令する{wait_press}{play_sfx33 $68}{pause 120}{scroll}
<!-- lit: Heh… what are you saying at this late hour? I thought Verdane might be of some use, but they are barbarians of the frontier after all. Utterly useless. I have no more use for you either! From now on I will command the soldiers directly. -->

**Batu1:** なっ､なにをする！？　{play_sfx33 $69}{pause 60}ぐっ､
{play_sfx33 $91}{pause 10}ぐわぁ
<!-- lit: Wh-what are you doing?! Ugh… Gwaah! -->
{wait_press}{clear}

{play_sfx33 $21}{unload_portrait}{close_box}{pause 32}\
**Sandima:** ふっ､おいぼれめ･･･
<!-- lit: Heh, the old dotard… -->
‖

{left}{play_sfx2b $E0}{pause 30}{play_song $7A}{pause 64}\
@left PortraitDialogueManfroy
<!-- direction: Manfroy's portrait loads on the left. -->
サンディマよ､バトゥ王を殺したのか
それでヴェルダンの兵士は
言うことをきくのか\
<!-- lit: Sandima, you killed King Batu? Will Verdane's soldiers obey, then? -->
**Sandima:** {pause 16}あっ､これはマンフロイ大司教！
おいででしたか､
ご心配にはおよびません‖‖

兵士どもには
王は病気とでも言っておきます
<!-- lit: Ah, Archbishop Manfroy! You were here? There is no need for concern. To the soldiers I will say the king is ill or some such. -->
‖

**Manfroy:** うむ､そうか
それで､こちらのようすはどうじゃ
計画は進んでおるか\
<!-- lit: Hm, I see. And how are things here? Is the plan progressing? -->
**Sandima:** {pause 16}申し訳ございません
グランベル国への侵攻は､
‖‖

あのシグルドとかいう小僧に
じゃまをされて
おもいのほか⅛てこずっております‖
<!-- lit: I am very sorry. The invasion of the kingdom of Grannvale, obstructed by that brat called Sigurd or whatever, is giving us more trouble than expected. -->

**Manfroy:** ふむ･･･
ならば､ロプトの血のほうはどうじゃ
シギュンの娘は見つけたのか\
<!-- lit: Hmm… Then how about the matter of Loptyr's blood? Have you found Sigyn's daughter? -->
**Sandima:** {pause 16}それが･･･いまだ･･･
<!-- lit: That… not yet… -->
{wait_press}
**Manfroy:** {scroll_all}
バカもの､それではわしが
せっかく見つけたあの小僧､
‖

･･･バーハラにいるシギュンの息子を
使う方法がないではないか
‖

シギュンはロプト皇帝の弟だった
マイラ王子の子孫､
‖

つまり､唯一
ロプト一族の血を受けつぐものなのだ
‖

その女がマイラのいましめを破り
初めて二人の子供を生んだ
おまえにはその意味がわかるか\
<!-- lit: Fool. Then there is no way to use that boy I went to the trouble of finding… Sigyn's son, who is in Belhalla. Sigyn was a descendant of Prince Maera, who was the younger brother of the Loptyr emperor; that is, the only one who inherits the blood of the Loptyr clan. That woman broke Maera's prohibition and, for the first time, bore two children. Do you understand what that means? -->
**Sandima:** {pause 16}はっ､その二つの血が交われば
暗黒神⅛ロプトウスが復活するという･･･
<!-- lit: Yes, sir. If those two bloods mix, the dark god Loptous will revive, it is said… -->
{wait_press}
**Manfroy:** {scroll_all}
そうだ､ロプト帝国の子孫である
われらが再び世に出るためには
‖

なんとしても
暗黒神を目ざめさせねばならぬ
サンディマ､お前もわかっておるだろう‖

われらはこの数百年のあいだ
イードの砂漠のおくふかくに隠れ住み
‖

苦難にたえながら
帝国再建の日がくるのをゆめ見てきた
‖

そして､ようやく
そのチャンスが訪れたのじゃ
<!-- lit: That's right. For us, who are the descendants of the Loptyr Empire, to come out into the world again, we must awaken the dark god at any cost. Sandima, you understand that too. For these several hundred years we have lived hidden deep in the Aed desert, and enduring hardship, have dreamed of the day of the empire's restoration. And at last, that chance has come. -->
<!-- direction: After the scene the rest of Verdane's army rides out, and Sandima appears on the castle tile. The forest opens: a map change replaces two tiles, on the edge of the Spirit Forest clearing that triggers Scene 21. -->
**Sandima:** {pause 16}はっ､この命にかえても
わが使命､はたします！
<!-- lit: Yes, sir. Even at the cost of this life, I will fulfil my mission! -->
{wait_press}

## Edain and Jamke
<!-- trigger: Talk: Edain → Jamke; once -->
<!-- setting: EXT. FIELD — MAP -->
<!-- direction: Afterwards Jamke joins Sigurd's army. -->

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Jamke
**Edain:** 待って！　ジャムカ王子！！
<!-- lit: Wait! Prince Jamke!! -->
**Jamke:** {pause 16}エーディン､きみなのか？
<!-- lit: Edain, is it you? -->
{wait_press}
**Edain:** {scroll_all}
バトゥ王を説得に帰った筈なのに
あなたまで戦うなんて
いったいどうしたのですか\
<!-- lit: You were supposed to have gone back to persuade King Batu, and yet you're fighting too? What on earth happened? -->
**Jamke:** {pause 16}親父は人が変わってしまった
俺の言うことなど､
もう､きこうともしない･･･‖‖

･･･なにもかも､
あのサンディマとかいう
魔道士がきてからだ‖

親父も兄貴達も
アイツの言いなりになってしまった
<!-- lit: My old man has become a different person. Things like what I say, he no longer even tries to listen to… Everything started after that mage, Sandima or whatever, came. My old man and my brothers have become his puppets. -->
‖

**Edain:** だからといって
あなたまで戦ってどうするの､
ね､おねがい‖

一緒にヴェルダンに行きましょ
そしてもう一度､王に話をするの
戦争をやめるのよ‖

シグルド公子は
この国を侵すつもりなんてないの
‖

彼は私を助けるために
戦ってくれただけなのよ
ね､ジャムカ､おねがいだから\
<!-- lit: Even so, what good will it do for you to fight too? Please. Let's go to Verdane together. And talk to the king once more. Stop the war. Lord Sigurd has no intention of invading this country. He only fought to save me. Please, Jamke, I'm begging you. -->
**Jamke:** {pause 16}わかった･･･きみがそこまで言うなら
裏切り者の汚名もきよう
‖‖

だがな､
親父には指一本ふれさせないぞ
そのつもりでいてほしい‖
<!-- lit: All right… If you go that far in asking, I'll wear the disgraceful name of traitor too. But, you know, I won't let anyone lay a finger on my old man. I want you to bear that in mind. -->

**Edain:** わか⅛りました､それは約束します
ありがとうジャムカ
あなたはホントにいい人です\
<!-- lit: Understood, I promise that. Thank you, Jamke. You really are a good person. -->
**Jamke:** {pause 16}エーディン･･･
<!-- lit: Edain… -->
{wait_press}

## The Spirit Forest: Deirdre
<!-- trigger: Reaches: the Spirit Forest (Sigurd); once -->
<!-- direction: Deirdre appears (blue: she joins Sigurd's army) and steps. -->

### If Sandima Lives
<!-- trigger: Reaches: Spirit Forest clearing; if Sandima is alive -->
<!-- setting: EXT. SPIRIT FOREST — MAP -->

#### `DeirdreSpawnSandimaAlive`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deirdre
@right Sigurd
**Deirdre:** 待って･･･シグルド様･･･
<!-- lit: Wait… Lord Sigurd… -->
**Sigurd:** {pause 16}え？　･･･ディアドラ？　･･･そうか！
ここがきみの住む精霊の森だったのか
‖‖

良かった
本当にもう会えないのかと思っていた
<!-- lit: Eh? …Deirdre? …I see! So this was the Spirit Forest where you live. I'm glad. I really thought I would never see you again. -->
‖

**Deirdre:** ヴェルダンの城にいるサンディマは
恐ろしい暗黒魔法を使う闇の司祭です
これ以上先へ進めば､きっと殺されます‖

おねがいです､行かないで･･･
<!-- lit: Sandima, who is in Verdane's castle, is a priest of darkness who uses terrible dark magic. If you go any further on, you will surely be killed. Please, don't go… -->
**Sigurd:** {pause 16}だがもうこれ以上､部下達を
危険な目にあわせるわけにはいかない
私が行くしかないんだ{wait_press}
<!-- lit: But I can no longer put my men in danger. There's nothing for it but for me to go. -->
**Deirdre:** {scroll_all}
･･･わか⅛りました
･･･それなら私も一緒に行きます
<!-- lit: …I understand. …Then I will go with you too. -->
**Sigurd:** {pause 16}え･･･？
<!-- lit: Eh…? -->
{wait_press}
**Deirdre:** {scroll_all}
これはサ⅛イレスの杖といって
使う者の魔力が
相手の魔法防御力に勝っていれば‖

魔法を封じることができるのです
‖

これでサンディマの暗黒魔法を
止めて見せます
<!-- lit: This is called the Silence staff. If the magic power of the one who uses it exceeds the opponent's magic defence, it can seal their magic. With this I will show you I can stop Sandima's dark magic. -->
**Sigurd:** {pause 16}！　･･･君にそんな力があったなんて･･･
でもなぜ･･･なぜ私を助けてくれる？
<!-- lit: ! …That you had such power… But why… why do you help me? -->
{wait_press}
**Deirdre:** {scroll_all}
･･･忘れようと努力しました
でも､だめだった･･･
‖

･･･もう･･･どうしていいか･･･
･････わたしにもわか⅛りません･･･
<!-- lit: …I tried hard to forget. But it was no good… …I no longer… know what to do… …I don't know either… -->
**Sigurd:** {pause 16}ディアドラ､きみが何を恐れているのか
私にはわからない
‖‖

でも､二人のきもちが同じなら
恐れるものなど無い筈だ
私は･･･きみを愛している･･･{wait_press}
<!-- lit: Deirdre, what you are afraid of, I don't know. But if our two hearts are the same, there should be nothing to fear. I… love you… -->

### If Sandima Is Dead
<!-- trigger: Reaches: Spirit Forest clearing; if Sandima is dead -->
<!-- setting: EXT. SPIRIT FOREST — MAP -->

#### `DeirdreSpawnSandimaDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deirdre
@right Sigurd
**Deirdre:** 待って･･･シグルド様･･･
<!-- lit: Wait… Lord Sigurd… -->
**Sigurd:** {pause 16}ディアドラ！？　･･･そうか！
ここがきみの住む精霊の森なのか
‖‖

良かった､
本当にもう会えないのかと思っていた
<!-- lit: Deirdre?! …I see! So this is the Spirit Forest where you live. I'm glad. I really thought I would never see you again. -->
‖

**Deirdre:** サンディマが倒されたとききました
私はあの男に見つかるのを
恐れていました‖

サンディマは地下の暗黒教団が
私を捜すためにヴェルダンに送ってきた
暗黒司祭なのです\
<!-- lit: I heard that Sandima was defeated. I was afraid of being found by that man. Sandima is a dark priest whom the underground dark cult sent to Verdane to search for me. -->
**Sigurd:** {pause 16}地下の暗黒教団･･･
･････いったい､なんの事だ？
<!-- lit: The underground dark cult… …What on earth do you mean? -->
{wait_press}
**Deirdre:** {scroll_all}
私にも､くわしいことは分か⅛りません
でも私を育ててくれたばばさまが
亡くなるまぎわに話してくれました‖

この世界のどこかに暗黒神⅛ロプトウスを
ほうじる教団があって
‖

滅びたはずの暗黒神を復活させようと
たくらんでいるのだそうです
<!-- lit: I don't know the details either. But the granny who raised me told me on the verge of her death. Somewhere in this world there is a cult that worships the dark god Loptous, and it is plotting to revive the dark god who was supposed to have perished, she said. -->
**Sigurd:** {pause 16}ああ､そのうわさは
私もきいたことがある
でもその教団が､なぜ君をねらう？{wait_press}
<!-- lit: Yes, that rumour I have heard too. But why does that cult target you? -->
**Deirdre:** {scroll_all}
私の血の中には暗黒神がねむっている･･･
彼らは私を利用してロプトウスを
復活させようとしているのです‖

･･･だから見つかってはならないと
ばばさまは言い残しました
私は人と交わってはならないのです･･･\
<!-- lit: In my blood the dark god is sleeping… They are trying to use me to revive Loptous. …So, granny left me the words that I must not be found. I must not mix with people… -->
**Sigurd:** {pause 16}･･･そうか･･･そんな事が･･･
だからいつも逃げるようにして
私をさけていたんだね{wait_press}
<!-- lit: …I see… so that was it… That's why you always avoided me, as if running away. -->
**Deirdre:** {scroll_all}
好きになるのが恐かった
･･･忘れようと努力しました
でも､だめだったの‖

･･･あなたを失いたくない
･･･もう･･･どうしていいかわからない･･･
<!-- lit: I was afraid of falling in love. …I tried hard to forget. But it was no good. …I don't want to lose you. …I no longer… know what to do… -->
**Sigurd:** {pause 16}ディアドラ･･･､
きみが､みずからの運命を
恐れるきもちはわかる‖‖

だけどこわがっているばか⅛りでは
なにも生まれない
‖

私がきみを守ってみせる
たとえどんな事があろうと
きっと守ってみせる‖

ディアドラ､二人のきもちが同じなら
なにも恐れることなど無い筈だ
‖

神よ､もし私たちの愛が罪だというなら
その罰は私一人に与えよ！　私は誓う！
‖

たとえこの身が切り刻まれようと
決して後悔などしない
‖

わが愛しきディアドラを
神よ･･･どうか永久に守りたまえ！！
<!-- lit: Deirdre…, I understand your feeling of fearing your own fate. But if you only stay frightened, nothing is born. I will protect you, you'll see. Whatever may happen, I will surely protect you. Deirdre, if our two hearts are the same, there should be nothing at all to fear. O God, if you say that our love is a sin, give the punishment to me alone! I swear! Even if this body is cut to pieces, I will never regret it. My beloved Deirdre: O God… I pray, protect her forever!! -->
‖

**Deirdre:** ああ､シグルド様･･･
<!-- lit: Ah, Lord Sigurd… -->
{wait_press}

## Verdane Taken: Batu's Last Words
<!-- trigger: Seize: Verdane; Deirdre's return scene plays first if she was captured -->
<!-- setting: INT. VERDANE CASTLE — HALL -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､王宮にバトゥ王らしき方が
倒れていたと報告がありました
‖

ひどいおケガで､
もはや手のほどこしようがないそうです
<!-- lit: Lord Sigurd, there was a report that a person who seems to be King Batu was found collapsed in the palace. He is badly hurt, and they say there is no longer anything that can be done. -->
{wait_press}{clear}

{unload_portrait}{close_box}{pause 12}\
@left Batu1
<!-- direction: Batu's portrait loads on the left. -->
**Sigurd:** バトゥ王･･･いったいどうされたのです！
どうかお気を確かに
<!-- lit: King Batu… what on earth happened to you? Please, hold on to yourself. -->
‖

**Batu1:** うう･･･シグルド殿か
･･･このたびの事､すまぬ･･･
わしはサンディマにだまされていた‖

あやつは息子達を取り込み､
わしをあざむいて
国をのっとろうとしたのだ･･･\
<!-- lit: Uuh… is it Lord Sigurd… …For this affair, I am sorry… I was deceived by Sandima. That one won my sons over, deceived me, and tried to take over the country… -->
**Sigurd:** {pause 16}バトゥ王､わかっています
むりをされると､お体にさわります
もうおやすみください{wait_press}
<!-- lit: King Batu, I understand. If you strain yourself, it will harm your body. Please rest now. -->
**Batu1:** {scroll_all}
いや､わしはもうだめだ
だが死ぬ前に
これだけは話しておかねばならぬ‖

この世界に起こりつつある
邪悪な出来事は､
すべて暗黒教団の意志によるものなのだ‖

奴等は世界のことわりを破壊して
暗黒神⅛ロプトウスの復活を
早めようとしておる･･･‖

サンディマはそのために
わしらをそそのか⅛して
グランベルに攻め込ませたのじゃ‖

奴等は世界中でうごめいておる･･･
シグルド殿･･･まどわされてはならぬぞ
‖

どうかわが無念をはらし､
この国の人々を守ってくだされ･･･
･･･た､たのん⅛だぞシグルドどの･････‖
<!-- lit: No, I am done for. But before I die, this alone I must tell you. The evil events now coming to pass in this world are all by the will of the dark cult. They are destroying the order of the world and trying to hasten the revival of the dark god Loptous… For that, Sandima incited us and made us invade Grannvale. They are stirring all over the world… Lord Sigurd… you must not be led astray. Please, clear my bitter regret, and protect the people of this country… I, I'm counting on you, Lord Sigurd… -->

{close_box}{unload_portrait}
**Sigurd:** あっ､バトゥ王{pause 48}･･･なんとあわれな
しか⅛し､暗黒教団とはいったい･･･
<!-- lit: Ah, King Batu… how pitiful. But the dark cult, what on earth is it… -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Quan-Finn
<!-- trigger: Talk: Quan → Finn -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanFinnTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Finn
**Quan:** {font_0}フィン､この戦いは長引きそうだ
おまえには迷惑をかける
すまない\
<!-- lit: Finn, this fight looks like it will drag on. I'm putting you to trouble. Sorry. -->
**Finn:** {pause 16}{font_0}なにを言われるのです
私はレンスターの騎士
主命とあれば､どこまでもお供します{wait_press}
<!-- lit: What are you saying? I am a knight of Leinster. If it is my lord's command, I will accompany you anywhere. -->
**Quan:** {scroll_all}
{font_0}そうか､ありがとう
<!-- lit: I see. Thank you. -->
**Finn:** {pause 16}{font_0}しか⅛し私はまだ見ならい騎士
あまりお役にはたてないのが残念です
<!-- lit: But I am still a knight in training. It's a pity I can't be of much use. -->
{wait_press}
**Quan:** {scroll_all}
{font_0}そうか
よし､よい機会だから
おまえに戦い方を教えてやる‖

フィン､槍をとれ！
<!-- lit: I see. Right, since it's a good opportunity, I'll teach you how to fight. Finn, take up your lance! -->
**Finn:** {pause 16}{font_0}はい！　お願いします！！
<!-- lit: Yes! Please!! -->
{wait_press}

### The Cross Knight at the Border
<!-- trigger: Talk: anyone → Cross Knight; once; until Heirhein marches -->
<!-- setting: EXT. NORDION BORDER — MAP -->

#### `CrossKnightTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
<!-- speaker: Cross Knight -->
{font_0}ここから先は
われわれに任せてください
<!-- lit: From here on, please leave it to us. -->
{wait_press}

### Talk Sigurd-Edain
<!-- trigger: Talk: Sigurd → Edain; from turn 2 -->
<!-- setting: EXT. FIELD — MAP -->

#### `SigurdEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Edain
**Sigurd:** {font_0}エーディン､無事だったのか
よかった！
<!-- lit: Edain, you were safe? Thank goodness! -->
**Edain:** {pause 16}シグルド様！
たすけに来て下さったのですね
‖‖

ごめんなさい､シアルフィの方々まで
危険な目にあわせてしまって･･･
<!-- lit: Lord Sigurd! You came to rescue me. I'm sorry, for putting even the people of Chalphy in danger… -->
‖

**Sigurd:** そんなことはいいんだ
みんなもきみが無事だと知れば
喜んでくれる‖

もう何も心配はいらない
きみは国に帰るといい
<!-- lit: Never mind that. Everyone too, if they know you're safe, will be glad. There's nothing to worry about any more. You should go home to your country. -->
**Edain:** {pause 16}いえ､私はここに残ります
戦争は多くの人達を傷つけます
‖‖

私は神に仕える者として
人々を助けたいのです
<!-- lit: No, I will stay here. War wounds many people. As one who serves God, I want to help people. -->
‖

**Sigurd:** エーディン･･･
きみは騎士になるのがいやで
シスターになったという‖

きみが多くの人達からしたわれるのは
その優しさにあるのだろうな
私も見ならわねばと思う\
<!-- lit: Edain… They say you became a sister because you didn't want to become a knight. That you are loved by many people lies, I suppose, in that kindness. I think I too must learn from it. -->
**Edain:** {pause 16}いいえ､シグルド様
‖‖

私がシスターになったのは
失われた姉を取り戻すため､
ただ､それだけです･･･‖
<!-- lit: No, Lord Sigurd. The reason I became a sister is to get back my lost sister. Only that, that alone… -->

**Sigurd:** ブリギッドのことか･･･
幼い時に行方不明になったときいたけど
‖

エーディンは彼女のために
いのっているのか･･･
<!-- lit: You mean Brigid… I heard she went missing when she was little, but… Edain, you pray for her… -->
**Edain:** {pause 16}はい､何としても姉に再会して
この聖弓イチイバルを
わたさねばなりません！{wait_press}
<!-- lit: Yes. Whatever it takes, I must meet my sister again and hand her this holy bow, Yewfelle! -->

### Talk Midir-Edain
<!-- trigger: Talk: Midir → Edain; from turn 2; if unmarried; not after Azel's talk -->
<!-- setting: EXT. FIELD — MAP -->

#### `MidirEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Midir
@right Edain
**Midir:** 姫様､ご無事だったのですね
ああ･･･よかった･･･！
‖

申し訳ありません
もっと私に力があれば､こんなことには
<!-- lit: Princess, you were safe. Ah… thank goodness…! I'm sorry. If I had had more strength, this would never have… -->
**Edain:** {pause 16}ミデェール､あなたこそ､
元気な顔を見て安心しました
‖‖

もういいのよ､
あなたのせいではないのですから
私のために､よく戦ってくれましたね‖

ミデェール､これか⅛らも､
シグルド様の力になってあげてね
<!-- lit: Midir, you too: seeing your healthy face, I'm relieved. It's all right now. Because it is not your fault. You fought well for my sake. Midir, from now on too, be a strength to Lord Sigurd for me, won't you. -->
‖

**Midir:** はい､もちろんです
‖

ユングヴィ城とエーディン様を
救っていただいたご恩を
私は決して忘れません！{wait_press}
<!-- lit: Yes, of course. The debt of having had Yngvi Castle and Lady Edain saved, I will never forget! -->

### Talk Azel-Edain
<!-- trigger: Talk: Azel → Edain; from turn 2; if unmarried; not after Midir's talk -->
<!-- setting: EXT. FIELD — MAP -->

#### `AzelEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Edain
**Azel:** {font_0}ああっ､エーディン様！
ご無事だったのですね･･･
<!-- lit: Ah! Lady Edain! You were safe… -->
**Edain:** {pause 16}まあ､アゼル公子！
あなたまでユングヴィのために
戦って下さったのね{wait_press}
<!-- lit: Oh my, Lord Azel! Even you fought for Yngvi. -->
**Azel:** {scroll_all}
エーディン様が
敵に連れ去られたときいて
居ても立ってもいられず､‖

かけつけてしまいました
<!-- lit: Hearing that Lady Edain had been carried off by the enemy, I couldn't stay still, and came running. -->
**Edain:** {pause 16}でも､あなたのおにいさまは
ヴェルトマーのアルヴィス卿でしょう
お許しがあったの？{wait_press}
<!-- lit: But your elder brother is Lord Arvis of Velthomer, isn't he? Did you have his permission? -->
**Azel:** {scroll_all}
いえ､兄には無断で･･･
きっと怒っているでしょう
<!-- lit: No, without asking my brother… He is surely angry. -->
**Edain:** {pause 16}なぜそんなムチャをしたの？
アゼルは戦争はきらいだった筈なのに･･･
<!-- lit: Why did you do something so reckless? Azel, you were supposed to hate war… -->
{wait_press}
**Azel:** {scroll_all}
それは･･･
<!-- lit: That's… -->
**Edain:** {pause 16}え？　･･･なあにアゼル？
<!-- lit: Hm? …What is it, Azel? -->
{wait_press}
**Azel:** {scroll_all}
いえ･･･なんでもありません･･･
<!-- lit: No… it's nothing… -->
{wait_press}

### Talk Edain-Ethlyn
<!-- trigger: Talk: Edain → Ethlyn; from turn 2 -->
<!-- setting: EXT. FIELD — MAP -->

#### `EdainEthlynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ethlyn
@right Edain
**Ethlyn:** {font_0}エーディン､大丈夫？
敵に連れ去られたときいて
心配していたのよ\
<!-- lit: Edain, are you all right? I heard you'd been carried off by the enemy, and I was worried. -->
**Edain:** {pause 16}エスリン､あなたまで戦ってくれたのね
ありがとう･･･ごめんなさいね
‖‖

お礼と言ってはなんですが､
この杖を差し上げます
‖

私よりあなたの方が
役にたつはずですから
<!-- lit: Ethlyn, even you fought for me. Thank you… I'm sorry. It may not be much of a thank-you, but I'll give you this staff. Since it should be more useful to you than to me. -->
‖

**Ethlyn:** これは､リターンの杖！？
ありがとう､エーディン
これでみんなを助けられます{wait_press}
<!-- lit: This is a Return staff?! Thank you, Edain. With this I can help everyone. -->

### Talk Ayra-Quan
<!-- trigger: Talk: Ayra → Quan; after Ayra talks with Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `AyraQuanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Ayra
**Quan:** {font_0}きみがイザークのアイラ王女か
シグルドから話はきいた
私はレンスターのキュアンだ\
<!-- lit: So you're Princess Ayra of Isaach. I heard about you from Sigurd. I am Quan of Leinster. -->
**Ayra:** {pause 16}{font_0}･･･よろしくたのむ
<!-- lit: …I ask your favour. -->
{wait_press}
**Quan:** {scroll_all}
{font_0}ひとつ､きみにききたいことがある
どうしてイザークは
ダーナの街に攻め込んだのだ？‖

あの街に手を出せば
グランベルの報復を受けることは
わかっていたはずだ‖

マナナン王ほどの方が､
そんな無謀な事をされるとは
信じられない･･･\
<!-- lit: There's one thing I want to ask you. Why did Isaach attack the town of Dahna? If you laid hands on that town, it must have been known you would receive Grannvale's retaliation. That a man of King Mananan's stature would do such a reckless thing, I cannot believe… -->
**Ayra:** {pause 16}{font_0}キュアンどのは
わが父上をご存じなのか！？
<!-- lit: Lord Quan, you know my father?! -->
{wait_press}
**Quan:** {scroll_all}
{font_0}いや､私自身は知らないが
わが父がマナナン王を知っていて
立派な方だときかされていた‖

マリクル王子､つまりあなたの兄上も
とても優れた若者だと
父は何度も言っていた\
<!-- lit: No, I myself don't know him, but my father knew King Mananan, and I was told he was a fine man. Prince Mariccle, that is, your elder brother too, was a very excellent young man, my father said many times. -->
**Ayra:** {pause 16}{font_0}そうか･･･うれしいことだな
‖‖

確かに父も兄も立派な武人だ
無抵抗の街をおそうことなど
ぜったいに許さない‖

ダーナの一件は
リボーの族長が勝手にやったことだ･･･
<!-- lit: I see… that makes me glad. Truly, both my father and my brother are fine warriors. Something like attacking a town that does not resist, they would absolutely never permit. The Dahna affair was something the chieftain of Ribaut did on his own… -->
‖

**Quan:** {font_0}なに！？　ではなぜ
グランベルに弁明をしないのだ？
‖

マナナン王が真相を話されれば
クルト様はわかって下さるはずだ
<!-- lit: What?! Then why does Isaach not explain itself to Grannvale? If King Mananan told the truth, Lord Kurth would surely understand. -->
**Ayra:** {pause 16}父上もそうかんがえられた･･･
‖‖

事実を知った父上はリボーの族長を殺し､
その首をもって
グランベルの陣地へわびに行ったのだ‖

だが･･･
<!-- lit: My father thought so too… My father, having learned the facts, killed the chieftain of Ribaut, and taking his head, went to Grannvale's camp to apologise. But… -->
‖

**Quan:** {font_0}だが･･･？
<!-- lit: But…? -->
**Ayra:** {pause 16}父上は､
それきり帰っては来られなかった
‖‖

イザークの民は
父上が殺された事を知って逆上し､
‖

マリクル兄様も
グランベルとの全面戦争を決意された
<!-- lit: My father never came back after that. The people of Isaach, learning that my father had been killed, flew into a rage, and my brother Mariccle too resolved on all-out war with Grannvale. -->
‖

**Quan:** {font_0}クルト王子が
平和の求めを拒絶するとは
とてもかんがえられない‖

この話をシグルドは知っているのか？
<!-- lit: That Prince Kurth would reject a request for peace is quite unthinkable. Does Sigurd know this story? -->
**Ayra:** {pause 16}{font_0}いや､シグルドどのには言わないでくれ
公子にはこれ以上の負担をかけたくない
それに兄上はもう･･･{wait_press}
<!-- lit: No, don't tell Lord Sigurd. I don't want to put any more burden on the young lord. Besides, my brother already… -->
**Quan:** {scroll_all}
{font_0}マリクル王子は
死を覚悟されていたのか･･･
<!-- lit: Prince Mariccle was resigned to death… -->
**Ayra:** {pause 16}兄上はシャナンさえ生きていれば
イザークは再びよみがえると
おっしゃられた‖‖

私の役目は､シャナンの成長を
見とどける事なのだと･･･
<!-- lit: My brother said that as long as Shannan lives, Isaach will rise again. That my task is to see Shannan grow up… -->
‖

**Quan:** {font_0}そうか･･･アイラ王女､
いずれ真相もわかるだろう
それまでは､がまんしてほしい‖

私もできるだけ力になろう
<!-- lit: I see… Princess Ayra, some day the truth will come out. Until then, I want you to bear it. I too will help as much as I can. -->
**Ayra:** {pause 16}{font_0}キュアンどの､感謝する
<!-- lit: Lord Quan, I am grateful. -->
{wait_press}

### Talk Dew-Edain
<!-- trigger: Talk: Dew → Edain; after Genoa is seized; if unmarried -->
<!-- setting: EXT. FIELD — MAP -->

#### `DewEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dew
@right Edain
**Dew:** {font_0}やあっ､エーディンさん
いいものあげるよ
ほら､こんな杖を手にいれたんだ‖

おいらが持ってても､仕方ないからね
<!-- lit: Hey, Miss Edain, I'll give you something good. Look, I got hold of a staff like this. There's no point in me holding it. -->
**Edain:** {pause 16}まあ､デュー､これはワープの杖よ
どこで手にいれたの？
<!-- lit: Oh my, Dew, this is a Warp staff. Where did you get it? -->
{wait_press}
**Dew:** {scroll_all}
えっ･･･えーとね･･･
そこらへんで､ひろったんだよ！
‖

きっと､エーディンさんのために
神様が落としておいてくれたんだ
<!-- lit: Eh… um, well… I picked it up somewhere around here! Surely God dropped it there for Miss Edain. -->
**Edain:** {pause 16}まあ､デューったら･･･
でもこれで､皆さんの戦いも楽になるわ
ありがとう､大事に使うわね{wait_press}
<!-- lit: Oh, Dew, really… But with this, everyone's fighting will be easier too. Thank you, I'll use it with care. -->

## Events

### Lex and the Lake
<!-- trigger: Reaches: peninsula tile with Lex; if he has an Iron Axe -->
<!-- setting: EXT. LAKESHORE — MAP -->

#### `LexBraveAxe`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Lex
{pause 30}{play_song $8F}{pause 60}{font_0}しまった！
鉄の斧をおとしてしまった！！
<!-- lit: Damn! I've gone and dropped my iron axe!! -->
‖

{pause 80}{play_song $90}{pause 60}\
@left Rahna
<!-- direction: After the music changes, Rahna's portrait loads on the left. -->
<!-- speaker: Lake Spirit -->
あなたが落としたのは
この金の斧ですか？
それとも､この銀の斧ですか？\
<!-- lit: Is it this gold axe that you dropped? Or is it this silver axe? -->
**Lex:** {pause 16}いや､俺が落としたのは
そんな立派な斧じゃない
ただの鉄の斧だ{wait_press}
<!-- lit: No, what I dropped isn't such a fine axe. It's just an iron axe. -->
**Rahna:** {scroll_all}
<!-- speaker: Lake Spirit -->
あなたは正直な方ですね
ごほうびとして
この勇者の斧を､差し上げましょう‖

では､レックスどの
ごき⅛げんよう･･･
<!-- lit: You are an honest person. As a reward, I shall present you with this Brave Axe. Well then, Lord Lex, farewell… -->
**Lex:** {pause 16}！？･･････
<!-- lit: !?…… -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1: Cimbaeth's Raids
<!-- trigger: Visit: village 1 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}ジェノアのご領主のキンボイス様は
恐ろしい方です
‖

この村も何度もおそわれて
ひどいめにあいました
‖

バトゥ王が直接支配されていたころは
平和で住みやすかったのに･･･
‖

だから村人達はみんな､
あなた達が来てくれて喜んでいるのです
<!-- lit: Lord Cimbaeth, the lord of Genoa, is a frightening person. This village too was attacked many times and suffered terribly. When King Batu ruled directly, it was peaceful and easy to live in… So the villagers are all glad that you have come. -->
{wait_press}

### Village 2: The Sorcerer
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}この国の王様は優しい方で
決して自分から戦争などしかける方では
ありませんでした‖

こんな事になったのは
すべてあのサンディマという
魔法使いのせいです‖

あの男がきてから
この国は住みにくくなる一方で､
‖

王子達も
末っ子のジャムカ様をのぞいては
皆､サンディマのいいなりなのです‖

どうか､おねがいです
この国をお救い下さい
<!-- lit: The king of this country was a kind person, never one to start a war of his own accord. That things have come to this is all the fault of that sorcerer called Sandima. Since that man came, this country has only become harder to live in, and the princes too, except for the youngest, Lord Jamke, all do whatever Sandima says. Please, I beg you, save this country. -->
{wait_press}

### Village 3: The Hidden Village
<!-- trigger: Visit: village 3 -->

#### `Village3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}この村の北には
精霊の森と呼ばれる深い森があってな
‖

わしは昔､その森の中にある
隠れ里に住んでおった
‖

その村は､
暗黒神⅛ロプトの一族でありながら､
‖

人間に味方して追放された
聖者マイラの子孫が
隠れ住んだと伝えられるところでの‖

わしがいた頃は
シギュンという名の美しい娘が
唯一ロプト神の血を引くものとして､‖

村人達に守られて暮らしていた
‖

しか⅛しシギュンは
退屈な森での暮らしにあきて
掟を破って村を出てしまったのじゃ‖

何年か⅛して､彼女は村に戻ってきた
シギュンは身重じゃった
‖

そして一人の女の子を産み落とすと
そのまま死んでしまったのじゃ
‖

その子は村の占いおばばに
ひきとられたときいたが
今はどうしてるかのぉ‖

もし生きてれば
１７､８才にはなっていると思うが･･･
<!-- lit: North of this village there is a deep forest called the Spirit Forest. Long ago I lived in a hidden village inside that forest. That village is a place where, it is said, the descendants of the saint Maera hid and lived: Maera, who though of the clan of the dark god Loptyr, sided with humans and was banished. When I was there, a beautiful girl named Sigyn lived under the villagers' protection as the only one with Loptyr's blood. But Sigyn grew tired of the dull life in the forest, broke the law and left the village. After some years she came back to the village. Sigyn was with child. And when she gave birth to a girl, she died just like that. I heard the child was taken in by the village's fortune-telling old woman, but I wonder how she's doing now. If she's alive, I think she'd be seventeen or eighteen… -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Cimbaeth
<!-- trigger: Combat: Cimbaeth vs anyone -->

#### `CimbaethBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Cimbaeth
{font_0}オレ様に剣を向けるとは
･･･バカな奴らだ！
どたまカチわってやる！{wait_press}
<!-- lit: Turning your swords on my lordly self… what fools! I'll smash your skulls in! -->

### Battle Ayra
<!-- trigger: Combat: Ayra vs anyone -->

#### `AyraBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ayra
{font_0}シャナンのためだ
死んでもらうぞ
わが流星剣､受けてみよ！{wait_press}
<!-- lit: It is for Shannan. I'll have you die. Try receiving my Astra! -->

### Battle Munnir
<!-- trigger: Combat: Munnir vs anyone; Midir or Azel vs Munnir -->

#### `MidirMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Midir
**Munnir:** {font_0}なに！　おまえはあのときの弓騎士！？
ちっ､しくじったぜ
生きていやがったか！\
<!-- lit: What! You're the bow knight from that time?! Tch, I botched it. So you damn well survived! -->
**Midir:** {pause 16}{font_0}ガンドルフ､覚悟しろ！
貴様だけは許さない！！
<!-- lit: Munnir, prepare yourself! You alone I will not forgive!! -->
{wait_press}

#### `AzelMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Azel
**Munnir:** {font_0}なんだおまえは？
ガキがいっちょまえに
気取るんじゃねえぜ！\
<!-- lit: What are you? A kid putting on airs like a grown man, don't get cocky! -->
**Azel:** {pause 16}{font_0}おまえがガンドルフか
エーディンをよくも･･･
<!-- lit: So you're Munnir. How dare you, Edain… -->
{wait_press}

#### `MunnirBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Munnir
{font_0}ちくしょう､
女には逃げられるし
城は攻められるし‖

俺は何て不幸なんだ！
<!-- lit: Damn it. The woman got away from me, the castle's being attacked… How unlucky I am! -->
{wait_press}

### Battle Elliot
<!-- trigger: Combat: Elliot vs anyone -->

#### `ElliotBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}くそう､エルトシャンめ！
いつも善人面しおって！
‖

今こそせきねんのうらみ､
晴らしてくれるわ！
<!-- lit: Damn it, Eldigan! Always putting on the face of a good man! Now, at last, I'll clear my grudge of many years! -->
{wait_press}

### Battle Jamke
<!-- trigger: Combat: Jamke vs anyone -->

#### `JamkeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jamke
{font_0}お前達を殺したくない
早くこの国から立ち去れ！
<!-- lit: I don't want to kill you. Leave this country, quickly! -->
{wait_press}

### Battle Sandima
<!-- trigger: Combat: Sandima vs anyone; Deirdre or Jamke vs Sandima -->

#### `DeirdreSandimaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Sandima
{font_0}なに？
おまえはシャーマンなのか？
‖

もしや､
おまえがディアドラ･･･
呪われた娘か･･･{wait_press}
<!-- lit: What? Are you a shaman? Could it be… you are Deirdre… the cursed girl… -->

#### `JamkeSandimaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Sandima
@right Jamke
**Sandima:** {font_0}くくく､
ジャムカよ､もはや手おくれだ
きさまのオヤジは死んだぞ\
<!-- lit: Heh heh heh. Jamke, it's already too late. Your old man is dead. -->
**Jamke:** {pause 16}{font_0}な､なんだと！？
サンディマ！　きさま･･･
<!-- lit: Wh-what did you say?! Sandima! You bastard… -->
{wait_press}

#### `SandimaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Sandima
{font_0}ククク･･･
わが暗黒魔法の恐ろしさ
とくと思い知れ{wait_press}
<!-- lit: Heh heh heh… Learn well the terror of my dark magic. -->

## Deaths
<!-- trigger: Defeated -->

### Death Cimbaeth
<!-- trigger: Defeated: Cimbaeth -->

#### `DeathQuote/Gen1EnemyNPC/Cimbaeth`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Cimbaeth
{font_0}ううっ､いてえよぉ･･･
<!-- lit: Uuh, it hurts… -->
{pause 200}\

### Death Ayra
<!-- trigger: Defeated: Ayra -->

#### `DeathQuote/Gen1EnemyNPC/Ayra`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ayra
{font_0}シャナン･･･ごめんね
<!-- lit: Shannan… I'm sorry. -->
{pause 200}\

### Death Elliot
<!-- trigger: Defeated: Elliot -->

#### `DeathQuote/Gen1EnemyNPC/ElliotCh01`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ElliotCh01
<!-- speaker: Elliot -->
{font_0}ちっ･･････退却だ！
今日の所は､
この位にしておいてやる！{pause 200}\
<!-- lit: Tch…… Retreat! For today, I'll leave it at this much! -->

### Death Jamke
<!-- trigger: Defeated: Jamke -->

#### `DeathQuote/Gen1EnemyNPC/Jamke`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jamke
父上･･･
<!-- lit: Father… -->
{wait_press}

### Death Sandima
<!-- trigger: Defeated: Sandima -->

#### `DeathQuote/Gen1EnemyNPC/Sandima`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Sandima
{font_0}マンフロイ大司教･･･どうか
･･･お許しあれ･･･
<!-- lit: Archbishop Manfroy… I beg you… forgive me… -->
{pause 200}\

## Appendix — Unused Scripts
<!-- trigger: Not played -->

### An Earlier Ending
<!-- trigger: Not played -->

### Battle Jamke-Edain
<!-- trigger: Not played -->

#### `UnusedEdainJamkeBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@left Jamke
@right Edain
**Jamke:** {font_0}な､なぜだ！　エーディン･･･
<!-- lit: Wh-why?! Edain… -->
**Edain:** {pause 16}{font_0}あっ､ジャムカなの！
ごめんなさい！！
<!-- lit: Ah, it's Jamke! I'm sorry!! -->
{wait_press}

#### `UnusedJamkeEdainBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jamke
{font_0}だめだエーディン､
おれのそばに来るな！
<!-- lit: No, Edain, don't come near me! -->
{wait_press}

### Unused World Map
<!-- trigger: Not played -->

## Unused
<!-- trigger: Not played -->

#### `UnusedEnding`
<!-- box: map/default (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}シグルド様､王宮にバトゥ王らしき方が
倒れていたと報告がありました
‖

ひどいおケガで､
もはや手のほどこしようがないそうです
{wait_press}{clear}

@swap left Batu1
**Sigurd:** バトゥ王･･･いったいどうされたのです！
どうかお気を確かに
‖

**Batu1:** うう･･･シグルド殿か
･･･このたびの事､すまぬ･･･
わしはサンディマにだまされていた‖

あやつは息子達を取り込み､
わしをあざむいて
国をのっとろうとしたのだ･･･\
**Sigurd:** {pause 16}バトゥ王､わかっています
むりをされると､お体にさわります
もうおやすみください{wait_press}
**Batu1:** {scroll_all}
いや､わしはもうだめだ
だが死ぬ前に
これだけは話しておかねばならぬ‖

この世界に起こりつつある
邪悪な出来事は､
すべて暗黒教団の意志によるものなのだ‖

奴等は世界のことわりを破壊して
暗黒神⅛ロプトウスの復活を
早めようとしておる･･･‖

サンディマはそのために
わしらをそそのか⅛して
グランベルに攻め込ませたのじゃ‖

奴等は世界中でうごめいておる･･･
シグルド殿･･･まどわされてはならぬぞ
‖

どうかわが無念をはらし､
人々を守ってくだされ･･･
･･･た､たのん⅛だぞシグルドどの･････
‖

{close_box}{unload_portrait}
**Sigurd:** あっ､バトゥ王{pause 48}･･･なんとむごい
しか⅛し､暗黒教団とはいったい･･･
{wait_press}

#### `WorldMapUnused`
<!-- box: world-map (240px, 2 rows) -->

{wm_fade_in_portrait WM_PortraitSlot1, [96, 16]}{pause 4}{wm_move_portrait WM_PortraitSlot1, [88, 16]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [87, 16]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [85, 15]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [81, 14]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [76, 13]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [68, 11]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [60, 9]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [52, 7]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [44, 5]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [39, 4]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [35, 3]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [33, 2]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [32, 2]}{pause 4}\
{no_eof}
