# Chapter 1

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Sigurd captured Evans Castle,
but his victory was hollow:‖

there was no sign of Edain.
‖

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}The princess had been carried
off deeper into Verdane.‖

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Verdane, the land of
virgin forests and wild men.‖

Time and again they raided
Grannvale’s frontier,‖

and so were called barbarian.
‖

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

In the reign of the present
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBatu1}{pause 4}{wm_fade_in_portrait WM_PortraitSlot1, [32, 2]}king, the raids ceased.‖

King Batu was a gentle man,
‖

who soothed the burning
ambitions of his sons.‖

And so there was peace
with Grannvale,‖

until the day
Batu himself broke it‖

#### `WorldMap5`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}by ordering his three sons
to invade Grannvale.‖

Driven back into Verdane,
they now wait for Sigurd:‖

At Genoa Castle, the second
son Cimbaeth;{pause 4}{wm_load_portrait WM_PortraitSlot3, PortraitCimbaeth}{wm_fade_in_portrait WM_PortraitSlot3, [184, 58]}‖

{font_0}at Marpha Castle,
the eldest son Munnir{pause 4}{wm_load_portrait WM_PortraitSlot4, PortraitMunnir}{wm_fade_in_portrait WM_PortraitSlot4, [64, 96]}‖

{font_0}and the youngest son Jamke.{pause 4}{wm_load_portrait WM_PortraitSlot5, PortraitJamke}{wm_fade_in_portrait WM_PortraitSlot5, [112, 64]}
‖

And all the while,
lurking in the forest,‖

are the barbarians of Verdane.
‖

#### `WorldMap6`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Where is Edain?
Why did King Batu want war?‖

Sigurd cannot guess.
‖

Before him sprawls the great
forest, dark even at midday.‖

It awaits him—a realm where,
it is said, spirits still abide…‖

## The Opening: Nordion, Evans, Genoa

### Nordion's Border

#### `Opening1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left EldiganCh01
@right Soldier2
**EldiganCh01:** {font_0}Hard duty, soldier.
I trust the border to you.
**Soldier2:** {pause 16}Yes sir, Lord Eldigan!
{wait_press}

### Evans: Eldigan and Sigurd

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right Sigurd
**EldiganCh01:** {font_0}Sigurd. It’s been too long.
Why have you seized Evans?‖

Do you mean to march
on Verdane itself?
**Sigurd:** {pause 16}Eldigan, I am glad you came.
Lady Edain of Yngvi
has been carried off.‖‖

If Verdane will not
return the princess,
I have no choice but to fight.‖

**EldiganCh01:** I see. So that’s how it is.
But if you leave Evans empty,
‖

Augustria’s lords
may grow ambitious…
Very well. I’ll guard your back.\
**Sigurd:** {pause 16}I am in your debt, Eldigan.
When the fighting is done,
let us meet again.‖‖

As in the old days,
I would like to share
a cup of wine with you.‖

**EldiganCh01:** I’ll hold you to it, Sigurd.
May fortune ride with you!
{wait_press}

### Genoa: Cimbaeth and Ayra

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Cimbaeth
@right Ayra
**Cimbaeth:** {font_0}Ayra, you know the deal.
While I’m away,
you hold this castle.‖

Try anything funny,
and the brat’s dead.
‖

@swap left YoungShannan
Ayra, I’ll be all right.
Don’t let them
make you a puppet!\
**Ayra:** {pause 16}Shannan…
‖‖

@swap left Cimbaeth
**Ayra:** Cimbaeth, I keep my promises.
Do not lay your hand on Shannan.
‖

And when this fight is over,
swear to me
you will give the boy back.{wait_press}
**Cimbaeth:** {scroll_all}
Don’t worry. Just retake Evans,
and the brat is all yours.
**Ayra:** {pause 16}Understood.
But if you break your word,
I will hunt you to hell,‖‖

chase you to the pit,
and strike off your head.
Do not forget it!‖

**Cimbaeth:** Oho, I’m shaking!
Such a pretty face
for such a wicked tongue.‖

Still, you’re a terror
with that sword, no lie.
I want you on my side. Rest easy.‖

@swap left YoungShannan
**Ayra:** Wait for me, Shannan.
I won’t be long.
Be patient a little while.‖

**YoungShannan:** Ayra, no!{right}{unload_portrait}{close_box}{pause 12}\
**YoungShannan:**  Don’t go!
{wait_press}

### Cimbaeth Marches

#### `Opening4`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Cimbaeth
{font_0}Heh. Right, you lot, move out!
We’re taking Evans back!
{wait_press}

## Edain Escapes Marpha

### At the Gate

#### `EdainGroupSpawn1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Jamke
@right Edain
**Jamke:** {font_0}Edain,
take the kid and run. Now.
‖

Dawdle, and my brother
Munnir will find you.
**Edain:** {pause 16}Prince Jamke,
will you not come with us?
{wait_press}
**Jamke:** {scroll_all}
My brothers fight dirty,
and I can’t stand it, but…
I can’t betray my father.‖

I’ll go back to Verdane Castle
and try once more to sway him.
**Edain:** {pause 16}Yes. Such a war as this
cannot end too soon.
‖‖

Prince Jamke, all rests on you.
I beg you, persuade King Batu
to end this war.{wait_press}{left}{scroll_all}

@swap left Dew
Edain, come on, let’s go!
‖

This is bad. Really bad.
If they catch me again,
Munnir’ll have my hide!\
@swap right Jamke
Dew, you got caught
because you stole.
You’ve only yourself to blame.‖‖

Edain insisted,
so I let you go with her.
You’ll keep your word, right?‖

**Dew:** I know, I know.
I promised Edain, too.
This time I’m going straight.\
**Jamke:** {pause 16}Good. Then I will say no more.
Now go!
{wait_press}

### Jamke Looks Back

#### `EdainGroupSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Jamke
{font_0}Edain… I want to see you
once more. And when I do…{wait_press}

### Munnir Hears

#### `EdainGroupSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Munnir
What?! Jamke let Edain go
and went back to Verdane?
Ngh… stupid little brother!‖

You lot! Bring back
the woman and the pickpocket.
If they resist, they can die.{wait_press}

## Munnir Rallies His Vanguard

#### `MunnirRallyVanguard`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Munnir
{font_0}What are you doing, dogs?!
Whoever’s ready, ride out,
and don’t stop coming!‖

Keep them off my castle!
{wait_press}

## Ayra Stirs

#### `AyraStartsMoving`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Ayra
{font_0}So it comes at last…
Woe to any man
who comes near me…{wait_press}

## Genoa Taken: Shannan

### Seize Genoa: If Ayra Lives

#### `GenoaSeizedAyraAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, we found a child
locked in the castle cells.
‖

@swap left YoungShannan
…
**Sigurd:** {pause 16}What is it? Why so silent?
Tell me why they held you.
{wait_press}
**YoungShannan:** {scroll_all}
…Aren’t you
one of Cimbaeth’s men?
**Sigurd:** {pause 16}We have beaten Cimbaeth.
You have nothing more to fear.
{wait_press}
**YoungShannan:** {scroll_all}
Really?! Then Ayra
doesn’t have to fight anymore!
‖

They made Ayra fight,
all because of me.
Please! Help Ayra!\
**Sigurd:** {pause 16}That swordswoman… I thought
she had a reason to fight.
So I was right…‖‖

Very well. I will go
and tell her you are safe.
What is your name?‖

**YoungShannan:** Shannan.
…I am Shannan, Prince of Isaach.
**Sigurd:** {pause 16}A prince of Isaach… I see.
‖‖

There must be more to this,
but for now, you are welcome
to travel with us.‖

Be patient a while.
One day you will go home.
{wait_press}{left}{scroll_all}

@swap left YoungOifey
But, Lord Sigurd,
our kingdom is at war
with Isaach this very moment.‖

Shouldn’t the king be told?
**Sigurd:** {pause 16}Oifey, we are at war
with Isaach, it is true.
But a child has no part in it.‖‖

I will keep him in my care,
and when the chance comes,
I will send him home.‖

**YoungOifey:** Yes, my lord. I understand.
‖

{right}{unload_portrait}{close_box}
**YoungOifey:** {pause 64}I knew it. Lord Sigurd
has a kind heart…
{wait_press}

### Seize Genoa: If Ayra Is Dead

#### `GenoaSeizedAyraDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, we found a child
locked in the castle cells.
‖

@swap left YoungShannan
**Sigurd:** Who are you? Your name?
{wait_press}
**YoungShannan:** {scroll_all}
Shannan… Prince of Isaach.
…Aren’t you
one of Cimbaeth’s men?\
**Sigurd:** {pause 16}What, a prince of Isaach?!
…Forgive me. I am Sigurd,
a Holy Knight of Grannvale.‖‖

We have beaten Cimbaeth.
You have nothing to fear now.
‖

**YoungShannan:** Really?! Then Ayra
doesn’t have to fight anymore!
‖

They made Ayra fight,
all because of me.
Please! Help Ayra!\
**Sigurd:** {pause 16}Ayra?! That swordswoman…?
…But she…
{wait_press}
**YoungShannan:** {scroll_all}
No… is she dead?
…Did you kill her?!
**Sigurd:** {pause 16}I am sorry.
I did not know why she fought…
{wait_press}
**YoungShannan:** {scroll_all}
Ayra… oh, Ayra…
‖

@swap left YoungOifey
**Sigurd:** Oifey,
look after the boy
until he is calmer.‖

**YoungOifey:** But, Lord Sigurd,
our kingdom is at war
with Isaach this very moment.‖

Shouldn’t the king be told?
**Sigurd:** {pause 16}Oifey,
we are at war with Isaach, yes.
But a child has no part in it.‖‖

I will keep him in my care,
and when the chance comes,
I will send him home.‖

**YoungOifey:** Yes, my lord. I understand.
‖

{right}{unload_portrait}{close_box}
**YoungOifey:** {pause 64}I knew it. Lord Sigurd
has a kind heart…
{wait_press}

## Ayra Learns of Genoa

### The News

#### `GenoaSeizedAyraResponse`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Ayra
{font_0}What?! Genoa Castle
has fallen to Grannvale?
Ngh… I must save Shannan…{wait_press}

### Ayra Retakes Genoa

#### `AyraDestroysGenoa`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Ayra
{font_0}Shannan is gone?!
Ngh, Grannvale carried him off.
I will not let them live!{wait_press}

## Sigurd and Ayra

#### `SigurdAyraTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Ayra
**Sigurd:** {font_0}Wait, Ayra!
Prince Shannan is safe with us.
You need not fight anymore.\
**Ayra:** {pause 16}What?! You saved Shannan?
Is that true?!
{wait_press}
**Sigurd:** {scroll_all}
Yes. He told me, too,
that you are the sister
of the King of Isaach.‖

You hate Grannvale,
and fight us. I understand.
‖

But surely you must protect
that young prince.
‖

Will you throw your life away
in a fight as pointless as this?
**Ayra:** {pause 16}My royal brother, resolved
to die, bade me guard Shannan,
and I fled to this land.‖‖

It is true. I do not wish
to die for the likes of Verdane.
‖

Until Shannan is grown
and a worthy king,
I cannot die.‖

**Sigurd:** Then sheathe your sword.
‖‖

I also have Crusader blood:
Baldr, the warrior of light.
I will not betray your trust.\
**Ayra:** {pause 16}Very well… I repay my debts.
Such is Isaach’s warrior law.
For a time, my sword is yours.‖‖

But Grannvale is my enemy,
and that has not changed.
‖

Be ready. The day may come
when we cross swords.
‖

**Sigurd:** War is cruel.
Ayra, swordswoman of Isaach,
…I would not be your foe.{wait_press}

## Heirhein Marches

### Elliot

#### `HeirheinSpawn1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right ElliotCh02
{font_0}Heh. Grannvale dares march
on Verdane with few soldiers?
The fools.‖

Now is our hour.
We seize Evans, then sweep
across the border at a stroke!{wait_press}

### The Cross Knight Sees Them

#### `HeirheinSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Soldier2
{font_0}…What’s that?!
Heirhein’s army!
I must warn Lord Eldigan!{wait_press}

## Nordion Rides Out

### The Throne Room

#### `NordionSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right EldiganCh01
{font_0}What? Heirhein’s army
is marching on Evans?!
‖

Hm… So Elliot has moved.
Lachesis,
I trust the castle to you.{left}
@left Lachesis
**EldiganCh01:** ‖

I must go to Sigurd’s aid.
‖

**Lachesis:** Yes, Brother, I understand.
Please, lend Lord Sigurd
your strength.\
**EldiganCh01:** {pause 16}Good! Cross Knights, ride!
Our foe is Prince Elliot
of Heirhein.‖

A petty war, but stay sharp.{wait_press}

### Eldigan Meets Elliot

#### `NordionSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left EldiganCh01
@right ElliotCh02
**EldiganCh01:** {font_0}Elliot… robbing a house
while its master is away?
You shame the name of knight.‖

Take your army and go quietly.
You have no wish to fight me.
**ElliotCh02:** {pause 16}Have you gone mad, Eldigan?!
Do you side with Grannvale?!
{wait_press}
**EldiganCh01:** {scroll_all}
It is you who defy your liege.
Can you not see that?
‖

The King of Augusta,
first among us all,
desires no war with Grannvale.\
**ElliotCh02:** {pause 16}Fool! That dotard’s drivel—
who but you still believes it?
‖‖

The Augustrian League stands
united against Grannvale.
‖

**EldiganCh01:** No, you are wrong!
War with Grannvale would bring
great loss to both sides.‖

Past wars have taught us that.
And it is not we nobles
who suffer.‖

It is only the weak who weep.
That I will not allow.
**ElliotCh02:** {pause 16}Soft as ever. No matter.
You and I were fated
to come to this one day.‖‖

Today we settle it!
All troops, charge!
Our foe is Nordion!‖

Bring me Eldigan’s head!{wait_press}

## Eldigan Withdraws

#### `EldiganRetreat`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right EldiganCh01
{font_0}Elliot has fled?
…No matter. Leave him to it.
Back to the castle, men!{wait_press}

## Marpha Taken: Deirdre

### At the Gate

#### `MarphaSeized1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Deirdre
@right Daire
**Deirdre:** {font_0}No! Please, let me go!
**Daire:** {pause 16}Heh heh, what’s the harm?
Keep me company a bit, eh?
{wait_press}
**Deirdre:** {scroll_all}
I must get back to my village.
Please, let me be.
**Daire:** {pause 16}Shut it!
Keep fussing, and
you’ll be sorry!{wait_press}{left}{scroll_all}

@swap left Sigurd
You there! What are you doing?
Release that girl.
**Daire:** {pause 16}Who the hell are you?!
…Gah! You’re not…
the Holy Knight of Grannvale?!{wait_press}
**Sigurd:** {scroll_all}
If you know that, be off.
I despise men of your sort
above all else.‖

Apologize to her,
and get out of my sight!
**Daire:** {pause 16}R-right, right…
Sorry, missy.
‖‖

Just having a bit of fun.
No hard feelings, eh?
‖

@swap right Deirdre
**Sigurd:** Are you all right? Not hurt?
**Deirdre:** {pause 16}I am unhurt… Thank you,
Lord Sigurd…
{wait_press}
**Sigurd:** {scroll_all}
Oh? You know who I am?
**Deirdre:** {pause 16}Not long ago, in this castle,
I met a lady called Edain…
{wait_press}
**Sigurd:** {scroll_all}
Edain told you about me?
**Deirdre:** {pause 16}Yes. So I knew you at once.
You are just as I imagined…
{wait_press}
**Sigurd:** {scroll_all}
And you… what is your name?
**Deirdre:** {pause 16}…I am sorry.
…I… I must go…
{wait_press}
**Sigurd:** {scroll_all}
Ah, wait! Stay a little longer—
**Deirdre:** {pause 16}…I’m truly sorry.
I was glad to meet you…
{wait_press}
**Sigurd:** {scroll_all}
What? What do you mean?
Wait!
{right}{unload_portrait}{close_box}
**Sigurd:** Ah…{wait_press}

### The Elder of Marpha

#### `MarphaSeized2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianOldMan
@right Sigurd
**CivilianOldMan:** {font_0}Is something amiss,
Sir Sigurd?
**Sigurd:** {pause 16}Ah, you are the town elder!
That woman who ran off
just now: who is she?{wait_press}
**CivilianOldMan:** {scroll_all}
Ah, that girl is Deirdre,
the maiden of the Spirit Wood.\
**Sigurd:** {pause 16}Deirdre… She is beautiful…
{wait_press}
**CivilianOldMan:** {scroll_all}
Oho! So even a man like you
is weak before a fair face.
Smitten at first sight, are we?\
**Sigurd:** {pause 16}Do not tease me, Elder.
But she truly was beautiful.
I would see her once more.{wait_press}
**CivilianOldMan:** {scroll_all}
That will be hard, I fear.
The spirit village keeps
apart from the world,‖

and that girl, what’s more,
bears a fate that forbids her
to join her life with another’s.‖

If she breaks it, so her people
believe, a great calamity
will fall upon the world.‖

Take an old man’s advice.
Have nothing to do with her.
**Sigurd:** {pause 16}No. I put no faith
in such superstition.
What a sad fate that would be…‖

Deirdre…
I will see you once again.{wait_press}

## Verdane Castle: the King and the Priest

### Jamke and His Father

#### `VerdaneSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Jamke
@right Batu1
**Jamke:** After all I’ve said,
you still won’t listen?
‖

My brothers are beaten.
It’s only a matter of time
before the enemy comes here.‖

Their commander, Lord Sigurd,
is no wicked man.
Please, let this war end.\
**Batu1:** {pause 16}But see here, my boy,
I only let Munnir ride out
because Grannvale was coming.‖‖

I never wanted to fight at all.
‖

**Jamke:** And who told you that?
That sorcerer, Sandima.
‖

You and my brothers trust him
too far. He’s fooled you all.
‖

@swap right Sandima
Well, well, Prince Jamke.
You go a little far, surely?
‖

Your Highness has a task:
to lead your men into battle.
‖

It would hardly do
for you to dawdle here.
‖

**Jamke:** Sandima! You…!
@swap right Batu1
Enough, Jamke.
Do as Sandima says.
Take the men and ride out.{wait_press}
**Jamke:** {scroll_all}
Father! …Very well.
…If words won’t move you,
then my mind is made up.‖

But when I win and come back,
Sandima,
I will not let you live!{wait_press}

### Sandima, Batu and Manfroy

#### `VerdaneSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Batu1
@right Sandima
**Batu1:** {font_0}Sandima,
all you have told me
is the truth, is it not?‖

You said Grannvale
had designs on our land…
**Sandima:** {pause 16}Heh. A little late to ask.
I hoped Verdane would serve,
but barbarians you remain.‖‖

Utterly worthless.
And I have no more use for you!‖

From now on, the soldiers
take their orders from me.{wait_press}{play_sfx33 $68}{pause 120}{scroll}

**Batu1:** Wh-what are you doing?! {play_sfx33 $69}{pause 60}Ngh,
{play_sfx33 $91}{pause 10}aaagh!
{wait_press}{clear}

{play_sfx33 $21}{unload_portrait}{close_box}{pause 32}\
**Sandima:** Heh. Old dotard…
‖

{left}{play_sfx2b $E0}{pause 30}{play_song $7A}{pause 64}\
@left PortraitDialogueManfroy
So you have slain King Batu.
And will Verdane’s soldiers
heed you now, Sandima?\
**Sandima:** {pause 16}Ah! Hierophant Manfroy!
Your Grace is here!
Pray, have no fear.‖‖

I shall tell the soldiers
the king has fallen ill.
‖

**Manfroy:** Hm. Very well.
And how go matters here?
Does the plan advance?\
**Sandima:** {pause 16}Forgive me, Your Grace.
Our invasion of Grannvale…
‖‖

A boy called Sigurd
stands in our way,
and the war goes hard with us.‖

**Manfroy:** Hmm…
Then what of the Loptyr blood?
Is Sigyn’s daughter found?\
**Sandima:** {pause 16}That is… not yet…
{wait_press}
**Manfroy:** {scroll_all}
Fool! Then the boy I found
with such pains—
‖

…Sigyn’s son, in Belhalla—
avails us nothing!
‖

Sigyn came of Prince Maera,
brother to the Loptyr emperor.
‖

She, and she alone,
carried the Loptyr blood.
‖

And she broke Maera’s law:
the first of his line
to bear two children.‖

Do you perceive
what this portends?\
**Sandima:** {pause 16}Yes… if those two bloods
should mingle, the dark god
Loptous will rise again…{wait_press}
**Manfroy:** {scroll_all}
Just so. If we heirs of Loptyr
are to walk the world again,
‖

then by any means we must
awaken the dark god.
Sandima, you know this well.‖

For centuries we lived hidden
deep in the Aed Desert,
‖

enduring every hardship,
dreaming of the day
the empire would rise again.‖

And now, at last,
our hour is come.
**Sandima:** {pause 16}Yes, Your Grace!
I will fulfill my charge,
though it cost my life!{wait_press}

## Edain and Jamke

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Jamke
**Edain:** Wait! Prince Jamke!
**Jamke:** {pause 16}Edain, is that you?
{wait_press}
**Edain:** {scroll_all}
You went to sway King Batu.
Why are you fighting now?
What has happened?\
**Jamke:** {pause 16}My old man has changed.
He won’t even listen
to me anymore…‖‖

…It all began
when that sorcerer came,
Sandima, he calls himself.‖

My father and my brothers
all dance to his tune now.
‖

**Edain:** But what good will it do
for you to fight as well?
Please…‖

Come with me to Verdane.
We’ll speak to the king again,
and stop this war.‖

Lord Sigurd has no wish
to conquer your land.
‖

He only fought
to rescue me.
Please, Jamke, I beg you.\
**Jamke:** {pause 16}All right… If you ask it,
I’ll wear the name of traitor.
‖‖

But mind this: no one
lays a finger on my old man.
I want that understood.‖

**Edain:** I understand. That I promise.
Thank you, Jamke.
You really are a good man.\
**Jamke:** {pause 16}Edain…
{wait_press}

## The Spirit Forest: Deirdre

### If Sandima Lives

#### `DeirdreSpawnSandimaAlive`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Deirdre
@right Sigurd
**Deirdre:** Wait… Lord Sigurd…
**Sigurd:** {pause 16}Hm? …Deirdre? …Of course!
This is the Spirit Wood,
where you live.‖‖

I am so glad.
I thought I would never
see you again.‖

**Deirdre:** Sandima, in Verdane Castle,
is a priest of darkness,
wielding terrible dark magic.‖

If you go on, he will
surely kill you.‖

Please, do not go…
**Sigurd:** {pause 16}But I cannot put my men
in any more danger.
I must go myself.{wait_press}
**Deirdre:** {scroll_all}
…I understand.
…Then I will go with you.
**Sigurd:** {pause 16}What…?
{wait_press}
**Deirdre:** {scroll_all}
This is the Silence staff.
If I can overpower
his resistance with my magic,‖

it can seal away his spells.
‖

With it, I will stop
Sandima’s dark magic.
**Sigurd:** {pause 16}…! You have such power…?
But why… why help me?
{wait_press}
**Deirdre:** {scroll_all}
…I tried to forget you.
But I couldn’t…
‖

…What am I to do…
…I do not know myself…
**Sigurd:** {pause 16}Deirdre, I do not know
what it is you fear.
‖‖

But if we feel the same,
there can be nothing to fear.
I… love you…{wait_press}

### If Sandima Is Dead

#### `DeirdreSpawnSandimaDead`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Deirdre
@right Sigurd
**Deirdre:** Wait… Lord Sigurd…
**Sigurd:** {pause 16}Deirdre?! …Of course!
This is the Spirit Wood,
your home.‖‖

I am so glad.
I thought I would never
see you again.‖

**Deirdre:** I heard Sandima was slain.
I was afraid that man
would find me.‖

Sandima was a dark priest.
A hidden cult sent him
to Verdane to find me.\
**Sigurd:** {pause 16}A hidden cult…
…What do you mean?
{wait_press}
**Deirdre:** {scroll_all}
I know little more myself.
My grandmother raised me.
She told me before she died.‖

Somewhere in the world, a cult
worships the dark god Loptous,
‖

and schemes to raise him again,
though he perished long ago.
**Sigurd:** {pause 16}Yes, I have heard
that rumor too.
But why would they seek you?{wait_press}
**Deirdre:** {scroll_all}
My blood holds the dark god,
asleep… They mean to use me
to bring Loptous back.‖

…So I must never be found,
Grandmother told me.
I must keep apart from all…\
**Sigurd:** {pause 16}…I see… So that was it…
That is why you always fled
and kept away from me.{wait_press}
**Deirdre:** {scroll_all}
I was afraid to love you.
…I tried to forget you.
But I couldn’t.‖

…I don’t want to lose you.
…I don’t know what to do…
**Sigurd:** {pause 16}Deirdre… I understand
why you fear your fate.‖‖

But nothing comes
of living in fear.
‖

I will protect you.
Whatever may come,
I will protect you.‖

Deirdre, if we feel the same,
there can be nothing to fear.
‖

Heaven, if our love be sin,
let the wrath fall on me alone!
This I swear!‖

Though I be cut to pieces,
I shall never repent it.
‖

My beloved Deirdre…
Heaven, keep her safe
forevermore!‖

**Deirdre:** Oh, Lord Sigurd…
{wait_press}

## Verdane Taken: Batu's Last Words

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, word has come:
a man who may be King Batu
lies struck down in the palace.‖

He is badly hurt.
They say nothing can be done.
{wait_press}{clear}

{unload_portrait}{close_box}{pause 12}\
@left Batu1
**Sigurd:** King Batu… what happened?!
Stay with me, please.
‖

**Batu1:** Ugh… Sir Sigurd, is it?
…Forgive me, for all of this…
Sandima deceived me.‖

He won my sons over,
he lied to me,
and sought to seize my realm…\
**Sigurd:** {pause 16}King Batu, I know.
Do not strain yourself.
Please, rest now.{wait_press}
**Batu1:** {scroll_all}
No, I am finished.
But before I die,
there is a thing you must hear.‖

The evil stirring in the world
is all the work
of the dark cult.‖

They would break the world
to hasten the return
of the dark god Loptous…‖

That is why Sandima
led us astray, and set us
upon Grannvale.‖

They crawl in every corner
of the world… Sir Sigurd,
be not deceived.‖

Avenge me. Guard my people…
…I trust them… to you,
Sir Sigurd…‖

{close_box}{unload_portrait}
**Sigurd:** King Batu!{pause 48} …How sad.
But this dark cult…
what can it be…{wait_press}

## Talks

### Talk Quan-Finn

#### `QuanFinnTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Quan
@right Finn
**Quan:** {font_0}Finn, this war will run long.
I ask a great deal of you.
I am sorry.\
**Finn:** {pause 16}{font_0}Say no such thing, my lord.
A knight of Leinster goes
wherever his liege commands.{wait_press}
**Quan:** {scroll_all}
{font_0}I see. Thank you.
**Finn:** {pause 16}{font_0}But I am still just a squire,
and of little use, I fear.
{wait_press}
**Quan:** {scroll_all}
{font_0}I see.
Then here is a fine chance.
I will teach you to fight.‖

Finn, take up your lance!
**Finn:** {pause 16}{font_0}Yes, my lord! I am ready!
{wait_press}

### The Cross Knight at the Border

#### `CrossKnightTalk`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Soldier2
{font_0}From here on, please,
leave the border to us.
{wait_press}

### Talk Sigurd-Edain

#### `SigurdEdainTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Edain
**Sigurd:** {font_0}Edain, you are safe!
Thank Heaven!
**Edain:** {pause 16}Lord Sigurd!
You came to rescue me.
‖‖

I am sorry. Because of me,
the people of Chalphy
were put in danger too…‖

**Sigurd:** Think nothing of it.
Everyone will be glad
to know you are safe.‖

There is nothing more to fear.
You should go home.
**Edain:** {pause 16}No, I will stay here.
War wounds so many people.
‖‖

As one who serves Heaven,
I wish to help them.
‖

**Sigurd:** Edain…
They say you took holy orders
rather than become a knight.‖

It must be your kindness
that makes so many love you.
I think I could learn from you.\
**Edain:** {pause 16}No, Lord Sigurd.
‖‖

I took holy orders
to find my lost sister.
That is all…‖

**Sigurd:** You mean Brigid?
I heard she vanished as a child.
‖

So you pray for her,
Edain…
**Edain:** {pause 16}Yes. Come what may,
I must find my sister
and give her holy Yewfelle!{wait_press}

### Talk Midir-Edain

#### `MidirEdainTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Midir
@right Edain
**Midir:** Princess, you are safe!
Oh… I am so glad…!
‖

Forgive me. Were I stronger,
this would never have…
**Edain:** {pause 16}Midir, I am relieved
to see you whole, too.
‖‖

It is all right now.
It was not your fault.
You fought well for me.‖

Midir, from now on,
lend Lord Sigurd your strength.
‖

**Midir:** Yes, of course.
‖

He saved Yngvi Castle
and you, Lady Edain.
I will never forget that debt!{wait_press}

### Talk Azel-Edain

#### `AzelEdainTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Azel
@right Edain
**Azel:** {font_0}Ah, Lady Edain!
You are safe…
**Edain:** {pause 16}Why, Lord Azel!
You fought for Yngvi too,
did you?{wait_press}
**Azel:** {scroll_all}
When I heard
they had carried you off,
I could not sit still,‖

so I came running.
**Edain:** {pause 16}But your brother
is Lord Arvis of Velthomer.
Did he give you leave?{wait_press}
**Azel:** {scroll_all}
No, I came without his leave…
He must be furious.
**Edain:** {pause 16}Why do something so rash?
You always hated war, Azel…
{wait_press}
**Azel:** {scroll_all}
Because…
**Edain:** {pause 16}Hm? …What is it, Azel?
{wait_press}
**Azel:** {scroll_all}
No… it is nothing…
{wait_press}

### Talk Edain-Ethlyn

#### `EdainEthlynTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ethlyn
@right Edain
**Ethlyn:** {font_0}Edain, are you all right?
I heard you were carried off.
I was so worried.\
**Edain:** {pause 16}Ethlyn, you fought for me too.
Thank you… and I’m sorry.
‖‖

It is a poor sort of thanks,
but please accept this staff.
‖

In your hands it will do
more good than in mine.
‖

**Ethlyn:** Why, a Return staff?!
Thank you, Edain.
Now I can help everyone.{wait_press}

### Talk Ayra-Quan

#### `AyraQuanTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Quan
@right Ayra
**Quan:** {font_0}So you are Princess Ayra.
Sigurd has told me about you.
I am Quan of Leinster.\
**Ayra:** {pause 16}{font_0}…Well met.
{wait_press}
**Quan:** {scroll_all}
{font_0}There is one thing I would ask.
Why did Isaach attack
the city of Dahna?‖

Isaach must have known
that to touch that city meant
Grannvale’s vengeance.‖

King Mananan, of all men,
to do a thing so reckless…
I cannot believe it.\
**Ayra:** {pause 16}{font_0}Lord Quan,
you know of my father?!
{wait_press}
**Quan:** {scroll_all}
{font_0}Not myself. But my father
knew King Mananan,
and spoke of him as a fine man.‖

Prince Mallicur, your brother,
is a most able young man,
my father has often said.\
**Ayra:** {pause 16}{font_0}I see… That gladdens me.
‖‖

My father and my brother
are true warriors.‖

Never would they allow
an attack on the defenseless.‖

The raid on Dahna
was the Ribaut chieftain’s
own doing…‖

**Quan:** {font_0}What?! Then why not
plead his case to Grannvale?
‖

If King Mananan told the truth,
Lord Kurth would understand.
**Ayra:** {pause 16}My father thought so too…
‖‖

Learning the truth, my father
slew the Ribaut chieftain.‖

He took the man’s head
to the Grannvale camp,
to make amends.‖

But…
‖

**Quan:** {font_0}But…?
**Ayra:** {pause 16}My father
never came back.
‖‖

When the people of Isaach
learned he had been killed,
they were enraged,‖

and my brother Mallicur
resolved on open war
with Grannvale.‖

**Quan:** {font_0}I cannot believe
that Prince Kurth would refuse
a plea for peace.‖

Does Sigurd know any of this?
**Ayra:** {pause 16}{font_0}No. Do not tell Lord Sigurd.
I would not burden him more.
And my brother is already…{wait_press}
**Quan:** {scroll_all}
{font_0}Prince Mallicur
was ready to die, then…
**Ayra:** {pause 16}My brother said that
while Shannan lives,
Isaach will rise again.‖‖

My task, he said,
is to see Shannan grown…
‖

**Quan:** {font_0}I see… Princess Ayra,
the truth will come out in time.
Until then, be patient.‖

I will help however I can.
**Ayra:** {pause 16}{font_0}Lord Quan, you have my thanks.
{wait_press}

### Talk Dew-Edain

#### `DewEdainTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Dew
@right Edain
**Dew:** {font_0}Hey, Miss Edain!
I’ve got something for you.
Look, I found this staff.‖

No use to me hanging onto it.
**Edain:** {pause 16}Why, Dew, a Warp staff!
Where did you get it?
{wait_press}
**Dew:** {scroll_all}
Uh… um, well…
I just picked it up somewhere!
‖

I bet Heaven dropped it
just for you, Miss Edain!
**Edain:** {pause 16}Oh, Dew… honestly.
But it will help everyone.
Thank you. I’ll treasure it.{wait_press}

## Events

### Lex and the Lake

#### `LexBraveAxe`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Lex
{pause 30}{play_song $8F}{pause 60}{font_0}Damn it!
I dropped my iron axe!
‖

{pause 80}{play_song $90}{pause 60}\
@left Rahna
Is this the axe you dropped,
this axe of gold?
Or is it this axe of silver?\
**Lex:** {pause 16}No, the axe I dropped
wasn’t anything that fine.
Just a plain iron axe.{wait_press}
**Rahna:** {scroll_all}
You are an honest man.
For your reward, I give you
this Brave Axe.‖

Fare you well,
Sir Lex…
**Lex:** {pause 16}!?…
{wait_press}

## Villages and Civilians

### Village 1: Cimbaeth's Raids

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Lord Cimbaeth of Genoa
is a terrible man.
‖

He’s raided this village
again and again.
‖

When King Batu ruled us,
life was peaceful and good…
‖

So the whole village
is glad you’ve come.
{wait_press}

### Village 2: The Sorcerer

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Our king is a kind man.
He would never start
a war on his own.‖

All this is the doing
of that sorcerer,
Sandima.‖

Ever since he came,
life has only grown harder,
‖

and the princes, all but
young Prince Jamke,
do whatever Sandima says.‖

Please, I beg you,
save our country.
{wait_press}

### Village 3: The Hidden Village

#### `Village3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right CivilianOldMan
{font_0}North of this village lies
a deep wood, the Spirit Wood.
‖

Long ago, I lived in a village
hidden deep within that wood.
‖

They say Saint Maera’s line
took refuge there.
‖

Though he was of Loptyr,
the dark god’s own kin,‖

he sided with men,
and so was cast out.‖

In my day, a fair maid, Sigyn,
dwelt there. She alone
carried the Loptyr blood,‖

guarded by the villagers.
‖

But Sigyn grew tired
of dull life in the forest,
broke the law, and left.‖

Years later, she came back.
Sigyn was with child.
‖

She gave birth to a girl,
and died right then and there.
‖

They say the old wisewoman
of the village took the child in.
I wonder what became of her.‖

If she lives, she’d be
seventeen or eighteen now…
{wait_press}

## Battle Quotes

### Battle Cimbaeth

#### `CimbaethBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Cimbaeth
{font_0}Draw on Cimbaeth
the Great? …Fools!
I’ll crack your skulls!{wait_press}

### Battle Ayra

#### `AyraBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ayra
{font_0}For Shannan’s sake,
you must die.
Face my Astra!{wait_press}

### Battle Munnir

#### `MidirMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Midir
**Munnir:** {font_0}You! That bowman!
Tch, I botched it.
So you lived?!\
**Midir:** {pause 16}{font_0}Munnir! Face me!
You, above all,
must pay!{wait_press}

#### `AzelMunnirBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Munnir
@right Azel
**Munnir:** {font_0}And what are you?
Don’t play the man
with me, boy!\
**Azel:** {pause 16}{font_0}So you’re Munnir.
You dare take Edain…
{wait_press}

#### `MunnirBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Munnir
{font_0}Damn it all.
The woman gets away,
my castle’s stormed…‖

Why is life so cruel?!
{wait_press}

### Battle Elliot

#### `ElliotBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ElliotCh02
{font_0}Curse you, Eldigan!
Always the saint!
‖

Now I’ll pay you back
for every old grudge!
{wait_press}

### Battle Jamke

#### `JamkeBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Jamke
{font_0}I have no wish
to kill you.
Leave this land!{wait_press}

### Battle Sandima

#### `DeirdreSandimaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Sandima
{font_0}What?
You are a shaman?
‖

Can it be…
you are Deirdre…
the cursed girl…{wait_press}

#### `JamkeSandimaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Sandima
@right Jamke
**Sandima:** {font_0}Heh heh.
Too late, Jamke.
Your old man is dead.\
**Jamke:** {pause 16}{font_0}Wh-what?!
Sandima! You…
{wait_press}

#### `SandimaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Sandima
{font_0}Heh heh heh.
Learn now the terror
of my dark magic.{wait_press}

## Deaths

### Death Cimbaeth

#### `DeathQuote/Gen1EnemyNPC/Cimbaeth`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Cimbaeth
{font_0}Ow… it hurts…{pause 200}\

### Death Ayra

#### `DeathQuote/Gen1EnemyNPC/Ayra`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ayra
{font_0}Shannan… I’m sorry…{pause 200}\

### Death Elliot

#### `DeathQuote/Gen1EnemyNPC/ElliotCh01`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ElliotCh01
{font_0}Tch… Retreat!
I’ll let you off
lightly today!{pause 200}\

### Death Jamke

#### `DeathQuote/Gen1EnemyNPC/Jamke`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Jamke
{font_0}Father…{wait_press}

### Death Sandima

#### `DeathQuote/Gen1EnemyNPC/Sandima`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Sandima
{font_0}Hierophant Manfroy…
pray… forgive me…{pause 200}\
