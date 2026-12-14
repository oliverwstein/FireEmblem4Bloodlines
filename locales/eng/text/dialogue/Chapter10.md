# Chapter 10

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot3, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot3, [112, 48]}{font_0}With Thracia taken, Seliph
{pause 10}{wmm [76, 107], WMM_Slot6, WMM_ThraciaToPeruluke}{pause 30}{font_0}made straight for Grannvale.{pause 60}{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot3}{pause 20}{clear_wmm WMM_Slot6}{scroll}

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Miletos}In Miletos, south of the Empire,
Seliph and his army beheld‖

cities once grown rich on trade,
beholden to no power,‖

{wm_clear_highlight}now dying, one and all,
under Empire and cult alike.‖

{wm_load_portrait WM_PortraitSlot1, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot1, [160, 96]}{font_0}Queen Hilda of Kronos Castle,
‖

with a cruelty near to madness,
drove many citizens to death.‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueManfroy}{wm_fade_in_portrait WM_PortraitSlot2, [96, 48]}{font_0}Hierophant Manfroy of Miletos
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMorrigan}{wm_fade_in_portrait WM_PortraitSlot3, [32, 80]}{font_0}bade Bishop Morrigan of Rhodos‖

hunt children without mercy.
‖

Wealth, freedom, hope, life:
all slipped from their hands.‖

As one by one they died,
offerings to the dark cult,‖

Seliph could not stand by.
‖

After hard fighting, the Empire
{wmm [182, 84], WMM_Slot6, WMM_Peruluke}{pause 2}{wm_load_portrait WM_PortraitSlot4, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot4, [160, 24]}was driven from Peruluke,‖

and the free city
hailed the Liberation Army.‖

The hope of Miletos, near lost,
at the coming of its saviors‖

at last
drew breath once more.{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{clear_wmm WMM_Slot6}{scroll}

{pause 32}\

## The Opening: Kronos, Rhodos and Peruluke

### Kronos: Julius, Ishtar and Hilda

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Ishtar. How goes the plan?
**Ishtar:** {pause 16}My lord. It goes steadily…
{wait_press}
**Julius:** {scroll_all}
Heh… Offerings to the dark god.
The townsfolk must be afraid.
**Ishtar:** {pause 16}No parent can learn their child
is to burn, and not grieve.
The mothers, most of all…{wait_press}
**Julius:** {scroll_all}
Heh heh… Good.
Give them despair.
‖

Men who lose the hope of life
grow as meek as dolls:
the perfect slaves for Loptyr.\
**Ishtar:** {pause 16}And the children we have taken?
There are already more
than this castle can hold.{wait_press}
**Julius:** {scroll_all}
Send each batch to Belhalla.
I will school the children myself.
‖

Friend against friend,
brother against brother:
I will make them hate, and kill.‖

Those who live will be
Loptous’s faithful servants,
the new subjects of the Empire.\
**Ishtar:** {pause 16}But, Lord Julius,
what of Emperor Arvis?
‖‖

The child hunts, of all things,
the Emperor will never allow…
‖

**Julius:** Father?
Heh heh heh… Have no fear.
Leave him to me…‖

{close_box}{unload_portrait}
**Ishtar:** Lord Julius…
‖

{pause 16}\
@left DialogueHildaChFinal
Ishtar, where is His Highness?
**Ishtar:** {pause 16}Oh, Mother… The prince
has gone back to Belhalla.
{wait_press}
**HildaChFinal:** {scroll_all}
Has he, now… But I do wonder.
His Highness is fond of you,
but will he make you his bride?\
**Ishtar:** {pause 16}That is…
{wait_press}
**HildaChFinal:** {scroll_all}
Pull yourself together, girl.
‖

House Frisia is the pride
of Grannvale, and I was born
a Velthomer, like the Emperor.‖

There’s none fitter than you
to stand at His Highness’s side.
**Ishtar:** {pause 16}Yes…
{wait_press}
**HildaChFinal:** {scroll_all}
Mark me, Ishtar.
My husband Bloom and my son
Ishtore fell to the rebels,‖

and the enemy took Ulster.
Seliph and his father both:
they’re House Frisia’s bane!‖

I’ll meet the rebels myself
here at Kronos Castle.
‖

You go back to Miletos and see
the children sent to the capital.
**Ishtar:** {pause 16}Yes, Mother…
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Sandima
Lady Hilda,
the mages are in position.
‖

But in the confusion, it seems
some of the children have fled
the castle. What shall we do?‖

**HildaChFinal:** What?!
Fools… Hmph. No matter.
Kill them all, as a lesson.‖

Have General Riddell at Rhodos
put the runaways to death.
{wait_press}

### Kronos: The Children Who Fled

#### `Opening2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianSmallGirl
@right CivilianSmallBoy
**CivilianSmallGirl:** {font_0}Hey, where do we run to?
**CivilianSmallBoy:** {pause 16}How should I know?
{wait_press}
**CivilianSmallGirl:** {scroll_all}
But then, we’ll…
**CivilianSmallBoy:** {pause 16}Don’t cry… It’s all right.
A crusader will save us.
You’ve got to believe it.{wait_press}
**CivilianSmallGirl:** {scroll_all}
Mm… Right. A crusader…
He’ll come, won’t he… He will…
{wait_press}

### Rhodos: Riddell Receives the Order

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMorrigan
@right DialogueRiddell
**Morrigan:** {font_0}General Riddell.
Lady Hilda bids you march.
**Riddell:** {pause 16}Does she? Then I am glad of it.
Such work as this
is no work for soldiers.‖‖

I am sick of hunting children.
Do as you like with the rest.
‖

**Morrigan:** A pity, then. Your new task
is to put the runaways to death.
**Riddell:** {pause 16}Wh-what did you say…
{wait_press}
**Morrigan:** {scroll_all}
You are a soldier of the Empire.
You have no choice but to obey.
‖

Or do you mean
to betray Emperor Arvis?
**Riddell:** {pause 16}…No… That I cannot do.
His Majesty I will not betray…
So be it… It cannot be helped…‖‖

{close_box}{unload_portrait}
**Morrigan:** Heh… What fools soldiers are.
{wait_press}

### Peruluke: Manfroy Takes Julia

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left PortraitDialogueManfroy
@right Julia
**Manfroy:** {font_0}Princess Julia. There you are…
**Julia:** {pause 16}What? Who… are you…?
{wait_press}
**Manfroy:** {scroll_all}
Heh heh heh…
So the shock stole your memory.
No matter. Come with me.\
**Julia:** {pause 16}No! Please, let me go!
{wait_press}
**Manfroy:** {scroll_all}
Heh heh heh… To resist me
avails you nothing. Yield.
**Julia:** {pause 16}Ah… Help me… Lord Seliph…
{wait_press}{play_sfx2b $E2}\

### Peruluke: Lewyn and Seliph

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, children have escaped
from Kronos, it seems.
Left alone, they will be killed.\
**Seliph:** {pause 16}The children?!
Then we march at once.
We must save every one we can.{wait_press}
**OldLewyn:** {scroll_all}
But, Seliph,
Julia is nowhere to be seen.
I have been searching for her…\
**Seliph:** {pause 16}Julia is gone? But why?!
Surely not…
{wait_press}
**OldLewyn:** {scroll_all}
Yes.
The enemy has taken her.
I can think of nothing else.‖

Why they want Julia,
I do not know…
**Seliph:** {pause 16}Ngh… Julia.
Wait for me. I will come for you!
{wait_press}

## Riddell's Leisurely Charge

#### `RiddellLeisurelyCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right DialogueRiddell
{font_0}Well, there is no hurry.
All troops, advance at leisure…
{wait_press}

## The Game of Julius and Ishtar

#### `JuliusKilledUnit`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Heh. Ishtar, I win.
**Ishtar:** {pause 16}Lord Julius, splendidly done.
{wait_press}

#### `IshtarKilledUnit`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Ishtar
@right Julius
**Ishtar:** {font_0}Heh heh. Lord Julius,
I believe I win.
**Julius:** {pause 16}Heh… Ishtar, you devil.
You are good.
{wait_press}

#### `IshtarDied`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}You lose. Come, we go home!
{wait_press}

## Kronos Seized

#### `KronosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}Lewyn, the captive children?
**OldLewyn:** {pause 16}Sent on to Miletos, it seems.
Seliph, make haste for Miletos.
The children are in danger.{wait_press}

#### `KronosSeizedBeforeRhodos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10KronosSeized}{scroll_all}

{font_0}But to open the gate
that leads to Miletos,
we must take Rhodos Castle.‖

{left}Understood.
Then our next aim is Rhodos.
{wait_press}

## Rhodos Seized

#### `RhodosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}…It is like a town of ghosts.
**OldLewyn:** {pause 16}Morrigan’s mages slaughtered
every citizen who resisted…
{wait_press}
**Seliph:** {scroll_all}
How could they…
It is cruel… too cruel!
**OldLewyn:** {pause 16}Seliph,
now you see why
we must fight.‖‖

Under the Empire, good people
cannot go on living.
That is the Loptyr way…{wait_press}

#### `RhodosSeizedAfterKronos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10RhodosSeized}{scroll}

{font_0}The gate to Miletos, too,
will open soon.
What will you do, Seliph?‖

{left}We march on Miletos, of course.
I fear for the children,
and for Julia, too…{right}{pause 16}And after that, Grannvale!
{wait_press}

## Miletos: Arvis, Julius, Manfroy

### Arvis and Ishtar; Julius Overrules

#### `MiletosSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right Ishtar
**OldArvis:** {font_0}Ishtar, it has been a while.
Are you well?
**Ishtar:** {pause 16}Oh! Your Majesty!
What brings you here?
{wait_press}
**OldArvis:** {scroll_all}
Ishtar, free the children
held in this castle. You have
no heart for this work either.\
**Ishtar:** {pause 16}But Prince Julius’s orders…
{wait_press}
**OldArvis:** {scroll_all}
I will speak to Julius myself.
Have no fear.
**Ishtar:** {pause 16}But…
{wait_press}
**OldArvis:** {scroll_all}
That is an order, Ishtar.
Or will you not obey
the command of your Emperor?!\
**Ishtar:** {pause 16}No… It is not that…
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Julius
Father, you must not meddle.
Ishtar serves under me.
‖

**OldArvis:** Julius! You…
**Julius:** {pause 16}It seems Father still does not
understand. …You are old now.
Is it not time you stepped down?‖‖

Or do you still mean
to banish me?
‖

**OldArvis:** No… I know it is futile
to defy you.
I will say no more…\
**Julius:** {pause 16}Then do not loiter here.
Go back to your own castle.
‖‖

You have weighty work, Father:
the defense of Chalphy Castle!
‖

**OldArvis:** Ah…
‖

{play_sfx2b $E0}{close_box}{unload_portrait}{pause 32}{play_song $7A}\
@left PortraitDialogueManfroy
Heh heh heh…
Emperor in name only…
How sad for His Majesty.\
**Julius:** {pause 16}Manfroy.
How is Julia?
Has she regained her memory?{wait_press}
**Manfroy:** {scroll_all}
I hold her in Chalphy Castle,
and she seems to remember all.
‖

How as a child she was nearly
slain by Your Highness, her twin,
‖

and how her mother’s magic
flung her far from the castle…
**Julius:** {pause 16}Yes. I disposed of Deirdre.
Knowing her son would kill her,
that woman yielded to her fate.‖‖

But with her last strength,
she let her daughter escape.
‖

From Deirdre, Julia inherited
the power of the god Naga.
‖

She must die.
…Before it is too late.
‖

**Manfroy:** Yet Naga’s holy tome
lies sealed in Belhalla, surely.
‖

I can hardly think the god Naga
dwells in Julia…
**Julius:** {pause 16}Do not make me say it again.
Heim’s blood, Naga made flesh,
must be wiped from this world!{wait_press}
**Manfroy:** {scroll_all}
As you will.
Then I shall have my men kill her.
**Julius:** {pause 16}Good. See you do not fail.
I must return to Belhalla.
{wait_press}
**Manfroy:** {scroll_all}
Yes, my lord. Then we of the cult
will hold this land to the last.
‖

We will hunt Seliph down
and lay him at your feet.
**Julius:** {pause 16}Seliph, is it… The people
call him the Prince of Light.‖

Heh. And so am I
the Prince of Darkness?‖‖

Both sons of Princess Deirdre,
both with a claim to Grannvale.
Just the tale that fools love.‖

**Manfroy:** That boy must die.
Left alive, he will be our ruin.
**Julius:** {pause 16}He has only the power
of Baldr the Crusader, surely.
‖‖

There is little cause to worry.
But no matter. Do as you please.
‖

**Manfroy:** Yes, my lord…
‖

{close_box}{unload_portrait}{pause 16}\
@left Ishtar
Lord Julius…
**Julius:** {pause 16}Ishtar, let us leave this place
to the dark priests and go home.
‖‖

Ah, yes. On the way, a game,
you and I: one rebel’s blood
to offer up.‖

Who can bring him down first?
A test of skill.
‖

**Ishtar:** Yes, my lord.
If that is the game, gladly!
{wait_press}

## Julius and Ishtar Leave Miletos; Miletos Seized

### Julius Leaves

#### `MiletosSeizedJuliusLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** The game is over.
We go home, Ishtar.
**Ishtar:** {pause 16}Yes, Lord Julius.
{wait_press}

### Seize Miletos: Seliph and Lewyn

#### `MiletosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, we came too late.
The children have been carried
off to Grannvale.\
**Seliph:** {pause 16}How could this happen… Ngh…
{wait_press}
**OldLewyn:** {scroll_all}
Regret will not help them now.
‖

The bridge over the Miletos
Strait will soon be mended.
Let us march on Chalphy.\
**Seliph:** {pause 16}Chalphy… my father’s land…
{wait_press}
**OldLewyn:** {scroll_all}
Yes. Its people must be longing
for the day you come home.
We cannot dawdle here.\
**Seliph:** {pause 16}You are right.
On, then, to Chalphy!
{wait_press}

## Chalphy: Arvis, Palmarch and Julia

### Arvis Frees the Children

#### `ChalphySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right DialoguePalmarch
**OldArvis:** {font_0}Father Palmarch, take
the children and flee this castle.
**Palmarch:** {pause 16}What?! You would let us go?!
{wait_press}
**OldArvis:** {scroll_all}
Yes. Soon Julius’s men
will come from Belhalla.
Then it is too late. Go, quickly.\
**Palmarch:** {pause 16}Y-yes!
Thank you… Your Majesty!
{wait_press}
**OldArvis:** {scroll_all}
And this I leave in your keeping.
**Palmarch:** {pause 16}Th-this is…
{wait_press}
**OldArvis:** {scroll_all}
You once stood close to Sigurd.
Then you will understand
what this means.\
**Palmarch:** {pause 16}Y-yes…
{wait_press}
**OldArvis:** {scroll_all}
Then go.
I trust the children to you!
{right}{close_box}{unload_portrait}{pause 16}\
@right Julia
Father…
{wait_press}
**OldArvis:** {scroll_all}
Julia, I have wronged you.
You must hate me… Forgive me.
**Julia:** {pause 16}No!
Father, I have never hated you,
not even once.‖‖

You are a kind man, Father!
‖

**OldArvis:** I was a fool. I never knew
Manfroy was using me…
‖

And by the time I saw it,
it was beyond my power.
‖

Julius is the dark god
Loptous reborn.
‖

He killed my beloved wife…
…and now you, too…
**Julia:** {pause 16}That day, Mother used the last
of her strength on a warp spell,
and sent me away.‖‖

The shock took my memory,
and afterward Lewyn saved me…
‖

But Mother…
Brother Julius…
Even now it hurts to remember…‖

**OldArvis:** Julia, there is so much I would
tell you, but there is no time.
‖

Go with Father Palmarch.
It is not safe for you here.
{play_sfx2b $E0}{pause 16}{right}{close_box}{unload_portrait}{play_song $7A}\
@right PortraitDialogueManfroy
That, I fear, will not do.
Lady Julia comes with me
to Velthomer.‖‖

Should His Majesty defy
Prince Julius’s command,
we must ask Lady Julia to die.‖

**OldArvis:** Wh-what?!
You would hold Julia hostage?!
What do you take me for?!\
**Manfroy:** {pause 16}Heh heh heh.
How long will you play emperor?
‖‖

You are nothing now
but Lord Julius’s servant.
‖

If you would be spared more pain,
hold your tongue and obey him.
‖

And the children you let go,
they too must die, I fear.
Ho ho ho…‖

{close_box}{unload_portrait}{pause 16}\
@right Julia
Father!
‖

**OldArvis:** Julia… I have not
the strength to protect you.
So… take this circlet.‖

It was your mother’s keepsake.
And… the last thing
to keep you safe…‖

{close_box}{unload_portrait}
@left PortraitDialogueManfroy
Enough of your maundering!
Come, now! Quickly!
**Julia:** {pause 16}Ah… Father…
{wait_press}

### The Children on the Road

#### `ChalphySpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialoguePalmarch
{font_0}H-hurry, run!
‖

@left CivilianSmallGirl
But, Father, we can’t go on!
‖

{close_box}{unload_portrait}
@left CivilianSmallBoy
The dark priests are after us!
Are we going to die?!
**Palmarch:** {pause 16}No, no, all is well.
Lord Seliph will surely save us.
Have faith in the crusader!{wait_press}

## Palmarch Gives Seliph Tyrfing

#### `SeliphPalmarchTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right DialoguePalmarch
**Seliph:** Your Reverence, are you hurt?
**Palmarch:** {pause 16}Oh! Lord Seliph!
I have been waiting for you.
‖‖

I held on, thinking only
that I must give you this.
Here, please, take it.‖

**Seliph:** Wh-what is this?!
**Palmarch:** {pause 16}The heirloom of House Chalphy:
Tyrfing, the holy sword.
{wait_press}
**Seliph:** {scroll_all}
But how did you come by it…
**Palmarch:** {pause 16}There is much behind it, but
I gave my word to someone,
and may not tell you…{wait_press}
**Seliph:** {scroll_all}
I see… I understand.
Still, I thank you.
‖

So this is Tyrfing.
I can feel its power in me…
**Palmarch:** {pause 16}Lord Seliph, I beg you:
take back Chalphy, and soon.
‖‖

The people have waited long
for their prince to come home.
‖

**Seliph:** Yes. With this holy sword,
I have nothing to fear.
Rest easy, Your Reverence!{wait_press}

## Seliph at Sea: Deirdre and Sigurd

#### `SeliphAtSea`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Seliph
{left}{open_box}{font_0}Seliph… Seliph…
**Seliph:** {pause 16}{font_0}Wh-who’s there?
Who’s calling me?
{wait_press}{left}{scroll_all}

{font_0}…Seliph… How you have grown…
**Seliph:** {pause 16}{font_0}C-could it be… Mother?!
Is it you, Mother?
{wait_press}{play_song $54}{pause 20}{left}{scroll_all}

{load_portrait PortraitDialogueGhostDeirdre}{font_0}…You have grown so fine…
I must thank Lord Lewyn…
‖

…Seliph, cherish your friends,
your comrades… And always
keep a thankful heart…\
**Seliph:** {pause 16}{font_0}…Y-yes… Mother!
{pause 30}I have defeated the Emperor!
{pause 20}I have avenged Father!{wait_press}
**GhostDeirdre:** {scroll_all}
{font_0}I see…
Then Julius and Julia…
**Seliph:** {pause 25}{font_0}Julius and Julia?!
Mother, how do you
know those two?{wait_press}
**GhostDeirdre:** {scroll_all}
{font_0}…
**Seliph:** {pause 25}Mother…?
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 40}\
@left GhostSigurd
{font_0}Seliph.
{play_song $53}{pause 20}\
**Seliph:** {pause 30}{font_0}Who are you?
Can it be… Father?!
{wait_press}
**GhostSigurd:** {scroll_all}
{font_0}Seliph, be not proud.
It was not your strength
that brought Arvis down…\
**Seliph:** {pause 25}{font_0}Father… What do you mean?!
{wait_press}
**GhostSigurd:** {scroll_all}
{font_0}Seliph, learn the sorrow
of others. Truth is not
one thing alone.‖

Fail to see it, and this war
will have no meaning…
{pause 30}{unload_portrait}
**Seliph:** {pause 25}{font_0}F-Father! Please, wait!
{wait_press}{left}{scroll_all}

{close_box}{pause 16}{open_box}{font_0}…Take good care of yourself…
**Seliph:** {pause 25}Mother…
{wait_press}

## Chalphy Seized: the Ending

### Ending

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Well done, Seliph.
Look there.
‖

The people have come in crowds
to welcome you home.
See how glad they all are.\
**Seliph:** {pause 16}Yes… I see.
So this is my homeland.
It feels so warm.‖‖

But I cannot be glad,
not yet, not with all my heart…
‖

**OldLewyn:** You fear for Julia.
Seliph, do you love her?
**Seliph:** {pause 16}It isn’t like that, but…
{wait_press}
**OldLewyn:** {scroll_all}
The townsfolk say she was
taken away by Manfroy,
the Hierophant.‖

Most likely she was carried
off somewhere in Grannvale.
**Seliph:** {pause 16}Lewyn, Emperor Arvis has fallen,
and I have avenged Father.
Yet somehow, it feels hollow.{wait_press}
**OldLewyn:** {scroll_all}
That is because this war
is not over yet.
‖

Far from it.
The true war begins now.
‖

And when this Holy War is done,
then at last you will know
the truth, the whole of it.{wait_press}

## Talks

### Talk Leif-Altena

#### `LeifAltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Leif
@right Altena
**Leif:** Sister, what is it?
You seem a little weary.
**Altena:** {pause 16}{font_0}Oh, Leif…
No, it is nothing.
Do not worry.{wait_press}
**Leif:** {scroll_all}
{font_0}If you say so…
‖

But if I can do anything,
anything at all, tell me.
I want to help you, Sister.\
**Altena:** {pause 16}{font_0}Thank you, Leif… The truth is,
I was thinking of Arion.
{wait_press}
**Leif:** {scroll_all}
{font_0}I thought as much…
They say Prince Arion
was carried off by someone.\
**Altena:** {pause 16}It was Prince Julius
who took him, they say…
{wait_press}
**Leif:** {scroll_all}
Prince Julius of the Empire?!
But to what end?
**Altena:** {pause 16}{font_0}To win him over, I think.
{wait_press}
**Leif:** {scroll_all}
{font_0}Then must we fight
the knights of Thracia
again?\
**Altena:** {pause 16}{font_0}Yes, if this goes on…
It grieves me so…
{wait_press}
**Leif:** {scroll_all}
{font_0}But, Sister, I think it is good.
**Altena:** {pause 16}{font_0}What…? Why?
{wait_press}
**Leif:** {scroll_all}
{font_0}Because Arion is not dead.
While he lives, there is hope.‖

Sister, it will be all right.
In time, all will be well.
Please, do not give up.\
**Altena:** {pause 16}{font_0}Leif… Thank you.
Somehow, I feel stronger now.
{wait_press}
**Leif:** {scroll_all}
{font_0}I am glad. To see you sad
is more than I can bear.
‖

I want you to be happy, Sister.
And for that,
I would do anything!{wait_press}

### Talk Shannan-Seliph

#### `ShannanSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Shannan
@right Seliph
**Shannan:** {font_0}You have grown strong, Seliph.
Truly the son of Lord Sigurd
and Lady Deirdre.‖

I am no match for you now.\
**Seliph:** {pause 16}{font_0}I owe it all to you, Shannan.
‖‖

When I was small,
you taught me the sword.
That is how I grew so strong.‖

**Shannan:** {font_0}Heh… You…
**Seliph:** {pause 16}{font_0}Shannan, you seem tired.
If only I could give you
some of my strength…{wait_press}
**Shannan:** {scroll_all}
{font_0}Come now,
am I an old man to you too?
I am still young, you know.\
**Seliph:** {pause 16}{font_0}Oh, I’m sorry, I didn’t mean…
{wait_press}
**Shannan:** {scroll_all}
{font_0}Heh. No matter.
I will take the thought,
and thank you for it.{wait_press}

### Talk Coirpre-Altena

#### `CoirpreCharlot_AltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Coirpre
@right Altena
**Coirpre:** {font_0}Lady Altena, are you hurt?
**Altena:** {pause 16}{font_0}Oh, {child_name Coirpre}.
Thank you. I am all right.
‖‖

You must be careful too.
Do not push yourself.
‖

**Coirpre:** {font_0}Um… Lady Altena…
**Altena:** {pause 16}Yes? What is it?
{wait_press}
**Coirpre:** {scroll_all}
{font_0}I want to cast the Ochain
on you, to ward off spells.
**Altena:** {pause 16}You worry for me, because
magic is my weakness.
‖‖

But that spell is dangerous,
is it not? Let it be, {child_name Coirpre}.‖

I am glad you thought of me,
but I will not put you in danger.
‖

**Coirpre:** {font_0}You were always kind to me,
when I had no mother.
‖

Please!
Let me help you too!\
**Altena:** {pause 16}{child_name Coirpre}{font_0}… Very well.
I will accept it, gladly.
‖‖

But promise me:
never push yourself.
Can you swear to that?‖

**Coirpre:** {font_0}Yes! I promise!
I won’t push myself, I swear!
**Altena:** {pause 16}{font_0}Then I will ask it of you.
Thank you, {child_name Coirpre}.{wait_press}
**Coirpre:** {scroll_all}
{font_0}Yes, my lady!
‖

…O mighty Bragi,
grant unto this one
thy great and holy power…{wait_press}

### Talk Febal-Lana

#### `FebalAsaello_LanaMuirneTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Febal
@right Lana
**Febal:** {font_0}You…
Skinny little thing, but you’ve
got nerve. Aren’t you scared?\
**Lana:** {pause 16}I’d be lying if I said no.
But thinking of those children,
I can’t just sit still.{wait_press}
**Febal:** {scroll_all}
{font_0}Huh. You like kids, then.
**Lana:** {pause 16}{font_0}Yes, I love them.
‖‖

{child_name Febal}, I hear you raised
orphaned children.
I think that’s wonderful.‖

**Febal:** {font_0}It wasn’t like that…
{child_name Patty} made me, that’s all.
Not like I’m fond of kids.\
**Lana:** {pause 16}{font_0}Hee hee. Liar.
I saw it.
‖‖

When you left to join the army,
the little ones all clung
to you, crying.‖

They thought of you
as their father.
‖

**Febal:** {font_0}C-cut it out…
I just…
I’m off. See you!{pause 48}{scroll}

{close_box}{unload_portrait}
**Lana:** {font_0}Hee hee. Oh, {child_name Febal}…
{wait_press}

### Talk Lester-Patty

#### `LesterDeimne_PattyDaisyTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lester
@right Patty
**Lester:** {font_0}Hey, {child_name Patty}.
Lively as ever, I see.
**Patty:** {pause 16}{font_0}Oh, {child_name Lester}.
Mind your own business.
{wait_press}
**Lester:** {scroll_all}
{font_0}See? Picking fights again.
That’s a bad habit of yours.
**Patty:** {pause 16}{font_0}Says you, {child_name Lester}!
All you ever do is tease me.
{wait_press}
**Lester:** {scroll_all}
{font_0}Huh? Do I?
**Patty:** {pause 16}{font_0}You do! {child_name Lester}, you
don’t even see me as a girl.
{wait_press}
**Lester:** {scroll_all}
{font_0}Huh?
{child_name Patty}, you’re a girl?
**Patty:** {pause 16}{font_0}…! …You idiot!
{wait_press}
**Lester:** {scroll_all}
{font_0}Sorry, sorry, it was a joke.
Come on, don’t be mad…
‖

It’s just, you’re on my mind,
so I tease you… Sorry.
**Patty:** {pause 16}On your mind? Meaning what?!
{wait_press}
**Lester:** {scroll_all}
How can you be so dense?
I like you, all right? You!
{wait_press}

### Talk Nanna-Leif

#### `NannaJeanne_LeifTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Nanna
@right Leif
**Nanna:** {font_0}Lord Leif, I heard the towns
of Miletos were rich and fair,
yet now they lie in ruin…\
**Leif:** {pause 16}{font_0}Yes… I never thought
the Empire could be so cruel.
‖‖

These towns are markets
for goods of every kind,
‖

so in times of peace
they must’ve been so lively.
‖

**Nanna:** {font_0}Yes. As a girl, I dreamed
of Miletos, its fair streets,
the rare things sold there…‖

It all seemed so wonderful…
**Leif:** {pause 16}{child_name Nanna}{font_0}… When this war is over,
when there is peace,
let’s come back here together.{wait_press}
**Nanna:** {scroll_all}
{font_0}What…?
**Leif:** {pause 16}Father and Mother came here,
just the two of them. They say
he bought her a pearl tiara.{wait_press}
**Nanna:** {scroll_all}
{font_0}Yes…
**Leif:** {pause 16}{font_0}So, for you too…
{wait_press}
**Nanna:** {scroll_all}
{font_0}Lord Leif…
**Leif:** {pause 16}{font_0}Ha ha, what am I saying?
For now, though,
we must topple the Empire.‖‖

{child_name Nanna}, just a little longer.
Hold on!
‖

**Nanna:** {font_0}Yes, Lord Leif!
{wait_press}

### Talk Oifey-Seliph

#### `OifeySeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Oifey
@right Seliph
**Oifey:** {font_0}Lord Seliph, across
the Miletos Strait lies
the Duchy of Chalphy.\
**Seliph:** {pause 16}{font_0}Chalphy… Father’s homeland.
You must miss it, Oifey.
{wait_press}
**Oifey:** {scroll_all}
{font_0}I do, of course.
I have so many memories
of Chalphy.‖

Lord Sigurd and Lady Ethlyn,
and the young knights,
Naoise, Alec… How we played!‖

They were all such kind people.
**Seliph:** {pause 16}{font_0}I see…
But I would not know.
I have never been there.{wait_press}
**Oifey:** {scroll_all}
{font_0}No, you have not. You were
born in Augustria, and raised
in Silesse and Isaach.‖

Why, you have never once
set foot in Grannvale.
**Seliph:** {pause 16}{font_0}Yes. Strange, is it not?
I, a prince of Grannvale…
As if I were fooling everyone.{wait_press}
**Oifey:** {scroll_all}
I understand, my prince.
But you must understand, too,
how the powerless feel.‖

For years they have writhed
under the Empire’s tyranny,
{play_sfx2b $E1}longing for a savior to come.\
**Seliph:** {pause 16}{font_0}And this savior… is me?
{wait_press}{play_song $87}\
**Oifey:** {scroll_all}
{font_0}Yes. They pray that Sigurd,
the hero, will come again,‖

and in the child of legend
he had by Princess Deirdre,
they see that hero reborn.\
**Seliph:** {pause 16}The child of legend…
Their zeal frightens me.
They look at me as if at a god…{wait_press}
**Oifey:** {scroll_all}
That is how cruelly
the Empire has used them.
‖

Here in Miletos, too,
little children are taken,
and all who resist are slain.‖

This is the work of devils,
not of men.
**Seliph:** {pause 16}{font_0}Oifey, do you believe too
that Arvis is the dark god?
{wait_press}
**Oifey:** {scroll_all}
The people seem to think so.
I do not.
**Seliph:** {pause 16}{font_0}Then is Manfroy Loptous?
{wait_press}
**Oifey:** {scroll_all}
My prince… We must hurry.
The dark god is surely waking.
‖

If the people hail you
as a crusader, you must
answer their cry.{wait_press}

### Talk Seliph-Fee

#### `SeliphFeeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {font_0}Fee, Lewyn wants a word.
I’ll be over there,
so take your time.‖

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Fee, you are a stubborn one.
Just like Erinys in that.
**Fee:** {pause 16}{font_0}…!
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Do not be so angry.
I was wrong to ignore you.
I am sorry.\
**Fee:** {pause 16}{font_0}Father, you are too cruel!
When I first saw you at Ribaut,
I could not believe my eyes.‖‖

I was so happy…
The tears would not stop…
‖

And still, Father,
you said not one word to me.
‖

Do you know how lonely I was,
Father?!
‖

**OldLewyn:** {font_0}So you pretended
not to know me, too.
**Fee:** {pause 16}{font_0}I made up my mind:
until you spoke to me first,
I would bear it…{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Heh… You are a handful…
**Fee:** {pause 16}{font_0}Oh! …If you say such things,
I will never speak to you again!
‖‖

It is because you are like this
that Mother Erinys…
‖

**OldLewyn:** {font_0}Fee,
I know I did Erinys wrong.
‖

But that’s between
your mother and me.
You children, stay out of it!\
**Fee:** {pause 16}{font_0}Father!
{wait_press}
**OldLewyn:** {scroll_all}
For now, think only of winning
this war.
Do you understand me, Fee?{wait_press}

### Talk Seliph-Lene

#### `SeliphLeneTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Lene
**Seliph:** {font_0}Lene, Lewyn wants a word.
I’ll be over there,
so take your time.‖

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Lene, do not be so reckless.
Scar that pretty face,
and every man alive will weep.\
**Lene:** {pause 16}{font_0}Say, Lewyn…
You wouldn’t know anything
about my mother, would you?{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Hm?
Why would I know your mother?
**Lene:** {pause 16}{font_0}Well, you know everything,
Lewyn.
{wait_press}
**OldLewyn:** {scroll_all}
You want to know about her?
**Lene:** {pause 16}{font_0}Yes! And about my father, too.
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Lene, you are you.
Pay no mind to your parents.
But I will tell you one thing.‖

Your parents loved each other
truly, and you were born of it.
That much is no lie.‖

There was a sad parting,
but they watch over you still.
**Lene:** {pause 16}{font_0}All my life…
I’ve felt like someone
was watching over me.‖‖

So it was my father?
But if he’s alive,
why won’t he show himself?!‖

I’ve waited and waited,
and I’m so lonely…
‖

**OldLewyn:** {font_0}Lene…
{wait_press}

### Talk Seliph-Tine

#### `SeliphTineTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {font_0}Tine,
Lewyn wants a word with you.
‖

I’ll be over there,
so take your time.
‖

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Tine,
Hilda was your aunt.
Is this fighting hard for you?\
**Tine:** {pause 16}{font_0}No. Lady Hilda
was a very frightening woman…
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Did she mistreat you?
**Tine:** {pause 16}{font_0}Yes. She cursed me often,
and struck me, and called
my mother a traitor…{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Your mother was Tailtiu…
**Tine:** {pause 16}{font_0}Yes. After Belhalla, Mother
fled to Silesse with Brother
Arthur, and there I was born.‖‖

My father, they say, is dead…
‖

**OldLewyn:** {font_0}I see… And then, to Ulster?
**Tine:** {pause 16}{font_0}Yes. King Bloom’s men
came to Silesse and took us
away by force.‖‖

That is where Mother died…
‖

**OldLewyn:** {font_0}You must have suffered so…
**Tine:** {pause 16}{font_0}Yes…
Hilda hated Mother so…
‖‖

Mother bore it for my sake,
but I do not think a day passed
that her tears were dry…‖

**OldLewyn:** {font_0}Ah… I see…
**Tine:** {pause 16}{font_0}Lord Lewyn? …What is wrong?
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Hm… Why do you ask?
**Tine:** {pause 16}{font_0}Because… your eyes…
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Oh… This…
Only sweat. Pay it no mind…
{wait_press}

## Villages and Civilians

### Rescue 1

#### `CivilianRescued1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}Huh? The Liberation Army?
Wow, you came for us!
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}It’s the Liberation Army!
Wow, look at you!
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}Huh? You’re a crusader?
Really? Hmm…
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}Oh, a crusader…
Wah… I was so scared!
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}You’re the Liberation Army?
Ooh… You’re wonderful…
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}Thank you for saving me.
{wait_press}

### Village 1

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Oh, you are a crusader!
I beg you, save our children!
‖

Our children are to be offered…
offered up to the dark god!
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}Queen Hilda of Kronos
is a fiend.
‖

She’s joined the dark priests.
She steals children by force,
and kills their wailing mothers.‖

That one isn’t human.
She’s a devil of a woman…
{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Long ago, the Loptyr Empire
fought the Twelve Crusaders
for fifteen long years,‖

and drew all this land
into the fighting.
‖

In the end, Saint Heim slew
Emperor Gair XVII,
the dark god made flesh,‖

and at last the light returned.
‖

But… the dark god lives again.
Crusaders, I pray, protect us…
{wait_press}

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Prince Julius is a fearful man.
‖

When you look into his eyes,
it is as if you are drawn in,
and you lose yourself.‖

Many of my friends went off
to Belhalla, smitten with him.
But all of them have vanished…{wait_press}

#### `Village5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Defeat Prince Julius?
Never, as you are now.
‖

It is cruel, but at times,
some must be sacrificed…
{wait_press}

### Village (Magic Ring)

#### `VillageMagicRing`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}The rites of sacrifice
began only lately.
‖

Until then, Emperor Arvis
would not allow them, I hear.
What can have happened?‖

Please,
take this Magic Ring,
and save the children!{wait_press}

## Battle Quotes

### Battle Arvis

#### `ArvisBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right OldArvis
{font_0}Heh. Sad creatures.
Burn in my hellfire!
{wait_press}

### Battle Hilda

#### `HildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHildaChFinal
{font_0}Father, husband,
son… Now know
my hatred!{wait_press}

### Battle Morrigan

#### `MorriganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}Learn the terror
of my dark magic,
to the marrow!{wait_press}

### Battle Julius

#### `JuliusBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
{font_0}Heh heh heh… Ishtar,
I win.
{wait_press}

### Battle Ishtar

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}Lord Julius,
it seems I win.
{wait_press}

### Battle Seliph-Arvis

#### `SeliphArvisBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Seliph
@right OldArvis
**Seliph:** {font_0}Emperor Arvis!
Why did you…
my father…\
**OldArvis:** {pause 16}Seliph… You came.
Your courage
does you credit.‖‖

But you too shall burn
in my flames. Father
and son, both so sad…{wait_press}

### Battle Riddell

#### `RiddellBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueRiddell
A real battle,
at long last.
My thanks.{wait_press}

### Battle Tine-Hilda

#### `TineLinda_HildaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left HildaCh10
@right Tine
**HildaCh10:** {font_0}Ho ho! {child_name Tine}, is it?
That woman’s brat.
Just as ungrateful.\
**Tine:** {pause 16}{font_0}Hilda… It was you…
Mother…
{wait_press}
**HildaCh10:** {scroll_all}
{font_0}Ah, that woman.
She was an eyesore.
So I hounded her,‖

hounded her, hounded
her to the end.
Ho ho! Happy days…\
**Tine:** {pause 16}{font_0}…! …I cannot
forgive you…
{wait_press}
**HildaCh10:** {scroll_all}
{font_0}Don’t take that tone,
girl! What can a chit
like you do?‖

I’ll send you to hell
just like that woman!
{wait_press}

### Battle Seliph-Hilda

#### `SeliphHildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right HildaCh10
{font_0}You’re Seliph!
‖

Ngh… Because of you,
Bloom and Ishtore…
I’ll never forgive you!{wait_press}

### Battle Zagan

#### `ZaganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Zagan
{font_0}Heh heh heh…
Curse your ill luck…
{wait_press}

## Deaths

### Death Arvis

#### `DeathQuote/Gen2EnemyNPC/ArvisCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right OldArvis
{font_0}…Deirdre… Julia…
{pause 200}\

### Death Hilda

#### `DeathQuote/Gen2EnemyNPC/HildaCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHildaChFinal
{font_0}Ngh… How dare they…
I’d best withdraw…
{pause 200}\

### Death Ishtar

#### `DeathQuote/Gen2EnemyNPC/IshtarCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ishtar
{font_0}What? Why…
{pause 200}\

### Death Julius

#### `DeathQuote/Gen2EnemyNPC/JuliusCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Julius
The game is over.
We go home.
{pause 200}\

### Death Morrigan

#### `DeathQuote/Gen2EnemyNPC/Morrigan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}Hierophant Manfroy…
Forgive me…
{pause 200}\

### Death Riddell

#### `DeathQuote/Gen2EnemyNPC/Riddell`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueRiddell
{font_0}Heh… This too
is Heaven’s will…
{pause 200}\

### Death Zagan

#### `DeathQuote/Gen2EnemyNPC/Zagan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Zagan
{font_0}Hierophant Manfroy,
grant me pardon…
{pause 200}\
