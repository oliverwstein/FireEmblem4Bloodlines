# Chapter 5

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: The world-map song plays and the map fades in; the camera pans to the centre of the map. -->

#### `WorldMap`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}シレジアの内乱をしずめたシグルドを
グランベルの大軍が待ち受けていた｡‖
<!-- lit: The great army of Grannvale was waiting for Sigurd, who had quelled Silesse's civil war. -->

<!-- direction: A marker is drawn over Zaxon Castle. Sigurd's portrait fades in and the Zaxon marker clears there. Then a marker for the road Zaxon to Rubeck is drawn. -->
{wmm [108, 12], WMM_Slot6, WMM_ZaxonCh05}{font_0}ザクソン城を制圧したのち
{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [40, 4]}{font_0}シグルド達は休む間もなく､{clear_wmm WMM_Slot6}‖

{wmm [116, 19], WMM_Slot6, WMM_ZaxonToRubeck}{font_0}リューベック城のグランベル軍と
向き合うことになった｡‖
<!-- lit: After overcoming Zaxon Castle, Sigurd and the others, without a moment's rest,
‖ came to face the Grannvale army of Rubeck Castle. -->

<!-- direction: Lombard's portrait fades in. -->
軍を率いるのは､父のかたきの一人
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [188, 8]}ランゴバルト卿である｡‖
<!-- lit: The one leading the army is Lord Lombard, one of his father's enemies to be avenged. -->

父バイロン卿をおとしいれた
ランゴバルトとの戦いは､‖

シグルドにとって父への弔いでもあった｡
{clear_wmm WMM_Slot6}‖
<!-- lit: The battle with Lombard, who had entrapped his father Lord Byron,
‖ was for Sigurd also a mourning for his father. -->

<!-- direction: Finola is marked; Vaja's portrait fades in as the marker clears. Then Velthomer is marked, and Aida's portrait fades in as that marker clears. -->
{wmm [148, 60], WMM_Slot6, WMM_Finola}砂漠の街フィノーラには､
アルヴィス卿の有能なる部下‖

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueVaja1}{wm_fade_in_portrait WM_PortraitSlot3, [112, 40]}{clear_wmm WMM_Slot6}{font_1}魔道剣士ヴァハが駐留し､
{wmm [92, 124], WMM_Slot6, WMM_VelthomerCh05}{font_0}ヴェルトマーには､‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueAida}{wm_fade_in_portrait WM_PortraitSlot4, [62, 68]}{clear_wmm WMM_Slot6}{font_0}アルヴィスの右腕とまでいわれた
アイーダ将軍が城を守っていた｡‖
<!-- lit: In the desert town of Finola, Lord Arvis's capable [ARC] subordinate
‖ the mage swordsman Vaja was stationed, and in Velthomer,
‖ General Aida, who was said to be even Arvis's right arm, was guarding the castle. -->

<!-- direction: A marker is drawn over Belhalla at the start. Reptor's portrait fades in and the marker clears. -->
{wmm [60, 148], WMM_Slot6, WMM_BelhallaCh05}{font_0}そして､王都バーハラでは､
‖

老いて病床にあったアズムール王を
アルヴィス卿がたすけ､‖

{wm_load_portrait WM_PortraitSlot5, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot5, [16, 96]}{clear_wmm WMM_Slot6}宰相のレプトール卿が
国の治安にあたっている｡‖
<!-- lit: And, in the royal capital Belhalla,
‖ King Azmur, who has aged and is on a sickbed, is assisted by Lord Arvis,
‖ and the chancellor Lord Reptor is in charge of the country's public order. -->

<!-- direction: A marker for the road from Zaxon to Belhalla is drawn at the start. -->
{wmm [115, 44], WMM_Slot0, WMM_ZaxonToBelhalla}王都バーハラへの道のりは遠く､
討伐隊との戦いはさけられない｡‖

これ以上､世話になったシレジアを
戦いに巻き込むわけにはいかない｡‖
<!-- lit: The road to the royal capital Belhalla is distant, and battle with the punitive force cannot be avoided.
‖ Any further, Silesse, which has looked after us, we cannot involve in the fighting. -->

シグルドたちは最後の戦いを決意した｡
グラン暦　７６０年　早春､‖

{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{font_0}シレジアの山野は
いまだ深い雪におおわれていた｡‖
<!-- lit: Sigurd and the others resolved on a final battle. Grann calendar, year 760, early spring,
‖ the mountains and fields of Silesse were still covered in deep snow. -->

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
<!-- lit: [groan] Sigurd… I cannot [ARC] die yet…
‖ until I hand to you {direct} this holy sword Tyrfing… -->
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
<!-- lit: [POL] Lombard-sama,
‖ we found Lord Byron, who is on the run, but at the point of one more breath {idiom: almost} he got away from us.
‖ It seems he intends to flee into Silesse. -->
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
<!-- lit: [RUD] What?! Fool! Chase at once!!
‖ Chalphy's holy knight order, the Grünritter, we annihilated with our trick attack, but
‖ if Byron was alive, it would amount to nothing, would it not?! -->

**Slade:** はっ､しか⅛し
相当の手傷を負っていますので
そう長くはもたないかと･･･\
<!-- lit: [POL] Yes, sir! But, since he has suffered considerable wounds, I think he will not last that long… -->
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
<!-- lit: That is why I say you {contempt} are soft.
‖ Byron, wringing out his last strength, is trying to hand the holy sword Tyrfing to his son.
‖ That, if that sword passes into Sigurd's hand, it will become troublesome for a long time to come, do you not understand?!
‖ Sortie at once, kill Byron!! -->

**Slade:** はっ､か⅛しこまりました
{wait_press}
<!-- lit: [POL] Yes, sir! Understood [HON]. -->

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
<!-- lit: [RUD] Damn. That Danann {contempt}. He still cannot [ARC] come as reinforcements?
‖ Though he leads the elite axe knight order, the Grauritter, that he cannot [ARC] even suppress a single rebellion of Isaach…
‖ Lex and Danann alike, useless sons {contempt}. -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ランゴバルト卿､ご心配めさるな
わがバイゲリッターがあるかぎり
反逆者など恐れるものではない{wait_press}
<!-- lit: Lord Lombard, do not be anxious [ARC]. As long as my Beigeritter exist, traitors and the like are nothing to fear. -->
<!-- speaker: Lombard -->
**LombardCh05:** {scroll_all}
すまぬな､アンドレイ卿
いざというときは力をか⅛してくれ
<!-- lit: I am sorry [ARC], Lord Andre. When the crucial moment comes, lend me your strength. -->
<!-- speaker: Andre -->
**AndreCh05:** {pause 16}ふふっ､まかせておけ･･･
{wait_press}
<!-- lit: [amused] Leave it to me… -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right LombardCh05
<!-- direction: Lombard alone on the right. -->
<!-- speaker: Lombard -->
{font_0}くそっ､なまいきな小僧め
父親を殺しておきながら
まったく悪びれたようすもない‖

リング卿もあわれなものよ･･･
<!-- lit: [RUD] Damn, that cheeky brat {contempt}. Though he killed his father, he shows no sign of being abashed at all.
‖ Lord Rhing too is a pitiable one… -->
{wait_press}

### Sigurd's Camp
#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､東の方から騎士が一騎で
こちらへ向かってくるようです
<!-- lit: [POL] Sigurd-sama, a knight, as a single rider, from the east, seems to be coming toward here. -->
**Sigurd:** {pause 16}なに？　敵か！？
{wait_press}
<!-- lit: What? An enemy?! -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
いえ､リューベックの城から
追撃軍が出たようですから
たぶん味方だと思います\
<!-- lit: [POL] No, since it seems a pursuit army has come out from Rubeck's castle, I think he is probably an ally. -->
**Sigurd:** {pause 16}そうか､ならば助けなければならないな
･･････いずれにしても
ランゴバルト軍との戦いはさけられない‖‖

よし､敵の前線を一気に撃破する
最初の一戦ですべては決まるぞ！
{wait_press}
<!-- lit: I see; in that case we must help him, mustn't we. … In any case, a battle with Lombard's army cannot be avoided.
‖ All right, we will smash the enemy front line in one go. Everything will be decided by the first battle! -->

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
<!-- lit: Lord Arvis, is it true, what they say, that Sigurd's troops at hand are advancing, heading for Belhalla? -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はい､しか⅛しご心配にはおよびません
‖‖

すでにランゴバルト卿の軍団が
リューベックに展開しており
反乱軍の討伐も､もはや時間の問題かと‖
<!-- lit: [POL] Yes, but there is no need for concern [HON].
‖ Lord Lombard's legion has already deployed at Rubeck, and the subjugation of the rebel army too, by now, is a matter of time, I think. -->

**Azmur1:** だがのぉ､
わしはいまだに信じられぬのじゃ
‖

あのバイロン卿がクルトを暗殺した事も
シグルドが反乱を起こした事ものぉ･･･
<!-- lit: [ARC] But, you know, I still cannot believe it.
‖ That that Lord Byron assassinated Kurth, and that Sigurd raised a rebellion, too, you know… -->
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
<!-- lit: [POL] Your Majesty, still such things… That Lord Byron, in concert with Lord Rhing of Yngvi,
‖ harmed His Highness Kurth, the two dukes Reptor and Lombard have witnessed.
‖ They aimed at usurping the royal house, and by that being learned by His Highness, they took even his life [HON]…
‖ Of course Young Lord Sigurd too is siding with the rebellion.
‖ [PLN] As proof of that, he is harboring the prince of the enemy country Isaach.
‖ [POL] This is clearly treason against the state.
‖ [PLN] His Highness Kurth, now for me too is a father-in-law…
‖ [POL] For the sake of my beloved consort… Deirdre too, I cannot [HON] forgive the arch-traitor Sigurd.
‖ If Lord Lombard should come to be defeated,
‖ my House of Velthomer's flame knightly order, the Rotritter, will subjugate that rebel army and let you see it [HON]. -->

**Azmur1:** そうか･･･そなたがそこまでいうのなら､
やむをえまいのぉ･･･
‖

アルヴィスよ
ディアドラのことを･･･ごほごほ･･･
<!-- lit: I see… if you {archaic} say that far, it cannot be helped, you know…
‖ Arvis, about Deirdre… {coughing} -->
@swap right Deirdre
おじいさま！　大丈夫ですか
ご無理をなさってはいけません
もうお休みになってください{wait_press}
<!-- lit: [POL] Grandfather {-sama}! Are you all right? You must not [HON] overexert yourself. Please rest [HON] now. -->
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
<!-- lit: [ARC] Ah, Deirdre… you {direct} are a kind child, you know.
‖ For me, whose time ahead is short as an old man, you {direct} are the only hope.
‖ When Kurth got a daughter like you {direct}, I do not know, but
‖ that you {direct} are of the direct line of my royal house of Belhalla is plain if one looks at the holy mark on your forehead.
‖ Until now, where and how had you been living… -->
**Deirdre:** {pause 16}ごめんなさい､おじいさま･･･
わたし､なにも思い出せないの
‖‖

何一つとして､
わたしには記憶がないのです･･･
‖
<!-- lit: [POL] I am sorry, Grandfather {-sama}… [PLN] I cannot remember anything. {feminine}
‖ [POL] Not even one thing, I have no memory… -->

**Azmur1:** ああ､これはすまぬことを･･･
おまえが一番苦しんでおることなのに
<!-- lit: [ARC] Ah, I have done something I am sorry for… even though it is what you {direct} are suffering over most. -->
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
<!-- lit: [POL] The princess {hime}… when she was discovered collapsed in my castle town, she had already lost [HON] her memory.
‖ Other than her name, she did not remember a single thing.
‖ At first, out of sympathy, I was looking after her, but before long I came to love her deeply…
‖ That she was His Highness Kurth's princess {hime}, I never imagined, and I have done an awe-inspiring [HON] thing. -->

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
<!-- lit: [ARC] When you {direct}, saying there was a girl you wanted to make your wife, brought the princess {hime} to the palace, I doubted my own eyes.
‖ Shall I call it an intuition known only to those of the same kin, you know… And then, as expected, under the circlet there was the holy mark of Naga.
‖ Lord Arvis, do you understand?
‖ The ones who can take Naga's holy book in hand and release its power are only those of my royal house, scions of Heim.
‖ And that power of Naga alone can stand against the dark god Loptous. -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}はっ､承知しております
<!-- lit: [POL] Yes, sir! I am aware [HON] of it. -->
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
<!-- lit: [ARC] The blood of the god Naga… of the Saint Heim, must not be cut off. You {direct} two, soon have a child.
‖ And, if a child who inherits Naga's power is born,
‖ make that child a prince, and the king of Grannvale after I am gone.
‖ Until the prince comes of age, Lord Arvis, you {archaic} shall become the provisional king and guide the prince rightly.
‖ You understand… {coughing} -->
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
<!-- lit: [POL] Fa… Father {-ue}, is it not you?! Thank goodness! You were safe [HON], I see. -->
**Byron:** {pause 16}シグルド･･･立派になったな
･･･ごほっ､ごほっ･･･
{wait_press}
<!-- lit: Sigurd… you have become splendid. … {coughing} -->
**Sigurd:** {scroll_all}
父上！　しっか⅛りなさって下さい！！
<!-- lit: [POL] Father {-ue}! Please [HON] hold yourself firm!! -->
**Byron:** {pause 16}いや､わしはもうだめだ
シグルド､良くきけ
クルト殿下はランゴバルトに殺された‖‖

裏であやつっているのはレプトールだ
陛下にこの事をお伝えしてくれ
‖

わしは･･･死はいとわぬが､
反逆者の汚名をきたままでは
死に切れぬ･･･‖
<!-- lit: No, I am already no good. Sigurd, listen well. His Highness Kurth was killed by Lombard.
‖ The one manipulating from behind is Reptor. To His Majesty, this matter, tell [HON].
‖ I… do not [ARC] mind death, but, left still wearing the stain of a traitor, I cannot [ARC] die fully… -->

**Sigurd:** やはりそうだったのですね･･･
わか⅛りました､父上！
私が必ず､父上の汚名をはらします‖

どうかご安心下さい
<!-- lit: [POL] So it was indeed so, I see… I understand, Father {-ue}! I will certainly clear Father {-ue}'s stained name.
‖ Please be at ease [HON]. -->
**Byron:** {pause 16}すまぬな･･･
わしが油断したばか⅛りに
おまえにも苦労をかける‖‖

シグルド､これを受け取れ
聖剣ティルフィングだ･･･
‖
<!-- lit: I am sorry [ARC]… Only because I let my guard down, I cause hardship for you {direct} too.
‖ Sigurd, take this. It is the holy sword Tyrfing… -->

**Sigurd:** ティルフィング･･･
しか⅛しこれはまだ父上が･･･
<!-- lit: Tyrfing… But this, Father still… -->
**Byron:** {pause 16}シグルド､頼ん⅛だぞ
わが無念､はらしてくれ･･･
{wait_press}
<!-- lit: Sigurd, I am counting on you. My bitter regret, clear it for me… -->
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** あっ､父上！　しっか⅛りして下さい！！
父上･･･
<!-- lit: [POL] Ah, Father {-ue}! Please [HON] hold yourself firm!! Father {-ue}… -->
<!-- speaker: Oifey -->
@right YoungOifey
シグルド様･･･
{wait_press}
<!-- lit: Sigurd-sama… -->
**Sigurd:** {scroll_all}
なんてことだ･･･
くっ･･･レプトール､ランゴバルト！
きさまたちだけは絶対に許さない･･･{wait_press}
<!-- lit: What a thing… [gritted] Reptor, Lombard! [RUD] You {contempt} lot alone I will absolutely not forgive… -->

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
<!-- lit: We have finally come as far as Finola. My homeland is soon at hand.
‖ Oifey and the others… I wonder if Seliph is doing well… -->

@left CivilianOldMan
<!-- direction: The elder's portrait appears on the left at the start of the box. -->
<!-- speaker: Elder -->
これはシグルドさま
よくおいで下さいました
<!-- lit: [POL] Why, Sigurd-sama. You have come well [HON]. -->
**Sigurd:** {pause 16}ああ､この街の長老ですね
こんなオアシスの街まで
戦争に巻き込んで申し訳ありません{wait_press}
<!-- lit: [POL] Ah, you are this town's elder, I see. I am sorry to have dragged even a town like this, an oasis, into the war. -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､しかたのないことじゃ･･･
さきほどまでは砂漠の南でも
戦争があったときく‖

ぶっそうな世の中になったものじゃ
<!-- lit: [ARC] Yes, it is something that cannot be helped… Until a little while ago, in the south of the desert too, there was a war, I hear [SAY].
‖ It has become a perilous world, hasn't it. -->
**Sigurd:** {pause 16}南でも戦争が･･･それはいったい？
{wait_press}
<!-- lit: A war in the south too… what is that, exactly? -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
きくところによると､
レンスターの槍騎士軍団が北上する途中
{wait_press}{play_sfx2b $E1}{pause 10}{scroll}

{pause 10}トラキアの竜騎士団におそわれて
全滅したそうじゃ
{pause 20}{play_song $5D}\
<!-- lit: [ARC] According to what I hear, the Leinster lance knight legion, on the way heading north, was attacked by the Thracian dragon knight order and wiped out, they say [SAY]. -->
**Sigurd:** {pause 20}え！？　それは本当ですか！！
{wait_press}
<!-- lit: [POL] Eh?! Is that true?! -->
**CivilianOldMan:** {scroll_all}
<!-- speaker: Elder -->
うむ､レンスター軍には
若い娘もおったようで
可哀想なことじゃとみな話しておる\
<!-- lit: [ARC] Yes. In the Leinster army there seems to have been a young girl too, and everyone is saying it is a pitiable thing. -->
**Sigurd:** {pause 16}それは･･･エスリン･･･
キュアン､許せ･･･許してくれ･･･
{wait_press}
<!-- lit: That is… Ethlyn… Quan, forgive me… forgive me… -->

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
<!-- lit: [RUD] Quan {contempt}, he is dead, is he… All right, Magon, you {contempt} lead your subordinates and attack Sigurd's army.
‖ On their {contempt} heads a high bounty is placed. Do not let even one go uncut down. -->
**Magon:** {pause 16}はっ､ところであの子供はどうします？
ひどく泣きさけぶもので､
みな手を焼いております‖‖

ひと思いに殺しますか？
‖

<!-- lit: [POL] Yes, sir! By the way, what shall we do about that child? Because it cries out terribly, everyone is burning their hands {idiom: at a loss} with it.
‖ Shall we kill it in one resolve {idiom: outright}? -->
<!-- speaker: Travant -->
**TravantCh05:** それにはおよばん､わしによこせ
わしがゲイボルグの槍と共に､
トラキアへ連れて帰る\
<!-- lit: There is no need for that; give it to me. I, together with the spear Gae Bolg, will take it back with me to Thracia. -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: [POL] This is an unexpected thing… Taking it back to Thracia, what will you do [HON]? -->
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: [RUD] Fool! It is a thing unrelated to you {contempt}! Do not stick your mouth into unnecessary things!! -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
<!-- lit: [POL] Yes, my lord! I have no excuse [HON]. Then I will head for pursuit of Sigurd's army. -->
{wait_press}
**TravantCh05:** {scroll_all}
<!-- speaker: Travant -->
うむっ､たのん⅛だぞ！
<!-- lit: Yes! I am counting on you! -->
{wait_press}

### Aida and Reptor
#### `FinolaSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueAida
@right ReptorCh05
**Aida:** {font_0}レプトール卿､手はずどおり頼みますよ
<!-- lit: [POL] Lord Reptor, as arranged, I am counting on you. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}わかっておる､しか⅛しアルヴィスは
本当に出撃するのだろうな
‖‖

われらだけを
犠牲にするつもりではあるまいな
<!-- lit: I understand [ARC], but Arvis will truly sortie, will he not.
‖ He does not intend to sacrifice only us, does he not [ARC]. -->
‖

**Aida:** アルヴィス様はすでに
出撃の手はずをととのえておられます
どうか､ご安心下さい\
<!-- lit: [POL] Arvis-sama has already made the arrangements for the sortie [HON]. Please, be at ease [HON]. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか､ならばよいのだが
<!-- lit: Is that so; then it is fine, but… -->
{wait_press}
**Aida:** {scroll_all}
では､私はヴェルトマー城の守備を
おおせつかっておりますので
これにて失礼いたします{wait_press}
<!-- lit: [POL] Well then, as I have been charged [HON] with the defense of Velthomer Castle, I will take my leave [HON] with this. -->

#### `FinolaSeized3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueAida
<!-- direction: Aida alone on the right. -->
{font_0}ふふふ･･･なにも知らずに､
･････あわれな男･･･
<!-- lit: [smug] … Knowing nothing, … a pitiable man… -->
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
<!-- lit: All right, until Arvis's relief comes, hold out.
‖ Until the enemy comes close enough, you must not [ARC] move. -->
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
<!-- lit: Let us go! The fearsomeness of my Beigeritter, show it thoroughly to them {contempt}!! -->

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
<!-- lit: Wh-what a thing… Sigurd!! At the point of one more step… … Has heaven abandoned me [ARC]…! -->

### Seize Rubeck: Sigurd Asks Oifey to Take Seliph
#### `RubeckSeized1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- direction: Oifey on the left, Sigurd on the right. -->
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､激しい戦いでしたね
<!-- lit: [POL] Sigurd-sama, it was a fierce battle, wasn't it. -->
**Sigurd:** {pause 16}うむ､グランベルの正規軍との戦いだ
これからはもっと苦しくなるだろう
‖‖

そこでだ･･･オイフェ
おまえに頼みがある
‖
<!-- lit: Yes; it is a battle with Grannvale's regular army. From now on it will probably become more painful.
‖ So, then… Oifey, I have a request for you {direct}. -->

<!-- speaker: Oifey -->
**YoungOifey:** はい､なんでしょう？
<!-- lit: [POL] Yes, what is it? -->
**Sigurd:** {pause 16}このリューベックから北東に行けば
イザークの領内に入る
‖‖

イザークはグランベルとの戦いに敗れ
今はランゴバルトの長子､
ダナンが駐留しているときくが､‖

まだ地方までは手はのびていないだろう
だから･･･
‖
<!-- lit: If one goes northeast from this Rubeck, one enters the territory of Isaach.
‖ Isaach, having lost the battle with Grannvale, now Lombard's eldest son, Danann, is stationed there, I hear [SAY], but,
‖ the hand probably has not yet extended as far as the outlying regions. So… -->

<!-- speaker: Oifey -->
**YoungOifey:** 待って下さい！
まさか私に落ちのびろと！？
それはいやです！‖

私は､さいごまで
シグルド様のおそばにいます！！
<!-- lit: [POL] Please wait! Surely not that I should flee?! I don't want that!
‖ I, until the very end, will be at Sigurd-sama's side [HON]!! -->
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
<!-- lit: Oifey, you may think it is a selfish thing, but I want you to understand.
‖ I do not want to lose Seliph. This child is not yet even two years old. Taking such a young child along, I cannot fight…
‖ Oifey, please, I ask. I want you to protect Seliph.
‖ The only one who can be asked such a thing is you {direct}… -->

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
<!-- lit: [POL] Sigurd-sama… I see… … I understand.
‖ Seliph-sama, I will protect [HON] even if it means exchanging my life. But, please promise [HON].
‖ When this battle ends, you will surely come to fetch us, that promise; without that promise, I cannot [HON] leave. -->
**Sigurd:** {pause 16}わかった､約束しよう
必ず迎えに行く
{wait_press}
<!-- lit: Understood, I will promise. I will surely go to fetch you. -->
<!-- speaker: Oifey -->
**YoungOifey:** {scroll_all}
はい･･･そのお言葉を信じております
‖
<!-- lit: [POL] Yes… I believe those words [HON]. -->

@swap left YoungShannan

### Seize Rubeck: Shannan Insists
<!-- direction: They take their speaker from the swapped-in portrait. -->
<!-- speaker: Shannan -->
待ってよ
セリスを守るのは､ぼくの役目だ
ディアドラと約束したんだ‖

ディアドラがいいって言うまでは
オイフェになんかわたさないぞ！
<!-- lit: [CAS] Wait! Protecting Seliph is my duty. I promised with Deirdre!
‖ Until Deirdre says it's fine, to the likes of Oifey I won't hand him over! -->
**Sigurd:** {pause 16}シャナン･･･もういいんだ･･･
‖‖

おまえはディアドラのことを
まだ､悔やんでいるようだが､
もういい､気にするな‖
<!-- lit: Shannan… it's already fine…
‖ You {direct} seem to still be regretting Deirdre, but it's already fine, do not worry about it. -->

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
<!-- lit: [CAS] I don't want that! Seliph, I will protect. Because the people of Isaach hate Grannvale,
‖ even if Oifey and the others go, they won't protect him or anything for us.
‖ I am the prince of Isaach. If it's me, I can protect Seliph. It's a promise with… Deirdre, after all… -->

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
<!-- lit: [POL] Sigurd-sama, I too, find it more reassuring if Shannan is with us.
‖ Sigurd-sama is probably thinking [HON] that you do not want to involve the young Shannan, but,
‖ he is already a splendid warrior. Also in order to gain the cooperation of the people of Isaach, I think Shannan's strength is necessary. -->
**Sigurd:** {pause 16}そうか･･･
{wait_press}{left}{scroll_all}

@swap left YoungShannan
**Sigurd:** ･･･すまないな､シャナン
セリスを頼む･･･守ってやってくれ
‖
<!-- lit: I see… … I am sorry, Shannan. As for Seliph, I am counting on you… protect him for me. -->

<!-- speaker: Shannan -->
**YoungShannan:** うん！　任せておいて
ぼく､もっと強くなって
セリスを守るから‖

そして､ディアドラのこと･･･
セリスに許してもらうから･･･
‖
<!-- lit: [CAS] Yeah! Leave it to me. I will get stronger, and so I will protect Seliph.
‖ And, about Deirdre… I will have Seliph forgive me, so… -->

@swap left YoungOifey
<!-- speaker: Oifey -->
では､シグルド様､私たちは行きます
どうか､ご無事で､
‖

勝利の日が
一日も早く来ることをいのっています
<!-- lit: [POL] Well then, Sigurd-sama, we are going. Please, be safe [HON],
‖ I am praying that the day of victory comes even one day sooner. -->
**Sigurd:** {pause 16}うむ､オイフェも元気でな
{wait_press}
<!-- lit: Yes. Oifey, you too, be well. -->
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
はい！
<!-- lit: [POL] Yes! -->
{wait_press}

### Seize Rubeck: After They Leave
#### `RubeckSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Sigurd
<!-- direction: Sigurd alone on the right. -->
{font_0}セリス､父を許せよ･･･
どうか･･･立派に育ってくれ･･･
<!-- lit: Seliph, forgive your father… Please… grow up splendidly… -->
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
<!-- lit: Lord Lombard is dead, is he… -->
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
<!-- lit: Wh-what are we to do?! Arvis!
‖ It was you {to a fellow lord}, was it not, who said that someone like Sigurd was nothing much.
‖ That is why Lombard and I left the greater part of our military strength to our sons and sent them off to subjugate the provinces.
‖ With this, the promise differs, does it not?! -->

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
<!-- lit: Lord Reptor, there is probably no need to be so flustered [ARC].
‖ My House of Velthomer's troops at hand I have already put on guard of the Aed Desert.
‖ Besides, the Thracian sellsword legion too is about to arrive soon. Timing it for when the enemy is tired,
‖ if the duke's and my legion launch an attack, a rebel army like Sigurd's can be easily destroyed. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}アルヴィス､約束は守れよ
貴公がアズムールなき後の
グランベル王となるのはかまわぬ‖‖

しか⅛し我らもまた･･･
‖
<!-- lit: Arvis, keep the promise. That you {to a fellow lord} become king of Grannvale after Azmur is no more, I do not mind [ARC],
‖ but we too, as well… -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** わかっている
この戦いが終われば貴殿のフリージ家は
アグストリアの王家となり､‖

ランゴバルト卿のドズル家は
イザークの王家となる
約束はきっと守る､心配するな\
<!-- lit: I know. When this battle ends, your {respectful, formal} House of Frisia
‖ will become the royal house of Augustria, and Lord Lombard's House of Dozel will become the royal house of Isaach. The promise I will surely keep; do not worry. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {pause 16}そうか･･･わかった
ならばわしも､全力で戦おう･･･
<!-- lit: I see… I understand. In that case I too will fight with all my strength… -->
{wait_press}{play_sfx2b $E0}{scroll_all}

@swap right PortraitDialogueManfroy
{play_song $7A}くくくっ･･･アルヴィス卿よ
計画は着々と進んでおりますな
‖
<!-- lit: [POL] [sinister] … Lord Arvis, the plan is progressing [HON] steadily, isn't it. -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** マンフロイか･･･
何度も言ったが貴様たちは表に出るなよ
‖

私が実権を得るまでは､
ロプト教団の影は見せてはならぬ
<!-- lit: Is it Manfroy… I have said it many times, but you {contempt} lot must not come out front.
‖ Until I gain real power, the shadow of the Loptyr cult must not [ARC] be shown. -->
**Manfroy:** {pause 16}わかっております
レプトールやランゴバルトが
いくら欲のふかい男であっても､‖‖

我らの存在だけは
許しはしないでしょうな
‖

ヤツらは利用するだけ利用して
捨てるのがもとよりの計画
あとはヤツらの息子を使えばよいと･･･‖
<!-- lit: [POL] I understand [HON]. However greedy men Reptor and Lombard may be,
‖ our existence alone they will not forgive, I suppose.
‖ [PLN] As for them {contempt}, use them as much as they can be used and throw them away, is the plan from the outset. After that, if one uses their sons, it will do, and so… -->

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
<!-- lit: Yes… but, Manfroy, this much I will say.
‖ I have not a whisker {idiom: not the slightest} of intention of rebuilding the Loptyr Empire.
‖ The existence of you {direct} of the Loptyr cult I acknowledge, but I will not go entrusting the world to the dark god. Do not forget.
‖ Even if the blood of the Loptyr clan flows in my blood,
‖ that is the blood of the Holy Knight Maera, who fought for humans.
‖ I, as one who inherits the blood of the flame holy warrior Vala and the Holy Knight Maera,
‖ will change this world into one without discrimination, in which anyone can live easily.
‖ To Sigurd it is bad of me, but I will have him become a sacrifice for that. -->
**Manfroy:** {pause 16}ほほほ･･･
それもまた､ディアドラ殿の為ですかな
アルヴィス卿は恐れておられる‖‖

お妃の記憶がもどることを･･･
‖
<!-- lit: [POL] [gloating] … That too, then, is for the sake of Deirdre-dono, is it? Lord Arvis is afraid [HON]…
‖ that the consort's [HON] memory will return… -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** 言うな！　マンフロイ！！
私たちは愛し合っている
もはや誰にも､じゃまはさせない！\
<!-- lit: Do not say it! Manfroy!! We love each other. No longer will I let anyone interfere! -->
**Manfroy:** {pause 16}くくく･･･
はやくお子をもうけられることですな
‖‖

きっと立派な王になられるでしょう
･･･くくくっ･･･
<!-- lit: [POL] [sinister] … What you should do is have a child [HON] soon.
‖ He will surely become [HON] a splendid king, I imagine. … [sinister] -->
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
<!-- lit: The traitors {contempt} have come, have they. [sinister] … If they approach, without quarter, treat them to Meteor {idiom: deal it out}.
‖ This desert, I will make it the graveyard of them {contempt}. -->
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
<!-- lit: Everyone, it is a little more of endurance. Hold out for me.
‖ Sigurd's army, I hear [SAY], is heading south through this Aed Desert.
‖ If we head north, we should be able to join up somewhere in the desert. -->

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
<!-- lit: Quan, I am truly sorry, you know. {feminine}
‖ Father {-ue}, despite being in ill health, to send out troops in order to help elder brother {-ue}, kindly consented [HON].
‖ But, when I think what on earth will become of the future of the country of Leinster with the great power Grannvale as an enemy,
‖ I am very worried… -->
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
<!-- lit: Ethlyn, even though Leinster is a small country, it is a house of heroes of the blood of the holy warrior Njörun.
‖ If this is a just battle, even if we are ruined, there is no regret. Fight without reservation, Father {-ue} says [HON].
‖ Ethlyn, do not worry. I have this spear Gae Bolg. As long as I have this spear, I will not lose.
‖ I will surely show that I help Sigurd. -->

**Ethlyn:** はい､そうですね･･･
あなたならきっと･･･
<!-- lit: [POL] Yes, so it is… If it is you {loving}, surely… -->
**Quan:** {pause 16}エスリン､もうそろそろ国へもどれ
このあたりは敵の勢力下にある､
いつ戦いが始まるかも知れない{wait_press}
<!-- lit: Ethlyn, it is about time now, return to the country. This area is under the enemy's influence; when fighting will begin, one cannot know. -->
**Ethlyn:** {scroll_all}
キュアン･･･
いろいろとかんがえたのだけど
やっぱり､わたしも行くことにしたの‖

兄上にもお会いしたいし､
それに･･･あなたの側をはなれたくない
<!-- lit: Quan… I thought about various things, but, after all, I have decided to go too. {feminine}
‖ I also want to meet [HON] elder brother {-ue}, and besides… I do not want to leave your {loving} side. -->
**Quan:** {pause 16}それはだめだ！
途中まで見送るだけだと言うから
アルテナを連れての同行を許した‖‖

それでは約束がちがうぞ
アルテナはまだ三才､
今も君のひざの上でねむっているだけだ‖

もし戦いにでもなったらどうする！
‖
<!-- lit: That is no good! Because you said it would be only seeing us off partway, I permitted you to accompany us, with Altena in tow.
‖ In that case the promise differs. Altena is still three; even now she is only sleeping on your {familiar} lap.
‖ If it comes to a battle or something, what will you do! -->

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
<!-- lit: Altena does not leave my side for even a moment. {feminine}
‖ Even on this expedition I had not intended to bring her, but
‖ I could not leave behind Altena, who was crying and screaming.
‖ But certainly, [POL] it is as you {loving} say [HON], isn't it. I understand; I will return to the country. -->
**Quan:** {pause 16}エスリン､すまない
きみのきもちはよくわかるが､
国には生まれたばか⅛りのリーフもいる‖‖

子供達には母親が必要だ
国の守りに残したフィンとともに
私の帰りを待っていてくれ‖
<!-- lit: Ethlyn, I am sorry. Your {familiar} feelings I understand well, but at home there is also Leif, just born.
‖ The children need a mother. Together with Finn, whom I left to guard the country, wait for my return. -->

**Ethlyn:** はい､でもあと少しだけ･･･
少しだけでいいから･･･
おそばにいさせてください‖

おねがい､キュアン･･･
<!-- lit: [POL] Yes, but just a little more… Because just a little is all right… Please let me be by your side [HON].
‖ Please, Quan… -->
**Quan:** {pause 16}エスリン･･･わかったよ
あと､少しだけなら
{wait_press}
<!-- lit: Ethlyn… understood. If it is only a little more. -->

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
<!-- lit: [CAS] [sinister] … Quan {contempt}, not even knowing that we are tailing him, with a woman in tow, what a carefree thing.
‖ Leinster's Lanzenritter too, it is now to this, isn't it.
‖ With their feet caught in the desert, they {contempt} too cannot fight properly, probably.
‖ All right, we go! Thracia's dream is now in the hands of us! -->

### The Ambush Is Seen
<!-- trigger: Thracia phase, any turn, after Rubeck is seized; once -->

#### `ThraciaSpawn2`
<!-- box: DIALOGUE (224px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}なに！？　トラキアの竜騎士団だと！
くっ､しまった！
トラバントに後をつけられたか！‖
<!-- lit: What?! The Thracian dragon knight order, you say! [gritted] Damn, I've blundered! Was I tailed by Travant?! -->

@left Ethlyn
<!-- direction: Ethlyn appears on the left. -->
**Quan:** エスリン！！　逃げろ！
砂漠の中では､我らは戦えない！
‖
<!-- lit: Ethlyn!! Run! In the desert we cannot fight! -->

**Ethlyn:** で､でも･･･あなた･･･
<!-- lit: B-but… dear {loving}… -->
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
<!-- lit: Ethlyn, those {contempt} are hyenas. Even women and children, there is no quarter.
‖ Thracia has been eyeing our country from before.
‖ That, even on this expedition, I left half of our military strength entrusted to Finn and remaining in the country, was in preparation for Thracia's movements.
‖ But, surely, that they would come following after us, I did not even imagine.
‖ This… is my error. -->

**Ethlyn:** キュアン､あきらめないで､大丈夫よ
みんなで戦えばなんとかなります
さいごまでがんばりましょう\
<!-- lit: Quan, do not give up, it will be all right. [POL] If we all fight, something will work out. Let us do our best to the end. -->
**Quan:** {pause 16}エスリン･･･すまない･･･
{wait_press}
<!-- lit: Ethlyn… I am sorry… -->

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
<!-- lit: What? The enemy woman had a child with her, you say… It is Quan's daughter, isn't it… this is interesting.
‖ Tell that fellow {contempt}: throw away Gae Bolg, or else I will kill the daughter.
‖ … [smug] As for that man, he will not be able to say no, I'd say. -->

#### `EthlynDiedQuanAlive2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Quan
{font_0}なに！　アルテナが･･･
そうか･･･エスリンは･･･
わかった･･･もはやこれまでだな･･･‖

ゲイボルグは捨てる
だから､娘に手をふれるなと言え！
{wait_press}
<!-- lit: What! Altena is… I see… Ethlyn is… Understood… it is now at the end of this, isn't it…
‖ Gae Bolg I will throw away. So tell them not to lay a hand on my daughter! -->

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
<!-- lit: What? The enemy woman had a small child with her, you say… It is Quan's daughter, isn't it… this is interesting.
‖ Hand her over to me. I, together with the spear Gae Bolg, will take her back to Thracia. -->
**Magon:** {pause 16}これは意外なことを･･･
トラキアへ連れ帰ってどうなさるのです？{wait_press}
<!-- lit: [POL] This is an unexpected thing… Taking her back to Thracia, what will you do [HON]? -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
ばかもの！　貴様には関係のないことだ！！
よけいなことに口を出すな！！
<!-- lit: [RUD] Fool! It is a thing unrelated to you {contempt}!! Do not stick your mouth into unnecessary things!! -->
**Magon:** {pause 16}ははっ､申し訳ございません
では私は､シグルド軍追撃に向かいます
{wait_press}
<!-- lit: [POL] Yes, my lord! I have no excuse [HON]. Then I will head for pursuit of Sigurd's army. -->
<!-- speaker: Travant -->
**TravantCh05:** {scroll_all}
うむっ､たのん⅛だぞ！
{wait_press}
<!-- lit: Yes! I am counting on you! -->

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
<!-- lit: All right, now is the chance! Cooperate with Velthomer's flame mages too, and smash the enemy in one go! -->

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
<!-- lit: All right, as arranged, we attack Reptor's legion.
‖ Slaughter them to the last. [CAS] Do not leave even one alive. -->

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
<!-- lit: Wh-what?! Velthomer has betrayed, you say?! [gritted] … Was I deceived by Arvis… -->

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
<!-- lit: [POL] Why, Sigurd-sama. You were safe [HON], and that is good. -->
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
<!-- lit: [POL] That Sigurd-sama is innocent, Arvis-sama also knows [HON].
‖ All of it is the scheme of the two dukes, Reptor and Lombard, Arvis-sama was saying [HON].
‖ It was only that, until now, the power of the two dukes was strong, and Arvis-sama too could not put a hand out. -->
**Sigurd:** {pause 16}そうだったのか
･･･それはありがたいことだ
‖‖

これでわが父の汚名も
晴らすことができるのだな
‖
<!-- lit: Was that so. … That is something to be thankful for.
‖ With this, my father's stain on his name too can be cleared, can it not. -->

**Aida:** はい､アルヴィス様は国王陛下と共に､
バーハラでシグルド様が
おいでになるのを待っておられます‖

どうか､
王都バーハラにおいでください
<!-- lit: [POL] Yes, Arvis-sama, together with His Majesty the King, is waiting [HON] at Belhalla for Sigurd-sama to come [HON].
‖ Please, come [HON] to the royal capital Belhalla. -->
**Sigurd:** {pause 16}そうか､わかった､すぐに行こう
{wait_press}
<!-- lit: I see, understood, I will go at once. -->
**Aida:** {scroll_all}
アルヴィス様はバーハラの全軍をもって
シグルド様をお迎えなされるはず
‖

シグルド様の凱旋式として､
国を挙げての､おいわいとなるでしょう
<!-- lit: [POL] Arvis-sama should be receiving [HON] Sigurd-sama with the entire army of Belhalla.
‖ As Sigurd-sama's triumphal return ceremony, it will be a celebration of the whole country. -->
**Sigurd:** {pause 16}ありがとう
これでわれらの苦しい戦いも
ようやく終わる‖‖

ともに戦ってくれた部下達にも､
やっと報いることができるのだな
‖
<!-- lit: Thank you. With this, our painful battle too finally ends.
‖ To the subordinates who fought alongside us too, at last I can repay them, can't I. -->

**Aida:** はい･･･
<!-- lit: [POL] Yes… -->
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
<!-- lit: Sigurd-dono, a triumphal return in clear weather {idiom: with name cleared}, is a joyous thing. -->
**Sigurd:** {pause 16}これはアルヴィス卿､
わざわざお迎えいただきおそれいります
ところで､陛下はどちらに？{wait_press}
<!-- lit: [POL] Why, Lord Arvis. That you went out of your way to receive me [HON], I am overawed. By the way, where is His Majesty? -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
陛下はおもいご病気で､
もはや身を起こすこともかなわぬ
‖

よって､今では私が
政務のすべてを代行している
<!-- lit: His Majesty is of grave illness [HON], and can no longer even raise his body [ARC].
‖ Therefore, now I am substituting for all affairs of state. -->
**Sigurd:** {pause 16}そうだったのですか
それはお気の毒なことです
‖‖

私のことでも､陛下にはずいぶん
ご心痛をおかけしました
‖

後ほど王宮にまいり､
おわびをいたします
‖
<!-- lit: [POL] Was that so. That is a pitiable thing [HON].
‖ Over my matter too, to His Majesty, considerable distress [HON] I caused.
‖ Later I will come [HON] to the palace and apologize [HON]. -->

<!-- speaker: Arvis -->
**ArvisChPrologue:** それにはおよばぬよ
<!-- lit: There is no need for that [ARC]. -->
**Sigurd:** {play_sfx2b $E2}{pause 16}えっ？
{wait_press}{play_song $8D}{pause 16}\
<!-- lit: Eh? -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
卿には反逆者としてここで死んでもらう
王に目通りはかなわぬ
<!-- lit: Lord {bare address} I will have die here as a traitor. An audience with the king is not permitted [ARC]. -->
**Sigurd:** {pause 16}な､なんと･･･アルヴィス卿､
それはどういうことです！
{wait_press}
<!-- lit: [POL] Wh-what… Lord Arvis, what is the meaning of that! -->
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
<!-- lit: [smug] … To notice only now, you {to a fellow lord} are soft too, aren't you.
‖ You {to a fellow lord} conspired with your father Lord Byron and plotted the usurpation of the royal house. That fact has not changed in the least.
‖ As the husband of Princess Deirdre, I must [ARC] subjugate you {to a fellow lord}. Sigurd, do not think ill of me. -->
**Sigurd:** {pause 16}王女ディアドラ！？
･･････それは･･･
{wait_press}
<!-- lit: Princess Deirdre?! … that is… -->
**ArvisChPrologue:** {scroll_all}
<!-- speaker: Arvis -->
そうか､貴公はまだ知らなかったな
めいどのみやげに､
わが妻をしょうかいしておこう‖

ディアドラ､来なさい
{wait_press}
<!-- lit: I see, you {to a fellow lord} did not yet know. As a souvenir for the underworld, let me introduce my wife.
‖ Deirdre, come. -->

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
<!-- lit: Deirdre, this man killed your {familiar} Father {-ue}. Lord Byron's son, Sigurd. Say even one word of resentment to him. -->

@swap left Sigurd
<!-- direction: Deirdre stays on the right. -->
**Deirdre:** この方が･･･シグルド･･･さま･･･
‖
<!-- lit: This person [HON]… Sigurd… sama… -->

**Sigurd:** え？　ディアドラ！？･･････まさか･･･
<!-- lit: Eh? Deirdre?! … Surely… -->
**Deirdre:** {pause 16}･･････なぜそのように･･･わたしを･･･
{wait_press}
<!-- lit: … Why in such a way… me… -->
**Sigurd:** {scroll_all}
ディアドラ､そうだね！　きみなんだね！！
ああっ･･･
<!-- lit: Deirdre, it is so, isn't it! It is you {familiar}, isn't it!! Ah… -->
**Deirdre:** {pause 16}わたしを･･･ごぞんじなのですか･････
{wait_press}
<!-- lit: [POL] Me… do you know [HON]…? -->
**Sigurd:** {scroll_all}
きみは！　きみは私の･･･
‖
<!-- lit: You {familiar}! You {familiar} are my… -->

@swap left ArvisChPrologue
<!-- speaker: Arvis -->
{font_0}もういい
ディアドラ､下がっていなさい
‖

この男は危険だ
反逆者として処罰しなければならない
<!-- lit: Enough. Deirdre, stay back.
‖ This man is dangerous. As a traitor he must be punished. -->
**Deirdre:** {pause 16}でも･･･この方は･･･
おねがい､もう少しお話を･･･
{wait_press}
<!-- lit: But… this person [HON]… Please, a little more talk [HON]… -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {scroll_all}
だめだ､おい誰か､姫を安全な場所へ！
<!-- lit: No. Hey, someone, the princess {hime} to a safe place! -->
**Deirdre:** {pause 16}待って！　アルヴィス様
･･･もう少しだけ･･･
{wait_press}
<!-- lit: Wait! Arvis-sama… just a little more… -->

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
<!-- lit: W-wait!! Deirdre!! Arvis, I beg you! That person is my… -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドとその一党を捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: Enough, say nothing! All right, to the entire army I announce [ARC]: seize the traitor Sigurd and his band.
‖ There is no need to keep them alive. Execute them on the spot!! -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: Arvis! … [RUD] You {contempt}!! -->
{wait_press}

#### `Ending4SigurdAlone`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right ArvisChPrologue
**Sigurd:** {font_0}ま､待て！！　ディアドラ！！
アルヴィス､頼む！
あのひとは､私の･･･\
<!-- lit: W-wait!! Deirdre!! Arvis, I beg you! That person is my… -->
<!-- speaker: Arvis -->
**ArvisChPrologue:** {pause 16}もういい､何も言うな！
よし､全軍に告ぐ
反逆者シグルドを捕らえよ‖‖

生か⅛しておく必要はない
その場で処刑するのだ！！
‖
<!-- lit: Enough, say nothing! All right, to the entire army I announce [ARC]: seize the traitor Sigurd.
‖ There is no need to keep him alive. Execute him on the spot!! -->

**Sigurd:** アルヴィス！　･･･きさま！！
<!-- lit: Arvis! … [RUD] You {contempt}!! -->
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
<!-- lit: Air Knight of Silesse, Erinys -->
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
<!-- lit: The duke's daughter of Frisia, Tailtiu -->
{wm_load_portrait $02, PortraitTailtiu}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EE1F`
<!-- box: world-map (240px, 2 rows) -->

{font_0}ユングヴィの公女､ブリギッド
<!-- lit: The duke's daughter of Yngvi, Brigid -->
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
<!-- lit: Thus, one era ended. The upheaval of Grannvale, which took its start from the expedition to Isaach, guided one young man to a strange fate, and, together with countless sad tales, vanished fleetingly. Those who, on the way in battle, were wounded and fell: the Prince of Leinster, Quan; his wife, Ethlyn; and the duke's son of Chalphy, Sigurd. The youths fought seeking ideals. But, with that dream still unfulfilled, they scattered on the battlefield. Their battle, what on earth was it? And, the light is… -->
{nl}
{nl}
{pause 100}\

#### `Epilogue/Memorial88EBFD`
<!-- box: map/default (224px, 3 rows) -->

{font_0}また､最後まで
シグルドとともにありながら
バーハラでの戦いに敗れて､
生死不明の者
<!-- lit: Also, those who, while being with Sigurd until the last, were defeated in the battle at Belhalla and whose life or death is unknown -->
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
<!-- lit: Heavy knight of Chalphy, Arden -->
{wm_load_portrait $02, PortraitArden}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88EC8A`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Lex's portrait fades in and out. -->
{font_0}ドズルの公子､レックス
<!-- lit: The duke's son of Dozel, Lex -->
{wm_load_portrait $02, PortraitLex}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECA4`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Azel's portrait fades in and out. -->
{font_0}ヴェルトマーの公子､アゼル
<!-- lit: The duke's son of Velthomer, Azel -->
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
<!-- lit: The duke's daughter of Yngvi, Edain -->
{wm_load_portrait $02, PortraitEdain}
{nl}
{wm_fade_out_portrait $02}\

#### `Epilogue/Memorial88ECF7`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Midir's portrait fades in and out. -->
{font_0}ユングヴィの弓騎士､ミデェール
<!-- lit: Bow knight of Yngvi, Midir -->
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
<!-- lit: Free knight, Beowulf -->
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
<!-- lit: [POL] This is not the time to be talking. After defeating Reptor, Sigurd-sama, please come [HON]. -->

### Talk Edain-Brigid
<!-- trigger: Talk: Edain → Brigid; until Andre dies -->

#### `EdainBrigidTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Brigid
**Edain:** {font_0}お姉様､どうかされたのですか？
<!-- lit: [POL] Elder sister {-sama}, did something happen to you [HON]? -->
**Brigid:** {pause 16}{font_0}エーディン､アンドレイのことは
あなたもきいたでしょう
{wait_press}
<!-- lit: Edain, about Andre, you {neutral} also heard, didn't you. -->
**Edain:** {scroll_all}
{font_0}はい､父上を手にかけたうえ､
シレジアのマーニャ様まで･･･
‖

アンドレイは
悪魔にみいられたのでしょうか
<!-- lit: [POL] Yes, besides having laid his hand on {idiom: killed} Father {-ue}, even Manya-sama of Silesse…
‖ Has Andre been possessed by a devil? -->
**Brigid:** {pause 16}私はアンドレイを殺します
彼にこれ以上罪をおかさせないためにも
しかたのないことです‖‖

エーディンはわかってくれますね
‖
<!-- lit: [POL] I will kill Andre. Also in order not to let him commit any more sin, it is something that cannot be helped.
‖ Edain will understand for me, won't she. -->

**Edain:** {font_0}お姉様･･･
<!-- lit: Elder sister {-sama}… -->
**Brigid:** {pause 16}辛いけどがまんしてね
彼の罪は私たちの罪でもあるの
‖‖

私の手は血に汚れるけれど
エーディンだけにはわかってほしい
‖
<!-- lit: It is painful, but bear it, will you. His sin is also our sin. {feminine}
‖ My hands will be stained with blood, but I want Edain alone to understand. -->

**Edain:** {font_0}はい･･･ブリギッド姉様･･･
{wait_press}
<!-- lit: Yes… Elder sister {-sama} Brigid… -->

### Talk Claude-Edain
<!-- trigger: Talk: Claude → Edain; if married; until Reptor dies -->

#### `ClaudeEdainTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Claude
@right Edain
**Claude:** {font_0}エーディン､いよいよ最後の戦いですね
<!-- lit: [POL] Edain, at last it is the final battle, isn't it. -->
**Edain:** {pause 16}{font_0}はい､クロード様･･･
{wait_press}
<!-- lit: Yes, Claude-sama… -->
**Claude:** {scroll_all}
{font_0}これをあなたにわたしておきます
若い兵士たちを助けてあげなさい
<!-- lit: [POL] I will give this to you {neutral} and keep it so. Help the young soldiers. -->
**Edain:** {pause 16}{font_0}これは､レスキューの杖ですね
でもどうして･･･
{wait_press}
<!-- lit: [POL] This is a Rescue staff, isn't it. But why… -->
**Claude:** {scroll_all}
{font_0}これは誰にも話していないことですが
妻であるあなただけには話しておきます
‖

よくききなさい
この戦いは私たちの敗北で終わります
主だったものはすべて死にます\
<!-- lit: [POL] This is something I have told no one, but you {neutral} alone, who are my wife, I will tell.
‖ Listen well. This battle will end in our defeat. All the principal ones will die. -->
**Edain:** {pause 16}{font_0}え･･･！？
{wait_press}
<!-- lit: Eh…?! -->
**Claude:** {scroll_all}
{font_0}ブラギの塔で神の声をきいたときには
私も信じられませんでした
‖

しか⅛し､これが運命なのです
むろん私も死ぬでしょう
だから､あなたにこの杖を託すのです\
<!-- lit: [POL] When I heard the voice of god at the Tower of Bragi, I too could not believe it.
‖ But this is fate. Of course I too will probably die. That is why I entrust this staff to you {neutral}. -->
**Edain:** {pause 16}{font_0}そんな･･･ウソです！！
そんなことは信じられません！！
‖‖

どうか･･･
どうかウソだとおっしゃって下さい･･･
‖
<!-- lit: [POL] Such a… it is a lie!! Such a thing I cannot believe!!
‖ Please… please say [HON] that it is a lie… -->

**Claude:** {font_0}エーディン､悲しむことはありません
私たちの死で
すべてが終わるわけではない‖

生あるものが死に､
形あるものが失われるのは仕方のない事､
しか⅛し無になるわけではない‖

より完全なものへと形を変えるのです
死を恐れてはいけない
失うことを恐れてはいけません\
<!-- lit: [POL] Edain, there is no need to grieve. [PLN] It is not that everything ends with our deaths.
‖ That living things die and things with form are lost is something unavoidable, but it is not that they become nothing.
‖ [POL] They change form into something more complete. [PLN] You must not fear death. [POL] You must not fear loss. -->
**Edain:** {pause 16}{font_0}でも､クロード様･･･
{wait_press}
<!-- lit: But, Claude-sama… -->
**Claude:** {scroll_all}
私は死んだとしても､また生まれます
‖

ほら､すでにあなたの中にも
新しい命が･･･
それが私かもしれないのです‖

だから､エーディンは生きねばなりません
<!-- lit: [POL] Even if I die, I will be born again.
‖ Look, already within you {neutral} too, a new life… That may be me.
‖ Therefore, Edain must live. -->
**Edain:** {pause 16}{font_0}そんな･･･クロード様はずるい
わたし一人で生きて行けと言うのですか！
{wait_press}
<!-- lit: [POL] Such… Claude-sama is unfair. You tell me to go on living alone, by myself?! -->
**Claude:** {scroll_all}
{font_0}エーディン､
私はあなたとめぐりあえて幸せでした
どうか許してくださいね･･･\
<!-- lit: [POL] Edain, I was happy to have been able to meet you {neutral}. Please forgive me [HON], won't you… -->
**Edain:** {pause 16}{font_0}クロード様･･･
{wait_press}
<!-- lit: Claude-sama… -->

### Talk Dew-Jamke
<!-- trigger: Talk: Dew → Jamke; after Rubeck is seized -->

#### `DewJamkeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dew
@right Jamke
**Dew:** {font_0}ジャムカ･･･
<!-- lit: Jamke… -->
**Jamke:** {pause 16}{font_0}なんだデュー､まだいたのか
もうおまえの出番はないんだよ
はやくどこへでも消えちまいな{wait_press}
<!-- lit: [CAS] What, Dew, you were still here? There is no more turn for you {direct} now. Hurry up and vanish anywhere. -->
**Dew:** {scroll_all}
{font_0}ジャムカまでそんなことを言うんだね
なんだかみんなおか⅛しいよ
‖

勝利は近いはずなのに
みんなピリピリしてる
どうしてなのさ\
<!-- lit: [CAS] Even Jamke says such a thing, huh. Somehow everyone is strange.
‖ Even though victory should be near, everyone is edgy. Why is it, anyway? -->
**Jamke:** {pause 16}{font_0}あっ､ごめん･･･
そうだな､確かにイライラしてる
どうしてなのかな･･･{wait_press}
<!-- lit: [CAS] Ah, sorry… That's right, indeed I am irritated. I wonder why it is… -->
**Dew:** {scroll_all}
{font_0}･･･ジャムカ､
おいらさ､ジャムカのこと好きだよ
‖

いろいろとからかったりしたけど
ごめんね
<!-- lit: [CAS] … Jamke, I, you know, like Jamke.
‖ I teased you in various ways and such, but sorry. -->
**Jamke:** {pause 16}{font_0}おいおい､急になにを言い出すんだ
デューだっておか⅛しいぞ
{wait_press}
<!-- lit: [CAS] Hey, hey, what are you suddenly starting to say? Dew, you too are strange. -->
**Dew:** {scroll_all}
{font_0}いや､ただ､ちょっとね･･･
じゃ､おいら行く､またね
{pause 32}{scroll}
<!-- lit: [CAS] No, it's just, a little, you know… Well, I'm going. See you later. -->

{close_box}{unload_portrait}
**Jamke:** {font_0}デューも何かを感じてる･･･
{wait_press}
<!-- lit: Dew too is feeling something… -->

### Talk Alec-Naoise
<!-- trigger: Talk: Alec → Naoise -->

#### `AlecNaoiseTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Alec
@right Naoise
**Alec:** {font_0}ノイッシュ､いよいよだな
<!-- lit: Naoise, at last it comes to it, doesn't it. -->
**Naoise:** {pause 16}{font_0}ああ･･･
{wait_press}
<!-- lit: Yeah… -->
**Alec:** {scroll_all}
{font_0}いろいろと世話になった
<!-- lit: I was looked after in various ways. -->
**Naoise:** {pause 16}俺もな･･･
{wait_press}
<!-- lit: Me too, you know… -->
**Alec:** {scroll_all}
{font_0}たのしかったぜ
<!-- lit: It was fun. -->
**Naoise:** {pause 16}{font_0}そうだな･･･
{wait_press}
<!-- lit: That is so, isn't it… -->
**Alec:** {scroll_all}
{font_0}じゃあ､元気でな
<!-- lit: Well then, be well. -->
**Naoise:** {pause 16}{font_0}おまえもな･･･
{wait_press}
<!-- lit: You {direct} too… -->

### Talk Lex-Azel
<!-- trigger: Talk: Lex → Azel; after Rubeck is seized -->

#### `LexAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Azel
**Lex:** {font_0}アゼル､元気ないな､どうした？
<!-- lit: Azel, you have no vigor; what is it? -->
**Azel:** {pause 16}{font_0}レックス･･･きみは平気なのか？
{wait_press}
<!-- lit: Lex… are you {familiar} all right? -->
**Lex:** {scroll_all}
{font_0}ん？　･･･ああ､オヤジのことか･･･
<!-- lit: Hm? … Ah, is it about the old man… -->
**Azel:** {pause 16}{font_0}うん･･･
{wait_press}
<!-- lit: Yeah… -->
**Lex:** {scroll_all}
{font_0}そうだな･･･
なんともないと言えばウソになるけど
しかたないよ‖

オヤジは罪もないおおぜいの人を殺した
当然のむくいだと思う･･･
<!-- lit: That is so… if I say it is nothing at all, it becomes a lie, but it cannot be helped.
‖ The old man killed many innocent people. I think it is a deserved retribution… -->
**Azel:** {pause 16}{font_0}レックスは強いな､ボクはだめだよ
兄のことを思うと体がふるえてしまう
{wait_press}
<!-- lit: Lex is strong; I am no good. When I think of my brother, my body ends up trembling. -->
**Lex:** {scroll_all}
{font_0}アルヴィス卿は不思議な人だ
俺達にはやさしかったし
決して悪人だとは思えないのになぜ･･･\
<!-- lit: Lord Arvis is a strange person. He was kind to us, and I cannot think he is a bad person, and yet why… -->
**Azel:** {pause 16}{font_0}うん･･･
ボクにとっては父親以上の人だった
‖‖

でも､ときどき
人が変わったように恐ろしくなった
だから･･･‖
<!-- lit: Yeah… To me he was a person beyond a father.
‖ But, sometimes, he became frightening, as if the person had changed. So… -->

**Lex:** {font_0}だからアルヴィス卿のところから
逃げだしてきたんだろ
‖

それでいいのさ､アゼル
おまえにはおまえの生き方がある
あまり気にするな\
<!-- lit: [CAS] That's why you ran away from Lord Arvis's place and came here, right?
‖ That's fine, Azel. You {direct} have your {direct} way of living. Don't worry too much about it. -->
**Azel:** {pause 16}{font_0}そうだね･･･
{wait_press}
<!-- lit: That is so, isn't it… -->

### Talk Sigurd-Ayra
<!-- trigger: Talk: Sigurd → Ayra; after Rubeck is seized -->

#### `SigurdAyraTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Sigurd
@right Ayra
**Sigurd:** {font_0}アイラ！？　なぜここにいる？
シャナンたちと一緒に
イザークに行けと言ったはずだ\
<!-- lit: Ayra?! Why are you here? Together with Shannan and the others, to Isaach, I should have told you to go. -->
**Ayra:** {pause 16}{font_0}きもちはうれしいが
それでは私の気がすまない
悪いが最後まで残らせてもらう{wait_press}
<!-- lit: I am glad of the feeling, but that way my mind would not be at ease. I am sorry, but I will have you let me stay to the end. -->
**Sigurd:** {scroll_all}
{font_0}バカな･･･きみが行かないでどうする
きみはシャナンを守ると誓ったのだろう
<!-- lit: Nonsense… if you {familiar} do not go, what will you do? You {familiar} vowed to protect Shannan, did you not. -->
**Ayra:** {pause 16}{font_0}ああ､死んだ兄に約束したからな･･･
‖‖

だが､シャナンは
もう一人でも立派に生きて行ける
私のつとめは終わった‖
<!-- lit: Yes, because I promised my dead brother…
‖ But Shannan can already live splendidly even alone. My duty is over. -->

**Sigurd:** {font_0}しか⅛し･･･
<!-- lit: But… -->
**Ayra:** {pause 16}{font_0}イザークには帰る
ただ⅛し､この戦いが終わってからだ
‖‖

そして､シグルドどの･･･
その時はあなたも一緒だ
{wait_press}
<!-- lit: To Isaach I will return. However, only after this battle ends.
‖ And, Sigurd-dono… at that time you {neutral} will be together with me too. -->

### Talk Tailtiu-Azel
<!-- trigger: Talk: Tailtiu → Azel; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Azel on the right. -->

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Azel
**Tailtiu:** {font_0}アゼル､行かないで！
<!-- lit: Azel, do not go! -->
**Azel:** {pause 16}{font_0}ティルテュ､約束だろ
きみはシレジアに行け
ボクもあとからきっと行く{wait_press}
<!-- lit: Tailtiu, it is a promise, right? You {familiar} go to Silesse. I too will surely go afterward. -->
**Tailtiu:** {scroll_all}
{font_0}でも･･･
<!-- lit: But… -->
**Azel:** {pause 16}{font_0}きみはフリージ軍とは戦えない
それともティルテュは自分の父親を
本当に殺せると思っているのか！{wait_press}
<!-- lit: You {familiar} cannot fight the army of Frisia. Or does Tailtiu think she can truly kill her own father?! -->
**Tailtiu:** {scroll_all}
{font_0}それは･･･できないわ･･･
<!-- lit: That… I cannot do that… {feminine} -->
**Azel:** {pause 16}{font_0}それでいいんだよ
平気で父親を殺せるような人なら
ボクは愛してはいない‖‖

ティルテュ､子供達をたのんだよ
‖
<!-- lit: That is fine. If it were a person who could calmly kill her father, I would not love her.
‖ Tailtiu, I am counting on you for the children. -->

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
<!-- lit: Claude-sama, what should I do? {feminine} -->
**Claude:** {pause 16}{font_0}きみはフリージ軍とは戦えないはず
実の父と戦うなんてあんまりです
‖‖

きみはシレジアに行きなさい
あの国で平和にくらすのですよ
‖
<!-- lit: [POL] You {familiar} should not be able to fight the army of Frisia. To fight one's real father is too much.
‖ You {familiar} go to Silesse. You are to live peacefully in that country. -->

**Tailtiu:** {font_0}でもクロード様は？
<!-- lit: But what about Claude-sama? -->
**Claude:** {pause 16}私は最後まで
見とどけなければなりません
それが私のつとめです{wait_press}
<!-- lit: [POL] I must witness it until the end. That is my duty. -->
**Tailtiu:** {scroll_all}
{font_0}そんなのひどい！
それじゃ子供達は･･･
<!-- lit: [CAS] That is awful! In that case the children… -->
**Claude:** {pause 16}{font_0}あなたには苦労をかけますが
どうか､お願いします
{wait_press}
<!-- lit: [POL] I will be causing hardship to you {neutral}, but please, I ask [HON]. -->
**Tailtiu:** {scroll_all}
{font_0}クロード様！！
<!-- lit: Claude-sama!! -->
{wait_press}

### Talk Tailtiu-Lex
<!-- trigger: Talk: Tailtiu → Lex; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Tailtiu on the left, Lex on the right. -->

#### `TailtiuLexTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tailtiu
@right Lex
**Tailtiu:** {font_0}レックス､どうしても戦うの？
<!-- lit: Lex, will you fight no matter what? {feminine} -->
**Lex:** {pause 16}{font_0}ああ､きみはシレジアへ行け
あの国ならきっと
平和にくらせるはずだ{wait_press}
<!-- lit: Yes. You {familiar} go to Silesse. In that country, surely, you should be able to live in peace. -->
**Tailtiu:** {scroll_all}
{font_0}ひどい､一人で行けだなんて･･･
<!-- lit: [CAS] Awful, to say "go alone" and such… -->
**Lex:** {pause 16}{font_0}フリージ家はきみを連れ戻そうと
必死でさがすだろう
‖‖

でも俺の子は
フリージにもドズルにもわたしたくない
ティルテュ､俺のきもちをわかってくれ！‖
<!-- lit: The House of Frisia will search desperately to take you {familiar} back.
‖ But my child I do not want to hand over to either Frisia or Dozel. Tailtiu, understand my feelings! -->

**Tailtiu:** {font_0}だけど･･･
<!-- lit: But… -->
**Lex:** {pause 16}{font_0}おたがい､
つまらない運命のもとに生まれたけど
‖‖

最後にティルテュとめぐりあえて
幸せだったぜ
短い間だったけど楽しかったよ‖
<!-- lit: Both of us, though we were born under a worthless fate,
‖ at the last, having been able to meet Tailtiu, I was happy. It was a short time, but it was fun. -->

**Tailtiu:** {font_0}ああ､レックス･･･
{wait_press}
<!-- lit: Ah, Lex… -->

### Talk Erinys-Lewyn
<!-- trigger: Talk: Erinys → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Lewyn on the right. -->

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Lewyn
**Erinys:** {font_0}レヴィン様､いよいよですね
<!-- lit: [POL] Lewyn-sama, at last it comes, doesn't it. -->
**Lewyn:** {pause 16}{font_0}そうだな､
でもフュリー､約束は守れよ
{wait_press}
<!-- lit: That is so. But Erinys, keep the promise. -->
**Erinys:** {scroll_all}
{font_0}ええ､必ず生きてシレジアに帰る､
そうですよね
<!-- lit: [POL] Yes, we will surely live and return to Silesse, that's right, isn't it. -->
**Lewyn:** {pause 16}{font_0}ああ､俺は死なない
だからフュリーもぜったい死ぬな！
{wait_press}
<!-- lit: Yes, I will not die. So Erinys too, absolutely do not die! -->
**Erinys:** {scroll_all}
{font_0}はい！　約束します
‖

やっと､
幼いときからのゆめがかなったのに
戦争で死ぬなんていやです！‖

わたしは
レヴィン様のお側をはなれません
<!-- lit: [POL] Yes! I promise.
‖ At last, though the dream since I was small has come true, to die in a war, I don't want that!
‖ I will not leave Lewyn-sama's side [HON]. -->
**Lewyn:** {pause 16}{font_0}シレジアには母上が待っている
母上は俺よりフュリーの帰りを
たのしみにしているから{wait_press}
<!-- lit: In Silesse Mother {-ue} is waiting. Because Mother {-ue} is looking forward to Erinys's return more than to mine. -->
**Erinys:** {scroll_all}
{font_0}はい､ラーナ様･･･いえ､おかあさまには
幸せになっていただかなければ･･･
{wait_press}
<!-- lit: [POL] Yes, Rahna-sama… no, Mother {-sama}, I must have her become happy [HON]… -->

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
<!-- lit: I'm already done in {idiom: worn out}, I hate the desert! -->
**Erinys:** {scroll_all}
{font_0}ふふっ､
あなたもペガサスに乗れればいいのにね
<!-- lit: [amused] If you {loving} too could ride a pegasus, it would be good, but… {feminine} -->
**Arden:** {pause 16}{font_0}ああ､あと１００キロくらい軽くなればな
{wait_press}
<!-- lit: Yeah, if I became about 100 kilos lighter… -->
**Erinys:** {scroll_all}
{font_0}アーダン･･･死なないでね
<!-- lit: Arden… do not die, okay. -->
**Arden:** {pause 16}{font_0}もちろんさ
やっとフュリーみたいな可愛い子を
嫁さんにできたのに死んでたまるか！‖‖

この戦いが終わったら
一緒にシレジアへ行こう
二人で小さな店でも持とうぜ‖
<!-- lit: Of course. At last I got a cute girl like Erinys as my wife, and yet how could I die!
‖ When this battle ends, let's go to Silesse together. The two of us, let's have a little shop or something. -->

**Erinys:** {font_0}ええ､本当にそうなればいいのにね･･･
{wait_press}
<!-- lit: Yes, if only it would really become so… {feminine} -->

### Talk Erinys-Naoise
<!-- trigger: Talk: Erinys → Naoise; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Erinys on the left, Naoise on the right. -->

#### `ErinysNaoiseTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Erinys
@right Naoise
**Erinys:** {font_0}ああっ､ノイッシュ､やっと会えた！
<!-- lit: Ah, Naoise, at last I could meet you! -->
**Naoise:** {pause 16}{font_0}フュリー､大丈夫か
{wait_press}
<!-- lit: Erinys, are you all right? -->
**Erinys:** {scroll_all}
{font_0}ええ､わたしは大丈夫です
<!-- lit: [POL] Yes, I am all right. -->
**Naoise:** {pause 16}{font_0}そうか･･･よかった
フュリー､無理をしないでくれよ
きみはもう一人じゃないんだから{wait_press}
<!-- lit: I see… good. Erinys, don't overdo it, okay. Because you {familiar} are no longer alone. -->
**Erinys:** {scroll_all}
{font_0}ええ､でもシレジアに残した子供達､
元気でいるか⅛しら､はやく会いたいな
<!-- lit: Yes, but the children I left in Silesse, I wonder if they are well; I want to see them soon. {feminine} -->
**Naoise:** {pause 16}{font_0}そのためにも
早くこの戦争を終わらせよう
{wait_press}
<!-- lit: For that too, let us end this war quickly. -->
**Erinys:** {scroll_all}
{font_0}はい､でもノイッシュ
無理をしないでね･･･
{wait_press}
<!-- lit: Yes, but Naoise, don't overdo it, okay… -->

### Talk Silvia-Claude
<!-- trigger: Talk: Silvia → Claude; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Claude on the right. -->

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Claude
**Silvia:** {font_0}クロード様､大丈夫？
<!-- lit: Claude-sama, are you all right? -->
**Claude:** {pause 16}{font_0}はい､私は大丈夫です
シルヴィアこそ､もう行きなさい
軍にいてはだめです{wait_press}
<!-- lit: [POL] Yes, I am all right. Silvia indeed, go now. You must not be in the army. -->
**Silvia:** {scroll_all}
{font_0}でも･･･
<!-- lit: But… -->
**Claude:** {pause 16}{font_0}もうこれ以上､
私のそばにいてはなりません
{wait_press}
<!-- lit: [POL] Any more than this, you must not be at my side. -->
**Silvia:** {scroll_all}
{font_0}わたしはクロード様を愛しています
<!-- lit: [POL] I love Claude-sama. -->
**Claude:** {pause 16}{font_0}それは私とて同じ､しか⅛し･･･
{wait_press}
<!-- lit: That is the same for me too, but… -->
**Silvia:** {scroll_all}
{font_0}いやです！
ずっとお側においてください
<!-- lit: [POL] I don't want that! Please keep me at your side [HON] always. -->
**Claude:** {pause 16}{font_0}それはできません･･･　
シルヴィア､わかってください･･･
{wait_press}
<!-- lit: [POL] That I cannot do… Silvia, please understand… -->

### Talk Silvia-Lewyn
<!-- trigger: Talk: Silvia → Lewyn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Silvia on the left, Lewyn on the right. -->

#### `SilviaLewynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Silvia
@right Lewyn
**Silvia:** {font_0}ねぇ､レヴィン･･･
<!-- lit: [CAS] Hey, Lewyn… -->
**Lewyn:** {pause 16}{font_0}うん？　どうしたシルヴィア
{wait_press}
<!-- lit: Hm? What is it, Silvia? -->
**Silvia:** {scroll_all}
{font_0}レヴィンさ､あたしのこと好き？
<!-- lit: [CAS] Lewyn, you know, do you like me? -->
**Lewyn:** {pause 16}{font_0}なんだよ急に！？
{wait_press}
<!-- lit: What is it, all of a sudden?! -->
**Silvia:** {scroll_all}
{font_0}ねぇ､どうなのよ
<!-- lit: [CAS] Hey, how is it? {feminine} -->
**Lewyn:** {pause 16}好きだよ､だから一緒になったんだろ
{wait_press}
<!-- lit: [CAS] I like you, so we got together, right. -->
**Silvia:** {scroll_all}
{font_0}そう･･･よかった
‖

あたしもレヴィンのこと､
大好きだからね･･･
ずっと忘れないからね･･･\
<!-- lit: I see… good.
‖ Because I too like Lewyn very much, you know… Because I won't ever forget, you know… -->
**Lewyn:** {pause 16}{font_0}シルヴィア･･･おまえ･･･
{wait_press}
<!-- lit: Silvia… you {direct}… -->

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
<!-- lit: Silvia? You {direct}, are you still in a place like this? It's no good, go back to the castle quickly! -->
**Silvia:** {scroll_all}
{font_0}だってアレクのこと､心配なんだもん
<!-- lit: [CAS] But it's that I'm worried about Alec. -->
**Alec:** {pause 16}{font_0}いつまでも子供みたいなことを言うなよ
おまえも､もう母親なんだから
{wait_press}
<!-- lit: Don't say childlike things forever. You {direct} too are already a mother, after all. -->
**Silvia:** {scroll_all}
{font_0}ひと事みたいに言わないでよ
アレクのせいなんだからね
<!-- lit: Don't talk as if it were someone else's affair! It's Alec's fault, you know. -->
**Alec:** {pause 16}{font_0}そ､それはさぁ･･･
{wait_press}
<!-- lit: [CAS] W-well, that, you know… -->
**Silvia:** {scroll_all}
{font_0}アレク､帰ってきてね
あなたがいなければ
あたしもリーンも生きてゆけない‖

ねっ､お願いだから
<!-- lit: Alec, come back, okay. If you {loving} are not there, neither I nor Lene can go on living.
‖ Hey, please, it's a request. -->
**Alec:** {pause 16}{font_0}シルヴィア･･･わかっている
俺はきっともどるから･･･
{wait_press}
<!-- lit: Silvia… I understand. I will surely return, so… -->

### Talk Lachesis-Beowulf
<!-- trigger: Talk: Lachesis → Beowulf; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Beowulf on the right. -->

#### `LachesisBeowulfTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Beowulf
**Lachesis:** {font_0}ベオ⅛ウルフ･･･
<!-- lit: Beowulf… -->
**Beowulf:** {pause 16}{font_0}ラケシス､もし俺になにかあれば
レンスターに行ってくれ
‖‖

レンスターには
フィンと､キュアンの子がいる
俺に代わって彼らを助けてやってくれ‖
<!-- lit: Lachesis, if anything should happen to me, go to Leinster.
‖ In Leinster there are Finn and Quan's child. In my place, help them. -->

**Lachesis:** {font_0}そんなことを言わないで！
行くときはあなたも一緒です！
<!-- lit: [POL] Don't say such a thing! When we go, you {loving} are with us too! -->
**Beowulf:** {pause 16}{font_0}ラケシス､
おまえにはすまなかったと思ってる
{wait_press}
<!-- lit: [CAS] Lachesis, I think I owe you {direct} an apology. -->
**Lachesis:** {scroll_all}
{font_0}え？　どうして･･･
<!-- lit: Eh? Why… -->
**Beowulf:** {pause 16}{font_0}おまえのきもちは知っていた･･･
<!-- lit: Your {direct} feelings, I knew… -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}！･･････
<!-- lit: !… -->
**Beowulf:** {pause 16}{font_0}ラケシス､元気でな
短い間だったが､楽しかったぜ
{wait_press}
<!-- lit: Lachesis, be well. It was a short time, but it was fun. -->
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
<!-- lit: Lachesis!? You were still here! Even though I told you {familiar} to go to Leinster. -->
**Lachesis:** {scroll_all}
子供達は行かせました
でもわたしは最後まで戦います
<!-- lit: [POL] I sent the children. But I will fight to the end. -->
**Naoise:** {pause 16}{font_0}それでは約束がちがう
‖‖

子供達には母親が必要だ
それに､きみにもしもの事でもあったら
エルトシャンの子供はどうするのだ！‖
<!-- lit: Then that is different from our promise.
‖ The children need a mother. Besides, if anything should happen to you {familiar}, what will you do about Eldigan's child! -->

**Lachesis:** {font_0}アレスは･･･
どこにいるのかもわか⅛りません
<!-- lit: [POL] Ares… I do not even know where he is. -->
**Naoise:** {pause 16}{font_0}シグルド様は
両親をなくしたアレス王子を
心配しておられた‖‖

きみにとってもアレスは特別なはずだ
‖
<!-- lit: Sigurd-sama was worried [HON] about Prince Ares, who lost both parents.
‖ For you {familiar} too, Ares must be special. -->

**Lachesis:** {font_0}いえ･･･
もう･･･いいのです･･･
わたしはあなたの妻なのですよ\
<!-- lit: [POL] No… it is… enough now… I am your {loving} wife, you know. -->
**Naoise:** {pause 16}{font_0}むろんだ､私はきみを愛している
それだけは忘れてくれるなよ
{wait_press}
<!-- lit: Of course, I love you {familiar}. That alone, do not forget. -->
**Lachesis:** {scroll_all}
{font_0}はい､あなた･･･ごめんなさい
<!-- lit: Yes, dear {loving}… I am sorry. -->
{wait_press}

### Talk Lachesis-Dew
<!-- trigger: Talk: Lachesis → Dew; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Lachesis on the left, Dew on the right. -->

#### `LachesisDewTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lachesis
@right Dew
**Lachesis:** {font_0}デュー､こんなところでなにをしてるの！
<!-- lit: [CAS] Dew, what are you doing in a place like this! {feminine} -->
**Dew:** {pause 16}{font_0}それはないっす
おいらもずいぶん強くなったんだよ
少しは見直してよ{wait_press}
<!-- lit: [POL] That's unfair {slangy polite}. [PLN] I {boyish} have gotten quite strong too, you know. Think better of me at least a little. -->
**Lachesis:** {scroll_all}
{font_0}わかっています
でも､これからの戦いは
今までとはちがう‖

あなたでは無理よ
<!-- lit: [POL] I understand. [PLN] But the battles from now on are different from up until now.
‖ For you {loving}, it is impossible. {feminine} -->
**Dew:** {pause 16}{font_0}ラケシスまでそんな事を言うのか
おいら､もう子供じゃないぞ
{wait_press}
<!-- lit: Even Lachesis says such a thing? I {boyish} am not a child anymore. -->
**Lachesis:** {scroll_all}
{font_0}ふふっ､子供だなんて思ってないわ
だって･･･
<!-- lit: [CAS] [amused] I don't think you're a child. {feminine} Because… -->
**Dew:** {pause 16}{font_0}あれれ､ラケシス､赤くなってる
<!-- lit: [CAS] Huh, Lachesis, you've turned red. -->
{wait_press}
**Lachesis:** {scroll_all}
{font_0}もうっ､デューったら！
<!-- lit: [CAS] Honestly, Dew! -->
**Dew:** {pause 16}{font_0}ラケシス､おいら楽しかったよ
やさしくしてくれてありがとう
{wait_press}
<!-- lit: Lachesis, I {boyish} had fun. Thank you for being kind to me. -->
**Lachesis:** {scroll_all}
{font_0}デュー､わたしもよ･･･
<!-- lit: Dew, me too… {feminine} -->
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
<!-- lit: Yes… however, you {direct} too are a stubborn one {rough}. No matter what, you will not go to Isaach? -->
**Ayra:** {scroll_all}
{font_0}なぜだ？　私が女だからか？
もしそうならレックスとて許さない
子供達への責任は二人とも同じはずだ\
<!-- lit: Why? Is it because I am a woman? If that is so, I will not forgive even [ARC] Lex. Responsibility toward the children must be the same for both of us. -->
**Lex:** {pause 16}{font_0}そうだな･･･すまない
ただ､イザークへ逃れた
子供達のことを思うと･･･{wait_press}
<!-- lit: That is true… I am sorry. Only, when I think of the children who fled to Isaach… -->
**Ayra:** {scroll_all}
{font_0}だから二人で迎えに行こうと言ってる
むろん､この戦いを終わらせてからだが
<!-- lit: [CAS] That is why I'm saying let the two of us go to fetch them. Of course, that is after we finish this battle, though. -->
**Lex:** {pause 16}{font_0}わかったよアイラ､じゃあ行くか！
{wait_press}
<!-- lit: [CAS] I understand, Ayra, then shall we go! -->
**Ayra:** {scroll_all}
{font_0}レックス･･･すまない
私にはこんな生き方しか⅛できない･･･
<!-- lit: Lex… I am sorry. Only this way of living is possible for me… -->
**Lex:** {pause 16}{font_0}ははは､わかっているさ
だから俺はアイラが好きなんだ
‖‖

どうなるかはわからないが
二人で行けるところまでいこう
‖
<!-- lit: Hahaha, I understand. That is why I love {lit. like} Ayra.
‖ I do not know how it will turn out, but let the two of us go as far as we can go. -->

**Ayra:** {font_0}はい･･･
{wait_press}
<!-- lit: Yes… -->

### Talk Ayra-Chulainn
<!-- trigger: Talk: Ayra → Chulainn; if married to him; after Finola is seized; until Reptor dies -->
<!-- direction: Ayra on the left, Chulainn on the right. -->

#### `AyraChulainnTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ayra
@right Chulainn
**Ayra:** {font_0}ホリン､いよいよだな
<!-- lit: Chulainn, at last it is time. -->
**Chulainn:** {pause 16}{font_0}うむ･･･
{wait_press}
<!-- lit: Yes… -->
**Ayra:** {scroll_all}
最後に一つだけきいておきたい
いいか？
<!-- lit: Lastly, I want to ask just one thing. Is that all right? -->
**Chulainn:** {pause 16}{font_0}うん？　なんだ
{wait_press}
<!-- lit: Hm? What is it? -->
**Ayra:** {scroll_all}
{font_0}ホリンはなぜ私を守ってくれる？
なにか訳があるのだろう
<!-- lit: Why does Chulainn protect me? There must be some reason. -->
**Chulainn:** {pause 16}俺はおまえを幼いときから知っている
おまえを守ることが俺のすべてだ
{wait_press}
<!-- lit: I have known you {direct} since you were small. Protecting you {direct} is my everything. -->
**Ayra:** {scroll_all}
{font_0}え･･･！？
ホリン･･･あなたはまさか･･･
<!-- lit: Eh…!? Chulainn… could you {loving} possibly… -->
**Chulainn:** {pause 16}俺はソファラの領主の子､
そして一人の美しい少女に心を奪われた
バカな男さ･･･{wait_press}
<!-- lit: I am the child of the lord of Sofala, and a foolish man whose heart was stolen by one beautiful girl… -->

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
<!-- lit: [CAS] [sigh] I'm tired. This armor is unbearably heavy. -->
**Ayra:** {scroll_all}
{font_0}ふふっ､でも男らしくて私は好きだ
<!-- lit: [amused] But it is manly, and I like it. -->
**Arden:** {pause 16}{font_0}おっ､うれしいことを言ってくれる
俺もよ､アイラは女らしくて好きだぜ
{wait_press}
<!-- lit: Oh, you say something that makes me happy. Me too, Ayra is womanly and I like her. -->
**Ayra:** {scroll_all}
私が女らしい･･･バカな事を言うな
<!-- lit: Me, womanly… Do not say foolish things. -->
**Arden:** {pause 16}俺にはわかるさ
アイラほど可愛いヤツはいないぜ
{wait_press}
<!-- lit: I can tell. There is no one {rough} as cute as Ayra. -->
**Ayra:** {scroll_all}
{font_0}どうしたアーダン､熱でもあるのか
<!-- lit: What is the matter, Arden, do you have a fever or something? -->
**Arden:** {pause 16}{font_0}まあ､最後ぐらい俺にも言わせてくれよ
アイラ･･･愛してるぜ
{wait_press}
<!-- lit: [CAS] Well, at least at the end, let me say it too. Ayra… I love you. -->
**Ayra:** {scroll_all}
{font_0}な､なにを･･･バカね･･･
<!-- lit: Wh-what… You fool… {feminine} -->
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
<!-- lit: Yes, at last we have come back to our homeland. -->
{wait_press}
**Brigid:** {scroll_all}
私も生まれた国にかえれるのか
ユングヴィ･･･どんなところかな
<!-- lit: I too can return to the country where I was born? Yngvi… what sort of place is it, I wonder. -->
**Alec:** {pause 16}美しい国だぜ､美人も多いし
<!-- lit: It is a beautiful country, and there are many beautiful women too. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}アレク､うわきは許さないよ！
<!-- lit: Alec, I will not forgive unfaithfulness! -->
**Alec:** {pause 16}{font_0}ははは､わかってるさ
俺はまだ死にたくないからな
<!-- lit: [CAS] Hahaha, I understand. I do not want to die yet, after all. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}そうよ､死んではだめ
あなたには､まだまだ生きて
がんばってもらいます‖

子供達のためにも､
ぜったいに死なせない･･･
<!-- lit: That's right, you must not die. {feminine} [POL] I will have you {loving} go on living and doing your best for a long while yet.
‖ [PLN] For the children's sake too, I will never let you die… -->
**Alec:** {pause 16}大丈夫さ､俺はツイてる
おまえみたいな美人を
妻にでき⅛たんだから{wait_press}
<!-- lit: [CAS] It's all right, I'm lucky. After all, I was able to make a beauty like you {direct} my wife. -->
**Brigid:** {scroll_all}
{font_0}アレクったら･･･
<!-- lit: [CAS] Alec, really… -->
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
<!-- lit: [CAS] Jamke, are you all right? Aren't you tired? -->
**Jamke:** {pause 16}{font_0}ああ､俺は平気だ
きみこそ大丈夫か
<!-- lit: Yes, I am fine. Are you {familiar} yourself all right? -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ええ､あなたがいてくれるから･･･
<!-- lit: Yes, because you {loving} are here for me… -->
**Jamke:** {pause 16}本当はブリギッドには戦ってほしくない
やっぱりダメなのか？
<!-- lit: [CAS] Truthfully, I do not want Brigid to fight. Is it no good after all? -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}まだそんな事を言ってるの
ダメよ､ジャムカ
もう後にはひけないわ\
<!-- lit: [CAS] You're still saying such a thing. {feminine} No, Jamke. We cannot pull back now. -->
**Jamke:** {pause 16}{font_0}そうか･･･
<!-- lit: I see… -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ジャムカ･･･本当にこれでよかったの？
<!-- lit: Jamke… was this really all right? {feminine} -->
**Jamke:** {pause 16}{font_0}うん？
<!-- lit: Hm? -->
{wait_press}
**Brigid:** {scroll_all}
私でよかったの？
本当はエーディンのことが･･･
<!-- lit: Was it all right with me? {feminine} Truthfully, about Edain… -->
**Jamke:** {pause 16}{font_0}ブリギッド！　バカを言うな！！
俺はきみを愛した
その心にいつわりはない！！{wait_press}
<!-- lit: Brigid! Do not talk nonsense!! I loved you {familiar}. There is no falsehood in that heart!! -->
**Brigid:** {scroll_all}
{font_0}ご､ごめんなさい･･･
でも･･･きいてよかった･･･
<!-- lit: S-sorry… But… I am glad I asked… -->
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
<!-- lit: [POL] Yes, I am fine. But what about Brigid? -->
{wait_press}
**Brigid:** {scroll_all}
私なら大丈夫
ミデェールがいてくれるもの
<!-- lit: I am all right. Because Midir is here for me. {feminine} -->
**Midir:** {pause 16}{font_0}ボクはブリギッドに会えて幸せでした
感謝しています
<!-- lit: [POL] I was happy to be able to meet Brigid. I am grateful. -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}どうしてそんな事を言うの
いやだわミデェール
なんだか別れの言葉みたい\
<!-- lit: Why do you say such a thing? {feminine} I do not like it, Midir. It is somehow like words of parting. -->
**Midir:** {pause 16}{font_0}ごめんなさい
でもこれだけは言っておきたくて･･･
<!-- lit: I am sorry. But this alone, I wanted to say beforehand… -->
{wait_press}
**Brigid:** {scroll_all}
{font_0}ミデェールは
エーディンが好きだったのでしょ
本当に私でよかったの･･･\
<!-- lit: [POL] Midir liked Edain, right? [PLN] Was it really all right with me… {feminine} -->
**Midir:** {pause 16}{font_0}エーディン様は好きでした
でもそれは愛じゃない
ボクが愛したのはあなただけです！{wait_press}
<!-- lit: [POL] I liked Edain-sama. [PLN] But that is not love. [POL] The one I loved is only you {loving}! -->
**Brigid:** {scroll_all}
{font_0}ミデェール､ありがとう･･･
私を最後まで見守ってね･･･
<!-- lit: Midir, thank you… Watch over me to the end… -->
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
<!-- lit: …Even someone like me got married and had a child too. From now on I must [ARC] work hard for my family's sake too; I cannot die yet for a while…
‖ Hm? What is this old, worn book? What is written in it is complete gibberish…
‖ Hm… mmm…! Wh-what is this feeling! My five senses are being sharpened… -->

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
<!-- lit: [CAS] They say [SAY] a great army of Grannvale has advanced on Rubeck, don't they? Is this the end for Silesse too, I wonder… -->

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
<!-- lit: Our Silesse was a peaceful country all along.
‖ When on earth did it become a world like this, I wonder… -->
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
<!-- lit: Parents' abilities are passed down to their children.
‖ In many cases, it is said [SAY] that boys inherit more of their father's power and girls more of their mother's power, though. {old-man speech} -->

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
<!-- lit: [POL] Lombard's soldiers plunder from the villages as much as they please.
‖ Even so, it is only a little, but we hid away some money.
‖ This is our feeling. Please take [HON] it. -->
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
<!-- lit: Eldigan-sama, King of Nordion, had [HON] a child with his late [HON] consort [HON] [SAY]. {feminine}
‖ [CAS] Apparently his name [HON] is Ares-sama or something, and he is still about three or four [SAY]… The poor thing… -->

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
<!-- lit: [CAS] Isaach has been conquered by Grannvale, but in the provinces the fighting is still continuing, it seems [SAY].
‖ [PLN] Word is [SAY] that the people of Isaach are eagerly waiting for Prince Shannan to come back. -->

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
<!-- lit: [POL] Grannvale, which loved peace, has now been completely lost.
‖ The Grannvale army has dispatched troops to every country and is destroying the other countries.
‖ If Prince Kurth were here [HON], [PLN] such a thing would not have been permitted. [POL] Please, I beg of you.
‖ As soon as possible, return [HON] to the country and please take Grannvale back from the hands of those bad people {contempt}. -->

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
<!-- lit: Lord Byron, I am sorry, but this too is my lord's command. I will have you die here! -->

#### `SladeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Slade on the right. -->
@right DialogueSlade
{font_0}なに､なぜおまえたちが
ここにいる？
‖

すでに前線は
突破されたというのか！？
<!-- lit: What, why are you {direct} all here?
‖ Do you mean to say the front line has already been broken through!? -->
{wait_press}

#### `ByronRubeckBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Byron on the right. -->
@right DialogueByron
{font_0}くっ､もはやこれまでか･･･
{wait_press}
<!-- lit: [gritted] Is this already the end… -->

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
<!-- lit: Y-you {direct} are Lex, aren't you… [RUD] You betrayer! [PLN] To raise your blade against your own father—know shame!! -->
**Lex:** {pause 16}{font_0}だから俺はいやだと言ったのに･･･
オヤジ､これも運命だ
許せよ･･･{wait_press}
<!-- lit: That is why I said I did not want this, yet… Old man, this too is fate. Forgive me… -->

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
<!-- lit: Gahaha… So you have come, brat. Just as well; I shall send you {contempt} to Byron's side too.
‖ He {rough} too must be lonely [ARC] all alone. -->
**Sigurd:** {pause 16}ランゴバルト！　きさまだけは許さない
わが父の無念､思い知れ！
{wait_press}
<!-- lit: Lombard! You {contempt} alone I will not forgive. My [ARC] father's bitter regret, be made to know it! -->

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
<!-- lit: Gahaha… Small fry {contempt}, as long as I [ARC] have this Swanway axe,
‖ however many of the likes of you {contempt} come, it is the same. If you do not want to die, do not come near! -->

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
<!-- lit: Ta-Tailtiu… Is it you {direct}…
‖ I heard you were in the rebel army, but that you would actually appear before me [ARC]… -->
**Tailtiu:** {pause 16}{font_0}お父さま･･･ごめんなさい･･･
{wait_press}
<!-- lit: Father {-sama}… I am sorry… -->
<!-- speaker: Reptor -->
**ReptorCh05:** {scroll_all}
{font_0}くっ､クロードめ！
娘をたぶらか⅛しおって･･･
‖

やむをえぬな･･･
フリージ家の名誉を守るために
ティルテュよ､お前には死んでもらうぞ\
<!-- lit: [RUD] [gritted] That Claude! Leading my daughter astray [ARC]…
‖ [PLN] It cannot be helped [ARC]… To protect the honor of House Frisia, Tailtiu, I will have you {direct} die. -->
**Tailtiu:** {pause 16}{font_0}！　･･････お父さま･･･
{wait_press}
<!-- lit: ! …Father {-sama}… -->

#### `SigurdReptorBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ReptorCh05
@right Sigurd
<!-- direction: Reptor on the left, Sigurd on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}シグルド！？　･･･この反逆者め！
聖地をおかすつもりか！
<!-- lit: Sigurd!? …[RUD] You traitor! [PLN] Do you intend to defile the holy ground! -->
**Sigurd:** {pause 16}{font_0}レプトール卿､反逆者はあなただ！
‖‖

わが父をおとしいれ､
クルト皇子を手にかけた
身におぼえがあるだろう！‖
<!-- lit: Lord Reptor, the traitor is you {neutral}!
‖ You ensnared my [ARC] father and killed Imperial Prince Kurth by your own hand—you must know it yourself! -->

<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}ふん､バカめ！　政治とは力だ！
おまえの父は力がなかったから
死んだまでの事‖

おまえも騎士なら､
それくらいはわかるだろう
<!-- lit: [scornful] [RUD] You fool! [PLN] Politics is power! Your {direct} father died only because he lacked power.
‖ If you {direct} too are a knight, you must understand that much. -->
**Sigurd:** {pause 16}騎士は正義と名誉を重んじる者､
あなたのやり方に正義などはない
‖‖

私はグランベルの名誉を取り戻すために
祖国に帰ってきたのだ！
<!-- lit: A knight is one who values justice and honor; in your {neutral} methods, there is no such thing as justice.
‖ I came back to my homeland in order to take back Grannvale's honor! -->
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
<!-- lit: That is a great deal of trouble you took {ironic}, but that too ends here. You {direct} too will die as a traitor, just like Byron.
‖ Before my [ARC] Mjolnir, the likes of your {direct} power is of no use.
‖ Sigurd, be made to know your own powerlessness. Wahaha… -->

#### `AidaReptorBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ReptorCh05
@right Aida
<!-- direction: Reptor on the left, Aida on the right. -->
<!-- speaker: Reptor -->
**ReptorCh05:** {font_0}アイーダ･･･
きさま､よくも裏切ったな･･･
<!-- lit: Aida… You {contempt}, how dare you betray me… -->
**Aida:** {pause 16}{font_0}ほっほっほ･･･
レプトール卿もおうじょうぎわが悪い
もはやあきらめる事ですね{wait_press}
<!-- lit: [POL] [gloating] …Lord Reptor too is poor at the moment of death {idiom: refuses to accept defeat}. By now, it is time to give up, isn't it. -->

#### `ReptorBattleQuotePreBetrayal`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
@right ReptorCh05
{font_0}くくく･･･
トールハンマーの恐ろしさ､
とくと思い知るがよい！{wait_press}
<!-- lit: [sinister] …The terror of Mjolnir, be made to know well [ARC]! -->

#### `ReptorBattleQuotePostBetrayal`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ReptorCh05
<!-- direction: Reptor on the right. -->
<!-- speaker: Reptor -->
{font_0}この上は､きさまも道連れだ！
死ね！！
{wait_press}
<!-- lit: Now that it has come to this, you {contempt} too are coming with me {idiom: to death}! Die!! -->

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
<!-- lit: Ho, to be able to meet my betrayer of an elder sister {-ue} in a place like this.
‖ The sin of staining the name of my [ARC] Yngvi—shall I have you atone for it with your own life? -->
**Edain:** {pause 16}アンドレイ･･･かわいそうな人･･･
{wait_press}
<!-- lit: Andre… poor man… -->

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
<!-- lit: What!? Surely not elder sister {-ue} Brigid? I had heard that you had sunk to becoming a pirate, but on top of that, to side with the traitors…
‖ In any case, you are the shame of my [ARC] house; I must [ARC] have you die. -->
**Brigid:** {pause 16}だまれ！　父上を殺した不孝者め
貴様こそ､ユングヴィ家の恥さらし
聖戦士ウリルの名を汚す者だ！！{wait_press}
<!-- lit: [RUD] Shut up! You unfilial wretch who killed Father {-ue}! You {contempt} are the very disgrace of House Yngvi, one who stains the name of the holy warrior Ullr!! -->

#### `AndreBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Andre on the right. -->
<!-- speaker: Andre -->
@right AndreCh05
{font_0}ふふふ･･･おろか者め
･･･死ね！！
{wait_press}
<!-- lit: [RUD] [smug] …You fool… Die!! -->

### Battle Ethlyn: Thracia and Leinster
<!-- trigger: Combat: Ethlyn (Leinster) vs Thracia; Quan (Leinster) vs Thracia; Sigurd vs Magon; otherwise anyone vs Magon -->

#### `EthlynThraciaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Ethlyn on the right. -->
@right Ethlyn
{font_0}アルテナ､あなただけは､
この私が守ります！
{wait_press}
<!-- lit: [POL] Altena, you {neutral} alone, I myself will protect! -->

#### `QuanBattleQuoteEthlynAlive`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}しね！　ハイエナどもめ！！
このゲイボルグあるかぎり
お前達には､負けはしない{wait_press}
<!-- lit: [RUD] Die! You hyenas!! [PLN] As long as this Gae Bolg is here, I will not lose to you {direct} all. -->

#### `QuanBattleQuoteEthlynDead`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

<!-- direction: Quan on the right. -->
@right Quan
{font_0}くっ･･･もはやこれまでか
{wait_press}
<!-- lit: [gritted] …Is this already the end? -->

#### `SigurdMagonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Magon on the right. -->
@right Magon
{font_0}･･･おまえがシグルドだな
ふふふ･･･あわれなヤツよ･･･
{wait_press}
<!-- lit: …You {direct} are Sigurd. [smug] …What a pitiable one {rough}… -->

#### `MagonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Magon on the right. -->
@right Magon
{font_0}これも我らの仕事なのでな
･･･悪く思うなよ
{wait_press}
<!-- lit: This too is our [ARC] work, you see. …Do not think ill of us. -->

### Battle Vaja-Travant
<!-- trigger: Combat: anyone vs Vaja; anyone vs Travant; each once -->

#### `VajaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

<!-- direction: Vaja on the right. -->
@right Vaja
{font_0}くらえ､天の怒り！
メティオ！！
{wait_press}
<!-- lit: Take this, the wrath of heaven! Meteor!! -->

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
<!-- lit: This is the world-renowned lance Gungnir.
‖ [smug] You {contempt} are fortunate. Before you die, look well [ARC] upon it in reverence. -->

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
<!-- lit: Im-impossible… Scipio… Strike down Father's enemy to be avenged… -->
{pause 200}\

### Death Byron
<!-- trigger: Defeated: Byron -->

#### `DeathQuote/Gen1EnemyNPC/Byron`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueByron
<!-- direction: DialogueByron on the right. -->
{font_0}シグルド･･･すまぬ･･･
<!-- lit: Sigurd… I am sorry [ARC]… -->
{pause 200}\

### Death Ethlyn
<!-- trigger: Defeated: Ethlyn -->

#### `DeathQuote/Gen1EnemyNPC/Ethlyn`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ethlyn
<!-- direction: Ethlyn on the right. -->
{font_0}ああ､アルテナ･･･許して･･･
キュアン､ごめんなさい･･･
<!-- lit: Ah, Altena… forgive me… Quan, I am sorry… -->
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
<!-- lit: No-no way… That I [ARC] myself should be defeated… Danann… I leave the rest to you. -->

### Death Magon
<!-- trigger: Defeated: Magon -->

#### `DeathQuote/Gen1EnemyNPC/Magon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Magon
<!-- direction: Magon on the right. -->
{font_0}ぐっ･･･トラキアに栄光あれ！
<!-- lit: [groan] …Glory be [ARC] to Thracia! -->
{pause 200}\

### Death Quan
<!-- trigger: Defeated: Quan -->

#### `DeathQuote/Gen1EnemyNPC/Quan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Quan
<!-- direction: Quan on the right. -->
{font_0}エスリン･･･すまない･･･
フィン､リーフを頼むぞ･･･
<!-- lit: Ethlyn… I am sorry… Finn, I leave Leif to you… -->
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
<!-- lit: [gritted] …[RUD] That Arvis [PLN] …what on earth is he {rough}… [groan] -->
{pause 200}\

### Death Slade
<!-- trigger: Defeated: Slade -->

#### `DeathQuote/Gen1EnemyNPC/Slade`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueSlade
<!-- direction: DialogueSlayder on the right. -->
{font_0}くそっ､ぬかったわ･･･
<!-- lit: [RUD] Damn, I slipped up… -->
{pause 200}\

### Death Vaja
<!-- trigger: Defeated: Vaja -->

#### `DeathQuote/Gen1EnemyNPC/Vaja`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Vaja
<!-- direction: Vaja on the right. -->
{font_0}ううっ･･･アルヴィス様､
お許しを･･･
<!-- lit: [groan] …Arvis-sama, your pardon [HON]… -->
{pause 200}\
