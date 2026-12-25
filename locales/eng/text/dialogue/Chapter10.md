# Chapter 10

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot3, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot3, [112, 48]}{font_0}With Thracia taken, Seliph
{pause 10}{wmm [76, 107], WMM_Slot6, WMM_ThraciaToPeruluke}{pause 30}{font_0}made straight for Grannvale.{pause 60}{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot3}{pause 20}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Seliph, who had overcome Thracia Castle, marched on in a single stretch, aiming for Grannvale. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_highlight WMH_Miletos}In Miletos, south of the Empire,
Seliph and his army beheld‖

cities once grown rich on trade,
beholden to no power,‖

{wm_clear_highlight}now dying, one and all,
under Empire and cult alike.‖
<!-- lit: What Seliph and his companions, on arriving in the Miletos region in the south of the Empire, saw was
‖ the sight of a cluster of cities that had once built enormous wealth through trade and been free of every power,
‖ about to die out under the rule of the Empire and the dark cult. -->

{wm_load_portrait WM_PortraitSlot1, PortraitDialogueHildaChFinal}{wm_fade_in_portrait WM_PortraitSlot1, [160, 96]}{font_0}Queen Hilda of Kronos Castle,
‖

with a cruelty near to madness,
drove many citizens to death.‖
<!-- lit: Ruling Queen Hilda of Kronos Castle,
‖ with a cruelty that could even be thought madness, drove many citizens to their deaths, -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueManfroy}{wm_fade_in_portrait WM_PortraitSlot2, [96, 48]}{font_0}Archbishop Manfroy of Miletos
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMorrigan}{wm_fade_in_portrait WM_PortraitSlot3, [32, 80]}{font_0}bade Bishop Morrigan of Rhodos‖

hunt children without mercy.
<!-- lit: Archbishop Manfroy of Miletos Castle, ordering Bishop Morrigan of Rhodos Castle,
‖ was carrying out a merciless child hunt. -->
‖

Wealth, freedom, hope, life:
all slipped from their hands.‖
<!-- lit: Wealth, freedom, hope, even life were lost from the people's hands. -->

As one by one they died,
offerings to the dark cult,‖

Seliph could not stand by.
<!-- lit: The people being killed one after another as ritual sacrifices for the dark cult's rites,
‖ Seliph could not simply overlook. -->
‖

After hard fighting, the Empire
{wmm [182, 84], WMM_Slot6, WMM_Peruluke}{pause 2}{wm_load_portrait WM_PortraitSlot4, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot4, [160, 24]}was driven from Peruluke,‖

and the free city
hailed the Liberation Army.‖
<!-- lit: After a fierce struggle he drove off the imperial army, and the Liberation Army that had saved the free city of Peruluke,
‖ the citizens welcomed with cheers. -->

The hope of Miletos, near lost,
at the coming of its saviors‖

at last
drew breath once more.{wait_press}{pause 10}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Miletos's hope, which had been being lost, through the arrival of the Liberation Army
‖ was at last about to draw breath again. -->

{pause 32}\

## The Opening: Kronos, Rhodos and Peruluke

### Kronos: Julius, Ishtar and Hilda

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Ishtar. How goes the plan?
<!-- lit: Ishtar, is the plan progressing? -->
**Ishtar:** {pause 16}My lord. It goes steadily…
<!-- lit: Yes, sir! Steadily… -->
{wait_press}
**Julius:** {scroll_all}
Heh… Offerings to the dark god.
The townsfolk must be afraid.
<!-- lit: [wry] …A ritual sacrifice to the dark god, is it? The inhabitants {contempt} must be afraid, I suppose. -->
**Ishtar:** {pause 16}No parent can learn their child
is to burn, and not grieve.
The mothers, most of all…{wait_press}
<!-- lit: [POL] Knowing that their own child is to be burned in fire, there is no parent who would not lament. The mother's sorrow in particular… -->
**Julius:** {scroll_all}
Heh heh… Good.
Give them despair.
‖

Men who lose the hope of life
grow as meek as dolls:
the perfect slaves for Loptyr.\
<!-- lit: [amused] …That is fine. Give them {contempt} despair.
‖ A human who has lost the hope to live becomes docile like a doll. Just right for a slave of the Loptyr Empire. -->
**Ishtar:** {pause 16}And the children we have taken?
There are already more
than this castle can hold.{wait_press}
<!-- lit: [POL] And the children collected that way, what will you do with them [HON]? Already they have become a number that will not fit entirely into this castle. -->
**Julius:** {scroll_all}
Send each batch to Belhalla.
I will school the children myself.
‖

Friend against friend,
brother against brother:
I will make them hate, and kill.‖

Those who live will be
Loptyr’s faithful servants,
the new subjects of the Empire.\
<!-- lit: Each time, send them to Belhalla, the imperial capital. The children I will educate under me.
‖ Whether friends or brothers, I will make them hate one another and kill one another.
‖ Only those who survive will become the Empire's new subjects of the domain, as Loptyr's faithful servants. -->
**Ishtar:** {pause 16}But, Lord Julius,
what of Emperor Arvis?
‖‖

The child hunts, of all things,
the Emperor will never allow…
<!-- lit: [POL] But, Julius-sama, Emperor Arvis, what will you do [HON]?
‖ The emperor, the child hunt alone, whatever happens, he will not permit, he said… -->
‖

**Julius:** Father?
Heh heh heh… Have no fear.
Leave him to me…‖
<!-- lit: Father {-ue}? [smug] …There is no need to worry. Leave it to me… -->

{close_box}{unload_portrait}
**Ishtar:** Lord Julius…
<!-- lit: Julius-sama… -->
‖

{pause 16}\
@left DialogueHildaChFinal
Ishtar, where is His Highness?
<!-- lit: Ishtar, and His Highness Julius? -->
**Ishtar:** {pause 16}Oh, Mother… The prince
has gone back to Belhalla.
<!-- lit: [POL] Ah, Mother {-ue}… The imperial prince has returned [HON] to Belhalla. -->
{wait_press}
**HildaChFinal:** {scroll_all}
Has he, now… But I do wonder.
His Highness is fond of you,
but will he make you his bride?\
<!-- lit: [CAS] I see… But how is it, I wonder. His Highness seems to like [HON] you {direct}, but will he make you his consort [HON]? -->
**Ishtar:** {pause 16}That is…
<!-- lit: That… -->
{wait_press}
**HildaChFinal:** {scroll_all}
Pull yourself together, girl.
‖

House Frisia is the pride
of Grannvale, and I was born
a Velthomer, like the Emperor.‖

There’s none fitter than you
to stand at His Highness’s side.
<!-- lit: [CAS] Get a grip.
‖ Our house of Frisia is a distinguished house of Grannvale. Besides, I too am from Velthomer, the same as the emperor's house.
‖ As a partner for His Highness, there is no one more fitting than you {direct}. -->
**Ishtar:** {pause 16}Yes…
<!-- lit: Yes… -->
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
<!-- lit: [CAS] Anyway, Ishtar, my husband Bloom and my son Ishtore both were struck down by the rebel army,
‖ and Ulster's domain was taken by the enemy. Seliph, together with his father, is the hated enemy to be avenged of our House Frisia.
‖ I, in this Kronos Castle, will meet and strike the rebel army, but
‖ you {direct}, go back to Miletos and make the arrangements to send the collected children to the imperial capital. -->
**Ishtar:** {pause 16}Yes, Mother…
<!-- lit: [POL] Yes, Mother {-ue}… -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Sandima
Lady Hilda,
the mages are in position.
‖

But in the confusion, it seems
some of the children have fled
the castle. What shall we do?‖
<!-- lit: [POL] Hilda-sama, the mages' placement is finished.
‖ However, in the confusion some of the children seem to have fled outside the castle. What shall we do [HON]? -->

**HildaChFinal:** What?!
Fools… Hmph. No matter.
Kill them all, as a lesson.‖

Have General Riddell at Rhodos
put the runaways to death.
<!-- lit: [CAS] What?! A foolish thing to do… [scornful] Well, that's fine. As a warning example, kill them all.
‖ To General Riddell of Rhodos Castle, order the execution of the children who fled. -->
{wait_press}

### Kronos: The Children Who Fled

#### `Opening2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianSmallGirl
@right CivilianSmallBoy
**CivilianSmallGirl:** {font_0}Hey, where do we run to?
<!-- lit: Hey, where should we flee to? {feminine} -->
**CivilianSmallBoy:** {pause 16}How should I know?
<!-- lit: [CAS] I don't know such a thing. -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
But then, we’ll…
<!-- lit: But, in that case we… -->
**CivilianSmallBoy:** {pause 16}Don’t cry… It’s all right.
A crusader will save us.
You’ve got to believe it.{wait_press}
<!-- lit: Don't cry… It's all right. The holy warrior-sama will help us. Believe that. -->
**CivilianSmallGirl:** {scroll_all}
Mm… Right. A crusader…
He’ll come, won’t he… He will…
<!-- lit: Yeah… that's right, isn't it, holy warrior-sama… Surely he will come for us, won't he… surely… -->
{wait_press}

### Rhodos: Riddell Receives the Order

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMorrigan
@right DialogueRiddell
**Morrigan:** {font_0}General Riddell.
Lady Hilda bids you march.
<!-- lit: General Riddell. From Hilda-sama of Kronos, an order [HON] to sortie. -->
**Riddell:** {pause 16}Does she? Then I am glad of it.
Such work as this
is no work for soldiers.‖‖

I am sick of hunting children.
Do as you like with the rest.
<!-- lit: I see, that is welcome. This kind of work is not what we men of war do.
‖ The child hunt, I am already sick of it. After this, do as you {contempt} lot please. -->
‖

**Morrigan:** A pity, then. Your new task
is to put the runaways to death.
<!-- lit: That was unfortunate. This time's job seems to be the execution of the children who fled. -->
**Riddell:** {pause 16}Wh-what did you say…
<!-- lit: Wh-what did you say… -->
{wait_press}
**Morrigan:** {scroll_all}
You are a soldier of the Empire.
You have no choice but to obey.
‖

Or do you mean
to betray Emperor Arvis?
<!-- lit: If you {direct} too are a military man of the Empire, there will be nothing but to obey orders [ARC].
‖ Or else, do you intend to betray Emperor Arvis? -->
**Riddell:** {pause 16}…No… That I cannot do.
His Majesty I will not betray…
So be it… It cannot be helped…‖‖
<!-- lit: …No… that I cannot do. His Majesty Arvis alone, I cannot betray [ARC]… Understood… it cannot be helped [ARC]… -->

{close_box}{unload_portrait}
**Morrigan:** Heh… What fools soldiers are.
<!-- lit: [wry] …Military men are foolish things. -->
{wait_press}

### Peruluke: Manfroy Takes Julia

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left PortraitDialogueManfroy
@right Julia
**Manfroy:** {font_0}Princess Julia. There you are…
<!-- lit: Imperial Princess Julia, I searched for you… -->
**Julia:** {pause 16}What? Who… are you…?
<!-- lit: Eh? Who are you {neutral}…? -->
{wait_press}
**Manfroy:** {scroll_all}
Heh heh heh…
So the shock stole your memory.
No matter. Come with me.\
<!-- lit: [sinister] …It seems you even lost your memory from the shock. Well, no matter; come with me [ARC]. -->
**Julia:** {pause 16}No! Please, let me go!
<!-- lit: [POL] I don't want that! Please let go! -->
{wait_press}
**Manfroy:** {scroll_all}
Heh heh heh… To resist me
avails you nothing. Yield.
<!-- lit: [ARC] [smug] …Resisting me is futile; give up. -->
**Julia:** {pause 16}Ah… Help me… Lord Seliph…
<!-- lit: Ah… help… Seliph-sama… -->
{wait_press}{play_sfx2b $E2}\

### Peruluke: Lewyn and Seliph

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, children have escaped
from Kronos, it seems.
Left alone, they will be killed.\
<!-- lit: Seliph, from Kronos, the children seem to have run away. At this rate they will end up being killed. -->
**Seliph:** {pause 16}The children?!
Then we march at once.
We must save every one we can.{wait_press}
<!-- lit: The children?! Understood, let us sortie at once. Let us save even one more. -->
**OldLewyn:** {scroll_all}
But, Seliph,
Julia is nowhere to be seen.
I have been searching for her…\
<!-- lit: But, Seliph, Julia's figure cannot be seen. I have been looking since a little while ago, but… -->
**Seliph:** {pause 16}Julia is gone? But why?!
Surely not…
<!-- lit: Julia isn't here? Why is that?! Surely not… -->
{wait_press}
**OldLewyn:** {scroll_all}
Yes.
The enemy has taken her.
I can think of nothing else.‖

Why they want Julia,
I do not know…
<!-- lit: That's right. I can think of nothing but that she was captured by the enemy.
‖ Why they {contempt} are targeting Julia, I do not know, though… -->
**Seliph:** {pause 16}Ngh… Julia.
Wait for me. I will come for you!
<!-- lit: [gritted] …Julia. Keep waiting; I will surely go to save you! -->
{wait_press}

## Riddell's Leisurely Charge

#### `RiddellLeisurelyCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right DialogueRiddell
{font_0}Well, there is no hurry.
All troops, advance at leisure…
<!-- lit: Well, there is no need to hurry, surely [ARC]. Entire army, advance at leisure… -->
{wait_press}

## The Game of Julius and Ishtar

#### `JuliusKilledUnit`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Heh. Ishtar, I win.
<!-- lit: [wry] Ishtar, it is my win. -->
**Ishtar:** {pause 16}Lord Julius, splendidly done.
<!-- lit: [POL] As expected of Julius-sama, splendid. -->
{wait_press}

#### `IshtarKilledUnit`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Ishtar
@right Julius
**Ishtar:** {font_0}Heh heh. Lord Julius,
I believe I win.
<!-- lit: [POL] [amused] Julius-sama, it is my win, isn't it. -->
**Julius:** {pause 16}Heh… Ishtar, you devil.
You are good.
<!-- lit: [wry] …That Ishtar {belittling}, she does rather well. -->
{wait_press}

#### `IshtarDied`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}You lose. Come, we go home!
<!-- lit: It is your {direct} loss. Now, we are going home! -->
{wait_press}

## Kronos Seized

#### `KronosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}Lewyn, the captive children?
<!-- lit: Lewyn, the children who had been taken captive? -->
**OldLewyn:** {pause 16}Sent on to Miletos, it seems.
Seliph, make haste for Miletos.
The children are in danger.{wait_press}
<!-- lit: They seem to have already been sent to Miletos. Seliph, let us hurry Miletos's liberation. The children are in danger. -->

#### `KronosSeizedBeforeRhodos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10KronosSeized}{scroll_all}

{font_0}But to open the gate
that leads to Miletos,
we must take Rhodos Castle.‖
<!-- lit: However, to open the castle gate that leads to Miletos, Rhodos's castle must be overcome. -->

{left}Understood.
Then our next aim is Rhodos.
<!-- lit: Understood. The next objective is the overcoming of Rhodos Castle, isn't it. -->
{wait_press}

## Rhodos Seized

#### `RhodosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}…It is like a town of ghosts.
<!-- lit: …It is just like a ghost town {loanword}. -->
**OldLewyn:** {pause 16}Morrigan’s mages slaughtered
every citizen who resisted…
<!-- lit: Morrigan's underling mages massacred the citizens who resisted… -->
{wait_press}
**Seliph:** {scroll_all}
How could they…
It is cruel… too cruel!
<!-- lit: What a thing… Terrible… too terrible! -->
**OldLewyn:** {pause 16}Seliph,
now you see why
we must fight.‖‖

Under the Empire, good people
cannot go on living.
That is the Loptyr way…{wait_press}
<!-- lit: Seliph, the reason we must fight, you have understood it by now, I suppose.
‖ Under the Empire's rule, good people cannot live. This is the way of the Loptyr Empire… -->

#### `RhodosSeizedAfterKronos`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter10RhodosSeized}{scroll}

{font_0}The gate to Miletos, too,
will open soon.
What will you do, Seliph?‖
<!-- lit: The gate that leads to Miletos too will open before long, I expect. What will you do, Seliph? -->

{left}We march on Miletos, of course.
I fear for the children,
and for Julia, too…{right}{pause 16}And after that, Grannvale!
<!-- lit: Of course we advance on Miletos. The children are a worry, and -->
<!-- lit: Besides, about Julia too…. -->
<!-- lit: And then, next after that is Grannvale! -->
{wait_press}

## Miletos: Arvis, Julius, Manfroy

### Arvis and Ishtar; Julius Overrules

#### `MiletosSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right Ishtar
**OldArvis:** {font_0}Ishtar, it has been a while.
Are you well?
<!-- lit: Ishtar, it has been a while, hasn't it. Are you well? -->
**Ishtar:** {pause 16}Oh! Your Majesty!
What brings you here?
<!-- lit: Ah, His Majesty the Emperor! Why, here? -->
{wait_press}
**OldArvis:** {scroll_all}
Ishtar, free the children
held in this castle. You have
no heart for this work either.\
<!-- lit: Ishtar, release the children gathered in this castle. This work, even for you {direct}, would not be your true intent [ARC]. -->
**Ishtar:** {pause 16}But Prince Julius’s orders…
<!-- lit: But, His Highness Julius's order [HON]… -->
{wait_press}
**OldArvis:** {scroll_all}
I will speak to Julius myself.
Have no fear.
<!-- lit: To Julius, I myself will talk and make him listen. Do not worry. -->
**Ishtar:** {pause 16}But…
<!-- lit: But… -->
{wait_press}
**OldArvis:** {scroll_all}
That is an order, Ishtar.
Or will you not obey
the command of your Emperor?!\
<!-- lit: This is an order, Ishtar. Or are you {direct} even saying that you cannot heed the order of me, who am the emperor?! -->
**Ishtar:** {pause 16}No… It is not that…
<!-- lit: No… it is not a case like that… -->
‖‖

{close_box}{unload_portrait}{pause 16}\
@right Julius
Father, you must not meddle.
Ishtar serves under me.
<!-- lit: [POL] Father {-ue}, if you do arbitrary things [HON], I am put out. Ishtar is my subordinate, you see. -->
‖

**OldArvis:** Julius! You…
<!-- lit: Julius! You {contempt}… -->
**Julius:** {pause 16}It seems Father still does not
understand. …You are old now.
Is it not time you stepped down?‖‖

Or do you still mean
to banish me?
<!-- lit: Father {-ue} still seems not to understand [HON] [ARC]. …Because you are already of an age, [POL] how about retiring [HON] soon?
‖ Or are you [HON] still thinking, even, of trying to banish me? -->
‖

**OldArvis:** No… I know it is futile
to defy you.
I will say no more…\
<!-- lit: No… that it is futile {emphatic} even to defy you {direct}, I know. Now, I will say nothing more [ARC]… -->
**Julius:** {pause 16}Then do not loiter here.
Go back to your own castle.
‖‖

You have weighty work, Father:
the defense of Chalphy Castle!
<!-- lit: In that case, without loitering about in a place like this, return [HON] to your own castle.
‖ For Father {-ue}, there should be the important work of the defense of Chalphy Castle! -->
‖

**OldArvis:** Ah…
<!-- lit: Ah… -->
‖

{play_sfx2b $E0}{close_box}{unload_portrait}{pause 32}{play_song $7A}\
@left PortraitDialogueManfroy
Heh heh heh…
Emperor in name only…
How sad for His Majesty.\
<!-- lit: [POL] [sinister] …As for emperor, a name only… His Majesty Arvis too is a pitiable thing, is he not. -->
**Julius:** {pause 16}Manfroy.
How is Julia?
Has she regained her memory?{wait_press}
<!-- lit: Manfroy, is it. How is Julia's condition? Has she regained her memory? -->
**Manfroy:** {scroll_all}
I hold her in Chalphy Castle,
and she seems to remember all.
‖

How as a child she was nearly
slain by Your Highness, her twin,
‖

and how her mother’s magic
flung her far from the castle…
<!-- lit: [POL] I am holding her captive [HON] in Chalphy Castle, but Julia seems to have remembered everything.
‖ That when she was young she was nearly killed by His Highness, her twin elder brother,
‖ and that she was sent flying outside the castle by her mother's art, too… -->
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
<!-- lit: That's right, Deirdre I disposed of. Knowing she would be killed by her own son, that woman docilely obeyed her fate.
‖ But wringing out her last strength, only her daughter she let escape.
‖ Julia has inherited from Deirdre the power of the god Naga.
‖ She must be killed. …Before it is too late. -->
‖

**Manfroy:** Yet Naga’s holy tome
lies sealed in Belhalla, surely.
‖

I can hardly think the god Naga
dwells in Julia…
<!-- lit: [POL] But, Naga's holy book should be sealed in Belhalla.
‖ That the god Naga dwells in Julia, I cannot think, though… -->
**Julius:** {pause 16}Do not make me say it again.
Heim’s blood, Naga made flesh,
must be wiped from this world!{wait_press}
<!-- lit: Do not make me say the same thing again and again. The incarnation of Naga, the blood of the royal house of Heim, must be wiped away from this world [ARC]! -->
**Manfroy:** {scroll_all}
As you will.
Then I shall have my men kill her.
<!-- lit: [POL] Understood. Then I will order my underlings and have them kill her. -->
**Julius:** {pause 16}Good. See you do not fail.
I must return to Belhalla.
<!-- lit: Yes. Do not slip up. I must return to Belhalla, you see. -->
{wait_press}
**Manfroy:** {scroll_all}
Yes, my lord. Then we of the cult
will hold this land to the last.
‖

We will hunt Seliph down
and lay him at your feet.
<!-- lit: [POL] Yes, sir! Then, this land, those of our order will defend with our total strength.
‖ Having brought Seliph down, we will present him before His Highness [HON]. -->
**Julius:** {pause 16}Seliph, is it… The people
call him the Prince of Light.‖

Heh. And so am I
the Prince of Darkness?‖‖

Both sons of Princess Deirdre,
both with a claim to Grannvale.
Just the tale that fools love.‖
<!-- lit: Seliph, is it… The people apparently call him the Prince of Light [SAY]. [wry] And so I am the Prince of Darkness, it follows.
‖ Both as children of Imperial Princess Deirdre, we hold the right of succession to the throne of Grannvale. A story the fools {contempt} would likely love, isn't it. -->

**Manfroy:** That boy must die.
Left alive, he will be our ruin.
<!-- lit: [POL] That brat must be killed. If left alive, he will become a great calamity. -->
**Julius:** {pause 16}He has only the power
of Baldr the Crusader, surely.
‖‖

There is little cause to worry.
But no matter. Do as you please.
<!-- lit: He {contempt} has inherited only the power of the holy warrior Baldr, I suppose.
‖ There is probably not so much to worry about [ARC], but well, never mind; do as you {direct} please. -->
‖

**Manfroy:** Yes, my lord…
<!-- lit: Yes, sir… -->
‖

{close_box}{unload_portrait}{pause 16}\
@left Ishtar
Lord Julius…
<!-- lit: Julius-sama… -->
**Julius:** {pause 16}Ishtar, let us leave this place
to the dark priests and go home.
‖‖

Ah, yes. On the way, a game,
you and I: one rebel’s blood
to offer up.‖

Who can bring him down first?
A test of skill.
<!-- lit: Ishtar, let us leave this place to the dark priests {contempt} and go back to the country.
‖ That's right, while we're at it I would like to play with you {direct}, the two of us: raise one traitor to a blood festival {idiom: slaughter as a war offering},
‖ which of us can bring him down sooner, a test of skill. -->
‖

**Ishtar:** Yes, my lord.
If that is the game, gladly!
<!-- lit: [POL] Yes, understood. If that is the case, gladly! -->
{wait_press}

## Julius and Ishtar Leave Miletos; Miletos Seized

### Julius Leaves

#### `MiletosSeizedJuliusLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** The game is over.
We go home, Ishtar.
<!-- lit: The game is over; we are going home, Ishtar. -->
**Ishtar:** {pause 16}Yes, Lord Julius.
<!-- lit: Yes, Julius-sama. -->
{wait_press}

### Seize Miletos: Seliph and Lewyn

#### `MiletosSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, we came too late.
The children have been carried
off to Grannvale.\
<!-- lit: Seliph, it seems we were late. The children seem to have been taken away to Grannvale. -->
**Seliph:** {pause 16}How could this happen… Ngh…
<!-- lit: What a thing… [gritted] … -->
{wait_press}
**OldLewyn:** {scroll_all}
Regret will not help them now.
‖

The bridge over the Miletos
Strait will soon be mended.
Let us march on Chalphy.\
<!-- lit: There is no help in regretting.
‖ The bridge of the Miletos Strait too will be repaired before long. Let us advance on Chalphy. -->
**Seliph:** {pause 16}Chalphy… my father’s land…
<!-- lit: Chalphy… the country of Father {-ue}… -->
{wait_press}
**OldLewyn:** {scroll_all}
Yes. Its people must be longing
for the day you come home.
We cannot dawdle here.\
<!-- lit: That's right. The people must be waiting longingly for you {direct} to come back. We cannot be dawdling in a place like this. -->
**Seliph:** {pause 16}You are right.
On, then, to Chalphy!
<!-- lit: That's right. Let's go, to Chalphy! -->
{wait_press}

## Chalphy: Arvis, Palmarch and Julia

### Arvis Frees the Children

#### `ChalphySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldArvis
@right DialoguePalmarch
**OldArvis:** {font_0}Father Palmarch, take
the children and flee this castle.
<!-- lit: Father Palmarch, take the children and flee from this castle. -->
**Palmarch:** {pause 16}What?! You would let us go?!
<!-- lit: [POL] Eh?! You will let us escape [HON]?! -->
{wait_press}
**OldArvis:** {scroll_all}
Yes. Soon Julius’s men
will come from Belhalla.
Then it is too late. Go, quickly.\
<!-- lit: Yes. Before long, from Belhalla, Julius's underlings will come. If it comes to that, it will be too late; flee quickly. -->
**Palmarch:** {pause 16}Y-yes!
Thank you… Your Majesty!
<!-- lit: [POL] Y-yes! Thank you, Your Majesty Arvis. -->
{wait_press}
**OldArvis:** {scroll_all}
And this I leave in your keeping.
<!-- lit: And also, this I will leave in your {direct} keeping. -->
**Palmarch:** {pause 16}Th-this is…
<!-- lit: Th-this is… -->
{wait_press}
**OldArvis:** {scroll_all}
You once stood close to Sigurd.
Then you will understand
what this means.\
<!-- lit: You {direct} were once Sigurd's close aide, weren't you. In that case, what this means, you will understand, I expect. -->
**Palmarch:** {pause 16}Y-yes…
<!-- lit: Y-yes… -->
{wait_press}
**OldArvis:** {scroll_all}
Then go.
I trust the children to you!
<!-- lit: In that case, go. The children, I leave to you! -->
{right}{close_box}{unload_portrait}{pause 16}\
@right Julia
Father…
<!-- lit: Father {-sama}… -->
{wait_press}
**OldArvis:** {scroll_all}
Julia, I have wronged you.
You must hate me… Forgive me.
<!-- lit: Julia, I did something I am sorry for to you {direct}. You must hate me, I suppose… forgive me. -->
**Julia:** {pause 16}No!
Father, I have never hated you,
not even once.‖‖

You are a kind man, Father!
<!-- lit: [POL] That's not so! I have never, not even once, done such a thing as hate Father {-sama}.
‖ Father {-sama} is a kind person [HON]! -->
‖

**OldArvis:** I was a fool. I never knew
Manfroy was using me…
‖

And by the time I saw it,
it was beyond my power.
‖

Julius is the dark god
Loptyr reborn.
‖

He killed my beloved wife…
…and now you, too…
<!-- lit: I was a fool, by Manfroy being used, without even knowing it…
‖ And when I noticed, it had already become something beyond my control.
‖ Julius is the rebirth of the dark god Loptyr.
‖ He killed my dearest wife… …and then even you {direct}… -->
**Julia:** {pause 16}That day, Mother used the last
of her strength on a warp spell,
and sent me away.‖‖

The shock took my memory,
and afterward Lewyn saved me…
‖

But Mother…
Brother Julius…
Even now it hurts to remember…‖
<!-- lit: [POL] At that time, Mother {-sama}, wringing out her last strength, with a warp art let me escape [HON].
‖ I, from the shock of that moment, lost my memory, and afterwards I was helped by Lewyn-san…
‖ But Mother {-sama}, by elder brother {-sama} Julius… Even now, remembering it is painful. -->

**OldArvis:** Julia, there is so much I would
tell you, but there is no time.
‖

Go with Father Palmarch.
It is not safe for you here.
<!-- lit: Julia, there are various things I want to talk about, but there is no more time.
‖ You {direct} too, flee together with Father Palmarch. To be here is dangerous. -->
{play_sfx2b $E0}{pause 16}{right}{close_box}{unload_portrait}{play_song $7A}\
@right PortraitDialogueManfroy
That, I fear, will not do.
Lady Julia comes with me
to Velthomer.‖‖

Should His Majesty defy
Prince Julius’s command,
we must ask Lady Julia to die.‖
<!-- lit: [POL] That will not do. [PLN] As for Julia-dono, with me [ARC], we will have her come [HON] to Velthomer.
‖ If His Majesty the Emperor goes against His Highness Julius's command, as for Julia-dono, we will have her die [HON]. -->

**OldArvis:** Wh-what?!
You would hold Julia hostage?!
What do you take me for?!\
<!-- lit: Wh-what?! Are you even saying you will make Julia a hostage?! You {contempt}, what do you think of me [ARC]?! -->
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
<!-- lit: [ARC] [smug] Until when do you {direct} intend to be the emperor?
‖ Already you {direct} are nothing but Julius-sama's servant.
‖ If you do not wish to taste any more pain, obey Julius-sama's orders in silence.
‖ The children you {direct} let escape too will all be made to die, no doubt. [gloating] … -->

{close_box}{unload_portrait}{pause 16}\
@right Julia
Father!
<!-- lit: Father {-sama}!! -->
‖

**OldArvis:** Julia… I have not
the strength to protect you.
So… take this circlet.‖

It was your mother’s keepsake.
And… the last thing
to keep you safe…‖
<!-- lit: Julia… I do not have the power to protect you {direct}… So… take this circlet.
‖ This is your {direct} mother's memento of the dead. And… the last thing that protects you {direct}… -->

{close_box}{unload_portrait}
@left PortraitDialogueManfroy
Enough of your maundering!
Come, now! Quickly!
<!-- lit: What are you saying [ARC] so rambling on! Come now, quickly, come! -->
**Julia:** {pause 16}Ah… Father…
<!-- lit: Ah! Father {-sama}… -->
{wait_press}

### The Children on the Road

#### `ChalphySpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialoguePalmarch
{font_0}H-hurry, run!
<!-- lit: [ARC] H-hurry and flee! -->
‖

@left CivilianSmallGirl
But, Father, we can’t go on!
<!-- lit: [POL] But, Your Reverence, any further is not possible! -->
‖

{close_box}{unload_portrait}
@left CivilianSmallBoy
The dark priests are after us!
Are we going to die?!
<!-- lit: [CAS] The dark priests are coming after us! Are we going to die?! -->
**Palmarch:** {pause 16}No, no, all is well.
Lord Seliph will surely save us.
Have faith in the crusader!{wait_press}
<!-- lit: [ARC] It is all right. Seliph-sama will surely save us [HON]. Believe in the holy warrior-sama! -->

## Palmarch Gives Seliph Tyrfing

#### `SeliphPalmarchTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right DialoguePalmarch
**Seliph:** Your Reverence, are you hurt?
<!-- lit: [POL] Your Reverence, are you not injured [HON]? -->
**Palmarch:** {pause 16}Oh! Lord Seliph!
I have been waiting for you.
‖‖

I held on, thinking only
that I must give you this.
Here, please, take it.‖
<!-- lit: [POL] Oh, this is Seliph-sama! I have been waiting for you [HON].
‖ Thinking, until I hand this over [HON]… I have been holding on [HON]. Now, please receive this [HON]. -->

**Seliph:** Wh-what is this?!
<!-- lit: Th-this is…?! -->
**Palmarch:** {pause 16}The heirloom of House Chalphy:
Tyrfing, the holy sword.
<!-- lit: [POL] The heirloom of House Chalphy, the holy sword Tyrfing. -->
{wait_press}
**Seliph:** {scroll_all}
But how did you come by it…
<!-- lit: But why is it that you {neutral} have this… -->
**Palmarch:** {pause 16}There is much behind it, but
I gave my word to someone,
and may not tell you…{wait_press}
<!-- lit: [POL] There are various reasons for that, but because of a promise with a certain person [HON] {=Arvis}, I cannot tell [HON] you… -->
**Seliph:** {scroll_all}
I see… I understand.
Still, I thank you.
‖

So this is Tyrfing.
I can feel its power in me…
<!-- lit: [POL] Is that so… Understood. But I give thanks [HON].
‖ So this is Tyrfing. Certainly, power seems to be surging in… -->
**Palmarch:** {pause 16}Lord Seliph, I beg you:
take back Chalphy, and soon.
‖‖

The people have waited long
for their prince to come home.
<!-- lit: [POL] Seliph-sama, as quickly as even a moment will allow, please take back Chalphy Castle [HON].
‖ Those of the town have long been waiting in their hearts for the day the imperial prince returns [HON]. -->
‖

**Seliph:** Yes. With this holy sword,
I have nothing to fear.
Rest easy, Your Reverence!{wait_press}
<!-- lit: [POL] Yes, if only I have this holy sword, there is nothing at all to fear. Please set your mind at ease [HON], Your Reverence! -->

## Seliph at Sea: Deirdre and Sigurd

#### `SeliphAtSea`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Seliph
{left}{open_box}{font_0}Seliph… Seliph…
<!-- lit: Seliph…, Seliph… -->
**Seliph:** {pause 16}{font_0}Wh-who’s there?
Who’s calling me?
<!-- lit: Wh-who is it? The one calling my name? -->
{wait_press}{left}{scroll_all}

{font_0}…Seliph… How you have grown…
<!-- lit: …Seliph… having grown big… -->
**Seliph:** {pause 16}{font_0}C-could it be… Mother?!
Is it you, Mother?
<!-- lit: [POL] P-perhaps, Mother {-ue}?! Is it Mother {-ue}? -->
{wait_press}{play_song $54}{pause 20}{left}{scroll_all}

{load_portrait PortraitDialogueGhostDeirdre}{font_0}…You have grown so fine…
I must thank Lord Lewyn…
‖

…Seliph, cherish your friends,
your comrades… And always
keep a thankful heart…\
<!-- lit: …Having grown up so splendidly… I must be grateful to Lewyn-sama…
‖ …Seliph, cherish your comrades, your friends. …So that you never forget a feeling of gratitude… -->
**Seliph:** {pause 16}{font_0}…Y-yes… Mother!
{pause 30}I have defeated the Emperor!
{pause 20}I have avenged Father!{wait_press}
<!-- lit: [POL] …Y-yes… Mother {-ue}! I have at last defeated Emperor Arvis! I have cleared Father {-ue}'s bitter regret! -->
**GhostDeirdre:** {scroll_all}
{font_0}I see…
Then Julius and Julia…
<!-- lit: I see…, then Julius and Julia… -->
**Seliph:** {pause 25}{font_0}Julius and Julia?!
Mother, how do you
know those two?{wait_press}
<!-- lit: [POL] Julius and Julia?! Why does Mother {-ue} know [HON] the two of them? -->
**GhostDeirdre:** {scroll_all}
{font_0}…
<!-- lit: … -->
**Seliph:** {pause 25}Mother…?
<!-- lit: Mother {-ue}…? -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 40}\
@left GhostSigurd
{font_0}Seliph.
<!-- lit: Seliph. -->
{play_song $53}{pause 20}\
**Seliph:** {pause 30}{font_0}Who are you?
Can it be… Father?!
<!-- lit: You {neutral}…? Surely not… Father {-ue}?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
{font_0}Seliph, be not proud.
It was not your strength
that brought Arvis down…\
<!-- lit: Seliph, you must not be conceited [ARC]. That Arvis fell is not your {direct} power… -->
**Seliph:** {pause 25}{font_0}Father… What do you mean?!
<!-- lit: Eh? Father {-ue}… what on earth is that?! -->
{wait_press}
**GhostSigurd:** {scroll_all}
{font_0}Seliph, learn the sorrow
of others. Truth is not
one thing alone.‖

Fail to see it, and this war
will have no meaning…
<!-- lit: Seliph, know people's sorrow. The truth is not only one.
‖ If you do not understand that, this war will become meaningless [ARC], I suppose… -->
{pause 30}{unload_portrait}
**Seliph:** {pause 25}{font_0}F-Father! Please, wait!
<!-- lit: [POL] F-Father {-ue}! Please wait! -->
{wait_press}{left}{scroll_all}

{close_box}{pause 16}{open_box}{font_0}…Take good care of yourself…
<!-- lit: [POL] …Take care of your body, you see… -->
**Seliph:** {pause 25}Mother…
<!-- lit: Mother {-ue}… -->
{wait_press}

## Chalphy Seized: the Ending

### Ending

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Well done, Seliph.
Look there.
<!-- lit: Seliph, you did well. Look, take a look. -->
‖

The people have come in crowds
to welcome you home.
See how glad they all are.\
<!-- lit: The citizens, celebrating your {direct} return, are coming crowding in in great numbers. Everyone looks truly happy. -->
**Seliph:** {pause 16}Yes… I see.
So this is my homeland.
It feels so warm.‖‖
<!-- lit: Yeah, that's right. This is the homeland, isn't it. I get a very warm feeling. -->

But I cannot be glad,
not yet, not with all my heart…
<!-- lit: But still, from the heart I cannot rejoice… -->
‖

**OldLewyn:** You fear for Julia.
Seliph, do you love her?
<!-- lit: You're worried about Julia, aren't you. Seliph, do you like her? -->
**Seliph:** {pause 16}It isn’t like that, but…
<!-- lit: It's not like that, but… -->
{wait_press}
**OldLewyn:** {scroll_all}
The townsfolk say she was
taken away by Manfroy,
the Archbishop.‖
<!-- lit: According to the talk of the town's people, she was taken away by Archbishop Manfroy, apparently [SAY]. -->

Most likely she was carried
off somewhere in Grannvale.
<!-- lit: She was probably carried off somewhere in Grannvale, I suppose. -->
**Seliph:** {pause 16}Lewyn, Emperor Arvis has fallen,
and I have avenged Father.
Yet somehow, it feels hollow.{wait_press}
<!-- lit: Lewyn, Emperor Arvis has fallen, and I was able to clear Father {-ue}'s bitter regret too. But, somehow, it feels empty. -->
**OldLewyn:** {scroll_all}
That is because this war
is not over yet.
<!-- lit: That is because this battle has not ended yet. -->
‖

Far from it.
The true war begins now.
<!-- lit: Far from it, the real battle begins from now. -->
‖

And when this Holy War is done,
then at last you will know
the truth, the whole of it.{wait_press}
<!-- lit: And when this Holy War ends, you {direct} will for the first time come to know all of the truth. -->

## Talks

### Talk Leif-Altena

#### `LeifAltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Leif
@right Altena
**Leif:** Sister, what is it?
You seem a little weary.
<!-- lit: [POL] Elder sister {-ue}, what has happened [HON]? You look a little tired, but… -->
**Altena:** {pause 16}{font_0}Oh, Leif…
No, it is nothing.
Do not worry.{wait_press}
<!-- lit: Ah, Leif… No, it's nothing. Don't mind it. {feminine} -->
**Leif:** {scroll_all}
{font_0}If you say so…
‖

But if I can do anything,
anything at all, tell me.
I want to help you, Sister.\
<!-- lit: [POL] If that is so, it is fine, but…
‖ If it is something I can do, please say anything. Elder sister {-ue}'s strength [HON], I want to be. -->
**Altena:** {pause 16}{font_0}Thank you, Leif… The truth is,
I was thinking of Arion.
<!-- lit: Thank you, Leif… The truth is, you see, I was thinking about Arion. {feminine} -->
{wait_press}
**Leif:** {scroll_all}
{font_0}I thought as much…
They say Prince Arion
was carried off by someone.\
<!-- lit: [POL] As I thought, that was it… Prince Arion was carried off by someone, they say [SAY], is that right. -->
**Altena:** {pause 16}It was Prince Julius
who took him, they say…
<!-- lit: [POL] The one who carried him off is Imperial Prince Julius, I hear [SAY]… -->
{wait_press}
**Leif:** {scroll_all}
Prince Julius of the Empire?!
But to what end?
<!-- lit: Imperial Prince Julius of the Empire?! But for what on earth? -->
**Altena:** {pause 16}{font_0}To win him over, I think.
<!-- lit: [POL] Probably it is in order to draw him over to our side as an ally, I suppose. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}Then must we fight
the knights of Thracia
again?\
<!-- lit: [POL] In that case, will it again become a fight with the Thracian knightly order? -->
**Altena:** {pause 16}{font_0}Yes, if this goes on…
It grieves me so…
<!-- lit: [POL] Yes, if it stays as it is… I cannot but be regretful… -->
{wait_press}
**Leif:** {scroll_all}
{font_0}But, Sister, I think it is good.
<!-- lit: [POL] But, elder sister {-ue}, I think it was good. -->
**Altena:** {pause 16}{font_0}What…? Why?
<!-- lit: Eh… why? -->
{wait_press}
**Leif:** {scroll_all}
{font_0}Because Arion is not dead.
While he lives, there is hope.‖

Sister, it will be all right.
In time, all will be well.
Please, do not give up.\
<!-- lit: [POL] Because Arion had not died, and in that case there is still hope, isn't there.
‖ Elder sister {-ue}, it will be all right. As time passes, everything will go well. Please, do not give up. -->
**Altena:** {pause 16}{font_0}Leif… Thank you.
Somehow, I feel stronger now.
<!-- lit: [POL] Leif… thank you. Somehow, I have started to feel energetic. -->
{wait_press}
**Leif:** {scroll_all}
{font_0}I am glad. To see you sad
is more than I can bear.
‖

I want you to be happy, Sister.
And for that,
I would do anything!{wait_press}
<!-- lit: [POL] I'm glad. Elder sister {-ue}'s sad-looking figure [HON], even just to see it is painful.
‖ [PLN] I want elder sister {-ue} to become happy. [POL] If it is for that, I will do anything at all [HON]! -->

### Talk Shannan-Seliph

#### `ShannanSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Shannan
@right Seliph
**Shannan:** {font_0}You have grown strong, Seliph.
Truly the son of Lord Sigurd
and Lady Deirdre.‖

I am no match for you now.\
<!-- lit: Seliph has grown strong. As expected of the child of Sigurd-dono and Deirdre-sama. Now, someone like me does not even reach your feet {idiom: cannot compare}. -->
**Seliph:** {pause 16}{font_0}I owe it all to you, Shannan.
‖‖

When I was small,
you taught me the sword.
That is how I grew so strong.‖
<!-- lit: That too is thanks to Shannan.
‖ Because when I was small you {neutral} taught me the sword, I was able to become this strong. -->

**Shannan:** {font_0}Heh… You…
<!-- lit: [CAS] [wry] …The type of guy that you {direct} are… -->
**Seliph:** {pause 16}{font_0}Shannan, you seem tired.
If only I could give you
some of my strength…{wait_press}
<!-- lit: Shannan seems a little tired. If I could share my strength with you, it would be good, but… -->
**Shannan:** {scroll_all}
{font_0}Come now,
am I an old man to you too?
I am still young, you know.\
<!-- lit: Hey, hey, do you intend to treat even me as an old person? Even like this, I am still young, you know. -->
**Seliph:** {pause 16}{font_0}Oh, I’m sorry, I didn’t mean…
<!-- lit: Ah, sorry, I didn't mean it like that… -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}Heh. No matter.
I will take the thought,
and thank you for it.{wait_press}
<!-- lit: [amused] It's fine. That feeling, I will gratefully receive. -->

### Talk Coirpre-Altena

#### `CoirpreCharlot_AltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Coirpre
@right Altena
**Coirpre:** {font_0}Lady Altena, are you hurt?
<!-- lit: [POL] Altena-sama, are you uninjured [HON]? -->
**Altena:** {pause 16}{font_0}Oh, {child_name Coirpre}.
Thank you. I am all right.
<!-- lit: [POL] Oh my {feminine}, [Coirpre/Charlot]. Thank you, I am fine. -->
‖‖

You must be careful too.
Do not push yourself.
<!-- lit: It is you {neutral} who should be careful, you know. Pushing yourself is no good. -->
‖

**Coirpre:** {font_0}Um… Lady Altena…
<!-- lit: Um… Altena-sama. -->
**Altena:** {pause 16}Yes? What is it?
<!-- lit: Eh, what is it? -->
{wait_press}
**Coirpre:** {scroll_all}
{font_0}I want to cast the Ochain
on you, to ward off spells.
<!-- lit: I want to cast Ochain on Altena-sama, for her. -->
**Altena:** {pause 16}You worry for me, because
magic is my weakness.
<!-- lit: Because my magic defense is low, you are worrying about me, aren't you. {feminine} -->
‖‖

But that spell is dangerous,
is it not? Let it be, {child_name Coirpre}.‖
<!-- lit: But that incantation is dangerous, is it not? It's all right, [Coirpre/Charlot]. {feminine} -->

I am glad you thought of me,
but I will not put you in danger.
<!-- lit: As for your {neutral} feeling, I am happy, but [POL] I do not want to have you {neutral} meet a dangerous experience. -->
‖

**Coirpre:** {font_0}You were always kind to me,
when I had no mother.
<!-- lit: [POL] Altena-sama doted on [HON] me, who has no mother. -->
‖

Please!
Let me help you too!\
<!-- lit: [POL] Please! Please let me help with something too!! -->
**Altena:** {pause 16}{child_name Coirpre}{font_0}… Very well.
I will accept it, gladly.
<!-- lit: [Coirpre/Charlot]… [POL] Understood. [PLN] Your {neutral} feeling, I will gratefully receive [HON]. {feminine} -->
‖‖

But promise me:
never push yourself.
Can you swear to that?‖
<!-- lit: But it's a promise, you know. Never push yourself, okay. Can you swear that you can keep the promise? {feminine} -->

**Coirpre:** {font_0}Yes! I promise!
I won’t push myself, I swear!
<!-- lit: [POL] Yes! I promise. Because I will absolutely not push myself! -->
**Altena:** {pause 16}{font_0}Then I will ask it of you.
Thank you, {child_name Coirpre}.{wait_press}
<!-- lit: [POL] Well then, please. I'm counting on you, [Coirpre/Charlot]. -->
**Coirpre:** {scroll_all}
{font_0}Yes, my lady!
<!-- lit: [POL] Yes, understood. -->
‖

…O mighty Bragi,
grant unto this one
thy great and holy power…{wait_press}
<!-- lit: [ARC] …O great god Bragi, to this person, deign to give the mighty power of the god… -->

### Talk Febal-Lana

#### `FebalAsaello_LanaMuirneTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Febal
@right Lana
**Febal:** {font_0}You…
Skinny little thing, but you’ve
got nerve. Aren’t you scared?\
<!-- lit: [CAS] You {direct}… With a delicate body, you're quite a guy. Aren't you scared? -->
**Lana:** {pause 16}I’d be lying if I said no.
But thinking of those children,
I can’t just sit still.{wait_press}
<!-- lit: [CAS] To say I'm not scared would become a lie. But when I think of the captured children, I can't stay still. {feminine} -->
**Febal:** {scroll_all}
{font_0}Huh. You like kids, then.
<!-- lit: Hmm, so you like children? -->
**Lana:** {pause 16}{font_0}Yes, I love them.
<!-- lit: Yeah, I love them. -->
‖‖

{child_name Febal}, I hear you raised
orphaned children.
I think that’s wonderful.‖
<!-- lit: [Febal/Asaello] was raising children who had lost their parents, I hear [SAY]. I think it's an admirable thing. {feminine} -->

**Febal:** {font_0}It wasn’t like that…
{child_name Patty} made me, that’s all.
Not like I’m fond of kids.\
<!-- lit: [CAS] It's not like that… Because I was told by [Patty/Daisy], I had no choice, you know. It's not as if I particularly like children. -->
**Lana:** {pause 16}{font_0}Hee hee. Liar.
I saw it.
<!-- lit: [amused] Nothing but lies. I saw it, you know. {feminine} -->
‖‖

When you left to join the army,
the little ones all clung
to you, crying.‖
<!-- lit: When you {neutral} joined the Liberation Army and left the country, all the little children were clinging to you and crying. {feminine} -->

They thought of you
as their father.
<!-- lit: The children thought of you {neutral} like a father. -->
‖

**Febal:** {font_0}C-cut it out…
I just…
I’m off. See you!{pause 48}{scroll}
<!-- lit: S-stop it… I, just… I'm going now, bye! -->

{close_box}{unload_portrait}
**Lana:** {font_0}Hee hee. Oh, {child_name Febal}…
<!-- lit: [amused] [Febal/Asaello], honestly… -->
{wait_press}

### Talk Lester-Patty

#### `LesterDeimne_PattyDaisyTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lester
@right Patty
**Lester:** {font_0}Hey, {child_name Patty}.
Lively as ever, I see.
<!-- lit: Hey, [Patty/Daisy]. As ever, you're energetic, aren't you. -->
**Patty:** {pause 16}{font_0}Oh, {child_name Lester}.
Mind your own business.
<!-- lit: Oh my, [Lester/Deimne]. That's big meddling {idiom: none of your business}. {feminine} -->
{wait_press}
**Lester:** {scroll_all}
{font_0}See? Picking fights again.
That’s a bad habit of yours.
<!-- lit: Look, you're snapping at me again. That's your {direct} bad habit, you know. -->
**Patty:** {pause 16}{font_0}Says you, {child_name Lester}!
All you ever do is tease me.
<!-- lit: [Lester/Deimne], who says that, is the one who does nothing but tease me, isn't he? -->
{wait_press}
**Lester:** {scroll_all}
{font_0}Huh? Do I?
<!-- lit: [CAS] Huh, was it like that, now? -->
**Patty:** {pause 16}{font_0}You do! {child_name Lester}, you
don’t even see me as a girl.
<!-- lit: [CAS] That's right, [Lester/Deimne] doesn't think that I'm a woman, right? -->
{wait_press}
**Lester:** {scroll_all}
{font_0}Huh?
{child_name Patty}, you’re a girl?
<!-- lit: [CAS] Huh? [Patty/Daisy], she was a woman? -->
**Patty:** {pause 16}{font_0}…! …You idiot!
<!-- lit: ! …[RUD] Idiot!! -->
{wait_press}
**Lester:** {scroll_all}
{font_0}Sorry, sorry, it was a joke.
Come on, don’t be mad…
‖

It’s just, you’re on my mind,
so I tease you… Sorry.
<!-- lit: [CAS] Sorry, sorry, it's a joke. Look, I'm saying don't get angry…
‖ I, about you {direct}, I get concerned, you see. So, just, y'know… sorry. -->
**Patty:** {pause 16}On your mind? Meaning what?!
<!-- lit: What does "concerned" even mean! -->
{wait_press}
**Lester:** {scroll_all}
How can you be so dense?
I like you, all right? You!
<!-- lit: [CAS] What a dense guy you are! I like you, you see; you {direct}!! -->
{wait_press}

### Talk Nanna-Leif

#### `NannaJeanne_LeifTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Nanna
@right Leif
**Nanna:** {font_0}Lord Leif, I heard the towns
of Miletos were rich and fair,
yet now they lie in ruin…\
<!-- lit: Leif-sama, the towns of the Miletos region, though I had heard they were very rich places, have become so utterly ruined… -->
**Leif:** {pause 16}{font_0}Yes… I never thought
the Empire could be so cruel.
‖‖

These towns are markets
for goods of every kind,
‖

so in times of peace
they must’ve been so lively.
<!-- lit: Yeah… I did not think the Empire's rule would be this terrible.
‖ This area, since it is a commercial city where various goods gather,
‖ in peaceful times it surely would have been lively, I suppose. -->
‖

**Nanna:** {font_0}Yes. As a girl, I dreamed
of Miletos, its fair streets,
the rare things sold there…‖

It all seemed so wonderful…
<!-- lit: [POL] Yes, when I was a child I yearned. Miletos's beautiful townscape and the rare goods sold there…
‖ I thought it must surely be wonderful, and… -->
**Leif:** {pause 16}{child_name Nanna}{font_0}… When this war is over,
when there is peace,
let’s come back here together.{wait_press}
<!-- lit: [Nanna/Jeanne]… when this battle ends, when it becomes peaceful, let's come to this town once more, the two of us! -->
**Nanna:** {scroll_all}
{font_0}What…?
<!-- lit: Eh…? -->
**Leif:** {pause 16}Father and Mother came here,
just the two of them. They say
he bought her a pearl tiara.{wait_press}
<!-- lit: Father {-ue} and the others, you see, came to this town the two of them, and a cute tiara made of pearl, they were able to buy for Mother {-ue}, I hear [SAY]. -->
**Nanna:** {scroll_all}
{font_0}Yes…
<!-- lit: Yes… -->
**Leif:** {pause 16}{font_0}So, for you too…
<!-- lit: So, for you {familiar} too… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}Lord Leif…
<!-- lit: Leif-sama… -->
**Leif:** {pause 16}{font_0}Ha ha, what am I saying?
For now, though,
we must topple the Empire.‖‖

{child_name Nanna}, just a little longer.
Hold on!
<!-- lit: [CAS] Haha, what am I saying, I wonder. Anyway, now, we must defeat the Empire as early as even one day, right.
‖ [Nanna/Jeanne], it's just a little more patience. Do your best! -->
‖

**Nanna:** {font_0}Yes, Lord Leif!
<!-- lit: Yes! Leif-sama!! -->
{wait_press}

### Talk Oifey-Seliph

#### `OifeySeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Oifey
@right Seliph
**Oifey:** {font_0}Lord Seliph, across
the Miletos Strait lies
the Duchy of Chalphy.\
<!-- lit: [POL] Seliph-sama, if we cross the Miletos Strait, there it is already the Duchy of Chalphy. -->
**Seliph:** {pause 16}{font_0}Chalphy… Father’s homeland.
You must miss it, Oifey.
<!-- lit: The Duchy of Chalphy… the homeland of Father {-ue}, is it. Oifey must feel nostalgic, I suppose. -->
{wait_press}
**Oifey:** {scroll_all}
{font_0}I do, of course.
I have so many memories
of Chalphy.‖
<!-- lit: [POL] Yes, of course. In Chalphy there are many memories. -->

Lord Sigurd and Lady Ethlyn,
and the young knights,
Naoise, Alec… How we played!‖
<!-- lit: [POL] Things about Sigurd-sama and Ethlyn-sama; and also, with the young knights, Naoise and Alec and so on, I often played, too. -->

They were all such kind people.
<!-- lit: [POL] Because they were all nothing but kind people. -->
**Seliph:** {pause 16}{font_0}I see…
But I would not know.
I have never been there.{wait_press}
<!-- lit: Hmm… But I don't understand it, you know. Because I have never gone even once. -->
**Oifey:** {scroll_all}
{font_0}No, you have not. You were
born in Augustria, and raised
in Silesse and Isaach.‖
<!-- lit: [POL] That is so. Seliph-sama was born in Augustria and grew up [HON] in Silesse and Isaach. -->

Why, you have never once
set foot in Grannvale.
<!-- lit: [POL] If you think about it, into Grannvale, you have never once set foot, it follows. -->
**Seliph:** {pause 16}{font_0}Yes. Strange, is it not?
I, a prince of Grannvale…
As if I were fooling everyone.{wait_press}
<!-- lit: Yeah, but somehow it's strange. That I should be an imperial prince of Grannvale, and such… Somehow it seems as if I am deceiving everyone. -->
**Oifey:** {scroll_all}
I understand, my prince.
But you must understand, too,
how the powerless feel.‖
<!-- lit: [POL] I understand the imperial prince's feelings [HON]. However, the feelings of the people who do not hold power too, you ought to understand for them. -->

For years they have writhed
under the Empire’s tyranny,
{play_sfx2b $E1}longing for a savior to come.\
<!-- lit: [POL] For a long time they struggled and suffered under the Empire's oppressive rule, and had been longing for a savior to appear. -->
**Seliph:** {pause 16}{font_0}And this savior… is me?
<!-- lit: That savior, you're even saying it's me? -->
{wait_press}{play_song $87}\
**Oifey:** {scroll_all}
{font_0}Yes. They pray that Sigurd,
the hero, will come again,‖
<!-- lit: [POL] Yes, the people hope for the hero Sigurd's return and -->

and in the child of legend
he had by Princess Deirdre,
they see that hero reborn.\
<!-- lit: [POL] onto the legendary child that he is said [SAY] to have had with Imperial Princess Deirdre, that image they are overlaying. -->
**Seliph:** {pause 16}The child of legend…
Their zeal frightens me.
They look at me as if at a god…{wait_press}
<!-- lit: The legendary child, is it… I sometimes become afraid of the people's fervor. They look at me with eyes as if looking at a god… -->
**Oifey:** {scroll_all}
That is how cruelly
the Empire has used them.
<!-- lit: [POL] It is to say that the Empire's rule was that much harsh. -->
‖

Here in Miletos, too,
little children are taken,
and all who resist are slain.‖
<!-- lit: For example, even in this Miletos, young children are torn from their parents, and those who defy them meet slaughter to the last. -->

This is the work of devils,
not of men.
<!-- lit: [POL] This is the work of devils. It is not something humans do. -->
**Seliph:** {pause 16}{font_0}Oifey, do you believe too
that Arvis is the dark god?
<!-- lit: Does Oifey too think that Emperor Arvis is the dark god Loptyr? -->
{wait_press}
**Oifey:** {scroll_all}
The people seem to think so.
I do not.
<!-- lit: [POL] The people seem to think so, but I am different. -->
**Seliph:** {pause 16}{font_0}Then is Manfroy Loptyr?
<!-- lit: Then, Manfroy is Loptyr? -->
{wait_press}
**Oifey:** {scroll_all}
My prince… We must hurry.
The dark god is surely waking.
<!-- lit: [POL] Imperial prince… in any case, we must hurry. The dark god is surely in the course of awakening. -->
‖

If the people hail you
as a crusader, you must
answer their cry.{wait_press}
<!-- lit: [POL] If the people praise the imperial prince as a holy warrior, the imperial prince must answer that cry. -->

### Talk Seliph-Fee

#### `SeliphFeeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {font_0}Fee, Lewyn wants a word.
I’ll be over there,
so take your time.‖
<!-- lit: [CAS] Fee, Lewyn apparently has something to say to you {familiar} [SAY]. Since I'm going over there, you should talk at leisure. -->

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Fee, you are a stubborn one.
Just like Erinys in that.
<!-- lit: [CAS] Fee, you {direct} too are a stubborn fellow, aren't you. That kind of part is just like Erinys. -->
**Fee:** {pause 16}{font_0}…!
<!-- lit: ! … -->
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Do not be so angry.
I was wrong to ignore you.
I am sorry.\
<!-- lit: Don't get so angry. That I was ignoring you {direct} was bad of me. I'll apologize. -->
**Fee:** {pause 16}{font_0}Father, you are too cruel!
When I first saw you at Ribaut,
I could not believe my eyes.‖‖
<!-- lit: [POL] Father {-sama}, you are too cruel!! When I saw Father {-sama} for the first time at Ribaut's castle, I doubted my own eyes. -->

I was so happy…
The tears would not stop…
<!-- lit: [POL] I was happy… tears came out and would not stop… -->
‖

And still, Father,
you said not one word to me.
<!-- lit: Even so, Father {-sama} did not call out [HON] even a single word to me. -->
‖

Do you know how lonely I was,
Father?!
<!-- lit: [POL] How lonely I was, can Father {-sama} understand?! -->
‖

**OldLewyn:** {font_0}So you pretended
not to know me, too.
<!-- lit: And so you {direct} too were pretending not to notice? -->
**Fee:** {pause 16}{font_0}I made up my mind:
until you spoke to me first,
I would bear it…{wait_press}
<!-- lit: I decided. Until Father {-sama} would speak to me [HON], I would absolutely endure it, I said… {feminine} -->
**OldLewyn:** {scroll_all}
{font_0}Heh… You are a handful…
<!-- lit: [CAS] [wry] …What a troublesome fellow… -->
**Fee:** {pause 16}{font_0}Oh! …If you say such things,
I will never speak to you again!
<!-- lit: My! …If you're going to say things like that, I will no longer do you the favor of speaking! {feminine} -->
‖‖

It is because you are like this
that Mother Erinys…
<!-- lit: Because Father {-sama} is that kind of person, Mother {-sama} Erinys… -->
‖

**OldLewyn:** {font_0}Fee,
I know I did Erinys wrong.
<!-- lit: Fee, about Erinys, I think it was wrong. -->
‖

But that’s between
your mother and me.
You children, stay out of it!\
<!-- lit: But, you see, that is a problem of us husband and wife. It is not something for you {direct} lot to put a word in! -->
**Fee:** {pause 16}{font_0}Father!
<!-- lit: Father {-sama}!! -->
{wait_press}
**OldLewyn:** {scroll_all}
For now, think only of winning
this war.
Do you understand me, Fee?{wait_press}
<!-- lit: Now, think only of winning through this battle. Understood, Fee! -->

### Talk Seliph-Lene

#### `SeliphLeneTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Lene
**Seliph:** {font_0}Lene, Lewyn wants a word.
I’ll be over there,
so take your time.‖
<!-- lit: [CAS] Lene, Lewyn apparently has something to say to you {familiar} [SAY]. Since I'm going over there, you should talk at leisure. -->

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Lene, do not be so reckless.
Scar that pretty face,
and every man alive will weep.\
<!-- lit: Lene, don't do anything too reckless. If you even put a scar on your beautiful face, the men {belittling plural} would lament, you know. -->
**Lene:** {pause 16}{font_0}Say, Lewyn…
You wouldn’t know anything
about my mother, would you?{wait_press}
<!-- lit: [POL] Hey, Lewyn-san, about my Mom {-san}, do you not know [HON] anything? -->
**OldLewyn:** {scroll_all}
{font_0}Hm?
Why would I know your mother?
<!-- lit: Hm? Why is it that I know your {direct} mother, you say? -->
**Lene:** {pause 16}{font_0}Well, you know everything,
Lewyn.
<!-- lit: Because Lewyn-san knows [HON] everything. -->
{wait_press}
**OldLewyn:** {scroll_all}
You want to know about her?
<!-- lit: You want to know about your {direct} mother? -->
**Lene:** {pause 16}{font_0}Yes! And about my father, too.
<!-- lit: Yes! And also about Dad {-san}. -->
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Lene, you are you.
Pay no mind to your parents.
But I will tell you one thing.‖
<!-- lit: Lene, you {direct} are you {direct}. Don't worry about things like your parents. Only, I'll tell you just one thing. -->

Your parents loved each other
truly, and you were born of it.
That much is no lie.‖
<!-- lit: Your {direct} parents loved each other in earnest, and had a child called you {direct}. In that, there is no falsehood. -->

There was a sad parting,
but they watch over you still.
<!-- lit: There was a sad parting, but even now they are watching over you {direct}. -->
**Lene:** {pause 16}{font_0}All my life…
I’ve felt like someone
was watching over me.‖‖
<!-- lit: I… Since I was little, I always had the feeling of being watched over by someone. -->

So it was my father?
But if he’s alive,
why won’t he show himself?!‖
<!-- lit: Was that, as I thought, Dad {-san}? {feminine} But if he's alive, why doesn't he show himself to me! -->

I’ve waited and waited,
and I’m so lonely…
<!-- lit: Though I have been waiting all along, though I'm so lonely I can't bear it… -->
‖

**OldLewyn:** {font_0}Lene…
<!-- lit: Lene… -->
{wait_press}

### Talk Seliph-Tine

#### `SeliphTineTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {font_0}Tine,
Lewyn wants a word with you.
<!-- lit: Tine, Lewyn apparently has something to say to you {familiar} [SAY]. -->
‖

I’ll be over there,
so take your time.
<!-- lit: [CAS] Since I'll be over there, you should talk at your leisure. -->
‖

{close_box}{unload_portrait}
@left OldLewyn
{font_0}Tine,
Hilda was your aunt.
Is this fighting hard for you?\
<!-- lit: Tine, Hilda was your {direct} aunt, wasn't she? Is the fighting painful? -->
**Tine:** {pause 16}{font_0}No. Lady Hilda
was a very frightening woman…
<!-- lit: [POL] No, because Hilda-sama was a very terrifying person [HON]… -->
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Did she mistreat you?
<!-- lit: Were you mistreated? -->
**Tine:** {pause 16}{font_0}Yes. She cursed me often,
and struck me, and called
my mother a traitor…{wait_press}
<!-- lit: [POL] Yes, many times I was foully cursed at and beaten. Saying that my Mother {-sama} was a betrayer… -->
**OldLewyn:** {scroll_all}
{font_0}Your mother was Tailtiu…
<!-- lit: Tine's mother was Tailtiu, wasn't she… -->
**Tine:** {pause 16}{font_0}Yes. After Belhalla, Mother
fled to Silesse with Brother
Arthur, and there I was born.‖‖
<!-- lit: [POL] Yes, after the Battle of Belhalla, together with elder brother {-sama} Arthur she fled to Silesse, and gave birth to me there. -->

My father, they say, is dead…
<!-- lit: [POL] It seems Father {-ue} passed away [HON] [SAY]… -->
‖

**OldLewyn:** {font_0}I see… And then, to Ulster?
<!-- lit: I see… After that, to the Kingdom of Ulster? -->
**Tine:** {pause 16}{font_0}Yes. King Bloom’s men
came to Silesse and took us
away by force.‖‖
<!-- lit: [POL] Yes, King Bloom's subordinates came to Silesse and forcibly took us away. -->

That is where Mother died…
<!-- lit: [POL] There, Mother {-sama} passed away… -->
‖

**OldLewyn:** {font_0}You must have suffered so…
<!-- lit: You must have gone through a terribly painful experience… -->
**Tine:** {pause 16}{font_0}Yes…
Hilda hated Mother so…
<!-- lit: Yes… Hilda {yobisute} made Mother {-sama} the enemy of her eyes {idiom: had it in for her}… -->
‖‖

Mother bore it for my sake,
but I do not think a day passed
that her tears were dry…‖
<!-- lit: [POL] Mother {-sama} endured [HON] for my sake, but I think there was not a day her tears dried… -->

**OldLewyn:** {font_0}Ah… I see…
<!-- lit: [sigh] …I see… -->
**Tine:** {pause 16}{font_0}Lord Lewyn? …What is wrong?
<!-- lit: [POL] Lewyn-sama? …Is something the matter [HON]? -->
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Hm… Why do you ask?
<!-- lit: Hm… Why? -->
**Tine:** {pause 16}{font_0}Because… your eyes…
<!-- lit: Because, in Lewyn-sama's eyes… -->
{wait_press}
**OldLewyn:** {scroll_all}
{font_0}Oh… This…
Only sweat. Pay it no mind…
<!-- lit: Ah, yeah… this… This is sweat, don't mind it… -->
{wait_press}

## Villages and Civilians

### Rescue 1

#### `CivilianRescued1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}Huh? The Liberation Army?
Wow, you came for us!
<!-- lit: [CAS] Eh, the Liberation Army? Whoa, you came for us! -->
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}It’s the Liberation Army!
Wow, look at you!
<!-- lit: Ah, it's the Liberation Army! Whoa, so cool!! -->
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallBoy
{font_0}Huh? You’re a crusader?
Really? Hmm…
<!-- lit: [CAS] Eh? You {neutral} are a holy warrior? Really? Hmm… -->
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}Oh, a crusader…
Wah… I was so scared!
<!-- lit: Ah, holy warrior-sama… Waaah, I was scared! {childish} -->
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}You’re the Liberation Army?
Ooh… You’re wonderful…
<!-- lit: Are you {neutral} the Liberation Army? {feminine} Oh, how lovely… -->
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianSmallGirl
{font_0}Thank you for saving me.
<!-- lit: Thank you for saving me. -->
{wait_press}

### Village 1

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Oh, you are a crusader!
I beg you, save our children!
<!-- lit: [POL] Ah, holy warrior-sama! Please save [HON] our children!! -->
‖

Our children are to be offered…
offered up to the dark god!
<!-- lit: [POL] The children, as ritual sacrifices… They will be made ritual sacrifices to the dark god! -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}Queen Hilda of Kronos
is a fiend.
<!-- lit: Queen Hilda of Kronos is a terrifying woman. -->
‖

She’s joined the dark priests.
She steals children by force,
and kills their wailing mothers.‖
<!-- lit: Joining hands with the dark priests, she forcibly snatches away the children, and nonchalantly kills the mothers who cry and scream. -->

That one isn’t human.
She’s a devil of a woman…
<!-- lit: She {contempt} is not human. She is a woman just like a devil… -->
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
<!-- lit: [ARC] Long ago, the war between the Loptyr Empire and the Twelve Holy Warriors spanned the length of fifteen years,
‖ involving all of this continent, it was waged.
‖ And in the end, by Saint Heim, the incarnation of the dark god, Emperor Gair XVII, was defeated, and at last light returned.
‖ However… the dark god has revived again. O holy warrior, please protect us… -->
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
<!-- lit: [POL] Imperial Prince Julius is a terrifying person [HON].
‖ When one looks at those eyes, it is as if, like being drawn in, one ends up losing oneself.
‖ Among my friends too, there are many girls who adored Julius-sama and went to Belhalla. But everyone has gone missing… -->

#### `Village5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Defeat Prince Julius?
Never, as you are now.
‖

It is cruel, but at times,
some must be sacrificed…
<!-- lit: [ARC] Doing such a thing as defeating Imperial Prince Julius is absolutely impossible for you {direct} now.
‖ It is pitiful, but at times sacrifice is also necessary… -->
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
<!-- lit: [POL] That the rite of ritual sacrifice began is a recent thing.
‖ Until then, I have heard that Emperor Arvis did not permit [HON] it, but what on earth could have happened [HON] to him?
‖ I beg you, since I will present [HON] this Magic Ring to you, please save [HON] the children! -->

## Battle Quotes

### Battle Arvis

#### `ArvisBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right OldArvis
{font_0}Heh. Sad creatures.
Burn in my hellfire!
<!-- lit: [wry] Pitiable wretches! Be burned in my flames of hell! -->
{wait_press}

### Battle Hilda

#### `HildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueHildaChFinal
{font_0}Father, husband,
son… Now know
my hatred!{wait_press}
<!-- lit: My father's, my husband's, my son's grudge… learn it to your cost!! -->

### Battle Morrigan

#### `MorriganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}Learn the terror
of my dark magic,
to the marrow!{wait_press}
<!-- lit: The terror of my dark magic, learn thoroughly [ARC] to your cost! -->

### Battle Julius

#### `JuliusBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Julius
{font_0}Heh heh heh… Ishtar,
I win.
<!-- lit: [smug] …Ishtar, it's my win, isn't it. -->
{wait_press}

### Battle Ishtar

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}Lord Julius,
it seems I win.
<!-- lit: [POL] Julius-sama, it seems to be my win, doesn't it. -->
{wait_press}

### Battle Seliph-Arvis

#### `SeliphArvisBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Seliph
@right OldArvis
**Seliph:** {font_0}Emperor Arvis!
Why did you…
my father…\
<!-- lit: Emperor Arvis! Why did you {neutral}… my father… -->
**OldArvis:** {pause 16}Seliph… You came.
Your courage
does you credit.‖‖
<!-- lit: Seliph, is it… You've done well to come. That courage, I shall praise. -->

But you too shall burn
in my flames. Father
and son, both so sad…{wait_press}
<!-- lit: However, you {direct} too are fated to be burned by my flames. Parent and child alike, what pitiable things… -->

### Battle Riddell

#### `RiddellBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueRiddell
A real battle,
at long last.
My thanks.{wait_press}
<!-- lit: It looks like I'll be able to have a proper battle for the first time in a while. I thank you. -->

### Battle Tine-Hilda

#### `TineLinda_HildaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left HildaCh10
@right Tine
**HildaCh10:** {font_0}Ho ho! {child_name Tine}, is it?
That woman’s brat.
Just as ungrateful.\
<!-- lit: [CAS] [gloating] Why, if it isn't [Tine/Linda]! Just as expected, you're the daughter of that woman {=Tailtiu or Linda's mother}, aren't you. The ungrateful part is an exact likeness. -->
**Tine:** {pause 16}{font_0}Hilda… It was you…
Mother…
<!-- lit: Hilda {yobisute}… Because of you {neutral}, Mother {-sama}—! -->
{wait_press}
**HildaCh10:** {scroll_all}
{font_0}Ah, that woman.
She was an eyesore.
So I hounded her,‖

hounded her, hounded
her to the end.
Ho ho! Happy days…\
<!-- lit: [CAS] Ah, that woman was an eyesore, you see. I bullied, and bullied, and bullied her to the utmost. [gloating] Those days were fun, weren't they… -->
**Tine:** {pause 16}{font_0}…! …I cannot
forgive you…
<!-- lit: ! …Unforgivable… -->
{wait_press}
**HildaCh10:** {scroll_all}
{font_0}Don’t take that tone,
girl! What can a chit
like you do?‖
<!-- lit: [CAS] Don't talk like a grown-up! What can a little girl like you {direct} do? -->

I’ll send you to hell
just like that woman!
<!-- lit: You {direct} too, just like that woman, I myself will send to hell!! -->
{wait_press}

### Battle Seliph-Hilda

#### `SeliphHildaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right HildaCh10
{font_0}You’re Seliph!
<!-- lit: You {direct} are Seliph, aren't you! -->
‖

Ngh… Because of you,
Bloom and Ishtore…
I’ll never forgive you!{wait_press}
<!-- lit: [gritted] …Because of you {direct}, Bloom and Ishtore… I won't forgive you!! -->

### Battle Zagan

#### `ZaganBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Zagan
{font_0}Heh heh heh…
Curse your ill luck…
<!-- lit: [smug] …Curse your own [ARC] misfortune… -->
{wait_press}

## Deaths

### Death Arvis

#### `DeathQuote/Gen2EnemyNPC/ArvisCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right OldArvis
{font_0}…Deirdre… Julia…
<!-- lit: …Deirdre… Julia… -->
{pause 200}\

### Death Hilda

#### `DeathQuote/Gen2EnemyNPC/HildaCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueHildaChFinal
{font_0}Ngh… How dare they…
I’d best withdraw…
<!-- lit: [CAS] [gritted] …What a thing this is… Here, shall I retreat for now… -->
{pause 200}\

### Death Ishtar

#### `DeathQuote/Gen2EnemyNPC/IshtarCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Ishtar
{font_0}What? Why…
<!-- lit: Eh? Why… -->
{pause 200}\

### Death Julius

#### `DeathQuote/Gen2EnemyNPC/JuliusCh10`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Julius
The game is over.
We go home.
<!-- lit: Playtime is over, we're going home. -->
{pause 200}\

### Death Morrigan

#### `DeathQuote/Gen2EnemyNPC/Morrigan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMorrigan
{font_0}Archbishop Manfroy…
Forgive me…
<!-- lit: Archbishop Manfroy… Forgiveness [HON]… -->
{pause 200}\

### Death Riddell

#### `DeathQuote/Gen2EnemyNPC/Riddell`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueRiddell
{font_0}Heh… This too
is Heaven’s will…
<!-- lit: [wry] …Is this too heaven's decree… -->
{pause 200}\

### Death Zagan

#### `DeathQuote/Gen2EnemyNPC/Zagan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Zagan
{font_0}Archbishop Manfroy,
grant me pardon…
<!-- lit: Archbishop Manfroy, grant forgiveness [HON] [ARC]… -->
{pause 200}\
