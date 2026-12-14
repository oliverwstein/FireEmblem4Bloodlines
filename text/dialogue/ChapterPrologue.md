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
<!-- lit: The great power Grannvale, located in the center of the continent of Jugdral, was founded by one of the Twelve Holy Warriors, Saint Heim. -->
{wm_clear_highlight}{pause 10}‖

<!-- direction: A marker appears on Belhalla. The six duchies are marked. -->
{font_0}この国には
ヘイムの子孫である王家の他に､{wmm [140, 28], WMM_Slot0, WMM_Belhalla}‖

{font_0}やはり聖戦士の血をひく
{wmm [164, 124], WMM_Slot6, WMM_GrannvaleDuchies}{font_0}六つの公爵家があり､‖

広大な領地と軍隊を有する
公国の当主として､‖

王国に従属しつつも独自性を保っていた｡
<!-- lit: In this country, besides the royal house who are descendants of Heim,
‖ there are six ducal houses likewise of holy warrior blood,
‖ and as heads of the houses of duchies possessing vast domains and armed forces,
‖ while subordinate to the kingdom, they maintained their own independence. -->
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
<!-- lit: The kingdom's governance was directed, in place of the aging King Azmur, by Prince Kurth, overflowing with talent; and the head of House Chalphy, Lord Byron, who held the prince's deep trust,
‖ together with Lord Rhing of House Yngvi, assisted in this. -->

<!-- direction: Frisia is marked; Lord Reptor's portrait fades in. Dozel is marked; Lord Lombard's portrait fades in. -->
{wmm [76, 20], WMM_Slot6, WMM_Frisia}宰相の任にあった
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot1, [64, 32]}{font_0}フリージ家のレプトール卿は､{clear_wmm WMM_Slot6}‖

自分の地位がおびやかされることに
危機感をおぼえ､‖

{wmm [116, 52], WMM_Slot6, WMM_Dozel}強欲でしられる
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [132, 56]}{font_0}ドズル家のランゴバルト卿をさそって{clear_wmm WMM_Slot6}‖

反王子勢力を形成｡
<!-- lit: Lord Reptor of House Frisia, who held the post of chancellor,
‖ felt a sense of crisis at his own position being threatened,
‖ and, drawing in Lord Lombard of House Dozel, known for his greed,
‖ formed an anti-prince faction. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

<!-- direction: Velthomer is marked; Arvis's portrait fades in with his name. Edda is marked; Claude's portrait fades in on the second line. -->
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{font_0}ヴェルトマー家の若き当主
{wm_load_portrait WM_PortraitSlot1, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot1, [184, 4]}アルヴィス卿は､{clear_wmm WMM_Slot6}‖

国王を守る近衛軍指揮官の立場から
政治には関与せず､‖

{wmm [190, 100], WMM_Slot6, WMM_Edda}{font_0}エッダ家のクロード神父だけが､一人､
{wm_load_portrait WM_PortraitSlot2, PortraitClaude}{wm_fade_in_portrait WM_PortraitSlot2, [144, 80]}国の危険な状況に不安をおぼえていた｡{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: The young head of the house of Velthomer, Lord Arvis,
‖ from his position as commander of the Royal Guard protecting the reigning king, did not involve himself in politics,
‖ and only Father Claude of House Edda, alone, felt uneasy about the country's dangerous situation. -->

{font_0}そんなおり､
東方より危急の知らせがとどく｡‖
<!-- lit: At such a time, urgent tidings arrive from the east. -->

<!-- direction: The camera scrolls east to Isaach and the Aed. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wmm [114, 120], WMM_Slot0, WMM_RibautToDahna}{pause 60}{font_0}イード砂漠の友好都市ダーナが
東の蛮族イザークによって侵略され､{pause 10}{wait_press}{pause 10}{scroll}

住民が虐殺されたというのである｡
<!-- lit: The friendly city of the Aed Desert, Dahna, had been invaded by the barbarians of the east, Isaach, and its inhabitants massacred, it was said [SAY]. -->
{pause 10}{wait_press}{pause 10}{clear_wmm WMM_Slot0}{scroll}

<!-- direction: The camera returns to Grannvale. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

蛮族､罰するべしとの声が国中に満ち､
やがて､イザーク討伐の決定が下された｡‖
<!-- lit: Voices crying that the barbarians must be punished [ARC] filled the whole country, and before long, the decision to subjugate Isaach was handed down. -->

<!-- direction: Prince Kurth's portrait fades in on the first line. -->
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}クルト王子は､
年老いた父王アズムールに代わり､‖

国中の諸公を率いて出陣｡
<!-- lit: Prince Kurth, in place of his aging father, King Azmur,
‖ led the various lords of the country and went forth to battle. -->
‖

<!-- direction: Lord Byron's portrait fades in on the third line, with his name. -->
そのかたわらにはつねに､
勇壮な武人として知られる‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot2, [100, 72]}{font_0}バイロン卿の姿があった｡
<!-- lit: At his side, always, known as a gallant man of war,
‖ was the figure of Lord Byron. -->
‖

<!-- direction: Kurth's and Byron's portraits fade out. -->
{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}遠征軍が出た後のグランベルには
わずかな兵しか残らなかったが､‖
<!-- lit: In Grannvale, after the expeditionary army had departed, only a few soldiers remained, but -->

<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}国境を接する西のアグストリアと
<!-- lit: with Augustria to the west, which it bordered, and -->
{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

{pause 20}\

<!-- direction: The camera pans southwest; **Verdane lights up**. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}南西のヴェルダン王国とは
同盟の関係にあり､{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

後顧のうれいはない筈であった｡
<!-- lit: with the Kingdom of Verdane to the southwest, it was in a relationship of alliance, and there should have been no worry about what lay behind {idiom: threat from the rear}. -->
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
<!-- lit: A great army of the Kingdom of Verdane, led by Prince Munnir,
‖ suddenly broke through the border and laid siege to Yngvi Castle. -->

<!-- direction: Edain's portrait fades in on the second line. -->
ユングヴィ家の留守をまもっていたのは
{wm_load_portrait WM_PortraitSlot1, PortraitEdain}{wm_fade_in_portrait WM_PortraitSlot1, [136, 24]}{font_0}その娘､エーディンただ一人｡‖
<!-- lit: The one guarding House Yngvi in its lord's absence was his daughter, Edain, alone. -->

<!-- direction: Sigurd's portrait fades in. -->
父､バイロン卿から国の守りを託され
わずかな部下とともに城に残った{wm_fade_out_portrait WM_PortraitSlot1}‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [180, 6]}{font_0}シアルフィ公国のシグルド公子は､
この知らせに､がくぜんとする｡‖
<!-- lit: Entrusted with the defense of the country by his father, Lord Byron, and remaining at the castle with only a few subordinates,
‖ Young Lord Sigurd of the Duchy of Chalphy is stunned by this news. -->

エーディン公女とは幼なじみであった｡
<!-- lit: Lady Edain was a childhood friend of his. -->
‖

<!-- speaker: Sigurd (voiced by the narration) -->
｢彼女を蛮族の手に
½わたすわけにはいかない｣‖
<!-- lit: "I cannot hand her over into the hands of barbarians." -->

シグルド公子は､
すぐさま出陣の決意をした｡‖
<!-- lit: Young Lord Sigurd immediately resolved to go forth to battle. -->

<!-- direction: As the line ends, a marker arrow is drawn from Chalphy to Yngvi. -->
グラン暦　７５７年･･･
こうして運命の扉は開かれた｡{wmm [198, 74], WMM_Slot6, WMM_ChalphyToYngvi}‖
<!-- lit: Grann Calendar, year 757… Thus the door of fate was opened. -->

{font_0}それがやがて
恐ろしい出来事のまえぶれとなる事も､‖

{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}{font_0}この時は誰一人として
知る由もなかったのである｡{pause 40}‖
<!-- lit: That this would eventually become the harbinger of dreadful events,
‖ at this time, not a single person had any way of knowing. -->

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
<!-- lit: [POL] Edain-sama, the castle has been surrounded by the enemy. Only because we, who ought to protect [HON] my lady {hime-sama}, are so inadequate… -->
**Edain:** {pause 16}よいのです､ミデェール
･････皆よく戦ってくれました
私のことは､もういいのです‖‖

今は一人でも多く､生き延びてください
<!-- lit: [POL] It is all right, Midir. …Everyone fought well for me. As for me, it is all right now. {resigned}
‖ Now, please, as many of you as possible, live on. -->
‖

**Midir:** いいえ､エーディン様
皆､最後まで
姫様をお守りする覚悟です‖‖

命にかえても､お守りいたします\
<!-- lit: [POL] No, Edain-sama. Everyone is resolved to protect [HON] my lady {hime-sama} to the very end.
‖ Even at the cost of our lives, we shall protect you [HON]. -->
**Edain:** {pause 8}ありがとう､ミデェール
･････ごめんなさい
<!-- lit: Thank you, Midir. …I am sorry. -->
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
<!-- lit: Yngvi Castle has been surrounded by Munnir's army. If things stay as they are, Edain is in danger.
‖ Naoise, I am going to save her. I leave the rest to you! -->
**Naoise:** {pause 16}待って下さい､シグルド様
まさか一人で行かれるつもりでは？
<!-- lit: [POL] Please wait, Sigurd-sama. Surely you do not intend to go [HON] alone? -->
{wait_press}
**Sigurd:** {scroll_all}
我が軍の主力は
父上と共にイザークへ遠征して
ここに残っている者はわずか⅛しかいない‖

ヴェルダン軍は蛮族とはいえ大軍だ
死ぬことがわかっている戦いに
お前達をまきこめない\
<!-- lit: The main force of our army, together with Father {-ue}, has gone on the expedition to Isaach, and those remaining here are only a few.
‖ The Verdane army, barbarians though they are, is a great army. Into a battle where we know we will die, I cannot drag you {direct} all. -->
**Naoise:** {pause 16}バカなことを言わないで下さい
騎士として生まれた以上
戦いで死ぬのはあたりまえ‖‖

主君一人を死なせて
おめおめと生きてはおれません
私たちも共にまいります‖

アレク､おまえも同じかんがえだろ
<!-- lit: [POL] Please do not say such foolish things. Since we were born as knights, dying in battle is a matter of course.
‖ Letting our liege die alone, we cannot go on living in shame. We will come [HON] with you as well.
‖ [PLN] {to Alec} Alec, you {direct} think the same, right? -->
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
<!-- lit: Yeah, of course. Still, Yngvi Castle is important too, but isn't saving the villages first?
‖ Those barbarians {contemptuous plural} are attacking the villages everywhere they go, plundering, killing, and burning everything, they say [SAY].
‖ Before it's too late, we've got to go around the villages and tell them to strengthen their defenses, right? -->

**Sigurd:** 確かにそうだ
民を守ることはわれら騎士の義務だ
アレク､よく言ってくれた\
<!-- lit: That is certainly true. Protecting the people is the duty of us knights. Alec, well said. -->
**Alec:** {pause 16}いや､本当はオイフェの意見なんです
‖‖

さすがは名軍師といわれた
スサール卿の孫､まだ子供なのに
いろんな事に良く気がつきます‖
<!-- lit: [POL] No, actually, it's Oifey's idea.
‖ As expected of the grandson of Lord Susarl, who was called a renowned strategist; still a child, and yet he notices all sorts of things well. -->

**Sigurd:** オイフェが王宮に来ているのか？
オイフェ､いるなら来なさい
<!-- lit: Oifey has come to the palace? Oifey, if you are here, come. {gentle} -->
@swap right YoungOifey
<!-- direction: Young Oifey's portrait opens on the right. -->
<!-- speaker: Oifey -->
シグルド様､勝手に来てごめんなさい
でも出撃されるなら､
ぼくも一緒に連れていって下さい‖‖

城で留守番なんていやです
<!-- lit: [POL] Sigurd-sama, I am sorry for coming on my own. But if you are going to sortie [HON], please take me along with you too.
‖ Staying behind to mind the castle — I don't want that! {boyish} -->
‖

**Sigurd:** しか⅛し､おまえはまだ子供だ
大丈夫なのか
<!-- lit: However, you {direct} are still a child. Will you be all right? -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}ぼくも､もう十四才になりました
まだ戦うことはできませんが
シグルド様のお世話くらいならできます‖‖

おねがいです
どうか､おそばにおいて下さい
<!-- lit: [POL] I too have already turned fourteen. I cannot fight yet, but if it is attending to [HON] Sigurd-sama, I can do that.
‖ I beg you. Please, keep me at your side [HON]. -->
‖

**Sigurd:** わかったよ､オイフェ
おまえが騎士みならいとして
私のところに来てから､もう二年になる‖

そろそろ戦場を経験するのも
悪くはないだろう
ただ⅛し､戦うのはまだ早い‖

しばらくは私のそばにいて
相談相手になってくれ
<!-- lit: All right, Oifey. Since you {direct} came to me as an apprentice knight, it has already been two years.
‖ Experiencing the battlefield about now probably wouldn't be a bad thing. However, fighting is still too early.
‖ For a while, stay by my side and be someone I can consult with. -->
<!-- speaker: Oifey -->
**YoungOifey:** {pause 16}はい！　ありがとうございます
<!-- lit: [POL] Yes! Thank you very much. -->
‖‖

@swap right Naoise
<!-- direction: Naoise's portrait reopens on the right. -->
シグルド様､
この城の守りはどうしますか？
‖

誰か一人は守備に上がらないと危険です
もし本拠地であるこの城が
敵に奪われたら､われらは全滅します‖
<!-- lit: [POL] Sigurd-sama, what shall we do about the defense of this castle?
‖ It is dangerous unless at least one person takes up garrison duty. If this castle, our home base, is taken by the enemy, we will be annihilated. -->

@swap left Alec
<!-- direction: Alec opens on the left, opposite Naoise. -->
ノイッシュ､城の守りなら
コイツしかいないぜ！　なっ､アーダン！
<!-- lit: [CAS] Naoise, if it's defending the castle, there's nobody but this guy {teasing}! Right, Arden! -->
@swap right Arden
<!-- direction: Arden opens on the right. -->
アレクっ､なんで俺なんだよ
<!-- lit: [CAS] Alec, why does it have to be me?! -->
{wait_press}
**Alec:** {scroll_all}
固い､強い､おそい！
三拍子そろってるのは
おまえしかいないだろう\
<!-- lit: Tough, strong, slow! The only one who's got all three beats lined up {idiom: the whole package} is you {direct}, right? -->
**Arden:** {pause 16}固い､強いってのはいいけど
おそいってのは気にいらねぇな
<!-- lit: [CAS] "Tough" and "strong" are fine, but I don't like that "slow" part. -->
{wait_press}{left}{scroll_all}

@swap left Sigurd
<!-- direction: Sigurd reopens on the left. -->
いや､アーダン､私からも頼む
城の守りを任せられるのはおまえだけだ
<!-- lit: No, Arden, I ask it of you too. The only one I can entrust with the castle's defense is you {direct}. -->
**Arden:** {pause 16}はぁ､わか⅛りました
そんなら､取りあえず守備に上がります
でもたまには私も出陣させて下さいよ{wait_press}
<!-- lit: [POL] [sigh] Understood. In that case, I'll take up garrison duty for now. But once in a while, please let me {formal, stiff} go forth to battle too, all right? {clumsily polite} -->
**Sigurd:** {scroll_all}
よし､それでは行こう
とりあえず村を助ける
そしてユングヴィへ！{wait_press}
<!-- lit: All right, then let's go. First we save the villages. And then, on to Yngvi! -->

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
<!-- lit: [RUD] You {coarse} lot, how long are you gonna take with a tiny castle like this?! Can't be helped… I'll do it myself. -->

### Battle Munnir-Midir: The Duel at the Gate
<!-- trigger: Combat: Munnir vs Midir -->

#### `MunnirMidirBattleQuote`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Munnir
<!-- speaker: Munnir (pre-battle) -->
{font_0}ふふふ･････あんちゃんよぉ
一人でよくがんばったな
だがそれもこれまでだ､{pause 16}くらえ！{wait_press}
<!-- lit: [CAS] [smug] …Hey there, kid. You held out well on your own. But this is the end of it. Take this! -->

#### `MidirCutsceneDeath`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Midir
<!-- speaker: Midir (falling) -->
{font_0}くっ･････エーディン様
･････お許し下さい
<!-- lit: [POL] [gritted] …Edain-sama… please forgive me. -->
{wait_press}

### The Prize
<!-- setting: EXT. YNGVI CASTLE — MAP -->

#### `MunnirEdainCaptured`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Edain
@right Munnir
**Edain:** {font_0}ああっ､ミデェール･････
<!-- lit: Ah, Midir… -->
**Munnir:** {pause 16}おおっ､これは上玉だな
ユングヴィの姫君か･････ふふ････
よし､おれはこの女を連れて国に帰る‖‖
<!-- lit: [CAS] Oh, this is a prime catch {crude slang}. The princess {hime} of Yngvi, eh… [amused] …All right, I'm taking this woman {dismissive} and going back to my country. -->
<!-- direction: Daire's portrait opens on the left. Munnir, still on the right, turns to him. -->

@swap left Daire
**Munnir:** あとのことは､
おまえとゲラルドの二人でなんとか⅛しろ
<!-- lit: The rest, you {direct} and Gerrard, the two of you handle somehow. -->
‖

**Daire:** へぇ･･･
<!-- lit: Yes, sir… {servile, hesitant} -->
**Munnir:** {pause 16}心配するな
弟のキンボイスの軍と一緒に戻る
‖‖

そうすりゃバーハラまで
攻め上ってやるぜ､なんてったって
この国には今､軍隊はいないんだ‖

俺達のしたいほうだいだぜ
<!-- lit: [CAS] Don't worry. I'll come back with my younger brother Cimbaeth's army.
‖ Once I do, I'll march all the way up to Belhalla! After all, in this country, right now, there are no armed forces.
‖ It's ours to do whatever we want! -->
‖

**Daire:** へい､わか⅛りやした､お任せを！
<!-- lit: [POL] Yes sir, understood, leave it to me! {servile} -->
{wait_press}

### The March West
#### `MunnirHurryUp`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Edain
**Munnir:** {font_0}てめぇ､グズグズするんじゃねぇ！
さっさと歩くんだ！！
<!-- lit: [RUD] You {coarse}, stop dawdling {emphatic}! Get walking already!! -->
**Edain:** {pause 16}･････････
<!-- lit: … -->
{wait_press}

#### `MunnirLowerBridge`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Cimbaeth
**Munnir:** {font_0}グランベルの連中が入って来ねぇように
橋を落としておけ！
<!-- lit: [CAS] So that Grannvale lot can't get in, drop the bridge! -->
<!-- speaker: Soldier -->
**Cimbaeth:** {pause 16}へい､わか⅛りました
<!-- lit: [POL] Yes sir, understood. {servile} -->
{wait_press}

### Evans Castle
#### `MunnirGerrardConversation`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Munnir
@right Gerrard
**Munnir:** {font_0}おい､ゲラルド
おれはマーファ城に帰る
この城はおまえに任すからしっか⅛り守れよ\
<!-- lit: Hey, Gerrard. I'm heading back to Marpha Castle. This castle I'm leaving to you {direct}, so guard it well. -->
**Gerrard:** {pause 16}へい､分か⅛りました
しか⅛しガンドルフ王子､
その女は誰なんです？{wait_press}
<!-- lit: [POL] Yes sir, understood. But, Prince Munnir, who's that woman {crude}? {servile} -->
**Munnir:** {scroll_all}
おれの戦利品よ
マーファに連れ帰って妻にする
どうだ､いい女だろう\
<!-- lit: My spoils of war. I'm taking her back to Marpha and making her my wife. How about it, a fine woman, right? -->
**Gerrard:** {pause 16}へえ､
思わずよだれがでそうになりますぜ
<!-- lit: [POL] Yes, sir, my mouth's about to water in spite of myself! -->
{wait_press}
**Munnir:** {scroll_all}
ばかめ､ものほしそうな顔をするな
グランベルを占領したら
おまえにも､好きなだけくれてやる‖

それまではがまんしろ
<!-- lit: [RUD] Fool, don't make such a greedy face. Once we occupy Grannvale, I'll give you {direct} too as many as you want.
‖ Until then, hold out. -->
<!-- direction: Edain's portrait opens on the right. -->
@swap right Edain
あなた達はケダモノ⅛です
･･･神よ､どうかこの者たちに
人間としての心を･･･{wait_press}
<!-- lit: [POL] You {neutral} people are beasts {sharp}. …O god, please grant these ones {solemn} a human heart… -->
**Munnir:** {scroll_all}
なにをぶつぶつ言ってやがるんでぇ
さあ､行くぜ！　グズグズするな！！
<!-- lit: [RUD] What the hell are you muttering about?! Come on, let's go! Stop dawdling {emphatic}!! -->
{wait_press}

### Yngvi Falls
#### `DaireYngviTakeover`
<!-- box: DIALOGUE (224px, 3 rows) -->

@right Daire
行け､野郎ども！
つぎはシアルフィだ！
ついでに村のお宝もまきあげてこい！{wait_press}
<!-- lit: [RUD] Move out, boys {rough}! Next is Chalphy! While you're at it, strip the villages of their treasure too! -->

## Azel and Lex Arrive
<!-- trigger: Turn 2, player phase; once -->
<!-- setting: EXT. NORTHERN ROAD — MAP -->
<!-- direction: Azel and Lex ride in from the top of the map. -->

#### `LexAzelSpawn`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Lex
**Azel:** {font_0}レックス､なんとか間にあったようだね
<!-- lit: Lex, looks like we somehow made it in time. -->
**Lex:** {pause 16}ああ､シグルド公子も
ヴェルダンの大軍を相手に
苦戦しているようだな‖‖

俺達が行けばきっと喜ぶだろう
しか⅛しおまえも物好きな奴だ
別に､ほうっておけば良いものを‖
<!-- lit: Yeah, it looks like Young Lord Sigurd too is having a hard fight, up against Verdane's great army.
‖ If we go, he'll surely be glad. Still, you're {direct} an odd one. We could've just left it alone… -->

**Azel:** 我が国の主力部隊はイザークへの遠征で
国にはほとんど残っていない
‖

シグルド公子は
シアルフィに残ったわずかな兵だけで
決死の戦いをしようとしている‖

見捨ててはおけないよ
<!-- lit: Our country's main forces are on the expedition to Isaach, and in the country almost none are left.
‖ Young Lord Sigurd, with only the few soldiers who remained in Chalphy, is about to fight a battle to the death.
‖ I can't just abandon him. -->
**Lex:** {pause 16}ふっ･･･
お前もあいかわらず､すなおじゃねえな
理由はそれだけじゃないだろう{wait_press}
<!-- lit: [CAS] [wry] …You're {direct} as unforthcoming as ever. The reason isn't only that, is it? -->
**Azel:** {scroll_all}
な､なんだよ！
<!-- lit: Wh-what?! -->
**Lex:** {pause 16}ユングヴィのエーディン公女が
心配なんだろう､おまえが彼女の事を
好きなのは知ってるぜ{wait_press}
<!-- lit: You're worried about Lady Edain of Yngvi, aren't you? That you {direct} like her, I know. -->
**Azel:** {scroll_all}
バ､バカを言うな！
<!-- lit: D-don't talk nonsense! -->
**Lex:** {pause 16}ほら､もう顔が赤くなってる
はは､可愛い奴だ
<!-- lit: [CAS] Look, your face is already turning red. Haha, you're a cute one. -->
{wait_press}
**Azel:** {scroll_all}
レ､レックス！　いい加減にしろよ！
ぼくはもう行くぞ
<!-- lit: L-Lex! That's enough already! I'm going now! -->
**Lex:** {pause 16}ははは､わかったよ､ここはひとつ
俺様の力を見せてやるとするか
<!-- lit: Hahaha, all right, all right. Guess I'll go ahead and show them the power of yours truly! -->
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
<!-- lit: Looks like we made it in time. Is Sigurd safe? -->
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
<!-- lit: [POL] Yes, if it is my elder brother, he is surely all right. Still, since there is no one at his side who can use magic,
‖ I think he must surely be in trouble. I want to help him with my Heal {healing staff}…
‖ I am sorry, Quan, for making even you {loving} fight.
‖ Having married into House Leinster, I am no longer a person of Chalphy, yet watching in silence was painful…
‖ In my elder brother's place, I give you thanks. -->
‖

**Quan:** 礼など無用だ､エスリン
シグルドは私にとっても､大切な親友
‖

まして､おまえを妻にした今では､
彼は私の義兄でもある
おまえ一人を戦わせはしない\
<!-- lit: There is no need for thanks, Ethlyn. Sigurd is a precious close friend to me as well.
‖ All the more now that I have made you {direct} my wife, he is also my brother-in-law. I will not let you {direct} fight alone. -->
**Ethlyn:** {pause 16}ありがとう･･･キュアン
<!-- lit: Thank you… Quan. -->
<!-- direction: Finn's portrait opens on the right. -->
‖‖

@swap right Finn
急ぎましょう､
キュアン様､エスリン様
おそらく､このすぐ先が戦場でしょう{wait_press}
<!-- lit: [POL] Let us hurry, Quan-sama, Ethlyn-sama. The battlefield is probably just ahead of here. -->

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
<!-- lit: [POL] Sigurd-sama, a young knight has collapsed! -->
<!-- direction: Midir opens on the left. -->
‖

@swap left Midir
**Sigurd:** ん･････？
あっ､きみはミデェールじゃないか
どうした､しっか⅛りしろ！‖
<!-- lit: Hmm…? Ah, aren't you {familiar} Midir?! What happened — hold on! -->

**Midir:** ううっ･････あなたは･･･
･････シグルド様
<!-- lit: [groan] …You {neutral} are… …Sigurd-sama. -->
**Sigurd:** {pause 16}ミデェール､大丈夫か！？
エーディンはどうしたんだ？
<!-- lit: Midir, are you all right?! What happened to Edain? -->
{wait_press}
**Midir:** {scroll_all}
わか⅛りません､たぶんガンドルフに････
<!-- lit: [POL] I do not know; probably by Munnir… -->
**Sigurd:** {pause 16}そうか･････心配するなミデェール
エーディンは､私が取り返す
きみは安心して体をいやせ{wait_press}
<!-- lit: I see… Do not worry, Midir. Edain, I will take back. You {familiar} rest easy and heal your body. -->
**Midir:** {scroll_all}
いえ､シグルド様､私も行きます
エーディン様が気がか⅛りで
とても休んでなどおれません！{wait_press}
<!-- lit: [POL] No, Sigurd-sama, I am going too. I am so worried about Edain-sama that I cannot possibly rest! -->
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
<!-- lit: [RUD] What, Daire screwed up?! Even after being entrusted with the castle by Prince Munnir, what a useless bastard!
‖ Damn it, repair the bridge over the Yng River and attack once more! -->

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
<!-- lit: I was told by His Majesty the King to go see how things are going, yet to have this much trouble against barbarians…
‖ Sigurd… So you {contempt} too, after all, are only a man of that caliber… -->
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
<!-- lit: Young Lord Sigurd, it has been a long time. -->
**Sigurd:** {pause 16}アルヴィス卿！？　どうしてあなたが･･･
<!-- lit: Lord Arvis?! Why are you {neutral} here…? -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､
これは陛下からくだされたものだ
受け取ってくれ\
<!-- lit: His Majesty was worried [HON], and ordered [HON] me to come check on things.
‖ And also, this is something bestowed [HON] by His Majesty. Accept it. -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: This is a Silver Sword! …His Majesty, this, to me… Ah, what an honor!
‖ [POL] Lord Arvis, please convey [HON] to His Majesty that Sigurd was grateful. -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが君の軍に
加わっているときいたが本当なのか\
<!-- lit: Understood. By the way, Sigurd {yobisute}, I heard that my younger brother Azel has joined your {familiar} army — is that true? -->
**Sigurd:** {pause 16}すみません､黙って来たようでしたが
追い返せなかった
‖‖

できればしばらく
わが軍にいてほしいのですが
<!-- lit: [POL] I am sorry; it seems he came without telling you, but [PLN] I could not turn him away.
‖ [POL] If possible, I would like him to stay with our army for a while, though… -->
‖

**Arvis:** そうか･･･いや､無事ならいいんだ
アゼルは母親こそちがうが
私にとって､たった一人の大事な弟‖

できれば側にいてほしいが､
やむをえぬだろう･･･
‖

シグルド､アゼルの事をたのむ
いろいろと教えてやってくれ
<!-- lit: I see… No, as long as he is safe, it is fine. Though Azel has a different mother, to me he is my one and only precious younger brother.
‖ If possible I would want him by my side, yet it cannot be helped…
‖ Sigurd, I entrust Azel to you. Teach him all sorts of things. -->
**Sigurd:** {pause 16}お任せ下さい
この戦いが終われば私からも
戻るように説得してみます{wait_press}
<!-- lit: [POL] Please leave it to me [HON]. Once this battle is over, I too will try to persuade him to return. -->
**Arvis:** {scroll_all}
それをきいて安心した
では私は王都バーハラにもどる
陛下をお守りせねばならぬからな‖

シグルド､あとは頼ん⅛だぞ
<!-- lit: Hearing that puts me at ease. Then I shall return to the royal capital Belhalla, for I must protect [HON] His Majesty.
‖ Sigurd, I leave the rest to you. -->
{wait_press}

### If Azel Is Dead
<!-- trigger: Talk: Sigurd ↔ Arvis; if Azel is dead -->

#### `ArvisSigurdTalkAzelDead`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Arvis
@right Sigurd
**Arvis:** {font_0}シグルド公子､久しぶりだな
<!-- lit: Young Lord Sigurd, it has been a long time. -->
**Sigurd:** {pause 16}アルヴィス卿！？
････どうしてあなたが･･･
<!-- lit: Lord Arvis?! …Why are you {neutral} here…? -->
{wait_press}
**Arvis:** {scroll_all}
陛下が心配されてな
私に見てくるよう命じられた
‖

それと､これは陛下がくだされたものだ
受け取ってくれ
<!-- lit: His Majesty was worried [HON], and ordered [HON] me to come check on things.
‖ And also, this is something His Majesty bestowed [HON]. Accept it. -->
**Sigurd:** {pause 16}これは銀の剣！
･･･陛下がこれを私に･･･
ああ､なんと名誉なことだ‖‖

アルヴィス卿､陛下には
シグルドが感謝していたと
お伝えして下さい‖
<!-- lit: This is a Silver Sword! …His Majesty, this, to me… Ah, what an honor!
‖ [POL] Lord Arvis, please convey [HON] to His Majesty that Sigurd was grateful. -->

**Arvis:** 承知した､ところでシグルド
弟のアゼルが､きみの軍に
加わっているときいたが無事でいるか\
<!-- lit: Understood. By the way, Sigurd {yobisute}, I heard that my younger brother Azel has joined your {familiar} army — is he safe? -->
**Sigurd:** {pause 16}それが･･･アゼルは･･･
<!-- lit: About that… Azel… -->
{wait_press}
**Arvis:** {scroll_all}
戦死したということか
<!-- lit: You mean he died in battle. -->
**Sigurd:** {pause 16}すみません
私の力が足りないばか⅛りに･･･
<!-- lit: [POL] I am sorry. Solely because my own strength was lacking… -->
{wait_press}
**Arvis:** {scroll_all}
アゼル･･･ばかな弟だ･･･
<!-- lit: Azel… what a foolish younger brother… -->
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
<!-- lit: [POL] Sigurd-sama, we searched every corner of the castle, but Edain-sama is nowhere to be found. -->
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
<!-- lit: What…?! Where on earth could Edain be… -->
{wait_press}
**YoungOifey:** {scroll_all}
<!-- speaker: Oifey -->
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
<!-- lit: [POL] Probably, before the castle fell, she was carried off to Verdane. …I hope she is safe [HON], though… -->
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}
<!-- lit: [gritted] …Unforgivable… As long as they {contempt} do not return Edain, I will pursue them, however far it takes! -->

### The King's Envoy
<!-- direction: The camera moves to Evans and fades in. Two green riders, the envoy's party, ride in from the north while the camera follows. -->

#### `Ending2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
<!-- speaker: Oifey -->
**YoungOifey:** {font_0}シグルド様､
バーハラから国王の使者がこられました
<!-- lit: [POL] Sigurd-sama, an envoy of the reigning king has arrived [HON] from Belhalla. -->
<!-- direction: The old envoy opens on the left. -->
{wait_press}{clear}

@swap left OldEmissary
<!-- speaker: Envoy -->
シグルド殿､
このたびの戦い見事でありました
‖

国王もいたく喜ばれ
そなたに王国聖騎士の称号を下された
<!-- lit: [POL] Sigurd-dono, your battle this time was splendid.
‖ The reigning king too was deeply pleased [HON], and has bestowed [HON] upon you {archaic} the title of Holy Knight of the Kingdom. -->
**Sigurd:** {pause 16}身にあまる光栄､
陛下へのさらなる忠誠をちかいます
<!-- lit: [POL] It is an honor beyond my deserts; I vow further fealty to His Majesty. -->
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
<!-- lit: [POL] And also, this is an important matter: you must not let castles be taken by the enemy. If castles remain standing to the end,
‖ you {neutral} all will receive war funds, but each time one is destroyed by the enemy, that sum will grow smaller.
‖ In the battles to come as well, please take care [HON]. -->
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
<!-- lit: [POL] Elder brother {-ue}, are you safe?! -->
**Sigurd:** {pause 16}{font_0}エスリンか､久しぶりだな
よくきてくれた
<!-- lit: Ethlyn, is it? It has been a long time. It was good of you to come. -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}ヴェルダンが攻め込んできたときいて
もう心配で心配で･･･でも良かった
お元気そうで\
<!-- lit: When I heard Verdane had invaded, I was so, so worried… But I am glad. You look so well [HON]. -->
**Sigurd:** {pause 16}{font_0}エスリンは私がヴェルダンごときに
負けるとでも思ったのか？
<!-- lit: Ethlyn, did you think I would lose to the likes of Verdane, or something? -->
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
<!-- lit: [POL] But I had heard that in Chalphy only a few common soldiers remained!
‖ Elder brother {-ue}, since long ago you have had a reckless streak.
‖ In place of Father {-ue} who is away on the expedition, I thought I had to help you… -->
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
<!-- lit: [amused] You {direct} have always been the dependable one.
‖ In place of Mother {-ue}, who passed away [HON] when we were young, you looked after Father {-ue} and me.
‖ Having married into the royal house of Leinster, I thought, you might have become a little more ladylike, but even now you haven't changed one bit.
‖ It must be hard on Quan too, hahaha… -->
‖

**Ethlyn:** 兄上･･･！
私が口うるさくなったのは
兄上や父上のせいです‖

二人ともだらしないから･･･
<!-- lit: [POL] Elder brother {-ue}…! That I became a nag is elder brother's {-ue} and Father's {-ue} fault.
‖ Because the two of you are so sloppy… -->
**Sigurd:** {pause 16}{font_0}はは､そうかも知れないな
エスリン･･･おまえには感謝してるんだ
‖‖

今度のことでも
本当にすまないと思ってる
何と礼を言えばよいのか･･･‖
<!-- lit: [CAS] Haha, maybe so. Ethlyn… I am truly grateful to you {direct}.
‖ For this time too, I feel truly sorry. How should I thank you… -->

**Ethlyn:** 兄上･･･
<!-- lit: Elder brother {-ue}… {moved} -->
{wait_press}

### Talk Quan-Sigurd
<!-- trigger: Talk: Quan → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `QuanSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}シグルド､無事だったか！
<!-- lit: Sigurd, you're safe! -->
**Sigurd:** {pause 16}{font_0}キュアン王子！　どうしてきみが･･･
<!-- lit: Prince Quan! Why are you {familiar} here…? -->
{wait_press}
**Quan:** {scroll_all}
{font_0}ヴェルダンとの戦いときいて
ほうっておけなくなった
私も協力させてもらいたい\
<!-- lit: Hearing it was a battle with Verdane, I could no longer leave it alone. I want you to let me help as well. -->
**Sigurd:** {pause 16}{font_0}しか⅛し､レンスター王国は大丈夫なのか
トラキアがねらっているときいたが？
<!-- lit: But is the Kingdom of Leinster all right? I heard Thracia is after it? -->
{wait_press}
**Quan:** {scroll_all}
{font_0}そうだ
だからフィンしか連れてこれなかった
私のランスリッターは父上にお任せした\
<!-- lit: That is right. That is why I could only bring Finn. My Lanzenritter I entrusted [HON] to Father {-ue}. -->
**Sigurd:** {pause 16}{font_0}そうか･･･すまないキュアン
きみにまで迷惑をかけて
<!-- lit: I see… I am sorry, Quan, to trouble even you {familiar}. -->
{wait_press}
**Quan:** {scroll_all}
何を言うんだシグルド
これは我々の約束だろう
<!-- lit: What are you talking about, Sigurd? This is our promise, isn't it? -->
**Sigurd:** {pause 16}え･･･？
<!-- lit: Huh…? -->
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
<!-- lit: Back when we were boys, the three of us — you {familiar}, Eldigan of the Kingdom of Nordion, and I —
‖ met at the military academy in the royal capital Belhalla.
‖ And we shared our dreams with one another, and vowed to help each other no matter the time, didn't we? -->
**Sigurd:** {pause 16}そうだった･･･
私も忘れてはいない･･･
<!-- lit: That's right… I haven't forgotten either… -->
{wait_press}
**Quan:** {scroll_all}
ヴェルダンの蛮族など
われらが協力すれば
すぐにでも追い払えるさ‖

シグルド､忘れるなよ
きみをこんな戦いで失う事など
私はぜったいに許さないぞ{wait_press}
<!-- lit: The barbarians of Verdane, if we work together, can be driven out right away.
‖ Sigurd, don't forget: losing you {familiar} in a battle like this is something I will never allow! -->

### Talk Azel-Sigurd
<!-- trigger: Talk: Azel → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `AzelSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Azel
@right Sigurd
**Azel:** {font_0}シグルド公子､ご無事で何よりです
<!-- lit: [POL] Young Lord Sigurd, that you are safe is better than anything. -->
**Sigurd:** {pause 16}きみはヴェルトマー家のアゼル公子？
どうしてここへ？
<!-- lit: You {familiar} are Young Lord Azel of House Velthomer? Why have you come here? -->
{wait_press}
**Azel:** {scroll_all}
ヴェルダンとの戦いに
少しでもお役に立ちたいと
レックスと共に駆けつけました‖

ぼく達も共に戦うことをお許し下さい
<!-- lit: [POL] Wanting to be of even a little service in the battle against Verdane, I rushed here together with Lex.
‖ Please permit us to fight alongside you as well. -->
**Sigurd:** {pause 16}むろん願ってもない事だが､きみの兄上
･･･アルヴィス卿はご承知なのか
<!-- lit: Of course, I could not ask for anything better, but is your {familiar} elder brother {-ue}… Lord Arvis aware [HON] of this? -->
{wait_press}
**Azel:** {scroll_all}
いえ･･･兄は国王側近として
近衛軍の指揮を任されています
‖

ぼくも王都バーハラを離れてはならぬと
きつく言われておりました
<!-- lit: [POL] No… My elder brother, as a close aide to the reigning king, is entrusted with command of the Royal Guard.
‖ I too was strictly told that I must not leave [ARC] the royal capital Belhalla. {quoting Arvis} -->
**Sigurd:** {pause 16}そうだろうな､しか⅛しそれでは
後からおしか⅛りを受けるのではないか
<!-- lit: I thought as much. But in that case, won't you receive a scolding [HON] from him afterward? -->
{wait_press}
**Azel:** {scroll_all}
言いにくいことですが
･･･ぼくは兄が恐ろしいのです
あの人の側にいると息がつまりそうで･･･‖

それに･･･できの悪い弟など
あの人にとっても､
足手まといなだけですから･･･\
<!-- lit: [POL] It is hard to say, but… I am frightened of my elder brother. When I am at that person's {distancing} side, I feel as though I might suffocate…
‖ Besides… a good-for-nothing younger brother is only a hindrance to that person {distancing} as well… -->
**Sigurd:** {pause 16}そうか･･･いろいろと訳がありそうだね
でも私はきみが来てくれて心強いよ
きみさえよければいつまでもいてほしい{wait_press}
<!-- lit: I see… It sounds like there are various reasons behind it. {gentle} Still, I feel reassured that you {familiar} came. As long as you {familiar} are willing, I want you to stay as long as you like. -->
**Azel:** {scroll_all}
はい！
<!-- lit: Yes! -->
‖

{right}{unload_portrait}{close_box}
<!-- speaker: Azel (alone) -->
**Azel:** {pause 64}やっぱりうわさ通りの人だな
兄とは全然ちがう･･･
<!-- lit: {to himself} He really is a person just like the rumors. Totally different from my elder brother… -->
{wait_press}

### Talk Lex-Sigurd
<!-- trigger: Talk: Lex → Sigurd -->
<!-- setting: EXT. FIELD — MAP -->

#### `LexSigurdTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Lex
@right Sigurd
**Lex:** {font_0}シグルド公子､久しぶりです
<!-- lit: [POL] Young Lord Sigurd, it's been a while. -->
**Sigurd:** {pause 16}レックス！
きみも応援に来てくれたのか
<!-- lit: Lex! You {familiar} came to back us up too? -->
{wait_press}
**Lex:** {scroll_all}
アゼルにむりやり連れてこられましてね
まったく､いい迷惑ですよ
<!-- lit: [POL] I was dragged along by force by Azel, you see. Honestly, what a nuisance. {dry} -->
**Sigurd:** {pause 16}はは､相変わらず口の悪い奴だな
でも､お父上のランゴバルト卿は
この事を知っておられるのかい？{wait_press}
<!-- lit: Haha, you're as sharp-tongued a guy as ever. Still, does your Father {-ue}, Lord Lombard, know [HON] about this? -->
**Lex:** {scroll_all}
まさか､あなたの父上を
目の敵にしてるオヤジが､
‖

シアルフィを助ける事など
許すはずがないでしょう､
俺が勝手に来たんです‖
<!-- lit: [POL] No way — the old man, who treats your {neutral} Father {-ue} as his bitter enemy,
‖ would never allow anything like helping Chalphy, would he? I came on my own. -->

ごかいのないように言っときますが
あんたの為じゃないですよ
親友のアゼルが頼むから俺は来たんだ\
<!-- lit: [POL] I'll say this so there's no misunderstanding: it's not for your {blunt} sake. [PLN] I came because my best friend Azel asked me to. -->
**Sigurd:** {pause 16}ふっ､これはてきびしいな
･･･でも感謝するよ､
本当にありがとう{wait_press}
<!-- lit: [wry] That's pretty harsh. …Still, I'm grateful. Thank you, truly. -->
**Lex:** {scroll_all}
･･･まあ､できるだけの事はしますよ
ヴェルダンの蛮族なんぞに
勝手なまねはさせられませんからね{wait_press}
<!-- lit: [POL] …Well, I'll do what I can. Can't let the likes of Verdane's barbarians do whatever they please, after all. -->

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
<!-- lit: [POL] Sigurd-sama, once you have rested [HON], please meet [HON] with the townspeople as well.
‖ If they see Sigurd-sama's healthy figure [HON], I think the townspeople will feel at ease too. -->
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
<!-- lit: [POL] Oh, how good of you to come [HON]. With this, this village too is saved.
‖ This money was gathered from the villagers; it is only a little, but please put it to use in the battle.
‖ If you are able to save the other villages too, I think they will surely cooperate with you {neutral} all. -->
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
<!-- lit: [ARC] Listen well: swords are strong against axes, axes are strong against lances, and lances are strong against swords.
‖ Think carefully about this combination as you fight.
‖ And if you are wounded, you should go to a church. Just resting a little will heal you completely in an instant!
‖ However, it won't be for free {pun on "however"}. You'll need 5 gold per 1 HP. -->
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
<!-- lit: [ARC] This Yngvi is a lineage skilled with the bow; the members [HON] of the ducal house are descendants of Ullr, the bow god.
‖ Duke Rhing had twin sisters and a boy below them,
‖ but they say the elder twin sister {=Brigid} was abducted by pirates when she was young and is still missing even now [SAY].
‖ Edain-sama's younger brother [HON], Andre-sama, is away on the expedition with his father [HON], Duke Rhing, yet I don't hear very good rumors about him…
‖ It seems the relationship between father and son has grown cold as well [SAY]… -->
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
<!-- lit: [CAS] The ducal house of Chalphy that rules this land has been famous for generations as masters of the sword, you know. {warm feminine}
‖ After all, they are of the light god Baldr's blood [HON].
‖ The likes of Verdane's barbarians — if only we had Byron-sama's holy sword Tyrfing, they could be beaten in an instant, couldn't they? -->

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
<!-- lit: [ARC] Oh, have you finally come to save us? I thought we were done for. In thanks, I shall give this ring to you {archaic}.
‖ This is called a Speed Ring — it is a mysterious armband that raises your speed just by wearing it.
‖ Here, try putting it on; with this, enemy attacks should have a harder time hitting you too. -->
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
<!-- lit: [RUD] So you finally showed up, you Grannvale cowards! Yours truly will finish you all off together! -->

### Battle Gerrard: At Evans
<!-- trigger: Combat: anyone vs Gerrard; once; at Evans -->

#### `GerrardBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Gerrard
{font_0}グランベルの犬め､
くたばれ！
<!-- lit: [RUD] Grannvale dogs, drop dead! -->
{wait_press}

### Battle Midir-Gerrard: Midir Finds Gerrard
<!-- trigger: Combat: Midir vs Gerrard -->

#### `MidirGerrardBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Gerrard
@right Midir
**Gerrard:** {font_0}ま､待て！
飛び道具とはひきょうだぞ！
<!-- lit: W-wait! Using ranged weapons is cowardly! -->
**Midir:** {pause 16}{font_0}だまれ！　エーディン様をどこにやった！
早く返せ！！
<!-- lit: [RUD] Shut up! Where did you take Edain-sama?! Give her back right now!! -->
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
<!-- lit: Quan! Hold on!! [POL] I feel bad for elder brother {-ue}, but let us return to our country for now. -->
**Quan:** {pause 16}すまない･･･エスリン･･･
<!-- lit: I'm sorry… Ethlyn… -->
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
<!-- lit: Ethlyn! Are you all right?! I feel bad for Sigurd, but let's return to our country for now. -->
**Ethlyn:** {pause 16}え､ええ･･･ごめんなさい････
<!-- lit: Y-yes… I am sorry… -->
{wait_press}

### Death Daire
<!-- trigger: Defeated: Daire -->

#### `DeathQuote/Gen1EnemyNPC/Daire`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Daire
<!-- speaker: Daire (dying) -->
{font_0}こんなはずじゃあ･･･
<!-- lit: [CAS] It wasn't supposed to be like this… -->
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
<!-- lit: [CAS] Too bad for you… That woman {crude; =Edain} isn't here. By now, by Prince Munnir… -->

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
<!-- lit: [POL] Ethlyn-sama, please do not fight [HON] any longer.
‖ Once we enter Verdane's territory, the fighting will grow even fiercer. -->
**Ethlyn:** {pause 16}まあ､アレクね､なつか⅛しいわ
心配してくれてありがとう
‖‖

私なら大丈夫よ
お父様を心配させるほどの､
おてんばだったんだから‖
<!-- lit: Oh my, Alec — how nostalgic! Thank you for worrying about me.
‖ I will be all right. After all, I was a tomboy, enough to make Father {-sama} worry! -->

**Alec:** しか⅛し･･･
<!-- lit: But… -->
**Ethlyn:** {pause 16}エーディンとは､
子供の頃からの親友で
私もエーディンのことが心配なの‖‖

つらい思いをしているエーディンを､
一刻も早く助けてあげたいのよ
<!-- lit: Edain and I have been close friends since we were children, and I am worried about Edain too.
‖ Edain is going through such hardship — I want to save her even a moment sooner. -->
‖

**Alec:** ･･･言い出したらゆずらないところは
シグルド様によくにておられる
‖

我々も､せいいっぱい
お守りいたしますが､
無理をなさらないでくださいよ\
<!-- lit: [POL] …When it comes to not yielding once you have spoken your mind, you closely resemble [HON] Sigurd-sama.
‖ We too shall protect you [HON] with all our might, but please do not overexert yourself [HON], all right? -->
**Ethlyn:** {pause 16}ありがとう､気を付けるわ､アレク
<!-- lit: Thank you, I will be careful, Alec. -->
{wait_press}

### Talk Midir-Azel

#### `UnusedMidirAzelTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Midir
@right Azel
**Midir:** {font_0}アゼル様･･･
<!-- lit: Azel-sama… -->
**Azel:** {pause 16}{font_0}ミデェールか､久しぶりだな
<!-- lit: Midir, is it? It has been a long time. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}エーディン様のことは申し訳ありません
私がついていながらおめおめと･･･
<!-- lit: [POL] About Edain-sama, I have no excuse. Even though I was by her side, I ignominiously… -->
**Azel:** {pause 16}{font_0}いや､きみのせいじゃない
そんなに気にするな
<!-- lit: No, it's not your {familiar} fault. Don't worry about it so much. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}しか⅛し､エーディン様は
アゼル様の大事な方なのに･･･
<!-- lit: However, Edain-sama is someone so precious [HON] to Azel-sama… -->
**Azel:** {pause 16}{font_0}それは､きみだって同じだろう
<!-- lit: That's the same for you {familiar} too, isn't it? {knowing} -->
{wait_press}
**Midir:** {scroll_all}
{font_0}えっ！？
<!-- lit: Eh?! -->
**Azel:** {pause 16}{font_0}おたがい辛いよね･･･
でもミデェール､とにかく今は､
力を合わせてエーディンを取り返そう{wait_press}
<!-- lit: It's hard on both of us, huh… But Midir, right now at any rate, let's combine our strength and take Edain back. -->
**Midir:** {scroll_all}
{font_0}はい､アゼル様･･･
<!-- lit: Yes, Azel-sama… -->
{wait_press}

### Talk Naoise-Alec

#### `UnusedNaoiseAlecTalk`
<!-- box: DIALOGUE (224px, 3 rows) -->

@left Naoise
@right Alec
**Naoise:** {font_0}この先は､
ヴェルダン領内での戦いになる
気をひきしめておけよ､アレク\
<!-- lit: From here on, the battle will be inside Verdane territory. Keep alert, Alec. -->
**Alec:** {pause 16}おいおい､
そう固くなるなよ､ノイッシュ
‖‖

おまえときたら
何をするにもマジメすぎるぜ！
<!-- lit: [CAS] Hey, hey, don't be so stiff, Naoise.
‖ Honestly, with you {direct}, you're way too serious {colloquial} about everything! -->
‖

**Naoise:** 騎士たるもの､
つねに死を覚悟して主君に仕えるべきだ
<!-- lit: One who is a knight [ARC] should always be prepared for death in serving his liege. -->
**Alec:** {pause 16}おお､言ってくれるな！
‖‖

でもなノイッシュ､シグルド様は､
俺たちが死んで大義を守ることなんて
お望みじゃない‖

シグルド様に忠誠を誓う気なら
どんなときにも絶対に生き延びろよ
<!-- lit: Whoa, listen to you talk!
‖ But you know, Naoise, for us to die upholding a great cause is not what Sigurd-sama wishes [HON].
‖ If you mean to vow fealty to Sigurd-sama, then whatever happens, absolutely survive! -->
‖

**Naoise:** ･･･おまえに言われなくても
わかっているよ！
‖

人の事を気にしてばか⅛りいて
おまえこそ死ぬなよ､アレク
<!-- lit: …I know that without you {direct} telling me!
‖ Always worrying about other people — you're {direct} the one who better not die, Alec. -->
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
<!-- lit: Haha, and besides, it is Ethlyn's wish too.
‖ I love her. Being apart from her is something I could never do. -->
<!-- speaker: Sigurd -->
{right}{pause 16}{font_0}ふふっ､それがホンネか
エスリンも幸せなヤツだな
きみほどの男はなかなかいない{wait_press}{left}{scroll_all}
<!-- lit: [amused] So those are your true feelings {emphatic}? Ethlyn is a lucky one {affectionate}, too. A man as good as you {familiar} is hard to find. -->

<!-- speaker: Quan -->
{font_0}からかうなよシグルド
さあ､もう行こう
戦いはこれからだ{wait_press}
<!-- lit: Don't tease me, Sigurd. Come on, let's get going. The battle starts from here. -->

## Unused
<!-- trigger: Not played -->

#### `UnusedEnding1Copy`
<!-- box: map/default (224px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}シグルド様､
城内くまなく探したのですが
エーディン様の姿は見あたりません\
<!-- lit: [POL] Sigurd-sama, we searched every corner of the castle, but Edain-sama is nowhere to be found. -->
**Sigurd:** {pause 16}なにっ･･･エーディンはいったいどこに･･･
<!-- lit: What…?! Where on earth could Edain be… -->
{wait_press}
**YoungOifey:** {scroll_all}
おそらく城が落ちる前に
ヴェルダンに連れ去られたのでしょう
･･･ご無事だとよいのですが\
<!-- lit: [POL] Probably, before the castle fell, she was carried off to Verdane. …I hope she is safe [HON], though… -->
**Sigurd:** {pause 16}くっ･･･許せない･･･
やつらがエーディンを返さないかぎり
どこまでも追いかけるぞ{wait_press}
<!-- lit: [gritted] …Unforgivable… As long as they {contempt} do not return Edain, I will pursue them, however far it takes! -->

#### `WorldMapEmpty`
<!-- box: map/default (224px, 3 rows) -->
