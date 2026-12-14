# Chapter 4

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Stunned by a blow
he never foresaw‖

and branded a traitor
by the land he loved,‖

{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [36, 6]}{font_0}Sigurd fled north, heartsick,
{wmm [68, 76], WMM_Slot6, WMM_OrgahilToSailane}to the free land of Silesse.{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{clear_wmm WMM_Slot6}{scroll}

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Founded by Ced,
the wind’s own Crusader,‖

{wm_highlight WMH_Silesse}{font_0}the Kingdom of Silesse
held to strict neutrality.‖

For longer than a century,
her shield of wings and wind‖

had kept her free
of foreign foes.‖

{wm_clear_highlight}{font_0}Yet in the years
{wmm [157, 99], WMM_Slot6, WMM_SilesseCastles}since the last king died,‖

strife within his family has
threatened the peace outside.{clear_wmm WMM_Slot6}‖

{wmm [92, 148], WMM_Slot6, WMM_Silesse}The late king had a son,
{wm_load_portrait WM_PortraitSlot1, PortraitLewyn}{wm_fade_in_portrait WM_PortraitSlot1, [40, 96]}{font_0}Prince Lewyn, by Queen Rahna.{clear_wmm WMM_Slot6}‖

But he also had two brothers
who rejected Lewyn’s right.‖

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueDecair}{wm_fade_in_portrait WM_PortraitSlot2, [192, 80]}{font_0}The ambitious Duke Decair
{wmm [164, 116], WMM_Slot6, WMM_ZaxonCh04}holed up in Zaxon Castle,{clear_wmm WMM_Slot6}‖

while, as if in answer,
{pause 2}{wm_load_portrait WM_PortraitSlot3, PortraitDialogueMyos}{wm_fade_in_portrait WM_PortraitSlot3, [136, 8]}{font_0}his younger brother Myos‖

{wmm [172, 11], WMM_Slot6, WMM_Tofa}began to muster men
at Tofa Castle.{clear_wmm WMM_Slot6}‖

{font_0}So Lewyn left his homeland,
for he saw no other way.{wm_fade_out_portrait WM_PortraitSlot1}‖

Still the royal brothers were
insatiable.‖

Now sad Silesse herself
is soon to burn with war,‖

with her fair fields for
tinder.{pause 32}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}‖

## The Opening: Sailane

### If Lewyn Is Dead: Rahna Visits Sigurd

#### `OpeningLewynDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Queen Rahna
has come to see you.\
**Sigurd:** {pause 16}Queen Rahna?
{wait_press}{left}{scroll_all}

@swap left Rahna
Lord Sigurd, how do you find
life at Sailane Castle?
Have you grown used to it?\
**Sigurd:** {pause 16}Yes, thank you.
I am deeply grateful for
your kindness, Lady Rahna.{wait_press}
**Rahna:** {scroll_all}
So small a castle must bring
many discomforts, I know.
Pray bear with it a little longer.‖

I have written letter upon
letter to Belhalla, attesting
to your innocence,‖

but King Azmur has sent
no answer still.\
**Sigurd:** {pause 16}No doubt Chancellor Reptor
has suppressed them.
Just as he betrayed my father…{wait_press}
**Rahna:** {scroll_all}
Lord Sigurd, I know how you
must feel, yet you must not
be hasty.‖

Nor must you harbor malice.
Nothing is born of hatred.
I will find a way, I promise.‖

Only wait a little longer.\
**Sigurd:** {pause 16}Thank you, Lady Rahna.
I scarce know how to thank
you as you deserve…{wait_press}
**Rahna:** {scroll_all}
Think nothing of it.
Oh, and Lord Sigurd—
‖

they say there has been
happy news in Grannvale.\
**Sigurd:** {pause 16}Happy news?
{wait_press}
**Rahna:** {scroll_all}
Yes. It seems the late Prince
Kurth had a daughter.
Now she has been found,‖

and the whole realm is
in an uproar.\
**Sigurd:** {pause 16}What?! Can that be true?
{wait_press}
**Rahna:** {scroll_all}
King Azmur met her himself
and knew her at a glance,
so they say.‖

She bears the brand of Naga,
so there is no doubt she is of
Belhalla’s direct line.\
**Sigurd:** {pause 16}I see… That is good.
Then the royal blood will not
die out.{wait_press}
**Rahna:** {scroll_all}
And more: they say the
princess and Lord Arvis
are in love.‖

The king has given his blessing,
and a grand wedding is soon
to be held.\
**Sigurd:** {pause 16}With Lord Arvis?
{wait_press}
**Rahna:** {scroll_all}
Those who saw her say
the princess is most lovely,
and well matched with him.‖

Both looked so happy,
I am told.‖

Ah, youth is a lovely thing.
You too, Lord Sigurd—
Ah… forgive me…‖

Your wife…\
**Sigurd:** {pause 16}My wife… Deirdre
is still gone…‖‖

Over a year has passed,
and Seliph has grown so big,
but I still cannot find her.‖

**Rahna:** Lord Sigurd, do not lose heart.
You will find her, I know it.\
**Sigurd:** {pause 16}Yes. I believe it too.
I cannot help feeling
we shall meet again.‖‖

@swap right Manya1
Lady Rahna, night will soon
fall. We ought to be setting
out for home.‖

@swap right Sigurd
**Rahna:** Oh, is it so late?
Lord Sigurd, one last word
before I go.‖

Beware of Duke Myos of Tofa.
He has long coveted this castle
for his own.‖

He may strike at any hour.
If war comes, we ought to
send you aid, but…\
**Sigurd:** {pause 16}Duke Decair of Zaxon
has his eyes on Silesse.
You must not lower your guard.‖‖

Sending troops for our sake
would play straight into
Duke Decair’s hands.‖

Have no fear for us.
My own company alone will
scatter Tofa’s host.‖

**Rahna:** True enough.
You are seasoned warriors,
after all.‖

Oh, how I have chattered on!
Well then, Lord Sigurd,
keep well.\
**Sigurd:** {pause 16}And you, Lady Rahna.
Pray take care on the road.
{wait_press}

### If Erinys Is Dead: Lewyn and Rahna

#### `OpeningErinysDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter04OpeningLewynDead}{scroll_all}

{unload_portrait}{close_box}
@right Lewyn
Mother! That’s hardly fair.
‖

You’ll talk the night away
with Lord Sigurd, and then
ignore your own son?‖

{left}
My child abandoned me
two years ago and wandered
off to some distant land.‖

I know no such person.\
**Lewyn:** {pause 16}Ha ha. You’ve got me there.
Are you still angry with me,
Mother?{wait_press}{left}{scroll_all}

Of course I am. You have no
notion how I worried,
how lonely I was.‖

Better to believe I had
no such cold-hearted
son at all!\
**Lewyn:** {pause 16}Well, I had my reasons,
you know—but let’s leave
that aside.‖‖

Here I am, home safe
and sound. Isn’t it time
you forgave me?‖

I’ll be a dutiful son from
now on. Shall I rub
your shoulders?‖

{left}
Oh! Treating me like
an old woman now!‖

Lewyn, there is much
I must speak with you about.
Come to Silesse soon.‖

Do not forget!\
**Lewyn:** {pause 16}Ah, well… what can a man do?
{wait_press}

### If Lewyn and Erinys Live: Manya, Lewyn and Erinys

#### `OpeningLewynErinysAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter04OpeningErinysDead}{left}{scroll_all}

@swap left Manya1
{font_0}Prince Lewyn, Queen Rahna
may speak sharply, but in truth
she is overjoyed.‖

Ever since you came safely
home, her heart has lightened.\
{right}
{pause 16}Thank you, Manya.
I leave Mother in your care.
{wait_press}
**Manya1:** {scroll_all}
Upon my word as captain of
Silesse’s Pegasus Knights,
I shall guard her with my life.‖

You need have no fear,
my prince.\
{right}
{pause 16}Thank you. And what of Erinys?
Are you sure about leaving
her here?{wait_press}
**Manya1:** {scroll_all}
My sister… If it please you,
my prince, keep her by your
side. She is…\
@swap right Erinys
Sister!
{wait_press}
**Manya1:** {scroll_all}
Oh, Erinys! Were you there?
**Erinys:** {pause 16}Please do not say such things
to Prince Lewyn.
{wait_press}
**Manya1:** {scroll_all}
Oh—sorry, Erinys.
You’re right, I spoke out of turn.
‖

Erinys, I return to Silesse
with Queen Rahna now.
‖

Guard Prince Lewyn well.
Do your best.\
**Erinys:** {pause 16}Oh, Sister…
{wait_press}

### Departures

#### `OpeningQuanEthlynFinnLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}Sigurd, I am returning
to Leinster for a time.
‖

I mean to lead Leinster’s host
back to your aid, and soon.
Till we meet again.‖

@swap left Ethlyn
Brother, I go home with Quan,
but I swear we shall return.
Keep well until then.‖

@swap left Finn
Lord Sigurd, I thank you for
all your kindness. I shall
attend Lord Quan home.‖

The day will surely come
when the stain on your name
is cleared. Keep heart, my lord.\
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}

#### `OpeningQuanEthlynLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Quan
@right Sigurd
**Quan:** {font_0}Sigurd, I am returning
to Leinster for a time.
‖

I mean to lead Leinster’s host
back to your aid, and soon.
Till we meet again.‖

@swap left Ethlyn
Brother, I go home with Quan,
but I swear we shall return.
Keep well until then.\
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}

#### `OpeningFinnLeave`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Finn
@right Sigurd
**Finn:** {font_0}Lord Sigurd, I thank you for
all your kindness.
‖

I return to Leinster with
Lord Quan to muster
reinforcements for you.‖

The day will surely come
when the stain on your name
is cleared. Keep heart, my lord.\
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}

### Myos and Dithorba

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMyos
@right Dithorba1
**Myos:** {font_0}Dithorba, is all
in readiness?\
**Dithorba1:** {pause 16}Yes, my lord. Bishop Kabeiri’s
wind mages wait in the woods
by Sailane for your command.{wait_press}
**Myos:** {scroll_all}
Good. Order Kabeiri to strike
Sailane at once!‖

And Dithorba—your Pegasus
Knights know their part?\
**Dithorba1:** {pause 16}Yes, my lord. As you bade,
my squadron will range ahead
and harry the enemy’s flanks.{wait_press}
**Myos:** {scroll_all}
Then away with you!
‖

Heh heh heh. Bring Grannvale
the heads of those traitors,
and we shall be richly paid!{wait_press}

## Tofa

#### `KabeiriCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Kabeiri
{font_0}Ready at last.
Take Sailane, as planned.
‖

Show these traitorous curs
the terror of our wind mages!
{wait_press}

#### `RaiseBridge`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right DialogueMyos
{font_0}What—the traitors of Sailane
are marching on Tofa?
You there—raise the bridge!‖

Without this key,
none may cross the river.
I can almost see their faces!{wait_press}

#### `LowerBridge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Dew
{font_0}What, this little lock?
One, two, three… {play_sfx2b $E0}{pause 30}{play_song $0A}{pause 90}There!
{play_song $14}{wait_press}

#### `TofaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, the town elder
is asking to see you.\
**Sigurd:** {pause 16}{font_0}Is he? I wished to speak
with him myself. Show him in.
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianOldMan
{font_0}Sir Sigurd, we thank you
from our hearts for ridding us
of Duke Myos.‖

All the townsfolk are rejoicing.\
**Sigurd:** {pause 16}{font_0}What? Why?
I thought you would hate me
as an invader.{wait_press}
**CivilianOldMan:** {scroll_all}
{font_0}Duke Myos was no true lord—
only a tyrant.‖

We of Silesse, down to the
last soul, hold Lady Rahna
dear to our hearts.\
**Sigurd:** {pause 16}{font_0}I see… Then, elder,
I leave this town in your
keeping.‖‖

Word will come from Lady Rahna
in time, no doubt.‖

Until then, guard this town
yourselves.‖

**CivilianOldMan:** {font_0}Understood…
‖

Sir Sigurd, Lady Rahna is
the treasure of peace-loving
Silesse. Pray protect her.\
**Sigurd:** {pause 16}{font_0}You have my word.
With all my strength, I swear
to guard Queen Rahna!{wait_press}

## Zaxon and the Silesse Front

### The Zaxon Plan

#### `DecairAndrePreparing`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Pamela1
**Decair:** {font_0}What? Myos of Tofa has
finally moved his troops?‖

Heh heh heh.
Now this grows interesting.
Would you not say so, Pamela?\
**Pamela1:** {pause 16}Yes, my lord. Though Lord
Sigurd’s band are fugitives,
they are no foe to slight.‖‖

Still, if Duke Myos draws
them off, taking Silesse
should prove easy enough.‖

**Decair:** Indeed. I have a secret pact
with Grannvale already.‖

Lord Andre’s reinforcements
should arrive before long.‖

Heh heh heh. Pamela,
the day I sit on Silesse’s
throne is not far off.\
**Pamela1:** {pause 16}As you say, my lord.
{wait_press}

#### `AndreSpawn`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left DialogueDecair
@right Andre
**Decair:** {font_0}Ah, Lord Andre!
You have come at last.‖

Magnificent…
Worthy indeed of Yngvi’s
famous Bow Knights!\
**Andre:** {pause 16}Heh heh. My father is dead,
and my sister has thrown in
with traitors.‖‖

Now I am head of House Yngvi,
and lead the Bow Knights
myself.‖

With my Beigeritter here,
Pegasus Knights are nothing
to fear. Stand back and watch!{wait_press}

#### `PamelaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Pamela1
**Decair:** {font_0}So Tofa has fallen. Heh.
My idiot brother never knew
he was only my pawn. How sad.‖

Pamela, our chance is come.
Lead your Pegasus Knights
out at once!‖

Take Silesse Castle before
Sigurd can ride to its aid!\
**Pamela1:** {pause 16}Yes, my lord. Leave it to me!
{wait_press}

### Talk Manya-Pamela

#### `ManyaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Manya1
@right Rahna
**Manya1:** {font_0}Lady Rahna, Pamela’s squadron
has ridden out from Zaxon
and makes for this castle!\
**Rahna:** {pause 16}What?! Is that true?
…So Duke Decair shows his
true colors at last.{wait_press}
**Manya1:** {scroll_all}
Fear not. My riders will hold
Pamela at bay.\
**Rahna:** {pause 16}Manya, will you be all right?
I hear Pamela is a terrible
knight to face.{wait_press}
**Manya1:** {scroll_all}
True, she is no foe to slight.‖

But I too am one of
Silesse’s Four Pegasus Knights.
I will fight without shame.\
**Rahna:** {pause 16}Forgive me, Manya.
Knowing how you feel,
still I…{wait_press}
**Manya1:** {scroll_all}
This is the only life I know.
Lady Rahna, pray think nothing
of it.‖

Now, I ride.
Squadron—with me! Charge!
{wait_press}

#### `ManyaPamelaCloseByTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Manya1
@right Pamela1
**Manya1:** {font_0}Pamela, it has been long.
We trained side by side.‖

I never thought we would
meet as foes.\
**Pamela1:** {pause 16}Manya… Still swearing fealty
to a doomed queen?
What a fool.‖‖

Once you fall, it is I
who lead Silesse’s Four.
Hold no grudge.‖

**Manya1:** The fool is you, Pamela.
Yet if this be fate,
so be it.‖

Come—let us fight without
shame, as knights of Silesse!\
**Pamela1:** {pause 16}Heh. Soft as ever.
{wait_press}

### Death Manya

#### `ManyaDeathAndreResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Andre
@right Pamela1
**Andre:** {font_0}Heh. Silesse’s winged knights
were scarce worth the trouble.‖

Come—let us take Silesse
while we are at it.‖

Pamela, cross the mountains
and take Tofa Castle at once!\
**Pamela1:** {pause 16}Understood.
{wait_press}

#### `ManyaDeathRahnaResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Rahna
{font_0}What—Manya fell in battle?!
Oh, no…
Manya, I’m sorry… forgive me…{wait_press}

#### `ManyaDeathLewynResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Lewyn
{font_0}What—Manya is dead?!
…Th-that can’t be!{wait_press}

#### `ManyaDeathErinysResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Erinys
{font_0}What? Sister…
No, it can’t be true!‖

That she could fall in battle…
How could such a thing…
{wait_press}

### Andre Leaves

#### `AndreLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Andre
{font_0}Silesse has fallen?
Then our work here is done.
Back to Grannvale!{wait_press}

### Donovan and Lamia

#### `DonovanSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}What—Sailane’s army’s
marching on this castle?!
Damn those rebel curs!‖

Don’t just stand there, you lot!
Hold the castle!
Keep them well back!{wait_press}

#### `ZaxonSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right PortraitDialogueDonovan
**Decair:** {font_0}Heh heh heh.
Silesse Castle is mine at last.‖

Send wind mages south of the
Silesse River to hold the line.‖

And Donovan—lead your axemen
and occupy the city.‖

But do not kill Queen Rahna.
That woman is a priceless
hostage.\
**Donovan:** {pause 16}Aye, leave it to me.
{wait_press}

#### `ZaxonSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Rahna
@right CivilianYoungWoman
**Rahna:** {font_0}H-hurry! You must flee!\
**CivilianYoungWoman:** {pause 16}But Lady Rahna…
{wait_press}
**Rahna:** {scroll_all}
Never mind me! Go, quickly!\
@swap right CivilianYoungMan
Everyone! Do as Lady Rahna
says! Run for your lives!{wait_press}

#### `ZaxonSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}What—Silesse’s townsfolk
have all fled?!‖

Damn their impudence!
Go on, slaughter the lot!‖

Let not one escape!
‖

@left Rahna
Stop, I beg you!
They are only simple folk.‖

Do what you will with me,
only spare their lives!\
**Donovan:** {pause 16}Not a chance.
I’ll teach you what comes
of crossing Lord Decair!{wait_press}
**Rahna:** {scroll_all}
Oh…
{wait_press}

#### `ZaxonSpawn4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Lamia
**Decair:** {font_0}Heh heh heh.
Donovan does his work well.\
**Lamia:** {pause 16}What a pack of villains.
Watching your lot work
turns my stomach.{wait_press}
**Decair:** {scroll_all}
And what of you, cutting down
anyone for coin?
A band of cutthroats!‖

“Lamia of Hell” fits you well.\
**Lamia:** {pause 16}Heh heh. Why, thank you.
Now then—what’s this job?
{wait_press}
**Decair:** {scroll_all}
Guard this castle for now.
Sigurd’s force may soon
march against us.\
**Lamia:** {pause 16}What, is that all?
Well, that’s dull enough.
‖‖

All right, girls—this job’s
just mopping up stragglers.
Camp round the castle till then!{wait_press}

### Decair's Reaction and the Charges

#### `DecairResponsePamelaDeadLamiaDead`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialogueDecair
{font_0}What?! Silesse retaken
by those traitors of Sailane?!‖

Donovan—what in blazes
has he been doing?!
{wait_press}

#### `DecairResponsePamelaAliveLamiaAlive`
<!-- box: DIALOGUE (232px, 3 rows) -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaAliveLamiaDead`
<!-- box: DIALOGUE (232px, 3 rows) -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_PamelaChargeOrder}

#### `DecairResponsePamelaDeadLamiaAlive`
<!-- box: DIALOGUE (232px, 3 rows) -->

{set_text dialogueChapter04DecairResponsePamelaDeadLamiaDead}{scroll}

{set_text dialogueChapter04Piece_LamiaChargeOrder}

#### `Piece_LamiaChargeOrder`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Curse it—there is no choice.
Order Lamia to sally forth!
Keep them far from my castle!{wait_press}

#### `Piece_PamelaChargeOrder`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Send word to Pamela’s squad:
pursue Sigurd’s host at once!
This is all-out war now!{wait_press}

#### `LamiaCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Lamia
{font_0}Look at Decair panic.
Come on, girls!
Just the thing to warm us up.{wait_press}

## Silesse Castle

### Seize Silesse: If Decair Lives

#### `SilesseSeizedDecairAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}Lady Rahna, you are safe!
Forgive me—our relief came
all too late.\
**Rahna:** {pause 16}No, Lord Sigurd.
I am glad you came at all.
‖‖

It was only my own frailty
that sent so many to their
deaths. I cannot bear it…‖

Above all, Manya…‖

**Sigurd:** Lady Rahna, do not despair.
I will avenge Lady Manya
myself.‖

Duke Decair’s crimes are
past all pardon.‖

Pray grant me leave to march
on Zaxon.\
**Rahna:** {pause 16}Duke Decair has done such
cruelty to innocent folk.
He is no more than a murderer.‖‖

It is only right he face
his punishment.‖

**Sigurd:** Understood.
I ride to take Zaxon at once.
Pray wait in peace.\
**Rahna:** {pause 16}And you, Lord Sigurd—
do not push yourself too hard.‖

When Zaxon falls,
let us meet again.{wait_press}

### Seize Silesse: If Decair Is Dead

#### `SilesseSeizedDecairDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}Lady Rahna, you are safe!
Forgive me—our relief came
all too late.\
**Rahna:** {pause 16}No, Lord Sigurd.
I am glad you came at all.
‖‖

It was only my own frailty
that sent so many to their
deaths. I cannot bear it…‖

Above all, Manya…‖

**Sigurd:** Lady Rahna, do not despair.
I have already avenged
Lady Manya.‖

Forgive me only for marching
without your leave.\
**Rahna:** {pause 16}Think nothing of it.
I cannot thank you enough,
Lord Sigurd.‖‖

I will come to Zaxon Castle
myself before long.
Let us meet again then.{wait_press}

## Zaxon Taken: the Ending

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Lady Rahna
is here.‖

@swap left Rahna
That was fierce fighting,
Lord Sigurd. Are you unharmed?\
**Sigurd:** {pause 16}Yes, somehow we came
through safe.
{wait_press}
**Rahna:** {scroll_all}
Lord Sigurd, if it may be,
would you remain here
and hold Zaxon Castle?‖

Duke Lombard of Grannvale
has marched with a great host
and seized Rubeck, to the east.‖

The folk of Silesse fear
this means war with Grannvale.\
**Sigurd:** {pause 16}Lady Rahna, Lombard’s host
marched here to hunt us down.
‖‖

Silesse has shown me nothing
but kindness. I will not drag
your people into the fire.‖

I mean to ride out at once
and settle this with Lombard.‖

**Rahna:** That is sheer recklessness!
You cannot hope to win.\
**Sigurd:** {pause 16}If we do not go to them,
they will only come to us.
Lady Rahna, there is no time.{wait_press}
**Rahna:** {scroll_all}
I see… How sad a thing…\
**Sigurd:** {pause 16}Lady Rahna, this past year,
you have been like a mother
to me—days of true peace.‖‖

I lost my own mother young,
and grew up knowing nothing
of a mother’s love,‖

but here in Silesse,
for the first time,
I felt that warmth.‖

Lady Rahna, keep well.
I pray with all my heart
that we may meet again.‖

**Rahna:** And I as well, Lord Sigurd.
Keep safe, and do not push
yourself too hard.‖

With all my heart I pray
that you will find
Lady Deirdre once more.{wait_press}

## Talks

### Talk Sigurd-Claude

#### `SigurdClaudeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Claude
**Sigurd:** {font_0}Father Claude, forgive me.
I have dragged you
into this as well.\
**Claude:** {pause 16}{font_0}No, it is I who am sorry
that I could do no more.
‖‖

I meant to return to Grannvale
and lay the truth before
His Majesty,‖

but Reptor and his lot
struck first. Now I too
am branded a traitor.‖

**Sigurd:** {font_0}I can bear Reptor’s ways
no longer.‖

I mean to march on Grannvale,
by force if need be,
and clear my name.\
**Claude:** {pause 16}{font_0}No, war brings only ruin.
It is the helpless common folk
who suffer. Endure, Sir Sigurd.{wait_press}
**Sigurd:** {scroll_all}
{font_0}But, Father Claude—!\
**Claude:** {pause 16}{font_0}I know how you feel,
yet the door of fate
has already swung wide.‖‖

It lies beyond our power
to turn back now.
{wait_press}

### Talk Tailtiu-Azel

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Tailtiu
@right Azel
**Tailtiu:** {font_0}Azel, wait up!\
**Azel:** {pause 16}{font_0}Tailtiu? What is it?
{wait_press}
**Tailtiu:** {scroll_all}
There’s something I want
to ask you.\
**Azel:** {pause 16}{font_0}Huh? Ask me?
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}Yeah, why not? We’ve known
each other since we were kids,
‖

and there’s nobody else
I can talk to like this.\
**Azel:** {pause 16}{font_0}You sound pretty serious.
Sure, if I can help—
tell me what’s wrong.{wait_press}
**Tailtiu:** {scroll_all}
{font_0}Well…
‖

I tagged along with Father
Claude without thinking, and
now I wonder if I was right…\
**Azel:** {pause 16}{font_0}Why would you think that?
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}Because everyone is so
careful around me.
‖

Nobody ever mentions Father
when I’m around…\
**Azel:** {pause 16}{font_0}I see… That must be lonely.
Still, everyone here likes you,
you know.‖‖

They’re only worried about
how to act around you,
that’s all.‖

You’ll get used to it soon
enough. You’ll be fine.‖

**Tailtiu:** {font_0}Yeah… I suppose so.
Thanks, Azel.
I feel better already.\
**Azel:** {pause 16}{font_0}Ha ha. You’re always best
when you’re cheerful.‖‖

Whenever you feel lonely,
I’ll keep you company.
Anytime—don’t hold back.‖

**Tailtiu:** {font_0}Okay… thanks!
{wait_press}

### Talk Edain-Jamke; Edain-Midir; Edain-Azel: Edain and the Brave Bow

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Jamke
**Edain:** {font_0}Jamke, please use this bow.\
**Jamke:** {pause 16}This is the Brave Bow.
Is it all right for me to
take it?{wait_press}
**Edain:** {scroll_all}
I want you to have it.
‖

Silesse’s Pegasus Knights are
fierce foes, but this bow will
keep you safe.\
**Jamke:** {pause 16}Thank you, Edain.
I’ll think of this bow as you,
and guard it well.‖

When the fighting’s over,
we’ll have time together.{wait_press}
**Edain:** {scroll_all}
Jamke…
I am praying for your safety.
{wait_press}

#### `EdainMidirTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Midir
**Edain:** {font_0}Midir, take this bow with you.\
**Midir:** {pause 16}This is the Brave Bow!
May I truly take it?
{wait_press}
**Edain:** {scroll_all}
Yes, I bought it for you.
Silesse’s Pegasus Knights are
fierce foes,‖

and this bow will surely keep
you safe.\
**Midir:** {pause 16}Lady Edain, I still feel
as though I am dreaming.‖‖

I dreamed of this for so long.‖

**Edain:** I dreamed the same dream.
In truth, I was lonely—
waiting for you so long…‖

Midir, come back safe,
and call me simply Edain.
I will be praying for you.{wait_press}

#### `EdainAzelTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Azel
**Edain:** {font_0}Be careful out there, Azel.\
**Azel:** {pause 16}{font_0}You too, Edain.
{wait_press}
**Edain:** {scroll_all}
{font_0}Still, it feels strange…
I never imagined the two of
us would end up like this.\
**Azel:** {pause 16}{font_0}Because I’m younger than you?
{wait_press}
**Edain:** {scroll_all}
{font_0}No, not that…\
**Azel:** {pause 16}{font_0}I can scarcely believe it
myself.‖‖

That you’d become my wife…
It feels like a dream.‖

**Edain:** {font_0}Why? Do you think we make
an odd pair?\
**Azel:** {pause 16}{font_0}Only because you always shone
too bright for me…‖‖

The first time I saw you,
I was just a boy, but my heart
pounded so it wouldn’t stop.‖

From that day on,
I thought of no one else…‖

**Edain:** {font_0}Oh, Azel…\
**Azel:** {pause 16}{font_0}Now I’m blushing…
Oh, here—take this.‖‖

It’s called the Rescue staff.
They say it can call someone
far away back to your side.‖

I’m sure you can use it.‖

**Edain:** {font_0}Azel, I am truly happy.
You are gentler than anyone—
you are my treasure…{wait_press}

### Talk Silvia-Claude

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Silvia
@right Claude
**Silvia:** {font_0}Hello, Father!\
**Claude:** {pause 16}Oh—and who might you be?
{wait_press}
**Silvia:** {scroll_all}
{font_0}I’m Silvia!\
**Claude:** {pause 16}{font_0}Miss Silvia?
Whatever happened to you?
Were you set upon by bandits?{wait_press}
**Silvia:** {scroll_all}
{font_0}Huh? Why?\
**Claude:** {pause 16}{font_0}Well, it is awkward to say,
but you are dressed only in
your smallclothes…{wait_press}
**Silvia:** {scroll_all}
{font_0}What, Father—have you never
seen a dancer before?‖

This is my costume!
Just like your priest’s robes.\
**Claude:** {pause 16}{font_0}Ah, I see…
But are you not cold?
{wait_press}
**Silvia:** {scroll_all}
{font_0}Not at all! I’m warm as fire—
my heart’s ablaze!\
**Claude:** {pause 16}Do you love dancing so much?
{wait_press}
**Silvia:** {scroll_all}
{font_0}Yes! I love to dance!\
**Claude:** {pause 16}{play_sfx2b $E2}{font_0}I see… And your parents?
{wait_press}{play_song $5B}
**Silvia:** {scroll_all}
{font_0}I’m an orphan. My master took
me in as a child and trained
me to dance.‖

But he was a cruel brute—
took a whip to me at every
little thing.‖

I couldn’t bear it any longer,
so I ran away a year ago.\
**Claude:** {pause 16}{font_0}I see… How cruel a tale.‖‖

Had my sister lived,
she would be about your age.
I cannot hear it unmoved.‖

**Silvia:** You had a sister, Father?\
**Claude:** {pause 16}{font_0}Yes. She was stolen away
while still a babe.‖‖

I have searched for her ever
since, yet have found no trace
of her to this day…‖

**Silvia:** {font_0}Hmm… A priest’s sister must
be a real lady—graceful and
fair, nothing like me…\
**Claude:** {pause 16}{font_0}No, you are fair indeed.
And you have grace as well.
That much I know.{wait_press}
**Silvia:** {scroll_all}
{font_0}Wait… really, Father?\
**Claude:** {pause 16}Yes. I would not lie to you.
{wait_press}
**Silvia:** {scroll_all}
{font_0}I’m so glad… Nobody’s ever
said that to me before.
It feels strange…‖

Wait—now I’m crying.
What’s gotten into me…?
{wait_press}

### Talk Lewyn-Sigurd; Erinys-Lewyn; Erinys-Silvia

#### `LewynSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lewyn
@right Sigurd
**Lewyn:** {font_0}Sigurd, I’ve been a burden.\
**Sigurd:** {pause 16}{font_0}Lewyn…
Forgive me for Manya.‖‖

I never dreamed Yngvi’s
Bow Knights would come.‖

**Lewyn:** {font_0}No, the fault is mine…
I was far too naive.‖

I should have stayed to help
Mother and guard the realm,
instead of running away.‖

Manya died in my stead…\
**Sigurd:** {pause 16}{font_0}Do not blame yourself so.
If Manya’s death is not
to be in vain,‖

cherish Lady Rahna.{wait_press}
**Lewyn:** {scroll_all}
{font_0}Yeah, I know that much.\
**Sigurd:** {pause 16}{font_0}Good. Oh, and Lewyn—
‖‖

you have been to see
Lady Rahna, have you not?
Do not forget. It matters.{wait_press}

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Erinys
@right Lewyn
**Erinys:** {font_0}Lord Lewyn…\
**Lewyn:** {pause 16}{font_0}…Erinys.
I’m sorry. Forgive me…
{wait_press}
**Erinys:** {scroll_all}
{font_0}Lord Lewyn, you loved
my sister…\
**Lewyn:** {pause 16}{font_0}…Yeah.
{wait_press}
**Erinys:** {scroll_all}
{font_0}I knew it… I’m sorry.
I never knew…\
**Lewyn:** {pause 16}{font_0}Erinys, no—it isn’t that.
When I was young, I admired
Manya, it’s true.‖‖

But not now. Now it’s you.‖

**Erinys:** {font_0}Wh-what?!\
**Lewyn:** {pause 16}{font_0}I love you, Erinys…
{wait_press}

#### `ErinysSilviaAdjacent`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Silvia
@right Erinys
**Silvia:** {font_0}Hey, Erinys—tell me,
do you love Lewyn?\
**Erinys:** {pause 16}{font_0}Wh-what?! I… that’s…
Prince Lewyn means a great
deal to Silesse, that’s all…{wait_press}
**Silvia:** {scroll_all}
{font_0}Oh, really? So you won’t mind
if Lewyn’s mine, then?\
**Erinys:** {pause 16}{font_0}N-no, I don’t mind…
{wait_press}
**Silvia:** {scroll_all}
{font_0}Really?
You’re not just saying that?\
**Erinys:** {pause 16}{font_0}I’m not just saying it!
Why would I be?{wait_press}
**Silvia:** {scroll_all}
{font_0}No reason. If you say so,
then Lewyn’s all mine!\
**Erinys:** {pause 16}{font_0}Wait—whoever becomes queen
of Silesse needs the grace
of Lady Rahna…{wait_press}
**Silvia:** {scroll_all}
{font_0}What, I’m not good enough?!
How rude!\
**Erinys:** {pause 16}{font_0}N-no, I didn’t—
{wait_press}
**Silvia:** {scroll_all}
{font_0}Hmph, fine!
I won’t lose to you!{pause 32}{scroll}

{close_box}{unload_portrait}
**Erinys:** {font_0}…{wait_press}

## Events

### Lewyn Visits Silesse

#### `LewynSilesseVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lewyn
@right Rahna
**Lewyn:** Mother, are you unharmed?
When I heard Silesse fell,
I was worried sick.\
**Rahna:** {pause 16}Lewyn, I am glad you came.
It seems you have grown into
a man who keeps his word.‖‖

Perhaps we have Lord Sigurd
to thank for that.‖

**Lewyn:** Come on, Mother.
You talk as if I were still
a child.‖

Sigurd and I are hardly
far apart in years.\
**Rahna:** {pause 16}Between you and Lord Sigurd
lies all the distance
from boy to man.‖‖

Grow into a man as fine
as he, and ease my heart—
now that Manya is gone…‖

**Lewyn:** …Manya died in my stead.
Even I am shaken this time.‖

Mother, from this day on,
I will guard you
in Manya’s place.‖

I will never leave
your side again.\
**Rahna:** {pause 16}Lewyn… To hear you speak
so gently…‖‖

Yet your words alone
are enough for me.
You must still aid Lord Sigurd.‖

He needs your strength.‖

**Lewyn:** But what of you, Mother…?\
**Rahna:** {pause 16}It is all right, Lewyn.
‖‖

As heir of the Wind Crusader,
you must look upon this world
and guide it on its true path.‖

The hour has come
to entrust you with Forseti,
the sacred tome of wind.‖

Come, Lewyn—take it.‖

**Lewyn:** So this is our house’s
heirloom… Forseti…
Ah—this power… this warmth…\
**Rahna:** {pause 16}Lewyn, never forget.
The Wind Crusader flows
gentle as the wind itself,‖‖

guiding the world
toward warm light.
Battle is never his calling.‖

**Lewyn:** Yes, I understand.
That is the very life
I wish to live.\
**Rahna:** {pause 16}Indeed. Truly, you may be
the wind’s own child.
‖‖

Lewyn… go now.
Keep well—and don’t be
reckless…‖

**Lewyn:** Mother…\
**Rahna:** {pause 16}Hurry, go!
…Please…
{wait_press}
**Lewyn:** {scroll_all}
Yes… Keep well too, Mother.
{pause 32}{scroll}

{close_box}{unload_portrait}
**Rahna:** {pause 64}Ah… Lewyn…{wait_press}

## Villages and Civilians

### Rescue A and B: Rescued Civilians

#### `CivilianRescuedA`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Oh, am I saved?
Thank you!{wait_press}

#### `CivilianRescuedB`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Oh, you’ve come to save us!
Thank you so much!{wait_press}

### Village (Wallblade): Silvia's Dance

#### `VillageWallbladeSilvia1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Civilian2
@right Silvia
**Civilian2:** {font_0}Oh! Lord Sigurd’s army’s
come to save us!
Hm? Are you a dancer, miss?‖

Say, wouldn’t you dance
a little for us?‖

In times like these, we don’t
get much to cheer about.\
**Silvia:** {pause 16}{font_0}Sure, I’d love to!
If my dancing’ll lift your
spirits, I’ll dance all day!‖‖

…All right, here I go!{wait_press}

#### `VillageWallbladeSilvia2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}Hup!
{pause 100}\

#### `VillageWallbladeSilvia3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}There!
{pause 100}\

#### `VillageWallbladeSilvia4`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}Ha!
{pause 100}\

#### `VillageWallbladeSilvia5`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Civilian2
@right Silvia
**Silvia:** {font_0}Whew… How was that?
Enjoy the show?
‖

**Civilian2:** {font_0}Oh, what a marvelous dance!
Makes a man feel like giving
life another go!‖

Here—for my thanks, take
this magic sword.
It’ll keep you safe, I’m sure.{wait_press}

### The Elders of the Villages

#### `Village7`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
Among spells, as among arms,
one kind beats another.‖

Fire beats wind,
wind beats thunder,
and thunder beats fire.‖

But light and dark
are strong against them all.
Think well before you strike.{wait_press}

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
Only a direct heir inherits
a god’s power in full.‖

Thus only direct descendants
may wield the sacred relics
called holy weapons.‖

Yet if kin of one blood wed,
their child’s blood grows richer
and may gain the gods’ power.‖

Still, such unions are held
abominable, and forbidden…{wait_press}

#### `Village5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
Holy blood brings many gifts.‖

It lets a warrior wield
mightier arms, and grow
in prowess far more swiftly.‖

Needless to say, few indeed
are born with such blood
in their veins.{wait_press}

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Silesse’s royal house holds
the power of wind, gift of
Forseti, god of the wind.‖

House Velthomer holds fire,
gift of Vala, god of flame.‖

And House Frisia holds
thunder, gift of Thord,
god of thunder.{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
The dark god Loptous wields
the power of darkness.‖

Only the holy power
of the god Naga
can stand against it.‖

And only Grannvale’s
royal House of Heim
bears Naga’s power.{wait_press}

#### `VillageWallbladeAnyone`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
They say each direct heir
of the Twelve Crusaders
bears a holy brand,‖

which shows itself somewhere
upon the body in childhood.‖

Prince Kurth’s daughter too
bore one upon her brow,‖

and by it was known
as Saint Heim’s direct heir.{wait_press}

#### `Village6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Should Prince Kurth’s daughter
bear a child, that child will
be heir to Grannvale’s throne.‖

Lord Arvis, her husband-to-be,
will only grow in power now,
I warrant.{wait_press}

#### `Village1Default`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}The bridge over the Tofa
is a drawbridge, kept
by our lord, Duke Myos.‖

Once it’s raised, nobody gets
across without the key.‖

But a thief, or someone
as nimble, might just
manage to pick the lock…{wait_press}

#### `Village1BridgeLowered`
<!-- box: macroMapDialogue (232px, 3 rows) -->

{set_text dialogueChapter04Village1Default}{scroll}

{font_0}…Wait, the bridge is down
already! How’d you manage
that?{wait_press}

## Battle Quotes

### Battle Lewyn: Against His Uncles

#### `LewynMyosBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Myos
@right Lewyn
**Myos:** {font_0}Pah! Rahna’s fool of
a son? So you came
crawling back!\
**Lewyn:** {pause 16}{font_0}Sorry, Uncle,
but you have to die—
for Silesse’s sake.{wait_press}

#### `LewynDecairBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Decair
@right Lewyn
**Decair:** {font_0}Ngh… Lewyn…
You cur…!\
**Lewyn:** {pause 16}{font_0}Decair! How dare
you kill Manya!
You’ll not die easy!{wait_press}
**Decair:** {scroll_all}
Insolent whelp!
Die, Lewyn!
{wait_press}

### Battle Erinys: The Pegasus Knights

#### `ErinysDithorbaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Dithorba
@right Erinys
**Dithorba:** {font_0}Heh heh. Erinys?
Well met indeed.‖

I’ll take your head
as a fine gift for
Duke Myos!\
**Erinys:** {pause 16}{font_0}I won’t let you!
I’m not the Erinys
I used to be!{wait_press}
**Dithorba:** {scroll_all}
{font_0}Heh. Big words from
Crybaby Erinys!
Don’t make me laugh!{wait_press}

#### `ErinysPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Erinys
**Pamela:** {font_0}Well, Erinys.
Back at last, are we?\
**Erinys:** {pause 16}{font_0}Pamela! How dare
you—to my sister…
I’ll never forgive you!{wait_press}
**Pamela:** {scroll_all}
{font_0}Hmph. Bold talk
from a fledgling!‖

I’ll send you straight
to join Manya.
Say your prayers!{wait_press}

#### `LewynPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Lewyn
**Pamela:** {font_0}Why, Prince Lewyn!
It has been too long.‖

I took the liberty of
dealing with Manya
for you. Heh heh.\
**Lewyn:** {pause 16}{font_0}Pamela…!
You wretched—!
{wait_press}
**Pamela:** {scroll_all}
{font_0}Heh. But every bit
of this is your fault,
Lord Lewyn…{wait_press}

### Battle Quotes: The Rest

#### `KabeiriBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Kabeiri
{font_0}Urgh… It was not
to end like this…{wait_press}

#### `DithorbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dithorba1
I am Dithorba,
one of Silesse’s Four!‖

Pity, but you die
here!
{wait_press}

#### `MyosBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMyos
Traitorous curs!
Grannvale shall have
your heads!{wait_press}

#### `ZaxonManyaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Manya1
{font_0}Forgive me. I know
you bear no blame,
and yet…{wait_press}

#### `PamelaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pamela1
{font_0}Heh. Die, rabble!
{wait_press}

#### `SilesseAndreBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Andre
{font_0}Gwah ha ha!
Look at them drop!‖

Like swatting
dragonflies!
{wait_press}

#### `DonovanBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}Geh heh heh. Die!
{wait_press}

#### `DecairBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDecair
{font_0}Silesse’s throne is
mine by right!
Out of my way!{wait_press}

#### `LamiaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Lamia
{font_0}Heh heh. What a
pack of fools.
{wait_press}

## Deaths

### Death Manya

#### `DeathQuote/Gen1EnemyNPC/Manya`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Manya1
{font_0}Ah, Erinys…
…Lord Lewyn…
{pause 200}\

### Death Kabeiri

#### `DeathQuote/Gen1EnemyNPC/Kabeiri`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Kabeiri
{font_0}Dithorba…
I leave the rest…
{pause 200}\

### Death Decair

#### `DeathQuote/Gen1EnemyNPC/Decair`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDecair
{font_0}Ugh… Is this the end
of my ambitions…?
{pause 200}\

### Death Dithorba

#### `DeathQuote/Gen1EnemyNPC/Dithorba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dithorba1
{font_0}Ngh… That I should…
{pause 200}\

### Death Donovan

#### `DeathQuote/Gen1EnemyNPC/Donovan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}Gah… Damn, you lot
are too strong…
{pause 200}\

### Death Lamia

#### `DeathQuote/Gen1EnemyNPC/Lamia`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Lamia
{font_0}Im-impossible…
{pause 200}\

### Death Myos

#### `DeathQuote/Gen1EnemyNPC/Myos`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMyos
{font_0}Ngh… How could…
{pause 200}\

### Death Pamela

#### `DeathQuote/Gen1EnemyNPC/Pamela`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pamela1
{font_0}Im-impossible…
{pause 200}\
