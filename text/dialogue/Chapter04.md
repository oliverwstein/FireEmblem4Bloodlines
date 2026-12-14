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
<!-- lit: Sigurd, who by an event he had never thought of was made to bear the stain on one's name of a traitor from the homeland he loved,
‖ in despair, fled to Silesse, an independent country of the northern edge. -->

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
<!-- lit: The Kingdom of Silesse, founded by the wind holy warrior Ced,
‖ protected by the valiant Air Knight knightly order and wind mages, for the hundred years since its founding,
‖ without being invaded by other countries, had kept complete neutrality. -->

<!-- direction: The highlight clears; the castles of Silesse are marked. -->
{wm_clear_highlight}{font_0}しか⅛し､数年前に国王が亡くなると
{wmm [157, 99], WMM_Slot6, WMM_SilesseCastles}跡目をめぐって王族内で対立がおこり､‖

平和だったこの国にも
にわかに戦乱のきざしがみえてきた｡{clear_wmm WMM_Slot6}‖
<!-- lit: However, when the reigning king died a few years ago, opposition arose within the royalty over the succession,
‖ and signs of turmoil of war suddenly came to be seen even in this country that had been peaceful. -->

<!-- direction: Silesse Castle is marked and Lewyn's portrait fades in; Decair's fades in as he is named; Zaxon Castle is marked, then Tofa Castle with Myos's portrait. -->
{wmm [92, 148], WMM_Slot6, WMM_Silesse}先王には王妃ラーナとの間に
{wm_load_portrait WM_PortraitSlot1, PortraitLewyn}{wm_fade_in_portrait WM_PortraitSlot1, [40, 96]}{font_0}レヴィンという王子がいたが､{clear_wmm WMM_Slot6}‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueDecair}{wm_fade_in_portrait WM_PortraitSlot2, [192, 80]}野心あふれる王弟ダッカー公は､
レヴィンの王位継承を不服として‖

{wmm [164, 116], WMM_Slot6, WMM_ZaxonCh04}{font_0}ザクソン城にたてこもり､
また､これに呼応するかのように{clear_wmm WMM_Slot6}‖

{wmm [172, 11], WMM_Slot6, WMM_Tofa}{pause 2}{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMyos}{wm_fade_in_portrait WM_PortraitSlot3, [136, 8]}末弟のマイオス公爵も
トーヴェの城に兵を集めだした｡{clear_wmm WMM_Slot6}‖
<!-- lit: The late king had a prince, Lewyn, by Queen Rahna, but
‖ the king's younger brother Duke Decair {-kou}, brimming with ambition, being displeased with Lewyn's right of succession to the throne,
‖ shut himself up in Zaxon Castle, and, as if responding to this,
‖ the youngest brother, Duke Myos, too began to gather troops at the castle of Tofa. -->

<!-- direction: Lewyn's portrait fades out. -->
{font_0}このような状況の中で､レヴィン王子は
やむなく国を出たのだったが､{wm_fade_out_portrait WM_PortraitSlot1}‖

王族達の野望は留まるところをしらず､
シレジアの美しい大地は､‖

今まさに､戦乱の炎によって
焼き尽くされようとしていた｡{pause 32}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}‖
<!-- lit: In such circumstances, Prince Lewyn left the country, having no choice, but
‖ the royalty's ambitions did not stop anywhere, and Silesse's beautiful land,
‖ was, precisely now, about to be burned away completely by the flames of war. -->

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
<!-- lit: [POL] Sigurd-sama, Rahna-sama has come [HON]. -->
**Sigurd:** {pause 16}ラーナ様が？
<!-- lit: Rahna-sama? -->
{wait_press}{left}{scroll_all}

@swap left Rahna
<!-- direction: Rahna's portrait replaces Oifey's on the left. -->
シグルド様､
セイレーン城の暮らしはいかがですか
もう､おなれになったか⅛しら\
<!-- lit: Sigurd-sama, how is life at Sailane Castle? Already, have you grown used to it [HON], I wonder? {feminine} -->
**Sigurd:** {pause 16}はい､ありがとうございます
ラーナ様のご厚意には
本当に感謝しております{wait_press}
<!-- lit: [POL] Yes, thank you. For Rahna-sama's kindness [HON], I am truly grateful [HON]. -->
**Rahna:** {scroll_all}
こんな小さな城では
なにかとご不自由でしょうが
もう少しだけ辛抱して下さいね‖

あなたが無実であることを
手紙にしたためて
何度も送っているのですが‖

アズムール王からは
いまだに返事がないのです
<!-- lit: [POL] In such a small castle, you must be inconvenienced in various ways, but please bear it a little longer.
‖ That you {neutral} are innocent, I have written in letters and have been sending many times, but
‖ from King Azmur, still, there is no reply. -->
**Sigurd:** {pause 16}それは･･･たぶん宰相のレプトールが
握りつぶしているのでしょう
わが父を陥れたのも､おそらくは･･･{wait_press}
<!-- lit: [POL] That… probably Chancellor Reptor is crushing them in his fist {idiom: suppressing}, I suppose. That he brought down my [ARC] father too, probably… -->
**Rahna:** {scroll_all}
シグルド様
･･･おきもちはわか⅛りますが
あせってはなりません‖

それに､人をうらんではだめです
憎しみからは何も生まれないわ
私がきっとなんとか⅛します‖

もう少しだけお待ちになって
<!-- lit: [POL] Sigurd-sama… I understand how you feel [HON], but you must not be hasty.
‖ And besides, it is no good to resent people. [PLN] From hatred nothing at all is born. {feminine} [POL] I will surely do something.
‖ Please wait [HON] a little longer. -->
**Sigurd:** {pause 16}ありがとうございます
本当にラーナ様には
なんとお礼を申し上げればよいか･･･{wait_press}
<!-- lit: [POL] Thank you. Truly, to Rahna-sama, what thanks ought I to offer [HON]… -->
**Rahna:** {scroll_all}
そんな事は気になさらないで
あ､それとね､シグルド様
‖

グランベルでは
めでたい事があったそうですよ
<!-- lit: Please do not mind [HON] such a thing. Ah, and, you know, Sigurd-sama.
‖ [POL] In Grannvale, there was a happy matter, I hear [SAY]. -->
**Sigurd:** {pause 16}めでたい事？
<!-- lit: A happy matter? -->
{wait_press}
**Rahna:** {scroll_all}
ええ､なくなられたクルト王子に
姫様がいらしたそうなの
その方が発見されて国中が大さわぎです\
<!-- lit: Yes, to the late [HON] Prince Kurth, it seems there was a princess {hime-sama} [HON], I hear [SAY]. {feminine} [POL] That person [HON] {=Deirdre} having been found, the whole country is in a great uproar. -->
**Sigurd:** {pause 16}え！？　･･･それは本当ですか！
<!-- lit: [POL] Eh?! … Is that true?! -->
{wait_press}
**Rahna:** {scroll_all}
アズムール国王がお会いされて､
一目見るなりわかったとのこと
‖

むろんナーガのしるしもあり､
バーハラ王家の直系であることは
まちがいないそうです\
<!-- lit: King Azmur, having met her [HON], upon one look, it is said [SAY], he knew.
‖ [POL] Naturally, there is also Naga's holy mark, and that she is a direct descendant of the royal house of Belhalla, there is no mistake, I hear [SAY]. -->
**Sigurd:** {pause 16}そうか･･･それはよかった
これで王家の血が絶えることは
ないのですね{wait_press}
<!-- lit: I see… That's good. [POL] With this, the royal house's blood will not die out, will it? -->
**Rahna:** {scroll_all}
それにね､その姫様は
アルヴィス卿と恋仲だそうよ
‖

国王も認められて
近々盛大な挙式をなされるとか
<!-- lit: And besides, you know, that princess {hime-sama} is in a love relationship with Lord Arvis, they say [SAY].
‖ The reigning king too approved [HON], and a grand wedding ceremony will be held [HON] soon, I hear [SAY]. -->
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
<!-- lit: [POL] According to the account of one who went and saw, she seems to be a very beautiful princess {hime-sama}, and with Lord Arvis, very well matched, they say [SAY],
‖ the two of them both looked happy, he said [HON].
‖ [amused] The young people are nice, aren't they. Sigurd-sama too… Ah… I'm sorry. … Your {neutral} wife [HON]… -->
**Sigurd:** {pause 16}妻は･･･ディアドラは消えたままです･･･
‖‖

あれか⅛らもう一年あまり､
セリスもすっか⅛り大きくなったというのに
まだ見つけることができません‖
<!-- lit: [POL] My wife… Deirdre has remained vanished…
‖ Since then, already a little over a year, even though Seliph too has grown quite big, I still cannot find her. -->

**Rahna:** シグルド様､気を落とさないで､
きっと見つか⅛ります､だから･･･
<!-- lit: [POL] Sigurd-sama, do not lose heart, surely she will be found, so… -->
**Sigurd:** {pause 16}はい､私も信じています
ディアドラとはきっと再会できる
そんな気がしてならないのです‖‖
<!-- lit: [POL] Yes, I too believe it. With Deirdre, surely I will be able to meet again; such a feeling, I cannot help having. -->

@swap right Manya1
<!-- direction: Mahnya's portrait replaces Sigurd's on the right. -->
ラーナ様､もうすぐ夜になります
そろそろ､お帰りにならないと
<!-- lit: [POL] Rahna-sama, it will be night soon. About now, if you do not return [HON]… -->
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
<!-- lit: {to Manya; feminine} Oh, that's right, it's already this late. [POL] {back to Sigurd} Sigurd-sama, just one last word.
‖ Please be careful of Duke Myos of Tofa Castle. He has wanted this castle since before.
‖ So, there is no knowing when he may come to attack. If it comes to a fight, we ought to support you too, but… -->
**Sigurd:** {pause 16}シレジアは､ザクソンのダッカー公に
ねらわれています
守りをゆるめてはなりません‖‖

我らのために兵を出すなど､
それこそダッカー公のおもうつぼです
‖

私たちのことはどうか心配なさらずに
トーヴェ軍など､私の手勢だけで
けちらしてみせます‖
<!-- lit: [POL] Silesse is being targeted by Duke Decair {-kou} of Zaxon. You must not loosen the defense.
‖ Sending out troops for us, that is precisely Duke Decair {-kou}'s {idiom: just what he wants} trap.
‖ Please do not worry [HON] about us. The Tofa army and the like, with just my own troops at hand, I will scatter and show you. -->

**Rahna:** そうですね
あなたたちは歴戦の勇者でしたね
‖

ああ､すっか⅛り話し込んでしまいました
それではシグルド様､どうかお元気で
<!-- lit: [POL] That's right, isn't it. You {neutral} people were heroes of many battles, weren't you.
‖ Oh, I have quite gotten absorbed in talking. Well then, Sigurd-sama, please be well. -->
**Sigurd:** {pause 16}ラーナ様こそ､どうかお気をつけて
<!-- lit: [POL] Rahna-sama herself, please do take care [HON]. -->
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
<!-- lit: [POL] Mother {-ue}! That just isn't a thing {idiom: unfair}, you know.
‖ With Young Lord Sigurd, having talked at length to your heart's content, do you ignore your own son? -->

<!-- direction: Rahna's portrait on the left. -->
<!-- speaker: Rahna -->
{left}私の子供は二年前に､私を捨てて
どこか遠いところに行きました
私はあなたなど知りませんよ\
<!-- lit: [POL] My child, two years ago, abandoned me and went off somewhere far away. I do not know the likes of you {neutral}. -->
**Lewyn:** {pause 16}ははは､これはまいりましたね
母上はまだ怒っていらっしゃるのですか
<!-- lit: Hahaha, [POL] this has defeated me [HON]. Mother {-ue}, are you still angry [HON]? -->
{wait_press}{left}{scroll_all}

<!-- speaker: Rahna -->
当然です､私がどれほど心配したか
さみしい思いをしたか､
あなたは全然わかっていないわ‖

そんな冷たい息子など
いないと思った方がましです！
<!-- lit: [POL] Of course. How worried I was, how lonely a feeling I had, [PLN] you {neutral} do not understand at all. {feminine}
‖ [POL] Such a cold son as that, it would be better to think that there is none! -->
**Lewyn:** {pause 16}まあ､その訳はいろいろとあるのですが
もういいでしょう
‖‖

今はこうして､
ちゃんと帰って来たのだから､
もういいかげんに許して下さいよ‖

これからは親孝行もします
なんだったら
肩でもおもみしましょうか？‖
<!-- lit: [POL] Well, there are various reasons for that, but that's enough, isn't it.
‖ Now, since I have properly come back like this, please forgive me, enough already.
‖ From now on I will do filial piety too. If you like {idiom}, shall I even rub [HON] your shoulders? -->

<!-- speaker: Rahna -->
{left}まっ､私をとしより扱いして！
レヴィン､あなたには
いろいろと話しておきたい事があります‖

近い内にシレジアへおいでなさい
忘れてはなりませんよ！
<!-- lit: Oh my, treating me like an old person! [POL] Lewyn, there are various things I want to tell you {neutral}.
‖ Within a short time, come [HON] to Silesse. You must not forget! -->
**Lewyn:** {pause 16}やれやれ､まいったな･･･
<!-- lit: Good grief, I give in… -->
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
<!-- lit: [POL] Lewyn-sama, although Rahna-sama is saying [HON] it like that, truly she is very much rejoicing [HON].
‖ Since the prince returned safely [HON], she has become completely cheerful [HON]… -->
<!-- speaker: Lewyn -->
{right}{pause 16}マーニャ､きみには感謝してる
母上をどうかよろしく頼むよ
<!-- lit: [CAS] Manya, I'm grateful to you {familiar}. Please, I ask you to take good care of Mother {-ue}. -->
{wait_press}
**Manya1:** {scroll_all}
はい､シレジア天馬騎士団の長として
この命に代えても必ずお守りいたします
レヴィン様､どうかご安心ください\
<!-- lit: [POL] Yes, as the head of the Silesse Air Knight knightly order, even in exchange for this life, I will without fail protect her [HON]. Lewyn-sama, please be reassured [HON]. -->

<!-- speaker: Lewyn -->
{right}{pause 16}ありがとう
あ､それと､フュリーは
この城に残ったままだけどいいのかい{wait_press}
<!-- lit: Thank you. Ah, and also, Erinys remains at this castle as she is, but is that all right? -->
**Manya1:** {scroll_all}
妹は･･･レヴィン様さえよければ､
おそばにおいてやって下さい
あの子は･･･\
<!-- lit: [POL] My younger sister… so long as it is good with Lewyn-sama, please keep her close to you [HON]. That girl… -->
@swap right Erinys
<!-- direction: Erinys's portrait replaces Lewyn's on the right. -->
お姉さま！
<!-- lit: Elder sister {-sama}! -->
{wait_press}
**Manya1:** {scroll_all}
あ､フュリー､いたの？
<!-- lit: Oh, Erinys, were you there? {feminine} -->
**Erinys:** {pause 16}レヴィン様によけいな事を言わないで
<!-- lit: Don't say unnecessary things to Lewyn-sama. -->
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
<!-- lit: Ah… sorry. That's right, isn't it, it was an unnecessary thing. {feminine}
‖ Erinys, I, together with Rahna-sama, will go back to Silesse, so
‖ you protect Lewyn-sama properly. Hey, do your best. -->
**Erinys:** {pause 16}姉様ったら･･･
<!-- lit: Elder sister {-sama}, honestly… -->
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
<!-- lit: Sigurd, I will return to Leinster for the time being.
‖ Leading Leinster's army, I intend to support you {familiar}. The day we can meet again, I am looking forward to it. -->

@swap left Ethlyn
<!-- direction: Ethlyn's portrait replaces Quan's on the left. -->
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で‖
<!-- lit: [POL] Elder brother {-ue}, I too will go back together with Quan, but I will surely come back [HON]. Until we meet again [HON], please be well [HON]. -->

@swap left Finn
<!-- direction: Finn's portrait replaces Ethlyn's on the left. -->
シグルド様､お世話になりました
私も､キュアン様のお供をいたします
‖

シグルド様の汚名がはれる日は､
きっとやって来るでしょう
どうか､気を強くお持ちください\
<!-- lit: [POL] Sigurd-sama, I have been in your care [HON]. I too will accompany Quan-sama [HON].
‖ The day on which Sigurd-sama's stain on one's name is cleared will surely come, I expect. Please, hold your spirit strong [HON]. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->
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
<!-- lit: Sigurd, I will return to Leinster for the time being.
‖ Leading Leinster's army, I intend to support you {familiar}. The day we can meet again, I am looking forward to it. -->

@swap left Ethlyn
兄上､私もキュアンと共に帰りますが
かならず､戻って参ります
またお会いするときまで､お元気で\
<!-- lit: [POL] Elder brother {-ue}, I too will go back together with Quan, but I will surely come back [HON]. Until we meet again [HON], please be well [HON]. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->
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
<!-- lit: [POL] Sigurd-sama, I have been in your care [HON].
‖ I will return to my homeland, Leinster, and, together with Quan-sama, organize [HON] reinforcements.
‖ The day on which Sigurd-sama's stain on one's name is cleared will surely come, I expect. Please, hold your spirit strong [HON]. -->
**Sigurd:** {pause 16}ありがとう
レンスターまでの道のりは遠い
‖‖

私に出来ることは少ないが､
旅の安全をいのっているよ
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->
{wait_press}

### Myos and Dithorba
<!-- trigger: Chapter start; after the departures -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMyos
@right Dithorba1
**Myos:** {font_0}ディートバ､準備はととのったか
<!-- lit: Dithorba, have the preparations been completed? -->
**Dithorba1:** {pause 16}はい､クブリ司祭の風使いたちは
すでにセイレーン近くの森にひそみ､
マイオス様のご命令を待っております{wait_press}
<!-- lit: [POL] Yes, Priest Kabeiri's wind mages have already lain hidden in the forest near Sailane, and are waiting [HON] for Myos-sama's command [HON]. -->
**Myos:** {scroll_all}
そうか､よし､
クブリにセイレーン攻撃を命じよ！
‖

ディートバ､
おまえの天馬隊は･･･わかっておるな
<!-- lit: I see, good, order [ARC] Kabeiri to attack Sailane!
‖ Dithorba, your Pegasus company… you understand, don't you [ARC]. -->
**Dithorba1:** {pause 16}はっ､おおせの通り､
私の隊は､遊撃軍として
敵をかくらんいたします{wait_press}
<!-- lit: [POL] Yes, sir! As you say [HON], my company, as a raiding army, will throw the enemy into confusion [HON]. -->
**Myos:** {scroll_all}
よし､ならば行け！
‖

ふふふ･･･反逆者どもの首を
グランベルに差し出せば
たんまりと礼がもらえるぞ{wait_press}
<!-- lit: Good, then go!
‖ [smug] … The traitors {contempt}' heads, if we hand them over to Grannvale, plenty of reward can be got. -->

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
<!-- lit: Good, the preparations have been made. As planned, capture Sailane by assault [ARC]!
‖ The fearsomeness of us wind mages, show it to the traitors {contempt}! -->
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
<!-- lit: What?! The traitors {contempt} of Sailane have come closing in on this Tofa, you say?! Hey, go raise the drawbridge of the Tofa River and come back.
‖ [smug] Without this key, the bridge cannot be crossed, you see. It is as though I can see their {contempt} astonished faces. -->

#### `LowerBridge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Dew
<!-- direction: Dew's portrait on the right. -->
{font_0}なんだい､こんなカギ
おいらがちょちょいのちょいと･･･{play_sfx2b $E0}{pause 30}{play_song $0A}{pause 90}ほらね
<!-- lit: [CAS] What's this, a lock like this? I, in a snap {idiom: easily}… See? -->
{play_song $14}{wait_press}

#### `TofaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､街の長老が
会いたいとおっしゃっています
<!-- lit: [POL] Sigurd-sama, the town elder is saying [HON] he wants to meet you. -->
**Sigurd:** {pause 16}{font_0}そうか､私もお会いしたいと思っていた
ここにお通ししてくれ
<!-- lit: I see. I too had been thinking I'd like to meet him [HON]. Usher him [HON] here. -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianOldMan
<!-- speaker: Elder -->
{font_0}シグルドどの､
マイオス公を滅ぼしていただき
感謝します‖

街の者もみな喜んでおります
<!-- lit: [POL] Sigurd-dono, for having destroyed Duke Myos {-kou} [HON], I give thanks.
‖ The people of the town are all rejoicing too [HON]. -->
**Sigurd:** {pause 16}{font_0}えっ？　なぜですか？
私は侵略者として憎まれていると
思っていました{wait_press}
<!-- lit: [POL] Eh? Why is that? I had thought I was hated as an invader. -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
{font_0}マイオス公は領主などではありません
ただの圧政者です
‖

われらシレジアの民は
一人の例外もなく
ラーナ様をおしたいしております\
<!-- lit: [POL] Duke Myos {-kou} is not a lord or anything of the sort. He is merely an oppressive ruler.
‖ We people of Silesse, without a single exception, hold Rahna-sama dear [HON]. -->
**Sigurd:** {pause 16}{font_0}そうだったのですか･･･
では､長老
この街はあなたにお任せします‖‖

いずれラーナ様から
ご指示があるとは思いますが､
‖

それまでは
あなた達でこの街を守って下さい
<!-- lit: [POL] Was that so… Then, town elder, this town I entrust [HON] to you {neutral}.
‖ Eventually, from Rahna-sama instructions [HON] will come, I think, but
‖ until then, please protect this town by yourselves, you {neutral} all. -->
‖

<!-- speaker: Elder -->
**CivilianOldMan:** {font_0}わか⅛りました･･･
‖

シグルドどの､ラーナ様は
平和を愛するシレジアの宝です
どうかあなたのお力でお守り下さい\
<!-- lit: [POL] Understood…
‖ Sigurd-dono, Rahna-sama is the treasure of peace-loving Silesse. Please, with your {neutral} strength [HON], protect her [HON]. -->
**Sigurd:** {pause 16}{font_0}はい､心得ております
私の力のかぎり､
ラーナ王妃をお守りすると約束します！{wait_press}
<!-- lit: [POL] Yes, I have it in mind [HON]. To the limit of my strength, I promise to protect Queen Rahna [HON]! -->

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
<!-- lit: What? Myos of Tofa has, at last, moved his troops, you say?!
‖ [smug] … This has started to become interesting. That would be so, would it not, Pamela? [ARC] -->
**Pamela1:** {pause 16}はっ､シグルド公子の軍は
逃亡兵の集まりとはいえ､
あなどれぬ力をもっております‖‖

マイオス公が引きつけてくだされば
われらのシレジア攻略もたやすいかと
<!-- lit: [POL] Yes, sir! Young Lord Sigurd's army, although it is a gathering of deserters, has a strength that is not to be despised [ARC].
‖ If Duke Myos {-kou} would draw them in [HON], our capture by assault of Silesse too will be easy, I think. -->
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
<!-- lit: [ARC] Mm, with Grannvale too, a secret pact has already been made.
‖ Young Lord Andre's reinforcements too will arrive soon, I imagine.
‖ [smug] … Pamela, the day I become king of Silesse is not so far off, either, I suppose. -->
**Pamela1:** {pause 16}おおせのとおり･･･
<!-- lit: As you say [HON]… -->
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
<!-- lit: [POL] Oh, this is Lord Andre! At last you have come for me, have you?
‖ Hoh, as expected, magnificent… as one would expect of Yngvi's bow knight legion, indeed. -->
**Andre:** {pause 16}ふふふ･･･わがユングヴィ家も
父は死に､姉は逆賊に荷担した
‖‖

いまやこの私がユングヴィの当主として
弓騎士団を率いている
‖

このバイゲリッターさえあれば
天馬騎士などおそるるにたりん
まあ､安心して見ておられよ{wait_press}
<!-- lit: [ARC] [smug] … Our Yngvi house too, Father is dead, my elder sister sided with the arch-traitors.
‖ Now I, as head of Yngvi, am leading the bow knight knightly order.
‖ If only I have this Beigeritter, Air Knights and the like are not to be feared. Well, rest at ease and watch [HON]. -->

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
<!-- lit: So Tofa has fallen, has it… [wry] The foolish younger brother {contempt}, not knowing even that he became my [ARC] discarded piece {idiom: pawn}, a pitiable fellow.
‖ Good, Pamela, now is the chance. Leading the Air Knight knightly order, sortie [ARC]!
‖ Before Sigurd comes rushing as reinforcements, capture Silesse Castle by assault! -->
**Pamela1:** {pause 16}はっ､おまかせを！
<!-- lit: [POL] Yes, sir! Leave it [HON] to me! -->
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
<!-- lit: [POL] Rahna-sama, from Zaxon Pamela's company has come out. It is heading [HON] for this castle! -->
**Rahna:** {pause 16}え！？　それは本当ですか！
･･･ダッカー公が
ついに本性をあらわしたのですね{wait_press}
<!-- lit: [POL] Eh?! Is that true?! … Duke Decair {-kou}, at last, has shown his true nature, has he. -->
**Manya1:** {scroll_all}
ご安心ください､
パメラ隊は､わが隊がおさえます
<!-- lit: [POL] Please be reassured [HON]. As for Pamela's company, my [ARC] own company will hold it in check. -->
**Rahna:** {pause 16}マーニャ､大丈夫ですか
パメラは恐ろしい天馬騎士だと
きいていますが{wait_press}
<!-- lit: [POL] Manya, are you all right? Pamela, a fearsome Air Knight, I hear, but… -->
**Manya1:** {scroll_all}
はい､たしかに
あなどれぬ力をもっています
‖

しか⅛し､私とて
シレジア四天馬騎士の一人
決してぶざまな戦いはしません\
<!-- lit: [POL] Yes, certainly. She has a strength that is not to be despised [ARC].
‖ But even I, one of the Four Air Knights of Silesse, will never fight an unsightly fight. -->
**Rahna:** {pause 16}ごめんなさいね､マーニャ
あなたのきもちを知りながら･･･
私は･･･{wait_press}
<!-- lit: I'm sorry, Manya. Even while knowing your {neutral} feelings… I… -->
**Manya1:** {scroll_all}
私はこういう生き方しか⅛できないのです
･････ラーナ様､
どうか気になさらないで下さい‖

では､行ってまいります
マーニャ隊､出撃せよ！
<!-- lit: [POL] I can only live in this way. … Rahna-sama, please do not mind [HON].
‖ Well then, I will go and come back [HON]. Manya's company, sortie [ARC]! -->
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
<!-- lit: Pamela, it's been a while. {feminine} You {neutral} and I, together as knights, were a pair who went through training, but
‖ that we would end up fighting, I never thought. -->
**Pamela1:** {pause 16}マーニャか･･･
滅びるとわかっている王妃に
いつまでも忠誠を誓うおろかものめ‖‖

シレジア四天馬騎士のトップは
きさまをたおして､この私がいただく
悪く思うなよ‖
<!-- lit: [RUD] Manya, is it… A fool {contempt} who swears fealty forever to a queen known to perish.
‖ The top of the Four Air Knights of Silesse, having defeated you {contempt}, I will take. Don't think ill of me. -->

**Manya1:** おろかなのは､あなたの方だわ
でも､これも運命なら仕方がありません
‖

わか⅛りました
共にシレジアの騎士として
恥ずか⅛しくない戦いをしましょう\
<!-- lit: The foolish one is you {neutral}. {feminine} [POL] But, if this too is fate, it cannot be helped.
‖ I understand. Together, as knights of Silesse, let us fight a fight we need not be ashamed of. -->
**Pamela1:** {pause 16}ふっ､あいかわらず甘いやつ･･･
<!-- lit: [CAS] [wry] As soft as ever, that fellow… -->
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
<!-- lit: [wry] Silesse's Pegasus company and the like, are nothing at all…
‖ Good, while we are at it, with my [ARC] company I will bring down Silesse.
‖ Pamela, your {direct} company, crossing the mountains, in one go capture Tofa Castle by assault [ARC]. -->
**Pamela1:** {pause 16}承知した！
<!-- lit: Understood [HON]! -->
{wait_press}

#### `ManyaDeathRahnaResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Rahna
<!-- direction: Rahna on the right over the throne-room backdrop. -->
{font_0}えっ､マーニャが戦死した！
ああ､なんということ･･･
マーニャ､ごめんね､許して･･･{wait_press}
<!-- lit: Eh? Manya has died in battle! Ah, what a thing… Manya, I'm sorry, forgive me… -->

#### `ManyaDeathLewynResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Lewyn
{font_0}なに､マーニャが死んだ！？
･･･そ､そんなバカな！！
<!-- lit: What? Manya has died?! … Th-that's ridiculous!! -->
{wait_press}

#### `ManyaDeathErinysResponse`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Erinys
{font_0}え？　お姉さまが･･･
うそっ､そんなこと信じられない！
‖

あのお姉さまが戦死だなんて
まさかそんなことが･･･
<!-- lit: Eh? Elder sister {-sama}…? No way, such a thing, I can't believe it!
‖ That elder sister {-sama}, dying in battle, no way, such a thing… -->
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
<!-- lit: Silesse has fallen, has it. With this, our role too is finished. We return home to Grannvale! -->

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
<!-- lit: [RUD] What? The Sailane army is heading for this castle, you say? Damn, the traitors {contempt}!!
‖ You {coarse} lot, don't be dawdling, take up the castle's defense. Don't you let them {contempt} get close! -->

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
<!-- lit: [smug] … So Silesse Castle has at last fallen into my [ARC] hand, has it.
‖ Good, to the south of the Silesse River, send wind mages and solidify the defense [ARC].
‖ And, Donovan, you {contempt} lead the axemen and occupy Silesse.
‖ However, don't kill Queen Rahna. That woman is an important hostage, you see. -->
**Donovan:** {pause 16}へい､おまかせを
<!-- lit: Yes, sir. Leave it [HON] to me. -->
{wait_press}

#### `ZaxonSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Rahna
@right CivilianYoungWoman
<!-- direction: Rahna on the left, a young woman civilian on the right. -->
**Rahna:** {font_0}は､はやく､あなたたちは逃げるのです！
<!-- lit: [POL] Q-quickly, you {neutral} all are to flee! -->
**CivilianYoungWoman:** {pause 16}でも､ラーナ様は･･･
<!-- lit: But, Rahna-sama… -->
{wait_press}
**Rahna:** {scroll_all}
私のことはいいの！　さ､早く！！
<!-- lit: As for me, it's fine! {feminine} Now, quickly!! -->
@swap right CivilianYoungMan
みんな！
ラーナ様のおっしゃるとおりにしよう
さあ､逃げるんだ！{wait_press}
<!-- lit: Everyone! Let's do just as Rahna-sama says [HON]! Come now, we flee! -->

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
<!-- lit: [RUD] What? The citizens {contempt} of Silesse have run off, you say?!
‖ Damn, them {contempt}, playing the fool. You {coarse} lot, never mind it, go slaughter them to the last.
‖ Don't you let a single one escape. -->
‖

@left Rahna
<!-- direction: Rahna on the left. -->
待って下さい！
あの人たちはただの市民です
‖

私はどうなってもかまいませんが､
彼らだけは助けて下さい
<!-- lit: [POL] Please wait! Those people are merely citizens.
‖ As for me, no matter what becomes of me I do not mind, but those people alone, please save. -->
**Donovan:** {pause 16}そうはいかねぇよ
ダッカー様にさからえばどうなるか
たっぷりと教えてやるぜ{wait_press}
<!-- lit: [CAS] It can't go that way, you know. What happens if one defies Decair-sama, I will teach you thoroughly. -->
**Rahna:** {scroll_all}
ああ･･･
<!-- lit: Ah… -->
{wait_press}

#### `ZaxonSpawn4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Lamia
<!-- direction: Decair on the left, Lamia on the right. -->
**Decair:** {font_0}フフフ･･･
ドノバンめ､なかなかやりおるわ
<!-- lit: [smug] … That Donovan {contempt}, he does quite well [ARC], I'd say. -->
**Lamia:** {pause 16}どうしようもない悪党だねぇ
あんたらのやり方をみてると
ヘドがでるよ{wait_press}
<!-- lit: [CAS] What hopeless villains you are, huh. Seeing your {blunt} lot's way of doing things, it makes me vomit. -->
**Decair:** {scroll_all}
そういう貴様らも金のためには
相手かまわず殺しまくる
殺人者の集団だろうが‖

地獄のレイミアとはよく言ったものよ
<!-- lit: You {contempt} lot, who are such too, for the sake of money, kill indiscriminately, regardless of the opponent, a group of murderers, are you not?
‖ "Lamia of Hell," it was well said indeed. -->
**Lamia:** {pause 16}ほほほ､これはほめ言葉をありがとよ
ところで今度の仕事はなんだい？
<!-- lit: [CAS] [gloating] Thanks for the compliment. By the way, what's the job this time? -->
{wait_press}
**Decair:** {scroll_all}
とりあえず､この城を守ってくれ
シグルドの手勢が
攻めてくるかもしれんのでな\
<!-- lit: For now, guard this castle. Sigurd's troops at hand may come attacking, you see. -->
**Lamia:** {pause 16}なんだい､そんなことか
あーあ､つまらないねぇ
‖‖

おい､みんな､こんどの仕事は
敗残兵がりだとよ
城のまわりで好きにたむろしてな！{wait_press}
<!-- lit: [CAS] What, is it just that? Aah, how boring.
‖ Hey, everyone, as for this time's job, it's defeated-soldier hunting, he says [SAY]. Loiter around the castle as you like! -->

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
<!-- lit: What?! Silesse, by the traitors {contempt} of Sailane, has been taken back, you say?!
‖ That Donovan {contempt}, what on earth was he doing [ARC]? -->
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
<!-- lit: Damn, there's no help for it. Order [ARC] Lamia to sortie! Them {contempt}, you must not let come near this castle [ARC]! -->

#### `Piece_PamelaChargeOrder`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Decair -->
{font_0}パメラ隊にも
シグルド軍を追撃せよと伝えよ
こうなれば総力戦しかあるまい！{wait_press}
<!-- lit: To Pamela's company too, tell [ARC] them to pursue [ARC] Sigurd's army! If it comes to this, there can be nothing but all-out war, I suppose [ARC]! -->

#### `LamiaCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ダッカーめ､なにをあわてている
みんな､いくよ
腹ごなしにちょうどいいやね{wait_press}
<!-- lit: [CAS] That Decair {contempt}, what is he flustered about? Everyone, we're going. It's just right for working off a meal, isn't it. -->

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
<!-- lit: [POL] Rahna-sama, were you unharmed [HON]?! The reinforcements being late, I am sorry [HON]. -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: [POL] No, Sigurd-sama. You have done well to come [HON].
‖ Only because I am unreliable, having let many die, I cannot help but regret it.
‖ Especially Manya's matter is painful, and… -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちます
‖

私としても､ダッカー公だけは
許す気になれません
‖

どうか､ザクソンへの進撃を
お許し下さい
<!-- lit: [POL] Rahna-sama, please, do not lose heart [HON]; the enemy to be avenged of Manya-dono, I will strike down.
‖ I too, Duke Decair {-kou} alone I cannot bring myself to forgive.
‖ Please, the advance on Zaxon, grant me permission [HON]. -->
**Rahna:** {pause 16}ダッカー公は､なんの罪もない市民達を
あんなひどい目にあわせました
彼はただの殺人者です‖‖

罰を受けるのは当然だと思います
<!-- lit: [POL] Duke Decair {-kou}, to citizens without any guilt at all, did such terrible things (made them meet such terrible treatment). He is merely a murderer.
‖ That he receive punishment is natural, I think. -->
‖

**Sigurd:** わか⅛りました
では今からザクソン攻略にむかいます
どうか心安らかにお待ち下さい\
<!-- lit: [POL] Understood. Then, from now, toward the capture by assault of Zaxon I will go. Please wait with a peaceful mind [HON]. -->
**Rahna:** {pause 16}シグルド様こそ､無理をなさらずに
ザクソン攻略が無事におわったら
そのときまた､お会いしましょうね{wait_press}
<!-- lit: [POL] Sigurd-sama indeed, do not overexert yourself [HON]. If the capture by assault of Zaxon ends safely, then, again, let us meet [HON], shall we. -->

### Seize Silesse: If Decair Is Dead
<!-- trigger: Seize: Silesse; if Decair is dead -->

#### `SilesseSeizedDecairDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}ラーナ様､ご無事でしたか！
援軍がおくれて､申し訳ありません
<!-- lit: [POL] Rahna-sama, were you unharmed [HON]?! The reinforcements being late, I am sorry [HON]. -->
**Rahna:** {pause 16}いいえ､シグルド様
よく来てくださいました
‖‖

私がたよりないばか⅛りに､
多くのものを死なせてしまい
悔やまれてなりません‖

特にマーニャのことは辛くて･･･
<!-- lit: [POL] No, Sigurd-sama. You have done well to come [HON].
‖ Only because I am unreliable, having let many die, I cannot help but regret it.
‖ Especially Manya's matter is painful, and… -->
‖

**Sigurd:** ラーナ様､どうか気を落とされずに､
マーニャ殿のかたきは私が討ちました
‖

お許しも得ずに勝手に兵を進めたことは
おわびいたします
<!-- lit: [POL] Rahna-sama, please do not lose heart [HON]; the enemy to be avenged of Manya-dono, I have struck down.
‖ That, without even obtaining your permission [HON], I advanced troops on my own authority, I apologize for [HON]. -->
**Rahna:** {pause 16}そんなことはいいのです
シグルド様には
本当に感謝してるのですよ‖‖

ザクソン城には､
私も後からまいります
その時また､お会いしましょうね{wait_press}
<!-- lit: [POL] That is fine. To Sigurd-sama, I am truly grateful, you know.
‖ To Zaxon Castle, I too will come later [HON]. At that time, again, let us meet [HON], shall we. -->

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
<!-- lit: [POL] Sigurd-sama, Rahna-sama is here [HON]. -->
‖

@swap left Rahna
<!-- direction: Oifey's portrait unloads and Rahna's replaces it on the left. -->
シグルド様､激しい戦いでしたね
おケガはありませんか
<!-- lit: [POL] Sigurd-sama, it was a fierce battle, wasn't it. Are you not injured [HON]? -->
**Sigurd:** {pause 16}はい､なんとか無事に
<!-- lit: [POL] Yes, somehow unharmed. -->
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
<!-- lit: [POL] Sigurd-sama, if possible, just as you are, at this Zaxon Castle, could you not remain stationed [HON]?
‖ Duke Lombard of Grannvale, with a great army, has overcome Rubeck Castle, east of Zaxon.
‖ The people of Silesse, whether it will become a war with Grannvale, are worried. -->
**Sigurd:** {pause 16}ラーナ様､ランゴバルトの軍団は
我々を討伐する為に遠征してきたのです
‖‖

私は､世話になったシレジアの人々を
戦火に巻き込みたくはありません
‖

ただちに､この城から討って出て､
ランゴバルトと決着をつけるつもりです
<!-- lit: [POL] Rahna-sama, Lombard's legion has come on an expedition in order to subjugate us.
‖ I do not want to drag the people of Silesse, to whom I owe care, into the fires of war.
‖ Immediately, sallying out from this castle, I intend to settle things with Lombard. -->
‖

**Rahna:** それは無謀です
とても勝てるとは思えません
<!-- lit: [POL] That is reckless. I cannot think at all that you could win. -->
**Sigurd:** {pause 16}こちらから行かなければ､
彼らが攻め込んでくるだけのこと
ラーナ様､もう時間がないのです{wait_press}
<!-- lit: If we do not go from here, it is just that they will come attacking. [POL] Rahna-sama, there is no time left anymore. -->
**Rahna:** {scroll_all}
そうですか､悲しいことですね･･･
<!-- lit: [POL] Is that so, it is a sad thing, isn't it… -->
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
<!-- lit: [POL] Rahna-sama, for this past year, to me you {neutral} seemed like a real mother, and truly they were days of a rested heart.
‖ I, when young, lost my mother and grew up not knowing a mother's affection, but
‖ in this Silesse, for the first time, that warmth I feel as though I came to know.
‖ Rahna-sama, please be well. Some day or other, that we can meet again, from my heart I wish. -->

**Rahna:** それは私もですよ､シグルド様
では､どうかご無事で､
無理をなさらずにね‖

ディアドラ様と再会できますよう､
心よりいのっています
<!-- lit: [POL] That is so for me too, you know, Sigurd-sama. Well then, please, safely [HON], do not overexert yourself [HON], won't you.
‖ So that you may meet Deirdre-sama again, from my heart I pray. -->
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
<!-- lit: [POL] Claude-sama, I am sorry [HON]. Having dragged even you {neutral} into this. -->
**Claude:** {pause 16}{font_0}いや､私こそ力になれなくて
すまないと思っています
‖‖

グランベルに戻って国王陛下に
真実を申し上げるつもりでしたが､
‖

レプトールたちに
先手を打たれてしまいました
今では私も反逆者の一人です‖
<!-- lit: [POL] No, it is rather I who, not being able to be of help, think I am sorry.
‖ To Grannvale, returning, to His Majesty the King, the truth I intended to tell [HON], but
‖ Reptor and his people had the first move taken against me. Now I too am one of the traitors. -->

**Sigurd:** {font_0}レプトールたちのやり方には
もう､がまんなりません
‖

この上は力ずくでもグランベルに行き
汚名をはらすつもりでいます
<!-- lit: [POL] As for the way of Reptor and his people, I can no longer bear it.
‖ This being so, even by force going to Grannvale, I intend to wipe away the stain on my name. -->
**Claude:** {pause 16}{font_0}いいえ､戦争はよくありません
苦しむのは力のない庶民です
シグルドどの､がまんするのです{wait_press}
<!-- lit: [POL] No, war is not good. The ones who suffer are the ordinary folk without power. Sigurd-dono, you are to endure. -->
**Sigurd:** {scroll_all}
{font_0}しか⅛しクロード様！
<!-- lit: But, Claude-sama! -->
**Claude:** {pause 16}{font_0}あなたのおきもちはわか⅛りますが､
すでに運命の扉は開かれた
‖‖

もはや私たちの力では
どうすることもできないのです
<!-- lit: [POL] Your {neutral} feelings [HON], I understand, but [PLN] the door of fate has already been opened.
‖ [POL] Now, by our strength, nothing at all can be done, you see. -->
{wait_press}

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel -->

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Azel
<!-- direction: Tailtiu on the left, Azel on the right. -->
**Tailtiu:** {font_0}アゼル､待ってよ
<!-- lit: Azel, wait, will you. -->
**Azel:** {pause 16}{font_0}ティルテュか､どうしたんだい？
<!-- lit: Tailtiu, is it? What happened? -->
{wait_press}
**Tailtiu:** {scroll_all}
少しきいてほしいことがあるの
<!-- lit: There's something I'd like you to listen to, a little. {feminine} -->
**Azel:** {pause 16}{font_0}えっ？　ボクにかい？
<!-- lit: Eh? To me? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}うん､いいでしょ
あなたとは幼なじみだし
‖

他にこんな話ができる人なんて
いないもの
<!-- lit: [CAS] Yeah, it's fine, right? You {neutral} and I are childhood friends, and
‖ someone else with whom one can have this kind of talk, there isn't, you see. {feminine} -->
**Azel:** {pause 16}{font_0}なんか深刻そうだな
いいよ､ボクで力になれることなら
話してみなよ{wait_press}
<!-- lit: [CAS] Somehow it seems serious. It's fine; if it's something I can be of help with, try telling me. -->
**Tailtiu:** {scroll_all}
{font_0}うん･･･わたしね､
‖

何もかんがえないで
クロード様についてきちゃったけど､
ほんとにこれでよかったのかな･･･\
<!-- lit: [CAS] Yeah… me, you see,
‖ without thinking about anything, ended up following Claude-sama, but, was it really right like this, I wonder… -->
**Azel:** {pause 16}{font_0}どうしてそんな事を思うんだい？
<!-- lit: Why do you think such a thing? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}だって､
みんなわたしに気をつかってるもの
‖

わたしの前では､
お父さまのことは話さないし･･･
<!-- lit: [CAS] Because, everyone is being considerate to me, you see. {feminine}
‖ In front of me, about Father {-sama}, they don't talk, and… -->
**Azel:** {pause 16}{font_0}そうか･･･､それでさみしいんだな
でも､みんなきみのことが好きなんだよ
‖‖

ただ､どう接していいのかわからないから
困っているんだと思う
‖

まあ､そのうちになれるさ
大丈夫だよ
<!-- lit: I see… so that's why you're lonely. But everyone likes you {familiar}, you know.
‖ It's just that, not knowing how they should treat you {familiar}, they are troubled, I think.
‖ Well, in time you'll get used to it. It'll be all right. -->
‖

**Tailtiu:** {font_0}うん･･･そうよね･･･
ありがとうアゼル､
なんだか元気が出てきちゃった\
<!-- lit: [CAS] Yeah… that's right, isn't it… {feminine} Thank you, Azel, somehow I've come to feel cheerful. -->
**Azel:** {pause 16}{font_0}ははは､ティルテュは元気が一番さ
‖‖

さみしいときは
いつでもボクが相手になるから
えんりょなしに言ってくれよ‖
<!-- lit: Hahaha, Tailtiu, being cheerful is the best.
‖ When you're lonely, any time I'll be your partner, so, without reserve, say so. -->

**Tailtiu:** {font_0}うん･･･ありがと
<!-- lit: [CAS] Yeah… thanks. -->
{wait_press}

### Talk Edain-Jamke; Edain-Midir; Edain-Azel: Edain and the Brave Bow
<!-- trigger: Talk: Edain → Jamke, Midir or Azel; only if married to him -->

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Jamke
<!-- direction: Edain on the left, Jamke on the right. -->
**Edain:** {font_0}ジャムカ､この弓を使ってください
<!-- lit: [POL] Jamke, please use this bow. -->
**Jamke:** {pause 16}これは､勇者の弓だな
俺がもらっても､いいものなのか？
<!-- lit: This is the Brave Bow, isn't it. Is it a thing it's all right for me to receive? -->
{wait_press}
**Edain:** {scroll_all}
あなたに持っていてもらいたいのです
‖

シレジアの天馬騎士は恐ろしい敵
でもこの弓なら､
あなたを守ってくれるでしょう\
<!-- lit: [POL] I want to have you {neutral} keep it.
‖ The Air Knights of Silesse are fearsome enemies. But if it is this bow, it will probably protect you {neutral}. -->
**Jamke:** {pause 16}ありがとう､エーディン
この弓をおまえと思って､大事にするよ
戦いが終わったら､ゆっくり会おう{wait_press}
<!-- lit: Thank you, Edain. Thinking of this bow as you {direct}, I'll treasure it. When the battle is over, let's meet at leisure. -->
**Edain:** {scroll_all}
ジャムカ･･････
あなたの無事をいのっています
<!-- lit: Jamke… [POL] I am praying for your {neutral} safety. -->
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
<!-- lit: [POL] This is the Brave Bow, isn't it. Is it all right even if I receive it? -->
{wait_press}
**Edain:** {scroll_all}
ええ､あなたのために買いました
シレジアの天馬騎士は恐ろしい敵
‖

この弓ならば､
きっとあなたを守ってくれます
<!-- lit: [POL] Yes, I bought it for you {neutral}. The Air Knights of Silesse are fearsome enemies.
‖ If it is this bow, it will surely protect you {neutral}. -->
**Midir:** {pause 16}エーディン様､私はまだ､
ゆめを見ているような気がします
‖‖

こうなることをずっと
ゆめみていましたから
<!-- lit: [POL] Edain-sama, I still have the feeling that I am seeing a dream.
‖ That it would become like this, all along, I had been dreaming of it, you see. -->
‖

**Edain:** わたしも同じゆめをみていました
本当はさみしかったのです
ずっとあなたを待っていたのに･･･‖

ミデェール､かならず無事で戻って､
そしてわたしをエーディンと呼んで､
あなたのために､いのっています{wait_press}
<!-- lit: [POL] I too was dreaming the same dream. In truth I was lonely. All along I was waiting for you {neutral}, and yet…
‖ Midir, without fail, return safely, and then call me Edain. For you {neutral}, I am praying. -->

#### `EdainAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Azel
<!-- direction: Edain on the left, Azel on the right. -->
**Edain:** {font_0}アゼル､気を付けてね
<!-- lit: Azel, be careful, okay. -->
**Azel:** {pause 16}{font_0}うん､エーディンもね
<!-- lit: [CAS] Yeah, Edain too, okay. -->
{wait_press}
**Edain:** {scroll_all}
{font_0}でも､なんだか不思議･･･
あなたとこんな事になるなんて
思ってもみなかった\
<!-- lit: But, somehow it's strange… That it would become like this with you {neutral}, I never even thought. -->
**Azel:** {pause 16}{font_0}ボクが年下だから？
<!-- lit: Is it because I'm younger? -->
{wait_press}
**Edain:** {scroll_all}
{font_0}ううん､そうじゃないけど･･･
<!-- lit: Uh-uh, it's not that, but… -->
**Azel:** {pause 16}{font_0}ボクだって信じられない
‖‖

エーディンが
ボクの妻になってくれたなんて､
なんだかゆめを見ているみたいだ‖
<!-- lit: Even I can't believe it.
‖ That Edain became my wife, no less, it's as if I'm seeing a dream somehow. -->

**Edain:** {font_0}えっ､どうして？
あなたとわたしじゃおか⅛しい？
<!-- lit: Eh? Why? You {neutral} and I, is it strange? -->
**Azel:** {pause 16}{font_0}エーディンは
ボクにはまぶしすぎたから･･･
‖‖

初めてきみを見たとき､
ボクはまだ子供だったけど
むねがドキドキして止まらなかった‖

その日からずっと､
きみの事だけを想っていた･･･
<!-- lit: Because Edain was too dazzling for me…
‖ The first time I saw you {familiar}, I was still a child, but my heart pounded and would not stop.
‖ From that day on, all along, I was thinking only of you {familiar}… -->
‖

**Edain:** {font_0}ふふっ､アゼルったら
<!-- lit: [amused] Azel, honestly. -->
**Azel:** {pause 16}{font_0}なんだか恥ずか⅛しいや･･･
あ､そうだ､これをあげる
‖‖

これはレスキューの杖と言って
遠くにいる人を
そばに呼び戻す事ができるそうだ‖

きみになら使えると思う
<!-- lit: [CAS] Somehow I'm embarrassed… Ah, that's right, I'll give you this.
‖ This, called a Rescue staff, can call a person who is far away back to one's side, I hear [SAY].
‖ If it's you {familiar}, I think you can use it. -->
‖

**Edain:** {font_0}アゼル､わたしは幸せです
あなたは誰よりもやさしい人
わたしの宝だもの･･･{wait_press}
<!-- lit: [POL] Azel, I am happy. [PLN] You {neutral} are a person kinder than anyone. Because you are my treasure… {feminine} -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude -->

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Claude
<!-- direction: Silvia on the left, Claude on the right. -->
**Silvia:** {font_0}こんにちは､神父様
<!-- lit: Hello, Father (cleric). -->
**Claude:** {pause 16}あれ､あなたは？
<!-- lit: Huh? You {neutral}? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}シルヴィアでぇーす
<!-- lit: [POL] It's Silvia! -->
**Claude:** {pause 16}{font_0}シルヴィアさん？
でもどうしたのですか
山賊にでもおそわれたのですか{wait_press}
<!-- lit: [POL] Silvia-san? But what happened? Were you attacked by brigands or something? -->
**Silvia:** {scroll_all}
{font_0}どして？
<!-- lit: [CAS] Why? -->
**Claude:** {pause 16}{font_0}あのー､言いにくいのですが
下着のままですよ･･･
<!-- lit: [POL] Um, it is hard to say, but you are still in underwear… -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}えーっ､やだぁー神父様､
もしか⅛して踊り子見たことないの？
‖

これはあたしの衣装よ
神父様のローブみたいなもの
<!-- lit: [CAS] Eeh?! No way, Father (cleric), could it be you've never seen a dancer? {feminine}
‖ This is my costume. It's something like Father (cleric)'s robe. -->
**Claude:** {pause 16}{font_0}はぁ､そうですか･･･
でもさむくはありませんか？
<!-- lit: [POL] [sigh] I see… But aren't you cold? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ううん､これでも熱いくらいよ
あたし､心がもえてるのっ
<!-- lit: [CAS] Uh-uh, even like this, it's at the level of being hot. I, my heart is burning! {feminine} -->
**Claude:** {pause 16}踊るのがそんなに楽しいのですか？
<!-- lit: [POL] Is dancing that enjoyable? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うん！　踊るの大好き！！
<!-- lit: [CAS] Yeah! I love dancing!! -->
**Claude:** {pause 16}{play_sfx2b $E2}{font_0}そうですか･･･あなたのご両親は？
<!-- lit: [POL] I see… And your {neutral} parents [HON]? -->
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
<!-- lit: [CAS] I'm an orphan. {feminine} When I was small, picked up by the boss, I was trained in dancing.
‖ But, that guy was such a terrible guy, you know. Whenever anything happened, he'd hit me with a whip.
‖ Having had enough of it, a year ago I ended up running away. -->
**Claude:** {pause 16}{font_0}そうですか･･･ひどい話ですね
‖‖

私の妹も生きていれば
ちょうどあなたくらいになりますから
ひと事とは思えません‖
<!-- lit: [POL] I see… that is a terrible story, isn't it.
‖ My younger sister too, if she were alive, would be just about your {neutral} age, so I cannot think it someone else's affair. -->

**Silvia:** 神父様に妹が？
<!-- lit: Father (cleric) has a younger sister? -->
**Claude:** {pause 16}{font_0}ええ､まだ赤んぼうのころに
さらわれたのです
‖‖

ずっとさがし続けたのですが
未だに見つか⅛りません･･･
<!-- lit: [POL] Yes, when she was still a baby, she was kidnapped.
‖ All along I kept searching, but she has not been found even now… -->
‖

**Silvia:** {font_0}ふーん･･･神父様の妹なら公女様か
･･･あたしなんかとちがって
上品で美しい人なんだろうな･･･\
<!-- lit: [CAS] Hmm… if she's Father (cleric)'s younger sister, then a duke's daughter {-sama}? … Unlike the likes of me, she must be a refined and beautiful person, I bet… -->
**Claude:** {pause 16}{font_0}いいえ､あなたは美しい方です
それに気品もあります
私にはわか⅛りますよ{wait_press}
<!-- lit: [POL] No, you {neutral} are a beautiful person [HON]. And besides, there is dignity too. As for me, I understand, you know. -->
**Silvia:** {scroll_all}
{font_0}えっ･･･ホント･･･神父様
<!-- lit: Eh… Really… Father (cleric). -->
**Claude:** {pause 16}はい､私はうそは言いません
<!-- lit: [POL] Yes, as for lies, I do not tell them. -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}うれしい･･･
そんなこと言われたの初めてだから･･･
なんか不思議なきもち･･･‖

あれ､涙も出てきちゃった･･･
あたし､どうしたんだろ･･･
<!-- lit: [CAS] I'm happy… because it's the first time I've been told such a thing… somehow a strange feeling…
‖ Huh, tears have even come out… What's wrong with me, I wonder… -->
{wait_press}

### Talk Lewyn-Sigurd; Erinys-Lewyn; Erinys-Silvia
<!-- trigger: Talk: Lewyn → Sigurd; Erinys → Lewyn (if unmarried), both after Silesse is seized; Within 1 tile: Erinys and Silvia, if Lewyn lives and none are married -->

#### `LewynSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lewyn
@right Sigurd
<!-- direction: Lewyn on the left, Sigurd on the right. -->
**Lewyn:** {font_0}シグルド､世話をかけるな
<!-- lit: Sigurd, I'm causing you trouble. -->
**Sigurd:** {pause 16}{font_0}レヴィンか
マーニャのことはすまなかったな
‖‖

まさかユングヴィの弓騎士団が
来ているとは思わなかった
<!-- lit: Lewyn, is it. I'm sorry about Manya.
‖ That Yngvi's bow knight knightly order would be coming, I never thought. -->
‖

**Lewyn:** {font_0}いや､悪いのは俺の方さ･･･
俺があますぎたんだ
‖

母上を助けて国を守るべきだったのに
逃げ出してしまって
‖

マーニャは俺の身代わりになって
死んだようなものだ･･･
<!-- lit: No, the one at fault is me… I was too naive.
‖ I should have helped Mother {-ue} and protected the country, and yet, I ran off.
‖ Manya became my substitute and died, as good as… -->
**Sigurd:** {pause 16}{font_0}そう自分を責めないほうがいい
マーニャの死をムダにしないためにも
ラーナ様を大事にすることだ{wait_press}
<!-- lit: It is better not to blame yourself like that. Even for the sake of not wasting Manya's death, cherishing Rahna-sama is what you should do. -->
**Lewyn:** {scroll_all}
{font_0}ああ､わかっているさ
そんなことくらい
<!-- lit: Yeah, I understand, you know. Even that much. -->
**Sigurd:** {pause 16}{font_0}それならいいが･･･
あっ､それとレヴィン､
‖‖

ラーナ様には
もう会いに行ったのだろうな
大事なことだから忘れるなよ{wait_press}
<!-- lit: If that's so, good, but… Ah, and then, Lewyn,
‖ to Rahna-sama, you have already gone to meet her, I suppose. It is an important matter, so don't forget. -->

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Lewyn
<!-- direction: Erinys on the left, Lewyn on the right. -->
**Erinys:** {font_0}レヴィン様･･･
<!-- lit: Lewyn-sama… -->
**Lewyn:** {pause 16}{font_0}･･･フュリー･･･
すまない､どうか許してくれ･･･
<!-- lit: … Erinys… I'm sorry, please forgive me… -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}レヴィン様はマーニャ姉様のことが･･･
<!-- lit: Lewyn-sama, Elder sister {-sama} Manya's matter is… -->
**Lewyn:** {pause 16}{font_0}ああ･･････
<!-- lit: Ah… -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}やっぱり･･･､ごめんなさい
わたし､何も知らなくて･･･
<!-- lit: As I thought… I'm sorry. I, not knowing anything… -->
**Lewyn:** {pause 16}{font_0}フュリー､ちがうんだ
確かに若いころは
マーニャにあこがれていた‖‖

でも今はちがう､今はおまえが･･･
<!-- lit: Erinys, that's not it. Certainly, in my younger days, I admired Manya.
‖ But now it's different, now, you {direct}… -->
‖

**Erinys:** {font_0}え！？･･･
<!-- lit: Eh?! … -->
**Lewyn:** {pause 16}{font_0}おまえが好きだ･･･
<!-- lit: I like you {direct}… -->
{wait_press}

#### `ErinysSilviaAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Erinys
<!-- direction: Silvia on the left, Erinys on the right. -->
**Silvia:** {font_0}ねぇ､ちょっとフュリー
もしか⅛してあなた
レヴィンのこと､好きなの？\
<!-- lit: [CAS] Hey, just a moment, Erinys. Could it be that you {neutral}, as for Lewyn, like him? {feminine} -->
**Erinys:** {pause 16}{font_0}えっ！　･･･わたしは･･･そんな･･･
ただ､レヴィン王子は
シレジアにとって大切な方だし･･･{wait_press}
<!-- lit: Eh?! … I… that kind of… It's just that Prince Lewyn is, for Silesse, an important person [HON], and… -->
**Silvia:** {scroll_all}
{font_0}あっそう､
じゃあ､わたしとレヴィンが
付き合ってもいいのね\
<!-- lit: [CAS] Oh, is that so? Well then, it's all right too if Lewyn and I go out together, isn't it. {feminine} -->
**Erinys:** {pause 16}{font_0}え､えぇ､べつにかまわないけど･･･
<!-- lit: Y-yes, I don't particularly mind, but… -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ホントに～？
無理してんじゃないの？
<!-- lit: [CAS] Really~? Aren't you forcing yourself? -->
**Erinys:** {pause 16}{font_0}む､無理なんか⅛してないわ
どうして私が
無理なんか⅛しなくちゃいけないの{wait_press}
<!-- lit: [CAS] I'm n-not forcing myself or anything. {feminine} Why would I have to force myself or anything? -->
**Silvia:** {scroll_all}
{font_0}べっつに～､　それならいいんだけど
じゃあ私がもらっちゃうわよ
レヴィンさ･･･\
<!-- lit: [CAS] Not particularly~, if that's so it's fine, but. Then I'll go ahead and take him, you know. {feminine} Lewyn-sa… -->
**Erinys:** {pause 16}{font_0}あっ･･･でもね､
シレジア王妃になる人は
ラーナ様のような気品がなくてはね･･･{wait_press}
<!-- lit: Ah… but, you know, the person who becomes queen of Silesse, unless she has dignity like Rahna-sama's, you know… -->
**Silvia:** {scroll_all}
{font_0}あたしじゃダメだって言うの！？
失礼しちゃうわ！
<!-- lit: [CAS] Are you saying that I won't do?! {feminine} How rude of you! {feminine} -->
**Erinys:** {pause 16}{font_0}え･･･､そんな･･･
<!-- lit: Eh… that kind of… -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}ふんっ､いいわよ！
あたし､負けないからねっ
<!-- lit: [CAS] [scornful] Fine! I won't lose, you know! {feminine} -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Erinys:** {font_0}･････････
<!-- lit: … -->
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
<!-- lit: [POL] Mother {-ue}, were you unharmed [HON]? Hearing that Silesse had been brought down, I was worried, you know. -->
**Rahna:** {pause 16}レヴィン､よく来てくれました
あなたもようやく
約束が守れる大人になったようですね‖‖

それもみなシグルド様のおかげか⅛しら
<!-- lit: [POL] Lewyn, you have done well to come for me. You {neutral} too, at last, seem to have become an adult who can keep a promise, don't you.
‖ I wonder if that too is all thanks to Sigurd-sama. {feminine} -->
‖

**Lewyn:** やだなぁ､母上
それじゃあまるで
私が子供みたいじゃないですか‖

シグルド公子とは
そんなに年もかわらないのに
<!-- lit: [CAS] Oh no, Mother {-ue}. Then it's just as if I'm a child, isn't it?
‖ With Young Lord Sigurd, even in age there isn't so much difference, and yet. -->
**Rahna:** {pause 16}あなたとシグルド様とでは
大人と子供ほどのちがいがあります
‖‖

あなたもはやく
あの方のように立派になって
私を安心させて下さいね‖

もう､マーニャもいないのですから･･･
<!-- lit: [POL] Between you {neutral} and Sigurd-sama, there is a difference as great as between an adult and a child.
‖ You {neutral} too, quickly, become splendid like that person [HON] {=Sigurd}, and put me at ease, please.
‖ Because now, Manya is not here either… -->
‖

**Lewyn:** ･･･マーニャは
私の代わりに死んだようなものです
今度だけは私もまいりました‖

母上､これからは私が
マーニャに代わって母上をお守りします
‖

もう二度とおそばを離れるようなことは
いたしません
<!-- lit: [POL] … Manya, in my place, died, as good as. Just this time, I too was beaten [HON].
‖ Mother {-ue}, from now on, I, in Manya's place, will protect [HON] you.
‖ Never again will I do such a thing as leave your side [HON]. -->
**Rahna:** {pause 16}レヴィン･･･
あなたがそんな優しいことを
言ってくれるなんて･･･‖‖

でも､その言葉がきけただけで十分です
あなたはこれか⅛らも
シグルド様をお助けしなさい‖

あの方にはあなたの力が必要です
<!-- lit: [POL] Lewyn… that you {neutral} would say such a kind thing for me…
‖ But, just from having been able to hear those words, it is enough. From now on too, you {neutral}, help [HON] Sigurd-sama.
‖ To that person [HON] {=Sigurd}, your {neutral} strength is necessary. -->
‖

**Lewyn:** しか⅛しそれでは､母上は･･･
<!-- lit: But then, as for Mother {-ue}… -->
**Rahna:** {pause 16}いいのよ､レヴィン
‖‖

あなたは､風の聖戦士の末裔として
この世界を見定め､
正しい方向に導かねばなりません‖

いまこそ､
聖なる風の魔道書､フォルセティを
委ねるときなのでしょう‖

さあ､レヴィン､お受けなさい
<!-- lit: It's all right, Lewyn. {feminine}
‖ [POL] You {neutral}, as a scion of the wind holy warrior, must discern this world and lead it in the right direction [ARC].
‖ Now is precisely the time, I suppose, to entrust to you the holy wind tome, Forseti.
‖ Now then, Lewyn, receive it [HON]. -->
‖

**Lewyn:** これが･･･
わが王家に伝わるフォルセティ･･･
ああっ､この力は･･･この暖かさは･･･\
<!-- lit: This is… Forseti, handed down in my [ARC] royal house… Ah, this power… this warmth… -->
**Rahna:** {pause 16}レヴィン､忘れてはなりません
風の聖戦士は､
風のごとく､おだやかに流れ､‖‖

世界を暖かい方向へと導くものです
決して戦うことが使命ではありませんよ
<!-- lit: [POL] Lewyn, you must not forget. The wind holy warrior, like [ARC] the wind, flows gently,
‖ and is one who leads the world in a warm direction. Fighting is by no means the mission, you know. -->
‖

**Lewyn:** はい､わかっています
それこそ私が最も望む生き方です
<!-- lit: [POL] Yes, I understand. That is precisely the way of life that I most desire. -->
**Rahna:** {pause 16}そうね､確かにあなたは
風の申し子かもしれない
‖‖

レヴィン･･･もう行きなさい
元気でね･･･ムチャはダメよ･･･
<!-- lit: That's right, certainly you {neutral} may be a child of the wind. {feminine}
‖ Lewyn… now go. Stay well… no recklessness, you hear… -->
‖

**Lewyn:** 母上･･･
<!-- lit: Mother {-ue}… -->
**Rahna:** {pause 16}はやく行って！
･･･おねがいだから･･･
<!-- lit: Go quickly! … I ask you, so… -->
{wait_press}
**Lewyn:** {scroll_all}
はい･･･では､母上もどうかお元気で
<!-- lit: [POL] Yes… then, Mother {-ue} too, please, be well [HON]. -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Rahna:** {pause 64}ああ･･････レヴィン･･･
<!-- lit: Ah… Lewyn… -->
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
<!-- lit: [POL] Ah, so you will save me [HON]. Thank you very much. -->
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
<!-- lit: Oh! Sigurd-sama's army has come to help [HON] us! Hm? Are you {blunt} a dancer?
‖ If you don't mind, won't you dance [HON] for us [ARC]?
‖ It is times like these [ARC]; [CAS] every day there is nothing fun, you know. -->
**Silvia:** {pause 16}{font_0}うん､いいよ！
わたしなんかの踊りで元気が出るなら
いくらでも踊ってあげる！‖‖

･･･じゃあ､いくよ！！
<!-- lit: [CAS] Yeah, sure! If the dancing of someone like me cheers you up, I'll dance for you as much as you want!
‖ …Then, here I go!! -->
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
<!-- lit: Yah! -->
{pause 100}\

#### `VillageWallbladeSilvia5`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Civilian2
@right Silvia
<!-- direction: A villager on the left, Silvia on the right. -->
**Silvia:** {font_0}ふぅ～､どう？
少しは楽しんでもらえた？
<!-- lit: [sigh] How was it? Did you enjoy it at least a little? -->
‖

<!-- speaker: Villager -->
**Civilian2:** {font_0}おぉ！　何てすばらしい踊りだ！
なんかこう､もう一回がんばろう！
って気がしてきたゾ！‖

ありがとう､お礼と言ってはなんだが
この魔法の剣をさしあげよう
きっとあんたを守ってくれるはずだ{wait_press}
<!-- lit: Oh! What a wonderful dance! [CAS] Somehow, like, I've started feeling like trying my best one more time! {emphatic}
‖ [PLN] Thank you; it is hardly much to call thanks, but I will present [HON] you with this magic sword. It should surely protect you {blunt}. -->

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
<!-- lit: [ARC] Magic too, just like weapons, has superiority and inferiority. Fire is strong against wind, wind is strong against thunder, and thunder is strong against fire.
‖ However, light and darkness are advantageous against all of those. Think well and fight. -->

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
<!-- lit: [ARC] Those who fully inherit a god's power are only direct descendants.
‖ Therefore, those who can use a god's items called holy relics are only direct descendants.
‖ However, if blood between members of the same kin mixes, the blood grows thick and one may also obtain a god's power.
‖ Yet, you see, that is forbidden as an abominable thing… -->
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
<!-- lit: [ARC] A god's blood possesses various powers.
‖ One becomes able to use high-level items, and moreover, ability increases as a warrior also become faster.
‖ Of course, that blood is inherited only by a limited few, though, you see. -->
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
<!-- lit: [ARC] The power of the Silesse royal house is wind, something given by the wind god Forseti.
‖ The power of the Velthomer ducal house is fire, something given by the fire god Vala.
‖ The power of the Frisia ducal house is thunder, something given by the thunder god Thor. -->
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
<!-- lit: [ARC] The power of the dark god Loptous is darkness; what can oppose this is only the holy power of the holy god Naga.
‖ And the one that inherits that power of Naga is only the Heim royal house of Grannvale. -->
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
<!-- lit: [ARC] Those who are direct descendants of a holy warrior, when they reach early childhood, have a holy mark appear somewhere on their body, it is said [SAY].
‖ Prince Kurth's princess {hime-sama; =Deirdre} too, by the holy mark on her forehead,
‖ was recognized as being a direct descendant of Saint Heim, so it is said [SAY]. -->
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
<!-- lit: [ARC] If Prince Kurth's princess {hime-sama; =Deirdre} has a child, that child is the heir of the Grannvale royal house.
‖ The power of Lord Arvis, who will become the princess's {hime-sama} husband, will probably grow ever greater. -->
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
<!-- lit: The bridge spanning the Tofa River is a drawbridge managed by the lord [HON], Myos-sama, you see.
‖ If it ends up raised, you cannot cross without the key.
‖ But if it's a dexterous person like a thief, they might be able to open the lock, you know. -->
{wait_press}

#### `Village1BridgeLowered`
<!-- box: macroMapDialogue (224px, 3 rows) -->

{set_text dialogueChapter04Village1Default}{scroll}

<!-- speaker: Villager -->
{font_0}･･･なんだ､
もう橋がかかってるじゃないか
どうして分かったんだ？{wait_press}
<!-- lit: [CAS] …What, the bridge is already down, isn't it. How did you know? -->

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
<!-- lit: [RUD] I wondered who it was, and it's Rahna's idiot son. {scornful} You {contempt} have come back, haven't you. -->
**Lewyn:** {pause 16}{font_0}おじ上には悪いが､死んでもらう
これもシレジアを守るためだ
<!-- lit: I am sorry to Uncle {-ue}, but I will have you die. This too is to protect Silesse. -->
{wait_press}

#### `LewynDecairBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Decair
@right Lewyn
<!-- direction: Decair on the left, Lewyn on the right. -->
**Decair:** {font_0}くっ･･･レヴィン･･･きさま･･･
<!-- lit: [gritted] …Lewyn… you {contempt}… -->
**Lewyn:** {pause 16}{font_0}ダッカー！　よくもマーニャを！！
貴様だけは､ただでは殺さん！
<!-- lit: Decair {yobisute}! How dare you do that to Manya!! You {contempt} alone, I will not kill [ARC] for nothing {idiom: without making you pay}! -->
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
<!-- lit: [smug] Erinys, is it. We met in a good place.
‖ That head, I will take. I'll make it a gift to bring to Duke Myos {-kou}. -->
**Erinys:** {pause 16}{font_0}そうはいかないわ､ディートバ
わたしはもう昔のフュリーじゃない
あなたにも負けないから！{wait_press}
<!-- lit: It won't go like that, Dithorba. {feminine} I am no longer the Erinys of the past. I won't lose to you {neutral} either! -->
**Dithorba:** {scroll_all}
{font_0}ふっ､
泣きむしフュリーが大きなことを！
笑わせるんじゃないわよ！！{wait_press}
<!-- lit: [wry] Crybaby Erinys, saying big things! Don't make me laugh!! {feminine} -->

#### `ErinysPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Erinys
<!-- direction: Pamela on the left, Erinys on the right. -->
**Pamela:** {font_0}あら､おまえはフュリーだね
帰っていたのかい
<!-- lit: Oh, you {direct} are Erinys, aren't you. Have you come back? -->
**Erinys:** {pause 16}{font_0}パメラ！！
よくもお姉さまを･･･許さないわ！
<!-- lit: Pamela!! How dare you do that to elder sister {-sama}… I won't forgive you! {feminine} -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふんっ､
ヒヨッコが生意気言うんじゃないよ！
‖

おまえもマーニャのもとへ送ってやるよ
覚悟するんだね！！
<!-- lit: [scornful] A fledgling shouldn't talk insolently!
‖ You {direct} too, I will send to Manya's side. Prepare yourself!! -->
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
<!-- lit: [POL] Why, Prince Lewyn, it has been a long time.
‖ Manya, I took care of [HON] for you. [gloating]… -->
**Lewyn:** {pause 16}{font_0}くっ､パメラ！！
きさまというヤツは･･･
<!-- lit: [gritted] Pamela!! Someone like you {contempt}… -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}ふっ､これもすべて､
レヴィン様がお悪いのです･･･
<!-- lit: [POL] [wry] This too, all of it, Lewyn-sama is at fault [HON]… -->
{wait_press}

### Battle Quotes: The Rest
<!-- trigger: Combat: anyone vs Kabeiri (range 1-2), Dithorba, Myos, Pamela, Donovan, Decair or Lamia; Zaxon's army vs Manya; Silesse's army vs Andre -->

#### `KabeiriBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Kabeiri
<!-- direction: Kabeiri on the right. -->
{font_0}うむむ･･･こんなはずでは･･･
<!-- lit: [torn] …It wasn't supposed to be like this… -->
{wait_press}

#### `DithorbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dithorba1
<!-- direction: Dithorba on the right. -->
我はシレジア
四天馬騎士の一人
ディートバなり‖

かわいそうだが死んでもらう！
<!-- lit: I [ARC], one of the Four Air Knights of Silesse, am [ARC] Dithorba.
‖ It is pitiful, but I will have you die! -->
{wait_press}

#### `MyosBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMyos
<!-- direction: Myos on the right. -->
反逆者どもめ！
その首､グランベルに
差し出してくれるわ！{wait_press}
<!-- lit: Traitors {contempt}! Those heads, I will hand over to Grannvale! -->

#### `ZaxonManyaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Manya1
<!-- direction: Mahnya on the right. -->
{font_0}ごめんね､あなたたちに
罪はないのだけれど･･･
<!-- lit: I'm sorry; you {neutral} all have no guilt, but… -->
{wait_press}

#### `PamelaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pamela1
<!-- direction: Pamela on the right. -->
{font_0}ふっ､ザコども､死ね！
<!-- lit: [RUD] [wry] Small fry, die! -->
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
<!-- lit: Gwahaha, they fall amusingly {idiom: effortlessly}.
‖ [CAS] It's just like catching dragonflies or something, isn't it. -->
{wait_press}

#### `DonovanBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueDonovan
<!-- direction: Donovan on the right. -->
{font_0}げへへ･･･しねや！
<!-- lit: [RUD] [leering] …Die! -->
{wait_press}

#### `DecairBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDecair
<!-- direction: Decair on the right. -->
{font_0}シレジアの王座は､
私にこそふさわしいのだ！
貴様らに邪魔はさせぬわ！{wait_press}
<!-- lit: The throne of Silesse is fitting for me above all! I will not let [ARC] you {contempt} lot interfere! -->

#### `LamiaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Lamia
<!-- direction: Lamia on the right. -->
{font_0}ふふふ･･･
あんたら､バカだねぇ
<!-- lit: [CAS] [smug] …You {blunt} lot are fools, aren't you. -->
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
<!-- lit: Ah, Erinys… …Lewyn-sama… -->

### Death Kabeiri
<!-- trigger: Defeated: Kabeiri -->

#### `DeathQuote/Gen1EnemyNPC/Kabeiri`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Kabeiri
{font_0}ディートバ､
あとは頼ん⅛だぞ･･･
{pause 200}\
<!-- lit: Dithorba, the rest I leave to you… -->

<!-- speaker: Decair -->

### Death Decair
<!-- trigger: Defeated: Decair -->

#### `DeathQuote/Gen1EnemyNPC/Decair`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDecair
{font_0}うう･･･我が野望も､
これまでか･･･
{pause 200}\
<!-- lit: [groan] …My [ARC] ambition too, does it end here… -->

<!-- speaker: Dithorba -->

### Death Dithorba
<!-- trigger: Defeated: Dithorba -->

#### `DeathQuote/Gen1EnemyNPC/Dithorba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dithorba1
{font_0}くっ･･･私としたことが･･･
{pause 200}\
<!-- lit: [gritted] …That I, of all people… -->

<!-- speaker: Donovan -->

### Death Donovan
<!-- trigger: Defeated: Donovan -->

#### `DeathQuote/Gen1EnemyNPC/Donovan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}げっ･･･てめえら､
強すぎるぜ･･･
{pause 200}\
<!-- lit: [RUD] [dismayed] …You {coarse} lot are too strong… -->

<!-- speaker: Lamia -->

### Death Lamia
<!-- trigger: Defeated: Lamia -->

#### `DeathQuote/Gen1EnemyNPC/Lamia`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Lamia
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: I-impossible… -->

<!-- direction: Myos on the right. -->
<!-- speaker: Myos -->

### Death Myos
<!-- trigger: Defeated: Myos -->

#### `DeathQuote/Gen1EnemyNPC/Myos`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMyos
{font_0}くっ･･･そんなバカな･･･
{pause 200}\
<!-- lit: [gritted] …That's impossible… -->

<!-- direction: Pamela on the right. -->
<!-- speaker: Pamela -->

### Death Pamela
<!-- trigger: Defeated: Pamela -->

#### `DeathQuote/Gen1EnemyNPC/Pamela`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pamela1
{font_0}ば､ばかな･･･
{pause 200}\
<!-- lit: I-impossible… -->

## Unused
<!-- trigger: Not played -->

#### `WorldMapUnused`
<!-- box: map/default (224px, 3 rows) -->
