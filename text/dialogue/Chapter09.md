# Chapter 9

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: WORLD MAP -->
<!-- direction: Fade in on the map; the camera pans southeast to Thracia. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Seliph's portrait fades in, and fades out as the box ends. -->
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [176, 64]}北半島を解放したセリスたちは
ミーズの城を前進基地として､‖

今後の進むべき道をもさくしていた｡
<!-- lit: Seliph and his company, having liberated the northern peninsula, were groping for the road they should take from here on, with Meath Castle as a forward base. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: **Thracia lights up** as the first box ends. -->
{font_0}ミーズ城から先は険しい山々が連なる
竜騎士の国､トラキアである｡{wm_highlight WMH_Thracia}‖
<!-- lit: Beyond Meath Castle is Thracia, the land of the dragon knights, where steep mountains run on one after another. -->

<!-- direction: Travant's portrait fades in. -->
{font_0}トラキア王トラバントは
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot2, [176, 64]}{font_0}アルヴィス皇帝と結び､‖

グランベル帝国の唯一の同盟者として
この辺境の地を統治していた｡{wait_press}{wm_clear_highlight}{wm_fade_out_portrait WM_PortraitSlot2}{pause 30}{scroll}
<!-- lit: Travant, king of Thracia, allied with Emperor Arvis and was governing this remote land as the one ally of the Grannvale Empire. -->

<!-- direction: The camera pans south. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: The portraits of Arion and Altena fade in as they are named, then Hannibal's, Distler's and Judah's, each with his castle. -->
{font_0}そして､王都トラキアには二人の子供
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueArion}{wm_fade_in_portrait WM_PortraitSlot1, [176, 16]}アリオーン王子とアルテナ王女を､{wm_load_portrait WM_PortraitSlot2, PortraitAltena}{wm_fade_in_portrait WM_PortraitSlot2, [160, 88]}‖

{font_0}カパトギア城にはトラキアの盾との
異名を持つ名将ハンニバルを､{wm_load_portrait WM_PortraitSlot3, PortraitHannibal}{wm_fade_in_portrait WM_PortraitSlot3, [96, 52]}‖

{font_0}ルテキア城には王の腹心である
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueDistler}{wm_fade_in_portrait WM_PortraitSlot4, [16, 8]}{font_0}ディスラー将軍を､‖

グルティア城には帝国より派遣された
{wm_load_portrait WM_PortraitSlot5, PortraitDialogueJudah1}{wm_fade_in_portrait WM_PortraitSlot5, [24, 96]}暗黒教団のジュダ司教を配して､‖

解放軍との全面対決を
準備していたのである｡‖
<!-- lit: And so: in the royal capital Thracia, the two children, Prince Arion and Princess Altena; in Cappadocia Castle, the famed general Hannibal, who bears the nickname "Shield of Thracia"; in Lutetia Castle, General Distler, the king's confidant; in Galatia Castle, Bishop Judah of the Dark Church, dispatched from the Empire: [he] posted them, and was preparing for an all-out confrontation with the Liberation Army. -->

トラキアの人々はセリスたちを
侵略者と恐れ､‖

みずから武器を取って戦おうとしていた｡
<!-- lit: The people of Thracia feared Seliph and his company as invaders and were about to take up weapons of their own accord and fight. -->
‖

この戦いに正義はあるのか？
誰のためにわれらは戦うのか？‖
<!-- lit: Is there justice in this war? For whom do we fight? -->

<!-- direction: All five portraits fade out at the end. -->
それは､セリスたちにとって
初めての試練であった･･･｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: That was, for Seliph and the others, their first trial. -->

## The Opening: Travant's Tour of the Thracian Castles
<!-- act: Lutetia -->
<!-- trigger: Chapter start -->

### Thracia: Altena Is Rebuked
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Altena on the right; Travant on the left, Arion on the right. -->

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Altena
**Travant:** {font_0}アルテナ！　どうしたというのだ！
なぜマンスターを攻撃しなかった！？
<!-- lit: Altena! What is the meaning of this! Why did you not attack Munster!? -->
**Altena:** {pause 16}父上･･･ですが･･･
<!-- lit: Father... but... -->
{wait_press}
**Travant:** {scroll_all}
いいわけなどききたくないわ！
アルテナ､わしを見くびるなよ
‖

おまえは女でありながらも武技にひいで
アリオーンと共にわしの手足として
働いてくれるものと期待しておった‖

ところがどうだ､
わしの命令を無視し､部下だけを失って
のこのこと帰ってくるとは､‖

まったく･･･失望したぞ
<!-- lit: I don't want to hear excuses! Altena, don't underestimate me. Though you are a woman, you excel in martial skill, and I expected you to work, together with Arion, as my hands and feet. But what is this? You ignore my orders, lose only your subordinates, and come back sheepishly... I am truly disappointed. -->
**Altena:** {pause 16}申し訳ありません､ですが､父上！
他国の民をしいたげて
豊かになることが､‖‖

トラキアの民にとって
幸せといえるのですか､
父上のなさりようは､あまりにも･･･‖
<!-- lit: I'm very sorry, but, Father! Is becoming rich by oppressing the people of other countries something that can be called happiness for the people of Thracia? Father's way of doing things is far too... -->

{left}{close_box}{unload_portrait}
@left Arion
<!-- speaker: Arion (to Altena) -->
だまれ､アルテナ　
おまえなどが口を挟むことではない
今はだまって､父上に従え！‖
<!-- lit: Be silent, Altena. It's not for the likes of you to cut in. For now, be silent and obey Father! -->

{right}{close_box}{unload_portrait}
@right Travant
<!-- speaker: Arion (to Travant) -->
**Arion:** 父上､アルテナはまだ若い
実戦を前にして
気がたかぶっているのでしょう‖

今回だけは､どうか許してやって下さい
<!-- lit: Father, Altena is still young. Facing real battle, she is probably worked up. Please, just this once, forgive her. -->
**Travant:** {pause 16}アリオーン､
お前がそうやってあまやかすから､
アルテナがつけ上がるのだ‖‖
<!-- lit: Arion, it is because you spoil her like that that Altena gets above herself. -->

<!-- direction: Altena's portrait now appears at the left (a speaker change: Arion's box is replaced by Altena's). -->
<!-- speaker: Travant (to Altena) -->
アルテナ､{left}{close_box}{unload_portrait}
@left Altena
**Travant:** もう一度だけチャンスをやる
竜騎士団を率いて
ミーズを取り戻してこい‖

今度失敗すれば､娘とて容赦はせぬぞ
わかったか！
<!-- lit: Altena, I'll give you one more chance. Lead the dragon-knight corps and go take back Meath. If you fail this time, I won't spare you even though you are my daughter. Understood!? -->
‖

**Altena:** はい･････
<!-- lit: Yes... -->
{wait_press}

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Arion
<!-- direction: Travant on the left and Arion on the right. -->
**Travant:** {font_0}ふっ､血とは恐ろしいものよ･･･
あいつは､わしをきらっておる･･･
<!-- lit: Hm, blood is a fearsome thing... That one hates me. -->
**Arion:** {pause 16}父上､アルテナはまだ子供なのです
父上にあまえて､
感情のままに憎まれ口を･･･{wait_press}
<!-- lit: Father, Altena is still a child. Leaning on you, she just spits out hateful talk as her feelings take her... -->
**Travant:** {scroll_all}
もうよい･･･私はカパトギア城へ行く
ハンニバルの奴め､
私のやり方が不服のようだ‖

奴が裏切らないように､
手をうっておかねばならぬ
<!-- lit: Enough... I shall go to Cappadocia Castle. That Hannibal seems dissatisfied with my way of doing things. I must put a hand on him so that he does not betray me. -->
‖

{close_box}{unload_portrait}
**Arion:** {pause 32}･･･父上はおびえられている･･･
いったい､どうされたというのだ･･･
<!-- lit: ...Father is afraid. What on earth is the matter with him... -->
{wait_press}

### Cappadocia: Hannibal's Son Is Taken Hostage
<!-- setting: INT. KAPATHOGIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Hannibal on the right. At the child's entrance the left box is closed and the child's portrait loads on the left; Travant then replaces it. -->

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Hannibal
**Travant:** {font_0}ハンニバル将軍､
反乱軍がミーズ城を占拠した
すでにアルテナが攻撃に向かっている‖

お前も装甲騎士団を出撃させろ
<!-- lit: General Hannibal, the rebel army has occupied Meath Castle. Altena has already gone to attack. You too, send out your armoured knight corps. -->
**Hannibal:** {pause 16}陛下､何度も申し上げているように
この戦いは無意味です
‖‖

解放軍とは休戦し､
今は国力をたくわえるべきです
‖

帝国と手を組むなどもってのほか
それでは民を敵に回すことになります
<!-- lit: Your Majesty, as I have said many times, this battle is meaningless. We should make a truce with the Liberation Army and build up the nation's strength now. To join hands with the Empire is out of the question. It would turn the people against us. -->
‖

**Travant:** ねぼけたことを言うな！
奴らは､わが部下を殺し､
ミーズ城を奪ったのだぞ！‖

いまさら休戦などできるものか！
<!-- lit: Don't talk drowsy nonsense! They killed my subordinates and took Meath Castle! How could we make a truce now! -->
**Hannibal:** {pause 16}そうですか･･･いたしかたありませんな
<!-- lit: Is that so... then it can't be helped. -->
{wait_press}
**Travant:** {scroll_all}
裏切るつもりではあるまいな､
ハンニバル
<!-- lit: You don't intend to betray me, do you, Hannibal? -->
**Hannibal:** {pause 16}私も多少は名の知れた武人だ
裏切りなどあろうはずがない！
<!-- lit: I too am a warrior of some note. There is no way I would betray you! -->
{wait_press}
**Travant:** {scroll_all}
そうか､では､
その忠義のほどを見せてもらおう
‖

戦いが終わるまで､
お前の息子はわしがあずかる
<!-- lit: Is that so? Then show me the extent of your loyalty. Until the fighting is over, I will keep your son. -->
**Hannibal:** {pause 16}トラバント王！
私を信用して下さらないのですか！
<!-- lit: King Travant! Do you not trust me! -->
{wait_press}
**Travant:** {scroll_all}
裏切る気がないなら､
息子の命を心配する必要もあるまい
<!-- lit: If you have no intention of betraying me, there is no need to worry about your son's life. -->
**Hannibal:** {pause 16}なんと･･･
<!-- lit: What... -->
{wait_press}
**Travant:** {scroll_all}
ハンニバルの息子を連れてこい！
<!-- lit: Bring Hannibal's son! -->
‖

{close_box}{unload_portrait}
@left Coirpre
父上･･･
<!-- lit: Father... -->
**Hannibal:** {pause 16}{child_name Coirpre}･･･すまぬ･･･
<!-- lit: {child_name}... I'm sorry... -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
心配するな
この戦いが終われば返してやる
‖

しか⅛し､ハンニバルよ
実の子でもあるまいに､
それほどこの子が可愛いか\
<!-- lit: Don't worry. When this battle is over I'll return him. But Hannibal, he isn't even your own child, yet you find the boy that dear? -->
**Hannibal:** {pause 16}{child_name Coirpre}は私の宝だ
血のつながりなど関係ない･･･
<!-- lit: {child_name} is my treasure. Blood ties have nothing to do with it... -->
{wait_press}
**Travant:** {scroll_all}
はっはっは､トラキアの名将も､
子供には弱いとみえるな
では､頼ん⅛だぞ､ハンニバル！{wait_press}
<!-- lit: Ha ha ha, even the famed general of Thracia is weak to children, it seems. Then, I leave it to you, Hannibal! -->

### Lutetia: Distler Is Told to Guard the Hostage
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right DialogueDistler
**Travant:** {font_0}ディスラー､戦いが始まるぞ
城の守備にぬか⅛りはないか
<!-- lit: Distler, the fighting is about to begin. Is there no slack in the castle's defence? -->
**Distler:** {pause 16}これは､トラバント陛下
ようこそ､おこしくださいました
‖‖

ルテキア城の備えは万全です､
ご安心ください
<!-- lit: Ah, your Majesty Travant. Welcome. Lutetia Castle's preparations are complete; please rest assured. -->
‖

**Travant:** 期待しているぞ
カパトギアのハンニバルは信用できん
‖

奴の息子を人質にとった
このルテキア城で､お前が見はっていろ
<!-- lit: I am counting on you. I cannot trust Hannibal of Cappadocia. I have taken his son as hostage. You are to watch over him in this Lutetia Castle. -->
**Distler:** {pause 16}はい､おまかせください
しか⅛し､もしもハンニバルが
裏切るようなことがあれば･･･{wait_press}
<!-- lit: Yes, leave it to me. But if Hannibal should betray... -->
**Travant:** {scroll_all}
そのときは､こいつを殺せ
子供だからといって､容赦はするな
<!-- lit: In that case, kill this one. Don't spare him because he's a child. -->
**Distler:** {pause 16}はっ､承知いたしました
<!-- lit: Yes, understood. -->
{wait_press}

### Galatia: Judah Is Asked for Reinforcements
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Judah1
**Travant:** {font_0}ジュダ殿､かねてからの盟約どおり､
アルヴィス皇帝は
援軍をよこすのだろうな？\
<!-- lit: Lord Judah, as per the alliance of long standing, Emperor Arvis will send reinforcements, won't he? -->
**Judah1:** {pause 16}トラバント王も用心深い方ですな
安心されよ､すでに帝国騎士団が
こちらに向かっています{wait_press}
<!-- lit: King Travant is a cautious man, I see. Rest easy: the Imperial knight corps are already heading this way. -->
**Travant:** {scroll_all}
そうか､ならばよし
この城の守りは､貴公におまかせする
‖

反乱軍に足元をすくわれぬよう
注意されよ！
<!-- lit: Good then. I leave the defence of this castle to you, sir. Take care that the rebel army does not sweep the ground from under our feet. -->
{wait_press}

### Meath: Seliph Doubts the War
<!-- trigger: Chapter start; shorter version if Oifey is dead -->
<!-- setting: INT. MEATH CASTLE — THRONE BACKGROUND -->
<!-- direction: Lewyn on the left, Seliph on the right. -->

#### `Opening6`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}トラキアから竜騎士団が出たようだ
いよいよだな､セリス､油断をするなよ
<!-- lit: It seems the dragon-knight corps has come out of Thracia. At last, Seliph. Don't be careless. -->
**Seliph:** {pause 16}だけどレヴィン
私たちの敵は帝国のはず
こんな戦いに意味があるのだろうか{wait_press}
<!-- lit: But, Lewyn, our enemy ought to be the Empire. Is there any meaning in a battle like this? -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
意味があるかないかは､
おまえの戦い方しだいだ
‖

戦いはもはやさけられぬ
いまさら後へは戻れない
<!-- lit: Whether there is meaning or not depends on how you fight. The fighting can no longer be avoided. You can't go back now. -->
**Seliph:** {pause 16}だが､マンスターの山で
私たちを見ていたあの竜騎士
･･･とても悲しそうだった‖‖

あの人とも
戦わねばいけないのかと思うと･･･
<!-- lit: But in the mountains of Munster, that dragon knight who was watching us... she looked so sad. When I think we must fight that person too... -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** セリス！　いいかげんにしろ！！
これは戦争なんだ
‖

戦うのがイヤになったのなら
ティルナノグに帰れ！
<!-- lit: Seliph! That's enough! This is war. If you've come to hate fighting, go back to Tirnanog! -->
**Seliph:** {pause 16}レヴィン･････
<!-- lit: Lewyn... -->
{wait_press}

#### `Opening6OifeyAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter09Opening6}{scroll_all}

{close_box}{unload_portrait}
@right Oifey
<!-- direction: Oifey's portrait loads on the right. -->
{font_0}レヴィンどの
殿下は少しつかれていらっしゃるのです
なにもそこまで言わずとも･･･‖
<!-- lit: Sir Lewyn, His Highness is a little tired. There's no need to say it that far... -->

<!-- speaker: Lewyn -->
{left}わかっているさ
しか⅛し､苦しいのはみんな同じだ
我々に立ち止まっている時間はない‖

一日も早くグランベルに戻り､
ロプトウスの復活祭を止めねばならぬ
それができなければ､世界は破滅なのだ‖
<!-- lit: I know that. But the hardship is the same for everyone. We have no time to stand still. We must go back to Grannvale as soon as possible and stop the Loptous revival rite. If we can't, the world is ruined. -->

{close_box}{unload_portrait}
@left Seliph
<!-- direction: Seliph's portrait loads on the left. -->
オイフェ､レヴィンの言うとおりなんだ
私がまちがっていた
‖

戦いがさけられないのなら
いかにして意味のある戦いにするか
それが私の役目なのだと思う‖

行こう､レヴィン､オイフェ
私はもう､ふりかえらない！
<!-- lit: Oifey, Lewyn is right. I was wrong. If the fighting can't be avoided, how do we make it a meaningful fight? I think that is my role. Let's go, Lewyn, Oifey. I won't look back anymore! -->
{wait_press}

### A Gate Near Meath: Leif and Finn Speak of the Dragon Knight
<!-- trigger: Chapter start; if Leif and Finn are both alive -->
<!-- setting: EXT. MEATH — GATE BACKGROUND -->

#### `Opening7LeifFinn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Leif
@right AdultFinn
**Leif:** {font_0}フィン､どうしたんだ
マンスターでの戦い以来､
何か､かんがえ込んでいるようだけど\
<!-- lit: Finn, what's the matter? Since the battle at Munster you've seemed lost in thought. -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ様･･･
あなたはマンスターの山にいた竜騎士を
ごらんになりましたか？{wait_press}
<!-- lit: Lord Leif... Did you see the dragon knight who was in the mountains of Munster? -->
**Leif:** {scroll_all}
ああ､見たさ､
トラキア⅛でも女の竜騎士は
めずらしいからね‖

でも､それがどうか⅛したのか？
<!-- lit: Yes, I saw her. Even in Thracia a woman dragon knight is rare. But what of it? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}あの女騎士が持っていた槍､
あれはゲイボルグ⅛です
‖‖

彼女の体はノヴァの聖光に包まれていた
まるでかつてのキュアン様のように･･･
<!-- lit: The spear that woman knight carried, that was Gae Bolg. Her body was wrapped in the holy light of Nova. Just like Lord Quan once was... -->
‖

**Leif:** なに！？
フィン､それはどういうことだ！
<!-- lit: What!? Finn, what do you mean by that! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}トラキア軍におそわれて
行方不明だったアルテナ様が
ご無事でいらしたのです‖‖

それも､
失われた筈のゲイボルグの槍と共に
<!-- lit: Lady Altena, who was attacked by the Thracian army and went missing, is alive and well. And with the Gae Bolg spear that was supposed to have been lost. -->
‖

**Leif:** 姉上が･･･本当に！？
でもどうして
トラキア軍の指揮官なんかに？\
<!-- lit: Sister...! Really!? But why is she a commander in the Thracian army? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}おそらく､トラバントが連れ帰り､
自分の子として育てたのでしょう
<!-- lit: Probably Travant took her home and raised her as his own child. -->
{wait_press}
**Leif:** {scroll_all}
トラバントは冷酷な男だときいていたが
少しは人間の心も持っていたのか
<!-- lit: I'd heard Travant was a cold-blooded man. So he had some human heart after all. -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}いいえ､そうではないでしょう
地神ノヴァの血はキュアン様から
アルテナ様に受け継がれた‖‖

いまやゲイボルグを使えるものは
アルテナ様しかおられないのです
‖

トラバントはその力がほしかっただけ
あの男がやりそうなことです
<!-- lit: No, I don't think that is it. The blood of the earth god Nova passed from Lord Quan to Lady Altena. Now only Lady Altena can wield Gae Bolg. Travant only wanted that power. It is just the sort of thing that man would do. -->
‖

**Leif:** ならば姉上はだまされ､
利用されているのだな
トラバントめ､酷いことを･･･‖

フィン､姉上をおたすけしよう
真実を伝え､共に力を合わせて､
父上､母上の無念をはらしたい！\
<!-- lit: Then Sister has been deceived and used. Travant, how cruel! Finn, let us help Sister. Tell her the truth and join forces, to avenge Father and Mother's grief! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}それができるのは
リーフ様､あなただけです
‖‖

弟のあなたが説得すれば､
アルテナ様も
きっと心を開かれるでしょう‖

どうか王女を､お救いください･･･
<!-- lit: The only one who can do that is you, Lord Leif. If you, her younger brother, persuade her, Lady Altena too will surely open her heart. Please save the princess... -->
{wait_press}

## Thracia's Orders

### Altena's Order
<!-- trigger: Turn 1, Thracia phase -->
<!-- setting: EXT. MAP — MAP DIALOGUE BOX -->

#### `AltenaCharge`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Altena
{font_0}これより､ミーズ城を奪回する
全軍､反乱軍を攻撃せよ！
<!-- lit: From here, we retake Meath Castle. All forces, attack the rebel army! -->
{wait_press}

### Hannibal Holds the Castle
<!-- trigger: Turn 1, Cappadocia phase -->
<!-- setting: EXT. MAP — KAPATHOGIA -->

#### `HannibalDefend`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hannibal
@right DialogueCnut
**Hannibal:** {font_0}む･･･反乱軍が進軍をはじめたようだな
<!-- lit: Hm... it seems the rebel army has begun to advance. -->
**Cnut:** {pause 16}ハンニバル様､
攻撃命令をお出しください
<!-- lit: Lord Hannibal, please give the order to attack. -->
{wait_press}
**Hannibal:** {scroll_all}
いや､待て､城の守備にてっするのだ
無用な戦いは､さけねばならん
<!-- lit: No, wait. Hold the castle's defence. Needless fighting must be avoided. -->
**Cnut:** {pause 16}しか⅛し､それでは･･･
<!-- lit: But then... -->
{wait_press}
**Hannibal:** {scroll_all}
息子のことはわかっておる
･････だがな､
･･･とにかくしばらくは様子を見よう‖

カナッツ､悪いが､
おまえは城を守ってくれ
<!-- lit: I know about my son. ...But, well, ...for the time being let us watch how things go. Cnut, I'm sorry, but you defend the castle. -->
**Cnut:** {pause 16}はっ､おおせのままに！
<!-- lit: Yes, as you command! -->
{wait_press}

### The Hostage in Lutetia
<!-- trigger: Turn 2, Lutetia phase -->
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->

#### `CoirpreHostage`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDistler
@right Coirpre
**Distler:** {font_0}このトシにもなって
ガキのおもりとはな･･･
<!-- lit: At this age, to end up babysitting a brat... -->
**Coirpre:** {pause 16}ディスラーさん､ぼくを返してよ
父さんは戦いたくないんだ
‖‖

ぼくのために
無理をして戦ってほしくない！
<!-- lit: Mr. Distler, please give me back. Father doesn't want to fight. I don't want him to force himself to fight for my sake! -->
‖

**Distler:** うるさい！　だまっていろ！！
‖

ヤツもトラキアの盾とまで言われた武人
今更にげようなどと､かたはらいたいわ
最後まで我らと共に戦ってもらうぞ！\
<!-- lit: Quiet! Keep still! He is a warrior called the Shield of Thracia; running away now would be laughable. He will fight alongside us to the end! -->
**Coirpre:** {pause 16}とうさん･･･ごめんね
<!-- lit: Father... I'm sorry. -->
{wait_press}

## Leif and Altena

### Talk Leif-Altena: Leif Meets Altena
<!-- trigger: Talk: Leif → Altena -->
<!-- setting: EXT. MAP — TALK -->

#### `LeifAltenaTalk1`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Leif
@right Altena
**Leif:** 待って下さい！　姉上！！
<!-- lit: Please wait! Sister!! -->
**Altena:** {pause 16}姉上だと！？　･･･おまえは誰だ！
なぜ私を姉と呼ぶ！
<!-- lit: "Sister"!? ...Who are you! Why do you call me sister! -->
{wait_press}
**Leif:** {scroll_all}
私は･･･レンスターのリーフです
<!-- lit: I am... Leif of Leinster. -->
**Altena:** {pause 16}リーフ？　そうか､
おまえがレンスターの王子なのだな
‖‖

私はトラバントの娘､アルテナだ
ねぼけてもらってはこまるな
<!-- lit: Leif? I see. You are the prince of Leinster. I am Travant's daughter, Altena. Don't talk drowsy nonsense at me. -->
‖

**Leif:** あなたはわが両親､
キュアンとエスリンの子だ
十七年前､二人はトラバントに殺された‖

幼かった私の姉は､
レンスターの家宝ゲイボルグとともに
行方不明になった‖

あなたが手にしているその槍､
それこそが
レンスターのゲイボルグです\
<!-- lit: You are the child of my parents, Quan and Ethlyn. Seventeen years ago the two were killed by Travant. My sister, who was small, went missing together with Leinster's family treasure Gae Bolg. That spear you hold in your hand, that is Leinster's Gae Bolg. -->
**Altena:** {pause 16}なんだと！？　
‖‖

では､私が父だと信じていた人は
実の父のかたきだったと言うのか･･･
まさか･･･そんな･･･‖
<!-- lit: What!? ...Then the one I believed was my father was the enemy of my real father...? Surely not... that can't be... -->

**Leif:** 私を見て下さい
私が言ったことがウソかどうかは､
見ていただけばわかるはず‖

姉上､どうか･･･
<!-- lit: Look at me. Whether what I said is a lie or not, you should know if you look at me. Sister, please... -->
**Altena:** {pause 16}くっ･･･なぜだ！？
なぜおまえの言葉を
ウソだと言いきれない！！{wait_press}
<!-- lit: Ugh... why!? Why can't I say your words are a lie!! -->
**Leif:** {scroll_all}
姉上･･･！！
<!-- lit: Sister...!! -->
**Altena:** {pause 16}待て！　･･･父上に確かめてくる
すべてはそれからだ！！
<!-- lit: Wait! ...I'll go and confirm it with Father. Everything comes after that!! -->
{wait_press}

### Talk Leif-Altena: Altena Confronts Travant
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Travant on the left, Altena on the right; Arion replaces Travant on the left at his entrance; Travant replaces Altena on the right after the blow. -->

#### `LeifAltenaTalk2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Altena
**Travant:** {font_0}アルテナ､いったいなんのつもりだ
またもや部下達を置き去りにして
一人で逃げ帰ってくるとは！\
<!-- lit: Altena, what do you mean by this? Abandoning your subordinates again and coming back fleeing alone! -->
**Altena:** {pause 16}父上！　おききしたいことがあります
私が父上の娘ではないというのは､
本当ですか！？‖‖

私はキュアン王の娘なのですか！
<!-- lit: Father! There is something I must ask you. Is it true I am not your daughter!? Am I King Quan's daughter!? -->
‖

**Travant:** フッ･･･ついに知ったか
まあ､よかろう
いずれこんな日もくると思っていた‖

確かにおまえはキュアンの娘だ
だがな､それが何だというのだ
‖

お前を育ててやったのは､このわしだ
その事実に変わりはあるまい
<!-- lit: Hm... so you finally found out. Well, so be it. I had thought such a day would come. It's true, you are Quan's daughter. But so what? It was I who raised you. That fact does not change. -->
**Altena:** {pause 16}･･･では､私の本当の両親は､
父上､あなたが･･･
<!-- lit: ...Then my real parents, Father, you... -->
{wait_press}
**Travant:** {scroll_all}
ふふふ､そうだ､おまえの両親､
キュアンとエスリンはわしが殺した
しか⅛し､それがどうしたというのだ？‖

戦争とは殺し殺されるもの
いまさらそんなことを言っても始まるまい
<!-- lit: Heh heh heh, yes. Your parents, Quan and Ethlyn, I killed. But what of it? War is killing and being killed. It's no use saying such things now. -->
<!-- direction: Arion's portrait replaces Travant's on the left after this line. -->
**Altena:** {pause 16}くっ･･･
ゆるせない､私をだまして･･･
父上！　･･･いや､トラバント！！{wait_press}{left}{scroll_all}
<!-- lit: Ugh... I can't forgive it, deceiving me... Father! ...No, Travant!! -->

{close_box}{unload_portrait}
@left Arion
<!-- direction: Arion on the left. -->
よせ！　アルテナ！
<!-- lit: Stop! Altena! -->
**Altena:** {pause 16}兄上！　止めるな！
私はこの男を殺す
誰にも邪魔はさせない！{wait_press}
<!-- lit: Brother! Don't stop me! I will kill this man. I won't let anyone get in the way! -->
**Arion:** {scroll_all}
そうはいかない！
父上に刃向かうなら､
この私が相手になる！\
<!-- lit: That I cannot allow! If you turn against Father, I will be your opponent! -->
**Altena:** {pause 16}ま､待て！
私は兄上とは戦えない！！
<!-- lit: W-wait! I cannot fight Brother!! -->
{wait_press}
**Arion:** {scroll_all}
もはやおそいな･･･
死ねっ､アルテナ！
<!-- lit: It is already too late... Die, Altena! -->
**Altena:** {pause 16}あ､兄上･････
<!-- lit: Br-brother... -->
‖‖

{close_box}{unload_portrait}
@right Travant
<!-- direction: Travant's portrait loads on the right. -->
･･･アリオーン
アルテナを殺したのか？
なにもそこまでせずともよかろうに･･･‖

まあ､よい
アリオーンよ､こうなればわしが出る
もはやそれしかあるまい‖

城の守りはおまえに頼む
<!-- lit: ...Arion, did you kill Altena? There was no need to go that far... Well, no matter. Arion, it has come to this, so I will go out myself. There is nothing else for it now. I leave the defence of the castle to you. -->
‖

**Arion:** おまかせください､父上
<!-- lit: Leave it to me, Father. -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
<!-- lit: I leave this spear with you. Understood? Protect Thracia. -->
{wait_press}
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: Father, is this not the Gungnir spear? Why now, when you are about to go to war? Surely... Father? -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: Enough, I am tired. After this, do as you like. If it is you, they will not hate you either. -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: You mean make a truce with them? That I cannot agree to! -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
<!-- lit: That is why I say, do as you like. Only, do not make the people suffer any more. That is my only wish. Then, farewell, Arion! -->
‖

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
<!-- lit: Father... -->
{wait_press}

## Hannibal Charges
<!-- trigger: Any turn, Cappadocia phase; after Leif talks to Altena, or Travant takes the field because Altena died; if Hannibal lives and Cappadocia is not seized; once -->
<!-- setting: EXT. MAP — KAPATHOGIA -->

#### `HannibalCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Hannibal
{font_0}そうか
トラバント王が出陣されたか･･･
わしも武人､もはや･･･やむをえまい･･･‖

全軍突撃せよ､侵略者を打ち払え！！
<!-- lit: I see. So King Travant has taken the field... I too am a warrior; there is nothing for it now... All forces, charge! Drive back the invaders!! -->
{wait_press}

## Travant or Altena

### If Altena Is Dead: Travant Takes the Field
<!-- trigger: Any turn, Thracia phase; if Altena is dead and Leif has not talked with Altena -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `TravantSpawnAltenaDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Travant
**Arion:** 父上･･･アルテナが！
･･･戦死いたしました
<!-- lit: Father... Altena has... died in battle. -->
**Travant:** {pause 16}そうか･･･まあ､よい
アリオーンよ
こうなればわしが出る‖‖

もはやそれしかあるまい
城の守りはおまえに頼む
<!-- lit: I see... well, no matter. Arion, it has come to this, so I will go out myself. There is nothing else for it now. I leave the defence of the castle to you. -->
‖

**Arion:** おまかせください､父上
<!-- lit: Leave it to me, Father. -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
{wait_press}
<!-- lit: I leave this spear with you. Understood? Protect Thracia. -->
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: Father, isn't this the spear Gungnir? When you are about to set out for battle, why this? Surely not... Father? -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: Enough, I am tired. After this, do as you like. If it is you, they will not hate you either. -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: You mean make a truce with them? That I cannot agree to! -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
‖
<!-- lit: That is why I say, do as you like. Only, do not make the people suffer any more. That is my only wish. Then, farewell, Arion! -->

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
{wait_press}
<!-- lit: Father... -->

### Altena Returns
<!-- trigger: Any turn, Thracia phase; if Travant is dead and Leif has talked with Altena -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `AltenaRespawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Altena
**Arion:** {font_0}アルテナ､大丈夫か！
<!-- lit: Altena, are you all right! -->
**Altena:** {pause 16}！　･･････あ､兄上･･･
<!-- lit: ! ...Ah, Brother... -->
{wait_press}
**Arion:** {scroll_all}
すまなかった
おまえにきりつけるフリをして
当て身をくらわせた‖

あの時は
そうするしかなかったのだ
<!-- lit: I'm sorry. I pretended to cut you down and struck you down with a blow instead. At that time there was nothing else to do. -->
**Altena:** {pause 16}兄上･･･わかっています
でも､父上･･･いえ､トラバント王は？
<!-- lit: Brother... I understand. But Father... no, King Travant? -->
{wait_press}
**Arion:** {scroll_all}
戦死されたようだ
もはや､戻ってはこられぬだろう
<!-- lit: It seems he has died in battle. He will probably not be coming back. -->
**Altena:** {pause 16}え？　･･･それはどういうことですか？
<!-- lit: Eh? ...What do you mean by that? -->
{wait_press}
**Arion:** {scroll_all}
おまえはきかぬ方がよい
おまえには･･･父上の心はわか⅛らぬ･･･
<!-- lit: You had better not ask. You would not understand Father's heart... -->
**Altena:** {pause 16}･･･兄上､
私はこれか⅛らどうすればよいのでしょう
<!-- lit: ...Brother, what should I do from now? -->
{wait_press}
**Arion:** {scroll_all}
リーフ王子が待っているだろう
彼のもとに行ってやれ
<!-- lit: Prince Leif is probably waiting for you. Go to him. -->
**Altena:** {pause 16}でも､それでは兄上は･･･
<!-- lit: But then, Brother... -->
{wait_press}
**Arion:** {scroll_all}
アルテナ･･･
これも運命だ､仕方あるまい\
<!-- lit: Altena... This too is fate. It can't be helped. -->
**Altena:** {pause 16}兄上､休戦しましょう
トラバント王が亡くなったのなら､
もうなんの障害もないはずです‖‖

私は兄上と戦うなんていやです！
<!-- lit: Brother, let us make a truce. If King Travant is dead, there is surely no obstacle any more. I don't want to fight you, Brother! -->
‖

**Arion:** 父上の最後の言葉をきかなければ
私もそうしていたさ･･･
もういい､アルテナ､行け！‖

今度会うときは戦場だ
そのときは私も手加減はしない､
覚悟しておけよ､アルテナ！\
<!-- lit: If I hadn't heard Father's last words, I would have done so too. Enough, Altena, go! Next time we meet it will be on the battlefield. I won't hold back then. Be prepared, Altena! -->
**Altena:** {pause 16}兄上･･･
<!-- lit: Brother... -->
{wait_press}

## Lutetia Seized
<!-- trigger: Seize: Lutetia; Coirpre (or Charlot) scene only if Cappadocia is not seized and Hannibal is alive -->
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->
<!-- direction: Lewyn on the left, Seliph on the right. Lewyn's box is closed and the child's portrait loads on the left. -->

#### `LutetiaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､
地下牢に子供がとらわれていたそうだ
<!-- lit: Seliph, it seems a child was being held prisoner in the dungeon. -->
‖

{pause 32}{close_box}{unload_portrait}
@left Coirpre
**Seliph:** きみは？
･･･いったいどうしたんだ？
<!-- lit: Who are you? ...What on earth happened? -->
‖

**Coirpre:** ボクは{child_name Coirpre}､
ハンニバル将軍の息子です
あなたは･･･？‖

あっ､解放軍のセリス様なの！？
<!-- lit: I'm {child_name}, General Hannibal's son. And you...? Oh, are you Lord Seliph of the Liberation Army!? -->
**Seliph:** {pause 16}うん､そうだよ
きみはハンニバル将軍の息子なのか
でも､どうして地下牢なんかに？{wait_press}
<!-- lit: Yes, that's right. You are General Hannibal's son? But why were you in a dungeon? -->
**Coirpre:** {scroll_all}
トラバント王がボクを人質にしたんだ
‖

父さんは
セリス様と戦いたくはなかったのに
ボクのために､むりやり･･･‖

セリス様､お願いです！
ボクを父さんのところに
連れていって下さい‖

ボクが無事だと知れば
父さんは戦いをやめるはずです
どうか父さんを救って下さい！！\
<!-- lit: King Travant took me hostage. Father didn't want to fight Lord Seliph, but because of me, forcibly... Lord Seliph, please! Take me to my father! If he knows I'm safe, Father will surely stop the fighting. Please save my father!! -->
**Seliph:** {pause 16}そうだったのか･･･
‖‖

わかった､
急いでハンニバル将軍の所へ行こう
今ならまだ間に合うはずだ！{wait_press}
<!-- lit: So that was it... Understood. Let's hurry to General Hannibal. We should still be in time now! -->

#### `LutetiaSeizedNoCoirpre`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Used when no child joins (Cappadocia already seized, or Hannibal dead). -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､ハンニバル将軍の息子が､
人質として
この城にとらわれていたようだな\
<!-- lit: Seliph, it seems General Hannibal's son was held in this castle as a hostage. -->
**Seliph:** {pause 16}ではハンニバルは､子供の為に仕方なく､
戦っていたのか！
なんということだ･･･{wait_press}
<!-- lit: Then Hannibal was fighting against his will for the sake of his child! What a thing... -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
その{child_name Coirpre}も､
父の死をきいて､姿を消したそうだ
‖

われわれを憎んでいるだろう
･･･あわれな事だな
<!-- lit: And that {child_name} too, they say, heard of his father's death and disappeared. They must hate us... a pitiful thing. -->
**Seliph:** {pause 16}くっ･･･
<!-- lit: Ugh... -->
{wait_press}

## Coirpre and Hannibal
<!-- act: Cappadocia -->
<!-- trigger: Talk: Coirpre (or Charlot) → Hannibal; once -->

#### `CoirpreCharlot_HannibalTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Coirpre
@right Hannibal
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** 父さん､ぼくだよ､{child_name Coirpre}だよ
もう戦うのはやめて！
‖

解放軍がすでに
ルテキア城を制圧したんだ！
<!-- lit: Father, it's me, [Coirpre/Charlot]! Stop fighting already! The Liberation Army has already taken Lutetia Castle! -->
**Hannibal:** {pause 16}{child_name Coirpre}！？
おまえ･･･無事だったのか！
<!-- lit: [Coirpre/Charlot]?! You... were safe?! -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん
ぼくは､セリス様の解放軍に加わりたい
‖

トラキアはもう､
昔のトラキアとはちがう
ぼくは皆のために戦いたいんだ！\
<!-- lit: Yeah, Father. I want to join Lord Seliph's Liberation Army. Thracia is no longer the Thracia of old. I want to fight for everyone! -->
**Hannibal:** {pause 16}そうか･･･おまえも大人になったのだな
わかった､{child_name Coirpre}
私もセリス様とともに戦おう{wait_press}
<!-- lit: I see... You've grown up too, haven't you? Understood, [Coirpre/Charlot]. I too will fight alongside Lord Seliph. -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん！
トラキアを解放し､
みんなで帝国に立ち向かうんだ！{wait_press}
<!-- lit: Yeah, Father! We'll liberate Thracia and stand against the Empire together! -->

## Cappadocia Seized: Hannibal, Not Recruited
<!-- trigger: Seize: Cappadocia; if Charlot (or Coirpre) has not talked to Hannibal; once -->

#### `HannibalNotRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､ハンニバル将軍は､
子供を人質に取られて､
仕方なく我々と戦ったようだな\
<!-- lit: Seliph, it seems General Hannibal had his child taken hostage and fought us reluctantly. -->
**Seliph:** {pause 16}そうだったのか･･･
ぼくは取り返しのつかないまちがいを
･･･許してください､ハンニバル将軍{wait_press}
<!-- lit: So that's how it was... I made an irreparable mistake... Forgive me, General Hannibal. -->

## Galatia: Judah and Musar
<!-- act: Galatia -->
<!-- trigger: Any turn, Galatia phase, after Cappadocia is seized; once -->
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `UnusedJudahCappadociaSeizedResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Judah1
<!-- direction: One unit group is loaded before it. -->
{font_0}カパトギアが敵の手に落ちたと！？
ふん､トラキアの連中は腰抜けばか⅛りか！
‖

やむをえん､城の守りを固めよ
本国からの援軍が来るまで､
この城を死守するのだ！{wait_press}
<!-- lit: Cappadocia has fallen into the enemy's hands!? Hmph, are the Thracians all cowards! It can't be helped; strengthen the castle's defence. Hold this castle to the death until the reinforcements from the homeland come! -->

#### `UnusedMusarCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right DialogueMusar
<!-- direction: Musar's group enters at the top edge of the map. -->
{font_0}ここがトラキアか
･･･フッ､とんでもない荒れ地だな
‖

まあよい
反乱軍をこれ以上､ほうってはおけん
全軍､突撃するぞ‖

敵の首を取った者には
皇帝からごほうびがいただける
このチャンスをムダにするなよ！{wait_press}
<!-- lit: So this is Thracia. ...Hmph, what a desolate wasteland. Well, no matter. We cannot leave the rebel army alone any longer. All forces, charge! Whoever takes an enemy's head will receive a reward from the Emperor. Don't waste this chance! -->

## Seliph and Altena
<!-- trigger: Talk: Seliph ↔ Altena -->
<!-- setting: EXT. MAP — TALK -->

#### `SeliphAltenaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Altena
@right Seliph
**Altena:** {font_0}セリス様､
私はレンスターのキュアンの娘､
アルテナです‖

弟のリーフ王子から真実をきかされて
もはやあなた達とは戦えなくなりました
どうか私も解放軍の一員にお加え下さい\
<!-- lit: Lord Seliph, I am Altena, daughter of Quan of Leinster. Having heard the truth from my younger brother Prince Leif, I can no longer fight you. Please add me to the Liberation Army. -->
**Seliph:** {pause 16}{font_0}アルテナ王女！？
ああっ､あなたが､
リーフ王子の姉上なのですね！‖‖

彼から話をきいて待っていたのです
ありがとう､
王子もきっと喜ぶことでしょう‖

よく決心して下さいました
<!-- lit: Princess Altena!? Ah, you are Prince Leif's sister! I heard from him and have been waiting. Thank you; the prince will surely be glad. You have made a good decision. -->
‖

**Altena:** {font_0}･･･まだ信じられないほどです
でも､リーフ王子の目を見たときに
全てを悟りました‖

あれは､やさしかった父の眼差し･･･
‖

そして､母の腕に抱かれていた
少女のころの記憶が
ハッキリとよみがえってきました\
<!-- lit: It's still hard to believe. But when I saw Prince Leif's eyes I understood everything. Those were the gaze of my gentle father... And the memories of the time I was a girl, held in my mother's arms, came back clearly. -->
**Seliph:** {pause 16}{font_0}でも､トラバント王は
いったい､どういうつもりだったのでしょう
‖‖

ご両親を殺しておきながら
まだ幼かったあなたを
国に連れ帰るなんて･･･‖
<!-- lit: But what on earth was King Travant thinking? Killing your parents, and then bringing you, who were still small, back to his country... -->

**Altena:** 兄には､ゲイボルグの槍を
自分のために使いたかったのだと
言っていたそうです‖

そのために私を･･･
<!-- lit: I'm told he told my brother that he wanted to use the spear Gae Bolg for himself. For that reason, me... -->
**Seliph:** {pause 16}利用しただけだと？
<!-- lit: Just used you? -->
{wait_press}
**Altena:** {scroll_all}
{font_0}それは･･･私にもわか⅛りません
トラバントは恐ろしい男ですが
私は父親だと信じていました･･･\
<!-- lit: That... even I don't know. Travant is a fearsome man, but I believed he was my father... -->
**Seliph:** {pause 16}{font_0}トラバント王･･･
よくわか⅛らない人ですね
<!-- lit: King Travant... a man hard to understand. -->
{wait_press}
**Altena:** {scroll_all}
{font_0}セリス様､お願いがあります
アリオーンは･･･アリオーン王子だけは
助けてほしいのです\
<!-- lit: Lord Seliph, I have a favour to ask. Arion... only Prince Arion, I would like him saved. -->
**Seliph:** {pause 16}{font_0}ええ､王子は立派な人だときいています
私も戦いたくはありません
でも､彼はきいてくれるでしょうか{wait_press}
<!-- lit: Yes, I hear the prince is a fine man. I too do not want to fight. But will he listen? -->
**Altena:** {scroll_all}
私がもう一度､説得してみます
だから､もう少しだけ時間を下さい！
<!-- lit: I will try to persuade him once more. So please give me a little more time! -->
{wait_press}

## Galatia Seized
<!-- trigger: Seize: Galatia; longer version if Altena is alive and has talked with Seliph -->
<!-- setting: INT. GRUTIA CASTLE — HALLWAY BACKGROUND -->

#### `GalatiaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､
アリオーンはまだ戦うつもりなのか
<!-- lit: Lewyn, does Arion still mean to fight? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}休戦の使者を何度も送ったが
耳を貸さない
‖‖

竜騎士の意地にかけて
最後まで戦うそうだ
‖

トラキアのアリオーン
もう少し利口な男だと思っていたが･･･
‖

セリスよ､もはや仕方あるまい
最後の決戦あるのみだ
<!-- lit: We sent envoys of truce many times, but he won't listen. He says he will fight to the end, for the pride of a dragon knight. Arion of Thracia, I thought he was a somewhat wiser man... Seliph, there is nothing for it now. Only the final decisive battle remains. -->
‖

**Seliph:** くっ･･･なぜだ
なぜそこまでして
戦わねばならないんだ･･･{wait_press}
<!-- lit: Ugh... why? Why must they fight to that extent... -->

#### `GalatiaSeizedAltenaRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter09GalatiaSeized}{scroll}

<!-- speaker: Seliph (extra line; speaker inferred) -->
{font_0}アリオーン！
あなたにはアルテナの悲しみが
わからないのか！！{wait_press}
<!-- lit: Arion! Do you not understand Altena's sorrow!! -->

## Thracia Mobilizes
<!-- act: Thracia -->
<!-- trigger: Any turn, Thracia phase; if Galatia is seized -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `ThraciaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Arion
敵はついにグルティアに達したのだな
よし､｢三頭の竜｣作戦を決行する
保持していた竜騎士団をすべて投入せよ‖

これが最後のチャンスだ
トラキアの運命は､
この一戦で決まるのだ！{wait_press}
<!-- lit: So the enemy has finally reached Galatia. Good: put the "Three Dragons" operation into effect. Throw in all the dragon-knight corps we have held back. This is the last chance. Thracia's fate will be decided in this one battle! -->

## Arion Charges
<!-- trigger: Any turn, Thracia phase; if Arion alive, player near Thracia, and Thracia mobilized -->
<!-- setting: EXT. MAP — THRACIA -->

#### `ArionCharge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Arion
来たか･･･よし､行くぞ！
勝利か､それとも死か･･･
それはおまえたちの戦い方しだいだ！‖

全軍､敵に突入せよ！！
<!-- lit: You've come... good, let's go! Victory or death... that depends on how you fight! All forces, charge at the enemy!! -->
{wait_press}

## Death Arion: Julius
<!-- trigger: Defeated: Arion -->
<!-- setting: EXT. MAP — ARION'S DEFEAT -->

#### `ArionDied`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Julius
{font_0}アリオーン､
まだ死なせるわけにはいかぬ･･･
私のもとにこい･･･はっはっはっ･･･{wait_press}
<!-- lit: Arion, I cannot yet let you die... Come to me... Ha ha ha... -->

## Thracia Seized: Julius
<!-- trigger: Seize: Thracia -->
<!-- setting: INT. THRACIA CASTLE — HALLWAY BACKGROUND -->

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}レヴィン､
アリオーンが消えたというのは
本当なのか\
<!-- lit: Lewyn, is it true that Arion has vanished? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ
ユリウス皇子の姿を見た者がいる
彼が助け出して､連れ去ったようだ{wait_press}
<!-- lit: Yes. Someone saw Prince Julius. It seems he rescued him and took him away. -->
**Seliph:** {scroll_all}
ユリウス皇子？　アルヴィス皇帝の子？
<!-- lit: Prince Julius? Emperor Arvis's son? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､そしておまえの異父弟にあたる
<!-- lit: Yes, and he is your half-brother by another father. -->
{wait_press}
**Seliph:** {scroll_all}
母親は私と同じ･･･
<!-- lit: His mother is the same as mine... -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･皇女ディアドラ様
ユリウス皇子は母親から
シャーマンとしての力を受け継いだ‖‖

だからリターンもリカバーも､
思いのままだ
‖

しか⅛し､それだけではない･･･
ユリウス皇子の本当の力は･･･
<!-- lit: Yes... Princess Deirdre. Prince Julius inherited the power of a shaman from his mother. That is why he can do Return and Recover as he pleases. But that is not all... Prince Julius's true power is... -->
‖

**Seliph:** え･･･？
<!-- lit: Eh...? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}･･･暗黒神⅛ロプトウス･･･
<!-- lit: ...The dark god Loptous... -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Asaello-Daisy
<!-- trigger: Talk: Asaello → Daisy -->

#### `AsaelloDaisyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Asaello
@right Daisy
**Asaello:** {font_0}おい､デイジー！
おまえ､まだ盗みを働いているのか！
<!-- lit: Hey, Daisy! Are you still doing thieving?! -->
**Daisy:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: Yeah, just a little bit now and then. -->
{wait_press}
**Asaello:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: Knock it off! Even if you say it's stealing from the enemy, I hate it. -->
**Daisy:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をかんがえると
しかたないでしょう！
<!-- lit: It's not like I'm doing it because I like it either! But you know, thinking about the Liberation Army's finances, it can't be helped, right?! -->
‖

**Asaello:** {font_0}だけどなぁ･･･
<!-- lit: Even so, you know... -->
**Daisy:** {pause 16}{font_0}それにコノートに残してきた子供達にも
仕送りをしなくっちゃいけないし
あたしも大変なのよ{wait_press}
<!-- lit: Besides, I also have to send money to the children we left behind in Connacht, so I have it rough too! -->
**Asaello:** {scroll_all}
{font_0}うん､そうだな･･･
あいつら､元気でやってるかな
<!-- lit: Yeah, that's true... I wonder if they're doing well. -->
**Daisy:** {pause 16}{font_0}アサエロも協力してよね
闘技場で賞金を稼いでも､
ムダづかいしないでよ！{wait_press}
<!-- lit: Asaello, cooperate too, okay? Even if you earn prize money in the arena, don't waste it! -->
**Asaello:** {scroll_all}
{font_0}げっ､これはやぶへびだったかな･･･
<!-- lit: Ack, did I just poke a hornet's nest...? -->
{wait_press}

### Talk Charlot-Hannibal: Adjacent
<!-- trigger: Adjacent: Charlot and Hannibal; if Galatia is seized and they have talked -->

#### `CharlotHannibalAdjacent`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Hannibal
@right Charlot
**Hannibal:** {font_0}シャルロー･･･
<!-- lit: Charlot... -->
**Charlot:** {pause 16}{font_0}え？　あ､父さんどうしたの？
<!-- lit: Huh? Oh, Father, what's wrong? -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}このあいだはすまないことをしたな､
私の為にひどいめにあわせてしまって･･･
‖

軍人の私などに育てられるより､
ふつうの家で育てられたほうが
お前にはよかったのかもしれん･･･\
<!-- lit: I did something inexcusable the other day, putting you through a terrible ordeal for my sake... Rather than being raised by a soldier like me, it might have been better for you to be raised in an ordinary home... -->
**Charlot:** {pause 16}父さん！　そんな事ないよ！
ボクは､今とてもみたされているんだ
‖‖

だって平和のために
ボクの力を役立てられるんだ
こんな幸せなことないよ‖
<!-- lit: Father! That's not true! I feel so fulfilled right now. Because I can put my strength to use for peace—there's nothing happier than this! -->

**Hannibal:** {font_0}そうか･･･
<!-- lit: Is that so... -->
**Charlot:** {pause 16}{font_0}それにね
<!-- lit: And also... -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}･･･ん？
<!-- lit: ...Hm? -->
**Charlot:** {pause 16}{font_0}ボクは父さんの事､誇りに思ってるよ
‖‖

カパトギアの民にはしたわれてるし
それに､孤児のボクを
育ててくれたんだもの‖
<!-- lit: I'm proud of you, Father. You're loved by the people of Cappadocia, and besides, you raised me when I was an orphan. -->

**Hannibal:** {font_0}そうか･･･ありがとう､
立派に育ってくれた･･･
‖

そうだ､お前にこの杖をわたすんだった
城のおくにねむっていたのだが
お前なら使えるだろう\
<!-- lit: I see... Thank you. You've grown up splendidly... Oh right, I meant to hand this staff over to you. It was sleeping in the depths of the castle, but you should be able to use it. -->
**Charlot:** {pause 16}{font_0}へぇー､なんだかすごい杖だね
ありがとう､父さん
<!-- lit: Whoa, it looks like an amazing staff! Thank you, Father. -->
{wait_press}

### Talk Febal-Patty
<!-- trigger: Talk: Febal → Patty -->

#### `FebalPattyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Febal
@right Patty
**Febal:** {font_0}おい､パティ！
おまえ､まだ盗みを働いているのか！
<!-- lit: Hey, Patty! Are you still doing thieving?! -->
**Patty:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: Yeah, just a little bit now and then. -->
{wait_press}
**Febal:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: Knock it off! Even if you say it's stealing from the enemy, I hate it. -->
**Patty:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をおもうと
しかたないでしょう！
<!-- lit: It's not like I'm doing it because I like it either! But you know, thinking of the Liberation Army's finances, it can't be helped, right?! -->
‖

**Febal:** {font_0}だけどな･･･
｢海賊の子はやっぱり盗賊か｣とか言って
おもしろがるヤツもいるんだ‖

もちろん俺､ぶっとばしてやったけど･･･
<!-- lit: But you know... There are guys who laugh at it, saying things like, "So a pirate's kid really is a thief, huh?" Of course, I beat them up, though... -->
**Patty:** {pause 16}言いたい人には言わせておけばいいの､
{play_sfx2b $E1}あたしは気にしない
{wait_press}{play_song $5B}{scroll_all}

だってあたしたちの母さん､
聖戦士ウルの血を引く戦士だったのよ
‖

その話をレヴィンさんからきいたとき､
あたしうれしくて涙が出てきちゃった
<!-- lit: Let people who want to talk, talk; I don't care. Because our mother was a warrior who carries the blood of Saint Warrior Ullr! When I heard that story from Mr. Lewyn, I was so happy tears came out. -->
‖

**Febal:** {font_0}うん､俺もさ･･･
だって俺達､孤児だったし､
ずっとみ⅛じめに暮らしてきたから‖

まさか母さんが
そんな高貴な人だとは思わなかった
パティは母さんのこと､おぼえてるか？\
<!-- lit: Yeah, me too... Because we were orphans, and we'd always lived miserably, I never dreamed Mother was such a noble person. Patty, do you remember Mother? -->
**Patty:** {pause 16}{font_0}ううん､ぜんぜん･･･お兄ちゃんは？
<!-- lit: Uh-uh, not at all... What about you, Big Brother? -->
{wait_press}
**Febal:** {scroll_all}
俺は･･･少しだけ･･･
とてもきれいでさ･･･やさしい人だった･･･
<!-- lit: I do... just a little... She was very pretty, and... a gentle person... -->
**Patty:** {pause 16}{font_0}それで母さんは･･･
ブリギッド母さんは死んじゃったの？
<!-- lit: So then, Mother... did Mother Brigid die? -->
{wait_press}
**Febal:** {scroll_all}
{font_0}それはわか⅛らない
パティ､この戦争が終わったら
二人で捜しに行こうよ‖

ブリギッド母さん･･･そして･･･
まだ､なまえもわからない父さんをさ･･･
<!-- lit: I don't know about that. Patty, when this war ends, let's go look for them together. Mother Brigid... and... our father whose name we still don't even know... -->
{wait_press}

### Talk Finn-Altena
<!-- trigger: Talk: Finn → Altena -->

#### `FinnAltenaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left AdultFinn
@right Altena
<!-- speaker: Finn -->
**AdultFinn:** {font_0}アルテナ様
私はレンスターの騎士､フィンと申します
お見知りおき下さい\
<!-- lit: Lady Altena, I am Finn, a knight of Leinster. Please remember my name. -->
**Altena:** {pause 16}{font_0}あなたがフィン殿ですね
リーフから話はきいています
‖‖

今まで弟を守ってくれてありがとう
礼を言います
<!-- lit: You are Sir Finn, aren't you? I have heard about you from Leif. Thank you for protecting my younger brother all this time. I offer my thanks. -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}いえ､アルテナ様･･･
私はあなたに､わびねばなりません
‖

まさか生きておられたとも知らず
隣国にありながら､
救い出すこともできなかった‖

今はただ､悔やまれてなりません･･･
<!-- lit: No, Lady Altena... I must apologize to you. Not even knowing you were alive, though you were in the neighboring country, I could not even rescue you. Now I can only feel unbearable regret... -->
**Altena:** {pause 16}{font_0}フィン殿･･･
あなたは泣いておられるのですか･･･
どうして･･･{wait_press}
<!-- lit: Sir Finn... Are you weeping...? Why...? -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}これは･･･
無様なところをお見せしました
申し訳ありません･･･\
<!-- lit: This is... I have shown you an unsightly side of myself. I am deeply sorry... -->
**Altena:** {pause 16}{font_0}かすかに･･･記憶があります･･･フィン･･･
私はあなたが大好きでした･･･
あなたに甘えてばか⅛りいた･･･‖‖

そうですね､フィン殿･･･
<!-- lit: Faintly... I have a memory... Finn... I loved you very much... I was always clinging to you... That's right, Sir Finn... -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}アルテナ様､私は･･･
<!-- lit: Lady Altena, I... -->
{wait_press}

### Talk Hannibal-Altena
<!-- trigger: Talk: Hannibal → Altena -->

#### `HannibalAltenaTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hannibal
@right Altena
**Hannibal:** {font_0}これはアルテナ様､
お話はうかがいました
あなたもお気の毒なことだ\
<!-- lit: Well, Lady Altena, I heard the story. What a pitiful fate for you as well. -->
**Altena:** {pause 16}{font_0}ハンニバル将軍･･･
将軍も解放軍に協力されるのですね
‖‖

よかった･･･
あなたまで敵にしては､私は戦えません
<!-- lit: General Hannibal... You too are cooperating with the Liberation Army, aren't you? Thank goodness... If even you were an enemy, I could not fight. -->
‖

**Hannibal:** {font_0}うむ､それでアリオーン殿は
どうされたのだ？
<!-- lit: Mhm, and what has become of Lord Arion? -->
**Altena:** {pause 16}兄･･･いや､アリオーンは
私のいうことに耳をかそうとしません､
できれば将軍から説得してほしいのです{wait_press}
<!-- lit: My brother... no, Arion refuses to listen to what I say. If possible, I want you to persuade him, General. -->
**Hannibal:** {scroll_all}
姫が言って無理なら他に方法はあるまい
‖

アリオーン殿は
武人として死にたいのだろう､
もはやあきらめることだ\
<!-- lit: If it's impossible when you, Princess, speak to him, there's likely no other way. Lord Arion probably wants to die as a warrior; there is nothing left but to give up. -->
**Altena:** {pause 16}{font_0}しか⅛しハンニバル将軍！
<!-- lit: But General Hannibal! -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}きもちはわかる･･･
だがな､男とはそういうものだ
‖

アリオーン殿は
姫に無様な姿を見せたくないのだろう､
わかってやることだ･･･アルテナ姫{wait_press}
<!-- lit: I understand how you feel... But you see, that's what a man is like. Lord Arion probably doesn't want to show an unsightly figure to you, Princess. Try to understand him... Princess Altena. -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}セリス様､おけがはありませんか
<!-- lit: Lord Seliph, are you injured? -->
**Seliph:** {pause 16}{font_0}ああ､大丈夫だ
ユリアこそ､気をつけるんだよ
<!-- lit: Yeah, I'm fine. You be careful too, Julia. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
**Seliph:** {pause 16}{font_0}うん？　どうしたの？
<!-- lit: Hm? What's wrong? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}いえ､何でもありません･･･
<!-- lit: No, it's nothing... -->
**Seliph:** {pause 16}今日のユリアは少しおか⅛しいよ
何か気になることでもあるの？
<!-- lit: You're acting a little strange today, Julia. Is there something on your mind? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}･･･なんだか不安なんです･･･
セリス様と離ればなれになって､
もう二度と会えないような気がします‖

わたし･･･恐いのです･･･
<!-- lit: ...Somehow I feel uneasy... I feel like I'll be separated from you, Lord Seliph, and never be able to see you again. I'm... scared... -->
**Seliph:** {pause 16}大丈夫だよユリア
‖‖

前にも言っただろう
ボクはユリアを守る､そう決めたんだ
だから信じてほしい‖
<!-- lit: It's all right, Julia. I told you before, didn't I? I will protect you, Julia—I decided that. So I want you to believe me. -->

**Julia:** {font_0}ええ･･･信じています･･･
ごめんなさい､セリス様･･･
わたし､困らせてばか⅛りで\
<!-- lit: Yes... I believe you... I'm sorry, Lord Seliph... I'm always just troubling you... -->
**Seliph:** {pause 16}長い旅で､つかれが出たんだよ
‖‖

この戦いが終われば
ミ⅛レトスの自由都市へ行くから
そこでしばらく休むといい‖

あっ､そうだ
二人で街へ買い物に行こうか､
ユリアが好きな物を買ってあげる‖

でも､あまり高い物はだめだよ
レヴィンにしかられるからね
<!-- lit: The fatigue from our long journey has caught up with you. Once this battle ends, we'll go to the free cities of Miletos, so you should rest there for a while. Oh, I know—let's go shopping in town together! I'll buy you whatever you like. But nothing too expensive, okay? Because Lewyn will scold us. -->
‖

**Julia:** {font_0}セリス様ったら･･･
でも､うれしい･･･ありがとう･･･
<!-- lit: Honestly, Lord Seliph... Still, I'm happy... thank you... -->
**Seliph:** {pause 16}{font_0}やっと笑ってくれたね､よかった
<!-- lit: You finally smiled for me, didn't you? I'm glad. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様､少しだけ目を閉じて･･･
<!-- lit: Lord Seliph, close your eyes for just a moment... -->
**Seliph:** {pause 16}{font_0}うん？　･･･どうしたの･･･？
<!-- lit: Hm? ...What's wrong...? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に魔法防御を高める
マジックシールドの呪文をかけます
<!-- lit: I will cast the Magic Shield spell on you, Lord Seliph, to raise your magic defense. -->
**Seliph:** {pause 16}{font_0}えっ！？　でもその呪文を使うと
ユリアが危険じゃないのか？
<!-- lit: Huh?! But if you use that spell, isn't it dangerous for you, Julia? -->
{wait_press}
**Julia:** {scroll_all}
大丈夫です･･･
わたしの最後のわがままだと思って
言うとおりにしてください
<!-- lit: I am all right... Think of it as my last selfish wish, and please do as I say. -->
**Seliph:** {pause 16}{font_0}ユリア･･･
<!-- lit: Julia... -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に､
どうか神のご加護がありますように･･･
<!-- lit: May God's protection be upon Lord Seliph... -->
{wait_press}

### Talk Laylea-Charlot
<!-- trigger: Talk: Laylea → Charlot -->

#### `LayleaCharlotTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Laylea
@right Charlot
**Laylea:** {font_0}あなた､シャルローって言うんだってね
<!-- lit: I hear your name is Charlot, isn't it? -->
**Charlot:** {pause 16}{font_0}えっ･･･お姉さんは？
<!-- lit: Huh... And who are you, miss? -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}あたしはレイリアよ
シャルローは踊り子って見たことないの？
<!-- lit: I'm Laylea. Charlot, have you never seen a dancer before? -->
**Charlot:** {pause 16}{font_0}うん･･･ボクはまだ･･･
<!-- lit: Yeah... I haven't yet... -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}うふっ､
またヒマな時にでもいらっしゃいね
あたしの踊りをみせてあげるから\
<!-- lit: Hehe, come visit whenever you have free time, okay? I'll show you my dance. -->
**Charlot:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yeah... -->
{wait_press}

### Talk Lene-Coirpre
<!-- trigger: Talk: Lene → Coirpre -->

#### `LeneCoirpreTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lene
@right Coirpre
**Lene:** {font_0}あなたはコープルでしょう
<!-- lit: You're Coirpre, aren't you? -->
**Coirpre:** {pause 16}{font_0}あっ､う､うん･･･
<!-- lit: Ah, y-yeah... -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルも孤児なんだってね
小さいころの記憶はないの？
<!-- lit: I hear you're an orphan too, Coirpre. Do you have no memories from when you were little? -->
**Coirpre:** {pause 16}{font_0}うん､ぜんぜんない
父さんがダーナの街でひろってくれた時
ボクはまだ赤んぼうだったって･･･{wait_press}
<!-- lit: Yeah, none at all. When Father picked me up in the town of Dahna, they say I was still a baby... -->
**Lene:** {scroll_all}
{font_0}あなたもダーナで！？
<!-- lit: You in Dahna too?! -->
**Coirpre:** {pause 16}{font_0}リーンさんはダーナを知っているの？
<!-- lit: Do you know Dahna, Miss Lene? -->
{wait_press}
**Lene:** {scroll_all}
{font_0}わたしはあの街の修道院で育ったのよ
‖

二つくらいの時かな､
踊り子らしい若い女の人が
修道院に預けて行ったんだって‖

わたしが踊り子になったのはね､
‖

いつの日か
お母さまにめぐり会えるかも知れないと
思ったからなの‖

だから､恥ずか⅛しいけど､
自分でおぼえたのよ
<!-- lit: I grew up in the abbey in that town. Around when I was two, I think—they say a young woman who looked like a dancer left me at the abbey. The reason I became a dancer is because I thought I might be able to meet Mother again someday. So, though it's embarrassing, I learned it on my own. -->
**Coirpre:** {pause 16}{font_0}ふーん､リーンさんってえらいんだね
ボク､少し誤解をしていたみたいだ
<!-- lit: Hmm, Miss Lene, you're really admirable, aren't you? It looks like I had a bit of a misunderstanding. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルは踊り子がきらいなのね
<!-- lit: You dislike dancers, don't you, Coirpre? -->
**Coirpre:** {pause 16}{font_0}うん､きらいだった
でも､リーンさんは好きだよ
<!-- lit: Yeah, I used to dislike them. But I like you, Miss Lene. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}ふふっ､ありがと､コープル
<!-- lit: Hehe, thanks, Coirpre. -->
{wait_press}

### Talk Patty-Coirpre
<!-- trigger: Talk: Patty → Coirpre -->

#### `PattyDaisy_CoirpreCharlotTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Patty
@right Coirpre
<!-- speaker: Patty / Daisy -->
**Patty:** {font_0}ふーん､あんたが{child_name Coirpre}？
‖

ハンニバル将軍の子だというから
どんなすごい人かと思ったら
なーんだ､ただの子供か･･･\
<!-- lit: Hmm, you're [Coirpre/Charlot]? Since they said you were General Hannibal's child, I wondered what kind of amazing person you'd be—what, you're just a kid... -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}きみだって子供じゃないか
<!-- lit: You're a kid yourself, aren't you? -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}あら､失礼しちゃうわね
あたしが子供に見えるとでも言うの
<!-- lit: Oh, how rude! Are you saying I look like a child? -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}うん､見えるよ
<!-- lit: Yeah, you do. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}うっ･･･あんた･･･かわいくない！
<!-- lit: Ugh... You're... not cute at all! -->
{wait_press}

### Talk Seliph-Hannibal
<!-- trigger: Talk: Seliph → Hannibal -->

#### `SeliphHannibalTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Seliph
@right Hannibal
**Seliph:** {font_0}ハンニバル将軍ですね
つまらぬ戦いをしてしまいました
おわびいたします\
<!-- lit: You are General Hannibal, aren't you? We have fought a senseless battle. I apologize. -->
**Hannibal:** {pause 16}{font_0}セリス殿か･･･
息子を助けてくれたそうだな
わしこそ､わびねばならぬ･･･{wait_press}
<!-- lit: Lord Seliph, is it... I hear you saved my son. It is I who must apologize... -->
**Seliph:** {scroll_all}
将軍はトラキアの盾とまで言われた
名誉ある武人です
‖

それを人質を取ってまで戦わせるとは･･･
トラバント王のやり方は卑劣すぎます
<!-- lit: General, you are an honorable warrior called even the Shield of Thracia. To take a hostage just to force you to fight... King Travant's methods are far too despicable. -->
**Hannibal:** {pause 16}{font_0}あの男も哀れなのだ
人を裏切り続けてきたから
誰も信じることができなくなった‖‖

だがあれでは､
人の心はついては行くまい･･･
<!-- lit: That man is pitiable too. Because he kept betraying people, he became unable to trust anyone. Yet like that, people's hearts will surely not follow him... -->
‖

**Seliph:** 将軍､どうか若い私たちを
おみちびきください
私たちには将軍の力が必要なのです\
<!-- lit: General, please guide us who are young. We need your strength, General. -->
**Hannibal:** {pause 16}{font_0}うむ､
わしのような老人でよければ力になろう
セリス殿､よろしくたのむぞ{wait_press}
<!-- lit: Mhm. If an old man like me will do, I will lend my strength. Lord Seliph, I'm counting on you. -->

## Events

### Hawk Visits Lutetia
<!-- trigger: Enters castle: Hawk at Lutetia -->

#### `HawkLutetiaVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianYoungMan
@right Hawk
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ヘヘヘ･･･♥
<!-- lit: Hehehe... ♥ -->
**Hawk:** {pause 16}･････？
<!-- lit: .....? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}オイラ､このあいだ広場の木の下で
女の子に告白されちゃってさ･･･
‖

あんたにも､
このハッピーな気分を分けてあげたいな
<!-- lit: The other day, under the tree in the plaza, a girl confessed to me, you know... I wanna share this happy feeling with you too! -->
**Hawk:** {pause 16}{font_0}･･････
<!-- lit: ...... -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}そうだ！　あんた解放軍の人だろ
村に伝わる秘伝の書とクスリをあげるよ！
<!-- lit: Oh right! You're with the Liberation Army, aren't you? I'll give you the secret tome and medicine handed down in the village! -->
**Hawk:** {pause 16}{font_0}ど､どうも･･･
<!-- lit: Th-thanks... -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
恋っていいよね･･･
あんたも恋をしなよ
<!-- lit: Love is great, isn't it... You fall in love too! -->
{wait_press}

## Villages and Civilians
<!-- trigger: Visit: villages -->

### Village 1
<!-- trigger: Visit: village 1, 2, 3 or 4 (village 4 not by Jeanne or Hermina) -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}このあたりの村々は
もともとレンスター王家の領土として
平和に暮らしておりました‖

ところが前の戦いの後､
トラキア軍に占領されてしまったのです
<!-- lit: The villages around here originally lived in peace as territory of the Leinster royal house. However, after the previous war, we were occupied by the Thracia army. -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}トラバント王は冷酷な男じゃが
アリオーン王子とアルテナ王女は
とてもやさしい子供達じゃ‖

二人は幼いときから仲が良くてのぉ
不幸なことにならなければよいが･･･
<!-- lit: King Travant is a ruthless man, yet Prince Arion and Princess Altena are very gentle children. The two of them were close since they were little; I hope nothing unfortunate happens to them... -->
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}カパトギアのハンニバル将軍は
トラキア⅛でも一･二をあらそう名将でね
‖

若いときから戦場を駆け回っていたから
結婚はしていないけど､
十数年前に孤児を助けてね‖

実の子供のように育ててきたんだ
本当におやさしい方だよ
<!-- lit: General Hannibal of Cappadocia is a famed general vying for first or second in Thracia, you know. Since he was running across battlefields from a young age he never married, yet ten-odd years ago he rescued an orphan and raised him like his own child. He's truly a kind gentleman. -->
{wait_press}

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}ルテキアのディスラー将軍は
トラバント王のこしぎんちゃくさ
‖

力もないくせにいばりちらす､
まったくイヤな野郎なんだ！
<!-- lit: General Distler of Lutetia is King Travant's yes-man. Even though he has no ability, he bosses everyone around—what a completely nasty bastard! -->
{wait_press}

### Village 4: Special
<!-- trigger: Visit: village 4 by Jeanne or Hermina -->

#### `Village4Special`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Shannan
{right}{open_box}{load_unit1_portrait}\
<!-- speaker: Shannan Impostor -->
**Shannan:** 美しい･･･
<!-- lit: Beautiful... -->
<!-- speaker: Visitor -->
{right}{pause 16}え････？
<!-- lit: Huh....? -->
{wait_press}
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}あっ､これは失礼
実は私は
イザークのシャナン王子という者だが‖

あなたがあまりに美しいので
つい声をかけてしまった
‖

ところで､もしよければ
ディナーでもご一緒にどうかな？
うまい店を知っているのだが･･･\
<!-- lit: Oh, excuse me. Actually, I am Prince Shannan of Isaach, and since you are so extraordinarily beautiful, I couldn't help calling out to you. By the way, if you'd like, how about joining me for dinner? I know a great place... -->

<!-- speaker: Visitor -->
{right}{pause 16}{font_0}････････
<!-- lit: ........ -->
{wait_press}
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}どうしたのです？
私がシャナン王子と知って
かたくなっていらっしゃるのかな？‖

大丈夫､私はこう見えても
庶民とのふれあいを大切にしているから
<!-- lit: What is the matter? Have you stiffened up upon learning I am Prince Shannan? Don't worry—despite how I look, I value mingling with common folk. -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}･･･そう･･･あなたが･･･
じゃ､バルムンクを見せてよ
一度､見てみたかったの{wait_press}
<!-- lit: ...Oh... so you're... Then show me Balmung! I've always wanted to see it once. -->
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}えっ！　バ､バルムンク？
ああ､バルムンクね･･･
‖

こ､これさ･･･
竜をほってある盾なんだよ･･･
‖

それより､どうだい？
ディナーのほうは
<!-- lit: Huh?! B-Balmung? Oh, Balmung, yeah... Th-this here... it's a shield with a dragon carved on it... More importantly, how about it? Dinner, I mean. -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}ばかね！
バルムンクは盾なんかじゃないわ
‖‖

それにシャナン様はもっとステキな方よ！
<!-- lit: Idiot! Balmung isn't some shield! Besides, Lord Shannan is a much more wonderful person! -->
‖

<!-- speaker: Shannan Impostor -->
**Shannan:** {font_0}ま､まさかお前･･･解放軍の戦士！！？
‖

ご､ごめんよ､
シャナン様のなまえを使うと
女の子はイチコロだったもんだからさ‖

この盾をやるから見逃してくれよっ
<!-- lit: N-no way, you're... a Liberation Army warrior?! S-sorry! When I used Lord Shannan's name, girls fell for it in a heartbeat, so... I'll give you this shield, so let me off! -->
{pause 30}{scroll}

<!-- speaker: Visitor -->
{close_box}{unload_portrait}{right}{font_0}まったく､なんて人なの！
でもまあ､いいわ
盾なら守備力のたしになるし･･･{wait_press}
<!-- lit: Honestly, what a guy! Still, oh well—if it's a shield, it'll help my Defense anyway... -->

### Village 5: If Musar Lives
<!-- trigger: Visit: village 5; if Musar is alive -->

#### `Village5MusarAlive`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}うわさできいたけど､
帝国から援軍がくるらしいぜ
‖

指揮官はムーサーという
シレジアの騎士で､
父親を反乱軍に殺されたそうだ‖

あんたたちを憎んでいるようだから､
気をつけなよ
<!-- lit: I heard a rumor that reinforcements are coming from the Empire. The commander is a Silessean knight named Musar, and they say his father was killed by the rebel army. Looks like he hates you guys, so watch out. -->
{wait_press}

### Village 5: If Musar Is Dead
<!-- trigger: Visit: village 5; if Musar is dead -->

#### `Village5MusarDead`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianYoungMan
<!-- speaker: Young Man -->
{font_0}へぇー､あんたらすごいな
帝国からやってきた援軍を
やっつけたのかい{wait_press}
<!-- lit: Whoa, you guys are amazing! You beat the reinforcements that came from the Empire? -->

### Village (Barrier Ring)
<!-- trigger: Visit: Barrier Ring village -->

#### `VillageBarrierRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}グルティアに暗黒教団の司祭が
来ているという話は本当じゃろうか
‖

トラバント王のきもちも
分か⅛らぬではな⅛いが､
‖

ロプト教団と手を結ぶことだけは
ぜったいにしてはならぬのに･･･
ああっ､王もはやまったことを！‖

おぬしにこのバリアリングをやるゆえ
たのむ､トラキアを救って下され！
<!-- lit: Could the rumor that a priest of the Dark Cult has come to Galatia be true, I wonder? It's not that I don't understand King Travant's feelings, yet joining hands with the Loptr Cult is the one thing that must never be done... Ah, the king has done something rash! I'll give you this Barrier Ring, so please, save Thracia! -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Altena-Arion
<!-- trigger: Combat: Altena vs Arion -->

#### `AltenaArionBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right Arion
**Altena:** 兄上､もうやめて下さい
こんな戦いになんの意味があるのです！
<!-- lit: Brother, please stop this already. What meaning is there in a fight like this! -->
**Arion:** {pause 16}アルテナか･･･元気そうだな
おまえと戦えるなら私も本望だ
手加減はしないぞ‖‖

さあ､かかってこい！！
<!-- lit: Altena, is it... You look well. If I can fight you, I have no regrets either. I won't hold back! Come on, come at me!! -->
‖

**Altena:** 兄上･･･
<!-- lit: Brother... -->
{wait_press}

### Battle Altena
<!-- trigger: Combat: anyone vs Altena; once (skipped if Leif or Finn's own pre-fight scene played) -->

#### `AltenaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Altena
{font_0}やめろ！
お前などにこの私は倒せない！
<!-- lit: Stop! The likes of you cannot defeat me! -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion; once (skipped if Altena's or Seliph's own pre-fight scene played) -->

#### `ArionBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Arion
{font_0}ふっ･･･おろかな･･･
この天槍グングニルが､
目に入らないと見える･･･{wait_press}
<!-- lit: Heh... Foolish... It seems you cannot see this heavenly lance Gungnir... -->

### Battle Distler
<!-- trigger: Combat: anyone vs Distler; once -->

#### `DistlerBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDistler
{font_0}なに･･･反乱軍か！？
くそ､油断したわ！
<!-- lit: What... the rebel army?! Damn, I let my guard down! -->
{wait_press}

### Battle Finn-Altena
<!-- trigger: Combat: Finn vs Altena -->

#### `FinnAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right AdultFinn
**Altena:** 悪いが死んでもらう､許せよ･･･
<!-- lit: Sorry, but I'll have you die; forgive me... -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}！　･･･ア､アルテナ様･･･！？
やはりあなたは･･･
<!-- lit: ! ...L-Lady Altena...?! So it really is you... -->
{wait_press}

### Battle Finn-Travant
<!-- trigger: Combat: Finn vs Travant -->

#### `FinnTravantBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left TravantCh09
@right AdultFinn
<!-- speaker: Travant -->
**TravantCh09:** 貴様はフィンか､久しぶりだな
まだしぶとく生きていたか
<!-- lit: You're Finn, aren't you? It's been a while. Still stubbornly alive, are you? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}トラバント王､わが主君のうらみ､
今日こそ晴らさせてもらうぞ！
<!-- lit: King Travant, today I will avenge my liege's grudge! -->
{wait_press}
**TravantCh09:** {scroll_all}
<!-- speaker: Travant -->
{font_0}ははは､笑わせるな
貴様のようなザコに何ができる！
死ぬのは貴様の方だ！！{wait_press}
<!-- lit: Hahaha, don't make me laugh! What can small fry like you do?! The one who'll die is you!! -->

### Battle Hannibal
<!-- trigger: Combat: anyone vs Hannibal; once -->

#### `HannibalBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Hannibal
{font_0}やはり戦わねばならぬのか･･･
これもトラキアのため･･･
しかたあるまい･･･{wait_press}
<!-- lit: Must we fight after all...? This too is for Thracia... It cannot be helped... -->

### Battle Judah
<!-- trigger: Combat: anyone vs Judah; once -->

#### `JudahBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Judah1
{font_0}おのれ･･･なにが解放軍だ･･･
この世に光など必要ない
‖

ロプトウス様の闇が､
全てを支配するのだ！
<!-- lit: Damn you... "Liberation Army," what nonsense... This world has no need of light! Lord Loptous's darkness will rule everything! -->
{wait_press}

### Battle Cnut
<!-- trigger: Combat: anyone vs Cnut; once -->

#### `CnutBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueCnut
{font_0}この城はハンニバル様より
お預か⅛りしたもの
‖

この命にかけても､
わたしはせぬぞ！
<!-- lit: This castle was entrusted to me by Lord Hannibal. Even at the cost of my life, I will not hand it over! -->
{wait_press}

### Battle Leif-Altena
<!-- trigger: Combat: Leif vs Altena -->

#### `LeifAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right Leif
**Altena:** {font_0}おまえはレンスターの王子だな
わが国を奪うつもりか！
<!-- lit: You're the prince of Leinster, aren't you? Do you intend to steal our country! -->
**Leif:** {pause 16}{font_0}ま､待ってください！
あなたと私は･･･
<!-- lit: W-wait, please! You and I are... -->
{wait_press}
**Altena:** {scroll_all}
言うな！　戦場にざれ言は無用だ！！
<!-- lit: Say no more! Idle words have no place on the battlefield!! -->
{wait_press}

### Battle Leif-Travant
<!-- trigger: Combat: Leif vs Travant -->

#### `LeifTravantBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left TravantCh09
@right Leif
<!-- speaker: Travant -->
**TravantCh09:** {font_0}ククク･･･
貴様がキュアンのこせがれか
‖

ブルームも間抜けな男よ
さっさと殺しておけばよいものを
<!-- lit: Kuhkuhu... So you're Quan's brat, eh? Bloom's a fool of a man too—he should have just killed you off quickly. -->
**Leif:** {pause 16}{font_0}トラバント､やっとめぐり会えた･･･
私は･･･この日が来るのを
どんなに待ち望んだことか･･･‖‖

貴様をこの手で殺すことだけをゆめみて
私は生きてきたのだ！！
<!-- lit: Travant, at last I have met you... How I have longed for this day to come... I have lived dreaming only of killing you with these hands!! -->
‖

<!-- speaker: Travant -->
**TravantCh09:** {font_0}ふっ･･･おろかな･･･
ゲイボルグも使えぬおまえに
このわしが倒せるものか！‖

死ねっ小僧！
おまえもキュアンと同じようにな！
<!-- lit: Heh... Foolish... As if you, who cannot even wield Gáe Bolg, could defeat me! Die, brat! Just like Quan! -->
{wait_press}

### Battle Musar
<!-- trigger: Combat: anyone vs Musar; once -->

#### `MusarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMusar
死ね､反乱軍ども！
帝国に逆らう者は､
死あるのみだ！{wait_press}
<!-- lit: Die, you rebels! Those who defy the Empire have only death! -->

### Battle Seliph-Arion
<!-- trigger: Combat: Seliph vs Arion -->

#### `SeliphArionBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ArionCh09
@right Seliph
<!-- speaker: Arion -->
**ArionCh09:** {font_0}おまえがセリス皇子か､
うむ､相手にとって不足はない
お手合わせ願おうか･･･\
<!-- lit: So you are Prince Seliph. Mhm, no unworthy opponent. Shall we cross blades...? -->
**Seliph:** {pause 16}{font_0}アリオーン王子！
あなたはまだわからないのか！！
<!-- lit: Prince Arion! Do you still not understand?! -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
{font_0}もう何も言うな！
行くぞ､セリス
このグングニルを受けてみよ！{wait_press}
<!-- lit: Say no more! Here I come, Seliph—take this Gungnir! -->

### Battle Travant
<!-- trigger: Combat: anyone vs Travant; once (skipped if Leif or Finn's own pre-fight scene played) -->

#### `TravantBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Travant
{font_0}はっはっは､
反乱軍のざこどもよ
わしがトラバントだ‖

めいどのみやげに､
よくおぼえておけよ！
<!-- lit: Hahaha, you small fry of the rebel army, I am Travant! Remember it well as a souvenir for the underworld! -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Death Arion
<!-- trigger: Defeated: Arion -->

#### `DeathQuote/Gen2EnemyNPC/ArionCh09`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Arion
{font_0}な､なに･･･そんなことが･･･
くっ､無念だ･･･アルテナ･･･
<!-- lit: Wh-what... how could that be... Kuh, how bitter... Altena... -->
{pause 200}\

### Death Distler
<!-- trigger: Defeated: Distler -->

#### `DeathQuote/Gen2EnemyNPC/Distler`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDistler
{font_0}トラバント様････
････おゆるしを･･･
<!-- lit: Lord Travant.... ....Forgive me... -->
{pause 200}\

### Death Hannibal
<!-- trigger: Defeated: Hannibal -->

#### `DeathQuote/Gen2EnemyNPC/Hannibal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Hannibal
息子よ･･･生きのびてくれ･･･
<!-- lit: My son... survive... -->
{pause 200}\

### Death Judah
<!-- trigger: Defeated: Judah -->

#### `DeathQuote/Gen2EnemyNPC/Judah`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Judah1
{font_0}ふはは･･･
ロプトウス様が復活なされば
･･･お前らなど･･･{pause 200}\
<!-- lit: Fuhaha... Once Lord Loptous is resurrected ...the likes of you... -->

### Death Cnut
<!-- trigger: Defeated: Cnut -->

#### `DeathQuote/Gen2EnemyNPC/Cnut`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueCnut
{font_0}ハンニバル様･･･お許し下さい
<!-- lit: Lord Hannibal... forgive me. -->
{pause 200}\

### Death Musar
<!-- trigger: Defeated: Musar -->

#### `DeathQuote/Gen2EnemyNPC/Musar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMusar
{font_0}グランベル帝国･･･ばんざい！
<!-- lit: Long live... the Grannvale Empire! -->
{pause 200}\

### Death Travant
<!-- trigger: Defeated: Travant -->

#### `DeathQuote/Gen2EnemyNPC/TravantCh09`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Travant
{font_0}トラキアよ･･･
わが愛しき大地よ･･･ぐふっ
<!-- lit: O Thracia... My beloved land... guh. -->
{pause 200}\

## Unused
<!-- trigger: Not played -->

#### `UnusedAltenaArionBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@left ArionCh09
@right Altena
<!-- speaker: Arion -->
**ArionCh09:** {font_0}アルテナよ､
えんりょなしにかかってこい
おまえと戦えるなら私も本望だ\
<!-- lit: Altena, come at me without holding back. If I can fight you, I have no regrets either. -->
**Altena:** {pause 16}兄上､どうしてもダメなのか！
<!-- lit: Brother, is there really no way?! -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
見苦しいぞアルテナ
おまえも騎士なら､いさぎよく戦え
<!-- lit: That's unsightly, Altena. If you're a knight too, fight cleanly. -->
**Altena:** {pause 16}{font_0}くっ･･･兄上･･･
<!-- lit: Kuh... Brother... -->
{wait_press}

#### `UnusedAltenaArionDeathQuote`
<!-- box: map/default (224px, 3 rows) -->

@right Arion
{font_0}アルテナ､強くなったな･･･
おれは･･･アルテナ･･･
<!-- lit: Altena, you've grown strong... I'm... Altena... -->
{wait_press}
