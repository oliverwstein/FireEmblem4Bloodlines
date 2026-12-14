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
<!-- lit: Seliph and the others, who had liberated the northern peninsula, with Meath Castle as a forward base,
‖ were groping for the path they should advance along from now on. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

<!-- direction: **Thracia lights up** as the first box ends. -->
{font_0}ミーズ城から先は険しい山々が連なる
竜騎士の国､トラキアである｡{wm_highlight WMH_Thracia}‖
<!-- lit: Beyond Meath Castle, it is Thracia, the country of dragon knights, where steep mountains stretch on. -->

<!-- direction: Travant's portrait fades in. -->
{font_0}トラキア王トラバントは
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot2, [176, 64]}{font_0}アルヴィス皇帝と結び､‖

グランベル帝国の唯一の同盟者として
この辺境の地を統治していた｡{wait_press}{wm_clear_highlight}{wm_fade_out_portrait WM_PortraitSlot2}{pause 30}{scroll}
<!-- lit: Travant, king of Thracia, was allied with Emperor Arvis,
‖ and as the one ally of the Grannvale Empire was governing this borderland. -->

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
<!-- lit: And so: in the royal capital Thracia, the two children, Prince Arion and Princess Altena;
‖ in Cappadocia Castle, the renowned general Hannibal, who bears the nickname "Shield of Thracia";
‖ in Lutetia Castle, General Distler, the king's confidant;
‖ in Galatia Castle, Bishop Judah of the dark cult, dispatched from the Empire, having posted them,
‖ he was preparing for an all-out confrontation with the Liberation Army. -->

トラキアの人々はセリスたちを
侵略者と恐れ､‖

みずから武器を取って戦おうとしていた｡
<!-- lit: The people of Thracia feared Seliph and the others as invaders,
‖ and were about to take up weapons themselves and fight. -->
‖

この戦いに正義はあるのか？
誰のためにわれらは戦うのか？‖
<!-- lit: Is there justice in this war? For whom do we fight? -->

<!-- direction: All five portraits fade out at the end. -->
それは､セリスたちにとって
初めての試練であった･･･｡{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: That, for Seliph and the others, was the first trial… -->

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
<!-- lit: Altena! What is the matter?! Why did you not attack Munster!? -->
**Altena:** {pause 16}父上･･･ですが･･･
<!-- lit: [POL] Father {-ue}… but… -->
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
<!-- lit: [ARC] I do not want to hear excuses and the like! Altena, do not look down on me.
‖ You {direct}, though a woman, excel in martial skill, and together with Arion, as my hands and feet, I expected that you would work for me.
‖ But what of it? Ignoring my orders, losing only your subordinates, to come back so nonchalantly,
‖ …I am truly disappointed. -->
**Altena:** {pause 16}申し訳ありません､ですが､父上！
他国の民をしいたげて
豊かになることが､‖‖

トラキアの民にとって
幸せといえるのですか､
父上のなさりようは､あまりにも･･･‖
<!-- lit: [POL] I am sorry, but, Father {-ue}! That one becomes rich by oppressing the people of other countries,
‖ for the people of Thracia, can it be called happiness? The way Father {-ue} does [HON] things is far too… -->

{left}{close_box}{unload_portrait}
@left Arion
<!-- speaker: Arion (to Altena) -->
だまれ､アルテナ　
おまえなどが口を挟むことではない
今はだまって､父上に従え！‖
<!-- lit: [RUD] Shut up, Altena. This is not a matter for someone like you {direct} to cut in on. For now, be silent and obey Father {-ue}! -->

{right}{close_box}{unload_portrait}
@right Travant
<!-- speaker: Arion (to Travant) -->
**Arion:** 父上､アルテナはまだ若い
実戦を前にして
気がたかぶっているのでしょう‖

今回だけは､どうか許してやって下さい
<!-- lit: [POL] Father {-ue}, Altena is still young. Facing real battle, she is probably worked up.
‖ Just this once, please forgive her. -->
**Travant:** {pause 16}アリオーン､
お前がそうやってあまやかすから､
アルテナがつけ上がるのだ‖‖
<!-- lit: Arion, it is because you {direct} pamper her like that that Altena gets above herself. -->

<!-- direction: Altena's portrait now appears at the left (a speaker change: Arion's box is replaced by Altena's). -->
<!-- speaker: Travant (to Altena) -->
アルテナ､{left}{close_box}{unload_portrait}
@left Altena
**Travant:** もう一度だけチャンスをやる
竜騎士団を率いて
ミーズを取り戻してこい‖

今度失敗すれば､娘とて容赦はせぬぞ
わかったか！
<!-- lit: Altena, I will give you one more chance only. Lead the dragon knight order and go take Meath back.
‖ If you fail this time, even a daughter, I will not [ARC] give quarter. Understood!? -->
‖

**Altena:** はい･････
<!-- lit: Yes… -->
{wait_press}

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Arion
<!-- direction: Travant on the left and Arion on the right. -->
**Travant:** {font_0}ふっ､血とは恐ろしいものよ･･･
あいつは､わしをきらっておる･･･
<!-- lit: [ARC] [wry] Blood is a fearsome thing… That one dislikes me… -->
**Arion:** {pause 16}父上､アルテナはまだ子供なのです
父上にあまえて､
感情のままに憎まれ口を･･･{wait_press}
<!-- lit: [POL] Father {-ue}, Altena is still a child. Leaning on Father {-ue}, according to her feelings, spiteful talk… -->
**Travant:** {scroll_all}
もうよい･･･私はカパトギア城へ行く
ハンニバルの奴め､
私のやり方が不服のようだ‖

奴が裏切らないように､
手をうっておかねばならぬ
<!-- lit: Enough… I will go to Cappadocia Castle. Hannibal, that fellow {contempt}, seems dissatisfied with my way of doing things.
‖ So that he does not betray, I must [ARC] take steps in advance. -->
‖

{close_box}{unload_portrait}
**Arion:** {pause 32}･･･父上はおびえられている･･･
いったい､どうされたというのだ･･･
<!-- lit: …Father {-ue} is frightened [HON]… What on earth has come over [HON] him… -->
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
<!-- lit: General Hannibal, the rebel army has occupied Meath Castle. Altena is already headed for the attack.
‖ You {direct} too, have the armored knight order sortie. -->
**Hannibal:** {pause 16}陛下､何度も申し上げているように
この戦いは無意味です
‖‖

解放軍とは休戦し､
今は国力をたくわえるべきです
‖

帝国と手を組むなどもってのほか
それでは民を敵に回すことになります
<!-- lit: [POL] Your Majesty, as I have said many times, this battle is meaningless.
‖ With the Liberation Army, a truce should be made, and now the nation's strength should be stored up.
‖ Joining hands with the Empire is out of the question. That would end in making enemies of the people. -->
‖

**Travant:** ねぼけたことを言うな！
奴らは､わが部下を殺し､
ミーズ城を奪ったのだぞ！‖

いまさら休戦などできるものか！
<!-- lit: Do not talk like one half asleep! They {contempt} killed my subordinates and took Meath Castle!
‖ Can we possibly make a truce at this late hour! -->
**Hannibal:** {pause 16}そうですか･･･いたしかたありませんな
<!-- lit: [POL] Is that so… It cannot be helped [HON]. -->
{wait_press}
**Travant:** {scroll_all}
裏切るつもりではあるまいな､
ハンニバル
<!-- lit: You do not [ARC] intend to betray, do you, Hannibal? -->
**Hannibal:** {pause 16}私も多少は名の知れた武人だ
裏切りなどあろうはずがない！
<!-- lit: I too am a man of war somewhat known by name. Betrayal or the like, there is no way it could be! -->
{wait_press}
**Travant:** {scroll_all}
そうか､では､
その忠義のほどを見せてもらおう
‖

戦いが終わるまで､
お前の息子はわしがあずかる
<!-- lit: Is that so? Then, let me have you show the extent of that loyal devotion.
‖ [ARC] Until the fighting is over, your {direct} son, I will take into my keeping. -->
**Hannibal:** {pause 16}トラバント王！
私を信用して下さらないのですか！
<!-- lit: [POL] King Travant! Do you not trust me [HON]! -->
{wait_press}
**Travant:** {scroll_all}
裏切る気がないなら､
息子の命を心配する必要もあるまい
<!-- lit: If you have no intention to betray, there will be [ARC] no need to worry about your son's life either. -->
**Hannibal:** {pause 16}なんと･･･
<!-- lit: What… -->
{wait_press}
**Travant:** {scroll_all}
ハンニバルの息子を連れてこい！
<!-- lit: Bring Hannibal's son! -->
‖

{close_box}{unload_portrait}
@left Coirpre
父上･･･
<!-- lit: Father {-ue}… -->
**Hannibal:** {pause 16}{child_name Coirpre}･･･すまぬ･･･
<!-- lit: [Coirpre/Charlot]… I am sorry [ARC]… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
心配するな
この戦いが終われば返してやる
‖

しか⅛し､ハンニバルよ
実の子でもあるまいに､
それほどこの子が可愛いか\
<!-- lit: Do not worry. When this battle ends, I will give him back.
‖ But, Hannibal, though he is not [ARC] even your own child, is this child that dear to you? -->
**Hannibal:** {pause 16}{child_name Coirpre}は私の宝だ
血のつながりなど関係ない･･･
<!-- lit: [Coirpre/Charlot] is my treasure. Blood ties have nothing to do with it… -->
{wait_press}
**Travant:** {scroll_all}
はっはっは､トラキアの名将も､
子供には弱いとみえるな
では､頼ん⅛だぞ､ハンニバル！{wait_press}
<!-- lit: Hahaha, even the renowned general of Thracia seems to be weak to children. Then, I have asked it of you, Hannibal! -->

### Lutetia: Distler Is Told to Guard the Hostage
<!-- setting: INT. LUTHECIA CASTLE — HALLWAY BACKGROUND -->

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right DialogueDistler
**Travant:** {font_0}ディスラー､戦いが始まるぞ
城の守備にぬか⅛りはないか
<!-- lit: Distler, the fighting is about to begin. Is there no slackness in the castle's defense? -->
**Distler:** {pause 16}これは､トラバント陛下
ようこそ､おこしくださいました
‖‖

ルテキア城の備えは万全です､
ご安心ください
<!-- lit: [POL] Why, Your Majesty Travant. Welcome, you have come [HON].
‖ Lutetia Castle's preparations are perfect; please be at ease [HON]. -->
‖

**Travant:** 期待しているぞ
カパトギアのハンニバルは信用できん
‖

奴の息子を人質にとった
このルテキア城で､お前が見はっていろ
<!-- lit: I am counting on you. Hannibal of Cappadocia cannot be trusted.
‖ That fellow's {contempt} son I have taken hostage. In this Lutetia Castle, you {direct} keep watch. -->
**Distler:** {pause 16}はい､おまかせください
しか⅛し､もしもハンニバルが
裏切るようなことがあれば･･･{wait_press}
<!-- lit: [POL] Yes, leave it to me [HON]. But if Hannibal should do something like betray… -->
**Travant:** {scroll_all}
そのときは､こいつを殺せ
子供だからといって､容赦はするな
<!-- lit: In that case, kill this one. Do not give quarter on the grounds that he is a child. -->
**Distler:** {pause 16}はっ､承知いたしました
<!-- lit: [POL] Yes, sir! Understood [HON]. -->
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
<!-- lit: Judah-dono, in accordance with the oath of long standing, Emperor Arvis will send over reinforcements, will he not? -->
**Judah1:** {pause 16}トラバント王も用心深い方ですな
安心されよ､すでに帝国騎士団が
こちらに向かっています{wait_press}
<!-- lit: [POL] King Travant too is a cautious person [HON], I see. Please be at ease [HON]: the imperial knightly order is already heading this way. -->
**Travant:** {scroll_all}
そうか､ならばよし
この城の守りは､貴公におまかせする
‖

反乱軍に足元をすくわれぬよう
注意されよ！
<!-- lit: Is that so. Then, good. The defense of this castle, to you {to a fellow lord}, I entrust.
‖ Take care [ARC] [HON] that the rebel army does not sweep your footing {idiom: catch you off guard}! -->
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
<!-- lit: It seems the dragon knight order has come out of Thracia. At last, then, Seliph, do not let your guard down. -->
**Seliph:** {pause 16}だけどレヴィン
私たちの敵は帝国のはず
こんな戦いに意味があるのだろうか{wait_press}
<!-- lit: But, Lewyn, our enemy should be the Empire. Is there meaning in a fight like this, I wonder? -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
意味があるかないかは､
おまえの戦い方しだいだ
‖

戦いはもはやさけられぬ
いまさら後へは戻れない
<!-- lit: Whether there is meaning or not depends on how you {direct} fight.
‖ The fighting can no longer [ARC] be avoided. At this late stage, we cannot go back. -->
**Seliph:** {pause 16}だが､マンスターの山で
私たちを見ていたあの竜騎士
･･･とても悲しそうだった‖‖

あの人とも
戦わねばいけないのかと思うと･･･
<!-- lit: But, in the mountains of Munster, that dragon knight {=Altena} who was watching us… she looked very sad.
‖ When I think of whether we have to fight that person too… -->
‖

<!-- speaker: Lewyn -->
**OldLewyn:** セリス！　いいかげんにしろ！！
これは戦争なんだ
‖

戦うのがイヤになったのなら
ティルナノグに帰れ！
<!-- lit: Seliph! That is enough!! This is war.
‖ If you have come to hate fighting, go back to Tirnanog! -->
**Seliph:** {pause 16}レヴィン･････
<!-- lit: Lewyn… -->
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
<!-- lit: [POL] Lewyn-dono, His Highness is [HON] a little tired. There is no need to say it as far as that… -->

<!-- speaker: Lewyn -->
{left}わかっているさ
しか⅛し､苦しいのはみんな同じだ
我々に立ち止まっている時間はない‖

一日も早くグランベルに戻り､
ロプトウスの復活祭を止めねばならぬ
それができなければ､世界は破滅なのだ‖
<!-- lit: I know. But what is painful is the same for everyone. We have no time to be standing still.
‖ As soon as even one day sooner, we must [ARC] return to Grannvale and stop Loptous's resurrection festival. If we cannot do that, the world is ruin. -->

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
<!-- lit: Oifey, it is just as Lewyn says. I was wrong.
‖ If the fighting cannot be avoided, how to make it a fight with meaning, that, I think, is my role.
‖ Let us go, Lewyn, Oifey. I will no longer look back! -->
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
<!-- lit: Finn, what is it? Since the fighting at Munster, you seem to be brooding over something, though… -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}リーフ様･･･
あなたはマンスターの山にいた竜騎士を
ごらんになりましたか？{wait_press}
<!-- lit: [POL] Leif-sama… Did you {neutral} see [HON] the dragon knight who was in the mountains of Munster? -->
**Leif:** {scroll_all}
ああ､見たさ､
トラキア⅛でも女の竜騎士は
めずらしいからね‖

でも､それがどうか⅛したのか？
<!-- lit: Yes, I saw her, since even in Thracia a female dragon knight is rare.
‖ But what about it? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}あの女騎士が持っていた槍､
あれはゲイボルグ⅛です
‖‖

彼女の体はノヴァの聖光に包まれていた
まるでかつてのキュアン様のように･･･
<!-- lit: [POL] The spear that female knight was holding, that is Gae Bolg.
‖ [PLN] Her body was wrapped in the holy light of Njörun. Just like Quan-sama of the past… -->
‖

**Leif:** なに！？
フィン､それはどういうことだ！
<!-- lit: What?! Finn, what does that mean! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}トラキア軍におそわれて
行方不明だったアルテナ様が
ご無事でいらしたのです‖‖

それも､
失われた筈のゲイボルグの槍と共に
<!-- lit: [POL] Altena-sama, who was attacked by the Thracian army and was missing, was safe [HON].
‖ And moreover, together with the spear of Gae Bolg that was supposed to have been lost. -->
‖

**Leif:** 姉上が･･･本当に！？
でもどうして
トラキア軍の指揮官なんかに？\
<!-- lit: Elder sister {-ue}… really!? But why, something like a commander of the Thracian army? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}おそらく､トラバントが連れ帰り､
自分の子として育てたのでしょう
<!-- lit: [POL] Probably, Travant took her back with him and raised her as his own child. -->
{wait_press}
**Leif:** {scroll_all}
トラバントは冷酷な男だときいていたが
少しは人間の心も持っていたのか
<!-- lit: I had heard Travant was a ruthless man, but he had a little of a human heart too, did he? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}いいえ､そうではないでしょう
地神ノヴァの血はキュアン様から
アルテナ様に受け継がれた‖‖

いまやゲイボルグを使えるものは
アルテナ様しかおられないのです
‖

トラバントはその力がほしかっただけ
あの男がやりそうなことです
<!-- lit: [POL] No, that is probably not so. [PLN] The blood of the earth god Njörun was passed down from Quan-sama to Altena-sama.
‖ [POL] Now, the one who can use Gae Bolg is none but Altena-sama [HON].
‖ [PLN] Travant only wanted that power. [POL] It is the sort of thing that man would do. -->
‖

**Leif:** ならば姉上はだまされ､
利用されているのだな
トラバントめ､酷いことを･･･‖

フィン､姉上をおたすけしよう
真実を伝え､共に力を合わせて､
父上､母上の無念をはらしたい！\
<!-- lit: Then elder sister {-ue} has been deceived and is being used. Travant, the wretch, doing a cruel thing…
‖ Finn, let us help [HON] elder sister {-ue}. Telling her the truth, joining forces together, I want to clear the bitter regret of Father {-ue} and Mother {-ue}! -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}それができるのは
リーフ様､あなただけです
‖‖

弟のあなたが説得すれば､
アルテナ様も
きっと心を開かれるでしょう‖

どうか王女を､お救いください･･･
<!-- lit: [POL] The one who can do that is only Leif-sama, you {neutral}.
‖ If you {neutral}, her younger brother, persuade her, Altena-sama too will surely open [HON] her heart.
‖ Please, the princess, save [HON]… -->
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
<!-- lit: From here on, we retake Meath Castle. Entire army, attack [ARC] the rebel army! -->
{wait_press}

### Hannibal Holds the Castle
<!-- trigger: Turn 1, Cappadocia phase -->
<!-- setting: EXT. MAP — KAPATHOGIA -->

#### `HannibalDefend`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Hannibal
@right DialogueCnut
**Hannibal:** {font_0}む･･･反乱軍が進軍をはじめたようだな
<!-- lit: Hm… it seems the rebel army has begun to march. -->
**Cnut:** {pause 16}ハンニバル様､
攻撃命令をお出しください
<!-- lit: [POL] Hannibal-sama, please issue [HON] the attack order. -->
{wait_press}
**Hannibal:** {scroll_all}
いや､待て､城の守備にてっするのだ
無用な戦いは､さけねばならん
<!-- lit: No, wait. Stick to the castle's defense. Needless fighting must be avoided. -->
**Cnut:** {pause 16}しか⅛し､それでは･･･
<!-- lit: But, then… -->
{wait_press}
**Hannibal:** {scroll_all}
息子のことはわかっておる
･････だがな､
･･･とにかくしばらくは様子を見よう‖

カナッツ､悪いが､
おまえは城を守ってくれ
<!-- lit: I understand [ARC] about my son. …But, you see, …in any case, for a while let us watch how things go.
‖ Cnut, I am sorry, but you {direct} defend the castle. -->
**Cnut:** {pause 16}はっ､おおせのままに！
<!-- lit: Yes, sir! Just as you command [HON]! -->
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
<!-- lit: [CAS] Even at this age, to be babysitting a brat… -->
**Coirpre:** {pause 16}ディスラーさん､ぼくを返してよ
父さんは戦いたくないんだ
‖‖

ぼくのために
無理をして戦ってほしくない！
<!-- lit: Distler-san, give me back, please. Dad {-san} does not want to fight.
‖ I do not want him to push himself and fight for my sake! -->
‖

**Distler:** うるさい！　だまっていろ！！
‖

ヤツもトラキアの盾とまで言われた武人
今更にげようなどと､かたはらいたいわ
最後まで我らと共に戦ってもらうぞ！\
<!-- lit: [RUD] Noisy! Keep silent!!
‖ That fellow too is a man of war who was even called the Shield of Thracia; to think of running away now, how ridiculous [ARC]. To the end, I will have him fight together with us! -->
**Coirpre:** {pause 16}とうさん･･･ごめんね
<!-- lit: Dad {-san}… I'm sorry. -->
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
<!-- lit: [POL] Please wait! Elder sister {-ue}!! -->
**Altena:** {pause 16}姉上だと！？　･･･おまえは誰だ！
なぜ私を姉と呼ぶ！
<!-- lit: "Elder sister {-ue}", you say!? …Who are you {direct}! Why do you call me elder sister! -->
{wait_press}
**Leif:** {scroll_all}
私は･･･レンスターのリーフです
<!-- lit: [POL] I am… Leif of Leinster. -->
**Altena:** {pause 16}リーフ？　そうか､
おまえがレンスターの王子なのだな
‖‖

私はトラバントの娘､アルテナだ
ねぼけてもらってはこまるな
<!-- lit: Leif? I see. So you {direct} are the prince of Leinster.
‖ I am Travant's daughter, Altena. It is troublesome to have you be half asleep {idiom: talk nonsense}. -->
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
<!-- lit: You {neutral} are the child of my parents, Quan and Ethlyn. Seventeen years ago, those two were killed by Travant.
‖ My sister, who was young, together with Leinster's heirloom Gae Bolg, went missing.
‖ [POL] The spear you {neutral} hold in your hand, that very thing is Leinster's Gae Bolg. -->
**Altena:** {pause 16}なんだと！？　
‖‖

では､私が父だと信じていた人は
実の父のかたきだったと言うのか･･･
まさか･･･そんな･･･‖
<!-- lit: What did you say!?
‖ Then, the person I had believed to be my father was the enemy to be avenged of my real father, you say…? Surely not… that kind of thing… -->

**Leif:** 私を見て下さい
私が言ったことがウソかどうかは､
見ていただけばわかるはず‖

姉上､どうか･･･
<!-- lit: [POL] Please look at me. Whether what I said is a lie or not, if you look [HON], you should understand.
‖ Elder sister {-ue}, please… -->
**Altena:** {pause 16}くっ･･･なぜだ！？
なぜおまえの言葉を
ウソだと言いきれない！！{wait_press}
<!-- lit: [gritted] …Why!? Why can I not flatly say your {direct} words are a lie!! -->
**Leif:** {scroll_all}
姉上･･･！！
<!-- lit: Elder sister {-ue}…!! -->
**Altena:** {pause 16}待て！　･･･父上に確かめてくる
すべてはそれからだ！！
<!-- lit: Wait! …I will go and confirm it with Father {-ue}. Everything is after that!! -->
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
<!-- lit: Altena, what on earth do you mean by this? Once again, leaving your subordinates behind, to come running back alone! -->
**Altena:** {pause 16}父上！　おききしたいことがあります
私が父上の娘ではないというのは､
本当ですか！？‖‖

私はキュアン王の娘なのですか！
<!-- lit: [POL] Father {-ue}! There is something I would like to ask [HON]. That I am not Father {-ue}'s daughter, is it true!?
‖ Am I King Quan's daughter! -->
‖

**Travant:** フッ･･･ついに知ったか
まあ､よかろう
いずれこんな日もくると思っていた‖

確かにおまえはキュアンの娘だ
だがな､それが何だというのだ
‖

お前を育ててやったのは､このわしだ
その事実に変わりはあるまい
<!-- lit: [ARC] [wry]… So you finally found out? Well, that will do. Sooner or later, I thought, a day like this would come.
‖ Certainly you {direct} are Quan's daughter. But, what of it, you say?
‖ It was this I who raised you {direct}. There will be no change in that fact. -->
**Altena:** {pause 16}･･･では､私の本当の両親は､
父上､あなたが･･･
<!-- lit: …Then my real parents, Father {-ue}, you {neutral}… -->
{wait_press}
**Travant:** {scroll_all}
ふふふ､そうだ､おまえの両親､
キュアンとエスリンはわしが殺した
しか⅛し､それがどうしたというのだ？‖

戦争とは殺し殺されるもの
いまさらそんなことを言っても始まるまい
<!-- lit: [ARC] [smug] Yes. Your {direct} parents, Quan and Ethlyn, I killed. But what of it, you say?
‖ War is a thing of killing and being killed. Even if you say such a thing now, it will not [ARC] start {idiom: it is pointless}. -->
<!-- direction: Arion's portrait replaces Travant's on the left after this line. -->
**Altena:** {pause 16}くっ･･･
ゆるせない､私をだまして･･･
父上！　･･･いや､トラバント！！{wait_press}{left}{scroll_all}
<!-- lit: [gritted] …I cannot forgive it, deceiving me… Father {-ue}! …No, Travant!! -->

{close_box}{unload_portrait}
@left Arion
<!-- direction: Arion on the left. -->
よせ！　アルテナ！
<!-- lit: Stop! Altena! -->
**Altena:** {pause 16}兄上！　止めるな！
私はこの男を殺す
誰にも邪魔はさせない！{wait_press}
<!-- lit: Elder brother {-ue}! Do not stop me! I will kill this man. I will not let anyone get in the way! -->
**Arion:** {scroll_all}
そうはいかない！
父上に刃向かうなら､
この私が相手になる！\
<!-- lit: That will not do! If you raise your blade against Father {-ue}, I myself will be your opponent! -->
**Altena:** {pause 16}ま､待て！
私は兄上とは戦えない！！
<!-- lit: W-wait! I cannot fight elder brother {-ue}!! -->
{wait_press}
**Arion:** {scroll_all}
もはやおそいな･･･
死ねっ､アルテナ！
<!-- lit: …It is already too late… [RUD] Die, Altena! -->
**Altena:** {pause 16}あ､兄上･････
<!-- lit: E-elder brother {-ue}… -->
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
<!-- lit: [ARC] …Arion. Did you kill Altena? There was no need to go as far as that, surely…
‖ Well, it is fine. Arion, as it has come to this, I will go out. There is nothing but that now.
‖ The defense of the castle, I ask of you {direct}. -->
‖

**Arion:** おまかせください､父上
<!-- lit: [POL] Leave it to me [HON], Father {-ue}. -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
<!-- lit: To you {direct}, this spear I will leave in trust. Understood? You are to protect Thracia. -->
{wait_press}
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: [POL] Father {-ue}, is this not the Gungnir spear?
‖ Now, at the moment when you are about to go forth to battle [HON], why this? Surely not… Father {-ue}? -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: [ARC] Enough. I am tired. As for the rest, do as you {direct} like. If it is you, they {contempt; =the Liberation Army} too will not hate you. -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: [POL] Make a truce with them, you say? That I find hard to agree to! -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
<!-- lit: [ARC] That is why I am saying do as you like. However, the people, no more, do not make suffer. That is my only wish.
‖ Then, farewell [ARC], Arion! -->
‖

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
<!-- lit: Father {-ue}… -->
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
<!-- lit: [ARC] I see. King Travant has gone forth to battle [HON], has he… I too am a man of war; now, …it cannot be helped [ARC]…
‖ Entire army, charge [ARC], drive off the invaders!! -->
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
<!-- lit: [POL] Father {-ue}… Altena has! …died in battle [HON]. -->
**Travant:** {pause 16}そうか･･･まあ､よい
アリオーンよ
こうなればわしが出る‖‖

もはやそれしかあるまい
城の守りはおまえに頼む
<!-- lit: [ARC] I see… well, it is fine. Arion, as it has come to this, I will go out.
‖ There is nothing but that now. The defense of the castle, I ask of you {direct}. -->
‖

**Arion:** おまかせください､父上
<!-- lit: [POL] Leave it to me [HON], Father {-ue}. -->
**Travant:** {pause 16}おまえには､この槍を預けておく
よいな､トラキアを守るのだ
{wait_press}
<!-- lit: To you {direct}, this spear I will leave in trust. Understood? You are to protect Thracia. -->
**Arion:** {scroll_all}
父上､
これはグングニルの槍ではありませんか
‖

これから出陣されようかというときに
どうしてこれを？
まさか･･･父上？\
<!-- lit: [POL] Father {-ue}, is this not the Gungnir spear?
‖ Now, at the moment when you are about to go forth to battle [HON], why this? Surely not… Father {-ue}? -->
**Travant:** {pause 16}もういい､わしはつかれたのだ
あとはおまえの好きにせよ
おまえならば､奴らも憎んではおらぬ{wait_press}
<!-- lit: [ARC] Enough. I am tired. As for the rest, do as you {direct} like. If it is you, they {contempt; =the Liberation Army} too will not hate you. -->
**Arion:** {scroll_all}
彼らと休戦せよと？
それは同意しかねます！
<!-- lit: [POL] Make a truce with them, you say? That I find hard to agree to! -->
**Travant:** {pause 16}だから好きにせよと言っている
ただ⅛し､民をこれ以上､苦しめるな
わしの願いはそれだけだ‖‖

では､さらばだ､アリオーン！
‖
<!-- lit: [ARC] That is why I am saying do as you like. However, the people, no more, do not make suffer. That is my only wish.
‖ Then, farewell [ARC], Arion! -->

{close_box}{unload_portrait}{pause 16}\
**Arion:** 父上･･･
{wait_press}
<!-- lit: Father {-ue}… -->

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
<!-- lit: ! …Ah, elder brother {-ue}… -->
{wait_press}
**Arion:** {scroll_all}
すまなかった
おまえにきりつけるフリをして
当て身をくらわせた‖

あの時は
そうするしかなかったのだ
<!-- lit: I am sorry. I pretended to slash at you {direct}, and dealt you a body blow.
‖ At that time, there was nothing to do but that. -->
**Altena:** {pause 16}兄上･･･わかっています
でも､父上･･･いえ､トラバント王は？
<!-- lit: [POL] Elder brother {-ue}… I understand. But Father {-ue}… no, King Travant? -->
{wait_press}
**Arion:** {scroll_all}
戦死されたようだ
もはや､戻ってはこられぬだろう
<!-- lit: It seems he died in battle [HON]. Now, he will probably not [ARC] return [HON]. -->
**Altena:** {pause 16}え？　･･･それはどういうことですか？
<!-- lit: [POL] Eh? …What does that mean? -->
{wait_press}
**Arion:** {scroll_all}
おまえはきかぬ方がよい
おまえには･･･父上の心はわか⅛らぬ･･･
<!-- lit: It is better that you {direct} not [ARC] ask. As for you {direct}… Father {-ue}'s heart, you do not [ARC] understand… -->
**Altena:** {pause 16}･･･兄上､
私はこれか⅛らどうすればよいのでしょう
<!-- lit: [POL] …Elder brother {-ue}, what should I do from now on? -->
{wait_press}
**Arion:** {scroll_all}
リーフ王子が待っているだろう
彼のもとに行ってやれ
<!-- lit: Prince Leif is probably waiting. Go to him. -->
**Altena:** {pause 16}でも､それでは兄上は･･･
<!-- lit: But, in that case, elder brother {-ue}… -->
{wait_press}
**Arion:** {scroll_all}
アルテナ･･･
これも運命だ､仕方あるまい\
<!-- lit: Altena… This too is fate. It cannot [ARC] be helped. -->
**Altena:** {pause 16}兄上､休戦しましょう
トラバント王が亡くなったのなら､
もうなんの障害もないはずです‖‖

私は兄上と戦うなんていやです！
<!-- lit: [POL] Elder brother {-ue}, let us make a truce. If King Travant has died, there should surely be no obstacle any more.
‖ I do not want to fight elder brother {-ue}! -->
‖

**Arion:** 父上の最後の言葉をきかなければ
私もそうしていたさ･･･
もういい､アルテナ､行け！‖

今度会うときは戦場だ
そのときは私も手加減はしない､
覚悟しておけよ､アルテナ！\
<!-- lit: If I had not heard Father {-ue}'s last words, I too would have done so… Enough, Altena, go!
‖ The next time we meet will be the battlefield. Then I too will not hold back; be prepared, Altena! -->
**Altena:** {pause 16}兄上･･･
<!-- lit: Elder brother {-ue}… -->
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
<!-- lit: Seliph, in the dungeon a child was held captive, it seems [SAY]. -->
‖

{pause 32}{close_box}{unload_portrait}
@left Coirpre
**Seliph:** きみは？
･･･いったいどうしたんだ？
<!-- lit: Who are you {familiar}? …What on earth has happened? -->
‖

**Coirpre:** ボクは{child_name Coirpre}､
ハンニバル将軍の息子です
あなたは･･･？‖

あっ､解放軍のセリス様なの！？
<!-- lit: [POL] I am [Coirpre/Charlot], General Hannibal's son. And you {neutral}…?
‖ [PLN] Ah, are you Seliph-sama of the Liberation Army!? -->
**Seliph:** {pause 16}うん､そうだよ
きみはハンニバル将軍の息子なのか
でも､どうして地下牢なんかに？{wait_press}
<!-- lit: Yes, that's right. You {familiar} are General Hannibal's son? But why, in something like a dungeon? -->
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
<!-- lit: King Travant took me hostage.
‖ Dad {-san} did not want to fight Seliph-sama, and yet, for my sake, by force…
‖ [POL] Seliph-sama, I beg you! Please take me to where Dad {-san} is.
‖ If he knows I am safe, Dad {-san} should stop the fighting. Please save Dad {-san}!! -->
**Seliph:** {pause 16}そうだったのか･･･
‖‖

わかった､
急いでハンニバル将軍の所へ行こう
今ならまだ間に合うはずだ！{wait_press}
<!-- lit: So that was how it was…
‖ Understood. Let us hurry to General Hannibal's place. If it is now, we should still make it in time! -->

#### `LutetiaSeizedNoCoirpre`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
<!-- direction: Used when no child joins (Cappadocia already seized, or Hannibal dead). -->
<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}セリス､ハンニバル将軍の息子が､
人質として
この城にとらわれていたようだな\
<!-- lit: Seliph, it seems General Hannibal's son was held captive in this castle as a hostage. -->
**Seliph:** {pause 16}ではハンニバルは､子供の為に仕方なく､
戦っていたのか！
なんということだ･･･{wait_press}
<!-- lit: Then Hannibal, for his child's sake, with no choice, had been fighting! What a thing… -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
その{child_name Coirpre}も､
父の死をきいて､姿を消したそうだ
‖

われわれを憎んでいるだろう
･･･あわれな事だな
<!-- lit: That [Coirpre/Charlot] too, hearing of his father's death, vanished, it is said [SAY].
‖ They probably hate us. …A pitiable thing. -->
**Seliph:** {pause 16}くっ･･･
<!-- lit: [gritted] … -->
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
<!-- lit: Dad {-san}, it's me, it's [Coirpre/Charlot]! Stop fighting already!
‖ The Liberation Army has already overcome Lutetia Castle! -->
**Hannibal:** {pause 16}{child_name Coirpre}！？
おまえ･･･無事だったのか！
<!-- lit: [Coirpre/Charlot]!? You {direct}… were you safe!? -->
{wait_press}
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん
ぼくは､セリス様の解放軍に加わりたい
‖

トラキアはもう､
昔のトラキアとはちがう
ぼくは皆のために戦いたいんだ！\
<!-- lit: Yes, Dad {-san}. I want to join Seliph-sama's Liberation Army.
‖ Thracia is already different from the Thracia of old. I want to fight for everyone's sake! -->
**Hannibal:** {pause 16}そうか･･･おまえも大人になったのだな
わかった､{child_name Coirpre}
私もセリス様とともに戦おう{wait_press}
<!-- lit: I see… you {direct} too have become an adult. Understood, [Coirpre/Charlot]. I too will fight together with Seliph-sama. -->
**Coirpre:** {scroll_all}
<!-- speaker: Coirpre / Charlot -->
うん､父さん！
トラキアを解放し､
みんなで帝国に立ち向かうんだ！{wait_press}
<!-- lit: Yes, Dad {-san}! Liberating Thracia, everyone together, we will stand up against the Empire! -->

## Cappadocia Seized: Hannibal, Not Recruited
<!-- trigger: Seize: Cappadocia; if Charlot (or Coirpre) has not talked to Hannibal; once -->

#### `HannibalNotRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}セリス､ハンニバル将軍は､
子供を人質に取られて､
仕方なく我々と戦ったようだな\
<!-- lit: Seliph, it seems General Hannibal, his child having been taken hostage, fought us with no choice. -->
**Seliph:** {pause 16}そうだったのか･･･
ぼくは取り返しのつかないまちがいを
･･･許してください､ハンニバル将軍{wait_press}
<!-- lit: So that was how it was… I, an irreparable mistake… [POL] Please forgive me, General Hannibal. -->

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
<!-- lit: Cappadocia fell into the enemy's hands, you say!? [scornful] Are the Thracian lot nothing but cowards!
‖ It cannot be helped [ARC]; firm up the castle's defense. Until reinforcements from the home country come, hold this castle to the death! -->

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
<!-- lit: So this is Thracia. …[wry] What an outrageous wasteland.
‖ Well, fine. We cannot leave the rebel army alone any longer. Entire army, we charge!
‖ To whoever takes an enemy's head, a reward can be received [HON] from the Emperor. Do not waste this chance! -->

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
<!-- lit: [POL] Seliph-sama, I am Altena, daughter of Quan of Leinster.
‖ Having been told the truth by my younger brother Prince Leif, I have become unable to fight you {neutral} all any more. Please include me [HON] as one of the members of the Liberation Army. -->
**Seliph:** {pause 16}{font_0}アルテナ王女！？
ああっ､あなたが､
リーフ王子の姉上なのですね！‖‖

彼から話をきいて待っていたのです
ありがとう､
王子もきっと喜ぶことでしょう‖

よく決心して下さいました
<!-- lit: [POL] Princess Altena!? Ah, you {neutral} are Prince Leif's elder sister {-ue}, I see!
‖ I heard the story from him and have been waiting. [PLN] Thank you; [POL] the prince too will surely be glad.
‖ You decided well [HON]. -->
‖

**Altena:** {font_0}･･･まだ信じられないほどです
でも､リーフ王子の目を見たときに
全てを悟りました‖

あれは､やさしかった父の眼差し･･･
‖

そして､母の腕に抱かれていた
少女のころの記憶が
ハッキリとよみがえってきました\
<!-- lit: [POL] …It is such that I still cannot believe it. But when I saw Prince Leif's eyes, I realized everything.
‖ [PLN] That was the gaze of my father, who was gentle…
‖ [POL] And the memories of when I was a girl, held in my mother's arms, came back clearly. -->
**Seliph:** {pause 16}{font_0}でも､トラバント王は
いったい､どういうつもりだったのでしょう
‖‖

ご両親を殺しておきながら
まだ幼かったあなたを
国に連れ帰るなんて･･･‖
<!-- lit: [POL] But what on earth did King Travant intend?
‖ Even while having killed your [HON] parents, to bring home to his country you {neutral}, who were still young… -->

**Altena:** 兄には､ゲイボルグの槍を
自分のために使いたかったのだと
言っていたそうです‖

そのために私を･･･
<!-- lit: [POL] To my elder brother, that he wanted to use the Gae Bolg spear for himself, he had said, it seems [SAY].
‖ For that, me… -->
**Seliph:** {pause 16}利用しただけだと？
<!-- lit: Only used you, you say? -->
{wait_press}
**Altena:** {scroll_all}
{font_0}それは･･･私にもわか⅛りません
トラバントは恐ろしい男ですが
私は父親だと信じていました･･･\
<!-- lit: [POL] That… I too do not know. Travant is a fearsome man, but I believed him to be my father… -->
**Seliph:** {pause 16}{font_0}トラバント王･･･
よくわか⅛らない人ですね
<!-- lit: [POL] King Travant… he is a person one does not understand well, isn't he. -->
{wait_press}
**Altena:** {scroll_all}
{font_0}セリス様､お願いがあります
アリオーンは･･･アリオーン王子だけは
助けてほしいのです\
<!-- lit: [POL] Seliph-sama, I have a request. Arion… only Prince Arion, I would like him to be saved. -->
**Seliph:** {pause 16}{font_0}ええ､王子は立派な人だときいています
私も戦いたくはありません
でも､彼はきいてくれるでしょうか{wait_press}
<!-- lit: [POL] Yes, I have heard the prince is an admirable person. I too do not want to fight. But will he listen, I wonder? -->
**Altena:** {scroll_all}
私がもう一度､説得してみます
だから､もう少しだけ時間を下さい！
<!-- lit: [POL] I will try to persuade him once more. So, please give me just a little more time! -->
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
<!-- lit: Lewyn, does Arion still intend to fight? -->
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
<!-- lit: We sent envoys of truce many times, but he does not lend an ear.
‖ On his dragon knight's pride, he will fight to the end, it is said [SAY].
‖ Arion of Thracia, I thought he was a somewhat wiser man, but…
‖ Seliph, now it cannot [ARC] be helped. There is only the final decisive battle. -->
‖

**Seliph:** くっ･･･なぜだ
なぜそこまでして
戦わねばならないんだ･･･{wait_press}
<!-- lit: [gritted] …Why? Why, going as far as that, must one fight… -->

#### `GalatiaSeizedAltenaRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter09GalatiaSeized}{scroll}

<!-- speaker: Seliph (extra line; speaker inferred) -->
{font_0}アリオーン！
あなたにはアルテナの悲しみが
わからないのか！！{wait_press}
<!-- lit: Arion! Do you {neutral} not understand Altena's sorrow!! -->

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
<!-- lit: So the enemy has at last reached Galatia. Good, I will carry out the "Three Dragons" operation. Commit [ARC] all of the dragon knight order that we had been holding.
‖ This is the last chance. Thracia's fate will be decided by this one battle! -->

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
<!-- lit: So you have come… good, let us go! Victory, or else death… That depends on how you {direct} all fight!
‖ Entire army, charge [ARC] into the enemy!! -->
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
<!-- lit: Arion, I cannot [ARC] let you die yet… Come to my side… Hahaha… -->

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
<!-- lit: Lewyn, that Arion has vanished, as they say, is that true? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ
ユリウス皇子の姿を見た者がいる
彼が助け出して､連れ去ったようだ{wait_press}
<!-- lit: Yes. There is one who saw the figure of Imperial Prince Julius. It seems he rescued him and carried him off. -->
**Seliph:** {scroll_all}
ユリウス皇子？　アルヴィス皇帝の子？
<!-- lit: Imperial Prince Julius? Emperor Arvis's child? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}うむ､そしておまえの異父弟にあたる
<!-- lit: Yes, and he counts as your {direct} younger half-brother by a different father. -->
{wait_press}
**Seliph:** {scroll_all}
母親は私と同じ･･･
<!-- lit: The mother is the same as mine… -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}そうだ･･･皇女ディアドラ様
ユリウス皇子は母親から
シャーマンとしての力を受け継いだ‖‖

だからリターンもリカバーも､
思いのままだ
‖

しか⅛し､それだけではない･･･
ユリウス皇子の本当の力は･･･
<!-- lit: Yes… Imperial Princess Deirdre-sama. Imperial Prince Julius inherited from his mother the power as a shaman.
‖ That is why, Return and Recover too, are as he wishes.
‖ But that is not all… Imperial Prince Julius's true power is… -->
‖

**Seliph:** え･･･？
<!-- lit: Eh…? -->
<!-- speaker: Lewyn -->
**OldLewyn:** {pause 16}･･･暗黒神⅛ロプトウス･･･
<!-- lit: …The dark god Loptous… -->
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
<!-- lit: Hey, Daisy! You {direct}, are you still committing theft! -->
**Daisy:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: [CAS] Yes, once in a while, just a tiny bit. -->
{wait_press}
**Asaello:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: Enough of that. No matter how much you say it is stealing from the enemy, I do not like it. -->
**Daisy:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をかんがえると
しかたないでしょう！
<!-- lit: [CAS] I too, it's not that I'm doing it because I like it. {feminine}
‖ But, you know, considering the Liberation Army's kitchen {idiom: finances}, it can't be helped, right! -->
‖

**Asaello:** {font_0}だけどなぁ･･･
<!-- lit: [CAS] But, you know… -->
**Daisy:** {pause 16}{font_0}それにコノートに残してきた子供達にも
仕送りをしなくっちゃいけないし
あたしも大変なのよ{wait_press}
<!-- lit: [CAS] Besides, to the children left behind in Connacht too, I have to send money, and I too have it hard. {feminine} -->
**Asaello:** {scroll_all}
{font_0}うん､そうだな･･･
あいつら､元気でやってるかな
<!-- lit: [CAS] Yes, that is so… Those guys, I wonder if they are doing well. -->
**Daisy:** {pause 16}{font_0}アサエロも協力してよね
闘技場で賞金を稼いでも､
ムダづかいしないでよ！{wait_press}
<!-- lit: Asaello, you too cooperate, will you? Even when you earn prize money in the arena, do not go wasting it! -->
**Asaello:** {scroll_all}
{font_0}げっ､これはやぶへびだったかな･･･
<!-- lit: [dismayed] Was this a bush-snake {idiom: stirred up trouble for myself}, I wonder… -->
{wait_press}

### Talk Charlot-Hannibal: Adjacent
<!-- trigger: Adjacent: Charlot and Hannibal; if Galatia is seized and they have talked -->

#### `CharlotHannibalAdjacent`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left Hannibal
@right Charlot
**Hannibal:** {font_0}シャルロー･･･
<!-- lit: Charlot… -->
**Charlot:** {pause 16}{font_0}え？　あ､父さんどうしたの？
<!-- lit: Eh? Ah, Dad {-san}, what's wrong? -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}このあいだはすまないことをしたな､
私の為にひどいめにあわせてしまって･･･
‖

軍人の私などに育てられるより､
ふつうの家で育てられたほうが
お前にはよかったのかもしれん･･･\
<!-- lit: The other day I did something I am sorry for, didn't I, putting you through a harsh experience for my sake…
‖ Rather than being raised by the likes of me, a military man, being raised in an ordinary home may have been better for you {direct}… -->
**Charlot:** {pause 16}父さん！　そんな事ないよ！
ボクは､今とてもみたされているんだ
‖‖

だって平和のために
ボクの力を役立てられるんだ
こんな幸せなことないよ‖
<!-- lit: Dad {-san}! That is not so! I am very fulfilled right now.
‖ Because, for the sake of peace, I can put my power to use. There is no happiness like this! -->

**Hannibal:** {font_0}そうか･･･
<!-- lit: Is that so… -->
**Charlot:** {pause 16}{font_0}それにね
<!-- lit: And besides, you know. -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}･･･ん？
<!-- lit: …Hm? -->
**Charlot:** {pause 16}{font_0}ボクは父さんの事､誇りに思ってるよ
‖‖

カパトギアの民にはしたわれてるし
それに､孤児のボクを
育ててくれたんだもの‖
<!-- lit: [CAS] I am proud of Dad {-san}.
‖ You are admired by the people of Cappadocia, and besides, it is because you raised me, an orphan. -->

**Hannibal:** {font_0}そうか･･･ありがとう､
立派に育ってくれた･･･
‖

そうだ､お前にこの杖をわたすんだった
城のおくにねむっていたのだが
お前なら使えるだろう\
<!-- lit: I see… Thank you, you grew up splendidly for me…
‖ That's right, I was going to hand you {direct} this staff. It was sleeping in the depths of the castle, but if it is you {direct}, you can probably use it. -->
**Charlot:** {pause 16}{font_0}へぇー､なんだかすごい杖だね
ありがとう､父さん
<!-- lit: [CAS] Wow, it's an amazing staff somehow. Thank you, Dad {-san}. -->
{wait_press}

### Talk Febal-Patty
<!-- trigger: Talk: Febal → Patty -->

#### `FebalPattyTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Febal
@right Patty
**Febal:** {font_0}おい､パティ！
おまえ､まだ盗みを働いているのか！
<!-- lit: Hey, Patty! You {direct}, are you still committing theft! -->
**Patty:** {pause 16}{font_0}うん､たまにちょこっとね
<!-- lit: [CAS] Yes, once in a while, just a tiny bit. -->
{wait_press}
**Febal:** {scroll_all}
{font_0}いいかげんにしろよ
いくら敵から盗むと言っても､
俺はイヤだぜ\
<!-- lit: Enough of that. No matter how much you say it is stealing from the enemy, I do not like it. -->
**Patty:** {pause 16}{font_0}あたしだって
好きでしてるわけじゃないわ
‖‖

でもさ､解放軍の台所をおもうと
しかたないでしょう！
<!-- lit: [CAS] I too, it's not that I'm doing it because I like it. {feminine}
‖ But, you know, thinking of the Liberation Army's kitchen {idiom: finances}, it can't be helped, right! -->
‖

**Febal:** {font_0}だけどな･･･
｢海賊の子はやっぱり盗賊か｣とか言って
おもしろがるヤツもいるんだ‖

もちろん俺､ぶっとばしてやったけど･･･
<!-- lit: [CAS] But, you know… There are even guys who say things like "A pirate's child is a thief after all, huh" and find it amusing.
‖ Of course I knocked them flying, though… -->
**Patty:** {pause 16}言いたい人には言わせておけばいいの､
{play_sfx2b $E1}あたしは気にしない
{wait_press}{play_song $5B}{scroll_all}

だってあたしたちの母さん､
聖戦士ウルの血を引く戦士だったのよ
‖

その話をレヴィンさんからきいたとき､
あたしうれしくて涙が出てきちゃった
<!-- lit: [CAS] Those who want to say it, just let them say it. {feminine} I don't mind.
‖ Because our Mom {-san} was a warrior of the blood of holy warrior Ullr, you know. When I heard that story from Lewyn-san, I was so happy tears came out. -->
‖

**Febal:** {font_0}うん､俺もさ･･･
だって俺達､孤児だったし､
ずっとみ⅛じめに暮らしてきたから‖

まさか母さんが
そんな高貴な人だとは思わなかった
パティは母さんのこと､おぼえてるか？\
<!-- lit: Yes, me too, you know… Because we were orphans, and had been living miserably all along,
‖ I never thought Mom {-san} was such a noble person. Patty, do you remember Mom {-san}? -->
**Patty:** {pause 16}{font_0}ううん､ぜんぜん･･･お兄ちゃんは？
<!-- lit: No, not at all… How about big brother {-chan}? -->
{wait_press}
**Febal:** {scroll_all}
俺は･･･少しだけ･･･
とてもきれいでさ･･･やさしい人だった･･･
<!-- lit: I… just a little… She was very beautiful, you know… a gentle person… -->
**Patty:** {pause 16}{font_0}それで母さんは･･･
ブリギッド母さんは死んじゃったの？
<!-- lit: [CAS] So Mom {-san}… did Mom {-san} Brigid die? -->
{wait_press}
**Febal:** {scroll_all}
{font_0}それはわか⅛らない
パティ､この戦争が終わったら
二人で捜しに行こうよ‖

ブリギッド母さん･･･そして･･･
まだ､なまえもわからない父さんをさ･･･
<!-- lit: That I do not know. Patty, when this war is over, let us go searching, the two of us.
‖ Mom {-san} Brigid… and… Dad {-san}, whose name we still do not even know… -->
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
<!-- lit: [POL] Altena-sama. I am called [HON] Finn, a knight of Leinster. Please be acquainted [HON] with me. -->
**Altena:** {pause 16}{font_0}あなたがフィン殿ですね
リーフから話はきいています
‖‖

今まで弟を守ってくれてありがとう
礼を言います
<!-- lit: [POL] You {neutral} are Finn-dono, I see. I have heard about you from Leif.
‖ [PLN] Thank you for protecting my younger brother until now. [POL] I offer thanks. -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}いえ､アルテナ様･･･
私はあなたに､わびねばなりません
‖

まさか生きておられたとも知らず
隣国にありながら､
救い出すこともできなかった‖

今はただ､悔やまれてなりません･･･
<!-- lit: [POL] No, Altena-sama… I, to you {neutral}, must [ARC] apologize.
‖ [PLN] Not knowing, never imagining, that you were alive [HON], while being in the neighboring country, I was not even able to rescue you.
‖ [POL] Now I can only be unable to help regretting… -->
**Altena:** {pause 16}{font_0}フィン殿･･･
あなたは泣いておられるのですか･･･
どうして･･･{wait_press}
<!-- lit: [POL] Finn-dono… Are you weeping [HON]…? Why…? -->
**AdultFinn:** {scroll_all}
<!-- speaker: Finn -->
{font_0}これは･･･
無様なところをお見せしました
申し訳ありません･･･\
<!-- lit: [POL] This is… I have let you see [HON] an unsightly state. I am sorry… -->
**Altena:** {pause 16}{font_0}かすかに･･･記憶があります･･･フィン･･･
私はあなたが大好きでした･･･
あなたに甘えてばか⅛りいた･･･‖‖

そうですね､フィン殿･･･
<!-- lit: [POL] Faintly… there is a memory… Finn… I loved you {neutral} very much… [PLN] I did nothing but lean on you {neutral}…
‖ [POL] That is so, Finn-dono… -->
‖

<!-- speaker: Finn -->
**AdultFinn:** {font_0}アルテナ様､私は･･･
<!-- lit: [POL] Altena-sama, I… -->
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
<!-- lit: [POL] Why, Altena-sama, I have heard [HON] the story. [PLN] You {neutral} too, it is a pitiable [HON] matter. -->
**Altena:** {pause 16}{font_0}ハンニバル将軍･･･
将軍も解放軍に協力されるのですね
‖‖

よかった･･･
あなたまで敵にしては､私は戦えません
<!-- lit: [POL] General Hannibal… The general too is cooperating [HON] with the Liberation Army, I see.
‖ I am glad… If I made even you {neutral} an enemy, I could not fight. -->
‖

**Hannibal:** {font_0}うむ､それでアリオーン殿は
どうされたのだ？
<!-- lit: Yes, and so Arion-dono, what did he do [HON]? -->
**Altena:** {pause 16}兄･･･いや､アリオーンは
私のいうことに耳をかそうとしません､
できれば将軍から説得してほしいのです{wait_press}
<!-- lit: [POL] My elder brother… no, Arion, does not try to lend an ear to what I say. If possible, I would like the general to persuade him. -->
**Hannibal:** {scroll_all}
姫が言って無理なら他に方法はあるまい
‖

アリオーン殿は
武人として死にたいのだろう､
もはやあきらめることだ\
<!-- lit: If it is impossible even when the princess {hime} speaks, there is no other way [ARC].
‖ Arion-dono probably wants to die as a man of war; now, the thing to do is give up. -->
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
<!-- lit: I understand the feeling… But, you see, a man is that sort of thing.
‖ Arion-dono probably does not want to show the princess {hime} an unsightly figure; understanding him is what to do… Princess {hime} Altena. -->

### Talk Julia-Seliph
<!-- trigger: Talk: Julia → Seliph -->

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}セリス様､おけがはありませんか
<!-- lit: [POL] Seliph-sama, is there no injury [HON]? -->
**Seliph:** {pause 16}{font_0}ああ､大丈夫だ
ユリアこそ､気をつけるんだよ
<!-- lit: Yes, I am all right. Julia is the one who should take care. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様･･･
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{font_0}うん？　どうしたの？
<!-- lit: Hm? What is the matter? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}いえ､何でもありません･･･
<!-- lit: [POL] No, it is nothing… -->
**Seliph:** {pause 16}今日のユリアは少しおか⅛しいよ
何か気になることでもあるの？
<!-- lit: Today, Julia is a little strange. Is there something or other on your mind? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}･･･なんだか不安なんです･･･
セリス様と離ればなれになって､
もう二度と会えないような気がします‖

わたし･･･恐いのです･･･
<!-- lit: [POL] …Somehow I am uneasy… I have a feeling that I will be separated from Seliph-sama and never be able to meet again.
‖ I… am scared… -->
**Seliph:** {pause 16}大丈夫だよユリア
‖‖

前にも言っただろう
ボクはユリアを守る､そう決めたんだ
だから信じてほしい‖
<!-- lit: It is all right, Julia.
‖ I said it before too, didn't I? I will protect Julia; that is what I decided. So I want you to believe me. -->

**Julia:** {font_0}ええ･･･信じています･･･
ごめんなさい､セリス様･･･
わたし､困らせてばか⅛りで\
<!-- lit: [POL] Yes… I believe you… I am sorry, Seliph-sama… I am always only troubling you. -->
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
<!-- lit: From the long journey, your tiredness has come out.
‖ Once this battle ends, we will go to the free city of Miletos, so you should rest there for a while.
‖ Ah, that's right! Shall the two of us go shopping in town? I will buy whatever Julia likes for you.
‖ But things that are too expensive are no good, because Lewyn will scold us. -->
‖

**Julia:** {font_0}セリス様ったら･･･
でも､うれしい･･･ありがとう･･･
<!-- lit: [CAS] Honestly, Seliph-sama… But I am happy… thank you… -->
**Seliph:** {pause 16}{font_0}やっと笑ってくれたね､よかった
<!-- lit: You finally smiled for me, didn't you? I am glad. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様､少しだけ目を閉じて･･･
<!-- lit: Seliph-sama, close your eyes for just a little while… -->
**Seliph:** {pause 16}{font_0}うん？　･･･どうしたの･･･？
<!-- lit: Hm? …What is the matter…? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に魔法防御を高める
マジックシールドの呪文をかけます
<!-- lit: [POL] I will cast on Seliph-sama the incantation of the Ochain, which raises magic defense. -->
**Seliph:** {pause 16}{font_0}えっ！？　でもその呪文を使うと
ユリアが危険じゃないのか？
<!-- lit: Eh?! But if you use that incantation, isn't Julia in danger? -->
{wait_press}
**Julia:** {scroll_all}
大丈夫です･･･
わたしの最後のわがままだと思って
言うとおりにしてください
<!-- lit: [POL] It is all right… Thinking of it as my last selfish wish, please do as I say. -->
**Seliph:** {pause 16}{font_0}ユリア･･･
<!-- lit: Julia… -->
{wait_press}
**Julia:** {scroll_all}
{font_0}セリス様に､
どうか神のご加護がありますように･･･
<!-- lit: [POL] Upon Seliph-sama, please, may there be god's protection [HON]… -->
{wait_press}

### Talk Laylea-Charlot
<!-- trigger: Talk: Laylea → Charlot -->

#### `LayleaCharlotTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Laylea
@right Charlot
**Laylea:** {font_0}あなた､シャルローって言うんだってね
<!-- lit: [CAS] You {neutral} are called Charlot [SAY], aren't you? -->
**Charlot:** {pause 16}{font_0}えっ･･･お姉さんは？
<!-- lit: Eh… and elder sister {-san}? -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}あたしはレイリアよ
シャルローは踊り子って見たことないの？
<!-- lit: [CAS] I am Laylea. Charlot, have you never seen a dancer? {feminine} -->
**Charlot:** {pause 16}{font_0}うん･･･ボクはまだ･･･
<!-- lit: Yeah… I haven't yet… -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}うふっ､
またヒマな時にでもいらっしゃいね
あたしの踊りをみせてあげるから\
<!-- lit: [CAS] [amused] Come [HON] again when you have free time or something, all right? Because I will show you my dance. -->
**Charlot:** {pause 16}{font_0}う､うん･･･
<!-- lit: Y-yeah… -->
{wait_press}

### Talk Lene-Coirpre
<!-- trigger: Talk: Lene → Coirpre -->

#### `LeneCoirpreTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lene
@right Coirpre
**Lene:** {font_0}あなたはコープルでしょう
<!-- lit: [POL] You {neutral} are Coirpre, aren't you? -->
**Coirpre:** {pause 16}{font_0}あっ､う､うん･･･
<!-- lit: Ah, y-yeah… -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルも孤児なんだってね
小さいころの記憶はないの？
<!-- lit: [CAS] Coirpre is an orphan too [SAY], right? Do you have no memories of when you were little? {feminine} -->
**Coirpre:** {pause 16}{font_0}うん､ぜんぜんない
父さんがダーナの街でひろってくれた時
ボクはまだ赤んぼうだったって･･･{wait_press}
<!-- lit: [CAS] Yeah, none at all. When Dad {-san} picked me up in the town of Dahna, I was still a baby [SAY]… -->
**Lene:** {scroll_all}
{font_0}あなたもダーナで！？
<!-- lit: You {neutral} too, in Dahna?! -->
**Coirpre:** {pause 16}{font_0}リーンさんはダーナを知っているの？
<!-- lit: Does Lene-san know Dahna? -->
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
<!-- lit: I grew up in the abbey of that town.
‖ When I was about two, I think, [CAS] a young woman who seemed to be a dancer left me at the abbey and went away [SAY].
‖ [PLN] The reason I became a dancer, you see,
‖ is because I thought that someday I might be able to meet Mother {-sama}.
‖ So, though it is embarrassing, I learned it on my own. {feminine} -->
**Coirpre:** {pause 16}{font_0}ふーん､リーンさんってえらいんだね
ボク､少し誤解をしていたみたいだ
<!-- lit: [CAS] Hmm, Lene-san is admirable, aren't you? It seems I had a bit of a misunderstanding. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}コープルは踊り子がきらいなのね
<!-- lit: Coirpre, you dislike dancers, don't you? {feminine} -->
**Coirpre:** {pause 16}{font_0}うん､きらいだった
でも､リーンさんは好きだよ
<!-- lit: Yeah, I disliked them. But Lene-san, I like. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}ふふっ､ありがと､コープル
<!-- lit: [CAS] [amused] Thanks, Coirpre. -->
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
<!-- lit: [CAS] Hmm, you {blunt} are [Coirpre/Charlot]?
‖ Because they say you are General Hannibal's child, I wondered what kind of amazing person you would be, and—what, just a child… -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}きみだって子供じゃないか
<!-- lit: You {familiar} are a child yourself, aren't you? -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}あら､失礼しちゃうわね
あたしが子供に見えるとでも言うの
<!-- lit: [CAS] Oh, how rude! Are you even saying I look like a child? {feminine} -->
<!-- speaker: Coirpre / Charlot -->
**Coirpre:** {pause 16}{font_0}うん､見えるよ
<!-- lit: Yeah, you look like one. -->
{wait_press}
**Patty:** {scroll_all}
<!-- speaker: Patty / Daisy -->
{font_0}うっ･･･あんた･･･かわいくない！
<!-- lit: [CAS] [embarrassed] …You {blunt}… are not cute! -->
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
<!-- lit: [POL] You are General Hannibal, aren't you? We have fought a worthless [ARC] battle. I apologize [HON]. -->
**Hannibal:** {pause 16}{font_0}セリス殿か･･･
息子を助けてくれたそうだな
わしこそ､わびねばならぬ･･･{wait_press}
<!-- lit: Seliph-dono, is it… So you saved my son [SAY]. It is I [ARC] who must apologize [ARC]… -->
**Seliph:** {scroll_all}
将軍はトラキアの盾とまで言われた
名誉ある武人です
‖

それを人質を取ってまで戦わせるとは･･･
トラバント王のやり方は卑劣すぎます
<!-- lit: [POL] General, you are an honorable man of war, even called the Shield of Thracia.
‖ And yet, to go so far as to take a hostage to make you fight… King Travant's way of doing things is too base. -->
**Hannibal:** {pause 16}{font_0}あの男も哀れなのだ
人を裏切り続けてきたから
誰も信じることができなくなった‖‖

だがあれでは､
人の心はついては行くまい･･･
<!-- lit: That man too is pitiable. Because he has kept betraying people, he became unable to trust anyone.
‖ However, like that, people's hearts will not follow [ARC] him… -->
‖

**Seliph:** 将軍､どうか若い私たちを
おみちびきください
私たちには将軍の力が必要なのです\
<!-- lit: [POL] General, please guide [HON] us who are young. We need the General's strength. -->
**Hannibal:** {pause 16}{font_0}うむ､
わしのような老人でよければ力になろう
セリス殿､よろしくたのむぞ{wait_press}
<!-- lit: Yes, if an old man like me [ARC] will do, I shall lend my strength. Seliph-dono, I am counting on you. -->

## Events

### Hawk Visits Lutetia
<!-- trigger: Enters castle: Hawk at Lutetia -->

#### `HawkLutetiaVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianYoungMan
@right Hawk
<!-- speaker: Civilian -->
**CivilianYoungMan:** {font_0}ヘヘヘ･･･♥
<!-- lit: [cheeky]… ♥ -->
**Hawk:** {pause 16}･････？
<!-- lit: …? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}オイラ､このあいだ広場の木の下で
女の子に告白されちゃってさ･･･
‖

あんたにも､
このハッピーな気分を分けてあげたいな
<!-- lit: [CAS] The other day, under the tree in the plaza, a girl confessed to me {rustic}, you see…
‖ With you {blunt} too, I want to share this happy {loanword} feeling. -->
**Hawk:** {pause 16}{font_0}･･････
<!-- lit: … -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
{font_0}そうだ！　あんた解放軍の人だろ
村に伝わる秘伝の書とクスリをあげるよ！
<!-- lit: [CAS] That's right! You {blunt} are someone from the Liberation Army, aren't you? I will give you the book of secrets and medicine handed down in the village! -->
**Hawk:** {pause 16}{font_0}ど､どうも･･･
<!-- lit: Th-thanks… -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
<!-- speaker: Civilian -->
恋っていいよね･･･
あんたも恋をしなよ
<!-- lit: [CAS] Love is nice, isn't it… You {blunt} fall in love too. -->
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
<!-- lit: [POL] The villages around here originally lived [HON] in peace as territory of the Leinster royal house.
‖ However, after the previous battle, we ended up being occupied by the Thracia army. -->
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
<!-- lit: [ARC] King Travant is a ruthless man, but Prince Arion and Princess Altena are very gentle children.
‖ The two have been close since they were young, you see; it would be good if nothing unfortunate happens, but… -->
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
<!-- lit: General Hannibal of Cappadocia is a renowned general vying for first or second even in Thracia, you see.
‖ Because he was running about battlefields from when he was young, he has not married, but ten-odd years ago he saved an orphan, you see,
‖ and has raised him like his own child. He is truly a gentle person [HON]. -->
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
<!-- lit: General Distler of Lutetia is King Travant's waist-pouch {idiom: hanger-on}.
‖ [RUD] Even though he has no ability, he acts all high and mighty—a completely nasty {emphatic} bastard! -->
{wait_press}

### Village 4: Special
<!-- trigger: Visit: village 4 by Jeanne or Hermina -->

#### `Village4Special`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Shannan
{right}{open_box}{load_unit1_portrait}\
<!-- speaker: Shannan Impostor -->
**Shannan:** 美しい･･･
<!-- lit: Beautiful… -->
<!-- speaker: Visitor -->
{right}{pause 16}え････？
<!-- lit: Eh…? -->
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
<!-- lit: Ah, excuse me. Actually, I am one called Prince Shannan of Isaach;
‖ because you {neutral} are so exceedingly beautiful, I could not help calling out to you.
‖ By the way, if you do not mind, how about dinner {loanword} or something together [HON]? I know a place with good food, but… -->

<!-- speaker: Visitor -->
{right}{pause 16}{font_0}････････
<!-- lit: … -->
{wait_press}
**Shannan:** {scroll_all}
<!-- speaker: Shannan Impostor -->
{font_0}どうしたのです？
私がシャナン王子と知って
かたくなっていらっしゃるのかな？‖

大丈夫､私はこう見えても
庶民とのふれあいを大切にしているから
<!-- lit: [POL] What is the matter? [PLN] Learning that I am Prince Shannan, have you stiffened up [HON], I wonder?
‖ It is all right, because even though I look like this, I value contact with ordinary folk. -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}･･･そう･･･あなたが･･･
じゃ､バルムンクを見せてよ
一度､見てみたかったの{wait_press}
<!-- lit: [CAS] …So… you {neutral} are… Then show me Balmung! I have wanted to see it once. {feminine} -->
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
<!-- lit: [CAS] Eh! B-Balmung? Ah, Balmung, right…
‖ Th-this here… it is a shield with a dragon carved on it…
‖ Aside from that, how about it? Dinner {loanword}, that is. -->
<!-- speaker: Visitor -->
{right}{pause 16}{font_0}ばかね！
バルムンクは盾なんかじゃないわ
‖‖

それにシャナン様はもっとステキな方よ！
<!-- lit: [CAS] You fool! Balmung is not some shield!
‖ Besides, Shannan-sama is a much more wonderful person [HON]! {feminine} -->
‖

<!-- speaker: Shannan Impostor -->
**Shannan:** {font_0}ま､まさかお前･･･解放軍の戦士！！？
‖

ご､ごめんよ､
シャナン様のなまえを使うと
女の子はイチコロだったもんだからさ‖

この盾をやるから見逃してくれよっ
<!-- lit: [CAS] N-no way, you {direct}… a warrior of the Liberation Army?!
‖ S-sorry! Because when I used Shannan-sama's name, girls fell in one shot {slang}, you see.
‖ I will give you this shield, so let me off! -->
{pause 30}{scroll}

<!-- speaker: Visitor -->
{close_box}{unload_portrait}{right}{font_0}まったく､なんて人なの！
でもまあ､いいわ
盾なら守備力のたしになるし･･･{wait_press}
<!-- lit: Honestly, what a person! Still, well, it is fine. If it is a shield, it will help my defense anyway… {feminine} -->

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
<!-- lit: [CAS] I heard it by rumor, but reinforcements are coming from the Empire [SAY].
‖ The commander is a knight of Silesse called Musar, and his father was killed by the rebel army [SAY].
‖ Because it seems he hates you {blunt} all, be careful. -->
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
<!-- lit: [CAS] Whoa, you {blunt} lot are amazing. Did you beat the reinforcements that came from the Empire? -->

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
<!-- lit: [ARC] Is the talk that a priest of the dark cult has come to Galatia true, I wonder?
‖ It is not that I do not understand King Travant's feelings too, but
‖ joining hands with the Loptyr cult alone is something one must absolutely never do, and yet… Ah, what a rash thing the king has done!
‖ Because I give you {archaic} this Barrier Ring, I ask you, please save [HON] Thracia! -->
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
<!-- lit: [POL] Elder brother {-ue}, please stop already! What meaning is there in a battle like this! -->
**Arion:** {pause 16}アルテナか･･･元気そうだな
おまえと戦えるなら私も本望だ
手加減はしないぞ‖‖

さあ､かかってこい！！
<!-- lit: Altena, is it… You look well. If I can fight you {direct}, that is my dearest wish too. I will not hold back.
‖ Now, come at me!! -->
‖

**Altena:** 兄上･･･
<!-- lit: Elder brother {-ue}… -->
{wait_press}

### Battle Altena
<!-- trigger: Combat: anyone vs Altena; once (skipped if Leif or Finn's own pre-fight scene played) -->

#### `AltenaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Altena
{font_0}やめろ！
お前などにこの私は倒せない！
<!-- lit: Stop! The likes of you {direct} cannot defeat me! -->
{wait_press}

### Battle Arion
<!-- trigger: Combat: anyone vs Arion; once (skipped if Altena's or Seliph's own pre-fight scene played) -->

#### `ArionBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Arion
{font_0}ふっ･･･おろかな･･･
この天槍グングニルが､
目に入らないと見える･･･{wait_press}
<!-- lit: [wry] …Foolish… It seems this lance of heaven, Gungnir, does not enter your sight… -->

### Battle Distler
<!-- trigger: Combat: anyone vs Distler; once -->

#### `DistlerBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDistler
{font_0}なに･･･反乱軍か！？
くそ､油断したわ！
<!-- lit: What… the rebel army?! Damn, I let my guard down! -->
{wait_press}

### Battle Finn-Altena
<!-- trigger: Combat: Finn vs Altena -->

#### `FinnAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right AdultFinn
**Altena:** 悪いが死んでもらう､許せよ･･･
<!-- lit: I am sorry, but I will have you die; forgive me… -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}！　･･･ア､アルテナ様･･･！？
やはりあなたは･･･
<!-- lit: ! …A-Altena-sama…?! After all, you {neutral} are… -->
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
<!-- lit: You {contempt} are Finn? It has been a long time. Still stubbornly alive, are you? -->
<!-- speaker: Finn -->
**AdultFinn:** {pause 16}{font_0}トラバント王､わが主君のうらみ､
今日こそ晴らさせてもらうぞ！
<!-- lit: King Travant, my liege's grudge, today of all days I will clear! -->
{wait_press}
**TravantCh09:** {scroll_all}
<!-- speaker: Travant -->
{font_0}ははは､笑わせるな
貴様のようなザコに何ができる！
死ぬのは貴様の方だ！！{wait_press}
<!-- lit: [RUD] Hahaha, don't make me laugh! What can small fry like you {contempt} do! The one who will die is you {contempt}!! -->

### Battle Hannibal
<!-- trigger: Combat: anyone vs Hannibal; once -->

#### `HannibalBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Hannibal
{font_0}やはり戦わねばならぬのか･･･
これもトラキアのため･･･
しかたあるまい･･･{wait_press}
<!-- lit: [ARC] Must we fight after all…? This too is for Thracia… It cannot be helped… -->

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
<!-- lit: Curse you… What "Liberation Army"… This world has no need for the likes of light.
‖ Loptous-sama's darkness will rule everything! -->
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
<!-- lit: This castle is something entrusted [HON] to me by Hannibal-sama.
‖ Even staking this life, I will not hand [ARC] it over! -->
{wait_press}

### Battle Leif-Altena
<!-- trigger: Combat: Leif vs Altena -->

#### `LeifAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right Leif
**Altena:** {font_0}おまえはレンスターの王子だな
わが国を奪うつもりか！
<!-- lit: You {direct} are the prince of Leinster, aren't you? Do you intend to seize our country! -->
**Leif:** {pause 16}{font_0}ま､待ってください！
あなたと私は･･･
<!-- lit: [POL] W-wait, please! You {neutral} and I are… -->
{wait_press}
**Altena:** {scroll_all}
言うな！　戦場にざれ言は無用だ！！
<!-- lit: Do not speak! On the battlefield, idle words are useless!! -->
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
<!-- lit: [RUD] [sinister] …So you {contempt} are Quan's little brat?
‖ Bloom too is a fool of a man; he should have killed you off quickly. -->
**Leif:** {pause 16}{font_0}トラバント､やっとめぐり会えた･･･
私は･･･この日が来るのを
どんなに待ち望んだことか･･･‖‖

貴様をこの手で殺すことだけをゆめみて
私は生きてきたのだ！！
<!-- lit: Travant, at last I have met you… I… how much I have longed for this day to come…
‖ Dreaming only of killing you {contempt} with these hands, I have lived!! -->
‖

<!-- speaker: Travant -->
**TravantCh09:** {font_0}ふっ･･･おろかな･･･
ゲイボルグも使えぬおまえに
このわしが倒せるものか！‖

死ねっ小僧！
おまえもキュアンと同じようにな！
<!-- lit: [wry] …Foolish… Could you {direct}, who cannot [ARC] even wield Gae Bolg, defeat me [ARC]!
‖ Die, brat! You {direct} too, just like Quan! -->
{wait_press}

### Battle Musar
<!-- trigger: Combat: anyone vs Musar; once -->

#### `MusarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMusar
死ね､反乱軍ども！
帝国に逆らう者は､
死あるのみだ！{wait_press}
<!-- lit: Die, rebel army {contempt}! For those who defy the Empire, there is only death! -->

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
<!-- lit: So you {direct} are Imperial Prince Seliph. Mm, there is no shortcoming as an opponent. Shall I ask for a bout [HON]… -->
**Seliph:** {pause 16}{font_0}アリオーン王子！
あなたはまだわからないのか！！
<!-- lit: Prince Arion! Do you {neutral} still not understand?! -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
{font_0}もう何も言うな！
行くぞ､セリス
このグングニルを受けてみよ！{wait_press}
<!-- lit: Say nothing more! Here I come, Seliph. Try to take [ARC] this Gungnir! -->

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
<!-- lit: [RUD] Hahaha, small fry {contempt} of the rebel army, I [ARC] am Travant!
‖ As a souvenir for the underworld, remember it well! -->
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
<!-- lit: Wh-what… such a thing… [gritted] What bitter regret… Altena… -->
{pause 200}\

### Death Distler
<!-- trigger: Defeated: Distler -->

#### `DeathQuote/Gen2EnemyNPC/Distler`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDistler
{font_0}トラバント様････
････おゆるしを･･･
<!-- lit: Travant-sama… …your forgiveness [HON]… -->
{pause 200}\

### Death Hannibal
<!-- trigger: Defeated: Hannibal -->

#### `DeathQuote/Gen2EnemyNPC/Hannibal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Hannibal
息子よ･･･生きのびてくれ･･･
<!-- lit: My son… survive… -->
{pause 200}\

### Death Judah
<!-- trigger: Defeated: Judah -->

#### `DeathQuote/Gen2EnemyNPC/Judah`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Judah1
{font_0}ふはは･･･
ロプトウス様が復活なされば
･･･お前らなど･･･{pause 200}\
<!-- lit: Hahaha… Once Loptous-sama achieves [HON] his resurrection… the likes of you {direct} lot… -->

### Death Cnut
<!-- trigger: Defeated: Cnut -->

#### `DeathQuote/Gen2EnemyNPC/Cnut`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueCnut
{font_0}ハンニバル様･･･お許し下さい
<!-- lit: [POL] Hannibal-sama… please forgive [HON] me. -->
{pause 200}\

### Death Musar
<!-- trigger: Defeated: Musar -->

#### `DeathQuote/Gen2EnemyNPC/Musar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMusar
{font_0}グランベル帝国･･･ばんざい！
<!-- lit: The Grannvale Empire… long live! -->
{pause 200}\

### Death Travant
<!-- trigger: Defeated: Travant -->

#### `DeathQuote/Gen2EnemyNPC/TravantCh09`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Travant
{font_0}トラキアよ･･･
わが愛しき大地よ･･･ぐふっ
<!-- lit: O Thracia… my beloved [ARC] land… [groan] -->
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
<!-- lit: Altena, come at me without holding back. If I can fight you {direct}, that is my dearest wish too. -->
**Altena:** {pause 16}兄上､どうしてもダメなのか！
<!-- lit: Elder brother {-ue}, is it no good no matter what?! -->
{wait_press}
**ArionCh09:** {scroll_all}
<!-- speaker: Arion -->
見苦しいぞアルテナ
おまえも騎士なら､いさぎよく戦え
<!-- lit: That is unsightly, Altena. If you {direct} too are a knight, fight cleanly. -->
**Altena:** {pause 16}{font_0}くっ･･･兄上･･･
<!-- lit: [gritted] …Elder brother {-ue}… -->
{wait_press}

#### `UnusedAltenaArionDeathQuote`
<!-- box: map/default (224px, 3 rows) -->

@right Arion
{font_0}アルテナ､強くなったな･･･
おれは･･･アルテナ･･･
<!-- lit: Altena, you have grown strong… I {masculine}… Altena… -->
{wait_press}
