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

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}While his troops rested
within the citadel,‖

Sigurd pressed on to keep
his word and return the city.‖

No matter the terms,
Belhalla gave one answer:‖

remain in Augusta
and govern its people.‖

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

Royal officials were sent
to oversee the land,‖

yet within half a year they
grew arrogant and corrupt.‖

The Augustrians chafed
under Grannvale’s yoke.‖

Soon, as Sigurd had feared,
war broke out anew.‖

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}With a fresh army mustered
{pause 12}{wmm [204, 108], WMM_Slot0, WMM_MadinoToAgusti}at Madino Castle,‖

{wm_load_portrait WM_PortraitSlot1, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot1, [122, 4]}{font_0}Chagall marches on {wm_load_portrait WM_PortraitSlot2, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot2, [150, 96]}{pause 4}{font_0}Sigurd
to reclaim his royal capital.‖

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_move_portrait WM_PortraitSlot2, [150, 96]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [152, 94]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [154, 92]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [156, 91]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [158, 90]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [161, 89]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [164, 88]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [167, 87]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [169, 86]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [172, 85]}{pause 2}{wm_move_portrait WM_PortraitSlot2, [174, 84]}{pause 4}{font_0}North of Madino, the infamous
pirates of Orgahil{wm_load_portrait WM_PortraitSlot3, PortraitDobar}{wm_fade_in_portrait WM_PortraitSlot3, [108, 8]}‖

leap for easy plunder
in the roil of war.{wait_press}{wm_fade_out_portrait WM_PortraitSlot3}{scroll}

{font_0}Belhalla’s orders are stark:
hold Augusta to the death.‖

So Sigurd rides out
with a heavy heart,‖

knowing war may make him
betray a friend.‖

{wm_load_portrait WM_PortraitSlot1, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot1, [64, 48]}{font_0}For Eldigan and his army stand
ready in Sylvale Castle.‖

Here, on the northern edge
of fair Augustria,‖

Sigurd faces a battle
to turn the tide of history.{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{scroll}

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
‖

Those curs, squatting at ease
in my own kingdom…
‖

Just you wait.
I’ll make them howl!
‖

Jacobi!
Is the swordsman Jacobi here?!
‖

{left}
@left Jacobi
You want me…?
**ChagallCh03:** {pause 16}The hour has come to see
your blade. Hold this castle.
{wait_press}
**Jacobi:** {scroll_all}
Done. Dull work, but gold is gold.
They shall learn in full the dread
of this Boltblade.\
**ChagallCh03:** {pause 16}Well said! I count on you,
Jacobi.
‖‖

{left}{close_box}{unload_portrait}
**ChagallCh03:** {pause 16}That leaves Eldigan at Sylvale.
What will the wretch do…{wait_press}

### Sylvale: Eldigan Hears

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Soldier2
@right EldiganCh01
**Soldier2:** {font_0}Lord Eldigan, grave news!
Madino has raised its host!
**EldiganCh01:** {pause 16}What—His Majesty?!
Curse it… what rash folly!
When our return was so near…‖‖

Ngh… I cannot raise my sword
against Sigurd.
What on earth am I to do…{wait_press}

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
**Brigid:** {pause 16}Hold your tongue, Dobar!
Play the petty cutpurse,
and you’ll answer to me!‖‖

I’ve a code, and cheap work
like that has no part in it.
‖

Orgahil’s pirates won their name
as honest thieves.
Don’t shame that name!{wait_press}

### Orgahil: Dobar and Pisear

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Dobar
@right Pisear
**Dobar:** {font_0}Damn it! All that plunder,
and we watch with empty hands?!
{pause 8}The boss is too soft!\
**Pisear:** {pause 16}Easy, Dobar.
I’ve got a plan.
‖‖

That woman’s not the old boss’s
real daughter, you know.
‖

He picked her up as a brat
and raised her on this island.
‖

She knows nothing of it,
and thinks she holds his seat.
No need to mind her.‖

We’ll help ourselves to the loot.
{wait_press}

### Augusta: Sigurd Leaves Deirdre

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, terrible news!
King Chagall’s army
has the castle besieged!\
**Sigurd:** {pause 16}What—madness…
When our own return is so near,
why must we fight?‖‖

What is Eldigan doing…
‖

**YoungOifey:** And in this tumult, even
Orgahil’s pirates are moving!
**Sigurd:** {pause 16}I see… There is no help
for it. Let us ride out.
{wait_press}{left}{scroll_all}

@swap left Deirdre
Dearest… is it war again?
**Sigurd:** {pause 16}It is, Deirdre.
Forgive me, but this time
I cannot take you with me.‖‖

Seliph is newly born.
We cannot leave him behind.
‖

**Deirdre:** Yes…
**Sigurd:** {pause 16}Do not look so worried.
I will soon return. I promise.
‖‖

Shannan, I trust them to you.
Keep Deirdre and Seliph safe.
‖

@swap left YoungShannan
Yeah! Leave it to me!
I’ll keep Deirdre safe,
so don’t worry, Sigurd—go!\
**Sigurd:** {pause 16}Ha ha. Never short of spirit,
are you, Shannan?
‖‖

@swap left Deirdre
**Sigurd:** Deirdre, that should ease
your mind a little.‖

Have no fear.
This is not our last goodbye.
‖

**Deirdre:** Lord Sigurd…
{wait_press}

## Dew at the Bragi Tower

### Dew Looks Around

#### `DewBragiTower1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Dew
{font_0}Whoa! The Tower of Bragi!
Heh, my thief’s soul is itching.
Wonder what’s hiding in here…{wait_press}

### The Voice

#### `DewBragiTower2`
<!-- box: DIALOGUE (232px, 3 rows) -->

{left}{open_box}{font_0}Hmm, nothing here…
What about over there…
‖

…No good. Nothing at all…
{right}{pause 16}{open_box}…Who are you…
{wait_press}{left}{scroll_all}

Huh…?
{right}{pause 16}…What business brings you
to Bragi’s Tower…
{wait_press}{left}{scroll_all}

I’ll pretend I didn’t hear…
{right}{pause 16}…None who trespass on holy
ground go unpunished. Begone!
{wait_press}{left}{scroll_all}

Eek! Pardon me—
please forgive me!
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
{wait_press}

## Madino Taken: Claude, Deirdre and Manfroy

### Seize Madino: Chagall Is Not in the Castle

#### `MadinoSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd,
there’s no sign of King Chagall.
**Sigurd:** {pause 12}I see…{pause 8} Most likely
he has fled to Sylvale,
where Eldigan waits.‖‖

His Cross Knights are
Augustria’s last strength.
‖

If only he would sheathe
his sword and leave it there…
{wait_press}

### Seize Madino: Claude Arrives

#### `MadinoSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd,
Father Claude of Edda has come.
**Sigurd:** {pause 16}What—Father Claude?
Show him in at once.
{wait_press}{left}{scroll_all}

@swap left Claude
Lord Sigurd, it has been long.
I bring grave tidings—
a dark turn at home.\
**Sigurd:** {pause 16}Father Claude,
what has happened?
{wait_press}{play_sfx2b $E0}{pause 30}{play_song $69}\
**Claude:** {scroll_all}
Prince Kurth was slain
on his way home from the war,
by a hand unknown.\
**Sigurd:** {pause 16}What?! It cannot be…
Who would murder Lord Kurth?!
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
**Sigurd:** {pause 16}Wh-what?! That is madness!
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
**Sigurd:** {pause 16}The prince trusted my father
above all men! What could he
gain by the prince’s death?‖‖

Should suspicion not fall
on the prince’s foes,
Dukes Reptor and Lombard?‖

**Claude:** I think so too.
But we have no proof.
‖

And Reptor’s faction now
holds the royal court.
**Sigurd:** {pause 16}What of Lord Arvis, the king’s
closest counselor?
{wait_press}
**Claude:** {scroll_all}
His mind I cannot fathom.
I think he bears you no malice,
but whether he is an ally…\
**Sigurd:** {pause 16}I see… I fear for my father.
‖‖

I would ride home this hour,
but His Majesty bade me hold
this land, and so I cannot.‖

Father Claude,
what am I to do?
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
@swap right Tailtiu
Father Claude, come on!
Enough talk, let’s go!
I’m bored stiff!{wait_press}{left}{scroll_all}

@swap left Sigurd
What—you are Tailtiu
of House Frisia. Why do you
travel with Father Claude?\
**Tailtiu:** {pause 16}Well, he can’t go alone, can he?
I’m here to protect him!
{wait_press}
**Sigurd:** {scroll_all}
But you are Duke Reptor’s
daughter…
**Tailtiu:** {pause 16}All that talk’s too hard for me.
I just love Father Claude!
‖‖

@swap right Claude
Dear me… this child is a trial.
In any case, once I know
the truth, I shall join your host.‖

Let us return home together.
‖

**Sigurd:** Understood, Father Claude.
I place my trust in you.
{wait_press}

### Seize Madino: Deirdre and Shannan

#### `MadinoSeized3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right YoungShannan
**Deirdre:** {font_0}Shannan, word has come that
Lord Sigurd took Madino Castle.
I am going to see him awhile.\
**YoungShannan:** {pause 16}No, Deirdre!
It’s still dangerous out there.
And what about Seliph?{wait_press}
**Deirdre:** {scroll_all}
That is why I ask you
to watch over him for me.
**YoungShannan:** {pause 16}No way!
Minding babies
is no job for a man!{wait_press}
**Deirdre:** {scroll_all}
Please. I will be back soon.
Shannan, please…
**YoungShannan:** {pause 16}Tch, all right.
Go on, then.
But come right back, hear?{wait_press}
**Deirdre:** {scroll_all}
Thank you, Shannan.
Forgive me, Seliph.
I will be home soon.{wait_press}

### Seize Madino: Manfroy

#### `MadinoSeized4`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Deirdre
@right PortraitDialogueManfroy
{font_0}…At last I have found you…
…daughter of Sigyn…
{wait_press}
**Deirdre:** {scroll_all}
Who… who are you?
How do you know
my mother’s name…\
**Manfroy:** {pause 16}Heh heh.
This hour you are born anew…
‖‖

By my dark art you shall lose
all memory, and become
the wife of a certain man…‖

Such is your doom.
Yield to it…
‖

**Deirdre:** What are you doing?! Stop!
Ah… Lord… Sigurd…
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
**EldiganCh01:** {pause 16}Your Majesty…{pause 8} you go so far?!
{wait_press}
**ChagallCh03:** {scroll_all}
What, you dare take offense?
‖

You forget all my father
gave you, you stall and shirk—
and you would be a knight?!\
**EldiganCh01:** {pause 16}Words avail nothing now, I see.
Very well.
Your Majesty, we ride out.‖‖

I too am a proud Holy Knight
of Augustria. If we must perish,
let us perish fighting.‖

Your Majesty,
I trust the rest to you.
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
**EldiganCh01:** …{pause 8}Sigurd,
forgive me. Say no more.
‖‖

All that remains is to fight
as knights, without shame.
‖

Come, Sigurd!
Can you break my demon sword
Mystletainn?!{wait_press}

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
**EldiganCh01:** Lachesis…{pause 8} don’t weep so.
No other path remains to us.
‖‖

Should King Chagall fall,
Augustria perishes with him.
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
**EldiganCh01:** {pause 16}…{pause 8}Very well,{pause 8} Lachesis.
I will try to move him again.
‖‖

If a knight must stake his life,
better for a friend than
in a war he hates.‖

Lachesis…
Take this sword as yours.
‖

**Lachesis:** The Earth Sword?!
…Brother! You cannot mean—
**EldiganCh01:** {pause 16}Should ill befall me,
keep it to remember me by.
Do not die, Lachesis!{wait_press}
**Lachesis:** {scroll_all}
{right}{close_box}{unload_portrait}
**Lachesis:** Ah, wait! Brother Eld!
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
**ChagallCh03:** {pause 12}Eldigan,{pause 8} you wretch!
Crawl back now to spout this?!
{pause 8}You were in league with them!‖‖

Guards,{pause 8} seize that traitor!
Strike off his head and set it
for all to see!‖

**EldiganCh01:** In vain after all… A pity,
but Augustria’s day is done…
**ChagallCh03:** {pause 16}Heh. The fool has given up,
has he? No matter.
Cut him down where he stands.{wait_press}
**EldiganCh01:** {scroll_all}
Lachesis…!
{wait_press}

## Eldigan Falls

#### `EldiganDeathSigurdResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}Why…{pause 8} why did Eldigan
have to be slain…
{pause 8}What am I fighting for?\
**YoungOifey:** {pause 16}Lord Sigurd, please—
do not blame yourself.
‖‖

Honor Lord Eldigan’s last wish:
bring peace back to Augustria’s
people, as soon as we can.{wait_press}

## Thracia's Dragon Knights

### Chagall and Travant

#### `ThraciaSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right YoungTravant
**ChagallCh03:** {font_0}Travant,
your Dragon Knights are ready?
**YoungTravant:** {pause 8}Have no fear. We earn
the gold you paid us.
{wait_press}
**ChagallCh03:** {scroll_all}
Hmph. Sellswords who fight
for coin serve far better than
dull, unwilling vassals!‖

See you do not fail me!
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

## Travant Leaves

#### `TravantLeave`
<!-- box: DIALOGUE / DIALOGUE_WITH_BG (232px, 3 rows) -->

@right YoungTravant
{font_0}Tch.{pause 8} So Papillon botched it.
Time to pull back. I will not
share Augustria’s grave.‖

Farewell,{pause 8} foolish King Chagall.
{wait_press}

## Sylvale Taken

#### `SylvaleSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}Eldigan…
**YoungOifey:** {pause 16}Lord Sigurd,
please, don’t lose heart.
‖‖

And forgive me at such an hour,
but Shannan has ridden here
from Augusta Castle.‖

He says he has something
he must tell you, my lord…
{wait_press}
**Sigurd:** {scroll_all}
Shannan…?
@swap right YoungShannan
Sigurd, I’m sorry… so sorry.
{wait_press}
**Sigurd:** {scroll_all}
What is it? Tears tell me
nothing. What has happened?
**YoungShannan:** {pause 16}Deirdre went out and hasn’t
come back. She said she was
going to see you, and…‖‖

I’m sorry. I promised
I’d keep her safe…
‖

**Sigurd:** What—Deirdre?!
Then Seliph…
…what of my son?\
**YoungShannan:** {pause 16}I kept Seliph safe.
{pause 32}Look, he’s right here.
But Deirdre…{wait_press}
**Sigurd:** {scroll_all}
…I see. I understand.
Shannan, it is not your fault.
Fret no more. I will find her.\
**YoungShannan:** {pause 16}But if I’d tried harder to stop
her… I’m sorry, Sigurd.
{wait_press}
**Sigurd:** {scroll_all}
{right}{unload_portrait}{close_box}
**Sigurd:** {pause 64}Deirdre… where can you be…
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
**Claude:** {pause 16}Yes, yes, Tailtiu, I am coming.
My prayer to Bragi has laid
bare the whole truth.‖‖

It was just as I had thought.
‖

And what is more, I found
the lost holy relic—
the Valkyrie staff.‖

Come, look upon this.
‖

**Tailtiu:** What’s that dirty stick?
**Claude:** {pause 16}…Tailtiu,
Heaven will punish such talk.
‖‖

This is a magic staff
with power to call the dead
back to life.‖

Only I, of Saint Bragi’s
blood, may wield it.
‖

**Tailtiu:** Hmm…
Then could it bring back
Grandmama? I loved her so.\
**Claude:** {pause 16}Alas, it does not work so.
Many bounds constrain it;
it cannot serve just anyone.‖‖

Every mortal is born
with a life force
called Aegir…‖

**Tailtiu:** Mm, yes… Father, your talk’s
so hard I can’t help yawning!
‖

Never mind all that—
let’s just run!
**Claude:** {pause 16}Yes, quite right. Let us flee.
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
**Brigid:** {pause 16}Dobar! This is all because
you lot raided villages
behind my back!‖‖

I won’t forgive a single one
of you!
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
**Brigid:** {pause 16}Wh-what… No, that’s…
{wait_press}
**Dobar:** {scroll_all}
Either way, we’ve no more use
for you. Time to die!
**Brigid:** {pause 16}Damn you!
Think I’ll go down that easy?!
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

**Pisear:** Right—consider it done!
{wait_press}

#### `OrgahilSpawn3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Pisear
{font_0}Right, drop the bridge!
Augustria is ours!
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
**YoungOifey:** {pause 16}Yes, Lord Sigurd.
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
**YoungOifey:** {pause 16}Lord Sigurd… The fighting had
only just ended, and we were
about to seek Lady Deirdre…{wait_press}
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
**YoungOifey:** {pause 16}Lord Sigurd…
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
**Sigurd:** {pause 16}…Queen Rahna of Silesse?
‖‖

Betrayed by my own homeland,
and Silesse would save me?‖

**Manya1:** Lord Sigurd,{pause 8} there is no time.
Grannvale’s pursuit will soon
be upon you.‖‖

Our Pegasus Knights shall bear
you over the sea to Silesse.
{wait_press}

## Talks

### The Blockade Commander at Sylvale

#### `SylvaleCommanderTalk`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Soldier2
{font_0}By Lord Eldigan’s order,
we take no part in this fight.
Be gone at once!{wait_press}

### Talk Lex-Ayra

#### `LexAyraTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lex
@right Ayra
**Lex:** {font_0}Hey, Ayra.
**Ayra:** {pause 16}{font_0}Lex… What business have you?
{wait_press}
**Lex:** {scroll_all}
{font_0}Tch. Cold as ever, aren’t you.
**Ayra:** {pause 16}I am busy.
If you want nothing, I go.
{wait_press}
**Lex:** {scroll_all}
{font_0}Hold on. I came by a prize,
and thought I’d give it to you.
**Ayra:** {pause 16}{font_0}Save gifts for other women.
I have no use for such things.
{wait_press}
**Lex:** {scroll_all}
{font_0}Heh. Not even this?
**Ayra:** {pause 16}{font_0}Hm? …Ah! That is…
{wait_press}
**Lex:** {scroll_all}
{font_0}The famed Brave Sword.
You’ve heard the name, surely.
**Ayra:** {pause 16}{font_0}This is the Brave Sword…
What a fair blade…
{wait_press}
**Lex:** {scroll_all}
Looks like it suits you.
Well, take it—catch!
**Ayra:** {pause 16}{font_0}Ah—wait, Lex!
‖‖

{left}{close_box}{unload_portrait}
**Ayra:** {pause 16}{font_0}Lex…
{wait_press}

### Talk Chulainn-Ayra

#### `ChulainnAyraTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Chulainn
@right Ayra
**Chulainn:** {font_0}Ayra. Take this sword.
**Ayra:** {pause 16}The Brave Sword?
Why give it to me, when you
might use it yourself?{wait_press}
**Chulainn:** {scroll_all}
Hard fighting lies ahead.
A swordswoman of your stripe
cannot carry too many blades.‖

Guard your life with it.
I may not always stand near
to shield you.\
**Ayra:** {pause 16}Chulainn… thank you.
I shall keep it with care.
{wait_press}

### Talk Claude-Sigurd

#### `ClaudeSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Claude
@right Sigurd
**Claude:** {font_0}Lord Sigurd! At last we meet.
**Sigurd:** {pause 16}{font_0}Father Claude! You are safe!
I heard pirates set upon you,
and feared the worst.{wait_press}
**Claude:** {scroll_all}
{font_0}Yes. Thanks to Tailtiu,
we came through alive.
‖

More than that, Sir Sigurd—
my prayer to Bragi succeeded.
**Sigurd:** {play_sfx2b $E1}{pause 16}Then you know the truth?!
{wait_press}{play_song $69}\
**Claude:** {scroll_all}
{font_0}Yes. It was Lord Reptor’s plot.
He used Lombard
to slay Prince Kurth,‖

and smeared the crime upon
your father, Lord Byron.
**Sigurd:** {pause 16}{font_0}Just as I feared!
{wait_press}
**Claude:** {scroll_all}
{font_0}More still—it was Lord
Reptor’s hand that slew
King Mananan of Isaach.‖

Fearing he would lose his
pretext to conquer Isaach,
he had him killed in secret.\
**Sigurd:** {pause 16}{font_0}So that was it…
All of it, Reptor’s doing…
{wait_press}
**Claude:** {scroll_all}
{font_0}No, not his ambition alone.
Behind him, something truly
dreadful stirs in the dark.‖

An evil will so deep that even
Bragi cannot see through it…
**Sigurd:** {pause 16}An evil will…
Can it be the dark cult?
And what of my lord father?!{wait_press}
**Claude:** {scroll_all}
He does not seem to be dead,
but the thread of his life
is worn thin, near to snapping…\
**Sigurd:** {pause 16}Father… no…
{wait_press}
**Claude:** {scroll_all}
I shall hasten to Belhalla
and tell His Majesty the truth.
‖

Wait here, Sir Sigurd.
You must do nothing rash.
**Sigurd:** {pause 16}{font_0}Yes, I understand.
‖‖

Father Claude, I beg you,
clear the stain
from my father’s name.‖

**Claude:** {font_0}I shall. All is as Heaven wills…
{wait_press}

### Talk Ethlyn-Quan

#### `EthlynQuanTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ethlyn
@right Quan
**Ethlyn:** {font_0}Quan…
I must ask your forgiveness…
**Quan:** {pause 16}{font_0}Hm? What is it, Ethlyn?
Why so grave a face?
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}This…
**Quan:** {pause 16}{font_0}Hm?!
Why—this is Gae Bolg!
How came you by it…{wait_press}
**Ethlyn:** {scroll_all}
{font_0}Your father gave it to me
to keep, and to give to you
if the fighting grew fierce.\
**Quan:** {pause 16}{font_0}I see. This lance will aid us
greatly. But why keep silent
until now?{wait_press}
**Ethlyn:** {scroll_all}
{font_0}Because your father told me
the old tale of this lance…
Forgive me…\
**Quan:** {pause 16}{font_0}…The sad tale of Gae Bolg…
But I do not believe it.
It is only a legend.{wait_press}
**Ethlyn:** {scroll_all}
{font_0}But…
**Quan:** {pause 16}{font_0}Ethlyn, trust in me.
Victory is near. Then we go
home to Leinster together.‖‖

We cannot leave little Altena
alone forever, after all.
‖

**Ethlyn:** {font_0}Yes… But, Quan—
come what may, we shall
never be parted, shall we…\
**Quan:** {pause 16}{font_0}You are thinking of Deirdre…
Have no fear.
She will soon be found.{wait_press}
**Ethlyn:** {scroll_all}
{font_0}Yes… I wish to believe so…
But…
**Quan:** {pause 16}{font_0}Ethlyn? You are weeping.
Have you some dark feeling?
{wait_press}
**Ethlyn:** {scroll_all}
{font_0}I feel as though those two
shall never meet again…
‖

They loved each other so.
Why, Quan… why…
**Quan:** {pause 16}{font_0}Ethlyn…
{wait_press}

### Talk Sigurd-Brigid

#### `SigurdBrigidTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Brigid
**Sigurd:** Are you unhurt, Brigid?
**Brigid:** {pause 16}{font_0}Who are you?!
How do you know my name?
{wait_press}
**Sigurd:** {scroll_all}
Word from the villages says
Orgahil’s pirate chief shielded
those who had no strength.‖

That is you, is it not?
**Brigid:** {pause 16}{font_0}I see…
Sigurd of Grannvale.
So be it. Kill me if you will.{wait_press}
**Sigurd:** {scroll_all}
{font_0}Ha ha. You mistake me.
I came here to welcome you
to our ranks.‖

What say you—will you ride
with us? We have need
of your strength.\
**Brigid:** {pause 16}You would take in one like me?
{wait_press}
**Sigurd:** {scroll_all}
{font_0}I would. I have need of you.
**Brigid:** {pause 16}{font_0}Lord Sigurd…
A strange man you are…
{wait_press}

### Talk Midir-Brigid

#### `MidirBrigidTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Midir
@right Brigid
**Midir:** {font_0}Lady Edain…?
**Brigid:** {pause 16}{font_0}Hm? Who are you?
I do not know you.
{wait_press}
**Midir:** {scroll_all}
{font_0}Then you are not Lady Edain…
But how can this be…
**Brigid:** {pause 16}Strange fellow.
What are you muttering?
{wait_press}
**Midir:** {scroll_all}
{font_0}Your name…?
**Brigid:** {pause 16}{font_0}Brigid, yet…
{wait_press}
**Midir:** {scroll_all}
{font_0}Brigid… how fair you are…
**Brigid:** {pause 16}{font_0}Wh-what?! Do you mock me?!
{wait_press}
**Midir:** {scroll_all}
{font_0}Fairer even than Lady Edain…
I cannot believe it…
**Brigid:** {pause 16}{font_0}I-I’m leaving now…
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
**Brigid:** {pause 16}How do you know my name?
And your face—just like mine.
‖‖

…Edain…
I feel I’ve heard that name…
‖

**Edain:** I am your twin sister.
When you were five, pirates
carried you away.‖

I have searched for you
all these years.
**Brigid:** {pause 16}I can’t just take your word.
Have you any proof?
{wait_press}
**Edain:** {scroll_all}
Then pray draw this bow.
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

**Edain:** Thank Heaven—you remember!
That is our house’s
holy bow, Yewfelle.‖

They say a holy weapon heeds
only one of the direct line.
‖

In our house, Sister Brigid,
that is you alone.
What better proof could be?\
**Brigid:** {pause 16}Edain…
Let me see your face…
Is Father well?‖‖

And our brother… Andre…?
‖

**Edain:** I have so much to tell you…
Sister…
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

### Village 4: If Sylvale Is Seized

#### `Village4SylvaleSeized`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Ah… my sweetheart was
slain in this war…
‖

This is all Grannvale’s—no!
It is King Chagall’s doing!
{wait_press}

### Village (Defense): A Townswoman

#### `VillageDefense`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianWoman
{font_0}Oh, good of you to come.
Drink this magic draught.
It’ll toughen you up a little.{wait_press}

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
{wait_press}

## Battle Quotes

### Battle Eldigan

#### `LachesisEldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
{font_0}No, Lachesis!
I will not fight you!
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
**Sigurd:** {pause 16}{font_0}W-wait! Eldigan!
{wait_press}

#### `EldiganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right EldiganCh01
{font_0}Would you feed my
demon sword,
Mystletainn?‖

If you would live,
come no nearer!
{wait_press}

### Battle Brigid-Dobar

#### `BrigidDobarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Dobar
@right Brigid
**Dobar:** {font_0}Still breathing?
Stubborn wench!
**Brigid:** {pause 16}{font_0}Dobar! You alone
I’ll never forgive!
{wait_press}

### Battle Chagall

#### `LachesisChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Lachesis
**ChagallCh03:** {font_0}Heh heh. Too late.
Eldigan is no more.
**Lachesis:** {pause 16}{font_0}My brother… by your
hand… Unforgivable…
{wait_press}

#### `SigurdChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Sigurd
**ChagallCh03:** {font_0}Sigurd, you cur!
How dare you make
a fool of me!\
**Sigurd:** {pause 16}{font_0}King Chagall! You
slew the innocent,
and now Eldigan…‖‖

Is there no end
to your baseness?!
‖

**ChagallCh03:** {font_0}Fool! What do you
know! Die, Sigurd!
{wait_press}

#### `ChagallBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ChagallCh03
{font_0}Who are you lot?!
I am Augustria’s king!
Insolent dogs!‖

Curse you… I shall
punish you myself!
{wait_press}

### Battle Jacobi, Papillon, Dobar and Pisear

#### `JacobiBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jacobi
{font_0}Heh. Taste it—
the Boltblade!
{wait_press}

#### `PapillonBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Papillon
{font_0}Heh heh.
The Dragon Knights
will teach you terror!‖

Brace yourself!
{wait_press}

#### `DobarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dobar
{font_0}Damn it! Every last
one of you—useless!
{wait_press}

#### `PisearBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pisear
{font_0}Grannvale? Pah!
Let Orgahil’s pirates
show you a fine time!{wait_press}

## Deaths

### Death Chagall

#### `DeathQuote/Gen1EnemyNPC/ChagallCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ChagallCh03
{font_0}M-my… Augustria…{pause 200}\

### Death Dobar

#### `DeathQuote/Gen1EnemyNPC/Dobar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dobar
{font_0}Damn it…{pause 200}\

### Death Eldigan

#### `DeathQuote/Gen1EnemyNPC/EldiganCh03`
<!-- box: battle/death quote (160px, 3 rows) -->

@right EldiganCh01
{font_0}Forgive me… people
of Augustria…{pause 200}\

### Death Jacobi

#### `DeathQuote/Gen1EnemyNPC/Jacobi`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jacobi
{font_0}B-bitter end…{pause 200}\

### Death Papillon

#### `DeathQuote/Gen1EnemyNPC/Papillon`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Papillon
{font_0}Ugh… Glory to
Thracia…!{pause 200}\

### Death Pisear

#### `DeathQuote/Gen1EnemyNPC/Pisear`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pisear
{font_0}Damn… Orgahil’s
pirates cannot…
lose…{pause 200}\
