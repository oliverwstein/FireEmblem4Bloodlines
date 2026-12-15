# Chapter 3

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans northwest over Augustria. A marker travels from Augusta to Madino during the first script, and back from Madino to Augusta during the fourth. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Chagall's portrait fades in on the second line. -->
{font_0}アグスティを失ったシャガール王は､
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [120, 12]}北のマディノ城に宮廷をうつした｡‖

エルトシャンとの約束どおり
シグルドはこれを追撃しなかった｡‖
<!-- lit: Chagall, the king who had lost Augusta, moved his court to Madino Castle in the north. In keeping with the promise with Eldigan, Sigurd did not pursue him. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: The marker clears; Chagall's portrait fades out and Sigurd's fades in. -->
{font_0}アグスティ城で兵を休めながら､
エルトシャンとの約束を果たすため‖

シグルドはアグスティ返還の交渉を
ねばり強く続けた｡‖
<!-- lit: While resting his troops in Augusta Castle, to keep the promise with Eldigan, Sigurd kept stubbornly negotiating the return of Augusta. -->

しか⅛し､バーハラからの回答はいつも
そのままアグスティにとどまり､‖

住民を統治せよというものだった｡
<!-- lit: But the answer from Belhalla was always that he should stay in Augusta as he was and govern its residents. -->
‖

<!-- direction: Sigurd's portrait fades out. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

半年がすぎる間に
グランベルから派遣された役人たちが､‖

アグストリアの国土を
わがもの顔にのし歩くようになった｡‖
<!-- lit: In the space of half a year, the officials sent out from Grannvale came to strut about Augustria's land as though it were their own. -->

アグストリアの民の不満は､
少しずつふくれあがっていった｡‖

やがて､シグルドが恐れていた
あらたな戦いが始まった｡‖
<!-- lit: The discontent of Augustria's people swelled little by little. Before long, the new war that Sigurd had feared began. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Chagall's portrait fades in and a marker runs back from Madino to Augusta on the second line; Sigurd's portrait fades in on the last box. -->
{font_0}マディノで兵をととのえたシャガールが
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [122, 4]}{pause 12}{wmm [204, 108], WMM_Slot0, WMM_MadinoToAgusti}王都アグスティを取り戻そうと､‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [150, 96]}{pause 4}{font_0}シグルドに戦いを挑んできたのだ｡
<!-- lit: Chagall, having mustered his troops at Madino, had come to challenge Sigurd to battle, in order to take back the royal capital Augusta. -->
‖

<!-- direction: Chagall's portrait fades out and the marker clears; the camera pans north, toward Orgahil, and Sigurd's portrait slides up and to the right. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Dobar's portrait fades in as the first box ends and fades out after it. -->
{wm_move_portrait WM_PortraitSlot2, [150, 96]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [152, 94]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [154, 92]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [156, 91]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [158, 90]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [161, 89]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [164, 88]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [167, 87]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [169, 86]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [172, 85]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [174, 84]}{pause 4}{font_0}マディノの北では､
悪名高いオーガヒルの海賊が{wm_load_portrait WM_PortraitSlot3, PortraitDobar}{wm_fade_in_portrait WM_PortraitSlot3, [108, 8]}‖

戦に乗じて､動きはじめている｡
<!-- lit: In the north of Madino, the notorious pirates of Orgahil, taking advantage of the war, have begun to move. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{scroll}

{font_0}バーハラからの命令は､
アグスティ城を死守せよと告げていた｡‖

出陣するシグルドの心は重かった｡
<!-- lit: Belhalla's orders told him to hold Augusta Castle to the death. Sigurd's heart was heavy as he rode out. -->
‖

<!-- direction: Eldigan's portrait fades in after the first box. -->
マディノの南西､シルベール城には
エルトシャンの軍がひかえている｡{wm_load_portrait WM_PortraitSlot1, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot1, [64, 48]}‖

{font_0}この戦いは､
友を裏切るものになるかもしれない｡‖

シグルドはこの時
アグストリアの北の果てで､‖

歴史をも変える戦いに臨もうとしていた｡
<!-- lit: At Sylvale Castle, southwest of Madino, Eldigan's army stands ready. This battle may become one that betrays a friend. At this moment Sigurd, at the northern edge of Augustria, was about to meet a battle that would change history itself. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

## The Opening: Madino, Sylvale, Orgahil, Augusta
<!-- act: Madino -->
<!-- trigger: Chapter start -->

### Madino: Chagall and Jacobi
<!-- setting: INT. MADINO CASTLE — HALL -->
<!-- direction: Fade in on Madino. -->

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
軍の配備は終わったか
ヤツらに気付かれてはいないだろうな
よし､ならば手はず通りに進撃せよ‖

アグスティを取り戻す
最後のチャンスだぞ
<!-- lit: Is the deployment of the troops finished? They haven't noticed us, I trust? Good. Then advance as arranged. We'll take back Augusta. This is our last chance! -->
‖

<!-- speaker: Chagall -->
ヤツら､わしの国に
のうのうといすわりおって
‖

･･･今にみておれよ
吠え面をかかせてやるからな
‖

ジャコバン！
剣士ジャコバンはいるか！！
<!-- lit: Those fellows, squatting without a care in my country… Just you wait. I'll make you wear a howling face! Jacobi! Is the swordsman Jacobi here?! -->
‖

{left}
@left Jacobi
<!-- direction: Jacobi's portrait appears on the left. -->
俺に用か･･･
<!-- lit: You want me…? -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}その腕､見せてもらう時がきた
この城を守ってくれ
<!-- lit: The time has come to see that skill of yours. Defend this castle. -->
{wait_press}
**Jacobi:** {scroll_all}
承知した･･･つまらぬ仕事だが金の為だ
このいかずちの剣の恐ろしさ
･･･たっぷりとみせてやろう\
<!-- lit: Understood… It's dull work, but it's for the money. I'll show you in full the terror of this Bolt Sword. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}それは心強い､頼ん⅛だぞジャコバン
‖‖

{left}{close_box}{unload_portrait}
**ChagallCh03:** {pause 16}あとはシルベールにいるエルトシャンか
･･･奴め､どう動くか･･･{wait_press}
<!-- lit: That is reassuring. I am counting on you, Jacobi. That leaves Eldigan at Sylvale… that fellow, what will he do… -->

### Sylvale: Eldigan Hears
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Soldier2
@right EldiganCh01
**Soldier2:** {font_0}エルトシャン様､大変です
マディノ城が兵をあげました！
<!-- lit: Lord Eldigan, it's terrible! Madino Castle has raised troops! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}なに､シャガール陛下が！？
くそっ･･･なんと早まったことを！
王都に帰れる日も近いというのに･･･‖‖

くっ･･･俺は､
シグルドとは戦うわけにはいかぬ
いったいどうすれば･･･{wait_press}
<!-- lit: What, His Majesty Chagall?! Damn… what a rash thing to do! And the day we can go back to the royal capital is near… Ugh… I… cannot fight Sigurd. What on earth am I to do… -->

### Orgahil: Dobar and Brigid
<!-- setting: INT. ORGAHIL CASTLE — HALL -->

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Brigid
<!-- speaker: Duvall -->
**Dobar:** {font_0}おか⅛しら､
南の方で戦が始まるようですぜ
こりゃあ､おもしろくなってきた‖

このスキに､
俺達は村をいただきましょう
‖

今までは､アグストリアの軍隊がいて
手も足も出せなかったが､
今なら､ちょろいもんですよ\
<!-- lit: Boss, it seems a war is starting in the south. Now this is getting interesting. While they're at it, let's take the villages! Till now, Augustria's army was there and we couldn't lift a hand or a foot, but now it's a cinch. -->
**Brigid:** {pause 16}お黙り､ドバール！
こそ泥のまねなんか⅛したら､
あたしが承知しないよ！‖‖

あたしは､そんなケチな仕事は
しない信条なんだ
‖

義賊でならした､
オーガヒルの海賊の名が泣くよ！
<!-- lit: Be quiet, Dobar! If you play at petty thieving, I won't stand for it! I have a creed against doing cheap work like that. You'll make the name of the honourable thieves of Orgahil weep! -->
{wait_press}

### Orgahil: Dobar and Pisear
<!-- setting: EXT. ORGAHIL — GATE -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Pisear
<!-- speaker: Duvall -->
**Dobar:** {font_0}ちくしょう､せっかくのお宝を､
指をくわえて見てろってのか！
{pause 8}おか⅛しらはあまいぜ！\
<!-- lit: Damn it! You're telling me to stand by and suck my finger while the treasure goes to waste?! The boss is soft! -->
**Pisear:** {pause 16}まあ､落ちつけ､ドバール
俺にかんがえがある
‖‖

あの女はな､死んだおか⅛しらの
ホントの娘じゃねぇんだ
‖

ガキのころにひろわれて､
この島でおか⅛しらに育てられたんだよ
<!-- lit: Now, calm down, Dobar. I've got an idea. That woman isn't the dead boss's real daughter. She was picked up as a brat, and raised by the boss on this island. -->
‖

ヤツはそれも知らずに
後を継いだつもりでいるが
なに､気にするこたぁない‖

俺達だけで､お宝をいただこうぜ
<!-- lit: She doesn't know even that, and thinks she's taken over after him. But never mind her. We'll take the treasure for ourselves. -->
{wait_press}

### Augusta: Sigurd Leaves Deirdre
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様！　大変です！！
シャガール王の軍が
この城を包囲しています\
<!-- lit: Lord Sigurd! It's terrible!! King Chagall's army is surrounding this castle. -->
**Sigurd:** {pause 16}なに！　ばかな･･･
もうすぐ我々も国に帰るというのに
なぜ戦う必要があるのだ‖‖

エルトシャンはいったい･･･
<!-- lit: What! Impossible… We're about to go home to our country, and yet why must we fight? Eldigan, what on earth… -->
‖

<!-- speaker: Oifey -->
**YoungOifey:** そのうえ､混乱に乗じて
オーガヒルの海賊まで動き出しました
<!-- lit: What's more, taking advantage of the confusion, the pirates of Orgahil have started moving too. -->
**Sigurd:** {pause 16}そうか･･･やむをえない
出陣しよう
<!-- lit: I see… It can't be helped. We sortie. -->
{wait_press}{left}{scroll_all}

@swap left Deirdre
<!-- direction: Deirdre's portrait loads on the left. -->
あなた･･･また戦いなのですか
<!-- lit: Dear… is it war again? -->
**Sigurd:** {pause 16}うむ､ディアドラ
すまないが､今度ばか⅛りは
きみをつれて行けない‖‖

生まれたばか⅛りのセリスを
おいてはいけないからね
<!-- lit: Yes, Deirdre. I'm sorry, but this time I can't take you with me. We can't leave Seliph, just born, behind. -->
‖

**Deirdre:** はい･･･
<!-- lit: Yes… -->
**Sigurd:** {pause 16}そんな不安そうな顔をするな
ぼくはすぐに戻る､約束するよ
‖‖

そうだ､シャナン､おまえに頼む
ディアドラとセリスを守ってやってくれ
<!-- lit: Don't look so worried. I'll be back soon, I promise. Oh yes, Shannan, I'm counting on you. Protect Deirdre and Seliph for me. -->
‖

@swap left YoungShannan
<!-- direction: Shannan's portrait replaces Deirdre's on the left. -->
<!-- speaker: Shannan -->
うん！　大丈夫だよ
ぼくがディアドラを守ってあげるから
シグルドは安心して行っていいよ\
<!-- lit: Yeah! It'll be fine! I'll protect Deirdre, so Sigurd, go and don't worry. -->
**Sigurd:** {pause 16}はは､シャナンはいつも元気がいいな
<!-- lit: Ha ha, you're always full of spirit, Shannan. -->
‖‖

@swap left Deirdre
<!-- direction: Deirdre's portrait replaces Shannan's on the left. -->
**Sigurd:** ディアドラ､これでおまえも
少しは気がまぎれるだろう‖

心配するな
これが永久の別れじゃないだろう
<!-- lit: Deirdre, this should take your mind off things a little. Don't worry. It's not as if this were a parting for ever. -->
‖

**Deirdre:** シグルド様･･････
<!-- lit: Lord Sigurd…… -->
{wait_press}

## Dew at the Bragi Tower
<!-- trigger: Reaches: the Bragi Tower -->
<!-- setting: EXT. BRAGI TOWER — MAP -->
<!-- direction: The camera scrolls to Dew. plays as map dialogue with Dew's portrait on the right. -->

### Dew Looks Around
#### `DewBragiTower1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Dew
<!-- direction: Dew on the right. -->
{font_0}おっ！　これがブラギの塔か
ヘヘっ､盗賊魂がうずいてきたぞ
何か､いいものないかなぁー･･･{wait_press}
<!-- lit: Oh! So this is the Bragi Tower! Heh heh, my thief's soul is starting to itch. I wonder if there's anything good in here… -->

### The Voice
#### `DewBragiTower2`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Dew's box opens on the left, with no portrait. -->
<!-- speaker: Dew -->
{left}{open_box}{font_0}んー､なんにもないなぁ
あっちはどうかな･･･
‖

･･･だめだなぁ､何もない･･･
<!-- lit: Hmm, there's nothing at all. How about over there… No good, there's nothing… -->
<!-- direction: A then a second box opens on the right, with no portrait. -->
<!-- speaker: Voice -->
{right}{pause 16}{open_box}･･･お前はだれだ･･･
<!-- lit: …Who are you… -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
え･･･！？
<!-- lit: Eh…?! -->
<!-- speaker: Voice -->
{right}{pause 16}･･･ブラギの塔に何用だ･･･
<!-- lit: …What business have you at the Bragi Tower… -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
きこえないフリしよ･･･
<!-- lit: I'll pretend I can't hear… -->
<!-- speaker: Voice -->
{right}{pause 16}･･･聖地を侵す者は許さない
去れ･･･！
<!-- lit: …Those who violate this holy ground are not forgiven. Begone…! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
ひぇー！！　お許しくださーい！
<!-- lit: Eeek!! Please forgive me! -->
{wait_press}

### The Sword
#### `DewBragiTower3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Dew
<!-- direction: Dew on the right again. -->
{font_0}はぁ､びっくりしたー
･･･あれ？
こんなところに剣が落ちてる‖

うーん､キョロキョロ･･･
･･･もらっとこ
{wait_press}
<!-- lit: Whew, that startled me… Huh? There's a sword lying here. Hmm, look around… I'll help myself. -->

## Madino Taken: Claude, Deirdre and Manfroy
<!-- trigger: Seize: Madino -->

### Seize Madino: Chagall Is Not in the Castle
<!-- setting: INT. MADINO CASTLE — HALL -->

#### `MadinoSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
シャガール王のお姿が見当たりません
<!-- lit: Lord Sigurd, King Chagall's figure is nowhere to be seen. -->
**Sigurd:** {pause 12}そうか･･･{pause 8}おそらく､
シルベールへ逃げたのだろう
あの城には､エルトシャンがいる‖‖

彼のクロスナイツが
アグストリア最後の戦力だ
‖

このまま､
剣をおさめてくれればいいのだがな･･･
<!-- lit: I see… Most likely he fled to Sylvale. Eldigan is in that castle. His Cross Knights are Augustria's last force. If only he would sheathe his sword and leave it there… -->
{wait_press}

### Seize Madino: Claude Arrives
<!-- setting: INT. MADINO CASTLE — HALL -->
<!-- direction: They arrive near (the castle is). -->

#### `MadinoSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
エッダのクロード神父がおこしです
<!-- lit: Lord Sigurd, Father Claude of Edda has come. -->
**Sigurd:** {pause 16}なに！？　クロード様が･･･
すぐにお通ししてくれ
<!-- lit: What?! Lord Claude…! Show him in at once. -->
{wait_press}{left}{scroll_all}

@swap left Claude
シグルド公子､久しぶりですね
あなたにお話があってまいりました
実は国で大変な事がおこったのです\
<!-- lit: Prince Sigurd, it has been a long time. I have come because I have something to tell you. In fact, something terrible has happened at home. -->
**Sigurd:** {pause 16}これはクロード様､
いったい何があったというのです？
<!-- lit: Lord Claude, what has happened? -->
{wait_press}{play_sfx2b $E0}{pause 30}{play_song $69}\
**Claude:** {scroll_all}
クルト王子が遠征の帰路､
何者かによって殺害されました
<!-- lit: Prince Kurth was murdered on his way home from the expedition, by someone. -->
**Sigurd:** {pause 16}えっ！？　まさか･･･
いったい誰がクルト様を！
<!-- lit: What?! Surely not… who on earth would do that to Lord Kurth! -->
{wait_press}
**Claude:** {scroll_all}
クルト様のお側には
いつもバイロン卿がおられた･･･
‖

だが､王子が殺害された日から
姿が見えないのです
言いにくいことですが･･･‖

王子殺害のうたがいはバイロン卿
･･･つまり､
あなたのお父上にかかっています･･･\
<!-- lit: Lord Byron was always at Lord Kurth's side… but he has not been seen since the day the prince was killed. It is hard to say, but suspicion of the prince's murder falls on Lord Byron… that is, on your father… -->
**Sigurd:** {pause 16}なっ､なんですって！？　そんなバカな！
<!-- lit: Wh-what are you saying?! That's absurd! -->
{wait_press}
**Claude:** {scroll_all}
国ではよからぬうわさが
いろいろと立っています
‖

なかには､
あなたとバイロン卿が意を通じて
王子を殺したというような事も･･･‖

陛下も心痛のあまり
倒れてしまわれました
<!-- lit: Ill rumours of all kinds are going about at home. Among them, even that you and Lord Byron were in league and killed the prince. His Majesty, too, from grief, has collapsed. -->
**Sigurd:** {pause 16}父は王子に最も信頼されておりました
その父が王子を亡き者にして
いったいなんの得があるのでしょう‖‖

うたがうべきは反王子派と言われている
レプトール､ランゴバルトの
両公爵ではないのですか‖
<!-- lit: My father was the one the prince trusted most. What could he possibly gain by killing the prince? Isn't the ones to suspect the two dukes Reptor and Lombard, who are said to be the anti-prince faction? -->

**Claude:** 私もそう思います
しか⅛し証拠がないのです
‖

今や宮廷はレプトール派によって
占められております
<!-- lit: I think so too. But there is no proof. By now the court is occupied by Reptor's faction. -->
**Sigurd:** {pause 16}陛下の側近であるアルヴィス卿の
おかんがえはどうなのです
<!-- lit: And what does Lord Arvis, the king's close aide, think? -->
{wait_press}
**Claude:** {scroll_all}
あの方のおかんがえは良くわか⅛りません
あなたに敵意はないと思いますが
しか⅛し味方かどうかは･･･\
<!-- lit: I can't tell what he thinks. I believe he bears you no ill will, but whether he is an ally is… -->
**Sigurd:** {pause 16}そうですか･･･私も父が心配です
‖‖

今すぐにでも国に戻りたいのですが
陛下から､この地を守るように
言われている為､それもかないません‖

クロード様､
私はどうすればよいのでしょう
<!-- lit: I see… I am worried about my father too. I would like to return home at once, but I can't, since His Majesty has told me to guard this land. Lord Claude, what should I do? -->
‖

**Claude:** 私はこれから､北西の島にある
ブラギの塔に行くつもりです
‖

あの聖なる塔で､
ブラギの末裔たる私がいのれば
すべての真実が明らかになります‖

私は陛下に
すべてをお話しするつもりです
シグルド公子､どうかご安心下さい{right}{pause 12}\
<!-- lit: I am now going to the Tower of Bragi on the isle to the northwest. In that holy tower, if I, Bragi's descendant, pray, all the truth will be made clear. I intend to tell His Majesty everything. Prince Sigurd, please be at ease. -->
@swap right Tailtiu
<!-- direction: After Claude's last line, then Tailtiu's portrait loads on the right. -->
クロードさまぁ､
ごちゃごちゃ言ってないで早くいこうよ
あたし､たいくつしちゃった{wait_press}{left}{scroll_all}
<!-- lit: Lord Cla-aud, stop fussing and let's go quickly. I've gotten bored. -->

@swap left Sigurd
<!-- direction: Sigurd loads on the left. -->
あれ？　きみはフリージ家のティルテュ
どうしてクロード神父と？
<!-- lit: Huh? You're Tailtiu of the Freege house. Why are you with Father Claude? -->
**Tailtiu:** {pause 16}だって神父様一人じゃ､心配でしょ？
あたしが守ってあげるの
<!-- lit: Because Father couldn't manage alone, could he? I'll protect him. -->
{wait_press}
**Sigurd:** {scroll_all}
でもきみはレプトール公爵の娘なのに･･･
<!-- lit: But you're Duke Reptor's daughter… -->
**Tailtiu:** {pause 16}あたし､むずか⅛しいことはわかんない
でも､神父様は大好き！
<!-- lit: I don't understand difficult things. But I love Father! -->
‖‖

@swap right Claude
<!-- direction: Claude loads on the right. -->
どうも･･･この子には困ります
･･･いずれにしても真実が分か⅛り次第､
あなたの軍に合流します‖

一緒に国にかえりましょう
<!-- lit: Really… this child is a trial. In any case, as soon as the truth is known I will join your army. Let us go home together. -->
‖

**Sigurd:** わか⅛りました､クロード様
どうかよろしくおねがいします
<!-- lit: Understood, Lord Claude. I leave it to you, please. -->
{wait_press}

### Seize Madino: Deirdre and Shannan
<!-- setting: INT. AGUSTI CASTLE — THRONE ROOM -->

#### `MadinoSeized3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right YoungShannan
**Deirdre:** {font_0}シャナン､シグルド様が
マディノ城を落とされたそうね
わたし､一度お会いしてくる\
<!-- lit: Shannan, they say Lord Sigurd has taken Madino Castle. I'd like to go and meet him once. -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だめだよ､ディアドラ
外はまだ危ないよ
それにセリスはどうするの{wait_press}
<!-- lit: No, Deirdre. It's still dangerous outside. And what about Seliph? -->
**Deirdre:** {scroll_all}
だからセリスの事を
あなたにおねがいしたいの
<!-- lit: That is why I want to ask you to look after Seliph. -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}やだよ､ぼく
赤ちゃんの面倒をみるなんて
男のすることじゃないもん{wait_press}
<!-- lit: I don't want to! Looking after a baby isn't something a man does. -->
**Deirdre:** {scroll_all}
お願い､すぐに戻るから
ね､シャナン､お願いだから･･･
<!-- lit: Please, I'll be right back. Please, Shannan, I beg you… -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ちぇ､わかったよ
いいよ､行ってきなよ
でもすぐに戻るんだよ{wait_press}
<!-- lit: Tch, all right. Okay, go on. But come right back, mind. -->
**Deirdre:** {scroll_all}
ありがとうシャナン､
セリス､ごめんね､
すぐに帰ってくるからね{wait_press}
<!-- lit: Thank you, Shannan. Seliph, I'm sorry. I'll be back soon. -->

### Seize Madino: Manfroy
<!-- setting: EXT. AGUSTI — MAP -->

#### `MadinoSeized4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deirdre
@right PortraitDialogueManfroy
{font_0}･･･ようやく見つけた
･･･シギュンの娘よ･･･
<!-- lit: …At last I have found you… the daughter of Sigyn… -->
{wait_press}
**Deirdre:** {scroll_all}
え､あなたはだれ？
･･･どうして母さまのなまえを･･･
<!-- lit: Eh? Who are you? …Why do you know my mother's name… -->
**Manfroy:** {pause 16}ククッ･･･
おまえは今から生まれ変わる･･･
‖‖

わが暗黒魔法によって
全ての記憶を失い､ある男の妻になる･･･
‖

それがおまえの運命じゃ､
あきらめよ･･･
<!-- lit: Heh heh… From this moment you will be born anew. By my dark magic you will lose all your memories and become the wife of a certain man. That is your fate. Give it up… -->
‖

**Deirdre:** な､なにをするの！？　･･･やめて！！
･･･ああっ･･･シグル･･･ド･･･さま･･･
<!-- lit: Wh-what are you doing?! …Stop! … Ah… Sigu… rd… Lord… -->
{wait_press}

## Sylvale Marches Out
<!-- act: Sylvale -->
<!-- trigger: Any turn, Sylvale phase; if Madino is seized -->

### Chagall and Eldigan
<!-- setting: INT. SYLVALE CASTLE — HALL -->
<!-- direction: Chagall rides in from and stops. -->

#### `SylvaleSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right EldiganCh01
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}なにをしていたのだ､エルトシャン！
{pause 8}貴様がグズグズしている間に､
マディノまでも落とされたではないか！‖

さては貴様､
敵と通じて､国を滅ぼすつもりか？
<!-- lit: What were you doing, Eldigan?! While you dawdled, even Madino fell, didn't it! So you're in league with the enemy and mean to ruin the country, are you? -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}陛下･･･{pause 8}そこまで言われるのか！
<!-- lit: Your Majesty… you would say that much?! -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
なんだ､不満だというのか？
‖

父上から受けた恩も忘れて､
のらりくらりと時間をかせぐような奴に､
騎士としての扱いなどできるか！\
<!-- lit: What, are you dissatisfied? Forgetting the favour you received from my father, a fellow who stalls for time like an eel in a bog… I can't treat you as a knight! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}もはや何を言ってもむだのようです
わか⅛りました､
シャガール陛下､われらは出撃します‖‖

私も誇りあるアグストリアの聖騎士
どうせ滅びるなら戦って滅びたい
‖

陛下､
後のことはよろしくおねがいします
<!-- lit: It seems nothing I say is of any use now. I understand. King Chagall, we sortie. I too am a proud holy knight of Augustria. If we must perish anyway, I would rather perish fighting. Your Majesty, I leave what comes after to you. -->
{wait_press}

### Eldigan to the Cross Knights
<!-- setting: EXT. SYLVALE — MAP -->

#### `SylvaleSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}ついに出撃の時が来た
皆と生きて会えるのも､
これが最後かもしれぬ‖

今までのお前達の忠義を､
私は決して忘れはしないぞ
‖

これは､祖国の存亡をかけた戦いだ
騎士らしく存分に戦ってくれ
{pause 16}クロスナイツ､出撃せよ！{wait_press}
<!-- lit: At last the time to sortie has come. It may be the last time I meet you all alive. I will never forget the loyalty you have shown me until now. This is a battle on which the survival of our homeland hangs. Fight to your hearts' content, as knights. Cross Knights, sortie! -->

### Chagall Alone
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `SylvaleSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}エルトシャンめ､やっと出撃したか
もったいぶりおって･･････
‖

残った者は､城の守りを固めよ！
今から､お前達の指揮は私がとるぞ
<!-- lit: So Eldigan has finally sortied. Putting on airs…… You who remain, strengthen the castle's defence! From now on I command you. -->
{wait_press}

## Eldigan Approaches
<!-- trigger: Sigurd and Eldigan within 9 tiles of each other -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `SigurdEldiganCloseByTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right EldiganCh01
**Sigurd:** {font_0}エルトシャン､{pause 8}頼む！　{pause 8}剣をひいてくれ！
私はおまえと戦いたくない！
‖

アグスティを返すという約束は､
私の命にかけても果たしてみせる
もう少しの間だけ､私を信じてくれ！{pause 16}\
<!-- lit: Eldigan, I beg you! Sheathe your sword! I don't want to fight you! I will stake my life on keeping my promise to return Augusta. Only a little longer, trust me! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** ･････{pause 8}シグルド､
すまない､もう何も言うな
‖‖

この上はともに騎士として
恥ずか⅛しくない戦いをするだけだ
‖

さあ､行くぞ､シグルド！
わが魔剣ミストルティン､
きさまにやぶれるか！！{wait_press}
<!-- lit: ……Sigurd, I'm sorry. Say no more. Now we will simply fight a battle that, as knights together, we need not be ashamed of. Come, Sigurd, I'm coming! Can my demon sword Mystletainn be beaten by you?! -->

## Lachesis and Eldigan
<!-- trigger: Talk: Lachesis → Eldigan; once; not after Chagall dies -->
<!-- setting: EXT. SYLVALE — MAP -->

### Talk Lachesis-Eldigan: On the Map
#### `LachesisEldiganTalk1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right EldiganCh01
**Lachesis:** 兄上！{pause 8}　私です､ラケシスです！！
{pause 8}もう無意味な戦いはおやめ下さい
‖

シグルド様を裏切るのですか！？
友を裏切るのが､騎士の誇りなのですか
‖

兄上！　シグルド様を信じて
あと少しの間だけでも､
戦いを思いとどまってください{pause 20}\
<!-- lit: Brother! It's me, Lachesis!! Please stop this meaningless fighting. Are you going to betray Lord Sigurd?! Is betraying a friend what a knight's pride is?! Brother! Believe in Lord Sigurd, and hold back from fighting, even for just a little while longer. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** ラケシス････､{pause 8}そんなに泣かないでくれ
もう他に手だてがないのだ
‖‖

シャガール様を失えば､
アグストリアは滅亡してしまう
<!-- lit: Lachesis…, don't cry like that. There is no other way left. If we lose Chagall, Augustria will fall. -->
‖

**Lachesis:** いいえ､兄上
シャガール様さえ､軍を退いて下されば
‖

シグルド様には
戦いを続けるおつもりはありません
‖

どうかおねがいです
クロスナイツを率いる兄上の言葉を
シャガール様も無視はできないはずです\
<!-- lit: No, Brother. If only Lord Chagall would withdraw his army. Lord Sigurd has no intention of continuing the fight. Please, I beg you: Lord Chagall cannot ignore the words of you, who lead the Cross Knights. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}･･････{pause 8}わかった､{pause 8}ラケシス
もう一度､陛下を説得してみよう
‖‖

同じ命をかけるなら､
不本意な戦にではなく友の為に戦うのが
騎士の生き方だろう‖

ラケシス･･･
この剣をおまえにやろう
<!-- lit: ……I understand, Lachesis. I'll try persuading His Majesty once more. If we stake the same life, a knight's way is to fight for a friend, not in an unwilling war. Lachesis… I'll give you this sword. -->
‖

**Lachesis:** これは､大地の剣！？
･･･兄上！　まさか！！
<!-- lit: This is the Earth Sword?! …Brother! Surely not!! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}俺に万が一のことがあれば､形見と思え
ラケシス､死ぬなよ！
<!-- lit: If anything should happen to me, think of it as my keepsake. Lachesis, don't die! -->
{wait_press}
**Lachesis:** {scroll_all}
{right}{close_box}{unload_portrait}
**Lachesis:** ああっ､待って！　エルト兄様！！
<!-- lit: Ah, wait! Brother Elt!! -->
{wait_press}

### Talk Lachesis-Eldigan: Before the King
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `LachesisEldiganTalk2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right ChagallCh03
<!-- speaker: Eldigan -->
**EldiganCh01:** 陛下､{pause 8}これ以上の戦いは無意味です
どうか､兵をお退きください
‖

アグスティは､いつの日にか必ず､
陛下のお手に戻ります
<!-- lit: Your Majesty, further fighting is meaningless. Please withdraw your troops. Augusta will, some day, surely return to Your Majesty's hand. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 12}エルトシャン､{pause 8}貴様！
今ごろ戻ってきて､何をほざくか！
{pause 8}やはり敵に内通していたのだな！‖‖

誰か､{pause 8}その裏切り者をひっとらえろ！
首をはねて､さらし者にしてくれるわ！
<!-- lit: Eldigan, you! Coming back now, what are you babbling?! So you really were in league with the enemy! Someone, seize that traitor! I'll have his head off and put him on show! -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** やはりムダだったか･･･残念だが､
アグストリアもこれまでだな･･･
<!-- lit: So it was futile after all… A pity, but Augustria is at its end too… -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}ふっ､バカなやつめ､
かんねんしおったか
よし､かまわぬ､ここで切れ{wait_press}
<!-- lit: Hmph, the fool. Has he resigned himself? Good, never mind, cut him down here! -->
**EldiganCh01:** {scroll_all}
<!-- speaker: Eldigan -->
ラケシス･･････！
<!-- lit: Lachesis……! -->
{wait_press}

## Eldigan Falls
<!-- trigger: Any turn, player phase; if Eldigan is dead and Sylvale is not seized -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `EldiganDeathSigurdResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}なぜだ､{pause 8}なぜエルトシャンを
殺さなければならなかったのか･･･
{pause 8}私は一体､何のために戦っているんだ\
<!-- lit: Why, why did Eldigan have to be killed…? What on earth am I fighting for? -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様､どうか､
ご自分をおせめになりませんように
‖‖

今は､エルトシャン様の遺志をくんで､
アグストリアの民のために､
一日も早く平和を取り戻してください{wait_press}
<!-- lit: Lord Sigurd, please do not blame yourself. Now, taking Lord Eldigan's will to heart, please restore peace for the people of Augustria as soon as you can. -->

## Thracia's Dragon Knights
<!-- trigger: Any turn, Sylvale phase; if Eldigan is gone and Chagall is alive -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

### Chagall and Travant
#### `ThraciaSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right YoungTravant
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}トラバント､
竜騎士団の準備はできているのだろうな
<!-- lit: Travant, the dragon knights are ready, I take it? -->
<!-- speaker: Travant -->
**YoungTravant:** {pause 8}心配いらぬ､もらった金の分は働く
<!-- lit: No need to worry. We will work for the money we were paid. -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
ふん､気のきかぬ家臣どもより､
金で働く傭兵のほうが､
よっぽど役に立つではないか‖

しっか⅛りたのむぞ！
<!-- lit: Hmph. Mercenaries who work for money are of far more use than retainers who don't take the hint. Count on it, mind! -->
{wait_press}

### Papillon
#### `ThraciaSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Papillon
急げ､{pause 8}アグストリアは目の前だぞ！
‖

今度の敵はグランベルだ
思う存分戦って､トラキア王国の名を
世界にとどろかせよ！{wait_press}
<!-- lit: Hurry! Augustria is right before us! This time the enemy is Grannvale. Fight to your heart's content and make Thracia's name resound across the world! -->

## Travant Leaves
<!-- trigger: Any turn, Sylvale phase; if Papillon is dead; else when Sylvale is seized, if Thracia came -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `TravantLeave`
<!-- box: DIALOGUE / DIALOGUE_WITH_BG (224px, 3 rows) -->

@right YoungTravant
<!-- speaker: Travant -->
{font_0}ちっ､{pause 8}パピヨンめ､しくじったか
このあたりが引き時か
アグストリアと心中する義理はない‖

さらばだ､{pause 8}おろかなシャガール王よ
<!-- lit: Tch, so Papillon has botched it. This must be the time to pull out. I have no duty to go down with Augustria. Farewell, foolish King Chagall. -->
{wait_press}

## Sylvale Taken
<!-- trigger: Seize: Sylvale -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `SylvaleSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}エルトシャン･･･
<!-- lit: Eldigan… -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様､
どうか､お気を落とさないでください
‖‖

それと､こんな時に申し訳ありませんが
アグスティの城から
シャナンが来ているようです‖

公子にお伝えしたい事があると･･･
<!-- lit: Lord Sigurd, please do not lose heart. And forgive me for this, at such a time, but it seems Shannan has come from Augusta Castle. He says he has something to tell the Prince… -->
{wait_press}
**Sigurd:** {scroll_all}
<!-- direction: Shannan's portrait replaces Oifey's on the right. -->
シャナンが･･･？
<!-- lit: Shannan…? -->
@swap right YoungShannan
<!-- speaker: Shannan -->
シグルド､ごめん､ごめんなさい
<!-- lit: Sigurd, I'm sorry, I'm so sorry. -->
{wait_press}
**Sigurd:** {scroll_all}
どうした､泣いていてはわからない
何があったんだ
<!-- lit: What is it? I can't understand if you're crying. What happened? -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ディアドラが出かけたまま帰らないんだ
シグルドに会いに行くって
出かけたまま･･･‖‖

ごめん､ぼくが守る約束だったのに
<!-- lit: Deirdre went out and hasn't come back. She said she was going to see Sigurd. She went out and… I'm sorry, I was the one who promised to protect her! -->
‖

**Sigurd:** なに！　ディアドラが！！
それでセリスは･･･
･･････私の息子はどうした？\
<!-- lit: What! Deirdre!! And Seliph…? …What of my son? -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}セリスはぼくが預かって
{pause 32}ほら､ここにいる
でもディアドラは･･･{wait_press}
<!-- lit: I'm looking after Seliph. …Look, he's here. But Deirdre… -->
**Sigurd:** {scroll_all}
･･･そうか･･･わかった
シャナン､おまえのせいじゃない
もう気にするな､ディアドラは私が探す\
<!-- lit: …I see… I understand. Shannan, it isn't your fault. Don't worry about it any more; I will look for Deirdre. -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だって､ぼくがもっと強く止めれば･･･
ごめんね､シグルド
<!-- lit: But if I had stopped her harder… I'm sorry, Sigurd. -->
{wait_press}
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** {pause 64}ディアドラ･･･きみはいったいどこに･･･
<!-- lit: Deirdre… where on earth are you… -->
{wait_press}

## Claude and Tailtiu on the Island
<!-- act: Orgahil -->
<!-- trigger: Any turn, player phase; if Sylvale is seized -->
<!-- setting: EXT. BRAGI TOWER — MAP -->
<!-- direction: Tailtiu and then Claude appear on tile as player units. -->

#### `ClaudeTailtiuSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Claude
**Tailtiu:** {font_0}クロードさま､早く､早く！！
もう､おいのりは終わったのでしょう？
‖

そんな所で､グズグズしてたら､
海賊に見つかって､殺されちゃうわよ！
<!-- lit: Lord Claude, quick, quick!! You've finished praying by now, haven't you? If you dawdle in a place like that, the pirates will find you and kill you! -->
**Claude:** {pause 16}はいはい､ティルテュ､今行きますよ
ブラギ神へのいのりで
全ての事実がわか⅛りました‖‖

やっぱり私が思っていた通りでしたよ
‖

それにね､失われていた聖遺物､
バルキリーの杖まで
見つけることができました‖

ほら､これをごらん
<!-- lit: Yes, yes, Tailtiu, I'm coming. Through my prayer to Bragi I've learned all the facts. It was just as I'd thought. And what's more, I found the lost holy relic, the Valkyrie staff. Look, see this. -->
‖

**Tailtiu:** なあに､そのきたない杖？
<!-- lit: What's that dirty staff? -->
**Claude:** {pause 16}･･･ティルテュ､
そんな事を言っては罰が当たりますよ
‖‖

この杖はね､死んだ人を
生き返らせる事ができる魔法の杖です
‖

聖者ブラギの子孫である
私だけが使えるのです
<!-- lit: …Tailtiu, you'll be punished if you say such things. This staff can bring back the dead; it is a magic staff. Only I, a descendant of the saint Bragi, can use it. -->
‖

**Tailtiu:** ふーん
じゃあ､あたしの好きだった
おばあちゃまも生き返るの？\
<!-- lit: Hmm. Then would my beloved grandma come back to life too? -->
**Claude:** {pause 16}ところがそうはいかないのです
いろいろと制約があって
だれでもという訳にはいきません‖‖

人間にはエーギルという
持って生まれた生命力があってね･･･
<!-- lit: But it doesn't work that way. There are various restrictions, and it can't be just anyone. Humans have a vital force they are born with, called Aegir… -->
‖

**Tailtiu:** ふぁーい･･･神父様の話は難しいから
あくびがでちゃうよ
‖

そんなことは､もうどうでもいいから
早く逃げようよ
<!-- lit: Yaa-awn… Father's talk is hard, so I'm yawning. Never mind that now. Let's run away quickly. -->
**Claude:** {pause 16}ええ､そうですね､逃げましょう
<!-- lit: Yes, you're right. Let's flee. -->
{wait_press}

## Orgahil Moves
<!-- trigger: Any turn, Orgahil phase; if Sylvale is seized -->
<!-- setting: INT. ORGAHIL CASTLE — HALL -->

### Dobar and Brigid
#### `OrgahilSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Brigid
<!-- speaker: Duvall -->
**Dobar:** {font_0}おか⅛しら！
アグストリアが負けましたぜ！
‖

グランベルの奴ら､
こっちも攻撃してくるかもしれません
{pause 8}どうしやす？\
<!-- lit: Boss! Augustria has lost! Those Grannvale bastards might come at us too. What'll we do? -->
**Brigid:** {pause 16}ドバール！　もとはといえば
お前達があたしに黙って
村をおそったからだろう‖‖

許さないよ！　お前達！！
<!-- lit: Dobar! If you ask me, it's because you lot attacked the villages behind my back! I won't forgive you, you lot!! -->
‖

<!-- speaker: Duvall -->
**Dobar:** けっ､いいかげんにしやがれ！！
大人しくしてればつけあがりやがって！
‖

おまえは死んだおか⅛しらの
本当の娘じゃねえんだ
‖

おそったフネに､一人泣いていた子供を
おか⅛しらがひろって育ててくれたんだよ
‖

そのガキが､いっちょまえに
俺達に指図するとはかたはらいたいぜ
<!-- lit: Hmph, enough is enough! You got above yourself because we kept quiet! You aren't the late boss's real daughter! The boss found a child crying alone on the ship we raided and raised her. And that brat dares to give orders to us — don't make me laugh! -->
**Brigid:** {pause 16}な､なんだと･･･そんな････
<!-- lit: Wh-what… That's… -->
{wait_press}
**Dobar:** {scroll_all}
<!-- speaker: Duvall -->
とにかく､おまえにはもう用はねえ
死んでもらうぜ
<!-- lit: Anyway, we've no more use for you. You'll die. -->
**Brigid:** {pause 16}ちくしょう
そう､簡単にやられてたまるかい！
<!-- lit: Damn you! You think I'll go down that easily! -->
{wait_press}

### Dobar and Pisear
#### `OrgahilSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Dobar
<!-- speaker: Duvall -->
{font_0}てめえら､あの女をやっちまいな
逃がすんじゃねえぜ！
‖

{left}
@left Pisear
**Dobar:** ピサール､俺は城にもどるからな
おまえは部下どもを率いて
アグストリアを荒らしてこい‖
<!-- lit: You lot, finish that woman off! Don't let her get away! Pisear, I'm going back to the castle. Take your men and go raid Augustria. -->

**Pisear:** おう､しょうちしたぜ！
<!-- lit: Right, understood! -->
{wait_press}

#### `OrgahilSpawn3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Pisear
<!-- direction: Pisear on the right. -->
{font_0}よし､橋をかけろ！
アグストリアは我らのものだ！！
<!-- lit: Good, lower the bridge! Augustria is ours!! -->
{wait_press}

## Orgahil Taken
<!-- trigger: Seize: Orgahil -->
<!-- setting: INT. AGUSTI CASTLE — HALL -->
<!-- direction: Fade in. A new faction appears. Mahnya and a pegasus knight squad ride in from. -->

### The Castle
#### `Ending1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** 海賊どもの城は制圧した
‖

オイフェ､
全軍に集まるように言ってくれ
みんなが無事かどうか心配だ\
<!-- lit: We've taken the pirates' castle. Oifey, tell the whole army to gather. I'm worried whether everyone is safe. -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい､シグルド様
<!-- lit: Yes, Lord Sigurd. -->
{wait_press}

### Lombard and Reptor
#### `Ending2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Lombard
{font_0}よし､全軍に告ぐ
反逆者シグルドと
その一味をひっ捕らえよ‖

ヤツらはバイロンと共謀して
クルト王子を殺し､
王国をわがものにしようとした‖

陛下のご命令だ！
国家に刃向かう者に容赦するな！！
<!-- lit: Right, to the whole army! Arrest the traitor Sigurd and his gang! They conspired with Byron to kill Prince Kurth and tried to take the kingdom for themselves. It is His Majesty's command! Show no mercy to those who turn their blades on the nation!! -->
{wait_press}

#### `Ending3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Reptor
<!-- direction: Reptor on the right. -->
{font_0}ククッ､ランゴバルトも厚顔な･･･
‖‖

自らの手で王子を殺し
抵抗したバイロンまで
傷つけておきながら､‖

よくもあそこまで言えるものだ
しか⅛しアルヴィスめ
陛下の信任厚いのをよいことに‖

うまく言いくるめおったわ
もとはと言えば
すべてヤツが計画したことなのに‖

その罪をことごとく
シアルフィ家になすりつけるとはな
‖

ふふっ､まあよかろう
わしらは約束通り
一国の王となれればそれでよい‖

邪魔者には消えてもらわねばならぬ･･･
<!-- lit: Heh heh, Lombard is brazen too… Having killed the prince with his own hands and wounded Byron who resisted, to be able to say such things so shamelessly. But as for Arvis, taking advantage of His Majesty's trust, he talked it all over smoothly. Though by rights it was all his plan! To smear all that guilt on House Chalphy… Hmph, well, it's no matter. As promised, it will suffice if we become kings of a country. Those in the way must disappear… -->
{wait_press}

### The Reaction
#### `Ending4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}なんだと！？　私が反逆者だと･･･？
‖

グランベルから
私を捕らえるための大軍が
来たというのか！！\
<!-- lit: What!? I'm a traitor…? A great army has come from Grannvale to capture me!! -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･･やっと戦いが終わり､
ディアドラ様を捜そうと
言っていた矢先に･･･{wait_press}
<!-- lit: Lord Sigurd… just as the battle was finally over and we were about to search for Lady Deirdre… -->
**Sigurd:** {scroll_all}
くっ･･･
陛下はレプトール達の言葉を
信じてしまわれたのか‖

父上がクルト王子を殺したなどと
本当に信じられたのか
‖

ああっ､せめてクロード神父が戻るまで
待っていてほしかった
‖

私は何のために
エルトシャンを死なせてまで
戦ってきたのだ！\
<!-- lit: Damn… Has His Majesty believed Reptor and the others? Did he really believe that Father killed Prince Kurth? I wish he could have waited at least until Father Claude returned! What have I been fighting for, even letting Eldigan die! -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･････
<!-- lit: Lord Sigurd…… -->
{wait_press}

### Manya
#### `Ending5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Manya1
@right Sigurd
**Manya1:** {font_0}シグルド様､私はシレジアの騎士､
マーニャと申します
‖

ラーナ王妃のご命令で､
シグルド様をお迎えに参りました
‖

どうか今はシレジアまでお退きください
名誉を回復なさる時まで､
シレジアで機をお待ちください\
<!-- lit: Lord Sigurd, I am Mahnya, a knight of Silesse. By order of Queen Rahna, I have come to welcome you. Please withdraw to Silesse for now. Wait in Silesse for your chance until your honour is restored. -->
**Sigurd:** {pause 16}･･･シレジアのラーナ王妃が？
‖‖

祖国に裏切られた私を､
シレジアが救って下さるというのか‖
<!-- lit: …Queen Rahna of Silesse? You say Silesse will save me, who was betrayed by my homeland? -->

**Manya1:** シグルド様､{pause 8}時間がございません
いずれグランベルの追撃も
始まるでしょう‖‖

天馬騎士団が､海をこえて､
シレジアまでお供いたします
<!-- lit: Lord Sigurd, there is no time. Grannvale's pursuit will begin before long. The Pegasus Knights will escort you across the sea to Silesse. -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### The Blockade Commander at Sylvale
<!-- trigger: Talk: anyone → Sylvale blockade commander; once; until Sylvale marches out -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `SylvaleCommanderTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
{font_0}エルトシャン様の命令で､
われわれは戦闘に加わらない
早く立ち去れ！{wait_press}
<!-- lit: By Lord Eldigan's order, we do not join the fighting. Leave quickly! -->

### Talk Lex-Ayra
<!-- trigger: Talk: Lex → Ayra; if unmarried; not after Chulainn has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `LexAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Ayra
**Lex:** {font_0}よお､アイラ
<!-- lit: Hey, Ayra. -->
**Ayra:** {pause 16}{font_0}レックスか･･･なにか用か
<!-- lit: Lex, is it? Do you want something? -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ちっ､あいかわらず無愛想なヤツだな
<!-- lit: Tch, you're as unsociable as ever. -->
**Ayra:** {pause 16}私はいそがしいのだ､
用がないなら行くぞ
<!-- lit: I'm busy. If you have no business, I'm going. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}まてよ､いいものを手に入れたから
おまえにやろうと思ったんだ
<!-- lit: Wait. I got something good, so I thought I'd give it to you. -->
**Ayra:** {pause 16}{font_0}おくり物なら他の女にやれ
私はそんなものに興味はない
<!-- lit: If it's a gift, give it to some other woman. I have no interest in such things. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ふふっ　これでもか？
<!-- lit: Heh. Even with this? -->
**Ayra:** {pause 16}{font_0}ん？　･･･あっ！　それは･･･
<!-- lit: Hm? …Ah! That's… -->
{wait_press}
**Lex:** {scroll_all}
{font_0}そうさ､勇者の剣とよばれる名剣だ
名前くらいはきいたことがあるだろう
<!-- lit: That's right, it's a famed sword called the Brave Sword. You must have heard the name, at least. -->
**Ayra:** {pause 16}{font_0}これが勇者の剣･･･
なんて美しい剣なんだ･･･
<!-- lit: This is the Brave Sword… What a beautiful sword… -->
{wait_press}
**Lex:** {scroll_all}
気に入ってくれたようだな
じゃ受け取れ､ほらよっ
<!-- lit: Looks like you like it. Well, take it. Here you go! -->
**Ayra:** {pause 16}{font_0}あっ､待ってくれ､レックス！
‖‖

{left}{close_box}{unload_portrait}
<!-- lit: Ah, wait, Lex! … Lex… -->
**Ayra:** {pause 16}{font_0}レックス･･･
{wait_press}

### Talk Chulainn-Ayra
<!-- trigger: Talk: Chulainn → Ayra; if unmarried; not after Lex has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ChulainnAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Chulainn
@right Ayra
**Chulainn:** {font_0}アイラ､この剣を持っていけ
<!-- lit: Ayra, take this sword. -->
**Ayra:** {pause 16}勇者の剣ではないか
なぜ私に？
おまえが自分で使えばいいものを{wait_press}
<!-- lit: Isn't this the Brave Sword? Why to me? When you could use it yourself. -->
**Chulainn:** {scroll_all}
大変な戦いになるという予感がする
お前のような戦い方をする剣士には
剣はいくつあっても邪魔にはなるまい‖

それで自分の身を守れ
俺も､おまえを助けてやれるとは
限らんからな\
<!-- lit: I have a feeling it will be a hard fight. For a swordsman who fights as you do, no number of swords will be a hindrance. Defend yourself with it. I may not always be able to help you. -->
**Ayra:** {pause 16}ホリン･･････ありがとう
大事に使わせてもらう
<!-- lit: Chulainn…… thank you. I will use it with care. -->
{wait_press}

### Talk Claude-Sigurd
<!-- trigger: Talk: Claude → Sigurd -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ClaudeSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Claude
@right Sigurd
**Claude:** {font_0}シグルド公子！　やっと会えましたね
<!-- lit: Prince Sigurd! At last we meet. -->
**Sigurd:** {pause 16}{font_0}クロード様！　ご無事でしたか！！
海賊におそわれたときいて
心配していたのです{wait_press}
<!-- lit: Lord Claude! You're safe! I heard you had been attacked by pirates and was worried. -->
**Claude:** {scroll_all}
{font_0}はい､ティルテュのおかげで
なんとか切りぬけられました
‖

それよりもシグルドどの
ブラギのいのりは成功しましたよ
<!-- lit: Yes, thanks to Tailtiu I managed to get through. More importantly, Sir Sigurd, the prayer to Bragi was a success. -->
**Sigurd:** {play_sfx2b $E1}{pause 16}真実がわかったのですか！？
<!-- lit: You've learned the truth?! -->
{wait_press}{play_song $69}\
**Claude:** {scroll_all}
{font_0}ええ､やはりレプトール卿の陰謀です
彼はランゴバルトを使って
クルト王子を殺し‖

その罪をあなたの父上､
バイロン卿になすりつけたのです
<!-- lit: Yes, it was as I thought a plot of Lord Reptor. He used Lombard to kill Prince Kurth, and smeared the crime on your father, Lord Byron. -->
**Sigurd:** {pause 16}{font_0}やはりそうでしたか！
<!-- lit: So it was as I thought! -->
{wait_press}
**Claude:** {scroll_all}
{font_0}ええ､それに
イザークのマナナン王を殺したのも
レプトール卿の仕業でした‖

彼は
イザーク征服の口実が無くなるのを恐れ
密かにマナナン王を殺したのです\
<!-- lit: Yes, and what's more, it was Lord Reptor's doing that King Mananan of Isaach was killed. Fearing he would lose his pretext for conquering Isaach, he killed King Mananan in secret. -->
**Sigurd:** {pause 16}{font_0}そうだったのか､
やはりすべてはレプトールのしわざ･･･
<!-- lit: So that's how it was. So it was all Reptor's doing… -->
{wait_press}
**Claude:** {scroll_all}
{font_0}いや､彼の野望だけではありません
その背後には､実に恐ろしいものが
うごめいているようです‖

ブラギ神さえ見通せぬほどの
邪悪な意識が存在しています･･･
<!-- lit: No, it is not only his ambition. Something truly terrible seems to stir behind it. There is an evil consciousness so strong that even the god Bragi cannot see through it… -->
**Sigurd:** {pause 16}邪悪な意識･･･
まさか暗黒教団が･･･
クロード様､それで､わが父上は！！{wait_press}
<!-- lit: An evil consciousness… Surely the Dark Cult… Lord Claude, then, what of my father!! -->
**Claude:** {scroll_all}
亡くなってはおられないようですが
生命の糸は今にも切れそうです･･･
<!-- lit: He does not seem to have died, but the thread of his life seems about to snap at any moment… -->
**Sigurd:** {pause 16}父上が･･･そんな･･･
<!-- lit: Father… no… -->
{wait_press}
**Claude:** {scroll_all}
私は急いで王都に戻り
真実を国王陛下に申し上げます
‖

シグルドどのは待っていて下さい
軽はずみな行動はなりませんよ
<!-- lit: I will hurry back to the capital and tell His Majesty the king the truth. Please wait, Sir Sigurd. You must not act rashly. -->
**Sigurd:** {pause 16}{font_0}はい､わかっております
‖‖

クロード様､
お願いします､父上の汚名を
どうかはらしてください‖
<!-- lit: Yes, I understand. Lord Claude, I beg you, please clear my father's name. -->

**Claude:** {font_0}はい､すべては神の御心のままに･･･
<!-- lit: Yes, all is as God wills… -->
{wait_press}

### Talk Ethlyn-Quan
<!-- trigger: Talk: Ethlyn → Quan -->
<!-- setting: EXT. AGUSTI — MAP -->
<!-- direction: Ethlyn on the left, Quan on the right. -->

#### `EthlynQuanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}キュアン･･･
あなたに謝りたいことがあるの･･･
<!-- lit: Quan… there is something I want to apologise to you for… -->
**Quan:** {pause 16}{font_0}えっ？　どうしたんだエスリン
そんな深刻な顔をして
<!-- lit: Eh? What is it, Ethlyn? Why such a serious face? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}これ･･･
<!-- lit: This… -->
**Quan:** {pause 16}{font_0}ん･･･！？
こ､これはゲイボルグの槍じゃないか！
どうしてきみが･･･{wait_press}
<!-- lit: Hm…!? Th-this is the Gae Bolg spear, isn't it! Why do you have… -->
**Ethlyn:** {scroll_all}
{font_0}お父さまから預かっていたの
もし戦いが激しくなるようなら
あなたにわたすようにと\
<!-- lit: Father entrusted it to me. He said that if the fighting grew fierce, I was to give it to you. -->
**Quan:** {pause 16}{font_0}そうか､この槍があれば大助か⅛りだ
でもどうして今まで黙っていたんだ？
<!-- lit: I see. With this spear we'll be a great help. But why have you kept quiet until now? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}この槍の言い伝えを
お父さまからきいたから･･･
ごめんなさい･･･\
<!-- lit: Because I heard the legend of this spear from Father… I'm sorry… -->
**Quan:** {pause 16}{font_0}･･･ゲイボルグにまつわる悲しい話か･･･
しか⅛し私は信じてはいない
そんなものは､ただの伝説さ{wait_press}
<!-- lit: …A sad tale attached to Gae Bolg, is it… But I do not believe in it. Such a thing is only a legend. -->
**Ethlyn:** {scroll_all}
{font_0}でも･･･
<!-- lit: But… -->
**Quan:** {pause 16}{font_0}エスリン､私を信じろ
勝利はもうすぐだ
そしたら一緒にレンスターへ帰ろう‖‖
<!-- lit: Ethlyn, trust me. Victory is near. Then let's go home to Leinster together. -->

幼いアルテナを
いつまでも一人にしておけないからな
<!-- lit: We can't leave little Altena alone forever. -->
‖

**Ethlyn:** {font_0}はい･･･､でもキュアン･･･
たとえどのようなことになろうと､
わたしたちは一緒よね･･･\
<!-- lit: Yes… but Quan… whatever may happen, we will be together, won't we… -->
**Quan:** {pause 16}{font_0}ディアドラのことを
かんがえているのか･･･
大丈夫さ､彼女ならすぐに見つかるさ{wait_press}
<!-- lit: You're thinking of Deirdre… It's all right. She'll be found soon. -->
**Ethlyn:** {scroll_all}
{font_0}うん･･･わたしもそう思いたいけど･･･
でも･･･
<!-- lit: Yes… I'd like to think so too, but… but… -->
**Quan:** {pause 16}{font_0}エスリン？　泣いているのか
なにか悪い予感でもするのか？
<!-- lit: Ethlyn? Are you crying? Do you have some bad feeling? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}二人はもう二度と
めぐりあえないような気がするの･･･
‖

あんなに愛しあってたのに､
どうしてなの･･･キュアン･･･
<!-- lit: I feel that the two of us will never meet again. …They loved each other so, so why… Quan… -->
**Quan:** {pause 16}{font_0}エスリン･･･
<!-- lit: Ethlyn… -->
{wait_press}

### Talk Sigurd-Brigid
<!-- trigger: Talk: Sigurd → Brigid -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `SigurdBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Brigid
**Sigurd:** 大丈夫か､ブリギッド
<!-- lit: Are you all right, Brigid? -->
**Brigid:** {pause 16}{font_0}おまえは誰だ！？
どうして私の名を知っている
<!-- lit: Who are you!? How do you know my name? -->
{wait_press}
**Sigurd:** {scroll_all}
村人からきいた話だが
オーガヒル海賊の女頭目は
力を持たない人々を守ってくれたそうだ‖

きみのことだろう
<!-- lit: It's something I heard from the villagers: the female chief of the Orgahil pirates protected people who had no power. I take it that's you. -->
**Brigid:** {pause 16}{font_0}そうか･･･
おまえがグランベルのシグルドか･･･
ならばしかたがない､殺すのなら殺せ{wait_press}
<!-- lit: I see… So you're Sigurd of Grannvale… Then there's no help for it. If you mean to kill me, kill me. -->
**Sigurd:** {scroll_all}
{font_0}ははは､
なにか思いちがいをしているようだな
私はきみを迎えに来たのだ‖

どうだろう､
われわれと共に来ないか
きみの力をか⅛してほしい\
<!-- lit: Ha ha, you seem to be mistaken. I came to welcome you. What do you say, won't you come with us? I'd like you to lend us your strength. -->
**Brigid:** {pause 16}私のようなものを迎えるというのか？
<!-- lit: You mean to take in the likes of me? -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}そうだ､きみがほしい
<!-- lit: Yes, I want you. -->
**Brigid:** {pause 16}{font_0}シグルド公子･･･､
変わった人だ･･･
<!-- lit: Prince Sigurd… You're a strange man… -->
{wait_press}

### Talk Midir-Brigid
<!-- trigger: Talk: Midir → Brigid; after Orgahil's army appears; if unmarried -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `MidirBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Midir
@right Brigid
**Midir:** {font_0}エーディン様･･･？
<!-- lit: Lady Edain…? -->
**Brigid:** {pause 16}{font_0}うん？　なんだおまえは？
私はおまえなど知らないぞ
<!-- lit: Hm? Who are you? I don't know you. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}やはりエーディン様ではないのか･･･
でもこんなことって･･･
<!-- lit: So you're not Lady Edain after all… But such a thing… -->
**Brigid:** {pause 16}変なヤツだな
なにをごちゃごちゃ言っている
<!-- lit: What a strange fellow. What are you muttering about? -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あなたの名は･･･
<!-- lit: Your name… -->
**Brigid:** {pause 16}{font_0}ブリギッドだが･･･
<!-- lit: It's Brigid, but… -->
{wait_press}
**Midir:** {scroll_all}
{font_0}ブリギッド･･･美しい人だ･･･
<!-- lit: Brigid… what a beautiful person… -->
**Brigid:** {pause 16}{font_0}な､なんだと！　からかっているのか！！
<!-- lit: Wh-what! Are you making fun of me!! -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あの方より美しい人がいたなんて
･･･信じられない･･･
<!-- lit: I never thought there was anyone more beautiful than that lady… I can't believe it… -->
**Brigid:** {pause 16}{font_0}わ､わたしはもう行くからな･･･
<!-- lit: I-I'm going now, all right… -->
{wait_press}

### Talk Edain-Brigid
<!-- trigger: Talk: Edain → Brigid -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `EdainBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Brigid
**Edain:** {font_0}あなたは･･･やっぱりお姉様！
ブリギッド姉様ですね
私です､妹のエーディンです！‖

どうか､思い出して下さい
<!-- lit: You are… I knew it, my elder sister! Sister Brigid, isn't it. It's me, your younger sister Edain! Please, remember. -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: How do you know my name… and what's more, your face looks just like mine. …Edain… I feel I've heard that name somewhere… -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: I am your twin younger sister. When you were five, you were carried off by pirates. I have been searching for you ever since. -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: But I can't believe it all of a sudden. Have you any proof? -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: Then please try drawing this bow. -->
**Brigid:** {pause 16}うん？　ずいぶん立派な弓だが､
それがどうした
‖‖

引けばいいのか････こ､これは
･･･どうした事だ･･･
‖

！　･･･私の中に
何か不思議な力が満ちてくる･･･
記憶が･･･よみがえる･･･‖

ああ･･･むねが熱くなるわ･･･
エーディン､あなたはエーディン
･･･私の妹･･･‖
<!-- lit: Hm? A very fine bow, but what of it? I just draw it, do I?… Th-this is… What is this… …! Something strange is filling me. Memories… are returning… Ah… my chest is burning… Edain, you are Edain… …my sister… -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: Thank goodness… you remember. That bow is Yewfelle, the god-bow handed down in our family. It is said that only one of the direct line can handle a god's weapon. In our family, that is you alone, Sister Brigid. That is surely the best proof. -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: Edain… Ah… let me see your face properly… Is Father well? And my brother… Andrei… -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: I have so much to tell you as well… Sister… -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1: A Townswoman
<!-- trigger: Visit: village 1 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}また戦争がはじまったのかい
いやだねぇ
‖

あたしたちには､アグストリアも
グランベルも関係ないんだよ
‖

戦争をやるなら､どっか他のところで
やってほしいねぇ
<!-- lit: A war has started again, has it? How awful. Neither Augustria nor Grannvale has anything to do with us. If you must have a war, I wish you'd do it somewhere else. -->
{wait_press}

### Village 2: A Villager
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}オーガヒルの海賊が
こんな酷いことをするなんて
いったいどうしたことだ‖

わしらはあのブリギッドとかいう
女頭目を信じていたのに！
<!-- lit: That the pirates of Orgahil would do such a cruel thing; what on earth has happened? We had trusted that woman chief called Brigid! -->
{wait_press}

### Village (Wingclipper): An Old Man
<!-- trigger: Visit: the Wingclipper village -->

#### `VillageWingclipper`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ほっほー､よくきてくれたの
お礼にこの剣をやろう
‖

これは､つばめがえしといってな
空を飛ぶものに
必殺をあたえる魔法の剣じゃ‖

そなたが使えなけば売ればよいぞ
<!-- lit: Ho ho, you did well to come. In thanks I'll give you this sword. It is called a Wingclipper, a magic sword that deals a sure kill to anything that flies the sky. If you can't use it, sell it. -->
{wait_press}

### Village 3: A Young Man's Warning
<!-- trigger: Visit: village 3 -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
気をつけな､シャガール王は
トラキアの竜騎士団を
雇ったってうわさだぜ‖

ヤツらは戦争が起こるたびに
どちらかに雇われて
手当たりしだいに殺しまくるという‖

まるで死肉をくらう
ハイエナのようにな･･･
<!-- lit: Be careful, they say King Chagall has hired the dragon knights of Thracia. They're said to be hired by one side or the other whenever a war breaks out, and to kill everything they can get their hands on, like hyenas feeding on dead flesh… -->
{wait_press}

### Village (Strength): An Old Woman
<!-- trigger: Visit: the Strength village -->

#### `VillageStrength`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}おお､よくきなすった
お礼といってはなんじゃが､
この村､秘伝のクスリを差し上げよう‖

さあ､のみなされ
‖

どうじゃ､
体に力がみなぎってきたじゃろう
これでおまえさんも､もっと働けるぞ{wait_press}
<!-- lit: Oh, you've done well to come. It's hardly a thank-you, but we'll give you this village's secret medicine. There, drink it. How is it? You feel strength brimming in your body, don't you? Now you can work harder too. -->

### Village 4: If Sylvale Is Not Seized
<!-- trigger: Visit: village 4; if Sylvale is not seized -->

#### `Village4SylvaleNotSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}クロスナイツは
エルトシャン様が率いる精鋭の騎士団
その力は大陸一と言われているのよ‖

じつはね､あたしの彼も
クロスナイツの一員なのよ
へへっ､すごいでしょ{wait_press}
<!-- lit: The Cross Knights are the elite knights led by Lord Eldigan. Their strength is said to be the first on the continent. In fact, my fellow is one of the Cross Knights. Heh heh, impressive, isn't it? -->

### Village 4: If Sylvale Is Seized
<!-- trigger: Visit: village 4; if Sylvale is seized -->

#### `Village4SylvaleSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}うぅぅ､私の彼が
今度の戦争で死んでしまったの
‖

これもグランベル軍の･･･
いいえ､シャガール王のせいよ！
<!-- lit: Uuu, my fellow died in this war. This too is the doing of the Grannvale army… no, it's King Chagall's fault! -->
{wait_press}

### Village (Defense): A Townswoman
<!-- trigger: Visit: the Defense village -->

#### `VillageDefense`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}ああ､よくきなすったね
この魔法のくすりをのむといいよ
守りの力が少しだけあがるからね{wait_press}
<!-- lit: Ah, you've done well to come. You should drink this magic medicine; it'll raise your defence just a little. -->

### Village (Restore): An Old Man
<!-- trigger: Visit: the Restore village -->

#### `VillageRestore`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right OldEmissary
<!-- speaker: Old Man -->
{font_0}おお､これは､
助けにきてくださったのか
これでこの村の者もすくわれますぞ‖

お礼と言ってはなんですが､
この魔法の杖を差し上げましょう
‖

これはレストの杖といって､
スリープやサ⅛イレスの状態を
元にもどすことができる‖

きっとお役にたちますぞ
<!-- lit: Oh, this is… you've come to help us? Now the people of this village will be saved. It's not much by way of thanks, but allow me to give you this magic staff. It's called a Restore staff and can return a Sleep or Silence condition to normal. It will surely be of use to you. -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat: named enemy -->
<!-- setting: EXT. AGUSTI — MAP -->

### Battle Eldigan
<!-- trigger: Combat: Sigurd or Lachesis vs Eldigan; otherwise anyone vs Eldigan; once -->

#### `LachesisEldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}だめだラケシス､
おまえとは戦いたくない！
<!-- lit: No, Lachesis! I don't want to fight you! -->
{wait_press}

#### `SigurdEldiganBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left EldiganCh03
@right Sigurd
<!-- direction: Eldigan on the left, Sigurd on the right. -->
<!-- speaker: Eldigan -->
**EldiganCh03:** {font_0}シグルドよ､
貴様と剣を交える日が来ようとは
思わなかったぞ‖

だがこれも騎士の宿命だな
しかたあるまい
<!-- lit: Sigurd. I never thought the day would come when I'd cross swords with you. But this too is a knight's fate, I suppose. It can't be helped. -->
**Sigurd:** {pause 16}{font_0}ま､待て！　エルトシャン！！
<!-- lit: W-wait! Eldigan!! -->
{wait_press}

#### `EldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}この魔剣ミストルティンの
えじきになりたいか､
‖

死にたくないものは
私に近寄るな･････！
<!-- lit: Do you want to be prey for the demon sword Mystletainn? Whoever does not want to die, do not come near me…! -->
{wait_press}

### Battle Brigid-Dobar
<!-- trigger: Combat: Brigid vs Dobar; once -->

#### `BrigidDobarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Dobar
@right Brigid
<!-- speaker: Duvall -->
**Dobar:** {font_0}けっ､まだ生きていやがったか
しぶとい女め！
<!-- lit: Hmph, so you were still alive. Tough bitch! -->
**Brigid:** {pause 16}{font_0}ドバール！
あんただけは許さないからね！！
<!-- lit: Dobar! You're the one I'll never forgive!! -->
{wait_press}

### Battle Chagall
<!-- trigger: Combat: anyone vs Chagall; Sigurd or Lachesis vs Chagall only after the Lachesis-Eldigan talk; once -->

#### `LachesisChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Lachesis
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}ふふふ､今頃来てもおそいな
エルトシャンは､もういないぞ
<!-- lit: Hu hu hu, it's too late to come now. Eldigan is no more. -->
**Lachesis:** {pause 16}{font_0}にいさまはあなたのせいで･･･
ゆるせない･･･
<!-- lit: My brother was… because of you… I won't forgive you… -->
{wait_press}

#### `SigurdChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Sigurd
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}シグルドめ､
よくもわしをこけにしてくれたな！
<!-- lit: Sigurd, you bastard! How dare you make a fool of me! -->
**Sigurd:** {pause 16}{font_0}シャガール王よ､
あなたは罪もない人を大勢殺し
そのうえ､エルトシャンまで･･･‖‖

なんという卑劣な男だ！
<!-- lit: King Chagall, you killed many innocent people, and what's more, even Eldigan… What a despicable man you are! -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}バカめ！　おまえに何がわかる！
死ねっ､シグルド！！
<!-- lit: Fool! What do you know! Die, Sigurd!! -->
{wait_press}

#### `ChagallBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}な･･･なんだ貴様ら！
私はアグストリアの王だぞ！
無礼者どもが！‖

くそう･･･
私が成敗してくれるわ！
<!-- lit: Wh-what, you lot! I am the King of Augustria! Insolent wretches! Damn… I'll punish you myself! -->
{wait_press}

### Battle Jacobi, Papillon, Dobar and Pisear
<!-- trigger: Combat: anyone vs Jacobi, Papillon, Dobar or Pisear; once each -->

#### `JacobiBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jacobi
{font_0}ふっ､くらえ！
いかずちの剣！
<!-- lit: Hmph, take this! The Bolt Sword! -->
{wait_press}

#### `PapillonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Papillon
{font_0}ふふふ､
竜騎士団の恐ろしさ
思い知るがいい､覚悟しろ！{wait_press}
<!-- lit: Hu hu hu, you'll learn the terror of the dragon knights. Prepare yourselves! -->

#### `DobarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dobar
<!-- speaker: Duvall -->
{font_0}くそっ､どいつもこいつも
役立たずばか⅛りだ！
<!-- lit: Damn it, every last one of them is useless! -->
{wait_press}

#### `PisearBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pisear
{font_0}グランベル軍がなんだ！
オーガヒルの海賊の恐ろしさ
たっぷり楽しませてやるぜ！{wait_press}
<!-- lit: What's the Grannvale army to us! I'll give you a good time with the terror of the Orgahil pirates! -->

## Deaths
<!-- trigger: Defeated: Chagall, Dobar, Eldigan, Jacobi, Papillon or Pisear -->
<!-- setting: EXT. AGUSTI — MAP -->
<!-- direction: Each is a single box on the right at the end. -->

### Death Chagall
<!-- trigger: Defeated: Chagall -->

#### `DeathQuote/Gen1EnemyNPC/ChagallCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ChagallCh03
<!-- direction: Chagall on the right. -->
<!-- speaker: Chagall -->
{font_0}わ･･･私の･･･
アグストリアが････
<!-- lit: M-my… Augustria… -->
{pause 200}\

### Death Dobar
<!-- trigger: Defeated: Dobar -->

#### `DeathQuote/Gen1EnemyNPC/Dobar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dobar
<!-- speaker: Duvall -->
{font_0}ちくしょう･･･
<!-- lit: Damn… -->
{pause 200}\

### Death Eldigan
<!-- trigger: Defeated: Eldigan -->

#### `DeathQuote/Gen1EnemyNPC/EldiganCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}ゆるせ､
アグストリアの民よ･･････
<!-- lit: Forgive me, people of Augustria…… -->
{pause 200}\

### Death Jacobi
<!-- trigger: Defeated: Jacobi -->

#### `DeathQuote/Gen1EnemyNPC/Jacobi`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jacobi
{font_0}む､無念･･･
<!-- lit: R-regret… -->
{pause 200}\

### Death Papillon
<!-- trigger: Defeated: Papillon -->

#### `DeathQuote/Gen1EnemyNPC/Papillon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Papillon
{font_0}ううっ････
･･･トラキアに栄光あれ･･･！
<!-- lit: Ugh… Glory to Thracia…! -->
{pause 200}\

### Death Pisear
<!-- trigger: Defeated: Pisear -->

#### `DeathQuote/Gen1EnemyNPC/Pisear`
<!-- box: battle/death quote (160px, 3 rows) -->
<!-- speaker: Pisear -->

@right Pisear
{font_0}くそ･･･
オーガヒルの海賊が
負けるはずが･･･{pause 200}\
<!-- lit: Damn… the Orgahil pirates can't lose… -->

## Appendix — Scripts No Event Uses
<!-- trigger: Not played -->
<!-- direction: Has Edain on the left and Brigid on the right, as in; the unused battle quote has Eldigan on the right. -->

### Talk Edain-Brigid
<!-- trigger: Not played -->

#### `UnusedEdainBrigidTalk`
<!-- box: map/default (224px, 3 rows) -->

@left Edain
@right Brigid
**Edain:** {font_0}あなたは･･･やっぱりお姉さま！
ブリギッド姉様ですね
私です､妹のエーディンです！‖

どうか､思い出して下さい
<!-- lit: You are… I knew it, my elder sister! Sister Brigid, isn't it. It's me, your younger sister Edain! Please, remember. -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: How do you know my name… and what's more, your face looks just like mine. …Edain… I feel I've heard that name somewhere… -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: I am your twin younger sister. When you were five, you were carried off by pirates. I have been searching for you ever since. -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: But I can't believe it all of a sudden. Have you any proof? -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: Then please try drawing this bow. -->
**Brigid:** {pause 16}うん？　ずいぶん立派な弓だが､
それがどうした
‖‖

引けばいいのか････こ､これは
･･･どうした事だ･･･
‖

！･･･私の中に
何か不思議な力が満ちてくる･･･
記憶が･･･よみがえる･･･‖

ああ･･･むねが熱くなるわ･･･
エーディン､あなたはエーディン
･･･私の妹･･･‖
<!-- lit: Hm? A very fine bow, but what of it? I just draw it, do I?… Th-this is… What is this… …! Something strange is filling me. Memories… are returning… Ah… my chest is burning… Edain, you are Edain… …my sister… -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: Thank goodness… you remember. That bow is Yewfelle, the god-bow handed down in our family. It is said that only one of the direct line can handle a god's weapon. In our family, that is you alone, Sister Brigid. That is surely the best proof. -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: Edain… Ah… let me see your face properly… Is Father well? And my brother… Andrei… -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: I have so much to tell you as well… Sister… -->
{wait_press}

### Battle Lachesis-Eldigan
<!-- trigger: Not played -->

#### `UnusedLachesisEldiganBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh03
<!-- speaker: Eldigan -->
{font_0}ラケシス､待て！
お前とは戦いたくないのだ！！
<!-- lit: Lachesis, wait! I don't want to fight you!! -->
{wait_press}
