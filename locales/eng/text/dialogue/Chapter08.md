# Chapter 8

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}The Thracian Peninsula
has two faces.{wait_press}{wm_highlight WMH_Munster}{scroll}

In the north, small kingdoms
share the broad grasslands;{wm_clear_highlight}‖

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

in the south, among steep peaks
{wm_highlight WMH_Thracia}and barren soil, lies Thracia,‖

the kingdom famed
for its dragon knights.‖

Thracia, savage in valor,
{wait_press}{wm_clear_highlight}{scroll}

{wmm [148, 100], WMM_Slot6, WMM_ThraciaToMunster}has struck again and again
at the fertile north,{wait_press}{clear_wmm WMM_Slot6}{scroll}

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wmm [132, 28], WMM_Slot0, WMM_LeinsterCh08}{font_0}but the royal house of Leinster
has thrown it back each time.‖

It crushed Leinster in Aed,
{clear_wmm WMM_Slot0}{font_0}and its dream seemed won,‖

{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot1, [72, 48]}{font_0}but Prince Bloom of Frisia
took it with a great host,‖

and North Thracia it became,
ruled by the Empire.{wm_fade_out_portrait WM_PortraitSlot1}‖

{font_0}Ten years and more went by.
Even ambitious King Travant‖

could lift no hand
against the Empire’s might,‖

and a strange peace held.
‖

But when the Liberation Army
took Ulster, the royal city,‖

it upset the delicate balance
of the land.‖

{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [64, 8]}{pause 2}{wmm [108, 92], WMM_Slot0, WMM_UlsterCh08}{pause 4}{font_0}Ulster Castle and Leinster
{pause 4}{wmm [132, 28], WMM_Slot6, WMM_LeinsterCh08}{pause 4}{font_0}were held by Seliph’s army;{pause 4}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot2, [192, 24]}{pause 2}{wmm [188, 20], WMM_Slot0, WMM_Connacht}{font_0}in Connacht, King Bloom,
who fled Ulster, raised men;{clear_wmm WMM_Slot0}‖

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot3, [128, 40]}{pause 2}{wmm [172, 68], WMM_Slot0, WMM_Munster}{font_0}in Munster, Princess Ishtar,
called the Thunder Goddess,{clear_wmm WMM_Slot0}‖

{font_0}stood guard against Thracia;
‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot4, [184, 96]}{pause 2}{wmm [164, 116], WMM_Slot0, WMM_Meath}{font_0}and in Meath, Thracia’s own,
King Travant,{clear_wmm WMM_Slot0}‖

with Maikov at the front line,
kept an eerie silence.‖

The people had but one wish:
‖

that this land might return
to Leinster’s royal house.‖

And the curtain rose on war.
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{scroll}

## The Opening

### Connacht: Bloom and Banba

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bloom
@right Banba
**Bloom:** {font_0}Curse those rebel dogs,
strutting like conquerors!
‖

Banba, even you three ran home?
I thought better of you.
**Banba:** {pause 16}Yes, my lord. I have no excuse.
But you need worry no longer.
‖‖

Even now, General Muhano’s
legions march on Ulster,
‖

and General Ove’s knights
ride for Leinster.
We three ride out this very hour.‖

**Bloom:** Good… I count on you.
And what of King Travant?
Has Thracia sent no relief yet?\
**Banba:** {pause 16}None, my lord. We have asked
again and again, but…
{wait_press}
**Bloom:** {scroll_all}
Hmph… The cur.
What game is he playing?
**Banba:** {pause 16}King Travant is ambitious.
I think it unwise to trust him…
{wait_press}
**Bloom:** {scroll_all}
True enough.
We need no help from him
to crush the rebels.‖

Banba, Fotla, Eriu, ride out!
This time, bring me their heads!
**Banba:** {pause 16}Yes, my lord! Without fail!
{wait_press}

### Munster: Ced and a Civilian

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** Lord {child_name Ced}, how much longer
till Munster is ours again?
‖

King Bloom has ground us down.
We can’t bear any more!
**Ced:** {pause 16}You must not give up hope.
Lord Seliph’s Liberation Army
is nearly at our gates.‖‖

Tell everyone to hold on
a little longer.
‖

Freedom will come. I swear it.
Please, believe me!
{wait_press}

### Meath: Travant and Arion

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Travant
**Arion:** Father, King Bloom
has sent to beg our aid.
‖

It seems the Empire has lost
Leinster and Ulster both
to the rebels.\
**Travant:** {pause 16}This Seliph, they call him.
Sigurd’s whelp…
‖‖

So hard pressed by a mere child?
Bloom is in his dotage.
Arion, leave them be.‖

Set Empire against rebel.
When both are spent,
Thracia strikes.‖

**Arion:** As I feared…
I thought it might be so.
Father, you still cannot forget…\
**Travant:** {pause 16}Forget it? Never!
‖‖

I buried Leinster’s knights
in the desert. The peninsula
was mine at last, I thought,‖

and then that dog Bloom stole it.
That fury burns in me still.
‖

**Arion:** We have not the strength
to face Grannvale head-on.
…I know your heart, Father.\
**Travant:** {pause 16}One peninsula: our dearest wish.
To save our people from want,
we must have the fertile north.‖‖

Men called us hyenas.
‖

Yet still we sold our spears
in other kingdoms’ wars. We had
no other way to live.‖

Arion, I have borne it long.
But now is the hour to rise.
‖

Know that Thracia’s fate
rides on this one battle.
‖

**Arion:** Yes, Father…
{wait_press}

### Ulster: Lewyn and Seliph

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, I smell a storm coming.
Are Leinster’s defenses sound?
**Seliph:** {pause 16}I cannot say they are enough.
Should we send it aid?
{wait_press}
**OldLewyn:** {scroll_all}
Hm. Bloom in Connacht will not
sit idle with folded arms.
‖

And Munster’s people, I hear,
are crying out for help.
We had best march soon.\
**Seliph:** {pause 16}I understand.
We march at once.
{wait_press}

## Connacht's Army

### The Charges

#### `MuhanoCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right DialogueMuhano
Fear not these rebels!
Take back Ulster Castle!
‖

Disobey, and I will have
your head. Is that clear?
Kill them all!{wait_press}

#### `OveCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right DialogueOve
{font_0}Good. All is ready.
We ride hard for Leinster!
Do not lag behind Muhano!{wait_press}

#### `BanbaCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Banba
{font_0}Here we go at last.
Fotla, Eriu, let’s ride.
And this time, don’t foul it up!{wait_press}

### Febal and Asaello

#### `FebalAsaello_Spawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Febal
@right Bloom
**Febal:** {font_0}King Bloom. What do you want?
**Bloom:** {pause 16}Ah, {child_name Febal}! You have come.
I have been waiting.
{wait_press}
**Febal:** {scroll_all}
I’m a busy man.
Whatever it is, spit it out!
**Bloom:** {pause 16}Ngh… Well… It is only this.
I have a little job for you.
{wait_press}
**Febal:** {scroll_all}
A job…?
**Bloom:** {pause 16}Yes. Lend me a hand
in putting down the rebels.
{wait_press}
**Febal:** {scroll_all}
No… I’m a hired bow,
but I don’t do dirty work.
**Bloom:** {pause 16}But you want gold, do you not?
I hear you keep many orphans.
‖‖

And they say your sister steals,
for want of money.
Will you let her stay a thief?‖

**Febal:** {child_name Patty}…
pushes herself for the kids…
Gold… Yeah. I need it…\
**Bloom:** {pause 16}Then why hesitate? Bring me
Seliph’s head, and name a price.
Your sister will be glad of it.{wait_press}
**Febal:** {scroll_all}
…Fine.
It’s a fool’s game, but so be it…
Just this once, I’ll help you…{wait_press}

### Ishtar

#### `IshtarSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ishtar
@right Bloom
**Ishtar:** Father, you sent for me.
What is it you wish?
**Bloom:** {pause 16}Ah, Ishtar, you are here at last.
The Liberation Army is coming.
I need your power. Protect me.{wait_press}
**Ishtar:** {scroll_all}
Father, this is not like you.
Why such alarm
over a rabble of rebels?\
**Bloom:** {pause 16}But your brother Ishtore
has fallen already,
and I have lost {child_name Tine} as well.‖‖

Banba and her sisters are no use.
Nothing is left me now
but to borrow your strength.‖

**Ishtar:** Very well. Then,
grant me Mjolnir.
‖

With that in hand,
I will destroy them all, alone.
**Bloom:** {pause 16}Wh-what? Mjolnir?!
Hmm… Very well… Take it…
But see that you do not fail me.{wait_press}
**Ishtar:** {scroll_all}
I know. Leave it to me.
{wait_press}

### Ishtar Is Taken Away

#### `IshtarLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Ishtar.
Come back with me to Belhalla.
You shall not die in this place.\
**Ishtar:** {pause 16}Ah… Lord Julius…
But why…?
{wait_press}
**Julius:** {scroll_all}
I need you.
Be my strength.
**Ishtar:** {pause 16}Y-yes! Gladly… Lord Julius.
{wait_press}

## Patty and Febal

#### `PattyDaisy_FebalAsaelloTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Patty
@right Febal
**Patty:** {font_0}Big brother?!
What are you doing here?
‖

Don’t tell me you’re
working for Bloom!
**Febal:** {pause 16}{child_name Patty}?
Why are you with the rebels?!
{wait_press}
**Patty:** {scroll_all}
Helping everybody, of course!
We’re all pulling together
to beat King Bloom.‖

Did you forget, big brother?
The children’s parents were
killed by the Empire’s soldiers!‖

And now you’re helping them?
Big brother, what on earth
are you thinking?!\
**Febal:** {pause 16}{child_name Patty}… I’m sorry.
You’re right.
I… I must’ve lost my head.{wait_press}
**Patty:** {scroll_all}
Anyone can say sorry.
If you mean it, then help us!
We’ll win back the peace!\
**Febal:** {pause 16}All right, {child_name Patty}.
But you’ve changed, somehow…
{wait_press}
**Patty:** {scroll_all}
Hee hee… Maybe I have…
{wait_press}

## Connacht Seized

#### `ConnachtSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}It seems the Empire is finished.
Hearing Connacht had fallen,
the last of its soldiers fled.\
**Seliph:** {pause 16}Then Munster, too,
will soon be free.
{wait_press}
**OldLewyn:** {scroll_all}
Would that it were so.
The trouble is Thracia…
**Seliph:** {pause 16}But Thracia holds to neutrality.
I cannot think it means us harm.
{wait_press}
**OldLewyn:** {scroll_all}
You say so because you do not
know King Travant. He murdered
Prince Leif’s parents and sister,‖

by means beneath any knight.
Keep your guard up.
That man is plotting something…{wait_press}

## Meath Moves on Munster

### Travant Sends Altena

#### `MeathSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Altena
**Travant:** {font_0}Heh heh heh… So Bloom is dead.
That sweeps the Empire away.
‖

Good. Now is our chance.
We begin by taking Munster.
‖

Altena, take Coulter
and seize Munster.
‖

If any resist,
spare not even the townsfolk.
Kill them all!\
**Altena:** {pause 16}Wait, Father, I beg you!
I would gladly fight the Empire,
but to kill the helpless? Why?‖‖

We and the Liberation Army
should be allies. Why fight?!
‖

**Travant:** Altena! Would you preach to me?
You will do as I say.
I will have no talking back!\
**Altena:** {pause 16}But…
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Arion
Altena, do as Father says.
He and I must return home
to make ready for the next war.‖

Only you can hold the front.
**Altena:** {pause 16}Brother… Very well…
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
Then stop dawdling! Go!
{wait_press}

### Travant Returns Home

#### `MeathSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Arion
**Travant:** {font_0}So the girl rides out at last…
What a stubborn daughter.
‖

Her mother had a will of iron.
Blood will tell.
**Arion:** {pause 16}Father, Altena means no harm.
Please, be lenient with her.
{wait_press}
**Travant:** {scroll_all}
I know that!
Arion, we return to Thracia.
‖

We will lead a great host
and take the peninsula at a blow.
‖

Maikov.
{right}{close_box}{unload_portrait}
@right DialogueMaikov
**Travant:** Hold Meath with Altena
to the death, until we return!\
**Maikov:** {pause 16}Yes, sire. As you command.
{wait_press}

### Munster's Civilians

#### `MeathSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** Lord {child_name Ced}, terrible news!
Thracia’s dragon knights are out
of Meath, and coming this way!\
**Ced:** {pause 16}What? We have only just won
the town back from the Empire,
and now Thracia?!‖‖

So King Travant shows
his true colors at last!
‖

**Civilian2:** The Liberation Army is still
across the river.
What on earth are we to do?\
**Ced:** {pause 16}All of you, flee to Connacht.
For a while, at least,
I can hold them off alone.{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianYoungWoman
Lord {child_name Ced}, you can’t!
Hold them off alone? That’s…
You’ll be killed!\
**Ced:** {pause 16}I knew the cost from the first.
But don’t worry.
They won’t take me so easily.‖‖

Now, there is no time.
Go, quickly!
‖

**CivilianYoungWoman:** Lord {child_name Ced}…
{wait_press}

### Coulter Against Altena

#### `CoulterCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Coulter
@right Altena
**Coulter:** {font_0}Lady Altena, what is wrong?
Munster Castle lies before us.
Let us attack at once.\
**Altena:** {pause 16}Hold, Coulter…
Are these not mere townsfolk?
There is no need to kill them.‖‖

I will persuade them to yield.
Give me time!
‖

**Coulter:** That I cannot do.
The king’s orders were firm:
‖

whatever Lady Altena may say,
I am not to slacken the attack.
**Altena:** {pause 16}I am in command here.
Do you refuse my orders?!
{wait_press}
**Coulter:** {scroll_all}
These are my men.
If it displeases Lady Altena,
she may stay here and watch.‖

We will go alone.
All troops, charge!
Kill them all!\
**Altena:** {pause 16}W-wait! Coulter!
{wait_press}

## Seliph and Ced

#### `Seliph_CedHawkTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Ced
**Seliph:** {child_name Ced} the Brave,
I thank you for saving Munster.
**Ced:** {pause 16}Lord Seliph… I have waited
so long for this day to come.
‖‖

Lord Seliph, I beg you,
save the world. So many people
live in despair.‖

Here in Munster, too,
many children were taken
and sent to the Miletos temple.‖

And I… I could not save them.
I am not brave.
I am only a coward…‖

**Seliph:** {child_name Ced}, that is not so.
Even I can do nothing alone.
‖

We came this far
on everyone’s strength.
‖

{child_name Ced} the Brave, I need you.
Please, lend me your strength.
**Ced:** {pause 16}Yes, Lord Seliph…
I will follow wherever you go!
{wait_press}

## Maikov's Reaction

#### `MunsterSavedMaikovReaction`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialogueMaikov
{font_0}The rebels are at Munster?!
Grr… What can Lady Altena
be doing?!‖

We have no choice. Dig in!
Hold this castle to the death
till Lord Travant returns!{wait_press}

## Meath Seized: the Ending

### Ending

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}Lewyn, Thracia’s soldiers are
unlike any foe we have fought.
‖

What is it they fight for,
so desperately?
**OldLewyn:** {pause 16}Thracia is an unblessed land.
‖‖

It is nearly all steep mountain.
Little will grow there.
Even bread is hard to come by.‖

So the men go to war for hire,
and the women bear hard labor.
‖

King Travant is base,
beyond doubt, but he does not
fight for himself alone.‖

His soldiers swear him loyalty
because they believe that he,
and he alone, will save them.‖

**Seliph:** I see…
So that is why they fight so…
**OldLewyn:** {pause 16}Yet that gives no man the right
to invade another’s land.
‖‖

Travant’s justice
is Thracia’s alone.
‖

To the north’s peaceful folk,
he is an invader, and hated.
‖

Seliph, I know it is hard,
but we cannot stay our hand.
‖

We must end Thracia’s royal line
and build a land at peace, where
all folk here help one another.‖

That is the charge laid upon us.
{wait_press}

### Ending: Altena

#### `EndingAltena`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Altena
{font_0}Meath has fallen too?!
Was I… wrong…?
Brother…{wait_press}

## Talks

### Talk Ced-Seliph: Ced and Lewyn

#### `CedSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ced
@right Seliph
**Ced:** {font_0}Ah, Lord Seliph?!
…And the man at your side…
**Seliph:** {pause 16}{font_0}Hello, Ced.
This is Lewyn, my strategist.
{wait_press}
**Ced:** {scroll_all}
{font_0}Lewyn… So it is you, Father…
{right}{close_box}{unload_portrait}{pause 24}\
@right OldLewyn
{font_0}Ced. So you have guessed.
It has been a long time.
Are you well?{wait_press}
**Ced:** {scroll_all}
“Are you well?” Is that all?!
I searched for you for years!
‖

Do you know how many years
it has been since you left?!
**OldLewyn:** {pause 16}{font_0}How long has it been, I wonder…
And Erinys? Is she well?
{wait_press}
**Ced:** {scroll_all}
{font_0}What kind of man are you…
Mother is dead!
‖

I set out to find you, Father,
so that you might see her once,
just once, before she died.\
**OldLewyn:** {pause 16}{font_0}I see… Erinys…
I did her wrong…
{wait_press}
**Ced:** {scroll_all}
Father, you are a cold man.
You hear that Mother is dead,
and shed not a single tear…\
**OldLewyn:** {pause 16}{font_0}…
{wait_press}
**Ced:** {scroll_all}
{font_0}Fee resents you too.
She has sworn, it seems,
never to speak to you first.‖

Surely you know she is here.
Why will you not speak to her?
**OldLewyn:** {pause 16}{font_0}Ced, I have no wife, no child.
That is my decision.
You must accept it as well…{wait_press}
**Ced:** {scroll_all}
Father…?!
{wait_press}

### Talk Fee-Ced; Hermina-Hawk

#### `FeeCedTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Fee
@right Ced
**Fee:** {font_0}Ced…
Big brother Ced, it’s you!
**Ced:** {pause 16}{font_0}You… Fee?!
What has happened?
Why are you here?{wait_press}
**Fee:** {scroll_all}
{font_0}I came to find you, big brother!
You left Silesse
and never came back!\
**Ced:** {pause 16}{font_0}Forgive me…
While I searched for Father,
I drifted here, to Munster.‖‖

The people here suffered so,
I could not leave them…
‖

**Fee:** {font_0}That’s just like you…
It’s all right.
I love you for it, big brother.\
**Ced:** {pause 16}{font_0}So you have joined Lord Seliph?
{wait_press}
**Fee:** {scroll_all}
{font_0}Uh-huh. To help Lord Seliph.
**Ced:** {pause 16}{font_0}I see…
Truly, you are Mother’s child…
‖‖

You cannot see people suffer
and leave them be.
‖

**Fee:** {font_0}Look who’s talking…
But poor Mother Erinys…
I will never forgive Father!\
**Ced:** {pause 16}Father… He is a strange man.
What can he be thinking…?
{wait_press}

#### `HerminaHawkTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Hermina
@right Hawk
**Hermina:** {font_0}Big brother…
Big brother Hawk, it’s you!
**Hawk:** {pause 16}{font_0}You… Hermina?!
What happened?
What are you doing here?{wait_press}
**Hermina:** {scroll_all}
{font_0}I came to find you, big brother!
You left Silesse
and never came back!\
**Hawk:** {pause 16}{font_0}Sorry…
I went looking for my old man
and washed up here in Munster.‖‖

The people here had it so bad,
I just couldn’t leave…
‖

**Hermina:** {font_0}That’s just like you…
It’s all right.
I love you for it, big brother.\
**Hawk:** {pause 16}{font_0}So you joined Seliph’s army?
{wait_press}
**Hermina:** {scroll_all}
{font_0}Uh-huh. To help Lord Seliph.
**Hawk:** {pause 16}{font_0}I see… You always looked up
to Lord Sigurd, even as a kid.
{wait_press}
**Hermina:** {scroll_all}
{font_0}Uh-huh. You know, I always
dreamed of being a Pegasus
Knight, like Lady Erinys.‖

Watch me, big brother.
I’m going to do my best!
{wait_press}

### Talk Arthur-Fee

#### `ArthurAmid_FeeHerminaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Arthur
@right Fee
**Arthur:** {child_name Fee}{font_0}, be careful.
Just because you can fly
doesn’t mean you can go alone.\
**Fee:** {pause 16}{font_0}Why, {child_name Arthur},
are you worried about me?
{wait_press}
**Arthur:** {scroll_all}
{font_0}W-well… yeah…
**Fee:** {pause 16}{font_0}Hmm…
‖‖

{child_name Arthur}, I thought
you didn’t care about anyone.
So you do have a kind side.‖

I like you a little better now.
‖

**Arthur:** {child_name Fee}{font_0}, you’re special…
**Fee:** {pause 16}{font_0}Huh…?
{wait_press}
**Arthur:** {scroll_all}
{font_0}Anyway, don’t be reckless!
See you…
**Fee:** {pause 16}{child_name Arthur}{font_0}…
{wait_press}

### Talk Febal-Seliph

#### `FebalAsaello_SeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Febal
@right Seliph
**Febal:** {font_0}Prince Seliph, I was wrong.
Forgive me.
**Seliph:** {pause 16}{child_name Febal}{font_0}, is it?
{child_name Patty} told me all about it.
‖‖

You had your reasons, I know.
I don’t hold it against you.
‖

**Febal:** {font_0}No, I was wrong.
Hiring out to the Empire…
What a fool I was. I’m ashamed.‖

Prince Seliph,
I swear I’ll make it up to you.
**Seliph:** {pause 16}{font_0}Thank you, {child_name Febal}.
I’m counting on you.
{wait_press}

### Talk Finn-Leif

#### `FinnLeifTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left AdultFinn
@right Leif
**AdultFinn:** {font_0}Prince Leif,
our duty is to defend this land.
‖

The fight will be hard,
but bear it, I beg you.
**Leif:** {pause 16}{font_0}I know.
I have dreamed of this day
for so long.‖‖

To free the people from Bloom
and bring the peninsula peace
was my late father’s will, too.‖

Should I pass like morning dew
on the field of battle,
I’d have no regrets.‖

**AdultFinn:** {font_0}Lord Leif!
‖

You will be king one day.
Such a man must never
speak so rashly!\
**Leif:** {pause 16}{font_0}You’re right. I’m sorry.
With the Empire hunting us,
you guarded me and raised me.‖‖

You went without, yourself,
so I would never go hungry.
‖

Only now do I begin to see
how hard that must have been.
Finn, I’m truly grateful.‖

**AdultFinn:** {font_0}Lord Leif, your father dreamed
all his life of making one
this war-torn peninsula.‖

Please, carry on his will.
None but you can do it now,
my prince.{wait_press}

### Talk Julia-Seliph

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}Lord Seliph…
**Seliph:** {pause 16}{font_0}Julia? What’s wrong?
{wait_press}
**Julia:** {scroll_all}
{font_0}I am afraid, somehow.
I feel something evil
drifting in the air here.\
**Seliph:** {pause 16}{font_0}What? What do you mean?
{wait_press}{play_sfx2b $F7}\
**Julia:** {scroll_all}
{set_speed 8}{font_0}…Seliph, beware…
Ishtar is a dreadful foe…
You must not fight her…‖

{set_speed DS_Options}\
**Seliph:** {font_0}Julia?! …What is it?!
{play_sfx2b $E8}{wait_press}
**Julia:** {scroll_all}
{font_0}Oh… I… What did I just…?
**Seliph:** {pause 16}{font_0}Julia… you are…
{wait_press}

### Talk Muirne-Seliph: Adjacent

#### `MuirneSeliphAdjacent`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Muirne
@right Seliph
**Muirne:** {font_0}Lord Seliph…
**Seliph:** {pause 16}{font_0}Oh, Muirne. What’s wrong?
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph, I’m scared.
When we left Isaach,
I talked so big…‖

But watching everyone fight,
I can’t help thinking
that someone will die…\
**Seliph:** {pause 16}{font_0}Muirne…
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph,
did you see that woman mage?
She vanished in a blink.‖

Some evil is at work, I think,
something we cannot imagine.
**Seliph:** {pause 16}{font_0}…Muirne,
the truth is, I’m afraid too.
Some nights I lie awake afraid…‖‖

Sometimes I wish I could
just run away from this world.
But Muirne, I won’t run.‖

You saw the people
of Ulster and Connacht.
‖

When we freed their towns,
they wept for joy.
So cruel was the Empire’s rule.‖

We can’t abandon the world.
It’s our duty to save them.
‖

**Muirne:** {font_0}…Forgive me for worrying you,
Lord Seliph. I’m all right now.
I’ll do my best too.‖

Don’t push yourself, please.
If you die, it’s all for nothing…
**Seliph:** {pause 16}{font_0}Thank you, Muirne.
I need you…
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph…
{wait_press}

### Talk Nanna-Ares

#### `NannaAresTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Nanna
@right Ares
**Nanna:** {font_0}Are you Ares?
**Ares:** {pause 16}{font_0}Yeah. What do you want?
{wait_press}
**Nanna:** {scroll_all}
{font_0}I have heard that you are
King Eldigan’s son. Is it true?
**Ares:** {pause 16}{font_0}It is. Why do you ask?
{wait_press}
**Nanna:** {scroll_all}
{font_0}Oh, then it is true!
I am Nanna, child of Lachesis,
King Eldigan’s sister!\
**Ares:** {pause 16}{font_0}Wh-what?!
You’re my aunt’s daughter?!
{wait_press}
**Nanna:** {scroll_all}
{font_0}Yes. Mother never stopped
worrying about you.
‖

I believe she came to Leinster
to look for you.
**Ares:** {pause 16}My father saw that war
was coming to Augustria.
‖‖

He left my sickly mother,
and me, a child, in Leinster
with her kin. So I’m told.‖

But the Empire’s army
came to Leinster too,
and my mother died in the war…‖

**Nanna:** {font_0}And so, Javarro…?
**Ares:** {pause 16}{font_0}Yeah. He took me in,
and raised me. I’ve ridden with
his sellswords ever since.{wait_press}
**Nanna:** {scroll_all}
{font_0}And so she never found you…
Ares, Mother Lachesis
left something in my keeping.\
**Ares:** {pause 16}{font_0}Hm? …Wh-what’s this?
…My father’s?!
{wait_press}
**Nanna:** {scroll_all}
{font_0}Yes. A letter to you
from King Eldigan.
**Ares:** {pause 16}{font_0}…! …This is…
{wait_press}
**Nanna:** {scroll_all}
{font_0}You see now, do you not?
King Eldigan trusted
Lord Sigurd to the very end.‖

I think they were true friends.
**Ares:** {pause 16}{font_0}So that’s how it was…
Seems I… was wrong…
{wait_press}
**Nanna:** {scroll_all}
{font_0}Ares, protect Lord Seliph.
He needs your strength!
**Ares:** {pause 16}{font_0}…All right, Nanna.
‖‖

I’ll teach you the sword.
Watch me well, and learn.
{wait_press}

### Talk Seliph-Tine

#### `Seliph_TineLindaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {child_name Tine}{font_0},
do you know
Princess Ishtar?\
**Tine:** {pause 16}{font_0}Yes. Lady Ishtar
was as kind to me
as to a little sister.{wait_press}
**Seliph:** {scroll_all}
And the boy who came for her…
{play_sfx2b $E1}who could he be?
**Tine:** {pause 16}{font_0}Most likely… Prince Julius.
{wait_press}{play_song $83}\
**Seliph:** {scroll_all}
{font_0}What? Prince Julius?!
**Tine:** {pause 16}{font_0}Yes. The two are in love.
That is why Lady Ishtar…
{wait_press}
**Seliph:** {scroll_all}
{font_0}You know Prince Julius?
**Tine:** {pause 16}{font_0}I met him several times
in the capital, at Belhalla.
How can I describe him…‖‖

He has a strange power
to draw people to him, and…
an icy coldness. He is terrible.‖

As if he were not human…
{wait_press}

## Events

### Amid in the Tree

#### `AmidOnTree`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Amid
**CivilianYoungMan:** {font_0}Oh! A person! I’m saved!
**Amid:** {pause 16}{font_0}What is the matter?
{wait_press}
**CivilianYoungMan:** {scroll_all}
It’s a long story.
A lot’s happened.
‖

I got lost, and a girl
from Seliph’s army, Linda,
helped me out, but…‖

I’m ashamed to say it,
I’ve gone and got lost again.
**Amid:** {pause 16}{font_0}I see. Linda is my sister.
My name is Amid.
Let me help you, if I can.{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}So you’re
little Linda’s big brother!
‖

Ha ha ha! To meet you here…
{pause 16}…I’m hopeless…
**Amid:** {pause 16}{font_0}Do not lose heart. All is well.
Come with me for a while.
If foes appear, hide behind me.{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}…You’re a good man…
Brother and sister both…
**Amid:** {pause 16}We all need help sometimes.
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}…A good man. A good man…
‖

Here, you take a charm too.
Truth is, I kept a spare,
just in case… heh heh.\
**Amid:** {pause 16}{font_0}Is that so?
Then I accept it gratefully.
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}All right! When I get home,
Anna and I are going to have
children as fine as you two!\
**Amid:** {pause 16}{font_0}First, there is this mountain.
Come, let us go.
{wait_press}
**CivilianYoungMan:** {scroll_all}
{right}{close_box}{unload_portrait}
**CivilianYoungMan:** {font_0}Hey, wait for me!
My Move’s not much, you know!
{wait_press}

### Fee on the Mountain

#### `FeeOnMountain`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Fee
{font_0}Whew! We’ve climbed so high.
I wonder where my brother is…
Manya, can you still fly?‖

You’re named for my aunt,
the hero of Silesse, after all.
A little climb won’t tire you!‖

When there’s peace again,
let’s go home to Silesse.
‖

Or maybe… hee hee,
I’ll fly off and marry
someone wonderful.‖

Either way,
we’ve still got work to do!
{wait_press}

### Leif Near the Mountain

#### `LeifNearMountain`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Leif
{font_0}Hm? …Who is she?
A dragon knight of Thracia!
…But her eyes are so sad…{wait_press}

### Linda in the Tree

#### `LindaOnTree`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Linda
**CivilianYoungMan:** {font_0}Oh! A person! I’m saved!
**Linda:** {pause 16}{font_0}What happened?
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Well, I set off to join the
Liberation Army, and got lost…
‖

And you? What brings you
up into these mountains?
**Linda:** {pause 16}{font_0}I fight beside Lord Seliph,
for peace.
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Then you’re with Lord Seliph!
Ha ha ha! Of all the places
to find the Liberation Army…‖

I’m ashamed to say it,
but I got cold feet.
I was about to head back home.‖

And my Anna must be worried…
**Linda:** {pause 16}{font_0}I see…
I wish you could fight with us…
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Ah, well. I’m a ballista man.
I can barely budge.
‖

Even if you’d let me in,
I’d only be dead weight.
‖

Say,
will you tell me your name?
**Linda:** {pause 16}{font_0}I am Linda.
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Linda?
I’ve heard that name before…
‖

Oh, never mind.
Here, take this charm.
I won’t be needing it now.\
**Linda:** {pause 16}{font_0}Thank you…
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}So long. Stay strong, now.
May Naga watch over you!
{wait_press}

## Villages and Civilians

### Rescue 1

#### `CivilianRescued1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Lord Seliph’s Liberation Army?
You’ve come at last!
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Bless you! I’m saved!
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Long live Lord Seliph!
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Oh, brave warrior…
Thank you so much!
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Please, I beg you.
Save Lord {child_name Ced}!
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}The dragon knights are coming!
Please, take care…
{wait_press}

### Village 1

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}In Munster, too, they say,
the folk are plotting a rising.
‖

They follow a young mage,
{child_name PortraitCed}, a Silessian, it seems,
and the people adore him.‖

Still, Thracia has its eye
on Munster, too.
Will they be all right?{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Since long ago, Thracia
has coveted this land.
‖

Each time, Leinster’s kings
took up the holy lance Gae Bolg
and kept us safe.‖

But Gae Bolg vanished,
with Lord Quan, Lady Ethlyn,
‖

and Lady Altena too,
into the sands of Aed…
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Thracia and Leinster
were once a single kingdom.
‖

But somewhere along the way,
they came to hate each other…
Why can’t they live in peace?{wait_press}

### Village 3: Asaello

#### `Village3Asaello`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Asaello
**CivilianYoungMan:** {font_0}Aah! It’s Asaello,
Connacht’s hired blade!
Run for your lives!‖

{close_box}{unload_portrait}{pause 16}\
**Asaello:** …
‖

{left}
@left CivilianSmallGirl
…
**Asaello:** {pause 16}What…? Won’t you run?
{wait_press}
**CivilianSmallGirl:** {scroll_all}
…Mister, you have sad eyes…
**Asaello:** {pause 16}…I…
{wait_press}
**CivilianSmallGirl:** {scroll_all}
Here, these nuts are for you!
We all picked them together.
‖

Eat them, you’ll get strong!
So cheer up, okay?
**Asaello:** {pause 16}…Thanks.
{wait_press}

### Village 4

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Thracia was founded by Dain,
the dragon knight.
‖

He fought the dark god
with Gungnir, lance of heaven.
‖

And Njörun the holy knight,
first of Leinster’s line,
was Dain’s sister, they say…{wait_press}

### Village (Power Ring)

#### `VillagePowerRing`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Oh, thank you, thank you!
‖

Ever since I heard tell of
the Liberation Army, I have
longed for this day to come.‖

Lord Seliph is our light of hope!
‖

Please, take this Power Ring
as my thanks to you.
{wait_press}

### Village (Thief Band)

#### `VillageThiefBand`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldWoman
{font_0}Ho ho! Come all this way,
have you? You’re a curious one.
‖

Well, since you’ve come so far,
I’ll give you something nice.
‖

This is called the Thief Band.
A wondrous thing it is:
its wearer gains a thief’s skill.‖

Ho ho ho. Keep it well, now.
{wait_press}

## Battle Quotes

### Battle Banba

#### `BanbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}Take this! Elfire!
{wait_press}

### Battle Banba: Triangle Attack

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}Fotla, Eriu,
this time for sure!
Triangle Attack!{wait_press}

### Battle Bloom

#### `BloomBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bloom
{font_0}Ngh… What is this?
How can this be?
You will pay for this!{wait_press}

### Battle Coulter

#### `CoulterBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Coulter
{font_0}Heh heh heh…
Sorry. You must die.
{wait_press}

### Battle Eriu

#### `EriuBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}Take this! Elthunder!
{wait_press}

### Battle Eriu: Triangle Attack

#### `EriuTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}Banba, Fotla,
this time for sure!
Triangle Attack!{wait_press}

### Battle Febal

#### `FebalAsaello_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
{font_0}Sorry…
It’s for the money…
{wait_press}

### Battle Febal-Bloom

#### `FebalAsaello_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Febal
**BloomCh07:** {font_0}Y-you! {child_name Febal}!
Traitor! You dare?!
**Febal:** {pause 16}{font_0}Sorry. Thought again.
Help you? Not likely.
Too bad. Now you die.{wait_press}
**BloomCh07:** {scroll_all}
{font_0}Curse you…
every last one…
{wait_press}

### Battle Fotla

#### `FotlaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}Take this! Elwind!
{wait_press}

### Battle Fotla: Triangle Attack

#### `FotlaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}Banba, Eriu,
this time for sure!
Triangle Attack!{wait_press}

### Battle Ishtar

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}Forgive me… Now die!
Mjolnir!
{wait_press}

### Battle Maikov

#### `MaikovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMaikov
{font_0}This land is ours.
We will never let
your kind take it!{wait_press}

### Battle Muhano

#### `MuhanoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMuhano
{font_0}Ngh… Rebel dogs…
{wait_press}

### Battle Ove

#### `OveBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueOve
{font_0}Not bad at all.
But it ends here!
{wait_press}

### Battle Patty-Febal

#### `PattyDaisy_FebalAsaelloBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
{font_0}Huh? {child_name Patty}…?
Nah. Couldn’t be.
{wait_press}

### Battle Seliph-Bloom

#### `SeliphBloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Seliph
**BloomCh07:** {font_0}Y-you are Sigurd’s…
Boy, you die here!
**Seliph:** {pause 16}{font_0}Those are my words,
King Bloom. You are
trapped. Give up.{wait_press}
**BloomCh07:** {scroll_all}
{font_0}D-damn you, boy!
You die with me!
{wait_press}

### Battle Tine-Bloom

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
**BloomCh07:** {child_name Tine}{font_0}… Ingrate!
**Tine:** {pause 16}{font_0}It was you who drove
Mother to her death!
Never say you forgot!{wait_press}
**BloomCh07:** {scroll_all}
{font_0}Ngh… Curse you…
{wait_press}

### Battle Tine-Ishtar

#### `TineLinda_IshtarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left IshtarCh08
@right Tine
**IshtarCh08:** {font_0}Why, it’s {child_name Tine}.
Why fight for them?
**Tine:** {pause 16}{font_0}Sister Ishtar?!
I… I am sorry…
{wait_press}
**IshtarCh08:** {scroll_all}
{font_0}So. A traitor…
I misjudged you,
{child_name Tine}!{wait_press}

## Deaths

### Death Banba

#### `DeathQuote/Gen2EnemyNPC/BanbaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Banba
{font_0}Ah… I am undone…
Fotla… Eriu…
{pause 200}\

### Death Bloom

#### `DeathQuote/Gen2EnemyNPC/BloomCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}Ngh… I am undone…
{pause 200}\

### Death Coulter

#### `DeathQuote/Gen2EnemyNPC/Coulter`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Coulter
{font_0}Glory to Thracia!
…Guh.
{pause 200}\

### Death Eriu

#### `DeathQuote/Gen2EnemyNPC/EriuCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}Banba… Fotla…
This is the end…
{pause 200}\

### Death Fotla

#### `DeathQuote/Gen2EnemyNPC/FotlaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}Ngh… Rebel dogs…
{pause 200}\

### Death Maikov

#### `DeathQuote/Gen2EnemyNPC/Maikov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMaikov
{font_0}Long live Thracia!
…Guh.
{pause 200}\

### Death Muhano

#### `DeathQuote/Gen2EnemyNPC/Muhano`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMuhano
{font_0}That we should fall
so easily…
Forgive us, my king…{pause 200}\

### Death Ove

#### `DeathQuote/Gen2EnemyNPC/Ove`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueOve
{font_0}Im-impossible…
{pause 200}\

## Unused

#### `PlaceholderTitle`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Chapter 8
{no_eof}

#### `UnusedPattyFebalBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Febal
{font_0}W-wait, {child_name PortraitPatty}!
It’s me, your brother!
Don’t be rash!{wait_press}
