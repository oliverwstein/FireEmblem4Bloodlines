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
<!-- lit: Chagall, the king who had lost Augusta, moved the court to Madino Castle in the north.
‖ In keeping with the promise with Eldigan, Sigurd did not pursue this. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: The marker clears; Chagall's portrait fades out and Sigurd's fades in. -->
{font_0}アグスティ城で兵を休めながら､
エルトシャンとの約束を果たすため‖

シグルドはアグスティ返還の交渉を
ねばり強く続けた｡‖
<!-- lit: While resting the troops at Augusta Castle, in order to fulfill the promise with Eldigan,
‖ Sigurd persistently continued negotiations for the return of Augusta. -->

しか⅛し､バーハラからの回答はいつも
そのままアグスティにとどまり､‖

住民を統治せよというものだった｡
<!-- lit: But the answer from Belhalla was always the one that said to remain just so in Augusta,
‖ and govern the inhabitants. -->
‖

<!-- direction: Sigurd's portrait fades out. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

半年がすぎる間に
グランベルから派遣された役人たちが､‖

アグストリアの国土を
わがもの顔にのし歩くようになった｡‖
<!-- lit: While half a year passed, the government officials dispatched from Grannvale
‖ came to swagger about Augustria's land with an air of owning it. -->

アグストリアの民の不満は､
少しずつふくれあがっていった｡‖

やがて､シグルドが恐れていた
あらたな戦いが始まった｡‖
<!-- lit: The discontent of Augustria's people swelled little by little.
‖ Before long, the new war that Sigurd had feared began. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Chagall's portrait fades in and a marker runs back from Madino to Augusta on the second line; Sigurd's portrait fades in on the last box. -->
{font_0}マディノで兵をととのえたシャガールが
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [122, 4]}{pause 12}{wmm [204, 108], WMM_Slot0, WMM_MadinoToAgusti}王都アグスティを取り戻そうと､‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [150, 96]}{pause 4}{font_0}シグルドに戦いを挑んできたのだ｡
<!-- lit: Chagall, who had readied his troops at Madino, in order to take back the royal capital Augusta,
‖ had come challenging Sigurd to battle. -->
‖

<!-- direction: Chagall's portrait fades out and the marker clears; the camera pans north, toward Orgahil, and Sigurd's portrait slides up and to the right. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Dobar's portrait fades in as the first box ends and fades out after it. -->
{wm_move_portrait WM_PortraitSlot2, [150, 96]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [152, 94]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [154, 92]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [156, 91]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [158, 90]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [161, 89]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [164, 88]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [167, 87]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [169, 86]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [172, 85]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [174, 84]}{pause 4}{font_0}マディノの北では､
悪名高いオーガヒルの海賊が{wm_load_portrait WM_PortraitSlot3, PortraitDobar}{wm_fade_in_portrait WM_PortraitSlot3, [108, 8]}‖

戦に乗じて､動きはじめている｡
<!-- lit: In the north of Madino, the infamous pirates of Orgahil,
‖ taking advantage of the war, have begun to move. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{scroll}

{font_0}バーハラからの命令は､
アグスティ城を死守せよと告げていた｡‖

出陣するシグルドの心は重かった｡
<!-- lit: The orders from Belhalla told him to hold Augusta Castle to the death.
‖ The heart of Sigurd, going forth to battle, was heavy. -->
‖

<!-- direction: Eldigan's portrait fades in after the first box. -->
マディノの南西､シルベール城には
エルトシャンの軍がひかえている｡{wm_load_portrait WM_PortraitSlot1, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot1, [64, 48]}‖

{font_0}この戦いは､
友を裏切るものになるかもしれない｡‖

シグルドはこの時
アグストリアの北の果てで､‖

歴史をも変える戦いに臨もうとしていた｡
<!-- lit: At Sylvale Castle, southwest of Madino, Eldigan's army stands ready.
‖ This battle may become one that betrays a friend.
‖ At this time Sigurd, at the northern edge of Augustria,
‖ was about to face a battle that would change even history. -->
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
<!-- lit: Is the deployment of the army finished? We haven't been noticed by them {contempt}, I trust? Good, then advance as arranged.
‖ Augusta, we will take back. It is the last chance! -->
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
<!-- lit: Them {contempt}, in my [ARC] country, squatting there so carefree…
‖ … Just you wait now. I'll make them wear a howling face {idiom: humiliated}!
‖ Jacobi! Is the swordsman Jacobi here?! -->
‖

{left}
@left Jacobi
<!-- direction: Jacobi's portrait appears on the left. -->
俺に用か･･･
<!-- lit: You have business with me…? -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}その腕､見せてもらう時がきた
この城を守ってくれ
<!-- lit: That skill, the time has come to have you show it to me. Defend this castle. -->
{wait_press}
**Jacobi:** {scroll_all}
承知した･･･つまらぬ仕事だが金の為だ
このいかずちの剣の恐ろしさ
･･･たっぷりとみせてやろう\
<!-- lit: Understood… It's a dull [ARC] job, but it's for the money. The terror of this Boltblade… I will show you plenty of it. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}それは心強い､頼ん⅛だぞジャコバン
‖‖

{left}{close_box}{unload_portrait}
**ChagallCh03:** {pause 16}あとはシルベールにいるエルトシャンか
･･･奴め､どう動くか･･･{wait_press}
<!-- lit: That is reassuring; I'm counting on you, Jacobi.
‖ And as for the rest, Eldigan in Sylvale, is it? … That fellow, how will he move… -->

### Sylvale: Eldigan Hears
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Soldier2
@right EldiganCh01
**Soldier2:** {font_0}エルトシャン様､大変です
マディノ城が兵をあげました！
<!-- lit: [POL] Eldigan-sama, it's terrible! Madino Castle has raised troops! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}なに､シャガール陛下が！？
くそっ･･･なんと早まったことを！
王都に帰れる日も近いというのに･･･‖‖

くっ･･･俺は､
シグルドとは戦うわけにはいかぬ
いったいどうすれば･･･{wait_press}
<!-- lit: What, His Majesty Chagall?! Damn… what a rash thing to do! And the day we can return to the royal capital is also near, yet…
‖ [gritted] … I, with Sigurd, cannot [ARC] go so far as to fight. Just what should I do… -->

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
<!-- lit: [POL] Chief {pirates}, it seems a war is starting off to the south. [CAS] This, now, has become interesting.
‖ [POL] In this opening, let us take the villages.
‖ Until now, Augustria's armed forces were there and we couldn't put out hand or foot, but now it's easy stuff {slangy}. -->
**Brigid:** {pause 16}お黙り､ドバール！
こそ泥のまねなんか⅛したら､
あたしが承知しないよ！‖‖

あたしは､そんなケチな仕事は
しない信条なんだ
‖

義賊でならした､
オーガヒルの海賊の名が泣くよ！
<!-- lit: Be quiet, Dobar! If you go and act the sneak thief, I won't stand for it! {feminine}
‖ I {feminine} have a creed of not doing petty work like that.
‖ The name of the pirates of Orgahil, renowned as chivalrous thieves, will weep! -->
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
<!-- lit: [CAS] Damn it, the precious treasure, we're to watch it biting a finger {idiom: helplessly}?! The Chief {pirates} is soft! -->
**Pisear:** {pause 16}まあ､落ちつけ､ドバール
俺にかんがえがある
‖‖

あの女はな､死んだおか⅛しらの
ホントの娘じゃねぇんだ
‖

ガキのころにひろわれて､
この島でおか⅛しらに育てられたんだよ
<!-- lit: [CAS] Now, calm down, Dobar. I've got a thought.
‖ That woman, you see, isn't the dead Chief {pirates}'s real daughter.
‖ She was picked up when she was a brat, and raised on this island by the Chief {pirates}. -->
‖

ヤツはそれも知らずに
後を継いだつもりでいるが
なに､気にするこたぁない‖

俺達だけで､お宝をいただこうぜ
<!-- lit: [CAS] That one {contempt} doesn't know even that, and has the intention of having succeeded him, but, well, no need to mind it.
‖ Just we ourselves, let's take the treasure. -->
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
<!-- lit: [POL] Sigurd-sama! It's terrible!! King Chagall's army is surrounding this castle. -->
**Sigurd:** {pause 16}なに！　ばかな･･･
もうすぐ我々も国に帰るというのに
なぜ戦う必要があるのだ‖‖

エルトシャンはいったい･･･
<!-- lit: What! Absurd… Soon we, too, will return to our country, and yet why is there a need to fight?
‖ Eldigan, just what… -->
‖

<!-- speaker: Oifey -->
**YoungOifey:** そのうえ､混乱に乗じて
オーガヒルの海賊まで動き出しました
<!-- lit: [POL] On top of that, taking advantage of the confusion, even the pirates of Orgahil have started to move. -->
**Sigurd:** {pause 16}そうか･･･やむをえない
出陣しよう
<!-- lit: I see… It can't be helped. Let us go forth to battle. -->
{wait_press}{left}{scroll_all}

@swap left Deirdre
<!-- direction: Deirdre's portrait loads on the left. -->
あなた･･･また戦いなのですか
<!-- lit: [POL] Dear {loving}… is it a battle again? -->
**Sigurd:** {pause 16}うむ､ディアドラ
すまないが､今度ばか⅛りは
きみをつれて行けない‖‖

生まれたばか⅛りのセリスを
おいてはいけないからね
<!-- lit: Yes, Deirdre. I'm sorry, but just this time, I can't take you {familiar} with me.
‖ Because I can't leave behind Seliph, who has only just been born, you see. -->
‖

**Deirdre:** はい･･･
<!-- lit: Yes… -->
**Sigurd:** {pause 16}そんな不安そうな顔をするな
ぼくはすぐに戻る､約束するよ
‖‖

そうだ､シャナン､おまえに頼む
ディアドラとセリスを守ってやってくれ
<!-- lit: Don't make such an anxious face. I will return soon, I promise.
‖ That's right, Shannan, I ask you {direct}. Protect Deirdre and Seliph. -->
‖

@swap left YoungShannan
<!-- direction: Shannan's portrait replaces Deirdre's on the left. -->
<!-- speaker: Shannan -->
うん！　大丈夫だよ
ぼくがディアドラを守ってあげるから
シグルドは安心して行っていいよ\
<!-- lit: Yeah! It's all right! Because I will protect Deirdre, Sigurd can go with an easy mind. -->
**Sigurd:** {pause 16}はは､シャナンはいつも元気がいいな
<!-- lit: Haha, Shannan is always in good spirits, isn't he. -->
‖‖

@swap left Deirdre
<!-- direction: Deirdre's portrait replaces Shannan's on the left. -->
**Sigurd:** ディアドラ､これでおまえも
少しは気がまぎれるだろう‖

心配するな
これが永久の別れじゃないだろう
<!-- lit: Deirdre, with this, even you {direct} will have your mind diverted a little, I expect.
‖ Don't worry. It isn't an eternal parting, I expect. -->
‖

**Deirdre:** シグルド様･･････
<!-- lit: Sigurd-sama…… -->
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
<!-- lit: [CAS] Oh! So this is the Bragi Tower. [cheeky] My thief's soul has started to itch. I wonder if there isn't something good… -->

### The Voice
#### `DewBragiTower2`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Dew's box opens on the left, with no portrait. -->
<!-- speaker: Dew -->
{left}{open_box}{font_0}んー､なんにもないなぁ
あっちはどうかな･･･
‖

･･･だめだなぁ､何もない･･･
<!-- lit: [CAS] Hmm, there's nothing at all. How about over there…
‖ …No good, there's nothing… -->
<!-- direction: A then a second box opens on the right, with no portrait. -->
<!-- speaker: Voice -->
{right}{pause 16}{open_box}･･･お前はだれだ･･･
<!-- lit: … You {direct}, who are you… -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
え･･･！？
<!-- lit: Eh…?! -->
<!-- speaker: Voice -->
{right}{pause 16}･･･ブラギの塔に何用だ･･･
<!-- lit: …What business at the Bragi Tower… -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
きこえないフリしよ･･･
<!-- lit: [CAS] I'll pretend I can't hear… -->
<!-- speaker: Voice -->
{right}{pause 16}･･･聖地を侵す者は許さない
去れ･･･！
<!-- lit: …One who violates holy ground will not be forgiven. Depart…! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
ひぇー！！　お許しくださーい！
<!-- lit: [POL] Eeek!! Please [HON] forgive me! -->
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
<!-- lit: [CAS] [sigh] Phew, I was startled… …Huh? A sword is lying in a place like this.
‖ Hmm, glancing around… …I'll take it. -->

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
<!-- lit: [POL] Sigurd-sama, King Chagall's figure is nowhere to be found. -->
**Sigurd:** {pause 12}そうか･･･{pause 8}おそらく､
シルベールへ逃げたのだろう
あの城には､エルトシャンがいる‖‖

彼のクロスナイツが
アグストリア最後の戦力だ
‖

このまま､
剣をおさめてくれればいいのだがな･･･
<!-- lit: I see… Most likely, he fled to Sylvale, I expect. In that castle, Eldigan is.
‖ His Cross Knights are Augustria's last fighting strength.
‖ If, just as it is, he would kindly sheathe his sword, that would be good, but… -->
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
<!-- lit: [POL] Sigurd-sama, Father Claude of Edda has come [HON]. -->
**Sigurd:** {pause 16}なに！？　クロード様が･･･
すぐにお通ししてくれ
<!-- lit: What?! Claude-sama…! Show him in [HON] at once. -->
{wait_press}{left}{scroll_all}

@swap left Claude
シグルド公子､久しぶりですね
あなたにお話があってまいりました
実は国で大変な事がおこったのです\
<!-- lit: [POL] Young Lord Sigurd, it has been a long time, hasn't it. I have come because I have something to tell you {neutral}. In truth, a terrible thing has occurred in the country. -->
**Sigurd:** {pause 16}これはクロード様､
いったい何があったというのです？
<!-- lit: [POL] Well now, Claude-sama, just what is it that has happened, you say? -->
{wait_press}{play_sfx2b $E0}{pause 30}{play_song $69}\
**Claude:** {scroll_all}
クルト王子が遠征の帰路､
何者かによって殺害されました
<!-- lit: Prince Kurth, on the road home from the expedition, was murdered by someone. -->
**Sigurd:** {pause 16}えっ！？　まさか･･･
いったい誰がクルト様を！
<!-- lit: Eh?! Surely not… Just who killed Kurth-sama! -->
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
<!-- lit: Lord Byron was always [HON] at Kurth-sama's side…
‖ [POL] But from the day the prince was murdered, his figure cannot be seen. It is hard to say, but…
‖ the suspicion of the prince's murder falls on Lord Byron… that is, on your {neutral} father… -->
**Sigurd:** {pause 16}なっ､なんですって！？　そんなバカな！
<!-- lit: [POL] Wh-what are you saying?! Such a ridiculous thing! -->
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
<!-- lit: [POL] In the country, ill [ARC] rumors of various kinds are going about.
‖ Among them, even that you {neutral} and Lord Byron, in collusion, killed the prince…
‖ His Majesty, too, from so much heartache, has collapsed [HON]. -->
**Sigurd:** {pause 16}父は王子に最も信頼されておりました
その父が王子を亡き者にして
いったいなんの得があるのでしょう‖‖

うたがうべきは反王子派と言われている
レプトール､ランゴバルトの
両公爵ではないのですか‖
<!-- lit: [POL] My father was most trusted by the prince. That father, having done away with the prince, what on earth would be the gain?
‖ Those to be suspected, are they not the two dukes, Reptor and Lombard, who are said to be the anti-prince faction? -->

**Claude:** 私もそう思います
しか⅛し証拠がないのです
‖

今や宮廷はレプトール派によって
占められております
<!-- lit: [POL] I think so too. But there is no proof.
‖ By now the court has been occupied by Reptor's faction. -->
**Sigurd:** {pause 16}陛下の側近であるアルヴィス卿の
おかんがえはどうなのです
<!-- lit: [POL] As for the thinking [HON] of Lord Arvis, His Majesty's close aide, how is it? -->
{wait_press}
**Claude:** {scroll_all}
あの方のおかんがえは良くわか⅛りません
あなたに敵意はないと思いますが
しか⅛し味方かどうかは･･･\
<!-- lit: [POL] That person [HON] {=Arvis}'s thinking, I do not understand well. I think he bears you {neutral} no hostility, but whether he is an ally… -->
**Sigurd:** {pause 16}そうですか･･･私も父が心配です
‖‖

今すぐにでも国に戻りたいのですが
陛下から､この地を守るように
言われている為､それもかないません‖

クロード様､
私はどうすればよいのでしょう
<!-- lit: [POL] I see… I, too, am worried about my father.
‖ Even right now I would like to return to the country, but because I have been told by His Majesty to guard this land, that, too, cannot be done.
‖ Claude-sama, what should I do? -->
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
<!-- lit: [POL] From now I intend to go to the Bragi Tower on the isle to the northwest.
‖ In that holy tower, if I, a scion of Bragi, pray, all the truth will become clear.
‖ I intend to tell His Majesty everything. Young Lord Sigurd, please [HON] be at ease. -->
@swap right Tailtiu
<!-- direction: After Claude's last line, then Tailtiu's portrait loads on the right. -->
クロードさまぁ､
ごちゃごちゃ言ってないで早くいこうよ
あたし､たいくつしちゃった{wait_press}{left}{scroll_all}
<!-- lit: Claude-saama, stop jabbering and let's hurry up and go. I've gotten bored. -->

@swap left Sigurd
<!-- direction: Sigurd loads on the left. -->
あれ？　きみはフリージ家のティルテュ
どうしてクロード神父と？
<!-- lit: Huh? You {familiar} are Tailtiu of the house of Frisia. Why are you with Father Claude? -->
**Tailtiu:** {pause 16}だって神父様一人じゃ､心配でしょ？
あたしが守ってあげるの
<!-- lit: [CAS] Because, with just Father-sama alone, you'd worry, wouldn't you? I will protect him. {feminine} -->
{wait_press}
**Sigurd:** {scroll_all}
でもきみはレプトール公爵の娘なのに･･･
<!-- lit: But you {familiar} are Duke Reptor's daughter, and yet… -->
**Tailtiu:** {pause 16}あたし､むずか⅛しいことはわかんない
でも､神父様は大好き！
<!-- lit: [CAS] I don't understand difficult things. But I like Father-sama very much! -->
‖‖

@swap right Claude
<!-- direction: Claude loads on the right. -->
どうも･･･この子には困ります
･･･いずれにしても真実が分か⅛り次第､
あなたの軍に合流します‖

一緒に国にかえりましょう
<!-- lit: [POL] Honestly… this child is troubling to me. …In any case, as soon as the truth is known, I will join your {neutral} army.
‖ Let us return to the country together. -->
‖

**Sigurd:** わか⅛りました､クロード様
どうかよろしくおねがいします
<!-- lit: [POL] Understood, Claude-sama. Please, I ask this of you favorably {set phrase}. -->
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
<!-- lit: Shannan, Sigurd-sama has [HON] taken down Madino Castle, it seems [SAY]. {feminine} I will go and meet [HON] him once. -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だめだよ､ディアドラ
外はまだ危ないよ
それにセリスはどうするの{wait_press}
<!-- lit: You can't, Deirdre. Outside is still dangerous. And besides, what will you do about Seliph? -->
**Deirdre:** {scroll_all}
だからセリスの事を
あなたにおねがいしたいの
<!-- lit: That is why, Seliph's matter, I want to ask of you {neutral}. {feminine} -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}やだよ､ぼく
赤ちゃんの面倒をみるなんて
男のすることじゃないもん{wait_press}
<!-- lit: [CAS] I don't want that, me. Looking after a baby, and such, isn't what a man does, so there {childish}. -->
**Deirdre:** {scroll_all}
お願い､すぐに戻るから
ね､シャナン､お願いだから･･･
<!-- lit: Please, since I'll be back right away. Please, Shannan, since I'm begging you… -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ちぇ､わかったよ
いいよ､行ってきなよ
でもすぐに戻るんだよ{wait_press}
<!-- lit: [CAS] [annoyed] All right, understood. It's fine, go and come back. But you're to return right away, I tell you. -->
**Deirdre:** {scroll_all}
ありがとうシャナン､
セリス､ごめんね､
すぐに帰ってくるからね{wait_press}
<!-- lit: Thank you, Shannan. Seliph, I'm sorry. I'll be back right away, you see. -->

### Seize Madino: Manfroy
<!-- setting: EXT. AGUSTI — MAP -->

#### `MadinoSeized4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Deirdre
@right PortraitDialogueManfroy
{font_0}･･･ようやく見つけた
･･･シギュンの娘よ･･･
<!-- lit: …At last I have found you… Daughter of Sigyn… -->
{wait_press}
**Deirdre:** {scroll_all}
え､あなたはだれ？
･･･どうして母さまのなまえを･･･
<!-- lit: Eh? Who are you {neutral}? …Why Mother {-sama}'s name… -->
**Manfroy:** {pause 16}ククッ･･･
おまえは今から生まれ変わる･･･
‖‖

わが暗黒魔法によって
全ての記憶を失い､ある男の妻になる･･･
‖

それがおまえの運命じゃ､
あきらめよ･･･
<!-- lit: [ARC] [sinister] …You {direct} will be reborn from now…
‖ By my dark magic, you will lose all your memories and become the wife of a certain man…
‖ That is your {direct} fate; give it up… -->
‖

**Deirdre:** な､なにをするの！？　･･･やめて！！
･･･ああっ･･･シグル･･･ド･･･さま･･･
<!-- lit: Wh-what are you doing?! {feminine} …Stop!! …Ah… Sigu… rd… sama… -->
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
<!-- lit: What were you doing, Eldigan?! While you {contempt} were dawdling, even Madino was taken, wasn't it!
‖ So then, you {contempt}, in communication with the enemy, intend to ruin the country? -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}陛下･･･{pause 8}そこまで言われるのか！
<!-- lit: Your Majesty… you go so far as to say that [HON]?! -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
なんだ､不満だというのか？
‖

父上から受けた恩も忘れて､
のらりくらりと時間をかせぐような奴に､
騎士としての扱いなどできるか！\
<!-- lit: What, are you saying you are dissatisfied?
‖ A fellow who, forgetting even the favor received from Father {-ue}, buys time evasively like that, can I give such a one treatment as a knight and the like?! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}もはや何を言ってもむだのようです
わか⅛りました､
シャガール陛下､われらは出撃します‖‖

私も誇りあるアグストリアの聖騎士
どうせ滅びるなら戦って滅びたい
‖

陛下､
後のことはよろしくおねがいします
<!-- lit: [POL] It seems it is useless now, whatever I say. I understand. Your Majesty Chagall, we will sortie.
‖ I, too, am a Holy Knight of Augustria, with pride. If we are to perish anyway, I want to perish fighting.
‖ Your Majesty, as for what comes after, I ask your favor {set phrase}. -->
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
<!-- lit: At last the time to sortie has come. Even meeting you all alive, this may be the last [ARC] of it.
‖ The loyal devotion you {direct} have shown until now, I will never forget.
‖ This is a battle staking the survival or ruin of our homeland. Fight to the full, as knights. Cross Knights, sortie! -->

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
<!-- lit: Eldigan {contempt}, finally sortied, has he. Putting on airs…
‖ You who remain, make firm the castle's defense! From now, your {direct} command I will take. -->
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
<!-- lit: Eldigan, I beg you! Withdraw your sword! I don't want to fight you {direct}!
‖ The promise to return Augusta, even staking my life, I will show it fulfilled. Only for a little while longer, believe in me! -->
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
<!-- lit: …Sigurd, I'm sorry. Say nothing more.
‖ From here on, together as knights, we will only fight a battle that is not shameful.
‖ Now, I'm going, Sigurd! My demon sword Mystletainn, will it be beaten by you {contempt}?! -->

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
<!-- lit: [POL] Elder brother {-ue}! It's me, Lachesis!! Please [HON] stop the meaningless fighting now.
‖ Will you betray Sigurd-sama?! Is betraying a friend a knight's pride?
‖ Elder brother {-ue}! Believing in Sigurd-sama, even for just a little while longer, please refrain from fighting. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** ラケシス････､{pause 8}そんなに泣かないでくれ
もう他に手だてがないのだ
‖‖

シャガール様を失えば､
アグストリアは滅亡してしまう
<!-- lit: Lachesis…, don't cry so much. There is no other means anymore.
‖ If we lose Chagall-sama, Augustria will end up perishing. -->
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
<!-- lit: [POL] No, elder brother {-ue}. If only Chagall-sama would withdraw [HON] the army…
‖ Sigurd-sama has no intention [HON] of continuing the fighting.
‖ Please, I beg you. The words of elder brother {-ue}, who leads the Cross Knights, Chagall-sama also cannot ignore, surely. -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}･･････{pause 8}わかった､{pause 8}ラケシス
もう一度､陛下を説得してみよう
‖‖

同じ命をかけるなら､
不本意な戦にではなく友の為に戦うのが
騎士の生き方だろう‖

ラケシス･･･
この剣をおまえにやろう
<!-- lit: …I understand, Lachesis. Once more, I will try to persuade His Majesty.
‖ If we are to stake the same life, to fight for a friend, not in an unwilling war, is a knight's way of life, I expect.
‖ Lachesis… this sword, I will give you {direct}. -->
‖

**Lachesis:** これは､大地の剣！？
･･･兄上！　まさか！！
<!-- lit: This is the Sword of the Earth?! …Elder brother {-ue}! Surely not!! -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}俺に万が一のことがあれば､形見と思え
ラケシス､死ぬなよ！
<!-- lit: If, by one in ten thousand, something should happen to me, think of it as a memento of the dead. Lachesis, don't die! -->
{wait_press}
**Lachesis:** {scroll_all}
{right}{close_box}{unload_portrait}
**Lachesis:** ああっ､待って！　エルト兄様！！
<!-- lit: Ah, wait! Elder brother {-sama} Eld!! -->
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
<!-- lit: [POL] Your Majesty, further fighting than this is meaningless. Please [HON] withdraw the troops.
‖ Augusta will, some day, without fail, return to Your Majesty's hand [HON]. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 12}エルトシャン､{pause 8}貴様！
今ごろ戻ってきて､何をほざくか！
{pause 8}やはり敵に内通していたのだな！‖‖

誰か､{pause 8}その裏切り者をひっとらえろ！
首をはねて､さらし者にしてくれるわ！
<!-- lit: [RUD] Eldigan, you {contempt}! Coming back now, what do you spout?! As I thought, you were in secret communication with the enemy!
‖ Someone, seize that betrayer! Cut off his head and put him on display! -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** やはりムダだったか･･･残念だが､
アグストリアもこれまでだな･･･
<!-- lit: So it was futile after all… Regrettably, Augustria, too, ends here… -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}ふっ､バカなやつめ､
かんねんしおったか
よし､かまわぬ､ここで切れ{wait_press}
<!-- lit: [wry] That foolish fellow {contempt}, has he resigned himself? Good, I don't mind [ARC]; cut him down here! -->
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
<!-- lit: Why, why was it that Eldigan had to be killed…? What on earth am I fighting for? -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様､どうか､
ご自分をおせめになりませんように
‖‖

今は､エルトシャン様の遺志をくんで､
アグストリアの民のために､
一日も早く平和を取り戻してください{wait_press}
<!-- lit: [POL] Sigurd-sama, please, so that you do not blame yourself [HON].
‖ Now, taking in the dying will of Eldigan-sama, for the sake of Augustria's people, please restore peace even one day sooner. -->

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
<!-- lit: Travant, the preparations of the dragon knightly order are finished, I trust? -->
<!-- speaker: Travant -->
**YoungTravant:** {pause 8}心配いらぬ､もらった金の分は働く
<!-- lit: There is no need to worry [ARC]; I will work for the portion of the money I received. -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
ふん､気のきかぬ家臣どもより､
金で働く傭兵のほうが､
よっぽど役に立つではないか‖

しっか⅛りたのむぞ！
<!-- lit: [scornful] Sellswords who work for money are far more useful, aren't they, than retainers {derogatory plural} who cannot take a hint [ARC]?
‖ I'm counting on you, firmly! -->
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
<!-- lit: Hurry, Augustria is right before our eyes!
‖ This time's enemy is Grannvale. Fight to your heart's content, and make the name of the Kingdom of Thracia resound to the world! -->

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
<!-- lit: [annoyed] Papillon {contempt}, has botched it? Is this about the time to pull out? I have no obligation to die together with Augustria.
‖ Farewell, foolish King Chagall. -->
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
<!-- lit: [POL] Sigurd-sama, please do not lose heart [HON].
‖ And, at such a time as this, I am sorry, but Shannan seems to have come from Augusta's castle.
‖ He says there is something he wants to tell [HON] the duke's son… -->
{wait_press}
**Sigurd:** {scroll_all}
<!-- direction: Shannan's portrait replaces Oifey's on the right. -->
シャナンが･･･？
<!-- lit: Shannan…? -->
@swap right YoungShannan
<!-- speaker: Shannan -->
シグルド､ごめん､ごめんなさい
<!-- lit: Sigurd, I'm sorry, I'm sorry. -->
{wait_press}
**Sigurd:** {scroll_all}
どうした､泣いていてはわからない
何があったんだ
<!-- lit: What's wrong? If you're crying, I don't understand. What happened? -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ディアドラが出かけたまま帰らないんだ
シグルドに会いに行くって
出かけたまま･･･‖‖

ごめん､ぼくが守る約束だったのに
<!-- lit: Deirdre went out and just stayed that way, she doesn't come home. She said she was going to meet Sigurd. Just went out and…
‖ I'm sorry, even though I was the one who promised to protect her. -->
‖

**Sigurd:** なに！　ディアドラが！！
それでセリスは･･･
･･････私の息子はどうした？\
<!-- lit: What! Deirdre!! And so Seliph…? …What of my son? -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}セリスはぼくが預かって
{pause 32}ほら､ここにいる
でもディアドラは･･･{wait_press}
<!-- lit: Seliph, I'm taking care of, and look, he's here. But Deirdre… -->
**Sigurd:** {scroll_all}
･･･そうか･･･わかった
シャナン､おまえのせいじゃない
もう気にするな､ディアドラは私が探す\
<!-- lit: …I see… Understood. Shannan, it isn't your {direct} fault. Don't worry about it now; Deirdre, I will search for. -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だって､ぼくがもっと強く止めれば･･･
ごめんね､シグルド
<!-- lit: But, if I had stopped her more strongly… I'm sorry, Sigurd. -->
{wait_press}
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** {pause 64}ディアドラ･･･きみはいったいどこに･･･
<!-- lit: Deirdre… you {familiar}, just where… -->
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
<!-- lit: [CAS] Claude-sama, quick, quick!! Already, the prayer has finished, hasn't it?
‖ If you dawdle in a place like that, you'll be found by pirates and killed! {feminine} -->
**Claude:** {pause 16}はいはい､ティルテュ､今行きますよ
ブラギ神へのいのりで
全ての事実がわか⅛りました‖‖

やっぱり私が思っていた通りでしたよ
‖

それにね､失われていた聖遺物､
バルキリーの杖まで
見つけることができました‖

ほら､これをごらん
<!-- lit: [POL] Yes, yes, Tailtiu, I'm going now. Through the prayer to the god Bragi, all the facts have become known.
‖ It was just as I had been thinking, after all.
‖ And what's more, the lost holy relic, even the Valkyrie staff, I was able to find.
‖ [PLN] Look, behold [HON] this. -->
‖

**Tailtiu:** なあに､そのきたない杖？
<!-- lit: [CAS] What is that dirty staff? -->
**Claude:** {pause 16}･･･ティルテュ､
そんな事を言っては罰が当たりますよ
‖‖

この杖はね､死んだ人を
生き返らせる事ができる魔法の杖です
‖

聖者ブラギの子孫である
私だけが使えるのです
<!-- lit: [POL] …Tailtiu, if you say such things, punishment will strike.
‖ This staff, you see, is a magic staff that can make the dead return to life.
‖ Only I, who am a descendant of Saint Bragi, can use it. -->
‖

**Tailtiu:** ふーん
じゃあ､あたしの好きだった
おばあちゃまも生き返るの？\
<!-- lit: [CAS] Hmm. Then, my granny {-chama} that I liked, will she also come back to life? -->
**Claude:** {pause 16}ところがそうはいかないのです
いろいろと制約があって
だれでもという訳にはいきません‖‖

人間にはエーギルという
持って生まれた生命力があってね･･･
<!-- lit: [POL] However, it doesn't go that way. There are various constraints, and it can't be said to be just anyone.
‖ In humans there is a life force, called Aegir, that they are born possessing, you see… -->
‖

**Tailtiu:** ふぁーい･･･神父様の話は難しいから
あくびがでちゃうよ
‖

そんなことは､もうどうでもいいから
早く逃げようよ
<!-- lit: [CAS] Yaaawn… Because Father-sama's talk is difficult, I'm yawning, you know.
‖ Such things, I don't care about anymore, so let's flee quickly. -->
**Claude:** {pause 16}ええ､そうですね､逃げましょう
<!-- lit: [POL] Yes, that's right, isn't it; let us flee. -->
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
<!-- lit: [POL] Chief {pirates}! Augustria has lost, sir!
‖ The Grannvale lot {contempt} might attack over here too. What do we do? -->
**Brigid:** {pause 16}ドバール！　もとはといえば
お前達があたしに黙って
村をおそったからだろう‖‖

許さないよ！　お前達！！
<!-- lit: Dobar! If we go back to the origin, it's because you {direct} lot raided the villages without telling me, isn't it? {feminine}
‖ I won't forgive you! You {direct} lot!! -->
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
<!-- lit: [RUD] Make it moderate already!! Because we were being docile, you got conceited!
‖ You {direct} aren't the dead Chief {pirates}'s real daughter!
‖ A child crying alone on the ship we raided, the Chief {pirates} picked up and raised!
‖ That brat, as if a proper adult, giving orders to us, is laughable! -->
**Brigid:** {pause 16}な､なんだと･･･そんな････
<!-- lit: Wh-what did you say…? Such a… -->
{wait_press}
**Dobar:** {scroll_all}
<!-- speaker: Duvall -->
とにかく､おまえにはもう用はねえ
死んでもらうぜ
<!-- lit: [CAS] Anyway, I've no more use for you {direct}. I'll have you die. -->
**Brigid:** {pause 16}ちくしょう
そう､簡単にやられてたまるかい！
<!-- lit: [CAS] Damn it. That easy… I won't stand for being beaten! -->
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
<!-- lit: [RUD] You {coarse} lot, finish off that woman! Don't let her escape!
‖ Pisear, I'm going back to the castle, so. You {direct}, lead the subordinates {derogatory plural} and go ravage Augustria. -->

**Pisear:** おう､しょうちしたぜ！
<!-- lit: Right, understood! -->
{wait_press}

#### `OrgahilSpawn3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Pisear
<!-- direction: Pisear on the right. -->
{font_0}よし､橋をかけろ！
アグストリアは我らのものだ！！
<!-- lit: Good, lay the bridge! Augustria is ours!! -->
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
<!-- lit: The castle of the pirates {derogatory plural} has been overcome.
‖ Oifey, tell the entire army to gather. I'm worried whether everyone is safe. -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい､シグルド様
<!-- lit: Yes, Sigurd-sama. -->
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
<!-- lit: Good, to the entire army, I announce: seize the traitor Sigurd and his band!
‖ Them {contempt}, in conspiracy with Byron, killed Prince Kurth, and tried to make the kingdom their own!
‖ It is His Majesty's command [HON]! Show no quarter to those who turn their blades against the state!! -->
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
<!-- lit: [ARC] [sinister] Lombard, too, is brazen-faced…
‖ With his own hands killing the prince, and even wounding Byron who resisted, and yet,
‖ to be able to say it that far, how dare he. But Arvis {contempt}, taking advantage of His Majesty's deep trust,
‖ talked it around skillfully. Originally speaking, all of it is what that fellow planned, and yet,
‖ to smear that guilt, all of it, on the house of Chalphy, to think.
‖ [amused] Well, that's fine. We, as promised, if we can become the king of a country, that is enough.
‖ Those in the way must be made to vanish… -->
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
<!-- lit: What?! I'm a traitor, you say…?
‖ From Grannvale, a great army, to capture me, has come, you say?! -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･･やっと戦いが終わり､
ディアドラ様を捜そうと
言っていた矢先に･･･{wait_press}
<!-- lit: Sigurd-sama… the battle had finally ended, and at the very moment we were saying we would search for Deirdre-sama… -->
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
<!-- lit: [gritted] … Has His Majesty ended up believing the words of Reptor and the others [HON]?
‖ That Father {-ue} killed Prince Kurth, and such, did he truly believe [HON]?
‖ Ah, at least until Father Claude returned, I wanted him to be waiting.
‖ What have I been fighting for, even to the point of letting Eldigan die! -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･････
<!-- lit: Sigurd-sama…… -->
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
<!-- lit: [POL] Sigurd-sama, I am a knight of Silesse, I am called [HON] Manya.
‖ By the command [HON] of Queen Rahna, I have come [HON] to welcome [HON] Sigurd-sama.
‖ Please [HON] withdraw as far as Silesse for now. Until the time when you restore [HON] your honor, please [HON] wait for your chance in Silesse. -->
**Sigurd:** {pause 16}･･･シレジアのラーナ王妃が？
‖‖

祖国に裏切られた私を､
シレジアが救って下さるというのか‖
<!-- lit: …Queen Rahna of Silesse?
‖ Me, who was betrayed by my homeland, Silesse is saying that it will save [HON]? -->

**Manya1:** シグルド様､{pause 8}時間がございません
いずれグランベルの追撃も
始まるでしょう‖‖

天馬騎士団が､海をこえて､
シレジアまでお供いたします
<!-- lit: [POL] Sigurd-sama, there is no time. Sooner or later, Grannvale's pursuit, too, will probably begin.
‖ The Air Knightly Order will accompany [HON] you, across the sea, as far as Silesse. -->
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
<!-- lit: By Eldigan-sama's order, we will not join the fighting. Leave quickly! -->

### Talk Lex-Ayra
<!-- trigger: Talk: Lex → Ayra; if unmarried; not after Chulainn has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `LexAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Ayra
**Lex:** {font_0}よお､アイラ
<!-- lit: [CAS] Hey, Ayra. -->
**Ayra:** {pause 16}{font_0}レックスか･･･なにか用か
<!-- lit: Lex, is it… Is there some business? -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ちっ､あいかわらず無愛想なヤツだな
<!-- lit: [CAS] [annoyed] As ever, an unsociable fellow, aren't you. -->
**Ayra:** {pause 16}私はいそがしいのだ､
用がないなら行くぞ
<!-- lit: I'm busy. If there's no business, I'm going. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}まてよ､いいものを手に入れたから
おまえにやろうと思ったんだ
<!-- lit: Wait, since I got hold of something good, I thought I'd give it to you {direct}. -->
**Ayra:** {pause 16}{font_0}おくり物なら他の女にやれ
私はそんなものに興味はない
<!-- lit: If it's a gift, give it to another woman. I have no interest in such things. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ふふっ　これでもか？
<!-- lit: [amused] Even with this? -->
**Ayra:** {pause 16}{font_0}ん？　･･･あっ！　それは･･･
<!-- lit: Hm? …Ah! That is… -->
{wait_press}
**Lex:** {scroll_all}
{font_0}そうさ､勇者の剣とよばれる名剣だ
名前くらいはきいたことがあるだろう
<!-- lit: That's right, it's a famed sword called the Hero's Sword. You must have heard at least the name. -->
**Ayra:** {pause 16}{font_0}これが勇者の剣･･･
なんて美しい剣なんだ･･･
<!-- lit: This is the Hero's Sword… What a beautiful sword it is… -->
{wait_press}
**Lex:** {scroll_all}
気に入ってくれたようだな
じゃ受け取れ､ほらよっ
<!-- lit: [CAS] You seem to have taken a liking to it. Well then, take it—here! -->
**Ayra:** {pause 16}{font_0}あっ､待ってくれ､レックス！
‖‖

{left}{close_box}{unload_portrait}
<!-- lit: Ah, wait, Lex! -->
**Ayra:** {pause 16}{font_0}レックス･･･
<!-- lit: Lex… -->
{wait_press}

### Talk Chulainn-Ayra
<!-- trigger: Talk: Chulainn → Ayra; if unmarried; not after Lex has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ChulainnAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Chulainn
@right Ayra
**Chulainn:** {font_0}アイラ､この剣を持っていけ
<!-- lit: Ayra, take this sword with you. -->
**Ayra:** {pause 16}勇者の剣ではないか
なぜ私に？
おまえが自分で使えばいいものを{wait_press}
<!-- lit: Isn't this the Hero's Sword? Why to me? When you {direct} could just use it yourself, though. -->
**Chulainn:** {scroll_all}
大変な戦いになるという予感がする
お前のような戦い方をする剣士には
剣はいくつあっても邪魔にはなるまい‖

それで自分の身を守れ
俺も､おまえを助けてやれるとは
限らんからな\
<!-- lit: I have a premonition it will become a terrible fight. To a swordsman who fights in a way like you {direct}, swords, however many there are, will surely not [ARC] be a hindrance.
‖ With that, protect your own body. It's not necessarily so that I, too, can help you {direct}, so. -->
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
<!-- lit: [POL] Young Lord Sigurd! At last we've been able to meet, haven't we. -->
**Sigurd:** {pause 16}{font_0}クロード様！　ご無事でしたか！！
海賊におそわれたときいて
心配していたのです{wait_press}
<!-- lit: [POL] Claude-sama! Were you safe [HON]?! Having heard you were attacked by pirates, I had been worried. -->
**Claude:** {scroll_all}
{font_0}はい､ティルテュのおかげで
なんとか切りぬけられました
‖

それよりもシグルドどの
ブラギのいのりは成功しましたよ
<!-- lit: [POL] Yes, thanks to Tailtiu, I somehow managed to get through.
‖ More than that, Sigurd-dono, the prayer to Bragi was a success. -->
**Sigurd:** {play_sfx2b $E1}{pause 16}真実がわかったのですか！？
<!-- lit: [POL] Did you come to know the truth?! -->
{wait_press}{play_song $69}\
**Claude:** {scroll_all}
{font_0}ええ､やはりレプトール卿の陰謀です
彼はランゴバルトを使って
クルト王子を殺し‖

その罪をあなたの父上､
バイロン卿になすりつけたのです
<!-- lit: [POL] Yes, as expected, it is Lord Reptor's plot. He, using Lombard, killed Prince Kurth,
‖ and smeared the guilt on your {neutral} Father {-ue}, Lord Byron. -->
**Sigurd:** {pause 16}{font_0}やはりそうでしたか！
<!-- lit: [POL] So it was, as expected! -->
{wait_press}
**Claude:** {scroll_all}
{font_0}ええ､それに
イザークのマナナン王を殺したのも
レプトール卿の仕業でした‖

彼は
イザーク征服の口実が無くなるのを恐れ
密かにマナナン王を殺したのです\
<!-- lit: [POL] Yes, and in addition, the killing of King Mananan of Isaach, too, was Lord Reptor's doing.
‖ He, fearing that the pretext for conquering Isaach would disappear, secretly killed King Mananan. -->
**Sigurd:** {pause 16}{font_0}そうだったのか､
やはりすべてはレプトールのしわざ･･･
<!-- lit: So that's how it was. As expected, it was all Reptor's doing… -->
{wait_press}
**Claude:** {scroll_all}
{font_0}いや､彼の野望だけではありません
その背後には､実に恐ろしいものが
うごめいているようです‖

ブラギ神さえ見通せぬほどの
邪悪な意識が存在しています･･･
<!-- lit: [POL] No, it is not just his ambition. Behind it, something truly terrifying seems to be stirring.
‖ There exists an evil consciousness so great that even the god Bragi cannot see through [ARC] it… -->
**Sigurd:** {pause 16}邪悪な意識･･･
まさか暗黒教団が･･･
クロード様､それで､わが父上は！！{wait_press}
<!-- lit: An evil consciousness… Surely the dark cult… Claude-sama, then, my Father {-ue}?! -->
**Claude:** {scroll_all}
亡くなってはおられないようですが
生命の糸は今にも切れそうです･･･
<!-- lit: [POL] He does not seem to have died [HON], but the thread of life seems about to be cut at any moment… -->
**Sigurd:** {pause 16}父上が･･･そんな･･･
<!-- lit: Father {-ue}… such a thing… -->
{wait_press}
**Claude:** {scroll_all}
私は急いで王都に戻り
真実を国王陛下に申し上げます
‖

シグルドどのは待っていて下さい
軽はずみな行動はなりませんよ
<!-- lit: [POL] I will hurry back to the royal capital and tell [HON] His Majesty the King the truth.
‖ Sigurd-dono, please wait. Rash behavior must not be. -->
**Sigurd:** {pause 16}{font_0}はい､わかっております
‖‖

クロード様､
お願いします､父上の汚名を
どうかはらしてください‖
<!-- lit: [POL] Yes, I understand.
‖ Claude-sama, I beg you, my Father {-ue}'s stain on his name, please clear. -->

**Claude:** {font_0}はい､すべては神の御心のままに･･･
<!-- lit: Yes, everything, according to the will [HON] of god… -->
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
<!-- lit: Quan… there is something I want to apologize for, to you {loving}… {feminine} -->
**Quan:** {pause 16}{font_0}えっ？　どうしたんだエスリン
そんな深刻な顔をして
<!-- lit: Eh? What's the matter, Ethlyn? Making such a serious face. -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}これ･･･
<!-- lit: This… -->
**Quan:** {pause 16}{font_0}ん･･･！？
こ､これはゲイボルグの槍じゃないか！
どうしてきみが･･･{wait_press}
<!-- lit: Hm…!? Th-this is the Gae Bolg spear, isn't it! Why you {familiar}… -->
**Ethlyn:** {scroll_all}
{font_0}お父さまから預かっていたの
もし戦いが激しくなるようなら
あなたにわたすようにと\
<!-- lit: I had been entrusted with it by Father {-sama}. {feminine} If the fighting should become intense, to give it to you {loving}, he said. -->
**Quan:** {pause 16}{font_0}そうか､この槍があれば大助か⅛りだ
でもどうして今まで黙っていたんだ？
<!-- lit: I see, if we have this spear, it's a big help. But why have you been silent until now? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}この槍の言い伝えを
お父さまからきいたから･･･
ごめんなさい･･･\
<!-- lit: Because I heard this spear's legend from Father {-sama}… I'm sorry… -->
**Quan:** {pause 16}{font_0}･･･ゲイボルグにまつわる悲しい話か･･･
しか⅛し私は信じてはいない
そんなものは､ただの伝説さ{wait_press}
<!-- lit: …A sad story associated with Gae Bolg, is it… But I do not believe it. Such a thing is merely a legend. -->
**Ethlyn:** {scroll_all}
{font_0}でも･･･
<!-- lit: But… -->
**Quan:** {pause 16}{font_0}エスリン､私を信じろ
勝利はもうすぐだ
そしたら一緒にレンスターへ帰ろう‖‖
<!-- lit: Ethlyn, believe in me. Victory is soon at hand. Then let's return to Leinster together. -->

幼いアルテナを
いつまでも一人にしておけないからな
<!-- lit: Young Altena we can't leave alone forever, you see. -->
‖

**Ethlyn:** {font_0}はい･･･､でもキュアン･･･
たとえどのようなことになろうと､
わたしたちは一緒よね･･･\
<!-- lit: Yes… but Quan… even if whatever should come to pass, we'll be together, right… {feminine} -->
**Quan:** {pause 16}{font_0}ディアドラのことを
かんがえているのか･･･
大丈夫さ､彼女ならすぐに見つかるさ{wait_press}
<!-- lit: Are you thinking of Deirdre… It's all right, her, she'll be found soon. -->
**Ethlyn:** {scroll_all}
{font_0}うん･･･わたしもそう思いたいけど･･･
でも･･･
<!-- lit: Yes… I, too, would like to think so, but… but… -->
**Quan:** {pause 16}{font_0}エスリン？　泣いているのか
なにか悪い予感でもするのか？
<!-- lit: Ethlyn? Are you crying? Do you feel some bad premonition or other? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}二人はもう二度と
めぐりあえないような気がするの･･･
‖

あんなに愛しあってたのに､
どうしてなの･･･キュアン･･･
<!-- lit: I feel as if the two of them will never again be able to meet by chance… {feminine}
‖ Though they loved each other so, why is it… Quan… -->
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
<!-- lit: Who are you {direct}?! Why do you know my name? -->
{wait_press}
**Sigurd:** {scroll_all}
村人からきいた話だが
オーガヒル海賊の女頭目は
力を持たない人々を守ってくれたそうだ‖

きみのことだろう
<!-- lit: It's a story I heard from the villagers, but the female ringleader of the Orgahil pirates protected people who held no power, it seems [SAY].
‖ That would be you {familiar}, I expect. -->
**Brigid:** {pause 16}{font_0}そうか･･･
おまえがグランベルのシグルドか･･･
ならばしかたがない､殺すのなら殺せ{wait_press}
<!-- lit: I see… So you {direct} are Sigurd of Grannvale… Then it can't be helped; if you're going to kill, kill. -->
**Sigurd:** {scroll_all}
{font_0}ははは､
なにか思いちがいをしているようだな
私はきみを迎えに来たのだ‖

どうだろう､
われわれと共に来ないか
きみの力をか⅛してほしい\
<!-- lit: Hahaha, it seems you are under some misunderstanding. I came to welcome you {familiar}.
‖ How would it be? Won't you come with us? Your {familiar} strength, I want you to lend. -->
**Brigid:** {pause 16}私のようなものを迎えるというのか？
<!-- lit: Do you say you will welcome one like me? -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}そうだ､きみがほしい
<!-- lit: That's right, I want you {familiar}. -->
**Brigid:** {pause 16}{font_0}シグルド公子･･･､
変わった人だ･･･
<!-- lit: Young Lord Sigurd… you're an odd person… -->
{wait_press}

### Talk Midir-Brigid
<!-- trigger: Talk: Midir → Brigid; after Orgahil's army appears; if unmarried -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `MidirBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Midir
@right Brigid
**Midir:** {font_0}エーディン様･･･？
<!-- lit: Edain-sama…? -->
**Brigid:** {pause 16}{font_0}うん？　なんだおまえは？
私はおまえなど知らないぞ
<!-- lit: Hm? What are you {direct}? I don't know the likes of you {direct}. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}やはりエーディン様ではないのか･･･
でもこんなことって･･･
<!-- lit: So you are not Edain-sama after all… But such a thing… -->
**Brigid:** {pause 16}変なヤツだな
なにをごちゃごちゃ言っている
<!-- lit: [CAS] What a strange fellow. What are you jabbering on about? -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あなたの名は･･･
<!-- lit: Your {neutral} name… -->
**Brigid:** {pause 16}{font_0}ブリギッドだが･･･
<!-- lit: It's Brigid, but… -->
{wait_press}
**Midir:** {scroll_all}
{font_0}ブリギッド･･･美しい人だ･･･
<!-- lit: Brigid… a beautiful person… -->
**Brigid:** {pause 16}{font_0}な､なんだと！　からかっているのか！！
<!-- lit: Wh-what did you say?! Are you making fun of me?! -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あの方より美しい人がいたなんて
･･･信じられない･･･
<!-- lit: That a person more beautiful than that person [HON] {=Edain} existed… I can't believe it… -->
**Brigid:** {pause 16}{font_0}わ､わたしはもう行くからな･･･
<!-- lit: I-I'm going now, you see… -->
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
<!-- lit: [POL] You {neutral}… as I thought, elder sister {-sama}! It is Elder sister {-sama} Brigid, isn't it. It's me, your younger sister Edain!
‖ Please, remember. -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: How do you know my name… and besides, your {blunt} face is just like mine, isn't it. {feminine}
‖ …Edain… it seems something I have surely heard… -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: [POL] I am your {neutral} twin younger sister. [PLN] Elder sister {-sama}, at the age of five, was carried off by pirates. {feminine}
‖ [POL] I have been looking for you all along. -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: But I can't believe it suddenly. Is there some proof or something? -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: [POL] Then please try drawing this bow. -->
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
<!-- lit: Hm? A considerably splendid bow, but what of it.
‖ Should I just draw it?… Th-this is… What is this…
‖ !… Inside me, some strange power is filling… Memories… are returning…
‖ Ah… my chest is growing hot. {feminine} Edain, you {neutral} are Edain… my younger sister… -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: [POL] Thank goodness… you have remembered [HON], haven't you. That bow is the god's bow Yewfelle, handed down in our house.
‖ It is said [SAY] that the one who can handle a god's weapon is only a single person of the direct line.
‖ In our house, Elder sister {-sama} Brigid, it is only you {neutral}. {feminine} That would be the best proof of all, wouldn't it. -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: Edain… Ah… let me see your face properly… Is Father {-sama} well? {feminine}
‖ My younger brother… Andre… -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: [POL] I, too, have a lot I want to say. Elder sister {-sama}… -->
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
<!-- lit: [CAS] Has a war started again? How awful, isn't it.
‖ For us, neither Augustria nor Grannvale matters, you know.
‖ If you're going to wage a war, I'd want you to do it somewhere else. -->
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
<!-- lit: That the pirates of Orgahil would do such a cruel thing; what on earth has happened?
‖ We [ARC] had trusted that female ringleader, that Brigid or whatever she's called, though! -->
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
<!-- lit: [ARC] Ho ho, you've kindly come, haven't you. In thanks, I'll give you this sword.
‖ This, it's called a Wingclipper, you see: a magic sword that gives a sure kill to things that fly the sky.
‖ If you {archaic} can't use it, sell it, and that would be good. -->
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
<!-- lit: [CAS] Be careful. King Chagall, it's rumored [SAY], has hired Thracia's dragon knightly order, you know.
‖ Them {contempt}, every time a war breaks out, get hired by one side or the other, and kill whatever comes to hand, it's said [SAY].
‖ Just like hyenas that eat dead flesh… -->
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
<!-- lit: [ARC] Oh, you've kindly come [HON]. As a thank-you, one can hardly call it that, but this village's secret-tradition medicine I will present [HON].
‖ Now, drink [HON].
‖ How is it? Strength has come to fill your body, I expect. With this, you {direct}, too, can work more. -->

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
<!-- lit: [CAS] The Cross Knights are an elite knightly order led by Eldigan-sama. Their strength is said [SAY] to be the best on the continent. {feminine}
‖ Actually, you see, my boyfriend, too, is one of the Cross Knights. {feminine} [cheeky] Impressive, right? -->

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
<!-- lit: [groan] My boyfriend ended up dying in this war. {feminine}
‖ This, too, is the Grannvale army's… no, it's King Chagall's fault! {feminine} -->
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
<!-- lit: Ah, you've kindly come [HON]. If you drink this magic medicine, it would be good. Because the power of defense rises just a little. -->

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
<!-- lit: [POL] Oh, this is… have you come to help [HON] us?
‖ Now the people of this village, too, will be saved, sir.
‖ As a thank-you, one can hardly call it that, but I will present [HON] you with this magic staff.
‖ This, it's called a Restore staff, and can return the states of Sleep and Silence to normal.
‖ It will surely be of use [HON] to you, sir. -->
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
<!-- lit: No, Lachesis, I don't want to fight you {direct}! -->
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
<!-- lit: Sigurd. That the day would come to cross swords with you {contempt}, I did not think.
‖ But this too is a knight's fate. It can't [ARC] be helped, I expect. -->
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
<!-- lit: Do you want to become prey for this demon sword Mystletainn?
‖ Whoever does not want to die, do not come near me…! -->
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
<!-- lit: [RUD] So you were still alive, were you. Tenacious woman {contempt}! -->
**Brigid:** {pause 16}{font_0}ドバール！
あんただけは許さないからね！！
<!-- lit: Dobar! You {blunt} alone I won't forgive! {feminine} -->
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
<!-- lit: [smug] Even coming now, it's late. Eldigan is no more. -->
**Lachesis:** {pause 16}{font_0}にいさまはあなたのせいで･･･
ゆるせない･･･
<!-- lit: Elder brother {-sama}, because of you {neutral}… I can't forgive… -->
{wait_press}

#### `SigurdChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Sigurd
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}シグルドめ､
よくもわしをこけにしてくれたな！
<!-- lit: Sigurd {contempt}, how dare you make a fool of me [ARC]! -->
**Sigurd:** {pause 16}{font_0}シャガール王よ､
あなたは罪もない人を大勢殺し
そのうえ､エルトシャンまで･･･‖‖

なんという卑劣な男だ！
<!-- lit: King Chagall, you {neutral} killed many people without guilt, and moreover, even Eldigan…
‖ What a base man! -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}バカめ！　おまえに何がわかる！
死ねっ､シグルド！！
<!-- lit: [RUD] Fool! What do you {direct} know! Die, Sigurd!! -->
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
<!-- lit: [RUD] Wh… what, you {contempt} lot! I am the king of Augustria! Insolent wretches!
‖ Damn… I will punish you myself! -->
{wait_press}

### Battle Jacobi, Papillon, Dobar and Pisear
<!-- trigger: Combat: anyone vs Jacobi, Papillon, Dobar or Pisear; once each -->

#### `JacobiBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jacobi
{font_0}ふっ､くらえ！
いかずちの剣！
<!-- lit: [wry] Take this! Boltblade! -->
{wait_press}

#### `PapillonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Papillon
{font_0}ふふふ､
竜騎士団の恐ろしさ
思い知るがいい､覚悟しろ！{wait_press}
<!-- lit: [smug] Learn well the terror of the dragon knightly order; prepare yourself! -->

#### `DobarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dobar
<!-- speaker: Duvall -->
{font_0}くそっ､どいつもこいつも
役立たずばか⅛りだ！
<!-- lit: [RUD] Damn it, every single one of them is nothing but useless! -->
{wait_press}

#### `PisearBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pisear
{font_0}グランベル軍がなんだ！
オーガヒルの海賊の恐ろしさ
たっぷり楽しませてやるぜ！{wait_press}
<!-- lit: What is the Grannvale army! The terror of the Orgahil pirates, I will let you enjoy it to the full! -->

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
<!-- lit: M… my… Augustria… -->
{pause 200}\

### Death Dobar
<!-- trigger: Defeated: Dobar -->

#### `DeathQuote/Gen1EnemyNPC/Dobar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dobar
<!-- speaker: Duvall -->
{font_0}ちくしょう･･･
<!-- lit: Damn it… -->
{pause 200}\

### Death Eldigan
<!-- trigger: Defeated: Eldigan -->

#### `DeathQuote/Gen1EnemyNPC/EldiganCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}ゆるせ､
アグストリアの民よ･･････
<!-- lit: Forgive me, people of Augustria… -->
{pause 200}\

### Death Jacobi
<!-- trigger: Defeated: Jacobi -->

#### `DeathQuote/Gen1EnemyNPC/Jacobi`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jacobi
{font_0}む､無念･･･
<!-- lit: B-bitter regret… -->
{pause 200}\

### Death Papillon
<!-- trigger: Defeated: Papillon -->

#### `DeathQuote/Gen1EnemyNPC/Papillon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Papillon
{font_0}ううっ････
･･･トラキアに栄光あれ･･･！
<!-- lit: [groan]… …Glory be [ARC] to Thracia…! -->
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
<!-- lit: Damn… The Orgahil pirates couldn't possibly lose… -->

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
<!-- lit: [POL] You {neutral} are… just as I thought, elder sister {-sama}! Elder sister {-sama} Brigid, isn't it. It is me, your younger sister Edain!
‖ Please, remember. -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: [CAS] How do you know my name… And besides, your {blunt} face looks just like me.
‖ …Edain… Indeed, it feels like I have heard it before… -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: [POL] I am your {neutral} twin younger sister. [PLN] Elder sister {-sama} was carried off by pirates at the age of five. {feminine}
‖ [POL] I have been searching all this time. -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: However, I cannot believe it all of a sudden. Is there any proof or anything? -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: [POL] Then please try drawing this bow. -->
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
<!-- lit: Hm? It is quite a fine bow, but what of it?
‖ I just have to draw it?… Th-this is …what is happening…
‖ !… Inside me, some mysterious power is filling up… Memories… are reviving…
‖ Ah… my chest is growing hot… {feminine} Edain, you {neutral} are Edain …my younger sister… -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: [POL] Thank goodness… you remembered [HON]. That bow is the god's bow Yewfelle, handed down in our house.
‖ It is said that the one who can wield a god's weapon is only one person of the direct line.
‖ [PLN] In our house, elder sister {-sama} Brigid, it is only you {neutral}. {feminine} [POL] That is surely proof above all else. -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: Edain… Ah… let me see your face well… Is Father {-sama} well [HON]? {feminine}
‖ My younger brother… Andre… -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: [POL] I too have lots of things I want to talk about, elder sister {-sama}… -->
{wait_press}

### Battle Lachesis-Eldigan
<!-- trigger: Not played -->

#### `UnusedLachesisEldiganBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh03
<!-- speaker: Eldigan -->
{font_0}ラケシス､待て！
お前とは戦いたくないのだ！！
<!-- lit: Lachesis, wait! I do not want to fight you {direct}!! -->
{wait_press}
