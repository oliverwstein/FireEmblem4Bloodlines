# Prologue

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Grannvale}{font_0}Grannvale, a great kingdom
at the heart of Jugdral,{wait_press}{pause 40}{scroll}

was founded by Saint Heim,
one of the Twelve Crusaders.{wm_clear_highlight}{pause 10}‖
<!-- lit: The great power Grannvale, located in the center of the continent of Jugdral, was founded by one of the Twelve Holy Warriors, Saint Heim. -->

{font_0}Six houses stood beside
{wmm [140, 28], WMM_Slot0, WMM_Belhalla}the royal house of Heim:‖

{wmm [164, 124], WMM_Slot6, WMM_GrannvaleDuchies}{font_0}the Dukes of Grannvale,
all with Crusader blood.‖

Each duke had vast domains
and armies of his own.‖

Though vassals of the crown,
each house kept its own ways.{wait_press}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: In this country, besides the royal house who are descendants of Heim,
‖ there are six ducal houses likewise of holy warrior blood,
‖ and as heads of the houses of duchies possessing vast domains and armed forces,
‖ while subordinate to the kingdom, they maintained their own independence. -->

The ruling of the realm,
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueAzmur1}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}under old King Azmur,{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot2, [152, 28]}lay in the hands of Kurth,
his brilliant son and heir.{wait_press}{clear_wmm WMM_Slot0}{scroll}

{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{wm_load_portrait WM_PortraitSlot3, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot3, [100, 72]}{font_0}Duke Byron of Chalphy
stood highest in his trust,{clear_wmm WMM_Slot6}‖

{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{font_0}along with Yngvi’s duke,
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueRing}{wm_fade_in_portrait WM_PortraitSlot4, [48, 96]}{font_0}the ever-faithful Rhing.{clear_wmm WMM_Slot6}{wait_press}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}
<!-- lit: The kingdom's governance was directed, in place of the aging King Azmur, by Prince Kurth, overflowing with talent; and the head of House Chalphy, Lord Byron, who held the prince's deep trust,
‖ together with Lord Rhing of House Yngvi, assisted in this. -->
<!-- ed: The Japanese here is very straightforward, but taken into English it reads pathetically like "and also Duke Rhing was there," giving him no further description at all. So I have given him the virtue implied by his name and relation to the king: fidelity.-->
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{wm_load_portrait WM_PortraitSlot1, PortraitDialogueReptor}{wm_fade_in_portrait WM_PortraitSlot1, [64, 32]}{font_0}Duke Reptor of Frisia,
the royal chancellor,{clear_wmm WMM_Slot6}‖

fearing for his position,‖

{wmm [116, 52], WMM_Slot6, WMM_Dozel}{font_0}played on the greed
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueLombard}{wm_fade_in_portrait WM_PortraitSlot2, [132, 56]}{font_0}of Duke Lombard of Dozel.{clear_wmm WMM_Slot6}‖

Together, they formed
a faction against the prince.{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: Lord Reptor of House Frisia, who held the post of chancellor,
‖ felt a sense of crisis at his own position being threatened,
‖ and, drawing in Lord Lombard of House Dozel, known for his greed,
‖ formed an anti-prince faction. -->

{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{wm_load_portrait WM_PortraitSlot3, PortraitArvis}{wm_fade_in_portrait WM_PortraitSlot3, [184, 4]}{font_0}Arvis, Velthomer’s young duke,
the captain of the guard,{clear_wmm WMM_Slot6}‖

kept watch beside the king
and took no side at court.‖

{wmm [190, 100], WMM_Slot6, WMM_Edda}{font_0}Only Father Claude,
{wm_load_portrait WM_PortraitSlot2, PortraitClaude}{wm_fade_in_portrait WM_PortraitSlot2, [144, 80]}the pious Duke of Edda,{clear_wmm WMM_Slot6}‖

feared for the kingdom.{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: The young head of the house of Velthomer, Lord Arvis,
‖ from his position as commander of the Royal Guard protecting the reigning king, did not involve himself in politics,
‖ and only Father Claude of House Edda, alone, felt uneasy about the country's dangerous situation. -->

{font_0}So stood the realm when word
came riding from the east.‖
<!-- lit: At such a time, urgent tidings arrive from the east. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wmm [114, 120], WMM_Slot0, WMM_RibautToDahna}{pause 60}{font_0}Dahna, an allied city
in the Aed Desert,{pause 10}{wait_press}{pause 10}{scroll}

had been overrun
by barbarians from Isaach,{pause 10}{wait_press}{pause 10}{scroll}

and its people, it was said,
put to the sword.{pause 10}{wait_press}{pause 10}{clear_wmm WMM_Slot0}{scroll}
<!-- lit: The friendly city of the Aed Desert, Dahna, had been invaded by the barbarians of the east, Isaach, and its inhabitants massacred, it was said [SAY]. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

The hue and cry went up,
demanding justice done,‖

and a host of retribution
was sent to march on Isaach.‖
<!-- lit: Voices crying that the barbarians must be punished [ARC] filled the whole country, and before long, the decision to subjugate Isaach was handed down. -->

{wm_load_portrait WM_PortraitSlot1, PortraitDialogueKurth}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Prince Kurth,
in his father’s place,‖

led out the lords of the realm,
and always at his side‖
<!-- lit: Prince Kurth, in place of his aging father, King Azmur,
‖ led the various lords of the country and went forth to battle. -->

rode a lord of war
whose courage was renowned:‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueByron}{wm_fade_in_portrait WM_PortraitSlot2, [100, 72]}{font_0}Duke Byron of Chalphy.
<!-- lit: At his side, always, known as a gallant man of war,
‖ was the figure of Lord Byron. -->
‖

{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}Once the army had marched,
‖

few soldiers were left
to guard the realm.‖
<!-- lit: In Grannvale, after the expeditionary army had departed, only a few soldiers remained, but -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}But Augustria to the west
<!-- lit: with Augustria to the west, which it bordered, and -->
{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

{pause 20}\

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{pause 30}and Verdane to the southwest
were its allies,{pause 10}{wait_press}{pause 10}{wm_clear_highlight}{pause 10}{scroll}

so there ought to have been
no risks from the rear.{pause 10}‖
<!-- lit: with the Kingdom of Verdane to the southwest, it was in a relationship of alliance, and there should have been no worry about what lay behind {idiom: threat from the rear}. -->

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Yet trust so freely given
is all too soon betrayed.‖
<!-- lit: However, that expectation was betrayed all too easily. -->

{wmm [97, 58], WMM_Slot0, WMM_EvansToYngvi}{font_0}Now the vast army of Verdane,
{wm_load_portrait WM_PortraitSlot3, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot3, [32, 64]}led by Prince Munnir,‖

has stormed across the border
and surrounded Yngvi Castle.‖
<!-- lit: A great army of the Kingdom of Verdane, led by Prince Munnir,
‖ suddenly broke through the border and laid siege to Yngvi Castle. -->

With Lord Rhing away at war,
House Yngvi is held‖

{wm_load_portrait WM_PortraitSlot1, PortraitEdain}{wm_fade_in_portrait WM_PortraitSlot1, [136, 24]}{font_0}by his daughter, Edain, alone.
<!-- lit: The one guarding House Yngvi in its lord's absence was his daughter, Edain, alone. -->
{wm_fade_out_portrait WM_PortraitSlot1}‖

{wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [180, 6]}{font_0}Sigurd, heir of Chalphy,
is stunned by the news.‖

Though charged to keep
the peace at home,‖

he has no men to call upon
but his own household knights.‖
<!-- lit: Entrusted with the defense of the country by his father, Lord Byron, and remaining at the castle with only a few subordinates,
‖ Young Lord Sigurd of the Duchy of Chalphy is stunned by this news. -->

But he cannot ignore
his childhood friend Edain.‖
<!-- lit: Lady Edain was a childhood friend of his. -->

“I cannot let her fall
into barbarian hands.”‖
<!-- lit: "I cannot hand her over into the hands of barbarians." -->

And so Lord Byron’s heir
resolves to ride to war.‖
<!-- lit: Young Lord Sigurd immediately resolved to go forth to battle. -->

Grann Year 757… the year
the door of fate swung wide.{wmm [198, 74], WMM_Slot6, WMM_ChalphyToYngvi}‖
<!-- lit: Grann Calendar, year 757… Thus the door of fate was opened. -->

{font_0}What dreadful days
lay past that door,‖

{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}{font_0}no living soul could know.{pause 40}‖
<!-- lit: That this would eventually become the harbinger of dreadful events,
‖ at this time, not a single person had any way of knowing. -->

## Yngvi Under Siege

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Midir
@right Edain
**Midir:** {font_0}They surround us, Lady Edain.
We who were to be your shield
have been found unfit…\
<!-- lit: [POL] Edain-sama, the castle has been surrounded by the enemy. Only because we, who ought to protect [HON] my lady {hime-sama}, are so inadequate… -->
**Edain:** {pause 16}It is all right, Midir.
{pause 20}All of you fought well for me.
Think of me no more.‖‖

I ask of you no more than this:
that every one of you who can
may live.‖
<!-- lit: [POL] It is all right, Midir. …Everyone fought well for me. As for me, it is all right now. {resigned}
‖ Now, please, as many of you as possible, live on. -->

**Midir:** No, Lady Edain.
We are all resolved to guard
our princess to the last.‖‖

Our lives shall be your shield.\
<!-- lit: [POL] No, Edain-sama. Everyone is resolved to protect [HON] my lady {hime-sama} to the very end.
‖ Even at the cost of our lives, we shall protect you [HON]. -->
**Edain:** {pause 8}Thank you, Midir.
…I’m sorry.
<!-- lit: Thank you, Midir. …I am sorry. -->
{wait_press}

## Chalphy: Sigurd Rides Out

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Naoise
**Sigurd:** {font_0}Munnir’s army has now laid siege
to Yngvi’s castle walls.
Edain needs help.‖

Naoise, I must rescue her.
I trust the rest to you!
<!-- lit: Yngvi Castle has been surrounded by Munnir's army. If things stay as they are, Edain is in danger.
‖ Naoise, I am going to save her. I leave the rest to you! -->
**Naoise:** {pause 16}Wait, Lord Sigurd!
Surely not alone?
<!-- lit: [POL] Please wait, Sigurd-sama. Surely you do not intend to go [HON] alone? -->
{wait_press}
**Sigurd:** {scroll_all}
The Chalphy army marched
with my lord Father to Isaach.
Only a few remain.‖

Verdane’s men are barbarians,
but they are still a mighty host.
I will not lead you out to die.\
<!-- lit: The main force of our army, together with Father {-ue}, has gone on the expedition to Isaach, and those remaining here are only a few.
‖ The Verdane army, barbarians though they are, is a great army. Into a battle where we know we will die, I cannot drag you {direct} all. -->
**Naoise:** {pause 16}Nonsense, my lord!
We were born knights,
and death in battle is our trade.‖‖

Should we let you die alone,
and live in shame? Never.
We ride with you.‖

Isn’t that right, Alec?
<!-- lit: [POL] Please do not say such foolish things. Since we were born as knights, dying in battle is a matter of course.
‖ Letting our liege die alone, we cannot go on living in shame. We will come [HON] with you as well.
‖ [PLN] {to Alec} Alec, you {direct} think the same, right? -->
‖

@swap right Alec
Without a doubt!
Though Yngvi matters too,
what of the villages?‖

They say Verdane’s men raid
every village they pass,
robbing, killing, and burning.‖

Before it’s too late,
someone must ride ahead
to ring the warning bells.‖
<!-- lit: Yeah, of course. Still, Yngvi Castle is important too, but isn't saving the villages first?
‖ Those barbarians {contemptuous plural} are attacking the villages everywhere they go, plundering, killing, and burning everything, they say [SAY].
‖ Before it's too late, we've got to go around the villages and tell them to strengthen their defenses, right? -->
<!-- ed: possible alt that seems much more raw:
"to ring the battle-bells."-->

**Sigurd:** You are right. We are knights,
and they, our people.
Well said, Alec.\
<!-- lit: That is certainly true. Protecting the people is the duty of us knights. Alec, well said. -->
**Alec:** {pause 16}I must admit, my lord,
the thought was Oifey’s own.
‖‖

He is the grandson, after all,
of Susarl, that great strategist.
He’s young, but awfully sharp.‖
<!-- lit: [POL] No, actually, it's Oifey's idea.
‖ As expected of the grandson of Lord Susarl, who was called a renowned strategist; still a child, and yet he notices all sorts of things well. -->

**Sigurd:** Oifey is here at the castle?
Oifey! Come here.
<!-- lit: Oifey has come to the palace? Oifey, if you are here, come. {gentle} -->
@swap right YoungOifey
Lord Sigurd, I’m sorry I came
without asking. But if you go,
please take me with you!‖‖

I don’t want to stay behind
to mind the castle!
<!-- lit: [POL] Sigurd-sama, I am sorry for coming on my own. But if you are going to sortie [HON], please take me along with you too.
‖ Staying behind to mind the castle — I don't want that! {boyish} -->
‖

**Sigurd:** But you are still a boy.
Are you truly up to it?
<!-- lit: However, you {direct} are still a child. Will you be all right? -->
**YoungOifey:** {pause 16}I’m fourteen now, my lord.
I cannot fight yet,
but I can be your squire.‖‖

Please!
Keep me by your side.‖
<!-- lit: [POL] I too have already turned fourteen. I cannot fight yet, but if it is attending to [HON] Sigurd-sama, I can do that.
‖ I beg you. Please, keep me at your side [HON]. -->

**Sigurd:** Very well, Oifey.
A full two years have passed
since you became my page.‖

It may be no bad thing
for you to see a battlefield,
but it is still too soon to fight.‖

For now, stay at my side
and be my counsel.
<!-- lit: All right, Oifey. Since you {direct} came to me as an apprentice knight, it has already been two years.
‖ Experiencing the battlefield about now probably wouldn't be a bad thing. However, fighting is still too early.
‖ For a while, stay by my side and be someone I can consult with. -->
**YoungOifey:** {pause 16}Yes, my lord! I thank you!
<!-- lit: [POL] Yes! Thank you very much. -->
‖‖

@swap right Naoise
Lord Sigurd,
who will hold this castle?
‖

Someone must stay behind.
If Chalphy falls,
we are lost to the last man.‖
<!-- lit: [POL] Sigurd-sama, what shall we do about the defense of this castle?
‖ It is dangerous unless at least one person takes up garrison duty. If this castle, our home base, is taken by the enemy, we will be annihilated. -->

@swap left Alec
Naoise, when it comes to walls,
there’s only one man for it!
Right, Arden?\
<!-- lit: [CAS] Naoise, if it's defending the castle, there's nobody but this guy {teasing}! Right, Arden! -->
@swap right Arden
Alec! Why me?
<!-- lit: [CAS] Alec, why does it have to be me?! -->
{wait_press}
**Alec:** {scroll_all}
Tough, strong, slow!
You’re half a wall already.\
<!-- lit: Tough, strong, slow! The only one who's got all three beats lined up {idiom: the whole package} is you {direct}, right? -->
<!-- ed:chosen to replace the original idiom.-->
**Arden:** {pause 16}Tough and strong, sure.
But slow? I don’t like that.
<!-- lit: [CAS] "Tough" and "strong" are fine, but I don't like that "slow" part. -->
{wait_press}{left}{scroll_all}

@swap left Sigurd
No, Arden, I ask it too.
I trust no one else with it.
<!-- lit: No, Arden, I ask it of you too. The only one I can entrust with the castle's defense is you {direct}. -->
**Arden:** {pause 16}Ah, well. Yes, my lord.
I will man the wall today.‖‖

But please, from time to time,
let me fight beside you,
sir?{wait_press}
<!-- lit: [POL] [sigh] Understood. In that case, I'll take up garrison duty for now. But once in a while, please let me {formal, stiff} go forth to battle too, all right? {clumsily polite} -->
<!-- ed:A more creative translation, capturing his clumsy speech, could be
But please, from time to time,
let me fight with you.
Fight for you, I mean.-->
**Sigurd:** {scroll_all}
Of course. Now, we are off:
first to save the villages,
and then to save Yngvi!{wait_press}
<!-- lit: All right, then let's go. First we save the villages. And then, on to Yngvi! -->

## Munnir Takes Yngvi

### Outside the Walls

#### `MunnirAttackCastle`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Munnir
{font_0}You apes! How long will you take
to crack so small a wall as this?
Let me show you how it’s done.{wait_press}
<!-- lit: [RUD] You {coarse} lot, how long are you gonna take with a tiny castle like this?! Can't be helped… I'll do it myself. -->
<!-- ed:Wall is a metonym for castle here. The last line, "Let me show you how it’s done" is idiomatic to emphasize Munnir’s pride.-->

### Battle Munnir-Midir: The Duel at the Gate

#### `MunnirMidirBattleQuote`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Munnir
{font_0}Hey there, boy.
You did good,
all on your own.‖

But now it ends.{pause 16}
Take this!{wait_press}
<!-- lit: [CAS] [smug] …Hey there, kid. You held out well on your own. But this is the end of it. Take this! -->

#### `MidirCutsceneDeath`
<!-- box: SCRIPTED_BATTLE (160px, 3 rows) -->

@right Midir
{font_0}…my lady Edain…
please forgive me.
<!-- lit: [POL] [gritted] …Edain-sama… please forgive me. -->
{wait_press}
<!-- ed:"my lady" is used for "sama" here to reflect the title and the intimacy coming out through his pain.-->

### The Prize

#### `MunnirEdainCaptured`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Munnir
**Edain:** {font_0}Oh, Midir…
<!-- lit: Ah, Midir… -->
**Munnir:** {pause 16}Oho! Look what we’ve caught!
The princess of Yngvi… My lady,
the pleasure is all mine.‖‖
<!-- lit: [CAS] Oh, this is a prime catch {crude slang}. The princess {hime} of Yngvi, eh… [amused] …All right, I'm taking this woman {dismissive} and going back to my country. -->
<!-- ed:This polite phrasing is a sarcastic sexual threat announcing his *possession* of Edain with "my lady" and his intention with "the pleasure is all mine."-->
@swap left Daire
**Munnir:** All right, boys,
I’m taking this fine lady
home with me.‖‖

You and Gerrard
can handle the rest.
I don’t care how.‖
<!-- lit: The rest, you {direct} and Gerrard, the two of you handle somehow. -->

**Daire:** Uh…yessir.
<!-- lit: Yes, sir… {servile, hesitant} -->
**Munnir:** {pause 16}Don’t worry. I’ll be back
with my little brother
Cimbaeth and his own crew.‖‖

Then I think I’ll take Belhalla!
After all, we’re the only army
in the whole damn country now!‖

And it’s all ours for the taking.‖
<!-- lit: [CAS] Don't worry. I'll come back with my younger brother Cimbaeth's army.
‖ Once I do, I'll march all the way up to Belhalla! After all, in this country, right now, there are no armed forces.
‖ It's ours to do whatever we want! -->
<!-- ed:literally "It’s ours to do whatever we want!" I wanted to write "A melon for us to slice" to capture his planned depredations and allude to Imperial Japan seeking its "slice of the chinese melon," but that seemed excessive.-->
**Daire:** Yessir. Understood!
Leave it to me!
<!-- lit: [POL] Yes sir, understood, leave it to me! {servile} -->
{wait_press}

### The March West

#### `MunnirHurryUp`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Munnir
@right Edain
**Munnir:** {font_0}Don’t drag your feet,
princess!
Be quick or dead!\
<!-- lit: [RUD] You {coarse}, stop dawdling {emphatic}! Get walking already!! -->
**Edain:** {pause 16}………
<!-- lit: … -->
{wait_press}

#### `MunnirLowerBridge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Munnir
@right Cimbaeth
**Munnir:** {font_0}Break that bridge!
I don’t want any uninvited
guests from Grannvale.\
<!-- lit: [CAS] So that Grannvale lot can't get in, drop the bridge! -->
<!-- ed:Having chosen to make Munnir sophisticated as hell, I persevere.-->
**Cimbaeth:** {pause 16}Yessir. Understood.
<!-- lit: [POL] Yes sir, understood. {servile} -->
<!-- ed:For some reason the game says Cimbaeth here, but it isn’t him. I know it’s wrong.-->
{wait_press}

### Evans Castle

#### `MunnirGerrardConversation`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Munnir
@right Gerrard
**Munnir:** {font_0}Hey Gerrard, I’m off to Marpha.
This castle is in your hands.
Guard it well, and you keep ’em.\
<!-- lit: Hey, Gerrard. I'm heading back to Marpha Castle. This castle I'm leaving to you {direct}, so guard it well. -->
<!-- ed:This may be clever, but the threat isn’t in the original Japanese. However, I am very fond of it.-->
**Gerrard:** {pause 16}Yessir.
But Prince Munnir,
who’s the pretty slice?{wait_press}
<!-- lit: [POL] Yes sir, understood. But, Prince Munnir, who's that woman {crude}? {servile} -->
<!-- ed:double entendre, as in "pretty slice (of cake)" and also an allusion to "Queynte" and "slice" as allusions to a woman’s genitals, akin to "gash" in crude British slang.-->
**Munnir:** {scroll_all}
My little sack of loot. I’ll take
her back to Marpha as my wife.
How about it? Ain’t she fine?\
<!-- lit: My spoils of war. I'm taking her back to Marpha and making her my wife. How about it, a fine woman, right? -->
<!-- ed:It is possible I am going overboard on the sexual double entendres, but it feels positively Shakespearean.-->
**Gerrard:** {pause 16}Yes sir!
She makes my mouth water!{wait_press}
<!-- lit: [POL] Yes, sir, my mouth's about to water in spite of myself! -->
**Munnir:** {scroll_all}
Fool! Hold your tongue.
When Grannvale falls, 
you’ll swim in booty to your chin.‖

Until then, you can wait.
<!-- lit: [RUD] Fool, don't make such a greedy face. Once we occupy Grannvale, I'll give you {direct} too as many as you want.
‖ Until then, hold out. -->
<!-- ed:"Hold your tongue" is arguable here; "don’t look so hungry" is literal, but weak. There are a lot of idioms that could kind of work, but I like "hold your tongue" for combining "shut up" with "don’t let your tongue, food organ, guide you."-->
@swap right Edain
The lions take me to their den…
Heaven, I pray that you will give
these men some human hearts…{wait_press}
<!-- lit: [POL] You {neutral} people are beasts {sharp}. …O god, please grant these ones {solemn} a human heart… -->
<!-- ed: Reference to Daniel. A more direct line would be "You people are animals/beasts," but that sounds more hysterical. Doesn’t fit the polite register. Also, a scriptural reference makes more sense with Munnir’s response.-->
**Munnir:** {scroll_all}
What’re you muttering about?
Come on, it’s time to go.
Quit dragging your feet!{wait_press}
<!-- lit: [RUD] What the hell are you muttering about?! Come on, let's go! Stop dawdling {emphatic}!! -->

### Yngvi Falls

#### `DaireYngviTakeover`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Daire
Move out, boys! On to Chalphy!
We can strip the villages
for loot along the way.{wait_press}
<!-- lit: [RUD] Move out, boys {rough}! Next is Chalphy! While you're at it, strip the villages of their treasure too! -->

## Azel and Lex Arrive

#### `LexAzelSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Azel
@right Lex
**Azel:** {font_0}Well, Lex, looks like we made it
just in time. Somehow…
<!-- lit: Lex, looks like we somehow made it in time. -->
**Lex:** {pause 16}Yeah, it looks like Lord Sigurd
is having quite a fight
against that sprawling horde.‖‖

He’d be glad to have our help.
Still, you are an odd one.
You could’ve just left him alone.‖
<!-- lit: Yeah, it looks like Young Lord Sigurd too is having a hard fight, up against Verdane's great army.
‖ If we go, he'll surely be glad. Still, you're {direct} an odd one. We could've just left it alone… -->

**Azel:** The army is off in Isaach,
and there are hardly any men
left here to guard the country.‖

The heir of Chalphy rides to war
almost alone to face his death.
I cannot turn aside!‖
<!-- lit: Our country's main forces are on the expedition to Isaach, and in the country almost none are left.
‖ Young Lord Sigurd, with only the few soldiers who remained in Chalphy, is about to fight a battle to the death.
‖ I can't just abandon him. -->
<!-- ed:I said "heir of Chalphy" to imply that Azel is making it sound as though duty and politics alone drive him. -->
**Lex:** {pause 16}…You are as coy as ever.
Somehow,
I think there’s more to it.{wait_press}
<!-- lit: [CAS] [wry] …You're {direct} as unforthcoming as ever. The reason isn't only that, is it? -->
<!-- ed: Iambic tetrameter.-->
**Azel:** {scroll_all}
Wh-what?
<!-- lit: Wh-what?! -->
**Lex:** {pause 16}You’re worried for Lady Edain
of Yngvi, aren’t you? Come on—
I know you’re sweet on her.{wait_press}
<!-- lit: You're worried about Lady Edain of Yngvi, aren't you? That you {direct} like her, I know. -->
**Azel:** {scroll_all}
D-don’t talk nonsense!
<!-- lit: D-don't talk nonsense! -->
**Lex:** {pause 16}But look!
Your face is turning red.
Haha, you really are too cute.{wait_press}
<!-- lit: [CAS] Look, your face is already turning red. Haha, you're a cute one. -->
**Azel:** {scroll_all}
L-Lex! That’s enough already.
I’m off!
<!-- lit: L-Lex! That's enough already! I'm going now! -->
**Lex:** {pause 16}Haha!
Of course, all right, all right.
Time to show off what I can do.{wait_press}
<!-- lit: Hahaha, all right, all right. Guess I'll go ahead and show them the power of yours truly! -->

## Quan, Ethlyn and Finn Arrive

#### `QuanGroupSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Quan
@right Ethlyn
**Quan:** Excellent. We come, it seems,
exactly when we should.
And how does Sigurd fare?\
<!-- lit: Looks like we made it in time. Is Sigurd safe? -->
<!-- ed:Obviously this is not a neutral way to interpret Quan’s line here; the phrasing is meant to establish how I am choosing to capture his character. Like a true aristocrat, he is unflappable, honorable, and wholly lacking in neuroticism.-->
**Ethlyn:** {pause 16}He is my brother, after all,
so he is sure to be all right.
But with no mage or priest…‖‖

He must be sorely pressed.
Let me heal him with my staff!‖

Forgive me, Quan, dear husband,
for dragging you into the fight.‖

I left Chalphy behind when I wed
myself to you and Leinster, but
to sit in silence and look on‖

was more than I could bear.
And on my brother’s behalf,
I thank you.‖
<!-- lit: [POL] Yes, if it is my elder brother, he is surely all right. Still, since there is no one at his side who can use magic,
‖ I think he must surely be in trouble. I want to help him with my Heal {healing staff}…
‖ I am sorry, Quan, for making even you {loving} fight.
‖ Having married into House Leinster, I am no longer a person of Chalphy, yet watching in silence was painful…
‖ In my elder brother's place, I give you thanks. -->
<!-- ed:Kinda weak here; should revisit.-->
**Quan:** No need, my noble lady.
Sigurd is my dear old friend.
‖
<!-- ed:Quan calls her Ethlyn here in Japanese, but Ethlyn literally means "noble lady," so I feel justified.-->

And when I took you as my wife,
I took him as my brother, too.
I will not let you fight alone.\
<!-- lit: There is no need for thanks, Ethlyn. Sigurd is a precious close friend to me as well.
‖ All the more now that I have made you {direct} my wife, he is also my brother-in-law. I will not let you {direct} fight alone. -->
**Ethlyn:** {pause 16}Thank you,
Quan.
<!-- lit: Thank you… Quan. -->
‖‖
<!-- ed:A stylistic innovation I am trying out: replacing ellipses with line breaks where possible.-->

@swap right Finn
Shall we make haste,
my lord Quan and lady Ethlyn?
The battlefield is surely near.{wait_press}
<!-- lit: [POL] Let us hurry, Quan-sama, Ethlyn-sama. The battlefield is probably just ahead of here. -->
<!-- ed:Finn addressing Quan and Ethlyn as my lord and lady feels right, given that he is personally in their service.-->

## Yngvi Retaken

#### `YngviSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd!
A young knight lies here, hurt!
<!-- lit: [POL] Sigurd-sama, a young knight has collapsed! -->
‖
<!-- ed:the original Japanese line here is strange and I don’t like it, but I have remained faithful.-->

@swap left Midir
**Sigurd:** Hmm? Heavens, it’s you, Midir!
What happened?
Please, hold on!‖
<!-- lit: Hmm…? Ah, aren't you {familiar} Midir?! What happened — hold on! -->
<!-- ed:Sigurd’s voice is hard for me to place. He is sincere and direct, but also quite respectful. I have last night listened to the Mabinogion, and he reminds me of a tragic Pwyll. -->
**Midir:** …Are you…you are…
Lord Sigurd…
<!-- lit: [groan] …You {neutral} are… …Sigurd-sama. -->
<!-- ed:Rather than have the written groan, I have used the "Are you…you are" to reflect his focusing through the pain. He first wonders, then realizes as he speaks.-->
**Sigurd:** {pause 16}Midir, are you all right?
Where can we find Edain?
<!-- lit: Midir, are you all right?! What happened to Edain? -->
<!-- ed: the literal "Midir, are you all right?!" makes him sound silly. Then again, maybe that’s okay for Sigurd.-->
{wait_press}
**Midir:** {scroll_all}
I do not know.
I fear Munnir has…
<!-- lit: [POL] I do not know; probably by Munnir… -->
**Sigurd:** {pause 16}I see… Fear not, Midir.
I will take back Edain.
You must take time to rest…{wait_press}
<!-- lit: I see… Do not worry, Midir. Edain, I will take back. You {familiar} rest easy and heal your body. -->
**Midir:** {scroll_all}
Lord Sigurd, no. I must go too.
My fear for Lady Edain
leaves me with no hope of rest.{wait_press}
<!-- lit: [POL] No, Sigurd-sama, I am going too. I am so worried about Edain-sama that I cannot possibly rest! -->
<!-- ed:I moved "no" to after "Lord Sigurd" to make it scan.-->

## Gerrard Counterattacks

#### `EvansSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Gerrard
{font_0}So that goddamn Daire blew it?
Prince Munnir gave him a castle,
and the bastard up and lost it!‖

Damn it! Repair the bridge
across the Yng. It’s time
for an attack!{wait_press}
<!-- lit: [RUD] What, Daire screwed up?! Even after being entrusted with the castle by Prince Munnir, what a useless bastard!
‖ Damn it, repair the bridge over the Yng River and attack once more! -->
<!-- ed:Weak line; revisit. Haven't thought much about Gerrard's voice.-->
## Arvis Arrives

#### `ArvisSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Arvis
His Majesty the King bade me
survey the state of things.
To be so pressed by brutes…‖

So, Sigurd,
you too are no more
than any other man.{wait_press}
<!-- lit: I was told by His Majesty the King to go see how things are going, yet to have this much trouble against barbarians…
‖ Sigurd… So you {contempt} too, after all, are only a man of that caliber… -->
<!-- ed:I am aware that Arvis’ line is literally translated as "you are only a man of a certain quality", but I prefer this phrasing. It sets up Arvis’ character better.-->

## Arvis and Sigurd

### If Azel Lives

#### `ArvisSigurdTalkAzelAlive`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Arvis
@right Sigurd
**Arvis:** {font_0}Hail, Sigurd, Scion of Chalphy.
We meet again after so long.
<!-- lit: Young Lord Sigurd, it has been a long time. -->
<!-- ed:An intentional archaic greeting here. The Japanese does not have it; I brought it in to buttress the "young lord/Scion of Chalphy" sound.-->
**Sigurd:** {pause 16}Lord Arvis!
What brings you here…?
<!-- lit: Lord Arvis?! Why are you {neutral} here…? -->
{wait_press}
**Arvis:** {scroll_all}
His Majesty was not at ease,
and bade me visit you.
‖

He also sent me to bestow
this royal gift on you.
Please, accept it.\
<!-- lit: His Majesty was worried [HON], and ordered [HON] me to come check on things.
‖ And also, this is something bestowed [HON] by His Majesty. Accept it. -->
**Sigurd:** {pause 16}A silver sword! …His Majesty,
to present this to me…
what honor I am shown!‖‖

Lord Arvis, please give
His Majesty my deepest thanks.‖
<!-- lit: This is a Silver Sword! …His Majesty, this, to me… Ah, what an honor!
‖ [POL] Lord Arvis, please convey [HON] to His Majesty that Sigurd was grateful. -->
<!-- ed:The phrasing here is just to capture Sigurd’s voice when he is being polite.-->
**Arvis:** Rest assured. Now, Sigurd,
I hear my brother Azel fights
beside you now. Does he?\
<!-- lit: Understood. By the way, Sigurd {yobisute}, I heard that my younger brother Azel has joined your {familiar} army — is that true? -->
**Sigurd:** {pause 16}Please forgive me. It seems
he came without your leave,
but I could not turn him back.‖‖

If you will give him leave, I ask
that he may stay among my men
for some small time, at least…‖
<!-- lit: [POL] I am sorry; it seems he came without telling you, but [PLN] I could not turn him away.
‖ [POL] If possible, I would like him to stay with our army for a while, though… -->

**Arvis:** I see…as long as he is safe.
We have different mothers, but
he is my dear and only brother.‖

I would prefer him close to me,
but perhaps it cannot be helped.
‖

Sigurd, I entrust Azel to you.
Teach him all he ought to know.
<!-- lit: I see… No, as long as he is safe, it is fine. Though Azel has a different mother, to me he is my one and only precious younger brother.
‖ If possible I would want him by my side, yet it cannot be helped…
‖ Sigurd, I entrust Azel to you. Teach him all sorts of things. -->

**Sigurd:** {pause 16}I shall look after him, be sure.
And when this battle ends, I too
will urge him home again.{wait_press}
<!-- lit: [POL] Please leave it to me [HON]. Once this battle is over, I too will try to persuade him to return. -->
**Arvis:** {scroll_all}
Your words put me at ease.
But now Belhalla calls me back
to guard His Majesty.‖

Sigurd, I trust the rest to you.
<!-- lit: Hearing that puts me at ease. Then I shall return to the royal capital Belhalla, for I must protect [HON] His Majesty.
‖ Sigurd, I leave the rest to you. -->
{wait_press}

### If Azel Is Dead

#### `ArvisSigurdTalkAzelDead`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Arvis
@right Sigurd
**Arvis:** {font_0}Hail, Sigurd, Scion of Chalphy.
We meet again after so long.
<!-- lit: Young Lord Sigurd, it has been a long time. -->
**Sigurd:** {pause 16}Lord Arvis?!
…What brings you here…?
<!-- lit: Lord Arvis?! …Why are you {neutral} here…? -->
{wait_press}
**Arvis:** {scroll_all}
His Majesty was not at ease,
and bade me visit you.
‖

He also sent me to bestow
this royal gift on you.
Please, accept it.\
<!-- lit: His Majesty was worried [HON], and ordered [HON] me to come check on things.
‖ And also, this is something His Majesty bestowed [HON]. Accept it. -->
**Sigurd:** {pause 16}A silver sword! …His Majesty,
to present this to me…
what honor I am shown!‖‖

Lord Arvis, please give
His Majesty my deepest thanks.‖
<!-- lit: This is a Silver Sword! …His Majesty, this, to me… Ah, what an honor!
‖ [POL] Lord Arvis, please convey [HON] to His Majesty that Sigurd was grateful. -->

**Arvis:** Rest assured. Now, Sigurd,
I hear my brother Azel fights
beside you now. Is he safe?\
<!-- lit: Understood. By the way, Sigurd {yobisute}, I heard that my younger brother Azel has joined your {familiar} army — is he safe? -->
**Sigurd:** {pause 16}Lord Arvis…
Azel is…
<!-- lit: About that… Azel… -->
{wait_press}
**Arvis:** {scroll_all}
He fell in battle, then.
<!-- lit: You mean he died in battle. -->
**Sigurd:** {pause 16}Please forgive me.
My strength was not enough…
<!-- lit: [POL] I am sorry. Solely because my own strength was lacking… -->
{wait_press}
**Arvis:** {scroll_all}
Azel…
what a foolish brother…
<!-- lit: Azel… what a foolish younger brother… -->
{wait_press}

## Evans Taken: the Ending

### Not Here

#### `Ending1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}We have looked, Lord Sigurd,
in every corner of the castle.
We found no sign of Lady Edain.\
<!-- lit: [POL] Sigurd-sama, we searched every corner of the castle, but Edain-sama is nowhere to be found. -->
**Sigurd:** {pause 16}But…
Then where could Edain be?
<!-- lit: What…?! Where on earth could Edain be… -->
{wait_press}
**YoungOifey:** {scroll_all}
Perhaps before the castle fell,
they took her into Verdane?
I hope they did not hurt her, but…\
<!-- lit: [POL] Probably, before the castle fell, she was carried off to Verdane. …I hope she is safe [HON], though… -->
**Sigurd:** {pause 16}That, I could not forgive.
Until Edain returns to us,
I will pursue, however far.{wait_press}
<!-- lit: [gritted] …Unforgivable… As long as they {contempt} do not return Edain, I will pursue them, however far it takes! -->
### The King’s Envoy

#### `Ending2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd,
an envoy of the king has come
from royal Belhalla.{wait_press}{clear}
<!-- lit: [POL] Sigurd-sama, an envoy of the reigning king has arrived [HON] from Belhalla. -->

@swap left OldEmissary
Lord Sigurd, the battle
was splendidly fought.
‖

His Majesty is greatly pleased,
and names you now and evermore
a Holy Knight of Grannvale.\
<!-- lit: [POL] Sigurd-dono, your battle this time was splendid.
‖ The reigning king too was deeply pleased [HON], and has bestowed [HON] upon you {archaic} the title of Holy Knight of the Kingdom. -->
<!-- ed: alternatively, "and names you now eternally" or "and names you now by royal grace".-->
**Sigurd:** {pause 16}He honors me above my worth.
I pledge I will uphold
my fealty unto death.{wait_press}
<!-- lit: [POL] It is an honor beyond my deserts; I vow further fealty to His Majesty. -->
**OldEmissary:** {scroll_all}
One other thing to keep in mind:
an army needs a purse.‖

The castles in your care
must bear the cost of war.‖

And every castle that is razed
is one that pays no tax.‖

So, 
in the battles before you,
be bold, but have a care.{wait_press}
<!-- lit: [POL] And also, this is an important matter: you must not let castles be taken by the enemy. If castles remain standing to the end,
‖ you {neutral} all will receive war funds, but each time one is destroyed by the enemy, that sum will grow smaller.
‖ In the battles to come as well, please take care [HON]. -->
<!-- ed: Obviously this is not a literal translation; my goal was to sound reasonably like a bureaucrat warning a soldier to be prudent while correctly explaining a gameplay mechanic.-->

## Talks

### Talk Ethlyn-Sigurd

#### `EthlynSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ethlyn
@right Sigurd
**Ethlyn:** Brother!
Are you unharmed?
<!-- lit: [POL] Elder brother {-ue}, are you safe?! -->
**Sigurd:** {pause 16}{font_0}Ethlyn! It has been too long.
How glad I am you came.
<!-- lit: Ethlyn, is it? It has been a long time. It was good of you to come. -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}When I heard Verdane attacked,
I feared the very worst.
But I am glad to find you well!\
<!-- lit: When I heard Verdane had invaded, I was so, so worried… But I am glad. You look so well [HON]. -->
**Sigurd:** {pause 16}{font_0}Come now, how could you think
your older brother bested by
some rabble from Verdane?{wait_press}
<!-- lit: Ethlyn, did you think I would lose to the likes of Verdane, or something? -->
<!-- ed: He actually says "me" here, in the Japanese. "Older brother" as a Japanese to English calque is ubiquitous in bad translation, but here we have the one case where it makes sense in vernacular English: Sigurd is intentionally creating space between "me" and "your older brother."-->
**Ethlyn:** {scroll_all}
{font_0}But who is here with you?
I heard few men 
were left behind.‖

My older brother always had
a wretched reckless streak.
‖
<!-- ed: Here the calque is changed to "my older brother", turning it from a tic (older brother) into a running joke. Ethlyn and Sigurd are both speaking of the other as though to a third party. -->
With father gone away to war,
I thought you’d need my help.\
<!-- lit: [POL] But I had heard that in Chalphy only a few common soldiers remained!
‖ Elder brother {-ue}, since long ago you have had a reckless streak.
‖ In place of Father {-ue} who is away on the expedition, I thought I had to help you… -->
**Sigurd:** {pause 16}{font_0}How sensible you are!
‖‖

Ever since mother died when we
were young, you’ve fussed 
over father and me.‖

I hoped the royal Leinster air
might make you more demure,
but you remain the same!‖

How does the Prince endure?
<!-- lit: [amused] You {direct} have always been the dependable one.
‖ In place of Mother {-ue}, who passed away [HON] when we were young, you looked after Father {-ue} and me.
‖ Having married into the royal house of Leinster, I thought, you might have become a little more ladylike, but even now you haven't changed one bit.
‖ It must be hard on Quan too, hahaha… -->
‖

**Ethlyn:** My older brother ought to know
I was not born a nag.
‖
<!-- ed: Herein lies the resolution to the older-brother back-and-forth: literally, as Ethlyn’s older brother, he ought to know Ethlyn was not born a nag because he knew her since birth.-->
If you and Father were not both
such hopeless slovens,
I would not have to be!\
<!-- lit: [POL] Elder brother {-ue}…! That I became a nag is elder brother's {-ue} and Father's {-ue} fault.
‖ Because the two of you are so sloppy… -->
**Sigurd:** {pause 16}{font_0}I grant it may be so.
Ethlyn…
I owe you far too much.‖‖

I did not mean
to draw you into war.
How can I ever thank you now?‖
<!-- lit: [CAS] Haha, maybe so. Ethlyn… I am truly grateful to you {direct}.
‖ For this time too, I feel truly sorry. How should I thank you… -->

**Ethlyn:** Oh, dear Sigurd…
<!-- lit: Elder brother {-ue}… {moved} -->
{wait_press}
<!-- ed: Brother changed to ’dear Sigurd’ to reflect English address.-->

### Talk Quan-Sigurd

#### `QuanSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}Lord Sigurd!
I see that you are well.
<!-- lit: Sigurd, you're safe! -->
<!-- ed: Lord is added here for scansion.-->
**Sigurd:** {pause 16}{font_0}Prince Quan!
What errand brings you here?
<!-- lit: Prince Quan! Why are you {familiar} here…? -->
{wait_press}
**Quan:** {scroll_all}
{font_0}I heard you were out dicing here
alone against all of Verdane.
I came to lend a hand.\
<!-- lit: Hearing it was a battle with Verdane, I could no longer leave it alone. I want you to let me help as well. -->
<!-- ed: Quan being playful; dicing is of course a pun (dicing meat) as well as a statement of levity. However, there is a more faithful variant in 
I heard you were engaged in war
alone against all of Verdane.
I came to lend my aid.
-->
**Sigurd:** {pause 16}{font_0}I could not ask for better hands.
But what of Leinster? I was told
that Thracia eyes your land.{wait_press}
<!-- lit: But is the Kingdom of Leinster all right? I heard Thracia is after it? -->
<!-- ed: I added the grateful response, I know, but it seemed to fit.-->
**Quan:** {scroll_all}
{font_0}Alas, that’s why I have but Finn.
My Lanzenritter watch the hills
in Father’s company.\
<!-- lit: That is right. That is why I could only bring Finn. My Lanzenritter I entrusted [HON] to Father {-ue}. -->
<!-- ed: "watch the hills" in reference to the mountain border with Thracia; the replacement of "I entrusted my Lanzenritter" with "in father’s company" seems fitting given that, though they are Quan’s men, Quan’s father is the king.-->
**Sigurd:** {pause 16}{font_0}I see. Forgive me, Quan.
I did not mean to tangle you
in my own errantry.{wait_press}
<!-- lit: I see… I am sorry, Quan, to trouble even you {familiar}. -->
<!-- ed: The third line is a flourish; the original Japanese did not say what he was being tangled in.-->
**Quan:** {scroll_all}
I beg your pardon? Did you not
once promise me no less?
Our bond was like for like.\
<!-- lit: What are you talking about, Sigurd? This is our promise, isn't it? -->
<!-- ed: Again, a flourish is added with the last line; bond refers here both to their bond of friendship, and their mutual pact of loyalty, a surety.-->
**Sigurd:** {pause 16}Our bond…
<!-- lit: Huh…? -->
{wait_press}
<!-- ed: I am generally removing nonverbal lines where I can, and "Huh" in the original Japanese made it sound, bizarrely, like our hero forgot his version of the Peach Garden Oath!-->
**Quan:** {scroll_all}
When we were boys, we three:
you, Eldigan of Nordion,
and me…‖

At Belhalla’s academy,
beneath the royal wall,
we swore to stand as one.‖
<!-- ed: moved up the line about the oath because it sounded better and gave space in the next box.-->
Did we not share our dreams?
Though I may die, I will uphold
the oath we made that day.\
<!-- lit: Back when we were boys, the three of us — you {familiar}, Eldigan of the Kingdom of Nordion, and I —
‖ met at the military academy in the royal capital Belhalla.
‖ And we shared our dreams with one another, and vowed to help each other no matter the time, didn't we? -->
<!-- ed: This may be injecting too much irony, but it seems a natural enough way to say it. Also, it makes the speech flow terrifically.-->
**Sigurd:** {pause 16}I have not forgotten, Quan.
Nor will I ever.{wait_press}
<!-- lit: That's right… I haven't forgotten either… -->
**Quan:** {scroll_all}
I had no doubt. But now,
as for these uninvited guests,
well…‖
<!-- ed: so, two things: one, "barbarians" is a word I loathe, and I will often replace it with bandits, brigands, etc. This is just because "barbarians" is very hard to fit in meter. "These uninvited guests" also sets up an echo with the comment Munnir makes the other way.-->

If we just strike as one,
they will be swiftly driven out.‖

But still, you must stay sharp.
I will not let my brother fall
in such a fight as this.{wait_press}
<!-- lit: The barbarians of Verdane, if we work together, can be driven out right away.
‖ Sigurd, don't forget: losing you {familiar} in a battle like this is something I will never allow! -->
<!-- ed: Literally the first line is "Sigurd, don’t forget," but that sounds odd in English.-->
### Talk Azel-Sigurd

#### `AzelSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Azel
@right Sigurd
**Azel:** {font_0}Hail, Sigurd of Chalphy!
How glad I am that you are safe.
<!-- lit: [POL] Young Lord Sigurd, that you are safe is better than anything. -->
<!-- ed: This introduction is meant to echo Lord Arvis’, but more earnest and less baroque.-->
**Sigurd:** {pause 16}Are you Lord Azel of Velthomer?
Were you sent here to me?{wait_press}
<!-- lit: You {familiar} are Young Lord Azel of House Velthomer? Why have you come here? -->
<!-- ed: Literally, "why have you come here, but I chose to have Sigurd assume Azel was sent by Arvis, or another.-->
**Azel:** {scroll_all}
No, lord, I seek to serve you now
in war against Verdane.
I rushed here with Lord Lex.‖

Permit us please to add
our meager force to yours.
<!-- lit: [POL] Wanting to be of even a little service in the battle against Verdane, I rushed here together with Lex.
‖ Please permit us to fight alongside you as well. -->
**Sigurd:** {pause 16}I would do that gladly,
but does your brother know?
You ought not disobey His Grace.{wait_press}
<!-- lit: Of course, I could not ask for anything better, but is your {familiar} elder brother {-ue}… Lord Arvis aware [HON] of this? -->
<!-- ed:I made it "I would do that gladly" as a reference to Pwyll’s catchphrase in the Mabinogion and used "his grace" instead of Lord Arvis to emphasize that Arvis is an imposing Duke in his own right, not just another Duke’s son. -->
**Azel:** {scroll_all}
No… my brother serves the king.
His Majesty trusts him
to lead the Royal Guard.‖

He firmly bade me not to stir
from royal Belhalla.
<!-- lit: [POL] No… My elder brother, as a close aide to the reigning king, is entrusted with command of the Royal Guard.
‖ I too was strictly told that I must not leave [ARC] the royal capital Belhalla. {quoting Arvis} -->
**Sigurd:** {pause 16}I thought that might be so.
Will he not want to punish you?
<!-- lit: I thought as much. But in that case, won't you receive a scolding [HON] from him afterward? -->
{wait_press}
**Azel:** {scroll_all}
I do not want to admit it,
but my brother scares me.
Before him I can hardly breathe.‖

To him, a useless little brother
is just so much dead weight.
<!-- lit: [POL] It is hard to say, but… I am frightened of my elder brother. When I am at that person's {distancing} side, I feel as though I might suffocate…
‖ Besides… a good-for-nothing younger brother is only a hindrance to that person {distancing} as well… -->
**Sigurd:** {pause 16}I see. I shall not press you more.
I think your worth is clear,
and welcome you to stay.{wait_press}
<!-- lit: I see… It sounds like there are various reasons behind it. {gentle} Still, I feel reassured that you {familiar} came. As long as you {familiar} are willing, I want you to stay as long as you like. -->

**Azel:** {scroll_all}
Yes!
<!-- lit: Yes! -->
<!-- ed: I am tempted to make him say "You will not regret it!"-->
‖

{right}{unload_portrait}{close_box}
**Azel:** {pause 64}He’s everything they say he is,
and so unlike my brother…
<!-- lit: {to himself} He really is a person just like the rumors. Totally different from my elder brother… -->
{wait_press}

### Talk Lex-Sigurd

#### `LexSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lex
@right Sigurd
**Lex:** {font_0}Lord Sigurd!
It has been a while.
<!-- lit: [POL] Young Lord Sigurd, it's been a while. -->
**Sigurd:** {pause 16}Lex!
This is a pleasant surprise!
What brought you here?{wait_press}
<!-- lit: Lex! You {familiar} came to back us up too? -->
<!-- ed: I cherish a terrific flourish which I used to have on this line, which I removed because it was, lamentably, not in Sigurd’s character:
"I hope your father did not send
you here to take my head!"-->
**Lex:** {scroll_all}
I had no choice! He forced me to!
I speak, of course, about Azel.
He dragged me here, the pest.\
<!-- lit: [POL] I was dragged along by force by Azel, you see. Honestly, what a nuisance. {dry} -->
<!-- ed:The content of this is effectively faithful, but phrased for humor and to set up Sigurd’s next line.-->
**Sigurd:** {pause 16}You always were the wit!
But does your father know?
Lord Lombard might prefer…{wait_press}
<!-- lit: Haha, you're as sharp-tongued a guy as ever. Still, does your Father {-ue}, Lord Lombard, know [HON] about this? -->
**Lex:** {scroll_all}
Hardly. My old man can’t abide
your father and his works!‖
<!-- ed: literally, "my old man treats your father as a bitter enemy," but this seems like a natural substitution.-->
Giving help to Chalphy? Absurd.
He’d never allow it.
I came out here to hone my axe.‖
<!-- lit: [POL] No way — the old man, who treats your {neutral} Father {-ue} as his bitter enemy,
‖ would never allow anything like helping Chalphy, would he? I came on my own. -->
<!-- ed: A more evocative version of "I came on my own."-->
But just to make things clear:
I’m not here for your sake.
I am here for Azel.\
<!-- lit: [POL] I'll say this so there's no misunderstanding: it's not for your {blunt} sake. [PLN] I came because my best friend Azel asked me to. -->
**Sigurd:** {pause 16}Very well. You wound me, Lex,
but I am glad to have your axe.
You have my heartfelt thanks.{wait_press}
<!-- lit: [wry] That's pretty harsh. …Still, I'm grateful. Thank you, truly. -->
**Lex:** {scroll_all}
Well, sure. I’ll do what I can do.
Can’t let Verdane run wild.{wait_press}
<!-- lit: [POL] …Well, I'll do what I can. Can't let the likes of Verdane's barbarians do whatever they please, after all. -->

## Events

### Sigurd Returns to Chalphy

#### `SigurdHomeCastle`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}My lord, when you have slept,
you might go into town
and let them see your face.‖

To know that you are safe
would ease a lot of minds.
<!-- lit: [POL] Sigurd-sama, once you have rested [HON], please meet [HON] with the townspeople as well.
‖ If they see Sigurd-sama's healthy figure [HON], I think the townspeople will feel at ease too. -->
{wait_press}

## Villages and Civilians

### Village 1: The Gold

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}Oh, how your visit honors us!
Your warning saved our lives.
‖

We don’t have great riches here,
but let us show our thanks.
‖

Please save the other villages,
and they will do the same.
<!-- lit: [POL] Oh, how good of you to come [HON]. With this, this village too is saved.
‖ This money was gathered from the villagers; it is only a little, but please put it to use in the battle.
‖ If you are able to save the other villages too, I think they will surely cooperate with you {neutral} all. -->
{wait_press}

### Village 2: The Weapon Triangle

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}I bled for Chalphy in my time,
and I have some advice.
‖
<!-- ed: Totally new first line to explain why some old geezer is lecturing a knight.-->
The bandits’ axes frighten us,
but will not stop a sword.
‖

And knightly lances overcome
the sharp man with his sword,
but splinter on an axe.‖

You want the upper hand,
so think before you fight!
‖

And if in battle you are hurt, 
go rest up in a church.
They’ll stitch you up real well.‖

But not, of course, for free.
You pay the priest for every cut:
each bandage costs five gold!‖
<!-- lit: [ARC] Listen well: swords are strong against axes, axes are strong against lances, and lances are strong against swords.
‖ Think carefully about this combination as you fight.
‖ And if you are wounded, you should go to a church. Just resting a little will heal you completely in an instant!
‖ However, it won't be for free {pun on "however"}. You'll need 5 gold per 1 HP. -->
<!-- ed: I am extremely proud of this.-->
{wait_press}

### Village 3: The House of Yngvi

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->
@right CivilianOldMan
{font_0}House Yngvi has a tragic tale,
if rumors interest you.‖

Our dukes are blood of old Ullr,
who bore Yewfelle,
the master-bow.‖
<!-- ed: Added line naming Yewfelle, the bow of Ullr.-->
Lord Rhing has three children.
You know Lady Edain, of course.
But she was born a twin.‖

The older twin, when still a child,
was taken in a pirate raid
and never found, they say.‖

Her brother, Lord Andre,
rides with his father in the east,
but few speak well of him.‖

They share a war, it’s said,
but not a word…
<!-- lit: [ARC] This Yngvi is a lineage skilled with the bow; the members [HON] of the ducal house are descendants of Ullr, the bow god.
‖ Duke Rhing had twin sisters and a boy below them,
‖ but they say the elder twin sister {=Brigid} was abducted by pirates when she was young and is still missing even now [SAY].
‖ Edain-sama's younger brother [HON], Andre-sama, is away on the expedition with his father [HON], Duke Rhing, yet I don't hear very good rumors about him…
‖ It seems the relationship between father and son has grown cold as well [SAY]… -->
{wait_press}

### Village 4: The House of Chalphy

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}The Chalphy dukes we serve
are famous throughout history
as masters of the sword.‖

They’re heroes for a reason:
the blood of Baldr, god of light,
runs hot inside their veins.‖

If only Lord Byron were here,
with holy Tyrfing in his hand! 
The brutes would break at once.{wait_press}
<!-- lit: [CAS] The ducal house of Chalphy that rules this land has been famous for generations as masters of the sword, you know. {warm feminine}
‖ After all, they are of the light god Baldr's blood [HON].
‖ The likes of Verdane's barbarians — if only we had Byron-sama's holy sword Tyrfing, they could be beaten in an instant, couldn't they? -->

### Village (Speed Ring)

#### `VillageSpeedRing`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldWoman
{font_0}You came at last to rescue us!
We thought ourselves undone.
Come, let us show our gratitude.‖

Just put this ring upon your arm,
and feel the power of the wind:
the blessed ring of speed!‖

It is a relic from the past.
We pray it helps you to avoid
those evil bandits’ blows.{wait_press}
<!-- lit: [ARC] Oh, have you finally come to save us? I thought we were done for. In thanks, I shall give this ring to you {archaic}.
‖ This is called a Speed Ring — it is a mysterious armband that raises your speed just by wearing it.
‖ Here, try putting it on; with this, enemy attacks should have a harder time hitting you too. -->
<!-- ed: I always found it weird how this random village has what is objectively a potent magical artifact. Thus "it is a relic from the past."-->

## Battle Quotes

### Battle Daire: At Yngvi

#### `DaireBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Daire
Now come at me,
you Grann cowards!
I’ll rip you all apart!{wait_press}
<!-- lit: [RUD] So you finally showed up, you Grannvale cowards! Yours truly will finish you all off together! -->

### Battle Gerrard: At Evans

#### `GerrardBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Gerrard
{font_0}You damn Grann dog!
Drop dead!{wait_press}
<!-- lit: [RUD] Grannvale dogs, drop dead! -->

### Battle Midir-Gerrard: Midir Finds Gerrard

#### `MidirGerrardBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Gerrard
@right Midir
**Gerrard:** {font_0}A bow? Don’t try
such coward’s play!
<!-- lit: W-wait! Using ranged weapons is cowardly! -->
**Midir:** {pause 16}{font_0}Shut up!
Where is Lady Edain?
Give her back now!{wait_press}
<!-- lit: [RUD] Shut up! Where did you take Edain-sama?! Give her back right now!! -->
## Deaths

### Retreat Quan

#### `DeathQuote/Gen1Player/QuanLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}Hold on, my Quan! Do not give up!
I grieve to leave my brother now,
but Leinster calls us home.\
<!-- lit: Quan! Hold on!! [POL] I feel bad for elder brother {-ue}, but let us return to our country for now. -->
**Quan:** {pause 16}My Ethlyn, forgive me…
<!-- lit: I'm sorry… Ethlyn… -->
{wait_press}

### Retreat Ethlyn

#### `DeathQuote/Gen1Player/EthlynLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Ethlyn
**Quan:** {font_0}Ethlyn, are you wounded?
I would not desert Sigurd here
for any other reason, yet…‖

We must return to Leinster now.
<!-- lit: Ethlyn! Are you all right?! I feel bad for Sigurd, but let's return to our country for now. -->
**Ethlyn:** {pause 16}Yes, my lord…
oh Quan…
So sorry…{wait_press}
<!-- lit: Y-yes… I am sorry… -->
### Death Daire

#### `DeathQuote/Gen1EnemyNPC/Daire`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Daire
{font_0}It wasn’t meant 
to be like this…{pause 200}\
<!-- lit: [CAS] It wasn't supposed to be like this… -->

### Death Gerrard

#### `DeathQuote/Gen1EnemyNPC/Gerrard`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Gerrard
Too bad for you…
The girl ain’t here.
By now, the prince is…{pause 200}\
<!-- lit: [CAS] Too bad for you… That woman {crude; =Edain} isn't here. By now, by Prince Munnir… -->
