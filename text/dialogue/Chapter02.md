# Chapter 2

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans west to Verdane. -->

#### `WorldMap1`

<!-- direction: Sigurd's portrait fades in on the second line and fades out after the last box. -->
{left}{font_0}ヴェルダン王国を制圧したシグルドは､
{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [160, 32]}{font_0}バーハラ城からの命令に従って‖

国境の城､エバンスの城主となり､
ディアドラを妻にむかえた｡‖
<!-- lit: TODO -->

{wm_fade_out_portrait WM_PortraitSlot1}\

<!-- direction: The camera pans north; **Augustria lights up** on the second line. -->

#### `WorldMap2`

{font_0}グランベルによるヴェルダン制圧は
{wm_highlight WMH_Agustria}{font_0}アグストリアに大きな混乱をもたらした｡‖
<!-- lit: TODO -->

{font_0}アグストリアの諸公たちは､
強い反グランベルの意思を示し‖
<!-- lit: TODO -->

#### `WorldMap3`

{font_0}あくまでも和平を重んじた
アグストリアの賢王イムカは‖

何者かの手によって暗殺された｡
<!-- lit: TODO -->
‖

<!-- direction: Chagall's portrait fades in as the second line begins. -->
代わって国を継いだのは
{wm_load_portrait WM_PortraitSlot2, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot2, [168, 36]}{font_0}イムカ王の長子､シャガール王子だった｡‖
<!-- lit: TODO -->

グランベルの国軍は
いまだ､はるか東のイザークにある｡‖
<!-- lit: TODO -->

#### `WorldMap4`

<!-- direction: The highlight clears and Chagall's portrait fades out; the camera pans south. The portraits of Macbeth of Anphony (top left), Bordo of Heirhein, Eldigan of Nordion and Clement of Mackily fade in as the first box ends, and fade out at the end. -->
{font_0}シャガールはアグストリアの諸公に
ヴェルダン侵略の命をくだした｡{wm_load_portrait WM_PortraitSlot1, PortraitMacbeth}{wm_fade_in_portrait WM_PortraitSlot1, [44, 8]}{pause 24}{wm_load_portrait WM_PortraitSlot3, PortraitBordo}{wm_fade_in_portrait WM_PortraitSlot3, [56, 80]}{pause 24}{wm_load_portrait WM_PortraitSlot4, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot4, [117, 96]}{pause 24}{wm_load_portrait WM_PortraitSlot5, PortraitClement}{wm_fade_in_portrait WM_PortraitSlot5, [184, 48]}{pause 4}‖
<!-- lit: TODO -->

{font_0}エバンス城を守るシグルドは
再び､戦いの真っただ中に立たされた｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: TODO -->

## The Opening: Nordion, Augusta, Heirhein, Evans
<!-- act: Heirhein -->
<!-- trigger: Chapter start -->

### Nordion: Eldigan Takes Leave
<!-- setting: INT. NORDION CASTLE — THRONE ROOM -->
<!-- direction: Fade in on Nordion. -->

#### `Opening1`

@left EldiganCh01
@right Lachesis
<!-- speaker: Eldigan -->
**EldiganCh01:** {font_0}ラケシス､{pause 4}俺はアグスティへむかう
おろかな挙兵などやめるよう
シャガール王におねがいする{pause 16}\
<!-- lit: TODO -->
**Lachesis:** お待ちください､兄上！
シャガール王は
ご自分のお父上すら手にかけたお方､‖‖

そんな方に､何を言ってもムダです
それどころか兄上の身すら危険です
<!-- lit: TODO -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** ラケシス､めったなことを言うな
シャガール様が前王を暗殺したという
うわさは俺もきいた‖

しか⅛し証拠があるわけではない
あきらめずにご説得もうしあげれば
王もきっとわかってくださると思う\
<!-- lit: TODO -->
**Lachesis:** {pause 12}しか⅛し･･･
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Lachesis:** {pause 16}エルト兄様･･･
<!-- lit: TODO -->
{wait_press}

### Augusta: Eldigan Before Chagall
<!-- setting: INT. AGUSTI CASTLE — HALL -->
<!-- direction: Eldigan rides in along the road and stops before the castle gate, facing up. -->

#### `Opening2`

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
<!-- lit: TODO -->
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
<!-- lit: TODO -->

<!-- speaker: Eldigan -->
**EldiganCh01:** ま､待って下さい！　シャガール陛下･･･！！
<!-- lit: TODO -->
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}{play_song $63}{pause 25}\
<!-- speaker: Chagall -->
**ChagallCh03:** ふっ､エルトシャンめ､めざわりな奴だ
よし､ハイラインのボルドーに
ノディオン攻略を命じよ‖

それがすみしだい
全軍でグランベルに進撃する
<!-- lit: TODO -->
‖

{left}
@left PortraitDialogueManfroy
<!-- direction: Manfroy's portrait loads on the left. -->
･･･シャガール陛下､
やっとご決心されましたな
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}マンフロイか､きさまの言うとおり
父上はこの手で暗殺した
‖‖

もはやあともどりはなるまい
しか⅛し本当に勝てるのだろうな
<!-- lit: TODO -->
‖

**Manfroy:** グランベルは
アグストリアとの不戦条約を信じて
全軍でイザークへ遠征中だ‖

いま攻め込めば必ず勝てるでしょう
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}むむっ､そうか
グランベルさえ倒せば
アグストリアが世界の支配者になれる‖‖

そうすれば､わしが皇帝になれるのだな
<!-- lit: TODO -->
‖

**Manfroy:** ふぉふぉふぉ･･･
･･･そうなる事をゆめみていなされ･････
<!-- lit: TODO -->
{wait_press}

### Nordion: Lachesis and Eve
<!-- setting: INT. NORDION CASTLE — THRONE ROOM -->

#### `Opening3`

@left Yves1
@right Lachesis
<!-- speaker: Eve -->
**Yves1:** {font_0}ラケシス様！　エルトシャン王が
アグスティでとらわれたとの報告が！
<!-- lit: TODO -->
**Lachesis:** {pause 16}えっ､兄上が！？
ああっ･･･だからあれほど
おとめしたのに･･･{wait_press}
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Lachesis:** {pause 16}エリオットは
私が彼のいいなりにならないから
腹をたてているのね‖‖

でもあんなキザな男は､大きらい！
私はエルト兄様のような人でなければ
すきにはなれないわ‖

だから､だれの妻にもならない･･･
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Lachesis:** {pause 16}わかっています
イーヴ､あなたには感謝しているの
でも無理はしないで､死んではだめです‖‖

エヴァ､アルヴァにも
ラケシスがあやまってたと伝えてね
<!-- lit: TODO -->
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
<!-- lit: TODO -->

### Heirhein: Bordo and Elliot
<!-- setting: INT. HEIRHEIN CASTLE — HALL -->

#### `Opening4`

@left Bordo
@right ElliotCh02
**Bordo:** {font_0}なに？　あのエルトシャンが
陛下のお怒りをかって､
地下牢にほうりこまれただと！？‖

よし！　エリオット！
このすきに､ノディオンを攻め落とすのだ
エルトシャンに､吠え面かかせてやれ！\
<!-- lit: TODO -->
<!-- direction: The bow knight appears only in this cutscene. -->
<!-- speaker: Elliot -->
**ElliotCh02:** {pause 16}か⅛しこまりました､父上
<!-- lit: TODO -->
{wait_press}

### Evans: Sigurd and Deirdre
<!-- setting: INT. EVANS CASTLE — THRONE ROOM -->

#### `Opening5`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､大変です！
エルトシャン様がアグスティ城に囚われ
ノディオンが攻撃されているとの事です‖

ラケシス王女から
援軍を請う書状がまいりました
<!-- lit: TODO -->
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
<!-- lit: TODO -->
‖

@swap left Deirdre
シグルド様､また戦いが始まるのですか
<!-- lit: TODO -->
**Sigurd:** {pause 16}ディアドラ､すまない
だが､私は
エルトシャンに多くの借りがある‖‖

不安な思いをしている彼の妹を
見捨てるわけにはいかないのだ
<!-- lit: TODO -->
‖

**Deirdre:** はい､わかっています
とめはしません
でも､私も一緒に行きます\
<!-- lit: TODO -->
**Sigurd:** {pause 16}えっ､それはだめだ
きみを危険なめに会わせたくない
<!-- lit: TODO -->
{wait_press}
**Deirdre:** {scroll_all}
シグルド様は約束して下さいました
絶対わたしを離さないって
わたし･･･不安なのです･･･‖

･････あなたと離れれば
二度と会えなくなるような気がして･･･
おねがいです､どうか私もおそばに･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ごめん･･･そうだったね
わかった､一緒に行こう
でも私の側を離れてはだめだよ{wait_press}
<!-- lit: TODO -->
**Deirdre:** {scroll_all}
はい！　シグルド様
<!-- lit: TODO -->
{wait_press}

## Elliot Marches on Nordion
<!-- trigger: Heirhein phase; first group moves -->
<!-- setting: EXT. HEIRHEIN ROAD — MAP -->

#### `ElliotCharge`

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
<!-- lit: TODO -->
{wait_press}

## Philip Holds Heirhein
<!-- trigger: Heirhein phase; second group moves -->
<!-- setting: EXT. HEIRHEIN CASTLE — MAP -->

#### `PhilipDefend`

@right Philip
我々の役目は城を守ることだ､いいな！
目先の敵にまどわされるな
{pause 8}自分の持ち場を死守せよ！{wait_press}
<!-- lit: TODO -->

## Anphony's Brigands
<!-- trigger: Turn 1, Anphony phase -->
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonyBrigandsSpawn`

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
<!-- lit: TODO -->
{wait_press}

## Mackily Waits
<!-- trigger: Turn 1, Mackily phase -->
<!-- setting: INT. MACKILY CASTLE — HALL -->

#### `MackilyWorried`

@right Clement
{font_0}ハイラインがノディオンを攻撃すると？
ううむ･･････どちらにつくのが得か･･･
‖

決着を確かめてからでも
おそくはあるまい､一兵たりとも動かすな
このまま様子を見るのだ{wait_press}
<!-- lit: TODO -->

## Sigurd and Lachesis
<!-- trigger: Talk: Sigurd → Lachesis -->
<!-- setting: EXT. NORDION — MAP -->
<!-- direction: Lachesis joins Sigurd's army, and (if she is unmarried) Dew's talk to her is set again. -->

#### `SigurdLachesisTalk`

@left Lachesis
@right Sigurd
**Lachesis:** {font_0}シグルド様！
たすけに来て下さったのですね
よかった､一時はどうなることかと･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ラケシス､無事でよかった
エルトシャンは､
まだ捕えられたままなのか！？{wait_press}
<!-- lit: TODO -->
**Lachesis:** {scroll_all}
はい､兄はまだアグスティに･･････
アグストリアの諸公は､
すべて敵になってしまいました‖

シグルド様､
どうか私に力をお貸しください
‖

なんとしても､
兄を救い出さなければ････！
<!-- lit: TODO -->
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
<!-- lit: TODO -->

## Heirhein Taken
<!-- trigger: Seize: Heirhein -->
<!-- setting: EXT. HEIRHEIN CASTLE — GATE -->

#### `HeirheinSeized`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様
ようやくハイラインを制圧できました
これからどうしますか？\
<!-- lit: TODO -->
**Sigurd:** {pause 16}うむ､当面の危機は去った
‖‖

しか⅛しエルトシャンは
まだアグスティにとらわれたままだ
それに･･･‖
<!-- lit: TODO -->

<!-- speaker: Oifey -->
**YoungOifey:** それに？
<!-- lit: TODO -->
**Sigurd:** {pause 16}中央の森にある開拓村が
盗賊達におそわれているそうだ
できることなら助けたい{wait_press}
<!-- lit: TODO -->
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
<!-- lit: TODO -->
{wait_press}

## Lewyn and Silvia
<!-- act: Anphony -->
<!-- trigger: Player phase; if Heirhein is seized -->
<!-- setting: EXT. SETTLERS' VILLAGE — FOUNTAIN -->

#### `LewynSilviaSpawn`

@left Lewyn
@right Civilian2
**Lewyn:** 村長､なんかさわがしいけど
どうしたんだ
<!-- lit: TODO -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}あ､旅の吟遊詩人さんだね
あんたも早く逃げる用意をしなさい
盗賊団がおそってくるんだ{wait_press}
<!-- lit: TODO -->
**Lewyn:** {scroll_all}
盗賊？　アグストリアの軍隊は
守ってくれないのか
<!-- lit: TODO -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}この国は今､内乱状態で
我々の事なんて
かまってるひまはないのさ‖‖

いや､それどころか
盗賊をあやつっているのは
‖

アンフォニー王だってうわさも
あるくらいだよ
<!-- lit: TODO -->
‖

**Lewyn:** それはひどい話だな､よしわかった
俺がちょっくら出かけて
ヤツらを片づけてやるよ‖

そのかわり､礼はたっぷりとはずみなよ
<!-- lit: TODO -->
<!-- speaker: Village Chief -->
**Civilian2:** {pause 16}あんた､またそんなホラをふいて
逃げるんならさっさと行きなよ
‖‖

わしらは､あんたの相手をしてるほど
ひまじゃないんだ
<!-- lit: TODO -->
‖

<!-- direction: Silvia's portrait loads on the right. -->
**Lewyn:** ちぇ､俺も信用ないな
まあ､いいか･･･
<!-- lit: TODO -->
{right}{unload_portrait}{close_box}{play_sfx2b $E0}{pause 30}{play_song $47}{pause 16}\
@right Silvia
ちょっと､レヴィン！
あたしをおいてどこに行くのよ
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
げっ､シルヴィア！
見つかっちまったか
<!-- lit: TODO -->
**Silvia:** {pause 16}なによ､人をさんざんもて遊んでおいて
用がなくなったら捨てるというの？
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Silvia:** {pause 16}だけどあたしの事を
かわいいって言ってくれた
あたし･･･うれしかったんだから･･･{wait_press}
<!-- lit: TODO -->
**Lewyn:** {scroll_all}
それは俺のくちぐせでさ､
別に深い意味は･･･
おいおい･･･こんなとこで泣くなよ‖

ほら､みんなが集まってきたじゃないか
わかった､わかった､いっしょに来なよ
‖

ただ⅛し､少々荒っぽいことになるぜ
覚悟はいいか
<!-- lit: TODO -->
**Silvia:** {play_sfx2b $E0}{pause 30}{play_song $73}{pause 16}いいよ
あたし､荒っぽいことは大好き！
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
ちっ､いま泣いてたと思ったら
もうわらってる
まるで子供みたいな娘だな･･･\
<!-- lit: TODO -->
**Silvia:** {pause 16}なんか言った？
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
なんでもないよ！　さあ､行くぜ！
<!-- lit: TODO -->
{wait_press}

## Erinys Reaches Augusta
<!-- trigger: Player phase; if Lewyn and Silvia have appeared -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ErinysGroupArrive`

@right Erinys
{font_0}あっ､あれがアグスティ城ね
ね､みんな､ひと休みしましょ
‖

街にいけばレヴィン王子の情報も
きけるかも知れないし
<!-- lit: TODO -->
{wait_press}

## Anphony Musters
<!-- trigger: Anphony phase; if Heirhein is seized -->

### Chagall and Macbeth
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonySpawn1`

@left ChagallCh03
@right Macbeth
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}バカ者め！　貴様が欲を出している間に
ハイラインが奪われたではないか！
‖

この不始末､
どう責任をとるつもりだ､マクベス！
<!-- lit: TODO -->
**Macbeth:** {pause 12}ひいいっ､
お許しください､シャガール様！
‖‖

今すぐ､
ヴォルツの傭兵軍団を出撃させます
<!-- lit: TODO -->
{wait_press}

### Waltz and Beowulf
<!-- setting: EXT. ANPHONY ROAD — MAP -->

#### `AnphonySpawn2`

@left Waltz
@right Beowulf
**Waltz:** {font_0}ちっ､出撃命令か
まあしかたねぇな
‖

だが俺達から行くこともあるまいよ
戦闘がはじまるまで
この場所で様子を見よう‖

おい､ベオ⅛ウルフ､貴様はどうする？
<!-- lit: TODO -->
**Beowulf:** {pause 16}今度ばか⅛りは､気が乗らねえなあ
あのマクベスとか言う野郎､気にくわねぇ
そろそろ別の雇い主でも探そうと思う{wait_press}
<!-- lit: TODO -->
**Waltz:** {scroll_all}
好きにしな､俺たち傭兵は自由きまま
だれに仕えようとかまわねぇ
‖

今日は仲間でも明日は敵同士
それもまた面白いじゃねえか
<!-- lit: TODO -->
**Beowulf:** {pause 16}そうだな
しか⅛しあんたとは戦いたくないぜ
俺じゃ､とても勝ち目はないからな{wait_press}
<!-- lit: TODO -->
**Waltz:** {scroll_all}
ふっ､俺をやれるヤツはいねぇよ
この世界ひろしと言えどもな･･･
<!-- lit: TODO -->
{wait_press}

## Waltz Charges
<!-- trigger: Anphony phase, second group moves; if Anphony's units have fought Sigurd's -->
<!-- setting: EXT. ANPHONY ROAD — MAP -->

#### `WaltzCharge`

@right Waltz
{font_0}よーし､いよいよだ
野郎ども､一歩もひくんじゃねえぞ！
傭兵軍団の力を見せてやれ！！{wait_press}
<!-- lit: TODO -->

## Hiring Beowulf
<!-- trigger: Talk: anyone → Beowulf -->

### Hiring Beowulf: With the Money
<!-- trigger: Talk: anyone → Beowulf; if the talker has 10,000 gold -->

#### `BeowulfTalkSuccess`

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** 俺を雇いたいのか
それなら１００００ゴールドよこしな
‖

･･･よし､確かに受け取った
もらった金の分ぐらいは働いてやるぜ
<!-- lit: TODO -->
{wait_press}

### Hiring Beowulf: Without Money
<!-- trigger: Talk: anyone → Beowulf; if the talker has under 10,000 gold -->

#### `BeowulfTalkNoMoney`

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** 俺を雇いたいなら
１００００ゴールドよこしな
金をもってなきゃ､話にならねえ{wait_press}
<!-- lit: TODO -->

## Anphony Taken: The Envoy from Belhalla
<!-- trigger: Seize: Anphony -->
<!-- setting: INT. ANPHONY CASTLE — HALL -->

#### `AnphonySeized`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
バーハラからフィラート卿がおみえです
<!-- lit: TODO -->
‖

@swap left OldEmissary
**Sigurd:** これはフィラート卿
よくおいで下さいました
<!-- lit: TODO -->
‖

<!-- speaker: Envoy -->
**OldEmissary:** シグルドどの､ついにアグストリアと
全面戦争になりましたな
戦況はいかがですかな\
<!-- lit: TODO -->
**Sigurd:** {pause 16}なんとか戦っておりますが
苦労しております
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
ところでシグルドどの､
言いにくいことだが･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}はい､なんでしょう？
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Sigurd:** {pause 16}え､そんなバカな！
いったい､誰がそんな事を･･･
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
レプトール公爵や､ランゴバルト卿です
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうですか･･･あのお二人は
父を憎んでおられるから･･･
しか⅛し､それにしてもひどい事を･･･{wait_press}
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Sigurd:** {pause 16}わか⅛りました､ところでフィラート卿
イザークとの戦いは
まだ終わらないのですか{wait_press}
<!-- lit: TODO -->
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
報告では､ほぼ片がついたようです
あなたのお父上もクルト殿下とともに
まもなく､凱旋されるでしょう\
<!-- lit: TODO -->
**Sigurd:** {pause 16}クルト様もご無事でなによりです
あの方には
まだ､お妃がいらっしゃらないから‖‖

もしもの事でもあれば
王家の血が絶えてしまうと
父はいつも心配しておりました‖
<!-- lit: TODO -->

<!-- speaker: Envoy -->
**OldEmissary:** そうです､我々も早くお妃をと
申し上げているのですが･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}なにか理由でもあるのですか？
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
うむ･･･これは宮廷でも
一部の者しか知らない話ですが･･･
‖

王子は過去にある女性を深く愛されて
いまだに､その方を
忘れられないのだそうです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}その方とは
なぜ結ばれなかったのですか
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy (the story begins) -->
それは･･･
あなたには何もかもお話ししましょう
二十年ほど前の事{play_sfx2b $E4}{wait_press}{play_song $62}{pause 15}{scroll}
<!-- lit: TODO -->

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
<!-- lit: TODO -->
**Sigurd:** {pause 16}･･･そんな事が･･･
では､アルヴィス卿の母上は･･･
<!-- lit: TODO -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
そうです
アルヴィスどのは七才くらいでしたかな
一度に両親をなくされ､哀れでした\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうですか･･･
でも､哀れなのは王子も同じですね
そしてその夫人も･･･{wait_press}
<!-- lit: TODO -->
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
<!-- lit: TODO -->
{wait_press}

## Mackily Turns; Chagall Deceives Erinys
<!-- act: Mackily -->
<!-- trigger: Mackily phase; if Anphony is seized -->

### Clement
<!-- setting: INT. MACKILY CASTLE — HALL -->

#### `MackilySpawn1`

@right Clement
{font_0}なに､アンフォニーまで制圧されただと
むむ･･･さては奴ら
アグストリアを征服するつもりか‖

こうなっては､戦うほかはない
シューターを配置につかせろ
‖

グランベル軍を
アグスティへ行かせてはならん！
<!-- lit: TODO -->
{wait_press}

### Erinys and Chagall
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `MackilySpawn2`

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
<!-- lit: TODO -->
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
<!-- lit: TODO -->

**Erinys:** な､なんてこと･･･
わか⅛りました､今すぐエバンスにむかい
王子を助け出してきます‖

シレジアのラーナ王妃からは
他国との争いをさけよと言われましたが
やむをえません‖

グランベル軍は見つけしだい
攻撃いたします
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}おお､それは願ってもない
よろしく頼むぞ
<!-- lit: TODO -->
{wait_press}
**Erinys:** {scroll_all}
では､失礼します
<!-- lit: TODO -->
{wait_press}

### Chagall Alone
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `MackilySpawn3`

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ふっ､行ったか･･･バカな女め･･･
よし､アグスティからも騎士団をだせ！
一気にけりをつけるのだ！！{wait_press}
<!-- lit: TODO -->

## Lewyn and Erinys
<!-- trigger: Talk: Lewyn → Erinys -->
<!-- setting: EXT. FIELD — MAP -->
<!-- direction: Afterwards Erinys joins Sigurd's army. -->

#### `LewynErinysTalk`

@left Lewyn
@right Erinys
**Lewyn:** {font_0}フュリー！？
おまえ､こんなところで何をしてるんだ
<!-- lit: TODO -->
**Erinys:** {pause 16}え？　あなたは･･･
ま､まさか　レヴィン王子？
･･･そんな姿で､どうしたのです？！{wait_press}
<!-- lit: TODO -->
**Lewyn:** {scroll_all}
ああ､この服か･･･
俺はいま旅の吟遊詩人をやってる
どうだい､にあってるだろ？\
<!-- lit: TODO -->
**Erinys:** {pause 16}･･･でも､どうして･･･
‖‖

･････王子がエバンスに
とらわれているときいて
あわててやってきたのに･･･‖
<!-- lit: TODO -->

**Lewyn:** 俺がエバンスにとらわれているだと？
だれがそんな事をいったんだ
<!-- lit: TODO -->
**Erinys:** {pause 16}アグスティのシャガール王が･･･
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Erinys:** {pause 16}レヴィン様､シルヴィアって･･･
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
いや､その･･･まあ､いいさ
とにかく､なぜおまえがここにいる？
<!-- lit: TODO -->
**Erinys:** {pause 16}もちろん
王子をシレジアに連れ戻すためです
‖‖

王子が誰にも告げずに国をでて
もう二年ちかく､
ラーナ王妃はとても心配なさっています‖

どうか一緒におかえりください
<!-- lit: TODO -->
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
<!-- lit: TODO -->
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
<!-- lit: TODO -->

**Lewyn:** フュリー･･･
おまえまで泣くことはないだろう
‖

かんべんしてくれよ
俺は女の涙によわいんだから
‖

わかったよ
でも､もう少しかんがえさせてくれ
決心がつけば母上のもとに帰るから\
<!-- lit: TODO -->
**Erinys:** {pause 16}では､王子が戻られるまで
私もおそばに居させてください
‖‖

王子がご無事だったことは
部下達に伝えさせます
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Erinys:** {pause 16}はい･･･
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
おいおい､冗談だよ
本気にするな
‖

まったくフュリーは気まじめなんだから､
･･･おまえは誰にも負けないほど可愛いさ
今のままで十分だよ\
<!-- lit: TODO -->
<!-- direction: Erinys joins, and her four riders fly away. -->
**Erinys:** {pause 16}は､はい･･･あ､いえ･･･
<!-- lit: TODO -->
{wait_press}

## Mackily Taken
<!-- trigger: Seize: Mackily -->
<!-- setting: INT. MACKILY CASTLE -->

#### `MackilySeized`

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}よし､マッキリーは制圧した
次はいよいよ王都アグスティだ
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい､シグルド様
でもアグスティにはまだ
大軍が残っているとの情報もあります‖‖

どうかお気をつけて
<!-- lit: TODO -->
‖

**Sigurd:** うむ､そうだな､シャガールの事だ
いったい何をたくらんでいるか･･･
<!-- lit: TODO -->
{wait_press}

## Augusta: Chagall, Manfroy and Sandima
<!-- act: Augusta -->
<!-- trigger: Augusta phase; if Mackily is seized -->

### The Plot Behind the War
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `AgustiSpawn1`

@left ChagallCh03
@right Zane
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}なにっ､マッキリーまで落とされただと？
ザイン､こうなってはしかたない
貴様は残りの全軍をひきいて出陣せよ！\
<!-- lit: TODO -->
**Zane:** {pause 16}はぁ､しか⅛し･･･
<!-- lit: TODO -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
つべこべいわず､はやく行け！！
<!-- lit: TODO -->
@swap right PortraitDialogueManfroy
シャガールよ､みぐるしいぞ
なにも､まだ負けたわけではあるまいに
<!-- lit: TODO -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
きさまはマンフロイ！
‖

ぐぐっ･･･
貴様の言うとおりにしていたらこの様だ
いったいどうしてくれる！\
<!-- lit: TODO -->
**Manfroy:** {pause 16}ふっふっふ､わしはただ
王がじゃまなら殺せと言ったまでだ
‖‖

すべては､おまえの野心からでたこと
そうではないかの
<!-- lit: TODO -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** くそっ､シグルドの軍が
ここまで強いとはおもわなかった･･･
‖

マンフロイ､おしえてくれ､
俺はいったいどうすればよいのだ
<!-- lit: TODO -->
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
<!-- lit: TODO -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** そ､そうだな
エルトシャンなら助けてくれるだろう
わかった､そうしよう‖
<!-- lit: TODO -->

{unload_portrait}{close_box}
**Manfroy:** {play_sfx2b $E0}{pause 30}{play_song $7A}{pause 80}ふっ､バカめ･･･
<!-- lit: TODO -->
‖

@left Sandima
マンフロイ大司教､
クルト王子の殺害､
たしかに見とどけました\
<!-- lit: TODO -->
**Manfroy:** {pause 16}そうか､あやつら､
面白いように動いてくれる
‖‖

われらが宿敵､ナーガの一族も
残るはあのおいぼれ一人
ヤツがくたばるのも､時間の問題じゃ‖

あとは暗黒神さえ復活できれば､
われらが世になる･･･
<!-- lit: TODO -->
‖

**Sandima:** アルヴィス様は大司教の申し入れを
承知されたのですか？
<!-- lit: TODO -->
**Manfroy:** {pause 16}きかぬ訳にはいくまい
奴の体にはロプトウスの血が流れておる
‖‖

もしその事がもれれば､奴は捕らえられ
暗黒神の一族として火あぶりの刑となる
‖

あの気位のたかい男が
そんな事をがまんできるものか
<!-- lit: TODO -->
‖

**Sandima:** では､国王を裏切り
自らが皇帝になると･･･
<!-- lit: TODO -->
**Manfroy:** {pause 16}うむ･･･だが､それだけでは足りぬ
‖‖

ロプトウス神が転生するためには､
アルヴィスと･･･もう一人､
･･･あの女の娘が必要なのだ･･･{wait_press}{play_sfx2b $E0}\
<!-- lit: TODO -->

### Zane Rides Out
<!-- setting: EXT. AGUSTI — MAP -->

#### `AgustiSpawn2`

@right Zane
出撃だ！
祖国のために死ねることを､誇りと思え！
<!-- lit: TODO -->
{wait_press}

## Augusta Taken
<!-- trigger: Seize: Augusta -->

### The Knight Ring
<!-- trigger: Seize: Augusta; if Lachesis joined, and Eve, Eva and Alva alive -->
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `EndingKnightRing`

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
<!-- lit: TODO -->
{wait_press}

### Eldigan's Terms
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `Ending`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､シャガール王は重傷ですが
まだ生きておられる様です
王宮の司祭が手当をしているとの事です\
<!-- lit: TODO -->
**Sigurd:** {pause 16}戦場からシャガール王を
助け出したものがいたときいたが
いったい誰なのだろう{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

@swap left EldiganCh01
<!-- speaker: Eldigan -->
俺だ､シグルド
･････俺が王を助け出した
アグスティの王族は､もはや彼しかいない‖

たとえどんな人間だろうと
俺にとっては主君である事にちがいない
死なすわけにはいかぬ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}あっ､エルトシャン！？
無事だったのか！
‖‖

よかった､捕らえられたときいたから
探していたんだ
<!-- lit: TODO -->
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
<!-- lit: TODO -->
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
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Sigurd:** {pause 16}むろんだ､私はきみを裏切りはしない
信用してくれ､エルトシャン
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Dew-Lachesis
<!-- trigger: Talk: Dew → Lachesis; if unmarried -->
<!-- setting: EXT. FIELD — MAP -->

#### `DewLachesisTalk`

@left Dew
@right Lachesis
**Dew:** {font_0}ラケシスさん､探していたんだよ
面白い剣を見つけたから､
ラケシスさんにあげようと思ってさ\
<!-- lit: TODO -->
**Lachesis:** {pause 16}まあ､本当､変わった剣ね
初めて見るものだけど･･･
<!-- lit: TODO -->
{wait_press}
**Dew:** {scroll_all}
盗賊の剣ってところさ
これで悪い奴らをやっつけてよ
<!-- lit: TODO -->
**Lachesis:** {pause 16}うれしいけど･･･でも､
私がいただいてもいいのか⅛しら？
デューは使わないの？{wait_press}
<!-- lit: TODO -->
**Dew:** {scroll_all}
いいって､気にしないでよ
おいらが使ったところで､
あんまり意味がないんだ･･･‖

へへ､まあとにかく､役に立つ剣だよ！
じゃあねっ
<!-- lit: TODO -->
{wait_press}

### Talk Deirdre-Ethlyn
<!-- trigger: Talk: Deirdre → Ethlyn -->
<!-- setting: EXT. FIELD — MAP -->

#### `DeirdreEthlynTalk`

@left Ethlyn
@right Deirdre
**Ethlyn:** {font_0}ディアドラ様､おけがはありませんか？
兄上は､お姉さまのことを､
とても心配していました\
<!-- lit: TODO -->
**Deirdre:** {pause 16}エスリン様･･･
ありがとう
わたしなら大丈夫です‖‖

わたしは
シグルド様と一緒にいられることが
うれしいのです‖
<!-- lit: TODO -->

**Ethlyn:** あなたのような､やさしい人に愛されて
兄上は幸せですね
<!-- lit: TODO -->
**Deirdre:** {pause 16}エスリン様､
あなたに差し上げたいものがあります
どうぞこれをお持ち下さい{wait_press}
<!-- lit: TODO -->
**Ethlyn:** {scroll_all}
えっ･･･あっ､これは光の剣！？
･･･こんな大事なものを
私にくださるのですか？\
<!-- lit: TODO -->
**Deirdre:** {pause 16}はい､少しはお役にたつと思います
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
ありがとう､ディアドラ様！
私の宝物にいたします！
<!-- lit: TODO -->
{wait_press}

### Talk Quan-Finn
<!-- trigger: Talk: Quan → Finn; after Heirhein is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanFinnTalk`

@left Quan
@right Finn
**Quan:** {font_0}フィン､この戦いは
アグストリアの騎士が相手だ
今までのような蛮族とはちがう‖

これまでの武器では､
苦戦はまぬがれぬだろう､
この槍をおまえにやろう\
<!-- lit: TODO -->
**Finn:** {pause 16}これは､勇者の槍･･･
この槍をいただいてもよいのですか？
<!-- lit: TODO -->
{wait_press}
**Quan:** {scroll_all}
おまえは､私の部下であるだけでなく
レンスターに仕えてくれる大切な騎士だ
この戦いで失うわけにはいかない‖

私が今してやれるのは､これくらいだが
受け取ってほしい
<!-- lit: TODO -->
**Finn:** {pause 16}ありがとうございます
キュアン様
<!-- lit: TODO -->
{wait_press}

### Talk Sigurd-Lewyn
<!-- trigger: Talk: Sigurd → Lewyn; after Lewyn and Silvia appear -->
<!-- setting: EXT. FIELD — MAP -->

#### `SigurdLewynTalk`

@left Sigurd
@right Lewyn
**Sigurd:** {font_0}きみがレヴィン？
村人を助けてくれたそうだね
ありがとう､礼を言う‖

旅の吟遊詩人ときいたが
魔法が使えるとはおどろきだね
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}まあね､魔法も芸のうちさ
ふーん､あんたがシグルド公子か
‖‖

わざわざ
よその国までおしかけて戦争するとは
よっぽどヒマらしいな‖
<!-- lit: TODO -->

**Sigurd:** {font_0}きみは怒っているようだね
<!-- lit: TODO -->
**Lewyn:** {pause 16}当たり前だ､ちょっとは
働いてる者の身にもなってみろ
‖‖

ドンパチやるのは勝手だが
俺達は迷惑なんだよ！
<!-- lit: TODO -->
‖

**Sigurd:** {font_0}すまない､確かにその通りだ
この国の人々には
申し訳ないと思っている\
<!-- lit: TODO -->
**Lewyn:** {pause 16}口先だけならなんとでも言えるさ
本当に悪いと思っているなら
今すぐ国に帰ったらどうだ{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{font_0}そうだな･･･わかった
みんなに相談してみよう
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}おいおい､本気なのか
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}もちろんだ､
私もずっとかんがえていた
きみに言われてやっと決心がついたよ‖

戦争はやめる
シャガール王と話し合ってみるよ
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}あの男に何を言ってもムダさ
‖‖

グランベルが兵を引き上げれば
協力した住民をかたっぱしから
処刑するだろう‖

あんたはそれでもいいのか
<!-- lit: TODO -->
‖

**Sigurd:** {font_0}それは･･･しか⅛し･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}ははは､もういいよ
やっぱりあんたは思っていた通りの人だ
俺も協力させてもらうぜ{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{font_0}え？　きみはいったい･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}俺はただの旅人･･･吟遊詩人さ
<!-- lit: TODO -->
{wait_press}

### The Sentry in the Mountains
<!-- trigger: Sigurd's unit next to the mountain sentry; if Heirhein is seized and Anphony is not -->
<!-- setting: EXT. EASTERN MOUNTAINS — MAP -->

#### `MountainArmorTalk`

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
<!-- lit: TODO -->
{wait_press}

### Talk Beowulf-Lachesis
<!-- trigger: Talk: Beowulf → Lachesis; if unmarried; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `BeowulfLachesisTalk`

@left Beowulf
@right Lachesis
**Beowulf:** {font_0}へぇー､
あんたがノディオンのお姫さまか
<!-- lit: TODO -->
**Lachesis:** {pause 16}失礼な方ね､あなたは誰なの！
<!-- lit: TODO -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}おっ､これはすまねぇ
俺はベオ⅛ウルフっていうしがない傭兵さ
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}それでわたしに何かご用なの？
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}まあっ､そんなことを
あなたに言われるすじあいはないわ！
大きなおせわでしょ{wait_press}
<!-- lit: TODO -->
**Beowulf:** {scroll_all}
{font_0}ふふっ､さすがはエルトシャンの妹だ
気だけは強いようだな
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}え？　･･･にいさまをごぞんじなの
<!-- lit: TODO -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}ああ､ヤツとは昔からの付き合いだ
おまえのことも頼まれていたから､
こんなおせっかいをしている\
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}あっ､そうだったの･･･
ごめんなさい
<!-- lit: TODO -->
{wait_press}
**Beowulf:** {scroll_all}
{font_0}まあいいさ
よし､少しばか⅛り戦い方を教えてやろう
これもエルトシャンのためだ\
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}はい､お願いします！！
<!-- lit: TODO -->
{wait_press}

### Talk Alec-Silvia
<!-- trigger: Talk: Alec → Silvia; if unmarried; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `AlecSilviaTalk`

@left Alec
@right Silvia
**Alec:** {font_0}おっ､あんたがシルヴィアか
うーん､いいね､可愛いよ
<!-- lit: TODO -->
**Silvia:** {pause 16}{font_0}へぇー､ここの人達って
カタブツばか⅛りかと思ってたけど､
まともな男もいたんだ{wait_press}
<!-- lit: TODO -->
**Alec:** {scroll_all}
{font_0}そうさ､まともなのは俺だけだな
俺､あんたみたいな子､大好きだぜ
<!-- lit: TODO -->
**Silvia:** {pause 16}{font_0}ありがとう
<!-- lit: TODO -->
{wait_press}
**Alec:** {scroll_all}
{font_0}ヒマができたらゆっくり話がしたい
いいだろ
<!-- lit: TODO -->
**Silvia:** {pause 16}{font_0}うん､あたしの踊りもみせてあげるね
‖‖

誰にも見せていない特別のヤツ､
ちょっと恥ずか⅛しいけど
あんたなら見せたげる‖
<!-- lit: TODO -->

**Alec:** {font_0}そ､そうか･･･楽しみにしてるぜ･･･
<!-- lit: TODO -->
{wait_press}

### Talk Silvia-Sigurd
<!-- trigger: Talk: Silvia → Sigurd; after Anphony is seized -->
<!-- setting: EXT. FIELD — MAP -->

#### `SilviaSigurdTalk`

@left Silvia
@right Sigurd
**Silvia:** {font_0}きゃー､シグルド様だわ！！
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}あれ？　きみは踊り子？
ここは戦場だぞ､
危険だから城に戻りなさい{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}シグルド様､あたしのこと知らないの？
あたしシルヴィアでーす
シルヴィって呼んでもいいよ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}･･･すまないが
子供の相手をしているヒマはないんだ
いい子だから帰りなさい{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}ムッ･･･
このセクシーなあたしを
子供だと思ってる‖

シグルド様ったら意外に
つまんない男かもしんない･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}おいおい､きこえてるよ
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}まあいいわ
あたしは戦場に咲いた花だもの
散るときはパアーっと散ってあげる\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}まいったな､この子は･･･
<!-- lit: TODO -->
{wait_press}

### Talk Erinys-Sigurd
<!-- trigger: Talk: Erinys → Sigurd; after Lewyn talks to Erinys -->
<!-- setting: EXT. FIELD — MAP -->

#### `ErinysSigurdTalk`

@left Erinys
@right Sigurd
**Erinys:** {font_0}あなたがシグルド様？
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}ああ､そうだが､きみは？
<!-- lit: TODO -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}シレジアの騎士､フュリーです
レヴィン王子をお守りするため
しばらくご一緒させていただきます\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}レヴィン王子？
いったい何のことだ
<!-- lit: TODO -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}レヴィン様は
シレジア王家の正当なる後継者
‖

風の聖戦士､
セティ様の力を受け継ぐ方です
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}えっ､あのレヴィンが！？
そうか･･･なにかあるとは思っていたが
シレジアの王子だったとはな‖‖

でもなぜ吟遊詩人なんかに･･･
<!-- lit: TODO -->
‖

**Erinys:** {font_0}いろいろと､いきさつはあるのですが
私の口からは申し上げられません
しばらくそっとしておいて下さい\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}わかった
彼とは今までどおり付き合おう
‖‖

フュリー､ペガサスナイトのきみが
協力してくれるなら大助か⅛りだ
どうか､よろしくたのむ‖
<!-- lit: TODO -->

**Erinys:** {font_0}はい､おまかせ下さい！
<!-- lit: TODO -->
{wait_press}

## Events

### Arden Finds a Ring
<!-- trigger: Reaches: the ring tile (Arden); once -->
<!-- setting: EXT. FIELD — MAP -->

#### `ArdenPursuitRing`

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
<!-- lit: TODO -->

### Chulainn in the Arena
<!-- trigger: Enters castle: Evans, Heirhein, Anphony, Mackily or Nordion, after beating Chulainn in the arena -->
<!-- setting: INT. ALLEY -->
<!-- direction: Afterwards Chulainn joins and is placed at the castle. -->

#### `ChulainnRecruitment`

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
<!-- lit: TODO -->

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village (Bargain Band)
<!-- trigger: Visit: the Bargain Band village -->

#### `VillageBargainBand`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
助けてくれてありがとう
お礼に私の大切なものをあげるわ
‖

ほら､きれいなうでわでしょ
これを付けてると､お店のおじさんが
サービスしてくれるのよ{wait_press}
<!-- lit: TODO -->

### Village 1: Clement's Staff
<!-- trigger: Visit: village 1; opens when Lewyn and Silvia appear -->

#### `Village1`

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
<!-- lit: TODO -->
{wait_press}

### Village 2: The Late King
<!-- trigger: Visit: village 2 -->

#### `Village2`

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
<!-- lit: TODO -->
{wait_press}

### Village 3: Eldigan Is Too Honest
<!-- trigger: Visit: village 3 -->

#### `Village3`

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}エルトシャン王はまじめすぎるのです
だから､シャガール王なんかに
とらわれて･･･‖

おねがいします
エルトシャン様を､お助け下さい
<!-- lit: TODO -->
{wait_press}

### Village 4: The Witch Hunts
<!-- trigger: Visit: village 4 -->

#### `Village4`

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
<!-- lit: TODO -->

### Village 5: Macbeth
<!-- trigger: Visit: village 5 -->

#### `Village5`

@right Civilian2
<!-- speaker: Villager -->
{font_0}アンフォニーの領主のマクベスは
金に汚いおとこでね
今までもさんざんわしらを苦しめた‖

あんなやつ､死んじまえばいいんだ！
<!-- lit: TODO -->
{wait_press}

### Village 6: Mystletainn
<!-- trigger: Visit: village 6 -->

#### `Village6`

@right Civilian2
<!-- speaker: Villager -->
{font_0}ノディオンのエルトシャン王は
伝説の十二人の聖戦士の一人
勇者ヘズルの末裔です‖

あの方がもつ魔剣ミストルティンは
シアルフィのティルフィング､
イザークのバルムンクと共に､‖

世界最強のつるぎなのです
<!-- lit: TODO -->
{wait_press}

### Village 7: Gossip
<!-- trigger: Visit: village 7 -->

#### `Village7`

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
<!-- lit: TODO -->

### Village 8: War
<!-- trigger: Visit: village 8 -->

#### `Village8`

@right CivilianWoman
<!-- speaker: Townswoman -->
戦争はいやだねぇ
いつも泣くのは女や子供さ
あんたも早く恋人の処に帰ってやりなよ{wait_press}
<!-- lit: TODO -->

### Village (Armorslayer)
<!-- trigger: Visit: the Armorslayer village -->

#### `VillageArmorslayer`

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
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Lewyn-Erinys
<!-- trigger: Combat: Lewyn vs Erinys -->

#### `LewynErinysBattleQuote`

@right Erinys
{font_0}レヴィン王子！？
まさか､そんなはずが･･･
<!-- lit: TODO -->
{wait_press}

### Battle Erinys-Chagall
<!-- trigger: Combat: Erinys vs Chagall -->

#### `ErinysChagallBattleQuote`

@left ChagallCh03
@right Erinys
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}ふふふ､きさまか･･･
ようやく気付いたようだな
バカな女め！\
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}シャガール！　よくもだましたわね
あなただけは許せない
覚悟しなさい！！{wait_press}
<!-- lit: TODO -->

### Battle Lachesis-Chagall
<!-- trigger: Combat: Lachesis vs Chagall -->

#### `LachesisChagallBattleQuote`

@left ChagallCh03
@right Lachesis
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}くっ､おまえはエルトシャンの妹だな
わしに刃向かうとは､どういうつもりだ
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}あなたを王などとは思いません！
はやく兄上を返しなさい！！
<!-- lit: TODO -->
{wait_press}

### Battle Lachesis-Elliot
<!-- trigger: Combat: Lachesis vs Elliot -->

#### `LachesisElliotBattleQuote`

@left ElliotCh02
@right Lachesis
<!-- speaker: Elliot -->
**ElliotCh02:** {font_0}ラケシス姫､
いいかげんにあきらめたらどうだ
俺の妻になるなら命だけは助けてやるぞ\
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}よらないで！　汚らわしい！！
あなたの妻になるくらいなら
死んだ方がましです！{wait_press}
<!-- lit: TODO -->

### Battle Beowulf-Waltz
<!-- trigger: Combat: Beowulf vs Waltz -->

#### `BeowulfWaltzBattleQuote`

@left Waltz
@right Beowulf
**Waltz:** {font_0}ふっ､ベオ⅛ウルフか
俺と戦うには少し早すぎたようだな
<!-- lit: TODO -->
**Beowulf:** {pause 16}{font_0}ああ､確かにな･･･だが俺も傭兵だ
命じられたからにはしかたねぇ･･･
<!-- lit: TODO -->
{wait_press}

### Battle Lewyn-Macbeth
<!-- trigger: Combat: Lewyn vs Macbeth -->

#### `LewynMacbethBattleQuote`

@left Macbeth
@right Lewyn
**Macbeth:** {font_0}な､なんだおまえは･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}おまえがマクベスか？
おまえは王として失格のようだ
あきらめるんだな･･･{wait_press}
<!-- lit: TODO -->

### Battle Elliot
<!-- trigger: Combat: Elliot vs anyone -->

#### `ElliotBattleQuote`

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}げっ･･･
なぜグランベル軍がここに！
‖

こうなったら
まとめて片付けてやる！
<!-- lit: TODO -->
{wait_press}

### Battle Philip
<!-- trigger: Combat: Philip vs anyone -->

#### `PhilipBattleQuote`

@right Philip
{font_0}グランベルめ･･･
私が生きているかぎり､
ハイライン城へは行かせぬ！{wait_press}
<!-- lit: TODO -->

### Battle Bordo
<!-- trigger: Combat: Bordo vs anyone -->

#### `BordoBattleQuote`

@right Bordo
{font_0}なにっ､グランベル軍だと！？
くそう･･･どいつもこいつも
役たたずどもめ！‖

こうなったら､ワシが相手だ！
<!-- lit: TODO -->
{wait_press}

### Battle Macbeth
<!-- trigger: Combat: Macbeth vs anyone -->

#### `MacbethBattleQuote`

@right Macbeth
{font_0}ま､まさか､グランベルか！？
くそっ､傭兵どもめ
いくら払ったと思っておる！‖

ううっ･･･こうなったら
私が相手だ！
<!-- lit: TODO -->
{wait_press}

### Battle Waltz
<!-- trigger: Combat: Waltz vs anyone -->

#### `WaltzBattleQuote`

@right Waltz
{font_0}これも仕事だ､悪く思うなよ
<!-- lit: TODO -->
{wait_press}

### Battle Beowulf
<!-- trigger: Combat: Beowulf vs anyone -->

#### `BeowulfBattleQuote`

@right Beowulf
{font_0}おまえにうらみはないが
･･･これも生きて行くためだ
<!-- lit: TODO -->
{wait_press}

### Battle Clement
<!-- trigger: Combat: Clement vs anyone -->

#### `ClementBattleQuote`

@right Clement
{font_0}くそっ､侵略者め！
･･･かくなる上は､このワシが
相手になってくれるわ！{wait_press}
<!-- lit: TODO -->

### Battle Zane
<!-- trigger: Combat: Zane vs anyone -->

#### `ZaneBattleQuote`

@right Zane
{font_0}おのれグランベルめ･･････
こうなったら武人の意地だ！
まとめて片付けてくれるわ！{wait_press}
<!-- lit: TODO -->

### Battle Erinys
<!-- trigger: Combat: Erinys vs anyone -->

#### `ErinysBattleQuote`

@right Erinys
{font_0}グランベルの騎士よ
レヴィン王子を返しなさい！！
<!-- lit: TODO -->
{wait_press}

### Battle Chagall
<!-- trigger: Combat: Chagall vs anyone -->

#### `ChagallBattleQuote`

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ちっ･･･あなどるなよ
きさまなどに
わしがたおせるものか{wait_press}
<!-- lit: TODO -->

## Deaths
<!-- trigger: Defeated -->

### Death Elliot
<!-- trigger: Defeated: Elliot -->

#### `DeathQuote/Gen1EnemyNPC/ElliotCh02`

@right ElliotCh02
<!-- speaker: Elliot -->
{font_0}ちくしょう･･･なぜいつも
エルトシャンばか⅛りが･･･
<!-- lit: TODO -->
{pause 200}\

### Death Philip
<!-- trigger: Defeated: Philip -->

#### `DeathQuote/Gen1EnemyNPC/Philip`

@right Philip
{font_0}ボルドー様･･･
･･･お許しください･･･
<!-- lit: TODO -->
{pause 200}\

### Death Bordo
<!-- trigger: Defeated: Bordo -->

#### `DeathQuote/Gen1EnemyNPC/Bordo`

@right Bordo
{font_0}うう･･･ワシの城が･･････
<!-- lit: TODO -->
{wait_press}

### Death Macbeth
<!-- trigger: Defeated: Macbeth -->

#### `DeathQuote/Gen1EnemyNPC/Macbeth`

@right Macbeth
{font_0}ぐふっ･･･なんで私が･･･
<!-- lit: TODO -->
{pause 200}\

### Death Waltz
<!-- trigger: Defeated: Waltz -->

#### `DeathQuote/Gen1EnemyNPC/Waltz`

@right Waltz
{font_0}ま､まさか･･･
俺を倒せる奴がいるとは･･･
<!-- lit: TODO -->
{pause 200}\

### Death Beowulf
<!-- trigger: Defeated: Beowulf -->

#### `DeathQuote/Gen1EnemyNPC/Beowulf`

@right Beowulf
{font_0}うっ･･･ついてねえな･･･！
<!-- lit: TODO -->
{pause 200}\

### Death Clement
<!-- trigger: Defeated: Clement -->

#### `DeathQuote/Gen1EnemyNPC/Clement`

@right Clement
{font_0}くっ･･･おぼえておれ･･･
<!-- lit: TODO -->
{pause 200}\

### Death Erinys
<!-- trigger: Defeated: Erinys -->

#### `DeathQuote/Gen1EnemyNPC/Erinys`

@right Erinys
{font_0}ああ･･･ラーナ様･･･
お許し下さい･･･
<!-- lit: TODO -->
{pause 200}\

### Death Zane
<!-- trigger: Defeated: Zane -->

#### `DeathQuote/Gen1EnemyNPC/Zane`

@right Zane
{font_0}くっ･･･
これでアグストリアも
おわりか･････{pause 200}\
<!-- lit: TODO -->

### Death Chagall
<!-- trigger: Defeated: Chagall -->

#### `DeathQuote/Gen1EnemyNPC/ChagallCh02`

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}ううっ･･･ま､まってくれ
･･･いのちだけは･･･
<!-- lit: TODO -->
{pause 200}\

## Appendix — Unused Scripts
<!-- trigger: Not played -->

### Battle Lewyn-Erinys: Another Version
<!-- trigger: Not played -->

#### `UnusedLewynErinysBattleQuote`

@right Erinys
{font_0}あっ､あなたはまさか･･･
レヴィン様！？
<!-- lit: TODO -->
{wait_press}

### "Phew, I'm Tired"
<!-- trigger: Not played -->

#### `UnusedTired`

<!-- speaker: Unit -->
{left}{open_box}{load_unit1_portrait}{font_0}はー､つかれた
<!-- lit: TODO -->
{wait_press}
