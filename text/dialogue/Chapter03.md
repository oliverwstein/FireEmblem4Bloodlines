# Chapter 3

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans northwest over Augustria. A marker travels from Augusta to Madino during the first script, and back from Madino to Augusta during the fourth. -->

#### `WorldMap1`

<!-- direction: Chagall's portrait fades in on the second line. -->
{font_0}アグスティを失ったシャガール王は､
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [120, 12]}北のマディノ城に宮廷をうつした｡‖

エルトシャンとの約束どおり
シグルドはこれを追撃しなかった｡‖
<!-- lit: TODO -->

#### `WorldMap2`

<!-- direction: The marker clears; Chagall's portrait fades out and Sigurd's fades in. -->
{font_0}アグスティ城で兵を休めながら､
エルトシャンとの約束を果たすため‖

シグルドはアグスティ返還の交渉を
ねばり強く続けた｡‖
<!-- lit: TODO -->

しか⅛し､バーハラからの回答はいつも
そのままアグスティにとどまり､‖

住民を統治せよというものだった｡
<!-- lit: TODO -->
‖

<!-- direction: Sigurd's portrait fades out. -->

#### `WorldMap3`

半年がすぎる間に
グランベルから派遣された役人たちが､‖

アグストリアの国土を
わがもの顔にのし歩くようになった｡‖
<!-- lit: TODO -->

アグストリアの民の不満は､
少しずつふくれあがっていった｡‖

やがて､シグルドが恐れていた
あらたな戦いが始まった｡‖
<!-- lit: TODO -->

#### `WorldMap4`

<!-- direction: Chagall's portrait fades in and a marker runs back from Madino to Augusta on the second line; Sigurd's portrait fades in on the last box. -->
{font_0}マディノで兵をととのえたシャガールが
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [122, 4]}{pause 12}{wmm [204, 108], WMM_Slot0, WMM_MadinoToAgusti}王都アグスティを取り戻そうと､‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [150, 96]}{pause 4}{font_0}シグルドに戦いを挑んできたのだ｡
<!-- lit: TODO -->
‖

<!-- direction: Chagall's portrait fades out and the marker clears; the camera pans north, toward Orgahil, and Sigurd's portrait slides up and to the right. -->

#### `WorldMap5`

<!-- direction: Dobar's portrait fades in as the first box ends and fades out after it. -->
{wm_move_portrait WM_PortraitSlot2, [150, 96]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [152, 94]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [154, 92]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [156, 91]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [158, 90]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [161, 89]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [164, 88]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [167, 87]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [169, 86]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [172, 85]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [174, 84]}{pause 4}{font_0}マディノの北では､
悪名高いオーガヒルの海賊が{wm_load_portrait WM_PortraitSlot3, PortraitDobar}{wm_fade_in_portrait WM_PortraitSlot3, [108, 8]}‖

戦に乗じて､動きはじめている｡
<!-- lit: TODO -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{scroll}

{font_0}バーハラからの命令は､
アグスティ城を死守せよと告げていた｡‖

出陣するシグルドの心は重かった｡
<!-- lit: TODO -->
‖

<!-- direction: Eldigan's portrait fades in after the first box. -->
マディノの南西､シルベール城には
エルトシャンの軍がひかえている｡{wm_load_portrait WM_PortraitSlot1, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot1, [64, 48]}‖

{font_0}この戦いは､
友を裏切るものになるかもしれない｡‖

シグルドはこの時
アグストリアの北の果てで､‖

歴史をも変える戦いに臨もうとしていた｡
<!-- lit: TODO -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

## The Opening: Madino, Sylvale, Orgahil, Augusta
<!-- act: Madino -->
<!-- trigger: Chapter start -->

### Madino: Chagall and Jacobi
<!-- setting: INT. MADINO CASTLE — HALL -->
<!-- direction: Fade in on Madino. -->

#### `Opening1`

@right ChagallCh03
<!-- speaker: Chagall -->
軍の配備は終わったか
ヤツらに気付かれてはいないだろうな
よし､ならば手はず通りに進撃せよ‖

アグスティを取り戻す
最後のチャンスだぞ
<!-- lit: TODO -->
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
<!-- lit: TODO -->
‖

{left}
@left Jacobi
<!-- direction: Jacobi's portrait appears on the left. -->
俺に用か･･･
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}その腕､見せてもらう時がきた
この城を守ってくれ
<!-- lit: TODO -->
{wait_press}
**Jacobi:** {scroll_all}
承知した･･･つまらぬ仕事だが金の為だ
このいかずちの剣の恐ろしさ
･･･たっぷりとみせてやろう\
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}それは心強い､頼ん⅛だぞジャコバン
‖‖

{left}{close_box}{unload_portrait}
**ChagallCh03:** {pause 16}あとはシルベールにいるエルトシャンか
･･･奴め､どう動くか･･･{wait_press}
<!-- lit: TODO -->

### Sylvale: Eldigan Hears
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `Opening2`

@left Soldier2
@right EldiganCh01
**Soldier2:** {font_0}エルトシャン様､大変です
マディノ城が兵をあげました！
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}なに､シャガール陛下が！？
くそっ･･･なんと早まったことを！
王都に帰れる日も近いというのに･･･‖‖

くっ･･･俺は､
シグルドとは戦うわけにはいかぬ
いったいどうすれば･･･{wait_press}
<!-- lit: TODO -->

### Orgahil: Dobar and Brigid
<!-- setting: INT. ORGAHIL CASTLE — HALL -->

#### `Opening3`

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
<!-- lit: TODO -->
**Brigid:** {pause 16}お黙り､ドバール！
こそ泥のまねなんか⅛したら､
あたしが承知しないよ！‖‖

あたしは､そんなケチな仕事は
しない信条なんだ
‖

義賊でならした､
オーガヒルの海賊の名が泣くよ！
<!-- lit: TODO -->
{wait_press}

### Orgahil: Dobar and Pisear
<!-- setting: EXT. ORGAHIL — GATE -->

#### `Opening4`

@left Dobar
@right Pisear
<!-- speaker: Duvall -->
**Dobar:** {font_0}ちくしょう､せっかくのお宝を､
指をくわえて見てろってのか！
{pause 8}おか⅛しらはあまいぜ！\
<!-- lit: TODO -->
**Pisear:** {pause 16}まあ､落ちつけ､ドバール
俺にかんがえがある
‖‖

あの女はな､死んだおか⅛しらの
ホントの娘じゃねぇんだ
‖

ガキのころにひろわれて､
この島でおか⅛しらに育てられたんだよ
<!-- lit: TODO -->
‖

ヤツはそれも知らずに
後を継いだつもりでいるが
なに､気にするこたぁない‖

俺達だけで､お宝をいただこうぜ
<!-- lit: TODO -->
{wait_press}

### Augusta: Sigurd Leaves Deirdre
<!-- setting: INT. AGUSTI CASTLE — HALL -->

#### `Opening5`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様！　大変です！！
シャガール王の軍が
この城を包囲しています\
<!-- lit: TODO -->
**Sigurd:** {pause 16}なに！　ばかな･･･
もうすぐ我々も国に帰るというのに
なぜ戦う必要があるのだ‖‖

エルトシャンはいったい･･･
<!-- lit: TODO -->
‖

<!-- speaker: Oifey -->
**YoungOifey:** そのうえ､混乱に乗じて
オーガヒルの海賊まで動き出しました
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか･･･やむをえない
出陣しよう
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

@swap left Deirdre
<!-- direction: Deirdre's portrait loads on the left. -->
あなた･･･また戦いなのですか
<!-- lit: TODO -->
**Sigurd:** {pause 16}うむ､ディアドラ
すまないが､今度ばか⅛りは
きみをつれて行けない‖‖

生まれたばか⅛りのセリスを
おいてはいけないからね
<!-- lit: TODO -->
‖

**Deirdre:** はい･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}そんな不安そうな顔をするな
ぼくはすぐに戻る､約束するよ
‖‖

そうだ､シャナン､おまえに頼む
ディアドラとセリスを守ってやってくれ
<!-- lit: TODO -->
‖

@swap left YoungShannan
<!-- direction: Shannan's portrait replaces Deirdre's on the left. -->
<!-- speaker: Shannan -->
うん！　大丈夫だよ
ぼくがディアドラを守ってあげるから
シグルドは安心して行っていいよ\
<!-- lit: TODO -->
**Sigurd:** {pause 16}はは､シャナンはいつも元気がいいな
<!-- lit: TODO -->
‖‖

@swap left Deirdre
<!-- direction: Deirdre's portrait replaces Shannan's on the left. -->
**Sigurd:** ディアドラ､これでおまえも
少しは気がまぎれるだろう‖

心配するな
これが永久の別れじゃないだろう
<!-- lit: TODO -->
‖

**Deirdre:** シグルド様･･････
<!-- lit: TODO -->
{wait_press}

## Dew at the Bragi Tower
<!-- trigger: Reaches: the Bragi Tower -->
<!-- setting: EXT. BRAGI TOWER — MAP -->
<!-- direction: The camera scrolls to Dew. plays as map dialogue with Dew's portrait on the right. -->

### Dew Looks Around
#### `DewBragiTower1`

@right Dew
<!-- direction: Dew on the right. -->
{font_0}おっ！　これがブラギの塔か
ヘヘっ､盗賊魂がうずいてきたぞ
何か､いいものないかなぁー･･･{wait_press}
<!-- lit: TODO -->

### The Voice
#### `DewBragiTower2`

<!-- direction: Dew's box opens on the left, with no portrait. -->
<!-- speaker: Dew -->
{left}{open_box}{font_0}んー､なんにもないなぁ
あっちはどうかな･･･
‖

･･･だめだなぁ､何もない･･･
<!-- lit: TODO -->
<!-- direction: A then a second box opens on the right, with no portrait. -->
<!-- speaker: Voice -->
{right}{pause 16}{open_box}･･･お前はだれだ･･･
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
え･･･！？
<!-- lit: TODO -->
<!-- speaker: Voice -->
{right}{pause 16}･･･ブラギの塔に何用だ･･･
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
きこえないフリしよ･･･
<!-- lit: TODO -->
<!-- speaker: Voice -->
{right}{pause 16}･･･聖地を侵す者は許さない
去れ･･･！
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Dew -->
ひぇー！！　お許しくださーい！
<!-- lit: TODO -->
{wait_press}

### The Sword
#### `DewBragiTower3`

@right Dew
<!-- direction: Dew on the right again. -->
{font_0}はぁ､びっくりしたー
･･･あれ？
こんなところに剣が落ちてる‖

うーん､キョロキョロ･･･
･･･もらっとこ
{wait_press}
<!-- lit: TODO -->

## Madino Taken: Claude, Deirdre and Manfroy
<!-- trigger: Seize: Madino -->

### Seize Madino: Chagall Is Not in the Castle
<!-- setting: INT. MADINO CASTLE — HALL -->

#### `MadinoSeized1`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
シャガール王のお姿が見当たりません
<!-- lit: TODO -->
**Sigurd:** {pause 12}そうか･･･{pause 8}おそらく､
シルベールへ逃げたのだろう
あの城には､エルトシャンがいる‖‖

彼のクロスナイツが
アグストリア最後の戦力だ
‖

このまま､
剣をおさめてくれればいいのだがな･･･
<!-- lit: TODO -->
{wait_press}

### Seize Madino: Claude Arrives
<!-- setting: INT. MADINO CASTLE — HALL -->
<!-- direction: They arrive near (the castle is). -->

#### `MadinoSeized2`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
エッダのクロード神父がおこしです
<!-- lit: TODO -->
**Sigurd:** {pause 16}なに！？　クロード様が･･･
すぐにお通ししてくれ
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

@swap left Claude
シグルド公子､久しぶりですね
あなたにお話があってまいりました
実は国で大変な事がおこったのです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}これはクロード様､
いったい何があったというのです？
<!-- lit: TODO -->
{wait_press}{play_sfx2b $E0}{pause 30}{play_song $69}\
**Claude:** {scroll_all}
クルト王子が遠征の帰路､
何者かによって殺害されました
<!-- lit: TODO -->
**Sigurd:** {pause 16}えっ！？　まさか･･･
いったい誰がクルト様を！
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Sigurd:** {pause 16}なっ､なんですって！？　そんなバカな！
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Sigurd:** {pause 16}父は王子に最も信頼されておりました
その父が王子を亡き者にして
いったいなんの得があるのでしょう‖‖

うたがうべきは反王子派と言われている
レプトール､ランゴバルトの
両公爵ではないのですか‖
<!-- lit: TODO -->

**Claude:** 私もそう思います
しか⅛し証拠がないのです
‖

今や宮廷はレプトール派によって
占められております
<!-- lit: TODO -->
**Sigurd:** {pause 16}陛下の側近であるアルヴィス卿の
おかんがえはどうなのです
<!-- lit: TODO -->
{wait_press}
**Claude:** {scroll_all}
あの方のおかんがえは良くわか⅛りません
あなたに敵意はないと思いますが
しか⅛し味方かどうかは･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうですか･･･私も父が心配です
‖‖

今すぐにでも国に戻りたいのですが
陛下から､この地を守るように
言われている為､それもかないません‖

クロード様､
私はどうすればよいのでしょう
<!-- lit: TODO -->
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
<!-- lit: TODO -->
@swap right Tailtiu
<!-- direction: After Claude's last line, then Tailtiu's portrait loads on the right. -->
クロードさまぁ､
ごちゃごちゃ言ってないで早くいこうよ
あたし､たいくつしちゃった{wait_press}{left}{scroll_all}
<!-- lit: TODO -->

@swap left Sigurd
<!-- direction: Sigurd loads on the left. -->
あれ？　きみはフリージ家のティルテュ
どうしてクロード神父と？
<!-- lit: TODO -->
**Tailtiu:** {pause 16}だって神父様一人じゃ､心配でしょ？
あたしが守ってあげるの
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
でもきみはレプトール公爵の娘なのに･･･
<!-- lit: TODO -->
**Tailtiu:** {pause 16}あたし､むずか⅛しいことはわかんない
でも､神父様は大好き！
<!-- lit: TODO -->
‖‖

@swap right Claude
<!-- direction: Claude loads on the right. -->
どうも･･･この子には困ります
･･･いずれにしても真実が分か⅛り次第､
あなたの軍に合流します‖

一緒に国にかえりましょう
<!-- lit: TODO -->
‖

**Sigurd:** わか⅛りました､クロード様
どうかよろしくおねがいします
<!-- lit: TODO -->
{wait_press}

### Seize Madino: Deirdre and Shannan
<!-- setting: INT. AGUSTI CASTLE — THRONE ROOM -->

#### `MadinoSeized3`

@left Deirdre
@right YoungShannan
**Deirdre:** {font_0}シャナン､シグルド様が
マディノ城を落とされたそうね
わたし､一度お会いしてくる\
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だめだよ､ディアドラ
外はまだ危ないよ
それにセリスはどうするの{wait_press}
<!-- lit: TODO -->
**Deirdre:** {scroll_all}
だからセリスの事を
あなたにおねがいしたいの
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}やだよ､ぼく
赤ちゃんの面倒をみるなんて
男のすることじゃないもん{wait_press}
<!-- lit: TODO -->
**Deirdre:** {scroll_all}
お願い､すぐに戻るから
ね､シャナン､お願いだから･･･
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ちぇ､わかったよ
いいよ､行ってきなよ
でもすぐに戻るんだよ{wait_press}
<!-- lit: TODO -->
**Deirdre:** {scroll_all}
ありがとうシャナン､
セリス､ごめんね､
すぐに帰ってくるからね{wait_press}
<!-- lit: TODO -->

### Seize Madino: Manfroy
<!-- setting: EXT. AGUSTI — MAP -->

#### `MadinoSeized4`

@left Deirdre
@right PortraitDialogueManfroy
{font_0}･･･ようやく見つけた
･･･シギュンの娘よ･･･
<!-- lit: TODO -->
{wait_press}
**Deirdre:** {scroll_all}
え､あなたはだれ？
･･･どうして母さまのなまえを･･･
<!-- lit: TODO -->
**Manfroy:** {pause 16}ククッ･･･
おまえは今から生まれ変わる･･･
‖‖

わが暗黒魔法によって
全ての記憶を失い､ある男の妻になる･･･
‖

それがおまえの運命じゃ､
あきらめよ･･･
<!-- lit: TODO -->
‖

**Deirdre:** な､なにをするの！？　･･･やめて！！
･･･ああっ･･･シグル･･･ド･･･さま･･･
<!-- lit: TODO -->
{wait_press}

## Sylvale Marches Out
<!-- act: Sylvale -->
<!-- trigger: Any turn, Sylvale phase; if Madino is seized -->

### Chagall and Eldigan
<!-- setting: INT. SYLVALE CASTLE — HALL -->
<!-- direction: Chagall rides in from and stops. -->

#### `SylvaleSpawn1`

@left ChagallCh03
@right EldiganCh01
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}なにをしていたのだ､エルトシャン！
{pause 8}貴様がグズグズしている間に､
マディノまでも落とされたではないか！‖

さては貴様､
敵と通じて､国を滅ぼすつもりか？
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}陛下･･･{pause 8}そこまで言われるのか！
<!-- lit: TODO -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
なんだ､不満だというのか？
‖

父上から受けた恩も忘れて､
のらりくらりと時間をかせぐような奴に､
騎士としての扱いなどできるか！\
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}もはや何を言ってもむだのようです
わか⅛りました､
シャガール陛下､われらは出撃します‖‖

私も誇りあるアグストリアの聖騎士
どうせ滅びるなら戦って滅びたい
‖

陛下､
後のことはよろしくおねがいします
<!-- lit: TODO -->
{wait_press}

### Eldigan to the Cross Knights
<!-- setting: EXT. SYLVALE — MAP -->

#### `SylvaleSpawn2`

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
<!-- lit: TODO -->

### Chagall Alone
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `SylvaleSpawn3`

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}エルトシャンめ､やっと出撃したか
もったいぶりおって･･････
‖

残った者は､城の守りを固めよ！
今から､お前達の指揮は私がとるぞ
<!-- lit: TODO -->
{wait_press}

## Eldigan Approaches
<!-- trigger: Sigurd and Eldigan within 9 tiles of each other -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `SigurdEldiganCloseByTalk`

@left Sigurd
@right EldiganCh01
**Sigurd:** {font_0}エルトシャン､{pause 8}頼む！　{pause 8}剣をひいてくれ！
私はおまえと戦いたくない！
‖

アグスティを返すという約束は､
私の命にかけても果たしてみせる
もう少しの間だけ､私を信じてくれ！{pause 16}\
<!-- lit: TODO -->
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
<!-- lit: TODO -->

## Lachesis and Eldigan
<!-- trigger: Talk: Lachesis → Eldigan; once; not after Chagall dies -->
<!-- setting: EXT. SYLVALE — MAP -->

### Talk Lachesis-Eldigan: On the Map
#### `LachesisEldiganTalk1`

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
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** ラケシス････､{pause 8}そんなに泣かないでくれ
もう他に手だてがないのだ
‖‖

シャガール様を失えば､
アグストリアは滅亡してしまう
<!-- lit: TODO -->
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
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}･･････{pause 8}わかった､{pause 8}ラケシス
もう一度､陛下を説得してみよう
‖‖

同じ命をかけるなら､
不本意な戦にではなく友の為に戦うのが
騎士の生き方だろう‖

ラケシス･･･
この剣をおまえにやろう
<!-- lit: TODO -->
‖

**Lachesis:** これは､大地の剣！？
･･･兄上！　まさか！！
<!-- lit: TODO -->
<!-- speaker: Eldigan -->
**EldiganCh01:** {pause 16}俺に万が一のことがあれば､形見と思え
ラケシス､死ぬなよ！
<!-- lit: TODO -->
{wait_press}
**Lachesis:** {scroll_all}
{right}{close_box}{unload_portrait}
**Lachesis:** ああっ､待って！　エルト兄様！！
<!-- lit: TODO -->
{wait_press}

### Talk Lachesis-Eldigan: Before the King
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `LachesisEldiganTalk2`

@left EldiganCh01
@right ChagallCh03
<!-- speaker: Eldigan -->
**EldiganCh01:** 陛下､{pause 8}これ以上の戦いは無意味です
どうか､兵をお退きください
‖

アグスティは､いつの日にか必ず､
陛下のお手に戻ります
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 12}エルトシャン､{pause 8}貴様！
今ごろ戻ってきて､何をほざくか！
{pause 8}やはり敵に内通していたのだな！‖‖

誰か､{pause 8}その裏切り者をひっとらえろ！
首をはねて､さらし者にしてくれるわ！
<!-- lit: TODO -->
‖

<!-- speaker: Eldigan -->
**EldiganCh01:** やはりムダだったか･･･残念だが､
アグストリアもこれまでだな･･･
<!-- lit: TODO -->
<!-- speaker: Chagall -->
**ChagallCh03:** {pause 16}ふっ､バカなやつめ､
かんねんしおったか
よし､かまわぬ､ここで切れ{wait_press}
<!-- lit: TODO -->
**EldiganCh01:** {scroll_all}
<!-- speaker: Eldigan -->
ラケシス･･････！
<!-- lit: TODO -->
{wait_press}

## Eldigan Falls
<!-- trigger: Any turn, player phase; if Eldigan is dead and Sylvale is not seized -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `EldiganDeathSigurdResponse`

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}なぜだ､{pause 8}なぜエルトシャンを
殺さなければならなかったのか･･･
{pause 8}私は一体､何のために戦っているんだ\
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様､どうか､
ご自分をおせめになりませんように
‖‖

今は､エルトシャン様の遺志をくんで､
アグストリアの民のために､
一日も早く平和を取り戻してください{wait_press}
<!-- lit: TODO -->

## Thracia's Dragon Knights
<!-- trigger: Any turn, Sylvale phase; if Eldigan is gone and Chagall is alive -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

### Chagall and Travant
#### `ThraciaSpawn1`

@left ChagallCh03
@right YoungTravant
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}トラバント､
竜騎士団の準備はできているのだろうな
<!-- lit: TODO -->
<!-- speaker: Travant -->
**YoungTravant:** {pause 8}心配いらぬ､もらった金の分は働く
<!-- lit: TODO -->
{wait_press}
**ChagallCh03:** {scroll_all}
<!-- speaker: Chagall -->
ふん､気のきかぬ家臣どもより､
金で働く傭兵のほうが､
よっぽど役に立つではないか‖

しっか⅛りたのむぞ！
<!-- lit: TODO -->
{wait_press}

### Papillon
#### `ThraciaSpawn2`

@right Papillon
急げ､{pause 8}アグストリアは目の前だぞ！
‖

今度の敵はグランベルだ
思う存分戦って､トラキア王国の名を
世界にとどろかせよ！{wait_press}
<!-- lit: TODO -->

## Travant Leaves
<!-- trigger: Any turn, Sylvale phase; if Papillon is dead; else when Sylvale is seized, if Thracia came -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `TravantLeave`

@right YoungTravant
<!-- speaker: Travant -->
{font_0}ちっ､{pause 8}パピヨンめ､しくじったか
このあたりが引き時か
アグストリアと心中する義理はない‖

さらばだ､{pause 8}おろかなシャガール王よ
<!-- lit: TODO -->
{wait_press}

## Sylvale Taken
<!-- trigger: Seize: Sylvale -->
<!-- setting: INT. SYLVALE CASTLE — HALL -->

#### `SylvaleSeized`

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}エルトシャン･･･
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様､
どうか､お気を落とさないでください
‖‖

それと､こんな時に申し訳ありませんが
アグスティの城から
シャナンが来ているようです‖

公子にお伝えしたい事があると･･･
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
<!-- direction: Shannan's portrait replaces Oifey's on the right. -->
シャナンが･･･？
<!-- lit: TODO -->
@swap right YoungShannan
<!-- speaker: Shannan -->
シグルド､ごめん､ごめんなさい
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
どうした､泣いていてはわからない
何があったんだ
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}ディアドラが出かけたまま帰らないんだ
シグルドに会いに行くって
出かけたまま･･･‖‖

ごめん､ぼくが守る約束だったのに
<!-- lit: TODO -->
‖

**Sigurd:** なに！　ディアドラが！！
それでセリスは･･･
･･････私の息子はどうした？\
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}セリスはぼくが預かって
{pause 32}ほら､ここにいる
でもディアドラは･･･{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
･･･そうか･･･わかった
シャナン､おまえのせいじゃない
もう気にするな､ディアドラは私が探す\
<!-- lit: TODO -->
<!-- speaker: Shannan -->
**YoungShannan:** {pause 16}だって､ぼくがもっと強く止めれば･･･
ごめんね､シグルド
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** {pause 64}ディアドラ･･･きみはいったいどこに･･･
<!-- lit: TODO -->
{wait_press}

## Claude and Tailtiu on the Island
<!-- act: Orgahil -->
<!-- trigger: Any turn, player phase; if Sylvale is seized -->
<!-- setting: EXT. BRAGI TOWER — MAP -->
<!-- direction: Tailtiu and then Claude appear on tile as player units. -->

#### `ClaudeTailtiuSpawn`

@left Tailtiu
@right Claude
**Tailtiu:** {font_0}クロードさま､早く､早く！！
もう､おいのりは終わったのでしょう？
‖

そんな所で､グズグズしてたら､
海賊に見つかって､殺されちゃうわよ！
<!-- lit: TODO -->
**Claude:** {pause 16}はいはい､ティルテュ､今行きますよ
ブラギ神へのいのりで
全ての事実がわか⅛りました‖‖

やっぱり私が思っていた通りでしたよ
‖

それにね､失われていた聖遺物､
バルキリーの杖まで
見つけることができました‖

ほら､これをごらん
<!-- lit: TODO -->
‖

**Tailtiu:** なあに､そのきたない杖？
<!-- lit: TODO -->
**Claude:** {pause 16}･･･ティルテュ､
そんな事を言っては罰が当たりますよ
‖‖

この杖はね､死んだ人を
生き返らせる事ができる魔法の杖です
‖

聖者ブラギの子孫である
私だけが使えるのです
<!-- lit: TODO -->
‖

**Tailtiu:** ふーん
じゃあ､あたしの好きだった
おばあちゃまも生き返るの？\
<!-- lit: TODO -->
**Claude:** {pause 16}ところがそうはいかないのです
いろいろと制約があって
だれでもという訳にはいきません‖‖

人間にはエーギルという
持って生まれた生命力があってね･･･
<!-- lit: TODO -->
‖

**Tailtiu:** ふぁーい･･･神父様の話は難しいから
あくびがでちゃうよ
‖

そんなことは､もうどうでもいいから
早く逃げようよ
<!-- lit: TODO -->
**Claude:** {pause 16}ええ､そうですね､逃げましょう
<!-- lit: TODO -->
{wait_press}

## Orgahil Moves
<!-- trigger: Any turn, Orgahil phase; if Sylvale is seized -->
<!-- setting: INT. ORGAHIL CASTLE — HALL -->

### Dobar and Brigid
#### `OrgahilSpawn1`

@left Dobar
@right Brigid
<!-- speaker: Duvall -->
**Dobar:** {font_0}おか⅛しら！
アグストリアが負けましたぜ！
‖

グランベルの奴ら､
こっちも攻撃してくるかもしれません
{pause 8}どうしやす？\
<!-- lit: TODO -->
**Brigid:** {pause 16}ドバール！　もとはといえば
お前達があたしに黙って
村をおそったからだろう‖‖

許さないよ！　お前達！！
<!-- lit: TODO -->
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
<!-- lit: TODO -->
**Brigid:** {pause 16}な､なんだと･･･そんな････
<!-- lit: TODO -->
{wait_press}
**Dobar:** {scroll_all}
<!-- speaker: Duvall -->
とにかく､おまえにはもう用はねえ
死んでもらうぜ
<!-- lit: TODO -->
**Brigid:** {pause 16}ちくしょう
そう､簡単にやられてたまるかい！
<!-- lit: TODO -->
{wait_press}

### Dobar and Pisear
#### `OrgahilSpawn2`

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
<!-- lit: TODO -->

**Pisear:** おう､しょうちしたぜ！
<!-- lit: TODO -->
{wait_press}

#### `OrgahilSpawn3`

@right Pisear
<!-- direction: Pisear on the right. -->
{font_0}よし､橋をかけろ！
アグストリアは我らのものだ！！
<!-- lit: TODO -->
{wait_press}

## Orgahil Taken
<!-- trigger: Seize: Orgahil -->
<!-- setting: INT. AGUSTI CASTLE — HALL -->
<!-- direction: Fade in. A new faction appears. Mahnya and a pegasus knight squad ride in from. -->

### The Castle
#### `Ending1`

@left Sigurd
@right YoungOifey
**Sigurd:** 海賊どもの城は制圧した
‖

オイフェ､
全軍に集まるように言ってくれ
みんなが無事かどうか心配だ\
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい､シグルド様
<!-- lit: TODO -->
{wait_press}

### Lombard and Reptor
#### `Ending2`

@right Lombard
{font_0}よし､全軍に告ぐ
反逆者シグルドと
その一味をひっ捕らえよ‖

ヤツらはバイロンと共謀して
クルト王子を殺し､
王国をわがものにしようとした‖

陛下のご命令だ！
国家に刃向かう者に容赦するな！！
<!-- lit: TODO -->
{wait_press}

#### `Ending3`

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
<!-- lit: TODO -->
{wait_press}

### The Reaction
#### `Ending4`

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}なんだと！？　私が反逆者だと･･･？
‖

グランベルから
私を捕らえるための大軍が
来たというのか！！\
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･･やっと戦いが終わり､
ディアドラ様を捜そうと
言っていた矢先に･･･{wait_press}
<!-- lit: TODO -->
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
<!-- lit: TODO -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}シグルド様･･････
<!-- lit: TODO -->
{wait_press}

### Manya
#### `Ending5`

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
<!-- lit: TODO -->
**Sigurd:** {pause 16}･･･シレジアのラーナ王妃が？
‖‖

祖国に裏切られた私を､
シレジアが救って下さるというのか‖
<!-- lit: TODO -->

**Manya1:** シグルド様､{pause 8}時間がございません
いずれグランベルの追撃も
始まるでしょう‖‖

天馬騎士団が､海をこえて､
シレジアまでお供いたします
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### The Blockade Commander at Sylvale
<!-- trigger: Talk: anyone → Sylvale blockade commander; once; until Sylvale marches out -->
<!-- setting: EXT. SYLVALE — MAP -->

#### `SylvaleCommanderTalk`

@right Soldier2
{font_0}エルトシャン様の命令で､
われわれは戦闘に加わらない
早く立ち去れ！{wait_press}
<!-- lit: TODO -->

### Talk Lex-Ayra
<!-- trigger: Talk: Lex → Ayra; if unmarried; not after Chulainn has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `LexAyraTalk`

@left Lex
@right Ayra
**Lex:** {font_0}よお､アイラ
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}レックスか･･･なにか用か
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ちっ､あいかわらず無愛想なヤツだな
<!-- lit: TODO -->
**Ayra:** {pause 16}私はいそがしいのだ､
用がないなら行くぞ
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
{font_0}まてよ､いいものを手に入れたから
おまえにやろうと思ったんだ
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}おくり物なら他の女にやれ
私はそんなものに興味はない
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
{font_0}ふふっ　これでもか？
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}ん？　･･･あっ！　それは･･･
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
{font_0}そうさ､勇者の剣とよばれる名剣だ
名前くらいはきいたことがあるだろう
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}これが勇者の剣･･･
なんて美しい剣なんだ･･･
<!-- lit: TODO -->
{wait_press}
**Lex:** {scroll_all}
気に入ってくれたようだな
じゃ受け取れ､ほらよっ
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}あっ､待ってくれ､レックス！
‖‖

{left}{close_box}{unload_portrait}
<!-- lit: TODO -->
**Ayra:** {pause 16}{font_0}レックス･･･
<!-- lit: TODO -->
{wait_press}

### Talk Chulainn-Ayra
<!-- trigger: Talk: Chulainn → Ayra; if unmarried; not after Lex has talked to Ayra -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ChulainnAyraTalk`

@left Chulainn
@right Ayra
**Chulainn:** {font_0}アイラ､この剣を持っていけ
<!-- lit: TODO -->
**Ayra:** {pause 16}勇者の剣ではないか
なぜ私に？
おまえが自分で使えばいいものを{wait_press}
<!-- lit: TODO -->
**Chulainn:** {scroll_all}
大変な戦いになるという予感がする
お前のような戦い方をする剣士には
剣はいくつあっても邪魔にはなるまい‖

それで自分の身を守れ
俺も､おまえを助けてやれるとは
限らんからな\
<!-- lit: TODO -->
**Ayra:** {pause 16}ホリン･･････ありがとう
大事に使わせてもらう
<!-- lit: TODO -->
{wait_press}

### Talk Claude-Sigurd
<!-- trigger: Talk: Claude → Sigurd -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `ClaudeSigurdTalk`

@left Claude
@right Sigurd
**Claude:** {font_0}シグルド公子！　やっと会えましたね
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}クロード様！　ご無事でしたか！！
海賊におそわれたときいて
心配していたのです{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
{font_0}はい､ティルテュのおかげで
なんとか切りぬけられました
‖

それよりもシグルドどの
ブラギのいのりは成功しましたよ
<!-- lit: TODO -->
**Sigurd:** {play_sfx2b $E1}{pause 16}真実がわかったのですか！？
<!-- lit: TODO -->
{wait_press}{play_song $69}\
**Claude:** {scroll_all}
{font_0}ええ､やはりレプトール卿の陰謀です
彼はランゴバルトを使って
クルト王子を殺し‖

その罪をあなたの父上､
バイロン卿になすりつけたのです
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}やはりそうでしたか！
<!-- lit: TODO -->
{wait_press}
**Claude:** {scroll_all}
{font_0}ええ､それに
イザークのマナナン王を殺したのも
レプトール卿の仕業でした‖

彼は
イザーク征服の口実が無くなるのを恐れ
密かにマナナン王を殺したのです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}そうだったのか､
やはりすべてはレプトールのしわざ･･･
<!-- lit: TODO -->
{wait_press}
**Claude:** {scroll_all}
{font_0}いや､彼の野望だけではありません
その背後には､実に恐ろしいものが
うごめいているようです‖

ブラギ神さえ見通せぬほどの
邪悪な意識が存在しています･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}邪悪な意識･･･
まさか暗黒教団が･･･
クロード様､それで､わが父上は！！{wait_press}
<!-- lit: TODO -->
**Claude:** {scroll_all}
亡くなってはおられないようですが
生命の糸は今にも切れそうです･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}父上が･･･そんな･･･
<!-- lit: TODO -->
{wait_press}
**Claude:** {scroll_all}
私は急いで王都に戻り
真実を国王陛下に申し上げます
‖

シグルドどのは待っていて下さい
軽はずみな行動はなりませんよ
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}はい､わかっております
‖‖

クロード様､
お願いします､父上の汚名を
どうかはらしてください‖
<!-- lit: TODO -->

**Claude:** {font_0}はい､すべては神の御心のままに･･･
<!-- lit: TODO -->
{wait_press}

### Talk Ethlyn-Quan
<!-- trigger: Talk: Ethlyn → Quan -->
<!-- setting: EXT. AGUSTI — MAP -->
<!-- direction: Ethlyn on the left, Quan on the right. -->

#### `EthlynQuanTalk`

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}キュアン･･･
あなたに謝りたいことがあるの･･･
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}えっ？　どうしたんだエスリン
そんな深刻な顔をして
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}これ･･･
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}ん･･･！？
こ､これはゲイボルグの槍じゃないか！
どうしてきみが･･･{wait_press}
<!-- lit: TODO -->
**Ethlyn:** {scroll_all}
{font_0}お父さまから預かっていたの
もし戦いが激しくなるようなら
あなたにわたすようにと\
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}そうか､この槍があれば大助か⅛りだ
でもどうして今まで黙っていたんだ？
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}この槍の言い伝えを
お父さまからきいたから･･･
ごめんなさい･･･\
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}･･･ゲイボルグにまつわる悲しい話か･･･
しか⅛し私は信じてはいない
そんなものは､ただの伝説さ{wait_press}
<!-- lit: TODO -->
**Ethlyn:** {scroll_all}
{font_0}でも･･･
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}エスリン､私を信じろ
勝利はもうすぐだ
そしたら一緒にレンスターへ帰ろう‖‖
<!-- lit: TODO -->

幼いアルテナを
いつまでも一人にしておけないからな
<!-- lit: TODO -->
‖

**Ethlyn:** {font_0}はい･･･､でもキュアン･･･
たとえどのようなことになろうと､
わたしたちは一緒よね･･･\
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}ディアドラのことを
かんがえているのか･･･
大丈夫さ､彼女ならすぐに見つかるさ{wait_press}
<!-- lit: TODO -->
**Ethlyn:** {scroll_all}
{font_0}うん･･･わたしもそう思いたいけど･･･
でも･･･
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}エスリン？　泣いているのか
なにか悪い予感でもするのか？
<!-- lit: TODO -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}二人はもう二度と
めぐりあえないような気がするの･･･
‖

あんなに愛しあってたのに､
どうしてなの･･･キュアン･･･
<!-- lit: TODO -->
**Quan:** {pause 16}{font_0}エスリン･･･
<!-- lit: TODO -->
{wait_press}

### Talk Sigurd-Brigid
<!-- trigger: Talk: Sigurd → Brigid -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `SigurdBrigidTalk`

@left Sigurd
@right Brigid
**Sigurd:** 大丈夫か､ブリギッド
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}おまえは誰だ！？
どうして私の名を知っている
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
村人からきいた話だが
オーガヒル海賊の女頭目は
力を持たない人々を守ってくれたそうだ‖

きみのことだろう
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}そうか･･･
おまえがグランベルのシグルドか･･･
ならばしかたがない､殺すのなら殺せ{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{font_0}ははは､
なにか思いちがいをしているようだな
私はきみを迎えに来たのだ‖

どうだろう､
われわれと共に来ないか
きみの力をか⅛してほしい\
<!-- lit: TODO -->
**Brigid:** {pause 16}私のようなものを迎えるというのか？
<!-- lit: TODO -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}そうだ､きみがほしい
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}シグルド公子･･･､
変わった人だ･･･
<!-- lit: TODO -->
{wait_press}

### Talk Midir-Brigid
<!-- trigger: Talk: Midir → Brigid; after Orgahil's army appears; if unmarried -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `MidirBrigidTalk`

@left Midir
@right Brigid
**Midir:** {font_0}エーディン様･･･？
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}うん？　なんだおまえは？
私はおまえなど知らないぞ
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}やはりエーディン様ではないのか･･･
でもこんなことって･･･
<!-- lit: TODO -->
**Brigid:** {pause 16}変なヤツだな
なにをごちゃごちゃ言っている
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あなたの名は･･･
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}ブリギッドだが･･･
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}ブリギッド･･･美しい人だ･･･
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}な､なんだと！　からかっているのか！！
<!-- lit: TODO -->
{wait_press}
**Midir:** {scroll_all}
{font_0}あの方より美しい人がいたなんて
･･･信じられない･･･
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}わ､わたしはもう行くからな･･･
<!-- lit: TODO -->
{wait_press}

### Talk Edain-Brigid
<!-- trigger: Talk: Edain → Brigid -->
<!-- setting: EXT. AGUSTI — MAP -->

#### `EdainBrigidTalk`

@left Edain
@right Brigid
**Edain:** {font_0}あなたは･･･やっぱりお姉様！
ブリギッド姉様ですね
私です､妹のエーディンです！‖

どうか､思い出して下さい
<!-- lit: TODO -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: TODO -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: TODO -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: TODO -->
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
<!-- lit: TODO -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: TODO -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: TODO -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1: A Townswoman
<!-- trigger: Visit: village 1 -->

#### `Village1`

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
<!-- lit: TODO -->
{wait_press}

### Village 2: A Villager
<!-- trigger: Visit: village 2 -->

#### `Village2`

@right Civilian2
<!-- speaker: Villager -->
{font_0}オーガヒルの海賊が
こんな酷いことをするなんて
いったいどうしたことだ‖

わしらはあのブリギッドとかいう
女頭目を信じていたのに！
<!-- lit: TODO -->
{wait_press}

### Village (Wingclipper): An Old Man
<!-- trigger: Visit: the Wingclipper village -->

#### `VillageWingclipper`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ほっほー､よくきてくれたの
お礼にこの剣をやろう
‖

これは､つばめがえしといってな
空を飛ぶものに
必殺をあたえる魔法の剣じゃ‖

そなたが使えなけば売ればよいぞ
<!-- lit: TODO -->
{wait_press}

### Village 3: A Young Man's Warning
<!-- trigger: Visit: village 3 -->

#### `Village3`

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
<!-- lit: TODO -->
{wait_press}

### Village (Strength): An Old Woman
<!-- trigger: Visit: the Strength village -->

#### `VillageStrength`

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
<!-- lit: TODO -->

### Village 4: If Sylvale Is Not Seized
<!-- trigger: Visit: village 4; if Sylvale is not seized -->

#### `Village4SylvaleNotSeized`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}クロスナイツは
エルトシャン様が率いる精鋭の騎士団
その力は大陸一と言われているのよ‖

じつはね､あたしの彼も
クロスナイツの一員なのよ
へへっ､すごいでしょ{wait_press}
<!-- lit: TODO -->

### Village 4: If Sylvale Is Seized
<!-- trigger: Visit: village 4; if Sylvale is seized -->

#### `Village4SylvaleSeized`

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}うぅぅ､私の彼が
今度の戦争で死んでしまったの
‖

これもグランベル軍の･･･
いいえ､シャガール王のせいよ！
<!-- lit: TODO -->
{wait_press}

### Village (Defense): A Townswoman
<!-- trigger: Visit: the Defense village -->

#### `VillageDefense`

@right CivilianWoman
<!-- speaker: Townswoman -->
{font_0}ああ､よくきなすったね
この魔法のくすりをのむといいよ
守りの力が少しだけあがるからね{wait_press}
<!-- lit: TODO -->

### Village (Restore): An Old Man
<!-- trigger: Visit: the Restore village -->

#### `VillageRestore`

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
<!-- lit: TODO -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat: named enemy -->
<!-- setting: EXT. AGUSTI — MAP -->

### Battle Eldigan
<!-- trigger: Combat: Sigurd or Lachesis vs Eldigan; otherwise anyone vs Eldigan; once -->

#### `LachesisEldiganBattleQuote`

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}だめだラケシス､
おまえとは戦いたくない！
<!-- lit: TODO -->
{wait_press}

#### `SigurdEldiganBattleQuote`

@left EldiganCh03
@right Sigurd
<!-- direction: Eldigan on the left, Sigurd on the right. -->
<!-- speaker: Eldigan -->
**EldiganCh03:** {font_0}シグルドよ､
貴様と剣を交える日が来ようとは
思わなかったぞ‖

だがこれも騎士の宿命だな
しかたあるまい
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}ま､待て！　エルトシャン！！
<!-- lit: TODO -->
{wait_press}

#### `EldiganBattleQuote`

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}この魔剣ミストルティンの
えじきになりたいか､
‖

死にたくないものは
私に近寄るな･････！
<!-- lit: TODO -->
{wait_press}

### Battle Brigid-Dobar
<!-- trigger: Combat: Brigid vs Dobar; once -->

#### `BrigidDobarBattleQuote`

@left Dobar
@right Brigid
<!-- speaker: Duvall -->
**Dobar:** {font_0}けっ､まだ生きていやがったか
しぶとい女め！
<!-- lit: TODO -->
**Brigid:** {pause 16}{font_0}ドバール！
あんただけは許さないからね！！
<!-- lit: TODO -->
{wait_press}

### Battle Chagall
<!-- trigger: Combat: anyone vs Chagall; Sigurd or Lachesis vs Chagall only after the Lachesis-Eldigan talk; once -->

#### `LachesisChagallBattleQuote`

@left ChagallCh03
@right Lachesis
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}ふふふ､今頃来てもおそいな
エルトシャンは､もういないぞ
<!-- lit: TODO -->
**Lachesis:** {pause 16}{font_0}にいさまはあなたのせいで･･･
ゆるせない･･･
<!-- lit: TODO -->
{wait_press}

#### `SigurdChagallBattleQuote`

@left ChagallCh03
@right Sigurd
<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}シグルドめ､
よくもわしをこけにしてくれたな！
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}シャガール王よ､
あなたは罪もない人を大勢殺し
そのうえ､エルトシャンまで･･･‖‖

なんという卑劣な男だ！
<!-- lit: TODO -->
‖

<!-- speaker: Chagall -->
**ChagallCh03:** {font_0}バカめ！　おまえに何がわかる！
死ねっ､シグルド！！
<!-- lit: TODO -->
{wait_press}

#### `ChagallBattleQuote`

@right ChagallCh03
<!-- speaker: Chagall -->
{font_0}な･･･なんだ貴様ら！
私はアグストリアの王だぞ！
無礼者どもが！‖

くそう･･･
私が成敗してくれるわ！
<!-- lit: TODO -->
{wait_press}

### Battle Jacobi, Papillon, Dobar and Pisear
<!-- trigger: Combat: anyone vs Jacobi, Papillon, Dobar or Pisear; once each -->

#### `JacobiBattleQuote`

@right Jacobi
{font_0}ふっ､くらえ！
いかずちの剣！
<!-- lit: TODO -->
{wait_press}

#### `PapillonBattleQuote`

@right Papillon
{font_0}ふふふ､
竜騎士団の恐ろしさ
思い知るがいい､覚悟しろ！{wait_press}
<!-- lit: TODO -->

#### `DobarBattleQuote`

@right Dobar
<!-- speaker: Duvall -->
{font_0}くそっ､どいつもこいつも
役立たずばか⅛りだ！
<!-- lit: TODO -->
{wait_press}

#### `PisearBattleQuote`

@right Pisear
{font_0}グランベル軍がなんだ！
オーガヒルの海賊の恐ろしさ
たっぷり楽しませてやるぜ！{wait_press}
<!-- lit: TODO -->

## Deaths
<!-- trigger: Defeated: Chagall, Dobar, Eldigan, Jacobi, Papillon or Pisear -->
<!-- setting: EXT. AGUSTI — MAP -->
<!-- direction: Each is a single box on the right at the end. -->

### Death Chagall
<!-- trigger: Defeated: Chagall -->

#### `DeathQuote/Gen1EnemyNPC/ChagallCh03`

@right ChagallCh03
<!-- direction: Chagall on the right. -->
<!-- speaker: Chagall -->
{font_0}わ･･･私の･･･
アグストリアが････
<!-- lit: TODO -->
{pause 200}\

### Death Dobar
<!-- trigger: Defeated: Dobar -->

#### `DeathQuote/Gen1EnemyNPC/Dobar`

@right Dobar
<!-- speaker: Duvall -->
{font_0}ちくしょう･･･
<!-- lit: TODO -->
{pause 200}\

### Death Eldigan
<!-- trigger: Defeated: Eldigan -->

#### `DeathQuote/Gen1EnemyNPC/EldiganCh03`

@right EldiganCh01
<!-- speaker: Eldigan -->
{font_0}ゆるせ､
アグストリアの民よ･･････
<!-- lit: TODO -->
{pause 200}\

### Death Jacobi
<!-- trigger: Defeated: Jacobi -->

#### `DeathQuote/Gen1EnemyNPC/Jacobi`

@right Jacobi
{font_0}む､無念･･･
<!-- lit: TODO -->
{pause 200}\

### Death Papillon
<!-- trigger: Defeated: Papillon -->

#### `DeathQuote/Gen1EnemyNPC/Papillon`

@right Papillon
{font_0}ううっ････
･･･トラキアに栄光あれ･･･！
<!-- lit: TODO -->
{pause 200}\

### Death Pisear
<!-- trigger: Defeated: Pisear -->

#### `DeathQuote/Gen1EnemyNPC/Pisear`
<!-- speaker: Pisear -->

@right Pisear
{font_0}くそ･･･
オーガヒルの海賊が
負けるはずが･･･{pause 200}\
<!-- lit: TODO -->

## Appendix — Scripts No Event Uses
<!-- trigger: Not played -->
<!-- direction: Has Edain on the left and Brigid on the right, as in; the unused battle quote has Eldigan on the right. -->

### Talk Edain-Brigid
<!-- trigger: Not played -->

#### `UnusedEdainBrigidTalk`

@left Edain
@right Brigid
**Edain:** {font_0}あなたは･･･やっぱりお姉さま！
ブリギッド姉様ですね
私です､妹のエーディンです！‖

どうか､思い出して下さい
<!-- lit: TODO -->
**Brigid:** {pause 16}どうしてあたしの名を･･･それに､
あんたの顔､あたしにそっくりだね
‖‖

･･････エーディン･･･
確かにきいたことがあるような･･･
<!-- lit: TODO -->
‖

**Edain:** 私はあなたの双子の妹です
お姉様は五才の時に
海賊に連れ去られたの‖

私､ずっと探していたのです
<!-- lit: TODO -->
**Brigid:** {pause 16}しか⅛し､急には信じられない
何か証拠でもあるのか
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
ではこの弓を引いてみて下さい
<!-- lit: TODO -->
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
<!-- lit: TODO -->

**Edain:** よかった･･･思い出して下さったのですね
その弓は､わが家に伝わる
神の弓イチイバル‖

神の武器を扱えるのは
直系の者一人だけと言われています
‖

わが家では､ブリギッド姉様､
あなただけなの
それがなによりの証拠でしょう\
<!-- lit: TODO -->
**Brigid:** {pause 16}エーディン･･･
ああっ･･･よく顔を見せて･･･
お父様はお元気なの？‖‖

弟は･･･アンドレイは･･･
<!-- lit: TODO -->
‖

**Edain:** 私も､いっぱい話したいことがあります
お姉さま･･･
<!-- lit: TODO -->
{wait_press}

### Battle Lachesis-Eldigan
<!-- trigger: Not played -->

#### `UnusedLachesisEldiganBattleQuote`

@right EldiganCh03
<!-- speaker: Eldigan -->
{font_0}ラケシス､待て！
お前とは戦いたくないのだ！！
<!-- lit: TODO -->
{wait_press}
