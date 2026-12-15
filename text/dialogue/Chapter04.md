# Chapter 4

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans east toward Silesse. -->
<!-- direction: Sigurd's portrait fades in as the first box ends; a marker travels from Orgahil to Sailane. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

思いもよらぬ出来事で､愛する祖国から
反逆者の汚名をきせられたシグルドは､{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [36, 6]}‖

失意の中､
{wmm [68, 76], WMM_Slot6, WMM_OrgahilToSailane}北辺の独立国シレジアへと落ちのびた｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Branded a traitor by the homeland he loved, through an event he never imagined, Sigurd, in despair, fled to Silesse, an independent country in the northern reaches. -->

<!-- direction: The camera pans east to Silesse. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: **Silesse lights up** as the first box ends. -->
風の聖戦士セティによって建国された
シレジア王国は､{wm_highlight WMH_Silesse}‖

勇猛なる天馬騎士団と風の魔道士たちに
守られ､建国以来　百年間､‖

他国に侵略される事もなく､
完全な中立を保ってきた｡‖
<!-- lit: The Kingdom of Silesse, founded by the wind crusader Ced, had kept to a complete neutrality for the hundred years since its founding, protected by its brave Pegasus Knights and its wind mages, never invaded by another country. -->

<!-- direction: The highlight clears; the castles of Silesse are marked. -->
{wm_clear_highlight}{font_0}しか⅛し､数年前に国王が亡くなると
{wmm [157, 99], WMM_Slot6, WMM_SilesseCastles}跡目をめぐって王族内で対立がおこり､‖

平和だったこの国にも
にわかに戦乱のきざしがみえてきた｡{clear_wmm WMM_Slot6}‖
<!-- lit: But when the king died a few years ago, a conflict broke out within the royal family over the succession, and signs of war began to appear even in this peaceful country. -->

<!-- direction: Silesse Castle is marked and Lewyn's portrait fades in; Decair's fades in as he is named; Zaxon Castle is marked, then Tofa Castle with Myos's portrait. -->
{wmm [92, 148], WMM_Slot6, WMM_Silesse}先王には王妃ラーナとの間に
{wm_load_portrait WM_PortraitSlot1, PortraitLewyn}{wm_fade_in_portrait WM_PortraitSlot1, [40, 96]}{font_0}レヴィンという王子がいたが､{clear_wmm WMM_Slot6}‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueDecair}{wm_fade_in_portrait WM_PortraitSlot2, [192, 80]}野心あふれる王弟ダッカー公は､
レヴィンの王位継承を不服として‖

{wmm [164, 116], WMM_Slot6, WMM_ZaxonCh04}{font_0}ザクソン城にたてこもり､
また､これに呼応するかのように{clear_wmm WMM_Slot6}‖

{wmm [172, 11], WMM_Slot6, WMM_Tofa}{pause 2}{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMyos}{wm_fade_in_portrait WM_PortraitSlot3, [136, 8]}末弟のマイオス公爵も
トーヴェの城に兵を集めだした｡{clear_wmm WMM_Slot6}‖
<!-- lit: The late king had a prince, Lewyn, by Queen Rahna, but the king's younger brother Duke Decair, full of ambition, objecting to Lewyn's succession to the throne, shut himself up in Zaxon Castle, and, as if answering him, the youngest brother, Duke Myos, began to gather soldiers at Tofa Castle. -->

<!-- direction: Lewyn's portrait fades out. -->
{font_0}このような状況の中で､レヴィン王子は
やむなく国を出たのだったが､{wm_fade_out_portrait WM_PortraitSlot1}‖

王族達の野望は留まるところをしらず､
シレジアの美しい大地は､‖

今まさに､戦乱の炎によって
焼き尽くされようとしていた｡{pause 32}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}‖
<!-- lit: In these circumstances Prince Lewyn had no choice but to leave the country, but the royal family's ambitions knew no limit, and Silesse's beautiful land was now about to be burnt away by the flames of war. -->

## The Opening: Sailane
<!-- act: Tofa -->
<!-- trigger: Chapter start -->
<!-- setting: INT. SAILANE CASTLE — THRONE ROOM -->

### If Lewyn Is Dead: Rahna Visits Sigurd
<!-- trigger: Chapter start; if Lewyn is dead -->

#### `OpeningLewynDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､ラーナ様が
おいでくださいました
<!-- lit: Lord Sigurd, Lady Rahna has come to see you. -->
**Sigurd:** {pause 16}ラーナ様が？
<!-- lit: Lady Rahna? -->
{wait_press}{left}{scroll_all}

@swap left Rahna
<!-- direction: Rahna's portrait replaces Oifey's on the left. -->
シグルド様､
セイレーン城の暮らしはいかがですか
もう､おなれになったか⅛しら\
<!-- lit: Lord Sigurd, how is life at Sailane Castle? Have you grown used to it yet, I wonder? -->
**Sigurd:** {pause 16}はい､ありがとうございます
ラーナ様のご厚意には
本当に感謝しております{wait_press}
<!-- lit: Yes, thank you. I am truly grateful for Lady Rahna's kindness. -->
**Rahna:** {scroll_all}
こんな小さな城では
なにかとご不自由でしょうが
もう少しだけ辛抱して下さいね‖

あなたが無実であることを
手紙にしたためて
何度も送っているのですが‖

アズムール王からは
いまだに返事がないのです
<!-- lit: A castle this small must be inconvenient in many ways, but please bear it a little longer. I have written letters over and over to say that you are innocent, but there has still been no reply from King Azmur. -->
**Sigurd:** {pause 16}それは･･･たぶん宰相のレプトールが
握りつぶしているのでしょう
わが父を陥れたのも､おそらくは･･･{wait_press}
<!-- lit: That is... probably Chancellor Reptor sitting on them. And it was probably he who brought down my father, too... -->
**Rahna:** {scroll_all}
シグルド様
･･･おきもちはわか⅛りますが
あせってはなりません‖

それに､人をうらんではだめです
憎しみからは何も生まれないわ
私がきっとなんとか⅛します‖

もう少しだけお待ちになって
<!-- lit: Lord Sigurd... I understand how you feel, but you must not be hasty. And you must not resent people. Nothing is born of hatred. I will surely do something. Please wait a little longer. -->
**Sigurd:** {pause 16}ありがとうございます
本当にラーナ様には
なんとお礼を申し上げればよいか･･･{wait_press}
<!-- lit: Thank you. How can I possibly thank Lady Rahna enough... -->
**Rahna:** {scroll_all}
そんな事は気になさらないで
あ､それとね､シグルド様
‖

グランベルでは
めでたい事があったそうですよ
<!-- lit: Please don't think of it. Oh, and Lord Sigurd, there has been happy news in Grannvale. -->
**Sigurd:** {pause 16}めでたい事？
<!-- lit: Happy news? -->
{wait_press}
**Rahna:** {scroll_all}
ええ､なくなられたクルト王子に
姫様がいらしたそうなの
その方が発見されて国中が大さわぎです\
<!-- lit: Yes, they say the late Prince Kurth had a princess, and she has been found, and the whole country is in an uproar. -->
**Sigurd:** {pause 16}え！？　･･･それは本当ですか！
<!-- lit: What!? ...Is that true! -->
{wait_press}
**Rahna:** {scroll_all}
アズムール国王がお会いされて､
一目見るなりわかったとのこと
‖

むろんナーガのしるしもあり､
バーハラ王家の直系であることは
まちがいないそうです\
<!-- lit: King Azmur met her, and I hear he knew her at one glance. Of course she bears Naga's mark too, and there is no doubt that she is a direct descendant of the royal house of Belhalla. -->
**Sigurd:** {pause 16}そうか･･･それはよかった
これで王家の血が絶えることは
ないのですね{wait_press}
<!-- lit: I see... That is good. Then the royal blood will not die out. -->
**Rahna:** {scroll_all}
それにね､その姫様は
アルヴィス卿と恋仲だそうよ
‖

国王も認められて
近々盛大な挙式をなされるとか
<!-- lit: And what's more, they say the princess is in love with Lord Arvis, the king has approved it, and a grand wedding will be held soon. -->
**Sigurd:** {pause 16}アルヴィス卿と？
<!-- lit: With Lord Arvis? -->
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
<!-- lit: By the account of those who saw her, she is a very beautiful princess, and they say she and Lord Arvis make a fine pair, and that the two of them looked happy. Hee hee, young people are lucky. Lord Sigurd, you too... oh... I'm sorry... ...your wife... -->
**Sigurd:** {pause 16}妻は･･･ディアドラは消えたままです･･･
‖‖

あれか⅛らもう一年あまり､
セリスもすっか⅛り大きくなったというのに
まだ見つけることができません‖
<!-- lit: My wife... Deirdre is still missing... It has been over a year since then, and even Seliph has grown so much, and I still cannot find her. -->

**Rahna:** シグルド様､気を落とさないで､
きっと見つか⅛ります､だから･･･
<!-- lit: Lord Sigurd, don't lose heart. She will surely be found, so... -->
**Sigurd:** {pause 16}はい､私も信じています
ディアドラとはきっと再会できる
そんな気がしてならないのです‖‖
<!-- lit: Yes, I believe so too. I cannot help feeling that I will surely meet Deirdre again. -->

@swap right Manya1
<!-- direction: Mahnya's portrait replaces Sigurd's on the right. -->
ラーナ様､もうすぐ夜になります
そろそろ､お帰りにならないと
<!-- lit: Lady Rahna, it will be night soon. We should be leaving about now. -->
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
<!-- lit: Oh, you're right, it's already so late. Lord Sigurd, one last word: please be careful of Duke Myos of Tofa Castle. He has wanted this castle for a long time. So there is no telling when he may attack. If it comes to battle we ought to support you, but... -->
**Sigurd:** {pause 16}シレジアは､ザクソンのダッカー公に
ねらわれています
守りをゆるめてはなりません‖‖

我らのために兵を出すなど､
それこそダッカー公のおもうつぼです
‖

私たちのことはどうか心配なさらずに
トーヴェ軍など､私の手勢だけで
けちらしてみせます‖
<!-- lit: Silesse is being targeted by Duke Decair of Zaxon. You must not relax your guard. Sending troops for us would be exactly what Duke Decair wants. Please don't worry about us; I will scatter the Tofa army with my own men alone. -->

**Rahna:** そうですね
あなたたちは歴戦の勇者でしたね
‖

ああ､すっか⅛り話し込んでしまいました
それではシグルド様､どうかお元気で
<!-- lit: Yes. You are veterans of many battles. Oh, I have gotten so caught up in talking. Well then, Lord Sigurd, please keep well. -->
**Sigurd:** {pause 16}ラーナ様こそ､どうかお気をつけて
<!-- lit: Lady Rahna, you too, please take care. -->
{wait_press}

### If Erinys Is Dead: Lewyn and Rahna
<!-- trigger: Chapter start; if Erinys is dead and Lewyn alive -->

#### `OpeningErinysDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter04OpeningLewynDead}{scroll_all}

{unload_portrait}{close_box}
@right Lewyn
<!-- direction: Lewyn's portrait on the right. -->
母上！　それはないですよ
‖

シグルド公子とは
さんざん長話をしておいて
実の息子を無視するのですか‖
<!-- lit: Mother! That's not fair. You had such a long talk with Prince Sigurd, and now you ignore your own son? -->

<!-- direction: Rahna's portrait on the left. -->
<!-- speaker: Rahna -->
{left}私の子供は二年前に､私を捨てて
どこか遠いところに行きました
私はあなたなど知りませんよ\
<!-- lit: My child left me two years ago, and went away to somewhere far off. I do not know you. -->
**Lewyn:** {pause 16}ははは､これはまいりましたね
母上はまだ怒っていらっしゃるのですか
<!-- lit: Ha ha, you have me there. Are you still angry, Mother? -->
{wait_press}{left}{scroll_all}

<!-- speaker: Rahna -->
当然です､私がどれほど心配したか
さみしい思いをしたか､
あなたは全然わかっていないわ‖

そんな冷たい息子など
いないと思った方がましです！
<!-- lit: Of course. You have no idea how worried I was, how lonely I felt. It would be better to think I have no such cold son at all! -->
**Lewyn:** {pause 16}まあ､その訳はいろいろとあるのですが
もういいでしょう
‖‖

今はこうして､
ちゃんと帰って来たのだから､
もういいかげんに許して下さいよ‖

これからは親孝行もします
なんだったら
肩でもおもみしましょうか？‖
<!-- lit: Well, there are various reasons for that, but that's enough. I have come back properly now, so please forgive me. I will be a good son from now on. If you like, shall I massage your shoulders? -->

<!-- speaker: Rahna -->
{left}まっ､私をとしより扱いして！
レヴィン､あなたには
いろいろと話しておきたい事があります‖

近い内にシレジアへおいでなさい
忘れてはなりませんよ！
<!-- lit: Oh, you treat me like an old woman! Lewyn, there are many things I want to tell you. Come to Silesse soon. Do not forget! -->
**Lewyn:** {pause 16}やれやれ､まいったな･･･
<!-- lit: Oh dear, I'm in for it... -->
{wait_press}

### If Lewyn and Erinys Live: Manya, Lewyn and Erinys
<!-- trigger: Chapter start; if Lewyn and Erinys are alive -->

#### `OpeningLewynErinysAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter04OpeningErinysDead}{left}{scroll_all}

@swap left Manya1
<!-- direction: Mahnya's portrait on the left. Lewyn's portrait on the right is the one left by the text inserted before this script. -->
{font_0}レヴィン様､
ラーナ様はああ言っておられますが､
本当はとても喜んでおられるのですよ‖

王子が無事に戻られてからは､
すっか⅛り明るくなられて
<!-- lit: Lord Lewyn, though Lady Rahna says things like that, she is really very pleased. Since the prince returned safely, she has been so much brighter. -->
<!-- speaker: Lewyn -->
{right}{pause 16}マーニャ､きみには感謝してる
母上をどうかよろしく頼むよ
<!-- lit: Mahnya, I'm grateful to you. Please look after Mother for me. -->
{wait_press}
**Manya1:** {scroll_all}
はい､シレジア天馬騎士団の長として
この命に代えても必ずお守りいたします
レヴィン様､どうかご安心ください\
<!-- lit: Yes. As the head of the Silesse Pegasus Knights, I will protect her without fail, even at the cost of my life. Lord Lewyn, please rest assured. -->

<!-- speaker: Lewyn -->
{right}{pause 16}ありがとう
あ､それと､フュリーは
この城に残ったままだけどいいのかい{wait_press}
<!-- lit: Thank you. Oh, and, Erinys is staying at this castle. Is that all right? -->
**Manya1:** {scroll_all}
妹は･･･レヴィン様さえよければ､
おそばにおいてやって下さい
あの子は･･･\
<!-- lit: My sister... if it is all right with you, Lord Lewyn, please keep her by your side. That girl... -->
@swap right Erinys
<!-- direction: Erinys's portrait replaces Lewyn's on the right. -->
お姉さま！
<!-- lit: Sister! -->
{wait_press}
**Manya1:** {scroll_all}
あ､フュリー､いたの？
<!-- lit: Oh, Erinys, were you there? -->
**Erinys:** {pause 16}レヴィン様によけいな事を言わないで
<!-- lit: Don't say unnecessary things to Lord Lewyn. -->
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
<!-- lit: Oh... sorry. You're right, that was unnecessary. Erinys, I am going back to Silesse with Lady Rahna, so protect Lord Lewyn properly. Do your best, all right? -->
**Erinys:** {pause 16}姉様ったら･･･
<!-- lit: Oh, Sister... -->
{wait_press}

### Departures
<!-- trigger: Chapter start; Quan and Ethlyn leave if neither fell earlier; Finn leaves if he did not fall -->

#### `OpeningQuanEthlynFinnLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Sigurd
<!-- direction: Quan on the left, Sigurd on the right. -->
**Quan:** {font_0}シグルド､
私はいったんレンスターへ戻る
‖

レンスターの軍を率いて
君を援護するつもりだ
再び会える日を楽しみにしているぞ‖
<!-- lit: Sigurd, I will go back to Leinster for now. I intend to lead Leinster's army to support you. I look forward to the day we meet again. -->

@swap left Ethlyn
<!-- direction: Ethlyn's portrait replaces Quan's on the left. -->
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で‖
<!-- lit: Brother, I am going back with Quan, but I will surely return. Until we meet again, please keep well. -->

@swap left Finn
<!-- direction: Finn's portrait replaces Ethlyn's on the left. -->
シグルド様､お世話になりました
私も､キュアン様のお供をいたします
‖

シグルド様の汚名がはれる日は､
きっとやって来るでしょう
どうか､気を強くお持ちください\
<!-- lit: Lord Sigurd, thank you for your care. I will accompany Lord Quan too. The day will surely come when Lord Sigurd's name is cleared. Please keep up your spirits. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is long. There is little I can do, but I pray for a safe journey. -->
{wait_press}

#### `OpeningQuanEthlynLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}シグルド､
私はいったんレンスターへ戻る
‖

レンスターの軍を率いて
君を援護するつもりだ
再び会える日を楽しみにしているぞ‖
<!-- lit: Sigurd, I will go back to Leinster for now. I intend to lead Leinster's army to support you. I look forward to the day we meet again. -->

@swap left Ethlyn
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で\
<!-- lit: Brother, I am going back with Quan, but I will surely return. Until we meet again, please keep well. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is long. There is little I can do, but I pray for a safe journey. -->
{wait_press}

#### `OpeningFinnLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: Lord Sigurd, thank you for your care. I will return to my homeland Leinster, and, together with Lord Quan, organize reinforcements. The day will surely come when Lord Sigurd's name is cleared. Please keep up your spirits. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is long. There is little I can do, but I pray for a safe journey. -->
{wait_press}

### Myos and Dithorba
<!-- trigger: Chapter start; after the departures -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMyos
@right Dithorba1
**Myos:** {font_0}ディートバ､準備はととのったか
<!-- lit: Dithorba, are the preparations complete? -->
**Dithorba1:** {pause 16}はい､クブリ司祭の風使いたちは
すでにセイレーン近くの森にひそみ､
マイオス様のご命令を待っております{wait_press}
<!-- lit: Yes. Bishop Kabeiri's wind users are already hidden in the forest near Sailane, waiting for Lord Myos's order. -->
**Myos:** {scroll_all}
そうか､よし､
クブリにセイレーン攻撃を命じよ！
‖

ディートバ､
おまえの天馬隊は･･･わかっておるな
<!-- lit: Good, then order Kabeiri to attack Sailane! And Dithorba, your Pegasus squadron... you know what to do. -->
**Dithorba1:** {pause 16}はっ､おおせの通り､
私の隊は､遊撃軍として
敵をかくらんいたします{wait_press}
<!-- lit: Yes, as you command. My squadron will act as a mobile force and throw the enemy into confusion. -->
**Myos:** {scroll_all}
よし､ならば行け！
‖

ふふふ･･･反逆者どもの首を
グランベルに差し出せば
たんまりと礼がもらえるぞ{wait_press}
<!-- lit: Good, then go! Hee hee... if we hand the rebels' heads to Grannvale, we shall get a handsome reward. -->

## Tofa
<!-- trigger: Tofa phase: Kabeiri's group charges, once; bridge raised when a player is before it; Dew at the bridge lowers it; Seize: Tofa -->
<!-- setting: INT. TOFA CASTLE -->

#### `KabeiriCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Kabeiri
<!-- direction: Kabeiri's portrait on the right. -->
{font_0}よし､準備はととのった
計画通り､セイレーンを攻略せよ
‖

われら風使いの恐ろしさを､
反逆者どもに見せてやれ！
<!-- lit: Good, the preparations are complete. As planned, take Sailane! Show the rebels how terrible we wind users are! -->
{wait_press}

#### `RaiseBridge`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueMyos
<!-- direction: Myos on the right, over the hallway backdrop. -->
{font_0}なにぃ､セイレーンの反逆者どもが
このトーヴェに迫ってきただと
おい､トーヴェ河のはね橋をあげてこい‖

ふふふ､
このカギがなければ橋は通れないからな
ヤツらのおどろく顔が見えるようだ{wait_press}
<!-- lit: What? The rebels at Sailane are closing in on Tofa? Hey, go raise the drawbridge over the Tofa River! Hee hee, they can't cross the bridge without this key. I can see the looks on their faces. -->

#### `LowerBridge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Dew
<!-- direction: Dew's portrait on the right. -->
{font_0}なんだい､こんなカギ
おいらがちょちょいのちょいと･･･{play_sfx2b $E0}{pause 30}{play_song $0A}{pause 90}ほらね
<!-- lit: Pff, a lock like this? I'll have it open in two shakes... There, see? -->
{play_song $14}{wait_press}

#### `TofaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､街の長老が
会いたいとおっしゃっています
<!-- lit: Lord Sigurd, the town's elder says he would like to see you. -->
**Sigurd:** {pause 16}{font_0}そうか､私もお会いしたいと思っていた
ここにお通ししてくれ
<!-- lit: Good, I wanted to meet him as well. Please show him in here. -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianOldMan
<!-- speaker: Elder -->
{font_0}シグルドどの､
マイオス公を滅ぼしていただき
感謝します‖

街の者もみな喜んでおります
<!-- lit: Lord Sigurd, thank you for destroying Duke Myos. All the people of the town are rejoicing. -->
**Sigurd:** {pause 16}{font_0}えっ？　なぜですか？
私は侵略者として憎まれていると
思っていました{wait_press}
<!-- lit: What? Why? I thought I was hated as an invader. -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
{font_0}マイオス公は領主などではありません
ただの圧政者です
‖

われらシレジアの民は
一人の例外もなく
ラーナ様をおしたいしております\
<!-- lit: Duke Myos was no lord, only a tyrant. We people of Silesse, without one exception, hold Lady Rahna dear. -->
**Sigurd:** {pause 16}{font_0}そうだったのですか･･･
では､長老
この街はあなたにお任せします‖‖

いずれラーナ様から
ご指示があるとは思いますが､
‖

それまでは
あなた達でこの街を守って下さい
<!-- lit: Is that so... Then, Elder, I entrust this town to you. Lady Rahna will probably give instructions in time, but until then, please protect this town yourselves. -->
‖

<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}わか⅛りました･･･
‖

シグルドどの､ラーナ様は
平和を愛するシレジアの宝です
どうかあなたのお力でお守り下さい\
<!-- lit: Understood... Lord Sigurd, Lady Rahna is the treasure of peace-loving Silesse. Please protect her with your strength. -->
**Sigurd:** {pause 16}{font_0}はい､心得ております
私の力のかぎり､
ラーナ王妃をお守りすると約束します！{wait_press}
<!-- lit: Yes, I understand. I promise to protect Queen Rahna with all my strength! -->

## Zaxon and the Silesse Front
<!-- act: Silesse -->
<!-- setting: ZAXON AND SILESSE — HALLWAY AND THRONE-ROOM BACKDROPS, AND THE MAP -->

### The Zaxon Plan
<!-- trigger: Turn 1, Zaxon phase (Andre preparing); Zaxon phase, if Tofa is seized (Pamela spawns); Zaxon phase, if Pamela has spawned (Andre spawns) -->

#### `DecairAndrePreparing`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Pamela1
<!-- direction: Decair on the left, Pamela on the right. -->
**Decair:** {font_0}なに？　トーヴェのマイオスが
ついに兵を動か⅛しただと！
‖

ふふふ･･･
これは面白くなってきた
そうであろう､パメラよ\
<!-- lit: What? Myos of Tofa has finally moved his troops?! Hee hee... this is getting interesting. Don't you think, Pamela? -->
**Pamela1:** {pause 16}はっ､シグルド公子の軍は
逃亡兵の集まりとはいえ､
あなどれぬ力をもっております‖‖

マイオス公が引きつけてくだされば
われらのシレジア攻略もたやすいかと
<!-- lit: Yes. Prince Sigurd's army, though it is a band of deserters, holds a strength not to be taken lightly. If Duke Myos draws them off, the taking of Silesse should be easy for us. -->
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
<!-- lit: Yes. We have already come to a secret agreement with Grannvale. Prince Andre's reinforcements will soon arrive too. Hee hee... Pamela, the day I become King of Silesse can't be far off. -->
**Pamela1:** {pause 16}おおせのとおり･･･
<!-- lit: As you say... -->
{wait_press}

#### `AndreSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueDecair
@right Andre
<!-- direction: Decair on the left, Andre on the right. -->
**Decair:** {font_0}おお､これはアンドレイ卿！
やっと来てくれましたか
‖

ほぉー､やはりみごとな･･･
さすがはユングヴィの弓騎士軍団ですな
<!-- lit: Ah, Lord Andre! You've come at last. Hmm, magnificent indeed... as expected of the Yngvi bow-knight corps. -->
**Andre:** {pause 16}ふふふ･･･わがユングヴィ家も
父は死に､姉は逆賊に荷担した
‖‖

いまやこの私がユングヴィの当主として
弓騎士団を率いている
‖

このバイゲリッターさえあれば
天馬騎士などおそるるにたりん
まあ､安心して見ておられよ{wait_press}
<!-- lit: Hee hee... in our Yngvi house too, father is dead and my sister has joined the rebels. I am now head of Yngvi and lead the bow-knight corps. With this Bairigitter, I need not fear Pegasus Knights. Well, rest easy and watch. -->

#### `PamelaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: So Tofa has fallen... Hmph, foolish brother, not knowing he was my disposable pawn. Pitiable fellow. Good, Pamela, now is the chance. Lead the Pegasus corps and sortie. Take Silesse Castle before Sigurd arrives as reinforcements! -->
**Pamela1:** {pause 16}はっ､おまかせを！
<!-- lit: Yes, leave it to me! -->
{wait_press}

### Talk Manya-Pamela
<!-- trigger: Any turn, Silesse phase, after Tofa is seized; Within 9 tiles: Pamela and Manya -->

#### `ManyaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Manya1
@right Rahna
<!-- direction: Mahnya on the left, Rahna on the right. -->
**Manya1:** {font_0}ラーナ様､
ザクソンからパメラ隊が出ました
この城に向かっております！\
<!-- lit: Lady Rahna, Pamela's corps has sortied from Zaxon! They are heading for this castle! -->
**Rahna:** {pause 16}え！？　それは本当ですか！
･･･ダッカー公が
ついに本性をあらわしたのですね{wait_press}
<!-- lit: What!? Is that true!? ...So Duke Decair has finally shown his true nature. -->
**Manya1:** {scroll_all}
ご安心ください､
パメラ隊は､わが隊がおさえます
<!-- lit: Please rest assured. My unit will hold Pamela's corps. -->
**Rahna:** {pause 16}マーニャ､大丈夫ですか
パメラは恐ろしい天馬騎士だと
きいていますが{wait_press}
<!-- lit: Mahnya, are you all right? I hear Pamela is a fearsome Pegasus Knight. -->
**Manya1:** {scroll_all}
はい､たしかに
あなどれぬ力をもっています
‖

しか⅛し､私とて
シレジア四天馬騎士の一人
決してぶざまな戦いはしません\
<!-- lit: Yes, indeed. She has a strength not to be taken lightly. But I too am one of the Four Pegasus Knights of Silesse, and I will not fight disgracefully. -->
**Rahna:** {pause 16}ごめんなさいね､マーニャ
あなたのきもちを知りながら･･･
私は･･･{wait_press}
<!-- lit: I'm sorry, Mahnya. Though I know how you feel... I... -->
**Manya1:** {scroll_all}
私はこういう生き方しか⅛できないのです
･････ラーナ様､
どうか気になさらないで下さい‖

では､行ってまいります
マーニャ隊､出撃せよ！
<!-- lit: I can only live this way. ...Lady Rahna, please don't let it trouble you. Then I'm off. Mahnya's unit, sortie! -->
{wait_press}

#### `ManyaPamelaCloseByTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Manya1
@right Pamela1
<!-- direction: Mahnya on the left, Pamela on the right. -->
**Manya1:** {font_0}パメラ､久しぶりね
あなたとは共に騎士として
修行をつんだ仲だけど､‖

まさか戦うことになるとは
思わなかったわ
<!-- lit: Pamela, it has been a long time. We trained together as knights, but I never thought we would fight. -->
**Pamela1:** {pause 16}マーニャか･･･
滅びるとわかっている王妃に
いつまでも忠誠を誓うおろかものめ‖‖

シレジア四天馬騎士のトップは
きさまをたおして､この私がいただく
悪く思うなよ‖
<!-- lit: Mahnya... You swear loyalty forever to a queen you know will fall, fool. The top of the Four Pegasus Knights of Silesse I will take by defeating you. Don't think ill of me. -->

**Manya1:** おろかなのは､あなたの方だわ
でも､これも運命なら仕方がありません
‖

わか⅛りました
共にシレジアの騎士として
恥ずか⅛しくない戦いをしましょう\
<!-- lit: It is you who are the fool. But if this too is fate, it cannot be helped. I understand. Let us both fight as Silesse's knights, a fight we need not be ashamed of. -->
**Pamela1:** {pause 16}ふっ､あいかわらず甘いやつ･･･
<!-- lit: Hmph, as soft as ever... -->
{wait_press}

### Death Manya
<!-- trigger: Defeated: Manya; then Zaxon phase (Andre), next player phase (Rahna; Lewyn and Erinys if alive) -->

#### `ManyaDeathAndreResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: Hmph, the Silesse Pegasus corps is nothing to speak of... Good, while we're at it my corps will take Silesse. Pamela, your corps will cross the mountains and take Tofa Castle in one go. -->
**Pamela1:** {pause 16}承知した！
<!-- lit: Understood! -->
{wait_press}

#### `ManyaDeathRahnaResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Rahna
<!-- direction: Rahna on the right over the throne-room backdrop. -->
{font_0}えっ､マーニャが戦死した！
ああ､なんということ･･･
マーニャ､ごめんね､許して･･･{wait_press}
<!-- lit: What, Mahnya has fallen in battle!? Ah, how terrible... Mahnya, I'm sorry, forgive me... -->

#### `ManyaDeathLewynResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Lewyn
{font_0}なに､マーニャが死んだ！？
･･･そ､そんなバカな！！
<!-- lit: What, Mahnya is dead!? ...Th-that's absurd!! -->
{wait_press}

#### `ManyaDeathErinysResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Erinys
{font_0}え？　お姉さまが･･･
うそっ､そんなこと信じられない！
‖

あのお姉さまが戦死だなんて
まさかそんなことが･･･
<!-- lit: What? Sister...? No, I can't believe it! My sister, dead in battle, it can't be! -->
{wait_press}

### Andre Leaves
<!-- trigger: Zaxon's army seizes Silesse -->

#### `AndreLeave`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Andre
<!-- direction: Andre's portrait on the right. -->
{font_0}シレジアが落ちたか､
これで我々の役目も終わりだ
グランベルへ帰国するぞ！{wait_press}
<!-- lit: So Silesse has fallen. Then our task is done as well. We return to Grannvale! -->

### Donovan and Lamia
<!-- trigger: Player phase after Zaxon seizes Silesse (Zaxon spawns); then Zaxon phase when Donovan's group acts -->

#### `DonovanSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}なに､セイレーンの軍隊が
この城に向かっているだと？
くそぉ､反逆者どもめ！！‖

てめえら､グズグズしてねえで
城の守りにつけ
ヤツらを近づけるんじゃねえぞ！{wait_press}
<!-- lit: What, the Sailane army is heading for this castle? Damn, those rebels!! You lot, don't dawdle, get to the castle's defence! Don't let those fellows get close! -->

#### `ZaxonSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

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
<!-- lit: Heh heh heh... so Silesse Castle has finally fallen into my hands. Good, send wind users south of the Silesse River and secure the defence. And Donovan, you lead the axe fighters and occupy Silesse. But don't kill Queen Rahna. That woman is a valuable hostage. -->
**Donovan:** {pause 16}へい､おまかせを
<!-- lit: Yes, leave it to me. -->
{wait_press}

#### `ZaxonSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Rahna
@right CivilianYoungWoman
<!-- direction: Rahna on the left, a young woman civilian on the right. -->
**Rahna:** {font_0}は､はやく､あなたたちは逃げるのです！
<!-- lit: Q-quickly, all of you, flee! -->
**CivilianYoungWoman:** {pause 16}でも､ラーナ様は･･･
<!-- lit: But, Lady Rahna... -->
{wait_press}
**Rahna:** {scroll_all}
私のことはいいの！　さ､早く！！
<!-- lit: Never mind me! Now, quickly!! -->
@swap right CivilianYoungMan
みんな！
ラーナ様のおっしゃるとおりにしよう
さあ､逃げるんだ！{wait_press}
<!-- lit: Everyone! Let's do as Lady Rahna says! Now, let's flee! -->

#### `ZaxonSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}なに､シレジアの市民どもが
逃げ出したと！
‖

くそっ､ヤツらめ､ふざけやがって
てめえら､かまわねぇから
皆殺しにしてこい‖

一人も逃がすんじゃねぇぞ
<!-- lit: What, the Silesse citizens have run away!? Damn, those fellows, making fools of me! You lot, never mind, go kill them all! Don't let a single one get away! -->
‖

@left Rahna
<!-- direction: Rahna on the left. -->
待って下さい！
あの人たちはただの市民です
‖

私はどうなってもかまいませんが､
彼らだけは助けて下さい
<!-- lit: Wait! Those people are only citizens. I don't care what becomes of me, but please spare them. -->
**Donovan:** {pause 16}そうはいかねぇよ
ダッカー様にさからえばどうなるか
たっぷりと教えてやるぜ{wait_press}
<!-- lit: Can't do that. I'll teach you thoroughly what happens when you defy Lord Decair. -->
**Rahna:** {scroll_all}
ああ･･･
<!-- lit: Ah... -->
{wait_press}

#### `ZaxonSpawn4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Lamia
<!-- direction: Decair on the left, Lamia on the right. -->
**Decair:** {font_0}フフフ･･･
ドノバンめ､なかなかやりおるわ
<!-- lit: Heh heh heh... that Donovan, he's rather good at it. -->
**Lamia:** {pause 16}どうしようもない悪党だねぇ
あんたらのやり方をみてると
ヘドがでるよ{wait_press}
<!-- lit: What hopeless scoundrels. Watching how you lot work makes me sick. -->
**Decair:** {scroll_all}
そういう貴様らも金のためには
相手かまわず殺しまくる
殺人者の集団だろうが‖

地獄のレイミアとはよく言ったものよ
<!-- lit: And you lot, who kill anyone for money, are a band of murderers, aren't you? "Lamia of Hell" is a fitting name indeed. -->
**Lamia:** {pause 16}ほほほ､これはほめ言葉をありがとよ
ところで今度の仕事はなんだい？
<!-- lit: Ha ha, thanks for the compliment. By the way, what's the job this time? -->
{wait_press}
**Decair:** {scroll_all}
とりあえず､この城を守ってくれ
シグルドの手勢が
攻めてくるかもしれんのでな\
<!-- lit: For now, guard this castle. Sigurd's men may attack. -->
**Lamia:** {pause 16}なんだい､そんなことか
あーあ､つまらないねぇ
‖‖

おい､みんな､こんどの仕事は
敗残兵がりだとよ
城のまわりで好きにたむろしてな！{wait_press}
<!-- lit: What, is that all? Ah, how dull. Hey, everyone, this job is hunting down defeated soldiers! Loiter around the castle as you please! -->

### Decair's Reaction and the Charges
<!-- trigger: Any turn, Zaxon phase, after Silesse is seized and Decair lives; Lamia then charges if alive -->

#### `DecairResponsePamelaDeadLamiaDead`
<!-- box: DIALOGUE (224px, 3 rows) -->
<!-- direction: Variant: Pamela and Lamia dead -->

@right DialogueDecair
<!-- direction: Decair on the right. -->
{font_0}なにい､シレジアが
セイレーンの反逆者どもに
取り返されただとぉ？‖

ドノバンめ､いったい
何をしておったのだ
<!-- lit: What! Silesse has been retaken by the rebels of Sailane?! That Donovan, what on earth was he doing? -->
{wait_press}

#### `DecairResponsePamelaAliveLamiaAlive`
<!-- box: DIALOGUE (224px, 3 rows) -->
<!-- direction: Variant: Pamela and Lamia alive -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaAliveLamiaDead`
<!-- box: DIALOGUE (224px, 3 rows) -->
<!-- direction: Variant: Pamela alive, Lamia dead -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaDeadLamiaAlive`
<!-- box: DIALOGUE (224px, 3 rows) -->
<!-- direction: Variant: Pamela dead, Lamia alive -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}

#### `Piece_LamiaChargeOrder`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Decair -->
{font_0}くそっ､やむをえん
レイミアに出撃を命じよ
ヤツらをこの城に近づけてはならんぞ！{wait_press}
<!-- lit: Damn, it can't be helped! Order Lamia to sortie! Don't let them near this castle! -->

#### `Piece_PamelaChargeOrder`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Decair -->
{font_0}パメラ隊にも
シグルド軍を追撃せよと伝えよ
こうなれば総力戦しかあるまい！{wait_press}
<!-- lit: Tell the Pamela corps too to pursue Sigurd's army! It can only be all-out war now! -->

#### `LamiaCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ダッカーめ､なにをあわてている
みんな､いくよ
腹ごなしにちょうどいいやね{wait_press}
<!-- lit: Decair, what are you flapping about? Everyone, let's go. It'll be just right to work off a meal. -->

## Silesse Castle
<!-- trigger: Seize: Silesse -->
<!-- setting: INT. SILESSE CASTLE — THRONE ROOM -->
<!-- direction: Sigurd on the left, Rahna on the right. -->

### Seize Silesse: If Decair Lives
<!-- trigger: Seize: Silesse; if Decair is alive -->

#### `SilesseSeizedDecairAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}ラーナ様､ご無事でしたか！
援軍がおくれて､申し訳ありません
<!-- lit: Lady Rahna, you are safe! I'm sorry our reinforcements were late. -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: No, Lord Sigurd, thank you for coming. Because I am so unreliable, many have been made to die, and I cannot stop regretting it. Mahnya, especially, is painful to me... -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちます
‖

私としても､ダッカー公だけは
許す気になれません
‖

どうか､ザクソンへの進撃を
お許し下さい
<!-- lit: Lady Rahna, please don't lose heart. I will avenge Lady Mahnya. I, too, cannot bring myself to forgive Duke Decair. Please allow me to march on Zaxon. -->
**Rahna:** {pause 16}ダッカー公は､なんの罪もない市民達を
あんなひどい目にあわせました
彼はただの殺人者です‖‖

罰を受けるのは当然だと思います
<!-- lit: Duke Decair subjected innocent townspeople to terrible things. He is nothing but a murderer. I think it only right that he be punished. -->
‖

**Sigurd:** わか⅛りました
では今からザクソン攻略にむかいます
どうか心安らかにお待ち下さい\
<!-- lit: Understood. I will go to take Zaxon now. Please wait calmly. -->
**Rahna:** {pause 16}シグルド様こそ､無理をなさらずに
ザクソン攻略が無事におわったら
そのときまた､お会いしましょうね{wait_press}
<!-- lit: Lord Sigurd, don't overdo it either. When the taking of Zaxon is over safely, let us meet again then. -->

### Seize Silesse: If Decair Is Dead
<!-- trigger: Seize: Silesse; if Decair is dead -->

#### `SilesseSeizedDecairDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}ラーナ様､ご無事でしたか！
援軍がおくれて､申し訳ありません
<!-- lit: Lady Rahna, you are safe! I'm sorry our reinforcements were late. -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: No, Lord Sigurd, thank you for coming. Because I am so unreliable, many have been made to die, and I cannot stop regretting it. Mahnya, especially, is painful to me... -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちました
‖

お許しも得ずに勝手に兵を進めたことは
おわびいたします
<!-- lit: Lady Rahna, please don't lose heart. I have avenged Lady Mahnya. I beg your pardon for advancing my troops on my own, without your leave. -->
**Rahna:** {pause 16}そんなことはいいのです
シグルド様には
本当に感謝してるのですよ‖‖

ザクソン城には､
私も後からまいります
その時また､お会いしましょうね{wait_press}
<!-- lit: Don't mention it. I am truly grateful to you, Lord Sigurd. I will come to Zaxon Castle later myself. Let us meet again then. -->

## Zaxon Taken: the Ending
<!-- act: Zaxon -->
<!-- trigger: Seize: Zaxon Castle -->
<!-- setting: INT. ZAXON CASTLE — THRONE ROOM -->
<!-- direction: Oifey on the left, Sigurd on the right. -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､ラーナ様がおいでです
<!-- lit: Lord Sigurd, Lady Rahna is here. -->
‖

@swap left Rahna
<!-- direction: Oifey's portrait unloads and Rahna's replaces it on the left. -->
シグルド様､激しい戦いでしたね
おケガはありませんか
<!-- lit: Lord Sigurd, that was a fierce battle. Are you hurt? -->
**Sigurd:** {pause 16}はい､なんとか無事に
<!-- lit: Yes, I am more or less unharmed. -->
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
<!-- lit: Lord Sigurd, if possible, could you stay on in Zaxon Castle as you are? Duke Lombard of Grannvale has taken Lübeck Castle, east of Zaxon, with a large army. The people of Silesse are worried that it will become a war with Grannvale. -->
**Sigurd:** {pause 16}ラーナ様､ランゴバルトの軍団は
我々を討伐する為に遠征してきたのです
‖‖

私は､世話になったシレジアの人々を
戦火に巻き込みたくはありません
‖

ただちに､この城から討って出て､
ランゴバルトと決着をつけるつもりです
<!-- lit: Lady Rahna, Lombard's army has come on an expedition to put us down. I do not want to drag the people of Silesse who looked after us into the flames of war. I intend to sally out of this castle at once and settle matters with Lombard. -->
‖

**Rahna:** それは無謀です
とても勝てるとは思えません
<!-- lit: That is reckless. I cannot imagine you could win. -->
**Sigurd:** {pause 16}こちらから行かなければ､
彼らが攻め込んでくるだけのこと
ラーナ様､もう時間がないのです{wait_press}
<!-- lit: If we do not go to them, they will simply attack. Lady Rahna, there is no time left. -->
**Rahna:** {scroll_all}
そうですか､悲しいことですね･･･
<!-- lit: I see. How sad... -->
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
<!-- lit: Lady Rahna, this past year, I have felt as if you were my own mother, and my days have truly been restful. I lost my mother when I was young and grew up not knowing a mother's love, but in this Silesse, I feel I first learned its warmth. Lady Rahna, please keep well. I sincerely hope we can meet again some day. -->

**Rahna:** それは私もですよ､シグルド様
では､どうかご無事で､
無理をなさらずにね‖

ディアドラ様と再会できますよう､
心よりいのっています
<!-- lit: I feel the same, Lord Sigurd. Then please go safely, and do not overexert yourself. I pray from my heart that you may meet Lady Deirdre again. -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command; plus Erinys within 1 tile of Silvia -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Sigurd-Claude
<!-- trigger: Talk: Sigurd → Claude -->

#### `SigurdClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Claude
<!-- direction: Sigurd on the left, Claude on the right. -->
**Sigurd:** {font_0}クロード様､申し訳ありません
あなたまで巻き込んでしまって
<!-- lit: Lord Claude, I am sorry. I have drawn even you into this. -->
**Claude:** {pause 16}{font_0}いや､私こそ力になれなくて
すまないと思っています
‖‖

グランベルに戻って国王陛下に
真実を申し上げるつもりでしたが､
‖

レプトールたちに
先手を打たれてしまいました
今では私も反逆者の一人です‖
<!-- lit: No, I am the one who is sorry I could not be of help. I meant to return to Grannvale and tell the king the truth, but Reptor and his people struck first. Now I too am one of the traitors. -->

**Sigurd:** {font_0}レプトールたちのやり方には
もう､がまんなりません
‖

この上は力ずくでもグランベルに行き
汚名をはらすつもりでいます
<!-- lit: I can no longer put up with Reptor and his people's methods. Now, I intend to go to Grannvale by force if need be and clear my name. -->
**Claude:** {pause 16}{font_0}いいえ､戦争はよくありません
苦しむのは力のない庶民です
シグルドどの､がまんするのです{wait_press}
<!-- lit: No, war is not good. It is the powerless commoners who suffer. Sir Sigurd, you must endure. -->
**Sigurd:** {scroll_all}
{font_0}しか⅛しクロード様！
<!-- lit: But, Lord Claude! -->
**Claude:** {pause 16}{font_0}あなたのおきもちはわか⅛りますが､
すでに運命の扉は開かれた
‖‖

もはや私たちの力では
どうすることもできないのです
<!-- lit: I understand how you feel, but the door of fate has already been opened. There is nothing more we can do with our strength. -->
{wait_press}

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel -->

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Azel
<!-- direction: Tailtiu on the left, Azel on the right. -->
**Tailtiu:** {font_0}アゼル､待ってよ
<!-- lit: Azel, wait up! -->
**Azel:** {pause 16}{font_0}ティルテュか､どうしたんだい？
<!-- lit: Tailtiu, what is it? -->
{wait_press}
**Tailtiu:** {scroll_all}
少しきいてほしいことがあるの
<!-- lit: There's something I'd like you to listen to. -->
**Azel:** {pause 16}{font_0}えっ？　ボクにかい？
<!-- lit: Huh? Me? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}うん､いいでしょ
あなたとは幼なじみだし
‖

他にこんな話ができる人なんて
いないもの
<!-- lit: Yes, all right? You're my childhood friend, and there's no one else I can say this to. -->
**Azel:** {pause 16}{font_0}なんか深刻そうだな
いいよ､ボクで力になれることなら
話してみなよ{wait_press}
<!-- lit: You sound serious. All right, if it's something I can help with, tell me. -->
**Tailtiu:** {scroll_all}
{font_0}うん･･･わたしね､
‖

何もかんがえないで
クロード様についてきちゃったけど､
ほんとにこれでよかったのかな･･･\
<!-- lit: Yes... you see, I came along with Lord Claude without thinking about anything, but I wonder if it was really the right thing... -->
**Azel:** {pause 16}{font_0}どうしてそんな事を思うんだい？
<!-- lit: Why do you think that? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}だって､
みんなわたしに気をつかってるもの
‖

わたしの前では､
お父さまのことは話さないし･･･
<!-- lit: Because everyone is being so careful around me. In front of me they don't talk about Father... -->
**Azel:** {pause 16}{font_0}そうか･･･､それでさみしいんだな
でも､みんなきみのことが好きなんだよ
‖‖

ただ､どう接していいのかわからないから
困っているんだと思う
‖

まあ､そのうちになれるさ
大丈夫だよ
<!-- lit: I see... so you feel lonely. But everyone likes you, Tailtiu. They just don't know how to treat you, and are troubled by it, I think. Well, you'll get used to it. It'll be all right. -->
‖

**Tailtiu:** {font_0}うん･･･そうよね･･･
ありがとうアゼル､
なんだか元気が出てきちゃった\
<!-- lit: Yes... that's true... Thank you, Azel, somehow I feel cheerful now. -->
**Azel:** {pause 16}{font_0}ははは､ティルテュは元気が一番さ
‖‖

さみしいときは
いつでもボクが相手になるから
えんりょなしに言ってくれよ‖
<!-- lit: Ha ha, Tailtiu is best when she is cheerful. Whenever you're lonely, I'll always keep you company, so say so without holding back. -->

**Tailtiu:** {font_0}うん･･･ありがと
<!-- lit: Yes... thanks. -->
{wait_press}

### Talk Edain-Jamke; Edain-Midir; Edain-Azel: Edain and the Brave Bow
<!-- trigger: Talk: Edain → Jamke, Midir or Azel; only if married to him -->

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Jamke
<!-- direction: Edain on the left, Jamke on the right. -->
**Edain:** {font_0}ジャムカ､この弓を使ってください
<!-- lit: Jamke, please use this bow. -->
**Jamke:** {pause 16}これは､勇者の弓だな
俺がもらっても､いいものなのか？
<!-- lit: This is a Brave Bow, isn't it? Is it all right for me to take it? -->
{wait_press}
**Edain:** {scroll_all}
あなたに持っていてもらいたいのです
‖

シレジアの天馬騎士は恐ろしい敵
でもこの弓なら､
あなたを守ってくれるでしょう\
<!-- lit: I want you to keep it. The Pegasus Knights of Silesse are fearsome enemies. But with this bow, it will protect you. -->
**Jamke:** {pause 16}ありがとう､エーディン
この弓をおまえと思って､大事にするよ
戦いが終わったら､ゆっくり会おう{wait_press}
<!-- lit: Thank you, Edain. I'll treat this bow as you, and cherish it. When the fighting is over, let's meet at leisure. -->
**Edain:** {scroll_all}
ジャムカ･･････
あなたの無事をいのっています
<!-- lit: Jamke... I pray for your safety. -->
{wait_press}

#### `EdainMidirTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Midir
<!-- direction: Edain on the left, Midir on the right. -->
**Edain:** {font_0}ミデェール､この弓を持っていって
<!-- lit: Midir, take this bow with you. -->
**Midir:** {pause 16}これは勇者の弓ですね
私がもらってもいいのですか？
<!-- lit: This is a Brave Bow. May I really take it? -->
{wait_press}
**Edain:** {scroll_all}
ええ､あなたのために買いました
シレジアの天馬騎士は恐ろしい敵
‖

この弓ならば､
きっとあなたを守ってくれます
<!-- lit: Yes, I bought it for you. The Pegasus Knights of Silesse are fearsome enemies. If it is this bow, it will surely protect you. -->
**Midir:** {pause 16}エーディン様､私はまだ､
ゆめを見ているような気がします
‖‖

こうなることをずっと
ゆめみていましたから
<!-- lit: Lady Edain, I still feel as if I were dreaming. I have been dreaming of this all along. -->
‖

**Edain:** わたしも同じゆめをみていました
本当はさみしかったのです
ずっとあなたを待っていたのに･･･‖

ミデェール､かならず無事で戻って､
そしてわたしをエーディンと呼んで､
あなたのために､いのっています{wait_press}
<!-- lit: I was dreaming the same dream. In truth I was lonely. I had been waiting for you all along... Midir, come back safely without fail, and call me Edain. I am praying for you. -->

#### `EdainAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Azel
<!-- direction: Edain on the left, Azel on the right. -->
**Edain:** {font_0}アゼル､気を付けてね
<!-- lit: Azel, take care. -->
**Azel:** {pause 16}{font_0}うん､エーディンもね
<!-- lit: Yes, you too, Edain. -->
{wait_press}
**Edain:** {scroll_all}
{font_0}でも､なんだか不思議･･･
あなたとこんな事になるなんて
思ってもみなかった\
<!-- lit: But somehow it feels strange... I never thought things would come to this between you and me. -->
**Azel:** {pause 16}{font_0}ボクが年下だから？
<!-- lit: Because I'm younger? -->
{wait_press}
**Edain:** {scroll_all}
{font_0}ううん､そうじゃないけど･･･
<!-- lit: No, that's not it, but... -->
**Azel:** {pause 16}{font_0}ボクだって信じられない
‖‖

エーディンが
ボクの妻になってくれたなんて､
なんだかゆめを見ているみたいだ‖
<!-- lit: I can't believe it either. That Edain became my wife... it's like I'm seeing a dream. -->

**Edain:** {font_0}えっ､どうして？
あなたとわたしじゃおか⅛しい？
<!-- lit: What, why? Do you and I look odd together? -->
**Azel:** {pause 16}{font_0}エーディンは
ボクにはまぶしすぎたから･･･
‖‖

初めてきみを見たとき､
ボクはまだ子供だったけど
むねがドキドキして止まらなかった‖

その日からずっと､
きみの事だけを想っていた･･･
<!-- lit: Edain was too dazzling for me... The first time I saw you, I was still a child, but my heart pounded and would not stop. From that day on I thought only of you... -->
‖

**Edain:** {font_0}ふふっ､アゼルったら
<!-- lit: Hee hee, honestly, Azel. -->
**Azel:** {pause 16}{font_0}なんだか恥ずか⅛しいや･･･
あ､そうだ､これをあげる
‖‖

これはレスキューの杖と言って
遠くにいる人を
そばに呼び戻す事ができるそうだ‖

きみになら使えると思う
<!-- lit: I'm kind of embarrassed... Oh, right, here, I'll give you this. This is called a Rescue staff, and it can call a person far away back to your side. I think you can use it. -->
‖

**Edain:** {font_0}アゼル､わたしは幸せです
あなたは誰よりもやさしい人
わたしの宝だもの･･･{wait_press}
<!-- lit: Azel, I am happy. You are the kindest person of all. You are my treasure... -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude -->

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Claude
<!-- direction: Silvia on the left, Claude on the right. -->
**Silvia:** {font_0}こんにちは､神父様
<!-- lit: Hello, Father! -->
**Claude:** {pause 16}あれ､あなたは？
<!-- lit: Oh, who are you? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}シルヴィアでぇーす
<!-- lit: I'm Silvia! -->
**Claude:** {pause 16}{font_0}シルヴィアさん？
でもどうしたのですか
山賊にでもおそわれたのですか{wait_press}
<!-- lit: Miss Silvia? But what happened? Were you attacked by bandits or something? -->
**Silvia:** {scroll_all}
{font_0}どして？
<!-- lit: Why? -->
**Claude:** {pause 16}{font_0}あのー､言いにくいのですが
下着のままですよ･･･
<!-- lit: Um, it's hard to say, but you're in your underwear... -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}えーっ､やだぁー神父様､
もしか⅛して踊り子見たことないの？
‖

これはあたしの衣装よ
神父様のローブみたいなもの
<!-- lit: What, oh, Father, have you maybe never seen a dancer? This is my costume. It's like Father's robe. -->
**Claude:** {pause 16}{font_0}はぁ､そうですか･･･
でもさむくはありませんか？
<!-- lit: Hm, is that so... But aren't you cold? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ううん､これでも熱いくらいよ
あたし､心がもえてるのっ
<!-- lit: No, this is almost too hot. My heart is burning! -->
**Claude:** {pause 16}踊るのがそんなに楽しいのですか？
<!-- lit: Is dancing that much fun? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うん！　踊るの大好き！！
<!-- lit: Yes! I love dancing!! -->
**Claude:** {pause 16}{play_sfx2b $E2}{font_0}そうですか･･･あなたのご両親は？
<!-- lit: I see... and your parents? -->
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
<!-- lit: I'm an orphan. When I was little the master took me in and trained me to dance. But he was a terrible fellow, and would beat me with a whip whenever anything happened. I got sick of it, and ran away a year ago. -->
**Claude:** {pause 16}{font_0}そうですか･･･ひどい話ですね
‖‖

私の妹も生きていれば
ちょうどあなたくらいになりますから
ひと事とは思えません‖
<!-- lit: I see... that is a terrible story. If my sister were alive she would be just about your age, so I can't think of it as someone else's affair. -->

**Silvia:** 神父様に妹が？
<!-- lit: Father has a sister? -->
**Claude:** {pause 16}{font_0}ええ､まだ赤んぼうのころに
さらわれたのです
‖‖

ずっとさがし続けたのですが
未だに見つか⅛りません･･･
<!-- lit: Yes, she was kidnapped when she was still a baby. I kept searching for her, but I still have not found her... -->
‖

**Silvia:** {font_0}ふーん･･･神父様の妹なら公女様か
･･･あたしなんかとちがって
上品で美しい人なんだろうな･･･\
<!-- lit: Hmm... if she's Father's sister, then she'd be a princess. ...Unlike me, she must be a refined and beautiful person. -->
**Claude:** {pause 16}{font_0}いいえ､あなたは美しい方です
それに気品もあります
私にはわか⅛りますよ{wait_press}
<!-- lit: No, you are a beautiful person. And you have dignity too. I can tell. -->
**Silvia:** {scroll_all}
{font_0}えっ･･･ホント･･･神父様
<!-- lit: Really? ...Really, Father? -->
**Claude:** {pause 16}はい､私はうそは言いません
<!-- lit: Yes, I do not tell lies. -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うれしい･･･
そんなこと言われたの初めてだから･･･
なんか不思議なきもち･･･‖

あれ､涙も出てきちゃった･･･
あたし､どうしたんだろ･･･
<!-- lit: I'm happy... no one has ever said that to me before... it feels so strange. Oh, tears are coming out too... what's wrong with me... -->
{wait_press}

### Talk Lewyn-Sigurd; Erinys-Lewyn; Erinys-Silvia
<!-- trigger: Talk: Lewyn → Sigurd; Erinys → Lewyn (if unmarried), both after Silesse is seized; Within 1 tile: Erinys and Silvia, if Lewyn lives and none are married -->

#### `LewynSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lewyn
@right Sigurd
<!-- direction: Lewyn on the left, Sigurd on the right. -->
**Lewyn:** {font_0}シグルド､世話をかけるな
<!-- lit: Sigurd, sorry to put you to trouble. -->
**Sigurd:** {pause 16}{font_0}レヴィンか
マーニャのことはすまなかったな
‖‖

まさかユングヴィの弓騎士団が
来ているとは思わなかった
<!-- lit: Lewyn. I'm sorry about Mahnya. I never thought the Yngvi bow-knight corps would have come. -->
‖

**Lewyn:** {font_0}いや､悪いのは俺の方さ･･･
俺があますぎたんだ
‖

母上を助けて国を守るべきだったのに
逃げ出してしまって
‖

マーニャは俺の身代わりになって
死んだようなものだ･･･
<!-- lit: No, it is I who am at fault... I was too naive. I should have helped Mother and defended the country, and I ran away. Mahnya, as good as, died in my place... -->
**Sigurd:** {pause 16}{font_0}そう自分を責めないほうがいい
マーニャの死をムダにしないためにも
ラーナ様を大事にすることだ{wait_press}
<!-- lit: You shouldn't blame yourself so. So as not to waste Mahnya's death, you should look after Lady Rahna. -->
**Lewyn:** {scroll_all}
{font_0}ああ､わかっているさ
そんなことくらい
<!-- lit: Yes, I know. That much, I know. -->
**Sigurd:** {pause 16}{font_0}それならいいが･･･
あっ､それとレヴィン､
‖‖

ラーナ様には
もう会いに行ったのだろうな
大事なことだから忘れるなよ{wait_press}
<!-- lit: That's good... Oh, and Lewyn, you did go to see Lady Rahna already, I trust. It's important, so don't forget. -->

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Lewyn
<!-- direction: Erinys on the left, Lewyn on the right. -->
**Erinys:** {font_0}レヴィン様･･･
<!-- lit: Lord Lewyn... -->
**Lewyn:** {pause 16}{font_0}･･･フュリー･･･
すまない､どうか許してくれ･･･
<!-- lit: ...Erinys... I'm sorry, please forgive me... -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}レヴィン様はマーニャ姉様のことが･･･
<!-- lit: Lord Lewyn, about Sister Mahnya... -->
**Lewyn:** {pause 16}{font_0}ああ･･････
<!-- lit: Ah... -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}やっぱり･･･､ごめんなさい
わたし､何も知らなくて･･･
<!-- lit: I knew it... I'm sorry. I didn't know anything... -->
**Lewyn:** {pause 16}{font_0}フュリー､ちがうんだ
確かに若いころは
マーニャにあこがれていた‖‖

でも今はちがう､今はおまえが･･･
<!-- lit: Erinys, that's not it. Certainly when I was young I admired Mahnya. But now it's different, now it's you... -->
‖

**Erinys:** {font_0}え！？･･･
<!-- lit: What!? ... -->
**Lewyn:** {pause 16}{font_0}おまえが好きだ･･･
<!-- lit: I love you... -->
{wait_press}

#### `ErinysSilviaAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Erinys
<!-- direction: Silvia on the left, Erinys on the right. -->
**Silvia:** {font_0}ねぇ､ちょっとフュリー
もしか⅛してあなた
レヴィンのこと､好きなの？\
<!-- lit: Hey, Erinys, could it be that you like Lewyn? -->
**Erinys:** {pause 16}{font_0}えっ！　･･･わたしは･･･そんな･･･
ただ､レヴィン王子は
シレジアにとって大切な方だし･･･{wait_press}
<!-- lit: What!? ...I... it's not like that... It's just that Prince Lewyn is important to Silesse... -->
**Silvia:** {scroll_all}
{font_0}あっそう､
じゃあ､わたしとレヴィンが
付き合ってもいいのね\
<!-- lit: Oh, really. Then it's all right if Lewyn and I go out together. -->
**Erinys:** {pause 16}{font_0}え､えぇ､べつにかまわないけど･･･
<!-- lit: Y-yes, I don't mind at all... -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ホントに～？
無理してんじゃないの？
<!-- lit: Really~? You aren't forcing yourself? -->
**Erinys:** {pause 16}{font_0}む､無理なんか⅛してないわ
どうして私が
無理なんか⅛しなくちゃいけないの{wait_press}
<!-- lit: I'm n-not forcing anything. Why would I have to force anything? -->
**Silvia:** {scroll_all}
{font_0}べっつに～､　それならいいんだけど
じゃあ私がもらっちゃうわよ
レヴィンさ･･･\
<!-- lit: Not at all~, if that's so then fine. In that case I'll take him, Lewyn... -->
**Erinys:** {pause 16}{font_0}あっ･･･でもね､
シレジア王妃になる人は
ラーナ様のような気品がなくてはね･･･{wait_press}
<!-- lit: Oh... but, the person who becomes queen of Silesse must have grace like Lady Rahna... -->
**Silvia:** {scroll_all}
{font_0}あたしじゃダメだって言うの！？
失礼しちゃうわ！
<!-- lit: You're saying I'm no good!? How rude! -->
**Erinys:** {pause 16}{font_0}え･･･､そんな･･･
<!-- lit: Eh... no, that's... -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ふんっ､いいわよ！
あたし､負けないからねっ
<!-- lit: Hmph, fine! I won't lose, you know! -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Erinys:** {font_0}･････････
<!-- lit: ...... -->
{wait_press}

## Events

### Lewyn Visits Silesse
<!-- trigger: Enters castle: Lewyn at Silesse; once -->
<!-- setting: INT. SILESSE CASTLE — THRONE ROOM -->
<!-- direction: Lewyn on the left, Rahna on the right. -->

#### `LewynSilesseVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lewyn
@right Rahna
**Lewyn:** 母上､ご無事でしたか
シレジアが落とされたときき
心配していたのですよ\
<!-- lit: Mother, you are safe! I heard that Silesse had fallen and was worried. -->
**Rahna:** {pause 16}レヴィン､よく来てくれました
あなたもようやく
約束が守れる大人になったようですね‖‖

それもみなシグルド様のおかげか⅛しら
<!-- lit: Lewyn, thank you for coming. It seems you have finally become an adult who can keep a promise. I wonder if that is all thanks to Lord Sigurd. -->
‖

**Lewyn:** やだなぁ､母上
それじゃあまるで
私が子供みたいじゃないですか‖

シグルド公子とは
そんなに年もかわらないのに
<!-- lit: Oh, Mother, that makes me sound like a child. And Prince Sigurd and I are not so far apart in age. -->
**Rahna:** {pause 16}あなたとシグルド様とでは
大人と子供ほどのちがいがあります
‖‖

あなたもはやく
あの方のように立派になって
私を安心させて下さいね‖

もう､マーニャもいないのですから･･･
<!-- lit: Between you and Lord Sigurd there is as much difference as between an adult and a child. Become as splendid as he is soon, and put my mind at rest. Now that Mahnya is gone too... -->
‖

**Lewyn:** ･･･マーニャは
私の代わりに死んだようなものです
今度だけは私もまいりました‖

母上､これからは私が
マーニャに代わって母上をお守りします
‖

もう二度とおそばを離れるようなことは
いたしません
<!-- lit: ...Mahnya died in my place, as good as. This once I was shaken too. Mother, from now on I will protect you in Mahnya's place. I will never leave your side again. -->
**Rahna:** {pause 16}レヴィン･･･
あなたがそんな優しいことを
言ってくれるなんて･･･‖‖

でも､その言葉がきけただけで十分です
あなたはこれか⅛らも
シグルド様をお助けしなさい‖

あの方にはあなたの力が必要です
<!-- lit: Lewyn... that you should say such a kind thing... But hearing those words is enough. From now on you should go on helping Lord Sigurd. He needs your strength. -->
‖

**Lewyn:** しか⅛しそれでは､母上は･･･
<!-- lit: But in that case, Mother... -->
**Rahna:** {pause 16}いいのよ､レヴィン
‖‖

あなたは､風の聖戦士の末裔として
この世界を見定め､
正しい方向に導かねばなりません‖

いまこそ､
聖なる風の魔道書､フォルセティを
委ねるときなのでしょう‖

さあ､レヴィン､お受けなさい
<!-- lit: It's all right, Lewyn. As a descendant of the wind crusader, you must see this world for what it is and lead it in the right direction. The time has come, I think, to entrust the holy wind tome Forseti to you. Come now, Lewyn, receive it. -->
‖

**Lewyn:** これが･･･
わが王家に伝わるフォルセティ･･･
ああっ､この力は･･･この暖かさは･･･\
<!-- lit: This is... Forseti, handed down in our royal house... Ah, this power... this warmth... -->
**Rahna:** {pause 16}レヴィン､忘れてはなりません
風の聖戦士は､
風のごとく､おだやかに流れ､‖‖

世界を暖かい方向へと導くものです
決して戦うことが使命ではありませんよ
<!-- lit: Lewyn, do not forget. The wind crusader flows gently as the wind, and leads the world in a good direction. It is by no means his mission to fight. -->
‖

**Lewyn:** はい､わかっています
それこそ私が最も望む生き方です
<!-- lit: Yes, I understand. That is exactly the way of life I most want. -->
**Rahna:** {pause 16}そうね､確かにあなたは
風の申し子かもしれない
‖‖

レヴィン･･･もう行きなさい
元気でね･･･ムチャはダメよ･･･
<!-- lit: Yes, you may really be a child of the wind. Lewyn... now go. Keep well... and don't be reckless... -->
‖

**Lewyn:** 母上･･･
<!-- lit: Mother... -->
**Rahna:** {pause 16}はやく行って！
･･･おねがいだから･･･
<!-- lit: Go quickly! ...Please, I beg you... -->
{wait_press}
**Lewyn:** {scroll_all}
はい･･･では､母上もどうかお元気で
<!-- lit: Yes... then, Mother, please take care. -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Rahna:** {pause 64}ああ･･････レヴィン･･･
<!-- lit: Ah... Lewyn... -->
{wait_press}

## Villages and Civilians
<!-- setting: EXT. SILESSE — MAP -->

### Rescue A and B: Rescued Civilians
<!-- trigger: Rescue: civilian 0, 1 or 2 (A); civilian 3, 4 or 5 (B) -->

#### `CivilianRescuedA`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- direction: A civilian young man on the right. -->
<!-- speaker: Young Man -->
{font_0}おお､たすかったのか
ありがとう
<!-- lit: Oh, I'm saved? Thank you. -->
{wait_press}

#### `CivilianRescuedB`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- direction: A civilian young woman on the right. -->
<!-- speaker: Young Woman -->
{font_0}ああっ､助けて下さるのですね
ありがとうございます
<!-- lit: Ah, you will save me? Thank you very much. -->
{wait_press}

### Village (Wallblade): Silvia's Dance
<!-- trigger: Visit: Wallblade village, by Silvia -->

#### `VillageWallbladeSilvia1`
<!-- box: DIALOGUE (224px, 3 rows) -->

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
<!-- lit: Oh! Lord Sigurd's army has come to help us! Hm? Are you a dancer? If you don't mind, won't you dance for us? In times like these there is nothing fun day after day. -->
**Silvia:** {pause 16}{font_0}うん､いいよ！
わたしなんかの踊りで元気が出るなら
いくらでも踊ってあげる！‖‖

･･･じゃあ､いくよ！！
<!-- lit: Sure, okay! If my dancing can cheer you up, I'll dance as much as you like! ...Then, here I go!! -->
{wait_press}

#### `VillageWallbladeSilvia2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}それっ！
<!-- lit: Here! -->
{pause 100}\

#### `VillageWallbladeSilvia3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}はいっ！
<!-- lit: Hup! -->
{pause 100}\

#### `VillageWallbladeSilvia4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}やっ！
<!-- lit: Ya! -->
{pause 100}\

#### `VillageWallbladeSilvia5`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Civilian2
@right Silvia
<!-- direction: A villager on the left, Silvia on the right. -->
**Silvia:** {font_0}ふぅ～､どう？
少しは楽しんでもらえた？
<!-- lit: Phew~, how was it? Did you enjoy it a little? -->
‖

<!-- speaker: Villager -->
**Civilian2:** {font_0}おぉ！　何てすばらしい踊りだ！
なんかこう､もう一回がんばろう！
って気がしてきたゾ！‖

ありがとう､お礼と言ってはなんだが
この魔法の剣をさしあげよう
きっとあんたを守ってくれるはずだ{wait_press}
<!-- lit: Oh! What a wonderful dance! Somehow it makes me feel I should try once more! Thank you; by way of thanks, I'll give you this magic sword. It will surely protect you. -->

### The Elders of the Villages
<!-- trigger: Visit: village 2-7, or Wallblade by anyone other than Silvia; village 1 (line changes if bridge lowered) -->

#### `Village7`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- direction: An old man on the right. -->
<!-- speaker: Old Man -->
魔法にも武器と同じく優劣がある
炎は風に強く､風は雷に強く､
雷は炎に強い‖

ただ⅛し光と闇は､
そのすべてに対して有利なのじゃ
よくかんがえて戦いなされ{wait_press}
<!-- lit: Magic, like weapons, has a pecking order. Fire is strong against wind, wind against thunder, and thunder against fire. But light and dark are advantageous against all of them. Think well and fight. -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: God's power is fully inherited only by direct descendants. So only direct descendants can use the god's items called holy relics. However, if blood of the same clan mixes, the blood grows thick and one can obtain the gods' power. But, you see, that is forbidden as an abomination... -->
{wait_press}

#### `Village5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
神の血はいろいろな力をもっておる
‖

レベルの高いアイテムが
使えるようになるし､
戦士としての能力アップも早くなる‖

むろん､限られた者にしか
その血は受け継がれておらぬがのぉ
<!-- lit: The god's blood has various powers. One can use high-level items, and warriors' abilities rise faster. Of course, that blood is inherited only by a limited few, you see. -->
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: The power of the Silesse royal house is wind, given by the wind god Forseti. The power of the ducal house of Velthomer is fire, given by the fire god Fjalar. The power of the ducal house of Frisia is thunder, given by the thunder god Thrud. -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
暗黒神⅛ロプトウスの力は闇､
これに対抗できるのは
聖神ナーガの聖なる力だけ‖

そして､そのナーガの力を受け継ぐのは
グランベルのヘイム王家だけなのじゃ
<!-- lit: The power of the dark god Loptous is darkness, and the only one able to oppose it is the holy power of the holy god Naga. And only the Heim royal house of Grannvale inherits Naga's power. -->
{wait_press}

#### `VillageWallbladeAnyone`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: It is said that the direct descendants of the crusaders show a holy mark somewhere on the body in early childhood. Prince Kurth's princess too was acknowledged as a direct descendant of the holy Heim by the mark on her forehead. -->
{wait_press}

#### `Village6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}クルト王子の姫様に子供ができれば
その子がグランベル王家の世継ぎじゃ
‖

姫様の夫となるアルヴィス卿の力は
ますます大きくなるじゃろうな
<!-- lit: If Prince Kurth's princess has a child, that child will be the heir of the Grannvale royal house. And Lord Arvis, who will be the princess's husband, will grow ever more powerful. -->
{wait_press}

#### `Village1Default`
<!-- box: macroMapDialogue (224px, 3 rows) -->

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
<!-- lit: The bridge over the Tofa River is a drawbridge managed by the lord, Lord Myos. If it is raised, it can't be crossed without the key. But if someone dexterous, like a thief, is here, maybe they could open the lock. -->
{wait_press}

#### `Village1BridgeLowered`
<!-- box: macroMapDialogue (224px, 3 rows) -->

{set_text dialogueChapter04Village1Default}{scroll}

<!-- speaker: Villager -->
{font_0}･･･なんだ､
もう橋がかかってるじゃないか
どうして分かったんだ？{wait_press}
<!-- lit: ...What? The bridge is already down. How did you know? -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. SILESSE — BATTLE -->

### Battle Lewyn: Against His Uncles
<!-- trigger: Combat: Lewyn vs Myos; Lewyn vs Decair -->

#### `LewynMyosBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Myos
@right Lewyn
<!-- direction: Myos on the left, Lewyn on the right. -->
**Myos:** {font_0}けっ､誰かと思ったら
ラーナのバカ息子か
貴様､帰ってきたのだな\
<!-- lit: Tch, I wondered who it was. Rahna's idiot son. So you came back. -->
**Lewyn:** {pause 16}{font_0}おじ上には悪いが､死んでもらう
これもシレジアを守るためだ
<!-- lit: I am sorry, Uncle, but you must die. This too is to protect Silesse. -->
{wait_press}

#### `LewynDecairBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Decair
@right Lewyn
<!-- direction: Decair on the left, Lewyn on the right. -->
**Decair:** {font_0}くっ･･･レヴィン･･･きさま･･･
<!-- lit: Ngh... Lewyn... you... -->
**Lewyn:** {pause 16}{font_0}ダッカー！　よくもマーニャを！！
貴様だけは､ただでは殺さん！
<!-- lit: Decair! How dare you do that to Mahnya!! You alone, I will not kill without making you pay! -->
{wait_press}
**Decair:** {scroll_all}
何を生意気な！　死ねっ､レヴィン！
<!-- lit: What insolence! Die, Lewyn! -->
{wait_press}

### Battle Erinys: The Pegasus Knights
<!-- trigger: Combat: Erinys vs Dithorba; Erinys vs Pamela; Lewyn vs Pamela -->

#### `ErinysDithorbaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Dithorba
@right Erinys
<!-- direction: Dithorba on the left, Erinys on the right. -->
**Dithorba:** {font_0}ふふふ､フュリーか
これはいいところで会った
‖

その首､私がもらうよ
マイオス公への手みやげにさせてもらう
<!-- lit: Hee hee hee, Erinys, is it? A good place to meet. I'll take that head. I'll offer it to Lord Myos as a gift. -->
**Erinys:** {pause 16}{font_0}そうはいかないわ､ディートバ
わたしはもう昔のフュリーじゃない
あなたにも負けないから！{wait_press}
<!-- lit: I won't let you, Dithorba. I am not the Erinys of the past. I won't lose to you either! -->
**Dithorba:** {scroll_all}
{font_0}ふっ､
泣きむしフュリーが大きなことを！
笑わせるんじゃないわよ！！{wait_press}
<!-- lit: Hmph, crybaby Erinys, talking big! Don't make me laugh!! -->

#### `ErinysPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Erinys
<!-- direction: Pamela on the left, Erinys on the right. -->
**Pamela:** {font_0}あら､おまえはフュリーだね
帰っていたのかい
<!-- lit: Oh, you are Erinys. Have you come home? -->
**Erinys:** {pause 16}{font_0}パメラ！！
よくもお姉さまを･･･許さないわ！
<!-- lit: Pamela!! How dare you do that to Sister... I won't forgive you! -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふんっ､
ヒヨッコが生意気言うんじゃないよ！
‖

おまえもマーニャのもとへ送ってやるよ
覚悟するんだね！！
<!-- lit: Hmph, a chick talking back! I'll send you to Mahnya too. Be prepared!! -->
{wait_press}

#### `LewynPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Lewyn
<!-- direction: Pamela on the left, Lewyn on the right. -->
**Pamela:** {font_0}これはレヴィン王子
お久しぶりです
‖

マーニャは
私が片付けて差し上げましたよ
ほほほ･･･\
<!-- lit: Why, Prince Lewyn, it has been a long time. As for Mahnya, I took care of her for you. Ho ho ho... -->
**Lewyn:** {pause 16}{font_0}くっ､パメラ！！
きさまというヤツは･･･
<!-- lit: Ngh, Pamela!! You... -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふっ､これもすべて､
レヴィン様がお悪いのです･･･
<!-- lit: Hmph, it is all because Lord Lewyn is at fault... -->
{wait_press}

### Battle Quotes: The Rest
<!-- trigger: Combat: anyone vs Kabeiri (range 1-2), Dithorba, Myos, Pamela, Donovan, Decair or Lamia; Zaxon's army vs Manya; Silesse's army vs Andre -->

#### `KabeiriBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Kabeiri
<!-- direction: Kabeiri on the right. -->
{font_0}うむむ･･･こんなはずでは･･･
<!-- lit: Ugh... this wasn't supposed to be... -->
{wait_press}

#### `DithorbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dithorba1
<!-- direction: Dithorba on the right. -->
我はシレジア
四天馬騎士の一人
ディートバなり‖

かわいそうだが死んでもらう！
<!-- lit: I am one of the Four Pegasus Knights of Silesse, Dithorba! It is a pity, but you must die! -->
{wait_press}

#### `MyosBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMyos
<!-- direction: Myos on the right. -->
反逆者どもめ！
その首､グランベルに
差し出してくれるわ！{wait_press}
<!-- lit: You rebels! I'll hand over your heads to Grannvale! -->

#### `ZaxonManyaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Manya1
<!-- direction: Mahnya on the right. -->
{font_0}ごめんね､あなたたちに
罪はないのだけれど･･･
<!-- lit: I'm sorry, you have no sin, but... -->
{wait_press}

#### `PamelaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pamela1
<!-- direction: Pamela on the right. -->
{font_0}ふっ､ザコども､死ね！
<!-- lit: Hmph, small fry, die! -->
{wait_press}

#### `SilesseAndreBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Andre
<!-- direction: Andre on the right. -->
{font_0}ぐはっはっは､
おもしろいように落ちる
‖

まるでトンボとりでも
してるようだな
<!-- lit: Gwa ha ha ha, they fall so entertainingly. It's like catching dragonflies. -->
{wait_press}

#### `DonovanBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}げへへ･･･しねや！
<!-- lit: Heh heh... die! -->
{wait_press}

#### `DecairBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDecair
<!-- direction: Decair on the right. -->
{font_0}シレジアの王座は､
私にこそふさわしいのだ！
貴様らに邪魔はさせぬわ！{wait_press}
<!-- lit: The throne of Silesse is rightly mine! I won't let you interfere! -->

#### `LamiaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ふふふ･･･
あんたら､バカだねぇ
<!-- lit: Hee hee hee... you lot are fools. -->
{wait_press}

## Deaths
<!-- trigger: Defeated: Manya, Kabeiri, Decair, Dithorba, Donovan, Lamia, Myos or Pamela -->
<!-- setting: EXT. SILESSE — MAP -->

<!-- direction: Mahnya on the right. -->
<!-- speaker: Manya -->

### Death Manya
<!-- trigger: Defeated: Manya -->

#### `DeathQuote/Gen1EnemyNPC/Manya`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Manya1
{font_0}ああ､フュリー･･･
･････レヴィンさま･･･
{pause 200}\
<!-- lit: Ah, Erinys... ...Lord Lewyn... -->

### Death Kabeiri
<!-- trigger: Defeated: Kabeiri -->

#### `DeathQuote/Gen1EnemyNPC/Kabeiri`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Kabeiri
{font_0}ディートバ､
あとは頼ん⅛だぞ･･･
{pause 200}\
<!-- lit: Dithorba, I leave the rest to you... -->

<!-- speaker: Decair -->

### Death Decair
<!-- trigger: Defeated: Decair -->

#### `DeathQuote/Gen1EnemyNPC/Decair`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDecair
{font_0}うう･･･我が野望も､
これまでか･･･
{pause 200}\
<!-- lit: Ugh... is this the end of my ambition... -->

<!-- speaker: Dithorba -->

### Death Dithorba
<!-- trigger: Defeated: Dithorba -->

#### `DeathQuote/Gen1EnemyNPC/Dithorba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dithorba1
{font_0}くっ･･･私としたことが･･･
{pause 200}\
<!-- lit: Ngh... that I, of all people... -->

<!-- speaker: Donovan -->

### Death Donovan
<!-- trigger: Defeated: Donovan -->

#### `DeathQuote/Gen1EnemyNPC/Donovan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}げっ･･･てめえら､
強すぎるぜ･･･
{pause 200}\
<!-- lit: Gah... you lot are too strong... -->

<!-- speaker: Lamia -->

### Death Lamia
<!-- trigger: Defeated: Lamia -->

#### `DeathQuote/Gen1EnemyNPC/Lamia`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Lamia
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: I-impossible... -->

<!-- direction: Myos on the right. -->
<!-- speaker: Myos -->

### Death Myos
<!-- trigger: Defeated: Myos -->

#### `DeathQuote/Gen1EnemyNPC/Myos`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMyos
{font_0}くっ･･･そんなバカな･･･
{pause 200}\
<!-- lit: Ngh... how could that be... -->

<!-- direction: Pamela on the right. -->
<!-- speaker: Pamela -->

### Death Pamela
<!-- trigger: Defeated: Pamela -->

#### `DeathQuote/Gen1EnemyNPC/Pamela`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pamela1
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: I-impossible... -->

## Unused
<!-- trigger: Not played -->

#### `WorldMapUnused`
<!-- box: map/default (224px, 3 rows) -->
