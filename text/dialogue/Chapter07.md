# Chapter 7

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans east to northern Thracia. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}セリス皇子率いる解放軍の活躍は
帝国の圧政に苦しむ人々を勇気づけ､‖

各地で住民の反乱が相次いだ｡
<!-- lit: The exploits of the Liberation Army led by Prince Seliph encouraged the people suffering under the Empire's tyranny, and residents' revolts followed one after another in every region. -->
‖

だが､その多くは
まとまりのないまま簡単に撃破され､‖

大勢の人々が
帝国兵の犠牲となっていた｡‖
<!-- lit: But most of them were easily crushed without ever coming together, and a great many people had become victims of the Imperial soldiers. -->

<!-- direction: Leinster is marked; Leif's portrait fades in, then Finn's, and both fade out with the scroll. -->
トラキア半島のレンスター王国では
{wmm [132, 84], WMM_Slot0, WMM_LeinsterCh07}‖

{wm_load_portrait WM_PortraitSlot1, PortraitLeif}{wm_fade_in_portrait WM_PortraitSlot1, [140, 20]}{font_0}キュアンの子､リーフ王子が
{wm_load_portrait WM_PortraitSlot2, PortraitAdultFinn}{wm_fade_in_portrait WM_PortraitSlot2, [88, 80]}{font_0}フィンにたすけられて挙兵したが､‖

ブルーム王の大軍の前に惨敗をきっし､
敵地の中に孤立していた｡{wait_press}{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: In the Kingdom of Leinster on the Thracian peninsula, Prince Leif, Quan's child, raised an army helped by Finn, but, suffering a crushing defeat before King Bloom's great army, he had been isolated amid enemy ground. -->

<!-- direction: The Aed is marked and Kutuzov's portrait fades in; then Dahna, with Bramsel's and Javarro's portraits as they are named. -->
{wmm [60, 20], WMM_Slot0, WMM_Aed}{font_0}イード砂漠を支配する神殿には
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKutuzov}{wm_fade_in_portrait WM_PortraitSlot1, [100, 7]}{font_0}ロプト教団のクトゥーゾフ､{clear_wmm WMM_Slot0}‖

{wmm [20, 76], WMM_Slot0, WMM_Dahna}{font_0}オアシスの街ダーナには
‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBramsel}{wm_fade_in_portrait WM_PortraitSlot2, [62, 68]}商人上がりのブラムセルと
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJavarro}{wm_fade_in_portrait WM_PortraitSlot3, [10, 91]}傭兵隊長ジャバ⅛ロー､{clear_wmm WMM_Slot0}‖
<!-- lit: In the shrine that rules the Aed Desert, Kutuzov of the Loptous sect; in Dahna, the oasis town, Bramsel, risen from merchant, and the mercenary captain Javarro, -->

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 28}\

<!-- direction: The camera pans south to Mergen. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Mergen is marked, and Ishtore's and Liza's portraits fade in with their names; then Ulster, with Bloom's portrait and his niece's (Tine's or Linda's). -->
{wmm [52, 124], WMM_Slot0, WMM_Mergen}{pause 2}{wm_load_portrait WM_PortraitSlot1, PortraitDialogueIshtore}{wm_fade_in_portrait WM_PortraitSlot1, [24, 59]}{font_0}メルゲン城にはイシュトー王子と
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLiza}{wm_fade_in_portrait WM_PortraitSlot2, [75, 96]}有能なる女将軍ライザ､{clear_wmm WMM_Slot0}‖

{wmm [124, 100], WMM_Slot0, WMM_UlsterCh07}王都アルスターには
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot3, [117, 32]}{font_0}レプトール公爵の息子､ブルームと‖

{asmc rlASMCLoadTineOrSubUnit}{asmc rlASMCLoadDialogueUnit1Portrait}{wm_fade_in_portrait WM_PortraitSlot4, [163, 82]}{font_0}その姪である､女魔道士{clear_wmm WMM_Slot0}{unit1_name}‖
<!-- lit: In Mergen Castle, Prince Ishtore and the capable woman general Liza; in the royal capital Ulster, Bloom, son of Duke Reptor, and his niece, the woman mage {unit1_name}. -->

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{pause 28}\

<!-- direction: The camera pans north. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Ribaut is marked; Seliph's portrait fades in as the first box ends. -->
{wmm [140, 52], WMM_Slot0, WMM_RibautCh07}{font_0}そして､リボーの街ではセリスを
始めとするイザーク解放軍の戦士達が､{clear_wmm WMM_Slot0}{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [100, 48]}‖

{font_0}はるか彼方にあるレンスターの仲間を
救うべく旅立とうとしていたのである｡‖
<!-- lit: And in the town of Ribaut, the warriors of the Isaach Liberation Army, beginning with Seliph, were about to set out to save their comrades in far-off Leinster. -->

それぞれのむねに思いを秘めて
‖

今､セリスたちの新たなる戦いが
始まろうとしていた｡‖
<!-- lit: Each hiding thoughts in his own heart, now Seliph and his companions' new battle was about to begin. -->

{wm_fade_out_portrait WM_PortraitSlot1}{pause 20}\

## The Opening: Leinster, Ulster, Aed, Ribaut
<!-- act: Aed -->
<!-- trigger: Chapter start -->
<!-- setting: MULTIPLE — LEONSTER, ULSTER, AED, RIBAUT -->

### Leinster
<!-- setting: INT. LEONSTER CASTLE — THRONE ROOM -->
<!-- direction: The map opens on Leinster with Finn walking up the map to the castle gate; the castle name Leinster appears (green), then plays over the throne-room background, with the map exited. Afterwards Finn, Nanna (or Jeanne) and Leif walk in from the south in turn, as the player's units. -->

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Leif
@right AdultFinn
**Leif:** {font_0}フィン､状況はどうだ？
先発した部隊からの連絡はまだか
<!-- lit: Finn, how is the situation? Have we still no word from the unit that went ahead? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}･･･残念ながら反乱は失敗しました
アルスターの攻略に向かった部隊は全滅
‖‖

もはやわれらの兵は､
一人も残っていません
<!-- lit: ...Regrettably, the revolt has failed. The unit that went to take Ulster was wiped out. Of our soldiers, not one remains any longer. -->
‖

**Leif:** そんな･･･
やっとチャンスが来たというのに､
すべてはムダだったのか･･･‖

くそっ､ブルームめ､
次は私が相手になってやる！
<!-- lit: Such a thing... Even though the chance has finally come, was it all for nothing...? Damn it, Bloom! Next time I will be your opponent! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ王子､落ちついて下さい
まだ終わったわけではありません
レヴィン様との約束があるのです‖‖

セリス様の解放軍が
レンスターに向かうから､それまでは､
なんとしても持ちこたえるのだと‖
<!-- lit: Prince Leif, please calm down. It is not yet the case that it is over. There is a promise with Lord Lewyn: Lord Seliph's Liberation Army will head for Leinster, so until then we are to hold out by all means. -->

**Leif:** セリス皇子･･･
父上の親友だったシグルド公子と
皇女ディアドラ様の遺児だという･･･‖

お会いしたい･･･彼と力をあわせれば､
帝国の圧政に苦しむ人々を
救えるかもしれない{right}{close_box}{unload_portrait}
<!-- lit: Prince Seliph... They say he is the left-behind child of Lord Sigurd, my father's close friend, and Princess Deirdre. I want to meet him. If I join strength with him, I might be able to save the people suffering under the Empire's tyranny. -->
@right Nanna
<!-- direction: The words are the same). -->
<!-- speaker: Nanna (or Jeanne) -->
そうですよ､リーフ様､いまここで
あなたまで失えば､兵士達はそれこそ
犬死となってしまいます‖‖

とりあえず今はこの城を捨てて､
西の教会あたりに身を隠しましょうよ
<!-- lit: That is so, Lord Leif. If we lose even you here now, the soldiers will end up with precisely a dog's death. For the moment, let us abandon this castle and hide ourselves somewhere around the western church. -->
‖

**Leif:** そうだな････
それも一つの手かもしれない
‖

わかった､いずれにしても､
もう少しがんばってみよう
せめて､セリス皇子と会うまではな･･･{wait_press}
<!-- lit: That's so... That too may be one measure. Understood. In any case, let us try to hold on a little more, at least until I meet Prince Seliph... -->

### Ulster
<!-- setting: INT. ULSTER CASTLE — HALLWAY -->
<!-- direction: The castle name Ulster appears (red). -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bloom
@right Philip
**Bloom:** {font_0}どうしたというのだ
なぜあんな､小さな城も攻略できぬ？
きさまら､まじめにやっておるのか！\
<!-- lit: What is the matter? Why can you not take even such a small castle? You lot, are you doing it seriously? -->
**Philip:** {pause 16}はぁ･･･しか⅛し､
敵の防衛線を突破するのは､
きわめて困難で･･･‖‖
<!-- lit: Uh... but breaking through the enemy's line of defence is extremely difficult... -->

**Bloom:** ばかもの！
言い訳などききたくもないわ
さっさとレンスター城を落とすのだ！‖

グズグズしてると
イザークの反乱軍がやってくるぞ！
<!-- lit: Fool! I don't even want to hear excuses. Hurry up and take Leinster Castle! If you dawdle, the Isaach rebel army will come! -->
**Philip:** {pause 16}はっ､すぐに出撃いたします
<!-- lit: Yes, sir, I will sortie at once. -->
{wait_press}

### Aed: The Thief
<!-- setting: INT. AED SHRINE — TREASURY -->
<!-- direction: Patty (or Daisy) walks in as a thief by a scripted route. -->

#### `Opening3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Patty
<!-- speaker: Patty (or Daisy) -->
{font_0}ウワサどおり､宝物がいっぱいあったな
ひさびさに､いい仕事できちゃった
‖

なーんて､ゆっくり見てる場合じゃないか！
さっさと逃げようっと
<!-- lit: As rumoured, there were plenty of treasures. I managed a good job for the first time in ages. Just kidding, this is no time to look leisurely! Let me get away quickly. -->
{wait_press}

#### `Opening4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Shannan
@right Patty
**Shannan:** {font_0}おい､待て､他のものは良いが､
その剣だけは私によこせ
<!-- lit: Hey, wait. The other things are fine, but that sword alone, hand it over to me. -->
<!-- speaker: Patty (or Daisy) -->
**Patty:** {pause 16}なによあんた
人の稼ぎをよこどりするつもり？
‖‖

いやだよ､この剣は
いちばん苦労したんだからね
ばーか､ほしかったらここまでおいで‖
<!-- lit: What, you? Do you intend to snatch other people's earnings? No way, this sword is the one I toiled for most. Dummy, if you want it, come over here. -->

**Shannan:** ま､まて！
<!-- lit: W-wait! -->
{wait_press}

### Aed: Kutuzov
<!-- setting: INT. AED SHRINE — HALLWAY -->
<!-- direction: Afterwards the Aed units appear at the shrine (20, 5), and the Aed leader at (20, 3). -->

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueKutuzov
@right Sandima
**Kutuzov:** {font_0}なに？
宝物殿が盗賊に荒らされただと？
‖

バルムンクまで奪われたというのか！？
ばかものっ､すぐに後を追え！
<!-- lit: What? The treasure hall was ravaged by thieves? Do you mean even Balmung has been stolen?! Fool, chase them at once! -->
**Sandima:** {pause 16}ははっ､
しか⅛しクトゥーゾフ様
‖‖

あなたの暗黒魔道なら
盗賊など一撃のもとに
ほうむりされるのでは？‖
<!-- lit: Yes, sir, but Lord Kutuzov, with your dark magic, couldn't you wipe out mere thieves and the like in a single blow? -->

**Kutuzov:** フェンリルの魔法か･･･
わかっておるが､見あたらぬのじゃ
部下に命じて探させておるが･･･\
<!-- lit: Fenrir's magic, is it... I understand, but it can't be found. I have ordered my subordinates to search, but... -->
**Sandima:** {pause 16}わか⅛りました
では､われわれと傭兵どもとで､
おいかけましょう‖‖

ご心配はいりません
奪われた宝物は
すぐに取り返してまいります{wait_press}
<!-- lit: Understood. Then we and the mercenaries will give chase. Please do not worry. The stolen treasures we will get back at once. -->

### Ribaut
<!-- setting: INT. RIBAUT CASTLE — THRONE ROOM -->

#### `Opening6`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レンスターに行くには､
この広大な砂漠を
こえなければならないのか\
<!-- lit: To go to Leinster, must we cross this vast desert? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･その上､イードの神殿は
ロプト教団に支配され､
‖‖

暗黒魔道士どもが､
砂漠を行く者を容赦なくおそうという
‖

いまやイード砂漠は､
死の砂漠と呼ばれている
<!-- lit: That's so... On top of that, the Aed shrine is ruled by the Loptous sect, and the dark mages attack those who go through the desert without mercy, they say. Now the Aed Desert is called the desert of death. -->
‖

**Seliph:** それでは旅人達が困っているだろう
なんとかイードの神殿を
制圧できないものだろうか\
<!-- lit: In that case the travellers must be in trouble. Can't we somehow suppress the Aed shrine? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふっ･･･そう言うと思った
方法はあるさ､だが､容易なことでない
かなりの犠牲を覚悟せねばならないぞ‖‖
<!-- lit: Heh... I thought you'd say that. There is a way, but it is no easy matter. You will have to be prepared for considerable sacrifice. -->

**Seliph:** それはわかっている
でも､すててはおけないよ
‖

シャナンのことも気がか⅛りだし､
まずはイードの攻略をめざそう
すべてはそれからだ！{wait_press}
<!-- lit: I know that. But I can't leave it be. And I'm also worried about Shannan, so first let's aim at taking Aed. Everything is after that! -->

## Bramsel Waits

### Bramsel Waits
<!-- trigger: Turn 2, Dahna phase; once -->

#### `BramselWaiting1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Soldier2
@right DialogueBramsel
<!-- direction: Castle banner appears. -->
**Soldier2:** {font_0}ブラムセル様
イザークの反乱軍が動き出したようです
<!-- lit: Lord Bramsel, / it appears the rebel army of Isaach has begun to move. -->
**Bramsel:** {pause 16}反乱軍だと？
れいのセリスとかいう小僧か？
ふふふ･･･これは面白い‖‖

ヤツの首には
高い賞金がかかっているからな､
なんとしてもわが手でしとめたいものよ‖
<!-- lit: Rebel army, you say? / That brat called Seliph or whatever? / Hehehe... this is amusing. ‖ On that guy's head, / a high bounty is placed, you know, / by all means I want to bring him down with my own hands. -->

よし､良い方法がある､しばらくは
国境をとざして､ようすをみよ
ヤツらが戦いつかれたときがチャンスだ‖

ジャバ⅛ローの傭兵隊に､
準備をおこたるなと言っておけ！
{wait_press}
<!-- lit: Alright, there is a good plan; for a while / close the borders and watch the situation. / When they are exhausted from fighting, that is the chance. ‖ To Javarro's mercenary band, / tell them not to neglect their preparations! -->

### Bramsel Waits Again
<!-- trigger: Turn 2, Dahna phase; once, right after the first Bramsel scene -->

#### `BramselWaiting2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lene
@right Ares
**Lene:** {font_0}なんだか､さわがしくなってきたわね
もしか⅛して､戦争でも始まったの？
<!-- lit: Somehow, it has gotten noisy, hasn't it / Could it be that something like a war has even started? -->
**Ares:** {pause 16}そんなたいそうなものじゃない
イザークの反乱軍にそなえて､
準備をしているだけだ‖‖
<!-- lit: It isn't such a grand thing / Preparing for Isaach's rebel army, / they're just making preparations -->

**Lene:** そう､良かった
アレスも行くのかなって､
ちょっと心配しちゃった\
<!-- lit: Is that so, good / Thinking "I wonder if Ares is going too," / I ended up worrying a little -->
**Ares:** {pause 16}戦いになれば俺も行く､傭兵だからな
それに､反乱軍を指揮してるのは
あのシグルドの息子だというし･･･‖‖

できれば俺の手で､倒したいと思ってる
父上のかたきだからな･･･
<!-- lit: If it becomes a battle I'll go too, since I'm a mercenary / Moreover, the one commanding the rebel army / they say is that Sigurd's son... ‖ If possible, with my own hands, I'm thinking I want to strike him down / Because he is Father's enemy-to-avenge... -->
‖

**Lene:** あはは､まだそんな事を言ってる
バカね､
‖

あなたのお父さんも､
そのシグルドっていう人も
騎士だったんでしょ‖

だったら人殺しが仕事じゃない
‖

あたしだって､いやらしい男達の前で
踊るのはイヤだけど
これも仕事だからとガマンしてるの‖

生きて行くためにはしかたないじゃない
それを逆うらみするなんて､
男らしくないと思うな\
<!-- lit: Ahaha, you're still saying such things / Silly, aren't you, ‖ Your father too, / and that person called Sigurd / were knights, weren't they ‖ Then killing people is their job, isn't it ‖ Even I, in front of disgusting men, / hate dancing, yet / telling myself "this is work too" I endure it ‖ To go on living it can't be helped, isn't it / Holding a misplaced grudge over that, / I think isn't very manly -->
**Ares:** {pause 16}{child_name Lene}{font_0}･･･わかったよ
もう少しかんがえてみる
俺だって･･･わかっているさ･･･{wait_press}
<!-- lit: ...I get it / I'll try thinking about it a little more / Even I... know it, you know... -->

## Aed Seized
<!-- trigger: Seize: Aed -->
<!-- setting: INT. AED SHRINE — HALLWAY -->

#### `AedSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}ここがイードの神殿･･･
すごい荒れようだ･･･
<!-- lit: So this is the Aed shrine... What a terrible state of ruin. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ロプト帝国の末裔は長い間､
この神殿の地下に隠れ住んでいた
‖‖

地上に出れば迫害され､
火あぶりにされてしまうからだ
‖

彼らとて最初から
悪人ではなかったのだろうが､
長い年月が彼らを悪魔に変えた‖
<!-- lit: The descendants of the Loptous Empire lived hidden for a long time in the underground of this shrine. For if they came to the surface they would be persecuted and burned at the stake. Even they probably were not evil people from the start, but the long years changed them into devils. -->

**Seliph:** ･･･先祖が帝国に協力したとしても､
その子孫にまで
罪がおよぶなんてひどすぎる‖

それなのに､
暗黒教団とか､邪神の一族とか言われて
辛かっただろうな‖

このカベの落書き､
子供が書いたようだけど
暗黒神の復活を願っている‖

彼らにとっては
ロプトウスこそが唯一の神なのか･･･
<!-- lit: ...Even if their ancestors cooperated with the Empire, it is too cruel that the guilt should extend even to their descendants. And yet, it must have been hard to be called the dark sect, or the clan of the evil god. This wall's graffiti looks as if a child wrote it, and it wishes for the resurrection of the dark god. For them, is Loptous precisely the only god...? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､セリス
善悪はそう簡単にはかれるものではない
‖‖

憎むべきは悪しき心であって人ではない
そのことだけは忘れるなよ･･･
<!-- lit: That's so, Seliph. Good and evil are not things that can be measured so easily. What should be hated is the evil heart, and not the person. That at least do not forget... -->
{wait_press}

## Mergen Reinforcements
<!-- act: Mergen -->
<!-- trigger: Dahna phase; if Aed is seized; once -->

#### `MergenSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueBramsel
@right DialogueJavarro
<!-- direction: Bramsel on the left, Javarro on the right. -->
**Bramsel:** {font_0}イードが落ちたか
ふふふ･･･これは都合がよい
よし､国境をあけろ‖
<!-- lit: So Aed has fallen. / Hehehe... This is convenient. / Alright, open the border. -->

ヤツらを先に進ませるのだ
どのみちメルゲンは落とせまい
つかれたところをわれらが背後から叩く‖
<!-- lit: Let them advance ahead. / Either way, they won't be able to take Mergen. / Once they are exhausted, we will strike from behind. -->

ククク､これほど簡単な話はあるまい
のお､ジャバ⅛ローよ
<!-- lit: Kukuku, there could hardly be a simpler matter than this. / Wouldn't you say, Javarro? -->
**Javarro:** {pause 16}ふっ､あいかわらずですな
ブラムセルどのは･･･
<!-- lit: Heh, you are the same as ever, / Lord Bramsel... -->
‖‖

まあ､われらも傭兵
金さえいただければ不服はない
ぞんぶんに働いて見せましょう{wait_press}
<!-- lit: Well, we too are mercenaries. / As long as we receive gold, we have no complaints. / We shall work to our heart's content and show you. -->

#### `MergenSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueIshtore
@right DialogueLiza
<!-- direction: Ishtore on the left, Liza on the right. -->
**Ishtore:** {font_0}なに､反乱軍がイードを制圧しただと？
うむ､ライザ､おまえはどう思う？
<!-- lit: What, you say the rebel army has seized Aed? / Hmm, Liza, what do you think? -->
**Liza:** {pause 16}彼らは､
レンスターの救援に向かうと思われます
<!-- lit: They, / it is thought, are heading to the relief of Leinster. -->
‖‖

お父上はレンスター攻略に
かか⅛りきりのご様子､
<!-- lit: Your father appears to be completely tied up with / the capture of Leinster; -->
‖

アルスターの背後に
敵をいれるのは危険です
<!-- lit: Letting the enemy into / the rear of Ulster is dangerous. -->
‖

ここは､われらが全軍をもって､
このメルゲンで迎え討つべきでしょう
<!-- lit: Here, with our entire army, / we ought to intercept and fight them here at Mergen. -->
‖

**Ishtore:** そうだな･･･私は父上を
おたすけせねばならない､ライザ､
兵を指揮して守りを固めてくれるか\
<!-- lit: That's right... I must / assist Father. Liza, / will you command the troops and strengthen the defenses? -->
**Liza:** {pause 16}はい､おまかせ下さい！
<!-- lit: Yes, please leave it to me! -->
‖‖

**Ishtore:** おまえを危険な目にはあわせたくないが
他には信頼できる者がいない
すまないな､ライザ\
<!-- lit: I do not want to put you in danger's way, / but there is no one else I can trust. / I'm sorry, Liza. -->
**Liza:** {pause 16}これは･･･恐れ入ります
でも､私のことなど気にしてはなりません
<!-- lit: That is... I am humbled. / However, you must not worry about the likes of me. -->
‖‖

イシュトー様こそ､どうかお気をつけて
それでは･･･
{pause 24}ライザ隊､出撃します！{wait_press}
<!-- lit: Lord Ishtore above all, please take care. / Well then... / Liza's corps, sallying forth! -->

## Ares Threatens Bramsel
<!-- trigger: Dahna phase; if Mergen has spawned; once -->

#### `AresThreatensBramsel`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueBramsel
@right Lene
**Bramsel:** {font_0}ほっほっほー､{child_name Lene}よ､
なかなかよい踊りだった
ほうびをやるからこっちへこい\
<!-- lit: Ho-ho-ho, [Lene], / that was quite a good dance. / I'll give you a reward, so come over here. -->
**Lene:** {pause 16}しつれいね
用があるならあんたから来なさいよ！
{wait_press}
<!-- lit: How rude! / If you have business, you come over here yourself! -->
**Bramsel:** {scroll_all}
ほほっ､気の強いところもまた可愛い
だが､口のきき方もおぼえねばならんぞ
{pause 8}おい､あの小娘をひっぱってこい！\
<!-- lit: Hoho, your strong-willed side is also cute. / However, you must also learn how to speak properly. / Hey, drag that little wench over here! -->
**Lene:** {pause 16}な､なにをするのさ！
はなしてよ！　バカ！！
‖‖
<!-- lit: Wh-what are you doing! / Let go of me! Idiot!! -->

{close_box}{unload_portrait}{play_sfx2b $E0}{pause 20}{play_song $41}{pause 15}\
@right Ares
やめろ！　きさまら！！
彼女から手を離せ
‖
<!-- lit: Stop it! You bastards!! / Take your hands off her. -->

**Bramsel:** なんだ？　きさまは！？
たかが傭兵ふぜいで
わしにたてつくと言うのか！\
<!-- lit: What? Who the hell are you!? / Being a mere mercenary, / you say you'll defy me?! -->
**Ares:** {pause 16}{child_name Lene}に手出しをする者は､
この俺が許さない！
{wait_press}
<!-- lit: Anyone who lays a hand on [Lene], / I myself will not forgive! -->
**Bramsel:** {scroll_all}
な､なんだと､くっ､くそぉ･･･
おい､だれか､こいつを始末しろ！
<!-- lit: Wh-what did you say, ghh, damn it... / Hey, somebody, dispose of this guy! -->
**Ares:** {pause 16}おまえたちには
この剣が見えないのか
魔剣ミストルティンは人の血をほしがる‖‖

むざむざとえじきになりたいか
‖
<!-- lit: To you people, / can you not see this sword? / The Demon Sword Mystletainn craves human blood. ‖ Do you want to become its prey for nothing? -->

**Bramsel:** ま､魔剣ミストルティンだと！？
･･･き､きさま･･･まさか･･･
<!-- lit: Th-the Demon Sword Mystletainn, you say!? / ...Y-you... don't tell me... -->
**Ares:** {pause 16}そうだ
黒騎士アレスとは､俺のことだ
{wait_press}
<!-- lit: That's right. / "Ares the Black Knight" refers to me. -->
**Bramsel:** {scroll_all}
わ､わかった･･･すまん
ちょっとした冗談じゃ､もう二度と
この娘には手をださんから許してくれ\
<!-- lit: I-I get it... sorry. / It was just a little joke; never again / will I lay a hand on this girl, so forgive me. -->
**Ares:** {pause 16}わかればいい
{child_name Lene}､大丈夫か？
‖‖
<!-- lit: As long as you understand, that's fine. / [Lene], are you alright? -->

{left}{close_box}{unload_portrait}
@left Lene
<!-- direction: Lene appears on left. -->
うん･･･アレス､ありがとう･･･
{pause 32}{scroll}
<!-- lit: Yeah... Ares, thank you... -->

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right DialogueBramsel
くっ､くそっ､バカにしおって､
いまにみておれよ･･･
{wait_press}
<!-- lit: Ghh, damn it, making a fool of me... / Just you wait and see... -->

## Mergen Seized
<!-- trigger: Seize: Mergen -->
<!-- setting: INT. MELGEN — GATE -->

#### `MergenSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}ようやくメルゲンまで来たな
セリス､レンスターはもうすぐだ
<!-- lit: At last we've come as far as Mergen. Seliph, Leinster is almost there. -->
**Seliph:** {pause 16}レヴィン､
こんな戦いが､いつまで続くのだろう
‖‖

あの女将軍も､イシュトー王子も
別に悪い人間ではないだろうに･･･
<!-- lit: Lewyn, until when will such a war go on? That woman general, and Prince Ishtore too, they are probably not particularly bad people, though... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** だが､彼らは
民を苦しめるブルーム王を助けていた
‖

われらにとって
敵であることはまちがいない
‖

セリス､我々は
憎しみだけで戦っているのではないのだ
これは戦争なん⅛だぞ‖
<!-- lit: But they were helping King Bloom, who torments the people. For us, it is certain that they are enemies. Seliph, we are not fighting out of hatred alone. This is war. -->

**Seliph:** {pause 16}そうだけど･･･
<!-- lit: That is so, but... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** ははは､まあいいさ
それがおまえのよいところだ
だが､いつまでも気にするな‖

今のわれらにはレンスター救出という
大きな目的があるのだからな
<!-- lit: Ha ha ha, well, it's all right. That is your good trait. But don't keep worrying forever. For us at present there is the big goal called rescuing Leinster, after all. -->
**Seliph:** {pause 16}そうだったね､わかったよ､レヴィン
レンスターに行こう
すべては､それからだ{wait_press}
<!-- lit: That's right, I understand, Lewyn. Let's go to Leinster. Everything is after that. -->

## Ulster Reinforcements
<!-- act: Dahna -->
<!-- trigger: Any turn, Dahna phase, after Mergen is seized; once -->

#### `UlsterSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueBramsel
@right DialogueJavarro
**Bramsel:** {font_0}なんだと､メルゲンが落ちただと？
しまった､でおくれてしまったか！
だが､ヤツらもまだ立ち直ってはいまい‖

よし､今がチャンスだ
ジャバ⅛ロー隊出撃せよ！
‖

背後からすきをつき､
ヤツらを一人残らず､殺すのだ！
<!-- lit: What, Mergen has fallen, you say? / Damn, did we fall behind! / Still, those guys probably haven't recovered yet.‖Good, now is the chance. / Javarro's squad, sortie!‖Strike an opening from behind, / and kill every last one of them! -->
**Javarro:** {pause 16}承知した！
<!-- lit: Understood! -->
{wait_press}

#### `UlsterSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lene
@right Ares
**Lene:** {font_0}どうしても行くの？
あたしがこれほど頼んでも･･･
<!-- lit: Are you going no matter what? / Even though I'm begging you this much... -->
**Ares:** {pause 16}ジャバ⅛ローには借りがある
ヤツは､おれをひろって､
育ててくれた･･･‖‖
<!-- lit: I owe Javarro a debt. / That guy picked me up and / raised me... -->

**Lene:** あの人は､あなたを利用しているだけよ
あたしは･･･アイツ､きらいよ
<!-- lit: That man is just using you. / I... I hate that guy. -->
**Ares:** {pause 16}･･･{child_name Lene}･･･だけどな･･･
<!-- lit: ...[Lene]... still, you know... -->
‖‖

**Lene:** もう､いいわよ･･･
そんなに､アイツがいいのなら
好きにしたらいいわ‖

あたし､もう知らないから！
<!-- lit: Enough already... / If you like that guy so much, / do whatever you want!‖I don't care anymore! -->
‖

{close_box}{unload_portrait}
**Ares:** {pause 16}{child_name Lene}･･･
<!-- lit: [Lene]... -->
{wait_press}

#### `UlsterSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueBramsel
{font_0}くくく･･･アレスめ､行ったか･･･
バカなやつめ･･･
<!-- lit: Hehehe... That Ares, he went, did he... / What a fool... -->
{wait_press}

#### `UlsterSpawn4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bloom
@right Banba
**Bloom:** {font_0}ヴァンパ､フェトラ､エリウ！
出撃せよ
‖

おまえたちの恐ろしさを
ヤツらにたっぷりと見せてやれ！
<!-- lit: Banba, Fotla, Eriu! / Sortie!‖Your dreadfulness— / show it to those guys in full measure! -->
**Banba:** {pause 16}はっ､おまかせください､ブルーム様！
<!-- lit: Yes, please leave it to us, Lord Bloom! -->
‖‖

{close_box}{unload_portrait}
@right Fotla
ご期待にこたえてごらんにいれます
<!-- lit: I shall live up to your expectations before your eyes. -->
‖

{close_box}{unload_portrait}
@right Eriu
反乱軍を撃滅せず⅛して､
おめおめ生きのびるつもりは
ございません！‖
<!-- lit: Without annihilating the rebel army, / I have no intention of / shamelessly surviving! -->

**Bloom:** うむっ､頼ん⅛だぞ
{child_name Tine}､{right}{close_box}{unload_portrait}
<!-- lit: Mm, I'm counting on you. / [Tine/Linda], you'll go too, won't you? -->
@right Tine
**Bloom:** お前も行ってくれるな
**Tine:** {pause 16}･･･おじさまが望まれるなら･･･
<!-- lit: ...If Uncle wishes it... -->
‖‖

**Bloom:** うむ､母親に先立たれ､
孤児になったおまえを
わしがひろって育ててやったのだ‖

その恩を忘れた訳ではあるまいな
<!-- lit: Mm, left behind by your mother's death, / orphaned—you / I picked up and raised.‖You surely haven't forgotten that debt of gratitude, have you? -->
**Tine:** {pause 16}はい･･･
<!-- lit: Yes... -->
‖‖

**Bloom:** よし､では行け､ヤツらは
わが息子のイシュトーまで殺した
恋人のライザもろともな‖

そのうらみ､おまえが晴らすのだ
<!-- lit: Good, then go. Those guys / even killed my son Ishtore— / together with his lover Liza, no less.‖That grudge—you are the one to avenge it. -->
{wait_press}

## Ulster's Army: Bloom, Banba and Tine

### Bloom Charges
<!-- trigger: Any turn, Ulster phase, when Bloom's group acts; after Ulster has spawned; once -->

#### `BloomCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Bloom
{font_0}よし､きさまらも行け
敵を一人残らず片付けるのだ！
{wait_press}
<!-- lit: Alright, you lot go too! / Wipe out the enemy without leaving a single one! -->

### Banba
<!-- trigger: Any turn, Ulster phase, when Banba's group acts; once -->

#### `BanbaDialogue`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Banba
{font_0}フェトラ､エリウ､わかっているね
三人で協力するのを忘れるんじゃないよ
‖

セリスの首をあげるのは
あたしたちなんだ！
{child_name Tine}の部隊になんか､負けるものか{wait_press}
<!-- lit: Fotla, Eriu, you understand, right? / Don't forget to cooperate as the three of us! ‖ The ones who will take Seliph's head / are us! / Like we'd ever lose to [Tine]'s squad! -->

### Tine (or Linda) Speaks
<!-- trigger: Any turn, Ulster phase, when her group acts; once -->

#### `TineLinda_Dialogue`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Tine
街の人達は彼らを解放軍とよぶ･･･
でも､イシュトー兄様は
殺されてしまった‖‖

わたしには､わからない･･･
どうすればいいの･･･
教えて､おかあさま･･･{wait_press}
<!-- lit: The townspeople call them the Liberation Army... / But Brother Ishtore / was killed.‖I don't know... / What should I do... / Tell me, Mother... -->

## Arthur and Tine
<!-- trigger: Talk: Arthur ↔ Tine; once -->
<!-- setting: EXT. — MAP, ARTHUR AND TINE -->
<!-- direction: Afterwards Tine (or Linda) joins the player and Tine/Linda is set as Seliph's talk target. -->

#### `ArthurAmid_TineLindaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arthur
@right Tine
<!-- speaker: Arthur (or Amid) -->
**Arthur:** {font_0}まってくれ･･･
きみのそのペンダントは･･･
<!-- lit: Wait... that pendant of yours... -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ？　これはかあさまの形見だけど･･･
<!-- lit: Eh? This is Mother's keepsake, but... -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** そうか！　きみは{child_name Tine}だね！
ああ､やっと会えた
<!-- lit: I see! You are {child_name Tine}, aren't you! Ah, I have finally met you. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ　あなたは？
<!-- lit: Eh? Who are you? -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** ほら､これを見て
きみと同じペンダント
幼いときから身につけていたものだ\
<!-- lit: Look, see this. A pendant the same as yours. It is something I've worn since childhood. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}あっ､ホント･･･でも､どうしてなの？
<!-- lit: Oh, really... but why is it? -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** おれの母は解放軍の戦士だった
戦いのあと､
おれを連れてシレジアに逃れたが‖

生まれたばか⅛りの妹とともに
何者かに連れ去られ､
おれにはこのペンダントだけが残った‖

最近になって､
連れ去ったのはアルスターの
ブルーム王だと知らされ､‖

母もすでに亡くなったときいた
でも､妹は･･･
{child_name Tine}は生きているはずだから‖

俺はお前に会いたくて､
･･･ここまできたんだ
<!-- lit: My mother was a warrior of the Liberation Army. After the war she fled to Silesse with me, but together with my newborn sister she was carried off by someone, and only this pendant remained with me. Recently I was told that the one who carried them off was King Bloom of Ulster, and I heard that Mother had already died. But my sister... {child_name Tine} must be alive. I wanted to meet you, so I came all the way here. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}そんな･･･かあさまは
ブルームおじさまにムリヤリに･･･
知らなかった･･･‖‖

でも､それでわか⅛りました
かあさまの記憶は､あまりないけど､
いつも悲しげだったのはおぼえてる‖

あなたがにいさま･･･ああ･･･
<!-- lit: Such a thing... Mother was taken by Uncle Bloom by force... I didn't know. But now I understand. I don't remember much of Mother, but I do remember that she was always sad-looking. You are my brother... ah... -->
‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** {child_name Tine}､とにかく戦いはやめて､
俺達のところに来てほしい
話したいことはいっぱいあるんだ\
<!-- lit: {child_name Tine}, anyway, stop the fighting. I want you to come over to us. There are many things I want to say. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}はい､わたしも戦いたくはないもの
にいさまの言われるとおりにします
<!-- lit: Yes, I don't want to fight either. I will do as Brother says. -->
{wait_press}

## Ares' Recruitment
<!-- trigger: Player phase; if Ulster has spawned; once -->

#### `AresRecruitment1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueBramsel
@right Lene
**Bramsel:** 小娘､先日は
よくもわしに恥をかかせてくれたな
たっぷりと礼をしてやるぞ\
<!-- lit: Little girl, the other day / you sure had the nerve to shame me / I'll pay you back plenty -->
**Lene:** {pause 16}なによ､
あたしをどうするつもりよ
‖‖
<!-- lit: What do you want, / what do you intend to do to me? -->

アレスがいなくなったら
急に強気になって､
あいかわらず卑劣な男ね‖
<!-- lit: Once Ares is gone / suddenly acting tough, / as despicable a man as ever, aren't you -->

でも､あんたの好きになんか､
させないわよ！
‖
<!-- lit: But, I won't let you have your way! -->

**Bramsel:** くっ､こいつめ！　まあいい
あとでたっぷりと思い知らせてやる
牢にでもぶちこんでおけ！\
<!-- lit: Tch, this brat! Fine then / I'll make you learn plenty later / Throw her in a cell or something! -->
**Lene:** {pause 16}ああ･･････アレス･･･
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}\
<!-- lit: Ah...... Ares... -->

#### `AresRecruitment2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueJavarro
@right Ares
**Javarro:** {font_0}アレスよ､おまえほどの男が
あんな女にうつつを抜かすとは､
いったいどうしたことだ‖
<!-- lit: Ares, for a man of your caliber / to lose his head over a woman like that— / what on earth has gotten into you? -->

しか⅛し･･･まあいい
もうすんだことだ､忘れてやろう
<!-- lit: However... well, fine / It's already over and done with; I'll forget it for you -->
**Ares:** {pause 16}すんだこと？
ジャバ⅛ロー､それはどういう意味だ？
‖‖
<!-- lit: Over and done with? / Javarro, what do you mean by that? -->

**Javarro:** フフフ･･･あの女はいまごろ､
ブラムセルにな･･･
<!-- lit: Hehehe... that woman by now, / by Bramsel... -->
**Ares:** {pause 16}ま､まさか･･･ジャバ⅛ロー！
あんたはそれを知ってて
だまっていたのか！‖‖
<!-- lit: N-no way... Javarro! / You knew about that and / kept quiet?! -->

**Javarro:** 女は遊ぶだけにしておけ
おまえにはにあわん
<!-- lit: Keep women to just playing around / [She] doesn't suit you -->
**Ares:** {pause 16}きさま！　･･･みそこなったぞ､
俺はダーナにもどる！
･････{child_name Lene}を取り戻す！‖‖
<!-- lit: You bastard! ...I misjudged you, / I'm going back to Dahna! / .....I'll take [Lene] back! -->

**Javarro:** そうはいかぬ
俺の命令にそむく者は
誰であろうと容赦はしない‖
<!-- lit: I won't allow that / Anyone who defies my orders, / whoever they may be, I show no mercy -->

アレス､たとえお前であろうとな
<!-- lit: Ares, even if it's you -->
**Ares:** {pause 16}くっ･･･あんたには世話になった
しか⅛し､それもこれまでだ
‖‖
<!-- lit: Tch... I was indebted to you / However, that ends here -->

俺は行く､邪魔する者は
このミストルティンが相手になる！
‖
<!-- lit: I'm going; anyone who gets in my way, / this Mystletainn will be their opponent! -->

**Javarro:** フッ､小僧！　つけあがるなよ！！
{wait_press}
<!-- lit: Humph, brat! Don't get cocky!! -->

## Dahna Seized
<!-- trigger: Seize: Dahna; extra Ares scene if Ares is alive -->
<!-- setting: EXT. DAHNA — ALLEY -->

#### `DahnaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}これがダーナの街･･･
<!-- lit: So this is the town of Dahna... -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}かつて､聖戦の時､
この地には自由解放軍の砦があった
‖‖

帝国の圧倒的な戦力の前に､
解放軍は敗退をかさね､
‖

最後にわずかばか⅛りの
兵士達が砦に立てこもった
‖

彼らは傷つき､
すでに最後の戦いを決意していた
だが､そのとき､奇跡がおこる‖
<!-- lit: Once, in the time of the Holy War, there was a fort of the Free Liberation Army in this land. Before the Empire's overwhelming force the Liberation Army piled up defeats, and at last only a handful of soldiers shut themselves up in the fort. They were wounded and had already resolved on a final battle. But then a miracle happens. -->

<!-- speaker: Lewyn -->
神が天よりまいおりて､
十二人の若者に不思議な武器と
力を授けたのだ‖

彼らはやがて十二聖戦士とよばれ､
解放軍を率いて戦うことになる
<!-- lit: God descended from heaven and bestowed mysterious weapons and power on twelve young people. In time they were called the Twelve Crusaders, and came to lead the Liberation Army in battle. -->
‖

**Seliph:** 伝説の･･･ダーナ砦の奇跡だね
<!-- lit: The legendary... miracle of Dahna Fort, isn't it. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､
そしていま､また奇跡はおこった
‖‖

ロプトウスの復活をまえにして､
聖戦士はふたたび､
よみがえりつつある･･･‖
<!-- lit: That's so, and now a miracle has happened again. In the face of Loptous's revival, the crusaders are reviving again. -->

**Seliph:** え･･･？
<!-- lit: Eh...? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふふふ･･･まあいいさ､
今にわかる･･･
<!-- lit: Heh heh... well, never mind. You will know before long... -->
{wait_press}

#### `DahnaSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Ares
{font_0}リーンは無事だろうか
はやくダーナの街へ行かなくては･･･
<!-- lit: I wonder if Lene is safe. I must go to the town of Dahna quickly... -->
{wait_press}

## Leinster Seized
<!-- act: Leinster and Ulster -->
<!-- trigger: Seize: Leinster -->
<!-- setting: EXT. LEONSTER -->

#### `LeinsterSeized`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Seliph
{font_0}よし､レンスター城は取り戻した
あとはアルスターだけだ
‖

みんな､もう少しの辛抱だ
がんばってくれ！
<!-- lit: Good, Leinster Castle is retaken. The rest is only Ulster. Everyone, a little more patience. Do your best! -->
{wait_press}

## Kutuzov Finds Fenrir
<!-- trigger: Turn 12, Aed phase; if Kutuzov is alive; once -->

#### `KutuzovFenrirFound`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sandima
@right DialogueKutuzov
<!-- direction: Sandima (reused portrait for Kutuzov's Loptr subordinate) on the left, Kutuzov on the right. -->
**Sandima:** {font_0}クトゥーゾフ様､
フェンリルの魔道書がみつか⅛りました
<!-- lit: Lord Kutuzov, / the tome of Fenrir has been found. -->
**Kutuzov:** {pause 16}なに？　やっとみつけたか！
ふふふ･･･これで奴等もおしまいじゃ
<!-- lit: What? At last you found it! / Hehehe... With this, those wretches are finished too. -->
‖‖

フェンリルの恐ろしさ､
とくと思い知るがよいわ
<!-- lit: The terror of Fenrir, / you would do well to learn it thoroughly! -->
{wait_press}

## Ulster Seized: The Chapter's End
<!-- trigger: Seize: Ulster -->
<!-- setting: INT. ULSTER CASTLE — HALLWAY -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､みごとだった
アルスターはついに解放されたな
<!-- lit: Seliph, that was splendid. Ulster has at last been liberated. -->
**Seliph:** {pause 16}でも､ブルーム王は
コノートに逃れたようです
<!-- lit: But King Bloom seems to have fled to Connacht. -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** やむをえんさ
まだ戦いは終わったわけではない
‖

われらはやっと､トラキア半島への
足がか⅛りを得たにすぎない
<!-- lit: It can't be helped. The war is not yet over. We have only at last gained a foothold on the Thracian peninsula. -->
**Seliph:** {pause 16}だけど､人々は熱狂して迎えてくれる
みんな､あんなにうれしそうに･･･
<!-- lit: But the people welcome us in a frenzy. Everyone, so gladly... -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** それだけ帝国の支配が
ひどかったということだ
‖

人々はおまえに期待している
大変なのはこれからだな
<!-- lit: That much shows how severe the Empire's rule was. The people have hopes in you. The hard part is from now on. -->
**Seliph:** {pause 16}ええ･･･
でも私にはすばらしい仲間がいてくれる
‖‖

たとえ､どんなに辛くても､
彼らとなら､のりこえて行けます
<!-- lit: Yes... But I have wonderful comrades with me. Even if it's however hard, if it's with them I can get over it. -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** そうだな･･･おまえたちなら･･･
<!-- lit: That's so... if it's you... -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->
<!-- setting: INT. — FIELD CONVERSATIONS -->

### Talk Shannan-Patty
<!-- trigger: Talk: Shannan ↔ Patty -->
<!-- setting: EXT. — MAP, SHANNAN AND PATTY -->

#### `Shannan_PattyDaisyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Shannan
<!-- speaker: Patty (or Daisy) -->
**Patty:** {font_0}きゃー､やめて！
お嫁にいけなくなっちゃう！
<!-- lit: Eek, stop! I'll end up unable to marry! -->
**Shannan:** {pause 16}バカをいうな､私はなにもしない
その剣をかえしてほしいだけだ
<!-- lit: Don't talk nonsense, I'll do nothing. I only want that sword returned. -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** 返すって･･･これ､あなたのなの？
<!-- lit: Return, you say... is this yours? -->
**Shannan:** {pause 16}そうだ､
代々わが家に伝わる神剣バルムンクだ
‖‖

私以外のものには使えぬ
おまえが持っていても意味はない
<!-- lit: That's so. It is the holy sword Balmung, handed down in my house generation after generation. No one but me can use it. Even if you hold it, there is no point. -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でもさ､その神剣なんとかが､
なんでイードにあるの
<!-- lit: But hey, why is that holy-sword-whatever at Aed? -->
**Shannan:** {pause 16}グランベルのイザーク遠征の時に
わが父が倒れ､
剣はいずこかに持ち去られた‖‖

イードにあるときいたのは最近のことだ
だから取り返しに来た
<!-- lit: At Grannvale's Isaach expedition my father fell, and the sword was carried off somewhere. That it is at Aed I heard only recently. So I came to take it back. -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あんたってもしか⅛して､
イザークのシャナン王子とか？
<!-- lit: By any chance, are you Prince Shannan of Isaach or something? -->
**Shannan:** {pause 16}そうだ･･･
<!-- lit: That's so... -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** ええーっ､ほんとにぃ？
うわぁ､ラッキー！
<!-- lit: Whaat, really? Wow, lucky! -->
**Shannan:** {pause 16}･･････
<!-- lit: ...... -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あたしさ､シャナン様にあこがれてたの
一度でいいからお会いしたいなぁ･･･
なんてさ\
<!-- lit: You know, I admired Lord Shannan. I want to meet him, just once is enough... or so I thought. -->
**Shannan:** {pause 16}･･････
<!-- lit: ...... -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でも､ホントにあえるなんて､
なんてステキなのか⅛しら
<!-- lit: But to really be able to meet him, how wonderful it is, I wonder. -->
**Shannan:** {pause 16}･･･もうそれはわかった
だから私の剣を
<!-- lit: ...Enough, I understand that. So, my sword... -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あ､ごめんなさい､これね､はい
<!-- lit: Oh, sorry, this one, right. Here. -->
**Shannan:** {pause 16}バルムンク･･･やっと私の手に･･･
これが･･･神剣の･･･
ああ､なんという力だ･･･‖‖
<!-- lit: Balmung... at last in my hand. This is... the holy sword's... ah, what power. -->

<!-- speaker: Patty (or Daisy) -->
**Patty:** ああ､うっとり･･･
<!-- lit: Ah, entranced... -->
{wait_press}

### Talk Seliph-Shannan
<!-- trigger: Talk: Seliph → Shannan -->
<!-- setting: EXT. — MAP, SELIPH AND SHANNAN -->

#### `SeliphShannanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Shannan
**Seliph:** {font_0}シャナン！
よかった､無事だったんだね
<!-- lit: Shannan! Thank goodness, you were safe! -->
**Shannan:** {pause 16}{font_0}ああ､心配をかけた
‖‖

私がいない間に
イザークを取り戻してくれたそうだな
礼を言うぞ､セリス‖
<!-- lit: Yes, I caused you worry. I hear that while I was away you retook Isaach for me. I thank you, Seliph. -->

**Seliph:** {font_0}いや､それもみんなシャナンの力だよ
シャナンがいてくれたから
みんながんばれたんだ\
<!-- lit: No, that too was all Shannan's power. Because you were there, everyone could do their best. -->
**Shannan:** {pause 16}{font_0}セリスはたくましくなったな
そうか･･･､これでやっと･･･
<!-- lit: You have become sturdy. I see... with this, at last... -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}シャナン･･･？
<!-- lit: Shannan...? -->
**Shannan:** {pause 16}{font_0}うん？
･･･いや､何でもない
気にするな{wait_press}
<!-- lit: Hm? ...No, it's nothing. Don't mind. -->
**Seliph:** {scroll_all}
{font_0}シャナン､ボクは帝国と戦う！
いいよね？
<!-- lit: Shannan, I will fight the Empire! That's all right, isn't it? -->
**Shannan:** {pause 16}{font_0}ふふっ､むろんだ､セリス
私もこの日を待っていた
<!-- lit: Heh, of course, Seliph. I too was waiting for this day. -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}シャナン､ありがとう！
<!-- lit: Shannan, thank you! -->
{wait_press}

### Talk Oifey-Diarmuid
<!-- trigger: Talk: Oifey ↔ Diarmuid -->
<!-- setting: EXT. — MAP, OIFEY AND DIARMUID -->

#### `Oifey_DiarmuidTristanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Oifey
@right Diarmuid
**Oifey:** {child_name Diarmuid}{font_0}､おまえの妹は
レンスターにいるときいたが？
<!-- lit: Diarmuid, I heard your sister is in Leinster? -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､幼いときに別れたのですが
最近になってレンスターの騎士､
フィン殿のもとにいると知りました{wait_press}
<!-- lit: Yes, we parted in childhood, but recently I learned that she is with Finn, a knight of Leinster. -->
**Oifey:** {scroll_all}
{font_0}そうか､フィン殿がな･･･
それなら会いたいだろう
<!-- lit: I see, Finn, is it... Then you must want to meet her. -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､一日も早く！
<!-- lit: Yes, as soon as possible, even by a day! -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}うむ､ならばおまえもがんばることだ
少し剣の手ほどきをしてやろう
<!-- lit: Hm, in that case you too should do your best. I will give you a little sword instruction. -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい！　お願いします！！
<!-- lit: Yes! Please!! -->
{wait_press}

### Talk Larcei-Shannan
<!-- trigger: Talk: Larcei ↔ Shannan -->
<!-- setting: EXT. — MAP, LARCEI AND SHANNAN -->

#### `LarceiCreidne_ShannanTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Larcei
@right Shannan
<!-- speaker: Larcei (or Creidne) -->
**Larcei:** {font_0}シャナン王子！！
よかった･･･ご無事だったのですね！
<!-- lit: Prince Shannan!! Thank goodness... you were safe! -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}か､
いろいろと大変だったようだな
留守をしてすまなかった{wait_press}
<!-- lit: Oh, Larcei. It seems it was hard in various ways. I am sorry I was away. -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}いえ､シャナン様さえご無事なら
私は･･･
<!-- lit: No, as long as Lord Shannan is safe, I... -->
**Shannan:** {pause 16}少しは剣の腕をあげたか？
<!-- lit: Have you improved your swordsmanship a little? -->
{wait_press}
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}まだ王子の足下にもおよびません
<!-- lit: I still do not reach even your feet, Prince. -->
**Shannan:** {pause 16}{font_0}ならば少し手ほどきをしてやろう
おまえは力がたりないようだ
もっと気合いをいれてふりおろせ{wait_press}
<!-- lit: In that case I will give you a little instruction. You seem to lack strength. Put more spirit in and swing down. -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}あ､はい！　こうですか･･･
<!-- lit: Ah, yes! Like this...? -->
{wait_press}

### Talk Patty-Seliph
<!-- trigger: Talk: Patty ↔ Seliph -->
<!-- setting: EXT. — MAP, PATTY AND SELIPH -->

#### `PattyDaisy_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Seliph
<!-- speaker: Patty (or Daisy) -->
**Patty:** {font_0}きゃー､セリス様だ！
<!-- lit: Eek, it's Lord Seliph! -->
**Seliph:** {pause 16}{font_0}えっ？　きみは･･･？
<!-- lit: Eh? Who are you...? -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{child_name Patty}{font_0}よ､シャナン様の恋人でーす
<!-- lit: It's Patty. I'm Lord Shannan's lover. -->
**Seliph:** {pause 16}{font_0}シャナンの･･･うそだろ
<!-- lit: Shannan's... that can't be true. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あはっ､ばれた？
あたしね､盗賊だったけど
足をあらうことにしたの‖

だから解放軍に協力してあげる
<!-- lit: Ha, found out? You know, I was a thief, but I decided to wash my feet. So I'll cooperate with the Liberation Army for you. -->
**Seliph:** {pause 16}{font_0}ええっ､きみがかい？
でもここは軍隊だから､あぶな⅛いよ
<!-- lit: What, you? But this is an army, so it's dangerous. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あら､そんな事をいっていいの？
あなた達はお金な⅛いんでしょ
それじゃ戦えないわ‖

あたしがいればさ､
いくらでも稼いであげるのに
<!-- lit: Oh my, is it all right to say such a thing? You lot have no money, right? Then you can't fight. If I'm here, I'd earn as much as you like for you. -->
**Seliph:** {pause 16}{font_0}でも､盗むのはよくないよ
<!-- lit: But stealing is not good. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}セリス様は何もしらないのね
帝国兵のもってるゴールドは
人々からむりやり奪ったものなのよ‖

それを取り戻そうとすることが
なぜいけないの！
‖

あたしはただ､
みんなに返してあげたいだけなのに･･･
<!-- lit: Lord Seliph doesn't know anything. The gold the Imperial soldiers hold was taken from the people by force. Why is it wrong to try to get it back? I only want to give it back to everyone, though... -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･すまない､{child_name Patty}{wait_press}
<!-- lit: So that was how it was... I'm sorry, Patty. -->
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}ううん･･･シクシク･･･
<!-- lit: No... sob, sob... -->
**Seliph:** {pause 16}{child_name Patty}{font_0}､私たちに力をか⅛してほしい
<!-- lit: Patty, I want you to lend us your strength. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}え､いいの？　･･･ホントに！？
<!-- lit: Eh, is it all right? ...Really?! -->
**Seliph:** {pause 16}{font_0}ああ､もちろん
<!-- lit: Yes, of course. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}セリス様！　あたし､がんばりますね
‖

あっ､そうだ！
お近づきのしるしに
この剣を差し上げます\
<!-- lit: Lord Seliph! I'll do my best. Oh, that's it! As a token of our acquaintance, I'll give you this sword. -->
**Seliph:** {pause 16}{font_0}これは･･･すごい剣だね
<!-- lit: This is... an amazing sword. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
勇者の剣って言うの
セリス様に､あ･⅛げ･⅛る⅛♥
<!-- lit: It's called the Brave Sword. To Lord Seliph, I give it. -->
{wait_press}

### Talk Ares-Seliph
<!-- trigger: Talk: Ares → Seliph -->
<!-- setting: EXT. — MAP, ARES AND SELIPH -->

#### `AresSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ares
@right Seliph
**Ares:** {font_0}おまえがセリスか･･･
<!-- lit: So you are Seliph... -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: And you...? -->
{wait_press}
**Ares:** {scroll_all}
黒騎士アレス･･･だがおまえには
エルトシャンの子と言った方が
わかるだろう\
<!-- lit: The Black Knight Ares... but to you it would be easier to understand if I said Eldigan's child. -->
**Seliph:** {pause 16}{font_0}え！？
･･･まさか､ノディオン王
エルトシャンの･･･！？{wait_press}
<!-- lit: Eh!? ...Can it be, King Eldigan of Nordion's...!? -->
**Ares:** {scroll_all}
{font_0}そうだ！
おまえの父に殺されたエルトシャンが､
わが父だ！‖

俺の母上は
シグルドをうらみ続けて死んだ･･･
おまえにはその悔しさがわかるか！\
<!-- lit: That's so! Eldigan, who was killed by your father, is my father! My mother kept resenting Sigurd until she died... Can you understand that bitterness?! -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･
でもアレス､きみの父上と
わが父シグルドは親友だったんだ‖‖

不幸な結末にはなったけど
たがいにうらんでなどないはずだ
<!-- lit: So that was how it was... But Ares, your father and my father Sigurd were close friends. It ended unhappily, but they should not resent each other. -->
‖

**Ares:** {font_0}ばかな･･･
シグルドはわが父のかたき
俺はそう信じて生きてきた！\
<!-- lit: Nonsense... Sigurd is my father's enemy (no copula). I have lived believing so! -->
**Seliph:** {pause 16}{font_0}アレス､少しだけ時間をくれ､
しばらくこの軍にとどまってほしい
そうすれば､ごかいもとけると思う‖‖

私は父上と同じように
エルトシャン王を尊敬しているんだ
アレス､頼む､わかってほしい‖
<!-- lit: Ares, give me a little time. I want you to stay in this army for a while. If so, I think the misunderstanding will clear. I respect King Eldigan just as my father did. Ares, I beg you, I want you to understand. -->

**Ares:** {font_0}セリス･･･わかった･･･
しばらく様子をみよう
‖

だが､もしおまえの言うことが
うそだとわかったら､そのときは覚悟しろ､
シグルドの代わりにおまえの命をもらう‖

いいな､セリス！
<!-- lit: Seliph... understood. I'll watch things for a while. But if I find that what you say is a lie, then be prepared: I will take your life in place of Sigurd's. All right, Seliph! -->
**Seliph:** {pause 16}{font_0}そのときはきみの好きにするといい
‖‖

アレス･･･きみとめぐり会えたことは､
父上たちが一番喜んでいると思う
私にはそんな気がしてならないんだ･･･{wait_press}
<!-- lit: In that case, do as you like with me. Ares... I think that our fathers are the most glad that I have met you. I can't help having that feeling. -->

### Talk Leif-Seliph
<!-- trigger: Talk: Leif → Seliph -->
<!-- setting: EXT. — MAP, LEIF AND SELIPH -->

#### `LeifSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Leif
@right Seliph
**Leif:** {font_0}セリス様､お目にかかれて光栄です
私は､レンスター王キュアンの子です
<!-- lit: Lord Seliph, it is an honour to meet you. I am the child of Quan, King of Leinster. -->
**Seliph:** {pause 16}リーフ王子ですね､あえて良かった
ご無事でなによりです
<!-- lit: You are Prince Leif. I'm glad to have met you. That you are safe is the best of all. -->
‖‖

**Leif:** バーハラの戦いでわが父母は､
トラキアのだまし討ちによって倒れ
‖

祖国レンスターも
ブルーム公爵の帝国軍によって
占領されてしまいました‖

私は騎士フィンに助けられ､
地方の村にかくまわれつつ
祖国解放の日が来るのを待ち続けました‖

そして､
ようやくその機会が来たのですが･･･
<!-- lit: In the Battle of Belhalla my parents fell by Thracia's treacherous attack, and my homeland Leinster was occupied by Duke Bloom's Imperial army. I was helped by the knight Finn and kept waiting, being sheltered in a provincial village, for the day of the homeland's liberation to come. And at last that chance came, but... -->
**Seliph:** {pause 16}･･･王子とともに立ち上がった
多くの人達が､ブルーム王によって
殺されたとききました‖‖

私たちが
もう少し早く来ていればと思うと､
悔やまれてなりません‖
<!-- lit: ...I heard that many people who rose up together with the prince were killed by King Bloom. When I think that if we had come a little earlier, I cannot help regretting it. -->

**Leif:** いえ､セリス様
私の力が足りなかったのです
‖

ですが私も
ノヴァの騎士とよばれたキュアンの子
‖

父上に恥じることのないよう
生きて行きたい
‖

どうか､
セリス様の解放軍に加えて下さい
‖

グランベルに光を取り戻すために､
私もおよばずなが⅛ら
お力になりたいのです\
<!-- lit: No, Lord Seliph, it was my strength that was insufficient. But I too am the child of Quan, who was called the Knight of Nova. I want to go on living so as not to shame Father. Please add me to Lord Seliph's Liberation Army. In order to regain light for Grannvale, I too, though inadequate, want to be of help to you. -->
**Seliph:** {pause 16}ありがとう､リーフ王子
‖‖

私たちの父上は
生死を分かち合った親友だったと
きいています‖

そしてあなたの母上は
私のおばにあたる方
‖

しか⅛し､お二人とも
わが父上を助ける為に命をおとされた･･･
‖

リーフ王子､本当に申し訳ありません
父上に代わっておわびします･･･
<!-- lit: Thank you, Prince Leif. I have heard that our fathers were close friends who shared life and death. And your mother is a person who is my aunt. But both of them lost their lives to help my father. Prince Leif, I am truly sorry. I apologise in place of Father. -->
‖

**Leif:** セリス様､
私は両親を誇りに思っています
そしてシグルド様を尊敬しています‖

憎いのはアルヴィス皇帝と､
あのトラバント王なのです！！
<!-- lit: Lord Seliph, I take pride in my parents. And I respect Lord Sigurd. What I hate is Emperor Arvis and that King Trabant!! -->
**Seliph:** {pause 16}そのきもちは私も同じ･･･
‖‖

リーフ王子､私は父上たちの遺志を継ぎ
この世界に光を取り戻したい
どうか私に力をか⅛して下さい‖
<!-- lit: I feel the same way. Prince Leif, I want to inherit our fathers' will and bring light back to this world. Please lend me your strength. -->

**Leif:** はい！　セリス様！！
<!-- lit: Yes! Lord Seliph!! -->
{wait_press}

### Talk Diarmuid-Nanna; Tristan-Jeanne
<!-- trigger: Talk: Diarmuid → Nanna; Tristan → Jeanne -->
<!-- setting: EXT. — MAP, DIARMUID AND NANNA -->

#### `DiarmuidNannaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Diarmuid
@right Nanna
**Diarmuid:** {font_0}きみは･･･ナンナ？
<!-- lit: You are... Nanna? -->
**Nanna:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: Yes, that's so, but who are you? -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はデルムッド､
きみの兄だよ\
<!-- lit: Thank goodness! I've finally met you! I am Diarmuid, your older brother. -->
**Nanna:** {pause 16}{font_0}えっ？　･･･まさか･･･
<!-- lit: Eh? ...Can it be... -->
{wait_press}
**Diarmuid:** {scroll_all}
俺もレヴィン様からきかされるまで
知らなかったんだ
‖

前の戦争で､
俺達子供はイザークへ逃れたけど､
‖

生まれたばか⅛りのきみは､
母上と一緒にレンスターに行ったそうだ
<!-- lit: I too did not know until Lord Lewyn told me. In the previous war we children fled to Isaach, but you, newborn, I hear went to Leinster together with Mother. -->
**Nanna:** {pause 16}{font_0}あなたが･･･おにいさま･･･
じゃ､お母さまは！？
<!-- lit: You are... my brother... Then, Mother!? -->
{wait_press}
**Diarmuid:** {scroll_all}
母上？
･･･ナンナ､それはどういうことだ？
<!-- lit: Mother? ...Nanna, what does that mean? -->
**Nanna:** {pause 16}{font_0}わたしが三才になったとき
‖‖

お母さまは､デルムッド兄様を
迎えに行くと言われて
イザークへ旅立たれました‖

でも､それきり帰ってはこられなかった
わたしはずっと待っていたのに･･･
<!-- lit: When I turned three, Mother said she would go to fetch Diarmuid and set out for Isaach. But after that she could not come back. I was waiting all along, though... -->
‖

**Diarmuid:** {font_0}でも､母上は来られていないぞ！
<!-- lit: But Mother hasn't come! -->
**Nanna:** {pause 16}{font_0}そんな･･･では､お母さまは･･･
<!-- lit: Such... then Mother... -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}イードは魔の砂漠だ
一人で行かれるなんてムチャだよ
<!-- lit: Aed is a desert of demons. For her to go alone is reckless. -->
**Nanna:** {pause 16}{font_0}ああ･･･ラケシス母さま･･･
<!-- lit: Ah... Mother Lachesis... -->
{wait_press}

#### `TristanJeanneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tristan
@right Jeanne
**Tristan:** {font_0}きみは･･･ジャンヌ？
<!-- lit: You are... Jeanne? -->
**Jeanne:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: Yes, that's so, but who are you? -->
{wait_press}
**Tristan:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はトリスタン､きみの兄だ
<!-- lit: Thank goodness! I've finally met you! I am Tristan, your older brother. -->
**Jeanne:** {pause 16}{font_0}えっ？　･･･まさか･･･うそでしょ！
<!-- lit: Eh? ...Can it be... you're kidding! -->
{wait_press}
**Tristan:** {scroll_all}
{font_0}うそじゃないさ
俺達の父はノディオン王国の騎士だった
‖

でもアグストリアの動乱で戦死して
幼かった俺達は
シグルド軍に保護されたんだ‖

その後､イザークへ逃れたけど
きみは途中でいなくなってしまった
<!-- lit: It's not a lie. Our father was a knight of the Kingdom of Nordion. But he died in battle in the Augustrian upheaval, and we, who were young, were protected by Sigurd's army. After that we fled to Isaach, but you went missing on the way. -->
**Jeanne:** {pause 16}{font_0}そうなの･･･それでわかったわ
養父は旅の商人だったし
私をイザークでひろったと言っていた{wait_press}
<!-- lit: Is that so... I understand now. My foster father was a travelling merchant, and he was saying that he picked me up in Isaach. -->
**Tristan:** {scroll_all}
{font_0}うん､たぶん迷子になった
きみを救ってくれたんだろうな
<!-- lit: Yes, probably you became a lost child, and he saved you for us, I suppose. -->
**Jeanne:** {pause 16}{font_0}でもその養父も帝国兵に殺された
フィンに助けられたのは
七才のときだったわ{wait_press}
<!-- lit: But that foster father too was killed by Imperial soldiers. It was when I was seven that I was saved by Finn. -->
**Tristan:** {scroll_all}
{font_0}そうか､苦労をさせてしまったな
ごめんよ､ジャンヌ･･･
<!-- lit: I see, I ended up making you go through hardship. Sorry, Jeanne... -->
**Jeanne:** {pause 16}{font_0}ううん､いいのよ
私はうれしい､
だって私にも兄がいたんだもの‖‖

もうどこにも行かないでね､
トリスタン兄さん･･･
<!-- lit: No, it's all right. I'm glad, because I too had an older brother. Don't go anywhere any more, Brother Tristan... -->
{wait_press}

### Talk Tine-Seliph
<!-- trigger: Talk: Tine ↔ Seliph -->
<!-- setting: EXT. — MAP, TINE AND SELIPH -->

#### `TineLinda_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tine
@right Seliph
<!-- speaker: Tine (or Linda) -->
**Tine:** {font_0}あの･･･セリス様･･･
<!-- lit: Um... Lord Seliph... -->
**Seliph:** {pause 16}{font_0}うん？　･･･きみは？
<!-- lit: Hm? ...Who are you? -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{child_name Tine}{font_0}です･･･{child_name Arthur}の妹の･･･
<!-- lit: I am Tine... Arthur's younger sister... -->
**Seliph:** {pause 16}{font_0}ああ､きみが{child_name Tine}か
話はきいている
<!-- lit: Ah, so you are Tine. I have heard the story. -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}あの･･･ごめんなさい！
<!-- lit: Um... I'm sorry! -->
**Seliph:** {pause 16}{font_0}いいよ､気にしなくても
ブルーム王はきみの伯父なんだし
敵対したのはしかたのないことさ{wait_press}
<!-- lit: It's fine, no need to mind. King Bloom is your uncle, and it was unavoidable that you opposed us. -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
許して下さるのですか？
<!-- lit: You will forgive me? -->
**Seliph:** {pause 16}{font_0}もちろんだよ
きみは悪い人じゃない
<!-- lit: Of course. You are not a bad person. -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様はきいていたとおりの方ですね
わたし､もっと早くお会いしたかった
<!-- lit: Lord Seliph, you are just as I'd heard. I wanted to meet you sooner. -->
**Seliph:** {pause 16}{font_0}ありがとう､{child_name Tine}
でも肉親と戦うのは辛いだろう
きみは無理をしないでいいからね{wait_press}
<!-- lit: Thank you, Tine. But fighting kin must be painful. You don't have to strain yourself. -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
{wait_press}

### Talk Lene-Seliph
<!-- trigger: Talk: Lene ↔ Seliph -->
<!-- setting: EXT. — MAP, LENE AND SELIPH -->

#### `LeneLaylea_SeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lene
@right Seliph
<!-- speaker: Lene (or Laylea) -->
**Lene:** {font_0}セリス様ですね､初めまして
<!-- lit: You are Lord Seliph, aren't you? Pleased to meet you. -->
**Seliph:** {pause 16}{font_0}あっ･･･き､きみは･･･
<!-- lit: Oh... y-you... -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
踊り子の{child_name Lene}です
<!-- lit: I am Lene, the dancer. -->
**Seliph:** {pause 16}{font_0}きみが･･･{child_name Lene}･･･
<!-- lit: You are... Lene... -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}あら､セリス様は
踊り子を見るのが初めてなんですか？
<!-- lit: Oh, is it the first time Lord Seliph sees a dancer? -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yes... -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}ふふっ､セリス様ったら･･･
<!-- lit: Heh, Lord Seliph, really... -->
{wait_press}

### Talk Finn-Nanna; Finn-Lana; Finn-Larcei: Finn and His Daughters
<!-- trigger: Talk: Finn → Nanna, Lana or Larcei -->
<!-- setting: EXT. — MAP, FINN AND NANNA / LANA / LARCEI -->

#### `FinnNannaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Nanna
<!-- speaker: Finn -->
**AdultFinn:** {font_0}ナンナ､大丈夫か？
<!-- lit: Nanna, are you all right? -->
**Nanna:** {pause 16}{font_0}ええ､お父さま､
私のことならご心配いりません
<!-- lit: Yes, Father. As for me, you need not worry. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえは相変わらず⅛気が強いな
ますますラケシスににてくる
<!-- lit: You are as strong-willed as ever. You resemble Lachesis more and more. -->
**Nanna:** {pause 16}{font_0}お父さまは､お母さまを
愛していらっしゃったのでしょう
どうして一人で行かせてしまったのです！{wait_press}
<!-- lit: Father, you loved Mother, did you not. Why did you let her go alone! -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ラケシスがイザークに行った事か･･･
もうそれは言うな
‖

子供と言えども夫婦の事には
立ち入ってほしくない
<!-- lit: That Lachesis went to Isaach, is it... Don't speak of it any more. Though you are a child, I do not want you to intrude into a couple's affairs. -->
**Nanna:** {pause 16}{font_0}でも･･･
<!-- lit: But... -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえにもいずれわかる時がくる
大人になればな･･･
<!-- lit: In time a day will come when you understand too. When you become an adult... -->
{wait_press}

#### `FinnLanaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Lana
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！･･･きみは･･･！？
<!-- lit: !... You are...!? -->
**Lana:** {pause 16}{font_0}えっ､わたしはラナですが･･･
あなたはフィン様ですね
<!-- lit: Eh, I am Lana, but... you are Lord Finn, aren't you. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}きみは･･･
<!-- lit: You... -->
**Lana:** {pause 16}{font_0}どうされたのですか？
そんなに見つめられては困ります
<!-- lit: What is the matter? I am troubled if I am stared at so much. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: No... sorry... you resembled someone too much. -->
**Lana:** {pause 16}{font_0}えっ？　わたしが･･･
<!-- lit: Eh? Me... -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}･･･恥ずか⅛しい話だが､
私が昔､愛した人に､きみはそっくりだ
<!-- lit: ...It is an embarrassing story, but you are the spitting image of someone I loved long ago. -->
**Lana:** {pause 16}{font_0}あなたの恋人だった方ですか？
<!-- lit: Was that person your lover? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ･･･
だが戦争で生き別れてしまった
ずっと捜しているのだが･･･\
<!-- lit: Yes... but we were separated in the war. I have been searching all along, but... -->
**Lana:** {pause 16}{font_0}そう･･･お可哀想に･･･
それで､おなまえは･･･？
<!-- lit: I see... how sad. And the name...? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}エーディン･･･
きみにそっくりの美しい人だった･･･
<!-- lit: Edain... She was a beautiful person just like you. -->
**Lana:** {pause 16}{font_0}エーディン！？　･･･お母さま･･･！？
<!-- lit: Edain!? ...Mother...!? -->
{wait_press}

#### `FinnLarceiTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Larcei
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！　･･･きみは･･･！？
<!-- lit: ! ...You are...!? -->
**Larcei:** {pause 16}{font_0}えっ？　私はラクチェだが･･･
<!-- lit: Eh? I am Larcei, but... -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ま､まさか･･･
<!-- lit: N-no way... -->
**Larcei:** {pause 16}{font_0}どうか⅛したのか？
そんなに見つめられては困る
<!-- lit: Is something wrong? I am troubled if I'm stared at so. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: No... sorry... you resembled someone too much. -->
**Larcei:** {pause 16}{font_0}えっ？　私が･･･？
<!-- lit: Eh? Me...? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}うむ･･･恥ずか⅛しい話だが
私が昔､愛した人に､きみはそっくりだ
<!-- lit: Hm... it is an embarrassing story, but you are the spitting image of someone I loved long ago. -->
**Larcei:** {pause 16}{font_0}あなたの恋人だったのか？
<!-- lit: Was that your lover? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ､だが戦争で生き別れてしまった
ずっと捜しているのだが･･･
<!-- lit: Yes, but we were separated in the war. I have been searching all along, but... -->
**Larcei:** {pause 16}{font_0}そうか､気の毒な事だな･･･
それで､なまえは･･･？
<!-- lit: I see, that is a pitiable matter. And the name...? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}アイラ･･･
きみにそっくりの美しい人だった･･･
<!-- lit: Ayra... She was a beautiful person just like you. -->
**Larcei:** {pause 16}{font_0}なに､アイラだと！？
･･･ま､まさか･･･
<!-- lit: What, Ayra, you say!? ...N-no way... -->
{wait_press}

### The Dahna Army Speaks
<!-- trigger: Talk: anyone → Dahna gate soldier; once -->

#### `DahnaArmyTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
{font_0}ブラムセル様の命令で
ここを通らせる訳にはいかん
早々に立ち去るがいい{wait_press}
<!-- lit: By Lord Bramsel's orders / I cannot very well let you pass through here / You would do well to leave promptly -->

### Talk Daisy-Shannan: Adjacent
<!-- trigger: Daisy next to Shannan; once -->

#### `DaisyShannanAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

{left}{open_box}
@right Shannan
<!-- speaker: Daisy -->
{left}{font_0}だぁ～れだ？
<!-- lit: Whooo is it? -->
**Shannan:** {pause 16}{font_0}うっ！
<!-- lit: Ugh! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Daisy -->
{load_portrait PortraitDaisy}{font_0}ははっ！
シャナン様ったらビックリしてる～
<!-- lit: Haha! / Lord Shannan is all startled~ -->
**Shannan:** {pause 16}{font_0}デ､デイジー！
ふー､あやうく
お前を殺すところだった･･･‖‖

冗談はよせ！
<!-- lit: D-Daisy! / Whew, I was on the verge of / killing you... ‖ Cut out the jokes! -->
‖

**Daisy:** {font_0}だって～､わたし弱くて戦えないから
ひまなんだも～ん
<!-- lit: Because~, since I'm weak and can't fight / I'm bored, you knooow~ -->
**Shannan:** {pause 16}{font_0}だったら俺が剣術を教えてやる
時間がないから本格的には無理だが
少しはマシになるはずだ{wait_press}
<!-- lit: In that case I'll teach you swordsmanship / Since there's no time, doing it in earnest is impossible, but / you should become at least a little better -->
**Daisy:** {scroll_all}
{font_0}きゃ～！　うれしぃ～！
シャナン様の個人授業なんて！
<!-- lit: Kyaa~! I'm so happy~! / Private lessons from Lord Shannan, no less! -->
**Shannan:** {pause 16}{font_0}まじめにしなければ教えないぞ
<!-- lit: If you don't do it seriously I won't teach you -->
{wait_press}
**Daisy:** {scroll_all}
{font_0}は～い♥　真剣にやりま～す♥
<!-- lit: Yeees♥ I'll do it seriously♥ -->
**Shannan:** {pause 16}･･････
よし！　じゃあまずは､かまえからだ
おいっ､きいてるのか！{wait_press}
<!-- lit: ...... / Alright! Then first, it starts from the stance / Hey, are you listening?! -->
**Daisy:** {scroll_all}
{font_0}うっとり♥
<!-- lit: Enchanted♥ -->
{wait_press}

### Talk Dalvin-Tristan: Adjacent
<!-- trigger: Within 1 tile: Dalvin and Tristan; after Mergen is seized; if both are below level 11 and armed; once -->

#### `DalvinTristanAdjacent1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dalvin
@right Tristan
**Dalvin:** {font_0}おいっトリスタン､ちょっときいてくれよ
<!-- lit: Hey Tristan, listen to me for a bit -->
**Tristan:** {pause 16}{font_0}なんだロドルバンか､何か用か？
<!-- lit: What, is it Dalvin, do you have some business? -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}なんだはないだろ､なんだは！
‖

まぁいいや､ところでさぁ
俺達って､けっこう
セリス様の足をひっぱってないか？\
<!-- lit: "What" is no way to say it, "what"! ‖ Well whatever, by the way / aren't we, pretty much / dragging Lord Seliph down? -->
**Tristan:** {pause 20}俺達？　もしか⅛して俺も入ってるのか？
冗談はよしてくれ
俺は立派に役にたってるゼ{wait_press}
<!-- lit: "We"? Could it be I'm included too? / Cut out the jokes / I'm splendidly being useful, y'know -->
**Dalvin:** {scroll_all}
{font_0}なにおぅ､
じゃあお前､今まで何やったんだ？
言ってみろよ！\
<!-- lit: What?! / Then you, what have you done up until now? / Try saying it! -->
**Tristan:** {pause 16}{font_0}えっ､それはだな･･･えーっと･･･
<!-- lit: Eh, that is, well... umm... -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}それみろ､
{pause 15}思いださなきゃいけないって事は
大した事やってねえって証拠だろ？\
<!-- lit: Look at that, / the fact that you have to try to remember / is proof you haven't done anything great, right? -->
**Tristan:** {pause 16}{font_0}わかったよ､認めるよ！
･･･で､俺にどうしろって言うんだ
<!-- lit: Fine, I admit it! / ...So, what are you telling me to do? -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ちょっとニ人で剣の修行をしないか？
{pause 20}俺だって本当はやなんだぜ
お前なんかとやるのは‖

でも､しょうがないだろ､
俺は前線で戦いたいんだ！
城の守備なんてまっぴらだ！\
<!-- lit: Won't the two of us do a little sword training? / Even I really hate it, y'know / doing it with the likes of you ‖ But, it can't be helped, right, / I want to fight on the front lines! / Guarding the castle or whatever, no way! -->
**Tristan:** {pause 16}{font_0}お前はものの頼み方も知らんのか
イヤイヤやるなら俺はやらんぞ
<!-- lit: Don't you even know how to ask a favor? / If you're doing it reluctantly, I won't do it -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}わ､わかったよ
‖

お･ね･が･い･し･ま･す
あ･い･て･に･な･っ･て･く･だ･さ･い
{pause 15}これでいいだろ！\
<!-- lit: O-okay ‖ P-l-e-a-s-e / b-e m-y o-p-p-o-n-e-n-t / That's good enough, right! -->
**Tristan:** {pause 16}{font_0}いちいち､一言多い奴だな
まあいいさ､俺の強さがわかれば
そんな口はきけなくなる‖‖

じゃあ､さっそくいくぞ！
<!-- lit: Always one word too many, aren't you / Well fine, once you understand my strength / you won't be able to talk like that ‖ Well then, let's get right to it! -->
{wait_press}

#### `DalvinTristanAdjacent2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dalvin
{font_0}てやっ！
<!-- lit: Hiyah! -->
{wait_press}

#### `DalvinTristanAdjacent3`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Tristan
{font_0}たりゃっ！
<!-- lit: Taryah! -->
{wait_press}

## Events

### Ares Visits Dahna
<!-- trigger: Enters castle: Ares at Dahna; once -->

#### `AresDahnaVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Ares
{child_name Lene}{font_0}！　どこだ！　どこにいる！！
‖
<!-- lit: [Lene]! Where are you! Where are you!! -->

@left Lene
アレス･･･
<!-- lit: Ares... -->
**Ares:** {pause 16}あっ､{child_name Lene}！　大丈夫なのか！
‖‖
<!-- lit: Ah, [Lene]! Are you alright! -->

**Lene:** あんまり大丈夫じゃない･･･
でも､解放軍の人が助けてくれたの
アレス､戻ってきてくれたんだ･･･\
<!-- lit: Not really alright... / But, the people of the Liberation Army saved me / Ares, you came back for me... -->
**Ares:** {pause 16}すまない･･･俺は･･･バカだった･･･
{child_name Lene}の言うこともきかずに､
おまえをこんなめに･･･‖‖
<!-- lit: I'm sorry... I... was an idiot... / Not even listening to what [Lene] said, / [putting] you through this... -->

**Lene:** いいの･･･もう･･･
アレス､戻ってくれたから･･･
<!-- lit: It's okay... now... / Ares, because you came back for me... -->
**Ares:** {pause 16}俺は･･･もう二度と･･･
‖‖
<!-- lit: I will... never again... -->

**Lene:** ･･･あたしももう､生意気言わない
だからアレス､
もうどこにも行かないでね{wait_press}
<!-- lit: ...I won't talk back anymore either / So Ares, / don't go anywhere anymore, okay -->

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village (Wardblade)
<!-- trigger: Visit: Wardblade village -->

#### `VillageWardbladeAnyone`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Woman -->
私たちはこれ以上､
帝国の支配にたえられません
どうか私たちをお救い下さい･･･{wait_press}
<!-- lit: We cannot endure / the Empire's rule any longer. / Please save us... -->

### Village 1
<!-- trigger: Visit: village 1, 2 or 3 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
{font_0}ブルーム王はレプトール公爵の息子でね
前の戦争のあと､
この地方を征服したんだ‖

しか⅛し奴の支配はひどかった･･･
その上､最近では
子供達まで奪おうとしている‖

もう俺達はがまんができないんだ！
<!-- lit: King Bloom is Duke Reptor's son, you see, / and after the previous war, / he conquered this region.‖However, his rule was terrible... / On top of that, lately / he's even trying to take away our children.‖We can't put up with it anymore! -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}ブルーム王にはヒルダ王妃との間に
イシュタルとイシュトーという
二人の子供がいる‖

イシュタルはマンスターの領主､
イシュトーはメルゲンの領主として､
ブルームを助けているのだが‖

親ににず､なかなか優れた若者たちじゃ
いずれ戦わねばならぬと思うが､
注意しなされよ{wait_press}
<!-- lit: King Bloom, between himself and Queen Hilda, / has two children named / Ishtar and Ishtore.‖Ishtar as the lord of Munster, / and Ishtore as the lord of Mergen, / are aiding Bloom, however—‖Unlike their parents, they are quite capable young people. / I think you will have to fight them sooner or later, / so be careful. -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}ブルームの配下で恐ろしいのは､
ヴァンパ､フェトラ､エリウの三姉妹と
魔道士の
{child_name Tine}､‖

ただ
{child_name Tine}は
ブルームの姪ながら優しい娘でな
‖

今までも何度となく
わしらを助けてくれた
あの娘だけはなんとか･･･{wait_press}
<!-- lit: The terrifying ones under Bloom's command are / the three sisters Banba, Fotla, and Eriu, and / the mage / [Tine/Linda].‖Only, / [Tine/Linda] / despite being Bloom's niece, is a kind girl, you see.‖Until now, time and again, / she has helped us. / At least that girl, somehow... -->

### Village (Wardblade): Laylea
<!-- trigger: Visit: Wardblade village (Laylea) -->

#### `VillageWardbladeLaylea`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Anna
@right Laylea
**Anna:** {font_0}わたし､戦争に行った恋人を待ってるの
{pause 30}ふふっ､あなたも好きな人がいるのね
その人のために戦ってるんだ･･‖

わたしはあなたみたいに強くないから
待つことしかできないの･･･
<!-- lit: I am waiting for my lover who went to war. Hehe, you also have someone you like, don't you? You're fighting for that person... Because I'm not strong like you, all I can do is wait... -->
‖

そうだ､あなたにいいものをあげるわ
これは魔法防御が上がる聖なる剣
‖

これを装備して
わたしの分までがんばってね
<!-- lit: That's right, I'll give you something good. This is a sacred sword that raises magic defense. Equip this and do your best for my share too, okay? -->
**Laylea:** {pause 16}{font_0}ありがとう､大切にするわ
あなた､名前はなんていうの？
<!-- lit: Thank you, I'll treasure it. You, what is your name? -->
{wait_press}
**Anna:** {scroll_all}
{font_0}わたし？
わたしはアンナ､
恋人はジェイクっていうの‖

もし出会ったら
アンナが心配してたって言ってね
<!-- lit: Me? I'm Anna, and my lover is called Jake. If you happen to meet him, tell him Anna was worried, okay? -->
**Laylea:** {pause 16}{font_0}ジェイク･･･？
<!-- lit: Jake...? -->
{wait_press}

### Village (Shield Ring)
<!-- trigger: Visit: Shield Ring village -->

#### `VillageShieldRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungWoman
<!-- speaker: Young Woman -->
{font_0}ダーナの領主､
ブラムセル伯爵なんてもーサイテーよ
‖

グランベルの役人には
ぺこぺこするくせに
私たちの前では王様きどりなの‖
<!-- lit: The lord of Dahna, Count Bramsel, is just the worst! Even though he bows and scrapes to the Grannvale officials, in front of us he puts on airs like a king. -->

<!-- speaker: Young Woman -->
あんなイヤミ⅛でやらしい男､
はやいとこ､
片付けちゃってほしいわよ､ふん！‖
<!-- lit: A nasty, sleazy man like that—I want you to hurry up and get rid of him, hmph! -->

{close_box}{unload_portrait}{pause 32}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}じゃがの､
ブラムセルに雇われている
傭兵騎士団は手強いぞ‖

中でもアレスという男は恐ろしい
<!-- lit: However, you know, the mercenary knight order hired by Bramsel is tough. Above all, a man called Ares is fearsome. -->
‖

<!-- speaker: Old Man -->
まだ若い騎士だが､
ミストルティンと呼ばれる魔剣を
もっておってな‖

子供の頃､傭兵隊長のジャバ⅛ローに
ひろわれたらしいが､
今では奴の腹心なのじゃ‖
<!-- lit: Though he's still a young knight, he possesses a demon sword called Mystletainn, you see. As a child, it seems he was picked up by the mercenary captain Javarro, and now he is the fellow's confidant. -->

<!-- speaker: Old Man -->
まともに戦っては勝ち目はないぞ
‖

だからと言うわけではないが､
おまえにこのシールドリングをやろう
少しは役に立つじゃろう､ほっほっほー{wait_press}
<!-- lit: Fighting him head-on, there is no chance of winning! Not that I'm saying it's because of that, but I'll give you this Shield Ring. It'll probably be of some use, ho ho ho! -->

### Village (Speed Ring)
<!-- trigger: Visit: Speed Ring village -->

#### `VillageSpeedRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}ああ､解放軍が･･･
リーフ王子がついに立ち上がられた･･･
‖

キュアン様･･･エスリン様･･･
およろこび下さい･･･
<!-- lit: Ah, the Liberation Army... Prince Leif has finally risen up... Lord Quan... Lady Ethlyn... please rejoice... -->
‖

<!-- speaker: Old Woman -->
あなたさまに
このスピードリングを差し上げます
どうかお持ち下さいませ{wait_press}
<!-- lit: To your esteemed self, I humbly offer this Speed Ring. Please take it with you. -->

## Battle Quotes
<!-- trigger: Combat -->

### Battle Ares-Bramsel
<!-- trigger: Combat: Ares vs Bramsel -->

#### `AresBramselBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Bramsel
@right Ares
**Bramsel:** {font_0}なにっ､貴様はアレスか！？
おのれ､裏切ったな！！
<!-- lit: What—you're Ares!? / Damn you, you betrayed [us]!! -->
**Ares:** {pause 16}{font_0}ブラムセル！
{child_name Lene}を返せ！！
<!-- lit: Bramsel! / Give [Lene] back!! -->
{wait_press}
**Bramsel:** {scroll_all}
{font_0}もう､おそいわ！
あの女はいまごろ･･･ふふふ･･･
<!-- lit: Too late! / That woman by now... hehehe... -->
**Ares:** {pause 16}{font_0}き､きさま！　･･･許さん！！
<!-- lit: Y-you bastard! ...I won't forgive [you]!! -->
{wait_press}

### Battle Ares-Javarro
<!-- trigger: Combat: Ares vs Javarro -->

#### `AresJavarroBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Javarro
@right Ares
**Javarro:** {font_0}アレス！　この恩知らずめ！！
ただではおかんぞ！
<!-- lit: Ares! You ingrate!! / I won't let you off lightly! -->
**Ares:** {pause 16}{font_0}あんたには愛想がつきた
悪いが死んでもらう･･･
<!-- lit: I'm disgusted with you / Sorry, but I'll have you die... -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}フェトラ､エリウ､いくわよ！
トライアングルアターック！！
{pause 200}\
<!-- lit: Fotla, Eriu, here we go! / Triangle At-taack!! -->

### Battle Arthur-Tine
<!-- trigger: Combat: Arthur vs Tine -->

#### `ArthurAmid_TineLindaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Tine
@right Arthur
**Tine:** {font_0}ごめんなさい･･･
戦いたくはないのだけど･･･
<!-- lit: I'm sorry... / I don't want to fight, though... -->
**Arthur:** {pause 16}{font_0}あっ､待ってくれ！
きみはもしや･･･
{wait_press}
<!-- lit: Ah, wait! / Could you possibly be... -->

### Battle Arthur-Bloom
<!-- trigger: Combat: Arthur vs Bloom -->

#### `ArthurAmid_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Arthur
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}なに？　･･･お､おまえは･･･
<!-- lit: What? ...Y-you are... -->
**Arthur:** {pause 16}{font_0}ブルーム､俺はこの日を待っていた！
わが母上と妹を奪ったうらみ
今こそ思い知いしれ！！{wait_press}
<!-- lit: Bloom, I have been waiting for this day! / The grudge for stealing my mother and sister— / feel it now!! -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､ほざけ小僧！
おまえなどにわしが倒せるものか！
{wait_press}
<!-- lit: Ghh, spout nonsense all you want, brat! / As if the likes of you could defeat me! -->

### Battle Bramsel
<!-- trigger: Combat: Bramsel vs anyone -->

#### `BramselBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueBramsel
{font_0}なに！？　ジャバ⅛ローめ
しくじりおって
‖

ダーナはワシのものだ､
誰にもわたさんぞ！
{wait_press}
<!-- lit: What!? That damn Javarro, / he screwed up! ‖ Dahna is mine, / I won't hand it over to anyone! -->

### Battle Banba
<!-- trigger: Combat: Banba vs anyone -->

#### `BanbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}くらえ！　エルファイアー！！
{wait_press}
<!-- lit: Take this! Elfire!! -->

### Battle Bloom
<!-- trigger: Combat: Bloom vs anyone -->

#### `BloomBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bloom
{font_0}ふふふ･･･こわっぱどもめ
このトールハンマーがあれば
貴様達など恐れはしない！{wait_press}
<!-- lit: Hehehe... you miserable brats. / As long as I have this Mjölnir, / I do not fear the likes of you! -->

### Battle Eriu
<!-- trigger: Combat: Eriu vs anyone -->

#### `EriuBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}くらえ！　エルサ⅛ンダー！！{wait_press}
<!-- lit: Take this! Elthunder!! -->

### Battle Eriu: Triangle Attack
<!-- trigger: Combat: Eriu triangle attack -->

#### `EriuTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}ヴァンパ､フェトラ､いくわよ！
トライアングルアターック！！
<!-- lit: Banba, Fotla, let's go! / Triangle Ataack!! -->
{wait_press}

### Battle Fotla
<!-- trigger: Combat: Fotla vs anyone -->

#### `FotlaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}くらえ！　エルウインド！！{wait_press}
<!-- lit: Take this! Elwind!! -->

### Battle Fotla: Triangle Attack
<!-- trigger: Combat: Fotla triangle attack -->

#### `FotlaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}ヴァンパ､エリウ､いくわよ！
トライアングルアターック！！
<!-- lit: Banba, Eriu, let's go! / Triangle Ataack!! -->
{wait_press}

### Battle Leif-Bloom
<!-- trigger: Combat: Leif vs Bloom -->

#### `LeifBloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Leif
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}ほほう､
おまえはキュアンのこせがれだな
まだ生きておったか\
<!-- lit: Oh-ho, / you are Quan's little brat, aren't you. / So you were still alive. -->
**Leif:** {pause 16}{font_0}ブルーム王､わが民を苦しめた罪､
その死をもってつぐなってもらうぞ
<!-- lit: King Bloom, the sin of tormenting my people— / I will have you atone for it with your death! -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}ふんっ､バカめ！
死ぬのはおまえの方だ！！
<!-- lit: Humph, you fool! / The one who dies is you!! -->
{wait_press}

### Battle Kutuzov
<!-- trigger: Combat: Kutuzov vs anyone -->

#### `KutuzovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueKutuzov
反乱軍め･･･
神聖なイード神殿を
汚しおって！‖
<!-- lit: Damn rebel army... / To defile the sacred / Shrine of Aed! -->

おのれ､暗黒魔法で
ほうむりさってくれるわ！{wait_press}
<!-- lit: Damn you, with dark magic / I'll bury you for good! -->

### Battle Liza
<!-- trigger: Combat: Liza vs anyone -->

#### `LizaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueLiza
反乱軍か･･･残念だが､
お前達の進軍もここまでだ
<!-- lit: The rebel army, huh... It's a pity, / but your march ends here. -->
‖

このライザがいる限り､
メルゲン城には行かせないよ
<!-- lit: So long as I, Liza, am here, / I won't let you reach Mergen Castle! -->
{wait_press}

### Battle Javarro
<!-- trigger: Combat: Javarro vs anyone -->

#### `JavarroBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueJavarro
{font_0}フッ･･･これまでだな
死ね！
<!-- lit: Heh... This is as far as you go. / Die! -->
{wait_press}

### Battle Tine
<!-- trigger: Combat: Tine vs anyone -->

#### `TineLinda_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Tine
{font_0}ごめんなさい･･･
<!-- lit: I'm sorry... -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is alive -->

#### `IshtoreBattleQuoteLizaAlive`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueIshtore
{font_0}フッ､よくここまでこれたな
ほめてやろう
<!-- lit: Heh, you did well to make it this far. / I'll give you praise for that. -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is dead -->

#### `IshtoreBattleQuoteLizaDead`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueIshtore
{font_0}きさまら･･･
よくもライザを･･･
ゆるさん！{wait_press}
<!-- lit: You bastards... / How dare you do that to Liza... / I won't forgive you! -->

### Battle Tine-Bloom
<!-- trigger: Combat: Tine vs Bloom -->

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}おまえは{child_name Tine}！？
わ､わしを裏切るのか･･･
<!-- lit: You are [Tine/Linda]!? / Y-you're betraying me... -->
**Tine:** {pause 16}{font_0}ごめんなさい､伯父様･･･
<!-- lit: I'm sorry, Uncle... -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Banba
<!-- trigger: Defeated: Banba -->

#### `DeathQuote/Gen2EnemyNPC/BanbaCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Banba
{font_0}ち､ここはひとまず退却だな
<!-- lit: Tch, for now it's a retreat here, isn't it. -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}くっ､なんということだ･･･
やむをえん･･･ひとまず
コノートに退却だ･･･{pause 200}\
<!-- lit: Kuh, what a thing to happen... It can't be helped... for now, retreat to Connacht... -->

### Death Bramsel
<!-- trigger: Defeated: Bramsel -->

#### `DeathQuote/Gen2EnemyNPC/Bramsel`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueBramsel
{font_0}うう･･･
ダーナはワシのものだ
･･･ワシのものだ･･･{pause 200}\
<!-- lit: Ugh... Dahna is mine... ...it is mine... -->

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}ち､ここはひとまず退却だな
<!-- lit: Tch, for now it's a retreat here, isn't it. -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}ち､ここはひとまず退却だな
<!-- lit: Tch, for now it's a retreat here, isn't it. -->
{pause 200}\

### Death Ishtore: If Liza Is Dead
<!-- trigger: Defeated: Ishtore; if Liza is dead -->

#### `DeathQuote/Gen2EnemyNPC/IshtoreLizaDead`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueIshtore
{font_0}ライザ･･･俺は･･･
<!-- lit: Liza... I... -->
{pause 200}\

### Death Javarro
<!-- trigger: Defeated: Javarro -->

#### `DeathQuote/Gen2EnemyNPC/Javarro`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueJavarro
{font_0}くそっ･･･アレスめ･･･
<!-- lit: Damn it... that Ares...! -->
{pause 200}\

### Death Kutuzov
<!-- trigger: Defeated: Kutuzov (on foot or on Fenrir) -->

#### `DeathQuote/Gen2EnemyNPC/Kutuzov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueKutuzov
{font_0}ロプト帝国に･･･
栄光あれ･･･
<!-- lit: To the Loptrian Empire... / may there be glory... -->
{pause 200}\

### Death Liza
<!-- trigger: Defeated: Liza -->

#### `DeathQuote/Gen2EnemyNPC/Liza`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueLiza
{font_0}ああ､イシュトー様･･･
<!-- lit: Ah, Lord Ishtore... -->
{wait_press}
