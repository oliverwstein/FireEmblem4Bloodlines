# Chapter 3

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}After losing Augusta,
{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [120, 12]}{font_0}King Chagall moved north‖

with his court
to Madino Castle.‖

As he had promised Eldigan,
Sigurd did not give chase.‖
<!-- lit: Chagall, the king who had lost Augusta, moved the court to Madino Castle in the north.
‖ In keeping with the promise with Eldigan, Sigurd did not pursue this. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}While his troops rested
within the citadel,‖

Sigurd pressed on to keep
his word and return the city.‖
<!-- lit: While resting the troops at Augusta Castle, in order to fulfill the promise with Eldigan,
‖ Sigurd persistently continued negotiations for the return of Augusta. -->

No matter the terms,
Belhalla gave one answer:‖

remain in Augusta
and govern its people.‖
<!-- lit: But the answer from Belhalla was always the one that said to remain just so in Augusta,
‖ and govern the inhabitants. -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

Royal officials were sent
to oversee the land,‖

yet within half a year they
grew arrogant and corrupt.‖
<!-- lit: While half a year passed, the government officials dispatched from Grannvale
‖ came to swagger about Augustria's land with an air of owning it. -->

The Augustrians chafed
under Grannvale’s yoke.‖

Soon, as Sigurd had feared,
war broke out anew.‖
<!-- lit: The discontent of Augustria's people swelled little by little.
‖ Before long, the new war that Sigurd had feared began. -->

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}With a fresh army mustered
{pause 12}{wmm [204, 108], WMM_Slot0, WMM_MadinoToAgusti}at Madino Castle,‖

{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [122, 4]}{font_0}Chagall marches on {wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [150, 96]}{pause 4}{font_0}Sigurd
to reclaim his royal capital.‖
<!-- lit: Chagall, who had readied his troops at Madino, in order to take back the royal capital Augusta,
‖ had come challenging Sigurd to battle. -->

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_move_portrait WM_PortraitSlot2, [150, 96]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [152, 94]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [154, 92]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [156, 91]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [158, 90]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [161, 89]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [164, 88]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [167, 87]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [169, 86]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [172, 85]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [174, 84]}{pause 4}{font_0}North of Madino, the infamous
pirates of Orgahil{wm_load_portrait WM_PortraitSlot3, PortraitDobar}{wm_fade_in_portrait WM_PortraitSlot3, [108, 8]}‖

leap for easy plunder
in the roil of war.{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{scroll}
<!-- lit: In the north of Madino, the infamous pirates of Orgahil,
‖ taking advantage of the war, have begun to move. -->

{font_0}Belhalla’s orders are stark:
hold Augusta to the death.‖

So Sigurd rides out
with a heavy heart,‖
<!-- lit: The orders from Belhalla told him to hold Augusta Castle to the death.
‖ The heart of Sigurd, going forth to battle, was heavy. -->

knowing war may make him
betray a friend.‖

{wm_load_portrait WM_PortraitSlot1, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot1, [64, 48]}{font_0}For Eldigan and his army stand
ready in Sylvale Castle.‖

Here, on the northern edge
of fair Augustria,‖

Sigurd faces a battle
to turn the tide of history.{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}
<!-- lit: At Sylvale Castle, southwest of Madino, Eldigan's army stands ready.
‖ This battle may become one that betrays a friend.
‖ At this time Sigurd, at the northern edge of Augustria,
‖ was about to face a battle that would change even history. -->

## The Opening: Madino, Sylvale, Orgahil, Augusta

### Madino: Chagall and Jacobi

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
Are the troops in place?
They suspect nothing?
Good. Then march as planned.‖

This is our last chance
to take Augusta back!
<!-- lit: Is the deployment of the army finished? We haven't been noticed by them {contempt}, I trust? Good, then advance as arranged.
‖ Augusta, we will take back. It is the last chance! -->
‖

Those curs, squatting at ease
in my own kingdom…
‖

Just you wait.
I’ll make them howl!
‖

Jacobi!
Is the swordsman Jacobi here?!
<!-- lit: Them {contempt}, in my [ARC] country, squatting there so carefree…
‖ … Just you wait now. I'll make them wear a howling face {idiom: humiliated}!
‖ Jacobi! Is the swordsman Jacobi here?! -->
‖

{left}
@left Jacobi
You want me…?
<!-- lit: You have business with me…? -->
**ChagallCh03:** {pause 16}The hour has come to see
your blade. Hold this castle.
<!-- lit: That skill, the time has come to have you show it to me. Defend this castle. -->
{wait_press}
**Jacobi:** {scroll_all}
Done. Dull work, but gold is gold.
They shall learn in full the dread
of this Boltblade.\
<!-- lit: Understood… It's a dull [ARC] job, but it's for the money. The terror of this Boltblade… I will show you plenty of it. -->
**ChagallCh03:** {pause 16}Well said! I count on you,
Jacobi.
‖‖

{left}{close_box}{unload_portrait}
**ChagallCh03:** {pause 16}That leaves Eldigan at Sylvale.
What will the wretch do…{wait_press}
<!-- lit: That is reassuring; I'm counting on you, Jacobi.
‖ And as for the rest, Eldigan in Sylvale, is it? … That fellow, how will he move… -->

### Sylvale: Eldigan Hears

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Soldier2
@right EldiganCh01
**Soldier2:** {font_0}Lord Eldigan, grave news!
Madino has raised its host!
<!-- lit: [POL] Eldigan-sama, it's terrible! Madino Castle has raised troops! -->
**EldiganCh01:** {pause 16}What—His Majesty?!
Curse it… what rash folly!
When our return was so near…‖‖

Ngh… I cannot raise my sword
against Sigurd.
What on earth am I to do…{wait_press}
<!-- lit: What, His Majesty Chagall?! Damn… what a rash thing to do! And the day we can return to the royal capital is also near, yet…
‖ [gritted] … I, with Sigurd, cannot [ARC] go so far as to fight. Just what should I do… -->

### Orgahil: Dobar and Brigid

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Brigid
**Dobar:** {font_0}Boss, there’s war
starting down south.
Now this gets interesting.‖

While they’re busy, let’s help
ourselves to the villages.
‖

Augustria’s army had us bound
hand and foot till now,
but now it’s easy pickings!\
<!-- lit: [POL] Chief {pirates}, it seems a war is starting off to the south. [CAS] This, now, has become interesting.
‖ [POL] In this opening, let us take the villages.
‖ Until now, Augustria's armed forces were there and we couldn't put out hand or foot, but now it's easy stuff {slangy}. -->
**Brigid:** {pause 16}Hold your tongue, Dobar!
Play the petty cutpurse,
and you’ll answer to me!‖‖

I’ve a code, and cheap work
like that has no part in it.
‖

Orgahil’s pirates won their name
as honest thieves.
Don’t shame that name!{wait_press}
<!-- lit: Be quiet, Dobar! If you go and act the sneak thief, I won't stand for it! {feminine}
‖ I {feminine} have a creed of not doing petty work like that.
‖ The name of the pirates of Orgahil, renowned as chivalrous thieves, will weep! -->

### Orgahil: Dobar and Pisear

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Pisear
**Dobar:** {font_0}Damn it! All that plunder,
and we watch with empty hands?!
{pause 8}The boss is too soft!\
<!-- lit: [CAS] Damn it, the precious treasure, we're to watch it biting a finger {idiom: helplessly}?! The Chief {pirates} is soft! -->
**Pisear:** {pause 16}Easy, Dobar.
I’ve got a plan.
‖‖

That woman’s not the old boss’s
real daughter, you know.
‖

He picked her up as a brat
and raised her on this island.
<!-- lit: [CAS] Now, calm down, Dobar. I've got a thought.
‖ That woman, you see, isn't the dead Chief {pirates}'s real daughter.
‖ She was picked up when she was a brat, and raised on this island by the Chief {pirates}. -->
‖

She knows nothing of it,
and thinks she holds his seat.
No need to mind her.‖

We’ll help ourselves to the loot.
<!-- lit: [CAS] That one {contempt} doesn't know even that, and has the intention of having succeeded him, but, well, no need to mind it.
‖ Just we ourselves, let's take the treasure. -->
{wait_press}

### Augusta: Sigurd Leaves Deirdre

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, terrible news!
King Chagall’s army
has the castle besieged!\
<!-- lit: [POL] Sigurd-sama! It's terrible!! King Chagall's army is surrounding this castle. -->
**Sigurd:** {pause 16}What—madness…
When our own return is so near,
why must we fight?‖‖

What is Eldigan doing…
<!-- lit: What! Absurd… Soon we, too, will return to our country, and yet why is there a need to fight?
‖ Eldigan, just what… -->
‖

**YoungOifey:** And in this tumult, even
Orgahil’s pirates are moving!
<!-- lit: [POL] On top of that, taking advantage of the confusion, even the pirates of Orgahil have started to move. -->
**Sigurd:** {pause 16}I see… There is no help
for it. Let us ride out.
<!-- lit: I see… It can't be helped. Let us go forth to battle. -->
{wait_press}{left}{scroll_all}

@swap left Deirdre
Dearest… is it war again?
<!-- lit: [POL] Dear {loving}… is it a battle again? -->
**Sigurd:** {pause 16}It is, Deirdre.
Forgive me, but this time
I cannot take you with me.‖‖

Seliph is newly born.
We cannot leave him behind.
<!-- lit: Yes, Deirdre. I'm sorry, but just this time, I can't take you {familiar} with me.
‖ Because I can't leave behind Seliph, who has only just been born, you see. -->
‖

**Deirdre:** Yes…
<!-- lit: Yes… -->
**Sigurd:** {pause 16}Do not look so worried.
I will soon return. I promise.
‖‖

Shannan, I trust them to you.
Keep Deirdre and Seliph safe.
<!-- lit: Don't make such an anxious face. I will return soon, I promise.
‖ That's right, Shannan, I ask you {direct}. Protect Deirdre and Seliph. -->
‖

@swap left YoungShannan
Yeah! Leave it to me!
I’ll keep Deirdre safe,
so don’t worry, Sigurd—go!\
<!-- lit: Yeah! It's all right! Because I will protect Deirdre, Sigurd can go with an easy mind. -->
**Sigurd:** {pause 16}Ha ha. Never short of spirit,
are you, Shannan?
<!-- lit: Haha, Shannan is always in good spirits, isn't he. -->
‖‖

@swap left Deirdre
**Sigurd:** Deirdre, that should ease
your mind a little.‖

Have no fear.
This is not our last goodbye.
<!-- lit: Deirdre, with this, even you {direct} will have your mind diverted a little, I expect.
‖ Don't worry. It isn't an eternal parting, I expect. -->
‖

**Deirdre:** Lord Sigurd…
<!-- lit: Sigurd-sama…… -->
{wait_press}

## Dew at the Bragi Tower

### Dew Looks Around

#### `DewBragiTower1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Dew
{font_0}Whoa! The Tower of Bragi!
Heh, my thief’s soul is itching.
Wonder what’s hiding in here…{wait_press}
<!-- lit: [CAS] Oh! So this is the Bragi Tower. [cheeky] My thief's soul has started to itch. I wonder if there isn't something good… -->

### The Voice

#### `DewBragiTower2`
<!-- box: DIALOGUE (232px, 3 rows) -->

{left}{open_box}{font_0}Hmm, nothing here…
What about over there…
‖

…No good. Nothing at all…
<!-- lit: [CAS] Hmm, there's nothing at all. How about over there…
‖ …No good, there's nothing… -->
{right}{pause 16}{open_box}…Who are you…
<!-- lit: … You {direct}, who are you… -->
{wait_press}{left}{scroll_all}

Huh…?
<!-- lit: Eh…?! -->
{right}{pause 16}…What business brings you
to Bragi’s Tower…
<!-- lit: …What business at the Bragi Tower… -->
{wait_press}{left}{scroll_all}

I’ll pretend I didn’t hear…
<!-- lit: [CAS] I'll pretend I can't hear… -->
{right}{pause 16}…None who trespass on holy
ground go unpunished. Begone!
<!-- lit: …One who violates holy ground will not be forgiven. Depart…! -->
{wait_press}{left}{scroll_all}

Eek! Pardon me—
please forgive me!
<!-- lit: [POL] Eeek!! Please [HON] forgive me! -->
{wait_press}

### The Sword

#### `DewBragiTower3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Dew
{font_0}Whew, that gave me a scare!
…Huh? A sword, lying right
here on the ground?‖

Hmm… nobody’s looking…
…I’ll just help myself!
<!-- lit: [CAS] [sigh] Phew, I was startled… …Huh? A sword is lying in a place like this.
‖ Hmm, glancing around… …I'll take it. -->
{wait_press}

## Madino Taken: Claude, Deirdre and Manfroy

### Seize Madino: Chagall Is Not in the Castle

#### `MadinoSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd,
there’s no sign of King Chagall.
<!-- lit: [POL] Sigurd-sama, King Chagall's figure is nowhere to be found. -->
**Sigurd:** {pause 12}I see…{pause 8} Most likely
he has fled to Sylvale,
where Eldigan waits.‖‖

His Cross Knights are
Augustria’s last strength.
‖

If only he would sheathe
his sword and leave it there…
<!-- lit: I see… Most likely, he fled to Sylvale, I expect. In that castle, Eldigan is.
‖ His Cross Knights are Augustria's last fighting strength.
‖ If, just as it is, he would kindly sheathe his sword, that would be good, but… -->
{wait_press}

### Seize Madino: Claude Arrives

#### `MadinoSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd,
Father Claude of Edda has come.
<!-- lit: [POL] Sigurd-sama, Father Claude of Edda has come [HON]. -->
**Sigurd:** {pause 16}What—Father Claude?
Show him in at once.
<!-- lit: What?! Claude-sama…! Show him in [HON] at once. -->
{wait_press}{left}{scroll_all}

@swap left Claude
Lord Sigurd, it has been long.
I bring grave tidings—
a dark turn at home.\
<!-- lit: [POL] Young Lord Sigurd, it has been a long time, hasn't it. I have come because I have something to tell you {neutral}. In truth, a terrible thing has occurred in the country. -->
**Sigurd:** {pause 16}Father Claude,
what has happened?
<!-- lit: [POL] Well now, Claude-sama, just what is it that has happened, you say? -->
{wait_press}{play_sfx2b $E0}{pause 30}{play_song $69}\
**Claude:** {scroll_all}
Prince Kurth was slain
on his way home from the war,
by a hand unknown.\
<!-- lit: Prince Kurth, on the road home from the expedition, was murdered by someone. -->
**Sigurd:** {pause 16}What?! It cannot be…
Who would murder Lord Kurth?!
<!-- lit: Eh?! Surely not… Just who killed Kurth-sama! -->
{wait_press}
**Claude:** {scroll_all}
Lord Byron stood ever
at the prince’s side…
‖

Yet since the day the prince
fell, he has not been seen.
It is hard to speak this…‖

Suspicion of the murder rests
on Lord Byron—that is,
on your lord father…\
<!-- lit: Lord Byron was always [HON] at Kurth-sama's side…
‖ [POL] But from the day the prince was murdered, his figure cannot be seen. It is hard to say, but…
‖ the suspicion of the prince's murder falls on Lord Byron… that is, on your {neutral} father… -->
**Sigurd:** {pause 16}Wh-what?! That is madness!
<!-- lit: [POL] Wh-what are you saying?! Such a ridiculous thing! -->
{wait_press}
**Claude:** {scroll_all}
Ill rumors run rife
through Belhalla.
‖

Some whisper that you and
Lord Byron conspired together
to slay the prince…‖

His Majesty’s anguish
has struck him down.
<!-- lit: [POL] In the country, ill [ARC] rumors of various kinds are going about.
‖ Among them, even that you {neutral} and Lord Byron, in collusion, killed the prince…
‖ His Majesty, too, from so much heartache, has collapsed [HON]. -->
**Sigurd:** {pause 16}The prince trusted my father
above all men! What could he
gain by the prince’s death?‖‖

Should suspicion not fall
on the prince’s foes,
Dukes Reptor and Lombard?‖
<!-- lit: [POL] My father was most trusted by the prince. That father, having done away with the prince, what on earth would be the gain?
‖ Those to be suspected, are they not the two dukes, Reptor and Lombard, who are said to be the anti-prince faction? -->

**Claude:** I think so too.
But we have no proof.
‖

And Reptor’s faction now
holds the royal court.
<!-- lit: [POL] I think so too. But there is no proof.
‖ By now the court has been occupied by Reptor's faction. -->
**Sigurd:** {pause 16}What of Lord Arvis, the king’s
closest counselor?
<!-- lit: [POL] As for the thinking [HON] of Lord Arvis, His Majesty's close aide, how is it? -->
{wait_press}
**Claude:** {scroll_all}
His mind I cannot fathom.
I think he bears you no malice,
but whether he is an ally…\
<!-- lit: [POL] That person [HON] {=Arvis}'s thinking, I do not understand well. I think he bears you {neutral} no hostility, but whether he is an ally… -->
**Sigurd:** {pause 16}I see… I fear for my father.
‖‖

I would ride home this hour,
but His Majesty bade me hold
this land, and so I cannot.‖

Father Claude,
what am I to do?
<!-- lit: [POL] I see… I, too, am worried about my father.
‖ Even right now I would like to return to the country, but because I have been told by His Majesty to guard this land, that, too, cannot be done.
‖ Claude-sama, what should I do? -->
‖

**Claude:** I go now to the Tower
of Bragi, on the northwest isle.
‖

If I, of Bragi’s blood,
pray in that holy tower,
all truth will be laid bare.‖

Then I shall lay all before
His Majesty. Lord Sigurd,
pray set your mind at ease.{right}{pause 12}\
<!-- lit: [POL] From now I intend to go to the Bragi Tower on the isle to the northwest.
‖ In that holy tower, if I, a scion of Bragi, pray, all the truth will become clear.
‖ I intend to tell His Majesty everything. Young Lord Sigurd, please [HON] be at ease. -->
@swap right Tailtiu
Father Claude, come on!
Enough talk, let’s go!
I’m bored stiff!{wait_press}{left}{scroll_all}
<!-- lit: Claude-saama, stop jabbering and let's hurry up and go. I've gotten bored. -->

@swap left Sigurd
What—you are Tailtiu
of House Frisia. Why do you
travel with Father Claude?\
<!-- lit: Huh? You {familiar} are Tailtiu of the house of Frisia. Why are you with Father Claude? -->
**Tailtiu:** {pause 16}Well, he can’t go alone, can he?
I’m here to protect him!
<!-- lit: [CAS] Because, with just Father-sama alone, you'd worry, wouldn't you? I will protect him. {feminine} -->
{wait_press}
**Sigurd:** {scroll_all}
But you are Duke Reptor’s
daughter…
<!-- lit: But you {familiar} are Duke Reptor's daughter, and yet… -->
**Tailtiu:** {pause 16}All that talk’s too hard for me.
I just love Father Claude!
<!-- lit: [CAS] I don't understand difficult things. But I like Father-sama very much! -->
‖‖

@swap right Claude
Dear me… this child is a trial.
In any case, once I know
the truth, I shall join your host.‖

Let us return home together.
<!-- lit: [POL] Honestly… this child is troubling to me. …In any case, as soon as the truth is known, I will join your {neutral} army.
‖ Let us return to the country together. -->
‖

**Sigurd:** Understood, Father Claude.
I place my trust in you.
<!-- lit: [POL] Understood, Claude-sama. Please, I ask this of you favorably {set phrase}. -->
{wait_press}

### Seize Madino: Deirdre and Shannan

#### `MadinoSeized3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right YoungShannan
**Deirdre:** {font_0}Shannan, word has come that
Lord Sigurd took Madino Castle.
I am going to see him awhile.\
<!-- lit: Shannan, Sigurd-sama has [HON] taken down Madino Castle, it seems [SAY]. {feminine} I will go and meet [HON] him once. -->
**YoungShannan:** {pause 16}No, Deirdre!
It’s still dangerous out there.
And what about Seliph?{wait_press}
<!-- lit: You can't, Deirdre. Outside is still dangerous. And besides, what will you do about Seliph? -->
**Deirdre:** {scroll_all}
That is why I ask you
to watch over him for me.
<!-- lit: That is why, Seliph's matter, I want to ask of you {neutral}. {feminine} -->
**YoungShannan:** {pause 16}No way!
Minding babies
is no job for a man!{wait_press}
<!-- lit: [CAS] I don't want that, me. Looking after a baby, and such, isn't what a man does, so there {childish}. -->
**Deirdre:** {scroll_all}
Please. I will be back soon.
Shannan, please…
<!-- lit: Please, since I'll be back right away. Please, Shannan, since I'm begging you… -->
**YoungShannan:** {pause 16}Tch, all right.
Go on, then.
But come right back, hear?{wait_press}
<!-- lit: [CAS] [annoyed] All right, understood. It's fine, go and come back. But you're to return right away, I tell you. -->
**Deirdre:** {scroll_all}
Thank you, Shannan.
Forgive me, Seliph.
I will be home soon.{wait_press}
<!-- lit: Thank you, Shannan. Seliph, I'm sorry. I'll be back right away, you see. -->

### Seize Madino: Manfroy

#### `MadinoSeized4`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Deirdre
@right PortraitDialogueManfroy
{font_0}…At last I have found you…
…daughter of Sigyn…
<!-- lit: …At last I have found you… Daughter of Sigyn… -->
{wait_press}
**Deirdre:** {scroll_all}
Who… who are you?
How do you know
my mother’s name…\
<!-- lit: Eh? Who are you {neutral}? …Why Mother {-sama}'s name… -->
**Manfroy:** {pause 16}Heh heh.
This hour you are born anew…
‖‖

By my dark art you shall lose
all memory, and become
the wife of a certain man…‖

Such is your doom.
Yield to it…
<!-- lit: [ARC] [sinister] …You {direct} will be reborn from now…
‖ By my dark magic, you will lose all your memories and become the wife of a certain man…
‖ That is your {direct} fate; give it up… -->
‖

**Deirdre:** What are you doing?! Stop!
Ah… Lord… Sigurd…
<!-- lit: Wh-what are you doing?! {feminine} …Stop!! …Ah… Sigu… rd… sama… -->
{wait_press}

## Sylvale Marches Out

### Chagall and Eldigan

#### `SylvaleSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right EldiganCh01
**ChagallCh03:** {font_0}What were you doing, Eldigan?!
{pause 8}While you dawdled here,
even Madino fell!‖

So that’s it—you’re in league
with the foe to ruin our realm!
<!-- lit: What were you doing, Eldigan?! While you {contempt} were dawdling, even Madino was taken, wasn't it!
‖ So then, you {contempt}, in communication with the enemy, intend to ruin the country? -->
**EldiganCh01:** {pause 16}Your Majesty…{pause 8} you go so far?!
<!-- lit: Your Majesty… you go so far as to say that [HON]?! -->
{wait_press}
**ChagallCh03:** {scroll_all}
What, you dare take offense?
‖

You forget all my father
gave you, you stall and shirk—
and you would be a knight?!\
<!-- lit: What, are you saying you are dissatisfied?
‖ A fellow who, forgetting even the favor received from Father {-ue}, buys time evasively like that, can I give such a one treatment as a knight and the like?! -->
**EldiganCh01:** {pause 16}Words avail nothing now, I see.
Very well.
Your Majesty, we ride out.‖‖

I too am a proud Holy Knight
of Augustria. If we must perish,
let us perish fighting.‖

Your Majesty,
I trust the rest to you.
<!-- lit: [POL] It seems it is useless now, whatever I say. I understand. Your Majesty Chagall, we will sortie.
‖ I, too, am a Holy Knight of Augustria, with pride. If we are to perish anyway, I want to perish fighting.
‖ Your Majesty, as for what comes after, I ask your favor {set phrase}. -->
{wait_press}

### Eldigan to the Cross Knights

#### `SylvaleSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right EldiganCh01
{font_0}The hour has come to ride.
This may be the last time
I see you all alive.‖

Your loyalty all these years
I will never forget.
‖

Our homeland’s fate hangs on
this field. Fight as knights!
{pause 16}Cross Knights, charge!{wait_press}
<!-- lit: At last the time to sortie has come. Even meeting you all alive, this may be the last [ARC] of it.
‖ The loyal devotion you {direct} have shown until now, I will never forget.
‖ This is a battle staking the survival or ruin of our homeland. Fight to the full, as knights. Cross Knights, sortie! -->

### Chagall Alone

#### `SylvaleSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
{font_0}So Eldigan rides at last.
Putting on airs to the end…
‖

You who remain,
man the walls! From this hour,
I take command myself.{wait_press}
<!-- lit: Eldigan {contempt}, finally sortied, has he. Putting on airs…
‖ You who remain, make firm the castle's defense! From now, your {direct} command I will take. -->

## Eldigan Approaches

#### `SigurdEldiganCloseByTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right EldiganCh01
**Sigurd:** {font_0}Eldigan,{pause 8} I beg you!{pause 8} Sheathe
your blade! I have no wish
to fight you!‖

My word to give Augusta back
I will keep, upon my life.
Trust me a little longer!{pause 16}\
<!-- lit: Eldigan, I beg you! Withdraw your sword! I don't want to fight you {direct}!
‖ The promise to return Augusta, even staking my life, I will show it fulfilled. Only for a little while longer, believe in me! -->
**EldiganCh01:** …{pause 8}Sigurd,
forgive me. Say no more.
‖‖

All that remains is to fight
as knights, without shame.
‖

Come, Sigurd!
Can you break my demon sword
Mystletainn?!{wait_press}
<!-- lit: …Sigurd, I'm sorry. Say nothing more.
‖ From here on, together as knights, we will only fight a battle that is not shameful.
‖ Now, I'm going, Sigurd! My demon sword Mystletainn, will it be beaten by you {contempt}?! -->

## Lachesis and Eldigan

### Talk Lachesis-Eldigan: On the Map

#### `LachesisEldiganTalk1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lachesis
@right EldiganCh01
**Lachesis:** Brother!{pause 8} It is I, Lachesis!
{pause 8}Please, end this senseless war!
‖

Will you betray Lord Sigurd?!
Is it a knight’s honor
to betray a friend?‖

Brother! Trust Lord Sigurd,
and stay your hand,
if only a little longer.{pause 20}\
<!-- lit: [POL] Elder brother {-ue}! It's me, Lachesis!! Please [HON] stop the meaningless fighting now.
‖ Will you betray Sigurd-sama?! Is betraying a friend a knight's pride?
‖ Elder brother {-ue}! Believing in Sigurd-sama, even for just a little while longer, please refrain from fighting. -->
**EldiganCh01:** Lachesis…{pause 8} don’t weep so.
No other path remains to us.
‖‖

Should King Chagall fall,
Augustria perishes with him.
<!-- lit: Lachesis…, don't cry so much. There is no other means anymore.
‖ If we lose Chagall-sama, Augustria will end up perishing. -->
‖

**Lachesis:** No, Brother.
If King Chagall would only
withdraw his host,‖

Lord Sigurd has no wish
to fight on.
‖

I beg you—the king cannot
ignore the word of him who
leads the Cross Knights.\
<!-- lit: [POL] No, elder brother {-ue}. If only Chagall-sama would withdraw [HON] the army…
‖ Sigurd-sama has no intention [HON] of continuing the fighting.
‖ Please, I beg you. The words of elder brother {-ue}, who leads the Cross Knights, Chagall-sama also cannot ignore, surely. -->
**EldiganCh01:** {pause 16}…{pause 8}Very well,{pause 8} Lachesis.
I will try to move him again.
‖‖

If a knight must stake his life,
better for a friend than
in a war he hates.‖

Lachesis…
Take this sword as yours.
<!-- lit: …I understand, Lachesis. Once more, I will try to persuade His Majesty.
‖ If we are to stake the same life, to fight for a friend, not in an unwilling war, is a knight's way of life, I expect.
‖ Lachesis… this sword, I will give you {direct}. -->
‖

**Lachesis:** The Earth Sword?!
…Brother! You cannot mean—
<!-- lit: This is the Sword of the Earth?! …Elder brother {-ue}! Surely not!! -->
**EldiganCh01:** {pause 16}Should ill befall me,
keep it to remember me by.
Do not die, Lachesis!{wait_press}
<!-- lit: If, by one in ten thousand, something should happen to me, think of it as a memento of the dead. Lachesis, don't die! -->
**Lachesis:** {scroll_all}
{right}{close_box}{unload_portrait}
**Lachesis:** Ah, wait! Brother Eld!
<!-- lit: Ah, wait! Elder brother {-sama} Eld!! -->
{wait_press}

### Talk Lachesis-Eldigan: Before the King

#### `LachesisEldiganTalk2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right ChagallCh03
**EldiganCh01:** Your Majesty,{pause 8} to fight on
is senseless.
I beg you, call back your men.‖

Augusta shall surely return
to Your Majesty’s hand one day.
<!-- lit: [POL] Your Majesty, further fighting than this is meaningless. Please [HON] withdraw the troops.
‖ Augusta will, some day, without fail, return to Your Majesty's hand [HON]. -->
**ChagallCh03:** {pause 12}Eldigan,{pause 8} you wretch!
Crawl back now to spout this?!
{pause 8}You were in league with them!‖‖

Guards,{pause 8} seize that traitor!
Strike off his head and set it
for all to see!‖
<!-- lit: [RUD] Eldigan, you {contempt}! Coming back now, what do you spout?! As I thought, you were in secret communication with the enemy!
‖ Someone, seize that betrayer! Cut off his head and put him on display! -->

**EldiganCh01:** In vain after all… A pity,
but Augustria’s day is done…
<!-- lit: So it was futile after all… Regrettably, Augustria, too, ends here… -->
**ChagallCh03:** {pause 16}Heh. The fool has given up,
has he? No matter.
Cut him down where he stands.{wait_press}
<!-- lit: [wry] That foolish fellow {contempt}, has he resigned himself? Good, I don't mind [ARC]; cut him down here! -->
**EldiganCh01:** {scroll_all}
Lachesis…!
<!-- lit: Lachesis……! -->
{wait_press}

## Eldigan Falls

#### `EldiganDeathSigurdResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}Why…{pause 8} why did Eldigan
have to be slain…
{pause 8}What am I fighting for?\
<!-- lit: Why, why was it that Eldigan had to be killed…? What on earth am I fighting for? -->
**YoungOifey:** {pause 16}Lord Sigurd, please—
do not blame yourself.
‖‖

Honor Lord Eldigan’s last wish:
bring peace back to Augustria’s
people, as soon as we can.{wait_press}
<!-- lit: [POL] Sigurd-sama, please, so that you do not blame yourself [HON].
‖ Now, taking in the dying will of Eldigan-sama, for the sake of Augustria's people, please restore peace even one day sooner. -->

## Thracia's Dragon Knights

### Chagall and Travant

#### `ThraciaSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right YoungTravant
**ChagallCh03:** {font_0}Travant,
your Dragon Knights are ready?
<!-- lit: Travant, the preparations of the dragon knightly order are finished, I trust? -->
**YoungTravant:** {pause 8}Have no fear. We earn
the gold you paid us.
<!-- lit: There is no need to worry [ARC]; I will work for the portion of the money I received. -->
{wait_press}
**ChagallCh03:** {scroll_all}
Hmph. Sellswords who fight
for coin serve far better than
dull, unwilling vassals!‖

See you do not fail me!
<!-- lit: [scornful] Sellswords who work for money are far more useful, aren't they, than retainers {derogatory plural} who cannot take a hint [ARC]?
‖ I'm counting on you, firmly! -->
{wait_press}

### Papillon

#### `ThraciaSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Papillon
Hurry!{pause 8} Augustria lies ahead!
‖

Our foe this time is Grannvale.
Fight your fill, and make
Thracia’s name ring far!{wait_press}
<!-- lit: Hurry, Augustria is right before our eyes!
‖ This time's enemy is Grannvale. Fight to your heart's content, and make the name of the Kingdom of Thracia resound to the world! -->

## Travant Leaves

#### `TravantLeave`
<!-- box: DIALOGUE / DIALOGUE_WITH_BG (232px, 3 rows) -->

@right YoungTravant
{font_0}Tch.{pause 8} So Papillon botched it.
Time to pull back. I will not
share Augustria’s grave.‖

Farewell,{pause 8} foolish King Chagall.
<!-- lit: [annoyed] Papillon {contempt}, has botched it? Is this about the time to pull out? I have no obligation to die together with Augustria.
‖ Farewell, foolish King Chagall. -->
{wait_press}

## Sylvale Taken

#### `SylvaleSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}Eldigan…
<!-- lit: Eldigan… -->
**YoungOifey:** {pause 16}Lord Sigurd,
please, don’t lose heart.
‖‖

And forgive me at such an hour,
but Shannan has ridden here
from Augusta Castle.‖

He says he has something
he must tell you, my lord…
<!-- lit: [POL] Sigurd-sama, please do not lose heart [HON].
‖ And, at such a time as this, I am sorry, but Shannan seems to have come from Augusta's castle.
‖ He says there is something he wants to tell [HON] the duke's son… -->
{wait_press}
**Sigurd:** {scroll_all}
Shannan…?
<!-- lit: Shannan…? -->
@swap right YoungShannan
Sigurd, I’m sorry… so sorry.
<!-- lit: Sigurd, I'm sorry, I'm sorry. -->
{wait_press}
**Sigurd:** {scroll_all}
What is it? Tears tell me
nothing. What has happened?
<!-- lit: What's wrong? If you're crying, I don't understand. What happened? -->
**YoungShannan:** {pause 16}Deirdre went out and hasn’t
come back. She said she was
going to see you, and…‖‖

I’m sorry. I promised
I’d keep her safe…
<!-- lit: Deirdre went out and just stayed that way, she doesn't come home. She said she was going to meet Sigurd. Just went out and…
‖ I'm sorry, even though I was the one who promised to protect her. -->
‖

**Sigurd:** What—Deirdre?!
Then Seliph…
…what of my son?\
<!-- lit: What! Deirdre!! And so Seliph…? …What of my son? -->
**YoungShannan:** {pause 16}I kept Seliph safe.
{pause 32}Look, he’s right here.
But Deirdre…{wait_press}
<!-- lit: Seliph, I'm taking care of, and look, he's here. But Deirdre… -->
**Sigurd:** {scroll_all}
…I see. I understand.
Shannan, it is not your fault.
Fret no more. I will find her.\
<!-- lit: …I see… Understood. Shannan, it isn't your {direct} fault. Don't worry about it now; Deirdre, I will search for. -->
**YoungShannan:** {pause 16}But if I’d tried harder to stop
her… I’m sorry, Sigurd.
<!-- lit: But, if I had stopped her more strongly… I'm sorry, Sigurd. -->
{wait_press}
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** {pause 64}Deirdre… where can you be…
<!-- lit: Deirdre… you {familiar}, just where… -->
{wait_press}

## Claude and Tailtiu on the Island

#### `ClaudeTailtiuSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Tailtiu
@right Claude
**Tailtiu:** {font_0}Father Claude, hurry, hurry!
You’re done praying, right?
‖

Dawdle here any longer, and
pirates’ll find us and kill us!
<!-- lit: [CAS] Claude-sama, quick, quick!! Already, the prayer has finished, hasn't it?
‖ If you dawdle in a place like that, you'll be found by pirates and killed! {feminine} -->
**Claude:** {pause 16}Yes, yes, Tailtiu, I am coming.
My prayer to Bragi has laid
bare the whole truth.‖‖

It was just as I had thought.
‖

And what is more, I found
the lost holy relic—
the Valkyrie staff.‖

Come, look upon this.
<!-- lit: [POL] Yes, yes, Tailtiu, I'm going now. Through the prayer to the god Bragi, all the facts have become known.
‖ It was just as I had been thinking, after all.
‖ And what's more, the lost holy relic, even the Valkyrie staff, I was able to find.
‖ [PLN] Look, behold [HON] this. -->
‖

**Tailtiu:** What’s that dirty stick?
<!-- lit: [CAS] What is that dirty staff? -->
**Claude:** {pause 16}…Tailtiu,
Heaven will punish such talk.
‖‖

This is a magic staff
with power to call the dead
back to life.‖

Only I, of Saint Bragi’s
blood, may wield it.
<!-- lit: [POL] …Tailtiu, if you say such things, punishment will strike.
‖ This staff, you see, is a magic staff that can make the dead return to life.
‖ Only I, who am a descendant of Saint Bragi, can use it. -->
‖

**Tailtiu:** Hmm…
Then could it bring back
Grandmama? I loved her so.\
<!-- lit: [CAS] Hmm. Then, my granny {-chama} that I liked, will she also come back to life? -->
**Claude:** {pause 16}Alas, it does not work so.
Many bounds constrain it;
it cannot serve just anyone.‖‖

Every mortal is born
with a life force
called Aegir…‖
<!-- lit: [POL] However, it doesn't go that way. There are various constraints, and it can't be said to be just anyone.
‖ In humans there is a life force, called Aegir, that they are born possessing, you see… -->

**Tailtiu:** Mm, yes… Father, your talk’s
so hard I can’t help yawning!
‖

Never mind all that—
let’s just run!
<!-- lit: [CAS] Yaaawn… Because Father-sama's talk is difficult, I'm yawning, you know.
‖ Such things, I don't care about anymore, so let's flee quickly. -->
**Claude:** {pause 16}Yes, quite right. Let us flee.
<!-- lit: [POL] Yes, that's right, isn't it; let us flee. -->
{wait_press}

## Orgahil Moves

### Dobar and Brigid

#### `OrgahilSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Brigid
**Dobar:** {font_0}Boss!
Augustria’s beaten!
‖

Grannvale’s lot might come
for us next.
{pause 8}What’s the word?\
<!-- lit: [POL] Chief {pirates}! Augustria has lost, sir!
‖ The Grannvale lot {contempt} might attack over here too. What do we do? -->
**Brigid:** {pause 16}Dobar! This is all because
you lot raided villages
behind my back!‖‖

I won’t forgive a single one
of you!
<!-- lit: Dobar! If we go back to the origin, it's because you {direct} lot raided the villages without telling me, isn't it? {feminine}
‖ I won't forgive you! You {direct} lot!! -->
‖

**Dobar:** Pah, that’s enough from you!
We keep quiet, and you grow
too big for your boots!‖

You’re not the dead boss’s
real daughter!
‖

Just a brat bawling alone
on a ship we raided—the boss
took you in and raised you!‖

And that stray gives us orders?
Don’t make me laugh!\
<!-- lit: [RUD] Make it moderate already!! Because we were being docile, you got conceited!
‖ You {direct} aren't the dead Chief {pirates}'s real daughter!
‖ A child crying alone on the ship we raided, the Chief {pirates} picked up and raised!
‖ That brat, as if a proper adult, giving orders to us, is laughable! -->
**Brigid:** {pause 16}Wh-what… No, that’s…
<!-- lit: Wh-what did you say…? Such a… -->
{wait_press}
**Dobar:** {scroll_all}
Either way, we’ve no more use
for you. Time to die!
<!-- lit: [CAS] Anyway, I've no more use for you {direct}. I'll have you die. -->
**Brigid:** {pause 16}Damn you!
Think I’ll go down that easy?!
<!-- lit: [CAS] Damn it. That easy… I won't stand for being beaten! -->
{wait_press}

### Dobar and Pisear

#### `OrgahilSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Dobar
{font_0}Cut that woman down, lads!
Don’t let her slip away!
‖

{left}
@left Pisear
**Dobar:** Pisear, I’m heading back to
the castle. Take the crew
and go tear up Augustria.‖
<!-- lit: [RUD] You {coarse} lot, finish off that woman! Don't let her escape!
‖ Pisear, I'm going back to the castle, so. You {direct}, lead the subordinates {derogatory plural} and go ravage Augustria. -->

**Pisear:** Right—consider it done!
<!-- lit: Right, understood! -->
{wait_press}

#### `OrgahilSpawn3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Pisear
{font_0}Right, drop the bridge!
Augustria is ours!
<!-- lit: Good, lay the bridge! Augustria is ours!! -->
{wait_press}

## Orgahil Taken

### The Castle

#### `Ending1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** The pirates’ keep is taken.
‖

Oifey, bid the whole host
gather. I would know that
every man is safe.\
<!-- lit: The castle of the pirates {derogatory plural} has been overcome.
‖ Oifey, tell the entire army to gather. I'm worried whether everyone is safe. -->
**YoungOifey:** {pause 16}Yes, Lord Sigurd.
<!-- lit: Yes, Sigurd-sama. -->
{wait_press}

### Lombard and Reptor

#### `Ending2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Lombard
{font_0}Hear me, all the host!
Seize the traitor Sigurd
and all his band!‖

In league with Byron, they
slew Prince Kurth and sought
to claim the crown!‖

By His Majesty’s command—
no mercy to any who raise
a blade against the realm!{wait_press}
<!-- lit: Good, to the entire army, I announce: seize the traitor Sigurd and his band!
‖ Them {contempt}, in conspiracy with Byron, killed Prince Kurth, and tried to make the kingdom their own!
‖ It is His Majesty's command [HON]! Show no quarter to those who turn their blades against the state!! -->

#### `Ending3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Reptor
{font_0}Heh. Lombard has gall…
‖‖

He slew the prince himself,
and cut down Byron
when he resisted,‖

yet dares to say all that.
Still, that Arvis… trading
on the king’s deep trust,‖

he talked him round cleanly.
And when it was his own
scheme from the first,‖

to smear every last crime
upon House Chalphy…
‖

Heh heh. Well, no matter.
So long as each of us wears
a kingdom’s crown, as pledged.‖

Those in our path must be
swept aside…
<!-- lit: [ARC] [sinister] Lombard, too, is brazen-faced…
‖ With his own hands killing the prince, and even wounding Byron who resisted, and yet,
‖ to be able to say it that far, how dare he. But Arvis {contempt}, taking advantage of His Majesty's deep trust,
‖ talked it around skillfully. Originally speaking, all of it is what that fellow planned, and yet,
‖ to smear that guilt, all of it, on the house of Chalphy, to think.
‖ [amused] Well, that's fine. We, as promised, if we can become the king of a country, that is enough.
‖ Those in the way must be made to vanish… -->
{wait_press}

### The Reaction

#### `Ending4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}What?! I, a traitor…?
‖

A great host has come out
of Grannvale
to take me?!\
<!-- lit: What?! I'm a traitor, you say…?
‖ From Grannvale, a great army, to capture me, has come, you say?! -->
**YoungOifey:** {pause 16}Lord Sigurd… The fighting had
only just ended, and we were
about to seek Lady Deirdre…{wait_press}
<!-- lit: Sigurd-sama… the battle had finally ended, and at the very moment we were saying we would search for Deirdre-sama… -->
**Sigurd:** {scroll_all}
Ngh…
Has His Majesty believed
Reptor and his kin?‖

Could he truly believe my
father slew Prince Kurth?
‖

Ah, had he only waited
until Father Claude returned…
‖

For what have I fought,
even letting Eldigan die
for this?!\
<!-- lit: [gritted] … Has His Majesty ended up believing the words of Reptor and the others [HON]?
‖ That Father {-ue} killed Prince Kurth, and such, did he truly believe [HON]?
‖ Ah, at least until Father Claude returned, I wanted him to be waiting.
‖ What have I been fighting for, even to the point of letting Eldigan die! -->
**YoungOifey:** {pause 16}Lord Sigurd…
<!-- lit: Sigurd-sama…… -->
{wait_press}

### Manya

#### `Ending5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Manya1
@right Sigurd
**Manya1:** {font_0}Lord Sigurd, I am Manya,
a knight of Silesse.
‖

By Queen Rahna’s command,
I have come to escort you.
‖

Pray withdraw to Silesse for
now, and bide your hour there
until your honor is restored.\
<!-- lit: [POL] Sigurd-sama, I am a knight of Silesse, I am called [HON] Manya.
‖ By the command [HON] of Queen Rahna, I have come [HON] to welcome [HON] Sigurd-sama.
‖ Please [HON] withdraw as far as Silesse for now. Until the time when you restore [HON] your honor, please [HON] wait for your chance in Silesse. -->
**Sigurd:** {pause 16}…Queen Rahna of Silesse?
‖‖

Betrayed by my own homeland,
and Silesse would save me?‖
<!-- lit: …Queen Rahna of Silesse?
‖ Me, who was betrayed by my homeland, Silesse is saying that it will save [HON]? -->

**Manya1:** Lord Sigurd,{pause 8} there is no time.
Grannvale’s pursuit will soon
be upon you.‖‖

Our Pegasus Knights shall bear
you over the sea to Silesse.
<!-- lit: [POL] Sigurd-sama, there is no time. Sooner or later, Grannvale's pursuit, too, will probably begin.
‖ The Air Knightly Order will accompany [HON] you, across the sea, as far as Silesse. -->
{wait_press}

## Talks

### The Blockade Commander at Sylvale

#### `SylvaleCommanderTalk`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Soldier2
{font_0}By Lord Eldigan’s order,
we take no part in this fight.
Be gone at once!{wait_press}
<!-- lit: By Eldigan-sama's order, we will not join the fighting. Leave quickly! -->

### Talk Lex-Ayra

#### `LexAyraTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lex
@right Ayra
**Lex:** {font_0}Hey, Ayra.
<!-- lit: [CAS] Hey, Ayra. -->
**Ayra:** {pause 16}{font_0}Lex… What business have you?
<!-- lit: Lex, is it… Is there some business? -->
{wait_press}
**Lex:** {scroll_all}
{font_0}Tch. Cold as ever, aren’t you.
<!-- lit: [CAS] [annoyed] As ever, an unsociable fellow, aren't you. -->
**Ayra:** {pause 16}I am busy.
If you want nothing, I go.
<!-- lit: I'm busy. If there's no business, I'm going. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}Hold on. I came by a prize,
and thought I’d give it to you.
<!-- lit: Wait, since I got hold of something good, I thought I'd give it to you {direct}. -->
**Ayra:** {pause 16}{font_0}Save gifts for other women.
I have no use for such things.
<!-- lit: If it's a gift, give it to another woman. I have no interest in such things. -->
{wait_press}
**Lex:** {scroll_all}
{font_0}Heh. Not even this?
<!-- lit: [amused] Even with this? -->
**Ayra:** {pause 16}{font_0}Hm? …Ah! That is…
<!-- lit: Hm? …Ah! That is… -->
{wait_press}
**Lex:** {scroll_all}
{font_0}The famed Brave Sword.
You’ve heard the name, surely.
<!-- lit: That's right, it's a famed sword called the Hero's Sword. You must have heard at least the name. -->
**Ayra:** {pause 16}{font_0}This is the Brave Sword…
What a fair blade…
<!-- lit: This is the Hero's Sword… What a beautiful sword it is… -->
{wait_press}
**Lex:** {scroll_all}
Looks like it suits you.
Well, take it—catch!
<!-- lit: [CAS] You seem to have taken a liking to it. Well then, take it—here! -->
**Ayra:** {pause 16}{font_0}Ah—wait, Lex!
<!-- lit: Ah, wait, Lex! -->
‖‖

{left}{close_box}{unload_portrait}
**Ayra:** {pause 16}{font_0}Lex…
<!-- lit: Lex… -->
{wait_press}

### Talk Chulainn-Ayra

#### `ChulainnAyraTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Chulainn
@right Ayra
**Chulainn:** {font_0}Ayra. Take this sword.
<!-- lit: Ayra, take this sword with you. -->
**Ayra:** {pause 16}The Brave Sword?
Why give it to me, when you
might use it yourself?{wait_press}
<!-- lit: Isn't this the Hero's Sword? Why to me? When you {direct} could just use it yourself, though. -->
**Chulainn:** {scroll_all}
Hard fighting lies ahead.
A swordswoman of your stripe
cannot carry too many blades.‖

Guard your life with it.
I may not always stand near
to shield you.\
<!-- lit: I have a premonition it will become a terrible fight. To a swordsman who fights in a way like you {direct}, swords, however many there are, will surely not [ARC] be a hindrance.
‖ With that, protect your own body. It's not necessarily so that I, too, can help you {direct}, so. -->
**Ayra:** {pause 16}Chulainn… thank you.
I shall keep it with care.
<!-- lit: Chulainn…… thank you. I will use it with care. -->
{wait_press}

### Talk Claude-Sigurd

#### `ClaudeSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Claude
@right Sigurd
**Claude:** {font_0}Lord Sigurd! At last we meet.
<!-- lit: [POL] Young Lord Sigurd! At last we've been able to meet, haven't we. -->
**Sigurd:** {pause 16}{font_0}Father Claude! You are safe!
I heard pirates set upon you,
and feared the worst.{wait_press}
<!-- lit: [POL] Claude-sama! Were you safe [HON]?! Having heard you were attacked by pirates, I had been worried. -->
**Claude:** {scroll_all}
{font_0}Yes. Thanks to Tailtiu,
we came through alive.
‖

More than that, Sir Sigurd—
my prayer to Bragi succeeded.
<!-- lit: [POL] Yes, thanks to Tailtiu, I somehow managed to get through.
‖ More than that, Sigurd-dono, the prayer to Bragi was a success. -->
**Sigurd:** {play_sfx2b $E1}{pause 16}Then you know the truth?!
<!-- lit: [POL] Did you come to know the truth?! -->
{wait_press}{play_song $69}\
**Claude:** {scroll_all}
{font_0}Yes. It was Lord Reptor’s plot.
He used Lombard
to slay Prince Kurth,‖

and smeared the crime upon
your father, Lord Byron.
<!-- lit: [POL] Yes, as expected, it is Lord Reptor's plot. He, using Lombard, killed Prince Kurth,
‖ and smeared the guilt on your {neutral} Father {-ue}, Lord Byron. -->
**Sigurd:** {pause 16}{font_0}Just as I feared!
<!-- lit: [POL] So it was, as expected! -->
{wait_press}
**Claude:** {scroll_all}
{font_0}More still—it was Lord
Reptor’s hand that slew
King Mananan of Isaach.‖

Fearing he would lose his
pretext to conquer Isaach,
he had him killed in secret.\
<!-- lit: [POL] Yes, and in addition, the killing of King Mananan of Isaach, too, was Lord Reptor's doing.
‖ He, fearing that the pretext for conquering Isaach would disappear, secretly killed King Mananan. -->
**Sigurd:** {pause 16}{font_0}So that was it…
All of it, Reptor’s doing…
<!-- lit: So that's how it was. As expected, it was all Reptor's doing… -->
{wait_press}
**Claude:** {scroll_all}
{font_0}No, not his ambition alone.
Behind him, something truly
dreadful stirs in the dark.‖

An evil will so deep that even
Bragi cannot see through it…
<!-- lit: [POL] No, it is not just his ambition. Behind it, something truly terrifying seems to be stirring.
‖ There exists an evil consciousness so great that even the god Bragi cannot see through [ARC] it… -->
**Sigurd:** {pause 16}An evil will…
Can it be the dark cult?
And what of my lord father?!{wait_press}
<!-- lit: An evil consciousness… Surely the dark cult… Claude-sama, then, my Father {-ue}?! -->
**Claude:** {scroll_all}
He does not seem to be dead,
but the thread of his life
is worn thin, near to snapping…\
<!-- lit: [POL] He does not seem to have died [HON], but the thread of life seems about to be cut at any moment… -->
**Sigurd:** {pause 16}Father… no…
<!-- lit: Father {-ue}… such a thing… -->
{wait_press}
**Claude:** {scroll_all}
I shall hasten to Belhalla
and tell His Majesty the truth.
‖

Wait here, Sir Sigurd.
You must do nothing rash.
<!-- lit: [POL] I will hurry back to the royal capital and tell [HON] His Majesty the King the truth.
‖ Sigurd-dono, please wait. Rash behavior must not be. -->
**Sigurd:** {pause 16}{font_0}Yes, I understand.
‖‖

Father Claude, I beg you,
clear the stain
from my father’s name.‖
<!-- lit: [POL] Yes, I understand.
‖ Claude-sama, I beg you, my Father {-ue}'s stain on his name, please clear. -->

**Claude:** {font_0}I shall. All is as Heaven wills…
<!-- lit: Yes, everything, according to the will [HON] of god… -->
{wait_press}

### Talk Ethlyn-Quan

#### `EthlynQuanTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}Quan…
I must ask your forgiveness…
<!-- lit: Quan… there is something I want to apologize for, to you {loving}… {feminine} -->
**Quan:** {pause 16}{font_0}Hm? What is it, Ethlyn?
Why so grave a face?
<!-- lit: Eh? What's the matter, Ethlyn? Making such a serious face. -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}This…
<!-- lit: This… -->
**Quan:** {pause 16}{font_0}Hm?!
Why—this is Gae Bolg!
How came you by it…{wait_press}
<!-- lit: Hm…!? Th-this is the Gae Bolg spear, isn't it! Why you {familiar}… -->
**Ethlyn:** {scroll_all}
{font_0}Your father gave it to me
to keep, and to give to you
if the fighting grew fierce.\
<!-- lit: I had been entrusted with it by Father {-sama}. {feminine} If the fighting should become intense, to give it to you {loving}, he said. -->
**Quan:** {pause 16}{font_0}I see. This lance will aid us
greatly. But why keep silent
until now?{wait_press}
<!-- lit: I see, if we have this spear, it's a big help. But why have you been silent until now? -->
**Ethlyn:** {scroll_all}
{font_0}Because your father told me
the old tale of this lance…
Forgive me…\
<!-- lit: Because I heard this spear's legend from Father {-sama}… I'm sorry… -->
**Quan:** {pause 16}{font_0}…The sad tale of Gae Bolg…
But I do not believe it.
It is only a legend.{wait_press}
<!-- lit: …A sad story associated with Gae Bolg, is it… But I do not believe it. Such a thing is merely a legend. -->
**Ethlyn:** {scroll_all}
{font_0}But…
<!-- lit: But… -->
**Quan:** {pause 16}{font_0}Ethlyn, trust in me.
Victory is near. Then we go
home to Leinster together.‖‖
<!-- lit: Ethlyn, believe in me. Victory is soon at hand. Then let's return to Leinster together. -->

We cannot leave little Altena
alone forever, after all.
<!-- lit: Young Altena we can't leave alone forever, you see. -->
‖

**Ethlyn:** {font_0}Yes… But, Quan—
come what may, we shall
never be parted, shall we…\
<!-- lit: Yes… but Quan… even if whatever should come to pass, we'll be together, right… {feminine} -->
**Quan:** {pause 16}{font_0}You are thinking of Deirdre…
Have no fear.
She will soon be found.{wait_press}
<!-- lit: Are you thinking of Deirdre… It's all right, her, she'll be found soon. -->
**Ethlyn:** {scroll_all}
{font_0}Yes… I wish to believe so…
But…
<!-- lit: Yes… I, too, would like to think so, but… but… -->
**Quan:** {pause 16}{font_0}Ethlyn? You are weeping.
Have you some dark feeling?
<!-- lit: Ethlyn? Are you crying? Do you feel some bad premonition or other? -->
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}I feel as though those two
shall never meet again…
‖

They loved each other so.
Why, Quan… why…
<!-- lit: I feel as if the two of them will never again be able to meet by chance… {feminine}
‖ Though they loved each other so, why is it… Quan… -->
**Quan:** {pause 16}{font_0}Ethlyn…
<!-- lit: Ethlyn… -->
{wait_press}

### Talk Sigurd-Brigid

#### `SigurdBrigidTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Brigid
**Sigurd:** Are you unhurt, Brigid?
<!-- lit: Are you all right, Brigid? -->
**Brigid:** {pause 16}{font_0}Who are you?!
How do you know my name?
<!-- lit: Who are you {direct}?! Why do you know my name? -->
{wait_press}
**Sigurd:** {scroll_all}
Word from the villages says
Orgahil’s pirate chief shielded
those who had no strength.‖

That is you, is it not?
<!-- lit: It's a story I heard from the villagers, but the female ringleader of the Orgahil pirates protected people who held no power, it seems [SAY].
‖ That would be you {familiar}, I expect. -->
**Brigid:** {pause 16}{font_0}I see…
Sigurd of Grannvale.
So be it. Kill me if you will.{wait_press}
<!-- lit: I see… So you {direct} are Sigurd of Grannvale… Then it can't be helped; if you're going to kill, kill. -->
**Sigurd:** {scroll_all}
{font_0}Ha ha. You mistake me.
I came here to welcome you
to our ranks.‖

What say you—will you ride
with us? We have need
of your strength.\
<!-- lit: Hahaha, it seems you are under some misunderstanding. I came to welcome you {familiar}.
‖ How would it be? Won't you come with us? Your {familiar} strength, I want you to lend. -->
**Brigid:** {pause 16}You would take in one like me?
<!-- lit: Do you say you will welcome one like me? -->
{wait_press}
**Sigurd:** {scroll_all}
{font_0}I would. I have need of you.
<!-- lit: That's right, I want you {familiar}. -->
**Brigid:** {pause 16}{font_0}Lord Sigurd…
A strange man you are…
<!-- lit: Young Lord Sigurd… you're an odd person… -->
{wait_press}

### Talk Midir-Brigid

#### `MidirBrigidTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Midir
@right Brigid
**Midir:** {font_0}Lady Edain…?
<!-- lit: Edain-sama…? -->
**Brigid:** {pause 16}{font_0}Hm? Who are you?
I do not know you.
<!-- lit: Hm? What are you {direct}? I don't know the likes of you {direct}. -->
{wait_press}
**Midir:** {scroll_all}
{font_0}Then you are not Lady Edain…
But how can this be…
<!-- lit: So you are not Edain-sama after all… But such a thing… -->
**Brigid:** {pause 16}Strange fellow.
What are you muttering?
<!-- lit: [CAS] What a strange fellow. What are you jabbering on about? -->
{wait_press}
**Midir:** {scroll_all}
{font_0}Your name…?
<!-- lit: Your {neutral} name… -->
**Brigid:** {pause 16}{font_0}Brigid, yet…
<!-- lit: It's Brigid, but… -->
{wait_press}
**Midir:** {scroll_all}
{font_0}Brigid… how fair you are…
<!-- lit: Brigid… a beautiful person… -->
**Brigid:** {pause 16}{font_0}Wh-what?! Do you mock me?!
<!-- lit: Wh-what did you say?! Are you making fun of me?! -->
{wait_press}
**Midir:** {scroll_all}
{font_0}Fairer even than Lady Edain…
I cannot believe it…
<!-- lit: That a person more beautiful than that person [HON] {=Edain} existed… I can't believe it… -->
**Brigid:** {pause 16}{font_0}I-I’m leaving now…
<!-- lit: I-I'm going now, you see… -->
{wait_press}

### Talk Edain-Brigid

#### `EdainBrigidTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Brigid
**Edain:** {font_0}You are—it is you, Sister!
Sister Brigid, is it not?
It is I, your sister Edain!‖

Please, try to remember.
<!-- lit: [POL] You {neutral}… as I thought, elder sister {-sama}! It is Elder sister {-sama} Brigid, isn't it. It's me, your younger sister Edain!
‖ Please, remember. -->
**Brigid:** {pause 16}How do you know my name?
And your face—just like mine.
‖‖

…Edain…
I feel I’ve heard that name…
<!-- lit: How do you know my name… and besides, your {blunt} face is just like mine, isn't it. {feminine}
‖ …Edain… it seems something I have surely heard… -->
‖

**Edain:** I am your twin sister.
When you were five, pirates
carried you away.‖

I have searched for you
all these years.
<!-- lit: [POL] I am your {neutral} twin younger sister. [PLN] Elder sister {-sama}, at the age of five, was carried off by pirates. {feminine}
‖ [POL] I have been looking for you all along. -->
**Brigid:** {pause 16}I can’t just take your word.
Have you any proof?
<!-- lit: But I can't believe it suddenly. Is there some proof or something? -->
{wait_press}
**Edain:** {scroll_all}
Then pray draw this bow.
<!-- lit: [POL] Then please try drawing this bow. -->
**Brigid:** {pause 16}Hm? A fine bow, sure,
but what of it?
‖‖

Just draw it? Wh-what…
what is happening…
‖

Ah… some strange power
fills me…
My memories… returning…‖

Ah… my heart burns…
Edain… you are Edain…
my sister…‖
<!-- lit: Hm? A considerably splendid bow, but what of it.
‖ Should I just draw it?… Th-this is… What is this…
‖ !… Inside me, some strange power is filling… Memories… are returning…
‖ Ah… my chest is growing hot. {feminine} Edain, you {neutral} are Edain… my younger sister… -->

**Edain:** Thank Heaven—you remember!
That is our house’s
holy bow, Yewfelle.‖

They say a holy weapon heeds
only one of the direct line.
‖

In our house, Sister Brigid,
that is you alone.
What better proof could be?\
<!-- lit: [POL] Thank goodness… you have remembered [HON], haven't you. That bow is the god's bow Yewfelle, handed down in our house.
‖ It is said [SAY] that the one who can handle a god's weapon is only a single person of the direct line.
‖ In our house, Elder sister {-sama} Brigid, it is only you {neutral}. {feminine} That would be the best proof of all, wouldn't it. -->
**Brigid:** {pause 16}Edain…
Let me see your face…
Is Father well?‖‖

And our brother… Andre…?
<!-- lit: Edain… Ah… let me see your face properly… Is Father {-sama} well? {feminine}
‖ My younger brother… Andre… -->
‖

**Edain:** I have so much to tell you…
Sister…
<!-- lit: [POL] I, too, have a lot I want to say. Elder sister {-sama}… -->
{wait_press}

## Villages and Civilians

### Village 1: A Townswoman

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}War’s started up again, has it?
What a wretched thing.
‖

Augustria, Grannvale—neither
means a whit to folks like us.
‖

If they must have a war,
let them take it elsewhere.
<!-- lit: [CAS] Has a war started again? How awful, isn't it.
‖ For us, neither Augustria nor Grannvale matters, you know.
‖ If you're going to wage a war, I'd want you to do it somewhere else. -->
{wait_press}

### Village 2: A Villager

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}Orgahil’s pirates, doing
such cruelty… What on earth
has come over them?‖

And we put our trust in that
chief of theirs—that Brigid!
<!-- lit: That the pirates of Orgahil would do such a cruel thing; what on earth has happened?
‖ We [ARC] had trusted that female ringleader, that Brigid or whatever she's called, though! -->
{wait_press}

### Village (Wingclipper): An Old Man

#### `VillageWingclipper`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Ho ho. Good of you to come.
Take this sword in thanks.
‖

Wingclipper, it is called—
a magic blade that deals sure
death to all that flies the sky.‖

If you cannot wield it,
sell it for the coin!
<!-- lit: [ARC] Ho ho, you've kindly come, haven't you. In thanks, I'll give you this sword.
‖ This, it's called a Wingclipper, you see: a magic sword that gives a sure kill to things that fly the sky.
‖ If you {archaic} can't use it, sell it, and that would be good. -->
{wait_press}

### Village 3: A Young Man's Warning

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
Watch yourself. Word has it
King Chagall’s hired the
Dragon Knights of Thracia.‖

Every war, they hire out
to one side or the other
and butcher all they meet.‖

Like hyenas tearing
at dead flesh…
<!-- lit: [CAS] Be careful. King Chagall, it's rumored [SAY], has hired Thracia's dragon knightly order, you know.
‖ Them {contempt}, every time a war breaks out, get hired by one side or the other, and kill whatever comes to hand, it's said [SAY].
‖ Just like hyenas that eat dead flesh… -->
{wait_press}

### Village (Strength): An Old Woman

#### `VillageStrength`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldWoman
{font_0}Ah, bless you for coming.
A humble thanks, yet pray take
our village’s secret draught.‖

Come now, drink it down.
‖

There—feel the vigor
brimming in your limbs?
Now you can work harder still!{wait_press}
<!-- lit: [ARC] Oh, you've kindly come [HON]. As a thank-you, one can hardly call it that, but this village's secret-tradition medicine I will present [HON].
‖ Now, drink [HON].
‖ How is it? Strength has come to fill your body, I expect. With this, you {direct}, too, can work more. -->

### Village 4: If Sylvale Is Not Seized

#### `Village4SylvaleNotSeized`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}The Cross Knights are Lord
Eldigan’s finest order—the
strongest in all the land!‖

And guess what? My beau’s
a Cross Knight himself!
Heh heh. Impressive, isn’t it?{wait_press}
<!-- lit: [CAS] The Cross Knights are an elite knightly order led by Eldigan-sama. Their strength is said [SAY] to be the best on the continent. {feminine}
‖ Actually, you see, my boyfriend, too, is one of the Cross Knights. {feminine} [cheeky] Impressive, right? -->

### Village 4: If Sylvale Is Seized

#### `Village4SylvaleSeized`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Ah… my sweetheart was
slain in this war…
‖

This is all Grannvale’s—no!
It is King Chagall’s doing!
<!-- lit: [groan] My boyfriend ended up dying in this war. {feminine}
‖ This, too, is the Grannvale army's… no, it's King Chagall's fault! {feminine} -->
{wait_press}

### Village (Defense): A Townswoman

#### `VillageDefense`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianWoman
{font_0}Oh, good of you to come.
Drink this magic draught.
It’ll toughen you up a little.{wait_press}
<!-- lit: Ah, you've kindly come [HON]. If you drink this magic medicine, it would be good. Because the power of defense rises just a little. -->

### Village (Restore): An Old Man

#### `VillageRestore`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right OldEmissary
{font_0}Ah, have you indeed come
to our aid? Then the folk
of this village are saved!‖

A poor return, I fear, yet
allow me to offer this staff.
‖

It is a Restore staff.
It wakes those put to sleep
and frees those silenced.‖

It shall serve you well, indeed.
<!-- lit: [POL] Oh, this is… have you come to help [HON] us?
‖ Now the people of this village, too, will be saved, sir.
‖ As a thank-you, one can hardly call it that, but I will present [HON] you with this magic staff.
‖ This, it's called a Restore staff, and can return the states of Sleep and Silence to normal.
‖ It will surely be of use [HON] to you, sir. -->
{wait_press}

## Battle Quotes

### Battle Eldigan

#### `LachesisEldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
{font_0}No, Lachesis!
I will not fight you!
<!-- lit: No, Lachesis, I don't want to fight you {direct}! -->
{wait_press}

#### `SigurdEldiganBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left EldiganCh03
@right Sigurd
**EldiganCh03:** {font_0}Sigurd—I never
thought to cross
swords with you.‖

Yet such is a knight’s
fate. No help for it.
<!-- lit: Sigurd. That the day would come to cross swords with you {contempt}, I did not think.
‖ But this too is a knight's fate. It can't [ARC] be helped, I expect. -->
**Sigurd:** {pause 16}{font_0}W-wait! Eldigan!
<!-- lit: W-wait! Eldigan!! -->
{wait_press}

#### `EldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
{font_0}Would you feed my
demon sword,
Mystletainn?‖

If you would live,
come no nearer!
<!-- lit: Do you want to become prey for this demon sword Mystletainn?
‖ Whoever does not want to die, do not come near me…! -->
{wait_press}

### Battle Brigid-Dobar

#### `BrigidDobarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Dobar
@right Brigid
**Dobar:** {font_0}Still breathing?
Stubborn wench!
<!-- lit: [RUD] So you were still alive, were you. Tenacious woman {contempt}! -->
**Brigid:** {pause 16}{font_0}Dobar! You alone
I’ll never forgive!
<!-- lit: Dobar! You {blunt} alone I won't forgive! {feminine} -->
{wait_press}

### Battle Chagall

#### `LachesisChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Lachesis
**ChagallCh03:** {font_0}Heh heh. Too late.
Eldigan is no more.
<!-- lit: [smug] Even coming now, it's late. Eldigan is no more. -->
**Lachesis:** {pause 16}{font_0}My brother… by your
hand… Unforgivable…
<!-- lit: Elder brother {-sama}, because of you {neutral}… I can't forgive… -->
{wait_press}

#### `SigurdChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Sigurd
**ChagallCh03:** {font_0}Sigurd, you cur!
How dare you make
a fool of me!\
<!-- lit: Sigurd {contempt}, how dare you make a fool of me [ARC]! -->
**Sigurd:** {pause 16}{font_0}King Chagall! You
slew the innocent,
and now Eldigan…‖‖

Is there no end
to your baseness?!
<!-- lit: King Chagall, you {neutral} killed many people without guilt, and moreover, even Eldigan…
‖ What a base man! -->
‖

**ChagallCh03:** {font_0}Fool! What do you
know! Die, Sigurd!
<!-- lit: [RUD] Fool! What do you {direct} know! Die, Sigurd!! -->
{wait_press}

#### `ChagallBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ChagallCh03
{font_0}Who are you lot?!
I am Augustria’s king!
Insolent dogs!‖

Curse you… I shall
punish you myself!
<!-- lit: [RUD] Wh… what, you {contempt} lot! I am the king of Augustria! Insolent wretches!
‖ Damn… I will punish you myself! -->
{wait_press}

### Battle Jacobi, Papillon, Dobar and Pisear

#### `JacobiBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jacobi
{font_0}Heh. Taste it—
the Boltblade!
<!-- lit: [wry] Take this! Boltblade! -->
{wait_press}

#### `PapillonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Papillon
{font_0}Heh heh.
The Dragon Knights
will teach you terror!‖

Brace yourself!
<!-- lit: [smug] Learn well the terror of the dragon knightly order; prepare yourself! -->
{wait_press}

#### `DobarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dobar
{font_0}Damn it! Every last
one of you—useless!
<!-- lit: [RUD] Damn it, every single one of them is nothing but useless! -->
{wait_press}

#### `PisearBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pisear
{font_0}Grannvale? Pah!
Let Orgahil’s pirates
show you a fine time!{wait_press}
<!-- lit: What is the Grannvale army! The terror of the Orgahil pirates, I will let you enjoy it to the full! -->

## Deaths

### Death Chagall

#### `DeathQuote/Gen1EnemyNPC/ChagallCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ChagallCh03
{font_0}M-my… Augustria…{pause 200}\
<!-- lit: M… my… Augustria… -->

### Death Dobar

#### `DeathQuote/Gen1EnemyNPC/Dobar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dobar
{font_0}Damn it…{pause 200}\
<!-- lit: Damn it… -->

### Death Eldigan

#### `DeathQuote/Gen1EnemyNPC/EldiganCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh01
{font_0}Forgive me… people
of Augustria…{pause 200}\
<!-- lit: Forgive me, people of Augustria… -->

### Death Jacobi

#### `DeathQuote/Gen1EnemyNPC/Jacobi`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jacobi
{font_0}B-bitter end…{pause 200}\
<!-- lit: B-bitter regret… -->

### Death Papillon

#### `DeathQuote/Gen1EnemyNPC/Papillon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Papillon
{font_0}Ugh… Glory to
Thracia…!{pause 200}\
<!-- lit: [groan]… …Glory be [ARC] to Thracia…! -->

### Death Pisear

#### `DeathQuote/Gen1EnemyNPC/Pisear`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pisear
{font_0}Damn… Orgahil’s
pirates cannot…
lose…{pause 200}\
<!-- lit: Damn… The Orgahil pirates couldn't possibly lose… -->
