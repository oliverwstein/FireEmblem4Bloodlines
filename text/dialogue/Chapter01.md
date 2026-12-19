# Chapter 1

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans south to the Grannvale–Verdane border. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}エバンス城にエーディンの姿はなかった｡
<!-- lit: At Evans Castle, there was no sign of Edain. -->
‖

<!-- direction: The camera pans west to Verdane. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}すでに公女はヴェルダン国内へと､
連れ去られた後だったのだ｡‖
<!-- lit: It was already after the duke's daughter had been carried off into Verdane's territory. -->

<!-- direction: **Verdane lights up**. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}ヴェルダンは､深い森におおわれた国｡
<!-- lit: Verdane is a country covered in deep forest. -->
‖

たびたび　国境を荒らしたヴェルダンを
グランベルの人々は蛮族と呼んでいる｡‖
<!-- lit: Verdane, which has repeatedly ravaged the border, the people of Grannvale call barbarians. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: As the second line begins, Batu's portrait fades in at the top left of the map. -->
今のヴェルダン王バトゥの代になって､
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBatu1}{pause 4}{wm_fade_in_portrait WM_PortraitSlot1, [32, 2]}国境での戦いは止んでいた｡‖
<!-- lit: Since the reign of the current King of Verdane, Batu, the fighting at the border had ceased. -->

おだやかな性格のバトゥ王は､
野望にもえる息子たちをなだめ‖

グランベルとの和平を保っていたのだ｡
<!-- lit: King Batu, of gentle temperament, pacified his sons burning with ambition,
‖ and maintained peace with Grannvale. -->
‖

しか⅛し､その和平は
他ならぬバトゥ自身によって破られた｡‖
<!-- lit: However, that peace was broken by none other than Batu himself. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}バトゥ王は､三人の息子たちに
グランベル侵略の命を下した｡‖
<!-- lit: King Batu handed down the order to his three sons to invade Grannvale. -->

<!-- direction: The portraits of Cimbaeth (right), Munnir (bottom left) and Jamke (centre) fade in as each is named. -->
ジェノア城の次男キンボイス{pause 4}{wm_load_portrait WM_PortraitSlot3, PortraitCimbaeth}{wm_fade_in_portrait WM_PortraitSlot3, [184, 58]}‖

{font_0}マーファ城には､長兄ガンドルフ
{pause 4}{wm_load_portrait WM_PortraitSlot4, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot4, [64, 96]}{font_0}そして末弟ジャムカ{pause 4}{wm_load_portrait WM_PortraitSlot5, PortraitJamke}{wm_fade_in_portrait WM_PortraitSlot5, [112, 64]}‖

森にひそむ蛮族たちが
シグルドを待ち受けている｡‖
<!-- lit: At Genoa Castle, the second son, Cimbaeth.
‖ At Marpha Castle, the eldest brother, Munnir, and the youngest brother, Jamke.
‖ The barbarians lurking in the forest lie in wait for Sigurd. -->

<!-- direction: Batu's and his sons' portraits fade out. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}エーディンは一体､どこにいるのか､
バトゥ王はなぜ､戦いを望むのか･･･｡‖
<!-- lit: Where on earth is Edain? Why does King Batu desire war…? -->

目の前にひろがるのは､
昼なお暗い､ヴェルダンの大森林｡‖

精霊が住むという森に､
シグルドは足をふみいれようとしていた｡‖
<!-- lit: Stretching out before his eyes is the great forest of Verdane, dark even by day.
‖ Into the forest where spirits are said to dwell [SAY], Sigurd was about to set foot. -->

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
<!-- lit: Good work. I leave the defense of the border to you. -->
<!-- speaker: Cross Knight -->
**Soldier2:** {pause 16}はっ､エルトシャン様！
<!-- lit: Yes, sir! Eldigan-sama! -->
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
<!-- lit: Sigurd, it's been a long time. Overcoming Evans — what is the meaning of this?
‖ Are you saying you mean to march into Verdane, or something? -->
**Sigurd:** {pause 16}エルトシャン､よく来てくれた
ユングヴィのエーディン公女が､
連れ去られた‖‖

ヴェルダンがどうしても
公女を返さないのなら､
戦うよりほかに仕方がないのだ‖
<!-- lit: Eldigan, it was good of you to come. Lady Edain of Yngvi was carried off.
‖ If Verdane absolutely will not return the duke's daughter, there is no choice other than to fight. -->

<!-- speaker: Eldigan -->
**EldiganCh01:** なるほど､そういうことか
しか⅛し､今エバンス城をあければ､
‖

アグストリアの諸公が､
いらぬ野心を起こしかねんな･･･
わかった､おまえの背後は､俺が守ろう\
<!-- lit: I see, so that's how it is. However, if you leave Evans Castle vacant now,
‖ the various lords of Augustria may well conceive unwanted [ARC] designs… All right. Your {direct} back, I {confident masculine} shall guard. -->
**Sigurd:** {pause 16}すまない､エルトシャン
戦いが終わったら､また会おう
‖‖

昔のように､おまえとワイン⅛でも
くみかわしたいものだ
<!-- lit: I am sorry, Eldigan. Once the battle is over, let us meet again.
‖ Like in the old days, I would love to share some wine with you {direct}. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** 楽しみにしているぞ､シグルド
武運をいのっている！
<!-- lit: I look forward to it, Sigurd. I pray for your fortune! -->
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
<!-- lit: [CAS] Ayra, you understand, right? While I'm away from the castle, guard it well.
‖ If you try any funny tricks {emphatic}, consider the kid's {rough} life forfeit. -->
‖

@swap left YoungShannan
<!-- direction: Cimbaeth's portrait is swapped out for Shannan's, on the left. -->
<!-- speaker: Shannan -->
アイラ､ぼくは大丈夫だ
だからこんな奴等の
いいなりになっちゃだめだよ！\
<!-- lit: [CAS] Ayra, I'm all right! So you mustn't do as people like them {contempt} say! -->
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
<!-- lit: Cimbaeth, I will keep my promise. So do not lay a hand on Shannan.
‖ However, once this battle is over, you really will return this child to me, won't you? -->
{wait_press}
**Cimbaeth:** {scroll_all}
ああ､心配するな､エバンスの城さえ
取り戻せば返してやるよ
<!-- lit: Yeah, don't worry. Just as long as we take back Evans Castle, I'll give him back. -->
**Ayra:** {pause 16}わかった
しか⅛し､もし約束を破れば
ただではおかない‖‖

地獄のそこまでも追いかけて
おまえの首をたたき落としてやる
その事､忘れるなよ！‖
<!-- lit: Understood. However, if you break your promise, I will not let it pass.
‖ I will chase you even to the bottom of hell and strike off your {direct} head. Do not forget that! -->

**Cimbaeth:** おお､こええ！　可愛い顔をして
恐ろしいことを言う女だぜ
‖

まあしか⅛し､
剣のうでは確かにすげぇからな
敵にするつもりはねぇよ､安心しな‖
<!-- lit: [CAS] Oh, scary! What a woman to say such dreadful things with a cute face.
‖ Well, though, your skill with a sword is certainly awesome, so I've got no intention of making an enemy of you — rest easy. -->

@swap left YoungShannan
<!-- direction: Cimbaeth's portrait is swapped out for Shannan's. -->
**Ayra:** シャナン､まっててね
少しの間だけ辛抱して
<!-- lit: [CAS] Shannan, wait for me, okay? Bear with it for just a little while. {feminine} -->
‖

**YoungShannan:** アイラ､だめだよ！{right}{unload_portrait}{close_box}{pause 12}\
<!-- speaker: Shannan -->
**YoungShannan:** 　行っちゃだめだ！！
<!-- lit: [CAS] Ayra, no! Don't go!! -->
{wait_press}

### Cimbaeth Marches
<!-- setting: EXT. GENOA — MAP -->
<!-- direction: A Genoa guard comes out and the guard commander appears on the castle tile. -->

#### `Opening4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Cimbaeth
{font_0}ふっ､よしてめえら､でかけるぜ
エバンスを取り戻すんだよ！
<!-- lit: [RUD] [wry] All right, you {coarse} lot, we're heading out! We're taking back Evans! -->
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
<!-- lit: [CAS] Edain, take that kid {rough} and run quickly!
‖ If you keep dawdling {emphatic}, my big brother {rough} Munnir will find you! -->
**Edain:** {pause 16}ジャムカ王子､
あなたは一緒にきてくださらないの
<!-- lit: Prince Jamke, will you {neutral} not come [HON] with us? {feminine} -->
{wait_press}
**Jamke:** {scroll_all}
兄貴達のきたないやり方は
がまんならないが
それでも親父は裏切れない‖

俺はヴェルダン城に戻って
もう一度､親父を説得してみる
<!-- lit: I cannot stomach my big brothers' {rough} dirty methods, yet even so, I cannot betray the old man.
‖ I will return to Verdane Castle and try persuading the old man one more time. -->
**Edain:** {pause 16}そうね､こんな争いは
一日も早く終わるべきです
‖‖

ジャムカ王子､あなただけが頼り
どうか､バトゥ王に
戦争をやめるよう説得して下さい{wait_press}{left}{scroll_all}
<!-- lit: That is true. {feminine} [POL] A conflict like this ought to end even a day sooner.
‖ Prince Jamke, you {neutral} alone are my hope. Please persuade King Batu to stop the war. -->

@swap left Dew
<!-- direction: Jamke's portrait on the left is swapped out for Dew's. -->
エーディン､早く行こうよ
‖

マジにやばいよ
おいら､こんど捕まったら
ガンドルフに角をぬかれちまうよ\
<!-- lit: [CAS] Edain, let's hurry up and go!
‖ It's seriously {slang} bad! If I {boyish} get caught this time, I'll have my horns pulled out by Munnir {idiom: be done in}! -->
@swap right Jamke
<!-- direction: Edain's portrait on the right is swapped out for Jamke's. -->
デュー､おまえが捕まったのは
盗みを働いたからで､
いわば自業自得というやつだ‖‖

エーディンがどうしてもと言うから
一緒に逃がしてやったが
約束は守るんだろうな‖
<!-- lit: Dew, the reason you {direct} were caught is that you committed theft — what you might call getting what one deserves {idiom: set phrase}.
‖ Because Edain insisted, I let you escape together with her, but you're going to keep your promise, right? -->

**Dew:** わかってるよ
エーディンとも約束したし
こんどこそ盗賊から足をあらうよ\
<!-- lit: [CAS] I know! I promised Edain too, and this time for sure I'll wash my feet of {idiom: quit for good} being a thief! -->
**Jamke:** {pause 16}そうか､それなら何も言わん
もう行け！
<!-- lit: I see. In that case, I'll say nothing. Go now! -->
{wait_press}

### Jamke Looks Back
#### `EdainGroupSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Jamke
{font_0}エーディン､きみとはもう一度あいたい
その時は･･･
<!-- lit: Edain, I want to meet you {familiar} one more time. At that time… -->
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
<!-- lit: [RUD] What?! Jamke let Edain escape and returned to Verdane's main castle?! [gritted] …Foolish younger brother!
‖ You {coarse} lot, go bring back that woman {dismissive} and the thief kid {rough}! If they resist, I don't care if you kill them! -->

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
<!-- lit: [RUD] Hey, hey, what the hell are you doing?! Starting with whoever's ready, sortie one after another!
‖ You must not let them {contempt} get close to this castle!! -->
{wait_press}

## Ayra Stirs
<!-- trigger: Verdane phase; if foes are near Genoa -->
<!-- setting: EXT. GENOA — MAP -->

#### `AyraStartsMoving`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Ayra
{font_0}いよいよか･･･
私に近づく者はあわれだな･･･{wait_press}
<!-- lit: So it's finally time… Those who approach me are pitiable… -->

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
<!-- lit: [POL] Sigurd-sama, in a prison cell inside the castle, a young child was held captive. -->
‖

@swap left YoungShannan
<!-- direction: Oifey's portrait on the left is swapped out for Shannan's. -->
<!-- speaker: Shannan -->
･････
<!-- lit: … -->
**Sigurd:** {pause 16}どうした､なぜ黙っている？
捕らえられた訳を話してほしい
<!-- lit: What is wrong — why are you keeping silent? I want you to tell me the reason you were captured. -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
･･･おまえは
キンボイスの仲間じゃないのか
<!-- lit: …Aren't you {direct} one of Cimbaeth's companions? -->
**Sigurd:** {pause 16}キンボイスは私たちが倒した
もう何も恐れることはない
<!-- lit: Cimbaeth, we defeated. There is nothing to fear anymore. -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
え！　それじゃアイラは
もう戦わなくていいんだね
‖

アイラ姉さんは､ぼくのために
むりやり戦わされていたんだ
おねがい！　アイラをたすけて！！\
<!-- lit: [CAS] Eh! Then Ayra doesn't have to fight anymore, right?
‖ Elder sister {-san} Ayra was being forced to fight for my sake! Please! Save Ayra!! -->
**Sigurd:** {pause 16}あの女剣士､なにか訳があって
戦っているように見えたが
やっぱりそうだったか･･･‖‖

わかった､彼女にきみがぶじだった事を
知らせてこよう､きみの名は？
<!-- lit: That swordswoman seemed to be fighting for some reason, and so that really was it…
‖ Understood. I will go let her know that you {familiar} were safe. What is your {familiar} name? -->
‖

<!-- speaker: Shannan -->
**YoungShannan:** シャナン､
･･･イザーク王国の王子､シャナンだ･･･
<!-- lit: Shannan… Prince of the Kingdom of Isaach, Shannan… -->
**Sigurd:** {pause 16}イザークの王子･･･そうだったか
‖‖

いろいろと事情があるのだろうが
しばらくは､わが軍と
行動を共にするといい‖

今は辛抱するんだ
いずれ国に帰れる日もあるだろうから
<!-- lit: The prince of Isaach… So that's how it was.
‖ There are probably various circumstances, but for a while, you should travel together with our army.
‖ For now, bear with it. Eventually there will surely come a day when you can return to your country. -->
{wait_press}{left}{scroll_all}

@swap left YoungOifey
<!-- direction: Shannan's portrait is swapped out for Oifey's. -->
<!-- speaker: Oifey -->
しか⅛しシグルド様
我が国は今イザーク王国と
戦争の真っ最中です‖

国王にご報告しなくともよいのですか
<!-- lit: [POL] However, Sigurd-sama, our country is right in the middle of a war with the Kingdom of Isaach right now.
‖ Is it all right not to report [HON] this to the reigning king? -->
**Sigurd:** {pause 16}オイフェ､イザークとは
確かに戦争をしている
しか⅛し子供には関係のないことだ‖‖

しばらくは私が預か⅛り
いずれ機会を見つけて
国に帰してあげようと思う‖
<!-- lit: Oifey, with Isaach we are indeed at war. However, that has nothing to do with a child.
‖ For a while I will take charge of him, and eventually I intend to find an opportunity to return him to his country. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､わか⅛りました
<!-- lit: [POL] Yes, understood. -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Oifey (aside) -->
**YoungOifey:** {pause 64}やっぱり､シグルド様は
おやさしい方だな･･･
<!-- lit: {to himself} Just as I thought, Sigurd-sama is a gentle person [HON]… -->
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
<!-- lit: [POL] Sigurd-sama, in a prison cell inside the castle, a young child was held captive. -->
‖

@swap left YoungShannan
<!-- direction: Oifey's portrait is swapped out for Shannan's. -->
**Sigurd:** きみは誰だ？　なまえはなんという？
<!-- lit: Who are you {familiar}? What is your name? -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
シャナン･･･イザークの王子シャナン､
･･･お前達は
キンボイスの仲間じゃないのか\
<!-- lit: Shannan… Prince of Isaach, Shannan… Aren't you {direct} all Cimbaeth's companions? -->
**Sigurd:** {pause 16}え､イザークの王子！？
･･･これは失礼した
私はグランベルの聖騎士シグルドという‖‖

キンボイスは私たちが倒した
もう何も心配はいらない
<!-- lit: Eh, the prince of Isaach?! …Excuse my rudeness. I am called Sigurd, Holy Knight of Grannvale.
‖ Cimbaeth, we defeated. There is no need to worry about anything anymore. -->
‖

<!-- speaker: Shannan -->
**YoungShannan:** え！　それじゃアイラは
もう戦わなくていいんだね
‖

アイラはぼくのために
むりやり戦わされていたんだ
おねがい！　アイラをたすけて！！\
<!-- lit: [CAS] Eh! Then Ayra doesn't have to fight anymore, right?
‖ Ayra was being forced to fight for my sake! Please! Save Ayra!! -->
**Sigurd:** {pause 16}アイラ！？　あの女剣士の事か･･･
･･･しか⅛し彼女は･････
<!-- lit: Ayra?! You mean that swordswoman… …But she… -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
まさか･･･しんじゃったの？
･･･お前達が殺したのか！？
<!-- lit: [CAS] No way… did she die? …Did you {direct} all kill her?! -->
**Sigurd:** {pause 16}すまない､
そんな事情があったとは知らなくて･･･
<!-- lit: I am sorry, not knowing there were such circumstances… -->
{wait_press}
**YoungShannan:** {scroll_all}
<!-- speaker: Shannan -->
ああ､アイラ姉さん･･･
<!-- lit: Ah, elder sister {-san} Ayra… -->
‖

@swap left YoungOifey
<!-- direction: Shannan's portrait is swapped out for Oifey's. -->
**Sigurd:** オイフェ､
この子のきもちが落ちつくまで
おまえが面倒をみてやってくれ‖
<!-- lit: Oifey, until this child's feelings calm down, you {direct} look after him. -->

<!-- speaker: Oifey -->
**YoungOifey:** しか⅛しシグルド様
我が国は今イザーク王国と
戦争の真っ最中です‖

国王にご報告しなくともよいのですか
<!-- lit: [POL] However, Sigurd-sama, our country is right in the middle of a war with the Kingdom of Isaach right now.
‖ Is it all right not to report [HON] this to the reigning king? -->
**Sigurd:** {pause 16}オイフェ､
イザークとは確かに戦争をしている
しか⅛し子供には関係のないことだ‖‖

しばらくは私が預か⅛り､
いずれ機会を見つけて
国に返してあげようと思う‖
<!-- lit: Oifey, with Isaach we are indeed at war. However, that has nothing to do with a child.
‖ For a while I will take charge of him, and eventually I intend to find an opportunity to return him to his country. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､わか⅛りました
<!-- lit: [POL] Yes, understood. -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Oifey (aside) -->
**YoungOifey:** {pause 64}やっぱり､シグルド様は
おやさしい方だな･･･
<!-- lit: {to himself} Just as I thought, Sigurd-sama is a gentle person [HON]… -->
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
<!-- lit: What?! Genoa Castle was taken by Grannvale?! [gritted] I must save [ARC] Shannan… -->

### Ayra Retakes Genoa
<!-- trigger: Seize: Genoa by Ayra's army (Verdane); once -->
<!-- setting: EXT. GENOA — MAP -->

#### `AyraDestroysGenoa`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Ayra
{font_0}シャナンがいない！？
くっ､グランベルの連中が連れ去ったか
奴等､生か⅛してはおかぬ！{wait_press}
<!-- lit: Shannan isn't here?! [gritted] Did that Grannvale lot carry him off? Them {contempt}, I will not leave [ARC] alive! -->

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
<!-- lit: Wait, Ayra! Prince Shannan, we have taken back. You don't have to fight anymore! -->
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
<!-- lit: Yes; that you {familiar} are the younger sister of the King of Isaach, I also heard from Prince Shannan.
‖ I understand why you {familiar} hate Grannvale and stand against us.
‖ However, you {familiar} are supposed to protect [ARC] that young prince.
‖ Is it all right to lose your life in a worthless battle like this? -->
**Ayra:** {pause 16}私は死を決意した兄王から
シャナンを託されて
この国まで落ちのびてきた‖‖

確かにヴェルダンなどのために
死にたくはない
‖

シャナンが成人し､立派な王となるまで
私は死ぬわけにはいかない
<!-- lit: Entrusted with Shannan by my elder brother, the king {=Mallicur}, who had resolved to die, I fled all the way to this country.
‖ Certainly, I have no wish to die for the likes of Verdane.
‖ Until Shannan comes of age and becomes a splendid king, I cannot afford to die. -->
‖

**Sigurd:** ならば剣をおさめよ
私も光の戦士バルドの末裔
きみの信頼を裏切るようなことはしない\
<!-- lit: Then sheathe [ARC] your sword. I too am a scion of Baldr, the warrior of light. I will do nothing to betray your {familiar} trust. -->
**Ayra:** {pause 16}わかった･･･それなら私も恩にむくいる
それがイザークの戦士の掟だ
しばらくは､あなたにこの剣をささげよう‖‖

だがグランベルが
憎い敵である事は､今も変わらぬ
‖

いずれ剣を交える日も来る事を
覚悟しておいてほしい
<!-- lit: Understood… In that case, I too shall repay this debt of kindness. That is the law of Isaach's warriors. For a while, I shall offer this sword to you {neutral}.
‖ However, that Grannvale is a hated enemy does not change [ARC] even now.
‖ I want you to be prepared for the day that will eventually come when we cross swords. -->
‖

**Sigurd:** 戦争とは残酷なものだ
イザークの剣士アイラ､
･･･私はきみを敵にはしたくない{wait_press}
<!-- lit: War is a cruel thing. Swordswoman of Isaach, Ayra… I do not want to make you {familiar} my enemy. -->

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
<!-- lit: [wry] Grannvale — to march into Verdane with only a few soldiers, what fools {contempt}!
‖ All right, now is our chance. We will overcome Evans and break through the border in one stroke! -->

### The Cross Knight Sees Them
<!-- setting: EXT. NORDION BORDER — MAP -->

#### `HeirheinSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Soldier2
<!-- speaker: Cross Knight -->
{font_0}････あれは！？
ハイライン軍！！
エルトシャン様にお知らせせねば！{wait_press}
<!-- lit: …That is?! The Heirhein army!! I must inform [HON] [ARC] Eldigan-sama! -->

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
<!-- lit: What? The Heirhein army sortied toward Evans?!
‖ Mm… Just as I thought, Elliot's army moved. Lachesis, I leave the castle to you.
‖ I must help [ARC] Sigurd. -->
‖

**Lachesis:** ええ､兄上､わかっています
どうかシグルド様の
お力になってあげて下さい\
<!-- lit: [POL] Yes, elder brother {-ue}, I understand. Please lend your strength [HON] to Sigurd-sama. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}よし！　クロスナイツ出撃する！
敵はハイライン国の王子エリオット
つまらぬ戦だが油断はするなよ{wait_press}
<!-- lit: All right! Cross Knights, sortie! The enemy is Prince Elliot of the country of Heirhein. It is a trivial [ARC] fight, but do not let your guard down! -->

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
<!-- lit: Elliot… Aiming at an empty house {idiom: burglary} — you are not even fit [ARC] to stand upwind of a knight {idiom: a disgrace to knighthood}.
‖ Withdraw your army quietly here. You {to a fellow lord} too would surely not wish [ARC] to fight me. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}狂ったか､エルトシャン！
グランベルに味方するつもりか！
<!-- lit: Have you gone mad, Eldigan?! Do you intend to side with Grannvale?! -->
{wait_press}
**EldiganCh01:** {scroll_all}
<!-- speaker: Eldigan -->
貴公こそ主命に背いているのが
分からないのか
‖

我らが盟主とあおぐアグスティ王は
グランベルとの戦いを
望んではおられない\
<!-- lit: Do you {to a fellow lord} not realize that you are the one disobeying our lord's orders?
‖ The King of Augusta, whom we look up to as our leader, does not wish [HON] for war with Grannvale. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}バカめ､おいぼれのたわごとを
真に受けているのは
もはや貴様ぐらいのものだ‖‖

アグストリア諸公連合は
すでに反グランベルで統一されている
<!-- lit: [RUD] Fool, the only one still taking that dotard's drivel seriously anymore is the likes of you {contempt}.
‖ [PLN] The League of the Various Lords of Augustria is already united against Grannvale. -->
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
<!-- lit: No, you are wrong! A war with Grannvale will only bring great casualties to both sides.
‖ That much we know from the many wars of the past. The ones who suffer are not us, the nobility.
‖ Only the powerless citizens grieve and mourn. I cannot forgive that. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}相変わらずあまいことを言う
まあいい､
貴様とはいつかこうなる運命だった‖‖

今日こそ片を付けてやる
よし全軍､突撃せよ！　敵はノディオン！
エルトシャンの首をあげよ！！{wait_press}
<!-- lit: You talk as naively as ever. Well, fine; with you {contempt}, it was fate that it would come to this someday.
‖ Today for sure I will put an end to it! All right, the entire army, charge [ARC]! The enemy is Nordion! Take [ARC] Eldigan's head!! -->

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
<!-- lit: Elliot fled, did he? …Never mind, leave him be. We are withdrawing to the castle! -->

## Marpha Taken: Deirdre
<!-- trigger: Seize: Marpha -->

### At the Gate
<!-- setting: EXT. MARPHA CASTLE — GATE -->

#### `MarphaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right Daire
**Deirdre:** {font_0}いやっ､はなして下さい！
<!-- lit: [POL] No, please let go of me! -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}へへー､いいじゃねえか
ちょっとくらいつき合ってくれてもよぉ
<!-- lit: [CAS] [cheeky] Come on, what's the harm? Even if you keep me company for a little while! -->
{wait_press}
**Deirdre:** {scroll_all}
わたしは早く村へ帰りたいの
おねがいです､わたしにかまわないで
<!-- lit: I want to go back to the village quickly. {feminine} [POL] I beg you, leave me alone. -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}うるせえな！
ごちゃごちゃ言ってると
ひどいめにあわすぞ！{wait_press}{left}{scroll_all}
<!-- lit: [RUD] Shut up! If you keep complaining, I'll give you a rough time! -->

@swap left Sigurd
<!-- direction: Deirdre's portrait on the left is swapped out for Sigurd's. -->
おい､おまえ達､何をしてる
その娘を放せ
<!-- lit: [CAS] Hey, you {direct} all, what are you doing? Let go of that girl! -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}なんだよ､貴様！
･･･げっ､もしやあんた､
グランベルの聖騎士！？{wait_press}
<!-- lit: [RUD] What do you want, you {contempt}?! [CAS] …[dismayed] Could you {blunt} be Grannvale's Holy Knight?! -->
**Sigurd:** {scroll_all}
わかったなら早く行け
私はきさまらの様な連中が
一番きらいだ‖

その娘にあやまって
早く私の前から失せろ！
<!-- lit: If you understand, leave quickly. [RUD] People like you {contempt} lot are what I hate most of all.
‖ Apologize to that girl and get out of my sight at once! -->
<!-- speaker: Bandit -->
**Daire:** {pause 16}わ､わかったよぉ･･･
すまんな､ねえちゃん
‖‖

ちょっとからかっただけなんだ
許してくれよ
<!-- lit: [CAS] A-all right, all right… Sorry, miss {rough}.
‖ I was only teasing you a little. Forgive me! -->
‖

@swap right Deirdre
<!-- direction: The bandit's portrait on the right is swapped out for Deirdre's. -->
**Sigurd:** 大丈夫かい､ケガはない？
<!-- lit: Are you all right? Are you hurt? -->
**Deirdre:** {pause 16}はい･･･ありがとうございました
シグルド様･･･
<!-- lit: [POL] Yes… Thank you very much. Sigurd-sama… -->
{wait_press}
**Sigurd:** {scroll_all}
えっ　私の事を知っているのかい？
<!-- lit: Eh? You know about me? -->
**Deirdre:** {pause 16}少しまえ､このお城で
エーディンという女の人とお会いして･･･
<!-- lit: A little while ago, at this castle, I met [HON] a woman named Edain… -->
{wait_press}
**Sigurd:** {scroll_all}
エーディンが私の事を話したのか
<!-- lit: Edain spoke about me? -->
**Deirdre:** {pause 16}はい､だからすぐにわか⅛りました
想像していた通りの方だから･･･
<!-- lit: [POL] Yes, that is why I knew right away. Because you are just the sort of person [HON] I had imagined… -->
{wait_press}
**Sigurd:** {scroll_all}
きみは･･･名はなんと言う？
<!-- lit: You {familiar}… what is your name? -->
**Deirdre:** {pause 16}･･･ごめんなさい
･･･わたし･･･もう行かなく⅛ては･･･
<!-- lit: …I am sorry. …I… must go now… -->
{wait_press}
**Sigurd:** {scroll_all}
あ､待ってくれ！　もう少しだけ話を
<!-- lit: Ah, wait! Just a little more talk — -->
**Deirdre:** {pause 16}･･･ホントにごめんなさい
お会いできてうれしかった･･･
<!-- lit: …I am truly sorry. I was happy to be able to meet [HON] you… -->
{wait_press}
**Sigurd:** {scroll_all}
え､いったいどういうことだ？
待ってくれ！
<!-- lit: Eh, what on earth is going on? Wait! -->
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
<!-- lit: Sigurd-dono, did something happen [HON]? -->
**Sigurd:** {pause 16}あ･･･あなたはこの街の長老！
今､走り去っていった女性は誰なのです？
<!-- lit: [POL] Ah… you {neutral} are the town elder here! Who is the woman who just ran off? -->
{wait_press}
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
ああ､あの娘はディアドラといってな
精霊の森の巫女じゃ
<!-- lit: [ARC] Ah, that girl is called Deirdre — she is the shrine maiden of the Spirit Wood. -->
**Sigurd:** {pause 16}ディアドラ･･･美しい人ですね･･･
<!-- lit: [POL] Deirdre… She is a beautiful person… -->
{wait_press}
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
ほぉー､あなたほどの方でも
美人には弱いと見える
もしや､ひとめぼれというやつですかな\
<!-- lit: [POL] Oh-ho, even a person [HON] of your {neutral} stature seems weak to a beauty. Could this be what they call love at first sight? {old-man speech} -->
**Sigurd:** {pause 16}長老､からかわないでください
しか⅛し本当に美しい人だった
できればもう一度会いたい{wait_press}
<!-- lit: [POL] Town elder, please do not tease me. [PLN] However, she truly was a beautiful person. If possible, I want to see her one more time. -->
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
<!-- lit: [ARC] That is a bit difficult. To begin with, the people of the Spirit Village have no dealings with the outside world,
‖ and on top of that, that girl bears a destiny that she must not mingle with people.
‖ The villagers believe that if she breaks it, a great calamity will rain down upon this world.
‖ I will not tell you anything bad {idiom: take my advice}: refrain [HON] from getting involved with that girl. -->
**Sigurd:** {pause 16}いや､私はそんな迷信は信じない
それではあの娘が哀れです
ディアドラ･･･もう一度あいたい{wait_press}
<!-- lit: No, I do not believe such superstition. [POL] In that case, that girl is pitiable. [PLN] Deirdre… I want to see you one more time. -->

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
<!-- lit: Old man, even after I have said this much, you still won't listen to me?
‖ My big brothers {rough} have already been defeated, and it is only a matter of time before the enemy attacks this castle.
‖ Grannvale's commander, Young Lord Sigurd, is by no means a bad person. Please, stop fighting any further. -->
**Batu1:** {pause 16}しか⅛しのう､もともとは
グランベルが攻め込んでくるというから
ガンドルフの出撃を許したのだ‖‖

わしは最初から戦うつもりなどなかった
<!-- lit: [ARC] However, originally, it was because it was said [SAY] that Grannvale was going to march in that I permitted Munnir's sortie.
‖ From the very beginning, I had no intention of fighting. -->
‖

**Jamke:** それもあのサンディマとかいう
魔法使いの話だろ
‖

親父も兄貴達もあいつを信用しすぎる
みんな奴にだまされているんだ
<!-- lit: That too is the story of that sorcerer, Sandima or whatever he's called, right?
‖ Both the old man and my big brothers {rough} trust that guy {rough} too much. Everyone is being deceived by him {contempt}! -->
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
<!-- lit: [POL] Well, well, Prince Jamke — are your words not a bit [ARC] too much?
‖ The prince is supposed to have the duty [HON] of leading the soldiers and making a sortie,
‖ so it is troublesome to have you dawdling {emphatic} in a place like this. -->
‖

**Jamke:** サンディマ！　きさま！！
<!-- lit: Sandima! You {contempt}!! -->
@swap right Batu1
<!-- direction: Sandima's portrait is swapped out for Batu's. -->
もうよい､ジャムカ
サンディマの言うとおり
兵達を率いて出陣せよ{wait_press}
<!-- lit: That is enough, Jamke. Just as Sandima says, lead the soldiers and go forth to battle [ARC]. -->
**Jamke:** {scroll_all}
親父！　･･･わかった･･･
････これほど言ってもだめなら
俺も覚悟をきめる‖

しか⅛し､この戦いに勝って戻ったら
サンディマ､
貴様だけは生か⅛してはおかぬ！{wait_press}
<!-- lit: Old man! …Understood… …If saying even this much is no good, then I too will steel my resolve.
‖ However, once I win this battle and return — Sandima, you {contempt} alone I will not leave [ARC] alive! -->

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
<!-- lit: Sandima, what you {direct} have spoken of until now is true [ARC], is it not?
‖ You {direct} said that Grannvale harbors designs on our country, but… -->
**Sandima:** {pause 16}ふっ･･･いまごろ何を言っている
ヴェルダンも少しは役に立つかと思ったが
やはり辺境の蛮族よ‖‖

まったく使い物にもならぬ
もう､おまえにも用はないわ！
今後は兵士どもにはわしが直接命令する{wait_press}{play_sfx33 $68}{pause 120}{scroll}
<!-- lit: [ARC] [wry] …What are you saying at this late hour? I thought Verdane might be of at least a little use, yet you are barbarians of the borderland after all.
‖ Completely useless. I have no further use for you {direct} either! From now on, I shall give orders directly to the common soldiers {contemptuous plural}. -->

**Batu1:** なっ､なにをする！？　{play_sfx33 $69}{pause 60}ぐっ､
{play_sfx33 $91}{pause 10}ぐわぁ
<!-- lit: Wh-what are you doing?! [groan] Aaagh! -->
{wait_press}{clear}

{play_sfx33 $21}{unload_portrait}{close_box}{pause 32}\
**Sandima:** ふっ､おいぼれめ･･･
<!-- lit: [RUD] [wry] Senile old fool… -->
‖

{left}{play_sfx2b $E0}{pause 30}{play_song $7A}{pause 64}\
@left PortraitDialogueManfroy
<!-- direction: Manfroy's portrait loads on the left. -->
サンディマよ､バトゥ王を殺したのか
それでヴェルダンの兵士は
言うことをきくのか\
<!-- lit: Sandima, you killed King Batu? Will Verdane's common soldiers obey you like that? -->
**Sandima:** {pause 16}あっ､これはマンフロイ大司教！
おいででしたか､
ご心配にはおよびません‖‖

兵士どもには
王は病気とでも言っておきます
<!-- lit: [POL] Ah, Archbishop Manfroy! You have come [HON]! There is no need to worry [HON].
‖ To the common soldiers {contemptuous plural}, I shall tell them the king is ill, or some such. -->
‖

**Manfroy:** うむ､そうか
それで､こちらのようすはどうじゃ
計画は進んでおるか\
<!-- lit: [ARC] Mm, I see. And how do things stand here? Is the plan progressing? -->
**Sandima:** {pause 16}申し訳ございません
グランベル国への侵攻は､
‖‖

あのシグルドとかいう小僧に
じゃまをされて
おもいのほか⅛てこずっております‖
<!-- lit: [POL] I have no excuse [HON]. As for the invasion of the country of Grannvale,
‖ we have been hindered by that brat, Sigurd or whatever he's called, and are having [HON] more trouble than expected. -->

**Manfroy:** ふむ･･･
ならば､ロプトの血のほうはどうじゃ
シギュンの娘は見つけたのか\
<!-- lit: [ARC] Hmm… Then what of the blood of Loptyr? Have you found Sigyn's daughter {=Deirdre}? -->
**Sandima:** {pause 16}それが･･･いまだ･･･
<!-- lit: About that… not yet… -->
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
<!-- lit: [ARC] Fool! Then for that brat whom I went to all the trouble of finding —
‖ …Sigyn's son in Belhalla {=Arvis} — there is no way to use him, is there!
‖ Sigyn was a descendant of Prince Maera, who was the younger brother of the Loptyr Emperor —
‖ in other words, the only one inheriting the blood of the Loptyr clan.
‖ That woman {dismissive} broke Maera's admonition and, for the first time, bore two children. Do you {direct} understand the meaning of that? -->
**Sandima:** {pause 16}はっ､その二つの血が交われば
暗黒神⅛ロプトウスが復活するという･･･
<!-- lit: Yes, sir! If those two bloodlines mingle, the dark god Loptous will be resurrected, it is said [SAY]… -->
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
<!-- lit: [ARC] That is right. For us, who are descendants of the Loptyr Empire, to emerge into the world once again,
‖ by whatever means, we must awaken the dark god. Sandima, you {direct} understand that too, don't you?
‖ For these several hundred years, we have lived hidden deep in the Aed Desert,
‖ enduring hardship while dreaming that the day of the Empire's rebuilding would come.
‖ And at long last, that chance has arrived. -->
<!-- direction: After the scene the rest of Verdane's army rides out, and Sandima appears on the castle tile. The forest opens: a map change replaces two tiles, on the edge of the Spirit Forest clearing that triggers Scene 21. -->
**Sandima:** {pause 16}はっ､この命にかえても
わが使命､はたします！
<!-- lit: [POL] Yes, sir! Even at the cost of this life, my mission, I will fulfill! -->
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
<!-- lit: Edain, is it you {familiar}? -->
{wait_press}
**Edain:** {scroll_all}
バトゥ王を説得に帰った筈なのに
あなたまで戦うなんて
いったいどうしたのですか\
<!-- lit: [POL] You were supposed to have returned to persuade King Batu, and yet even you {neutral} are fighting — what on earth happened? -->
**Jamke:** {pause 16}親父は人が変わってしまった
俺の言うことなど､
もう､きこうともしない･･･‖‖

･･･なにもかも､
あのサンディマとかいう
魔道士がきてからだ‖

親父も兄貴達も
アイツの言いなりになってしまった
<!-- lit: The old man has become a different person. Anything I say, he won't even try to listen to anymore…
‖ …Everything started after that mage, Sandima or whatever he's called, arrived.
‖ Both the old man and my big brothers {rough} have come to do whatever that guy {rough, emphatic} says. -->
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
<!-- lit: Even so, what good does it do for even you {neutral} to fight? Come on, please. {feminine}
‖ Let's go to Verdane together. And let's speak to the king one more time — stop the war!
‖ Young Lord Sigurd has no intention of invading this country.
‖ He only fought to save me. Come on, Jamke {yobisute}, please! -->
**Jamke:** {pause 16}わかった･･･きみがそこまで言うなら
裏切り者の汚名もきよう
‖‖

だがな､
親父には指一本ふれさせないぞ
そのつもりでいてほしい‖
<!-- lit: Understood… If you {familiar} go that far in asking, I will even bear the stain on my name of being a betrayer.
‖ However, I will not let anyone lay a single finger on the old man. Keep that in mind. -->

**Edain:** わか⅛りました､それは約束します
ありがとうジャムカ
あなたはホントにいい人です\
<!-- lit: [POL] Understood; that I promise. Thank you, Jamke. You {neutral} are truly a good person. -->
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
<!-- lit: Wait… Sigurd-sama… -->
**Sigurd:** {pause 16}え？　･･･ディアドラ？　･･･そうか！
ここがきみの住む精霊の森だったのか
‖‖

良かった
本当にもう会えないのかと思っていた
<!-- lit: Eh? …Deirdre? …I see! So this was the Spirit Wood where you {familiar} live.
‖ I am glad. I truly thought I would never be able to see you again. -->
‖

**Deirdre:** ヴェルダンの城にいるサンディマは
恐ろしい暗黒魔法を使う闇の司祭です
これ以上先へ進めば､きっと殺されます‖

おねがいです､行かないで･･･
<!-- lit: [POL] Sandima, who is in Verdane Castle, is a priest of darkness who uses dreadful dark magic. If you advance any further, you will surely be killed.
‖ I beg you, do not go… -->
**Sigurd:** {pause 16}だがもうこれ以上､部下達を
危険な目にあわせるわけにはいかない
私が行くしかないんだ{wait_press}
<!-- lit: However, I cannot put my subordinates in danger any further. There is nothing for it but for me to go. -->
**Deirdre:** {scroll_all}
･･･わか⅛りました
･･･それなら私も一緒に行きます
<!-- lit: [POL] …Understood. …In that case, I will go together with you too. -->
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
<!-- lit: [POL] This is called the Silence staff; if the magic power of the user surpasses the opponent's magic defense,
‖ it can seal away magic.
‖ With this, I will show you I can stop Sandima's dark magic. -->
**Sigurd:** {pause 16}！　･･･君にそんな力があったなんて･･･
でもなぜ･･･なぜ私を助けてくれる？
<!-- lit: ! …To think you {familiar} had such power… But why… why are you helping me? -->
{wait_press}
**Deirdre:** {scroll_all}
･･･忘れようと努力しました
でも､だめだった･･･
‖

･･･もう･･･どうしていいか･･･
･････わたしにもわか⅛りません･･･
<!-- lit: [POL] …I tried hard to forget. [PLN] But it was no good…
‖ …Now… what I should do… [POL] …even I do not know… -->
**Sigurd:** {pause 16}ディアドラ､きみが何を恐れているのか
私にはわからない
‖‖

でも､二人のきもちが同じなら
恐れるものなど無い筈だ
私は･･･きみを愛している･･･{wait_press}
<!-- lit: Deirdre, what you {familiar} are afraid of, I do not know.
‖ Still, if the feelings of the two of us are the same, there should be nothing to fear. I… love you {familiar}… -->

### If Sandima Is Dead
<!-- trigger: Reaches: Spirit Forest clearing; if Sandima is dead -->
<!-- setting: EXT. SPIRIT FOREST — MAP -->

#### `DeirdreSpawnSandimaDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deirdre
@right Sigurd
**Deirdre:** 待って･･･シグルド様･･･
<!-- lit: Wait… Sigurd-sama… -->
**Sigurd:** {pause 16}ディアドラ！？　･･･そうか！
ここがきみの住む精霊の森なのか
‖‖

良かった､
本当にもう会えないのかと思っていた
<!-- lit: Deirdre?! …I see! So this is the Spirit Wood where you {familiar} live.
‖ I am glad; I truly thought I would never be able to see you again. -->
‖

**Deirdre:** サンディマが倒されたとききました
私はあの男に見つかるのを
恐れていました‖

サンディマは地下の暗黒教団が
私を捜すためにヴェルダンに送ってきた
暗黒司祭なのです\
<!-- lit: [POL] I heard that Sandima was defeated. I was afraid of being found by that man.
‖ Sandima is a dark priest whom the dark cult underground sent to Verdane in order to search for me. -->
**Sigurd:** {pause 16}地下の暗黒教団･･･
･････いったい､なんの事だ？
<!-- lit: The dark cult underground… …What on earth do you mean? -->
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
<!-- lit: [POL] Even I do not know the details. But the grandmother {-sama} who raised me told me just before she passed away.
‖ Somewhere in this world, there is an order that serves the dark god Loptous,
‖ and they are plotting to resurrect the dark god who was supposed to have perished [SAY]. -->
**Sigurd:** {pause 16}ああ､そのうわさは
私もきいたことがある
でもその教団が､なぜ君をねらう？{wait_press}
<!-- lit: Yes, I have heard that rumor too. But why is that order after you {familiar}? -->
**Deirdre:** {scroll_all}
私の血の中には暗黒神がねむっている･･･
彼らは私を利用してロプトウスを
復活させようとしているのです‖

･･･だから見つかってはならないと
ばばさまは言い残しました
私は人と交わってはならないのです･･･\
<!-- lit: [POL] Within my blood, the dark god sleeps… They are trying to use me to resurrect Loptous.
‖ …That is why Grandmother {-sama} left me her dying words that I must not be found. I must not mingle with people… -->
**Sigurd:** {pause 16}･･･そうか･･･そんな事が･･･
だからいつも逃げるようにして
私をさけていたんだね{wait_press}
<!-- lit: …I see… such a thing… That is why you were always avoiding me as if running away. -->
**Deirdre:** {scroll_all}
好きになるのが恐かった
･･･忘れようと努力しました
でも､だめだったの‖

･･･あなたを失いたくない
･･･もう･･･どうしていいかわからない･･･
<!-- lit: I was afraid of falling in love. [POL] …I tried hard to forget. [PLN] But it was no good. {feminine}
‖ …I do not want to lose you {neutral}. …Now… I do not know what to do… -->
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
<!-- lit: Deirdre… I understand how you {familiar} feel, fearing your own fate.
‖ Still, from only being afraid, nothing is born.
‖ I will protect you {familiar}, no matter what happens — I will surely protect you.
‖ Deirdre, if the feelings of the two of us are the same, there should be nothing to fear.
‖ O god, if our love is a sin, give [ARC] that punishment to me alone! I vow!
‖ Even if this body be cut to pieces, I will never regret it.
‖ My beloved [ARC] Deirdre — O god… please protect [HON] [ARC] her forever!! -->
‖

**Deirdre:** ああ､シグルド様･･･
<!-- lit: Ah, Sigurd-sama… -->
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
<!-- lit: [POL] Sigurd-sama, there was a report that someone [HON] who appears to be King Batu had collapsed in the palace.
‖ His injuries [HON] are severe, and there is no longer any way to treat him [SAY]. -->
{wait_press}{clear}

{unload_portrait}{close_box}{pause 12}\
@left Batu1
<!-- direction: Batu's portrait loads on the left. -->
**Sigurd:** バトゥ王･･･いったいどうされたのです！
どうかお気を確かに
<!-- lit: [POL] King Batu… what on earth happened [HON]?! Please hold on [HON]! -->
‖

**Batu1:** うう･･･シグルド殿か
･･･このたびの事､すまぬ･･･
わしはサンディマにだまされていた‖

あやつは息子達を取り込み､
わしをあざむいて
国をのっとろうとしたのだ･･･\
<!-- lit: [ARC] [groan] …Sigurd-dono, is it? …For what happened this time, forgive me… I was deceived by Sandima.
‖ That one {archaic, contempt} won over my sons, tricked me, and tried to take over the country… -->
**Sigurd:** {pause 16}バトゥ王､わかっています
むりをされると､お体にさわります
もうおやすみください{wait_press}
<!-- lit: [POL] King Batu, I understand. If you force yourself [HON], it will harm your body [HON]. Please rest [HON] now. -->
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
<!-- lit: [ARC] No, I am done for. However, before I die, this alone I must tell you.
‖ The wicked events beginning to happen in this world are all by the will of the dark cult.
‖ They {contempt} are destroying the order of the world and trying to hasten the resurrection of the dark god Loptous…
‖ For that purpose, Sandima incited us and had us march into Grannvale.
‖ They {contempt} are writhing throughout the world… Sigurd-dono… you must not be led astray.
‖ Please clear my bitter regret and protect [HON] the people of this country… …I-I leave it to you, Sigurd-dono… -->

{close_box}{unload_portrait}
**Sigurd:** あっ､バトゥ王{pause 48}･･･なんとあわれな
しか⅛し､暗黒教団とはいったい･･･
<!-- lit: Ah, King Batu… How pitiable. However, what on earth is the dark cult… -->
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
<!-- lit: Finn, this battle looks like it will drag on. I am putting you {direct} to trouble. I am sorry. -->
**Finn:** {pause 16}{font_0}なにを言われるのです
私はレンスターの騎士
主命とあれば､どこまでもお供します{wait_press}
<!-- lit: [POL] What are you saying [HON]? I am a knight of Leinster. If it is my lord's command, I will accompany you [HON] however far it takes. -->
**Quan:** {scroll_all}
{font_0}そうか､ありがとう
<!-- lit: I see; thank you. -->
**Finn:** {pause 16}{font_0}しか⅛し私はまだ見ならい騎士
あまりお役にはたてないのが残念です
<!-- lit: [POL] However, I am still an apprentice knight. It is regrettable that I cannot be of much service [HON]. -->
{wait_press}
**Quan:** {scroll_all}
{font_0}そうか
よし､よい機会だから
おまえに戦い方を教えてやる‖

フィン､槍をとれ！
<!-- lit: Is that so? All right, since it is a good opportunity, I will teach you {direct} how to fight.
‖ Finn, take up your lance! -->
**Finn:** {pause 16}{font_0}はい！　お願いします！！
<!-- lit: [POL] Yes! Please!! -->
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
<!-- lit: [POL] From here on, please leave it to us. -->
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
<!-- lit: Edain, you were safe! I am glad! -->
**Edain:** {pause 16}シグルド様！
たすけに来て下さったのですね
‖‖

ごめんなさい､シアルフィの方々まで
危険な目にあわせてしまって･･･
<!-- lit: [POL] Sigurd-sama! You came [HON] to save me!
‖ I am sorry, for putting even the people [HON] of Chalphy in danger… -->
‖

**Sigurd:** そんなことはいいんだ
みんなもきみが無事だと知れば
喜んでくれる‖

もう何も心配はいらない
きみは国に帰るといい
<!-- lit: Don't worry about that. Everyone too will be glad when they learn you {familiar} are safe.
‖ There is no need to worry about anything anymore. You {familiar} should return to your country. -->
**Edain:** {pause 16}いえ､私はここに残ります
戦争は多くの人達を傷つけます
‖‖

私は神に仕える者として
人々を助けたいのです
<!-- lit: [POL] No, I will remain here. War hurts many people.
‖ As one who serves god, I want to help people. -->
‖

**Sigurd:** エーディン･･･
きみは騎士になるのがいやで
シスターになったという‖

きみが多くの人達からしたわれるのは
その優しさにあるのだろうな
私も見ならわねばと思う\
<!-- lit: Edain… They say [SAY] you {familiar} did not want to become a knight, and became a Sister.
‖ The reason you {familiar} are adored by so many people must surely lie in that gentleness. I think I must follow your example [ARC] too. -->
**Edain:** {pause 16}いいえ､シグルド様
‖‖

私がシスターになったのは
失われた姉を取り戻すため､
ただ､それだけです･･･‖
<!-- lit: [POL] No, Sigurd-sama.
‖ The reason I became a Sister is to get back my lost elder sister — only that… -->

**Sigurd:** ブリギッドのことか･･･
幼い時に行方不明になったときいたけど
‖

エーディンは彼女のために
いのっているのか･･･
<!-- lit: You mean Brigid… I heard she went missing when she was young, but…
‖ Edain, it is for her that you are praying… -->
**Edain:** {pause 16}はい､何としても姉に再会して
この聖弓イチイバルを
わたさねばなりません！{wait_press}
<!-- lit: [POL] Yes; no matter what, I must reunite with my elder sister and hand over [ARC] this holy bow Yewfelle! -->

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
<!-- lit: [POL] My lady {hime-sama}, you were safe [HON]! Ah… thank goodness…!
‖ I have no excuse. If only I had more strength, such a thing would never have — -->
**Edain:** {pause 16}ミデェール､あなたこそ､
元気な顔を見て安心しました
‖‖

もういいのよ､
あなたのせいではないのですから
私のために､よく戦ってくれましたね‖

ミデェール､これか⅛らも､
シグルド様の力になってあげてね
<!-- lit: [POL] Midir, you {neutral} too — seeing your healthy face puts me at ease.
‖ [PLN] It is all right now. {feminine} [POL] Because it is not your {neutral} fault. You fought well for me, didn't you?
‖ [PLN] Midir, from now on too, lend your strength to Sigurd-sama, all right? {feminine} -->
‖

**Midir:** はい､もちろんです
‖

ユングヴィ城とエーディン様を
救っていただいたご恩を
私は決して忘れません！{wait_press}
<!-- lit: [POL] Yes, of course.
‖ The debt of kindness [HON] for having [HON] Yngvi Castle and Edain-sama saved, I will never forget! -->

### Talk Azel-Edain
<!-- trigger: Talk: Azel → Edain; from turn 2; if unmarried; not after Midir's talk -->
<!-- setting: EXT. FIELD — MAP -->

#### `AzelEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Edain
**Azel:** {font_0}ああっ､エーディン様！
ご無事だったのですね･･･
<!-- lit: [POL] Ah, Edain-sama! You were safe [HON]… -->
**Edain:** {pause 16}まあ､アゼル公子！
あなたまでユングヴィのために
戦って下さったのね{wait_press}
<!-- lit: Oh my, Young Lord Azel! Even you {neutral} fought [HON] for Yngvi! {feminine} -->
**Azel:** {scroll_all}
エーディン様が
敵に連れ去られたときいて
居ても立ってもいられず､‖

かけつけてしまいました
<!-- lit: [POL] Hearing that Edain-sama had been carried off by the enemy, unable to sit or stand {idiom: too restless to stay still},
‖ I rushed right over. -->
**Edain:** {pause 16}でも､あなたのおにいさまは
ヴェルトマーのアルヴィス卿でしょう
お許しがあったの？{wait_press}
<!-- lit: [POL] But your {neutral} elder brother {-sama} is Lord Arvis of Velthomer, isn't he? [PLN] Did you have his permission [HON]? {feminine} -->
**Azel:** {scroll_all}
いえ､兄には無断で･･･
きっと怒っているでしょう
<!-- lit: [POL] No, without telling my elder brother… He is surely angry. -->
**Edain:** {pause 16}なぜそんなムチャをしたの？
アゼルは戦争はきらいだった筈なのに･･･
<!-- lit: Why did you do something so reckless {emphatic}? Even though Azel {yobisute} was supposed to hate war… {feminine} -->
{wait_press}
**Azel:** {scroll_all}
それは･･･
<!-- lit: That is… -->
**Edain:** {pause 16}え？　･･･なあにアゼル？
<!-- lit: Eh? …What is it, Azel? {feminine} -->
{wait_press}
**Azel:** {scroll_all}
いえ･･･なんでもありません･･･
<!-- lit: [POL] No… it is nothing… -->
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
<!-- lit: Edain, are you all right? When I heard you had been carried off by the enemy, I was worried. {feminine} -->
**Edain:** {pause 16}エスリン､あなたまで戦ってくれたのね
ありがとう･･･ごめんなさいね
‖‖

お礼と言ってはなんですが､
この杖を差し上げます
‖

私よりあなたの方が
役にたつはずですから
<!-- lit: Ethlyn, even you {neutral} fought for me. Thank you… I am sorry. {feminine}
‖ [POL] It is hardly much of a thank-you, but I present [HON] this staff to you.
‖ Because rather than me, you {neutral} should have more use for it. -->
‖

**Ethlyn:** これは､リターンの杖！？
ありがとう､エーディン
これでみんなを助けられます{wait_press}
<!-- lit: This is a Return staff?! Thank you, Edain. [POL] With this, I can save everyone. -->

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
<!-- lit: So you {familiar} are Princess Ayra of Isaach. I heard about you from Sigurd. I am Quan of Leinster. -->
**Ayra:** {pause 16}{font_0}･･･よろしくたのむ
<!-- lit: …I ask your good favor. -->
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
<!-- lit: There is one thing I want to ask you {familiar}. Why did Isaach march into the town of Dahna?
‖ You must have known that if you laid a hand on that town, you would draw Grannvale's retaliation.
‖ That someone [HON] of King Mananan's stature would do [HON] something so reckless, I cannot believe… -->
**Ayra:** {pause 16}{font_0}キュアンどのは
わが父上をご存じなのか！？
<!-- lit: Quan-dono, do you know [HON] my Father {-ue}?! -->
{wait_press}
**Quan:** {scroll_all}
{font_0}いや､私自身は知らないが
わが父がマナナン王を知っていて
立派な方だときかされていた‖

マリクル王子､つまりあなたの兄上も
とても優れた若者だと
父は何度も言っていた\
<!-- lit: No, I myself do not know him, but my father knew King Mananan and used to tell me he was a splendid person [HON].
‖ Prince Mallicur — that is, your {neutral} elder brother {-ue} — too, my father said many times was a very outstanding young man. -->
**Ayra:** {pause 16}{font_0}そうか･･･うれしいことだな
‖‖

確かに父も兄も立派な武人だ
無抵抗の街をおそうことなど
ぜったいに許さない‖

ダーナの一件は
リボーの族長が勝手にやったことだ･･･
<!-- lit: I see… That is a glad thing to hear.
‖ Indeed, both my father and my elder brother are splendid men of war. They would never allow anything like attacking a defenseless town.
‖ The Dahna incident was something the chieftain of Ribaut did on his own… -->
‖

**Quan:** {font_0}なに！？　ではなぜ
グランベルに弁明をしないのだ？
‖

マナナン王が真相を話されれば
クルト様はわかって下さるはずだ
<!-- lit: What?! Then why not explain yourselves to Grannvale?
‖ If King Mananan spoke [HON] the truth, Kurth-sama would surely understand [HON]. -->
**Ayra:** {pause 16}父上もそうかんがえられた･･･
‖‖

事実を知った父上はリボーの族長を殺し､
その首をもって
グランベルの陣地へわびに行ったのだ‖

だが･･･
<!-- lit: Father {-ue} thought [HON] so too…
‖ Upon learning the truth, Father {-ue} killed the chieftain of Ribaut and, bearing his head, went to Grannvale's camp to apologize.
‖ However… -->
‖

**Quan:** {font_0}だが･･･？
<!-- lit: However…? -->
**Ayra:** {pause 16}父上は､
それきり帰っては来られなかった
‖‖

イザークの民は
父上が殺された事を知って逆上し､
‖

マリクル兄様も
グランベルとの全面戦争を決意された
<!-- lit: Father {-ue} never returned [HON] after that.
‖ The people of Isaach flew into a rage upon learning that Father {-ue} had been killed,
‖ and elder brother {-sama} Mallicur too resolved [HON] upon all-out war with Grannvale. -->
‖

**Quan:** {font_0}クルト王子が
平和の求めを拒絶するとは
とてもかんがえられない‖

この話をシグルドは知っているのか？
<!-- lit: That Prince Kurth would reject a plea for peace is utterly unthinkable.
‖ Does Sigurd know this story? -->
**Ayra:** {pause 16}{font_0}いや､シグルドどのには言わないでくれ
公子にはこれ以上の負担をかけたくない
それに兄上はもう･･･{wait_press}
<!-- lit: No, do not tell Sigurd-dono. I do not want to place any further burden on the duke's son. Besides, elder brother {-ue} is already… -->
**Quan:** {scroll_all}
{font_0}マリクル王子は
死を覚悟されていたのか･･･
<!-- lit: Prince Mallicur was prepared [HON] for death… -->
**Ayra:** {pause 16}兄上はシャナンさえ生きていれば
イザークは再びよみがえると
おっしゃられた‖‖

私の役目は､シャナンの成長を
見とどける事なのだと･･･
<!-- lit: Elder brother {-ue} said [HON] that as long as Shannan lives, Isaach will rise again.
‖ That my role is to see Shannan's growth through to the end… -->
‖

**Quan:** {font_0}そうか･･･アイラ王女､
いずれ真相もわかるだろう
それまでは､がまんしてほしい‖

私もできるだけ力になろう
<!-- lit: I see… Princess Ayra, eventually the truth will come to light too. Until then, I want you to endure.
‖ I too shall help as much as I can. -->
**Ayra:** {pause 16}{font_0}キュアンどの､感謝する
<!-- lit: Quan-dono, I am grateful. -->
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
<!-- lit: [CAS] Hey, Edain-san! I'll give you something good. Look, I got my hands on a staff like this!
‖ There's no point in me {boyish} holding onto it, after all. -->
**Edain:** {pause 16}まあ､デュー､これはワープの杖よ
どこで手にいれたの？
<!-- lit: Oh my, Dew, this is a Warp staff! Where did you get it? {feminine} -->
{wait_press}
**Dew:** {scroll_all}
えっ･･･えーとね･･･
そこらへんで､ひろったんだよ！
‖

きっと､エーディンさんのために
神様が落としておいてくれたんだ
<!-- lit: [CAS] Eh… u-um… I picked it up somewhere around here!
‖ Surely god dropped it and left it there for Edain-san! -->
**Edain:** {pause 16}まあ､デューったら･･･
でもこれで､皆さんの戦いも楽になるわ
ありがとう､大事に使うわね{wait_press}
<!-- lit: Oh my, really, Dew… Still, with this, everyone's [HON] fighting will become easier too. Thank you; I will use it with care. {feminine} -->

## Events

### Lex and the Lake
<!-- trigger: Reaches: peninsula tile with Lex; if he has an Iron Axe -->
<!-- setting: EXT. LAKESHORE — MAP -->

#### `LexBraveAxe`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Lex
{pause 30}{play_song $8F}{pause 60}{font_0}しまった！
鉄の斧をおとしてしまった！！
<!-- lit: Damn! I dropped my Iron Axe!! -->
‖

{pause 80}{play_song $90}{pause 60}\
@left Rahna
<!-- direction: After the music changes, Rahna's portrait loads on the left. -->
<!-- speaker: Lake Spirit -->
あなたが落としたのは
この金の斧ですか？
それとも､この銀の斧ですか？\
<!-- lit: [POL] Was what you {neutral} dropped this Golden Axe? Or was it this Silver Axe? -->
**Lex:** {pause 16}いや､俺が落としたのは
そんな立派な斧じゃない
ただの鉄の斧だ{wait_press}
<!-- lit: No, what I dropped wasn't such a fine axe. It's just an ordinary Iron Axe. -->
**Rahna:** {scroll_all}
<!-- speaker: Lake Spirit -->
あなたは正直な方ですね
ごほうびとして
この勇者の斧を､差し上げましょう‖

では､レックスどの
ごき⅛げんよう･･･
<!-- lit: [POL] You {neutral} are an honest person [HON]. As a reward, I shall present [HON] this Hero's Axe to you.
‖ Now then, Lex-dono, farewell [HON]… -->
**Lex:** {pause 16}！？･･････
<!-- lit: ?! … -->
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
<!-- lit: [POL] Cimbaeth-sama, the lord [HON] of Genoa, is a dreadful person [HON].
‖ This village too was attacked many times and suffered terribly.
‖ Back when King Batu ruled [HON] directly, it was peaceful and easy to live in…
‖ That is why all the villagers are glad that you {neutral} all have come. -->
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
<!-- lit: [POL] The king [HON] of this country was a gentle person [HON], and never the sort of person [HON] to start a war on his own.
‖ That things turned out like this is all the fault of that sorcerer called Sandima.
‖ Ever since that man arrived, this country has only grown harder and harder to live in,
‖ and the princes too, except for the youngest son Jamke-sama, all do whatever Sandima says.
‖ Please, I beg you: please save [HON] this country! -->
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
<!-- lit: [ARC] To the north of this village, there is a deep forest called the Spirit Wood.
‖ Long ago, I lived in a hidden village inside that forest.
‖ That village is a place where, though of the clan of the dark god Loptyr,
‖ the descendants of Saint Maera — who sided with humans and was banished — are said to have hidden and lived [SAY].
‖ Back when I was there, a beautiful girl named Sigyn, as the only one of the god Loptyr's blood,
‖ lived protected by the villagers.
‖ However, Sigyn grew tired of the boring life in the forest, broke the law, and left the village.
‖ Some years later, she returned to the village. Sigyn was with child.
‖ And after giving birth to a single baby girl, she died just like that.
‖ I heard that child {=Deirdre} was taken in by the village's fortune-telling old woman, but I wonder how she's doing now…
‖ If she's still alive, I think she'd be around seventeen or eighteen… -->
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
<!-- lit: [RUD] Turning your swords on yours truly… what fools {contempt}! I'll split your skulls open {emphatic}! -->

### Battle Ayra
<!-- trigger: Combat: Ayra vs anyone -->

#### `AyraBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ayra
{font_0}シャナンのためだ
死んでもらうぞ
わが流星剣､受けてみよ！{wait_press}
<!-- lit: It is for Shannan's sake. I will have you die. Try receiving [ARC] my Shooting Star Sword! -->

### Battle Munnir
<!-- trigger: Combat: Munnir vs anyone; Midir or Azel vs Munnir -->

#### `MidirMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Midir
**Munnir:** {font_0}なに！　おまえはあのときの弓騎士！？
ちっ､しくじったぜ
生きていやがったか！\
<!-- lit: [RUD] What! You {direct} are the bow knight from back then?! [annoyed] I botched it! So you were still alive, damn you?! -->
**Midir:** {pause 16}{font_0}ガンドルフ､覚悟しろ！
貴様だけは許さない！！
<!-- lit: Munnir, prepare yourself! You {contempt} alone I will not forgive!! -->
{wait_press}

#### `AzelMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Azel
**Munnir:** {font_0}なんだおまえは？
ガキがいっちょまえに
気取るんじゃねえぜ！\
<!-- lit: [CAS] What are you {direct}? A kid {rough} shouldn't go putting on airs like a grown-up! -->
**Azel:** {pause 16}{font_0}おまえがガンドルフか
エーディンをよくも･･･
<!-- lit: So you {direct} are Munnir. How dare you do that to Edain… -->
{wait_press}

#### `MunnirBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Munnir
{font_0}ちくしょう､
女には逃げられるし
城は攻められるし‖

俺は何て不幸なんだ！
<!-- lit: [RUD] Damn it, the woman gets away from me, and the castle gets attacked —
‖ [PLN] how unlucky am I?! -->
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
<!-- lit: [RUD] Damn you, Eldigan! Always putting on [ARC] that goody-two-shoes face!
‖ Right now, this years-long grudge, I shall settle [ARC]! -->
{wait_press}

### Battle Jamke
<!-- trigger: Combat: Jamke vs anyone -->

#### `JamkeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jamke
{font_0}お前達を殺したくない
早くこの国から立ち去れ！
<!-- lit: I do not want to kill you {direct} all. Leave this country quickly! -->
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
<!-- lit: What? You {direct} are a shaman?
‖ Could it be that you {direct} are Deirdre… the cursed girl…? -->

#### `JamkeSandimaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Sandima
@right Jamke
**Sandima:** {font_0}くくく､
ジャムカよ､もはや手おくれだ
きさまのオヤジは死んだぞ\
<!-- lit: [sinister] Jamke, it is already too late. Your {contempt} old man is dead. -->
**Jamke:** {pause 16}{font_0}な､なんだと！？
サンディマ！　きさま･･･
<!-- lit: Wh-what did you say?! Sandima! You {contempt}… -->
{wait_press}

#### `SandimaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Sandima
{font_0}ククク･･･
わが暗黒魔法の恐ろしさ
とくと思い知れ{wait_press}
<!-- lit: [sinister] …The dreadfulness of my dark magic — learn it well [ARC]! -->

## Deaths
<!-- trigger: Defeated -->

### Death Cimbaeth
<!-- trigger: Defeated: Cimbaeth -->

#### `DeathQuote/Gen1EnemyNPC/Cimbaeth`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Cimbaeth
{font_0}ううっ､いてえよぉ･･･
<!-- lit: [CAS] [groan] It hurts… -->
{pause 200}\

### Death Ayra
<!-- trigger: Defeated: Ayra -->

#### `DeathQuote/Gen1EnemyNPC/Ayra`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ayra
{font_0}シャナン･･･ごめんね
<!-- lit: Shannan… I'm sorry. {feminine} -->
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
<!-- lit: [annoyed] …Retreat! For today, I'll let you off with this much! -->

### Death Jamke
<!-- trigger: Defeated: Jamke -->

#### `DeathQuote/Gen1EnemyNPC/Jamke`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jamke
父上･･･
<!-- lit: Father {-ue}… -->
{wait_press}

### Death Sandima
<!-- trigger: Defeated: Sandima -->

#### `DeathQuote/Gen1EnemyNPC/Sandima`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Sandima
{font_0}マンフロイ大司教･･･どうか
･･･お許しあれ･･･
<!-- lit: Archbishop Manfroy… please… grant forgiveness [HON] [ARC]… -->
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
<!-- lit: Ah, it's Jamke! I am sorry!! {feminine} -->
{wait_press}

#### `UnusedJamkeEdainBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jamke
{font_0}だめだエーディン､
おれのそばに来るな！
<!-- lit: No, Edain, do not come near me! -->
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
<!-- lit: [POL] Sigurd-sama, there was a report that someone [HON] who appears to be King Batu had collapsed in the palace.
‖ His injuries [HON] are severe, and there is no longer any way to treat him [SAY]. -->
{wait_press}{clear}

@swap left Batu1
**Sigurd:** バトゥ王･･･いったいどうされたのです！
どうかお気を確かに
<!-- lit: [POL] King Batu… what on earth happened [HON]?! Please hold on [HON]! -->
‖

**Batu1:** うう･･･シグルド殿か
･･･このたびの事､すまぬ･･･
わしはサンディマにだまされていた‖

あやつは息子達を取り込み､
わしをあざむいて
国をのっとろうとしたのだ･･･\
<!-- lit: [ARC] [groan] …Sigurd-dono, is it? …For what happened this time, forgive me… I was deceived by Sandima.
‖ That one {archaic, contempt} won over my sons, tricked me, and tried to take over the country… -->
**Sigurd:** {pause 16}バトゥ王､わかっています
むりをされると､お体にさわります
もうおやすみください{wait_press}
<!-- lit: [POL] King Batu, I understand. If you force yourself [HON], it will harm your body [HON]. Please rest [HON] now. -->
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
<!-- lit: [ARC] No, I am done for. However, before I die, this alone I must tell you.
‖ The wicked events beginning to happen in this world are all by the will of the dark cult.
‖ They {contempt} are destroying the order of the world and trying to hasten the resurrection of the dark god Loptous…
‖ For that purpose, Sandima incited us and had us march into Grannvale.
‖ They {contempt} are writhing throughout the world… Sigurd-dono… you must not be led astray.
‖ Please clear my bitter regret and protect [HON] the people… …I-I leave it to you, Sigurd-dono… -->
‖

{close_box}{unload_portrait}
**Sigurd:** あっ､バトゥ王{pause 48}･･･なんとむごい
しか⅛し､暗黒教団とはいったい･･･
<!-- lit: Ah, King Batu… How cruel. However, what on earth is the dark cult… -->
{wait_press}

#### `WorldMapUnused`
<!-- box: world-map (240px, 2 rows) -->

{wm_fade_in_portrait WM_PortraitSlot1, [96, 16]}{pause 4}{wm_move_portrait WM_PortraitSlot1, [88, 16]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [87, 16]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [85, 15]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [81, 14]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [76, 13]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [68, 11]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [60, 9]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [52, 7]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [44, 5]}{pause 2}{wm_move_portrait WM_PortraitSlot1, [39, 4]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [35, 3]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [33, 2]}{pause 1}{wm_move_portrait WM_PortraitSlot1, [32, 2]}{pause 4}\
{no_eof}
