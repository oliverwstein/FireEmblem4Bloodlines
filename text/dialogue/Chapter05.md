# Chapter 5

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: The world-map song plays and the map fades in; the camera pans to the centre of the map. -->

#### `WorldMap`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}シレジアの内乱をしずめたシグルドを
グランベルの大軍が待ち受けていた｡‖
<!-- lit: The great army of Grannvale was waiting for Sigurd, who had put down Silesse's civil war. -->

<!-- direction: A marker is drawn over Zaxon Castle. Sigurd's portrait fades in and the Zaxon marker clears there. Then a marker for the road Zaxon to Rubeck is drawn. -->
{wmm [108, 12], WMM_Slot6, WMM_ZaxonCh05}{font_0}ザクソン城を制圧したのち
{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [40, 4]}{font_0}シグルド達は休む間もなく､{clear_wmm WMM_Slot6}‖

{wmm [116, 19], WMM_Slot6, WMM_ZaxonToRubeck}{font_0}リューベック城のグランベル軍と
向き合うことになった｡‖
<!-- lit: After seizing Zaxon Castle, Sigurd and his party, without a moment's rest, came to face the Grannvale army of Rubeck Castle. -->

<!-- direction: Lombard's portrait fades in. -->
軍を率いるのは､父のかたきの一人
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [188, 8]}ランゴバルト卿である｡‖
<!-- lit: The one leading the army is Lord Lombard, one of his father's enemies. -->

父バイロン卿をおとしいれた
ランゴバルトとの戦いは､‖

シグルドにとって父への弔いでもあった｡
{clear_wmm WMM_Slot6}‖
<!-- lit: The battle against Lombard, who had entrapped his father Lord Byron, was for Sigurd also a mourning rite for his father. -->

<!-- direction: Finola is marked; Vaja's portrait fades in as the marker clears. Then Velthomer is marked, and Aida's portrait fades in as that marker clears. -->
{wmm [148, 60], WMM_Slot6, WMM_Finola}砂漠の街フィノーラには､
アルヴィス卿の有能なる部下‖

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueVaja1}{wm_fade_in_portrait WM_PortraitSlot3, [112, 40]}{clear_wmm WMM_Slot6}{font_1}魔道剣士ヴァハが駐留し､
{wmm [92, 124], WMM_Slot6, WMM_VelthomerCh05}{font_0}ヴェルトマーには､‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueAida}{wm_fade_in_portrait WM_PortraitSlot4, [62, 68]}{clear_wmm WMM_Slot6}{font_0}アルヴィスの右腕とまでいわれた
アイーダ将軍が城を守っていた｡‖
<!-- lit: In Finola, the desert town, the mage-swordsman Vaja, a capable subordinate of Lord Arvis, was stationed; and in Velthomer, General Aida, who was even said to be Arvis's right arm, was guarding the castle. -->

<!-- direction: A marker is drawn over Belhalla at the start. Reptor's portrait fades in and the marker clears. -->
{wmm [60, 148], WMM_Slot6, WMM_BelhallaCh05}{font_0}そして､王都バーハラでは､
‖

老いて病床にあったアズムール王を
アルヴィス卿がたすけ､‖

{wm_load_portrait WM_PortraitSlot5, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot5, [16, 96]}{clear_wmm WMM_Slot6}宰相のレプトール卿が
国の治安にあたっている｡‖
<!-- lit: And in the royal capital Belhalla, the aged King Azmur, who has been on a sickbed, is helped by Lord Arvis, and the chancellor Lord Reptor is in charge of the country's public order. -->

<!-- direction: A marker for the road from Zaxon to Belhalla is drawn at the start. -->
{wmm [115, 44], WMM_Slot0, WMM_ZaxonToBelhalla}王都バーハラへの道のりは遠く､
討伐隊との戦いはさけられない｡‖

これ以上､世話になったシレジアを
戦いに巻き込むわけにはいかない｡‖
<!-- lit: The road to the royal capital Belhalla is far, and a battle with the punitive force cannot be avoided. We cannot drag Silesse, which has looked after us, any further into the fighting. -->

シグルドたちは最後の戦いを決意した｡
グラン暦　７６０年　早春､‖

{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{font_0}シレジアの山野は
いまだ深い雪におおわれていた｡‖
<!-- lit: Sigurd and his party resolved on a final battle. In the early spring of the year 760 of the Grann calendar, the mountains and fields of Silesse were still covered in deep snow. -->

## The Opening: Byron's Flight, Rubeck, Zaxon
<!-- act: Finola -->
<!-- trigger: Chapter start -->
<!-- setting: EXT. EASTERN MAP, THEN INT. LUBECK CASTLE — HALL, THEN INT. ZAXON CASTLE — THRONE ROOM -->
<!-- direction: Byron (a green, allied sprite) rides in from by a scripted path (left, up, left, then slowing). The camera returns, the castle name Rubeck is shown in red, and Slade (red) rides in and stops facing up. -->

### Byron Flees
#### `Opening1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialogueByron
{font_0}ううっ､シグルドよ
･･･私はまだ死ねぬ･･･
‖

おまえにこの聖剣ティルフィングを
わたすまでは･･･
<!-- lit: Ugh, Sigurd... I cannot die yet... until I hand you this holy sword Tyrfing... -->
{wait_press}

### Lombard and Slade
#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueSlade
@right LombardCh05
**Slade:** {font_0}ランゴバルト様､
‖

逃亡中のバイロン卿を発見しましたが
あと一息のところで
逃げられてしまいました‖

どうやら､シレジアに
逃げ込むつもりのようです
<!-- lit: Lord Lombard, we found Lord Byron, who is on the run, but at the very last moment he got away from us. It seems he means to flee into Silesse. -->
<!-- speaker: Lombard -->
**LombardCh05:** {pause 16}なんだと､ばかめ！
すぐにおいかけんか！！
‖‖

シアルフィの聖騎士団､
グリューンリッターは
我らのだまし討ちで壊滅させたが‖

バイロンが生きていたのでは
なんにもならんではないか！
‖
<!-- lit: What?! Fool! Go after him at once! We wiped out Chalphy's holy knight order, the Grünritter, with our trick attack, but if Byron is alive it all comes to nothing, doesn't it?! -->

**Slade:** はっ､しか⅛し
相当の手傷を負っていますので
そう長くはもたないかと･･･\
<!-- lit: Yes, sir, but, since he has taken considerable wounds, I think he will not last long... -->
<!-- speaker: Lombard -->
**LombardCh05:** {pause 16}だから貴様は甘いと言うのだ
‖‖

バイロンは最後の力をふりしぼって
聖剣ティルフィングを
息子にわたそうとしている‖

あの剣がシグルドの手にわたれば
後々まで面倒なことになるのが
わからないのか！‖

すぐに出撃しろ､バイロンを殺すのだ！！
‖
<!-- lit: That is why I say you are soft. Byron, wringing out his last strength, is trying to hand the holy sword Tyrfing to his son. Don't you understand that if that sword passes into Sigurd's hand, it will be trouble for a long time to come? Sortie at once and kill Byron!! -->

**Slade:** はっ､か⅛しこまりました
{wait_press}
<!-- lit: Yes, sir. Understood. -->

### Lombard and Andre
#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left LombardCh05
@right AndreCh05
<!-- speaker: Lombard -->
**LombardCh05:** {font_0}くそ､ダナンのやつめ
まだ援軍に来られぬのか
‖

精鋭の斧騎士団､
グラオリッターを率いていながら
イザークの反乱一つおさえられぬとは･･･‖

レックスといいダナンといい､
役に立たぬ息子どもめ
<!-- lit: Damn it, that Danann. Can he still not come as reinforcement? Though he leads the elite axe-knight order, the Grauritter, he can't even put down a single revolt in Isaac... Lex and Danann alike, useless sons. -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ランゴバルト卿､ご心配めさるな
わがバイゲリッターがあるかぎり
反逆者など恐れるものではない{wait_press}
<!-- lit: Lord Lombard, do not be anxious. As long as my Beigeritter exists, traitors are nothing to be feared. -->
<!-- speaker: Lombard -->
**LombardCh05:** {scroll_all}
すまぬな､アンドレイ卿
いざというときは力をか⅛してくれ
<!-- lit: I am obliged to you, Lord Andre. When the crisis comes, lend me your strength. -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ふふっ､まかせておけ･･･
{wait_press}
<!-- lit: Heh heh. Leave it to me... -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right LombardCh05
<!-- direction: Lombard alone on the right. -->
<!-- speaker: Lombard -->
{font_0}くそっ､なまいきな小僧め
父親を殺しておきながら
まったく悪びれたようすもない‖

リング卿もあわれなものよ･･･
<!-- lit: Damn, that cheeky brat. Though he has killed his father, he shows no sign at all of being guilty. Lord Ring too is a pitiable one... -->
{wait_press}

### Sigurd's Camp
#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､東の方から騎士が一騎で
こちらへ向かってくるようです
<!-- lit: Lord Sigurd, a knight, alone, seems to be coming this way from the east. -->
**Sigurd:** {pause 16}なに？　敵か！？
{wait_press}
<!-- lit: What? An enemy?! -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
いえ､リューベックの城から
追撃軍が出たようですから
たぶん味方だと思います\
<!-- lit: No. Since it seems a pursuit force has come out of Rubeck castle, I think he is probably an ally. -->
**Sigurd:** {pause 16}そうか､ならば助けなければならないな
･･････いずれにしても
ランゴバルト軍との戦いはさけられない‖‖

よし､敵の前線を一気に撃破する
最初の一戦ですべては決まるぞ！
{wait_press}
<!-- lit: I see. Then we must help him. ...In any case, a battle with Lombard's army can't be avoided. Right: we'll smash the enemy front line in one go. Everything will be decided in the first battle! -->

## The Throne Room in Belhalla
<!-- trigger: Turn 1, Belhalla phase; once -->
<!-- setting: INT. BELHALLA — THRONE ROOM -->
<!-- direction: Azmur on the left, Arvis on the right. -->

#### `BelhallaConversation`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Azmur1
@right ArvisChPrologue
<!-- direction: Azmur on the left, Arvis on the right. -->
**Azmur1:** {font_0}アルヴィス卿よ､
シグルドの手勢がバーハラに向かって
進撃しているというのは本当なのか\
<!-- lit: Lord Arvis, is it true that Sigurd's forces are advancing toward Belhalla? -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はい､しか⅛しご心配にはおよびません
‖‖

すでにランゴバルト卿の軍団が
リューベックに展開しており
反乱軍の討伐も､もはや時間の問題かと‖
<!-- lit: Yes, but there is no need for concern. Lord Lombard's army has already deployed at Lübeck, and the suppression of the rebel army too is, by now, a matter of time, I think. -->

**Azmur1:** だがのぉ､
わしはいまだに信じられぬのじゃ
‖

あのバイロン卿がクルトを暗殺した事も
シグルドが反乱を起こした事ものぉ･･･
<!-- lit: But, you know, I still cannot believe it. That Lord Byron assassinated Kurth, and that Sigurd raised a rebellion, too... -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}陛下､まだそのようなことを･･･
バイロン卿が
ユングヴィのリング卿とはかって‖‖

クルト殿下を害したことは
レプトール､ランゴバルトの両公爵が
見とどけているのです‖

彼らは王家のさんだつをねらい､
それを殿下に知られたことで
お命まで奪いました･･･‖

むろんシグルド公子も
反乱にくみしています
‖

それが証拠に､彼は､
敵国のイザークの王子をかくまっている
‖

これは明らかに､
国家に対する反逆です
‖

クルト殿下は､
今では私にとっても義父･･･
‖

愛する妃･･･ディアドラのためにも
私は､逆賊シグルドを
許すわけにはまいりません‖

もしランゴバルト卿が
破れるようなことになれば
‖

わがヴェルトマー家の炎騎士団､
ロートリッターが
彼ら反乱軍を討伐してごらんに入れます‖
<!-- lit: Your Majesty, you are still saying such things... That Lord Byron, in league with Lord Ring of Yngvi, harmed His Highness Kurth, the two dukes Reptor and Lombard have witnessed. They aimed at usurping the royal house, and because His Highness learned of it, they took even his life... Of course Lord Sigurd too is party to the rebellion. As proof of it, he is sheltering the prince of the enemy country Isaac. This is clearly treason against the state. His Highness Kurth is now a father-in-law to me too... For the sake of my beloved wife... Deirdre too, I cannot possibly forgive the traitor Sigurd. If Lord Lombard should be defeated, my House of Velthomer's Flame Knights, the Rotterritter, will put those rebels down and show you. -->

**Azmur1:** そうか･･･そなたがそこまでいうのなら､
やむをえまいのぉ･･･
‖

アルヴィスよ
ディアドラのことを･･･ごほごほ･･･
<!-- lit: Is that so... If you say that much, then it can't be helped... Arvis, about Deirdre... (cough, cough)... -->
@swap right Deirdre
おじいさま！　大丈夫ですか
ご無理をなさってはいけません
もうお休みになってください{wait_press}
<!-- lit: Grandfather! Are you all right? You must not overexert yourself. Please rest now. -->
**Azmur1:** {scroll_all}
ああ､ディアドラ･･･
おまえは優しい子じゃのお
‖

老い先短いわしにとって､
おまえが唯一の希望じゃ
‖

クルトがいつ
おまえのような娘を得たのかは知らぬが
‖

おまえが､わがバーハラ王家の
直系であることは
その額のしるしをみれば明らかじゃ‖

いままで､どこでどうして
暮らしておったのか･･･
<!-- lit: Ah, Deirdre... You are a kind child. For me, with little life left ahead, you are my only hope. I do not know when Kurth got a daughter like you, but that you are of the direct line of my royal house of Belhalla is plain from the mark on your forehead. Where and how have you been living until now... -->
**Deirdre:** {pause 16}ごめんなさい､おじいさま･･･
わたし､なにも思い出せないの
‖‖

何一つとして､
わたしには記憶がないのです･･･
‖
<!-- lit: I'm sorry, Grandfather... I can't remember anything. Not one single thing: I have no memories at all... -->

**Azmur1:** ああ､これはすまぬことを･･･
おまえが一番苦しんでおることなのに
<!-- lit: Ah, I have done a wrong thing... though it is what you suffer over most. -->
@swap right ArvisChPrologue
<!-- speaker: Arvis -->
姫は･･･わが城下で倒れているのを
発見されたときには､
すでに記憶を失なっておられました‖‖

なまえ以外は
何一つ覚えていなかったのです
‖

はじめは同情心から
面倒をみていたのですが
そのうちに深く愛するようになって･･･‖

まさかクルト殿下の姫君だとは
思いもよらず
恐れ多いことをいたしました‖
<!-- lit: The princess... when she was found collapsed in my castle town, she had already lost her memory. Apart from her name she remembered not a single thing. At first I looked after her out of sympathy, but in time I came to love her deeply... I never imagined she was His Highness Kurth's princess, and I have done a thing that is awesome. -->

**Azmur1:** おまえが､妻にしたい娘がいるからと
姫を王宮に連れてきたとき､
わしは､わが目をうたがったぞ‖

同族のみが知る直感とでもいおうかのぉ
そして､やはりサークレットの下には
ナーガのしるしがあった‖

アルヴィス卿よ､わかるか
‖

ナーガの聖書を手に取り
その力を解放できるのは
ヘイムの末裔たるわが王家のものだけ‖

そして､そのナーガの力が唯一､
暗黒神⅛ロプトウスに対抗できるのじゃ
<!-- lit: When you brought the princess to the palace, saying there was a girl you wanted to make your wife, I doubted my own eyes. Call it an intuition known only to those of the same clan, and then, as I thought, there was the mark of Naga under the circlet. Arvis, do you understand? Only my royal house, descended from Heim, can take up Naga's holy book and release its power. And that power of Naga alone can stand against the dark god Loptous. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はっ､承知しております
<!-- lit: Yes, sir, I understand. -->
{wait_press}
**Azmur1:** {scroll_all}
ナーガ神の･･･聖者ヘイムの血を
絶やしてはならぬ
おまえたち二人は､早く子をもうけよ‖

そして､
もしナーガの力を受け継ぐ子ができれば
‖

その子を王子となし､
わしがなきあとのグランベル王とせよ
‖

王子が成人するまでは､アルヴィス卿よ､
そなたが仮の王となり､
王子を正しく導くのじゃ‖

わかったな･･･ごほごほごほ･･･
<!-- lit: The blood of the god Naga... of the saint Heim, must not be cut off. You two, have a child soon. And if a child who inherits Naga's power is born, make that child a prince and the king of Grannvale after I am gone. Until the prince comes of age, Lord Arvis, you will be the provisional king and guide the prince rightly. You understand... (cough, cough, cough)... -->
{wait_press}

## Byron's Last Words
<!-- trigger: Talk: Sigurd ↔ Byron -->
<!-- setting: EXT. MAP — BYRON REACHES SIGURD -->
<!-- direction: Sigurd on the left, Byron on the right. -->

#### `SigurdByronTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right DialogueByron
**Sigurd:** {font_0}ち･･･父上ではありませんか！　
よかった！　ご無事だったのですね
<!-- lit: Fa... Father, is it not you! Thank goodness! You are safe, then. -->
**Byron:** {pause 16}シグルド･･･立派になったな
･･･ごほっ､ごほっ･･･
{wait_press}
<!-- lit: Sigurd... you have become splendid. ...Cough, cough... -->
**Sigurd:** {scroll_all}
父上！　しっか⅛りなさって下さい！！
<!-- lit: Father! Please pull yourself together!! -->
**Byron:** {pause 16}いや､わしはもうだめだ
シグルド､良くきけ
クルト殿下はランゴバルトに殺された‖‖

裏であやつっているのはレプトールだ
陛下にこの事をお伝えしてくれ
‖

わしは･･･死はいとわぬが､
反逆者の汚名をきたままでは
死に切れぬ･･･‖
<!-- lit: No, I am done for. Sigurd, listen well. Prince Kurth was killed by Lombard. The one pulling the strings behind it is Reptor. Tell His Majesty of this. I... do not mind death, but if I go still wearing the stain of a traitor, I cannot die out. -->

**Sigurd:** やはりそうだったのですね･･･
わか⅛りました､父上！
私が必ず､父上の汚名をはらします‖

どうかご安心下さい
<!-- lit: So it was as I thought... I understand, Father! I will surely clear Father's stained name. Please be at ease. -->
**Byron:** {pause 16}すまぬな･･･
わしが油断したばか⅛りに
おまえにも苦労をかける‖‖

シグルド､これを受け取れ
聖剣ティルフィングだ･･･
‖
<!-- lit: I am sorry... only because I let my guard down, I put you through hardship too. Sigurd, take this. It is the holy sword Tyrfing... -->

**Sigurd:** ティルフィング･･･
しか⅛しこれはまだ父上が･･･
<!-- lit: Tyrfing... But this, Father still... -->
**Byron:** {pause 16}シグルド､頼ん⅛だぞ
わが無念､はらしてくれ･･･
{wait_press}
<!-- lit: Sigurd, I am counting on you. Clear my bitter regret for me... -->
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** あっ､父上！　しっか⅛りして下さい！！
父上･･･
<!-- lit: Ah, Father! Please pull yourself together!! Father... -->
<!-- speaker: Oifey -->
@right YoungOifey
シグルド様･･･
{wait_press}
<!-- lit: Lord Sigurd... -->
**Sigurd:** {scroll_all}
なんてことだ･･･
くっ･･･レプトール､ランゴバルト！
きさまたちだけは絶対に許さない･･･{wait_press}
<!-- lit: What a thing... Gh... Reptor, Lombard! You alone I will absolutely never forgive... -->

## Finola Seized
<!-- trigger: Seize: Finola -->
<!-- setting: INT. PHINORA — HALL, THEN EXT. THE MAP AT THRACIA'S CAMP, THEN EXT. NEAR VELTHOMER — MAP -->
<!-- direction: Aida appears by a scripted move (face down, then left 3, up 1, face up), the camera scrolls, the song starts and plays on the map. -->

### The Elder of Finola
#### `FinolaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Sigurd
<!-- direction: Sigurd's portrait on the right, alone. -->
{font_0}ようやくフィノーラまで来たか
わが祖国はもうすぐだな
‖

オイフェたちは･･･
セリスは元気でいるだろうか･･･
‖
<!-- lit: We have finally come as far as Finola. My homeland is almost at hand. Oifey and the others... I wonder if Seliph is well... -->

@left CivilianOldMan
<!-- direction: The elder's portrait appears on the left at the start of the box. -->
<!-- speaker: Elder -->
これはシグルドさま
よくおいで下さいました
<!-- lit: Why, Lord Sigurd. Welcome, you have come well. -->
**Sigurd:** {pause 16}ああ､この街の長老ですね
こんなオアシスの街まで
戦争に巻き込んで申し訳ありません{wait_press}
<!-- lit: Ah, you are the elder of this town. I am sorry to have dragged a town as much of an oasis as this into the war. -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､しかたのないことじゃ･･･
さきほどまでは砂漠の南でも
戦争があったときく‖

ぶっそうな世の中になったものじゃ
<!-- lit: Mm, it can't be helped... Until a little while ago there was a war in the south of the desert too, I hear. It has become a dangerous world. -->
**Sigurd:** {pause 16}南でも戦争が･･･それはいったい？
{wait_press}
<!-- lit: A war in the south too... What was that, exactly? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
きくところによると､
レンスターの槍騎士軍団が北上する途中
{wait_press}{play_sfx2b $E1}{pause 10}{scroll}

{pause 10}トラキアの竜騎士団におそわれて
全滅したそうじゃ
{pause 20}{play_song $5D}\
<!-- lit: According to what I hear, the lance-knight corps of Leinster, on its way north, was attacked by the dragon knights of Thracia and wiped out, they say. -->
**Sigurd:** {pause 20}え！？　それは本当ですか！！
{wait_press}
<!-- lit: What?! Is that true?! -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､レンスター軍には
若い娘もおったようで
可哀想なことじゃとみな話しておる\
<!-- lit: Mm. In the Leinster army, there seems to have been a young woman too; everyone says what a pity it is. -->
**Sigurd:** {pause 16}それは･･･エスリン･･･
キュアン､許せ･･･許してくれ･･･
{wait_press}
<!-- lit: That is... Ethlyn... Quan, forgive me... forgive me... -->

### Travant and Magon
<!-- trigger: Seize: Finola, unless already played; or when Quan is defeated after Ethlyn; once -->

#### `QuanAndEthlynDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left TravantCh05
@right Magon
<!-- speaker: Travant -->
**TravantCh05:** {font_0}キュアンめ､死んだか･･･
よし､マゴーネ､
貴様は部下を率いてシグルド軍をおそえ‖

ヤツらの首には高い賞金がかかっている
一人も討ちもらすなよ
<!-- lit: Quan, that one, is dead, then... Good. Magon, you lead your men and attack Sigurd's army. There is a high bounty on their heads. Don't let a single one escape. -->
**Magon:** {pause 16}はっ､ところであの子供はどうします？
ひどく泣きさけぶもので､
みな手を焼いております‖‖

ひと思いに殺しますか？
‖

<!-- lit: Yes, sir. By the way, what shall we do about that child? It cries out so terribly that everyone is at their wits' end. Shall we kill it in one go? -->
<!-- speaker: Travant -->
**TravantCh05:** それにはおよばん､わしによこせ
わしがゲイボルグの槍と共に､
トラキアへ連れて帰る\
<!-- lit: There's no need for that. Hand it over to me. I will take it back to Thracia together with the spear Gae Bolg. -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: That is an unexpected thing to say... What will you do with it, taking it back to Thracia? -->
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: Fool! It is nothing to do with you! Don't stick your mouth into unnecessary things! -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
<!-- lit: Yes, sir, I beg your pardon. Then I will go to pursue Sigurd's army. -->
{wait_press}
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
うむっ､たのん⅛だぞ！
<!-- lit: Mm! I'm counting on you! -->
{wait_press}

### Aida and Reptor
#### `FinolaSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueAida
@right ReptorCh05
**Aida:** {font_0}レプトール卿､手はずどおり頼みますよ
<!-- lit: Lord Reptor, please do it as arranged. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}わかっておる､しか⅛しアルヴィスは
本当に出撃するのだろうな
‖‖

われらだけを
犠牲にするつもりではあるまいな
<!-- lit: I know. But is Arvis really going to sortie? He does not mean to sacrifice only us, does he? -->
‖

**Aida:** アルヴィス様はすでに
出撃の手はずをととのえておられます
どうか､ご安心下さい\
<!-- lit: Lord Arvis has already made the arrangements for the sortie. Please, set your mind at ease. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか､ならばよいのだが
<!-- lit: Is that so. Then it is well, but... -->
{wait_press}
**Aida:** {scroll_all}
では､私はヴェルトマー城の守備を
おおせつかっておりますので
これにて失礼いたします{wait_press}
<!-- lit: Well then, since I have been charged with the defence of Velthomer Castle, I shall take my leave here. -->

#### `FinolaSeized3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueAida
<!-- direction: Aida alone on the right. -->
{font_0}ふふふ･･･なにも知らずに､
･････あわれな男･･･
<!-- lit: Heh heh heh... knowing nothing... a pitiable man... -->
{wait_press}

#### `FinolaSeized4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right ReptorCh05
<!-- direction: Reptor alone on the right, on the map. -->
<!-- speaker: Reptor -->
{font_0}よし､アルヴィスの救援がくるまで
もちこたえろ
‖

敵が十分に近づくまで､
動いてはならぬぞ
<!-- lit: Good. Hold out until Arvis's relief comes. Do not move until the enemy has come close enough. -->
{wait_press}

## Andre Charges
<!-- act: Rubeck -->
<!-- trigger: Rubeck phase, any turn; once, if Slade is dead and Andre is alive -->
<!-- setting: EXT. LÜBECK FRONT — MAP -->
<!-- direction: The camera scrolls to Andre and the box opens on the right. -->

#### `AndreCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right AndreCh05
<!-- direction: Andre on the right. -->
<!-- speaker: Andre -->
{font_0}ゆくぞ！　
わがバイゲリッターの恐ろしさ
ヤツらにとくと見せてやれ！！{wait_press}
<!-- lit: We go! Show those fellows well how terrible my Bairigitter is! -->

## Rubeck Seized: Oifey and Shannan Take Seliph Away
<!-- trigger: Seize: Rubeck -->
<!-- setting: EXT. LUBECK CASTLE — MAP -->
<!-- direction: After the conversation Oifey and Shannan appear as blue map sprites and walk eight tiles to the right (off the scene), Oifey first and Shannan. -->

### Seize Rubeck: If Byron Lives
<!-- trigger: Seize: Rubeck; if Byron is alive -->

#### `RubeckSeizedByronDies`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialogueByron
<!-- direction: Byron is the only portrait, on the right. -->
{font_0}な､なんという事だ･･･シグルド！！
あと一歩というところで･･･
･････天は我を見放したか･･･！{wait_press}
<!-- lit: Wh-what a thing... Sigurd! One more step, and then... Has heaven abandoned me...! -->

### Seize Rubeck: Sigurd Asks Oifey to Take Seliph
#### `RubeckSeized1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､激しい戦いでしたね
<!-- lit: Lord Sigurd, it was a fierce battle, wasn't it. -->
**Sigurd:** {pause 16}うむ､グランベルの正規軍との戦いだ
これからはもっと苦しくなるだろう
‖‖

そこでだ･･･オイフェ
おまえに頼みがある
‖
<!-- lit: Yes, it was a battle with Grannvale's regular army. From here on it will probably become harder still. So, then... Oifey, I have a favor to ask of you. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､なんでしょう？
<!-- lit: Yes, what is it? -->
**Sigurd:** {pause 16}このリューベックから北東に行けば
イザークの領内に入る
‖‖

イザークはグランベルとの戦いに敗れ
今はランゴバルトの長子､
ダナンが駐留しているときくが､‖

まだ地方までは手はのびていないだろう
だから･･･
‖
<!-- lit: If you go northeast from this Rubeck, you will enter Isaach's territory. Isaach lost the war with Grannvale, and I hear that Lombard's eldest son Danann is now stationed there, but his hand probably has not yet reached the countryside. So... -->

<!-- speaker: Oifey -->
**YoungOifey:** 待って下さい！
まさか私に落ちのびろと！？
それはいやです！‖

私は､さいごまで
シグルド様のおそばにいます！！
<!-- lit: Please wait! Surely you don't mean for me to flee! I don't want that! I will stay at your side, Lord Sigurd, to the very end! -->
**Sigurd:** {pause 16}オイフェ､
勝手なことをと思うかもしれないが
わかってほしい‖‖

私はセリスを失いたくないのだ
この子はまだ二才にもならない
こんな幼い子を連れて､私は戦えない･･･‖

オイフェ､どうか頼む
セリスを守ってほしい
‖

こんなことを頼めるのは
おまえしかいないのだ･･･
‖
<!-- lit: Oifey, you may think I am being selfish, but I want you to understand. I do not want to lose Seliph. This child is not even two years old yet. Taking such a little child along, I cannot fight... Oifey, please, I ask you: I want you to protect Seliph. The only one I can ask such a thing of is you... -->

<!-- speaker: Oifey -->
**YoungOifey:** シグルド様･･･
そうですか･･････わか⅛りました
‖

セリス様は､
私が命に代えてもお守りします
しか⅛し､お約束下さい‖

この戦いが終われば､必ず迎えにくると､
そのお約束がなければ､
私は去るわけにはまいりません\
<!-- lit: Lord Sigurd... I see... I understand. Lord Seliph I will protect even if I must exchange my life for it. But please promise me: that when this fight is over you will surely come to fetch us. Without that promise, I cannot leave. -->
**Sigurd:** {pause 16}わかった､約束しよう
必ず迎えに行く
{wait_press}
<!-- lit: Understood. I promise. I will surely come to fetch you. -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
はい･･･そのお言葉を信じております
‖
<!-- lit: Yes... I believe those words of yours. -->

@swap left YoungShannan

### Seize Rubeck: Shannan Insists
<!-- direction: They take their speaker from the swapped-in portrait. -->
<!-- speaker: Shannan -->
待ってよ
セリスを守るのは､ぼくの役目だ
ディアドラと約束したんだ‖

ディアドラがいいって言うまでは
オイフェになんかわたさないぞ！
<!-- lit: Wait! Protecting Seliph is my job. I promised Deirdre! Until Deirdre says it's all right, I won't hand him over to the likes of Oifey! -->
**Sigurd:** {pause 16}シャナン･･･もういいんだ･･･
‖‖

おまえはディアドラのことを
まだ､悔やんでいるようだが､
もういい､気にするな‖
<!-- lit: Shannan... it's all right now... You still seem to be grieving over Deirdre, but it's all right, don't worry about it. -->

<!-- speaker: Shannan -->
**YoungShannan:** いやだ！　セリスはぼくが守る
イザークの民は
グランベルを憎んでるから､‖

オイフェたちが行っても
守ってなんかくれないぞ
‖

ぼくはイザークの王子だ
ぼくならセリスを守れる
ディアドラとの･･･約束だもの･･･‖
<!-- lit: No! I'll protect Seliph. The people of Isaach hate Grannvale, so even if Oifey and the others go, they won't protect him for them. I'm the prince of Isaach. If it's me, I can protect Seliph. It's my promise with Deirdre... -->

@swap left YoungOifey
<!-- speaker: Oifey -->
シグルド様､私も､
シャナンがいてくれた方が心強いです
‖

シグルド様は幼いシャナンを
巻き込みたくないと
かんがえておられるのでしょうが､‖

彼はもう立派な戦士です
イザークの人々の協力を得るためにも､
シャナンの力は必要だと思います\
<!-- lit: Lord Sigurd, I too would feel more reassured if Shannan were with us. You may be thinking that you don't want to drag the young Shannan in, but he is already a fine warrior. Also, to gain the cooperation of the people of Isaach, I think Shannan's strength is necessary. -->
**Sigurd:** {pause 16}そうか･･･
{wait_press}{left}{scroll_all}

@swap left YoungShannan
**Sigurd:** ･･･すまないな､シャナン
セリスを頼む･･･守ってやってくれ
‖
<!-- lit: I see... ...I'm sorry, Shannan. I leave Seliph to you... Please protect him. -->

<!-- speaker: Shannan -->
**YoungShannan:** うん！　任せておいて
ぼく､もっと強くなって
セリスを守るから‖

そして､ディアドラのこと･･･
セリスに許してもらうから･･･
‖
<!-- lit: Yeah! Leave it to me. I'll get stronger and protect Seliph. And as for Deirdre... I'll have Seliph forgive me... -->

@swap left YoungOifey
<!-- speaker: Oifey -->
では､シグルド様､私たちは行きます
どうか､ご無事で､
‖

勝利の日が
一日も早く来ることをいのっています
<!-- lit: Well then, Lord Sigurd, we are going. Please, stay safe. I am praying that the day of victory comes even one day sooner. -->
**Sigurd:** {pause 16}うむ､オイフェも元気でな
{wait_press}
<!-- lit: Yes. Oifey, you stay well too. -->
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
はい！
<!-- lit: Yes! -->
{wait_press}

### Seize Rubeck: After They Leave
#### `RubeckSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Sigurd
<!-- direction: Sigurd alone on the right. -->
{font_0}セリス､父を許せよ･･･
どうか･･･立派に育ってくれ･･･
<!-- lit: Seliph, forgive your father... Please... grow up to be fine. -->
{wait_press}

## Finola Spawn: Arvis, Reptor and Manfroy
<!-- act: The Ambush -->
<!-- trigger: Finola phase, any turn; after Rubeck is seized; once -->
<!-- setting: INT. HALLWAY (DIALOGUE_BG_HALLWAY) -->
<!-- direction: After the dialogue the Finola units appear red at the castle and, and are deployed. -->

### Arvis, Reptor and Manfroy
#### `FinolaSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ArvisChPrologue
@right ReptorCh05
<!-- direction: Arvis on the left, Reptor on the right. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}ランゴバルト卿が死んだか･･･
<!-- lit: So Lord Lombard is dead... -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}ど､どうするのだ！　アルヴィス！
‖‖

シグルドなど
たいしたことはないと言ったのは
貴公ではないか‖

だからランゴバルトもわしも
兵力の大半を息子達にまかせて
地方の討伐に向かわせた‖

これでは約束がちがうではないか！
‖
<!-- lit: Wh-what are we to do! Arvis! It was you, was it not, who said Sigurd and the like were nothing much. That is why Lombard and I left the greater part of our forces to our sons and sent them off to put down the provinces. This is not what was promised, is it not so! -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** レプトール卿､
そうあわてることもあるまい
‖

わがヴェルトマーの手勢を
すでにイード砂漠の守りにつかせてある
‖

それに､トラキアの傭兵軍団も
まもなく到着するころだ
敵がつかれた頃を見計らって‖

公爵と私の軍団が攻撃をしかければ
シグルドの反乱軍など､
たやすく撃破できる\
<!-- lit: Lord Reptor, there is no need to be so flustered. I have already stationed my House Velthomer's troops to guard the Ird Desert. Besides, the Thracian mercenary corps will soon be arriving. If the duke's corps and mine attack, timing it for when the enemy is tired, a rebel army like Sigurd's can be easily destroyed. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}アルヴィス､約束は守れよ
貴公がアズムールなき後の
グランベル王となるのはかまわぬ‖‖

しか⅛し我らもまた･･･
‖
<!-- lit: Arvis, keep your promise. I do not mind your becoming king of Grannvale after Azmur is gone, but we too, on our part... -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** わかっている
この戦いが終われば貴殿のフリージ家は
アグストリアの王家となり､‖

ランゴバルト卿のドズル家は
イザークの王家となる
約束はきっと守る､心配するな\
<!-- lit: I know. When this war is over, your House Frisia will become the royal house of Augustria, and Lord Lombard's House Dozel will become the royal house of Isaach. I will surely keep the promise; do not worry. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか･･･わかった
ならばわしも､全力で戦おう･･･
<!-- lit: I see... I understand. Then I too will fight with all my strength... -->
{wait_press}{play_sfx2b $E0}{scroll_all}

@swap right PortraitDialogueManfroy
{play_song $7A}くくくっ･･･アルヴィス卿よ
計画は着々と進んでおりますな
‖
<!-- lit: Heh heh heh... Lord Arvis, the plan is proceeding steadily, I see. -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** マンフロイか･･･
何度も言ったが貴様たちは表に出るなよ
‖

私が実権を得るまでは､
ロプト教団の影は見せてはならぬ
<!-- lit: Manfroy, is it... I've told you many times: you people are not to come to the front. Until I obtain real power, the shadow of the Loptous sect must not be shown. -->
**Manfroy:** {pause 16}わかっております
レプトールやランゴバルトが
いくら欲のふかい男であっても､‖‖

我らの存在だけは
許しはしないでしょうな
‖

ヤツらは利用するだけ利用して
捨てるのがもとよりの計画
あとはヤツらの息子を使えばよいと･･･‖
<!-- lit: I understand. However greedy men Reptor and Lombard may be, they would not forgive our existence alone. The plan from the start is to use them as much as we can use them and throw them away. After that, one need only use their sons, they say... -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** うむ･･･しか⅛しマンフロイ､
これだけは言っておく
‖

私はロプト帝国を
再建するつもりなど毛頭ない
‖

お前達ロプト教団の存在はみとめるが
世界を暗黒神に委ねたりはしない
忘れるなよ‖

私の血の中にロプト一族の血が
流れていたとしても
‖

それは､人間のために戦った
聖騎士マイラの血なのだ
‖

私は､炎の聖戦士ファラと
聖騎士マイラの血を受け継ぐ者として
‖

この世界を､差別のない､
だれもが住み易いものに変える
‖

シグルドには悪いが､
彼にはそのための犠牲となってもらう
<!-- lit: Yes... but, Manfroy, I will say just this. I have not the slightest intention of rebuilding the Loptous Empire. I recognize the existence of you of the Loptous sect, but I will not entrust the world to the dark god. Do not forget it. Even if the blood of the Loptous clan flows in my blood, it is the blood of the holy knight Myra, who fought for humans. As one who inherits the blood of the fire crusader Fjalar and of the holy knight Myra, I will change this world into one without discrimination, easy for anyone to live in. It's bad of me toward Sigurd, but I will have him become a sacrifice for that. -->
**Manfroy:** {pause 16}ほほほ･･･
それもまた､ディアドラ殿の為ですかな
アルヴィス卿は恐れておられる‖‖

お妃の記憶がもどることを･･･
‖
<!-- lit: Ho ho ho... And that too is for Lady Deirdre's sake, is it? Lord Arvis is afraid... that the queen's memory will return... -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** 言うな！　マンフロイ！！
私たちは愛し合っている
もはや誰にも､じゃまはさせない！\
<!-- lit: Don't say it! Manfroy! We love each other. From now on I will not let anyone interfere! -->
**Manfroy:** {pause 16}くくく･･･
はやくお子をもうけられることですな
‖‖

きっと立派な王になられるでしょう
･･･くくくっ･･･
<!-- lit: Heh heh heh... It would be best to have a child soon. He will surely become a fine king... heh heh heh... -->
{wait_press}

### Vaja at Finola
#### `FinolaSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Vaja
<!-- direction: Vaja alone on the right, no speaker label and no pause. -->
反逆者どもが来たか
くくくっ･･･近寄れば容赦なく
メティオをお見舞いしてやれ‖

この砂漠をヤツらの墓場にしてやるのだ
<!-- lit: The traitors have come, have they. Heh heh heh... if they come near, show them no mercy: treat them to Meteor. Let us make this desert the graveyard of those fellows. -->
{wait_press}

## Leinster and Thracia Arrive
<!-- setting: EXT. IDO DESERT — MAP -->

### Quan and Ethlyn on the March
<!-- trigger: Any turn, Byron phase, after Rubeck is seized; once -->

#### `LeinsterSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}みんな､もう少しの辛抱だ
がんばってくれ
‖

シグルド軍はこのイード砂漠を
南下しているときく
‖

我らが北上すれば
砂漠のどこか⅛で合流できるはずだ
‖
<!-- lit: Everyone, it's only a little more patience. Hang in there. I hear Sigurd's army is going south through this Ido Desert. If we go north, we should be able to join up somewhere in the desert. -->

<!-- direction: Ethlyn appears on the left. -->
@left Ethlyn
キュアン､本当にごめんなさいね
‖

父上は病身でありながら
兄上を助けるために兵を出すことを
こころよく承知して下さった‖

でも､大国グランベルを敵にして
レンスター国の将来は
いったいどうなるのかと思うと､‖

とても心配で･･･
<!-- lit: Quan, I really am sorry. My father, though he is ill, agreed gladly to send troops to help my brother. But when I think what will become of Leinster's future with the great nation of Grannvale as our enemy, I am very worried. -->
**Quan:** {pause 16}エスリン､レンスターは小国といえども
聖戦士ノヴァの血を引く勇者の家だ
‖‖

これが正義の戦いならば
たとえ滅びようとも悔いはない
心置きなく戦えと父上はおおせだ‖

エスリン､心配するな
私にはこのゲイボルグの槍がある
この槍がある限り､私は負けはしない‖

シグルドをきっと助けてみせる
‖
<!-- lit: Ethlyn, Leinster may be a small country, but it is a house of brave men who draw the blood of the crusader Nova. If this is a just war, we will have no regrets even if we are ruined. My father said to fight without a care. Ethlyn, don't worry. I have this Gae Bolg spear. As long as I have this spear, I will not lose. I will surely help Sigurd. -->

**Ethlyn:** はい､そうですね･･･
あなたならきっと･･･
<!-- lit: Yes, that's so... If it's you, surely... -->
**Quan:** {pause 16}エスリン､もうそろそろ国へもどれ
このあたりは敵の勢力下にある､
いつ戦いが始まるかも知れない{wait_press}
<!-- lit: Ethlyn, it's about time you went back to the country. This area is under the enemy's influence; we can't tell when fighting will start. -->
**Ethlyn:** {scroll_all}
キュアン･･･
いろいろとかんがえたのだけど
やっぱり､わたしも行くことにしたの‖

兄上にもお会いしたいし､
それに･･･あなたの側をはなれたくない
<!-- lit: Quan... I thought about all sorts of things, but after all I have decided to go too. I want to see my brother as well, and besides... I don't want to leave your side. -->
**Quan:** {pause 16}それはだめだ！
途中まで見送るだけだと言うから
アルテナを連れての同行を許した‖‖

それでは約束がちがうぞ
アルテナはまだ三才､
今も君のひざの上でねむっているだけだ‖

もし戦いにでもなったらどうする！
‖
<!-- lit: That's no good! Because you said you would only see me off partway, I allowed you to come along with Altena. That breaks the promise. Altena is only three; even now she is just sleeping on your lap. What will you do if it comes to a fight! -->

**Ethlyn:** アルテナは､わたしのそばを
片時もはなれないの
‖

この遠征にも
連れてくるつもりはなかったけれど
‖

泣きさけぶアルテナを
おいて来れなかった
‖

でも確かに
あなたが言われるとおりですね
わか⅛りました､私は国へ戻ります\
<!-- lit: Altena never leaves my side, not even for a moment. I hadn't meant to bring her on this expedition either, but I couldn't leave Altena behind, crying and screaming. But you are quite right, as you say. I understand; I will return to the country. -->
**Quan:** {pause 16}エスリン､すまない
きみのきもちはよくわかるが､
国には生まれたばか⅛りのリーフもいる‖‖

子供達には母親が必要だ
国の守りに残したフィンとともに
私の帰りを待っていてくれ‖
<!-- lit: Ethlyn, I'm sorry. I understand your feelings well, but at home there is also Leif, just born. The children need a mother. Wait for my return together with Finn, whom I left to guard the country. -->

**Ethlyn:** はい､でもあと少しだけ･･･
少しだけでいいから･･･
おそばにいさせてください‖

おねがい､キュアン･･･
<!-- lit: Yes, but just a little longer... Just a little is enough... Please let me stay by your side. Please, Quan... -->
**Quan:** {pause 16}エスリン･･･わかったよ
あと､少しだけなら
{wait_press}
<!-- lit: Ethlyn... all right. If it's only a little longer. -->

### Travant
<!-- trigger: Thracia phase, any turn, after Rubeck is seized; once -->

#### `ThraciaSpawn1`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Travant on the right. -->
<!-- speaker: Travant -->
@right TravantCh05
{font_0}くくくっ･･･キュアンめ
われらが後をつけてるとも知らず
女連れとはのんきなものよ‖

レンスターのランスリッターも
もはやこれまでだな
‖

砂漠に足を取られては､
やつらも満足に戦えまい
‖

よし､行くぞ！
トラキアのゆめは
今や我らが手中にある！{wait_press}
<!-- lit: Ku ku ku... that Quan. Not knowing we are tailing him, bringing a woman along; how carefree. Even Leinster's Lance Ritter are finished now. With their feet caught in the desert, they won't be able to fight properly either. Good, let's go! Thracia's dream is now in our grasp! -->

### The Ambush Is Seen
<!-- trigger: Thracia phase, any turn, after Rubeck is seized; once -->

#### `ThraciaSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}なに！？　トラキアの竜騎士団だと！
くっ､しまった！
トラバントに後をつけられたか！‖
<!-- lit: What?! Thracia's dragon knights?! Damn, I've blundered! Was I followed by Travant?! -->

@left Ethlyn
<!-- direction: Ethlyn appears on the left. -->
**Quan:** エスリン！！　逃げろ！
砂漠の中では､我らは戦えない！
‖
<!-- lit: Ethlyn!! Run! In the desert we cannot fight! -->

**Ethlyn:** で､でも･･･あなた･･･
<!-- lit: B-but... dear... -->
**Quan:** {pause 16}エスリン､ヤツらはハイエナだ
女子供と言えども容赦はない
‖‖

トラキアは以前から
わが国をねらっていた
‖

今回の遠征にも兵力の半分を
フィンに委ねて国に残したのは､
トラキアの動きにそなえての事だった‖

しか⅛しまさか､
我らの後を追ってくるとは
思いもしなかった‖

これは･･･私のあやまりだ
‖
<!-- lit: Ethlyn, those fellows are hyenas. They show no mercy even to women and children. Thracia has long had its eye on our country. Leaving half our forces with Finn at home on this expedition was to prepare for Thracia's movements. But I never imagined they would follow after us. This... is my mistake. -->

**Ethlyn:** キュアン､あきらめないで､大丈夫よ
みんなで戦えばなんとかなります
さいごまでがんばりましょう\
<!-- lit: Quan, don't give up, it will be all right. If we all fight, we'll manage somehow. Let's do our best to the end. -->
**Quan:** {pause 16}エスリン･･･すまない･･･
{wait_press}
<!-- lit: Ethlyn... I'm sorry... -->

## Ethlyn Dies
<!-- trigger: Defeated: Ethlyn; once -->
<!-- setting: EXT. MAP — THRACIA'S COMMANDER LEARNS OF ALTENA -->
<!-- direction: Alive branch: Travant alone on the right for. Dead branch: Travant on the left, Magon on the right. -->

### Death Ethlyn: If Quan Lives
<!-- trigger: Defeated: Ethlyn; if Quan is alive -->

#### `EthlynDiedQuanAlive1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right TravantCh05
<!-- speaker: Travant -->
{font_0}なに？
敵の女が､子供を連れていただと･･･
キュアンの娘だな･･･これは面白い‖

ヤツに言え､
ゲイボルグを捨てろ､
さもないと娘を殺すとな‖

･･･ふふふっ
あの男のことだ､イヤとは言えまいよ
{wait_press}
<!-- lit: What? The enemy woman had a child with her, you say... So she is Quan's daughter... this is interesting. Tell that fellow: throw away Gae Bolg, or else I will kill the daughter. ...Heh heh heh. Knowing that man, he will not be able to say no. -->

#### `EthlynDiedQuanAlive2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Quan
{font_0}なに！　アルテナが･･･
そうか･･･エスリンは･･･
わかった･･･もはやこれまでだな･･･‖

ゲイボルグは捨てる
だから､娘に手をふれるなと言え！
{wait_press}
<!-- lit: What! Altena is... I see... Ethlyn is... Understood... this is the end, then. I will throw away Gae Bolg. So tell them not to lay a hand on my daughter! -->

### Death Ethlyn: If Quan Is Dead
<!-- trigger: Defeated: Ethlyn; if Quan is dead -->

#### `EthlynDiedQuanDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left TravantCh05
@right Magon
<!-- speaker: Travant -->
**TravantCh05:** {font_0}なに？　敵の女が､
小さな子供を連れていただと･･･
キュアンの娘だな･･･これは面白い‖

わしによこせ
わしがゲイボルグの槍とともに､
トラキアへ連れて帰る\
<!-- lit: What? The enemy woman had a small child with her, you say... So she is Quan's daughter... this is interesting. Hand her over to me. I will take her back to Thracia together with Gae Bolg's spear. -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: This is an unexpected thing... What will you do with her, taking her back to Thracia? -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: Fool! It has nothing to do with you!! Do not stick your mouth into what is not your business!! -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
{wait_press}
<!-- lit: Yes, sir; I am very sorry. Then I shall go to pursue Sigurd's army. -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
うむっ､たのん⅛だぞ！
{wait_press}
<!-- lit: Mm. I am counting on you! -->

## Reptor and Aida
<!-- act: Belhalla -->
<!-- setting: EXT. VELTHOMER — MAP -->

### Reptor Orders the Charge
<!-- trigger: Any turn, Frisia phase, once the army nears Velthomer or fights Frisia; before Aida's betrayal -->

#### `ReptorCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}ようし､今がチャンスだ！
ヴェルトマーの炎魔道士とも協力して
一気に敵を撃破せよ！{wait_press}
<!-- lit: All right, now is the chance! Cooperate even with Velthomer's fire mages and smash the enemy in one go! -->

### Aida Turns on Reptor
<!-- trigger: Player phase start, after Reptor's charge -->

#### `AidaBetrayal`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

<!-- direction: Aida on the right, on the corridor background. -->
@right DialogueAida
{font_0}よし､手はず通り
レプトールの軍団を攻撃する
‖

皆殺しにするんだ
一人も生か⅛しておくんじゃないよ
{wait_press}
<!-- lit: Good, as planned. We attack Reptor's army. Kill them all. Don't leave a single one alive. -->

### Reptor Learns of the Betrayal
<!-- trigger: Frisia phase after the betrayal; if Reptor is alive -->

#### `ReptorBetrayalResponse`
<!-- box: macroMapDialogue (224px, 3 rows) -->

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}なっ､なんだと！
ヴェルトマーが裏切っただと！？
くっ･･･アルヴィスに謀られたか･･･{wait_press}
<!-- lit: Wh-what?! Velthomer has betrayed us?! Ugh... was I tricked by Arvis... -->

## The Ending: Belhalla
<!-- trigger: Talk: Sigurd → Aida; once Reptor is dead -->
<!-- setting: EXT. VELTHOMER — MAP -->
<!-- direction: The screen fades in on Belhalla; the surviving units appear in a column from (twelve of them one by one seven more placed at once). A Velthomer fire mage (guard) and Deirdre walk in from. -->

### Aida's Welcome
#### `Ending1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueAida
@right Sigurd
<!-- direction: Aida on the left, Sigurd on the right. -->
**Aida:** {font_0}これはシグルド様
よくご無事でいらっしゃいました
<!-- lit: Why, Lord Sigurd. It is good that you have come through safely. -->
**Sigurd:** {pause 16}これはいったいどういうことだ
なぜヴェルトマーが私を助けてくれる？
{wait_press}
<!-- lit: What on earth is the meaning of this? Why does Velthomer help me? -->
**Aida:** {scroll_all}
シグルド様が無実であることは
アルヴィス様もごぞんじなのです
‖

すべてはレプトール､
ランゴバルト両公爵のはか⅛りごとだと
アルヴィス様はおっしゃっていました‖

ただ､今までは両公爵の勢力も強く､
アルヴィス様も手が出せなかったのです
<!-- lit: Lord Arvis also knows that Lord Sigurd is innocent. He said that all of it was the scheme of the two dukes, Reptor and Lombard. It is only that until now the two dukes' power was strong, and Lord Arvis could not lay a hand on them. -->
**Sigurd:** {pause 16}そうだったのか
･･･それはありがたいことだ
‖‖

これでわが父の汚名も
晴らすことができるのだな
‖
<!-- lit: Was that so. ...That is something to be grateful for. Now my father's disgrace too can be cleared, can it. -->

**Aida:** はい､アルヴィス様は国王陛下と共に､
バーハラでシグルド様が
おいでになるのを待っておられます‖

どうか､
王都バーハラにおいでください
<!-- lit: Yes. Lord Arvis, together with His Majesty the King, is waiting at Belhalla for Lord Sigurd to come. Please, come to the royal capital Belhalla. -->
**Sigurd:** {pause 16}そうか､わかった､すぐに行こう
{wait_press}
<!-- lit: I see, understood, I'll go at once. -->
**Aida:** {scroll_all}
アルヴィス様はバーハラの全軍をもって
シグルド様をお迎えなされるはず
‖

シグルド様の凱旋式として､
国を挙げての､おいわいとなるでしょう
<!-- lit: Lord Arvis should receive Lord Sigurd with the whole army of Belhalla. As Lord Sigurd's triumphal ceremony, it will be a celebration by the whole country. -->
**Sigurd:** {pause 16}ありがとう
これでわれらの苦しい戦いも
ようやく終わる‖‖

ともに戦ってくれた部下達にも､
やっと報いることができるのだな
‖
<!-- lit: Thank you. With this, even our painful battle is finally over. I can finally repay the men who fought with me, can't I. -->

**Aida:** はい･･･
<!-- lit: Yes... -->
{wait_press}

### Arvis at Belhalla
#### `Ending2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left ArvisChPrologue
@right Sigurd
<!-- direction: Arvis on the left, Sigurd on the right; song as the scene opens on Belhalla. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}シグルドどの､
晴れての凱旋､めでたいことだ
<!-- lit: Lord Sigurd, your triumphal return, with the name cleared, is a happy thing. -->
**Sigurd:** {pause 16}これはアルヴィス卿､
わざわざお迎えいただきおそれいります
ところで､陛下はどちらに？{wait_press}
<!-- lit: Why, Lord Arvis. I am obliged that you went to the trouble of receiving me. By the way, where is His Majesty? -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
陛下はおもいご病気で､
もはや身を起こすこともかなわぬ
‖

よって､今では私が
政務のすべてを代行している
<!-- lit: His Majesty is gravely ill and can no longer even raise his body. Therefore now I am acting for him in all the affairs of state. -->
**Sigurd:** {pause 16}そうだったのですか
それはお気の毒なことです
‖‖

私のことでも､陛下にはずいぶん
ご心痛をおかけしました
‖

後ほど王宮にまいり､
おわびをいたします
‖
<!-- lit: Was that so. That is a pity. Over my affair too, I caused His Majesty great distress. I will go to the palace later and apologize. -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** それにはおよばぬよ
<!-- lit: That will not be necessary. -->
**Sigurd:** {play_sfx2b $E2}{pause 16}えっ？
{wait_press}{play_song $8D}{pause 16}\
<!-- lit: Huh? -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
卿には反逆者としてここで死んでもらう
王に目通りはかなわぬ
<!-- lit: You will die here as a traitor. You cannot have an audience with the King. -->
**Sigurd:** {pause 16}な､なんと･･･アルヴィス卿､
それはどういうことです！
{wait_press}
<!-- lit: Wh-what... Lord Arvis, what is the meaning of this! -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
ふふふ･･･いまごろ気づくとは､
貴公も甘いな
‖

貴公は父親のバイロン卿と共謀して､
王家のさんだつを謀った
その事実になんら変わりはないのだよ‖

私は王女ディアドラの夫として､
貴公を討伐せねばならぬ
シグルドよ､悪く思うなよ\
<!-- lit: Fufufu... To notice only now; you are naive, aren't you. You conspired with your father Lord Byron and plotted the usurpation of the royal house. That fact has not changed in the slightest. As husband of Princess Deirdre I must put you down. Sigurd, don't think ill of me. -->
**Sigurd:** {pause 16}王女ディアドラ！？
･･････それは･･･
{wait_press}
<!-- lit: Princess Deirdre!? ...That is... -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
そうか､貴公はまだ知らなかったな
めいどのみやげに､
わが妻をしょうかいしておこう‖

ディアドラ､来なさい
{wait_press}
<!-- lit: Oh yes, you did not know yet. As a souvenir for the underworld, let me introduce my wife. Deirdre, come here. -->

### Deirdre
#### `Ending3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left ArvisChPrologue
@right Deirdre
<!-- direction: Arvis on the left, Deirdre on the right. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {font_0}ディアドラ､この男が君の父上を殺した
バイロン卿の息子､シグルドだ
うらみ言の一つでも言ってやれ‖
<!-- lit: Deirdre, this man killed your father. Lord Byron's son, Sigurd. Say at least one word of resentment to him. -->

@swap left Sigurd
<!-- direction: Deirdre stays on the right. -->
**Deirdre:** この方が･･･シグルド･･･さま･･･
‖
<!-- lit: This person is... Sigurd... sama... -->

**Sigurd:** え？　ディアドラ！？･･････まさか･･･
<!-- lit: Eh? Deirdre!? ...Can it be... -->
**Deirdre:** {pause 16}･･････なぜそのように･･･わたしを･･･
{wait_press}
<!-- lit: ...Why, that way... me... -->
**Sigurd:** {scroll_all}
ディアドラ､そうだね！　きみなんだね！！
ああっ･･･
<!-- lit: Deirdre, it is you, isn't it! It's you! Ah... -->
**Deirdre:** {pause 16}わたしを･･･ごぞんじなのですか･････
{wait_press}
<!-- lit: Do you... know me...? -->
**Sigurd:** {scroll_all}
きみは！　きみは私の･･･
‖
<!-- lit: You! You are my... -->

@swap left ArvisChPrologue
<!-- speaker: Arvis -->
{font_0}もういい
ディアドラ､下がっていなさい
‖

この男は危険だ
反逆者として処罰しなければならない
<!-- lit: Enough. Deirdre, stay back. This man is dangerous. He must be punished as a traitor. -->
**Deirdre:** {pause 16}でも･･･この方は･･･
おねがい､もう少しお話を･･･
{wait_press}
<!-- lit: But... this person... Please, a little more talk... -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
だめだ､おい誰か､姫を安全な場所へ！
<!-- lit: No. Hey, someone, take the princess to a safe place! -->
**Deirdre:** {pause 16}待って！　アルヴィス様
･･･もう少しだけ･･･
{wait_press}
<!-- lit: Wait! Lord Arvis... just a little more... -->

### Arvis Gives the Order
<!-- trigger: Ending; if any of Naoise through Brigid is alive, else Sigurd alone -->

#### `Ending4SigurdAndParty`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right ArvisChPrologue
<!-- direction: Sigurd on the left, Arvis on the right. -->
**Sigurd:** {font_0}ま､待て！！　ディアドラ！！
アルヴィス､頼む！
あのひとは､私の･･･\
<!-- lit: W-wait! Deirdre! Arvis, I beg you! That person is my... -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドとその一党を捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: Enough, say nothing! Right, I tell the whole army: seize the traitor Sigurd and his party. There's no need to keep them alive. Execute them on the spot!! -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: Arvis! ...You bastard!! -->
{wait_press}

#### `Ending4SigurdAlone`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right ArvisChPrologue
**Sigurd:** {font_0}ま､待て！！　ディアドラ！！
アルヴィス､頼む！
あのひとは､私の･･･\
<!-- lit: Same as `Ending4SigurdAndParty`. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドを捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: Enough, say nothing! Right, I tell the whole army: seize the traitor Sigurd. There's no need to keep him alive. Execute him on the spot!! -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: Same as `Ending4SigurdAndParty`. -->
{wait_press}

## The Memorial
<!-- trigger: The Chapter 5 ending, after Arvis's attack: the fallen and the missing, over the map -->

#### `Epilogue/Memorial88ED92`
<!-- box: world-map (240px, 2 rows) -->

{font_0}シレジアの王子､レヴィン
<!-- lit: Prince of Silesse, Lewyn -->
{wm_load_portrait $02, PortraitLewyn}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDAD`
<!-- box: world-map (240px, 2 rows) -->

{font_0}シレジアの天馬騎士､フュリー
<!-- lit: Pegasus knight of Silesse, Erinys -->
{wm_load_portrait $02, PortraitErinys}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDCC`
<!-- box: world-map (240px, 2 rows) -->

旅の踊り子､シルヴィア
<!-- lit: Traveling dancer, Silvia -->
{wm_load_portrait $02, PortraitSilvia}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EDE9`
<!-- box: world-map (240px, 2 rows) -->

{font_0}エッダの司祭､クロード
<!-- lit: Priest of Edda, Claude -->
{wm_load_portrait $02, PortraitClaude}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EE03`
<!-- box: world-map (240px, 2 rows) -->

{font_0}フリージの公女､ティルテュ
<!-- lit: Duchess-daughter of Frisia, Tailtiu -->
{wm_load_portrait $02, PortraitTailtiu}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EE1F`
<!-- box: world-map (240px, 2 rows) -->

{font_0}ユングヴィの公女､ブリギッド
<!-- lit: Duchess-daughter of Yngvi, Brigid -->
{wm_load_portrait $02, PortraitBrigid}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88E9E5`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Portraits of Quan, Ethlyn, Sigurd (and dynamically any fallen/missing Gen 1 units via ASMC) fade in and out. -->
{font_0}かくして､ひとつの時代は終わった
{nl}
イザークへの遠征に端を発した
グランベルの動乱は
一人の若者を数奇な運命へと導き
そして､いくたの悲しい物語と共に
はかなくも消えた
{play_sfx2b $E7}
{nl}
{play_song $0B}戦い途上において､傷つき倒れた者
{nl}
レンスターの王子､キュアン
{wm_load_portrait $02, PortraitQuan}
{nl}
{wm_fade_out_portrait $02}{font_0}その妻､エスリン
{wm_load_portrait $02, PortraitEthlyn}
{nl}
{wm_fade_out_portrait $02}{asmc rlASMCFirstGenerationEndingFallenNaoise}{asmc rlASMCFirstGenerationEndingFallenAlec}{asmc rlASMCFirstGenerationEndingFallenArden}{asmc rlASMCFirstGenerationEndingFallenLex}{asmc rlASMCFirstGenerationEndingFallenAzel}{asmc rlASMCFirstGenerationEndingFallenAyra}{asmc rlASMCFirstGenerationEndingFallenEdain}{asmc rlASMCFirstGenerationEndingFallenMidir}{asmc rlASMCFirstGenerationEndingFallenJamke}{asmc rlASMCFirstGenerationEndingFallenLachesis}{asmc rlASMCFirstGenerationEndingFallenBeowulf}{asmc rlASMCFirstGenerationEndingFallenChulainn}{asmc rlASMCFirstGenerationEndingFallenDew}{asmc rlASMCFirstGenerationEndingFallenLewyn}{asmc rlASMCFirstGenerationEndingFallenErinys}{asmc rlASMCFirstGenerationEndingFallenSilvia}{asmc rlASMCFirstGenerationEndingFallenClaude}{asmc rlASMCFirstGenerationEndingFallenTailtiu}{asmc rlASMCFirstGenerationEndingFallenBrigid}
{font_0}そしてシアルフィの公子､シグルド
{wm_load_portrait $02, PortraitSigurd}
{nl}
{wm_fade_out_portrait $02}
{asmc rlASMCFirstGenerationEndingMissingHeader}{asmc rlASMCFirstGenerationEndingMissingNaoise}{asmc rlASMCFirstGenerationEndingMissingAlec}{asmc rlASMCFirstGenerationEndingMissingArden}{asmc rlASMCFirstGenerationEndingMissingLex}{asmc rlASMCFirstGenerationEndingMissingAzel}{asmc rlASMCFirstGenerationEndingMissingAyra}{asmc rlASMCFirstGenerationEndingMissingEdain}{asmc rlASMCFirstGenerationEndingMissingMidir}{asmc rlASMCFirstGenerationEndingMissingJamke}{asmc rlASMCFirstGenerationEndingMissingLachesis}{asmc rlASMCFirstGenerationEndingMissingBeowulf}{asmc rlASMCFirstGenerationEndingMissingChulainn}{asmc rlASMCFirstGenerationEndingMissingDew}{asmc rlASMCFirstGenerationEndingMissingLewyn}{asmc rlASMCFirstGenerationEndingMissingErinys}{asmc rlASMCFirstGenerationEndingMissingSilvia}{asmc rlASMCFirstGenerationEndingMissingClaude}{asmc rlASMCFirstGenerationEndingMissingTailtiu}{asmc rlASMCFirstGenerationEndingMissingBrigid}
若者達は､理想を求めて戦った
しかし､そのゆめもかなわぬまま
戦場に散った
{nl}
彼らの戦いが
いったい何であったのか
{nl}
そして､光は････････
<!-- lit: Thus, one era ended. / The upheaval of Grannvale, which originated in the expedition to Isaach, / guided one young man toward a strange/checkered fate, / and, together with countless sad tales, / fleetingly vanished. / Those who were wounded and fell in the midst of battle: / The Prince of Leinster, Quan / His wife, Ethlyn / And the young noble of Chalphy, Sigurd / The youths fought seeking ideals. / Yet, with those dreams unfulfilled, / they scattered/fell upon the battlefield. / What on earth was their battle? / And the light is........ -->
{nl}
{nl}
{pause 100}\

#### `Epilogue/Memorial88EBFD`
<!-- box: map/default (224px, 3 rows) -->

{font_0}また､最後まで
シグルドとともにありながら
バーハラでの戦いに敗れて､
生死不明の者
<!-- lit: Also, those who, while remaining with Sigurd to the very end, / were defeated in the battle at Belhalla, / and whose life or death is unknown: -->
{nl}

#### `Epilogue/Memorial88EC34`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Naoise's portrait fades in and out. -->
{font_0}シアルフィの騎士､ノイッシュ
<!-- lit: Knight of Chalphy, Naoise -->
{wm_load_portrait $02, PortraitNaoise}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC51`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Alec's portrait fades in and out. -->
{font_0}シアルフィの騎士､アレク
<!-- lit: Knight of Chalphy, Alec -->
{wm_load_portrait $02, PortraitAlec}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC6C`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Arden's portrait fades in and out. -->
{font_0}シアルフィの重騎士､アーダン
<!-- lit: Heavy Knight of Chalphy, Arden -->
{wm_load_portrait $02, PortraitArden}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC8A`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Lex's portrait fades in and out. -->
{font_0}ドズルの公子､レックス
<!-- lit: Young Noble of Dozel, Lex -->
{wm_load_portrait $02, PortraitLex}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECA4`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Azel's portrait fades in and out. -->
{font_0}ヴェルトマーの公子､アゼル
<!-- lit: Young Noble of Velthomer, Azel -->
{wm_load_portrait $02, PortraitAzel}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECC0`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Ayra's portrait fades in and out. -->
{font_0}イザークの王女､アイラ
<!-- lit: Princess of Isaach, Ayra -->
{wm_load_portrait $02, PortraitAyra}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECDA`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Edain's portrait fades in and out. -->
{font_0}ユングヴィの公女､エーディン
<!-- lit: Noble Daughter of Yngvi, Edain -->
{wm_load_portrait $02, PortraitEdain}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECF7`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Midir's portrait fades in and out. -->
{font_0}ユングヴィの弓騎士､ミデェール
<!-- lit: Bow Knight of Yngvi, Midir -->
{wm_load_portrait $02, PortraitMidir}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED16`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Jamke's portrait fades in and out. -->
{font_0}ヴェルダンの王子､ジャムカ
<!-- lit: Prince of Verdane, Jamke -->
{wm_load_portrait $02, PortraitJamke}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED32`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Lachesis's portrait fades in and out. -->
{font_0}ノディオンの王女､ラケシス
<!-- lit: Princess of Nordion, Lachesis -->
{wm_load_portrait $02, PortraitLachesis}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED4E`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Beowulf's portrait fades in and out. -->
自由騎士､ベオウルフ
<!-- lit: Free Knight, Beowulf -->
{wm_load_portrait $02, PortraitBeowulf}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED68`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Chulainn's portrait fades in and out. -->
剣闘士､ホリン
<!-- lit: Gladiator, Chulainn -->
{wm_load_portrait $02, PortraitChulainn}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ED7D`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Dew's portrait fades in and out. -->
盗賊､デュー
<!-- lit: Thief, Dew -->
{wm_load_portrait $02, PortraitDew}
{nl}
{wm_fade_out_portrait $02}\

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: EXT. MAP — FIELD CONVERSATIONS -->

### Talk Anyone-Aida
<!-- trigger: Talk: anyone → Aida -->

#### `AnyoneAidaTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left DialogueAida
{right}{open_box}{load_slot_portrait}\
**Aida:** 話をしているときではありません
レプトールを倒してから､
シグルド様がおいで下さい{wait_press}
<!-- lit: This is no time to be talking. After you have felled Reptor, Lord Sigurd should please come. -->

### Talk Edain-Brigid
<!-- trigger: Talk: Edain → Brigid; until Andre dies -->

#### `EdainBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Brigid
**Edain:** {font_0}お姉様､どうかされたのですか？
<!-- lit: Elder Sister, has something happened to you? -->
**Brigid:** {pause 16}{font_0}エーディン､アンドレイのことは
あなたもきいたでしょう
{wait_press}
<!-- lit: Edain, you too must have heard about Andre, haven't you? -->
**Edain:** {scroll_all}
{font_0}はい､父上を手にかけたうえ､
シレジアのマーニャ様まで･･･
‖

アンドレイは
悪魔にみいられたのでしょうか
<!-- lit: Yes. After laying his hand on our father, even Lady Mahnya of Silesse... Has Andre been possessed by a devil? -->
**Brigid:** {pause 16}私はアンドレイを殺します
彼にこれ以上罪をおかさせないためにも
しかたのないことです‖‖

エーディンはわかってくれますね
‖
<!-- lit: I will kill Andre. Also so that I do not let him commit more sin, it cannot be helped. You will understand, will you not, Edain? -->

**Edain:** {font_0}お姉様･･･
<!-- lit: Elder Sister... -->
**Brigid:** {pause 16}辛いけどがまんしてね
彼の罪は私たちの罪でもあるの
‖‖

私の手は血に汚れるけれど
エーディンだけにはわかってほしい
‖
<!-- lit: It is painful, but bear it, will you. His sin is also our sin. My hands will be dirtied with blood, but I want only you, Edain, to understand. -->

**Edain:** {font_0}はい･･･ブリギッド姉様･･･
{wait_press}
<!-- lit: Yes... Sister Brigid... -->

### Talk Claude-Edain
<!-- trigger: Talk: Claude → Edain; if married; until Reptor dies -->

#### `ClaudeEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Claude
@right Edain
**Claude:** {font_0}エーディン､いよいよ最後の戦いですね
<!-- lit: Edain, it is finally the last battle, isn't it. -->
**Edain:** {pause 16}{font_0}はい､クロード様･･･
{wait_press}
<!-- lit: Yes, Lord Claude... -->
**Claude:** {scroll_all}
{font_0}これをあなたにわたしておきます
若い兵士たちを助けてあげなさい
<!-- lit: I will give you this, to keep. Help the young soldiers. -->
**Edain:** {pause 16}{font_0}これは､レスキューの杖ですね
でもどうして･･･
{wait_press}
<!-- lit: This is a Rescue staff, isn't it. But why... -->
**Claude:** {scroll_all}
{font_0}これは誰にも話していないことですが
妻であるあなただけには話しておきます
‖

よくききなさい
この戦いは私たちの敗北で終わります
主だったものはすべて死にます\
<!-- lit: This is something I have not told anyone, but I will tell it only to you, who are my wife. Listen well. This battle will end in our defeat. All the principal ones will die. -->
**Edain:** {pause 16}{font_0}え･･･！？
{wait_press}
<!-- lit: Eh...!? -->
**Claude:** {scroll_all}
{font_0}ブラギの塔で神の声をきいたときには
私も信じられませんでした
‖

しか⅛し､これが運命なのです
むろん私も死ぬでしょう
だから､あなたにこの杖を託すのです\
<!-- lit: When I heard the voice of God at the Tower of Bragi, I too could not believe it. But this is fate. Of course I too will die. That is why I entrust you with this staff. -->
**Edain:** {pause 16}{font_0}そんな･･･ウソです！！
そんなことは信じられません！！
‖‖

どうか･･･
どうかウソだとおっしゃって下さい･･･
‖
<!-- lit: Such a... It is a lie!! I cannot believe such a thing!! Please... please say it is a lie... -->

**Claude:** {font_0}エーディン､悲しむことはありません
私たちの死で
すべてが終わるわけではない‖

生あるものが死に､
形あるものが失われるのは仕方のない事､
しか⅛し無になるわけではない‖

より完全なものへと形を変えるのです
死を恐れてはいけない
失うことを恐れてはいけません\
<!-- lit: Edain, there is no need to grieve. It is not that everything ends with our deaths. That living things die and things with form are lost is unavoidable, but it does not mean they become nothing. They change their form into something more complete. You must not fear death. You must not fear loss. -->
**Edain:** {pause 16}{font_0}でも､クロード様･･･
{wait_press}
<!-- lit: But, Lord Claude... -->
**Claude:** {scroll_all}
私は死んだとしても､また生まれます
‖

ほら､すでにあなたの中にも
新しい命が･･･
それが私かもしれないのです‖

だから､エーディンは生きねばなりません
<!-- lit: Even if I die, I will be born again. Look, already within you too there is a new life... It may be that that is me. That is why you, Edain, must live. -->
**Edain:** {pause 16}{font_0}そんな･･･クロード様はずるい
わたし一人で生きて行けと言うのですか！
{wait_press}
<!-- lit: Such... Lord Claude is unfair. You tell me to live on alone, by myself?! -->
**Claude:** {scroll_all}
{font_0}エーディン､
私はあなたとめぐりあえて幸せでした
どうか許してくださいね･･･\
<!-- lit: Edain, I was happy to have met you. Please forgive me... -->
**Edain:** {pause 16}{font_0}クロード様･･･
{wait_press}
<!-- lit: Lord Claude... -->

### Talk Dew-Jamke
<!-- trigger: Talk: Dew → Jamke; after Rubeck is seized -->

#### `DewJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dew
@right Jamke
**Dew:** {font_0}ジャムカ･･･
<!-- lit: Jamke... -->
**Jamke:** {pause 16}{font_0}なんだデュー､まだいたのか
もうおまえの出番はないんだよ
はやくどこへでも消えちまいな{wait_press}
<!-- lit: What, Dew, are you still here? There is no more turn for you. Hurry up and vanish off anywhere. -->
**Dew:** {scroll_all}
{font_0}ジャムカまでそんなことを言うんだね
なんだかみんなおか⅛しいよ
‖

勝利は近いはずなのに
みんなピリピリしてる
どうしてなのさ\
<!-- lit: Even you say such a thing, Jamke. Somehow everyone is strange. Victory should be near, and yet everyone is edgy. Why is that? -->
**Jamke:** {pause 16}{font_0}あっ､ごめん･･･
そうだな､確かにイライラしてる
どうしてなのかな･･･{wait_press}
<!-- lit: Ah, sorry... You're right, I'm certainly irritated. I wonder why... -->
**Dew:** {scroll_all}
{font_0}･･･ジャムカ､
おいらさ､ジャムカのこと好きだよ
‖

いろいろとからかったりしたけど
ごめんね
<!-- lit: ...Jamke, I, you know, like you. I teased you in all sorts of ways, but sorry. -->
**Jamke:** {pause 16}{font_0}おいおい､急になにを言い出すんだ
デューだっておか⅛しいぞ
{wait_press}
<!-- lit: Hey, hey, what are you suddenly starting to say? You're strange too, Dew. -->
**Dew:** {scroll_all}
{font_0}いや､ただ､ちょっとね･･･
じゃ､おいら行く､またね
{pause 32}{scroll}
<!-- lit: No, it's just, a little, you know... Well, I'm going. See you. -->

{close_box}{unload_portrait}
**Jamke:** {font_0}デューも何かを感じてる･･･
{wait_press}
<!-- lit: Dew too is sensing something... -->

### Talk Alec-Naoise
<!-- trigger: Talk: Alec → Naoise -->

#### `AlecNaoiseTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Alec
@right Naoise
**Alec:** {font_0}ノイッシュ､いよいよだな
<!-- lit: Naoise, it's finally time, isn't it. -->
**Naoise:** {pause 16}{font_0}ああ･･･
{wait_press}
<!-- lit: Yeah... -->
**Alec:** {scroll_all}
{font_0}いろいろと世話になった
<!-- lit: You've looked after me in all sorts of ways. -->
**Naoise:** {pause 16}俺もな･･･
{wait_press}
<!-- lit: Me too... -->
**Alec:** {scroll_all}
{font_0}たのしかったぜ
<!-- lit: It was fun. -->
**Naoise:** {pause 16}{font_0}そうだな･･･
{wait_press}
<!-- lit: That's so... -->
**Alec:** {scroll_all}
{font_0}じゃあ､元気でな
<!-- lit: Well then, take care. -->
**Naoise:** {pause 16}{font_0}おまえもな･･･
{wait_press}
<!-- lit: You too... -->

### Talk Lex-Azel
<!-- trigger: Talk: Lex → Azel; after Rubeck is seized -->

#### `LexAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Azel
**Lex:** {font_0}アゼル､元気ないな､どうした？
<!-- lit: Azel, you have no spirit; what is it? -->
**Azel:** {pause 16}{font_0}レックス･･･きみは平気なのか？
{wait_press}
<!-- lit: Lex... are you all right? -->
**Lex:** {scroll_all}
{font_0}ん？　･･･ああ､オヤジのことか･･･
<!-- lit: Hm? ...Ah, you mean about my old man... -->
**Azel:** {pause 16}{font_0}うん･･･
{wait_press}
<!-- lit: Yeah... -->
**Lex:** {scroll_all}
{font_0}そうだな･･･
なんともないと言えばウソになるけど
しかたないよ‖

オヤジは罪もないおおぜいの人を殺した
当然のむくいだと思う･･･
<!-- lit: Well... if I said it was nothing at all, it would become a lie, but it can't be helped. The old man killed lots of innocent people. I think it's a deserved retribution... -->
**Azel:** {pause 16}{font_0}レックスは強いな､ボクはだめだよ
兄のことを思うと体がふるえてしまう
{wait_press}
<!-- lit: You are strong, Lex; I'm no good. When I think of my brother, my body ends up trembling. -->
**Lex:** {scroll_all}
{font_0}アルヴィス卿は不思議な人だ
俺達にはやさしかったし
決して悪人だとは思えないのになぜ･･･\
<!-- lit: Lord Arvis is a strange person. He was kind to us, and I can't think of him as a bad man at all, and yet why... -->
**Azel:** {pause 16}{font_0}うん･･･
ボクにとっては父親以上の人だった
‖‖

でも､ときどき
人が変わったように恐ろしくなった
だから･･･‖
<!-- lit: Yeah... To me he was someone more than a father. But sometimes he became frightening, as if he were a changed person. So... -->

**Lex:** {font_0}だからアルヴィス卿のところから
逃げだしてきたんだろ
‖

それでいいのさ､アゼル
おまえにはおまえの生き方がある
あまり気にするな\
<!-- lit: That's why you ran away from Lord Arvis's place, right? That's fine, Azel. You have your own way of living. Don't worry about it too much. -->
**Azel:** {pause 16}{font_0}そうだね･･･
{wait_press}
<!-- lit: You're right... -->

### Talk Sigurd-Ayra
<!-- trigger: Talk: Sigurd → Ayra; after Rubeck is seized -->

#### `SigurdAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Ayra
**Sigurd:** {font_0}アイラ！？　なぜここにいる？
シャナンたちと一緒に
イザークに行けと言ったはずだ\
<!-- lit: Ayra!? Why are you here? I should have told you to go to Isaach together with Shanan and the others. -->
**Ayra:** {pause 16}{font_0}きもちはうれしいが
それでは私の気がすまない
悪いが最後まで残らせてもらう{wait_press}
<!-- lit: I'm glad of the feeling, but that wouldn't satisfy my mind. Sorry, but I will have you let me stay to the end. -->
**Sigurd:** {scroll_all}
{font_0}バカな･･･きみが行かないでどうする
きみはシャナンを守ると誓ったのだろう
<!-- lit: Nonsense... what will you do if you don't go? You swore to protect Shanan, didn't you. -->
**Ayra:** {pause 16}{font_0}ああ､死んだ兄に約束したからな･･･
‖‖

だが､シャナンは
もう一人でも立派に生きて行ける
私のつとめは終わった‖
<!-- lit: Yes, because I promised my dead brother... But Shanan can already live splendidly even alone. My duty is over. -->

**Sigurd:** {font_0}しか⅛し･･･
<!-- lit: But... -->
**Ayra:** {pause 16}{font_0}イザークには帰る
ただ⅛し､この戦いが終わってからだ
‖‖

そして､シグルドどの･･･
その時はあなたも一緒だ
{wait_press}
<!-- lit: I will return to Isaach. But only after this battle is over. And, Lord Sigurd... at that time you will be with me too. -->

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Azel on the right. -->

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Azel
**Tailtiu:** {font_0}アゼル､行かないで！
<!-- lit: Azel, don't go! -->
**Azel:** {pause 16}{font_0}ティルテュ､約束だろ
きみはシレジアに行け
ボクもあとからきっと行く{wait_press}
<!-- lit: Tailtiu, it was a promise, wasn't it. You go to Silesse. I'll surely go afterwards too. -->
**Tailtiu:** {scroll_all}
{font_0}でも･･･
<!-- lit: But... -->
**Azel:** {pause 16}{font_0}きみはフリージ軍とは戦えない
それともティルテュは自分の父親を
本当に殺せると思っているのか！{wait_press}
<!-- lit: You can't fight the Frisia army. Or do you think you can really kill your own father? -->
**Tailtiu:** {scroll_all}
{font_0}それは･･･できないわ･･･
<!-- lit: That... I can't do that... -->
**Azel:** {pause 16}{font_0}それでいいんだよ
平気で父親を殺せるような人なら
ボクは愛してはいない‖‖

ティルテュ､子供達をたのんだよ
‖
<!-- lit: That's all right. If you were someone who could kill her father without a care, I would not love you. Tailtiu, I entrust the children to you. -->

**Tailtiu:** {font_0}アゼル！！
{wait_press}
<!-- lit: Azel!! -->

### Talk Tailtiu-Claude
<!-- trigger: Talk: Tailtiu → Claude; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Claude on the right. -->

#### `TailtiuClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Claude
**Tailtiu:** {font_0}クロード様､わたしどうしたらいいの
<!-- lit: Lord Claude, what should I do? -->
**Claude:** {pause 16}{font_0}きみはフリージ軍とは戦えないはず
実の父と戦うなんてあんまりです
‖‖

きみはシレジアに行きなさい
あの国で平和にくらすのですよ
‖
<!-- lit: You surely can't fight the Frisia army. To fight your own father is too cruel. You go to Silesse. You are to live in peace in that country. -->

**Tailtiu:** {font_0}でもクロード様は？
<!-- lit: But what about you, Lord Claude? -->
**Claude:** {pause 16}私は最後まで
見とどけなければなりません
それが私のつとめです{wait_press}
<!-- lit: I must see it through to the end. That is my duty. -->
**Tailtiu:** {scroll_all}
{font_0}そんなのひどい！
それじゃ子供達は･･･
<!-- lit: That's terrible! Then the children... -->
**Claude:** {pause 16}{font_0}あなたには苦労をかけますが
どうか､お願いします
{wait_press}
<!-- lit: I will be putting you to hardship, but please, I ask you. -->
**Tailtiu:** {scroll_all}
{font_0}クロード様！！
<!-- lit: Lord Claude!! -->
{wait_press}

### Talk Tailtiu-Lex
<!-- trigger: Talk: Tailtiu → Lex; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Lex on the right. -->

#### `TailtiuLexTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Lex
**Tailtiu:** {font_0}レックス､どうしても戦うの？
<!-- lit: Lex, will you fight no matter what? -->
**Lex:** {pause 16}{font_0}ああ､きみはシレジアへ行け
あの国ならきっと
平和にくらせるはずだ{wait_press}
<!-- lit: Yes. You go to Silesse. In that country you should surely be able to live in peace. -->
**Tailtiu:** {scroll_all}
{font_0}ひどい､一人で行けだなんて･･･
<!-- lit: How cruel, telling me to go alone... -->
**Lex:** {pause 16}{font_0}フリージ家はきみを連れ戻そうと
必死でさがすだろう
‖‖

でも俺の子は
フリージにもドズルにもわたしたくない
ティルテュ､俺のきもちをわかってくれ！‖
<!-- lit: House Frisia will search desperately to take you back. But I don't want to hand my child over to Frisia or to Dozel. Tailtiu, understand my feelings! -->

**Tailtiu:** {font_0}だけど･･･
<!-- lit: But... -->
**Lex:** {pause 16}{font_0}おたがい､
つまらない運命のもとに生まれたけど
‖‖

最後にティルテュとめぐりあえて
幸せだったぜ
短い間だったけど楽しかったよ‖
<!-- lit: We were both born under a worthless fate, but meeting you at the last, I was happy. It was a short time, but it was fun. -->

**Tailtiu:** {font_0}ああ､レックス･･･
{wait_press}
<!-- lit: Ah, Lex... -->

### Talk Erinys-Lewyn
<!-- trigger: Talk: Erinys → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Lewyn on the right. -->

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Lewyn
**Erinys:** {font_0}レヴィン様､いよいよですね
<!-- lit: Lord Lewyn, the time has finally come, hasn't it. -->
**Lewyn:** {pause 16}{font_0}そうだな､
でもフュリー､約束は守れよ
{wait_press}
<!-- lit: So it is. But Erinys, keep the promise. -->
**Erinys:** {scroll_all}
{font_0}ええ､必ず生きてシレジアに帰る､
そうですよね
<!-- lit: Yes, we will surely live and return to Silesse, won't we. -->
**Lewyn:** {pause 16}{font_0}ああ､俺は死なない
だからフュリーもぜったい死ぬな！
{wait_press}
<!-- lit: Yes, I won't die. So you must absolutely not die either! -->
**Erinys:** {scroll_all}
{font_0}はい！　約束します
‖

やっと､
幼いときからのゆめがかなったのに
戦争で死ぬなんていやです！‖

わたしは
レヴィン様のお側をはなれません
<!-- lit: Yes! I promise. At last, the dream I have had since I was small has come true, and to die in a war, I won't have it! I will not leave Lord Lewyn's side. -->
**Lewyn:** {pause 16}{font_0}シレジアには母上が待っている
母上は俺よりフュリーの帰りを
たのしみにしているから{wait_press}
<!-- lit: Mother is waiting in Silesse. Mother is looking forward to Erinys's return more than to mine. -->
**Erinys:** {scroll_all}
{font_0}はい､ラーナ様･･･いえ､おかあさまには
幸せになっていただかなければ･･･
{wait_press}
<!-- lit: Yes. Lady Rahna... no, to Mother... we must have her become happy... -->

### Talk Erinys-Arden
<!-- trigger: Talk: Erinys → Arden; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Arden on the right. -->

#### `ErinysArdenTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Arden
**Erinys:** {font_0}アーダン､大丈夫？
<!-- lit: Arden, are you all right? -->
**Arden:** {pause 16}{font_0}もうまいるよ､砂漠はイヤだ！
{wait_press}
<!-- lit: I'm already done in, I hate the desert! -->
**Erinys:** {scroll_all}
{font_0}ふふっ､
あなたもペガサスに乗れればいいのにね
<!-- lit: Hehe. If only you could ride a Pegasus too. -->
**Arden:** {pause 16}{font_0}ああ､あと１００キロくらい軽くなればな
{wait_press}
<!-- lit: Yeah, if I got about a hundred kilos lighter. -->
**Erinys:** {scroll_all}
{font_0}アーダン･･･死なないでね
<!-- lit: Arden... please don't die. -->
**Arden:** {pause 16}{font_0}もちろんさ
やっとフュリーみたいな可愛い子を
嫁さんにできたのに死んでたまるか！‖‖

この戦いが終わったら
一緒にシレジアへ行こう
二人で小さな店でも持とうぜ‖
<!-- lit: Of course. I've finally managed to get a cute girl like you for a wife, and I won't die and let it go to waste! When this fight is over, let's go to Silesse together. The two of us, let's have a little shop or something. -->

**Erinys:** {font_0}ええ､本当にそうなればいいのにね･･･
{wait_press}
<!-- lit: Yes, if only it really could be so... -->

### Talk Erinys-Naoise
<!-- trigger: Talk: Erinys → Naoise; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Naoise on the right. -->

#### `ErinysNaoiseTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Naoise
**Erinys:** {font_0}ああっ､ノイッシュ､やっと会えた！
<!-- lit: Ah, Naoise, I've finally been able to meet you! -->
**Naoise:** {pause 16}{font_0}フュリー､大丈夫か
{wait_press}
<!-- lit: Erinys, are you all right? -->
**Erinys:** {scroll_all}
{font_0}ええ､わたしは大丈夫です
<!-- lit: Yes, I am all right. -->
**Naoise:** {pause 16}{font_0}そうか･･･よかった
フュリー､無理をしないでくれよ
きみはもう一人じゃないんだから{wait_press}
<!-- lit: I see... good. Erinys, please don't push yourself. You are not alone any more. -->
**Erinys:** {scroll_all}
{font_0}ええ､でもシレジアに残した子供達､
元気でいるか⅛しら､はやく会いたいな
<!-- lit: Yes, but the children I left behind in Silesse, I wonder if they are well; I want to see them soon. -->
**Naoise:** {pause 16}{font_0}そのためにも
早くこの戦争を終わらせよう
{wait_press}
<!-- lit: For that reason too, let's end this war quickly. -->
**Erinys:** {scroll_all}
{font_0}はい､でもノイッシュ
無理をしないでね･･･
{wait_press}
<!-- lit: Yes, but Naoise, please don't push yourself... -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Claude on the right. -->

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Claude
**Silvia:** {font_0}クロード様､大丈夫？
<!-- lit: Lord Claude, are you all right? -->
**Claude:** {pause 16}{font_0}はい､私は大丈夫です
シルヴィアこそ､もう行きなさい
軍にいてはだめです{wait_press}
<!-- lit: Yes, I am all right. It is you who should go now. You must not stay in the army. -->
**Silvia:** {scroll_all}
{font_0}でも･･･
<!-- lit: But... -->
**Claude:** {pause 16}{font_0}もうこれ以上､
私のそばにいてはなりません
{wait_press}
<!-- lit: From here on, you must not be at my side. -->
**Silvia:** {scroll_all}
{font_0}わたしはクロード様を愛しています
<!-- lit: I love Lord Claude. -->
**Claude:** {pause 16}{font_0}それは私とて同じ､しか⅛し･･･
{wait_press}
<!-- lit: That is the same for me, too; but... -->
**Silvia:** {scroll_all}
{font_0}いやです！
ずっとお側においてください
<!-- lit: I won't have it! Please keep me at your side always. -->
**Claude:** {pause 16}{font_0}それはできません･･･　
シルヴィア､わかってください･･･
{wait_press}
<!-- lit: That I cannot do... Silvia, please understand... -->

### Talk Silvia-Lewyn
<!-- trigger: Talk: Silvia → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Lewyn on the right. -->

#### `SilviaLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Lewyn
**Silvia:** {font_0}ねぇ､レヴィン･･･
<!-- lit: Hey, Lewyn... -->
**Lewyn:** {pause 16}{font_0}うん？　どうしたシルヴィア
{wait_press}
<!-- lit: Hm? What is it, Silvia? -->
**Silvia:** {scroll_all}
{font_0}レヴィンさ､あたしのこと好き？
<!-- lit: Lewyn, say, do you like me? -->
**Lewyn:** {pause 16}{font_0}なんだよ急に！？
{wait_press}
<!-- lit: What's this, all of a sudden?! -->
**Silvia:** {scroll_all}
{font_0}ねぇ､どうなのよ
<!-- lit: Hey, how is it, then? -->
**Lewyn:** {pause 16}好きだよ､だから一緒になったんだろ
{wait_press}
<!-- lit: I like you, that's why we got together, isn't it. -->
**Silvia:** {scroll_all}
{font_0}そう･･･よかった
‖

あたしもレヴィンのこと､
大好きだからね･･･
ずっと忘れないからね･･･\
<!-- lit: I see... good. I love you too, Lewyn, you know... I'll never forget you, you know... -->
**Lewyn:** {pause 16}{font_0}シルヴィア･･･おまえ･･･
{wait_press}
<!-- lit: Silvia... you... -->

### Talk Silvia-Alec
<!-- trigger: Talk: Silvia → Alec; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Alec on the right. -->

#### `SilviaAlecTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Alec
**Silvia:** {font_0}アレク､やっと見つけた
<!-- lit: Alec, I've finally found you. -->
**Alec:** {pause 16}{font_0}シルヴィア？　
おまえ､まだこんなところにいるのか
だめだよ､早く城にもどれ！{wait_press}
<!-- lit: Silvia? You're still in a place like this? No good, go back to the castle quickly! -->
**Silvia:** {scroll_all}
{font_0}だってアレクのこと､心配なんだもん
<!-- lit: But I'm worried about you, Alec! -->
**Alec:** {pause 16}{font_0}いつまでも子供みたいなことを言うなよ
おまえも､もう母親なんだから
{wait_press}
<!-- lit: Don't keep saying childish things forever. You're a mother now, after all. -->
**Silvia:** {scroll_all}
{font_0}ひと事みたいに言わないでよ
アレクのせいなんだからね
<!-- lit: Don't talk as if it were someone else's business. It's all because of you, Alec, you know. -->
**Alec:** {pause 16}{font_0}そ､それはさぁ･･･
{wait_press}
<!-- lit: W-well, that's, you know... -->
**Silvia:** {scroll_all}
{font_0}アレク､帰ってきてね
あなたがいなければ
あたしもリーンも生きてゆけない‖

ねっ､お願いだから
<!-- lit: Alec, come back, won't you. Without you, neither I nor Lene can go on living. Please, I'm asking you. -->
**Alec:** {pause 16}{font_0}シルヴィア･･･わかっている
俺はきっともどるから･･･
{wait_press}
<!-- lit: Silvia... I understand. I'll surely come back. -->

### Talk Lachesis-Beowulf
<!-- trigger: Talk: Lachesis → Beowulf; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Beowulf on the right. -->

#### `LachesisBeowulfTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Beowulf
**Lachesis:** {font_0}ベオ⅛ウルフ･･･
<!-- lit: Beowulf... -->
**Beowulf:** {pause 16}{font_0}ラケシス､もし俺になにかあれば
レンスターに行ってくれ
‖‖

レンスターには
フィンと､キュアンの子がいる
俺に代わって彼らを助けてやってくれ‖
<!-- lit: Lachesis, if anything should happen to me, go to Leinster. In Leinster there are Finn and Quan's child. Help them in my place. -->

**Lachesis:** {font_0}そんなことを言わないで！
行くときはあなたも一緒です！
<!-- lit: Don't say such a thing! When we go, you come with us! -->
**Beowulf:** {pause 16}{font_0}ラケシス､
おまえにはすまなかったと思ってる
{wait_press}
<!-- lit: Lachesis, I think I wronged you. -->
**Lachesis:** {scroll_all}
{font_0}え？　どうして･･･
<!-- lit: Huh? Why... -->
**Beowulf:** {pause 16}{font_0}おまえのきもちは知っていた･･･
<!-- lit: I knew your feelings... -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}！･･････
<!-- lit: !...... -->
**Beowulf:** {pause 16}{font_0}ラケシス､元気でな
短い間だったが､楽しかったぜ
{wait_press}
<!-- lit: Lachesis, take care. It was a short time, but it was fun. -->
**Lachesis:** {scroll_all}
待って！　ベオ⅛ウルフ！！
{wait_press}
<!-- lit: Wait! Beowulf!! -->

### Talk Lachesis-Naoise
<!-- trigger: Talk: Lachesis → Naoise; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Naoise on the right. -->

#### `LachesisNaoiseTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Naoise
**Lachesis:** {font_0}ノイッシュ､待って！
<!-- lit: Naoise, wait! -->
**Naoise:** {pause 16}{font_0}ラケシス！？　まだいたのか！
きみはレンスターに行けと言ったのに
{wait_press}
<!-- lit: Lachesis!? You were still here?! I told you to go to Leinster, and yet... -->
**Lachesis:** {scroll_all}
子供達は行かせました
でもわたしは最後まで戦います
<!-- lit: I have sent the children. But I will fight to the end. -->
**Naoise:** {pause 16}{font_0}それでは約束がちがう
‖‖

子供達には母親が必要だ
それに､きみにもしもの事でもあったら
エルトシャンの子供はどうするのだ！‖
<!-- lit: In that case the promise is different. The children need a mother. And besides, if anything should happen to you, what will you do about Eltshan's child?! -->

**Lachesis:** {font_0}アレスは･･･
どこにいるのかもわか⅛りません
<!-- lit: Ares... I do not even know where he is. -->
**Naoise:** {pause 16}{font_0}シグルド様は
両親をなくしたアレス王子を
心配しておられた‖‖

きみにとってもアレスは特別なはずだ
‖
<!-- lit: Lord Sigurd was worried about Prince Ares, who has lost both his parents. For you too Ares must be special. -->

**Lachesis:** {font_0}いえ･･･
もう･･･いいのです･･･
わたしはあなたの妻なのですよ\
<!-- lit: No... it is enough now... I am your wife, you know. -->
**Naoise:** {pause 16}{font_0}むろんだ､私はきみを愛している
それだけは忘れてくれるなよ
{wait_press}
<!-- lit: Of course. I love you. Don't forget at least that. -->
**Lachesis:** {scroll_all}
{font_0}はい､あなた･･･ごめんなさい
<!-- lit: Yes, dear... I am sorry. -->
{wait_press}

### Talk Lachesis-Dew
<!-- trigger: Talk: Lachesis → Dew; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Dew on the right. -->

#### `LachesisDewTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Dew
**Lachesis:** {font_0}デュー､こんなところでなにをしてるの！
<!-- lit: Dew, what are you doing in a place like this! -->
**Dew:** {pause 16}{font_0}それはないっす
おいらもずいぶん強くなったんだよ
少しは見直してよ{wait_press}
<!-- lit: That's not right. I've gotten quite strong too, you know. Think better of me, at least a little. -->
**Lachesis:** {scroll_all}
{font_0}わかっています
でも､これからの戦いは
今までとはちがう‖

あなたでは無理よ
<!-- lit: I know. But the battles from now on are different from what there has been till now. It is beyond you. -->
**Dew:** {pause 16}{font_0}ラケシスまでそんな事を言うのか
おいら､もう子供じゃないぞ
{wait_press}
<!-- lit: Even you, Lachesis, say that? I'm not a child any more. -->
**Lachesis:** {scroll_all}
{font_0}ふふっ､子供だなんて思ってないわ
だって･･･
<!-- lit: Heh. I don't think of you as a child. Because... -->
**Dew:** {pause 16}{font_0}あれれ､ラケシス､赤くなってる
<!-- lit: Huh, Lachesis, you've gone red. -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}もうっ､デューったら！
<!-- lit: Honestly, Dew! -->
**Dew:** {pause 16}{font_0}ラケシス､おいら楽しかったよ
やさしくしてくれてありがとう
{wait_press}
<!-- lit: Lachesis, it was fun. Thank you for being kind to me. -->
**Lachesis:** {scroll_all}
{font_0}デュー､わたしもよ･･･
<!-- lit: Dew, me too... -->
{wait_press}

### Talk Ayra-Lex
<!-- trigger: Talk: Ayra → Lex; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Lex on the right. -->

#### `AyraLexTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ayra
@right Lex
**Ayra:** {font_0}レックス､いよいよ最後だな
<!-- lit: Lex, at last it is the end. -->
**Lex:** {pause 16}{font_0}ああ･･･しか⅛しおまえも強情なヤツだ
どうしてもイザークへは行かないのか
{wait_press}
<!-- lit: Yes... but you are a stubborn one too. You will not go to Isaach, whatever happens? -->
**Ayra:** {scroll_all}
{font_0}なぜだ？　私が女だからか？
もしそうならレックスとて許さない
子供達への責任は二人とも同じはずだ\
<!-- lit: Why? Is it because I am a woman? If so, I will not forgive even Lex. The responsibility to the children must be the same for both of us. -->
**Lex:** {pause 16}{font_0}そうだな･･･すまない
ただ､イザークへ逃れた
子供達のことを思うと･･･{wait_press}
<!-- lit: That is so... I'm sorry. It is only that, when I think of the children who escaped to Isaach... -->
**Ayra:** {scroll_all}
{font_0}だから二人で迎えに行こうと言ってる
むろん､この戦いを終わらせてからだが
<!-- lit: That is why I am saying let the two of us go and fetch them. After we finish this battle, of course. -->
**Lex:** {pause 16}{font_0}わかったよアイラ､じゃあ行くか！
{wait_press}
<!-- lit: All right, Ayra. Then let's go! -->
**Ayra:** {scroll_all}
{font_0}レックス･･･すまない
私にはこんな生き方しか⅛できない･･･
<!-- lit: Lex... I'm sorry. I can only live this way... -->
**Lex:** {pause 16}{font_0}ははは､わかっているさ
だから俺はアイラが好きなんだ
‖‖

どうなるかはわからないが
二人で行けるところまでいこう
‖
<!-- lit: Ha ha ha, I know. That is why I love Ayra. I don't know how it will turn out, but let's go together as far as we can. -->

**Ayra:** {font_0}はい･･･
{wait_press}
<!-- lit: Yes... -->

### Talk Ayra-Chulainn
<!-- trigger: Talk: Ayra → Chulainn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Chulainn on the right. -->

#### `AyraChulainnTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ayra
@right Chulainn
**Ayra:** {font_0}ホリン､いよいよだな
<!-- lit: Holyn, at last it is the time. -->
**Chulainn:** {pause 16}{font_0}うむ･･･
{wait_press}
<!-- lit: Hm... -->
**Ayra:** {scroll_all}
最後に一つだけきいておきたい
いいか？
<!-- lit: Lastly there is one thing I want to ask. May I? -->
**Chulainn:** {pause 16}{font_0}うん？　なんだ
{wait_press}
<!-- lit: Hm? What is it? -->
**Ayra:** {scroll_all}
{font_0}ホリンはなぜ私を守ってくれる？
なにか訳があるのだろう
<!-- lit: Why does Holyn protect me? There must be some reason. -->
**Chulainn:** {pause 16}俺はおまえを幼いときから知っている
おまえを守ることが俺のすべてだ
{wait_press}
<!-- lit: I have known you since you were small. Protecting you is all that I am. -->
**Ayra:** {scroll_all}
{font_0}え･･･！？
ホリン･･･あなたはまさか･･･
<!-- lit: Huh...!? Holyn... could it be that you... -->
**Chulainn:** {pause 16}俺はソファラの領主の子､
そして一人の美しい少女に心を奪われた
バカな男さ･･･{wait_press}
<!-- lit: I am the child of the lord of Sofala, and I had my heart taken by one beautiful girl. A foolish man... -->

### Talk Ayra-Arden
<!-- trigger: Talk: Ayra → Arden; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Arden on the right. -->

#### `AyraArdenTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ayra
@right Arden
**Ayra:** {font_0}アーダン､大丈夫か
<!-- lit: Arden, are you all right? -->
**Arden:** {pause 16}{font_0}ふうっ､つかれたぜ
このよろいは重くてたまらん
{wait_press}
<!-- lit: Phew, I'm tired. This armour is unbearably heavy. -->
**Ayra:** {scroll_all}
{font_0}ふふっ､でも男らしくて私は好きだ
<!-- lit: Heh. But being manly, I like it. -->
**Arden:** {pause 16}{font_0}おっ､うれしいことを言ってくれる
俺もよ､アイラは女らしくて好きだぜ
{wait_press}
<!-- lit: Oh, you say something that makes me happy. I like Ayra too, for being womanly. -->
**Ayra:** {scroll_all}
私が女らしい･･･バカな事を言うな
<!-- lit: Me, womanly... don't say foolish things. -->
**Arden:** {pause 16}俺にはわかるさ
アイラほど可愛いヤツはいないぜ
{wait_press}
<!-- lit: I can tell. There's no one as cute as Ayra. -->
**Ayra:** {scroll_all}
{font_0}どうしたアーダン､熱でもあるのか
<!-- lit: What's the matter, Arden? Have you got a fever or something? -->
**Arden:** {pause 16}{font_0}まあ､最後ぐらい俺にも言わせてくれよ
アイラ･･･愛してるぜ
{wait_press}
<!-- lit: Well, let me say it too, at least for the last time. Ayra... I love you. -->
**Ayra:** {scroll_all}
{font_0}な､なにを･･･バカね･･･
<!-- lit: Wh-what are you saying... you fool... -->
{wait_press}

### Talk Brigid-Alec
<!-- trigger: Talk: Brigid → Alec; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Alec on the right. -->

#### `BrigidAlecTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Brigid
@right Alec
**Brigid:** {font_0}アレク､バーハラはもうすぐだな
<!-- lit: Alec, Belhalla is almost here. -->
**Alec:** {pause 16}{font_0}ああ､ようやく祖国に帰ってきた
<!-- lit: Yes. At last we've come back to our homeland. -->
{wait_press}
**Brigid:** {scroll_all}
私も生まれた国にかえれるのか
ユングヴィ･･･どんなところかな
<!-- lit: I can go back to the country I was born in too, then. Yngvi... what kind of place is it? -->
**Alec:** {pause 16}美しい国だぜ､美人も多いし
<!-- lit: It's a beautiful country. And there are lots of beautiful women, too. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}アレク､うわきは許さないよ！
<!-- lit: Alec, I won't forgive any unfaithfulness! -->
**Alec:** {pause 16}{font_0}ははは､わかってるさ
俺はまだ死にたくないからな
<!-- lit: Ha ha ha, I know. I don't want to die yet. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}そうよ､死んではだめ
あなたには､まだまだ生きて
がんばってもらいます‖

子供達のためにも､
ぜったいに死なせない･･･
<!-- lit: That's right, you mustn't die. I'll have you go on living and doing your best a good while yet. For the children's sake too, I will never let you die... -->
**Alec:** {pause 16}大丈夫さ､俺はツイてる
おまえみたいな美人を
妻にでき⅛たんだから{wait_press}
<!-- lit: It's all right. I'm lucky. After all, I got a beauty like you for my wife. -->
**Brigid:** {scroll_all}
{font_0}アレクったら･･･
<!-- lit: Honestly, Alec... -->
{wait_press}

### Talk Brigid-Jamke
<!-- trigger: Talk: Brigid → Jamke; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Jamke on the right. -->

#### `BrigidJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Brigid
@right Jamke
**Brigid:** {font_0}ジャムカ､大丈夫？
つかれてない？
<!-- lit: Jamke, are you all right? Aren't you tired? -->
**Jamke:** {pause 16}{font_0}ああ､俺は平気だ
きみこそ大丈夫か
<!-- lit: Yes, I'm fine. Are you the one who's all right? -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ええ､あなたがいてくれるから･･･
<!-- lit: Yes, because you are with me... -->
**Jamke:** {pause 16}本当はブリギッドには戦ってほしくない
やっぱりダメなのか？
<!-- lit: Truthfully, I don't want you to fight. Is it still no after all? -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}まだそんな事を言ってるの
ダメよ､ジャムカ
もう後にはひけないわ\
<!-- lit: Are you still saying that? No, Jamke. We can't pull back now. -->
**Jamke:** {pause 16}{font_0}そうか･･･
<!-- lit: I see... -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ジャムカ･･･本当にこれでよかったの？
<!-- lit: Jamke... was this really all right? -->
**Jamke:** {pause 16}{font_0}うん？
<!-- lit: Hm? -->
{wait_press}
**Brigid:** {scroll_all}
私でよかったの？
本当はエーディンのことが･･･
<!-- lit: Was it all right with me? Truthfully, you [feel about] Edain... -->
**Jamke:** {pause 16}{font_0}ブリギッド！　バカを言うな！！
俺はきみを愛した
その心にいつわりはない！！{wait_press}
<!-- lit: Brigid! Don't talk nonsense! I loved you. There is no falsehood in that heart! -->
**Brigid:** {scroll_all}
{font_0}ご､ごめんなさい･･･
でも･･･きいてよかった･･･
<!-- lit: S-sorry... But... I'm glad I asked... -->
{wait_press}

### Talk Brigid-Midir
<!-- trigger: Talk: Brigid → Midir; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Brigid on the left, Midir on the right. -->

#### `BrigidMidirTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Brigid
@right Midir
**Brigid:** {font_0}ミデェール､大丈夫？
<!-- lit: Midir, are you all right? -->
**Midir:** {pause 16}{font_0}ええ､平気です
でもブリギッドは？
<!-- lit: Yes, I'm fine. But what about you, Brigid? -->
{wait_press}
**Brigid:** {scroll_all}
私なら大丈夫
ミデェールがいてくれるもの
<!-- lit: I'm all right. Because you are with me. -->
**Midir:** {pause 16}{font_0}ボクはブリギッドに会えて幸せでした
感謝しています
<!-- lit: I was happy to be able to meet you, Brigid. I am grateful. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}どうしてそんな事を言うの
いやだわミデェール
なんだか別れの言葉みたい\
<!-- lit: Why do you say such a thing? I don't like it, Midir. It sounds somehow like words of parting. -->
**Midir:** {pause 16}{font_0}ごめんなさい
でもこれだけは言っておきたくて･･･
<!-- lit: I'm sorry. But I wanted to say at least this beforehand... -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ミデェールは
エーディンが好きだったのでしょ
本当に私でよかったの･･･\
<!-- lit: Midir, you liked Edain, didn't you? Was it really all right with me... -->
**Midir:** {pause 16}{font_0}エーディン様は好きでした
でもそれは愛じゃない
ボクが愛したのはあなただけです！{wait_press}
<!-- lit: I did like Lady Edain. But that is not love. The one I loved is only you! -->
**Brigid:** {scroll_all}
{font_0}ミデェール､ありがとう･･･
私を最後まで見守ってね･･･
<!-- lit: Midir, thank you... Watch over me to the end. -->
{wait_press}

## Events

### Arden on the Cliff
<!-- trigger: Reaches: the cliff (Arden); if Arden is married; once -->
<!-- setting: EXT. CLIFF — MAP -->
<!-- direction: Arden on the right. -->

#### `ArdenOnCliff`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Arden
{font_0}･･･こんな俺でも結婚して子供もできた
これからは家族の為にもがんばらねば､
まだしばらく死ぬわけにはいかんな･･･‖

ん？　何だこの古びた本は？
なにを書いているのか
ちんぷんかんぷんだぞ･･･‖

ん･･･むむ･･･！
な､なんだこの感じは！
五感がとぎすまされていく･･･{wait_press}
<!-- lit: ...Even a man like me has married and had a child. From now on I must work hard for the family's sake too. I can't die yet, not for a while... Hm? What is this old, worn book? I haven't a clue what it says... Hm... mmm...! W-what is this feeling! My five senses are being sharpened... -->

## Villages and Civilians
<!-- trigger: Visit: villages; any unit, every visit -->
<!-- setting: EXT. SILESSE — MAP -->

### Village 1: West
<!-- trigger: Visit: village 1 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- direction: A woman on the right. -->
<!-- speaker: Villager (woman) -->
{font_0}グランベルの大軍がリューベックに
進撃してきたって言うじゃないか
シレジアもこれで終わりなのかねぇ･･･{wait_press}
<!-- lit: They say the great army of Grannvale has advanced on Lübeck, don't they? Is this the end of Silesse too, I wonder... -->

### Village 2
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- direction: A young man on the right. -->
<!-- speaker: Villager (young Man) -->
俺達のシレジアは､
ずっと平和な国だった
‖

いったい､いつの間に
こんな世の中になったのだろう･･･
<!-- lit: Our Silesse was a peaceful country all along. When on earth did it become a world like this... -->
{wait_press}

### Village 3
<!-- trigger: Visit: village 3 -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- direction: An old man on the right. -->
<!-- speaker: Villager (old Man) -->
両親の能力は子供に引き継がれる
‖

多くの場合､男の子が父親の力を
女の子が母親の力を
より多く受け継ぐと言われておるがな{wait_press}
<!-- lit: The abilities of the parents are passed on to the children. In many cases, it is said that boys inherit more of the father's strength and girls more of the mother's, you know. -->

### Village 4
<!-- trigger: Visit: village 4 -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- direction: A woman on the right. -->
<!-- speaker: Villager (woman) -->
{font_0}ランゴバルトの兵隊は
村々から略奪しほうだい
‖

それでも､わずか⅛ですが
お金を隠しておきました
‖

これは私たちのきもちです
どうか､お持ち下さい
<!-- lit: Lombard's soldiers plunder from village after village as much as they please. Even so, it is only a little, but we have hidden away some money. This is our feeling. Please, take it. -->
{wait_press}

### Village 5
<!-- trigger: Visit: village 5 -->

#### `Village5`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- direction: A young woman on the right. -->
<!-- speaker: Villager (young Woman) -->
{font_0}ノディオン王のエルトシャン様には
亡くなられたお妃様との間に
子供がおられたそうよ‖

なんでもアレス様とかいうおなまえで
まだ三つか四つくらいだって･･･
おかわいそうにねぇ･･･{wait_press}
<!-- lit: It seems that King Eltshan of Nodion had a child with his late queen. Apparently it is called something like Lord Ares, and still only about three or four years old. How poor the dear thing... -->

### Village 6
<!-- trigger: Visit: village 6 -->

#### `Village6`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- direction: A young man on the right. -->
<!-- speaker: Villager (young Man) -->
{font_0}イザークはグランベルに
征服されてしまったけど､
地方ではまだ戦いが続いてるらしいぜ‖

イザークの民は
シャナン王子が帰ってくるのを
心待ちにしているという話だ{wait_press}
<!-- lit: Isaac has been conquered by Grannvale, but in the provinces the fighting seems to be still going on. The people of Isaac are said to be waiting with eager hearts for Prince Shanan to come back. -->

### Village 7: East
<!-- trigger: Visit: village 7 -->

#### `Village7`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- direction: A civilian on the right. -->
<!-- speaker: Villager -->
平和を愛したグランベルは､
いまや完全に失われました
‖

グランベル軍は各国に出兵し
他の国々を滅ぼしています
‖

クルト王子がいらしたら､
こんなことは許されなかった
どうかお願いです‖

一日も早く国にお戻りになり
グランベルを悪い奴らの手から
取り戻して下さい{wait_press}
<!-- lit: Grannvale, which loved peace, has now been completely lost. The Grannvale army has sent troops to every country and is destroying the other countries. If Prince Kurth were here, this would not have been allowed. Please, I beg you. Return to your country as soon as possible, and take Grannvale back from the hands of the bad people. -->

## Battle Quotes
<!-- trigger: Combat -->
<!-- setting: EXT. — BATTLE -->

### Battle Byron-Slade
<!-- trigger: Combat: Slade vs Byron; anyone vs Slade; Rubeck's army vs Byron; each once -->

#### `ByronSladeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Slade on the right. -->
@right DialogueSlade
{font_0}バイロン卿､申し訳ないが､
これも主命だ
ここで死んでもらうぞ！{wait_press}
<!-- lit: Lord Byron, I am sorry, but this too is my lord's command. You will die here. -->

#### `SladeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Slade on the right. -->
@right DialogueSlade
{font_0}なに､なぜおまえたちが
ここにいる？
‖

すでに前線は
突破されたというのか！？
<!-- lit: What? Why are you here? Do you mean the front line has already been broken through? -->
{wait_press}

#### `ByronRubeckBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Byron on the right. -->
@right DialogueByron
{font_0}くっ､もはやこれまでか･･･
{wait_press}
<!-- lit: Ngh... is it already the end? -->

### Battle Lombard
<!-- trigger: Combat: Lex or Sigurd vs Lombard; generic only if no pair quote yet -->

#### `LexLombardBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Lombard on the left, Lex on the right. -->
<!-- speaker: Lombard -->
@left LombardCh05
@right Lex
**LombardCh05:** {font_0}お､おまえは
レックスだな･･･この裏切り者め！
父親に刃向かうとは､恥を知れ！！\
<!-- lit: Oh, you're... You're Lex, aren't you. You traitor! To turn your blade against your own father: know shame! -->
**Lex:** {pause 16}{font_0}だから俺はいやだと言ったのに･･･
オヤジ､これも運命だ
許せよ･･･{wait_press}
<!-- lit: That's why I said I didn't want it... Old man, this too is fate. Forgive me... -->

#### `SigurdLombardBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left LombardCh05
@right Sigurd
<!-- direction: Lombard on the left, Sigurd on the right. -->
<!-- speaker: Lombard -->
**LombardCh05:** {font_0}がっはっはっ･･･来たか小僧
ちょうどよいわ､
きさまもバイロンのもとへ送ってやろう‖

ヤツも一人ではさみしかろうよ
<!-- lit: Gah ha ha... so you've come, boy. Just as well; I'll send you to Byron's side too. He must be lonely alone. -->
**Sigurd:** {pause 16}ランゴバルト！　きさまだけは許さない
わが父の無念､思い知れ！
{wait_press}
<!-- lit: Lombard! You alone I will not forgive. Be made to know my father's bitterness! -->

#### `LombardBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Lombard on the right. -->
<!-- speaker: Lombard -->
@right LombardCh05
{font_0}がっはっはっ･･･ざこどもよ
わしにこの
スワンチカの斧があるかぎり‖

きさまたちなど
何人来ても同じこと
死にたくなければ近よるな！{wait_press}
<!-- lit: Gah ha ha... you small fry! As long as I have this Swanchika axe, it is the same however many of you come. If you don't want to die, don't come near! -->

### Battle Reptor: Before and After the Betrayal
<!-- trigger: Combat: Tailtiu, Sigurd or Aida vs Reptor; Reptor vs anyone, pre or post betrayal -->

#### `TailtiuReptorBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ReptorCh05
@right Tailtiu
<!-- direction: Reptor on the left, Tailtiu on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ティ､ティルテュ･･･
お前なのか･･･
‖

反乱軍にいるとはきいたが､
まさかわしの前にあらわれるとは･･･
<!-- lit: Ti-Tailtiu... is it you? I had heard you were with the rebel army, but that you would appear before me, of all things... -->
**Tailtiu:** {pause 16}{font_0}お父さま･･･ごめんなさい･･･
{wait_press}
<!-- lit: Father... I'm sorry... -->
<!-- speaker: Reptor -->
**ReptorCh05:** {scroll_all}
{font_0}くっ､クロードめ！
娘をたぶらか⅛しおって･･･
‖

やむをえぬな･･･
フリージ家の名誉を守るために
ティルテュよ､お前には死んでもらうぞ\
<!-- lit: Ngh, that Claude! Leading my daughter astray... It can't be helped. To protect the honor of House Frisia, Tailtiu, you will have to die. -->
**Tailtiu:** {pause 16}{font_0}！　･･････お父さま･･･
{wait_press}
<!-- lit: ! ...... Father... -->

#### `SigurdReptorBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ReptorCh05
@right Sigurd
<!-- direction: Reptor on the left, Sigurd on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}シグルド！？　･･･この反逆者め！
聖地をおかすつもりか！
<!-- lit: Sigurd!? ...You traitor! Do you mean to defile the holy ground? -->
**Sigurd:** {pause 16}{font_0}レプトール卿､反逆者はあなただ！
‖‖

わが父をおとしいれ､
クルト皇子を手にかけた
身におぼえがあるだろう！‖
<!-- lit: Lord Reptor, the traitor is you! You ensnared my father and laid hands on Prince Kurth: you must remember it yourself! -->

<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ふん､バカめ！　政治とは力だ！
おまえの父は力がなかったから
死んだまでの事‖

おまえも騎士なら､
それくらいはわかるだろう
<!-- lit: Hmph, fool! Politics is power! Your father died only because he lacked power. If you are a knight too, you must understand that much. -->
**Sigurd:** {pause 16}騎士は正義と名誉を重んじる者､
あなたのやり方に正義などはない
‖‖

私はグランベルの名誉を取り戻すために
祖国に帰ってきたのだ！
<!-- lit: A knight is one who values justice and honor; there is no justice in your way of doing things. I came back to my homeland to take back Grannvale's honor! -->
‖

<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ご苦労なことだが､それもここまでだな
おまえもバイロンと同じように
反逆者として死ぬのだよ‖

わがトールハンマーの前には
おまえの力など通用しない
‖

シグルドよ､自分の無力を思い知れ
わっはっは･･･
{wait_press}
<!-- lit: A great trouble you have gone to, but it ends here. Like Byron, you will die as a traitor. Before my Thor's Hammer, a power like yours is of no use. Sigurd, be made to know your own powerlessness. Wa ha ha... -->

#### `AidaReptorBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ReptorCh05
@right Aida
<!-- direction: Reptor on the left, Aida on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}アイーダ･･･
きさま､よくも裏切ったな･･･
<!-- lit: Aida... you, how dare you betray me... -->
**Aida:** {pause 16}{font_0}ほっほっほ･･･
レプトール卿もおうじょうぎわが悪い
もはやあきらめる事ですね{wait_press}
<!-- lit: Ho ho ho... Lord Reptor, too, is poor at the moment of dying. You had best give up by now. -->

#### `ReptorBattleQuotePreBetrayal`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}くくく･･･
トールハンマーの恐ろしさ､
とくと思い知るがよい！{wait_press}
<!-- lit: Heh heh heh... Be made to know well the terror of Thor's Hammer! -->

#### `ReptorBattleQuotePostBetrayal`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ReptorCh05
<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
{font_0}この上は､きさまも道連れだ！
死ね！！
{wait_press}
<!-- lit: Now that it has come to this, you will go with me! Die! -->

### Battle Andre: Andre and His Sisters
<!-- trigger: Combat: Edain or Brigid vs Andre; generic Andre only if no pair quote yet -->

#### `EdainAndreBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left AndreCh05
@right Edain
<!-- direction: Andre on the left, Edain on the right. -->
<!-- speaker: Andre -->
**AndreCh05:** {font_0}ほぉー､裏切り者の姉上と
こんなところで会えるとはな
‖

わがユングヴィの名を汚した罪､
自らの命でつぐなってもらおうか
<!-- lit: Hoh, to meet my sister, the traitor, in a place like this. For the sin of staining my Yngvi name, shall I have you pay with your own life? -->
**Edain:** {pause 16}アンドレイ･･･かわいそうな人･･･
{wait_press}
<!-- lit: Andre... you poor man... -->

#### `BrigidAndreBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left AndreCh05
@right Brigid
<!-- direction: Andre on the left, Brigid on the right. -->
<!-- speaker: Andre -->
**AndreCh05:** {font_0}なんと！？　まさかブリギッド姉上？
海賊に身を落としたとはきいていたが
その上､反逆者に荷担とはな･･･‖

いずれにしてもわが家の恥､
死んでもらわねばなるまいな
<!-- lit: What!? Surely not my sister Brigid? I had heard you had fallen to being a pirate, but on top of that, to take the traitors' side... In any case you are the shame of my house, so you will have to die. -->
**Brigid:** {pause 16}だまれ！　父上を殺した不孝者め
貴様こそ､ユングヴィ家の恥さらし
聖戦士ウリルの名を汚す者だ！！{wait_press}
<!-- lit: Silence! You unfilial wretch who killed our father! It is you who are the disgrace of House Yngvi, one who stains the name of the crusader Ulir! -->

#### `AndreBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Andre on the right. -->
<!-- speaker: Andre -->
@right AndreCh05
{font_0}ふふふ･･･おろか者め
･･･死ね！！
{wait_press}
<!-- lit: Heh heh heh... you fool. ...Die! -->

### Battle Ethlyn: Thracia and Leinster
<!-- trigger: Combat: Ethlyn (Leinster) vs Thracia; Quan (Leinster) vs Thracia; Sigurd vs Magon; otherwise anyone vs Magon -->

#### `EthlynThraciaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Ethlyn on the right. -->
@right Ethlyn
{font_0}アルテナ､あなただけは､
この私が守ります！
{wait_press}
<!-- lit: Altena, you alone, I myself will protect! -->

#### `QuanBattleQuoteEthlynAlive`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}しね！　ハイエナどもめ！！
このゲイボルグあるかぎり
お前達には､負けはしない{wait_press}
<!-- lit: Die! You hyenas! As long as I have this Gae Bolg, I will not lose to the likes of you. -->

#### `QuanBattleQuoteEthlynDead`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}くっ･･･もはやこれまでか
{wait_press}
<!-- lit: Ngh... is it already the end? -->

#### `SigurdMagonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Magon on the right. -->
@right Magon
{font_0}･･･おまえがシグルドだな
ふふふ･･･あわれなヤツよ･･･
{wait_press}
<!-- lit: ...So you are Sigurd. Heh heh heh... a pitiable fellow... -->

#### `MagonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Magon on the right. -->
@right Magon
{font_0}これも我らの仕事なのでな
･･･悪く思うなよ
{wait_press}
<!-- lit: This too is our work, you see. ...Don't think ill of me. -->

### Battle Vaja-Travant
<!-- trigger: Combat: anyone vs Vaja; anyone vs Travant; each once -->

#### `VajaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Vaja on the right. -->
@right Vaja
{font_0}くらえ､天の怒り！
メティオ！！
{wait_press}
<!-- lit: Take this: the wrath of heaven! Meteor! -->

#### `TravantBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Travant on the right. -->
<!-- speaker: Travant -->
@right TravantCh05
{font_0}これが世に名高い
グングニルの槍だ
‖

ふふふっ､きさまは幸せだな
死ぬ前に
とくとおがんでおけよ{wait_press}
<!-- lit: This is the world-famous Gungnir spear. Heh heh, you are fortunate. Look at it well before you die. -->

## Deaths
<!-- trigger: Defeated: Andre, Byron, Ethlyn, Lombard, Magon, Quan, Slade, Vaja; Reptor after Aida's betrayal -->
<!-- setting: DEATH QUOTES -->
<!-- direction: The dying unit's portrait on the right. -->

### Death Andre
<!-- trigger: Defeated: Andre -->

#### `DeathQuote/Gen1EnemyNPC/AndreCh05`
<!-- box: battle/death quote (160px, 3 rows) -->

@right AndreCh05
<!-- direction: AndreCh05 on the right. -->
<!-- speaker: Andre -->
{font_0}ば､ばかな･･･スコピオ･･･
父のかたきを討ってくれ･･･
<!-- lit: Im-impossible... Scipio... Avenge [our] father... -->
{pause 200}\

### Death Byron
<!-- trigger: Defeated: Byron -->

#### `DeathQuote/Gen1EnemyNPC/Byron`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueByron
<!-- direction: DialogueByron on the right. -->
{font_0}シグルド･･･すまぬ･･･
<!-- lit: Sigurd... forgive me... -->
{pause 200}\

### Death Ethlyn
<!-- trigger: Defeated: Ethlyn -->

#### `DeathQuote/Gen1EnemyNPC/Ethlyn`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ethlyn
<!-- direction: Ethlyn on the right. -->
{font_0}ああ､アルテナ･･･許して･･･
キュアン､ごめんなさい･･･
<!-- lit: Ah, Altena... forgive me... Quan, I'm sorry... -->
{pause 200}\

### Death Lombard
<!-- trigger: Defeated: Lombard -->

#### `DeathQuote/Gen1EnemyNPC/LombardCh05`
<!-- box: battle/death quote (160px, 3 rows) -->

@right LombardCh05
<!-- direction: LombardCh05 on the right. -->
<!-- speaker: Lombard -->
{font_0}ま､まさか･･･
このわしが敗れるとは･･･
ダナン･･･あとはたのん⅛だぞ{pause 200}\
<!-- lit: No-no way... That I should be defeated... Danann... I leave the rest to you. -->

### Death Magon
<!-- trigger: Defeated: Magon -->

#### `DeathQuote/Gen1EnemyNPC/Magon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Magon
<!-- direction: Magon on the right. -->
{font_0}ぐっ･･･トラキアに栄光あれ！
<!-- lit: Ugh... Glory to Thracia! -->
{pause 200}\

### Death Quan
<!-- trigger: Defeated: Quan -->

#### `DeathQuote/Gen1EnemyNPC/Quan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Quan
<!-- direction: Quan on the right. -->
{font_0}エスリン･･･すまない･･･
フィン､リーフを頼むぞ･･･
<!-- lit: Ethlyn... I'm sorry... Finn, I leave Leif to you... -->
{pause 200}\

### Death Reptor
<!-- trigger: Defeated: Reptor; after Aida's betrayal -->

#### `DeathQuote/Gen1EnemyNPC/ReptorCh05`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ReptorCh05
<!-- direction: ReptorCh05 on the right. -->
<!-- speaker: Reptor -->
{font_0}くっ･･･アルヴィスめ
･･･ヤツはいったい･･･ぐふっ
<!-- lit: Ugh... Arvis, damn him... What on earth is that fellow... (cough) -->
{pause 200}\

### Death Slade
<!-- trigger: Defeated: Slade -->

#### `DeathQuote/Gen1EnemyNPC/Slade`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueSlade
<!-- direction: DialogueSlayder on the right. -->
{font_0}くそっ､ぬかったわ･･･
<!-- lit: Damn, I slipped up... -->
{pause 200}\

### Death Vaja
<!-- trigger: Defeated: Vaja -->

#### `DeathQuote/Gen1EnemyNPC/Vaja`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Vaja
<!-- direction: Vaja on the right. -->
{font_0}ううっ･･･アルヴィス様､
お許しを･･･
<!-- lit: Ugh... Lord Arvis, pardon me... -->
{pause 200}\
