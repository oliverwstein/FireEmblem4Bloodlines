# Chapter 2

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans west to Verdane. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Sigurd's portrait fades in on the second line and fades out after the last box. -->
{left}{font_0}ヴェルダン王国を制圧したシグルドは､
{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [160, 32]}{font_0}バーハラ城からの命令に従って‖

国境の城､エバンスの城主となり､
ディアドラを妻にむかえた｡‖
<!-- lit: Sigurd, who had subdued the Kingdom of Verdane, following orders from Belhalla Castle, became lord of the border castle Evans, and took Deirdre as his wife. -->

{wm_fade_out_portrait WM_PortraitSlot1}\

<!-- direction: The camera pans north; **Augustria lights up** on the second line. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}グランベルによるヴェルダン制圧は
{wm_highlight WMH_Agustria}{font_0}アグストリアに大きな混乱をもたらした｡‖
<!-- lit: The subjugation of Verdane by Grannvale brought great confusion to Augustria. -->

{font_0}アグストリアの諸公たちは､
強い反グランベルの意思を示し‖
<!-- lit: The lords of Augustria showed a strong anti-Grannvale will, and… -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}あくまでも和平を重んじた
アグストリアの賢王イムカは‖

何者かの手によって暗殺された｡
<!-- lit: The wise king of Augustria, Imcka, who to the very end valued peace, was assassinated at the hand of someone. -->
‖

<!-- direction: Chagall's portrait fades in as the second line begins. -->
代わって国を継いだのは
{wm_load_portrait WM_PortraitSlot2, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot2, [168, 36]}{font_0}イムカ王の長子､シャガール王子だった｡‖
<!-- lit: The one who succeeded to the country in his place was King Imcka's eldest son, Prince Chagall. -->

グランベルの国軍は
いまだ､はるか東のイザークにある｡‖
<!-- lit: Grannvale's national army is still in Isaach, far to the east. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: The highlight clears and Chagall's portrait fades out; the camera pans south. The portraits of Macbeth of Anphony (top left), Bordo of Heirhein, Eldigan of Nordion and Clement of Mackily fade in as the first box ends, and fade out at the end. -->
{font_0}シャガールはアグストリアの諸公に
ヴェルダン侵略の命をくだした｡{wm_load_portrait WM_PortraitSlot1, PortraitMacbeth}{wm_fade_in_portrait WM_PortraitSlot1, [44, 8]}{pause 24}{wm_load_portrait WM_PortraitSlot3, PortraitBordo}{wm_fade_in_portrait WM_PortraitSlot3, [56, 80]}{pause 24}{wm_load_portrait WM_PortraitSlot4, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot4, [117, 96]}{pause 24}{wm_load_portrait WM_PortraitSlot5, PortraitClement}{wm_fade_in_portrait WM_PortraitSlot5, [184, 48]}{pause 4}‖
<!-- lit: Chagall handed down to the lords of Augustria the order to invade Verdane. -->

{font_0}エバンス城を守るシグルドは
再び､戦いの真っただ中に立たされた｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: Sigurd, guarding Evans Castle, was once again made to stand in the very middle of battle. -->

## The Opening: Nordion, Augusta, Heirhein, Evans
<!-- act: Heirhein -->
<!-- trigger: Chapter start -->

### Nordion: Eldigan Takes Leave
<!-- setting: INT. NORDION CASTLE — THRONE ROOM -->
<!-- direction: Fade in on Nordion. -->

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right Lachesis
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}ラケシス､{pause 4}俺はアグスティへむかう
おろかな挙兵などやめるよう
シャガール王におねがいする{pause 16}\
<!-- lit: Lachesis, I am heading to Augusta. I will ask King Chagall to give up this foolish raising of arms. -->
**Lachesis:** お待ちください､兄上！
シャガール王は
ご自分のお父上すら手にかけたお方､‖‖

そんな方に､何を言ってもムダです
それどころか兄上の身すら危険です
<!-- lit: Please wait, Brother! King Chagall is a person who laid hands even on his own father. To such a person, whatever you say is useless. More than that, even your own person, Brother, is in danger. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** ラケシス､めったなことを言うな
シャガール様が前王を暗殺したという
うわさは俺もきいた‖

しか⅛し証拠があるわけではない
あきらめずにご説得もうしあげれば
王もきっとわかってくださると思う\
<!-- lit: Lachesis, don't say reckless things. The rumour that Lord Chagall assassinated the former king, I have heard too. But it is not as if there is proof. If I do not give up and humbly persuade him, I think the king too will surely understand. -->
**Lachesis:** {pause 12}しか⅛し･･･
<!-- lit: But… -->
{wait_press}
**EldiganCh01:** {scroll_all}
<!-- speaker: Eldigan -->
もうなにも言うな､
‖

万が一の時の為に
この城には俺がもっとも信頼する
三人の部下を残して行く‖

ラケシス､そんな悲しそうな顔をするな
大丈夫だ､俺は必ず帰ってくる
おまえをおいて死にはしない\
<!-- lit: Say nothing more. For the sake of a one-in-ten-thousand time, I will leave in this castle the three subordinates I trust most. Lachesis, don't make such a sad face. It's all right, I will certainly come back. I will not die and leave you behind. -->
**Lachesis:** {pause 16}エルト兄様･･･
<!-- lit: Brother Elt… -->
{wait_press}

### Augusta: Eldigan Before Chagall
<!-- setting: INT. AGUSTI CASTLE — HALL -->
<!-- direction: Eldigan rides in along the road and stops before the castle gate, facing up. -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right ChagallCh03
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}シャガール陛下､
どうか挙兵はおやめ下さい
‖

陛下のお父上は､グランベルとの共存を
願っておられました
‖

戦争は民をくるしめ､
陛下のおなまえまで
おとしめることになります‖

戦争だけはしてはならぬのです！！
<!-- lit: Your Majesty Chagall, I beg you, give up the raising of arms. Your Majesty's father wished for coexistence with Grannvale. War makes the people suffer, and will end by debasing even Your Majesty's name. War, of all things, must not be done!! -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}ノディオンのエルトシャンか､きさま､
父上に可愛がられていたのをよいことに
今まではさんざんわしにたてつきおって‖‖

だがな･･･父上は死に､
今ではわしが
全アグストリアの支配者なのだ‖

今までわしをコケにしてきた礼は
たっぷりとさせてもらう
誰か､こやつを地下牢にぶちこめ！‖
<!-- lit: Eldigan of Nordion, is it. You, making good use of having been doted on by Father, until now you have defied me no end. But, see… Father is dead, and now I am the ruler of all Augustria. For having made a fool of me all this time, I'll take ample payment. Someone, throw this fellow into the dungeon! -->

<!-- speaker: Eldigan -->
**EldiganCh01:** ま､待って下さい！　シャガール陛下･･･！！
<!-- lit: W-wait, please! Your Majesty Chagall…!! -->
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}{play_song $63}{pause 25}\
<!-- speaker: Chagall -->
**ChagallCh03:** ふっ､エルトシャンめ､めざわりな奴だ
よし､ハイラインのボルドーに
ノディオン攻略を命じよ‖

それがすみしだい
全軍でグランベルに進撃する
<!-- lit: Hmph, that Eldigan, an eyesore of a fellow. Right: order Bordo of Heirhein to take Nordion. As soon as that is done, we advance on Grannvale with the whole army. -->
‖

{left}
@left PortraitDialogueManfroy
<!-- direction: Manfroy's portrait loads on the left. -->
･･･シャガール陛下､
やっとご決心されましたな
<!-- lit: …Your Majesty Chagall, so you have at last made up your mind. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}マンフロイか､きさまの言うとおり
父上はこの手で暗殺した
‖‖

もはやあともどりはなるまい
しか⅛し本当に勝てるのだろうな
<!-- lit: Manfroy, is it. As you said, I assassinated Father with this hand. There is no turning back now. But we really can win, can't we? -->
‖

**Manfroy:** グランベルは
アグストリアとの不戦条約を信じて
全軍でイザークへ遠征中だ‖

いま攻め込めば必ず勝てるでしょう
<!-- lit: Grannvale, trusting in its non-aggression treaty with Augustria, is on campaign to Isaach with its whole army. If you strike now, you will surely win. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}むむっ､そうか
グランベルさえ倒せば
アグストリアが世界の支配者になれる‖‖

そうすれば､わしが皇帝になれるのだな
<!-- lit: Mm, I see. If only we bring down Grannvale, Augustria can become ruler of the world. Then I can become emperor, can't I. -->
‖

**Manfroy:** ふぉふぉふぉ･･･
･･･そうなる事をゆめみていなされ･････
<!-- lit: Ho ho ho… …Keep dreaming that it will be so… -->
{wait_press}

### Nordion: Lachesis and Eve
<!-- setting: INT. NORDION CASTLE — THRONE ROOM -->

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Yves1
@right Lachesis
<!-- speaker: Eve -->
**Yves1:** {font_0}ラケシス様！　エルトシャン王が
アグスティでとらわれたとの報告が！
<!-- lit: Lady Lachesis! A report that King Eldigan has been taken prisoner in Augusta! -->
**Lachesis:** {pause 16}えっ､兄上が！？
ああっ･･･だからあれほど
おとめしたのに･･･{wait_press}
<!-- lit: What, Brother?! Ah… That's why I tried so hard to stop him… -->
**Yves1:** {scroll_all}
<!-- speaker: Eve -->
姫様､心配なのは
それだけではありません
隣国ハイラインには注意すべきです‖

王が不在と知れば
いつ攻めてくるかもしれません‖

ヤツらはヴェルダンでの戦いを
根に持っているでしょうし､
特にエリオット王子は･･･\
<!-- lit: Princess, that is not the only worry. We should beware of neighbouring Heirhein. If they know the king is absent, they may attack at any time. Those fellows probably bear a grudge over the battle in Verdane, and Prince Elliot in particular… -->
**Lachesis:** {pause 16}エリオットは
私が彼のいいなりにならないから
腹をたてているのね‖‖

でもあんなキザな男は､大きらい！
私はエルト兄様のような人でなければ
すきにはなれないわ‖

だから､だれの妻にもならない･･･
<!-- lit: Elliot is angry because I won't do as he says, isn't he. But I loathe a conceited man like that! Unless a person is like Brother Elt, I cannot love him. So I will be no one's wife… -->
‖

<!-- speaker: Eve -->
**Yves1:** ･･･それはよろしいのですが
王直属のクロスナイツも
今は北のシルベールの砦に駐留しており‖

この城には
わずかな兵しか残っていません‖

私は弟二人とともに
全力でお守りしますが
もしものときは､お覚悟ください\
<!-- lit: …That is all very well, but the Cross Knights under the king's direct command are also now stationed at the fortress of Sylvale in the north, and in this castle only a few soldiers remain. I, with my two younger brothers, will protect you with all our strength, but should the worst happen, please be prepared. -->
**Lachesis:** {pause 16}わかっています
イーヴ､あなたには感謝しているの
でも無理はしないで､死んではだめです‖‖

エヴァ､アルヴァにも
ラケシスがあやまってたと伝えてね
<!-- lit: I understand. Eve, I'm grateful to you. But don't push yourself too hard; you mustn't die. Tell Eva and Alva too that Lachesis said she was sorry. -->
‖

<!-- direction: Eve, Eva and Alva appear at Nordion's gate as green units, then Lachesis. -->
<!-- speaker: Eve -->
**Yves1:** もったいないお言葉
‖

･･･しか⅛しながら､我々はエルト王から
特にえらばれて､姫様をお守りするよう
おおせつかったのです‖

我々も栄光あるノディオンの聖騎士
この一命にかけても
最期まで姫様をお守りいたします！{wait_press}
<!-- lit: Words too gracious for me. …However, we were especially chosen by King Elt and charged with protecting the princess. We too are holy knights of glorious Nordion. Staking this one life, we will protect the princess to the very end! -->

### Heirhein: Bordo and Elliot
<!-- setting: INT. HEIRHEIN CASTLE — HALL -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bordo
@right ElliotCh02
**Bordo:** {font_0}なに？　あのエルトシャンが
陛下のお怒りをかって､
地下牢にほうりこまれただと！？‖

よし！　エリオット！
このすきに､ノディオンを攻め落とすのだ
エルトシャンに､吠え面かかせてやれ！\
<!-- lit: What? That Eldigan earned His Majesty's anger and was tossed into the dungeon?! Good! Elliot! Use this gap and storm Nordion. Make Eldigan wear a howling face! -->
<!-- direction: The bow knight appears only in this cutscene. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}か⅛しこまりました､父上
<!-- lit: As you command, Father. -->
{wait_press}

### Evans: Sigurd and Deirdre
<!-- setting: INT. EVANS CASTLE — THRONE ROOM -->

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､大変です！
エルトシャン様がアグスティ城に囚われ
ノディオンが攻撃されているとの事です‖

ラケシス王女から
援軍を請う書状がまいりました
<!-- lit: Lord Sigurd, it's terrible! Lord Eldigan has been imprisoned at Augusta Castle, and they say Nordion is under attack. A letter has come from Princess Lachesis begging for reinforcements. -->
**Sigurd:** {pause 16}エルトシャンが！？
なぜだ､あれほどの男が･･･
‖‖

わかった､
とにかくノディオンに出陣しよう
‖

ラケシスだけは､私が一命にかえても
守らねばならない
‖

エルトシャンは口にこそださなかったが
あの姫をずっと大切にしてきた
‖

ラケシスを失えば
彼はどれほど嘆き悲しむ事か･･･
<!-- lit: Eldigan?! Why? A man of his worth… Understood. At any rate, let us march to Nordion. Lachesis, at least, I must protect even at the cost of my life. Eldigan never put it into words, but he has always held that princess dear. If he lost Lachesis, how he would grieve and mourn… -->
‖

@swap left Deirdre
シグルド様､また戦いが始まるのですか
<!-- lit: Lord Sigurd, is fighting going to begin again? -->
**Sigurd:** {pause 16}ディアドラ､すまない
だが､私は
エルトシャンに多くの借りがある‖‖

不安な思いをしている彼の妹を
見捨てるわけにはいかないのだ
<!-- lit: Deirdre, I'm sorry. But I owe Eldigan a great deal. I cannot abandon his sister, who is feeling afraid. -->
‖

**Deirdre:** はい､わかっています
とめはしません
でも､私も一緒に行きます\
<!-- lit: Yes, I understand. I won't stop you. But I am going with you. -->
**Sigurd:** {pause 16}えっ､それはだめだ
きみを危険なめに会わせたくない
<!-- lit: What? No, that won't do. I don't want to put you in danger. -->
{wait_press}
**Deirdre:** {scroll_all}
シグルド様は約束して下さいました
絶対わたしを離さないって
わたし･･･不安なのです･･･‖

･････あなたと離れれば
二度と会えなくなるような気がして･･･
おねがいです､どうか私もおそばに･･･\
<!-- lit: Lord Sigurd, you promised me. That you would never let me go. I… am afraid… …I feel that if I am parted from you, I will never be able to see you again… Please, I beg you, let me too be at your side… -->
**Sigurd:** {pause 16}ごめん･･･そうだったね
わかった､一緒に行こう
でも私の側を離れてはだめだよ{wait_press}
<!-- lit: Sorry… that's right, isn't it. All right, let's go together. But you mustn't leave my side. -->
**Deirdre:** {scroll_all}
はい！　シグルド様
<!-- lit: Yes! Lord Sigurd. -->
{wait_press}

## Elliot Marches on Nordion
<!-- trigger: Heirhein phase; first group moves -->
<!-- setting: EXT. HEIRHEIN ROAD — MAP -->

#### `ElliotCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}ノディオンのラケシス姫か
あの生意気な女め
‖

あいつには､
いつも恥をかかされてきたが
･･･今度こそ見ていろよ‖

これだけの大軍に包囲されては､
さすがのラケシスも､いやとは言えまい
‖

ハイラインに連れ帰って､
むりやりにでも俺のものにしてやる
<!-- lit: Princess Lachesis of Nordion, huh. That impudent woman. By her I have always been made a fool of, but… this time, just you watch. Surrounded by an army this large, even Lachesis won't be able to say no. I'll carry her back to Heirhein and make her mine, by force if I must. -->
{wait_press}

## Philip Holds Heirhein
<!-- trigger: Heirhein phase; second group moves -->
<!-- setting: EXT. HEIRHEIN CASTLE — MAP -->

#### `PhilipDefend`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Philip
我々の役目は城を守ることだ､いいな！
目先の敵にまどわされるな
{pause 8}自分の持ち場を死守せよ！{wait_press}
<!-- lit: Our duty is to defend the castle, understood! Don't be led astray by the enemy before your eyes. Hold your own post to the death! -->

## Anphony's Brigands
<!-- trigger: Turn 1, Anphony phase -->
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonyBrigandsSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Macbeth
{font_0}そうか､
ついにハイラインが兵をあげたか
‖

よし､手はず通り
やとった盗賊どもに村をおそわせろ
‖

先王の時代は
手出しもできなかったが
シャガール様ならごまかすのもたやすい‖

村の財産は残らず巻きあげて
城に持ち帰るのだ！
<!-- lit: I see, so Heirhein has finally raised its troops. Good: as arranged, have the bandits we hired attack the villages. In the late king's time we could not lay a hand on them, but with Lord Chagall, covering it up is easy. Squeeze every last bit of the villages' wealth out of them and bring it back to the castle! -->
{wait_press}

## Mackily Waits
<!-- trigger: Turn 1, Mackily phase -->
<!-- setting: INT. MACKILY CASTLE — HALL -->

#### `MackilyWorried`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Clement
{font_0}ハイラインがノディオンを攻撃すると？
ううむ･･････どちらにつくのが得か･･･
‖

決着を確かめてからでも
おそくはあるまい､一兵たりとも動かすな
このまま様子を見るのだ{wait_press}
<!-- lit: Heirhein is attacking Nordion, you say? Hmm…… which side is it to my profit to take… It will not be too late even after seeing how it is settled. Do not move a single soldier. We will watch how things stand, as we are. -->

## Sigurd and Lachesis
<!-- trigger: Talk: Sigurd → Lachesis -->
<!-- setting: EXT. NORDION — MAP -->
<!-- direction: Lachesis joins Sigurd's army, and (if she is unmarried) Dew's talk to her is set again. -->

#### `SigurdLachesisTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Sigurd
**Lachesis:** {font_0}シグルド様！
たすけに来て下さったのですね
よかった､一時はどうなることかと･･･\
<!-- lit: Lord Sigurd! You came to help us. Thank goodness; for a while I didn't know what would become of us… -->
**Sigurd:** {pause 16}ラケシス､無事でよかった
エルトシャンは､
まだ捕えられたままなのか！？{wait_press}
<!-- lit: Lachesis, I'm glad you are safe. Is Eldigan still held captive?! -->
**Lachesis:** {scroll_all}
はい､兄はまだアグスティに･･････
アグストリアの諸公は､
すべて敵になってしまいました‖

シグルド様､
どうか私に力をお貸しください
‖

なんとしても､
兄を救い出さなければ････！
<!-- lit: Yes, my brother is still in Augusta…… The lords of Augustria have all, alas, become enemies. Lord Sigurd, please lend me your strength. Whatever it takes, I must rescue my brother…! -->
**Sigurd:** {pause 16}わかっている
他国に軍を入れることは気が進まないが
今度ばか⅛りはやむをえないだろう‖‖

グランベル王にはすでに許しをえた
シャガール王子が
父親であるイムカ国王を暗殺し‖

グランベルに
攻撃をしかけようとしていたとの情報も
王はすでにご存じだった‖

王は､和平派のエルトシャンを
救出することはグランベルとしても
必要だとおおせられ､‖

私にその役目をおおせつけられた
ラケシス､エルトシャンは
私が必ず助け出す･････心配するな{wait_press}
<!-- lit: I know. I am reluctant to bring an army into another country, but this time it can't be helped. I have already received permission from the King of Grannvale. The king already knew the report that Prince Chagall had assassinated his father, King Imcka, and had been about to launch an attack on Grannvale. The king said that rescuing Eldigan, of the peace party, was necessary for Grannvale as well, and charged me with that task. Lachesis, I will rescue Eldigan without fail… don't worry. -->

## Heirhein Taken
<!-- trigger: Seize: Heirhein -->
<!-- setting: EXT. HEIRHEIN CASTLE — GATE -->

#### `HeirheinSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様
ようやくハイラインを制圧できました
これからどうしますか？\
<!-- lit: Lord Sigurd, we have at last been able to take Heirhein. What will we do from here? -->
**Sigurd:** {pause 16}うむ､当面の危機は去った
‖‖

しか⅛しエルトシャンは
まだアグスティにとらわれたままだ
それに･･･‖
<!-- lit: Mm. The immediate danger has passed. But Eldigan is still held captive in Augusta. And besides… -->

<!-- speaker: Oifey -->
**YoungOifey:** それに？
<!-- lit: Besides? -->
**Sigurd:** {pause 16}中央の森にある開拓村が
盗賊達におそわれているそうだ
できることなら助けたい{wait_press}
<!-- lit: They say the settlers' villages in the central forest are being attacked by bandits. If I can, I want to help them. -->
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
そうですね
私達が侵略者でないことを示すためにも
人々を助けることは必要だと思います‖

そうと決まったなら
すぐにまいりましょう
‖

グズグズしていては
手おくれになります！
<!-- lit: You're right. Also to show that we are not invaders, I think it is necessary to help the people. If that's decided, let us go at once. If we dawdle, it will be too late! -->
{wait_press}

## Lewyn and Silvia
<!-- act: Anphony -->
<!-- trigger: Player phase; if Heirhein is seized -->
<!-- setting: EXT. SETTLERS' VILLAGE — FOUNTAIN -->

#### `LewynSilviaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lewyn
@right Civilian2
**Lewyn:** 村長､なんかさわがしいけど
どうしたんだ
<!-- lit: Chief, it's kind of noisy; what's going on? -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}あ､旅の吟遊詩人さんだね
あんたも早く逃げる用意をしなさい
盗賊団がおそってくるんだ{wait_press}
<!-- lit: Ah, it's the travelling minstrel. You too, get ready to run, quickly. A band of brigands is coming to attack. -->
**Lewyn:** {scroll_all}
盗賊？　アグストリアの軍隊は
守ってくれないのか
<!-- lit: Bandits? Won't Augustria's army protect you? -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}この国は今､内乱状態で
我々の事なんて
かまってるひまはないのさ‖‖

いや､それどころか
盗賊をあやつっているのは
‖

アンフォニー王だってうわさも
あるくらいだよ
<!-- lit: This country is now in a state of civil war, and has no time to bother about the likes of us. No, far from it: there's even a rumour that the one pulling the bandits' strings is the King of Anphony. -->
‖

**Lewyn:** それはひどい話だな､よしわかった
俺がちょっくら出かけて
ヤツらを片づけてやるよ‖

そのかわり､礼はたっぷりとはずみなよ
<!-- lit: That's an awful story. Right, got it. I'll pop out for a bit and tidy those guys away for you. In return, be generous with the thanks. -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}あんた､またそんなホラをふいて
逃げるんならさっさと行きなよ
‖‖

わしらは､あんたの相手をしてるほど
ひまじゃないんだ
<!-- lit: You, blowing such big talk again. If you're running away, get going quickly. We aren't so idle that we can keep you company. -->
‖

<!-- direction: Silvia's portrait loads on the right. -->
**Lewyn:** ちぇ､俺も信用ないな
まあ､いいか･･･
<!-- lit: Tch, nobody trusts me. Well, whatever… -->
{right}{unload_portrait}{close_box}{play_sfx2b $E0}{pause 30}{play_song $47}{pause 16}\
@right Silvia
ちょっと､レヴィン！
あたしをおいてどこに行くのよ
<!-- lit: Hey, Lewyn! Where are you going, leaving me behind? -->
{wait_press}
**Lewyn:** {scroll_all}
げっ､シルヴィア！
見つかっちまったか
<!-- lit: Ugh, Silvia! She found me. -->
**Silvia:** {pause 16}なによ､人をさんざんもて遊んでおいて
用がなくなったら捨てるというの？
<!-- lit: What? After toying with me as much as you liked, you're going to throw me away once you've no more use for me? -->
{wait_press}
**Lewyn:** {scroll_all}
おいおい､人ぎきの悪いことを言うなよ
‖

おまえとはこの村で知り合って
二､三回いっしょに
メシをくっただけじゃないか‖

おまえは､旅の踊り子
俺は､吟遊詩人
ただそれだけの仲だと思うがな\
<!-- lit: Hey, hey, don't say things that sound bad for people to hear. I got to know you in this village and we just ate together two or three times, didn't we? You're a travelling dancer, I'm a minstrel. I think that's all there is between us. -->
**Silvia:** {pause 16}だけどあたしの事を
かわいいって言ってくれた
あたし･･･うれしかったんだから･･･{wait_press}
<!-- lit: But you told me I was cute. I… was happy, you know… -->
**Lewyn:** {scroll_all}
それは俺のくちぐせでさ､
別に深い意味は･･･
おいおい･･･こんなとこで泣くなよ‖

ほら､みんなが集まってきたじゃないか
わかった､わかった､いっしょに来なよ
‖

ただ⅛し､少々荒っぽいことになるぜ
覚悟はいいか
<!-- lit: That's just a habit of speech of mine, there's no particular deep meaning… hey, hey… don't cry in a place like this. Look, everyone's gathered round, haven't they. All right, all right, come along with me. But it's going to get a bit rough. Are you ready? -->
**Silvia:** {play_sfx2b $E0}{pause 30}{play_song $73}{pause 16}いいよ
あたし､荒っぽいことは大好き！
<!-- lit: Sure! I love rough stuff! -->
{wait_press}
**Lewyn:** {scroll_all}
ちっ､いま泣いてたと思ったら
もうわらってる
まるで子供みたいな娘だな･･･\
<!-- lit: Tch, I thought she was crying just now, and she's laughing already. A girl just like a child… -->
**Silvia:** {pause 16}なんか言った？
<!-- lit: Did you say something? -->
{wait_press}
**Lewyn:** {scroll_all}
なんでもないよ！　さあ､行くぜ！
<!-- lit: Nothing! Come on, let's go! -->
{wait_press}

## Erinys Reaches Augusta
<!-- trigger: Player phase; if Lewyn and Silvia have appeared -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ErinysGroupArrive`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Erinys
{font_0}あっ､あれがアグスティ城ね
ね､みんな､ひと休みしましょ
‖

街にいけばレヴィン王子の情報も
きけるかも知れないし
<!-- lit: Oh, that's Augusta Castle. Hey, everyone, let's take a little rest. If we go to the town, we might be able to hear news of Prince Lewyn too. -->
{wait_press}

## Anphony Musters
<!-- trigger: Anphony phase; if Heirhein is seized -->

### Chagall and Macbeth
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right Macbeth
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}バカ者め！　貴様が欲を出している間に
ハイラインが奪われたではないか！
‖

この不始末､
どう責任をとるつもりだ､マクベス！
<!-- lit: You fool! While you were busy being greedy, Heirhein has been taken, hasn't it! This blunder: how do you intend to take responsibility, Macbeth! -->
**Macbeth:** {pause 12}ひいいっ､
お許しください､シャガール様！
‖‖

今すぐ､
ヴォルツの傭兵軍団を出撃させます
<!-- lit: Eeek! Forgive me, Lord Chagall! At once, I will send out Waltz's mercenary corps. -->
{wait_press}

### Waltz and Beowulf
<!-- setting: EXT. ANPHONY ROAD — MAP -->

#### `AnphonySpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Waltz
@right Beowulf
**Waltz:** {font_0}ちっ､出撃命令か
まあしかたねぇな
‖

だが俺達から行くこともあるまいよ
戦闘がはじまるまで
この場所で様子を見よう‖

おい､ベオ⅛ウルフ､貴様はどうする？
<!-- lit: Tch, orders to sortie. Well, can't be helped. But there's no need for us to go to them. Until the fighting starts, let's watch how it goes from this spot. Hey, Beowulf, what'll you do? -->
**Beowulf:** {pause 16}今度ばか⅛りは､気が乗らねえなあ
あのマクベスとか言う野郎､気にくわねぇ
そろそろ別の雇い主でも探そうと思う{wait_press}
<!-- lit: This time, my heart's just not in it. That bastard called Macbeth or whatever, I don't like him. I'm thinking it's about time I looked for another employer or something. -->
**Waltz:** {scroll_all}
好きにしな､俺たち傭兵は自由きまま
だれに仕えようとかまわねぇ
‖

今日は仲間でも明日は敵同士
それもまた面白いじゃねえか
<!-- lit: Suit yourself. We mercenaries are free as we please; no matter whom we serve. Comrades today, but enemies tomorrow: that's good fun too, isn't it. -->
**Beowulf:** {pause 16}そうだな
しか⅛しあんたとは戦いたくないぜ
俺じゃ､とても勝ち目はないからな{wait_press}
<!-- lit: That's so. But I don't want to fight you. I'd have no chance of winning at all. -->
**Waltz:** {scroll_all}
ふっ､俺をやれるヤツはいねぇよ
この世界ひろしと言えどもな･･･
<!-- lit: Heh, there's nobody who can do me in. Wide though this world may be… -->
{wait_press}

## Waltz Charges
<!-- trigger: Anphony phase, second group moves; if Anphony's units have fought Sigurd's -->
<!-- setting: EXT. ANPHONY ROAD — MAP -->

#### `WaltzCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Waltz
{font_0}よーし､いよいよだ
野郎ども､一歩もひくんじゃねえぞ！
傭兵軍団の力を見せてやれ！！{wait_press}
<!-- lit: Right, this is it. Lads, don't you fall back a single step! Show them the strength of the mercenary corps!! -->

## Hiring Beowulf
<!-- trigger: Talk: anyone → Beowulf -->

### Hiring Beowulf: With the Money
<!-- trigger: Talk: anyone → Beowulf; if the talker has 10,000 gold -->

#### `BeowulfTalkSuccess`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** 俺を雇いたいのか
それなら１００００ゴールドよこしな
‖

･･･よし､確かに受け取った
もらった金の分ぐらいは働いてやるぜ
<!-- lit: You want to hire me? Then hand over 10,000 gold. …Right, received, sure enough. I'll work at least as much as the money I got. -->
{wait_press}

### Hiring Beowulf: Without Money
<!-- trigger: Talk: anyone → Beowulf; if the talker has under 10,000 gold -->

#### `BeowulfTalkNoMoney`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** 俺を雇いたいなら
１００００ゴールドよこしな
金をもってなきゃ､話にならねえ{wait_press}
<!-- lit: If you want to hire me, hand over 10,000 gold. If you don't have the money, there's nothing to talk about. -->

## Anphony Taken: The Envoy from Belhalla
<!-- trigger: Seize: Anphony -->
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonySeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
バーハラからフィラート卿がおみえです
<!-- lit: Lord Sigurd, Lord Firat has come from Belhalla. -->
‖

@swap left OldEmissary
**Sigurd:** これはフィラート卿
よくおいで下さいました
<!-- lit: Why, Lord Firat. How good of you to come. -->
‖

<!-- speaker: Envoy -->
**OldEmissary:** シグルドどの､ついにアグストリアと
全面戦争になりましたな
戦況はいかがですかな\
<!-- lit: Lord Sigurd, so it has at last come to all-out war with Augustria. How goes the fighting? -->
**Sigurd:** {pause 16}なんとか戦っておりますが
苦労しております
<!-- lit: We are managing to fight somehow, but it is hard going. -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
ところでシグルドどの､
言いにくいことだが･･･
<!-- lit: By the way, Lord Sigurd, this is a hard thing to say, but… -->
**Sigurd:** {pause 16}はい､なんでしょう？
<!-- lit: Yes, what is it? -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
宮廷内には､あなたについての
よからぬうわさがあります
‖

あなたがレンスターのキュアン王子や
ノディオンのエルトシャン王とむすんで
王に反乱をくわだてているというのです‖

そのために､イザークの王子まで
かくまっていると･･･
<!-- lit: Within the court there are ill rumours about you. They say that you have allied with Prince Quan of Leinster and King Eldigan of Nordion and are plotting rebellion against the king. And that to that end you are even harbouring the prince of Isaach… -->
**Sigurd:** {pause 16}え､そんなバカな！
いったい､誰がそんな事を･･･
<!-- lit: What, that's absurd! Who on earth would say such a thing… -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
レプトール公爵や､ランゴバルト卿です
<!-- lit: Duke Reptor, and Lord Lombard. -->
**Sigurd:** {pause 16}そうですか･･･あのお二人は
父を憎んでおられるから･･･
しか⅛し､それにしてもひどい事を･･･{wait_press}
<!-- lit: I see… Those two hate my father… But even so, what a terrible thing… -->
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
お二人は､クルト王子が
バイロン卿ばか⅛りを頼りにされるから
ねたんでおられるのです‖

王子が国王になられればお二人は
まちがいなく位を追われる
たぶん､不安なのでしょうな‖

いずれにしても
注意されたほうがよいですぞ
<!-- lit: The two of them are jealous, because Prince Kurt relies on Lord Byron alone. If the prince becomes king, the two will without doubt be driven from their places. Probably they are uneasy. In any case, you had better be careful. -->
**Sigurd:** {pause 16}わか⅛りました､ところでフィラート卿
イザークとの戦いは
まだ終わらないのですか{wait_press}
<!-- lit: Understood. By the way, Lord Firat, is the war with Isaach not over yet? -->
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
報告では､ほぼ片がついたようです
あなたのお父上もクルト殿下とともに
まもなく､凱旋されるでしょう\
<!-- lit: According to the reports, it seems it is nearly settled. Your father, too, together with His Highness Kurt, will soon return in triumph. -->
**Sigurd:** {pause 16}クルト様もご無事でなによりです
あの方には
まだ､お妃がいらっしゃらないから‖‖

もしもの事でもあれば
王家の血が絶えてしまうと
父はいつも心配しておりました‖
<!-- lit: That Lord Kurt is safe, too, is the best of news. He still has no consort. If anything should happen to him, the royal blood would die out; my father was always worried about that. -->

<!-- speaker: Envoy -->
**OldEmissary:** そうです､我々も早くお妃をと
申し上げているのですが･･･
<!-- lit: Just so. We too keep urging him to take a consort soon, but… -->
**Sigurd:** {pause 16}なにか理由でもあるのですか？
<!-- lit: Is there some reason? -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
うむ･･･これは宮廷でも
一部の者しか知らない話ですが･･･
‖

王子は過去にある女性を深く愛されて
いまだに､その方を
忘れられないのだそうです\
<!-- lit: Hmm… This is a story that even at court only a few people know… The prince deeply loved a certain woman in the past, and they say that he still cannot forget her. -->
**Sigurd:** {pause 16}その方とは
なぜ結ばれなかったのですか
<!-- lit: Why was he not united with that lady? -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy (the story begins) -->
それは･･･
あなたには何もかもお話ししましょう
二十年ほど前の事{play_sfx2b $E4}{wait_press}{play_song $62}{pause 15}{scroll}
<!-- lit: That… To you I shall tell everything. It was some twenty years ago. -->

<!-- speaker: Envoy (Kurt and Sigyn) -->
王子はヴェルトマー公爵の美しい夫人･･･
つまり人の妻だった方に
恋をされてしまったのです‖

ヴェルトマー公爵は女グセの悪い方で
何人もの愛人がいました
王子はまじめな方だから‖

はじめは同情されていたのでしょうが
そのうちに､お二人とも
深く愛し合うようになって･･･‖

しか⅛し逆上したヴェルトマー公爵は
お二人を呪う手紙を残して自害され
‖

その結果､夫人もいたたまれなくなって
姿を消してしまわれた
名は確か･･･シギュンとか言いましたな\
<!-- lit: The prince fell in love with the beautiful wife of the Duke of Velthomer… that is, with a woman who was another man's wife. The Duke of Velthomer was a man of loose habits with women and had many mistresses. The prince is an earnest man, so at first he probably felt only sympathy, but in time the two of them came to love each other deeply… But the Duke of Velthomer, in a frenzy, killed himself, leaving a letter that cursed the two of them. As a result, the lady too could no longer bear it, and vanished. Her name, I believe, was… something like Sigyn. -->
**Sigurd:** {pause 16}･･･そんな事が･･･
では､アルヴィス卿の母上は･･･
<!-- lit: …Such a thing… Then, Lord Arvis's mother… -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
そうです
アルヴィスどのは七才くらいでしたかな
一度に両親をなくされ､哀れでした\
<!-- lit: Just so. Lord Arvis was about seven years old, I believe. He lost both his parents at once; it was pitiful. -->
**Sigurd:** {pause 16}そうですか･･･
でも､哀れなのは王子も同じですね
そしてその夫人も･･･{wait_press}
<!-- lit: I see… But the prince is just as pitiable, isn't he. And that lady too… -->
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
いや､これはつまらぬ事を申し上げた
宮廷のうわさ話など
武人であるあなたには用のない事でした‖

{font_0}どうか忘れて下さい
アグストリアとの戦いは
まだまだ続くでしょう‖

祖国へ凱旋される日を
楽しみにしておりますぞ
<!-- lit: No, I have said something trifling. Court gossip and such is of no concern to a man of arms like you. Please forget it. The war with Augustria will go on for a long while yet. I look forward to the day you return in triumph to your homeland. -->
{wait_press}

## Mackily Turns; Chagall Deceives Erinys
<!-- act: Mackily -->
<!-- trigger: Mackily phase; if Anphony is seized -->

### Clement
<!-- setting: INT. MACKILY CASTLE — HALL -->

#### `MackilySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Clement
{font_0}なに､アンフォニーまで制圧されただと
むむ･･･さては奴ら
アグストリアを征服するつもりか‖

こうなっては､戦うほかはない
シューターを配置につかせろ
‖

グランベル軍を
アグスティへ行かせてはならん！
<!-- lit: What, even Anphony has been taken? Mm… so that's it: they mean to conquer Augustria. Now it has come to this, there is nothing for it but to fight. Put the Shooters in position. The Grannvale army must not be let through to Augusta! -->
{wait_press}

### Erinys and Chagall
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `MackilySpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Erinys
@right ChagallCh03
**Erinys:** {font_0}シャガール王
いつまで待てばよいのですか
‖

私たちは一刻も早く
レヴィン王子を探さねばならぬのです
‖

あなたが王子の居るところを
知っていると言うから
私たちはこの城にとどまっているのです\
<!-- lit: King Chagall, how long must we wait? We must find Prince Lewyn as soon as we possibly can. It is because you said you knew where the prince is that we are staying in this castle. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}いや､すまぬな
しか⅛し､ようやくわかった
‖‖

レヴィン王子はグランベルの軍隊に
とらわれているという事だ
やつらは､わが国を侵略し､‖

そのうえ関係のない人々まで
手当たり次第に捕まえて
処刑しているらしい‖

王子も奴等の本拠地､エバンスに囚われ
間もなく処刑されるという
早く助けねば危ないぞ‖
<!-- lit: Ah, forgive me. But at last we have learned it. Prince Lewyn, they say, has been taken prisoner by Grannvale's army. Those fellows have invaded our country, and on top of that it seems they are seizing even people with no part in it, whoever they can lay hands on, and executing them. They say the prince too is held at their base, Evans, and will soon be executed. If you do not rescue him quickly, he is in danger. -->

**Erinys:** な､なんてこと･･･
わか⅛りました､今すぐエバンスにむかい
王子を助け出してきます‖

シレジアのラーナ王妃からは
他国との争いをさけよと言われましたが
やむをえません‖

グランベル軍は見つけしだい
攻撃いたします
<!-- lit: Wh-what a thing… Understood. I will head for Evans at once and rescue the prince. Queen Rahna of Silesse told us to avoid strife with other countries, but it cannot be helped. We will attack the Grannvale army wherever we find it. -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}おお､それは願ってもない
よろしく頼むぞ
<!-- lit: Oh, that is more than I could have wished for. I'm counting on you. -->
{wait_press}
**Erinys:** {scroll_all}
では､失礼します
<!-- lit: Then, by your leave. -->
{wait_press}

### Chagall Alone
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `MackilySpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ふっ､行ったか･･･バカな女め･･･
よし､アグスティからも騎士団をだせ！
一気にけりをつけるのだ！！{wait_press}
<!-- lit: Heh, she's gone… stupid woman… Right, send out the knights from Augusta too! We'll settle it in one go!! -->

## Lewyn and Erinys
<!-- trigger: Talk: Lewyn → Erinys -->
<!-- setting: EXT. FIELD — MAP -->
<!-- direction: Afterwards Erinys joins Sigurd's army. -->

#### `LewynErinysTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lewyn
@right Erinys
**Lewyn:** {font_0}フュリー！？
おまえ､こんなところで何をしてるんだ
<!-- lit: Erinys?! What are you doing in a place like this? -->
**Erinys:** {pause 16}え？　あなたは･･･
ま､まさか　レヴィン王子？
･･･そんな姿で､どうしたのです？！{wait_press}
<!-- lit: Eh? You are… c-can it be, Prince Lewyn? …What has happened, looking like that?! -->
**Lewyn:** {scroll_all}
ああ､この服か･･･
俺はいま旅の吟遊詩人をやってる
どうだい､にあってるだろ？\
<!-- lit: Ah, these clothes… I'm working as a travelling minstrel right now. How about it? Suits me, doesn't it? -->
**Erinys:** {pause 16}･･･でも､どうして･･･
‖‖

･････王子がエバンスに
とらわれているときいて
あわててやってきたのに･･･‖
<!-- lit: …But, why… I heard that the prince was held captive at Evans, and came rushing here, and yet… -->

**Lewyn:** 俺がエバンスにとらわれているだと？
だれがそんな事をいったんだ
<!-- lit: I'm being held at Evans, you say? Who said such a thing? -->
**Erinys:** {pause 16}アグスティのシャガール王が･･･
<!-- lit: King Chagall of Augusta… -->
{wait_press}
**Lewyn:** {scroll_all}
ははーん､
フュリーおまえ､だまされたな
‖

すなおなのはいいが
それじゃ都会では暮らせないぜ
‖

へんにすれて
シルヴィアのようになっても困るけど･･･
<!-- lit: Aha… Erinys, you've been taken in. Being honest is fine, but like that you can't live in the city. Though it'd be a problem, too, if you got oddly jaded and ended up like Silvia… -->
**Erinys:** {pause 16}レヴィン様､シルヴィアって･･･
<!-- lit: Lord Lewyn, this "Silvia"… -->
{wait_press}
**Lewyn:** {scroll_all}
いや､その･･･まあ､いいさ
とにかく､なぜおまえがここにいる？
<!-- lit: No, well… never mind. Anyway, why are you here? -->
**Erinys:** {pause 16}もちろん
王子をシレジアに連れ戻すためです
‖‖

王子が誰にも告げずに国をでて
もう二年ちかく､
ラーナ王妃はとても心配なさっています‖

どうか一緒におかえりください
<!-- lit: To bring the prince back to Silesse, of course. It is nearly two years since the prince left the country without telling anyone, and Queen Rahna is very worried. Please, come home with me. -->
‖

**Lewyn:** 俺が帰れば､先王の遺言どおり
王位をつがねばならん
‖

しか⅛し､おじうえ達は
絶対､承知しないだろう
下手をするとこの国のように内乱になる‖

そうなれば
国民が一番つらい思いをするん⅛だぞ
王などは､なりたい者がなればいいんだ‖

おれは今の自由な暮らしが気に入ってる
王位をつぐなどまっぴらだ
‖

そんなものは､おじうえ達に
くれてやればいいんだよ
<!-- lit: If I go back, then as the late king's will says, I'll have to succeed to the throne. But my uncles will never agree to it. If things go badly it will turn into civil war, like this country. If that happens, it's the people who'll suffer most, you know. Being king, whoever wants to be king can be it. I like the free life I have now. Inheriting the throne? Not on your life. That sort of thing, my uncles can have it. -->
**Erinys:** {pause 16}そうはまいりません
シレジア王家は
風神フォルセティの血を引く高貴な家柄‖‖

そして､その力を受け継いでいるのは
王子ただ一人なのです
‖

あなた以外に
シレジア王家をつげる方はいません
国民もみな､それを望んでいます‖

レヴィン様
･･･ラーナ様は泣いておられました
どうか･･･どうかお戻り下さい‖
<!-- lit: That will not do. The royal house of Silesse is a noble line that carries the blood of Forseti, the god of wind. And the one who has inherited that power is the prince alone. There is no one but you who can carry on the royal house of Silesse. The people, all of them, wish it too. Lord Lewyn… Lady Rahna was weeping. Please… please come back. -->

**Lewyn:** フュリー･･･
おまえまで泣くことはないだろう
‖

かんべんしてくれよ
俺は女の涙によわいんだから
‖

わかったよ
でも､もう少しかんがえさせてくれ
決心がつけば母上のもとに帰るから\
<!-- lit: Erinys… there's no need for you to cry too. Give me a break. I'm weak against a woman's tears. All right. But let me think it over a little longer. Once I've made up my mind, I'll go back to Mother. -->
**Erinys:** {pause 16}では､王子が戻られるまで
私もおそばに居させてください
‖‖

王子がご無事だったことは
部下達に伝えさせます
<!-- lit: Then, until the prince goes back, let me too stay at your side. I will have my riders carry word that the prince is safe. -->
{wait_press}{play_sfx2b $E4}{scroll}

**Lewyn:** だめだと言ってもきかないだろうな
わかったよ､
{play_song $73}‖

俺はしばらくシグルド公子と共に行く
彼とは､なぜか気が合うんでね
それに奴の軍隊は美人が多い‖

フュリーも彼女達と友達になるといいよ
そしたら､もう少しは
あかぬけるかもしれないぜ\
<!-- lit: Even if I said no, you wouldn't listen, would you. All right. I'm going along with Prince Sigurd for a while. Somehow he and I get on. Besides, his army has a lot of beauties in it. You should make friends with them too, Erinys. Then you might get a bit more polished. -->
**Erinys:** {pause 16}はい･･･
<!-- lit: Yes… -->
{wait_press}
**Lewyn:** {scroll_all}
おいおい､冗談だよ
本気にするな
‖

まったくフュリーは気まじめなんだから､
･･･おまえは誰にも負けないほど可愛いさ
今のままで十分だよ\
<!-- lit: Hey, hey, it's a joke. Don't take it seriously. Honestly, Erinys, you're so earnest… You're as cute as anyone, second to none. You're fine just as you are. -->
<!-- direction: Erinys joins, and her four riders fly away. -->
**Erinys:** {pause 16}は､はい･･･あ､いえ･･･
<!-- lit: Y-yes… ah, no… -->
{wait_press}

## Mackily Taken
<!-- trigger: Seize: Mackily -->
<!-- setting: INT. MACKILY CASTLE -->

#### `MackilySeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}よし､マッキリーは制圧した
次はいよいよ王都アグスティだ
<!-- lit: Right, Mackily is taken. Next, at last, the royal capital, Augusta. -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい､シグルド様
でもアグスティにはまだ
大軍が残っているとの情報もあります‖‖

どうかお気をつけて
<!-- lit: Yes, Lord Sigurd. But there are also reports that a large army still remains at Augusta. Please take care. -->
‖

**Sigurd:** うむ､そうだな､シャガールの事だ
いったい何をたくらんでいるか･･･
<!-- lit: Mm, that's right. It's Chagall we're dealing with. Who knows what he's plotting… -->
{wait_press}

## Augusta: Chagall, Manfroy and Sandima
<!-- act: Augusta -->
<!-- trigger: Augusta phase; if Mackily is seized -->

### The Plot Behind the War
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `AgustiSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right Zane
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}なにっ､マッキリーまで落とされただと？
ザイン､こうなってはしかたない
貴様は残りの全軍をひきいて出陣せよ！\
<!-- lit: What?! Even Mackily has fallen? Zane, now it's come to this, there's no help for it. You, take all the remaining forces and march out! -->
**Zane:** {pause 16}はぁ､しか⅛し･･･
<!-- lit: Er, yes, but… -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
つべこべいわず､はやく行け！！
<!-- lit: Stop your quibbling and go, quickly!! -->
@swap right PortraitDialogueManfroy
シャガールよ､みぐるしいぞ
なにも､まだ負けたわけではあるまいに
<!-- lit: Chagall, this is unseemly. It's not as though you have lost yet, after all. -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
きさまはマンフロイ！
‖

ぐぐっ･･･
貴様の言うとおりにしていたらこの様だ
いったいどうしてくれる！\
<!-- lit: You — Manfroy! Grr… I did as you said, and look at this! What on earth are you going to do about it! -->
**Manfroy:** {pause 16}ふっふっふ､わしはただ
王がじゃまなら殺せと言ったまでだ
‖‖

すべては､おまえの野心からでたこと
そうではないかの
<!-- lit: Heh heh heh. I merely said that if the king was in your way, you should kill him. All of it came from your own ambition. Is that not so? -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** くそっ､シグルドの軍が
ここまで強いとはおもわなかった･･･
‖

マンフロイ､おしえてくれ､
俺はいったいどうすればよいのだ
<!-- lit: Damn it, I never thought Sigurd's army would be this strong… Manfroy, tell me. What on earth am I to do? -->
**Manfroy:** {pause 16}まだ､方法はある
‖‖

いざというときは､あの小僧､
地下牢にとらえてあるエルトシャンを
利用すればよい‖

奴のいうことならシグルドとて､
きかぬ訳にはいかぬだろうよ
‖

今のうちにあやつに
わびでもいれておくのだな
<!-- lit: There is still a way. When it comes to the crunch, use that whelp, Eldigan, whom you hold in the dungeon. Even Sigurd can hardly refuse to listen to what he says. You had best make some apology to that one while you still can. -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** そ､そうだな
エルトシャンなら助けてくれるだろう
わかった､そうしよう‖
<!-- lit: Y-yes, that's right. Eldigan will help me. All right, I'll do that. -->

{unload_portrait}{close_box}
**Manfroy:** {play_sfx2b $E0}{pause 30}{play_song $7A}{pause 80}ふっ､バカめ･･･
<!-- lit: Heh, the fool… -->
‖

@left Sandima
マンフロイ大司教､
クルト王子の殺害､
たしかに見とどけました\
<!-- lit: Archbishop Manfroy, the murder of Prince Kurt: I have seen it done, beyond doubt. -->
**Manfroy:** {pause 16}そうか､あやつら､
面白いように動いてくれる
‖‖

われらが宿敵､ナーガの一族も
残るはあのおいぼれ一人
ヤツがくたばるのも､時間の問題じゃ‖

あとは暗黒神さえ復活できれば､
われらが世になる･･･
<!-- lit: I see. Those fellows move just as we would wish, it's quite amusing. Of our sworn enemies, Naga's clan, all that is left is that old dotard. His croaking is only a matter of time. After that, if only the dark god can be revived, the world will be ours… -->
‖

**Sandima:** アルヴィス様は大司教の申し入れを
承知されたのですか？
<!-- lit: Has Lord Arvis accepted the Archbishop's proposal? -->
**Manfroy:** {pause 16}きかぬ訳にはいくまい
奴の体にはロプトウスの血が流れておる
‖‖

もしその事がもれれば､奴は捕らえられ
暗黒神の一族として火あぶりの刑となる
‖

あの気位のたかい男が
そんな事をがまんできるものか
<!-- lit: He can hardly refuse. In his body flows the blood of Loptous. If that were to leak out, he would be seized and sentenced to burn at the stake as kin of the dark god. Could a man of his pride bear such a thing? -->
‖

**Sandima:** では､国王を裏切り
自らが皇帝になると･･･
<!-- lit: Then he will betray the king, and become emperor himself… -->
**Manfroy:** {pause 16}うむ･･･だが､それだけでは足りぬ
‖‖

ロプトウス神が転生するためには､
アルヴィスと･･･もう一人､
･･･あの女の娘が必要なのだ･･･{wait_press}{play_sfx2b $E0}\
<!-- lit: Yes… but that alone is not enough. For the god Loptous to be reborn, Arvis is needed, and… one more: …that woman's daughter… -->

### Zane Rides Out
<!-- setting: EXT. AGUSTI — MAP -->

#### `AgustiSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Zane
出撃だ！
祖国のために死ねることを､誇りと思え！
<!-- lit: Sortie! Count it an honour that you can die for your homeland! -->
{wait_press}

## Augusta Taken
<!-- trigger: Seize: Augusta -->

### The Knight Ring
<!-- trigger: Seize: Augusta; if Lachesis joined, and Eve, Eva and Alva alive -->
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `EndingKnightRing`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Yves1
@right Lachesis
<!-- speaker: Eve -->
**Yves1:** {font_0}ラケシス様
私達はノディオンに帰りますが､
姫様におわたししたいものがあります‖

これはナイトリングといって
騎士以外の者でも
再移動ができるようになる魔法のうでわ‖

きっと姫様のお役に立つ⅛でしょう
では､どうかお元気で！
<!-- lit: Lady Lachesis, we are returning to Nordion, but there is something we wish to give you, Princess. This is called the Knight Ring: a magic ring that lets even those who are not knights move again. It will surely be of use to you, Princess. Then, please, be well! -->
{wait_press}

### Eldigan's Terms
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､シャガール王は重傷ですが
まだ生きておられる様です
王宮の司祭が手当をしているとの事です\
<!-- lit: Lord Sigurd, King Chagall is gravely wounded, but it seems he is still alive. They say the palace priests are treating him. -->
**Sigurd:** {pause 16}戦場からシャガール王を
助け出したものがいたときいたが
いったい誰なのだろう{wait_press}{left}{scroll_all}
<!-- lit: I heard someone rescued King Chagall from the battlefield. Who on earth could it have been? -->

@swap left EldiganCh01
<!-- speaker: Eldigan -->
俺だ､シグルド
･････俺が王を助け出した
アグスティの王族は､もはや彼しかいない‖

たとえどんな人間だろうと
俺にとっては主君である事にちがいない
死なすわけにはいかぬ\
<!-- lit: It was me, Sigurd. …I rescued the king. He is the only one of Augusta's royal family left now. Whatever sort of man he may be, to me he is my liege lord, there is no doubt of that. I cannot let him die. -->
**Sigurd:** {pause 16}あっ､エルトシャン！？
無事だったのか！
‖‖

よかった､捕らえられたときいたから
探していたんだ
<!-- lit: Ah, Eldigan?! You were safe! Thank goodness. I heard you'd been taken prisoner, so I was looking for you. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** ああ､なんとかな
しか⅛しシグルド､これはどういうことだ？
‖

王都アグスティは
きさまの軍によって制圧され
‖

きくところによると､各地の城は
グランベルから役人が派遣されて
まるで属国あつかいだという‖

アグストリアは俺の知らぬ間に
グランベルによって占領されたのか？
‖

シグルド､返答次第では
おまえとて容赦はしないぞ！
<!-- lit: Yes, somehow. But Sigurd, what is the meaning of this? The royal capital Augusta has been taken by your army, and from what I hear, officials have been sent from Grannvale to the castles everywhere, and the country is treated like a vassal state. While I knew nothing, has Augustria been occupied by Grannvale? Sigurd, depending on your answer, I will show no mercy, even to you! -->
**Sigurd:** {pause 16}すまない､エルトシャン
その事については
私も､ふにおちないんだ‖‖

だが国王は､
きみをのぞくアグストリアの諸公が
わが国に敵対した事は事実だから‖

治安の維持のためにも､
しばらく､この地にとどまるよう
私に命じられた‖

エルトシャン､
たのむ､一年だけ待ってくれ
‖

一年あれば平和も回復され
アグストリアとの関係も
修復されるだろう‖

そうすれば､われらは国に戻る
国王も私にそう約束された
<!-- lit: I'm sorry, Eldigan. About that, I can't make sense of it either. But the king said that, since it is a fact that the lords of Augustria, except you, took up arms against our country, then to keep the peace as well I should stay in this land for a while: so he commanded me. Eldigan, please, wait just one year. In one year peace will be restored, and relations with Augustria repaired. Then we will go back to our country. The king promised me so himself. -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** そうか･･･きさまがそこまで言うなら
信用するしかなかろう
わかった･･･一年だな‖

よし､それまでは北のマディノ城で
シャガール王をお守りしよう
‖

俺のクロスナイツも
ちょうどシルベールの砦に
駐留しているし､‖

その気になれば
グランベル軍などいつでも撃破できる
‖

もし､きさまが約束を破れば
その時は俺も本気で戦うぞ！
わかっているだろうな､シグルド！\
<!-- lit: I see… If you go that far in saying it, I can only trust you. All right… one year, then. Very well, until then I will guard King Chagall at Madino Castle in the north. My Cross Knights are stationed at Sylvale's fortress, as it happens, and if I put my mind to it, I can crush the Grannvale army any time. If you break your promise, then I too will fight in earnest! You understand that, don't you, Sigurd! -->
**Sigurd:** {pause 16}むろんだ､私はきみを裏切りはしない
信用してくれ､エルトシャン
<!-- lit: Of course. I will not betray you. Trust me, Eldigan. -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Dew-Lachesis
<!-- trigger: Talk: Dew → Lachesis; if unmarried -->
<!-- setting: EXT. FIELD — MAP -->

#### `DewLachesisTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dew
@right Lachesis
**Dew:** {font_0}ラケシスさん､探していたんだよ
面白い剣を見つけたから､
ラケシスさんにあげようと思ってさ\
<!-- lit: Miss Lachesis, I was looking for you. I found an interesting sword, so I thought I'd give it to you, Miss Lachesis. -->
**Lachesis:** {pause 16}まあ､本当､変わった剣ね
初めて見るものだけど･･･
<!-- lit: My, it really is an unusual sword. It's a thing I've never seen before, but… -->
{wait_press}
**Dew:** {scroll_all}
盗賊の剣ってところさ
これで悪い奴らをやっつけてよ
<!-- lit: It's a thief's sword, more or less. Beat the bad guys with it. -->
**Lachesis:** {pause 16}うれしいけど･･･でも､
私がいただいてもいいのか⅛しら？
デューは使わないの？{wait_press}
<!-- lit: I'm glad, but… is it all right for me to receive it? Won't you use it, Dew? -->
**Dew:** {scroll_all}
いいって､気にしないでよ
おいらが使ったところで､
あんまり意味がないんだ･･･‖

へへ､まあとにかく､役に立つ剣だよ！
じゃあねっ
<!-- lit: It's fine, don't mind it. Even if I used it, there wouldn't be much point… Heh heh, well, anyway, it's a useful sword! See ya! -->
{wait_press}

### Talk Deirdre-Ethlyn
<!-- trigger: Talk: Deirdre → Ethlyn -->
<!-- setting: EXT. FIELD — MAP -->

#### `DeirdreEthlynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ethlyn
@right Deirdre
**Ethlyn:** {font_0}ディアドラ様､おけがはありませんか？
兄上は､お姉さまのことを､
とても心配していました\
<!-- lit: Lady Deirdre, you're not hurt at all? Brother was very worried about you, sister. -->
**Deirdre:** {pause 16}エスリン様･･･
ありがとう
わたしなら大丈夫です‖‖

わたしは
シグルド様と一緒にいられることが
うれしいのです‖
<!-- lit: Lady Ethlyn… thank you. As for me, I'm all right. I am glad that I can be with Lord Sigurd. -->

**Ethlyn:** あなたのような､やさしい人に愛されて
兄上は幸せですね
<!-- lit: Loved by a gentle person like you, Brother is fortunate. -->
**Deirdre:** {pause 16}エスリン様､
あなたに差し上げたいものがあります
どうぞこれをお持ち下さい{wait_press}
<!-- lit: Lady Ethlyn, there is something I would like to give you. Please, take this. -->
**Ethlyn:** {scroll_all}
えっ･･･あっ､これは光の剣！？
･･･こんな大事なものを
私にくださるのですか？\
<!-- lit: Eh… ah, this is the Light Sword?! …You would give something this precious to me? -->
**Deirdre:** {pause 16}はい､少しはお役にたつと思います
<!-- lit: Yes. I think it will be of some use. -->
{wait_press}
**Ethlyn:** {scroll_all}
ありがとう､ディアドラ様！
私の宝物にいたします！
<!-- lit: Thank you, Lady Deirdre! I will make it my treasure! -->
{wait_press}

### Talk Quan-Finn
<!-- trigger: Talk: Quan → Finn; after Heirhein is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanFinnTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Finn
**Quan:** {font_0}フィン､この戦いは
アグストリアの騎士が相手だ
今までのような蛮族とはちがう‖

これまでの武器では､
苦戦はまぬがれぬだろう､
この槍をおまえにやろう\
<!-- lit: Finn, in this fight, our opponents are the knights of Augustria. They are different from the barbarians we have faced till now. With the weapons we've used so far, a hard fight cannot be avoided. I'll give you this lance. -->
**Finn:** {pause 16}これは､勇者の槍･･･
この槍をいただいてもよいのですか？
<!-- lit: This is… the Brave Lance… May I receive this lance? -->
{wait_press}
**Quan:** {scroll_all}
おまえは､私の部下であるだけでなく
レンスターに仕えてくれる大切な騎士だ
この戦いで失うわけにはいかない‖

私が今してやれるのは､これくらいだが
受け取ってほしい
<!-- lit: You are not only my subordinate but a precious knight who serves Leinster. I cannot lose you in this war. This is about all I can do for you now, but I want you to take it. -->
**Finn:** {pause 16}ありがとうございます
キュアン様
<!-- lit: Thank you very much, Lord Quan. -->
{wait_press}

### Talk Sigurd-Lewyn
<!-- trigger: Talk: Sigurd → Lewyn; after Lewyn and Silvia appear -->
<!-- setting: EXT. FIELD — MAP -->

#### `SigurdLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Lewyn
**Sigurd:** {font_0}きみがレヴィン？
村人を助けてくれたそうだね
ありがとう､礼を言う‖

旅の吟遊詩人ときいたが
魔法が使えるとはおどろきだね
<!-- lit: You're Lewyn? I hear you helped the villagers. Thank you, I'm grateful. I heard you were a travelling minstrel, but that you can use magic is a surprise. -->
**Lewyn:** {pause 16}{font_0}まあね､魔法も芸のうちさ
ふーん､あんたがシグルド公子か
‖‖

わざわざ
よその国までおしかけて戦争するとは
よっぽどヒマらしいな‖
<!-- lit: Well, yeah, magic is part of the act. Hmm, so you're Prince Sigurd. Going to the trouble of barging into someone else's country to make war, you must have an awful lot of time on your hands. -->

**Sigurd:** {font_0}きみは怒っているようだね
<!-- lit: You seem to be angry. -->
**Lewyn:** {pause 16}当たり前だ､ちょっとは
働いてる者の身にもなってみろ
‖‖

ドンパチやるのは勝手だが
俺達は迷惑なんだよ！
<!-- lit: Of course I am. Try putting yourself in the shoes of people who work, a little. Banging away at each other is your own business, but for us it's a nuisance! -->
‖

**Sigurd:** {font_0}すまない､確かにその通りだ
この国の人々には
申し訳ないと思っている\
<!-- lit: I'm sorry. You're quite right. Toward the people of this country, I feel I am in the wrong. -->
**Lewyn:** {pause 16}口先だけならなんとでも言えるさ
本当に悪いと思っているなら
今すぐ国に帰ったらどうだ{wait_press}
<!-- lit: With the tip of your tongue alone, you can say anything. If you really think you're in the wrong, how about going home right now? -->
**Sigurd:** {scroll_all}
{font_0}そうだな･･･わかった
みんなに相談してみよう
<!-- lit: That's true… All right. I'll talk it over with everyone. -->
**Lewyn:** {pause 16}{font_0}おいおい､本気なのか
<!-- lit: Hey, hey, are you serious? -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}もちろんだ､
私もずっとかんがえていた
きみに言われてやっと決心がついたよ‖

戦争はやめる
シャガール王と話し合ってみるよ
<!-- lit: Of course. I had been thinking about it all along, too. Now that you've told me, I've finally made up my mind. I will stop the war. I'll try talking it out with King Chagall. -->
**Lewyn:** {pause 16}{font_0}あの男に何を言ってもムダさ
‖‖

グランベルが兵を引き上げれば
協力した住民をかたっぱしから
処刑するだろう‖

あんたはそれでもいいのか
<!-- lit: Whatever you say to that man is useless. If Grannvale withdraws its troops, he'll execute the residents who cooperated, one after another, all of them. Are you fine with that? -->
‖

**Sigurd:** {font_0}それは･･･しか⅛し･･･
<!-- lit: That's… but… -->
**Lewyn:** {pause 16}{font_0}ははは､もういいよ
やっぱりあんたは思っていた通りの人だ
俺も協力させてもらうぜ{wait_press}
<!-- lit: Ha ha ha, that's enough. You really are the man I thought you were. Let me cooperate too. -->
**Sigurd:** {scroll_all}
{font_0}え？　きみはいったい･･･
<!-- lit: Eh? Who on earth are you… -->
**Lewyn:** {pause 16}俺はただの旅人･･･吟遊詩人さ
<!-- lit: I'm just a traveller… a minstrel. -->
{wait_press}

### The Sentry in the Mountains
<!-- trigger: Sigurd's unit next to the mountain sentry; if Heirhein is seized and Anphony is not -->
<!-- setting: EXT. EASTERN MOUNTAINS — MAP -->

#### `MountainArmorTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

{left}{load_unit1_portrait}\
@right Soldier2
{font_0}ふぁ～､こんな山んなかに一人なんて
やってらんないぜ
‖

いくらこの先に
わが軍の誇るシューター･･･むっ！
{wait_press}人の気配！！{play_sfx2b $C0}{pause 15}{left}{unload_portrait}
**Soldier2:** {scroll}
気のせいか････
<!-- lit: Yaawn… All alone in the middle of mountains like these, I can't stand it. No matter that just ahead of here is our army's pride, the Shooter… hm! Someone's here!! …Must be my imagination… -->
{wait_press}

### Talk Beowulf-Lachesis
<!-- trigger: Talk: Beowulf → Lachesis; if unmarried; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `BeowulfLachesisTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Beowulf
@right Lachesis
**Beowulf:** {font_0}へぇー､
あんたがノディオンのお姫さまか
<!-- lit: Huh, so you're the princess of Nordion. -->
**Lachesis:** {pause 16}失礼な方ね､あなたは誰なの！
<!-- lit: What a rude person. Who are you! -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}おっ､これはすまねぇ
俺はベオ⅛ウルフっていうしがない傭兵さ
<!-- lit: Oh, sorry about that. I'm a humble sellsword by the name of Beowulf. -->
**Lachesis:** {pause 16}{font_0}それでわたしに何かご用なの？
<!-- lit: And do you have some business with me? -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}ああ､一言だけ言っておきたくてな
戦争は遊びじゃないんだ
‖

あんたみたいな
ヒヨッコにうろうろされては
俺達が迷惑する‖

お姫さまならお姫さまらしく
お城で大人しくしていなよ
<!-- lit: Yeah, I just wanted to tell you one thing. War isn't a game. Having a fledgling like you wandering around is trouble for the rest of us. If you're a princess, be like a princess and stay quietly in your castle. -->
**Lachesis:** {pause 16}{font_0}まあっ､そんなことを
あなたに言われるすじあいはないわ！
大きなおせわでしょ{wait_press}
<!-- lit: Well! You have no grounds to say such things to me! Mind your own business. -->
**Beowulf:** {scroll_all}
{font_0}ふふっ､さすがはエルトシャンの妹だ
気だけは強いようだな
<!-- lit: Heh, you're Eldigan's sister all right. Your spirit, at least, seems strong. -->
**Lachesis:** {pause 16}{font_0}え？　･･･にいさまをごぞんじなの
<!-- lit: Eh? …You know my brother? -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}ああ､ヤツとは昔からの付き合いだ
おまえのことも頼まれていたから､
こんなおせっかいをしている\
<!-- lit: Yeah, he and I go back a long way. He'd asked me to look out for you too, so I'm meddling like this. -->
**Lachesis:** {pause 16}{font_0}あっ､そうだったの･･･
ごめんなさい
<!-- lit: Oh, so that's how it was… I'm sorry. -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}まあいいさ
よし､少しばか⅛り戦い方を教えてやろう
これもエルトシャンのためだ\
<!-- lit: Never mind. Right, I'll teach you a little about how to fight. This too is for Eldigan's sake. -->
**Lachesis:** {pause 16}{font_0}はい､お願いします！！
<!-- lit: Yes, please!! -->
{wait_press}

### Talk Alec-Silvia
<!-- trigger: Talk: Alec → Silvia; if unmarried; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `AlecSilviaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Alec
@right Silvia
**Alec:** {font_0}おっ､あんたがシルヴィアか
うーん､いいね､可愛いよ
<!-- lit: Oh, you're Silvia, huh. Mmm, nice; you're cute. -->
**Silvia:** {pause 16}{font_0}へぇー､ここの人達って
カタブツばか⅛りかと思ってたけど､
まともな男もいたんだ{wait_press}
<!-- lit: Huh, I thought the people here were nothing but stiffs, but there's a normal guy too. -->
**Alec:** {scroll_all}
{font_0}そうさ､まともなのは俺だけだな
俺､あんたみたいな子､大好きだぜ
<!-- lit: That's right, the only normal one is me. I love girls like you. -->
**Silvia:** {pause 16}{font_0}ありがとう
<!-- lit: Thanks. -->
{wait_press}
**Alec:** {scroll_all}
{font_0}ヒマができたらゆっくり話がしたい
いいだろ
<!-- lit: When there's some free time, I'd like a good long talk. That's all right, isn't it? -->
**Silvia:** {pause 16}{font_0}うん､あたしの踊りもみせてあげるね
‖‖

誰にも見せていない特別のヤツ､
ちょっと恥ずか⅛しいけど
あんたなら見せたげる‖
<!-- lit: Yeah, I'll show you my dance too. A special one I haven't shown anybody. It's a bit embarrassing, but for you, I'll show it. -->

**Alec:** {font_0}そ､そうか･･･楽しみにしてるぜ･･･
<!-- lit: R-really… I'll be looking forward to it… -->
{wait_press}

### Talk Silvia-Sigurd
<!-- trigger: Talk: Silvia → Sigurd; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `SilviaSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Sigurd
**Silvia:** {font_0}きゃー､シグルド様だわ！！
<!-- lit: Eek! It's Lord Sigurd!! -->
**Sigurd:** {pause 16}{font_0}あれ？　きみは踊り子？
ここは戦場だぞ､
危険だから城に戻りなさい{wait_press}
<!-- lit: Huh? Are you a dancer? This is a battlefield, you know. It's dangerous, so go back to the castle. -->
**Silvia:** {scroll_all}
{font_0}シグルド様､あたしのこと知らないの？
あたしシルヴィアでーす
シルヴィって呼んでもいいよ\
<!-- lit: Lord Sigurd, you don't know me? I'm Silviaaa. You can call me Silvi. -->
**Sigurd:** {pause 16}{font_0}･･･すまないが
子供の相手をしているヒマはないんだ
いい子だから帰りなさい{wait_press}
<!-- lit: …I'm sorry, but I have no time to keep children company. There's a good girl; go home. -->
**Silvia:** {scroll_all}
{font_0}ムッ･･･
このセクシーなあたしを
子供だと思ってる‖

シグルド様ったら意外に
つまんない男かもしんない･･･
<!-- lit: Hmph… He thinks sexy me is a child. Lord Sigurd might just be a surprisingly boring man… -->
**Sigurd:** {pause 16}{font_0}おいおい､きこえてるよ
<!-- lit: Hey, hey, I can hear you. -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}まあいいわ
あたしは戦場に咲いた花だもの
散るときはパアーっと散ってあげる\
<!-- lit: Well, whatever. I'm a flower that bloomed on the battlefield, after all. When I fall, I'll scatter in one big burst for you. -->
**Sigurd:** {pause 16}{font_0}まいったな､この子は･･･
<!-- lit: She's too much, this girl… -->
{wait_press}

### Talk Erinys-Sigurd
<!-- trigger: Talk: Erinys → Sigurd; after Lewyn talks to Erinys -->
<!-- setting: EXT. FIELD — MAP -->

#### `ErinysSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Sigurd
**Erinys:** {font_0}あなたがシグルド様？
<!-- lit: You are Lord Sigurd? -->
**Sigurd:** {pause 16}{font_0}ああ､そうだが､きみは？
<!-- lit: Yes, I am. And you? -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}シレジアの騎士､フュリーです
レヴィン王子をお守りするため
しばらくご一緒させていただきます\
<!-- lit: I am Erinys, a knight of Silesse. In order to protect Prince Lewyn, I will be accompanying you for a while. -->
**Sigurd:** {pause 16}{font_0}レヴィン王子？
いったい何のことだ
<!-- lit: Prince Lewyn? What on earth do you mean? -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}レヴィン様は
シレジア王家の正当なる後継者
‖

風の聖戦士､
セティ様の力を受け継ぐ方です
<!-- lit: Lord Lewyn is the rightful heir of the royal house of Silesse: the one who inherits the power of the holy crusader of wind, Lord Seti. -->
**Sigurd:** {pause 16}{font_0}えっ､あのレヴィンが！？
そうか･･･なにかあるとは思っていたが
シレジアの王子だったとはな‖‖

でもなぜ吟遊詩人なんかに･･･
<!-- lit: What, that Lewyn?! I see… I'd thought there was something about him, but a prince of Silesse… But why become a minstrel, of all things… -->
‖

**Erinys:** {font_0}いろいろと､いきさつはあるのですが
私の口からは申し上げられません
しばらくそっとしておいて下さい\
<!-- lit: There are various circumstances behind it, but I cannot speak of them myself. Please leave him be for a while. -->
**Sigurd:** {pause 16}{font_0}わかった
彼とは今までどおり付き合おう
‖‖

フュリー､ペガサスナイトのきみが
協力してくれるなら大助か⅛りだ
どうか､よろしくたのむ‖
<!-- lit: Understood. I'll keep company with him as before. Erinys, if a pegasus knight like you will help us, it's a great help. Please, I'm counting on you. -->

**Erinys:** {font_0}はい､おまかせ下さい！
<!-- lit: Yes, leave it to me! -->
{wait_press}

## Events

### Arden Finds a Ring
<!-- trigger: Reaches: the ring tile (Arden); once -->
<!-- setting: EXT. FIELD — MAP -->

#### `ArdenPursuitRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Arden
{font_0}･･･ああ､さびしい･････
俺はこんなに固くて強いのに､
みんなで俺をバカにして･･･‖

せめてアレクみたいに再攻撃できれば
もう少しは働けるのになぁ･･･
‖

そしたら俺にも
彼女ができるかもしれんのになぁ･･･
ハァ･･･男はつらいぜ‖

ん？　何だこの古びたうでわは？
なにか魔法のうでわみたいだが､
ちょっとつけてみよう‖

ん･･･むむ･･･！
な､なんだこの感じは！
おおっ､俺にも追撃の力が･･･{wait_press}
<!-- lit: …Ah, I'm lonely… I'm this tough and strong, and yet everyone makes fun of me… If only I could strike again like Alec, I could be a bit more use… And then maybe even I could get a girlfriend… Sigh… it's tough being a man. Hm? What's this worn-out old bracelet? Looks like some kind of magic bracelet. Let's try it on. Hm… mmm…! Wh-what is this feeling! Ohh, I've got the power of pursuit too… -->

### Chulainn in the Arena
<!-- trigger: Enters castle: Evans, Heirhein, Anphony, Mackily or Nordion, after beating Chulainn in the arena -->
<!-- setting: INT. ALLEY -->
<!-- direction: Afterwards Chulainn joins and is placed at the castle. -->

#### `ChulainnRecruitment`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Chulainn
{right}{open_box}{load_slot_portrait}\
**Chulainn:** {font_0}･･･今まで一度も
敗れたことがない俺を倒すとは･･･
おまえ･･･いったい何者なのだ‖

おまえの戦いには気迫がこもっていた
たぶん､なにか信じるもののために
戦っているのだろう‖

俺は今まで金のためだけに戦ってきた
･･･････だが､お前を見て､
それもむなしくなった‖

よければ､俺もお前達とともに戦いたい
何か大きな目的のために
この剣を使いたいのだ{wait_press}
<!-- lit: …To beat me, who had never once been defeated… You… who on earth are you? There was spirit in the way you fought. You're probably fighting for something you believe in. Up to now I've fought only for money. …But seeing you, that too has come to feel empty. If you'll have me, I want to fight alongside you all. I want to use this sword for some great purpose. -->

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village (Bargain Band)
<!-- trigger: Visit: the Bargain Band village -->

#### `VillageBargainBand`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
助けてくれてありがとう
お礼に私の大切なものをあげるわ
‖

ほら､きれいなうでわでしょ
これを付けてると､お店のおじさんが
サービスしてくれるのよ{wait_press}
<!-- lit: Thank you for saving us. As thanks, I'll give you something precious to me. Look, a pretty bracelet, isn't it? When you wear it, the man at the shop gives you a discount. -->

### Village 1: Clement's Staff
<!-- trigger: Visit: village 1; opens when Lewyn and Silvia appear -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}マッキリーの領主､
クレメント司祭には気をつけなされ
‖

あの男はスリープの杖という
魔法の聖杖をもっていてのぉ
‖

下手に近づくと､ねむらされて
身動きが取れなくなってしまうぞ
<!-- lit: Beware the lord of Mackily, Father Clement. That man holds a magic holy staff called the Sleep staff. Get near him carelessly and you'll be put to sleep and unable to move. -->
{wait_press}

### Village 2: The Late King
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}アグストリアの先王は立派な方じゃった
しか⅛し突然､死んでしまわれて
わしらは途方にくれておる‖

あと継ぎがあのシャガール王子だけでは､
この国もそう長くはないのぉ
‖

できることなら､エルトシャン様に
王になってほしいのじゃが･･･
<!-- lit: Augustria's late king was a fine man. But he died suddenly, and we are at a loss. If the only heir is that Prince Chagall, this country won't last long either. If it could be, I'd want Lord Eldigan to be king… -->
{wait_press}

### Village 3: Eldigan Is Too Honest
<!-- trigger: Visit: village 3 -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}エルトシャン王はまじめすぎるのです
だから､シャガール王なんかに
とらわれて･･･‖

おねがいします
エルトシャン様を､お助け下さい
<!-- lit: King Eldigan is too earnest. That's why he was imprisoned by the likes of King Chagall… Please. Save Lord Eldigan. -->
{wait_press}

### Village 4: The Witch Hunts
<!-- trigger: Visit: village 4 -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
暗黒神⅛ロプトウスの血族が
まだ生き延びてるって､本当かな？
‖

アグスティやマッキリーみたいな
大きな街じゃ､毎年たくさんの人が､
‖

魔人狩りという名のもとに
火あぶりになって殺されてる
別に罪人でもないのにひどい話だぜ{wait_press}
<!-- lit: Is it true that the kin of the dark god Loptous still survive? In big towns like Augusta and Mackily, every year lots of people are burned at the stake and killed in the name of "demon-hunting". They're not even criminals; it's a terrible business. -->

### Village 5: Macbeth
<!-- trigger: Visit: village 5 -->

#### `Village5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}アンフォニーの領主のマクベスは
金に汚いおとこでね
今までもさんざんわしらを苦しめた‖

あんなやつ､死んじまえばいいんだ！
<!-- lit: Macbeth, the lord of Anphony, is a man who's dirty about money. Up to now he's made us suffer no end. A guy like that, he ought to just drop dead! -->
{wait_press}

### Village 6: Mystletainn
<!-- trigger: Visit: village 6 -->

#### `Village6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}ノディオンのエルトシャン王は
伝説の十二人の聖戦士の一人
勇者ヘズルの末裔です‖

あの方がもつ魔剣ミストルティンは
シアルフィのティルフィング､
イザークのバルムンクと共に､‖

世界最強のつるぎなのです
<!-- lit: King Eldigan of Nordion is a descendant of the hero Hezul, one of the twelve crusaders of legend. The demon sword Mystletainn that he bears is, together with Sialfi's Tyrfing and Isaach's Balmung, one of the strongest swords in the world. -->
{wait_press}

### Village 7: Gossip
<!-- trigger: Visit: village 7 -->

#### `Village7`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}ちょっと､あんた､どう思う？
‖

ノディオンのエルトシャン王と
妹のラケシス姫､兄妹にしちゃあ
仲が良すぎると思わないかい？‖

あたしら､いつもうわさしているのさ
え？　そんなにヒマなのかって？
なんだい！　わるかったね！！{wait_press}
<!-- lit: Hey, you, what do you think? King Eldigan of Nordion and his sister Princess Lachesis, don't you think they're too close for a brother and sister? We're always gossiping about it. Eh? Have we got that much time on our hands, you say? What! Well, excuse me!! -->

### Village 8: War
<!-- trigger: Visit: village 8 -->

#### `Village8`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Townswoman -->
戦争はいやだねぇ
いつも泣くのは女や子供さ
あんたも早く恋人の処に帰ってやりなよ{wait_press}
<!-- lit: War is hateful, isn't it. It's always women and children who end up crying. You too, hurry home to your sweetheart. -->

### Village (Armorslayer)
<!-- trigger: Visit: the Armorslayer village -->

#### `VillageArmorslayer`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ほぉ～､これはよくきてくれたのぉ
ほうびにこの剣をやろう
‖

これはざんてつの剣といってな
固いよろいでも切り裂くことができる
不思議な剣じゃ‖

もし､おまえさんが使えなければ
中古屋にでも売ると良い､
良い金になるぞ{wait_press}
<!-- lit: Oh-ho, well, you've come, good of you. As a reward, I'll give you this sword. This is called the Armorslayer, a marvellous sword that can cut through even hard armour. If you can't use it, sell it to a second-hand dealer or the like. It'll fetch a good price. -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Lewyn-Erinys
<!-- trigger: Combat: Lewyn vs Erinys -->

#### `LewynErinysBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Erinys
{font_0}レヴィン王子！？
まさか､そんなはずが･･･
<!-- lit: Prince Lewyn?! Surely not, it can't be… -->
{wait_press}

### Battle Erinys-Chagall
<!-- trigger: Combat: Erinys vs Chagall -->

#### `ErinysChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Erinys
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}ふふふ､きさまか･･･
ようやく気付いたようだな
バカな女め！\
<!-- lit: Heh heh heh, it's you… So you've finally caught on, it seems. Stupid woman! -->
**Erinys:** {pause 16}{font_0}シャガール！　よくもだましたわね
あなただけは許せない
覚悟しなさい！！{wait_press}
<!-- lit: Chagall! How dare you deceive me! You, of all people, I cannot forgive. Prepare yourself!! -->

### Battle Lachesis-Chagall
<!-- trigger: Combat: Lachesis vs Chagall -->

#### `LachesisChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Lachesis
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}くっ､おまえはエルトシャンの妹だな
わしに刃向かうとは､どういうつもりだ
<!-- lit: Tch, you're Eldigan's sister. What do you mean by turning your blade on me? -->
**Lachesis:** {pause 16}{font_0}あなたを王などとは思いません！
はやく兄上を返しなさい！！
<!-- lit: I do not consider you any kind of king! Give my brother back at once!! -->
{wait_press}

### Battle Lachesis-Elliot
<!-- trigger: Combat: Lachesis vs Elliot -->

#### `LachesisElliotBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ElliotCh02
@right Lachesis
<!-- speaker: Elliot -->
**ElliotCh02:** {font_0}ラケシス姫､
いいかげんにあきらめたらどうだ
俺の妻になるなら命だけは助けてやるぞ\
<!-- lit: Princess Lachesis, why not give up already? If you'll be my wife, I'll at least spare your life. -->
**Lachesis:** {pause 16}{font_0}よらないで！　汚らわしい！！
あなたの妻になるくらいなら
死んだ方がましです！{wait_press}
<!-- lit: Don't come near me! Vile!! Rather than become your wife, I would sooner die! -->

### Battle Beowulf-Waltz
<!-- trigger: Combat: Beowulf vs Waltz -->

#### `BeowulfWaltzBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Waltz
@right Beowulf
**Waltz:** {font_0}ふっ､ベオ⅛ウルフか
俺と戦うには少し早すぎたようだな
<!-- lit: Heh, Beowulf, is it. Seems you're a bit too early to be fighting me. -->
**Beowulf:** {pause 16}{font_0}ああ､確かにな･･･だが俺も傭兵だ
命じられたからにはしかたねぇ･･･
<!-- lit: Yeah, true enough… but I'm a mercenary too. Once I've been ordered, there's no help for it… -->
{wait_press}

### Battle Lewyn-Macbeth
<!-- trigger: Combat: Lewyn vs Macbeth -->

#### `LewynMacbethBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Macbeth
@right Lewyn
**Macbeth:** {font_0}な､なんだおまえは･･･
<!-- lit: Wh-what are you… -->
**Lewyn:** {pause 16}{font_0}おまえがマクベスか？
おまえは王として失格のようだ
あきらめるんだな･･･{wait_press}
<!-- lit: So you're Macbeth? It seems you've failed as a king. Give it up… -->

### Battle Elliot
<!-- trigger: Combat: Elliot vs anyone -->

#### `ElliotBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}げっ･･･
なぜグランベル軍がここに！
‖

こうなったら
まとめて片付けてやる！
<!-- lit: Ugh… why is the Grannvale army here! If it's come to this, I'll finish you all off together! -->
{wait_press}

### Battle Philip
<!-- trigger: Combat: Philip vs anyone -->

#### `PhilipBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Philip
{font_0}グランベルめ･･･
私が生きているかぎり､
ハイライン城へは行かせぬ！{wait_press}
<!-- lit: Damn Grannvale… As long as I live, I will not let you through to Heirhein Castle! -->

### Battle Bordo
<!-- trigger: Combat: Bordo vs anyone -->

#### `BordoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bordo
{font_0}なにっ､グランベル軍だと！？
くそう･･･どいつもこいつも
役たたずどもめ！‖

こうなったら､ワシが相手だ！
<!-- lit: What, the Grannvale army?! Damn… every last one of them, good-for-nothings! If it's come to this, I'll be your opponent! -->
{wait_press}

### Battle Macbeth
<!-- trigger: Combat: Macbeth vs anyone -->

#### `MacbethBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Macbeth
{font_0}ま､まさか､グランベルか！？
くそっ､傭兵どもめ
いくら払ったと思っておる！‖

ううっ･･･こうなったら
私が相手だ！
<!-- lit: S-surely not, Grannvale?! Damn those mercenaries, how much do they think I paid them! Uuh… if it's come to this, I'll be your opponent! -->
{wait_press}

### Battle Waltz
<!-- trigger: Combat: Waltz vs anyone -->

#### `WaltzBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Waltz
{font_0}これも仕事だ､悪く思うなよ
<!-- lit: This is just work too. Don't take it personally. -->
{wait_press}

### Battle Beowulf
<!-- trigger: Combat: Beowulf vs anyone -->

#### `BeowulfBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Beowulf
{font_0}おまえにうらみはないが
･･･これも生きて行くためだ
<!-- lit: I've no grudge against you, but… this too is to stay alive. -->
{wait_press}

### Battle Clement
<!-- trigger: Combat: Clement vs anyone -->

#### `ClementBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Clement
{font_0}くそっ､侵略者め！
･･･かくなる上は､このワシが
相手になってくれるわ！{wait_press}
<!-- lit: Damn you, invaders! …Now that it has come to this, I myself will take you on! -->

### Battle Zane
<!-- trigger: Combat: Zane vs anyone -->

#### `ZaneBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Zane
{font_0}おのれグランベルめ･･････
こうなったら武人の意地だ！
まとめて片付けてくれるわ！{wait_press}
<!-- lit: Curse you, Grannvale… Now it's a warrior's pride at stake! I'll finish you all off together! -->

### Battle Erinys
<!-- trigger: Combat: Erinys vs anyone -->

#### `ErinysBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Erinys
{font_0}グランベルの騎士よ
レヴィン王子を返しなさい！！
<!-- lit: Knights of Grannvale, give Prince Lewyn back!! -->
{wait_press}

### Battle Chagall
<!-- trigger: Combat: Chagall vs anyone -->

#### `ChagallBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ちっ･･･あなどるなよ
きさまなどに
わしがたおせるものか{wait_press}
<!-- lit: Tch… don't underestimate me. As if the likes of you could beat me! -->

## Deaths
<!-- trigger: Defeated -->

### Death Elliot
<!-- trigger: Defeated: Elliot -->

#### `DeathQuote/Gen1EnemyNPC/ElliotCh02`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}ちくしょう･･･なぜいつも
エルトシャンばか⅛りが･･･
<!-- lit: Damn it… why is it always Eldigan, only ever him… -->
{pause 200}\

### Death Philip
<!-- trigger: Defeated: Philip -->

#### `DeathQuote/Gen1EnemyNPC/Philip`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Philip
{font_0}ボルドー様･･･
･･･お許しください･･･
<!-- lit: Lord Bordo… …forgive me… -->
{pause 200}\

### Death Bordo
<!-- trigger: Defeated: Bordo -->

#### `DeathQuote/Gen1EnemyNPC/Bordo`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bordo
{font_0}うう･･･ワシの城が･･････
<!-- lit: Uuh… my castle… -->
{wait_press}

### Death Macbeth
<!-- trigger: Defeated: Macbeth -->

#### `DeathQuote/Gen1EnemyNPC/Macbeth`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Macbeth
{font_0}ぐふっ･･･なんで私が･･･
<!-- lit: Guh… why me… -->
{pause 200}\

### Death Waltz
<!-- trigger: Defeated: Waltz -->

#### `DeathQuote/Gen1EnemyNPC/Waltz`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Waltz
{font_0}ま､まさか･･･
俺を倒せる奴がいるとは･･･
<!-- lit: S-surely not… that there'd be someone who could beat me… -->
{pause 200}\

### Death Beowulf
<!-- trigger: Defeated: Beowulf -->

#### `DeathQuote/Gen1EnemyNPC/Beowulf`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Beowulf
{font_0}うっ･･･ついてねえな･･･！
<!-- lit: Ugh… just my luck…! -->
{pause 200}\

### Death Clement
<!-- trigger: Defeated: Clement -->

#### `DeathQuote/Gen1EnemyNPC/Clement`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Clement
{font_0}くっ･･･おぼえておれ･･･
<!-- lit: Ngh… remember this… -->
{pause 200}\

### Death Erinys
<!-- trigger: Defeated: Erinys -->

#### `DeathQuote/Gen1EnemyNPC/Erinys`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Erinys
{font_0}ああ･･･ラーナ様･･･
お許し下さい･･･
<!-- lit: Ah… Lady Rahna… forgive me… -->
{pause 200}\

### Death Zane
<!-- trigger: Defeated: Zane -->

#### `DeathQuote/Gen1EnemyNPC/Zane`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Zane
{font_0}くっ･･･
これでアグストリアも
おわりか･････{pause 200}\
<!-- lit: Ngh… So this is the end of Augustria too… -->

### Death Chagall
<!-- trigger: Defeated: Chagall -->

#### `DeathQuote/Gen1EnemyNPC/ChagallCh02`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ううっ･･･ま､まってくれ
･･･いのちだけは･･･
<!-- lit: Uuh… w-wait… spare my life, at least… -->
{pause 200}\

## Appendix — Unused Scripts
<!-- trigger: Not played -->

### Battle Lewyn-Erinys: Another Version
<!-- trigger: Not played -->

#### `UnusedLewynErinysBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Erinys
{font_0}あっ､あなたはまさか･･･
レヴィン様！？
<!-- lit: Ah, you're… surely not… Lord Lewyn?! -->
{wait_press}

### "Phew, I'm Tired"
<!-- trigger: Not played -->

#### `UnusedTired`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Unit -->
{left}{open_box}{load_unit1_portrait}{font_0}はー､つかれた
<!-- lit: Phew, I'm tired. -->
{wait_press}
