# Prologue

## The World Map
<!-- trigger: Before the chapter -->
<!-- setting: EXT. JUGDRAL WORLD MAP -->
<!-- direction: Fade in on the map centred on Grannvale. -->

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Grannvale lights up as the first line prints. -->
{wm_highlight WMH_Grannvale}{font_0}ユグドラル大陸の中央に位置する大国
グランベルは､十二聖戦士の一人､{wait_press}{pause 40}{scroll}

聖者ヘイムによって建国された｡
<!-- lit: Grannvale, the great nation situated at the centre of the Jugdral continent, was founded by the saint Heim, one of the twelve holy-war warriors. -->
{wm_clear_highlight}{pause 10}‖

<!-- direction: A marker appears on Belhalla. The six duchies are marked. -->
{font_0}この国には
ヘイムの子孫である王家の他に､{wmm [140, 28], WMM_Slot0, WMM_Belhalla}‖

{font_0}やはり聖戦士の血をひく
{wmm [164, 124], WMM_Slot6, WMM_GrannvaleDuchies}{font_0}六つの公爵家があり､‖

広大な領地と軍隊を有する
公国の当主として､‖

王国に従属しつつも独自性を保っていた｡
<!-- lit: In this nation, besides the royal house that is Heim's descendants, there were six ducal houses that likewise drew the blood of the holy-war warriors, and as heads of duchies possessing vast domains and armies, while being subordinate to the kingdom, they kept their independence. -->
{wait_press}{clear_wmm WMM_Slot6}{scroll}

<!-- direction: King Azmur's portrait fades in and fades out. Prince Kurth's fades in on the next line. Chalphy is marked; Lord Byron's portrait fades in with his name. Yngvi is marked; Lord Rhing's portrait fades in. Kurth, Byron and Rhing fade together at the end. -->
王国の政治は
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueAzmur1}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}老いたアズムール王に代わって､{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot2, [152, 28]}才知あふれるクルト王子が取り仕切り､
{wait_press}{clear_wmm WMM_Slot0}{scroll}

{wmm [124, 132], WMM_Slot6, WMM_Chalphy}王子の信任厚い
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot3, [100, 72]}{font_0}シアルフィ家の当主バイロン卿が､{clear_wmm WMM_Slot6}‖

{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{font_0}ユングヴィ家のリング卿とともに､
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueRing}{wm_fade_in_portrait WM_PortraitSlot4, [48, 96]}{font_0}これをたすけていた｡{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}
<!-- lit: As for the kingdom's government, in place of the aged King Azmur, Prince Kurth, overflowing with talent and wit, ran it, and Lord Byron, head of House Chalphy, who was thick in the prince's trust, together with Lord Rhing of House Yngvi, was assisting this. -->

<!-- direction: Frisia is marked; Lord Reptor's portrait fades in. Dozel is marked; Lord Lombard's portrait fades in. -->
{wmm [76, 20], WMM_Slot6, WMM_Frisia}宰相の任にあった
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot1, [64, 32]}{font_0}フリージ家のレプトール卿は､{clear_wmm WMM_Slot6}‖

自分の地位がおびやかされることに
危機感をおぼえ､‖

{wmm [116, 52], WMM_Slot6, WMM_Dozel}強欲でしられる
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [132, 56]}{font_0}ドズル家のランゴバルト卿をさそって{clear_wmm WMM_Slot6}‖

反王子勢力を形成｡
<!-- lit: Lord Reptor of House Frisia, who held the office of chancellor, felt a sense of crisis at his own position being threatened, and, drawing in Lord Lombard of House Dozel, known for his greed, formed an anti-prince faction. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

<!-- direction: Velthomer is marked; Arvis's portrait fades in with his name. Edda is marked; Claude's portrait fades in on the second line. -->
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{font_0}ヴェルトマー家の若き当主
{wm_load_portrait WM_PortraitSlot1, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot1, [184, 4]}アルヴィス卿は､{clear_wmm WMM_Slot6}‖

国王を守る近衛軍指揮官の立場から
政治には関与せず､‖

{wmm [190, 100], WMM_Slot6, WMM_Edda}{font_0}エッダ家のクロード神父だけが､一人､
{wm_load_portrait WM_PortraitSlot2, PortraitClaude}{wm_fade_in_portrait WM_PortraitSlot2, [144, 80]}国の危険な状況に不安をおぼえていた｡{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: Lord Arvis, the young head of House Velthomer, from his standpoint as commander of the Royal Guard who protect the king, did not involve himself in politics, and only Father Claude of House Edda, alone, was feeling unease at the nation's dangerous situation. -->

{font_0}そんなおり､
東方より危急の知らせがとどく｡‖
<!-- lit: At such a time, an urgent report arrives from the east. -->

<!-- direction: The camera scrolls east to Isaach and the Aed. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wmm [114, 120], WMM_Slot0, WMM_RibautToDahna}{pause 60}{font_0}イード砂漠の友好都市ダーナが
東の蛮族イザークによって侵略され､{pause 10}{wait_press}{pause 10}{scroll}

住民が虐殺されたというのである｡
<!-- lit: [The report was] that Dahna, a friendly city of the Aed desert, had been invaded by Isaach, the barbarians of the east, and that its inhabitants had been massacred. -->
{pause 10}{wait_press}{pause 10}{clear_wmm WMM_Slot0}{scroll}

<!-- direction: The camera returns to Grannvale. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

蛮族､罰するべしとの声が国中に満ち､
やがて､イザーク討伐の決定が下された｡‖
<!-- lit: Voices [saying] "the barbarians must be punished" filled the whole nation, and before long the decision for a punitive expedition against Isaach was handed down. -->

<!-- direction: Prince Kurth's portrait fades in on the first line. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}クルト王子は､
年老いた父王アズムールに代わり､‖

国中の諸公を率いて出陣｡
<!-- lit: Prince Kurth, in place of his aged father, King Azmur, leading the lords of the whole nation, set out to war. -->
‖

<!-- direction: Lord Byron's portrait fades in on the third line, with his name. -->
そのかたわらにはつねに､
勇壮な武人として知られる‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot2, [100, 72]}{font_0}バイロン卿の姿があった｡
<!-- lit: At his side, always, there was the figure of Lord Byron, known as a valiant warrior. -->
‖

<!-- direction: Kurth's and Byron's portraits fade out. -->
{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}遠征軍が出た後のグランベルには
わずかな兵しか残らなかったが､‖
<!-- lit: In Grannvale after the expeditionary army left, only a few soldiers remained, but -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}国境を接する西のアグストリアと
<!-- lit: with Augustria to the west, which borders [it], -->
{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

{pause 20}\

<!-- direction: The camera pans southwest; **Verdane lights up**. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}南西のヴェルダン王国とは
同盟の関係にあり､{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

後顧のうれいはない筈であった｡
<!-- lit: and the Kingdom of Verdane to the southwest, [Grannvale] was in a relationship of alliance, and there was supposed to be no anxiety about the rear. -->
{pause 10}‖

<!-- direction: The camera pans to the Grannvale–Verdane border. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}しか⅛しその期待は､
あっけなく裏切られた｡‖
<!-- lit: However, that expectation was betrayed all too easily. -->

<!-- direction: A marker arrow is drawn from Evans to Yngvi. Munnir's portrait fades in on the second line, with his name. -->
{wmm [97, 58], WMM_Slot0, WMM_EvansToYngvi}{font_0}ヴェルダン王国の大軍が
{wm_load_portrait WM_PortraitSlot3, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot3, [32, 64]}王子ガンドルフに率いられて､‖

突然､国境を突破し､
ユングヴィ城を包囲したのである｡‖
<!-- lit: The great army of the Kingdom of Verdane, led by Prince Munnir, suddenly broke through the border and surrounded Yngvi Castle. -->

<!-- direction: Edain's portrait fades in on the second line. -->
ユングヴィ家の留守をまもっていたのは
{wm_load_portrait WM_PortraitSlot1, PortraitEdain}{wm_fade_in_portrait WM_PortraitSlot1, [136, 24]}{font_0}その娘､エーディンただ一人｡‖
<!-- lit: The one who was guarding House Yngvi in [its lord's] absence was its daughter, Edain, alone. -->

<!-- direction: Sigurd's portrait fades in. -->
父､バイロン卿から国の守りを託され
わずかな部下とともに城に残った{wm_fade_out_portrait WM_PortraitSlot1}‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [180, 6]}{font_0}シアルフィ公国のシグルド公子は､
この知らせに､がくぜんとする｡‖
<!-- lit: Sigurd, son of the Duke of Chalphy, who, entrusted with the land's defence by his father, Lord Byron, had remained at the castle with a few subordinates, is stunned by this news. -->

エーディン公女とは幼なじみであった｡
<!-- lit: With Edain, the duke's daughter, [he] had been a childhood friend. -->
‖

<!-- speaker: Sigurd (voiced by the narration) -->
｢彼女を蛮族の手に
½わたすわけにはいかない｣‖
<!-- lit: "I cannot hand her over into the barbarians' hands." -->

シグルド公子は､
すぐさま出陣の決意をした｡‖
<!-- lit: Sigurd, the duke's son, at once made the resolve to set out to war. -->

<!-- direction: As the line ends, a marker arrow is drawn from Chalphy to Yngvi. -->
グラン暦　７５７年･･･
こうして運命の扉は開かれた｡{wmm [198, 74], WMM_Slot6, WMM_ChalphyToYngvi}‖
<!-- lit: Grann Calendar, year 757… In this way, the door of fate was opened. -->

{font_0}それがやがて
恐ろしい出来事のまえぶれとなる事も､‖

{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}{font_0}この時は誰一人として
知る由もなかったのである｡{pause 40}‖
<!-- lit: That this would in time become the forerunner of terrible events, at this time not a single person had any means of knowing. -->

## Yngvi Under Siege
<!-- act: Yngvi -->
<!-- trigger: Chapter start -->
<!-- setting: INT. YNGVI CASTLE — THRONE ROOM — UNDER SIEGE -->
<!-- direction: The chapter map fades in on Yngvi. -->

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Midir
@right Edain
**Midir:** {font_0}エーディン様､敵に城を包囲されました
姫様をお守りすべき我々が､
ふがいないばか⅛りに･･･\
<!-- lit: Lady Edain, we have had the castle surrounded by the enemy. Solely because we, who ought to protect the princess, are so unworthy… -->
**Edain:** {pause 16}よいのです､ミデェール
･････皆よく戦ってくれました
私のことは､もういいのです‖‖

今は一人でも多く､生き延びてください
<!-- lit: It is all right, Midir. …Everyone fought well for me. As for me, it is enough now. Now, as many as possible, even one more, please survive. -->
‖

**Midir:** いいえ､エーディン様
皆､最後まで
姫様をお守りする覚悟です‖‖

命にかえても､お守りいたします\
<!-- lit: No, Lady Edain. Everyone is resolved to protect the princess to the last. Even at the cost of our lives, we shall protect you. -->
**Edain:** {pause 8}ありがとう､ミデェール
･････ごめんなさい
<!-- lit: Thank you, Midir. …I'm sorry. -->
{wait_press}

## Chalphy: Sigurd Rides Out
<!-- trigger: Chapter start -->
<!-- setting: INT. CHALPHY CASTLE — THRONE ROOM -->
<!-- direction: Back on the map, Midir appears (green) at the gate of Yngvi and more Verdane units load. More Verdane units appear in the northeast. -->

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Naoise
**Sigurd:** {font_0}ユングヴィの城が
ガンドルフ軍に包囲された
このままではエーディンが危ない‖

ノイッシュ､私は彼女を助けに行く
あとのことは頼ん⅛だぞ！
<!-- lit: Yngvi's castle has been surrounded by Munnir's army. If things stay as they are, Edain is in danger. Naoise, I am going to rescue her. I have entrusted what remains to you! -->
**Naoise:** {pause 16}待って下さい､シグルド様
まさか一人で行かれるつもりでは？
<!-- lit: Please wait, Lord Sigurd. Surely you do not intend to go alone? -->
{wait_press}
**Sigurd:** {scroll_all}
我が軍の主力は
父上と共にイザークへ遠征して
ここに残っている者はわずか⅛しかいない‖

ヴェルダン軍は蛮族とはいえ大軍だ
死ぬことがわかっている戦いに
お前達をまきこめない\
<!-- lit: Our army's main force has gone on campaign to Isaach together with Father, and those remaining here are only a few. The Verdane army, though barbarians, is a great army. I cannot drag you all into a battle in which it is known we will die. -->
**Naoise:** {pause 16}バカなことを言わないで下さい
騎士として生まれた以上
戦いで死ぬのはあたりまえ‖‖

主君一人を死なせて
おめおめと生きてはおれません
私たちも共にまいります‖

アレク､おまえも同じかんがえだろ
<!-- lit: Please don't say foolish things. Since we were born as knights, dying in battle is only natural. Letting our lord die alone, we cannot shamelessly go on living. We too will go with you. Alec, you are of the same thinking, right? -->
‖

@swap right Alec
<!-- direction: Alec's portrait opens on the right. -->
ああ､もちろんだ
しか⅛しユングヴィの城も大事だが
村を助けるのが先じゃないのかな‖

蛮族どもは行く先々の村をおそって
奪い､殺し､焼きつくしているという
‖

手おくれにならないうちに
村々をまわって､守りを固めるように
言わなければならないだろ‖
<!-- lit: Yeah, of course. But although Yngvi's castle is important too, isn't helping the villages first, I wonder? The barbarian scum, they say, attack the villages everywhere they go, plunder, kill and burn [them] to nothing. Before it is too late, we must go round the villages and tell them to strengthen their defences, right? -->

**Sigurd:** 確かにそうだ
民を守ることはわれら騎士の義務だ
アレク､よく言ってくれた\
<!-- lit: Certainly, that is so. Protecting the people is the duty of us knights. Alec, you said it well. -->
**Alec:** {pause 16}いや､本当はオイフェの意見なんです
‖‖

さすがは名軍師といわれた
スサール卿の孫､まだ子供なのに
いろんな事に良く気がつきます‖
<!-- lit: No, actually it is Oifey's opinion. Just as you'd expect of the grandson of Lord Susarl, who was called a famed strategist: though still a child, he notices all sorts of things well. -->

**Sigurd:** オイフェが王宮に来ているのか？
オイフェ､いるなら来なさい
<!-- lit: Oifey has come to the palace? Oifey, if you are here, come. -->
@swap right YoungOifey
<!-- direction: Young Oifey's portrait opens on the right. -->
<!-- speaker: Oifey -->
シグルド様､勝手に来てごめんなさい
でも出撃されるなら､
ぼくも一緒に連れていって下さい‖‖

城で留守番なんていやです
<!-- lit: Lord Sigurd, I'm sorry for coming without leave. But if you are going to sally forth, please take me along too. Minding the castle and such, I don't want [that]. -->
‖

**Sigurd:** しか⅛し､おまえはまだ子供だ
大丈夫なのか
<!-- lit: But you are still a child. Are you all right [with this]? -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}ぼくも､もう十四才になりました
まだ戦うことはできませんが
シグルド様のお世話くらいならできます‖‖

おねがいです
どうか､おそばにおいて下さい
<!-- lit: I too have already turned fourteen. I can't fight yet, but if it's just looking after Lord Sigurd, I can do that. I beg you. Please, keep me by your side. -->
‖

**Sigurd:** わかったよ､オイフェ
おまえが騎士みならいとして
私のところに来てから､もう二年になる‖

そろそろ戦場を経験するのも
悪くはないだろう
ただ⅛し､戦うのはまだ早い‖

しばらくは私のそばにいて
相談相手になってくれ
<!-- lit: All right, Oifey. Since you came to me as a knight apprentice, it has already been two years. It would not be bad for you to experience a battlefield about now. However, fighting is still too early. For a while, stay by my side and be someone I can consult. -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい！　ありがとうございます
<!-- lit: Yes! Thank you very much. -->
‖‖

@swap right Naoise
<!-- direction: Naoise's portrait reopens on the right. -->
シグルド様､
この城の守りはどうしますか？
‖

誰か一人は守備に上がらないと危険です
もし本拠地であるこの城が
敵に奪われたら､われらは全滅します‖
<!-- lit: Lord Sigurd, what will you do about this castle's defence? Unless at least one person goes up to guard it, it is dangerous. If this castle, which is our base, is seized by the enemy, we will be annihilated. -->

@swap left Alec
<!-- direction: Alec opens on the left, opposite Naoise. -->
ノイッシュ､城の守りなら
コイツしかいないぜ！　なっ､アーダン！
<!-- lit: Naoise, if it's castle defence, there's nobody but this guy! Right, Arden! -->
@swap right Arden
<!-- direction: Arden opens on the right. -->
アレクっ､なんで俺なんだよ
<!-- lit: Alec! Why is it me? -->
{wait_press}
**Alec:** {scroll_all}
固い､強い､おそい！
三拍子そろってるのは
おまえしかいないだろう\
<!-- lit: Hard, strong, slow! The one who has all three beats complete, there is nobody but you, right? -->
**Arden:** {pause 16}固い､強いってのはいいけど
おそいってのは気にいらねぇな
<!-- lit: The "hard, strong" part is fine, but the "slow" part, I don't like. -->
{wait_press}{left}{scroll_all}

@swap left Sigurd
<!-- direction: Sigurd reopens on the left. -->
いや､アーダン､私からも頼む
城の守りを任せられるのはおまえだけだ
<!-- lit: No, Arden, I ask it of you too. The only one I can entrust the castle's defence to is you. -->
**Arden:** {pause 16}はぁ､わか⅛りました
そんなら､取りあえず守備に上がります
でもたまには私も出陣させて下さいよ{wait_press}
<!-- lit: Hah, understood. In that case, for now I'll go up to guard duty. But once in a while, please let me go out to battle too. -->
**Sigurd:** {scroll_all}
よし､それでは行こう
とりあえず村を助ける
そしてユングヴィへ！{wait_press}
<!-- lit: Good, then let's go. First we help the villages. And then to Yngvi! -->

## Munnir Takes Yngvi
<!-- trigger: Turn 1, Verdane phase; once -->

### Outside the Walls
<!-- setting: EXT. YNGVI CASTLE — MAP -->

#### `MunnirAttackCastle`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Munnir
{font_0}てめえら､こんなちっぽけな城に
いつまでかかってやがるんでぇ
しゃあねえな･････おれがやってやる{wait_press}
<!-- lit: You bastards, how long are you damn well going to take over such a puny castle? Can't be helped… I'll do it myself. -->

### Battle Munnir-Midir: The Duel at the Gate
<!-- trigger: Combat: Munnir vs Midir -->

#### `MunnirMidirBattleQuote`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Munnir
<!-- speaker: Munnir (pre-battle) -->
{font_0}ふふふ･････あんちゃんよぉ
一人でよくがんばったな
だがそれもこれまでだ､{pause 16}くらえ！{wait_press}
<!-- lit: Heh heh heh… Hey, sonny. You held out well all on your own. But that's as far as it goes. Eat this! -->

#### `MidirCutsceneDeath`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Midir
<!-- speaker: Midir (falling) -->
{font_0}くっ･････エーディン様
･････お許し下さい
<!-- lit: Ngh… Lady Edain… please forgive me. -->
{wait_press}

### The Prize
<!-- setting: EXT. YNGVI CASTLE — MAP -->

#### `MunnirEdainCaptured`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Munnir
**Edain:** {font_0}ああっ､ミデェール･････
<!-- lit: Ah! Midir… -->
**Munnir:** {pause 16}おおっ､これは上玉だな
ユングヴィの姫君か･････ふふ････
よし､おれはこの女を連れて国に帰る‖‖
<!-- lit: Oh! This is top-grade goods. The princess of Yngvi, eh… heh heh… Right, I'm taking this woman and going back to my country. -->
<!-- direction: Daire's portrait opens on the left. Munnir, still on the right, turns to him. -->

@swap left Daire
**Munnir:** あとのことは､
おまえとゲラルドの二人でなんとか⅛しろ
<!-- lit: What remains, you and Gerrard, the two of you, handle somehow. -->
‖

**Daire:** へぇ･･･
<!-- lit: Uh… [yes]. -->
**Munnir:** {pause 16}心配するな
弟のキンボイスの軍と一緒に戻る
‖‖

そうすりゃバーハラまで
攻め上ってやるぜ､なんてったって
この国には今､軍隊はいないんだ‖

俺達のしたいほうだいだぜ
<!-- lit: Don't worry. I'll come back together with my younger brother Cimbaeth's army. If we do that, I'll march up and attack all the way to Belhalla. After all, right now there's no army in this country. It's ours to do whatever we please! -->
‖

**Daire:** へい､わか⅛りやした､お任せを！
<!-- lit: Yes sir, understood, leave it to me! -->
{wait_press}

### The March West
#### `MunnirHurryUp`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Edain
**Munnir:** {font_0}てめぇ､グズグズするんじゃねぇ！
さっさと歩くんだ！！
<!-- lit: You, don't you dare dawdle! Walk, quickly!! -->
**Edain:** {pause 16}･････････
<!-- lit: … -->
{wait_press}

#### `MunnirLowerBridge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Cimbaeth
**Munnir:** {font_0}グランベルの連中が入って来ねぇように
橋を落としておけ！
<!-- lit: So that the Grannvale bunch don't come in, drop the bridge beforehand! -->
<!-- speaker: Soldier -->
**Cimbaeth:** {pause 16}へい､わか⅛りました
<!-- lit: Yes sir, understood. -->
{wait_press}

### Evans Castle
#### `MunnirGerrardConversation`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Gerrard
**Munnir:** {font_0}おい､ゲラルド
おれはマーファ城に帰る
この城はおまえに任すからしっか⅛り守れよ\
<!-- lit: Hey, Gerrard. I'm going back to Marpha Castle. I'm leaving this castle to you, so guard it firmly. -->
**Gerrard:** {pause 16}へい､分か⅛りました
しか⅛しガンドルフ王子､
その女は誰なんです？{wait_press}
<!-- lit: Yes sir, understood. But Prince Munnir, who is that woman? -->
**Munnir:** {scroll_all}
おれの戦利品よ
マーファに連れ帰って妻にする
どうだ､いい女だろう\
<!-- lit: She's my spoils of war. I'll take her back to Marpha and make her my wife. How's that, a fine woman, eh? -->
**Gerrard:** {pause 16}へえ､
思わずよだれがでそうになりますぜ
<!-- lit: Heh. I'm about to drool in spite of myself. -->
{wait_press}
**Munnir:** {scroll_all}
ばかめ､ものほしそうな顔をするな
グランベルを占領したら
おまえにも､好きなだけくれてやる‖

それまではがまんしろ
<!-- lit: Fool, don't make that covetous face. Once we occupy Grannvale, I'll throw you as many as you like too. Until then, hold out. -->
<!-- direction: Edain's portrait opens on the right. -->
@swap right Edain
あなた達はケダモノ⅛です
･･･神よ､どうかこの者たちに
人間としての心を･･･{wait_press}
<!-- lit: You people are beasts. …O God, I beseech you, [give] to these persons a heart as human beings… -->
**Munnir:** {scroll_all}
なにをぶつぶつ言ってやがるんでぇ
さあ､行くぜ！　グズグズするな！！
<!-- lit: What are you damn well muttering? Come on, we're going! Don't dawdle!! -->
{wait_press}

### Yngvi Falls
#### `DaireYngviTakeover`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Daire
行け､野郎ども！
つぎはシアルフィだ！
ついでに村のお宝もまきあげてこい！{wait_press}
<!-- lit: Go, you lot! Next is Chalphy! While you're at it, go and squeeze the villages' treasure out of them too! -->

## Azel and Lex Arrive
<!-- trigger: Turn 2, player phase; once -->
<!-- setting: EXT. NORTHERN ROAD — MAP -->
<!-- direction: Azel and Lex ride in from the top of the map. -->

#### `LexAzelSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Lex
**Azel:** {font_0}レックス､なんとか間にあったようだね
<!-- lit: Lex, it seems we somehow made it in time. -->
**Lex:** {pause 16}ああ､シグルド公子も
ヴェルダンの大軍を相手に
苦戦しているようだな‖‖

俺達が行けばきっと喜ぶだろう
しか⅛しおまえも物好きな奴だ
別に､ほうっておけば良いものを‖
<!-- lit: Yeah. It seems Lord Sigurd is having a hard fight against Verdane's great army. If we go, he'll surely be glad. But you're an odd one too. We could have just left him be, yet… -->

**Azel:** 我が国の主力部隊はイザークへの遠征で
国にはほとんど残っていない
‖

シグルド公子は
シアルフィに残ったわずかな兵だけで
決死の戦いをしようとしている‖

見捨ててはおけないよ
<!-- lit: Our nation's main forces are on the expedition to Isaach, and almost none remain in the country. Lord Sigurd is trying to fight a do-or-die battle with only the few soldiers who remained in Chalphy. I can't just abandon him. -->
**Lex:** {pause 16}ふっ･･･
お前もあいかわらず､すなおじゃねえな
理由はそれだけじゃないだろう{wait_press}
<!-- lit: Heh… As always, you're not straight with me. The reason isn't only that, is it? -->
**Azel:** {scroll_all}
な､なんだよ！
<!-- lit: Wh-what do you mean! -->
**Lex:** {pause 16}ユングヴィのエーディン公女が
心配なんだろう､おまえが彼女の事を
好きなのは知ってるぜ{wait_press}
<!-- lit: You're worried about Lady Edain of Yngvi, right? That you like her, I know. -->
**Azel:** {scroll_all}
バ､バカを言うな！
<!-- lit: D-don't talk nonsense! -->
**Lex:** {pause 16}ほら､もう顔が赤くなってる
はは､可愛い奴だ
<!-- lit: Look, your face is already going red. Ha ha, you're a cute one. -->
{wait_press}
**Azel:** {scroll_all}
レ､レックス！　いい加減にしろよ！
ぼくはもう行くぞ
<!-- lit: L-Lex! Cut it out! I'm going now. -->
**Lex:** {pause 16}ははは､わかったよ､ここはひとつ
俺様の力を見せてやるとするか
<!-- lit: Ha ha ha, all right. Well then, shall I go and show them the power of yours truly? -->
{wait_press}

## Quan, Ethlyn and Finn Arrive
<!-- trigger: Turn 3, player phase; once -->
<!-- setting: EXT. EAST ROAD BY CHALPHY — MAP -->
<!-- direction: Quan, Finn and Ethlyn ride in from the east edge, four frames apart, and halt beside the castle. -->

#### `QuanGroupSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Ethlyn
**Quan:** 間にあったようだな､シグルドは無事か？
<!-- lit: It seems we were in time. Is Sigurd safe? -->
**Ethlyn:** {pause 16}ええ､兄ならきっと大丈夫
でも､兄の側には
魔法を使える者がいないから､‖‖

きっと困っていると思います
私のライブで助けてあげたい･･･
‖

ごめんなさい　キュアン
あなたまで､戦わせて‖

私はレンスター家に嫁いだ身､
もうシアルフィの人間ではないけれど､
黙って見ているのがつらくて･･･‖

兄に代わって､お礼を言います
<!-- lit: Yes, if it's my brother, he's surely fine. But since there's no one at my brother's side who can use magic, I think he must be in trouble. I want to help him with my Live staff… I'm sorry, Quan, for making even you fight. I am one who married into House Leinster, and though I am no longer a person of Chalphy, watching in silence was painful… In my brother's place, I thank you. -->
‖

**Quan:** 礼など無用だ､エスリン
シグルドは私にとっても､大切な親友
‖

まして､おまえを妻にした今では､
彼は私の義兄でもある
おまえ一人を戦わせはしない\
<!-- lit: Thanks and such are needless, Ethlyn. Sigurd is a dear close friend to me too. All the more now that I have made you my wife, he is also my brother-in-law. I will not let you fight alone. -->
**Ethlyn:** {pause 16}ありがとう･･･キュアン
<!-- lit: Thank you… Quan. -->
<!-- direction: Finn's portrait opens on the right. -->
‖‖

@swap right Finn
急ぎましょう､
キュアン様､エスリン様
おそらく､このすぐ先が戦場でしょう{wait_press}
<!-- lit: Let us hurry, Lord Quan, Lady Ethlyn. Probably just ahead of here is the battlefield. -->

## Yngvi Retaken
<!-- trigger: Seize: Yngvi -->
<!-- setting: EXT. YNGVI CASTLE GATE -->

#### `YngviSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
若い騎士が倒れています！
<!-- lit: Lord Sigurd, a young knight is lying fallen here! -->
<!-- direction: Midir opens on the left. -->
‖

@swap left Midir
**Sigurd:** ん･････？
あっ､きみはミデェールじゃないか
どうした､しっか⅛りしろ！‖
<!-- lit: Hm…? Ah! Aren't you Midir? What happened? Hold on! -->

**Midir:** ううっ･････あなたは･･･
･････シグルド様
<!-- lit: Ugh… You are… …Lord Sigurd. -->
**Sigurd:** {pause 16}ミデェール､大丈夫か！？
エーディンはどうしたんだ？
<!-- lit: Midir, are you all right?! What happened to Edain? -->
{wait_press}
**Midir:** {scroll_all}
わか⅛りません､たぶんガンドルフに････
<!-- lit: I don't know. Probably by Munnir… -->
**Sigurd:** {pause 16}そうか･････心配するなミデェール
エーディンは､私が取り返す
きみは安心して体をいやせ{wait_press}
<!-- lit: I see… Don't worry, Midir. Edain, I will take back. You rest at ease and heal your body. -->
**Midir:** {scroll_all}
いえ､シグルド様､私も行きます
エーディン様が気がか⅛りで
とても休んでなどおれません！{wait_press}
<!-- lit: No, Lord Sigurd, I will go too. With Lady Edain weighing on my mind, I can by no means be resting! -->
<!-- direction: Back on the map, Midir appears at Yngvi as Sigurd's unit. -->

## Gerrard Counterattacks
<!-- act: Evans -->
<!-- trigger: Any turn, Verdane phase; if Yngvi is seized; once -->
<!-- setting: EXT. EVANS CASTLE — MAP -->

#### `EvansSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Gerrard
{font_0}なに､デマジオがしくじっただと！？
ガンドルフ王子に城を任されていながら､
なんの役にも立たねぇ奴だ！‖

くそ､ユン川の橋をなおして
もう一度攻め込むぞ！{wait_press}
<!-- lit: What, Daire botched it, you say?! Despite being entrusted with the castle by Prince Munnir, he's a guy of no use whatsoever! Damn, repair the bridge on the Yun River, and we attack in once more! -->

## Arvis Arrives
<!-- trigger: Any turn, Arvis phase; if Yngvi is seized; once -->
<!-- setting: EXT. NORTHERN ROAD — MAP -->
<!-- direction: Arvis rides in from the top of the map and halts. -->

#### `ArvisSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Arvis
<!-- speaker: Arvis (to himself) -->
国王陛下から
様子を見てくるように言われたが
蛮族相手に､こうも手こずるとはな‖

シグルド･･･
貴様もしょせんはそのていどの男か･･･
<!-- lit: I was told by His Majesty the King to go and see how things stand, but to struggle this much against barbarians… Sigurd… are you too, after all, a man of only that calibre… -->
{wait_press}

## Arvis and Sigurd
<!-- trigger: Talk: Sigurd ↔ Arvis -->
<!-- setting: EXT. FIELD — MAP -->

### If Azel Lives
<!-- trigger: Talk: Sigurd ↔ Arvis; if Azel is alive -->

#### `ArvisSigurdTalkAzelAlive`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arvis
@right Sigurd
**Arvis:** {font_0}シグルド公子､久しぶりだな
<!-- lit: Lord Sigurd, it has been long. -->
**Sigurd:** {pause 16}アルヴィス卿！？　どうしてあなたが･･･
<!-- lit: Lord Arvis?! Why are you… -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､
これは陛下からくだされたものだ
受け取ってくれ\
<!-- lit: His Majesty was worried, you see, and commanded me to go and see. And also, this is something bestowed by His Majesty. Receive it. -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: This is a silver sword! …His Majesty, this, to me… Ah, what an honour it is. Lord Arvis, please convey to His Majesty that Sigurd was grateful. -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが君の軍に
加わっているときいたが本当なのか\
<!-- lit: Understood. By the way, Sigurd, I heard that my younger brother Azel has joined your army. Is it true? -->
**Sigurd:** {pause 16}すみません､黙って来たようでしたが
追い返せなかった
‖‖

できればしばらく
わが軍にいてほしいのですが
<!-- lit: I'm sorry. It seemed he came without a word, but I couldn't send him back. If possible, I'd like him to stay in our army a while, but… -->
‖

**Arvis:** そうか･･･いや､無事ならいいんだ
アゼルは母親こそちがうが
私にとって､たった一人の大事な弟‖

できれば側にいてほしいが､
やむをえぬだろう･･･
‖

シグルド､アゼルの事をたのむ
いろいろと教えてやってくれ
<!-- lit: I see… No, if he is safe, it's fine. Azel, though his mother, granted, is different, is to me my one and only dear younger brother. If possible I would want him by my side, but it cannot be helped… Sigurd, I ask you to see to Azel. Teach him all sorts of things. -->
**Sigurd:** {pause 16}お任せ下さい
この戦いが終われば私からも
戻るように説得してみます{wait_press}
<!-- lit: Please leave it to me. When this battle ends, I too will try persuading him to return. -->
**Arvis:** {scroll_all}
それをきいて安心した
では私は王都バーハラにもどる
陛下をお守りせねばならぬからな‖

シグルド､あとは頼ん⅛だぞ
<!-- lit: Hearing that, I am relieved. Then I return to the royal capital, Belhalla. For I must protect His Majesty. Sigurd, I leave the rest to you. -->
{wait_press}

### If Azel Is Dead
<!-- trigger: Talk: Sigurd ↔ Arvis; if Azel is dead -->

#### `ArvisSigurdTalkAzelDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arvis
@right Sigurd
**Arvis:** {font_0}シグルド公子､久しぶりだな
<!-- lit: Lord Sigurd, it has been long. -->
**Sigurd:** {pause 16}アルヴィス卿！？
････どうしてあなたが･･･
<!-- lit: Lord Arvis?! …Why are you… -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､これは陛下がくだされたものだ
受け取ってくれ
<!-- lit: His Majesty was worried, you see, and commanded me to go and see. And also, this is something His Majesty bestowed. Receive it. -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: This is a silver sword! …His Majesty, this, to me… Ah, what an honour it is. Lord Arvis, please convey to His Majesty that Sigurd was grateful. -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが､きみの軍に
加わっているときいたが無事でいるか\
<!-- lit: Understood. By the way, Sigurd, I heard my younger brother Azel had joined your army. Is he safe? -->
**Sigurd:** {pause 16}それが･･･アゼルは･･･
<!-- lit: The thing is… Azel… -->
{wait_press}
**Arvis:** {scroll_all}
戦死したということか
<!-- lit: You mean he died in battle. -->
**Sigurd:** {pause 16}すみません
私の力が足りないばか⅛りに･･･
<!-- lit: I'm sorry. Solely because my strength was lacking… -->
{wait_press}
**Arvis:** {scroll_all}
アゼル･･･ばかな弟だ･･･
<!-- lit: Azel… [you are] a foolish younger brother… -->
{wait_press}

## Evans Taken: the Ending
<!-- trigger: Seize: Evans -->

### Not Here
#### `Ending1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
城内くまなく探したのですが
エーディン様の姿は見あたりません\
<!-- lit: Lord Sigurd, we searched every nook within the castle, but Lady Edain's figure is nowhere to be found. -->
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
<!-- lit: What…! Where in the world is Edain… -->
{wait_press}
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
<!-- lit: Probably she was carried off by Verdane before the castle fell. …I hope she is safe, but… -->
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}
<!-- lit: Ngh… Unforgivable… As long as they don't return Edain, I'll pursue them to wherever it takes. -->

### The King's Envoy
<!-- direction: The camera moves to Evans and fades in. Two green riders, the envoy's party, ride in from the north while the camera follows. -->

#### `Ending2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
バーハラから国王の使者がこられました
<!-- lit: Lord Sigurd, the King's envoy has come from Belhalla. -->
<!-- direction: The old envoy opens on the left. -->
{wait_press}{clear}

@swap left OldEmissary
<!-- speaker: Envoy -->
シグルド殿､
このたびの戦い見事でありました
‖

国王もいたく喜ばれ
そなたに王国聖騎士の称号を下された
<!-- lit: Sir Sigurd, the battle on this occasion was splendid. The King too was greatly pleased, and has bestowed upon you the title of Holy Knight of the Kingdom. -->
**Sigurd:** {pause 16}身にあまる光栄､
陛下へのさらなる忠誠をちかいます
<!-- lit: An honour beyond my deserts. I swear further loyalty to His Majesty. -->
{wait_press}
**OldEmissary:** {scroll_all}
<!-- speaker: Envoy -->
それと､これは重要なことですが､
城を敵に奪われてはなりません
最後まで城が残っていれば､‖

あなた達は軍用金を得られますが､
敵によって破壊されるごとに､
その額は少なくなってしまいます‖

今後の戦いにおいても､
どうかお気をつけ下さい
<!-- lit: And also, this is an important matter: you must not have castles taken by the enemy. If the castles remain to the end, you can obtain war funds, but each time [one] is destroyed by the enemy, that amount ends up becoming less. In future battles too, please take care. -->
{wait_press}

## Talks
<!-- act: Byplay -->
<!-- trigger: Talk command -->

### Talk Ethlyn-Sigurd
<!-- trigger: Talk: Ethlyn → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `EthlynSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Ethlyn
@right Sigurd
**Ethlyn:** 兄上､ご無事でしたか！！
<!-- lit: Brother, you were safe?! -->
**Sigurd:** {pause 16}{font_0}エスリンか､久しぶりだな
よくきてくれた
<!-- lit: Ethlyn, is it. It's been a long time. Good of you to come. -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}ヴェルダンが攻め込んできたときいて
もう心配で心配で･･･でも良かった
お元気そうで\
<!-- lit: Hearing that Verdane had invaded, I was so worried, so worried… But I'm glad. You look well. -->
**Sigurd:** {pause 16}{font_0}エスリンは私がヴェルダンごときに
負けるとでも思ったのか？
<!-- lit: Did Ethlyn think I would lose to the likes of Verdane, or something? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}だってシアルフィには
わずかな兵士しか残っていないと
きいていましたから‖

兄上は昔から
向こう見ずなところがありました
‖

遠征中の父上に代わって
わたしがお助けしなければと思って･･･
<!-- lit: But I had heard that only a few soldiers remained in Chalphy. And you, brother, have had a reckless streak since long ago. In place of Father, who is on campaign, I thought I must help you… -->
**Sigurd:** {pause 16}{font_0}ふふっ､
おまえは昔からしっか⅛り者だった
‖‖

幼いときに亡くなられた母上に代わって
父上や私の面倒を見てくれた
‖

レンスター王家に嫁いで
少しは女らしくなったかと思ったが
今も少しも変わっていない‖

キュアンも大変だろうな､ははは･･･
<!-- lit: Heh heh. You were always the level-headed one. In place of Mother, who passed away when you were small, you looked after Father and me. I thought that, having married into Leinster's royal house, you might have become a little ladylike, but even now you haven't changed the least bit. Quan must have it hard too, ha ha ha… -->
‖

**Ethlyn:** 兄上･･･！
私が口うるさくなったのは
兄上や父上のせいです‖

二人ともだらしないから･･･
<!-- lit: Brother…! That I became naggy is your and Father's fault. Because both of you are so sloppy… -->
**Sigurd:** {pause 16}{font_0}はは､そうかも知れないな
エスリン･･･おまえには感謝してるんだ
‖‖

今度のことでも
本当にすまないと思ってる
何と礼を言えばよいのか･･･‖
<!-- lit: Ha ha, that may be so. Ethlyn… I'm grateful to you. In this matter too, I truly feel sorry. What thanks would be right to say… -->

**Ethlyn:** 兄上･･･
<!-- lit: Brother… -->
{wait_press}

### Talk Quan-Sigurd
<!-- trigger: Talk: Quan → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}シグルド､無事だったか！
<!-- lit: Sigurd, you were safe! -->
**Sigurd:** {pause 16}{font_0}キュアン王子！　どうしてきみが･･･
<!-- lit: Prince Quan! Why are you… -->
{wait_press}
**Quan:** {scroll_all}
{font_0}ヴェルダンとの戦いときいて
ほうっておけなくなった
私も協力させてもらいたい\
<!-- lit: Hearing it was a battle with Verdane, I became unable to leave it alone. I want you to let me cooperate too. -->
**Sigurd:** {pause 16}{font_0}しか⅛し､レンスター王国は大丈夫なのか
トラキアがねらっているときいたが？
<!-- lit: But is the Kingdom of Leinster all right? I heard Thracia is targeting it? -->
{wait_press}
**Quan:** {scroll_all}
{font_0}そうだ
だからフィンしか連れてこれなかった
私のランスリッターは父上にお任せした\
<!-- lit: That's right. So I could bring only Finn. My Lanzenritter I entrusted to Father. -->
**Sigurd:** {pause 16}{font_0}そうか･･･すまないキュアン
きみにまで迷惑をかけて
<!-- lit: I see… Sorry, Quan, for putting trouble even on you. -->
{wait_press}
**Quan:** {scroll_all}
何を言うんだシグルド
これは我々の約束だろう
<!-- lit: What are you saying, Sigurd? This is our promise, isn't it? -->
**Sigurd:** {pause 16}え･･･？
<!-- lit: Eh…? -->
{wait_press}
**Quan:** {scroll_all}
少年の頃､我々三人･･･きみと､
ノディオン王国のエルトシャン､
そして私は､‖

王都バーハラの士官学校で
知り合った
‖

そして､たがいにゆめを語りあい､
どんな時でも助け合っていこうと
誓いあったはずだ\
<!-- lit: When we were boys, we three… you, Eldigan of the Kingdom of Nordion, and I came to know one another at the officers' academy in the royal capital, Belhalla. And telling each other our dreams, we surely swore to one another that we would keep helping each other at any time whatever. -->
**Sigurd:** {pause 16}そうだった･･･
私も忘れてはいない･･･
<!-- lit: So it was… I haven't forgotten either… -->
{wait_press}
**Quan:** {scroll_all}
ヴェルダンの蛮族など
われらが協力すれば
すぐにでも追い払えるさ‖

シグルド､忘れるなよ
きみをこんな戦いで失う事など
私はぜったいに許さないぞ{wait_press}
<!-- lit: The barbarians of Verdane and such, if we cooperate, can be driven off right away. Sigurd, don't forget: losing you in a battle like this, I absolutely will not allow. -->

### Talk Azel-Sigurd
<!-- trigger: Talk: Azel → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `AzelSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Sigurd
**Azel:** {font_0}シグルド公子､ご無事で何よりです
<!-- lit: Lord Sigurd, your being safe is better than anything. -->
**Sigurd:** {pause 16}きみはヴェルトマー家のアゼル公子？
どうしてここへ？
<!-- lit: You're Lord Azel of House Velthomer? Why [have you come] here? -->
{wait_press}
**Azel:** {scroll_all}
ヴェルダンとの戦いに
少しでもお役に立ちたいと
レックスと共に駆けつけました‖

ぼく達も共に戦うことをお許し下さい
<!-- lit: Wishing to be of use, even a little, in the battle with Verdane, I rushed here together with Lex. Please permit us too to fight alongside you. -->
**Sigurd:** {pause 16}むろん願ってもない事だが､きみの兄上
･･･アルヴィス卿はご承知なのか
<!-- lit: Of course it is more than I could wish for, but your elder brother… does Lord Arvis know and consent? -->
{wait_press}
**Azel:** {scroll_all}
いえ･･･兄は国王側近として
近衛軍の指揮を任されています
‖

ぼくも王都バーハラを離れてはならぬと
きつく言われておりました
<!-- lit: No… my brother, as the king's close aide, is entrusted with command of the Royal Guard. I too had been sternly told that I must not leave the royal capital, Belhalla. -->
**Sigurd:** {pause 16}そうだろうな､しか⅛しそれでは
後からおしか⅛りを受けるのではないか
<!-- lit: That would be so. But then, won't you receive a scolding later? -->
{wait_press}
**Azel:** {scroll_all}
言いにくいことですが
･･･ぼくは兄が恐ろしいのです
あの人の側にいると息がつまりそうで･･･‖

それに･･･できの悪い弟など
あの人にとっても､
足手まといなだけですから･･･\
<!-- lit: It's a hard thing to say, but… I am afraid of my brother. When I'm at that person's side, my breath seems about to choke… Besides… a poorly turned-out younger brother is, to that person too, only a hindrance… -->
**Sigurd:** {pause 16}そうか･･･いろいろと訳がありそうだね
でも私はきみが来てくれて心強いよ
きみさえよければいつまでもいてほしい{wait_press}
<!-- lit: I see… It seems there are all sorts of reasons. But I feel heartened that you came. If only you are willing, I want you to stay for as long as ever. -->
**Azel:** {scroll_all}
はい！
<!-- lit: Yes! -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Azel (alone) -->
**Azel:** {pause 64}やっぱりうわさ通りの人だな
兄とは全然ちがう･･･
<!-- lit: Just as I thought, he's a person just like the rumours say. Completely different from my brother… -->
{wait_press}

### Talk Lex-Sigurd
<!-- trigger: Talk: Lex → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `LexSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Sigurd
**Lex:** {font_0}シグルド公子､久しぶりです
<!-- lit: Lord Sigurd, it's been a while. -->
**Sigurd:** {pause 16}レックス！
きみも応援に来てくれたのか
<!-- lit: Lex! You came to reinforce us too? -->
{wait_press}
**Lex:** {scroll_all}
アゼルにむりやり連れてこられましてね
まったく､いい迷惑ですよ
<!-- lit: I was dragged along by Azel by force, you see. Honestly, it's a fine nuisance. -->
**Sigurd:** {pause 16}はは､相変わらず口の悪い奴だな
でも､お父上のランゴバルト卿は
この事を知っておられるのかい？{wait_press}
<!-- lit: Ha ha, you're a sharp-tongued fellow as ever. But does your father, Lord Lombard, know about this? -->
**Lex:** {scroll_all}
まさか､あなたの父上を
目の敵にしてるオヤジが､
‖

シアルフィを助ける事など
許すはずがないでしょう､
俺が勝手に来たんです‖
<!-- lit: No way. My old man, who treats your father as his sworn enemy, would never allow anything like helping Chalphy. I came on my own. -->

ごかいのないように言っときますが
あんたの為じゃないですよ
親友のアゼルが頼むから俺は来たんだ\
<!-- lit: So there's no misunderstanding, I'll say it up front: it's not for your sake. I came because my close friend Azel asked. -->
**Sigurd:** {pause 16}ふっ､これはてきびしいな
･･･でも感謝するよ､
本当にありがとう{wait_press}
<!-- lit: Heh, that's harsh. …But I'm grateful. Truly, thank you. -->
**Lex:** {scroll_all}
･･･まあ､できるだけの事はしますよ
ヴェルダンの蛮族なんぞに
勝手なまねはさせられませんからね{wait_press}
<!-- lit: …Well, I'll do what I can. After all, we can't let the likes of Verdane's barbarians do as they please. -->

## Events

### Sigurd Returns to Chalphy
<!-- trigger: Enters castle: Sigurd at Chalphy -->

#### `SigurdHomeCastle`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､お休みになりましたら
街の人々ともお会いになって下さい
‖

シグルド様の元気なお姿を見れば
街の人々も安心すると思います
<!-- lit: Lord Sigurd, once you have rested, please meet with the townspeople too. If they see Lord Sigurd's healthy figure, I think the townspeople too will be reassured. -->
{wait_press}

## Villages and Civilians

### Village 1: The Gold
<!-- trigger: Visit: village 1 -->

#### `Village1`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right Civilian2
<!-- speaker: Villager -->
{font_0}ああ､これはよくおいで下さいました
これでこの村も救われます
‖

この金は村人達から集めたもの､
わずか⅛ですが戦いのお役に立てて下さい
‖

他の村も助ける事ができれば
きっとあなた達に協力すると思いますよ
<!-- lit: Ah, how good of you to come. With this, this village too is saved. This money is something collected from the villagers. It is little, but please put it to use in the fighting. If you can help the other villages too, I think they will surely cooperate with you. -->
{wait_press}

### Village 2: The Weapon Triangle
<!-- trigger: Visit: village 2 -->

#### `Village2`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}よくききなされ､剣は斧には強く､
斧は槍には強く､槍は剣に強い
‖

この組み合わせを
よく､かんがえて戦いなされよ
‖

そして､もし傷ついたら
教会へいくとよい
少し休むだけでたちまち完治するぞ‖

ただ⅛し､タダというわけにはいかぬ
１Ｈ⅛Ｐにつき､５ゴールド必要じゃ
<!-- lit: Listen well: the sword is strong against the axe, the axe is strong against the lance, and the lance is strong against the sword. Think well on this combination as you fight. And if you are wounded, it is good to go to a church. Just resting a little, you will heal completely in a trice. However, it cannot be free: per 1 HP, 5 gold is needed. -->
{wait_press}

### Village 3: The House of Yngvi
<!-- trigger: Visit: village 3 -->

#### `Village3`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldMan
<!-- speaker: Old Man -->
{font_0}このユングヴィは､弓にたけた家柄
公爵家の方々は､弓神ウルの子孫じゃ
‖

リング公爵には双子の姉妹と
その下に男の子がいたが､
‖

双子の姉の方は幼いときに
海賊にさらわれて今も行方不明だという
‖

エーディン様の弟君のアンドレイ様は
父君リング公爵とともに遠征中だが
あまりよいうわさはきかんのぉ‖

親子の関係も冷めているらしいぞ･･･
<!-- lit: This Yngvi is a lineage that excels at the bow. The members of the ducal family are descendants of the bow-god Ullr. Duke Rhing had twin daughters and a boy after them, but the elder of the twins was abducted by pirates when small and is still missing, they say. Lady Edain's younger brother, Lord Andre, is on campaign with his father, Duke Rhing, but one doesn't hear many good rumours of him. The relationship between father and son has cooled as well, it seems… -->
{wait_press}

### Village 4: The House of Chalphy
<!-- trigger: Visit: village 4 -->

#### `Village4`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianWoman
<!-- speaker: Woman -->
{font_0}この地を治めるシアルフィ公爵家は､
代々､剣の使い手として有名なんだよ
‖

なにしろ､
光神バルドの血をひいておられるからね
‖

ヴェルダンの蛮族なんて､バイロン様の
聖剣ティルフィングさえあれば
あっという間にやっつけられるのにねぇ{wait_press}
<!-- lit: The ducal house of Chalphy that rules this land has been famous for generations as masters of the sword. After all, they draw the blood of the light-god Baldr. Verdane's barbarians and such, if only Lord Byron's holy sword Tyrfing were here, could be beaten in a flash… -->

### Village (Speed Ring)
<!-- trigger: Visit: village with the Speed Ring -->

#### `VillageSpeedRing`
<!-- box: macroMapDialogue (224px, 3 rows) -->

@right CivilianOldWoman
<!-- speaker: Old Woman -->
{font_0}おおっ､やっと助けにきてくれたのかえ
もうだめかとおもっとったぞ
お礼にこのリングをそなたにやろう‖

これはスピードリングと言ってな
身につけるだけですばやさがあがる
不思議なうでわなのじゃ‖

ほれ､つけてごらん､これで敵の攻撃も
当たりにくくなる筈じゃよ
<!-- lit: Oh! At last you've come to help us, eh? I'd been thinking it was hopeless. In thanks, I'll give you this ring. This is called a Speed Ring, you see: just by wearing it your speed goes up. It's a wondrous armlet. Here, try putting it on. With this, the enemy's attacks too should become hard to land. -->
{wait_press}

## Battle Quotes
<!-- trigger: Combat -->

### Battle Daire: At Yngvi
<!-- trigger: Combat: anyone vs Daire; once; at Yngvi -->

#### `DaireBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Daire
来やがったな､
グランベルの腰抜けどもめ
俺様がまとめて片付けてやる！{wait_press}
<!-- lit: So you've damn well come, you Grannvale cowards. I, the great me, will dispose of you all at once! -->

### Battle Gerrard: At Evans
<!-- trigger: Combat: anyone vs Gerrard; once; at Evans -->

#### `GerrardBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Gerrard
{font_0}グランベルの犬め､
くたばれ！
<!-- lit: You dog of Grannvale, croak! -->
{wait_press}

### Battle Midir-Gerrard: Midir Finds Gerrard
<!-- trigger: Combat: Midir vs Gerrard -->

#### `MidirGerrardBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Gerrard
@right Midir
**Gerrard:** {font_0}ま､待て！
飛び道具とはひきょうだぞ！
<!-- lit: W-wait! Missile weapons are cowardly! -->
**Midir:** {pause 16}{font_0}だまれ！　エーディン様をどこにやった！
早く返せ！！
<!-- lit: Shut up! Where did you send Lady Edain?! Give her back, now!! -->
{wait_press}

## Deaths
<!-- trigger: Defeated -->

### Retreat Quan
<!-- trigger: Defeated: Quan -->

#### `DeathQuote/Gen1Player/QuanLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}キュアン！　しっか⅛りして！！
兄上には悪いけど､
ひとまず国へ帰りましょう\
<!-- lit: Quan! Hold on!! It's wrong toward Brother, but for now let's go back to our country. -->
**Quan:** {pause 16}すまない･･･エスリン･･･
<!-- lit: Sorry… Ethlyn… -->
{wait_press}

### Retreat Ethlyn
<!-- trigger: Defeated: Ethlyn -->

#### `DeathQuote/Gen1Player/EthlynLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Ethlyn
**Quan:** {font_0}エスリン！　大丈夫か！？
シグルドには悪いが､
ひとまず国へ帰ろう\
<!-- lit: Ethlyn! Are you all right?! It's wrong toward Sigurd, but for now let's go back to our country. -->
**Ethlyn:** {pause 16}え､ええ･･･ごめんなさい････
<!-- lit: Y-yes… I'm sorry… -->
{wait_press}

### Death Daire
<!-- trigger: Defeated: Daire -->

#### `DeathQuote/Gen1EnemyNPC/Daire`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Daire
<!-- speaker: Daire (dying) -->
{font_0}こんなはずじゃあ･･･
<!-- lit: It wasn't supposed to be like this… -->
{pause 200}\

### Death Gerrard
<!-- trigger: Defeated: Gerrard -->

#### `DeathQuote/Gen1EnemyNPC/Gerrard`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Gerrard
<!-- speaker: Gerrard (dying) -->
残念だったな･･･
あの女はここにはいねえよ
今頃は､ガンドルフ王子に･･･{pause 200}\
<!-- lit: Too bad for you… That woman isn't here. By now, [she's being…] by Prince Munnir… -->

## Appendix — Unused Scripts
<!-- trigger: Not played -->

### Talk Alec-Ethlyn

#### `UnusedAlecEthlynTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Alec
@right Ethlyn
**Alec:** {font_0}エスリン様､
もう戦うのはおやめください
‖

ヴェルダン国内に入れば､
戦いはもっと激しくなります
<!-- lit: Lady Ethlyn, please stop fighting now. If we enter Verdane's interior, the fighting will grow fiercer. -->
**Ethlyn:** {pause 16}まあ､アレクね､なつか⅛しいわ
心配してくれてありがとう
‖‖

私なら大丈夫よ
お父様を心配させるほどの､
おてんばだったんだから‖
<!-- lit: Oh my, it's Alec. How it takes me back. Thank you for worrying about me. As for me, I'm fine. After all, I was a tomboy, enough to make Father worry. -->

**Alec:** しか⅛し･･･
**Ethlyn:** {pause 16}エーディンとは､
子供の頃からの親友で
私もエーディンのことが心配なの‖‖

つらい思いをしているエーディンを､
一刻も早く助けてあげたいのよ
<!-- lit: Edain and I have been best friends since childhood, and I too am worried about Edain. I want to rescue Edain, who is suffering, even one moment sooner. -->
‖

**Alec:** ･･･言い出したらゆずらないところは
シグルド様によくにておられる
‖

我々も､せいいっぱい
お守りいたしますが､
無理をなさらないでくださいよ\
<!-- lit: …The way you won't give way once you've said something closely resembles Lord Sigurd. We too will protect you with all our might, but please don't push yourself too far. -->
**Ethlyn:** {pause 16}ありがとう､気を付けるわ､アレク
<!-- lit: Thank you. I'll be careful, Alec. -->
{wait_press}

### Talk Midir-Azel

#### `UnusedMidirAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Midir
@right Azel
**Midir:** {font_0}アゼル様･･･
**Azel:** {pause 16}{font_0}ミデェールか､久しぶりだな
{wait_press}
**Midir:** {scroll_all}
{font_0}エーディン様のことは申し訳ありません
私がついていながらおめおめと･･･
<!-- lit: About Lady Edain, I am deeply sorry. Even though I was at her side, shamefully… -->
**Azel:** {pause 16}{font_0}いや､きみのせいじゃない
そんなに気にするな
<!-- lit: No, it isn't your fault. Don't take it so much to heart. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}しか⅛し､エーディン様は
アゼル様の大事な方なのに･･･
<!-- lit: But Lady Edain is a person precious to Lord Azel, and yet… -->
**Azel:** {pause 16}{font_0}それは､きみだって同じだろう
<!-- lit: That's the same for you too, isn't it? -->
{wait_press}
**Midir:** {scroll_all}
{font_0}えっ！？
**Azel:** {pause 16}{font_0}おたがい辛いよね･･･
でもミデェール､とにかく今は､
力を合わせてエーディンを取り返そう{wait_press}
<!-- lit: It's hard for both of us, isn't it… But Midir, for now anyway, let's join forces and take Edain back. -->
**Midir:** {scroll_all}
{font_0}はい､アゼル様･･･
{wait_press}

### Talk Naoise-Alec

#### `UnusedNaoiseAlecTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Naoise
@right Alec
**Naoise:** {font_0}この先は､
ヴェルダン領内での戦いになる
気をひきしめておけよ､アレク\
<!-- lit: From here on, it becomes a fight within Verdane's territory. Keep your guard tight, Alec. -->
**Alec:** {pause 16}おいおい､
そう固くなるなよ､ノイッシュ
‖‖

おまえときたら
何をするにもマジメすぎるぜ！
<!-- lit: Hey, hey, don't get so stiff, Naoise. Honestly, you: whatever you do, you're too serious! -->
‖

**Naoise:** 騎士たるもの､
つねに死を覚悟して主君に仕えるべきだ
<!-- lit: One who is a knight ought always to serve his lord resolved to die. -->
**Alec:** {pause 16}おお､言ってくれるな！
‖‖

でもなノイッシュ､シグルド様は､
俺たちが死んで大義を守ることなんて
お望みじゃない‖

シグルド様に忠誠を誓う気なら
どんなときにも絶対に生き延びろよ
<!-- lit: Oh, there you go! But you know, Naoise, Lord Sigurd doesn't wish for anything like us dying to protect a great cause. If you mean to swear loyalty to Lord Sigurd, survive, absolutely, whatever happens. -->
‖

**Naoise:** ･･･おまえに言われなくても
わかっているよ！
‖

人の事を気にしてばか⅛りいて
おまえこそ死ぬなよ､アレク
<!-- lit: …I know, even without being told by you! Always worrying only about others: you're the one who'd better not die, Alec. -->
{wait_press}

### Talk Quan-Sigurd: The Expanded Ending
<!-- trigger: Not played -->

#### `UnusedQuanSigurdTalkExpanded`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueChapterPrologueQuanSigurdTalk}{scroll}

<!-- speaker: Quan -->
{font_0}はは､
それにエスリンの願いでもあるしな
‖

私は彼女を愛している
離れることなどできないよ
<!-- lit: Ha ha, besides, it's also Ethlyn's wish. I love her. Being apart from her is something I can't do. -->
<!-- speaker: Sigurd -->
{right}{pause 16}{font_0}ふふっ､それがホンネか
エスリンも幸せなヤツだな
きみほどの男はなかなかいない{wait_press}{left}{scroll_all}
<!-- lit: Heh heh, so that's your real reason? Ethlyn is a lucky one too. A man as good as you is hard to find. -->

<!-- speaker: Quan -->
{font_0}からかうなよシグルド
さあ､もう行こう
戦いはこれからだ{wait_press}
<!-- lit: Don't tease me, Sigurd. Come on, let's go now. The battle starts from here. -->

## Unused
<!-- trigger: Not played -->

#### `UnusedEnding1Copy`
<!-- box: map/default (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}シグルド様､
城内くまなく探したのですが
エーディン様の姿は見あたりません\
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
{wait_press}
**YoungOifey:** {scroll_all}
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}

#### `WorldMapEmpty`
<!-- box: map/default (224px, 3 rows) -->
