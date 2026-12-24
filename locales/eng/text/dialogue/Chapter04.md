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
<!-- lit: Sigurd, who by an event he had never thought of was made to bear the stain on one's name of a traitor from the homeland he loved,
‖ in despair, fled to Silesse, an independent country of the northern edge. -->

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
<!-- lit: The Kingdom of Silesse, founded by the wind holy warrior Ced,
‖ protected by the valiant Air Knight knightly order and wind mages, for the hundred years since its founding,
‖ without being invaded by other countries, had kept complete neutrality. -->

{wm_clear_highlight}{font_0}Yet in the years
{wmm [157, 99], WMM_Slot6, WMM_SilesseCastles}since the last king died,‖

strife within his family has
threatened the peace outside.{clear_wmm WMM_Slot6}‖
<!-- lit: However, when the reigning king died a few years ago, opposition arose within the royalty over the succession,
‖ and signs of turmoil of war suddenly came to be seen even in this country that had been peaceful. -->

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
<!-- lit: The late king had a prince, Lewyn, by Queen Rahna, but
‖ the king's younger brother Duke Decair {-kou}, brimming with ambition, being displeased with Lewyn's right of succession to the throne,
‖ shut himself up in Zaxon Castle, and, as if responding to this,
‖ the youngest brother, Duke Myos, too began to gather troops at the castle of Tofa. -->

{font_0}So Lewyn left his homeland,
for he saw no other way.{wm_fade_out_portrait WM_PortraitSlot1}‖

Still the royal brothers were
insatiable.‖

Now sad Silesse herself
is soon to burn with war,‖

with her fair fields for
tinder.{pause 32}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}‖
<!-- lit: In such circumstances, Prince Lewyn left the country, having no choice, but
‖ the royalty's ambitions did not stop anywhere, and Silesse's beautiful land,
‖ was, precisely now, about to be burned away completely by the flames of war. -->

## The Opening: Sailane

### If Lewyn Is Dead: Rahna Visits Sigurd

#### `OpeningLewynDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Queen Rahna
has come to see you.\
<!-- lit: [POL] Sigurd-sama, Rahna-sama has come [HON]. -->
**Sigurd:** {pause 16}Queen Rahna?
<!-- lit: Rahna-sama? -->
{wait_press}{left}{scroll_all}

@swap left Rahna
Lord Sigurd, how do you find
life at Sailane Castle?
Have you grown used to it?\
<!-- lit: Sigurd-sama, how is life at Sailane Castle? Already, have you grown used to it [HON], I wonder? {feminine} -->
**Sigurd:** {pause 16}Yes, thank you.
I am deeply grateful for
your kindness, Lady Rahna.{wait_press}
<!-- lit: [POL] Yes, thank you. For Rahna-sama's kindness [HON], I am truly grateful [HON]. -->
**Rahna:** {scroll_all}
So small a castle must bring
many discomforts, I know.
Pray bear with it a little longer.‖

I have written letter upon
letter to Belhalla, attesting
to your innocence,‖

but King Azmur has sent
no answer still.\
<!-- lit: [POL] In such a small castle, you must be inconvenienced in various ways, but please bear it a little longer.
‖ That you {neutral} are innocent, I have written in letters and have been sending many times, but
‖ from King Azmur, still, there is no reply. -->
**Sigurd:** {pause 16}No doubt Chancellor Reptor
has suppressed them.
Just as he betrayed my father…{wait_press}
<!-- lit: [POL] That… probably Chancellor Reptor is crushing them in his fist {idiom: suppressing}, I suppose. That he brought down my [ARC] father too, probably… -->
**Rahna:** {scroll_all}
Lord Sigurd, I know how you
must feel, yet you must not
be hasty.‖

Nor must you harbor malice.
Nothing is born of hatred.
I will find a way, I promise.‖

Only wait a little longer.\
<!-- lit: [POL] Sigurd-sama… I understand how you feel [HON], but you must not be hasty.
‖ And besides, it is no good to resent people. [PLN] From hatred nothing at all is born. {feminine} [POL] I will surely do something.
‖ Please wait [HON] a little longer. -->
**Sigurd:** {pause 16}Thank you, Lady Rahna.
I scarce know how to thank
you as you deserve…{wait_press}
<!-- lit: [POL] Thank you. Truly, to Rahna-sama, what thanks ought I to offer [HON]… -->
**Rahna:** {scroll_all}
Think nothing of it.
Oh, and Lord Sigurd—
‖

they say there has been
happy news in Grannvale.\
<!-- lit: Please do not mind [HON] such a thing. Ah, and, you know, Sigurd-sama.
‖ [POL] In Grannvale, there was a happy matter, I hear [SAY]. -->
**Sigurd:** {pause 16}Happy news?
<!-- lit: A happy matter? -->
{wait_press}
**Rahna:** {scroll_all}
Yes. It seems the late Prince
Kurth had a daughter.
Now she has been found,‖

and the whole realm is
in an uproar.\
<!-- lit: Yes, to the late [HON] Prince Kurth, it seems there was a princess {hime-sama} [HON], I hear [SAY]. {feminine} [POL] That person [HON] {=Deirdre} having been found, the whole country is in a great uproar. -->
**Sigurd:** {pause 16}What?! Can that be true?
<!-- lit: [POL] Eh?! … Is that true?! -->
{wait_press}
**Rahna:** {scroll_all}
King Azmur met her himself
and knew her at a glance,
so they say.‖

She bears the brand of Naga,
so there is no doubt she is of
Belhalla’s direct line.\
<!-- lit: King Azmur, having met her [HON], upon one look, it is said [SAY], he knew.
‖ [POL] Naturally, there is also Naga's holy mark, and that she is a direct descendant of the royal house of Belhalla, there is no mistake, I hear [SAY]. -->
**Sigurd:** {pause 16}I see… That is good.
Then the royal blood will not
die out.{wait_press}
<!-- lit: I see… That's good. [POL] With this, the royal house's blood will not die out, will it? -->
**Rahna:** {scroll_all}
And more: they say the
princess and Lord Arvis
are in love.‖

The king has given his blessing,
and a grand wedding is soon
to be held.\
<!-- lit: And besides, you know, that princess {hime-sama} is in a love relationship with Lord Arvis, they say [SAY].
‖ The reigning king too approved [HON], and a grand wedding ceremony will be held [HON] soon, I hear [SAY]. -->
**Sigurd:** {pause 16}With Lord Arvis?
<!-- lit: With Lord Arvis? -->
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
<!-- lit: [POL] According to the account of one who went and saw, she seems to be a very beautiful princess {hime-sama}, and with Lord Arvis, very well matched, they say [SAY],
‖ the two of them both looked happy, he said [HON].
‖ [amused] The young people are nice, aren't they. Sigurd-sama too… Ah… I'm sorry. … Your {neutral} wife [HON]… -->
**Sigurd:** {pause 16}My wife… Deirdre
is still gone…‖‖

Over a year has passed,
and Seliph has grown so big,
but I still cannot find her.‖
<!-- lit: [POL] My wife… Deirdre has remained vanished…
‖ Since then, already a little over a year, even though Seliph too has grown quite big, I still cannot find her. -->

**Rahna:** Lord Sigurd, do not lose heart.
You will find her, I know it.\
<!-- lit: [POL] Sigurd-sama, do not lose heart, surely she will be found, so… -->
**Sigurd:** {pause 16}Yes. I believe it too.
I cannot help feeling
we shall meet again.‖‖
<!-- lit: [POL] Yes, I too believe it. With Deirdre, surely I will be able to meet again; such a feeling, I cannot help having. -->

@swap right Manya1
Lady Rahna, night will soon
fall. We ought to be setting
out for home.‖
<!-- lit: [POL] Rahna-sama, it will be night soon. About now, if you do not return [HON]… -->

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
<!-- lit: {to Manya; feminine} Oh, that's right, it's already this late. [POL] {back to Sigurd} Sigurd-sama, just one last word.
‖ Please be careful of Duke Myos of Tofa Castle. He has wanted this castle since before.
‖ So, there is no knowing when he may come to attack. If it comes to a fight, we ought to support you too, but… -->
**Sigurd:** {pause 16}Duke Decair of Zaxon
has his eyes on Silesse.
You must not lower your guard.‖‖

Sending troops for our sake
would play straight into
Duke Decair’s hands.‖

Have no fear for us.
My own company alone will
scatter Tofa’s host.‖
<!-- lit: [POL] Silesse is being targeted by Duke Decair {-kou} of Zaxon. You must not loosen the defense.
‖ Sending out troops for us, that is precisely Duke Decair {-kou}'s {idiom: just what he wants} trap.
‖ Please do not worry [HON] about us. The Tofa army and the like, with just my own troops at hand, I will scatter and show you. -->

**Rahna:** True enough.
You are seasoned warriors,
after all.‖

Oh, how I have chattered on!
Well then, Lord Sigurd,
keep well.\
<!-- lit: [POL] That's right, isn't it. You {neutral} people were heroes of many battles, weren't you.
‖ Oh, I have quite gotten absorbed in talking. Well then, Sigurd-sama, please be well. -->
**Sigurd:** {pause 16}And you, Lady Rahna.
Pray take care on the road.
<!-- lit: [POL] Rahna-sama herself, please do take care [HON]. -->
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
<!-- lit: [POL] Mother {-ue}! That just isn't a thing {idiom: unfair}, you know.
‖ With Young Lord Sigurd, having talked at length to your heart's content, do you ignore your own son? -->

{left}
My child abandoned me
two years ago and wandered
off to some distant land.‖

I know no such person.\
<!-- lit: [POL] My child, two years ago, abandoned me and went off somewhere far away. I do not know the likes of you {neutral}. -->
**Lewyn:** {pause 16}Ha ha. You’ve got me there.
Are you still angry with me,
Mother?{wait_press}{left}{scroll_all}
<!-- lit: Hahaha, [POL] this has defeated me [HON]. Mother {-ue}, are you still angry [HON]? -->

Of course I am. You have no
notion how I worried,
how lonely I was.‖

Better to believe I had
no such cold-hearted
son at all!\
<!-- lit: [POL] Of course. How worried I was, how lonely a feeling I had, [PLN] you {neutral} do not understand at all. {feminine}
‖ [POL] Such a cold son as that, it would be better to think that there is none! -->
**Lewyn:** {pause 16}Well, I had my reasons,
you know—but let’s leave
that aside.‖‖

Here I am, home safe
and sound. Isn’t it time
you forgave me?‖

I’ll be a dutiful son from
now on. Shall I rub
your shoulders?‖
<!-- lit: [POL] Well, there are various reasons for that, but that's enough, isn't it.
‖ Now, since I have properly come back like this, please forgive me, enough already.
‖ From now on I will do filial piety too. If you like {idiom}, shall I even rub [HON] your shoulders? -->

{left}
Oh! Treating me like
an old woman now!‖

Lewyn, there is much
I must speak with you about.
Come to Silesse soon.‖

Do not forget!\
<!-- lit: Oh my, treating me like an old person! [POL] Lewyn, there are various things I want to tell you {neutral}.
‖ Within a short time, come [HON] to Silesse. You must not forget! -->
**Lewyn:** {pause 16}Ah, well… what can a man do?
<!-- lit: Good grief, I give in… -->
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
<!-- lit: [POL] Lewyn-sama, although Rahna-sama is saying [HON] it like that, truly she is very much rejoicing [HON].
‖ Since the prince returned safely [HON], she has become completely cheerful [HON]… -->
{right}
{pause 16}Thank you, Manya.
I leave Mother in your care.
<!-- lit: [CAS] Manya, I'm grateful to you {familiar}. Please, I ask you to take good care of Mother {-ue}. -->
{wait_press}
**Manya1:** {scroll_all}
Upon my word as captain of
Silesse’s Pegasus Knights,
I shall guard her with my life.‖

You need have no fear,
my prince.\
<!-- lit: [POL] Yes, as the head of the Silesse Air Knight knightly order, even in exchange for this life, I will without fail protect her [HON]. Lewyn-sama, please be reassured [HON]. -->
{right}
{pause 16}Thank you. And what of Erinys?
Are you sure about leaving
her here?{wait_press}
<!-- lit: Thank you. Ah, and also, Erinys remains at this castle as she is, but is that all right? -->
**Manya1:** {scroll_all}
My sister… If it please you,
my prince, keep her by your
side. She is…\
<!-- lit: [POL] My younger sister… so long as it is good with Lewyn-sama, please keep her close to you [HON]. That girl… -->
@swap right Erinys
Sister!
<!-- lit: Elder sister {-sama}! -->
{wait_press}
**Manya1:** {scroll_all}
Oh, Erinys! Were you there?
<!-- lit: Oh, Erinys, were you there? {feminine} -->
**Erinys:** {pause 16}Please do not say such things
to Prince Lewyn.
<!-- lit: Don't say unnecessary things to Lewyn-sama. -->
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
<!-- lit: Ah… sorry. That's right, isn't it, it was an unnecessary thing. {feminine}
‖ Erinys, I, together with Rahna-sama, will go back to Silesse, so
‖ you protect Lewyn-sama properly. Hey, do your best. -->
**Erinys:** {pause 16}Oh, Sister…
<!-- lit: Elder sister {-sama}, honestly… -->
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
<!-- lit: Sigurd, I will return to Leinster for the time being.
‖ Leading Leinster's army, I intend to support you {familiar}. The day we can meet again, I am looking forward to it. -->

@swap left Ethlyn
Brother, I go home with Quan,
but I swear we shall return.
Keep well until then.‖
<!-- lit: [POL] Elder brother {-ue}, I too will go back together with Quan, but I will surely come back [HON]. Until we meet again [HON], please be well [HON]. -->

@swap left Finn
Lord Sigurd, I thank you for
all your kindness. I shall
attend Lord Quan home.‖

The day will surely come
when the stain on your name
is cleared. Keep heart, my lord.\
<!-- lit: [POL] Sigurd-sama, I have been in your care [HON]. I too will accompany Quan-sama [HON].
‖ The day on which Sigurd-sama's stain on one's name is cleared will surely come, I expect. Please, hold your spirit strong [HON]. -->
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->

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
<!-- lit: Sigurd, I will return to Leinster for the time being.
‖ Leading Leinster's army, I intend to support you {familiar}. The day we can meet again, I am looking forward to it. -->

@swap left Ethlyn
Brother, I go home with Quan,
but I swear we shall return.
Keep well until then.\
<!-- lit: [POL] Elder brother {-ue}, I too will go back together with Quan, but I will surely come back [HON]. Until we meet again [HON], please be well [HON]. -->
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->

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
<!-- lit: [POL] Sigurd-sama, I have been in your care [HON].
‖ I will return to my homeland, Leinster, and, together with Quan-sama, organize [HON] reinforcements.
‖ The day on which Sigurd-sama's stain on one's name is cleared will surely come, I expect. Please, hold your spirit strong [HON]. -->
**Sigurd:** {pause 16}Thank you.
It is a long road to Leinster.
‖‖

Little though I can do from
here, I pray for your safe
journey.{wait_press}
<!-- lit: Thank you. The road to Leinster is far.
‖ What I can do is little, but I am praying for the safety of the journey. -->

### Myos and Dithorba

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueMyos
@right Dithorba1
**Myos:** {font_0}Dithorba, is all
in readiness?\
<!-- lit: Dithorba, have the preparations been completed? -->
**Dithorba1:** {pause 16}Yes, my lord. Bishop Kabeiri’s
wind mages wait in the woods
by Sailane for your command.{wait_press}
<!-- lit: [POL] Yes, Priest Kabeiri's wind mages have already lain hidden in the forest near Sailane, and are waiting [HON] for Myos-sama's command [HON]. -->
**Myos:** {scroll_all}
Good. Order Kabeiri to strike
Sailane at once!‖

And Dithorba—your Pegasus
Knights know their part?\
<!-- lit: I see, good, order [ARC] Kabeiri to attack Sailane!
‖ Dithorba, your Pegasus company… you understand, don't you [ARC]. -->
**Dithorba1:** {pause 16}Yes, my lord. As you bade,
my squadron will range ahead
and harry the enemy’s flanks.{wait_press}
<!-- lit: [POL] Yes, sir! As you say [HON], my company, as a raiding army, will throw the enemy into confusion [HON]. -->
**Myos:** {scroll_all}
Then away with you!
‖

Heh heh heh. Bring Grannvale
the heads of those traitors,
and we shall be richly paid!{wait_press}
<!-- lit: Good, then go!
‖ [smug] … The traitors {contempt}' heads, if we hand them over to Grannvale, plenty of reward can be got. -->

## Tofa

#### `KabeiriCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Kabeiri
{font_0}Ready at last.
Take Sailane, as planned.
‖

Show these traitorous curs
the terror of our wind mages!
<!-- lit: Good, the preparations have been made. As planned, capture Sailane by assault [ARC]!
‖ The fearsomeness of us wind mages, show it to the traitors {contempt}! -->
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
<!-- lit: What?! The traitors {contempt} of Sailane have come closing in on this Tofa, you say?! Hey, go raise the drawbridge of the Tofa River and come back.
‖ [smug] Without this key, the bridge cannot be crossed, you see. It is as though I can see their {contempt} astonished faces. -->

#### `LowerBridge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Dew
{font_0}What, this little lock?
One, two, three… {play_sfx2b $E0}{pause 30}{play_song $0A}{pause 90}There!
<!-- lit: [CAS] What's this, a lock like this? I, in a snap {idiom: easily}… See? -->
{play_song $14}{wait_press}

#### `TofaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, the town elder
is asking to see you.\
<!-- lit: [POL] Sigurd-sama, the town elder is saying [HON] he wants to meet you. -->
**Sigurd:** {pause 16}{font_0}Is he? I wished to speak
with him myself. Show him in.
<!-- lit: I see. I too had been thinking I'd like to meet him [HON]. Usher him [HON] here. -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left CivilianOldMan
{font_0}Sir Sigurd, we thank you
from our hearts for ridding us
of Duke Myos.‖

All the townsfolk are rejoicing.\
<!-- lit: [POL] Sigurd-dono, for having destroyed Duke Myos {-kou} [HON], I give thanks.
‖ The people of the town are all rejoicing too [HON]. -->
**Sigurd:** {pause 16}{font_0}What? Why?
I thought you would hate me
as an invader.{wait_press}
<!-- lit: [POL] Eh? Why is that? I had thought I was hated as an invader. -->
**CivilianOldMan:** {scroll_all}
{font_0}Duke Myos was no true lord—
only a tyrant.‖

We of Silesse, down to the
last soul, hold Lady Rahna
dear to our hearts.\
<!-- lit: [POL] Duke Myos {-kou} is not a lord or anything of the sort. He is merely an oppressive ruler.
‖ We people of Silesse, without a single exception, hold Rahna-sama dear [HON]. -->
**Sigurd:** {pause 16}{font_0}I see… Then, elder,
I leave this town in your
keeping.‖‖

Word will come from Lady Rahna
in time, no doubt.‖

Until then, guard this town
yourselves.‖
<!-- lit: [POL] Was that so… Then, town elder, this town I entrust [HON] to you {neutral}.
‖ Eventually, from Rahna-sama instructions [HON] will come, I think, but
‖ until then, please protect this town by yourselves, you {neutral} all. -->

**CivilianOldMan:** {font_0}Understood…
‖

Sir Sigurd, Lady Rahna is
the treasure of peace-loving
Silesse. Pray protect her.\
<!-- lit: [POL] Understood…
‖ Sigurd-dono, Rahna-sama is the treasure of peace-loving Silesse. Please, with your {neutral} strength [HON], protect her [HON]. -->
**Sigurd:** {pause 16}{font_0}You have my word.
With all my strength, I swear
to guard Queen Rahna!{wait_press}
<!-- lit: [POL] Yes, I have it in mind [HON]. To the limit of my strength, I promise to protect Queen Rahna [HON]! -->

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
<!-- lit: What? Myos of Tofa has, at last, moved his troops, you say?!
‖ [smug] … This has started to become interesting. That would be so, would it not, Pamela? [ARC] -->
**Pamela1:** {pause 16}Yes, my lord. Though Lord
Sigurd’s band are fugitives,
they are no foe to slight.‖‖

Still, if Duke Myos draws
them off, taking Silesse
should prove easy enough.‖
<!-- lit: [POL] Yes, sir! Young Lord Sigurd's army, although it is a gathering of deserters, has a strength that is not to be despised [ARC].
‖ If Duke Myos {-kou} would draw them in [HON], our capture by assault of Silesse too will be easy, I think. -->

**Decair:** Indeed. I have a secret pact
with Grannvale already.‖

Lord Andre’s reinforcements
should arrive before long.‖

Heh heh heh. Pamela,
the day I sit on Silesse’s
throne is not far off.\
<!-- lit: [ARC] Mm, with Grannvale too, a secret pact has already been made.
‖ Young Lord Andre's reinforcements too will arrive soon, I imagine.
‖ [smug] … Pamela, the day I become king of Silesse is not so far off, either, I suppose. -->
**Pamela1:** {pause 16}As you say, my lord.
<!-- lit: As you say [HON]… -->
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
<!-- lit: [POL] Oh, this is Lord Andre! At last you have come for me, have you?
‖ Hoh, as expected, magnificent… as one would expect of Yngvi's bow knight legion, indeed. -->
**Andre:** {pause 16}Heh heh. My father is dead,
and my sister has thrown in
with traitors.‖‖

Now I am head of House Yngvi,
and lead the Bow Knights
myself.‖

With my Beigeritter here,
Pegasus Knights are nothing
to fear. Stand back and watch!{wait_press}
<!-- lit: [ARC] [smug] … Our Yngvi house too, Father is dead, my elder sister sided with the arch-traitors.
‖ Now I, as head of Yngvi, am leading the bow knight knightly order.
‖ If only I have this Beigeritter, Air Knights and the like are not to be feared. Well, rest at ease and watch [HON]. -->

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
<!-- lit: So Tofa has fallen, has it… [wry] The foolish younger brother {contempt}, not knowing even that he became my [ARC] discarded piece {idiom: pawn}, a pitiable fellow.
‖ Good, Pamela, now is the chance. Leading the Air Knight knightly order, sortie [ARC]!
‖ Before Sigurd comes rushing as reinforcements, capture Silesse Castle by assault! -->
**Pamela1:** {pause 16}Yes, my lord. Leave it to me!
<!-- lit: [POL] Yes, sir! Leave it [HON] to me! -->
{wait_press}

### Talk Manya-Pamela

#### `ManyaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Manya1
@right Rahna
**Manya1:** {font_0}Lady Rahna, Pamela’s squadron
has ridden out from Zaxon
and makes for this castle!\
<!-- lit: [POL] Rahna-sama, from Zaxon Pamela's company has come out. It is heading [HON] for this castle! -->
**Rahna:** {pause 16}What?! Is that true?
…So Duke Decair shows his
true colors at last.{wait_press}
<!-- lit: [POL] Eh?! Is that true?! … Duke Decair {-kou}, at last, has shown his true nature, has he. -->
**Manya1:** {scroll_all}
Fear not. My riders will hold
Pamela at bay.\
<!-- lit: [POL] Please be reassured [HON]. As for Pamela's company, my [ARC] own company will hold it in check. -->
**Rahna:** {pause 16}Manya, will you be all right?
I hear Pamela is a terrible
knight to face.{wait_press}
<!-- lit: [POL] Manya, are you all right? Pamela, a fearsome Air Knight, I hear, but… -->
**Manya1:** {scroll_all}
True, she is no foe to slight.‖

But I too am one of
Silesse’s Four Pegasus Knights.
I will fight without shame.\
<!-- lit: [POL] Yes, certainly. She has a strength that is not to be despised [ARC].
‖ But even I, one of the Four Air Knights of Silesse, will never fight an unsightly fight. -->
**Rahna:** {pause 16}Forgive me, Manya.
Knowing how you feel,
still I…{wait_press}
<!-- lit: I'm sorry, Manya. Even while knowing your {neutral} feelings… I… -->
**Manya1:** {scroll_all}
This is the only life I know.
Lady Rahna, pray think nothing
of it.‖

Now, I ride.
Squadron—with me! Charge!
<!-- lit: [POL] I can only live in this way. … Rahna-sama, please do not mind [HON].
‖ Well then, I will go and come back [HON]. Manya's company, sortie [ARC]! -->
{wait_press}

#### `ManyaPamelaCloseByTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Manya1
@right Pamela1
**Manya1:** {font_0}Pamela, it has been long.
We trained side by side.‖

I never thought we would
meet as foes.\
<!-- lit: Pamela, it's been a while. {feminine} You {neutral} and I, together as knights, were a pair who went through training, but
‖ that we would end up fighting, I never thought. -->
**Pamela1:** {pause 16}Manya… Still swearing fealty
to a doomed queen?
What a fool.‖‖

Once you fall, it is I
who lead Silesse’s Four.
Hold no grudge.‖
<!-- lit: [RUD] Manya, is it… A fool {contempt} who swears fealty forever to a queen known to perish.
‖ The top of the Four Air Knights of Silesse, having defeated you {contempt}, I will take. Don't think ill of me. -->

**Manya1:** The fool is you, Pamela.
Yet if this be fate,
so be it.‖

Come—let us fight without
shame, as knights of Silesse!\
<!-- lit: The foolish one is you {neutral}. {feminine} [POL] But, if this too is fate, it cannot be helped.
‖ I understand. Together, as knights of Silesse, let us fight a fight we need not be ashamed of. -->
**Pamela1:** {pause 16}Heh. Soft as ever.
<!-- lit: [CAS] [wry] As soft as ever, that fellow… -->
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
<!-- lit: [wry] Silesse's Pegasus company and the like, are nothing at all…
‖ Good, while we are at it, with my [ARC] company I will bring down Silesse.
‖ Pamela, your {direct} company, crossing the mountains, in one go capture Tofa Castle by assault [ARC]. -->
**Pamela1:** {pause 16}Understood.
<!-- lit: Understood [HON]! -->
{wait_press}

#### `ManyaDeathRahnaResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Rahna
{font_0}What—Manya fell in battle?!
Oh, no…
Manya, I’m sorry… forgive me…{wait_press}
<!-- lit: Eh? Manya has died in battle! Ah, what a thing… Manya, I'm sorry, forgive me… -->

#### `ManyaDeathLewynResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Lewyn
{font_0}What—Manya is dead?!
…Th-that can’t be!{wait_press}
<!-- lit: What? Manya has died?! … Th-that's ridiculous!! -->

#### `ManyaDeathErinysResponse`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Erinys
{font_0}What? Sister…
No, it can’t be true!‖

That she could fall in battle…
How could such a thing…
<!-- lit: Eh? Elder sister {-sama}…? No way, such a thing, I can't believe it!
‖ That elder sister {-sama}, dying in battle, no way, such a thing… -->
{wait_press}

### Andre Leaves

#### `AndreLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Andre
{font_0}Silesse has fallen?
Then our work here is done.
Back to Grannvale!{wait_press}
<!-- lit: Silesse has fallen, has it. With this, our role too is finished. We return home to Grannvale! -->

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
<!-- lit: [RUD] What? The Sailane army is heading for this castle, you say? Damn, the traitors {contempt}!!
‖ You {coarse} lot, don't be dawdling, take up the castle's defense. Don't you let them {contempt} get close! -->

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
<!-- lit: [smug] … So Silesse Castle has at last fallen into my [ARC] hand, has it.
‖ Good, to the south of the Silesse River, send wind mages and solidify the defense [ARC].
‖ And, Donovan, you {contempt} lead the axemen and occupy Silesse.
‖ However, don't kill Queen Rahna. That woman is an important hostage, you see. -->
**Donovan:** {pause 16}Aye, leave it to me.
<!-- lit: Yes, sir. Leave it [HON] to me. -->
{wait_press}

#### `ZaxonSpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Rahna
@right CivilianYoungWoman
**Rahna:** {font_0}H-hurry! You must flee!\
<!-- lit: [POL] Q-quickly, you {neutral} all are to flee! -->
**CivilianYoungWoman:** {pause 16}But Lady Rahna…
<!-- lit: But, Rahna-sama… -->
{wait_press}
**Rahna:** {scroll_all}
Never mind me! Go, quickly!\
<!-- lit: As for me, it's fine! {feminine} Now, quickly!! -->
@swap right CivilianYoungMan
Everyone! Do as Lady Rahna
says! Run for your lives!{wait_press}
<!-- lit: Everyone! Let's do just as Rahna-sama says [HON]! Come now, we flee! -->

#### `ZaxonSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}What—Silesse’s townsfolk
have all fled?!‖

Damn their impudence!
Go on, slaughter the lot!‖

Let not one escape!
<!-- lit: [RUD] What? The citizens {contempt} of Silesse have run off, you say?!
‖ Damn, them {contempt}, playing the fool. You {coarse} lot, never mind it, go slaughter them to the last.
‖ Don't you let a single one escape. -->
‖

@left Rahna
Stop, I beg you!
They are only simple folk.‖

Do what you will with me,
only spare their lives!\
<!-- lit: [POL] Please wait! Those people are merely citizens.
‖ As for me, no matter what becomes of me I do not mind, but those people alone, please save. -->
**Donovan:** {pause 16}Not a chance.
I’ll teach you what comes
of crossing Lord Decair!{wait_press}
<!-- lit: [CAS] It can't go that way, you know. What happens if one defies Decair-sama, I will teach you thoroughly. -->
**Rahna:** {scroll_all}
Oh…
<!-- lit: Ah… -->
{wait_press}

#### `ZaxonSpawn4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDecair
@right Lamia
**Decair:** {font_0}Heh heh heh.
Donovan does his work well.\
<!-- lit: [smug] … That Donovan {contempt}, he does quite well [ARC], I'd say. -->
**Lamia:** {pause 16}What a pack of villains.
Watching your lot work
turns my stomach.{wait_press}
<!-- lit: [CAS] What hopeless villains you are, huh. Seeing your {blunt} lot's way of doing things, it makes me vomit. -->
**Decair:** {scroll_all}
And what of you, cutting down
anyone for coin?
A band of cutthroats!‖

“Lamia of Hell” fits you well.\
<!-- lit: You {contempt} lot, who are such too, for the sake of money, kill indiscriminately, regardless of the opponent, a group of murderers, are you not?
‖ "Lamia of Hell," it was well said indeed. -->
**Lamia:** {pause 16}Heh heh. Why, thank you.
Now then—what’s this job?
<!-- lit: [CAS] [gloating] Thanks for the compliment. By the way, what's the job this time? -->
{wait_press}
**Decair:** {scroll_all}
Guard this castle for now.
Sigurd’s force may soon
march against us.\
<!-- lit: For now, guard this castle. Sigurd's troops at hand may come attacking, you see. -->
**Lamia:** {pause 16}What, is that all?
Well, that’s dull enough.
‖‖

All right, girls—this job’s
just mopping up stragglers.
Camp round the castle till then!{wait_press}
<!-- lit: [CAS] What, is it just that? Aah, how boring.
‖ Hey, everyone, as for this time's job, it's defeated-soldier hunting, he says [SAY]. Loiter around the castle as you like! -->

### Decair's Reaction and the Charges

#### `DecairResponsePamelaDeadLamiaDead`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialogueDecair
{font_0}What?! Silesse retaken
by those traitors of Sailane?!‖

Donovan—what in blazes
has he been doing?!
<!-- lit: What?! Silesse, by the traitors {contempt} of Sailane, has been taken back, you say?!
‖ That Donovan {contempt}, what on earth was he doing [ARC]? -->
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
<!-- lit: Damn, there's no help for it. Order [ARC] Lamia to sortie! Them {contempt}, you must not let come near this castle [ARC]! -->

#### `Piece_PamelaChargeOrder`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Send word to Pamela’s squad:
pursue Sigurd’s host at once!
This is all-out war now!{wait_press}
<!-- lit: To Pamela's company too, tell [ARC] them to pursue [ARC] Sigurd's army! If it comes to this, there can be nothing but all-out war, I suppose [ARC]! -->

#### `LamiaCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Lamia
{font_0}Look at Decair panic.
Come on, girls!
Just the thing to warm us up.{wait_press}
<!-- lit: [CAS] That Decair {contempt}, what is he flustered about? Everyone, we're going. It's just right for working off a meal, isn't it. -->

## Silesse Castle

### Seize Silesse: If Decair Lives

#### `SilesseSeizedDecairAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}Lady Rahna, you are safe!
Forgive me—our relief came
all too late.\
<!-- lit: [POL] Rahna-sama, were you unharmed [HON]?! The reinforcements being late, I am sorry [HON]. -->
**Rahna:** {pause 16}No, Lord Sigurd.
I am glad you came at all.
‖‖

It was only my own frailty
that sent so many to their
deaths. I cannot bear it…‖

Above all, Manya…‖
<!-- lit: [POL] No, Sigurd-sama. You have done well to come [HON].
‖ Only because I am unreliable, having let many die, I cannot help but regret it.
‖ Especially Manya's matter is painful, and… -->

**Sigurd:** Lady Rahna, do not despair.
I will avenge Lady Manya
myself.‖

Duke Decair’s crimes are
past all pardon.‖

Pray grant me leave to march
on Zaxon.\
<!-- lit: [POL] Rahna-sama, please, do not lose heart [HON]; the enemy to be avenged of Manya-dono, I will strike down.
‖ I too, Duke Decair {-kou} alone I cannot bring myself to forgive.
‖ Please, the advance on Zaxon, grant me permission [HON]. -->
**Rahna:** {pause 16}Duke Decair has done such
cruelty to innocent folk.
He is no more than a murderer.‖‖

It is only right he face
his punishment.‖
<!-- lit: [POL] Duke Decair {-kou}, to citizens without any guilt at all, did such terrible things (made them meet such terrible treatment). He is merely a murderer.
‖ That he receive punishment is natural, I think. -->

**Sigurd:** Understood.
I ride to take Zaxon at once.
Pray wait in peace.\
<!-- lit: [POL] Understood. Then, from now, toward the capture by assault of Zaxon I will go. Please wait with a peaceful mind [HON]. -->
**Rahna:** {pause 16}And you, Lord Sigurd—
do not push yourself too hard.‖

When Zaxon falls,
let us meet again.{wait_press}
<!-- lit: [POL] Sigurd-sama indeed, do not overexert yourself [HON]. If the capture by assault of Zaxon ends safely, then, again, let us meet [HON], shall we. -->

### Seize Silesse: If Decair Is Dead

#### `SilesseSeizedDecairDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right Rahna
**Sigurd:** {font_0}Lady Rahna, you are safe!
Forgive me—our relief came
all too late.\
<!-- lit: [POL] Rahna-sama, were you unharmed [HON]?! The reinforcements being late, I am sorry [HON]. -->
**Rahna:** {pause 16}No, Lord Sigurd.
I am glad you came at all.
‖‖

It was only my own frailty
that sent so many to their
deaths. I cannot bear it…‖

Above all, Manya…‖
<!-- lit: [POL] No, Sigurd-sama. You have done well to come [HON].
‖ Only because I am unreliable, having let many die, I cannot help but regret it.
‖ Especially Manya's matter is painful, and… -->

**Sigurd:** Lady Rahna, do not despair.
I have already avenged
Lady Manya.‖

Forgive me only for marching
without your leave.\
<!-- lit: [POL] Rahna-sama, please do not lose heart [HON]; the enemy to be avenged of Manya-dono, I have struck down.
‖ That, without even obtaining your permission [HON], I advanced troops on my own authority, I apologize for [HON]. -->
**Rahna:** {pause 16}Think nothing of it.
I cannot thank you enough,
Lord Sigurd.‖‖

I will come to Zaxon Castle
myself before long.
Let us meet again then.{wait_press}
<!-- lit: [POL] That is fine. To Sigurd-sama, I am truly grateful, you know.
‖ To Zaxon Castle, I too will come later [HON]. At that time, again, let us meet [HON], shall we. -->

## Zaxon Taken: the Ending

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Lady Rahna
is here.‖
<!-- lit: [POL] Sigurd-sama, Rahna-sama is here [HON]. -->

@swap left Rahna
That was fierce fighting,
Lord Sigurd. Are you unharmed?\
<!-- lit: [POL] Sigurd-sama, it was a fierce battle, wasn't it. Are you not injured [HON]? -->
**Sigurd:** {pause 16}Yes, somehow we came
through safe.
<!-- lit: [POL] Yes, somehow unharmed. -->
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
<!-- lit: [POL] Sigurd-sama, if possible, just as you are, at this Zaxon Castle, could you not remain stationed [HON]?
‖ Duke Lombard of Grannvale, with a great army, has overcome Rubeck Castle, east of Zaxon.
‖ The people of Silesse, whether it will become a war with Grannvale, are worried. -->
**Sigurd:** {pause 16}Lady Rahna, Lombard’s host
marched here to hunt us down.
‖‖

Silesse has shown me nothing
but kindness. I will not drag
your people into the fire.‖

I mean to ride out at once
and settle this with Lombard.‖
<!-- lit: [POL] Rahna-sama, Lombard's legion has come on an expedition in order to subjugate us.
‖ I do not want to drag the people of Silesse, to whom I owe care, into the fires of war.
‖ Immediately, sallying out from this castle, I intend to settle things with Lombard. -->

**Rahna:** That is sheer recklessness!
You cannot hope to win.\
<!-- lit: [POL] That is reckless. I cannot think at all that you could win. -->
**Sigurd:** {pause 16}If we do not go to them,
they will only come to us.
Lady Rahna, there is no time.{wait_press}
<!-- lit: If we do not go from here, it is just that they will come attacking. [POL] Rahna-sama, there is no time left anymore. -->
**Rahna:** {scroll_all}
I see… How sad a thing…\
<!-- lit: [POL] Is that so, it is a sad thing, isn't it… -->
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
<!-- lit: [POL] Rahna-sama, for this past year, to me you {neutral} seemed like a real mother, and truly they were days of a rested heart.
‖ I, when young, lost my mother and grew up not knowing a mother's affection, but
‖ in this Silesse, for the first time, that warmth I feel as though I came to know.
‖ Rahna-sama, please be well. Some day or other, that we can meet again, from my heart I wish. -->

**Rahna:** And I as well, Lord Sigurd.
Keep safe, and do not push
yourself too hard.‖

With all my heart I pray
that you will find
Lady Deirdre once more.{wait_press}
<!-- lit: [POL] That is so for me too, you know, Sigurd-sama. Well then, please, safely [HON], do not overexert yourself [HON], won't you.
‖ So that you may meet Deirdre-sama again, from my heart I pray. -->

## Talks

### Talk Sigurd-Claude

#### `SigurdClaudeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Claude
**Sigurd:** {font_0}Father Claude, forgive me.
I have dragged you
into this as well.\
<!-- lit: [POL] Claude-sama, I am sorry [HON]. Having dragged even you {neutral} into this. -->
**Claude:** {pause 16}{font_0}No, it is I who am sorry
that I could do no more.
‖‖

I meant to return to Grannvale
and lay the truth before
His Majesty,‖

but Reptor and his lot
struck first. Now I too
am branded a traitor.‖
<!-- lit: [POL] No, it is rather I who, not being able to be of help, think I am sorry.
‖ To Grannvale, returning, to His Majesty the King, the truth I intended to tell [HON], but
‖ Reptor and his people had the first move taken against me. Now I too am one of the traitors. -->

**Sigurd:** {font_0}I can bear Reptor’s ways
no longer.‖

I mean to march on Grannvale,
by force if need be,
and clear my name.\
<!-- lit: [POL] As for the way of Reptor and his people, I can no longer bear it.
‖ This being so, even by force going to Grannvale, I intend to wipe away the stain on my name. -->
**Claude:** {pause 16}{font_0}No, war brings only ruin.
It is the helpless common folk
who suffer. Endure, Sir Sigurd.{wait_press}
<!-- lit: [POL] No, war is not good. The ones who suffer are the ordinary folk without power. Sigurd-dono, you are to endure. -->
**Sigurd:** {scroll_all}
{font_0}But, Father Claude—!\
<!-- lit: But, Claude-sama! -->
**Claude:** {pause 16}{font_0}I know how you feel,
yet the door of fate
has already swung wide.‖‖

It lies beyond our power
to turn back now.
<!-- lit: [POL] Your {neutral} feelings [HON], I understand, but [PLN] the door of fate has already been opened.
‖ [POL] Now, by our strength, nothing at all can be done, you see. -->
{wait_press}

### Talk Tailtiu-Azel

#### `TailtiuAzelTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Tailtiu
@right Azel
**Tailtiu:** {font_0}Azel, wait up!\
<!-- lit: Azel, wait, will you. -->
**Azel:** {pause 16}{font_0}Tailtiu? What is it?
<!-- lit: Tailtiu, is it? What happened? -->
{wait_press}
**Tailtiu:** {scroll_all}
There’s something I want
to ask you.\
<!-- lit: There's something I'd like you to listen to, a little. {feminine} -->
**Azel:** {pause 16}{font_0}Huh? Ask me?
<!-- lit: Eh? To me? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}Yeah, why not? We’ve known
each other since we were kids,
‖

and there’s nobody else
I can talk to like this.\
<!-- lit: [CAS] Yeah, it's fine, right? You {neutral} and I are childhood friends, and
‖ someone else with whom one can have this kind of talk, there isn't, you see. {feminine} -->
**Azel:** {pause 16}{font_0}You sound pretty serious.
Sure, if I can help—
tell me what’s wrong.{wait_press}
<!-- lit: [CAS] Somehow it seems serious. It's fine; if it's something I can be of help with, try telling me. -->
**Tailtiu:** {scroll_all}
{font_0}Well…
‖

I tagged along with Father
Claude without thinking, and
now I wonder if I was right…\
<!-- lit: [CAS] Yeah… me, you see,
‖ without thinking about anything, ended up following Claude-sama, but, was it really right like this, I wonder… -->
**Azel:** {pause 16}{font_0}Why would you think that?
<!-- lit: Why do you think such a thing? -->
{wait_press}
**Tailtiu:** {scroll_all}
{font_0}Because everyone is so
careful around me.
‖

Nobody ever mentions Father
when I’m around…\
<!-- lit: [CAS] Because, everyone is being considerate to me, you see. {feminine}
‖ In front of me, about Father {-sama}, they don't talk, and… -->
**Azel:** {pause 16}{font_0}I see… That must be lonely.
Still, everyone here likes you,
you know.‖‖

They’re only worried about
how to act around you,
that’s all.‖

You’ll get used to it soon
enough. You’ll be fine.‖
<!-- lit: I see… so that's why you're lonely. But everyone likes you {familiar}, you know.
‖ It's just that, not knowing how they should treat you {familiar}, they are troubled, I think.
‖ Well, in time you'll get used to it. It'll be all right. -->

**Tailtiu:** {font_0}Yeah… I suppose so.
Thanks, Azel.
I feel better already.\
<!-- lit: [CAS] Yeah… that's right, isn't it… {feminine} Thank you, Azel, somehow I've come to feel cheerful. -->
**Azel:** {pause 16}{font_0}Ha ha. You’re always best
when you’re cheerful.‖‖

Whenever you feel lonely,
I’ll keep you company.
Anytime—don’t hold back.‖
<!-- lit: Hahaha, Tailtiu, being cheerful is the best.
‖ When you're lonely, any time I'll be your partner, so, without reserve, say so. -->

**Tailtiu:** {font_0}Okay… thanks!
<!-- lit: [CAS] Yeah… thanks. -->
{wait_press}

### Talk Edain-Jamke; Edain-Midir; Edain-Azel: Edain and the Brave Bow

#### `EdainJamkeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Jamke
**Edain:** {font_0}Jamke, please use this bow.\
<!-- lit: [POL] Jamke, please use this bow. -->
**Jamke:** {pause 16}This is the Brave Bow.
Is it all right for me to
take it?{wait_press}
<!-- lit: This is the Brave Bow, isn't it. Is it a thing it's all right for me to receive? -->
**Edain:** {scroll_all}
I want you to have it.
‖

Silesse’s Pegasus Knights are
fierce foes, but this bow will
keep you safe.\
<!-- lit: [POL] I want to have you {neutral} keep it.
‖ The Air Knights of Silesse are fearsome enemies. But if it is this bow, it will probably protect you {neutral}. -->
**Jamke:** {pause 16}Thank you, Edain.
I’ll think of this bow as you,
and guard it well.‖

When the fighting’s over,
we’ll have time together.{wait_press}
<!-- lit: Thank you, Edain. Thinking of this bow as you {direct}, I'll treasure it. When the battle is over, let's meet at leisure. -->
**Edain:** {scroll_all}
Jamke…
I am praying for your safety.
<!-- lit: Jamke… [POL] I am praying for your {neutral} safety. -->
{wait_press}

#### `EdainMidirTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Midir
**Edain:** {font_0}Midir, take this bow with you.\
<!-- lit: Midir, take this bow with you. -->
**Midir:** {pause 16}This is the Brave Bow!
May I truly take it?
<!-- lit: [POL] This is the Brave Bow, isn't it. Is it all right even if I receive it? -->
{wait_press}
**Edain:** {scroll_all}
Yes, I bought it for you.
Silesse’s Pegasus Knights are
fierce foes,‖

and this bow will surely keep
you safe.\
<!-- lit: [POL] Yes, I bought it for you {neutral}. The Air Knights of Silesse are fearsome enemies.
‖ If it is this bow, it will surely protect you {neutral}. -->
**Midir:** {pause 16}Lady Edain, I still feel
as though I am dreaming.‖‖

I dreamed of this for so long.‖
<!-- lit: [POL] Edain-sama, I still have the feeling that I am seeing a dream.
‖ That it would become like this, all along, I had been dreaming of it, you see. -->

**Edain:** I dreamed the same dream.
In truth, I was lonely—
waiting for you so long…‖

Midir, come back safe,
and call me simply Edain.
I will be praying for you.{wait_press}
<!-- lit: [POL] I too was dreaming the same dream. In truth I was lonely. All along I was waiting for you {neutral}, and yet…
‖ Midir, without fail, return safely, and then call me Edain. For you {neutral}, I am praying. -->

#### `EdainAzelTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Edain
@right Azel
**Edain:** {font_0}Be careful out there, Azel.\
<!-- lit: Azel, be careful, okay. -->
**Azel:** {pause 16}{font_0}You too, Edain.
<!-- lit: [CAS] Yeah, Edain too, okay. -->
{wait_press}
**Edain:** {scroll_all}
{font_0}Still, it feels strange…
I never imagined the two of
us would end up like this.\
<!-- lit: But, somehow it's strange… That it would become like this with you {neutral}, I never even thought. -->
**Azel:** {pause 16}{font_0}Because I’m younger than you?
<!-- lit: Is it because I'm younger? -->
{wait_press}
**Edain:** {scroll_all}
{font_0}No, not that…\
<!-- lit: Uh-uh, it's not that, but… -->
**Azel:** {pause 16}{font_0}I can scarcely believe it
myself.‖‖

That you’d become my wife…
It feels like a dream.‖
<!-- lit: Even I can't believe it.
‖ That Edain became my wife, no less, it's as if I'm seeing a dream somehow. -->

**Edain:** {font_0}Why? Do you think we make
an odd pair?\
<!-- lit: Eh? Why? You {neutral} and I, is it strange? -->
**Azel:** {pause 16}{font_0}Only because you always shone
too bright for me…‖‖

The first time I saw you,
I was just a boy, but my heart
pounded so it wouldn’t stop.‖

From that day on,
I thought of no one else…‖
<!-- lit: Because Edain was too dazzling for me…
‖ The first time I saw you {familiar}, I was still a child, but my heart pounded and would not stop.
‖ From that day on, all along, I was thinking only of you {familiar}… -->

**Edain:** {font_0}Oh, Azel…\
<!-- lit: [amused] Azel, honestly. -->
**Azel:** {pause 16}{font_0}Now I’m blushing…
Oh, here—take this.‖‖

It’s called the Rescue staff.
They say it can call someone
far away back to your side.‖

I’m sure you can use it.‖
<!-- lit: [CAS] Somehow I'm embarrassed… Ah, that's right, I'll give you this.
‖ This, called a Rescue staff, can call a person who is far away back to one's side, I hear [SAY].
‖ If it's you {familiar}, I think you can use it. -->

**Edain:** {font_0}Azel, I am truly happy.
You are gentler than anyone—
you are my treasure…{wait_press}
<!-- lit: [POL] Azel, I am happy. [PLN] You {neutral} are a person kinder than anyone. Because you are my treasure… {feminine} -->

### Talk Silvia-Claude

#### `SilviaClaudeTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Silvia
@right Claude
**Silvia:** {font_0}Hello, Father!\
<!-- lit: Hello, Father (cleric). -->
**Claude:** {pause 16}Oh—and who might you be?
<!-- lit: Huh? You {neutral}? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}I’m Silvia!\
<!-- lit: [POL] It's Silvia! -->
**Claude:** {pause 16}{font_0}Miss Silvia?
Whatever happened to you?
Were you set upon by bandits?{wait_press}
<!-- lit: [POL] Silvia-san? But what happened? Were you attacked by brigands or something? -->
**Silvia:** {scroll_all}
{font_0}Huh? Why?\
<!-- lit: [CAS] Why? -->
**Claude:** {pause 16}{font_0}Well, it is awkward to say,
but you are dressed only in
your smallclothes…{wait_press}
<!-- lit: [POL] Um, it is hard to say, but you are still in underwear… -->
**Silvia:** {scroll_all}
{font_0}What, Father—have you never
seen a dancer before?‖

This is my costume!
Just like your priest’s robes.\
<!-- lit: [CAS] Eeh?! No way, Father (cleric), could it be you've never seen a dancer? {feminine}
‖ This is my costume. It's something like Father (cleric)'s robe. -->
**Claude:** {pause 16}{font_0}Ah, I see…
But are you not cold?
<!-- lit: [POL] [sigh] I see… But aren't you cold? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}Not at all! I’m warm as fire—
my heart’s ablaze!\
<!-- lit: [CAS] Uh-uh, even like this, it's at the level of being hot. I, my heart is burning! {feminine} -->
**Claude:** {pause 16}Do you love dancing so much?
<!-- lit: [POL] Is dancing that enjoyable? -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}Yes! I love to dance!\
<!-- lit: [CAS] Yeah! I love dancing!! -->
**Claude:** {pause 16}{play_sfx2b $E2}{font_0}I see… And your parents?
<!-- lit: [POL] I see… And your {neutral} parents [HON]? -->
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
<!-- lit: [CAS] I'm an orphan. {feminine} When I was small, picked up by the boss, I was trained in dancing.
‖ But, that guy was such a terrible guy, you know. Whenever anything happened, he'd hit me with a whip.
‖ Having had enough of it, a year ago I ended up running away. -->
**Claude:** {pause 16}{font_0}I see… How cruel a tale.‖‖

Had my sister lived,
she would be about your age.
I cannot hear it unmoved.‖
<!-- lit: [POL] I see… that is a terrible story, isn't it.
‖ My younger sister too, if she were alive, would be just about your {neutral} age, so I cannot think it someone else's affair. -->

**Silvia:** You had a sister, Father?\
<!-- lit: Father (cleric) has a younger sister? -->
**Claude:** {pause 16}{font_0}Yes. She was stolen away
while still a babe.‖‖

I have searched for her ever
since, yet have found no trace
of her to this day…‖
<!-- lit: [POL] Yes, when she was still a baby, she was kidnapped.
‖ All along I kept searching, but she has not been found even now… -->

**Silvia:** {font_0}Hmm… A priest’s sister must
be a real lady—graceful and
fair, nothing like me…\
<!-- lit: [CAS] Hmm… if she's Father (cleric)'s younger sister, then a duke's daughter {-sama}? … Unlike the likes of me, she must be a refined and beautiful person, I bet… -->
**Claude:** {pause 16}{font_0}No, you are fair indeed.
And you have grace as well.
That much I know.{wait_press}
<!-- lit: [POL] No, you {neutral} are a beautiful person [HON]. And besides, there is dignity too. As for me, I understand, you know. -->
**Silvia:** {scroll_all}
{font_0}Wait… really, Father?\
<!-- lit: Eh… Really… Father (cleric). -->
**Claude:** {pause 16}Yes. I would not lie to you.
<!-- lit: [POL] Yes, as for lies, I do not tell them. -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}I’m so glad… Nobody’s ever
said that to me before.
It feels strange…‖

Wait—now I’m crying.
What’s gotten into me…?
<!-- lit: [CAS] I'm happy… because it's the first time I've been told such a thing… somehow a strange feeling…
‖ Huh, tears have even come out… What's wrong with me, I wonder… -->
{wait_press}

### Talk Lewyn-Sigurd; Erinys-Lewyn; Erinys-Silvia

#### `LewynSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lewyn
@right Sigurd
**Lewyn:** {font_0}Sigurd, I’ve been a burden.\
<!-- lit: Sigurd, I'm causing you trouble. -->
**Sigurd:** {pause 16}{font_0}Lewyn…
Forgive me for Manya.‖‖

I never dreamed Yngvi’s
Bow Knights would come.‖
<!-- lit: Lewyn, is it. I'm sorry about Manya.
‖ That Yngvi's bow knight knightly order would be coming, I never thought. -->

**Lewyn:** {font_0}No, the fault is mine…
I was far too naive.‖

I should have stayed to help
Mother and guard the realm,
instead of running away.‖

Manya died in my stead…\
<!-- lit: No, the one at fault is me… I was too naive.
‖ I should have helped Mother {-ue} and protected the country, and yet, I ran off.
‖ Manya became my substitute and died, as good as… -->
**Sigurd:** {pause 16}{font_0}Do not blame yourself so.
If Manya’s death is not
to be in vain,‖

cherish Lady Rahna.{wait_press}
<!-- lit: It is better not to blame yourself like that. Even for the sake of not wasting Manya's death, cherishing Rahna-sama is what you should do. -->
**Lewyn:** {scroll_all}
{font_0}Yeah, I know that much.\
<!-- lit: Yeah, I understand, you know. Even that much. -->
**Sigurd:** {pause 16}{font_0}Good. Oh, and Lewyn—
‖‖

you have been to see
Lady Rahna, have you not?
Do not forget. It matters.{wait_press}
<!-- lit: If that's so, good, but… Ah, and then, Lewyn,
‖ to Rahna-sama, you have already gone to meet her, I suppose. It is an important matter, so don't forget. -->

#### `ErinysLewynTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Erinys
@right Lewyn
**Erinys:** {font_0}Lord Lewyn…\
<!-- lit: Lewyn-sama… -->
**Lewyn:** {pause 16}{font_0}…Erinys.
I’m sorry. Forgive me…
<!-- lit: … Erinys… I'm sorry, please forgive me… -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}Lord Lewyn, you loved
my sister…\
<!-- lit: Lewyn-sama, Elder sister {-sama} Manya's matter is… -->
**Lewyn:** {pause 16}{font_0}…Yeah.
<!-- lit: Ah… -->
{wait_press}
**Erinys:** {scroll_all}
{font_0}I knew it… I’m sorry.
I never knew…\
<!-- lit: As I thought… I'm sorry. I, not knowing anything… -->
**Lewyn:** {pause 16}{font_0}Erinys, no—it isn’t that.
When I was young, I admired
Manya, it’s true.‖‖

But not now. Now it’s you.‖
<!-- lit: Erinys, that's not it. Certainly, in my younger days, I admired Manya.
‖ But now it's different, now, you {direct}… -->

**Erinys:** {font_0}Wh-what?!\
<!-- lit: Eh?! … -->
**Lewyn:** {pause 16}{font_0}I love you, Erinys…
<!-- lit: I like you {direct}… -->
{wait_press}

#### `ErinysSilviaAdjacent`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Silvia
@right Erinys
**Silvia:** {font_0}Hey, Erinys—tell me,
do you love Lewyn?\
<!-- lit: [CAS] Hey, just a moment, Erinys. Could it be that you {neutral}, as for Lewyn, like him? {feminine} -->
**Erinys:** {pause 16}{font_0}Wh-what?! I… that’s…
Prince Lewyn means a great
deal to Silesse, that’s all…{wait_press}
<!-- lit: Eh?! … I… that kind of… It's just that Prince Lewyn is, for Silesse, an important person [HON], and… -->
**Silvia:** {scroll_all}
{font_0}Oh, really? So you won’t mind
if Lewyn’s mine, then?\
<!-- lit: [CAS] Oh, is that so? Well then, it's all right too if Lewyn and I go out together, isn't it. {feminine} -->
**Erinys:** {pause 16}{font_0}N-no, I don’t mind…
<!-- lit: Y-yes, I don't particularly mind, but… -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}Really?
You’re not just saying that?\
<!-- lit: [CAS] Really~? Aren't you forcing yourself? -->
**Erinys:** {pause 16}{font_0}I’m not just saying it!
Why would I be?{wait_press}
<!-- lit: [CAS] I'm n-not forcing myself or anything. {feminine} Why would I have to force myself or anything? -->
**Silvia:** {scroll_all}
{font_0}No reason. If you say so,
then Lewyn’s all mine!\
<!-- lit: [CAS] Not particularly~, if that's so it's fine, but. Then I'll go ahead and take him, you know. {feminine} Lewyn-sa… -->
**Erinys:** {pause 16}{font_0}Wait—whoever becomes queen
of Silesse needs the grace
of Lady Rahna…{wait_press}
<!-- lit: Ah… but, you know, the person who becomes queen of Silesse, unless she has dignity like Rahna-sama's, you know… -->
**Silvia:** {scroll_all}
{font_0}What, I’m not good enough?!
How rude!\
<!-- lit: [CAS] Are you saying that I won't do?! {feminine} How rude of you! {feminine} -->
**Erinys:** {pause 16}{font_0}N-no, I didn’t—
<!-- lit: Eh… that kind of… -->
{wait_press}
**Silvia:** {scroll_all}
{font_0}Hmph, fine!
I won’t lose to you!{pause 32}{scroll}
<!-- lit: [CAS] [scornful] Fine! I won't lose, you know! {feminine} -->

{close_box}{unload_portrait}
**Erinys:** {font_0}…{wait_press}
<!-- lit: … -->

## Events

### Lewyn Visits Silesse

#### `LewynSilesseVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lewyn
@right Rahna
**Lewyn:** Mother, are you unharmed?
When I heard Silesse fell,
I was worried sick.\
<!-- lit: [POL] Mother {-ue}, were you unharmed [HON]? Hearing that Silesse had been brought down, I was worried, you know. -->
**Rahna:** {pause 16}Lewyn, I am glad you came.
It seems you have grown into
a man who keeps his word.‖‖

Perhaps we have Lord Sigurd
to thank for that.‖
<!-- lit: [POL] Lewyn, you have done well to come for me. You {neutral} too, at last, seem to have become an adult who can keep a promise, don't you.
‖ I wonder if that too is all thanks to Sigurd-sama. {feminine} -->

**Lewyn:** Come on, Mother.
You talk as if I were still
a child.‖

Sigurd and I are hardly
far apart in years.\
<!-- lit: [CAS] Oh no, Mother {-ue}. Then it's just as if I'm a child, isn't it?
‖ With Young Lord Sigurd, even in age there isn't so much difference, and yet. -->
**Rahna:** {pause 16}Between you and Lord Sigurd
lies all the distance
from boy to man.‖‖

Grow into a man as fine
as he, and ease my heart—
now that Manya is gone…‖
<!-- lit: [POL] Between you {neutral} and Sigurd-sama, there is a difference as great as between an adult and a child.
‖ You {neutral} too, quickly, become splendid like that person [HON] {=Sigurd}, and put me at ease, please.
‖ Because now, Manya is not here either… -->

**Lewyn:** …Manya died in my stead.
Even I am shaken this time.‖

Mother, from this day on,
I will guard you
in Manya’s place.‖

I will never leave
your side again.\
<!-- lit: [POL] … Manya, in my place, died, as good as. Just this time, I too was beaten [HON].
‖ Mother {-ue}, from now on, I, in Manya's place, will protect [HON] you.
‖ Never again will I do such a thing as leave your side [HON]. -->
**Rahna:** {pause 16}Lewyn… To hear you speak
so gently…‖‖

Yet your words alone
are enough for me.
You must still aid Lord Sigurd.‖

He needs your strength.‖
<!-- lit: [POL] Lewyn… that you {neutral} would say such a kind thing for me…
‖ But, just from having been able to hear those words, it is enough. From now on too, you {neutral}, help [HON] Sigurd-sama.
‖ To that person [HON] {=Sigurd}, your {neutral} strength is necessary. -->

**Lewyn:** But what of you, Mother…?\
<!-- lit: But then, as for Mother {-ue}… -->
**Rahna:** {pause 16}It is all right, Lewyn.
‖‖

As heir of the Wind Crusader,
you must look upon this world
and guide it on its true path.‖

The hour has come
to entrust you with Forseti,
the sacred tome of wind.‖

Come, Lewyn—take it.‖
<!-- lit: It's all right, Lewyn. {feminine}
‖ [POL] You {neutral}, as a scion of the wind holy warrior, must discern this world and lead it in the right direction [ARC].
‖ Now is precisely the time, I suppose, to entrust to you the holy wind tome, Forseti.
‖ Now then, Lewyn, receive it [HON]. -->

**Lewyn:** So this is our house’s
heirloom… Forseti…
Ah—this power… this warmth…\
<!-- lit: This is… Forseti, handed down in my [ARC] royal house… Ah, this power… this warmth… -->
**Rahna:** {pause 16}Lewyn, never forget.
The Wind Crusader flows
gentle as the wind itself,‖‖

guiding the world
toward warm light.
Battle is never his calling.‖
<!-- lit: [POL] Lewyn, you must not forget. The wind holy warrior, like [ARC] the wind, flows gently,
‖ and is one who leads the world in a warm direction. Fighting is by no means the mission, you know. -->

**Lewyn:** Yes, I understand.
That is the very life
I wish to live.\
<!-- lit: [POL] Yes, I understand. That is precisely the way of life that I most desire. -->
**Rahna:** {pause 16}Indeed. Truly, you may be
the wind’s own child.
‖‖

Lewyn… go now.
Keep well—and don’t be
reckless…‖
<!-- lit: That's right, certainly you {neutral} may be a child of the wind. {feminine}
‖ Lewyn… now go. Stay well… no recklessness, you hear… -->

**Lewyn:** Mother…\
<!-- lit: Mother {-ue}… -->
**Rahna:** {pause 16}Hurry, go!
…Please…
<!-- lit: Go quickly! … I ask you, so… -->
{wait_press}
**Lewyn:** {scroll_all}
Yes… Keep well too, Mother.
<!-- lit: [POL] Yes… then, Mother {-ue} too, please, be well [HON]. -->
{pause 32}{scroll}

{close_box}{unload_portrait}
**Rahna:** {pause 64}Ah… Lewyn…{wait_press}
<!-- lit: Ah… Lewyn… -->

## Villages and Civilians

### Rescue A and B: Rescued Civilians

#### `CivilianRescuedA`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Oh, am I saved?
Thank you!{wait_press}
<!-- lit: Oh, I'm saved? Thank you. -->

#### `CivilianRescuedB`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Oh, you’ve come to save us!
Thank you so much!{wait_press}
<!-- lit: [POL] Ah, so you will save me [HON]. Thank you very much. -->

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
<!-- lit: Oh! Sigurd-sama's army has come to help [HON] us! Hm? Are you {blunt} a dancer?
‖ If you don't mind, won't you dance [HON] for us [ARC]?
‖ It is times like these [ARC]; [CAS] every day there is nothing fun, you know. -->
**Silvia:** {pause 16}{font_0}Sure, I’d love to!
If my dancing’ll lift your
spirits, I’ll dance all day!‖‖

…All right, here I go!{wait_press}
<!-- lit: [CAS] Yeah, sure! If the dancing of someone like me cheers you up, I'll dance for you as much as you want!
‖ …Then, here I go!! -->

#### `VillageWallbladeSilvia2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}Hup!
<!-- lit: Here! -->
{pause 100}\

#### `VillageWallbladeSilvia3`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}There!
<!-- lit: Hup! -->
{pause 100}\

#### `VillageWallbladeSilvia4`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Silvia
**Silvia:** {font_0}Ha!
<!-- lit: Yah! -->
{pause 100}\

#### `VillageWallbladeSilvia5`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Civilian2
@right Silvia
**Silvia:** {font_0}Whew… How was that?
Enjoy the show?
<!-- lit: [sigh] How was it? Did you enjoy it at least a little? -->
‖

**Civilian2:** {font_0}Oh, what a marvelous dance!
Makes a man feel like giving
life another go!‖

Here—for my thanks, take
this magic sword.
It’ll keep you safe, I’m sure.{wait_press}
<!-- lit: Oh! What a wonderful dance! [CAS] Somehow, like, I've started feeling like trying my best one more time! {emphatic}
‖ [PLN] Thank you; it is hardly much to call thanks, but I will present [HON] you with this magic sword. It should surely protect you {blunt}. -->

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
<!-- lit: [ARC] Magic too, just like weapons, has superiority and inferiority. Fire is strong against wind, wind is strong against thunder, and thunder is strong against fire.
‖ However, light and darkness are advantageous against all of those. Think well and fight. -->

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
<!-- lit: [ARC] Those who fully inherit a god's power are only direct descendants.
‖ Therefore, those who can use a god's items called holy relics are only direct descendants.
‖ However, if blood between members of the same kin mixes, the blood grows thick and one may also obtain a god's power.
‖ Yet, you see, that is forbidden as an abominable thing… -->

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
<!-- lit: [ARC] A god's blood possesses various powers.
‖ One becomes able to use high-level items, and moreover, ability increases as a warrior also become faster.
‖ Of course, that blood is inherited only by a limited few, though, you see. -->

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
<!-- lit: [ARC] The power of the Silesse royal house is wind, something given by the wind god Forseti.
‖ The power of the Velthomer ducal house is fire, something given by the fire god Vala.
‖ The power of the Frisia ducal house is thunder, something given by the thunder god Thor. -->

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
The dark god Loptyr wields
the power of darkness.‖

Only the holy power
of the god Naga
can stand against it.‖

And only Grannvale’s
royal House of Heim
bears Naga’s power.{wait_press}
<!-- lit: [ARC] The power of the dark god Loptyr is darkness; what can oppose this is only the holy power of the holy god Naga.
‖ And the one that inherits that power of Naga is only the Heim royal house of Grannvale. -->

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
<!-- lit: [ARC] Those who are direct descendants of a holy warrior, when they reach early childhood, have a holy mark appear somewhere on their body, it is said [SAY].
‖ Prince Kurth's princess {hime-sama; =Deirdre} too, by the holy mark on her forehead,
‖ was recognized as being a direct descendant of Saint Heim, so it is said [SAY]. -->

#### `Village6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Should Prince Kurth’s daughter
bear a child, that child will
be heir to Grannvale’s throne.‖

Lord Arvis, her husband-to-be,
will only grow in power now,
I warrant.{wait_press}
<!-- lit: [ARC] If Prince Kurth's princess {hime-sama; =Deirdre} has a child, that child is the heir of the Grannvale royal house.
‖ The power of Lord Arvis, who will become the princess's {hime-sama} husband, will probably grow ever greater. -->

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
<!-- lit: The bridge spanning the Tofa River is a drawbridge managed by the lord [HON], Myos-sama, you see.
‖ If it ends up raised, you cannot cross without the key.
‖ But if it's a dexterous person like a thief, they might be able to open the lock, you know. -->

#### `Village1BridgeLowered`
<!-- box: macroMapDialogue (232px, 3 rows) -->

{set_text dialogueChapter04Village1Default}{scroll}

{font_0}…Wait, the bridge is down
already! How’d you manage
that?{wait_press}
<!-- lit: [CAS] …What, the bridge is already down, isn't it. How did you know? -->

## Battle Quotes

### Battle Lewyn: Against His Uncles

#### `LewynMyosBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Myos
@right Lewyn
**Myos:** {font_0}Pah! Rahna’s fool of
a son? So you came
crawling back!\
<!-- lit: [RUD] I wondered who it was, and it's Rahna's idiot son. {scornful} You {contempt} have come back, haven't you. -->
**Lewyn:** {pause 16}{font_0}Sorry, Uncle,
but you have to die—
for Silesse’s sake.{wait_press}
<!-- lit: I am sorry to Uncle {-ue}, but I will have you die. This too is to protect Silesse. -->

#### `LewynDecairBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Decair
@right Lewyn
**Decair:** {font_0}Ngh… Lewyn…
You cur…!\
<!-- lit: [gritted] …Lewyn… you {contempt}… -->
**Lewyn:** {pause 16}{font_0}Decair! How dare
you kill Manya!
You’ll not die easy!{wait_press}
<!-- lit: Decair {yobisute}! How dare you do that to Manya!! You {contempt} alone, I will not kill [ARC] for nothing {idiom: without making you pay}! -->
**Decair:** {scroll_all}
Insolent whelp!
Die, Lewyn!
<!-- lit: What insolence! Die, Lewyn! -->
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
<!-- lit: [smug] Erinys, is it. We met in a good place.
‖ That head, I will take. I'll make it a gift to bring to Duke Myos {-kou}. -->
**Erinys:** {pause 16}{font_0}I won’t let you!
I’m not the Erinys
I used to be!{wait_press}
<!-- lit: It won't go like that, Dithorba. {feminine} I am no longer the Erinys of the past. I won't lose to you {neutral} either! -->
**Dithorba:** {scroll_all}
{font_0}Heh. Big words from
Crybaby Erinys!
Don’t make me laugh!{wait_press}
<!-- lit: [wry] Crybaby Erinys, saying big things! Don't make me laugh!! {feminine} -->

#### `ErinysPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Erinys
**Pamela:** {font_0}Well, Erinys.
Back at last, are we?\
<!-- lit: Oh, you {direct} are Erinys, aren't you. Have you come back? -->
**Erinys:** {pause 16}{font_0}Pamela! How dare
you—to my sister…
I’ll never forgive you!{wait_press}
<!-- lit: Pamela!! How dare you do that to elder sister {-sama}… I won't forgive you! {feminine} -->
**Pamela:** {scroll_all}
{font_0}Hmph. Bold talk
from a fledgling!‖

I’ll send you straight
to join Manya.
Say your prayers!{wait_press}
<!-- lit: [scornful] A fledgling shouldn't talk insolently!
‖ You {direct} too, I will send to Manya's side. Prepare yourself!! -->

#### `LewynPamelaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Pamela
@right Lewyn
**Pamela:** {font_0}Why, Prince Lewyn!
It has been too long.‖

I took the liberty of
dealing with Manya
for you. Heh heh.\
<!-- lit: [POL] Why, Prince Lewyn, it has been a long time.
‖ Manya, I took care of [HON] for you. [gloating]… -->
**Lewyn:** {pause 16}{font_0}Pamela…!
You wretched—!
<!-- lit: [gritted] Pamela!! Someone like you {contempt}… -->
{wait_press}
**Pamela:** {scroll_all}
{font_0}Heh. But every bit
of this is your fault,
Lord Lewyn…{wait_press}
<!-- lit: [POL] [wry] This too, all of it, Lewyn-sama is at fault [HON]… -->

### Battle Quotes: The Rest

#### `KabeiriBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Kabeiri
{font_0}Urgh… It was not
to end like this…{wait_press}
<!-- lit: [torn] …It wasn't supposed to be like this… -->

#### `DithorbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Dithorba1
I am Dithorba,
one of Silesse’s Four!‖

Pity, but you die
here!
<!-- lit: I [ARC], one of the Four Air Knights of Silesse, am [ARC] Dithorba.
‖ It is pitiful, but I will have you die! -->
{wait_press}

#### `MyosBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMyos
Traitorous curs!
Grannvale shall have
your heads!{wait_press}
<!-- lit: Traitors {contempt}! Those heads, I will hand over to Grannvale! -->

#### `ZaxonManyaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Manya1
{font_0}Forgive me. I know
you bear no blame,
and yet…{wait_press}
<!-- lit: I'm sorry; you {neutral} all have no guilt, but… -->

#### `PamelaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Pamela1
{font_0}Heh. Die, rabble!
<!-- lit: [RUD] [wry] Small fry, die! -->
{wait_press}

#### `SilesseAndreBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Andre
{font_0}Gwah ha ha!
Look at them drop!‖

Like swatting
dragonflies!
<!-- lit: Gwahaha, they fall amusingly {idiom: effortlessly}.
‖ [CAS] It's just like catching dragonflies or something, isn't it. -->
{wait_press}

#### `DonovanBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}Geh heh heh. Die!
<!-- lit: [RUD] [leering] …Die! -->
{wait_press}

#### `DecairBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDecair
{font_0}Silesse’s throne is
mine by right!
Out of my way!{wait_press}
<!-- lit: The throne of Silesse is fitting for me above all! I will not let [ARC] you {contempt} lot interfere! -->

#### `LamiaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Lamia
{font_0}Heh heh. What a
pack of fools.
<!-- lit: [CAS] [smug] …You {blunt} lot are fools, aren't you. -->
{wait_press}

## Deaths

### Death Manya

#### `DeathQuote/Gen1EnemyNPC/Manya`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Manya1
{font_0}Ah, Erinys…
…Lord Lewyn…
<!-- lit: Ah, Erinys… …Lewyn-sama… -->
{pause 200}\

### Death Kabeiri

#### `DeathQuote/Gen1EnemyNPC/Kabeiri`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Kabeiri
{font_0}Dithorba…
I leave the rest…
<!-- lit: Dithorba, the rest I leave to you… -->
{pause 200}\

### Death Decair

#### `DeathQuote/Gen1EnemyNPC/Decair`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDecair
{font_0}Ugh… Is this the end
of my ambitions…?
<!-- lit: [groan] …My [ARC] ambition too, does it end here… -->
{pause 200}\

### Death Dithorba

#### `DeathQuote/Gen1EnemyNPC/Dithorba`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Dithorba1
{font_0}Ngh… That I should…
<!-- lit: [gritted] …That I, of all people… -->
{pause 200}\

### Death Donovan

#### `DeathQuote/Gen1EnemyNPC/Donovan`
<!-- box: battle/death quote (160px, 3 rows) -->

@right PortraitDialogueDonovan
{font_0}Gah… Damn, you lot
are too strong…
<!-- lit: [RUD] [dismayed] …You {coarse} lot are too strong… -->
{pause 200}\

### Death Lamia

#### `DeathQuote/Gen1EnemyNPC/Lamia`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Lamia
{font_0}Im-impossible…
<!-- lit: I-impossible… -->
{pause 200}\

### Death Myos

#### `DeathQuote/Gen1EnemyNPC/Myos`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMyos
{font_0}Ngh… How could…
<!-- lit: [gritted] …That's impossible… -->
{pause 200}\

### Death Pamela

#### `DeathQuote/Gen1EnemyNPC/Pamela`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Pamela1
{font_0}Im-impossible…
<!-- lit: I-impossible… -->
{pause 200}\
