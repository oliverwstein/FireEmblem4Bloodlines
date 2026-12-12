# Chapter 4

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans east toward Silesse. -->
<!-- direction: Sigurd's portrait fades in as the first box ends; a marker travels from Orgahil to Sailane. -->

#### `WorldMap1`

思いもよらぬ出来事で､愛する祖国から
反逆者の汚名をきせられたシグルドは､{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [36, 6]}‖

失意の中､
{wmm [68, 76], WMM_Slot6, WMM_OrgahilToSailane}北辺の独立国シレジアへと落ちのびた｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: TODO -->

<!-- direction: The camera pans east to Silesse. -->

#### `WorldMap2`

<!-- direction: **Silesse lights up** as the first box ends. -->
風の聖戦士セティによって建国された
シレジア王国は､{wm_highlight WMH_Silesse}‖

勇猛なる天馬騎士団と風の魔道士たちに
守られ､建国以来　百年間､‖

他国に侵略される事もなく､
完全な中立を保ってきた｡‖
<!-- lit: TODO -->

<!-- direction: The highlight clears; the castles of Silesse are marked. -->
{wm_clear_highlight}{font_0}しか⅛し､数年前に国王が亡くなると
{wmm [157, 99], WMM_Slot6, WMM_SilesseCastles}跡目をめぐって王族内で対立がおこり､‖

平和だったこの国にも
にわかに戦乱のきざしがみえてきた｡{clear_wmm WMM_Slot6}‖
<!-- lit: TODO -->

<!-- direction: Silesse Castle is marked and Lewyn's portrait fades in; Decair's fades in as he is named; Zaxon Castle is marked, then Tofa Castle with Myos's portrait. -->
{wmm [92, 148], WMM_Slot6, WMM_Silesse}先王には王妃ラーナとの間に
{wm_load_portrait WM_PortraitSlot1, PortraitLewyn}{wm_fade_in_portrait WM_PortraitSlot1, [40, 96]}{font_0}レヴィンという王子がいたが､{clear_wmm WMM_Slot6}‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueDecair}{wm_fade_in_portrait WM_PortraitSlot2, [192, 80]}野心あふれる王弟ダッカー公は､
レヴィンの王位継承を不服として‖

{wmm [164, 116], WMM_Slot6, WMM_ZaxonCh04}{font_0}ザクソン城にたてこもり､
また､これに呼応するかのように{clear_wmm WMM_Slot6}‖

{wmm [172, 11], WMM_Slot6, WMM_Tofa}{pause 2}{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMyos}{wm_fade_in_portrait WM_PortraitSlot3, [136, 8]}末弟のマイオス公爵も
トーヴェの城に兵を集めだした｡{clear_wmm WMM_Slot6}‖
<!-- lit: TODO -->

<!-- direction: Lewyn's portrait fades out. -->
{font_0}このような状況の中で､レヴィン王子は
やむなく国を出たのだったが､{wm_fade_out_portrait WM_PortraitSlot1}‖

王族達の野望は留まるところをしらず､
シレジアの美しい大地は､‖

今まさに､戦乱の炎によって
焼き尽くされようとしていた｡{pause 32}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}‖
<!-- lit: TODO -->

## The Opening: Sailane
<!-- act: Tofa -->
<!-- trigger: Chapter start -->
<!-- setting: INT. SAILANE CASTLE — THRONE ROOM -->

### If Lewyn Is Dead: Rahna Visits Sigurd
<!-- trigger: Chapter start; if Lewyn is dead -->

#### `OpeningLewynDead`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､ラーナ様が
おいでくださいました
<!-- lit: TODO -->
**Sigurd:** {pause 16}ラーナ様が？
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

@swap left Rahna
<!-- direction: Rahna's portrait replaces Oifey's on the left. -->
シグルド様､
セイレーン城の暮らしはいかがですか
もう､おなれになったか⅛しら\
<!-- lit: TODO -->
**Sigurd:** {pause 16}はい､ありがとうございます
ラーナ様のご厚意には
本当に感謝しております{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
こんな小さな城では
なにかとご不自由でしょうが
もう少しだけ辛抱して下さいね‖

あなたが無実であることを
手紙にしたためて
何度も送っているのですが‖

アズムール王からは
いまだに返事がないのです
<!-- lit: TODO -->
**Sigurd:** {pause 16}それは･･･たぶん宰相のレプトールが
握りつぶしているのでしょう
わが父を陥れたのも､おそらくは･･･{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
シグルド様
･･･おきもちはわか⅛りますが
あせってはなりません‖

それに､人をうらんではだめです
憎しみからは何も生まれないわ
私がきっとなんとか⅛します‖

もう少しだけお待ちになって
<!-- lit: TODO -->
**Sigurd:** {pause 16}ありがとうございます
本当にラーナ様には
なんとお礼を申し上げればよいか･･･{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
そんな事は気になさらないで
あ､それとね､シグルド様
‖

グランベルでは
めでたい事があったそうですよ
<!-- lit: TODO -->
**Sigurd:** {pause 16}めでたい事？
<!-- lit: TODO -->
{wait_press}
**Rahna:** {scroll_all}
ええ､なくなられたクルト王子に
姫様がいらしたそうなの
その方が発見されて国中が大さわぎです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}え！？　･･･それは本当ですか！
<!-- lit: TODO -->
{wait_press}
**Rahna:** {scroll_all}
アズムール国王がお会いされて､
一目見るなりわかったとのこと
‖

むろんナーガのしるしもあり､
バーハラ王家の直系であることは
まちがいないそうです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}そうか･･･それはよかった
これで王家の血が絶えることは
ないのですね{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
それにね､その姫様は
アルヴィス卿と恋仲だそうよ
‖

国王も認められて
近々盛大な挙式をなされるとか
<!-- lit: TODO -->
**Sigurd:** {pause 16}アルヴィス卿と？
<!-- lit: TODO -->
{wait_press}
**Rahna:** {scroll_all}
見てきた者の話では
とても美しい姫様のようで
アルヴィス卿とはとてもおにあいとか､‖

お二人とも幸せそうだったと
申しておりました
‖

ふふっ､若い人達はいいですね
シグルド様も･･･あっ･･･ごめんなさい
･････あなたのおくさまは･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}妻は･･･ディアドラは消えたままです･･･
‖‖

あれか⅛らもう一年あまり､
セリスもすっか⅛り大きくなったというのに
まだ見つけることができません‖
<!-- lit: TODO -->

**Rahna:** シグルド様､気を落とさないで､
きっと見つか⅛ります､だから･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}はい､私も信じています
ディアドラとはきっと再会できる
そんな気がしてならないのです‖‖
<!-- lit: TODO -->

@swap right Manya1
<!-- direction: Mahnya's portrait replaces Sigurd's on the right. -->
ラーナ様､もうすぐ夜になります
そろそろ､お帰りにならないと
<!-- lit: TODO -->
‖

@swap right Sigurd
<!-- direction: Sigurd's portrait returns on the right. -->
**Rahna:** あ､そうね､もうこんな時間
シグルド様､最後に一言だけ
‖

トーヴェ城のマイオス公爵には
気をつけて下さい
彼は前からこの城をほしがっていたの‖

だから､いつ攻めてくるかも知れないわ
もし戦いになれば､
私たちも援護すべきなのだけど･･･\
<!-- lit: TODO -->
**Sigurd:** {pause 16}シレジアは､ザクソンのダッカー公に
ねらわれています
守りをゆるめてはなりません‖‖

我らのために兵を出すなど､
それこそダッカー公のおもうつぼです
‖

私たちのことはどうか心配なさらずに
トーヴェ軍など､私の手勢だけで
けちらしてみせます‖
<!-- lit: TODO -->

**Rahna:** そうですね
あなたたちは歴戦の勇者でしたね
‖

ああ､すっか⅛り話し込んでしまいました
それではシグルド様､どうかお元気で
<!-- lit: TODO -->
**Sigurd:** {pause 16}ラーナ様こそ､どうかお気をつけて
<!-- lit: TODO -->
{wait_press}

### If Erinys Is Dead: Lewyn and Rahna
<!-- trigger: Chapter start; if Erinys is dead and Lewyn alive -->

#### `OpeningErinysDead`

{set_text dialogueChapter04OpeningLewynDead}{scroll_all}

{unload_portrait}{close_box}
@right Lewyn
<!-- direction: Lewyn's portrait on the right. -->
母上！　それはないですよ
‖

シグルド公子とは
さんざん長話をしておいて
実の息子を無視するのですか‖
<!-- lit: TODO -->

<!-- direction: Rahna's portrait on the left. -->
<!-- speaker: Rahna -->
{left}私の子供は二年前に､私を捨てて
どこか遠いところに行きました
私はあなたなど知りませんよ\
<!-- lit: TODO -->
**Lewyn:** {pause 16}ははは､これはまいりましたね
母上はまだ怒っていらっしゃるのですか
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

<!-- speaker: Rahna -->
当然です､私がどれほど心配したか
さみしい思いをしたか､
あなたは全然わかっていないわ‖

そんな冷たい息子など
いないと思った方がましです！
<!-- lit: TODO -->
**Lewyn:** {pause 16}まあ､その訳はいろいろとあるのですが
もういいでしょう
‖‖

今はこうして､
ちゃんと帰って来たのだから､
もういいかげんに許して下さいよ‖

これからは親孝行もします
なんだったら
肩でもおもみしましょうか？‖
<!-- lit: TODO -->

<!-- speaker: Rahna -->
{left}まっ､私をとしより扱いして！
レヴィン､あなたには
いろいろと話しておきたい事があります‖

近い内にシレジアへおいでなさい
忘れてはなりませんよ！
<!-- lit: TODO -->
**Lewyn:** {pause 16}やれやれ､まいったな･･･
<!-- lit: TODO -->
{wait_press}

### If Lewyn and Erinys Live: Manya, Lewyn and Erinys
<!-- trigger: Chapter start; if Lewyn and Erinys are alive -->

#### `OpeningLewynErinysAlive`

{set_text dialogueChapter04OpeningErinysDead}{left}{scroll_all}

@swap left Manya1
<!-- direction: Mahnya's portrait on the left. Lewyn's portrait on the right is the one left by the text inserted before this script. -->
{font_0}レヴィン様､
ラーナ様はああ言っておられますが､
本当はとても喜んでおられるのですよ‖

王子が無事に戻られてからは､
すっか⅛り明るくなられて
<!-- lit: TODO -->
<!-- speaker: Lewyn -->
{right}{pause 16}マーニャ､きみには感謝してる
母上をどうかよろしく頼むよ
<!-- lit: TODO -->
{wait_press}
**Manya1:** {scroll_all}
はい､シレジア天馬騎士団の長として
この命に代えても必ずお守りいたします
レヴィン様､どうかご安心ください\
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
{right}{pause 16}ありがとう
あ､それと､フュリーは
この城に残ったままだけどいいのかい{wait_press}
<!-- lit: TODO -->
**Manya1:** {scroll_all}
妹は･･･レヴィン様さえよければ､
おそばにおいてやって下さい
あの子は･･･\
<!-- lit: TODO -->
@swap right Erinys
<!-- direction: Erinys's portrait replaces Lewyn's on the right. -->
お姉さま！
<!-- lit: TODO -->
{wait_press}
**Manya1:** {scroll_all}
あ､フュリー､いたの？
<!-- lit: TODO -->
**Erinys:** {pause 16}レヴィン様によけいな事を言わないで
<!-- lit: TODO -->
{wait_press}
**Manya1:** {scroll_all}
あっ､･･･ごめん
そうよね､よけいな事だったわ
‖

フュリー､私はラーナ様と共に
シレジアに帰るから
‖

レヴィン様をちゃんとお守りするのよ
ね､がんばって
<!-- lit: TODO -->
**Erinys:** {pause 16}姉様ったら･･･
<!-- lit: TODO -->
{wait_press}

### Departures
<!-- trigger: Chapter start; Quan and Ethlyn leave if neither fell earlier; Finn leaves if he did not fall -->

#### `OpeningQuanEthlynFinnLeave`

@left Quan
@right Sigurd
<!-- direction: Quan on the left, Sigurd on the right. -->
**Quan:** {font_0}シグルド､
私はいったんレンスターへ戻る
‖

レンスターの軍を率いて
君を援護するつもりだ
再び会える日を楽しみにしているぞ‖
<!-- lit: TODO -->

@swap left Ethlyn
<!-- direction: Ethlyn's portrait replaces Quan's on the left. -->
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で‖
<!-- lit: TODO -->

@swap left Finn
<!-- direction: Finn's portrait replaces Ethlyn's on the left. -->
シグルド様､お世話になりました
私も､キュアン様のお供をいたします
‖

シグルド様の汚名がはれる日は､
きっとやって来るでしょう
どうか､気を強くお持ちください\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: TODO -->
{wait_press}

#### `OpeningQuanEthlynLeave`

@left Quan
@right Sigurd
**Quan:** {font_0}シグルド､
私はいったんレンスターへ戻る
‖

レンスターの軍を率いて
君を援護するつもりだ
再び会える日を楽しみにしているぞ‖
<!-- lit: TODO -->

@swap left Ethlyn
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: TODO -->
{wait_press}

#### `OpeningFinnLeave`

@left Finn
@right Sigurd
**Finn:** {font_0}シグルド様､お世話になりました
‖

私は祖国レンスターに戻り､
キュアン様と共に､
援軍を組織いたします‖

シグルド様の汚名がはれる日は､
きっとやって来るでしょう
どうか､気を強くおもちください\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: TODO -->
{wait_press}

### Myos and Dithorba
<!-- trigger: Chapter start; after the departures -->

#### `Opening2`

@left DialogueMyos
@right Dithorba1
**Myos:** {font_0}ディートバ､準備はととのったか
<!-- lit: TODO -->
**Dithorba1:** {pause 16}はい､クブリ司祭の風使いたちは
すでにセイレーン近くの森にひそみ､
マイオス様のご命令を待っております{wait_press}
<!-- lit: TODO -->
**Myos:** {scroll_all}
そうか､よし､
クブリにセイレーン攻撃を命じよ！
‖

ディートバ､
おまえの天馬隊は･･･わかっておるな
<!-- lit: TODO -->
**Dithorba1:** {pause 16}はっ､おおせの通り､
私の隊は､遊撃軍として
敵をかくらんいたします{wait_press}
<!-- lit: TODO -->
**Myos:** {scroll_all}
よし､ならば行け！
‖

ふふふ･･･反逆者どもの首を
グランベルに差し出せば
たんまりと礼がもらえるぞ{wait_press}
<!-- lit: TODO -->

## Tofa
<!-- trigger: Tofa phase: Kabeiri's group charges, once; bridge raised when a player is before it; Dew at the bridge lowers it; Seize: Tofa -->
<!-- setting: INT. TOFA CASTLE -->

#### `KabeiriCharge`

@right Kabeiri
<!-- direction: Kabeiri's portrait on the right. -->
{font_0}よし､準備はととのった
計画通り､セイレーンを攻略せよ
‖

われら風使いの恐ろしさを､
反逆者どもに見せてやれ！
<!-- lit: TODO -->
{wait_press}

#### `RaiseBridge`

@right DialogueMyos
<!-- direction: Myos on the right, over the hallway backdrop. -->
{font_0}なにぃ､セイレーンの反逆者どもが
このトーヴェに迫ってきただと
おい､トーヴェ河のはね橋をあげてこい‖

ふふふ､
このカギがなければ橋は通れないからな
ヤツらのおどろく顔が見えるようだ{wait_press}
<!-- lit: TODO -->

#### `LowerBridge`

@right Dew
<!-- direction: Dew's portrait on the right. -->
{font_0}なんだい､こんなカギ
おいらがちょちょいのちょいと･･･{play_sfx2b $E0}{pause 30}{play_song $0A}{pause 90}ほらね
<!-- lit: TODO -->
{play_song $14}{wait_press}

#### `TofaSeized`

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､街の長老が
会いたいとおっしゃっています
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}そうか､私もお会いしたいと思っていた
ここにお通ししてくれ
<!-- lit: TODO -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianOldMan
<!-- speaker: Elder -->
{font_0}シグルドどの､
マイオス公を滅ぼしていただき
感謝します‖

街の者もみな喜んでおります
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}えっ？　なぜですか？
私は侵略者として憎まれていると
思っていました{wait_press}
<!-- lit: TODO -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
{font_0}マイオス公は領主などではありません
ただの圧政者です
‖

われらシレジアの民は
一人の例外もなく
ラーナ様をおしたいしております\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}そうだったのですか･･･
では､長老
この街はあなたにお任せします‖‖

いずれラーナ様から
ご指示があるとは思いますが､
‖

それまでは
あなた達でこの街を守って下さい
<!-- lit: TODO -->
‖

<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}わか⅛りました･･･
‖

シグルドどの､ラーナ様は
平和を愛するシレジアの宝です
どうかあなたのお力でお守り下さい\
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}はい､心得ております
私の力のかぎり､
ラーナ王妃をお守りすると約束します！{wait_press}
<!-- lit: TODO -->

## Zaxon and the Silesse Front
<!-- act: Silesse -->
<!-- setting: ZAXON AND SILESSE — HALLWAY AND THRONE-ROOM BACKDROPS, AND THE MAP -->

### The Zaxon Plan
<!-- trigger: Turn 1, Zaxon phase (Andre preparing); Zaxon phase, if Tofa is seized (Pamela spawns); Zaxon phase, if Pamela has spawned (Andre spawns) -->

#### `DecairAndrePreparing`

@left DialogueDecair
@right Pamela1
<!-- direction: Decair on the left, Pamela on the right. -->
**Decair:** {font_0}なに？　トーヴェのマイオスが
ついに兵を動か⅛しただと！
‖

ふふふ･･･
これは面白くなってきた
そうであろう､パメラよ\
<!-- lit: TODO -->
**Pamela1:** {pause 16}はっ､シグルド公子の軍は
逃亡兵の集まりとはいえ､
あなどれぬ力をもっております‖‖

マイオス公が引きつけてくだされば
われらのシレジア攻略もたやすいかと
<!-- lit: TODO -->
‖

**Decair:** うむ､グランベルとも
すでに密約ができておる
‖

アンドレイ公子の援軍も
近々到着するであろう
‖

ふふふ･･･パメラよ
わしがシレジア王となる日も
そう遠くはあるまいの\
<!-- lit: TODO -->
**Pamela1:** {pause 16}おおせのとおり･･･
<!-- lit: TODO -->
{wait_press}

#### `AndreSpawn`

@left DialogueDecair
@right Andre
<!-- direction: Decair on the left, Andre on the right. -->
**Decair:** {font_0}おお､これはアンドレイ卿！
やっと来てくれましたか
‖

ほぉー､やはりみごとな･･･
さすがはユングヴィの弓騎士軍団ですな
<!-- lit: TODO -->
**Andre:** {pause 16}ふふふ･･･わがユングヴィ家も
父は死に､姉は逆賊に荷担した
‖‖

いまやこの私がユングヴィの当主として
弓騎士団を率いている
‖

このバイゲリッターさえあれば
天馬騎士などおそるるにたりん
まあ､安心して見ておられよ{wait_press}
<!-- lit: TODO -->

#### `PamelaSpawn`

@left DialogueDecair
@right Pamela1
<!-- direction: Decair on the left, Pamela on the right. -->
**Decair:** {font_0}トーヴェが落ちたか･･･ふっ､バカな弟め
わしの捨てゴマになったとも知らず
哀れな奴よ‖

よし､パメラ､今がチャンスだ
天馬騎士団を率いて出撃せよ
‖

シグルドが援軍として駆けつけるまでに
シレジア城を攻略するのだ
<!-- lit: TODO -->
**Pamela1:** {pause 16}はっ､おまかせを！
<!-- lit: TODO -->
{wait_press}

### Talk Manya-Pamela
<!-- trigger: Any turn, Silesse phase, after Tofa is seized; Within 9 tiles: Pamela and Manya -->

#### `ManyaSpawn`

@left Manya1
@right Rahna
<!-- direction: Mahnya on the left, Rahna on the right. -->
**Manya1:** {font_0}ラーナ様､
ザクソンからパメラ隊が出ました
この城に向かっております！\
<!-- lit: TODO -->
**Rahna:** {pause 16}え！？　それは本当ですか！
･･･ダッカー公が
ついに本性をあらわしたのですね{wait_press}
<!-- lit: TODO -->
**Manya1:** {scroll_all}
ご安心ください､
パメラ隊は､わが隊がおさえます
<!-- lit: TODO -->
**Rahna:** {pause 16}マーニャ､大丈夫ですか
パメラは恐ろしい天馬騎士だと
きいていますが{wait_press}
<!-- lit: TODO -->
**Manya1:** {scroll_all}
はい､たしかに
あなどれぬ力をもっています
‖

しか⅛し､私とて
シレジア四天馬騎士の一人
決してぶざまな戦いはしません\
<!-- lit: TODO -->
**Rahna:** {pause 16}ごめんなさいね､マーニャ
あなたのきもちを知りながら･･･
私は･･･{wait_press}
<!-- lit: TODO -->
**Manya1:** {scroll_all}
私はこういう生き方しか⅛できないのです
･････ラーナ様､
どうか気になさらないで下さい‖

では､行ってまいります
マーニャ隊､出撃せよ！
<!-- lit: TODO -->
{wait_press}

#### `ManyaPamelaCloseByTalk`

@left Manya1
@right Pamela1
<!-- direction: Mahnya on the left, Pamela on the right. -->
**Manya1:** {font_0}パメラ､久しぶりね
あなたとは共に騎士として
修行をつんだ仲だけど､‖

まさか戦うことになるとは
思わなかったわ
<!-- lit: TODO -->
**Pamela1:** {pause 16}マーニャか･･･
滅びるとわかっている王妃に
いつまでも忠誠を誓うおろかものめ‖‖

シレジア四天馬騎士のトップは
きさまをたおして､この私がいただく
悪く思うなよ‖
<!-- lit: TODO -->

**Manya1:** おろかなのは､あなたの方だわ
でも､これも運命なら仕方がありません
‖

わか⅛りました
共にシレジアの騎士として
恥ずか⅛しくない戦いをしましょう\
<!-- lit: TODO -->
**Pamela1:** {pause 16}ふっ､あいかわらず甘いやつ･･･
<!-- lit: TODO -->
{wait_press}

### Death Manya
<!-- trigger: Defeated: Manya; then Zaxon phase (Andre), next player phase (Rahna; Lewyn and Erinys if alive) -->

#### `ManyaDeathAndreResponse`

@left Andre
@right Pamela1
<!-- direction: Andre on the left, Pamela on the right. -->
**Andre:** {font_0}ふっ､シレジアのペガサス隊など､
たわいもない･･･
‖

よし､ついでに
わが隊でシレジアを落とすぞ
‖

パメラ､おまえの隊は山をこえ
一気にトーヴェ城を攻略せよ
<!-- lit: TODO -->
**Pamela1:** {pause 16}承知した！
<!-- lit: TODO -->
{wait_press}

#### `ManyaDeathRahnaResponse`

@right Rahna
<!-- direction: Rahna on the right over the throne-room backdrop. -->
{font_0}えっ､マーニャが戦死した！
ああ､なんということ･･･
マーニャ､ごめんね､許して･･･{wait_press}
<!-- lit: TODO -->

#### `ManyaDeathLewynResponse`

@right Lewyn
{font_0}なに､マーニャが死んだ！？
･･･そ､そんなバカな！！
<!-- lit: TODO -->
{wait_press}

#### `ManyaDeathErinysResponse`

@right Erinys
{font_0}え？　お姉さまが･･･
うそっ､そんなこと信じられない！
‖

あのお姉さまが戦死だなんて
まさかそんなことが･･･
<!-- lit: TODO -->
{wait_press}

### Andre Leaves
<!-- trigger: Zaxon's army seizes Silesse -->

#### `AndreLeave`

@right Andre
<!-- direction: Andre's portrait on the right. -->
{font_0}シレジアが落ちたか､
これで我々の役目も終わりだ
グランベルへ帰国するぞ！{wait_press}
<!-- lit: TODO -->

### Donovan and Lamia
<!-- trigger: Player phase after Zaxon seizes Silesse (Zaxon spawns); then Zaxon phase when Donovan's group acts -->

#### `DonovanSpawn`

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}なに､セイレーンの軍隊が
この城に向かっているだと？
くそぉ､反逆者どもめ！！‖

てめえら､グズグズしてねえで
城の守りにつけ
ヤツらを近づけるんじゃねえぞ！{wait_press}
<!-- lit: TODO -->

#### `ZaxonSpawn1`

@left DialogueDecair
@right PortraitDialogueDonovan
<!-- direction: Decair on the left, Donovan on the right. -->
**Decair:** {font_0}ふっふっふ･･･
ついにシレジア城がわが手に落ちたか
‖

よし､シレジア河の南に
風使いを送り守りを固めよ
‖

それとドノバン､
きさまは斧戦士どもを率いて
シレジアを占領するのだ‖

ただ⅛し､ラーナ王妃は殺すなよ
あの女は大切な人質だからな
<!-- lit: TODO -->
**Donovan:** {pause 16}へい､おまかせを
<!-- lit: TODO -->
{wait_press}

#### `ZaxonSpawn2`

@left Rahna
@right CivilianYoungWoman
<!-- direction: Rahna on the left, a young woman civilian on the right. -->
**Rahna:** {font_0}は､はやく､あなたたちは逃げるのです！
<!-- lit: TODO -->
**CivilianYoungWoman:** {pause 16}でも､ラーナ様は･･･
<!-- lit: TODO -->
{wait_press}
**Rahna:** {scroll_all}
私のことはいいの！　さ､早く！！
<!-- lit: TODO -->
@swap right CivilianYoungMan
みんな！
ラーナ様のおっしゃるとおりにしよう
さあ､逃げるんだ！{wait_press}
<!-- lit: TODO -->

#### `ZaxonSpawn3`

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}なに､シレジアの市民どもが
逃げ出したと！
‖

くそっ､ヤツらめ､ふざけやがって
てめえら､かまわねぇから
皆殺しにしてこい‖

一人も逃がすんじゃねぇぞ
<!-- lit: TODO -->
‖

@left Rahna
<!-- direction: Rahna on the left. -->
待って下さい！
あの人たちはただの市民です
‖

私はどうなってもかまいませんが､
彼らだけは助けて下さい
<!-- lit: TODO -->
**Donovan:** {pause 16}そうはいかねぇよ
ダッカー様にさからえばどうなるか
たっぷりと教えてやるぜ{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
ああ･･･
<!-- lit: TODO -->
{wait_press}

#### `ZaxonSpawn4`

@left DialogueDecair
@right Lamia
<!-- direction: Decair on the left, Lamia on the right. -->
**Decair:** {font_0}フフフ･･･
ドノバンめ､なかなかやりおるわ
<!-- lit: TODO -->
**Lamia:** {pause 16}どうしようもない悪党だねぇ
あんたらのやり方をみてると
ヘドがでるよ{wait_press}
<!-- lit: TODO -->
**Decair:** {scroll_all}
そういう貴様らも金のためには
相手かまわず殺しまくる
殺人者の集団だろうが‖

地獄のレイミアとはよく言ったものよ
<!-- lit: TODO -->
**Lamia:** {pause 16}ほほほ､これはほめ言葉をありがとよ
ところで今度の仕事はなんだい？
<!-- lit: TODO -->
{wait_press}
**Decair:** {scroll_all}
とりあえず､この城を守ってくれ
シグルドの手勢が
攻めてくるかもしれんのでな\
<!-- lit: TODO -->
**Lamia:** {pause 16}なんだい､そんなことか
あーあ､つまらないねぇ
‖‖

おい､みんな､こんどの仕事は
敗残兵がりだとよ
城のまわりで好きにたむろしてな！{wait_press}
<!-- lit: TODO -->

### Decair's Reaction and the Charges
<!-- trigger: Any turn, Zaxon phase, after Silesse is seized and Decair lives; Lamia then charges if alive -->

#### `DecairResponsePamelaDeadLamiaDead`
<!-- direction: Variant: Pamela and Lamia dead -->

@right DialogueDecair
<!-- direction: Decair on the right. -->
{font_0}なにい､シレジアが
セイレーンの反逆者どもに
取り返されただとぉ？‖

ドノバンめ､いったい
何をしておったのだ
<!-- lit: TODO -->
{wait_press}

#### `DecairResponsePamelaAliveLamiaAlive`
<!-- direction: Variant: Pamela and Lamia alive -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaAliveLamiaDead`
<!-- direction: Variant: Pamela alive, Lamia dead -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaDeadLamiaAlive`
<!-- direction: Variant: Pamela dead, Lamia alive -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}

#### `Piece_LamiaChargeOrder`

<!-- speaker: Decair -->
{font_0}くそっ､やむをえん
レイミアに出撃を命じよ
ヤツらをこの城に近づけてはならんぞ！{wait_press}
<!-- lit: TODO -->

#### `Piece_PamelaChargeOrder`

<!-- speaker: Decair -->
{font_0}パメラ隊にも
シグルド軍を追撃せよと伝えよ
こうなれば総力戦しかあるまい！{wait_press}
<!-- lit: TODO -->

#### `LamiaCharge`

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ダッカーめ､なにをあわてている
みんな､いくよ
腹ごなしにちょうどいいやね{wait_press}
<!-- lit: TODO -->

## Silesse Castle
<!-- trigger: Seize: Silesse -->
<!-- setting: INT. SILESSE CASTLE — THRONE ROOM -->
<!-- direction: Sigurd on the left, Rahna on the right. -->

### Seize Silesse: If Decair Lives
<!-- trigger: Seize: Silesse; if Decair is alive -->

#### `SilesseSeizedDecairAlive`

@left Sigurd
@right Rahna
**Sigurd:** {font_0}ラーナ様､ご無事でしたか！
援軍がおくれて､申し訳ありません
<!-- lit: TODO -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: TODO -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちます
‖

私としても､ダッカー公だけは
許す気になれません
‖

どうか､ザクソンへの進撃を
お許し下さい
<!-- lit: TODO -->
**Rahna:** {pause 16}ダッカー公は､なんの罪もない市民達を
あんなひどい目にあわせました
彼はただの殺人者です‖‖

罰を受けるのは当然だと思います
<!-- lit: TODO -->
‖

**Sigurd:** わか⅛りました
では今からザクソン攻略にむかいます
どうか心安らかにお待ち下さい\
<!-- lit: TODO -->
**Rahna:** {pause 16}シグルド様こそ､無理をなさらずに
ザクソン攻略が無事におわったら
そのときまた､お会いしましょうね{wait_press}
<!-- lit: TODO -->

### Seize Silesse: If Decair Is Dead
<!-- trigger: Seize: Silesse; if Decair is dead -->

#### `SilesseSeizedDecairDead`

@left Sigurd
@right Rahna
**Sigurd:** {font_0}ラーナ様､ご無事でしたか！
援軍がおくれて､申し訳ありません
<!-- lit: TODO -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: TODO -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちました
‖

お許しも得ずに勝手に兵を進めたことは
おわびいたします
<!-- lit: TODO -->
**Rahna:** {pause 16}そんなことはいいのです
シグルド様には
本当に感謝してるのですよ‖‖

ザクソン城には､
私も後からまいります
その時また､お会いしましょうね{wait_press}
<!-- lit: TODO -->

## Zaxon Taken: the Ending
<!-- act: Zaxon -->
<!-- trigger: Seize: Zaxon Castle -->
<!-- setting: INT. ZAXON CASTLE — THRONE ROOM -->
<!-- direction: Oifey on the left, Sigurd on the right. -->

#### `Ending`

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､ラーナ様がおいでです
<!-- lit: TODO -->
‖

@swap left Rahna
<!-- direction: Oifey's portrait unloads and Rahna's replaces it on the left. -->
シグルド様､激しい戦いでしたね
おケガはありませんか
<!-- lit: TODO -->
**Sigurd:** {pause 16}はい､なんとか無事に
<!-- lit: TODO -->
{wait_press}
**Rahna:** {scroll_all}
シグルド様､できればこのまま
このザクソン城に
駐留していただけませんか‖

グランベルのランゴバルト公爵が
大軍をもってザクソンの東
リューベック城を制圧しました‖

シレジアの民は
グランベルと戦争になるのではないかと
心配しているのです\
<!-- lit: TODO -->
**Sigurd:** {pause 16}ラーナ様､ランゴバルトの軍団は
我々を討伐する為に遠征してきたのです
‖‖

私は､世話になったシレジアの人々を
戦火に巻き込みたくはありません
‖

ただちに､この城から討って出て､
ランゴバルトと決着をつけるつもりです
<!-- lit: TODO -->
‖

**Rahna:** それは無謀です
とても勝てるとは思えません
<!-- lit: TODO -->
**Sigurd:** {pause 16}こちらから行かなければ､
彼らが攻め込んでくるだけのこと
ラーナ様､もう時間がないのです{wait_press}
<!-- lit: TODO -->
**Rahna:** {scroll_all}
そうですか､悲しいことですね･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}ラーナ様､この一年というもの
私にはあなたが実の母親のように思えて
本当に心休まる日々でした‖‖

私は幼いときに母を失い
母の愛情を知らずに育ちましたが
‖

このシレジア⅛で､初めてその暖かさを
知ったような気がします
‖

ラーナ様､どうかお元気で
いつの日にか再びお会いできることを
心から願っています‖
<!-- lit: TODO -->

**Rahna:** それは私もですよ､シグルド様
では､どうかご無事で､
無理をなさらずにね‖

ディアドラ様と再会できますよう､
心よりいのっています
<!-- lit: TODO -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command; plus Erinys within 1 tile of Silvia -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Sigurd-Claude
<!-- trigger: Talk: Sigurd → Claude -->

#### `SigurdClaudeTalk`

@left Sigurd
@right Claude
<!-- direction: Sigurd on the left, Claude on the right. -->
**Sigurd:** {font_0}クロード様､申し訳ありません
あなたまで巻き込んでしまって
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}いや､私こそ力になれなくて
すまないと思っています
‖‖

グランベルに戻って国王陛下に
真実を申し上げるつもりでしたが､
‖

レプトールたちに
先手を打たれてしまいました
今では私も反逆者の一人です‖
<!-- lit: TODO -->

**Sigurd:** {font_0}レプトールたちのやり方には
もう､がまんなりません
‖

この上は力ずくでもグランベルに行き
汚名をはらすつもりでいます
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}いいえ､戦争はよくありません
苦しむのは力のない庶民です
シグルドどの､がまんするのです{wait_press}
<!-- lit: TODO -->
**Sigurd:** {scroll_all}
{font_0}しか⅛しクロード様！
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}あなたのおきもちはわか⅛りますが､
すでに運命の扉は開かれた
‖‖

もはや私たちの力では
どうすることもできないのです
<!-- lit: TODO -->
{wait_press}

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel -->

#### `TailtiuAzelTalk`

@left Tailtiu
@right Azel
<!-- direction: Tailtiu on the left, Azel on the right. -->
**Tailtiu:** {font_0}アゼル､待ってよ
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}ティルテュか､どうしたんだい？
<!-- lit: TODO -->
{wait_press}
**Tailtiu:** {scroll_all}
少しきいてほしいことがあるの
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}えっ？　ボクにかい？
<!-- lit: TODO -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}うん､いいでしょ
あなたとは幼なじみだし
‖

他にこんな話ができる人なんて
いないもの
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}なんか深刻そうだな
いいよ､ボクで力になれることなら
話してみなよ{wait_press}
<!-- lit: TODO -->
**Tailtiu:** {scroll_all}
{font_0}うん･･･わたしね､
‖

何もかんがえないで
クロード様についてきちゃったけど､
ほんとにこれでよかったのかな･･･\
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}どうしてそんな事を思うんだい？
<!-- lit: TODO -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}だって､
みんなわたしに気をつかってるもの
‖

わたしの前では､
お父さまのことは話さないし･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}そうか･･･､それでさみしいんだな
でも､みんなきみのことが好きなんだよ
‖‖

ただ､どう接していいのかわからないから
困っているんだと思う
‖

まあ､そのうちになれるさ
大丈夫だよ
<!-- lit: TODO -->
‖

**Tailtiu:** {font_0}うん･･･そうよね･･･
ありがとうアゼル､
なんだか元気が出てきちゃった\
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}ははは､ティルテュは元気が一番さ
‖‖

さみしいときは
いつでもボクが相手になるから
えんりょなしに言ってくれよ‖
<!-- lit: TODO -->

**Tailtiu:** {font_0}うん･･･ありがと
<!-- lit: TODO -->
{wait_press}

### Talk Edain-Jamke; Edain-Midir; Edain-Azel: Edain and the Brave Bow
<!-- trigger: Talk: Edain → Jamke, Midir or Azel; only if married to him -->

#### `EdainJamkeTalk`

@left Edain
@right Jamke
<!-- direction: Edain on the left, Jamke on the right. -->
**Edain:** {font_0}ジャムカ､この弓を使ってください
<!-- lit: TODO -->
**Jamke:** {pause 16}これは､勇者の弓だな
俺がもらっても､いいものなのか？
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
あなたに持っていてもらいたいのです
‖

シレジアの天馬騎士は恐ろしい敵
でもこの弓なら､
あなたを守ってくれるでしょう\
<!-- lit: TODO -->
**Jamke:** {pause 16}ありがとう､エーディン
この弓をおまえと思って､大事にするよ
戦いが終わったら､ゆっくり会おう{wait_press}
<!-- lit: TODO -->
**Edain:** {scroll_all}
ジャムカ･･････
あなたの無事をいのっています
<!-- lit: TODO -->
{wait_press}

#### `EdainMidirTalk`

@left Edain
@right Midir
<!-- direction: Edain on the left, Midir on the right. -->
**Edain:** {font_0}ミデェール､この弓を持っていって
<!-- lit: TODO -->
**Midir:** {pause 16}これは勇者の弓ですね
私がもらってもいいのですか？
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
ええ､あなたのために買いました
シレジアの天馬騎士は恐ろしい敵
‖

この弓ならば､
きっとあなたを守ってくれます
<!-- lit: TODO -->
**Midir:** {pause 16}エーディン様､私はまだ､
ゆめを見ているような気がします
‖‖

こうなることをずっと
ゆめみていましたから
<!-- lit: TODO -->
‖

**Edain:** わたしも同じゆめをみていました
本当はさみしかったのです
ずっとあなたを待っていたのに･･･‖

ミデェール､かならず無事で戻って､
そしてわたしをエーディンと呼んで､
あなたのために､いのっています{wait_press}
<!-- lit: TODO -->

#### `EdainAzelTalk`

@left Edain
@right Azel
<!-- direction: Edain on the left, Azel on the right. -->
**Edain:** {font_0}アゼル､気を付けてね
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}うん､エーディンもね
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
{font_0}でも､なんだか不思議･･･
あなたとこんな事になるなんて
思ってもみなかった\
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}ボクが年下だから？
<!-- lit: TODO -->
{wait_press}
**Edain:** {scroll_all}
{font_0}ううん､そうじゃないけど･･･
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}ボクだって信じられない
‖‖

エーディンが
ボクの妻になってくれたなんて､
なんだかゆめを見ているみたいだ‖
<!-- lit: TODO -->

**Edain:** {font_0}えっ､どうして？
あなたとわたしじゃおか⅛しい？
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}エーディンは
ボクにはまぶしすぎたから･･･
‖‖

初めてきみを見たとき､
ボクはまだ子供だったけど
むねがドキドキして止まらなかった‖

その日からずっと､
きみの事だけを想っていた･･･
<!-- lit: TODO -->
‖

**Edain:** {font_0}ふふっ､アゼルったら
<!-- lit: TODO -->
**Azel:** {pause 16}{font_0}なんだか恥ずか⅛しいや･･･
あ､そうだ､これをあげる
‖‖

これはレスキューの杖と言って
遠くにいる人を
そばに呼び戻す事ができるそうだ‖

きみになら使えると思う
<!-- lit: TODO -->
‖

**Edain:** {font_0}アゼル､わたしは幸せです
あなたは誰よりもやさしい人
わたしの宝だもの･･･{wait_press}
<!-- lit: TODO -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude -->

#### `SilviaClaudeTalk`

@left Silvia
@right Claude
<!-- direction: Silvia on the left, Claude on the right. -->
**Silvia:** {font_0}こんにちは､神父様
<!-- lit: TODO -->
**Claude:** {pause 16}あれ､あなたは？
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}シルヴィアでぇーす
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}シルヴィアさん？
でもどうしたのですか
山賊にでもおそわれたのですか{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}どして？
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}あのー､言いにくいのですが
下着のままですよ･･･
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}えーっ､やだぁー神父様､
もしか⅛して踊り子見たことないの？
‖

これはあたしの衣装よ
神父様のローブみたいなもの
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}はぁ､そうですか･･･
でもさむくはありませんか？
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ううん､これでも熱いくらいよ
あたし､心がもえてるのっ
<!-- lit: TODO -->
**Claude:** {pause 16}踊るのがそんなに楽しいのですか？
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うん！　踊るの大好き！！
<!-- lit: TODO -->
**Claude:** {pause 16}{play_sfx2b $E2}{font_0}そうですか･･･あなたのご両親は？
<!-- lit: TODO -->
{wait_press}{play_song $5B}\
**Silvia:** {scroll_all}
{font_0}あたしは孤児なの
小さいときに親方にひろわれて
踊りを仕込まれたのよ‖

でも､そいつがそれはひどいヤツでね
なにかあるとムチで叩くの
‖

いいかげんイヤになって
一年前に逃げ出してきちゃった
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}そうですか･･･ひどい話ですね
‖‖

私の妹も生きていれば
ちょうどあなたくらいになりますから
ひと事とは思えません‖
<!-- lit: TODO -->

**Silvia:** 神父様に妹が？
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}ええ､まだ赤んぼうのころに
さらわれたのです
‖‖

ずっとさがし続けたのですが
未だに見つか⅛りません･･･
<!-- lit: TODO -->
‖

**Silvia:** {font_0}ふーん･･･神父様の妹なら公女様か
･･･あたしなんかとちがって
上品で美しい人なんだろうな･･･\
<!-- lit: TODO -->
**Claude:** {pause 16}{font_0}いいえ､あなたは美しい方です
それに気品もあります
私にはわか⅛りますよ{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}えっ･･･ホント･･･神父様
<!-- lit: TODO -->
**Claude:** {pause 16}はい､私はうそは言いません
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うれしい･･･
そんなこと言われたの初めてだから･･･
なんか不思議なきもち･･･‖

あれ､涙も出てきちゃった･･･
あたし､どうしたんだろ･･･
<!-- lit: TODO -->
{wait_press}

### Talk Lewyn-Sigurd; Erinys-Lewyn; Erinys-Silvia
<!-- trigger: Talk: Lewyn → Sigurd; Erinys → Lewyn (if unmarried), both after Silesse is seized; Within 1 tile: Erinys and Silvia, if Lewyn lives and none are married -->

#### `LewynSigurdTalk`

@left Lewyn
@right Sigurd
<!-- direction: Lewyn on the left, Sigurd on the right. -->
**Lewyn:** {font_0}シグルド､世話をかけるな
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}レヴィンか
マーニャのことはすまなかったな
‖‖

まさかユングヴィの弓騎士団が
来ているとは思わなかった
<!-- lit: TODO -->
‖

**Lewyn:** {font_0}いや､悪いのは俺の方さ･･･
俺があますぎたんだ
‖

母上を助けて国を守るべきだったのに
逃げ出してしまって
‖

マーニャは俺の身代わりになって
死んだようなものだ･･･
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}そう自分を責めないほうがいい
マーニャの死をムダにしないためにも
ラーナ様を大事にすることだ{wait_press}
<!-- lit: TODO -->
**Lewyn:** {scroll_all}
{font_0}ああ､わかっているさ
そんなことくらい
<!-- lit: TODO -->
**Sigurd:** {pause 16}{font_0}それならいいが･･･
あっ､それとレヴィン､
‖‖

ラーナ様には
もう会いに行ったのだろうな
大事なことだから忘れるなよ{wait_press}
<!-- lit: TODO -->

#### `ErinysLewynTalk`

@left Erinys
@right Lewyn
<!-- direction: Erinys on the left, Lewyn on the right. -->
**Erinys:** {font_0}レヴィン様･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}･･･フュリー･･･
すまない､どうか許してくれ･･･
<!-- lit: TODO -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}レヴィン様はマーニャ姉様のことが･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}ああ･･････
<!-- lit: TODO -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}やっぱり･･･､ごめんなさい
わたし､何も知らなくて･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}フュリー､ちがうんだ
確かに若いころは
マーニャにあこがれていた‖‖

でも今はちがう､今はおまえが･･･
<!-- lit: TODO -->
‖

**Erinys:** {font_0}え！？･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}おまえが好きだ･･･
<!-- lit: TODO -->
{wait_press}

#### `ErinysSilviaAdjacent`

@left Silvia
@right Erinys
<!-- direction: Silvia on the left, Erinys on the right. -->
**Silvia:** {font_0}ねぇ､ちょっとフュリー
もしか⅛してあなた
レヴィンのこと､好きなの？\
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}えっ！　･･･わたしは･･･そんな･･･
ただ､レヴィン王子は
シレジアにとって大切な方だし･･･{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}あっそう､
じゃあ､わたしとレヴィンが
付き合ってもいいのね\
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}え､えぇ､べつにかまわないけど･･･
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ホントに～？
無理してんじゃないの？
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}む､無理なんか⅛してないわ
どうして私が
無理なんか⅛しなくちゃいけないの{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}べっつに～､　それならいいんだけど
じゃあ私がもらっちゃうわよ
レヴィンさ･･･\
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}あっ･･･でもね､
シレジア王妃になる人は
ラーナ様のような気品がなくてはね･･･{wait_press}
<!-- lit: TODO -->
**Silvia:** {scroll_all}
{font_0}あたしじゃダメだって言うの！？
失礼しちゃうわ！
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}え･･･､そんな･･･
<!-- lit: TODO -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ふんっ､いいわよ！
あたし､負けないからねっ
<!-- lit: TODO -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Erinys:** {font_0}･････････
<!-- lit: TODO -->
{wait_press}

## Events

### Lewyn Visits Silesse
<!-- trigger: Enters castle: Lewyn at Silesse; once -->
<!-- setting: INT. SILESSE CASTLE — THRONE ROOM -->
<!-- direction: Lewyn on the left, Rahna on the right. -->

#### `LewynSilesseVisit`

@left Lewyn
@right Rahna
**Lewyn:** 母上､ご無事でしたか
シレジアが落とされたときき
心配していたのですよ\
<!-- lit: TODO -->
**Rahna:** {pause 16}レヴィン､よく来てくれました
あなたもようやく
約束が守れる大人になったようですね‖‖

それもみなシグルド様のおかげか⅛しら
<!-- lit: TODO -->
‖

**Lewyn:** やだなぁ､母上
それじゃあまるで
私が子供みたいじゃないですか‖

シグルド公子とは
そんなに年もかわらないのに
<!-- lit: TODO -->
**Rahna:** {pause 16}あなたとシグルド様とでは
大人と子供ほどのちがいがあります
‖‖

あなたもはやく
あの方のように立派になって
私を安心させて下さいね‖

もう､マーニャもいないのですから･･･
<!-- lit: TODO -->
‖

**Lewyn:** ･･･マーニャは
私の代わりに死んだようなものです
今度だけは私もまいりました‖

母上､これからは私が
マーニャに代わって母上をお守りします
‖

もう二度とおそばを離れるようなことは
いたしません
<!-- lit: TODO -->
**Rahna:** {pause 16}レヴィン･･･
あなたがそんな優しいことを
言ってくれるなんて･･･‖‖

でも､その言葉がきけただけで十分です
あなたはこれか⅛らも
シグルド様をお助けしなさい‖

あの方にはあなたの力が必要です
<!-- lit: TODO -->
‖

**Lewyn:** しか⅛しそれでは､母上は･･･
<!-- lit: TODO -->
**Rahna:** {pause 16}いいのよ､レヴィン
‖‖

あなたは､風の聖戦士の末裔として
この世界を見定め､
正しい方向に導かねばなりません‖

いまこそ､
聖なる風の魔道書､フォルセティを
委ねるときなのでしょう‖

さあ､レヴィン､お受けなさい
<!-- lit: TODO -->
‖

**Lewyn:** これが･･･
わが王家に伝わるフォルセティ･･･
ああっ､この力は･･･この暖かさは･･･\
<!-- lit: TODO -->
**Rahna:** {pause 16}レヴィン､忘れてはなりません
風の聖戦士は､
風のごとく､おだやかに流れ､‖‖

世界を暖かい方向へと導くものです
決して戦うことが使命ではありませんよ
<!-- lit: TODO -->
‖

**Lewyn:** はい､わかっています
それこそ私が最も望む生き方です
<!-- lit: TODO -->
**Rahna:** {pause 16}そうね､確かにあなたは
風の申し子かもしれない
‖‖

レヴィン･･･もう行きなさい
元気でね･･･ムチャはダメよ･･･
<!-- lit: TODO -->
‖

**Lewyn:** 母上･･･
<!-- lit: TODO -->
**Rahna:** {pause 16}はやく行って！
･･･おねがいだから･･･
<!-- lit: TODO -->
{wait_press}
**Lewyn:** {scroll_all}
はい･･･では､母上もどうかお元気で
<!-- lit: TODO -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Rahna:** {pause 64}ああ･･････レヴィン･･･
<!-- lit: TODO -->
{wait_press}

## Villages and Civilians
<!-- setting: EXT. SILESSE — MAP -->

### Rescue A and B: Rescued Civilians
<!-- trigger: Rescue: civilian 0, 1 or 2 (A); civilian 3, 4 or 5 (B) -->

#### `CivilianRescuedA`

@right CivilianYoungMan
<!-- direction: A civilian young man on the right. -->
<!-- speaker: Young Man -->
{font_0}おお､たすかったのか
ありがとう
<!-- lit: TODO -->
{wait_press}

#### `CivilianRescuedB`

@right CivilianYoungWoman
<!-- direction: A civilian young woman on the right. -->
<!-- speaker: Young Woman -->
{font_0}ああっ､助けて下さるのですね
ありがとうございます
<!-- lit: TODO -->
{wait_press}

### Village (Wallblade): Silvia's Dance
<!-- trigger: Visit: Wallblade village, by Silvia -->

#### `VillageWallbladeSilvia1`

@left Civilian2
@right Silvia
<!-- direction: A villager on the left, Silvia on the right. -->
<!-- speaker: Villager -->
**Civilian2:** {font_0}おお！　シグルド様の軍が
助けに来て下さったぞ！
ん？　あんたダンサ⅛ーかい？‖

よかったら､
わしらの為に踊っては下さらんか､
‖

こんなご時世じゃ
毎日楽しい事もなくってな
<!-- lit: TODO -->
**Silvia:** {pause 16}{font_0}うん､いいよ！
わたしなんかの踊りで元気が出るなら
いくらでも踊ってあげる！‖‖

･･･じゃあ､いくよ！！
<!-- lit: TODO -->
{wait_press}

#### `VillageWallbladeSilvia2`

@right Silvia
**Silvia:** {font_0}それっ！
<!-- lit: TODO -->
{pause 100}\

#### `VillageWallbladeSilvia3`

@right Silvia
**Silvia:** {font_0}はいっ！
<!-- lit: TODO -->
{pause 100}\

#### `VillageWallbladeSilvia4`

@right Silvia
**Silvia:** {font_0}やっ！
<!-- lit: TODO -->
{pause 100}\

#### `VillageWallbladeSilvia5`

@left Civilian2
@right Silvia
<!-- direction: A villager on the left, Silvia on the right. -->
**Silvia:** {font_0}ふぅ～､どう？
少しは楽しんでもらえた？
<!-- lit: TODO -->
‖

<!-- speaker: Villager -->
**Civilian2:** {font_0}おぉ！　何てすばらしい踊りだ！
なんかこう､もう一回がんばろう！
って気がしてきたゾ！‖

ありがとう､お礼と言ってはなんだが
この魔法の剣をさしあげよう
きっとあんたを守ってくれるはずだ{wait_press}
<!-- lit: TODO -->

### The Elders of the Villages
<!-- trigger: Visit: village 2-7, or Wallblade by anyone other than Silvia; village 1 (line changes if bridge lowered) -->

#### `Village7`

@right CivilianOldMan
<!-- direction: An old man on the right. -->
<!-- speaker: Old Man -->
魔法にも武器と同じく優劣がある
炎は風に強く､風は雷に強く､
雷は炎に強い‖

ただ⅛し光と闇は､
そのすべてに対して有利なのじゃ
よくかんがえて戦いなされ{wait_press}
<!-- lit: TODO -->

#### `Village4`

@right CivilianOldMan
<!-- speaker: Old Man -->
神の力を完全に受け継ぐのは
直系の子孫だけ
‖

だから聖遺物とよばれる
神のアイテムを使えるのは
直系の子孫だけなのじゃ‖

しか⅛し､もし同族同士の血が交われば
血がこくなって神の力を得ることもある
‖

だがのぉ､それはいまわしきこととして
きんじられておるのじゃ･･･
<!-- lit: TODO -->
{wait_press}

#### `Village5`

@right CivilianOldMan
<!-- speaker: Old Man -->
神の血はいろいろな力をもっておる
‖

レベルの高いアイテムが
使えるようになるし､
戦士としての能力アップも早くなる‖

むろん､限られた者にしか
その血は受け継がれておらぬがのぉ
<!-- lit: TODO -->
{wait_press}

#### `Village3`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}シレジア王家の力は風､
風神フォルセティから与えられたもの
‖

ヴェルトマー公爵家の力は炎､
火神ファラから与えられたもの
‖

フリージ公爵家の力は雷､
雷神トールから与えられたものなのじゃ
<!-- lit: TODO -->
{wait_press}

#### `Village2`

@right CivilianOldMan
<!-- speaker: Old Man -->
暗黒神⅛ロプトウスの力は闇､
これに対抗できるのは
聖神ナーガの聖なる力だけ‖

そして､そのナーガの力を受け継ぐのは
グランベルのヘイム王家だけなのじゃ
<!-- lit: TODO -->
{wait_press}

#### `VillageWallbladeAnyone`

@right CivilianOldMan
<!-- speaker: Old Man -->
聖戦士の直系たるものは､
幼児期になると体のどこかに
聖なるしるしが現れるという‖

クルト王子の姫様も､
額のしるしによって
‖

聖者ヘイムの直系であることが
認められたということじゃ
<!-- lit: TODO -->
{wait_press}

#### `Village6`

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}クルト王子の姫様に子供ができれば
その子がグランベル王家の世継ぎじゃ
‖

姫様の夫となるアルヴィス卿の力は
ますます大きくなるじゃろうな
<!-- lit: TODO -->
{wait_press}

#### `Village1Default`

@right Civilian2
<!-- direction: A villager on the right. -->
<!-- speaker: Villager -->
{font_0}トーヴェの河にかかっている橋は
ご領主のマイオス様が
管理するはね橋でね‖

もし上げられてしまったら
カギがないと通れないんだ
‖

でも､盗賊みたいに器用な人なら
カギを開けられるかもしれないね
<!-- lit: TODO -->
{wait_press}

#### `Village1BridgeLowered`

{set_text dialogueChapter04Village1Default}{scroll}

<!-- speaker: Villager -->
{font_0}･･･なんだ､
もう橋がかかってるじゃないか
どうして分かったんだ？{wait_press}
<!-- lit: TODO -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. SILESSE — BATTLE -->

### Battle Lewyn: Against His Uncles
<!-- trigger: Combat: Lewyn vs Myos; Lewyn vs Decair -->

#### `LewynMyosBattleQuote`

@left Myos
@right Lewyn
<!-- direction: Myos on the left, Lewyn on the right. -->
**Myos:** {font_0}けっ､誰かと思ったら
ラーナのバカ息子か
貴様､帰ってきたのだな\
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}おじ上には悪いが､死んでもらう
これもシレジアを守るためだ
<!-- lit: TODO -->
{wait_press}

#### `LewynDecairBattleQuote`

@left Decair
@right Lewyn
<!-- direction: Decair on the left, Lewyn on the right. -->
**Decair:** {font_0}くっ･･･レヴィン･･･きさま･･･
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}ダッカー！　よくもマーニャを！！
貴様だけは､ただでは殺さん！
<!-- lit: TODO -->
{wait_press}
**Decair:** {scroll_all}
何を生意気な！　死ねっ､レヴィン！
<!-- lit: TODO -->
{wait_press}

### Battle Erinys: The Pegasus Knights
<!-- trigger: Combat: Erinys vs Dithorba; Erinys vs Pamela; Lewyn vs Pamela -->

#### `ErinysDithorbaBattleQuote`

@left Dithorba
@right Erinys
<!-- direction: Dithorba on the left, Erinys on the right. -->
**Dithorba:** {font_0}ふふふ､フュリーか
これはいいところで会った
‖

その首､私がもらうよ
マイオス公への手みやげにさせてもらう
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}そうはいかないわ､ディートバ
わたしはもう昔のフュリーじゃない
あなたにも負けないから！{wait_press}
<!-- lit: TODO -->
**Dithorba:** {scroll_all}
{font_0}ふっ､
泣きむしフュリーが大きなことを！
笑わせるんじゃないわよ！！{wait_press}
<!-- lit: TODO -->

#### `ErinysPamelaBattleQuote`

@left Pamela
@right Erinys
<!-- direction: Pamela on the left, Erinys on the right. -->
**Pamela:** {font_0}あら､おまえはフュリーだね
帰っていたのかい
<!-- lit: TODO -->
**Erinys:** {pause 16}{font_0}パメラ！！
よくもお姉さまを･･･許さないわ！
<!-- lit: TODO -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふんっ､
ヒヨッコが生意気言うんじゃないよ！
‖

おまえもマーニャのもとへ送ってやるよ
覚悟するんだね！！
<!-- lit: TODO -->
{wait_press}

#### `LewynPamelaBattleQuote`

@left Pamela
@right Lewyn
<!-- direction: Pamela on the left, Lewyn on the right. -->
**Pamela:** {font_0}これはレヴィン王子
お久しぶりです
‖

マーニャは
私が片付けて差し上げましたよ
ほほほ･･･\
<!-- lit: TODO -->
**Lewyn:** {pause 16}{font_0}くっ､パメラ！！
きさまというヤツは･･･
<!-- lit: TODO -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふっ､これもすべて､
レヴィン様がお悪いのです･･･
<!-- lit: TODO -->
{wait_press}

### Battle Quotes: The Rest
<!-- trigger: Combat: anyone vs Kabeiri (range 1-2), Dithorba, Myos, Pamela, Donovan, Decair or Lamia; Zaxon's army vs Manya; Silesse's army vs Andre -->

#### `KabeiriBattleQuote`

@right Kabeiri
<!-- direction: Kabeiri on the right. -->
{font_0}うむむ･･･こんなはずでは･･･
<!-- lit: TODO -->
{wait_press}

#### `DithorbaBattleQuote`

@right Dithorba1
<!-- direction: Dithorba on the right. -->
我はシレジア
四天馬騎士の一人
ディートバなり‖

かわいそうだが死んでもらう！
<!-- lit: TODO -->
{wait_press}

#### `MyosBattleQuote`

@right DialogueMyos
<!-- direction: Myos on the right. -->
反逆者どもめ！
その首､グランベルに
差し出してくれるわ！{wait_press}
<!-- lit: TODO -->

#### `ZaxonManyaBattleQuote`

@right Manya1
<!-- direction: Mahnya on the right. -->
{font_0}ごめんね､あなたたちに
罪はないのだけれど･･･
<!-- lit: TODO -->
{wait_press}

#### `PamelaBattleQuote`

@right Pamela1
<!-- direction: Pamela on the right. -->
{font_0}ふっ､ザコども､死ね！
<!-- lit: TODO -->
{wait_press}

#### `SilesseAndreBattleQuote`

@right Andre
<!-- direction: Andre on the right. -->
{font_0}ぐはっはっは､
おもしろいように落ちる
‖

まるでトンボとりでも
してるようだな
<!-- lit: TODO -->
{wait_press}

#### `DonovanBattleQuote`

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}げへへ･･･しねや！
<!-- lit: TODO -->
{wait_press}

#### `DecairBattleQuote`

@right DialogueDecair
<!-- direction: Decair on the right. -->
{font_0}シレジアの王座は､
私にこそふさわしいのだ！
貴様らに邪魔はさせぬわ！{wait_press}
<!-- lit: TODO -->

#### `LamiaBattleQuote`

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ふふふ･･･
あんたら､バカだねぇ
<!-- lit: TODO -->
{wait_press}

## Deaths
<!-- trigger: Defeated: Manya, Kabeiri, Decair, Dithorba, Donovan, Lamia, Myos or Pamela -->
<!-- setting: EXT. SILESSE — MAP -->

<!-- direction: Mahnya on the right. -->
<!-- speaker: Manya -->

### Death Manya
<!-- trigger: Defeated: Manya -->

#### `DeathQuote/Gen1EnemyNPC/Manya`

@right Manya1
{font_0}ああ､フュリー･･･
･････レヴィンさま･･･
{pause 200}\
<!-- lit: TODO -->

### Death Kabeiri
<!-- trigger: Defeated: Kabeiri -->

#### `DeathQuote/Gen1EnemyNPC/Kabeiri`

@right Kabeiri
{font_0}ディートバ､
あとは頼ん⅛だぞ･･･
{pause 200}\
<!-- lit: TODO -->

<!-- speaker: Decair -->

### Death Decair
<!-- trigger: Defeated: Decair -->

#### `DeathQuote/Gen1EnemyNPC/Decair`

@right DialogueDecair
{font_0}うう･･･我が野望も､
これまでか･･･
{pause 200}\
<!-- lit: TODO -->

<!-- speaker: Dithorba -->

### Death Dithorba
<!-- trigger: Defeated: Dithorba -->

#### `DeathQuote/Gen1EnemyNPC/Dithorba`

@right Dithorba1
{font_0}くっ･･･私としたことが･･･
{pause 200}\
<!-- lit: TODO -->

<!-- speaker: Donovan -->

### Death Donovan
<!-- trigger: Defeated: Donovan -->

#### `DeathQuote/Gen1EnemyNPC/Donovan`

@right PortraitDialogueDonovan
{font_0}げっ･･･てめえら､
強すぎるぜ･･･
{pause 200}\
<!-- lit: TODO -->

<!-- speaker: Lamia -->

### Death Lamia
<!-- trigger: Defeated: Lamia -->

#### `DeathQuote/Gen1EnemyNPC/Lamia`

@right Lamia
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: TODO -->

<!-- direction: Myos on the right. -->
<!-- speaker: Myos -->

### Death Myos
<!-- trigger: Defeated: Myos -->

#### `DeathQuote/Gen1EnemyNPC/Myos`

@right DialogueMyos
{font_0}くっ･･･そんなバカな･･･
{pause 200}\
<!-- lit: TODO -->

<!-- direction: Pamela on the right. -->
<!-- speaker: Pamela -->

### Death Pamela
<!-- trigger: Defeated: Pamela -->

#### `DeathQuote/Gen1EnemyNPC/Pamela`

@right Pamela1
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: TODO -->

## Unused
<!-- trigger: Not played -->

#### `WorldMapUnused`
