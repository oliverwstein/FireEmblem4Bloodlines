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
<!-- lit: The exploits of the Liberation Army led by Imperial Prince Seliph gave courage to the people suffering under the Empire's oppressive rule,
‖ and inhabitants' rebellions followed one after another in every region. -->
‖

だが､その多くは
まとまりのないまま簡単に撃破され､‖

大勢の人々が
帝国兵の犠牲となっていた｡‖
<!-- lit: But most of them, without ever coming together, were easily defeated,
‖ and a great many people had become sacrifices of the imperial soldiers. -->

<!-- direction: Leinster is marked; Leif's portrait fades in, then Finn's, and both fade out with the scroll. -->
トラキア半島のレンスター王国では
{wmm [132, 84], WMM_Slot0, WMM_LeinsterCh07}‖

{wm_load_portrait WM_PortraitSlot1, PortraitLeif}{wm_fade_in_portrait WM_PortraitSlot1, [140, 20]}{font_0}キュアンの子､リーフ王子が
{wm_load_portrait WM_PortraitSlot2, PortraitAdultFinn}{wm_fade_in_portrait WM_PortraitSlot2, [88, 80]}{font_0}フィンにたすけられて挙兵したが､‖

ブルーム王の大軍の前に惨敗をきっし､
敵地の中に孤立していた｡{wait_press}{clear_wmm WMM_Slot0}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: In the Kingdom of Leinster on the Thracian peninsula,
‖ Prince Leif, Quan's child, raised an army, helped by Finn, but
‖ met a crushing defeat before King Bloom's great army, and was isolated within enemy territory. -->

<!-- direction: The Aed is marked and Kutuzov's portrait fades in; then Dahna, with Bramsel's and Javarro's portraits as they are named. -->
{wmm [60, 20], WMM_Slot0, WMM_Aed}{font_0}イード砂漠を支配する神殿には
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKutuzov}{wm_fade_in_portrait WM_PortraitSlot1, [100, 7]}{font_0}ロプト教団のクトゥーゾフ､{clear_wmm WMM_Slot0}‖

{wmm [20, 76], WMM_Slot0, WMM_Dahna}{font_0}オアシスの街ダーナには
‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBramsel}{wm_fade_in_portrait WM_PortraitSlot2, [62, 68]}商人上がりのブラムセルと
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJavarro}{wm_fade_in_portrait WM_PortraitSlot3, [10, 91]}傭兵隊長ジャバ⅛ロー､{clear_wmm WMM_Slot0}‖
<!-- lit: In the god-hall that rules the Aed Desert, Kutuzov of the Loptyr cult;
‖ in Dahna, the oasis town,
‖ Bramsel, risen from merchant, and the sellsword captain Javarro, -->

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
<!-- lit: In Mergen Castle, Prince Ishtore and the capable woman general Liza;
‖ in the royal capital Ulster, Bloom, the son of Duke Reptor, and
‖ his niece, the woman mage [Unit1]. -->

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{pause 28}\

<!-- direction: The camera pans north. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Ribaut is marked; Seliph's portrait fades in as the first box ends. -->
{wmm [140, 52], WMM_Slot0, WMM_RibautCh07}{font_0}そして､リボーの街ではセリスを
始めとするイザーク解放軍の戦士達が､{clear_wmm WMM_Slot0}{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [100, 48]}‖

{font_0}はるか彼方にあるレンスターの仲間を
救うべく旅立とうとしていたのである｡‖
<!-- lit: And in the town of Ribaut, the warriors, beginning with Seliph, of the Isaach Liberation Army,
‖ were about to set out to save their comrades in Leinster, far away. -->

それぞれのむねに思いを秘めて
‖

今､セリスたちの新たなる戦いが
始まろうとしていた｡‖
<!-- lit: Each keeping their thoughts hidden in their hearts,
‖ now Seliph and the others' new battle was about to begin. -->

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
<!-- lit: Finn, how is the situation? Is there still no word from the unit that set out first? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}･･･残念ながら反乱は失敗しました
アルスターの攻略に向かった部隊は全滅
‖‖

もはやわれらの兵は､
一人も残っていません
<!-- lit: [POL] … Regrettably, the rebellion has failed. The unit that went to capture Ulster by assault was wiped out.
‖ By now, not one of our soldiers remains. -->
‖

**Leif:** そんな･･･
やっとチャンスが来たというのに､
すべてはムダだったのか･･･‖

くそっ､ブルームめ､
次は私が相手になってやる！
<!-- lit: Such a thing… Even though the chance has finally come, was it all for nothing…?
‖ Damn it, Bloom {contempt}! Next, I will be your opponent! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ王子､落ちついて下さい
まだ終わったわけではありません
レヴィン様との約束があるのです‖‖

セリス様の解放軍が
レンスターに向かうから､それまでは､
なんとしても持ちこたえるのだと‖
<!-- lit: [POL] Prince Leif, please calm down. It is not that it is over yet. There is a promise with Lewyn-sama:
‖ that Seliph-sama's Liberation Army will head for Leinster, so until then we are to hold out whatever it takes. -->

**Leif:** セリス皇子･･･
父上の親友だったシグルド公子と
皇女ディアドラ様の遺児だという･･･‖

お会いしたい･･･彼と力をあわせれば､
帝国の圧政に苦しむ人々を
救えるかもしれない{right}{close_box}{unload_portrait}
<!-- lit: Imperial Prince Seliph… They say he is the child left behind by Young Lord Sigurd, my Father {-ue}'s close friend, and Imperial Princess Deirdre-sama…
‖ I want to meet him… If I join strength with him, we may be able to save the people suffering under the Empire's oppressive rule. -->
@right Nanna
<!-- direction: The words are the same). -->
<!-- speaker: Nanna (or Jeanne) -->
そうですよ､リーフ様､いまここで
あなたまで失えば､兵士達はそれこそ
犬死となってしまいます‖‖

とりあえず今はこの城を捨てて､
西の教会あたりに身を隠しましょうよ
<!-- lit: [POL] That is so, Leif-sama. If you {neutral} too are lost here now, the soldiers will indeed end up with a dog's death {idiom: in vain}.
‖ For now, let us abandon this castle and hide ourselves somewhere around the church in the west. -->
‖

**Leif:** そうだな････
それも一つの手かもしれない
‖

わかった､いずれにしても､
もう少しがんばってみよう
せめて､セリス皇子と会うまではな･･･{wait_press}
<!-- lit: I see… That too may be one move. All right, in any case, let us try to hold out a little more.
‖ At least until I meet Imperial Prince Seliph… -->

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
<!-- lit: What is the matter? Why can you not capture even such a small castle? You {contempt} lot, are you doing this seriously?! -->
**Philip:** {pause 16}はぁ･･･しか⅛し､
敵の防衛線を突破するのは､
きわめて困難で･･･‖‖
<!-- lit: [sigh] But, to break through the enemy's line of defence is extremely difficult, and… -->

**Bloom:** ばかもの！
言い訳などききたくもないわ
さっさとレンスター城を落とすのだ！‖

グズグズしてると
イザークの反乱軍がやってくるぞ！
<!-- lit: Fool! I do not even want to hear excuses! Quickly take Leinster Castle!
‖ If you dawdle, the Isaach rebel army will come! -->
**Philip:** {pause 16}はっ､すぐに出撃いたします
<!-- lit: [POL] Yes, sir! I will sortie [HON] at once. -->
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
<!-- lit: [CAS] Just as the rumour said, there were treasures aplenty. For the first time in ages, I managed a good job.
‖ Well, no, this is no time to be looking at leisure! Let's get away quickly. -->
{wait_press}

#### `Opening4`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Shannan
@right Patty
**Shannan:** {font_0}おい､待て､他のものは良いが､
その剣だけは私によこせ
<!-- lit: Hey, wait. The other things are fine, but that sword alone, give to me. -->
<!-- speaker: Patty (or Daisy) -->
**Patty:** {pause 16}なによあんた
人の稼ぎをよこどりするつもり？
‖‖

いやだよ､この剣は
いちばん苦労したんだからね
ばーか､ほしかったらここまでおいで‖
<!-- lit: [CAS] What is with you {blunt}? Do you intend to take a cut of other people's earnings?
‖ No way, this sword, I had the most trouble with it, you know. Idiot, if you want it, come here this far. -->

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
<!-- lit: What? The vault was ravaged by thieves, you say?
‖ Even Balmung was taken, you mean?! Fool, chase after them at once! -->
**Sandima:** {pause 16}ははっ､
しか⅛しクトゥーゾフ様
‖‖

あなたの暗黒魔道なら
盗賊など一撃のもとに
ほうむりされるのでは？‖
<!-- lit: Yes, my lord! But, Kutuzov-sama,
‖ with your {neutral} dark magic, would it not be that mere thieves and the like are laid to rest in a single blow? -->

**Kutuzov:** フェンリルの魔法か･･･
わかっておるが､見あたらぬのじゃ
部下に命じて探させておるが･･･\
<!-- lit: [ARC] Fenrir's magic, is it… I know, but it cannot be found. I have ordered my subordinates to search, but… -->
**Sandima:** {pause 16}わか⅛りました
では､われわれと傭兵どもとで､
おいかけましょう‖‖

ご心配はいりません
奪われた宝物は
すぐに取り返してまいります{wait_press}
<!-- lit: [POL] Understood. Then we and the sellswords {contempt} will give chase.
‖ There is no need for worry [HON]. The stolen treasures we will take back at once [HON]. -->

### Ribaut
<!-- setting: INT. RIBAUT CASTLE — THRONE ROOM -->

#### `Opening6`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レンスターに行くには､
この広大な砂漠を
こえなければならないのか\
<!-- lit: To go to Leinster, this vast desert must be crossed? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･その上､イードの神殿は
ロプト教団に支配され､
‖‖

暗黒魔道士どもが､
砂漠を行く者を容赦なくおそうという
‖

いまやイード砂漠は､
死の砂漠と呼ばれている
<!-- lit: That is so… On top of that, Aed's god-hall is ruled by the Loptyr cult,
‖ and the dark mages {contempt} attack those who go through the desert without quarter, [SAY] they say.
‖ Now the Aed Desert is called the desert of death. -->
‖

**Seliph:** それでは旅人達が困っているだろう
なんとかイードの神殿を
制圧できないものだろうか\
<!-- lit: Then the travellers must be in trouble. Might it not somehow be possible to overcome Aed's god-hall? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふっ･･･そう言うと思った
方法はあるさ､だが､容易なことでない
かなりの犠牲を覚悟せねばならないぞ‖‖
<!-- lit: [wry] I thought you would say that. There is a way, but it is not an easy matter. You must be prepared for considerable sacrifice. -->

**Seliph:** それはわかっている
でも､すててはおけないよ
‖

シャナンのことも気がか⅛りだし､
まずはイードの攻略をめざそう
すべてはそれからだ！{wait_press}
<!-- lit: I know that. But, we cannot leave it be, you know.
‖ Shannan, too, is a concern, so first, let us aim for the capture of Aed by assault. Everything is after that! -->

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
<!-- lit: [POL] Bramsel-sama, it seems the rebel army of Isaach has started to move. -->
**Bramsel:** {pause 16}反乱軍だと？
れいのセリスとかいう小僧か？
ふふふ･･･これは面白い‖‖

ヤツの首には
高い賞金がかかっているからな､
なんとしてもわが手でしとめたいものよ‖
<!-- lit: The rebel army, you say? That brat, Seliph or whatever he is called? [smug] … This is amusing.
‖ On that fellow's head a high bounty is hung, so, by all means, I want to bring him down with my own hands. -->

よし､良い方法がある､しばらくは
国境をとざして､ようすをみよ
ヤツらが戦いつかれたときがチャンスだ‖

ジャバ⅛ローの傭兵隊に､
準備をおこたるなと言っておけ！
{wait_press}
<!-- lit: Right, there is a good method. For a while, close the borders and watch the situation. When those guys {contempt} are tired from fighting, that is the chance.
‖ To Javarro's sellsword company, tell them not to neglect preparations! -->

### Bramsel Waits Again
<!-- trigger: Turn 2, Dahna phase; once, right after the first Bramsel scene -->

#### `BramselWaiting2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lene
@right Ares
**Lene:** {font_0}なんだか､さわがしくなってきたわね
もしか⅛して､戦争でも始まったの？
<!-- lit: It has gotten rather noisy, hasn't it? {feminine} Could it be that a war or something has started? -->
**Ares:** {pause 16}そんなたいそうなものじゃない
イザークの反乱軍にそなえて､
準備をしているだけだ‖‖
<!-- lit: It is not such a grand thing. They are only making preparations, in readiness for Isaach's rebel army. -->

**Lene:** そう､良かった
アレスも行くのかなって､
ちょっと心配しちゃった\
<!-- lit: [CAS] I see, good. I wondered if Ares would go too, and I got a little worried. -->
**Ares:** {pause 16}戦いになれば俺も行く､傭兵だからな
それに､反乱軍を指揮してるのは
あのシグルドの息子だというし･･･‖‖

できれば俺の手で､倒したいと思ってる
父上のかたきだからな･･･
<!-- lit: If it comes to a fight, I go too, since I am a sellsword. Besides, they say the one commanding the rebel army is that Sigurd's son…
‖ If possible, I think I want to defeat him with my own hands. He is Father {-ue}'s enemy to be avenged… -->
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
<!-- lit: [CAS] Ahaha, you are still saying such a thing. Silly {feminine}.
‖ Your {neutral} father too, and that person called Sigurd, were knights, weren't they?
‖ Then killing people is the job, isn't it?
‖ I too, in front of lewd men, hate dancing, but I put up with it, thinking "this is work too."
‖ To go on living, it cannot be helped, can it? Bearing a misplaced grudge over that, I think, is not manly. -->
**Ares:** {pause 16}{child_name Lene}{font_0}･･･わかったよ
もう少しかんがえてみる
俺だって･･･わかっているさ･･･{wait_press}
<!-- lit: [Lene/Laylea]… I understand. I will try thinking about it a little more. Even I… do know it… -->

## Aed Seized
<!-- trigger: Seize: Aed -->
<!-- setting: INT. AED SHRINE — HALLWAY -->

#### `AedSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}ここがイードの神殿･･･
すごい荒れようだ･･･
<!-- lit: So this is Aed's god-hall… What a terrible state of ruin… -->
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
<!-- lit: The scions of the Loptyr Empire lived hidden for a long time beneath the ground of this god-hall.
‖ Because if they went out to the surface, they would be persecuted and burned at the stake.
‖ They too probably were not evil people from the start, but the long years changed them into devils. -->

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
<!-- lit: … Even if their ancestors cooperated with the Empire, that the guilt should reach even their descendants is far too cruel.
‖ And yet, being called the dark cult, or the clan of the evil god, it must have been painful.
‖ This graffiti on the wall looks as if a child wrote it, but it wishes for the dark god's resurrection.
‖ For them, is Loptous the one and only god…? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､セリス
善悪はそう簡単にはかれるものではない
‖‖

憎むべきは悪しき心であって人ではない
そのことだけは忘れるなよ･･･
<!-- lit: That is so, Seliph. Good and evil are not something that can be measured so easily.
‖ What should be hated is an evil heart, not a person. That alone, do not forget… -->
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
<!-- lit: Aed has fallen, has it. [smug] … This is convenient. Right, open the borders. -->

ヤツらを先に進ませるのだ
どのみちメルゲンは落とせまい
つかれたところをわれらが背後から叩く‖
<!-- lit: Let those guys {contempt} advance ahead. Either way, Mergen cannot be taken, presumably. Once they are tired, we will strike from behind. -->

ククク､これほど簡単な話はあるまい
のお､ジャバ⅛ローよ
<!-- lit: [sinister] There can hardly be an easier story than this, can there? Eh, Javarro? -->
**Javarro:** {pause 16}ふっ､あいかわらずですな
ブラムセルどのは･･･
<!-- lit: [POL] [wry] You are the same as ever, Bramsel-dono… -->
‖‖

まあ､われらも傭兵
金さえいただければ不服はない
ぞんぶんに働いて見せましょう{wait_press}
<!-- lit: [POL] Well, we too are sellswords. As long as we are given [HON] gold, there is no complaint. We will show you work to our heart's content. -->

#### `MergenSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueIshtore
@right DialogueLiza
<!-- direction: Ishtore on the left, Liza on the right. -->
**Ishtore:** {font_0}なに､反乱軍がイードを制圧しただと？
うむ､ライザ､おまえはどう思う？
<!-- lit: What, the rebel army has overcome Aed, you say? Hm, Liza, what do you {direct} think? -->
**Liza:** {pause 16}彼らは､
レンスターの救援に向かうと思われます
<!-- lit: [POL] As for them, it is thought they are heading to the relief of Leinster. -->
‖‖

お父上はレンスター攻略に
かか⅛りきりのご様子､
<!-- lit: Your Father {-ue} appears [HON] to be wholly absorbed in the capture of Leinster by assault; -->
‖

アルスターの背後に
敵をいれるのは危険です
<!-- lit: [POL] to let the enemy in behind Ulster is dangerous. -->
‖

ここは､われらが全軍をもって､
このメルゲンで迎え討つべきでしょう
<!-- lit: [POL] Here, with the entire army, we ought to meet and strike them at this Mergen. -->
‖

**Ishtore:** そうだな･･･私は父上を
おたすけせねばならない､ライザ､
兵を指揮して守りを固めてくれるか\
<!-- lit: That is so… I must assist [HON] Father {-ue}. Liza, will you command the troops and make the defence firm? -->
**Liza:** {pause 16}はい､おまかせ下さい！
<!-- lit: [POL] Yes, please leave it [HON] to me! -->
‖‖

**Ishtore:** おまえを危険な目にはあわせたくないが
他には信頼できる者がいない
すまないな､ライザ\
<!-- lit: I do not want to put you {direct} in a dangerous situation, but there is no one else I can trust. I am sorry, Liza. -->
**Liza:** {pause 16}これは･･･恐れ入ります
でも､私のことなど気にしてはなりません
<!-- lit: [POL] This is… I am humbled [HON]. But you must not worry about such a thing as me. -->
‖‖

イシュトー様こそ､どうかお気をつけて
それでは･･･
{pause 24}ライザ隊､出撃します！{wait_press}
<!-- lit: [POL] Ishtore-sama is the one, above all, please take care [HON]. Well then… Liza company, will sortie! -->

## Ares Threatens Bramsel
<!-- trigger: Dahna phase; if Mergen has spawned; once -->

#### `AresThreatensBramsel`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueBramsel
@right Lene
**Bramsel:** {font_0}ほっほっほー､{child_name Lene}よ､
なかなかよい踊りだった
ほうびをやるからこっちへこい\
<!-- lit: [gloating] [Lene/Laylea], that was quite a good dance. I will give you a reward, so come here. -->
**Lene:** {pause 16}しつれいね
用があるならあんたから来なさいよ！
{wait_press}
<!-- lit: How rude. {feminine} If you have business, you {blunt} come from your side! -->
**Bramsel:** {scroll_all}
ほほっ､気の強いところもまた可愛い
だが､口のきき方もおぼえねばならんぞ
{pause 8}おい､あの小娘をひっぱってこい！\
<!-- lit: [gloating] Your strong-willed side is also cute. But, you must learn how to speak, too. Hey, pull that little girl {contempt} over here! -->
**Lene:** {pause 16}な､なにをするのさ！
はなしてよ！　バカ！！
‖‖
<!-- lit: [CAS] Wh-what are you doing! Let go of me! Idiot!! -->

{close_box}{unload_portrait}{play_sfx2b $E0}{pause 20}{play_song $41}{pause 15}\
@right Ares
やめろ！　きさまら！！
彼女から手を離せ
‖
<!-- lit: Stop it! You {contempt} lot!! Take your hands off her. -->

**Bramsel:** なんだ？　きさまは！？
たかが傭兵ふぜいで
わしにたてつくと言うのか！\
<!-- lit: What? You {contempt}!? A mere sellsword's like, and you say you will defy me [ARC]! -->
**Ares:** {pause 16}{child_name Lene}に手出しをする者は､
この俺が許さない！
{wait_press}
<!-- lit: Whoever lays a hand on [Lene/Laylea], this I will not forgive! -->
**Bramsel:** {scroll_all}
な､なんだと､くっ､くそぉ･･･
おい､だれか､こいつを始末しろ！
<!-- lit: Wh-what… [gritted] Damn it… Hey, somebody, dispose of this guy! -->
**Ares:** {pause 16}おまえたちには
この剣が見えないのか
魔剣ミストルティンは人の血をほしがる‖‖

むざむざとえじきになりたいか
‖
<!-- lit: To you {direct} lot, is this sword not visible? The demon sword Mystletainn craves human blood.
‖ Do you want to become its prey, pointlessly? -->

**Bramsel:** ま､魔剣ミストルティンだと！？
･･･き､きさま･･･まさか･･･
<!-- lit: The d-demon sword Mystletainn, you say!? … Y-you {contempt}… surely not… -->
**Ares:** {pause 16}そうだ
黒騎士アレスとは､俺のことだ
{wait_press}
<!-- lit: That is so. "Ares the Black Knight" refers to me. -->
**Bramsel:** {scroll_all}
わ､わかった･･･すまん
ちょっとした冗談じゃ､もう二度と
この娘には手をださんから許してくれ\
<!-- lit: I-I understand… I am sorry. It is just a little joke [ARC], so never again will I lay a hand on this girl; forgive me. -->
**Ares:** {pause 16}わかればいい
{child_name Lene}､大丈夫か？
‖‖
<!-- lit: It is good as long as you understand. [Lene/Laylea], are you all right? -->

{left}{close_box}{unload_portrait}
@left Lene
<!-- direction: Lene appears on left. -->
うん･･･アレス､ありがとう･･･
{pause 32}{scroll}
<!-- lit: Yeah… Ares, thank you… -->

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right DialogueBramsel
くっ､くそっ､バカにしおって､
いまにみておれよ･･･
{wait_press}
<!-- lit: [gritted] Damn it, making a fool of me [ARC]… just you wait and see, presently… -->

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
<!-- lit: At last we have come as far as Mergen. Seliph, Leinster is soon. -->
**Seliph:** {pause 16}レヴィン､
こんな戦いが､いつまで続くのだろう
‖‖

あの女将軍も､イシュトー王子も
別に悪い人間ではないだろうに･･･
<!-- lit: Lewyn, until when will such a war go on?
‖ That woman general, and Prince Ishtore too, they are not particularly bad people, surely, and yet… -->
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
<!-- lit: But, they were helping King Bloom, who torments the people.
‖ For us, it is no mistake that they are enemies.
‖ Seliph, we are not fighting out of hatred alone. This is war, you know. -->

**Seliph:** {pause 16}そうだけど･･･
<!-- lit: That is so, but… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** ははは､まあいいさ
それがおまえのよいところだ
だが､いつまでも気にするな‖

今のわれらにはレンスター救出という
大きな目的があるのだからな
<!-- lit: Haha, well, it is fine. That is your {direct} good point. But, do not worry about it forever.
‖ For us now, there is the big purpose of rescuing Leinster, after all. -->
**Seliph:** {pause 16}そうだったね､わかったよ､レヴィン
レンスターに行こう
すべては､それからだ{wait_press}
<!-- lit: That is right, I understand, Lewyn. Let us go to Leinster. Everything is after that. -->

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
<!-- lit: What, Mergen has fallen, you say? Damn, have we fallen behind!? But, those guys {contempt} will not have recovered yet either.
‖ Good, now is the chance. Javarro company, sortie!
‖ From behind, take advantage of the opening, and kill those guys {contempt}, not one left! -->
**Javarro:** {pause 16}承知した！
<!-- lit: Understood! -->
{wait_press}

#### `UlsterSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lene
@right Ares
**Lene:** {font_0}どうしても行くの？
あたしがこれほど頼んでも･･･
<!-- lit: Are you going no matter what? Even though I ask this much… -->
**Ares:** {pause 16}ジャバ⅛ローには借りがある
ヤツは､おれをひろって､
育ててくれた･･･‖‖
<!-- lit: I owe Javarro a debt. That guy picked me up and raised me… -->

**Lene:** あの人は､あなたを利用しているだけよ
あたしは･･･アイツ､きらいよ
<!-- lit: That person is only using you {neutral}. {feminine} I… that guy, I dislike. -->
**Ares:** {pause 16}･･･{child_name Lene}･･･だけどな･･･
<!-- lit: … [Lene/Laylea]… but, you know… -->
‖‖

**Lene:** もう､いいわよ･･･
そんなに､アイツがいいのなら
好きにしたらいいわ‖

あたし､もう知らないから！
<!-- lit: Enough already… {feminine} If that guy is so good, do as you like.
‖ I do not know anymore, so! -->
‖

{close_box}{unload_portrait}
**Ares:** {pause 16}{child_name Lene}･･･
<!-- lit: [Lene/Laylea]… -->
{wait_press}

#### `UlsterSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueBramsel
{font_0}くくく･･･アレスめ､行ったか･･･
バカなやつめ･･･
<!-- lit: [sinister] … That Ares {contempt}, he went, did he… What a fool of a guy {contempt}… -->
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
<!-- lit: Banba, Fotla, Eriu! Sortie!
‖ Your {direct} dreadfulness, show those guys {contempt} in full measure! -->
**Banba:** {pause 16}はっ､おまかせください､ブルーム様！
<!-- lit: [POL] Yes, sir! Please leave it [HON] to us, Bloom-sama! -->
‖‖

{close_box}{unload_portrait}
@right Fotla
ご期待にこたえてごらんにいれます
<!-- lit: [POL] I will respond to your expectations and show you [HON]. -->
‖

{close_box}{unload_portrait}
@right Eriu
反乱軍を撃滅せず⅛して､
おめおめ生きのびるつもりは
ございません！‖
<!-- lit: [POL] Without annihilating the rebel army, I have no intention of living on shamelessly! -->

**Bloom:** うむっ､頼ん⅛だぞ
{child_name Tine}､{right}{close_box}{unload_portrait}
<!-- lit: Mm, I am counting on you. [Tine/Linda], -->
@right Tine
**Bloom:** お前も行ってくれるな
<!-- lit: you {direct} too will go for me, won't you? -->
**Tine:** {pause 16}･･･おじさまが望まれるなら･･･
<!-- lit: … If Uncle {-sama} wishes [HON] it… -->
‖‖

**Bloom:** うむ､母親に先立たれ､
孤児になったおまえを
わしがひろって育ててやったのだ‖

その恩を忘れた訳ではあるまいな
<!-- lit: Mm, left behind by your mother's death, you {direct} who became an orphan, I [ARC] picked up and raised.
‖ It is not that you have forgotten that debt of kindness, surely? -->
**Tine:** {pause 16}はい･･･
<!-- lit: Yes… -->
‖‖

**Bloom:** よし､では行け､ヤツらは
わが息子のイシュトーまで殺した
恋人のライザもろともな‖

そのうらみ､おまえが晴らすのだ
<!-- lit: Good, then go. Those guys {contempt} killed even my son Ishtore,
‖ together with his lover Liza. That grudge, you {direct} are the one to dispel. -->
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
<!-- lit: Good, you {contempt} lot go too! Dispose of the enemy, not one left! -->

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
<!-- lit: Fotla, Eriu, you understand, don't you? Do not forget to cooperate, the three of us.
‖ The ones to take Seliph's head are us! To [Tine/Linda]'s unit, of all things, how could we lose! -->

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
<!-- lit: The townspeople call them the Liberation Army… But elder brother {-sama} Ishtore was killed.
‖ I do not understand… What should I do… Tell me, Mother {-sama}… -->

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
<!-- lit: Wait… that pendant of yours… -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ？　これはかあさまの形見だけど･･･
<!-- lit: Eh? This is Mother {-sama}'s memento of the dead, but… -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** そうか！　きみは{child_name Tine}だね！
ああ､やっと会えた
<!-- lit: I see! You {familiar} are [Tine/Linda], aren't you! Ah, I have finally met you. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}えっ　あなたは？
<!-- lit: Eh? You {neutral}? -->
‖‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** ほら､これを見て
きみと同じペンダント
幼いときから身につけていたものだ\
<!-- lit: Look, see this. The same pendant as yours {familiar}. It is something I have worn since I was little. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}あっ､ホント･･･でも､どうしてなの？
<!-- lit: Ah, really… but why is it? {feminine} -->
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
<!-- lit: My mother was a warrior of the Liberation Army. After the battle, she fled to Silesse taking me, but
‖ together with my newborn sister, she was carried off by someone, and to me only this pendant remained.
‖ Recently, I was informed that the one who had carried them off was King Bloom of Ulster,
‖ and I heard that Mother too had already died. But my sister… [Tine/Linda] should be alive, so
‖ I, wanting to meet you {direct}, … came all the way here. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}そんな･･･かあさまは
ブルームおじさまにムリヤリに･･･
知らなかった･･･‖‖

でも､それでわか⅛りました
かあさまの記憶は､あまりないけど､
いつも悲しげだったのはおぼえてる‖

あなたがにいさま･･･ああ･･･
<!-- lit: Such a thing… Mother {-sama} was, by Uncle {-sama} Bloom, forcibly… I did not know…
‖ [POL] But, with that, I understand. [PLN] Of Mother {-sama}'s memories I do not have many, but that she was always sad, I remember.
‖ You {neutral} are elder brother {-sama}… ah… -->
‖

<!-- speaker: Arthur (or Amid) -->
**Arthur:** {child_name Tine}､とにかく戦いはやめて､
俺達のところに来てほしい
話したいことはいっぱいあるんだ\
<!-- lit: [Tine/Linda], anyway, stop the fighting, and I want you to come to where we are. There are lots of things I want to talk about. -->
<!-- speaker: Tine (or Linda) -->
**Tine:** {pause 16}はい､わたしも戦いたくはないもの
にいさまの言われるとおりにします
<!-- lit: [POL] Yes, I do not want to fight either, you see. {feminine} I will do as elder brother {-sama} says [HON]. -->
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
<!-- lit: Little girl {contempt}, the other day you had the nerve to make me [ARC] lose face. I will give you plenty of thanks {idiom: payback}. -->
**Lene:** {pause 16}なによ､
あたしをどうするつもりよ
‖‖
<!-- lit: What? What do you intend to do with me? -->

アレスがいなくなったら
急に強気になって､
あいかわらず卑劣な男ね‖
<!-- lit: When Ares is gone, suddenly becoming bold, a despicable man as ever, aren't you. {feminine} -->

でも､あんたの好きになんか､
させないわよ！
‖
<!-- lit: But I will not let you {blunt} do as you like! -->

**Bramsel:** くっ､こいつめ！　まあいい
あとでたっぷりと思い知らせてやる
牢にでもぶちこんでおけ！\
<!-- lit: [gritted] This brat {contempt}! Well, fine. Later I will make you realize it thoroughly. Throw her into a cell or something! -->
**Lene:** {pause 16}ああ･･････アレス･･･
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}\
<!-- lit: Ah…… Ares… -->

#### `AresRecruitment2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left DialogueJavarro
@right Ares
**Javarro:** {font_0}アレスよ､おまえほどの男が
あんな女にうつつを抜かすとは､
いったいどうしたことだ‖
<!-- lit: Ares, that a man of your {direct} caliber would lose himself over a woman like that, what on earth has happened? -->

しか⅛し･･･まあいい
もうすんだことだ､忘れてやろう
<!-- lit: But… well, fine. It is already a finished matter; I will forget it for you. -->
**Ares:** {pause 16}すんだこと？
ジャバ⅛ロー､それはどういう意味だ？
‖‖
<!-- lit: A finished matter? Javarro, what is the meaning of that? -->

**Javarro:** フフフ･･･あの女はいまごろ､
ブラムセルにな･･･
<!-- lit: [smug] That woman, by now, to Bramsel, you see… -->
**Ares:** {pause 16}ま､まさか･･･ジャバ⅛ロー！
あんたはそれを知ってて
だまっていたのか！‖‖
<!-- lit: S-surely not… Javarro! You {blunt}, knowing that, kept silent?! -->

**Javarro:** 女は遊ぶだけにしておけ
おまえにはにあわん
<!-- lit: Women, keep them to just playing around. To you {direct} they do not suit. -->
**Ares:** {pause 16}きさま！　･･･みそこなったぞ､
俺はダーナにもどる！
･････{child_name Lene}を取り戻す！‖‖
<!-- lit: You {contempt}! … I have misjudged you. I am returning to Dahna! … [Lene/Laylea], I will take back! -->

**Javarro:** そうはいかぬ
俺の命令にそむく者は
誰であろうと容赦はしない‖
<!-- lit: That will not go [ARC]. Whoever goes against my orders, whoever they may be, I show no quarter. -->

アレス､たとえお前であろうとな
<!-- lit: Ares, even if it be you {direct}. -->
**Ares:** {pause 16}くっ･･･あんたには世話になった
しか⅛し､それもこれまでだ
‖‖
<!-- lit: [gritted] I was looked after by you {blunt}. But that is as far as it goes. -->

俺は行く､邪魔する者は
このミストルティンが相手になる！
‖
<!-- lit: I am going. Those who obstruct, this Mystletainn will be their opponent! -->

**Javarro:** フッ､小僧！　つけあがるなよ！！
{wait_press}
<!-- lit: [wry] Brat {contempt}! Do not get above yourself!! -->

## Dahna Seized
<!-- trigger: Seize: Dahna; extra Ares scene if Ares is alive -->
<!-- setting: EXT. DAHNA — ALLEY -->

#### `DahnaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}これがダーナの街･･･
<!-- lit: So this is the town of Dahna… -->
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
<!-- lit: Once, at the time of the Holy War, in this land there was a stronghold of the Free Liberation Army.
‖ Before the Empire's overwhelming military strength, the Liberation Army piled up defeats,
‖ and in the end a mere handful of soldiers holed up in the stronghold.
‖ They were wounded, and had already resolved on a final battle. But then, a miracle occurs. -->

<!-- speaker: Lewyn -->
神が天よりまいおりて､
十二人の若者に不思議な武器と
力を授けたのだ‖

彼らはやがて十二聖戦士とよばれ､
解放軍を率いて戦うことになる
<!-- lit: God descended from heaven and bestowed upon twelve youths mysterious weapons and power.
‖ They would in time be called the Twelve Holy Warriors, and come to fight leading the Liberation Army. -->
‖

**Seliph:** 伝説の･･･ダーナ砦の奇跡だね
<!-- lit: The legendary… miracle of Dahna Stronghold, isn't it. -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ､
そしていま､また奇跡はおこった
‖‖

ロプトウスの復活をまえにして､
聖戦士はふたたび､
よみがえりつつある･･･‖
<!-- lit: That is so, and now, a miracle has happened again.
‖ In the face of Loptous's resurrection, the holy warriors are again in the process of reviving… -->

**Seliph:** え･･･？
<!-- lit: Eh…? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}ふふふ･･･まあいいさ､
今にわかる･･･
<!-- lit: [smug] … Well, it is fine; you will understand before long… -->
{wait_press}

#### `DahnaSeized2`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Ares
{font_0}リーンは無事だろうか
はやくダーナの街へ行かなくては･･･
<!-- lit: I wonder if Lene is safe. I must hurry to the town of Dahna… -->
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
<!-- lit: Good, Leinster Castle has been taken back. What remains is only Ulster.
‖ Everyone, a little more perseverance. Please do your best! -->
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
<!-- lit: [POL] Kutuzov-sama, Fenrir's tome has been found. -->
**Kutuzov:** {pause 16}なに？　やっとみつけたか！
ふふふ･･･これで奴等もおしまいじゃ
<!-- lit: [ARC] What? At last you found it! [smug] … With this, those guys {contempt} too are finished. -->
‖‖

フェンリルの恐ろしさ､
とくと思い知るがよいわ
<!-- lit: Fenrir's terror, let them thoroughly realize it [ARC]! -->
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
<!-- lit: [POL] But King Bloom seems to have fled to Connacht. -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** やむをえんさ
まだ戦いは終わったわけではない
‖

われらはやっと､トラキア半島への
足がか⅛りを得たにすぎない
<!-- lit: It cannot be helped. The war is not yet over.
‖ We have only, at last, obtained a foothold towards the Thracian peninsula. -->
**Seliph:** {pause 16}だけど､人々は熱狂して迎えてくれる
みんな､あんなにうれしそうに･･･
<!-- lit: But the people welcome us in a frenzy. Everyone, looking so happy… -->
‖‖

<!-- speaker: Lewyn -->
**OldLewyn:** それだけ帝国の支配が
ひどかったということだ
‖

人々はおまえに期待している
大変なのはこれからだな
<!-- lit: That much, the Empire's rule was terrible, so it is.
‖ The people have hopes of you {direct}. The hard part is from now on. -->
**Seliph:** {pause 16}ええ･･･
でも私にはすばらしい仲間がいてくれる
‖‖

たとえ､どんなに辛くても､
彼らとなら､のりこえて行けます
<!-- lit: Yes… But I have wonderful comrades who are with me.
‖ [POL] No matter how hard it is, if it is with them, I can go on and overcome it. -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** そうだな･･･おまえたちなら･･･
<!-- lit: That is so… if it is you {direct} lot… -->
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
<!-- lit: [CAS] Eek, stop! I will end up unable to go as a bride! -->
**Shannan:** {pause 16}バカをいうな､私はなにもしない
その剣をかえしてほしいだけだ
<!-- lit: Do not talk nonsense, I will do nothing. I only want that sword returned. -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** 返すって･･･これ､あなたのなの？
<!-- lit: Return, you say… is this yours {neutral}? {feminine} -->
**Shannan:** {pause 16}そうだ､
代々わが家に伝わる神剣バルムンクだ
‖‖

私以外のものには使えぬ
おまえが持っていても意味はない
<!-- lit: That is so. It is the divine sword Balmung, passed down in my house through the generations.
‖ No one other than me can use it [ARC]. Even if you {direct} hold it, there is no meaning. -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でもさ､その神剣なんとかが､
なんでイードにあるの
<!-- lit: [CAS] But, you know, why is that divine-sword-whatever at Aed? -->
**Shannan:** {pause 16}グランベルのイザーク遠征の時に
わが父が倒れ､
剣はいずこかに持ち去られた‖‖

イードにあるときいたのは最近のことだ
だから取り返しに来た
<!-- lit: At Grannvale's Isaach expedition, my father fell, and the sword was carried off somewhere.
‖ That it is at Aed, I heard only recently. So I came to take it back. -->
‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あんたってもしか⅛して､
イザークのシャナン王子とか？
<!-- lit: [CAS] You {blunt}, could it be, Prince Shannan of Isaach or something? -->
**Shannan:** {pause 16}そうだ･･･
<!-- lit: That is so… -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** ええーっ､ほんとにぃ？
うわぁ､ラッキー！
<!-- lit: [CAS] Whaaat, really? Wow, lucky! -->
**Shannan:** {pause 16}･･････
<!-- lit: … -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あたしさ､シャナン様にあこがれてたの
一度でいいからお会いしたいなぁ･･･
なんてさ\
<!-- lit: [CAS] I, you know, was admiring Shannan-sama. I would like to meet [HON] him, once is fine… or something, you know. -->
**Shannan:** {pause 16}･･････
<!-- lit: … -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** でも､ホントにあえるなんて､
なんてステキなのか⅛しら
<!-- lit: But to really be able to meet him, how wonderful it is, I wonder. {feminine} -->
**Shannan:** {pause 16}･･･もうそれはわかった
だから私の剣を
<!-- lit: … I have understood that already. So, my sword… -->
‖‖

<!-- speaker: Patty (or Daisy) -->
**Patty:** あ､ごめんなさい､これね､はい
<!-- lit: Oh, I am sorry, this one, right. Here. -->
**Shannan:** {pause 16}バルムンク･･･やっと私の手に･･･
これが･･･神剣の･･･
ああ､なんという力だ･･･‖‖
<!-- lit: Balmung… at last, in my hand… This is… of the divine sword… Ah, what power… -->

<!-- speaker: Patty (or Daisy) -->
**Patty:** ああ､うっとり･･･
<!-- lit: Ah, entranced… -->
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
<!-- lit: Shannan! Thank goodness, you were safe, weren't you! -->
**Shannan:** {pause 16}{font_0}ああ､心配をかけた
‖‖

私がいない間に
イザークを取り戻してくれたそうだな
礼を言うぞ､セリス‖
<!-- lit: Yes, I caused you worry.
‖ While I was not there, you retook Isaach, I hear [SAY]. I thank you, Seliph. -->

**Seliph:** {font_0}いや､それもみんなシャナンの力だよ
シャナンがいてくれたから
みんながんばれたんだ\
<!-- lit: No, that too is all Shannan's power. Because Shannan was there for us, everyone could do their best. -->
**Shannan:** {pause 16}{font_0}セリスはたくましくなったな
そうか･･･､これでやっと･･･
<!-- lit: Seliph has become sturdy. I see… so, with this, at last… -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}シャナン･･･？
<!-- lit: Shannan…? -->
**Shannan:** {pause 16}{font_0}うん？
･･･いや､何でもない
気にするな{wait_press}
<!-- lit: Hm? … No, it is nothing. Do not mind it. -->
**Seliph:** {scroll_all}
{font_0}シャナン､ボクは帝国と戦う！
いいよね？
<!-- lit: Shannan, I will fight the Empire! That is all right, isn't it? -->
**Shannan:** {pause 16}{font_0}ふふっ､むろんだ､セリス
私もこの日を待っていた
<!-- lit: [amused] Of course, Seliph. I too was waiting for this day. -->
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
<!-- lit: [Diarmuid/Tristan], your {direct} sister, I heard that she is in Leinster, but…? -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､幼いときに別れたのですが
最近になってレンスターの騎士､
フィン殿のもとにいると知りました{wait_press}
<!-- lit: [POL] Yes, we parted when we were little, but recently I learned that she is with Finn-dono, a knight of Leinster. -->
**Oifey:** {scroll_all}
{font_0}そうか､フィン殿がな･･･
それなら会いたいだろう
<!-- lit: I see, Finn-dono, is it… Then you will want to meet her, won't you. -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい､一日も早く！
<!-- lit: Yes, as early as even a single day! -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}うむ､ならばおまえもがんばることだ
少し剣の手ほどきをしてやろう
<!-- lit: Mm, in that case, you {direct} too should do your best. I will give you a little instruction in the sword. -->
<!-- speaker: Diarmuid (or Tristan) -->
**Diarmuid:** {pause 16}{font_0}はい！　お願いします！！
<!-- lit: [POL] Yes! Please!! -->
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
<!-- lit: [POL] Prince Shannan!! Thank goodness… you were safe [HON], weren't you! -->
**Shannan:** {pause 16}{child_name Larcei}{font_0}か､
いろいろと大変だったようだな
留守をしてすまなかった{wait_press}
<!-- lit: [Larcei/Creidne], is it. It seems it was hard in various ways. I am sorry I was away. -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}いえ､シャナン様さえご無事なら
私は･･･
<!-- lit: No, as long as Shannan-sama is safe [HON], I… -->
**Shannan:** {pause 16}少しは剣の腕をあげたか？
<!-- lit: Have you raised your skill with the sword a little? -->
{wait_press}
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}まだ王子の足下にもおよびません
<!-- lit: [POL] I do not yet even reach the Prince's feet. -->
**Shannan:** {pause 16}{font_0}ならば少し手ほどきをしてやろう
おまえは力がたりないようだ
もっと気合いをいれてふりおろせ{wait_press}
<!-- lit: In that case, I will give you a little instruction. You {direct} seem to lack strength. Swing down with more spirit put in. -->
**Larcei:** {scroll_all}
<!-- speaker: Larcei (or Creidne) -->
{font_0}あ､はい！　こうですか･･･
<!-- lit: [POL] Ah, yes! Is it like this…? -->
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
<!-- lit: Eek, it is Seliph-sama! -->
**Seliph:** {pause 16}{font_0}えっ？　きみは･･･？
<!-- lit: Eh? You {familiar}…? -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{child_name Patty}{font_0}よ､シャナン様の恋人でーす
<!-- lit: [POL] It is [Patty/Daisy], you know; Shannan-sama's lover, it is! -->
**Seliph:** {pause 16}{font_0}シャナンの･･･うそだろ
<!-- lit: Shannan's… that is a lie, right? -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あはっ､ばれた？
あたしね､盗賊だったけど
足をあらうことにしたの‖

だから解放軍に協力してあげる
<!-- lit: [CAS] Aha, found out? I, you know, was a thief, but I decided to wash my feet {idiom: quit crime}.
‖ So I will cooperate with the Liberation Army for you. -->
**Seliph:** {pause 16}{font_0}ええっ､きみがかい？
でもここは軍隊だから､あぶな⅛いよ
<!-- lit: Eh, is it you {familiar}? But this is armed forces, so it is dangerous, you know. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}あら､そんな事をいっていいの？
あなた達はお金な⅛いんでしょ
それじゃ戦えないわ‖

あたしがいればさ､
いくらでも稼いであげるのに
<!-- lit: Oh my, is it all right to say such a thing? {feminine} You {neutral} lot have no money, right? Then you cannot fight.
‖ If I am there, you know, I would earn any amount for you, though. -->
**Seliph:** {pause 16}{font_0}でも､盗むのはよくないよ
<!-- lit: But stealing is not good, you know. -->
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
<!-- lit: Seliph-sama knows nothing, I see. {feminine} The gold that the imperial soldiers hold is something forcibly taken from the people!
‖ Why is it wrong to try to get it back!
‖ I only want to give it back to everyone, though… -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･すまない､{child_name Patty}{wait_press}
<!-- lit: So it was that… I am sorry, [Patty/Daisy]. -->
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}ううん･･･シクシク･･･
<!-- lit: No… sniff, sniff… -->
**Seliph:** {pause 16}{child_name Patty}{font_0}､私たちに力をか⅛してほしい
<!-- lit: [Patty/Daisy], I want you to lend us your strength. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
{font_0}え､いいの？　･･･ホントに！？
<!-- lit: Eh, is it all right? … Really?! -->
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
<!-- lit: [POL] Seliph-sama! I will do my best, you know.
‖ Ah, that is right! As a token of becoming acquainted [HON], I will give [HON] you this sword. -->
**Seliph:** {pause 16}{font_0}これは･･･すごい剣だね
<!-- lit: This is… an amazing sword, isn't it. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty (or Daisy) -->
勇者の剣って言うの
セリス様に､あ･⅛げ･⅛る⅛♥
<!-- lit: It is called the hero's sword, you know. To Seliph-sama, I g-i-v-e it ♥ -->
{wait_press}

### Talk Ares-Seliph
<!-- trigger: Talk: Ares → Seliph -->
<!-- setting: EXT. — MAP, ARES AND SELIPH -->

#### `AresSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ares
@right Seliph
**Ares:** {font_0}おまえがセリスか･･･
<!-- lit: You {direct} are Seliph, huh… -->
**Seliph:** {pause 16}{font_0}きみは･･･？
<!-- lit: You {familiar}…? -->
{wait_press}
**Ares:** {scroll_all}
黒騎士アレス･･･だがおまえには
エルトシャンの子と言った方が
わかるだろう\
<!-- lit: The Black Knight Ares… but to you {direct}, saying "Eldigan's child" would probably be better understood. -->
**Seliph:** {pause 16}{font_0}え！？
･･･まさか､ノディオン王
エルトシャンの･･･！？{wait_press}
<!-- lit: Eh!? … Surely… King Eldigan of Nordion's…!? -->
**Ares:** {scroll_all}
{font_0}そうだ！
おまえの父に殺されたエルトシャンが､
わが父だ！‖

俺の母上は
シグルドをうらみ続けて死んだ･･･
おまえにはその悔しさがわかるか！\
<!-- lit: That is so! Eldigan, who was killed by your {direct} father, is my father!
‖ My Mother {-ue} died continuing to hold a grudge against Sigurd… Can you {direct} understand that bitterness?! -->
**Seliph:** {pause 16}{font_0}そうだったのか･･･
でもアレス､きみの父上と
わが父シグルドは親友だったんだ‖‖

不幸な結末にはなったけど
たがいにうらんでなどないはずだ
<!-- lit: So it was that… But, Ares, your {familiar} Father {-ue} and my father Sigurd were close friends.
‖ It became an unhappy ending, but they should not be resenting each other at all. -->
‖

**Ares:** {font_0}ばかな･･･
シグルドはわが父のかたき
俺はそう信じて生きてきた！\
<!-- lit: Nonsense… Sigurd is my father's enemy to be avenged. That is what I have believed, and lived! -->
**Seliph:** {pause 16}{font_0}アレス､少しだけ時間をくれ､
しばらくこの軍にとどまってほしい
そうすれば､ごかいもとけると思う‖‖

私は父上と同じように
エルトシャン王を尊敬しているんだ
アレス､頼む､わかってほしい‖
<!-- lit: Ares, give me just a little time, I want you to stay in this army for a while. If you do, I think the misunderstanding will be dispelled.
‖ I, just like my Father {-ue}, respect King Eldigan. Ares, I beg you, I want you to understand. -->

**Ares:** {font_0}セリス･･･わかった･･･
しばらく様子をみよう
‖

だが､もしおまえの言うことが
うそだとわかったら､そのときは覚悟しろ､
シグルドの代わりにおまえの命をもらう‖

いいな､セリス！
<!-- lit: Seliph… I understand… For a while, let us see how things are.
‖ But if what you {direct} say turns out to be a lie, then prepare yourself; in place of Sigurd, I will take your {direct} life.
‖ Got it, Seliph! -->
**Seliph:** {pause 16}{font_0}そのときはきみの好きにするといい
‖‖

アレス･･･きみとめぐり会えたことは､
父上たちが一番喜んでいると思う
私にはそんな気がしてならないんだ･･･{wait_press}
<!-- lit: In that case, you may do as you {familiar} like.
‖ Ares… that I met you {familiar}, I think the Fathers {-ue} are happiest about it. I cannot help but have that feeling… -->

### Talk Leif-Seliph
<!-- trigger: Talk: Leif → Seliph -->
<!-- setting: EXT. — MAP, LEIF AND SELIPH -->

#### `LeifSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Leif
@right Seliph
**Leif:** {font_0}セリス様､お目にかかれて光栄です
私は､レンスター王キュアンの子です
<!-- lit: [POL] Seliph-sama, it is an honour to be able to meet [HON] you. I am the child of Quan, King of Leinster. -->
**Seliph:** {pause 16}リーフ王子ですね､あえて良かった
ご無事でなによりです
<!-- lit: [POL] You are Prince Leif, aren't you; I am glad to have met you. Nothing is better than that you are safe [HON]. -->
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
<!-- lit: [POL] In the Battle of Belhalla, my father and mother fell through Thracia's treacherous attack,
‖ and my homeland Leinster too was occupied by the imperial army of Duke Bloom.
‖ I, helped by the knight Finn, while being sheltered in a village in the provinces, kept waiting for the day of the homeland's liberation to come.
‖ And, at last, that chance came, but… -->
**Seliph:** {pause 16}･･･王子とともに立ち上がった
多くの人達が､ブルーム王によって
殺されたとききました‖‖

私たちが
もう少し早く来ていればと思うと､
悔やまれてなりません‖
<!-- lit: [POL] … I heard that the many people who rose up together with the prince were killed by King Bloom.
‖ When I think that if we had come a little earlier, I cannot help but regret it. -->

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
<!-- lit: [POL] No, Seliph-sama, my strength was insufficient.
‖ But I too am the child of Quan, who was called the Knight of Njörun.
‖ [PLN] I want to go on living so as not to be ashamed before Father {-ue}.
‖ [POL] Please, add [HON] me to Seliph-sama's Liberation Army.
‖ In order to bring light back to Grannvale, I too, though lacking, want to be of strength [HON] to you. -->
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
<!-- lit: Thank you, Prince Leif.
‖ [POL] Our Fathers {-ue}, I have heard, were close friends who shared life and death.
‖ And your {neutral} Mother {-ue} is a person [HON] who corresponds to my aunt.
‖ But both [HON] of them lost their lives [HON] to help my Father {-ue}…
‖ Prince Leif, I am truly sorry. In place of Father {-ue}, I apologize. -->
‖

**Leif:** セリス様､
私は両親を誇りに思っています
そしてシグルド様を尊敬しています‖

憎いのはアルヴィス皇帝と､
あのトラバント王なのです！！
<!-- lit: [POL] Seliph-sama, I take pride in my parents. And I respect Sigurd-sama.
‖ What is hateful is Emperor Arvis, and that King Travant!! -->
**Seliph:** {pause 16}そのきもちは私も同じ･･･
‖‖

リーフ王子､私は父上たちの遺志を継ぎ
この世界に光を取り戻したい
どうか私に力をか⅛して下さい‖
<!-- lit: That feeling is the same for me…
‖ Prince Leif, I want to inherit our Fathers {-ue}'s dying will and bring light back to this world. [POL] Please lend me your strength. -->

**Leif:** はい！　セリス様！！
<!-- lit: Yes! Seliph-sama!! -->
{wait_press}

### Talk Diarmuid-Nanna; Tristan-Jeanne
<!-- trigger: Talk: Diarmuid → Nanna; Tristan → Jeanne -->
<!-- setting: EXT. — MAP, DIARMUID AND NANNA -->

#### `DiarmuidNannaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Diarmuid
@right Nanna
**Diarmuid:** {font_0}きみは･･･ナンナ？
<!-- lit: You {familiar} are… Nanna? -->
**Nanna:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: Yes, that is so, but you {neutral}? -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はデルムッド､
きみの兄だよ\
<!-- lit: Thank goodness! At last I could meet you! I am Diarmuid, your {familiar} elder brother. -->
**Nanna:** {pause 16}{font_0}えっ？　･･･まさか･･･
<!-- lit: Eh? … Surely… -->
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
<!-- lit: I too did not know until I was told by Lewyn-sama.
‖ In the previous war, we children fled to Isaach, but
‖ you, just born, went to Leinster together with Mother {-ue}, I hear [SAY]. -->
**Nanna:** {pause 16}{font_0}あなたが･･･おにいさま･･･
じゃ､お母さまは！？
<!-- lit: You {neutral}… are elder brother {-sama}… Then, Mother {-sama}!? -->
{wait_press}
**Diarmuid:** {scroll_all}
母上？
･･･ナンナ､それはどういうことだ？
<!-- lit: Mother {-ue}? … Nanna, what is the meaning of that? -->
**Nanna:** {pause 16}{font_0}わたしが三才になったとき
‖‖

お母さまは､デルムッド兄様を
迎えに行くと言われて
イザークへ旅立たれました‖

でも､それきり帰ってはこられなかった
わたしはずっと待っていたのに･･･
<!-- lit: When I turned three
‖ [POL] Mother {-sama}, saying [HON] that she would go to fetch elder brother {-sama} Diarmuid, set out [HON] for Isaach.
‖ [PLN] But that was all; she did not come back [HON]. I was waiting all along, though… -->
‖

**Diarmuid:** {font_0}でも､母上は来られていないぞ！
<!-- lit: But Mother {-ue} has not come [HON]! -->
**Nanna:** {pause 16}{font_0}そんな･･･では､お母さまは･･･
<!-- lit: Such… then, Mother {-sama}… -->
{wait_press}
**Diarmuid:** {scroll_all}
{font_0}イードは魔の砂漠だ
一人で行かれるなんてムチャだよ
<!-- lit: Aed is a desert of demons. For her to go [HON] alone is recklessness, you know. -->
**Nanna:** {pause 16}{font_0}ああ･･･ラケシス母さま･･･
<!-- lit: Ah… Mother Lachesis… -->
{wait_press}

#### `TristanJeanneTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Tristan
@right Jeanne
**Tristan:** {font_0}きみは･･･ジャンヌ？
<!-- lit: You {familiar} are… Jeanne? -->
**Jeanne:** {pause 16}{font_0}ええ､そうだけど､あなたは？
<!-- lit: Yes, that is so, but you {neutral}? -->
{wait_press}
**Tristan:** {scroll_all}
{font_0}よかった！　やっと会えた！
俺はトリスタン､きみの兄だ
<!-- lit: Thank goodness! At last I could meet you! I am Tristan, your {familiar} elder brother. -->
**Jeanne:** {pause 16}{font_0}えっ？　･･･まさか･･･うそでしょ！
<!-- lit: Eh? … Surely… you are lying, aren't you! -->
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
<!-- lit: It is no lie, you know. Our father was a knight of the Kingdom of Nordion.
‖ But he died in battle in the Augustrian upheaval, and we, who were little, were protected by Sigurd's army.
‖ After that, we fled to Isaach, but you went missing on the way. -->
**Jeanne:** {pause 16}{font_0}そうなの･･･それでわかったわ
養父は旅の商人だったし
私をイザークでひろったと言っていた{wait_press}
<!-- lit: Is that so… {feminine} So that explains it. My foster father was a travelling merchant, and he said he had picked me up in Isaach. -->
**Tristan:** {scroll_all}
{font_0}うん､たぶん迷子になった
きみを救ってくれたんだろうな
<!-- lit: Yeah, probably he saved you {familiar}, who had become a lost child, I suppose. -->
**Jeanne:** {pause 16}{font_0}でもその養父も帝国兵に殺された
フィンに助けられたのは
七才のときだったわ{wait_press}
<!-- lit: But that foster father too was killed by imperial soldiers. {feminine} It was when I was seven years old that I was saved by Finn. -->
**Tristan:** {scroll_all}
{font_0}そうか､苦労をさせてしまったな
ごめんよ､ジャンヌ･･･
<!-- lit: I see, I ended up making you go through hardship. I am sorry, Jeanne… -->
**Jeanne:** {pause 16}{font_0}ううん､いいのよ
私はうれしい､
だって私にも兄がいたんだもの‖‖

もうどこにも行かないでね､
トリスタン兄さん･･･
<!-- lit: No, it is all right. {feminine} I am glad, because I too had an elder brother, you see.
‖ Do not go anywhere anymore, will you, elder brother {-san} Tristan… -->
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
<!-- lit: Um… Seliph-sama… -->
**Seliph:** {pause 16}{font_0}うん？　･･･きみは？
<!-- lit: Hm? … You {familiar}? -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{child_name Tine}{font_0}です･･･{child_name Arthur}の妹の･･･
<!-- lit: [POL] It is [Tine/Linda]… [Arthur/Amid]'s younger sister… -->
**Seliph:** {pause 16}{font_0}ああ､きみが{child_name Tine}か
話はきいている
<!-- lit: Ah, you {familiar} are [Tine/Linda]. I have heard the story. -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}あの･･･ごめんなさい！
<!-- lit: Um… I am sorry! -->
**Seliph:** {pause 16}{font_0}いいよ､気にしなくても
ブルーム王はきみの伯父なんだし
敵対したのはしかたのないことさ{wait_press}
<!-- lit: It is fine, you need not mind. King Bloom is your uncle, after all, and that you became hostile was unavoidable. -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
許して下さるのですか？
<!-- lit: [POL] Will you forgive me [HON]? -->
**Seliph:** {pause 16}{font_0}もちろんだよ
きみは悪い人じゃない
<!-- lit: Of course. You {familiar} are not a bad person. -->
{wait_press}
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様はきいていたとおりの方ですね
わたし､もっと早くお会いしたかった
<!-- lit: [POL] Seliph-sama is a person [HON] just as I had heard. I wanted to meet [HON] you sooner. -->
**Seliph:** {pause 16}{font_0}ありがとう､{child_name Tine}
でも肉親と戦うのは辛いだろう
きみは無理をしないでいいからね{wait_press}
<!-- lit: Thank you, [Tine/Linda]. But fighting kin must be painful, surely. You {familiar} need not push yourself, you see. -->
**Tine:** {scroll_all}
<!-- speaker: Tine (or Linda) -->
{font_0}セリス様･･･
<!-- lit: Seliph-sama… -->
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
<!-- lit: [POL] You are Seliph-sama, aren't you. Pleased to meet you. -->
**Seliph:** {pause 16}{font_0}あっ･･･き､きみは･･･
<!-- lit: Ah… y-you {familiar}… -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
踊り子の{child_name Lene}です
<!-- lit: [POL] I am [Lene/Laylea], the dancer. -->
**Seliph:** {pause 16}{font_0}きみが･･･{child_name Lene}･･･
<!-- lit: You {familiar}… are [Lene/Laylea]… -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}あら､セリス様は
踊り子を見るのが初めてなんですか？
<!-- lit: [POL] Oh my, is it the first time Seliph-sama sees a dancer? -->
**Seliph:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yes… -->
{wait_press}
**Lene:** {scroll_all}
<!-- speaker: Lene (or Laylea) -->
{font_0}ふふっ､セリス様ったら･･･
<!-- lit: [amused] Seliph-sama, really… -->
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
<!-- lit: [POL] Yes, Father {-sama}. As for me, there is no need for worry [HON]. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえは相変わらず⅛気が強いな
ますますラケシスににてくる
<!-- lit: You {direct} are as strong-willed as ever. You resemble Lachesis more and more. -->
**Nanna:** {pause 16}{font_0}お父さまは､お母さまを
愛していらっしゃったのでしょう
どうして一人で行かせてしまったのです！{wait_press}
<!-- lit: [POL] Father {-sama}, you loved [HON] Mother {-sama}, did you not. Why did you end up letting her go alone! -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ラケシスがイザークに行った事か･･･
もうそれは言うな
‖

子供と言えども夫婦の事には
立ち入ってほしくない
<!-- lit: That Lachesis went to Isaach, is it… Do not speak of it anymore.
‖ Even though you are a child, I do not want you to step into the affairs of a married couple. -->
**Nanna:** {pause 16}{font_0}でも･･･
<!-- lit: But… -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}おまえにもいずれわかる時がくる
大人になればな･･･
<!-- lit: A time will come when you {direct} too understand, in due course. When you become an adult… -->
{wait_press}

#### `FinnLanaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Lana
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！･･･きみは･･･！？
<!-- lit: ! … You {familiar} are…!? -->
**Lana:** {pause 16}{font_0}えっ､わたしはラナですが･･･
あなたはフィン様ですね
<!-- lit: [POL] Eh, I am Lana, but… you {neutral} are Finn-sama, aren't you. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}きみは･･･
<!-- lit: You {familiar}… -->
**Lana:** {pause 16}{font_0}どうされたのですか？
そんなに見つめられては困ります
<!-- lit: [POL] What is the matter [HON]? To be stared at so much, I am troubled. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: No… I am sorry… because you resembled a certain person too much… -->
**Lana:** {pause 16}{font_0}えっ？　わたしが･･･
<!-- lit: Eh? Me… -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}･･･恥ずか⅛しい話だが､
私が昔､愛した人に､きみはそっくりだ
<!-- lit: … It is an embarrassing story, but to a person I loved long ago, you {familiar} are the spitting image. -->
**Lana:** {pause 16}{font_0}あなたの恋人だった方ですか？
<!-- lit: [POL] Was that person [HON] your {neutral} lover? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ･･･
だが戦争で生き別れてしまった
ずっと捜しているのだが･･･\
<!-- lit: Yes… But in the war we ended up parted though alive. I have been searching all along, but… -->
**Lana:** {pause 16}{font_0}そう･･･お可哀想に･･･
それで､おなまえは･･･？
<!-- lit: I see… how pitiable [HON]… And so, her name [HON]…? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}エーディン･･･
きみにそっくりの美しい人だった･･･
<!-- lit: Edain… She was a beautiful person exactly like you {familiar}… -->
**Lana:** {pause 16}{font_0}エーディン！？　･･･お母さま･･･！？
<!-- lit: Edain!? … Mother {-sama}…!? -->
{wait_press}

#### `FinnLarceiTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Larcei
<!-- speaker: Finn -->
**AdultFinn:** {font_0}！　･･･きみは･･･！？
<!-- lit: ! … You {familiar} are…!? -->
**Larcei:** {pause 16}{font_0}えっ？　私はラクチェだが･･･
<!-- lit: Eh? I am Larcei, but… -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ま､まさか･･･
<!-- lit: S-surely not… -->
**Larcei:** {pause 16}{font_0}どうか⅛したのか？
そんなに見つめられては困る
<!-- lit: Has something happened? To be stared at so, I am troubled. -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}いや･･･すまない･･･ある人に
あまりに､にていたものだから･･･
<!-- lit: No… I am sorry… because you resembled a certain person too much… -->
**Larcei:** {pause 16}{font_0}えっ？　私が･･･？
<!-- lit: Eh? Me…? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}うむ･･･恥ずか⅛しい話だが
私が昔､愛した人に､きみはそっくりだ
<!-- lit: Mm… it is an embarrassing story, but to a person I loved long ago, you {familiar} are the spitting image. -->
**Larcei:** {pause 16}{font_0}あなたの恋人だったのか？
<!-- lit: Was she your {neutral} lover? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}ああ､だが戦争で生き別れてしまった
ずっと捜しているのだが･･･
<!-- lit: Yes, but in the war we ended up parted though alive. I have been searching all along, but… -->
**Larcei:** {pause 16}{font_0}そうか､気の毒な事だな･･･
それで､なまえは･･･？
<!-- lit: I see, that is a pitiable matter… And so, the name…? -->
{wait_press}
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}アイラ･･･
きみにそっくりの美しい人だった･･･
<!-- lit: Ayra… She was a beautiful person exactly like you {familiar}… -->
**Larcei:** {pause 16}{font_0}なに､アイラだと！？
･･･ま､まさか･･･
<!-- lit: What, Ayra, you say!? … S-surely not… -->
{wait_press}

### The Dahna Army Speaks
<!-- trigger: Talk: anyone → Dahna gate soldier; once -->

#### `DahnaArmyTalk`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Soldier2
{font_0}ブラムセル様の命令で
ここを通らせる訳にはいかん
早々に立ち去るがいい{wait_press}
<!-- lit: By Bramsel-sama's orders, we cannot let you pass through here. It would be good to leave promptly. -->

### Talk Daisy-Shannan: Adjacent
<!-- trigger: Daisy next to Shannan; once -->

#### `DaisyShannanAdjacent`
<!-- box: DIALOGUE (224px, 3 rows) -->

{left}{open_box}
@right Shannan
<!-- speaker: Daisy -->
{left}{font_0}だぁ～れだ？
<!-- lit: Who~ is it? -->
**Shannan:** {pause 16}{font_0}うっ！
<!-- lit: [groan] Ugh! -->
{wait_press}{left}{scroll_all}

<!-- speaker: Daisy -->
{load_portrait PortraitDaisy}{font_0}ははっ！
シャナン様ったらビックリしてる～
<!-- lit: [CAS] Haha! Shannan-sama, really, is startled~ -->
**Shannan:** {pause 16}{font_0}デ､デイジー！
ふー､あやうく
お前を殺すところだった･･･‖‖

冗談はよせ！
<!-- lit: D-Daisy! Whew, I was about to kill you {direct}…
‖ Stop the joking! -->
‖

**Daisy:** {font_0}だって～､わたし弱くて戦えないから
ひまなんだも～ん
<!-- lit: [CAS] But~, since I am weak and cannot fight, I am idle, you see~ -->
**Shannan:** {pause 16}{font_0}だったら俺が剣術を教えてやる
時間がないから本格的には無理だが
少しはマシになるはずだ{wait_press}
<!-- lit: In that case, I will teach you swordsmanship. Since there is no time, doing it in earnest is impossible, but you should become a little better. -->
**Daisy:** {scroll_all}
{font_0}きゃ～！　うれしぃ～！
シャナン様の個人授業なんて！
<!-- lit: Kyaa~! I am so happy~! Shannan-sama's private lessons, of all things! -->
**Shannan:** {pause 16}{font_0}まじめにしなければ教えないぞ
<!-- lit: If you do not do it seriously, I will not teach you, you know. -->
{wait_press}
**Daisy:** {scroll_all}
{font_0}は～い♥　真剣にやりま～す♥
<!-- lit: [POL] Yeees ♥ I will do it in earnest ♥ -->
**Shannan:** {pause 16}･･････
よし！　じゃあまずは､かまえからだ
おいっ､きいてるのか！{wait_press}
<!-- lit: … Good! Well then, first it begins with the stance. [CAS] Hey, are you listening?! -->
**Daisy:** {scroll_all}
{font_0}うっとり♥
<!-- lit: Entranced ♥ -->
{wait_press}

### Talk Dalvin-Tristan: Adjacent
<!-- trigger: Within 1 tile: Dalvin and Tristan; after Mergen is seized; if both are below level 11 and armed; once -->

#### `DalvinTristanAdjacent1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Dalvin
@right Tristan
**Dalvin:** {font_0}おいっトリスタン､ちょっときいてくれよ
<!-- lit: Hey, Tristan, listen to me for a bit. -->
**Tristan:** {pause 16}{font_0}なんだロドルバンか､何か用か？
<!-- lit: What, it is Dalvin; do you have some business? -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}なんだはないだろ､なんだは！
‖

まぁいいや､ところでさぁ
俺達って､けっこう
セリス様の足をひっぱってないか？\
<!-- lit: [CAS] There should be no "what", "what"!
‖ Well, whatever, by the way, you know, aren't we, quite a lot, pulling Seliph-sama's leg {idiom: hindering}? -->
**Tristan:** {pause 20}俺達？　もしか⅛して俺も入ってるのか？
冗談はよしてくれ
俺は立派に役にたってるゼ{wait_press}
<!-- lit: [CAS] "We"? Could it be that I am included too? Please stop the joking. I am splendidly being useful, you know. -->
**Dalvin:** {scroll_all}
{font_0}なにおぅ､
じゃあお前､今まで何やったんだ？
言ってみろよ！\
<!-- lit: [CAS] What?! Then you {direct}, what have you done until now? Try saying it! -->
**Tristan:** {pause 16}{font_0}えっ､それはだな･･･えーっと･･･
<!-- lit: Eh, that is, well… umm… -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}それみろ､
{pause 15}思いださなきゃいけないって事は
大した事やってねえって証拠だろ？\
<!-- lit: [CAS] Look at that, that you have to remember is proof that you have not done anything big, right? -->
**Tristan:** {pause 16}{font_0}わかったよ､認めるよ！
･･･で､俺にどうしろって言うんだ
<!-- lit: I get it, I admit it! … So, what are you telling me to do? -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}ちょっとニ人で剣の修行をしないか？
{pause 20}俺だって本当はやなんだぜ
お前なんかとやるのは‖

でも､しょうがないだろ､
俺は前線で戦いたいんだ！
城の守備なんてまっぴらだ！\
<!-- lit: [CAS] Won't the two of us do a little sword training? Even I really hate it, you know, doing it with the likes of you {direct}.
‖ But, it can't be helped, right? I want to fight on the front lines! Something like guarding the castle, I'll have none of it! -->
**Tristan:** {pause 16}{font_0}お前はものの頼み方も知らんのか
イヤイヤやるなら俺はやらんぞ
<!-- lit: Don't you {direct} even know how to ask a favor? If you're doing it reluctantly, I won't do it. -->
{wait_press}
**Dalvin:** {scroll_all}
{font_0}わ､わかったよ
‖

お･ね･が･い･し･ま･す
あ･い･て･に･な･っ･て･く･だ･さ･い
{pause 15}これでいいだろ！\
<!-- lit: A-all right.
‖ [POL] Please, be my opponent. {enunciated syllable by syllable} [CAS] This is good enough, right! -->
**Tristan:** {pause 16}{font_0}いちいち､一言多い奴だな
まあいいさ､俺の強さがわかれば
そんな口はきけなくなる‖‖

じゃあ､さっそくいくぞ！
<!-- lit: You're a guy who always has one word too many. Well, fine, once you understand my strength, you won't be able to talk like that.
‖ Well then, here I go right away! -->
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
<!-- lit: Hah! -->
{wait_press}

## Events

### Ares Visits Dahna
<!-- trigger: Enters castle: Ares at Dahna; once -->

#### `AresDahnaVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Ares
{child_name Lene}{font_0}！　どこだ！　どこにいる！！
‖
<!-- lit: [Lene/Laylea]! Where are you! Where are you!! -->

@left Lene
アレス･･･
<!-- lit: Ares… -->
**Ares:** {pause 16}あっ､{child_name Lene}！　大丈夫なのか！
‖‖
<!-- lit: Ah, [Lene/Laylea]! Are you all right! -->

**Lene:** あんまり大丈夫じゃない･･･
でも､解放軍の人が助けてくれたの
アレス､戻ってきてくれたんだ･･･\
<!-- lit: [CAS] Not really all right… But, the people of the Liberation Army saved me. {feminine} Ares, you came back for me… -->
**Ares:** {pause 16}すまない･･･俺は･･･バカだった･･･
{child_name Lene}の言うこともきかずに､
おまえをこんなめに･･･‖‖
<!-- lit: I'm sorry… I… was a fool… Without even listening to what [Lene/Laylea] said, you {direct} into a plight like this… -->

**Lene:** いいの･･･もう･･･
アレス､戻ってくれたから･･･
<!-- lit: It's fine… now… {feminine} Ares, because you came back for me… -->
**Ares:** {pause 16}俺は･･･もう二度と･･･
‖‖
<!-- lit: I… never again… -->

**Lene:** ･･･あたしももう､生意気言わない
だからアレス､
もうどこにも行かないでね{wait_press}
<!-- lit: [CAS] …I won't say cheeky things anymore either. So Ares, don't go anywhere anymore, okay? -->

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
<!-- lit: [POL] We cannot endure the Empire's rule any longer. Please save [HON] us… -->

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
<!-- lit: King Bloom is Duke Reptor's son, you see, and after the previous war, he conquered this region.
‖ However, his {contempt} rule was terrible… On top of that, lately he is even trying to take away the children.
‖ We cannot bear it anymore! -->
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
<!-- lit: King Bloom, with Queen Hilda, has two children named Ishtar and Ishtore.
‖ Ishtar as the lord of Munster, and Ishtore as the lord of Mergen, are aiding Bloom, but
‖ unlike their parents, they are [ARC] quite fine young people. I think you will eventually have to [ARC] fight them, but be careful [ARC]. {old-man speech} -->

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
<!-- lit: Among Bloom's underlings, the frightening ones are the three sisters Banba, Fotla, and Eriu, and the mage [Tine/Linda],
‖ only, [Tine/Linda], though Bloom's niece, is a kind girl, you see.
‖ Even up to now, time and again, she has helped us. {old-man speech} That girl alone, somehow… -->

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
<!-- lit: [CAS] I am waiting for my lover who went to war. {feminine} [amused] You {neutral} also have someone you like, don't you? You are fighting for that person…
‖ Because I am not strong like you {neutral}, I can only wait… -->
‖

そうだ､あなたにいいものをあげるわ
これは魔法防御が上がる聖なる剣
‖

これを装備して
わたしの分までがんばってね
<!-- lit: That's right, I'll give you {neutral} something good. {feminine} This is a sacred sword that raises magic defense.
‖ Equip this and do your best for my share too, okay? -->
**Laylea:** {pause 16}{font_0}ありがとう､大切にするわ
あなた､名前はなんていうの？
<!-- lit: Thank you, I'll treasure it. {feminine} You {neutral}, what is your name? -->
{wait_press}
**Anna:** {scroll_all}
{font_0}わたし？
わたしはアンナ､
恋人はジェイクっていうの‖

もし出会ったら
アンナが心配してたって言ってね
<!-- lit: [CAS] Me? I am Anna, and my lover is called Jake. {feminine}
‖ If you happen to meet him, tell him that Anna was worried, okay? -->
**Laylea:** {pause 16}{font_0}ジェイク･･･？
<!-- lit: Jake…? -->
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
<!-- lit: [CAS] The lord of Dahna, Count Bramsel, is just the worst {slangy}!
‖ Even though he bows and scrapes to Grannvale's government officials, in front of us he puts on the airs of a king. {feminine} -->

<!-- speaker: Young Woman -->
あんなイヤミ⅛でやらしい男､
はやいとこ､
片付けちゃってほしいわよ､ふん！‖
<!-- lit: [CAS] A nasty, sleazy man like that, I want you to quickly dispose of him, [scornful]! {feminine} -->

{close_box}{unload_portrait}{pause 32}\
@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}じゃがの､
ブラムセルに雇われている
傭兵騎士団は手強いぞ‖

中でもアレスという男は恐ろしい
<!-- lit: However [ARC], you know, the sellsword knightly order hired by Bramsel is formidable. {old-man speech}
‖ Above all, a man called Ares is fearsome. -->
‖

<!-- speaker: Old Man -->
まだ若い騎士だが､
ミストルティンと呼ばれる魔剣を
もっておってな‖

子供の頃､傭兵隊長のジャバ⅛ローに
ひろわれたらしいが､
今では奴の腹心なのじゃ‖
<!-- lit: He is still a young knight, but he possesses [ARC] a demon sword called Mystletainn, you see.
‖ As a child, it seems he was picked up by the sellsword captain Javarro [SAY], but by now he is [ARC] his {contempt} confidant. {old-man speech} -->

<!-- speaker: Old Man -->
まともに戦っては勝ち目はないぞ
‖

だからと言うわけではないが､
おまえにこのシールドリングをやろう
少しは役に立つじゃろう､ほっほっほー{wait_press}
<!-- lit: Fighting him head-on, there is no chance of winning.
‖ Not that I am saying it is because of that, but I will give you {direct} this Shield Ring. It will likely [ARC] be of a little use, [gloating] {old-man chuckle}. -->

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
<!-- lit: Ah, the Liberation Army… Prince Leif has finally risen up [HON]…
‖ [POL] Quan-sama… Ethlyn-sama… please rejoice [HON]… -->
‖

<!-- speaker: Old Woman -->
あなたさまに
このスピードリングを差し上げます
どうかお持ち下さいませ{wait_press}
<!-- lit: [POL] To you {deferential} [HON], I offer [HON] this Speed Ring. Please take [HON] it with you. {very polite} -->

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
<!-- lit: What, you {contempt} are Ares?! Curse you, you betrayed me!! -->
**Ares:** {pause 16}{font_0}ブラムセル！
{child_name Lene}を返せ！！
<!-- lit: Bramsel! Give [Lene/Laylea] back!! -->
{wait_press}
**Bramsel:** {scroll_all}
{font_0}もう､おそいわ！
あの女はいまごろ･･･ふふふ･･･
<!-- lit: It is already too late! That woman, by now… [smug]… -->
**Ares:** {pause 16}{font_0}き､きさま！　･･･許さん！！
<!-- lit: Y-you {contempt}! …I won't forgive you!! -->
{wait_press}

### Battle Ares-Javarro
<!-- trigger: Combat: Ares vs Javarro -->

#### `AresJavarroBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Javarro
@right Ares
**Javarro:** {font_0}アレス！　この恩知らずめ！！
ただではおかんぞ！
<!-- lit: [RUD] Ares! You ingrate!! I won't let you off lightly! -->
**Ares:** {pause 16}{font_0}あんたには愛想がつきた
悪いが死んでもらう･･･
<!-- lit: I am fed up with you {blunt}. Sorry, but I will have you die… -->
{wait_press}

### Battle Banba: Triangle Attack
<!-- trigger: Combat: Banba lands a triangle attack -->

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}フェトラ､エリウ､いくわよ！
トライアングルアターック！！
{pause 200}\
<!-- lit: Fotla, Eriu, here we go! {feminine} Triangle Attack!! -->

### Battle Arthur-Tine
<!-- trigger: Combat: Arthur vs Tine -->

#### `ArthurAmid_TineLindaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Tine
@right Arthur
**Tine:** {font_0}ごめんなさい･･･
戦いたくはないのだけど･･･
<!-- lit: I'm sorry… I do not want to fight, but… {feminine} -->
**Arthur:** {pause 16}{font_0}あっ､待ってくれ！
きみはもしや･･･
{wait_press}
<!-- lit: Ah, wait! Could you {familiar} possibly be… -->

### Battle Arthur-Bloom
<!-- trigger: Combat: Arthur vs Bloom -->

#### `ArthurAmid_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Arthur
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}なに？　･･･お､おまえは･･･
<!-- lit: What? …Y-you {direct} are… -->
**Arthur:** {pause 16}{font_0}ブルーム､俺はこの日を待っていた！
わが母上と妹を奪ったうらみ
今こそ思い知いしれ！！{wait_press}
<!-- lit: Bloom, I have been waiting for this day! The grudge for stealing my [ARC] Mother {-ue} and younger sister, feel it now!! -->
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}くっ､ほざけ小僧！
おまえなどにわしが倒せるものか！
{wait_press}
<!-- lit: [RUD] [gritted] Prattle on, brat! As if the likes of you {direct} could defeat me [ARC]! -->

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
<!-- lit: What?! Curse Javarro, bungling it [ARC]!
‖ Dahna is mine [ARC]; I will not hand it over to anyone! -->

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
<!-- lit: [smug]… You miserable whelps. As long as I have this Mjolnir, I do not fear the likes of you {contempt} lot! -->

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
<!-- lit: Banba, Fotla, here we go! {feminine} Triangle Attack!! -->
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
<!-- lit: Banba, Eriu, here we go! {feminine} Triangle Attack!! -->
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
<!-- lit: Oh-ho, you {direct} are Quan's little whelp, aren't you. So you were still alive [ARC]? -->
**Leif:** {pause 16}{font_0}ブルーム王､わが民を苦しめた罪､
その死をもってつぐなってもらうぞ
<!-- lit: King Bloom, the sin of tormenting my [ARC] people, I will have you atone for it with your death! -->
{wait_press}
**BloomCh07:** {scroll_all}
<!-- speaker: Bloom -->
{font_0}ふんっ､バカめ！
死ぬのはおまえの方だ！！
<!-- lit: [RUD] [scornful] You fool! The one who dies is you {direct}!! -->
{wait_press}

### Battle Kutuzov
<!-- trigger: Combat: Kutuzov vs anyone -->

#### `KutuzovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueKutuzov
反乱軍め･･･
神聖なイード神殿を
汚しおって！‖
<!-- lit: Curse the rebel army… Defiling [ARC] the sacred god-hall of Aed! -->

おのれ､暗黒魔法で
ほうむりさってくれるわ！{wait_press}
<!-- lit: Curse you, with dark magic I will bury you away! -->

### Battle Liza
<!-- trigger: Combat: Liza vs anyone -->

#### `LizaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueLiza
反乱軍か･･･残念だが､
お前達の進軍もここまでだ
<!-- lit: The rebel army, huh… It is a pity, but your {direct, plural} march too ends here. -->
‖

このライザがいる限り､
メルゲン城には行かせないよ
<!-- lit: As long as I, Liza, am here, I will not let you go to Mergen Castle. -->
{wait_press}

### Battle Javarro
<!-- trigger: Combat: Javarro vs anyone -->

#### `JavarroBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueJavarro
{font_0}フッ･･･これまでだな
死ね！
<!-- lit: [wry]… This is as far as it goes. Die! -->
{wait_press}

### Battle Tine
<!-- trigger: Combat: Tine vs anyone -->

#### `TineLinda_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Tine
{font_0}ごめんなさい･･･
<!-- lit: I'm sorry… -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is alive -->

#### `IshtoreBattleQuoteLizaAlive`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueIshtore
{font_0}フッ､よくここまでこれたな
ほめてやろう
<!-- lit: [wry] You did well to make it this far. I will praise you. -->
{wait_press}

### Battle Ishtore
<!-- trigger: Combat: Ishtore vs anyone; if Liza is dead -->

#### `IshtoreBattleQuoteLizaDead`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueIshtore
{font_0}きさまら･･･
よくもライザを･･･
ゆるさん！{wait_press}
<!-- lit: You {contempt} lot… How dare you, to Liza… I won't forgive you! -->

### Battle Tine-Bloom
<!-- trigger: Combat: Tine vs Bloom -->

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
<!-- speaker: Bloom -->
**BloomCh07:** {font_0}おまえは{child_name Tine}！？
わ､わしを裏切るのか･･･
<!-- lit: You {direct} are [Tine/Linda]?! You are betraying m-me [ARC]… -->
**Tine:** {pause 16}{font_0}ごめんなさい､伯父様･･･
<!-- lit: I'm sorry, Uncle {-sama}… -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Banba
<!-- trigger: Defeated: Banba -->

#### `DeathQuote/Gen2EnemyNPC/BanbaCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Banba
{font_0}ち､ここはひとまず退却だな
<!-- lit: [annoyed] Here, for now, it is a retreat. -->
{pause 200}\

### Death Bloom
<!-- trigger: Defeated: Bloom -->

#### `DeathQuote/Gen2EnemyNPC/BloomCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}くっ､なんということだ･･･
やむをえん･･･ひとまず
コノートに退却だ･･･{pause 200}\
<!-- lit: [gritted] What a thing… It cannot be helped… For now, a retreat to Connacht… -->

### Death Bramsel
<!-- trigger: Defeated: Bramsel -->

#### `DeathQuote/Gen2EnemyNPC/Bramsel`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueBramsel
{font_0}うう･･･
ダーナはワシのものだ
･･･ワシのものだ･･･{pause 200}\
<!-- lit: [groan]… Dahna is mine [ARC]… mine [ARC]… -->

### Death Eriu
<!-- trigger: Defeated: Eriu -->

#### `DeathQuote/Gen2EnemyNPC/EriuCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}ち､ここはひとまず退却だな
<!-- lit: [annoyed] Here, for now, it is a retreat. -->
{pause 200}\

### Death Fotla
<!-- trigger: Defeated: Fotla -->

#### `DeathQuote/Gen2EnemyNPC/FotlaCh07`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}ち､ここはひとまず退却だな
<!-- lit: [annoyed] Here, for now, it is a retreat. -->
{pause 200}\

### Death Ishtore: If Liza Is Dead
<!-- trigger: Defeated: Ishtore; if Liza is dead -->

#### `DeathQuote/Gen2EnemyNPC/IshtoreLizaDead`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueIshtore
{font_0}ライザ･･･俺は･･･
<!-- lit: Liza… I… -->
{pause 200}\

### Death Javarro
<!-- trigger: Defeated: Javarro -->

#### `DeathQuote/Gen2EnemyNPC/Javarro`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueJavarro
{font_0}くそっ･･･アレスめ･･･
<!-- lit: [RUD] Damn it… curse Ares… -->
{pause 200}\

### Death Kutuzov
<!-- trigger: Defeated: Kutuzov (on foot or on Fenrir) -->

#### `DeathQuote/Gen2EnemyNPC/Kutuzov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueKutuzov
{font_0}ロプト帝国に･･･
栄光あれ･･･
<!-- lit: To the Loptyr Empire… may there be glory [ARC]… -->
{pause 200}\

### Death Liza
<!-- trigger: Defeated: Liza -->

#### `DeathQuote/Gen2EnemyNPC/Liza`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueLiza
{font_0}ああ､イシュトー様･･･
<!-- lit: Ah, Ishtore-sama… -->
{wait_press}
