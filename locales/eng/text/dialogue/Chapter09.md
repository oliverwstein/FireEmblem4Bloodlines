# Chapter 9

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [176, 64]}Having freed the north,
Seliph’s army held Meath‖

and sought the road ahead.
<!-- lit: Seliph and the others, who had liberated the northern peninsula, with Meath Castle as a forward base,
‖ were groping for the path they should advance along from now on. -->
{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{scroll}

{font_0}Past Meath rose steep Thracia,
land of the dragon knights.{wm_highlight WMH_Thracia}‖
<!-- lit: Beyond Meath Castle, it is Thracia, the country of dragon knights, where steep mountains stretch on. -->

{font_0}Travant, King of Thracia,
{wm_load_portrait WM_PortraitSlot2, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot2, [176, 64]}{font_0}was sworn to Emperor Arvis,‖

and as the Empire’s one ally
ruled this land at its edge.{wait_press}{wm_clear_highlight}{wm_fade_out_portrait WM_PortraitSlot2}{pause 30}{scroll}
<!-- lit: Travant, king of Thracia, was allied with Emperor Arvis,
‖ and as the one ally of the Grannvale Empire was governing this borderland. -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}At Thracia, the royal seat,
{wm_load_portrait WM_PortraitSlot1, PortraitDialogueArion}{wm_fade_in_portrait WM_PortraitSlot1, [176, 16]}his children Arion and Altena;{wm_load_portrait WM_PortraitSlot2, PortraitAltena}{wm_fade_in_portrait WM_PortraitSlot2, [160, 88]}‖

{font_0}at Cappadocia, the general
Hannibal, Thracia’s Shield;{wm_load_portrait WM_PortraitSlot3, PortraitHannibal}{wm_fade_in_portrait WM_PortraitSlot3, [96, 52]}‖

{font_0}at Lutetia, his confidant,
{wm_load_portrait WM_PortraitSlot4, PortraitDialogueDistler}{wm_fade_in_portrait WM_PortraitSlot4, [16, 8]}{font_0}General Distler;‖

at Galatia, sent by the Empire,
{wm_load_portrait WM_PortraitSlot5, PortraitDialogueJudah1}{wm_fade_in_portrait WM_PortraitSlot5, [24, 96]}Bishop Judah of the dark cult:‖

so he placed them, to face
the Liberation Army in war.‖
<!-- lit: And so: in the royal capital Thracia, the two children, Prince Arion and Princess Altena;
‖ in Cappadocia Castle, the renowned general Hannibal, who bears the nickname "Shield of Thracia";
‖ in Lutetia Castle, General Distler, the king's confidant;
‖ in Galatia Castle, Bishop Judah of the dark cult, dispatched from the Empire, having posted them,
‖ he was preparing for an all-out confrontation with the Liberation Army. -->

The people of Thracia feared
Seliph’s army as invaders,‖

and of their own will
took up arms to fight.‖
<!-- lit: The people of Thracia feared Seliph and the others as invaders,
‖ and were about to take up weapons themselves and fight. -->

Is there justice in this war?
For whom do we fight?‖
<!-- lit: Is there justice in this war? For whom do we fight? -->

And for Seliph and his army,
this was the first trial…{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}
<!-- lit: That, for Seliph and the others, was the first trial… -->

## The Opening: Travant's Tour of the Thracian Castles

### Thracia: Altena Is Rebuked

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Altena
**Travant:** {font_0}Altena! What came over you?
Why did you spare Munster?!
<!-- lit: Altena! What is the matter?! Why did you not attack Munster!? -->
**Altena:** {pause 16}Father… but…
<!-- lit: [POL] Father {-ue}… but… -->
{wait_press}
**Travant:** {scroll_all}
I will hear no excuses!
Altena, do not trifle with me.
‖

Woman though you are,
you excel at arms. You and Arion
were to be my two hands.‖

And what do I find?
You defy me, lose your men,
and come strolling home.‖

Truly… you disappoint me.
<!-- lit: [ARC] I do not want to hear excuses and the like! Altena, do not look down on me.
‖ You {direct}, though a woman, excel in martial skill, and together with Arion, as my hands and feet, I expected that you would work for me.
‖ But what of it? Ignoring my orders, losing only your subordinates, to come back so nonchalantly,
‖ …I am truly disappointed. -->
**Altena:** {pause 16}Forgive me, but, Father!
To grow rich by grinding down
the people of other lands…‖‖

can the people of Thracia
call that happiness?
Father, your ways are too…‖
<!-- lit: [POL] I am sorry, but, Father {-ue}! That one becomes rich by oppressing the people of other countries,
‖ for the people of Thracia, can it be called happiness? The way Father {-ue} does [HON] things is far too… -->

{left}{close_box}{unload_portrait}
@left Arion
Be silent, Altena.
It is not your place to speak.
Hold your tongue. Obey Father!‖
<!-- lit: [RUD] Shut up, Altena. This is not a matter for someone like you {direct} to cut in on. For now, be silent and obey Father {-ue}! -->

{right}{close_box}{unload_portrait}
@right Travant
**Arion:** Father, Altena is still young.
With a true battle before her,
her blood is up, I think.‖

Just this once, forgive her.
<!-- lit: [POL] Father {-ue}, Altena is still young. Facing real battle, she is probably worked up.
‖ Just this once, please forgive her. -->
**Travant:** {pause 16}Arion,
you indulge her, and so
Altena forgets her place.‖‖

Altena.
<!-- lit: Arion, it is because you {direct} pamper her like that that Altena gets above herself. -->
{left}{close_box}{unload_portrait}
@left Altena
**Travant:** I give you one more chance.
‖

Lead the dragon knights,
and take Meath back.
‖

Fail again, and daughter or no,
I will not spare you.
Is that clear?‖
<!-- lit: Altena, I will give you one more chance only. Lead the dragon knight order and go take Meath back.
‖ If you fail this time, even a daughter, I will not [ARC] give quarter. Understood!? -->

**Altena:** Yes…
<!-- lit: Yes… -->
{wait_press}

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Arion
**Travant:** {font_0}Heh. Blood is a fearful thing…
That girl hates me…
<!-- lit: [ARC] [wry] Blood is a fearsome thing… That one dislikes me… -->
**Arion:** {pause 16}Father, Altena is still a child.
She leans on you. Her temper
runs away with her tongue…{wait_press}
<!-- lit: [POL] Father {-ue}, Altena is still a child. Leaning on Father {-ue}, according to her feelings, spiteful talk… -->
**Travant:** {scroll_all}
Enough… I go to Cappadocia.
Hannibal, curse him,
mislikes the way I rule.‖

I must see to it
that he does not betray me.
<!-- lit: Enough… I will go to Cappadocia Castle. Hannibal, that fellow {contempt}, seems dissatisfied with my way of doing things.
‖ So that he does not betray, I must [ARC] take steps in advance. -->
‖

{close_box}{unload_portrait}
**Arion:** {pause 32}…Father is afraid…
What has come over him…
<!-- lit: …Father {-ue} is frightened [HON]… What on earth has come over [HON] him… -->
{wait_press}

### Cappadocia: Hannibal's Son Is Taken Hostage

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Hannibal
**Travant:** {font_0}General Hannibal,
the rebels have taken Meath.
Altena rides against them now.‖

Send your armored knights too.
<!-- lit: General Hannibal, the rebel army has occupied Meath Castle. Altena is already headed for the attack.
‖ You {direct} too, have the armored knight order sortie. -->
**Hannibal:** {pause 16}Your Majesty, I have said it
again and again:
this war has no meaning.‖‖

Make a truce with
the Liberation Army,
and husband our strength.‖

To join hands with the Empire
is unthinkable. It would turn
the people against us.‖
<!-- lit: [POL] Your Majesty, as I have said many times, this battle is meaningless.
‖ With the Liberation Army, a truce should be made, and now the nation's strength should be stored up.
‖ Joining hands with the Empire is out of the question. That would end in making enemies of the people. -->

**Travant:** You are dreaming!
They killed my men,
and they took Meath Castle!‖

A truce, after that? Never!
<!-- lit: Do not talk like one half asleep! They {contempt} killed my subordinates and took Meath Castle!
‖ Can we possibly make a truce at this late hour! -->
**Hannibal:** {pause 16}I see… There is no help for it.
<!-- lit: [POL] Is that so… It cannot be helped [HON]. -->
{wait_press}
**Travant:** {scroll_all}
You do not mean to betray me,
Hannibal?
<!-- lit: You do not [ARC] intend to betray, do you, Hannibal? -->
**Hannibal:** {pause 16}I am a soldier of some name.
Betray you? I would sooner die!
<!-- lit: I too am a man of war somewhat known by name. Betrayal or the like, there is no way it could be! -->
{wait_press}
**Travant:** {scroll_all}
Is that so? Then show me
the measure of your loyalty.
‖

Until the fighting is over,
your son stays in my keeping.
<!-- lit: Is that so? Then, let me have you show the extent of that loyal devotion.
‖ [ARC] Until the fighting is over, your {direct} son, I will take into my keeping. -->
**Hannibal:** {pause 16}King Travant!
Do you not trust me?!
<!-- lit: [POL] King Travant! Do you not trust me [HON]! -->
{wait_press}
**Travant:** {scroll_all}
If you mean no betrayal,
your son has nothing to fear.
<!-- lit: If you have no intention to betray, there will be [ARC] no need to worry about your son's life either. -->
**Hannibal:** {pause 16}You would…
<!-- lit: What… -->
{wait_press}
**Travant:** {scroll_all}
Bring Hannibal’s son!
<!-- lit: Bring Hannibal's son! -->
‖

{close_box}{unload_portrait}
@left Coirpre
Father…
<!-- lit: Father {-ue}… -->
**Hannibal:** {pause 16}{child_name Coirpre}… forgive me…
<!-- lit: [Coirpre/Charlot]… I am sorry [ARC]… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
Do not worry.
When it ends, he goes home.
‖

But tell me, Hannibal.
He is not even your own child,
yet the boy is so dear to you?\
<!-- lit: Do not worry. When this battle ends, I will give him back.
‖ But, Hannibal, though he is not [ARC] even your own child, is this child that dear to you? -->
**Hannibal:** {pause 16}{child_name Coirpre} is my treasure.
Blood has nothing to do with it…
<!-- lit: [Coirpre/Charlot] is my treasure. Blood ties have nothing to do with it… -->
{wait_press}
**Travant:** {scroll_all}
Ha ha! Thracia’s great general
is soft on children, I see.
I count on you, then, Hannibal!{wait_press}
<!-- lit: Hahaha, even the renowned general of Thracia seems to be weak to children. Then, I have asked it of you, Hannibal! -->

### Lutetia: Distler Is Told to Guard the Hostage

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right DialogueDistler
**Travant:** {font_0}Distler, the fighting begins.
Is the castle well guarded?
<!-- lit: Distler, the fighting is about to begin. Is there no slackness in the castle's defense? -->
**Distler:** {pause 16}Ah, King Travant, Your Majesty!
Welcome, sire! You honor us!
‖‖

Lutetia Castle stands ready
in every way. Rest easy, sire.
<!-- lit: [POL] Why, Your Majesty Travant. Welcome, you have come [HON].
‖ Lutetia Castle's preparations are perfect; please be at ease [HON]. -->
‖

**Travant:** I am counting on you.
I do not trust
Hannibal of Cappadocia.‖

I have taken his son hostage.
Keep watch on him here.
<!-- lit: I am counting on you. Hannibal of Cappadocia cannot be trusted.
‖ That fellow's {contempt} son I have taken hostage. In this Lutetia Castle, you {direct} keep watch. -->
**Distler:** {pause 16}Yes, sire, leave it to me.
But, sire… if Hannibal
should ever turn traitor…{wait_press}
<!-- lit: [POL] Yes, leave it to me [HON]. But if Hannibal should do something like betray… -->
**Travant:** {scroll_all}
Then kill the boy.
Do not spare him for a child.
<!-- lit: In that case, kill this one. Do not give quarter on the grounds that he is a child. -->
**Distler:** {pause 16}Yes, sire. It shall be done.
<!-- lit: [POL] Yes, sir! Understood [HON]. -->
{wait_press}

### Galatia: Judah Is Asked for Reinforcements

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Judah1
**Travant:** {font_0}Bishop Judah, by our old pact,
Emperor Arvis will be sending
reinforcements, will he not?\
<!-- lit: Judah-dono, in accordance with the oath of long standing, Emperor Arvis will send over reinforcements, will he not? -->
**Judah1:** {pause 16}A careful man, King Travant.
Be at ease. The imperial knights
march hither even now.{wait_press}
<!-- lit: [POL] King Travant too is a cautious person [HON], I see. Please be at ease [HON]: the imperial knightly order is already heading this way. -->
**Travant:** {scroll_all}
Good. Then all is well.
I leave this castle in your hands.
‖

Take care the rebels
do not catch you napping!
<!-- lit: Is that so. Then, good. The defense of this castle, to you {to a fellow lord}, I entrust.
‖ Take care [ARC] [HON] that the rebel army does not sweep your footing {idiom: catch you off guard}! -->
{wait_press}

### Meath: Seliph Doubts the War

#### `Opening6`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Thracia’s dragon knights ride.
So it begins. Be wary, Seliph.
<!-- lit: It seems the dragon knight order has come out of Thracia. At last, then, Seliph, do not let your guard down. -->
**Seliph:** {pause 16}But, Lewyn,
our enemy should be the Empire.
Has this war any meaning?{wait_press}
<!-- lit: But, Lewyn, our enemy should be the Empire. Is there meaning in a fight like this, I wonder? -->
**OldLewyn:** {scroll_all}
Whether it has meaning
depends on how you fight.
‖

There is no avoiding it now.
We cannot turn back.
<!-- lit: Whether there is meaning or not depends on how you {direct} fight.
‖ The fighting can no longer [ARC] be avoided. At this late stage, we cannot go back. -->
**Seliph:** {pause 16}But on the heights of Munster,
the dragon knight who watched…
she looked so sad.‖‖

When I think that we must
fight her too…
<!-- lit: But, in the mountains of Munster, that dragon knight {=Altena} who was watching us… she looked very sad.
‖ When I think of whether we have to fight that person too… -->
‖

**OldLewyn:** Seliph! Enough!
This is war.
‖

If you have no more heart for it,
go back to Tirnanog!
<!-- lit: Seliph! That is enough!! This is war.
‖ If you have come to hate fighting, go back to Tirnanog! -->
**Seliph:** {pause 16}Lewyn…
<!-- lit: Lewyn… -->
{wait_press}

#### `Opening6OifeyAlive`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter09Opening6}{scroll_all}

{close_box}{unload_portrait}
@right Oifey
{font_0}Lord Lewyn,
His Highness is only weary.
Surely you need not go so far…‖
<!-- lit: [POL] Lewyn-dono, His Highness is [HON] a little tired. There is no need to say it as far as that… -->

{left}I know it.
But it is hard for all of us.
We have no time to stand still.‖

We must hurry to Grannvale
and stop Loptyr from rising.
If we fail, the world is lost.‖
<!-- lit: I know. But what is painful is the same for everyone. We have no time to be standing still.
‖ As soon as even one day sooner, we must [ARC] return to Grannvale and stop Loptyr's resurrection festival. If we cannot do that, the world is ruin. -->

{close_box}{unload_portrait}
@left Seliph
Oifey, Lewyn is right.
I was wrong.
‖

If we cannot avoid this war,
then how to give it meaning:
that, I think, is my task.‖

Let us go, Lewyn, Oifey.
I will look back no more!
<!-- lit: Oifey, it is just as Lewyn says. I was wrong.
‖ If the fighting cannot be avoided, how to make it a fight with meaning, that, I think, is my role.
‖ Let us go, Lewyn, Oifey. I will no longer look back! -->
{wait_press}

### A Gate Near Meath: Leif and Finn Speak of the Dragon Knight

#### `Opening7LeifFinn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Leif
@right AdultFinn
**Leif:** {font_0}Finn, what’s the matter?
Since the battle at Munster,
you’ve been lost in thought.\
<!-- lit: Finn, what is it? Since the fighting at Munster, you seem to be brooding over something, though… -->
**AdultFinn:** {pause 16}Prince Leif…
Did you see the dragon knight
in the mountains of Munster?{wait_press}
<!-- lit: [POL] Leif-sama… Did you {neutral} see [HON] the dragon knight who was in the mountains of Munster? -->
**Leif:** {scroll_all}
Yes, I saw her.
A woman dragon knight is rare,
even in Thracia.‖

But what about her?
<!-- lit: Yes, I saw her, since even in Thracia a female dragon knight is rare.
‖ But what about it? -->
**AdultFinn:** {pause 16}The lance that woman carried…
that was Gae Bolg.
‖‖

Njörun’s holy light was on her,
as on Lord Quan, long ago…
<!-- lit: [POL] The spear that female knight was holding, that is Gae Bolg.
‖ [PLN] Her body was wrapped in the holy light of Njörun. Just like Quan-sama of the past… -->
‖

**Leif:** What?!
Finn, what are you saying?!
<!-- lit: What?! Finn, what does that mean! -->
**AdultFinn:** {pause 16}Lady Altena, who vanished
when Thracia’s army fell on us,
is alive.‖‖

And with her is Gae Bolg,
the lance we thought was lost.
<!-- lit: [POL] Altena-sama, who was attacked by the Thracian army and was missing, was safe [HON].
‖ And moreover, together with the spear of Gae Bolg that was supposed to have been lost. -->
‖

**Leif:** My sister… truly?!
But why would she command
the army of Thracia?\
<!-- lit: Elder sister {-ue}… really!? But why, something like a commander of the Thracian army? -->
**AdultFinn:** {pause 16}Travant must have taken her
and raised her as his own.
<!-- lit: [POL] Probably, Travant took her back with him and raised her as his own child. -->
{wait_press}
**Leif:** {scroll_all}
I heard Travant was heartless.
So he has a heart after all.
<!-- lit: I had heard Travant was a ruthless man, but he had a little of a human heart too, did he? -->
**AdultFinn:** {pause 16}No, I think not.
The blood of Njörun passed
from Lord Quan to Lady Altena.‖‖

Now none but Lady Altena
can wield Gae Bolg.
‖

Travant only wanted that power.
It is just like that man.
<!-- lit: [POL] No, that is probably not so. [PLN] The blood of the earth god Njörun was passed down from Quan-sama to Altena-sama.
‖ [POL] Now, the one who can use Gae Bolg is none but Altena-sama [HON].
‖ [PLN] Travant only wanted that power. [POL] It is the sort of thing that man would do. -->
‖

**Leif:** Then my sister has been
deceived, and used all this time.
Curse Travant… How cruel…‖

Finn, we’ll save my sister.
We’ll tell her the truth,
and avenge Father and Mother!\
<!-- lit: Then elder sister {-ue} has been deceived and is being used. Travant, the wretch, doing a cruel thing…
‖ Finn, let us help [HON] elder sister {-ue}. Telling her the truth, joining forces together, I want to clear the bitter regret of Father {-ue} and Mother {-ue}! -->
**AdultFinn:** {pause 16}That, only you can do,
Prince Leif.
‖‖

If her brother speaks to her,
surely Lady Altena
will open her heart.‖

I beg you, save the princess…
<!-- lit: [POL] The one who can do that is only Leif-sama, you {neutral}.
‖ If you {neutral}, her younger brother, persuade her, Altena-sama too will surely open [HON] her heart.
‖ Please, the princess, save [HON]… -->
{wait_press}

## Thracia's Orders

### Altena's Order

#### `AltenaCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Altena
{font_0}Now we retake Meath Castle.
All troops, attack the rebels!
<!-- lit: From here on, we retake Meath Castle. Entire army, attack [ARC] the rebel army! -->
{wait_press}

### Hannibal Holds the Castle

#### `HannibalDefend`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Hannibal
@right DialogueCnut
**Hannibal:** {font_0}Hm… The rebels are moving.
<!-- lit: Hm… it seems the rebel army has begun to march. -->
**Cnut:** {pause 16}Lord Hannibal,
give the order to attack!
<!-- lit: [POL] Hannibal-sama, please issue [HON] the attack order. -->
{wait_press}
**Hannibal:** {scroll_all}
No, wait. We hold the castle.
We must not fight needlessly.
<!-- lit: No, wait. Stick to the castle's defense. Needless fighting must be avoided. -->
**Cnut:** {pause 16}But, my lord, then…
<!-- lit: But, then… -->
{wait_press}
**Hannibal:** {scroll_all}
I know about my son.
…But…
…For now, we wait and watch.‖

Cnut, forgive me,
but I leave the castle to you.
<!-- lit: I understand [ARC] about my son. …But, you see, …in any case, for a while let us watch how things go.
‖ Cnut, I am sorry, but you {direct} defend the castle. -->
**Cnut:** {pause 16}Yes, my lord! As you command!
<!-- lit: Yes, sir! Just as you command [HON]! -->
{wait_press}

### The Hostage in Lutetia

#### `CoirpreHostage`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left DialogueDistler
@right Coirpre
**Distler:** {font_0}At my age,
playing nursemaid to a brat…
<!-- lit: [CAS] Even at this age, to be babysitting a brat… -->
**Coirpre:** {pause 16}Mister Distler, send me home!
Father doesn’t want to fight.
‖‖

I don’t want him
forced into fighting for me!
<!-- lit: Distler-san, give me back, please. Dad {-san} does not want to fight.
‖ I do not want him to push himself and fight for my sake! -->
‖

**Distler:** Shut up! Keep quiet!
‖

Thracia’s Shield, they call him!
Run? It makes my sides ache!
He’ll fight with us to the end!\
<!-- lit: [RUD] Noisy! Keep silent!!
‖ That fellow too is a man of war who was even called the Shield of Thracia; to think of running away now, how ridiculous [ARC]. To the end, I will have him fight together with us! -->
**Coirpre:** {pause 16}Father… I’m sorry…
<!-- lit: Dad {-san}… I'm sorry. -->
{wait_press}

## Leif and Altena

### Talk Leif-Altena: Leif Meets Altena

#### `LeifAltenaTalk1`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Leif
@right Altena
**Leif:** Please, wait! Sister!
<!-- lit: [POL] Please wait! Elder sister {-ue}!! -->
**Altena:** {pause 16}“Sister”?! …Who are you?
Why do you call me sister?
<!-- lit: "Elder sister {-ue}", you say!? …Who are you {direct}! Why do you call me elder sister! -->
{wait_press}
**Leif:** {scroll_all}
I am… Leif of Leinster.
<!-- lit: [POL] I am… Leif of Leinster. -->
**Altena:** {pause 16}Leif? I see.
So you are Leinster’s prince.
‖‖

And I am Altena,
daughter of Travant.
You are dreaming, Prince.‖
<!-- lit: Leif? I see. So you {direct} are the prince of Leinster.
‖ I am Travant's daughter, Altena. It is troublesome to have you be half asleep {idiom: talk nonsense}. -->

**Leif:** You are the daughter of Quan
and Ethlyn, my parents.
‖

Seventeen years ago,
Travant slew them both.
‖

My sister, still very small,
vanished along with Gae Bolg,
the treasure of Leinster.‖

That lance in your hand
is none other than
Leinster’s Gae Bolg.\
<!-- lit: You {neutral} are the child of my parents, Quan and Ethlyn. Seventeen years ago, those two were killed by Travant.
‖ My sister, who was young, together with Leinster's heirloom Gae Bolg, went missing.
‖ [POL] The spear you {neutral} hold in your hand, that very thing is Leinster's Gae Bolg. -->
**Altena:** {pause 16}What?!
‖‖

Then the man I called Father
killed my true father…?
No… it cannot be…‖
<!-- lit: What did you say!?
‖ Then, the person I had believed to be my father was the enemy to be avenged of my real father, you say…? Surely not… that kind of thing… -->

**Leif:** Look at me.
If you look, you will know
whether I am lying.‖

Sister, please…
<!-- lit: [POL] Please look at me. Whether what I said is a lie or not, if you look [HON], you should understand.
‖ Elder sister {-ue}, please… -->
**Altena:** {pause 16}Ngh… Why?!
Why can I not swear
that you are lying?!{wait_press}
<!-- lit: [gritted] …Why!? Why can I not flatly say your {direct} words are a lie!! -->
**Leif:** {scroll_all}
Sister…!
<!-- lit: Elder sister {-ue}…!! -->
**Altena:** {pause 16}Wait! …I will ask Father.
All else comes after that!
<!-- lit: Wait! …I will go and confirm it with Father {-ue}. Everything is after that!! -->
{wait_press}

### Talk Leif-Altena: Altena Confronts Travant

#### `LeifAltenaTalk2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Travant
@right Altena
**Travant:** {font_0}Altena, what does this mean?
Once again you abandon your men
and come running home alone!\
<!-- lit: Altena, what on earth do you mean by this? Once again, leaving your subordinates behind, to come running back alone! -->
**Altena:** {pause 16}Father! There is something
I must ask you. Is it true
that I am not your daughter?!‖‖

Am I King Quan’s daughter?!
<!-- lit: [POL] Father {-ue}! There is something I would like to ask [HON]. That I am not Father {-ue}'s daughter, is it true!?
‖ Am I King Quan's daughter! -->
‖

**Travant:** Heh… So you know at last.
Well, so be it.
I knew this day would come.‖

Yes, you are Quan’s daughter.
But what of it?
‖

It was I who raised you.
Nothing can change that.
<!-- lit: [ARC] [wry]… So you finally found out? Well, that will do. Sooner or later, I thought, a day like this would come.
‖ Certainly you {direct} are Quan's daughter. But, what of it, you say?
‖ It was this I who raised you {direct}. There will be no change in that fact. -->
**Altena:** {pause 16}…Then my true parents…
Father, it was you who…
<!-- lit: …Then my real parents, Father {-ue}, you {neutral}… -->
{wait_press}
**Travant:** {scroll_all}
Heh heh heh. Yes. Your parents,
Quan and Ethlyn: I killed them.
But what of it?‖

In war, men kill and are killed.
Weeping now does no good.
<!-- lit: [ARC] [smug] Yes. Your {direct} parents, Quan and Ethlyn, I killed. But what of it, you say?
‖ War is a thing of killing and being killed. Even if you say such a thing now, it will not [ARC] start {idiom: it is pointless}. -->
**Altena:** {pause 16}Ngh… You lied to me…
I will never forgive you!
Father! …No. Travant!{wait_press}{left}{scroll_all}
<!-- lit: [gritted] …I cannot forgive it, deceiving me… Father {-ue}! …No, Travant!! -->

{close_box}{unload_portrait}
@left Arion
Stop! Altena!
<!-- lit: Stop! Altena! -->
**Altena:** {pause 16}Brother! Do not stop me!
I will kill this man.
No one will stand in my way!{wait_press}
<!-- lit: Elder brother {-ue}! Do not stop me! I will kill this man. I will not let anyone get in the way! -->
**Arion:** {scroll_all}
That I cannot allow!
Raise your blade against Father,
and you answer to me!\
<!-- lit: That will not do! If you raise your blade against Father {-ue}, I myself will be your opponent! -->
**Altena:** {pause 16}W-wait!
I cannot fight you, Brother!
<!-- lit: W-wait! I cannot fight elder brother {-ue}!! -->
{wait_press}
**Arion:** {scroll_all}
It is too late…
Die, Altena!
<!-- lit: …It is already too late… [RUD] Die, Altena! -->
**Altena:** {pause 16}B-Brother…
<!-- lit: E-elder brother {-ue}… -->
‖‖

{close_box}{unload_portrait}
@right Travant
…Arion,
you have killed Altena?
There was no need to go so far…‖

Well, no matter.
Arion, I take the field myself.
There is no other way.‖

I trust the castle to you.
<!-- lit: [ARC] …Arion. Did you kill Altena? There was no need to go as far as that, surely…
‖ Well, it is fine. Arion, as it has come to this, I will go out. There is nothing but that now.
‖ The defense of the castle, I ask of you {direct}. -->
‖

**Arion:** Leave it to me, Father.
<!-- lit: [POL] Leave it to me [HON], Father {-ue}. -->
**Travant:** {pause 16}Keep this lance in trust.
Hear me. Guard Thracia.
<!-- lit: To you {direct}, this spear I will leave in trust. Understood? You are to protect Thracia. -->
{wait_press}
**Arion:** {scroll_all}
Father,
this is Gungnir, is it not?
‖

You are about to ride to battle.
Why give it to me now?
Surely… Father?\
<!-- lit: [POL] Father {-ue}, is this not the Gungnir spear?
‖ Now, at the moment when you are about to go forth to battle [HON], why this? Surely not… Father {-ue}? -->
**Travant:** {pause 16}Enough. I am tired.
From now on, do as you will.
You, at least, they do not hate.{wait_press}
<!-- lit: [ARC] Enough. I am tired. As for the rest, do as you {direct} like. If it is you, they {contempt; =the Liberation Army} too will not hate you. -->
**Arion:** {scroll_all}
Make a truce with them?
That I cannot do!
<!-- lit: [POL] Make a truce with them, you say? That I find hard to agree to! -->
**Travant:** {pause 16}And so I say, do as you will.
Only, let the people suffer
no more. That is my one wish.‖‖

Now farewell, Arion!
<!-- lit: [ARC] That is why I am saying do as you like. However, the people, no more, do not make suffer. That is my only wish.
‖ Then, farewell [ARC], Arion! -->
‖

{close_box}{unload_portrait}{pause 16}\
**Arion:** Father…
<!-- lit: Father {-ue}… -->
{wait_press}

## Hannibal Charges

#### `HannibalCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Hannibal
{font_0}I see.
So King Travant rides to war…
I too am a warrior. So be it…‖

All troops, charge!
Drive out the invaders!
<!-- lit: [ARC] I see. King Travant has gone forth to battle [HON], has he… I too am a man of war; now, …it cannot be helped [ARC]…
‖ Entire army, charge [ARC], drive off the invaders!! -->
{wait_press}

## Travant or Altena

### If Altena Is Dead: Travant Takes the Field

#### `TravantSpawnAltenaDead`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Travant
**Arion:** Father… Altena has…
…fallen in battle.
<!-- lit: [POL] Father {-ue}… Altena has! …died in battle [HON]. -->
**Travant:** {pause 16}I see… Well, no matter.
Arion,
now I take the field myself.‖‖

There is no other way.
I trust the castle to you.
<!-- lit: [ARC] I see… well, it is fine. Arion, as it has come to this, I will go out.
‖ There is nothing but that now. The defense of the castle, I ask of you {direct}. -->
‖

**Arion:** Leave it to me, Father.
<!-- lit: [POL] Leave it to me [HON], Father {-ue}. -->
**Travant:** {pause 16}Keep this lance in trust.
Hear me. Guard Thracia.
<!-- lit: To you {direct}, this spear I will leave in trust. Understood? You are to protect Thracia. -->
{wait_press}
**Arion:** {scroll_all}
Father,
this is Gungnir, is it not?
‖

You are about to ride to battle.
Why give it to me now?
Surely… Father?\
<!-- lit: [POL] Father {-ue}, is this not the Gungnir spear?
‖ Now, at the moment when you are about to go forth to battle [HON], why this? Surely not… Father {-ue}? -->
**Travant:** {pause 16}Enough. I am tired.
From now on, do as you will.
You, at least, they do not hate.{wait_press}
<!-- lit: [ARC] Enough. I am tired. As for the rest, do as you {direct} like. If it is you, they {contempt; =the Liberation Army} too will not hate you. -->
**Arion:** {scroll_all}
Make a truce with them?
That I cannot do!
<!-- lit: [POL] Make a truce with them, you say? That I find hard to agree to! -->
**Travant:** {pause 16}And so I say, do as you will.
Only, let the people suffer
no more. That is my one wish.‖‖

Now farewell, Arion!
<!-- lit: [ARC] That is why I am saying do as you like. However, the people, no more, do not make suffer. That is my only wish.
‖ Then, farewell [ARC], Arion! -->
‖

{close_box}{unload_portrait}{pause 16}\
**Arion:** Father…
<!-- lit: Father {-ue}… -->
{wait_press}

### Altena Returns

#### `AltenaRespawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Arion
@right Altena
**Arion:** {font_0}Altena, are you all right?!
<!-- lit: Altena, are you all right! -->
**Altena:** {pause 16}…! …B-Brother…
<!-- lit: ! …Ah, elder brother {-ue}… -->
{wait_press}
**Arion:** {scroll_all}
I am sorry.
I feigned a killing stroke
and only struck you senseless.‖

At that moment,
I had no other choice.
<!-- lit: I am sorry. I pretended to slash at you {direct}, and dealt you a body blow.
‖ At that time, there was nothing to do but that. -->
**Altena:** {pause 16}Brother… I understand.
But Father… no, King Travant?
<!-- lit: [POL] Elder brother {-ue}… I understand. But Father {-ue}… no, King Travant? -->
{wait_press}
**Arion:** {scroll_all}
He fell in battle, it seems.
He will not be coming back.
<!-- lit: It seems he died in battle [HON]. Now, he will probably not [ARC] return [HON]. -->
**Altena:** {pause 16}What? …What do you mean?
<!-- lit: [POL] Eh? …What does that mean? -->
{wait_press}
**Arion:** {scroll_all}
Better you do not ask.
You could not understand
Father’s heart…\
<!-- lit: It is better that you {direct} not [ARC] ask. As for you {direct}… Father {-ue}'s heart, you do not [ARC] understand… -->
**Altena:** {pause 16}…Brother,
what should I do now?
<!-- lit: [POL] …Elder brother {-ue}, what should I do from now on? -->
{wait_press}
**Arion:** {scroll_all}
Prince Leif must be waiting.
Go to him.
<!-- lit: Prince Leif is probably waiting. Go to him. -->
**Altena:** {pause 16}But then, Brother, you…
<!-- lit: But, in that case, elder brother {-ue}… -->
{wait_press}
**Arion:** {scroll_all}
Altena…
This too is fate.
It cannot be helped.\
<!-- lit: Altena… This too is fate. It cannot [ARC] be helped. -->
**Altena:** {pause 16}Brother, let us make a truce.
If King Travant is gone,
nothing stands in our way.‖‖

Brother, I will not fight you!
<!-- lit: [POL] Elder brother {-ue}, let us make a truce. If King Travant has died, there should surely be no obstacle any more.
‖ I do not want to fight elder brother {-ue}! -->
‖

**Arion:** If not for Father’s last words,
I would do the same…
Enough, Altena. Go!‖

Next we meet on the field,
and I will not hold back.
Be ready, Altena!\
<!-- lit: If I had not heard Father {-ue}'s last words, I too would have done so… Enough, Altena, go!
‖ The next time we meet will be the battlefield. Then I too will not hold back; be prepared, Altena! -->
**Altena:** {pause 16}Brother…
<!-- lit: Elder brother {-ue}… -->
{wait_press}

## Lutetia Seized

#### `LutetiaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph,
a child was held in the dungeon.
<!-- lit: Seliph, in the dungeon a child was held captive, it seems [SAY]. -->
‖

{pause 32}{close_box}{unload_portrait}
@left Coirpre
**Seliph:** And you are…?
…What happened to you?
<!-- lit: Who are you {familiar}? …What on earth has happened? -->
‖

**Coirpre:** I’m {child_name Coirpre},
General Hannibal’s son.
And you…?‖

Oh! Are you Lord Seliph,
of the Liberation Army?!
<!-- lit: [POL] I am [Coirpre/Charlot], General Hannibal's son. And you {neutral}…?
‖ [PLN] Ah, are you Seliph-sama of the Liberation Army!? -->
**Seliph:** {pause 16}Yes, that’s me.
So you’re General Hannibal’s son.
But why were you in a dungeon?{wait_press}
<!-- lit: Yes, that's right. You {familiar} are General Hannibal's son? But why, in something like a dungeon? -->
**Coirpre:** {scroll_all}
King Travant took me hostage.
‖

Father never wanted
to fight you, Lord Seliph.
But because of me, he had to…‖

Lord Seliph, please!
Will you take me
to my father?‖

If he knows I’m safe,
Father will stop fighting.
Please, save my father!\
<!-- lit: King Travant took me hostage.
‖ Dad {-san} did not want to fight Seliph-sama, and yet, for my sake, by force…
‖ [POL] Seliph-sama, I beg you! Please take me to where Dad {-san} is.
‖ If he knows I am safe, Dad {-san} should stop the fighting. Please save Dad {-san}!! -->
**Seliph:** {pause 16}So that’s how it was…
‖‖

All right.
Let’s hurry to General Hannibal.
There’s still time!{wait_press}
<!-- lit: So that was how it was…
‖ Understood. Let us hurry to General Hannibal's place. If it is now, we should still make it in time! -->

#### `LutetiaSeizedNoCoirpre`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, it seems
General Hannibal’s son was held
here as a hostage.\
<!-- lit: Seliph, it seems General Hannibal's son was held captive in this castle as a hostage. -->
**Seliph:** {pause 16}Then Hannibal fought us
against his will, for his child!
What a terrible thing…{wait_press}
<!-- lit: Then Hannibal, for his child's sake, with no choice, had been fighting! What a thing… -->
**OldLewyn:** {scroll_all}
And {child_name Coirpre}, they say,
heard of his father’s death
and vanished.‖

He must hate us.
…A sad affair.
<!-- lit: That [Coirpre/Charlot] too, hearing of his father's death, vanished, it is said [SAY].
‖ They probably hate us. …A pitiable thing. -->
**Seliph:** {pause 16}Ngh…
<!-- lit: [gritted] … -->
{wait_press}

## Coirpre and Hannibal

#### `CoirpreCharlot_HannibalTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Coirpre
@right Hannibal
**Coirpre:** Father, it’s me! {child_name Coirpre}!
Please, stop fighting!
‖

The Liberation Army
has already taken Lutetia!
<!-- lit: Dad {-san}, it's me, it's [Coirpre/Charlot]! Stop fighting already!
‖ The Liberation Army has already overcome Lutetia Castle! -->
**Hannibal:** {pause 16}{child_name Coirpre}?!
You… you are safe!
<!-- lit: [Coirpre/Charlot]!? You {direct}… were you safe!? -->
{wait_press}
**Coirpre:** {scroll_all}
Yes, Father. I want to join
Lord Seliph’s Liberation Army.
‖

Thracia isn’t
the Thracia it used to be.
I want to fight for everyone!\
<!-- lit: Yes, Dad {-san}. I want to join Seliph-sama's Liberation Army.
‖ Thracia is already different from the Thracia of old. I want to fight for everyone's sake! -->
**Hannibal:** {pause 16}I see… So you have grown up.
Very well, {child_name Coirpre}.
I too will fight for Lord Seliph.{wait_press}
<!-- lit: I see… you {direct} too have become an adult. Understood, [Coirpre/Charlot]. I too will fight together with Seliph-sama. -->
**Coirpre:** {scroll_all}
Yes, Father!
We’ll free Thracia, and then
face the Empire together!{wait_press}
<!-- lit: Yes, Dad {-san}! Liberating Thracia, everyone together, we will stand up against the Empire! -->

## Cappadocia Seized: Hannibal, Not Recruited

#### `HannibalNotRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, it seems General Hannibal
fought us only because
his child was held hostage.\
<!-- lit: Seliph, it seems General Hannibal, his child having been taken hostage, fought us with no choice. -->
**Seliph:** {pause 16}So that’s how it was…
I did what can’t be undone…
…Forgive me, General Hannibal.{wait_press}
<!-- lit: So that was how it was… I, an irreparable mistake… [POL] Please forgive me, General Hannibal. -->

## Galatia: Judah and Musar

#### `UnusedJudahCappadociaSeizedResponse`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Judah1
{font_0}Cappadocia has fallen?!
Hmph! Thracian cowards!
‖

No help for it. Man the walls.
Until our homeland sends aid,
hold this castle to the death!{wait_press}
<!-- lit: Cappadocia fell into the enemy's hands, you say!? [scornful] Are the Thracian lot nothing but cowards!
‖ It cannot be helped [ARC]; firm up the castle's defense. Until reinforcements from the home country come, hold this castle to the death! -->

#### `UnusedMusarCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right DialogueMusar
{font_0}So this is Thracia.
…Hmph. What a barren waste.
‖

Well, no matter.
The rebels run loose no longer.
All troops, charge!‖

Whoever takes an enemy’s head
gets the Emperor’s reward.
Don’t waste this chance!{wait_press}
<!-- lit: So this is Thracia. …[wry] What an outrageous wasteland.
‖ Well, fine. We cannot leave the rebel army alone any longer. Entire army, we charge!
‖ To whoever takes an enemy's head, a reward can be received [HON] from the Emperor. Do not waste this chance! -->

## Seliph and Altena

#### `SeliphAltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Altena
@right Seliph
**Altena:** {font_0}Lord Seliph,
I am Altena, daughter
of Quan of Leinster.‖

My brother, Prince Leif,
has told me the truth.
I can fight you no longer.‖

Please, let me join
the Liberation Army.\
<!-- lit: [POL] Seliph-sama, I am Altena, daughter of Quan of Leinster.
‖ Having been told the truth by my younger brother Prince Leif, I have become unable to fight you {neutral} all any more. Please include me [HON] as one of the members of the Liberation Army. -->
**Seliph:** {pause 16}{font_0}Princess Altena?!
Ah, so you are
Prince Leif’s sister!‖‖

He told me of you,
and I have waited. Thank you.
The prince will be so glad.‖

You have chosen well.
<!-- lit: [POL] Princess Altena!? Ah, you {neutral} are Prince Leif's elder sister {-ue}, I see!
‖ I heard the story from him and have been waiting. [PLN] Thank you; [POL] the prince too will surely be glad.
‖ You decided well [HON]. -->
‖

**Altena:** {font_0}…I can hardly believe it yet.
But in Prince Leif’s eyes
I understood everything.‖

Those eyes were my father’s,
so gentle…
‖

And my girlhood, held
in my mother’s arms,
came back to me, clear as day.\
<!-- lit: [POL] …It is such that I still cannot believe it. But when I saw Prince Leif's eyes, I realized everything.
‖ [PLN] That was the gaze of my father, who was gentle…
‖ [POL] And the memories of when I was a girl, held in my mother's arms, came back clearly. -->
**Seliph:** {pause 16}{font_0}But what could King Travant
have meant by it?
‖‖

He killed your parents,
and took you, a little child,
home to his own country…‖
<!-- lit: [POL] But what on earth did King Travant intend?
‖ Even while having killed your [HON] parents, to bring home to his country you {neutral}, who were still young… -->

**Altena:** To my brother, it seems,
he said he wanted Gae Bolg
for his own ends.‖

And that was why I…
<!-- lit: [POL] To my elder brother, that he wanted to use the Gae Bolg spear for himself, he had said, it seems [SAY].
‖ For that, me… -->
**Seliph:** {pause 16}He was only using you?
<!-- lit: Only used you, you say? -->
{wait_press}
**Altena:** {scroll_all}
{font_0}That… I do not know.
Travant is a fearful man,
but I believed him my father…\
<!-- lit: [POL] That… I too do not know. Travant is a fearsome man, but I believed him to be my father… -->
**Seliph:** {pause 16}{font_0}King Travant…
I cannot understand the man.
<!-- lit: [POL] King Travant… he is a person one does not understand well, isn't he. -->
{wait_press}
**Altena:** {scroll_all}
{font_0}Lord Seliph, I have one request.
Arion… Prince Arion, at least…
please, spare his life.\
<!-- lit: [POL] Seliph-sama, I have a request. Arion… only Prince Arion, I would like him to be saved. -->
**Seliph:** {pause 16}{font_0}Yes. I hear he is a fine man.
I have no wish to fight him.
But will he listen?{wait_press}
<!-- lit: [POL] Yes, I have heard the prince is an admirable person. I too do not want to fight. But will he listen, I wonder? -->
**Altena:** {scroll_all}
I will try to reach him again.
So give me a little more time!
<!-- lit: [POL] I will try to persuade him once more. So, please give me just a little more time! -->
{wait_press}

## Galatia Seized

#### `GalatiaSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}Lewyn,
does Arion still mean to fight?
<!-- lit: Lewyn, does Arion still intend to fight? -->
**OldLewyn:** {pause 16}We have sent envoys of truce
time and again.
He will not listen.‖‖

He means to fight to the last,
for the pride of a dragon knight.
‖

Arion of Thracia…
I thought him wiser than that…
‖

Seliph, there is no help for it.
Only the last battle remains.
<!-- lit: We sent envoys of truce many times, but he does not lend an ear.
‖ On his dragon knight's pride, he will fight to the end, it is said [SAY].
‖ Arion of Thracia, I thought he was a somewhat wiser man, but…
‖ Seliph, now it cannot [ARC] be helped. There is only the final decisive battle. -->
‖

**Seliph:** Ngh… Why?
Why must it come to this?
Why must we fight…{wait_press}
<!-- lit: [gritted] …Why? Why, going as far as that, must one fight… -->

#### `GalatiaSeizedAltenaRecruited`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_text dialogueChapter09GalatiaSeized}{scroll}

{font_0}Arion!
Can you not see
Altena’s sorrow?!{wait_press}
<!-- lit: Arion! Do you {neutral} not understand Altena's sorrow!! -->

## Thracia Mobilizes

#### `ThraciaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Arion
The enemy has reached Galatia.
Good. Begin “Three Dragons.”
Throw in every dragon knight.‖

This is our last chance.
Thracia’s fate
rides on this one battle!{wait_press}
<!-- lit: So the enemy has at last reached Galatia. Good, I will carry out the "Three Dragons" operation. Commit [ARC] all of the dragon knight order that we had been holding.
‖ This is the last chance. Thracia's fate will be decided by this one battle! -->

## Arion Charges

#### `ArionCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Arion
So they come… Good, then.
Victory, or death…
That depends on how you fight!‖

All troops, charge!
<!-- lit: So you have come… good, let us go! Victory, or else death… That depends on how you {direct} all fight!
‖ Entire army, charge [ARC] into the enemy!! -->
{wait_press}

## Death Arion: Julius

#### `ArionDied`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Julius
{font_0}Arion,
I will not let you die yet…
Come to me… Ha ha ha…{wait_press}
<!-- lit: Arion, I cannot [ARC] let you die yet… Come to my side… Hahaha… -->

## Thracia Seized: Julius

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Seliph
@right OldLewyn
**Seliph:** {font_0}Lewyn,
is it true
that Arion has vanished?\
<!-- lit: Lewyn, that Arion has vanished, as they say, is that true? -->
**OldLewyn:** {pause 16}It is.
Prince Julius was seen there.
He saved Arion and took him.{wait_press}
<!-- lit: Yes. There is one who saw the figure of Imperial Prince Julius. It seems he rescued him and carried him off. -->
**Seliph:** {scroll_all}
Julius? Emperor Arvis’s son?
<!-- lit: Imperial Prince Julius? Emperor Arvis's child? -->
**OldLewyn:** {pause 16}Yes. Your half brother.
<!-- lit: Yes, and he counts as your {direct} younger half-brother by a different father. -->
{wait_press}
**Seliph:** {scroll_all}
Then his mother is my mother…
<!-- lit: The mother is the same as mine… -->
**OldLewyn:** {pause 16}Yes… the Princess Deirdre.
From her, Prince Julius gained
the power of a shaman.‖‖

So the staves of Return
and Recover obey his will.
‖

But that is not all…
Prince Julius’s true power is…
<!-- lit: Yes… Imperial Princess Deirdre-sama. Imperial Prince Julius inherited from his mother the power as a shaman.
‖ That is why, Return and Recover too, are as he wishes.
‖ But that is not all… Imperial Prince Julius's true power is… -->
‖

**Seliph:** What…?
<!-- lit: Eh…? -->
**OldLewyn:** {pause 16}…the dark god, Loptyr…
<!-- lit: …The dark god Loptyr… -->
{wait_press}

## Talks

### Talk Asaello-Daisy

#### `AsaelloDaisyTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Asaello
@right Daisy
**Asaello:** {font_0}Hey, Daisy!
Are you still stealing?!
<!-- lit: Hey, Daisy! You {direct}, are you still committing theft! -->
**Daisy:** {pause 16}{font_0}Yep. A little, now and then.
<!-- lit: [CAS] Yes, once in a while, just a tiny bit. -->
{wait_press}
**Asaello:** {scroll_all}
{font_0}Knock it off.
Enemy or not,
I don’t like it.\
<!-- lit: Enough of that. No matter how much you say it is stealing from the enemy, I do not like it. -->
**Daisy:** {pause 16}{font_0}Well, it’s not like
I enjoy it either!
‖‖

But the army has to eat!
What else can I do?
<!-- lit: [CAS] I too, it's not that I'm doing it because I like it. {feminine}
‖ But, you know, considering the Liberation Army's kitchen {idiom: finances}, it can't be helped, right! -->
‖

**Asaello:** {font_0}Still…
<!-- lit: [CAS] But, you know… -->
**Daisy:** {pause 16}{font_0}Besides, I send money home
to the kids back in Connacht.
It’s hard for me too, you know.{wait_press}
<!-- lit: [CAS] Besides, to the children left behind in Connacht too, I have to send money, and I too have it hard. {feminine} -->
**Asaello:** {scroll_all}
{font_0}Yeah… that’s true…
I wonder how they’re doing.
<!-- lit: [CAS] Yes, that is so… Those guys, I wonder if they are doing well. -->
**Daisy:** {pause 16}{font_0}So you help out too, Asaello!
If you win at the arena,
don’t go wasting it!{wait_press}
<!-- lit: Asaello, you too cooperate, will you? Even when you earn prize money in the arena, do not go wasting it! -->
**Asaello:** {scroll_all}
{font_0}Ack… Me and my big mouth…
<!-- lit: [dismayed] Was this a bush-snake {idiom: stirred up trouble for myself}, I wonder… -->
{wait_press}

### Talk Charlot-Hannibal: Adjacent

#### `CharlotHannibalAdjacent`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Hannibal
@right Charlot
**Hannibal:** {font_0}Charlot…
<!-- lit: Charlot… -->
**Charlot:** {pause 16}{font_0}Huh? Oh, Father, what is it?
<!-- lit: Eh? Ah, Dad {-san}, what's wrong? -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}I am sorry for what happened.
You suffered so, for my sake…
‖

Perhaps an ordinary home
would have served you better
than an old soldier like me…\
<!-- lit: The other day I did something I am sorry for, didn't I, putting you through a harsh experience for my sake…
‖ Rather than being raised by the likes of me, a military man, being raised in an ordinary home may have been better for you {direct}… -->
**Charlot:** {pause 16}Father! That’s not true!
My life is full right now.
‖‖

I get to use my strength
for the sake of peace.
What could be better?‖
<!-- lit: Dad {-san}! That is not so! I am very fulfilled right now.
‖ Because, for the sake of peace, I can put my power to use. There is no happiness like this! -->

**Hannibal:** {font_0}I see…
<!-- lit: Is that so… -->
**Charlot:** {pause 16}{font_0}And you know what?
<!-- lit: And besides, you know. -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}…Hm?
<!-- lit: …Hm? -->
**Charlot:** {pause 16}{font_0}I’m proud of you, Father.
‖‖

All Cappadocia loves you,
and you took me in, an orphan,
and raised me.‖
<!-- lit: [CAS] I am proud of Dad {-san}.
‖ You are admired by the people of Cappadocia, and besides, it is because you raised me, an orphan. -->

**Hannibal:** {font_0}I see… Thank you.
You have grown up so well…
‖

Ah, yes. Take this staff.
It slept deep in the castle,
but you can use it, I think.\
<!-- lit: I see… Thank you, you grew up splendidly for me…
‖ That's right, I was going to hand you {direct} this staff. It was sleeping in the depths of the castle, but if it is you {direct}, you can probably use it. -->
**Charlot:** {pause 16}{font_0}Wow, what an amazing staff!
Thanks, Father.
<!-- lit: [CAS] Wow, it's an amazing staff somehow. Thank you, Dad {-san}. -->
{wait_press}

### Talk Febal-Patty

#### `FebalPattyTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Febal
@right Patty
**Febal:** {font_0}Hey, Patty!
Are you still stealing?!
<!-- lit: Hey, Patty! You {direct}, are you still committing theft! -->
**Patty:** {pause 16}{font_0}Yep. A little, now and then.
<!-- lit: [CAS] Yes, once in a while, just a tiny bit. -->
{wait_press}
**Febal:** {scroll_all}
{font_0}Knock it off.
Enemy or not,
I don’t like it.\
<!-- lit: Enough of that. No matter how much you say it is stealing from the enemy, I do not like it. -->
**Patty:** {pause 16}{font_0}Well, it’s not like
I enjoy it either!
‖‖

But the army’s larder is bare!
What else can I do?
<!-- lit: [CAS] I too, it's not that I'm doing it because I like it. {feminine}
‖ But, you know, thinking of the Liberation Army's kitchen {idiom: finances}, it can't be helped, right! -->
‖

**Febal:** {font_0}Still…
Some folk laugh at it, saying,
“Pirate’s brat. Figures.”‖

I flattened them, of course…
<!-- lit: [CAS] But, you know… There are even guys who say things like "A pirate's child is a thief after all, huh" and find it amusing.
‖ Of course I knocked them flying, though… -->
**Patty:** {pause 16}Let them talk if they want to.
{play_sfx2b $E1}I don’t care.
{wait_press}{play_song $5B}{scroll_all}

Our mother, see, was a warrior
of Ullr the Crusader’s blood!
‖

When Lewyn told me the story,
I was so happy I cried.
<!-- lit: [CAS] Those who want to say it, just let them say it. {feminine} I don't mind.
‖ Because our Mom {-san} was a warrior of the blood of holy warrior Ullr, you know. When I heard that story from Lewyn-san, I was so happy tears came out. -->
‖

**Febal:** {font_0}Yeah, me too…
We were orphans, see,
and we always lived so rough.‖

I never dreamed Mother
was anyone so noble.
Patty, do you remember her?\
<!-- lit: Yes, me too, you know… Because we were orphans, and had been living miserably all along,
‖ I never thought Mom {-san} was such a noble person. Patty, do you remember Mom {-san}? -->
**Patty:** {pause 16}{font_0}Nope, not at all…
Do you, big brother?
<!-- lit: No, not at all… How about big brother {-chan}? -->
{wait_press}
**Febal:** {scroll_all}
Me… a little…
She was pretty… and gentle…
<!-- lit: I… just a little… She was very beautiful, you know… a gentle person… -->
**Patty:** {pause 16}{font_0}So, Mother…
did Mother Brigid die?
<!-- lit: [CAS] So Mom {-san}… did Mom {-san} Brigid die? -->
{wait_press}
**Febal:** {scroll_all}
{font_0}I don’t know.
Patty, when this war is over,
let’s go look, the two of us.‖

For Mother Brigid… and…
for our father, whose name
we don’t even know…{wait_press}
<!-- lit: That I do not know. Patty, when this war is over, let us go searching, the two of us.
‖ Mom {-san} Brigid… and… Dad {-san}, whose name we still do not even know… -->

### Talk Finn-Altena

#### `FinnAltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left AdultFinn
@right Altena
**AdultFinn:** {font_0}Lady Altena,
I am Finn, a knight of Leinster.
I hope you will remember me.\
<!-- lit: [POL] Altena-sama. I am called [HON] Finn, a knight of Leinster. Please be acquainted [HON] with me. -->
**Altena:** {pause 16}{font_0}So you are Sir Finn.
Leif has told me of you.
‖‖

You guarded my brother
all these years.
You have my thanks.‖
<!-- lit: [POL] You {neutral} are Finn-dono, I see. I have heard about you from Leif.
‖ [PLN] Thank you for protecting my younger brother until now. [POL] I offer thanks. -->

**AdultFinn:** {font_0}No, Lady Altena…
It is I who must beg pardon.
‖

I never knew you were alive.
You were just over the border,
and I could not save you.‖

Now I have only regret…
<!-- lit: [POL] No, Altena-sama… I, to you {neutral}, must [ARC] apologize.
‖ [PLN] Not knowing, never imagining, that you were alive [HON], while being in the neighboring country, I was not even able to rescue you.
‖ [POL] Now I can only be unable to help regretting… -->
**Altena:** {pause 16}{font_0}Sir Finn…
Are you weeping…?
Why…{wait_press}
<!-- lit: [POL] Finn-dono… Are you weeping [HON]…? Why…? -->
**AdultFinn:** {scroll_all}
{font_0}This is…
Forgive me. You should not
have seen me so…\
<!-- lit: [POL] This is… I have let you see [HON] an unsightly state. I am sorry… -->
**Altena:** {pause 16}{font_0}I remember… faintly… Finn…
I loved you so…
I was forever clinging to you…‖‖

Was I not, Sir Finn…
<!-- lit: [POL] Faintly… there is a memory… Finn… I loved you {neutral} very much… [PLN] I did nothing but lean on you {neutral}…
‖ [POL] That is so, Finn-dono… -->
‖

**AdultFinn:** {font_0}Lady Altena, I…
<!-- lit: [POL] Altena-sama, I… -->
{wait_press}

### Talk Hannibal-Altena

#### `HannibalAltenaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Hannibal
@right Altena
**Hannibal:** {font_0}Ah, Lady Altena.
I have heard your story.
A cruel fate, yours as well.\
<!-- lit: [POL] Why, Altena-sama, I have heard [HON] the story. [PLN] You {neutral} too, it is a pitiable [HON] matter. -->
**Altena:** {pause 16}{font_0}General Hannibal…
So you too have joined
the Liberation Army.‖‖

I am glad…
Were you my enemy too,
I could not fight.‖
<!-- lit: [POL] General Hannibal… The general too is cooperating [HON] with the Liberation Army, I see.
‖ I am glad… If I made even you {neutral} an enemy, I could not fight. -->

**Hannibal:** {font_0}Hm. And Lord Arion,
what of him?
<!-- lit: Yes, and so Arion-dono, what did he do [HON]? -->
**Altena:** {pause 16}My brother… no, Arion
will not listen to me.
General, will you speak to him?{wait_press}
<!-- lit: [POL] My elder brother… no, Arion, does not try to lend an ear to what I say. If possible, I would like the general to persuade him. -->
**Hannibal:** {scroll_all}
If you cannot move him,
Princess, no one can.
‖

Lord Arion
means to die a warrior.
You must let him go.\
<!-- lit: If it is impossible even when the princess {hime} speaks, there is no other way [ARC].
‖ Arion-dono probably wants to die as a man of war; now, the thing to do is give up. -->
**Altena:** {pause 16}{font_0}But, General Hannibal!
<!-- lit: But General Hannibal! -->
{wait_press}
**Hannibal:** {scroll_all}
{font_0}I know how you feel…
But that is how men are.
‖

Lord Arion would not have you
see him brought low.‖

Try to understand him…
Princess Altena.{wait_press}
<!-- lit: I understand the feeling… But, you see, a man is that sort of thing.
‖ Arion-dono probably does not want to show the princess {hime} an unsightly figure; understanding him is what to do… Princess {hime} Altena. -->

### Talk Julia-Seliph

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}Lord Seliph, are you hurt?
<!-- lit: [POL] Seliph-sama, is there no injury [HON]? -->
**Seliph:** {pause 16}{font_0}No, I’m fine.
You be careful too, Julia.
<!-- lit: Yes, I am all right. Julia is the one who should take care. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}Lord Seliph…
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{font_0}Hm? What is it?
<!-- lit: Hm? What is the matter? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}No… It is nothing…
<!-- lit: [POL] No, it is nothing… -->
**Seliph:** {pause 16}You’re not yourself today.
Is something on your mind?
<!-- lit: Today, Julia is a little strange. Is there something or other on your mind? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}…I feel uneasy…
As if we will be parted,
and I will never see you again.‖

I am… afraid…
<!-- lit: [POL] …Somehow I am uneasy… I have a feeling that I will be separated from Seliph-sama and never be able to meet again.
‖ I… am scared… -->
**Seliph:** {pause 16}It’s all right, Julia.
‖‖

I told you before, didn’t I?
I’ll protect you. I’ve decided.
So please, trust me.‖
<!-- lit: It is all right, Julia.
‖ I said it before too, didn't I? I will protect Julia; that is what I decided. So I want you to believe me. -->

**Julia:** {font_0}Yes… I trust you…
I am sorry, Lord Seliph…
I am always troubling you…\
<!-- lit: [POL] Yes… I believe you… I am sorry, Seliph-sama… I am always only troubling you. -->
**Seliph:** {pause 16}You’re tired from the journey.
‖‖

When this battle is over,
we’ll go to the free city,
Miletos, and rest a while.‖

Oh, I know!
Let’s go shopping, just us two.
I’ll buy you anything you like.‖

But nothing too expensive.
Lewyn would scold me.
<!-- lit: From the long journey, your tiredness has come out.
‖ Once this battle ends, we will go to the free city of Miletos, so you should rest there for a while.
‖ Ah, that's right! Shall the two of us go shopping in town? I will buy whatever Julia likes for you.
‖ But things that are too expensive are no good, because Lewyn will scold us. -->
‖

**Julia:** {font_0}Oh, Lord Seliph…
But I am glad… Thank you…
<!-- lit: [CAS] Honestly, Seliph-sama… But I am happy… thank you… -->
**Seliph:** {pause 16}{font_0}You smiled at last. Good.
<!-- lit: You finally smiled for me, didn't you? I am glad. -->
{wait_press}
**Julia:** {scroll_all}
{font_0}Lord Seliph,
close your eyes a moment…
<!-- lit: Seliph-sama, close your eyes for just a little while… -->
**Seliph:** {pause 16}{font_0}Hm? …What is it…?
<!-- lit: Hm? …What is the matter…? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}I will cast the Ochain on you,
a ward against spells.
<!-- lit: [POL] I will cast on Seliph-sama the incantation of the Ochain, which raises magic defense. -->
**Seliph:** {pause 16}{font_0}What?! But won’t that spell
put you in danger, Julia?
<!-- lit: Eh?! But if you use that incantation, isn't Julia in danger? -->
{wait_press}
**Julia:** {scroll_all}
It is all right…
Allow me one last selfish wish,
and do as I ask.
<!-- lit: [POL] It is all right… Thinking of it as my last selfish wish, please do as I say. -->
**Seliph:** {pause 16}{font_0}Julia…
<!-- lit: Julia… -->
{wait_press}
**Julia:** {scroll_all}
{font_0}Lord Seliph,
may Heaven keep you…
<!-- lit: [POL] Upon Seliph-sama, please, may there be god's protection [HON]… -->
{wait_press}

### Talk Laylea-Charlot

#### `LayleaCharlotTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Laylea
@right Charlot
**Laylea:** {font_0}So you’re Charlot, I hear.
<!-- lit: [CAS] You {neutral} are called Charlot [SAY], aren't you? -->
**Charlot:** {pause 16}{font_0}Huh… And who are you?
<!-- lit: Eh… and elder sister {-san}? -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}I’m Laylea.
Have you never seen a dancer?
<!-- lit: [CAS] I am Laylea. Charlot, have you never seen a dancer? {feminine} -->
**Charlot:** {pause 16}{font_0}No… I’ve never…
<!-- lit: Yeah… I haven't yet… -->
{wait_press}
**Laylea:** {scroll_all}
{font_0}Hee hee.
Come see me when you’re free.
I’ll dance for you.\
<!-- lit: [CAS] [amused] Come [HON] again when you have free time or something, all right? Because I will show you my dance. -->
**Charlot:** {pause 16}{font_0}O-okay…
<!-- lit: Y-yeah… -->
{wait_press}

### Talk Lene-Coirpre

#### `LeneCoirpreTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lene
@right Coirpre
**Lene:** {font_0}You’re Coirpre, aren’t you?
<!-- lit: [POL] You {neutral} are Coirpre, aren't you? -->
**Coirpre:** {pause 16}{font_0}Oh, uh, y-yeah…
<!-- lit: Ah, y-yeah… -->
{wait_press}
**Lene:** {scroll_all}
{font_0}I hear you’re an orphan too.
Do you remember being little?
<!-- lit: [CAS] Coirpre is an orphan too [SAY], right? Do you have no memories of when you were little? {feminine} -->
**Coirpre:** {pause 16}{font_0}No, nothing at all.
Father took me in at Dahna
when I was a baby, he says…{wait_press}
<!-- lit: [CAS] Yeah, none at all. When Dad {-san} picked me up in the town of Dahna, I was still a baby [SAY]… -->
**Lene:** {scroll_all}
{font_0}At Dahna? You too?!
<!-- lit: You {neutral} too, in Dahna?! -->
**Coirpre:** {pause 16}{font_0}Do you know Dahna, Miss Lene?
<!-- lit: Does Lene-san know Dahna? -->
{wait_press}
**Lene:** {scroll_all}
{font_0}I grew up in the convent there.
‖

When I was two or so,
a young woman, a dancer,
left me there, they told me.‖

I became a dancer, you see,
‖

because I thought someday,
that way, I might find
my mother.‖

So, it’s a little embarrassing,
but I taught myself.
<!-- lit: I grew up in the abbey of that town.
‖ When I was about two, I think, [CAS] a young woman who seemed to be a dancer left me at the abbey and went away [SAY].
‖ [PLN] The reason I became a dancer, you see,
‖ is because I thought that someday I might be able to meet Mother {-sama}.
‖ So, though it is embarrassing, I learned it on my own. {feminine} -->
**Coirpre:** {pause 16}{font_0}Wow… you’re really something.
I guess I had you wrong.
<!-- lit: [CAS] Hmm, Lene-san is admirable, aren't you? It seems I had a bit of a misunderstanding. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}You don’t like dancers, do you?
<!-- lit: Coirpre, you dislike dancers, don't you? {feminine} -->
**Coirpre:** {pause 16}{font_0}No, I didn’t.
But I like you, Miss Lene.
<!-- lit: Yeah, I disliked them. But Lene-san, I like. -->
{wait_press}
**Lene:** {scroll_all}
{font_0}Hee hee. Thanks, Coirpre.
<!-- lit: [CAS] [amused] Thanks, Coirpre. -->
{wait_press}

### Talk Patty-Coirpre

#### `PattyDaisy_CoirpreCharlotTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Patty
@right Coirpre
**Patty:** {font_0}Hmm, so you’re {child_name Coirpre}?
‖

Hannibal’s son, they said.
I figured you’d be somebody.
But you’re just a kid…\
<!-- lit: [CAS] Hmm, you {blunt} are [Coirpre/Charlot]?
‖ Because they say you are General Hannibal's child, I wondered what kind of amazing person you would be, and—what, just a child… -->
**Coirpre:** {pause 16}{font_0}You’re a kid too.
<!-- lit: You {familiar} are a child yourself, aren't you? -->
{wait_press}
**Patty:** {scroll_all}
{font_0}Well! How rude!
You think I look like a kid?
<!-- lit: [CAS] Oh, how rude! Are you even saying I look like a child? {feminine} -->
**Coirpre:** {pause 16}{font_0}Yeah, you do.
<!-- lit: Yeah, you look like one. -->
{wait_press}
**Patty:** {scroll_all}
{font_0}Ngh… You’re not cute at all!
<!-- lit: [CAS] [embarrassed] …You {blunt}… are not cute! -->
{wait_press}

### Talk Seliph-Hannibal

#### `SeliphHannibalTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Hannibal
**Seliph:** {font_0}You are General Hannibal.
We fought a needless battle.
I ask your pardon.\
<!-- lit: [POL] You are General Hannibal, aren't you? We have fought a worthless [ARC] battle. I apologize [HON]. -->
**Hannibal:** {pause 16}{font_0}Lord Seliph…
I hear you saved my son.
It is I who must ask pardon…{wait_press}
<!-- lit: Seliph-dono, is it… So you saved my son [SAY]. It is I [ARC] who must apologize [ARC]… -->
**Seliph:** {scroll_all}
General, men call you
the Shield of Thracia.
You are a man of honor.‖

To force you to fight
by taking a hostage…
King Travant’s ways are base.\
<!-- lit: [POL] General, you are an honorable man of war, even called the Shield of Thracia.
‖ And yet, to go so far as to take a hostage to make you fight… King Travant's way of doing things is too base. -->
**Hannibal:** {pause 16}{font_0}He too deserves pity.
He has betrayed so many
that he can trust no one now.‖‖

But no man’s heart
will follow a king like that…
<!-- lit: That man too is pitiable. Because he has kept betraying people, he became unable to trust anyone.
‖ However, like that, people's hearts will not follow [ARC] him… -->
‖

**Seliph:** General, we are young.
Please, guide us.
We need your strength.\
<!-- lit: [POL] General, please guide [HON] us who are young. We need the General's strength. -->
**Hannibal:** {pause 16}{font_0}Hm. If an old man will serve,
my strength is yours.
Lord Seliph, I am in your hands.{wait_press}
<!-- lit: Yes, if an old man like me [ARC] will do, I shall lend my strength. Seliph-dono, I am counting on you. -->

## Events

### Hawk Visits Lutetia

#### `HawkLutetiaVisit`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left CivilianYoungMan
@right Hawk
**CivilianYoungMan:** {font_0}Heh heh heh…♥
<!-- lit: [cheeky]… ♥ -->
**Hawk:** {pause 16}…?
<!-- lit: …? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}The other day, under the tree
in the square, a girl said
she loved me…‖

I want to share
this happy feeling with you, too.
<!-- lit: [CAS] The other day, under the tree in the plaza, a girl confessed to me {rustic}, you see…
‖ With you {blunt} too, I want to share this happy {loanword} feeling. -->
**Hawk:** {pause 16}{font_0}…
<!-- lit: … -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Hey! You’re with
the Liberation Army, right?‖

Have our village’s secret book,
and a potion besides!\
<!-- lit: [CAS] That's right! You {blunt} are someone from the Liberation Army, aren't you? I will give you the book of secrets and medicine handed down in the village! -->
**Hawk:** {pause 16}{font_0}Th-thanks…
<!-- lit: Th-thanks… -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
Love’s a wonderful thing…
You go fall in love too.
<!-- lit: [CAS] Love is nice, isn't it… You {blunt} fall in love too. -->
{wait_press}

## Villages and Civilians

### Village 1

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}These villages once belonged
to the royal house of Leinster,
and we lived in peace.‖

But after the last war,
the Thracian army took them.
<!-- lit: [POL] The villages around here originally lived [HON] in peace as territory of the Leinster royal house.
‖ However, after the previous battle, we ended up being occupied by the Thracia army. -->
{wait_press}

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldWoman
{font_0}King Travant is a cold man,
but Arion and Altena
are such kind children.‖

Those two have been close
since they were little.
I pray no harm comes of it…{wait_press}
<!-- lit: [ARC] King Travant is a ruthless man, but Prince Arion and Princess Altena are very gentle children.
‖ The two have been close since they were young, you see; it would be good if nothing unfortunate happens, but… -->

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}General Hannibal of Cappadocia
is one of Thracia’s two
greatest generals, you know.‖

He’s fought since he was a boy,
so he never married. But years
ago he took in an orphan,‖

and raised him like his own son.
He’s a truly kind man.
<!-- lit: General Hannibal of Cappadocia is a renowned general vying for first or second even in Thracia, you see.
‖ Because he was running about battlefields from when he was young, he has not married, but ten-odd years ago he saved an orphan, you see,
‖ and has raised him like his own child. He is truly a gentle person [HON]. -->
{wait_press}

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}General Distler of Lutetia?
He’s King Travant’s lapdog.
‖

All swagger, no strength.
A real swine!
<!-- lit: General Distler of Lutetia is King Travant's waist-pouch {idiom: hanger-on}.
‖ [RUD] Even though he has no ability, he acts all high and mighty—a completely nasty {emphatic} bastard! -->
{wait_press}

### Village 4: Special

#### `Village4Special`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Shannan
{right}{open_box}{load_unit1_portrait}\
**Shannan:** Beautiful…
<!-- lit: Beautiful… -->
{right}{pause 16}Huh…?
<!-- lit: Eh…? -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}Oh, forgive me.
I am, in fact,
Prince Shannan of Isaach.‖

You are so very beautiful,
I could not help but speak.
‖

Now, if you are free,
might I take you to dinner?
I know a charming little place…{right}{pause 16}{font_0}…
<!-- lit: Ah, excuse me. Actually, I am one called Prince Shannan of Isaach;
‖ because you {neutral} are so exceedingly beautiful, I could not help calling out to you.
‖ By the way, if you do not mind, how about dinner {loanword} or something together [HON]? I know a place with good food, but… -->
<!-- lit: … -->
{wait_press}
**Shannan:** {scroll_all}
{font_0}What is it?
Shy, now that you know
I am Prince Shannan?‖

Never fear. Believe it or not,
I adore the common folk.
<!-- lit: [POL] What is the matter? [PLN] Learning that I am Prince Shannan, have you stiffened up [HON], I wonder?
‖ It is all right, because even though I look like this, I value contact with ordinary folk. -->
{right}{pause 16}{font_0}…So… it’s you…
Then show me Balmung.
I’ve always wanted to see it.{wait_press}
<!-- lit: [CAS] …So… you {neutral} are… Then show me Balmung! I have wanted to see it once. {feminine} -->
**Shannan:** {scroll_all}
{font_0}Wh-what? B-Balmung?
Ah, yes, Balmung…
‖

Th-this is it…
A shield, with a dragon on it…
‖

Never mind that. How about it?
Dinner?
<!-- lit: [CAS] Eh! B-Balmung? Ah, Balmung, right…
‖ Th-this here… it is a shield with a dragon carved on it…
‖ Aside from that, how about it? Dinner {loanword}, that is. -->
{right}{pause 16}{font_0}You idiot!
Balmung isn’t a shield!
‖‖

And Lord Shannan is
much more dashing than you!
<!-- lit: [CAS] You fool! Balmung is not some shield!
‖ Besides, Shannan-sama is a much more wonderful person [HON]! {feminine} -->
‖

**Shannan:** {font_0}D-don’t tell me you’re…
a Liberation Army fighter?!
‖

S-sorry! I just say
I’m Lord Shannan, and the girls
fall right into my arms.‖

Take the shield and let me go!
<!-- lit: [CAS] N-no way, you {direct}… a warrior of the Liberation Army?!
‖ S-sorry! Because when I used Shannan-sama's name, girls fell in one shot {slang}, you see.
‖ I will give you this shield, so let me off! -->
{pause 30}{scroll}

{close_box}{unload_portrait}{right}{font_0}Honestly, what a man!
Well, never mind.
It’ll help my Def, anyway…{wait_press}
<!-- lit: Honestly, what a person! Still, well, it is fine. If it is a shield, it will help my defense anyway… {feminine} -->

### Village 5: If Musar Lives

#### `Village5MusarAlive`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Word is, the Empire’s
sending reinforcements.
‖

Their leader’s Musar,
a knight of Silesse.
The rebels killed his father.‖

He hates you people,
so watch yourselves.
<!-- lit: [CAS] I heard it by rumor, but reinforcements are coming from the Empire [SAY].
‖ The commander is a knight of Silesse called Musar, and his father was killed by the rebel army [SAY].
‖ Because it seems he hates you {blunt} all, be careful. -->
{wait_press}

### Village 5: If Musar Is Dead

#### `Village5MusarDead`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Whoa, you lot are something!
You beat the reinforcements
the Empire sent?{wait_press}
<!-- lit: [CAS] Whoa, you {blunt} lot are amazing. Did you beat the reinforcements that came from the Empire? -->

### Village (Barrier Ring)

#### `VillageBarrierRing`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Is it true, what they say?
A priest of the dark cult
has come to Galatia?‖

I understand King Travant’s
reasons, in part, and yet…
‖

never, never should he join
hands with the Loptyr cult…
Ah, the king has been too rash!‖

Take this Barrier Ring,
and I beg you, save Thracia!
<!-- lit: [ARC] Is the talk that a priest of the dark cult has come to Galatia true, I wonder?
‖ It is not that I do not understand King Travant's feelings too, but
‖ joining hands with the Loptyr cult alone is something one must absolutely never do, and yet… Ah, what a rash thing the king has done!
‖ Because I give you {archaic} this Barrier Ring, I ask you, please save [HON] Thracia! -->
{wait_press}

## Battle Quotes

### Battle Altena-Arion

#### `AltenaArionBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right Arion
**Altena:** Brother, please, stop!
This has no meaning!
<!-- lit: [POL] Elder brother {-ue}, please stop already! What meaning is there in a battle like this! -->
**Arion:** {pause 16}Altena… You look well.
I could ask no more.
I will not hold back.‖‖

Now, come at me!
<!-- lit: Altena, is it… You look well. If I can fight you {direct}, that is my dearest wish too. I will not hold back.
‖ Now, come at me!! -->
‖

**Altena:** Brother…
<!-- lit: Elder brother {-ue}… -->
{wait_press}

### Battle Altena

#### `AltenaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Altena
{font_0}Back! The likes of you
cannot beat me!
<!-- lit: Stop! The likes of you {direct} cannot defeat me! -->
{wait_press}

### Battle Arion

#### `ArionBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Arion
{font_0}Heh… Fool…
Blind to Gungnir,
the lance of heaven?{wait_press}
<!-- lit: [wry] …Foolish… It seems this lance of heaven, Gungnir, does not enter your sight… -->

### Battle Distler

#### `DistlerBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueDistler
{font_0}What… the rebels?!
Curses! Off my guard!
<!-- lit: What… the rebel army?! Damn, I let my guard down! -->
{wait_press}

### Battle Finn-Altena

#### `FinnAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right AdultFinn
**Altena:** Forgive me.
You must die…
<!-- lit: I am sorry, but I will have you die; forgive me… -->
**AdultFinn:** {pause 16}{font_0}…! L-Lady Altena…?!
It is you, after all…
<!-- lit: ! …A-Altena-sama…?! After all, you {neutral} are… -->
{wait_press}

### Battle Finn-Travant

#### `FinnTravantBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left TravantCh09
@right AdultFinn
**TravantCh09:** Finn. It has been long.
Still clinging to life?
<!-- lit: You {contempt} are Finn? It has been a long time. Still stubbornly alive, are you? -->
**AdultFinn:** {pause 16}{font_0}King Travant! Today
I avenge my lord!
<!-- lit: King Travant, my liege's grudge, today of all days I will clear! -->
{wait_press}
**TravantCh09:** {scroll_all}
{font_0}Ha ha ha! You jest!
Small fry like you?
It is you who will die!{wait_press}
<!-- lit: [RUD] Hahaha, don't make me laugh! What can small fry like you {contempt} do! The one who will die is you {contempt}!! -->

### Battle Hannibal

#### `HannibalBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Hannibal
{font_0}So we must fight…
It is for Thracia…
It cannot be helped…{wait_press}
<!-- lit: [ARC] Must we fight after all…? This too is for Thracia… It cannot be helped… -->

### Battle Judah

#### `JudahBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Judah1
{font_0}Bah! Liberators!
This world needs
no light.‖

Lord Loptyr’s dark
shall rule all!
<!-- lit: Curse you… What "Liberation Army"… This world has no need for the likes of light.
‖ Loptyr-sama's darkness will rule everything! -->
{wait_press}

### Battle Cnut

#### `CnutBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueCnut
{font_0}Lord Hannibal left
this castle to me.
‖

On my life,
I will not yield it!
<!-- lit: This castle is something entrusted [HON] to me by Hannibal-sama.
‖ Even staking this life, I will not hand [ARC] it over! -->
{wait_press}

### Battle Leif-Altena

#### `LeifAltenaBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Altena
@right Leif
**Altena:** {font_0}Prince of Leinster!
You covet our land?!
<!-- lit: You {direct} are the prince of Leinster, aren't you? Do you intend to seize our country! -->
**Leif:** {pause 16}{font_0}W-wait, please!
You and I are…
<!-- lit: [POL] W-wait, please! You {neutral} and I are… -->
{wait_press}
**Altena:** {scroll_all}
Silence! No prattle
on the field!
<!-- lit: Do not speak! On the battlefield, idle words are useless!! -->
{wait_press}

### Battle Leif-Travant

#### `LeifTravantBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left TravantCh09
@right Leif
**TravantCh09:** {font_0}Heh heh heh…
Quan’s whelp, is it?
‖

Bloom, the fool,
should have slain you.
<!-- lit: [RUD] [sinister] …So you {contempt} are Quan's little brat?
‖ Bloom too is a fool of a man; he should have killed you off quickly. -->
**Leif:** {pause 16}{font_0}Travant, at last…
How long I have waited
for this day…‖‖

I have lived
only to kill you
with my own hands!‖
<!-- lit: Travant, at last I have met you… I… how much I have longed for this day to come…
‖ Dreaming only of killing you {contempt} with these hands, I have lived!! -->

**TravantCh09:** {font_0}Heh… Fool…
Without Gae Bolg,
you would beat me?‖

Die, boy!
The same as Quan!
<!-- lit: [wry] …Foolish… Could you {direct}, who cannot [ARC] even wield Gae Bolg, defeat me [ARC]!
‖ Die, brat! You {direct} too, just like Quan! -->
{wait_press}

### Battle Musar

#### `MusarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMusar
Die, rebels!
To defy the Empire
is death!{wait_press}
<!-- lit: Die, rebel army {contempt}! For those who defy the Empire, there is only death! -->

### Battle Seliph-Arion

#### `SeliphArionBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ArionCh09
@right Seliph
**ArionCh09:** {font_0}Prince Seliph, is it?
Hm. A worthy foe.
Shall we cross arms…?\
<!-- lit: So you {direct} are Imperial Prince Seliph. Mm, there is no shortcoming as an opponent. Shall I ask for a bout [HON]… -->
**Seliph:** {pause 16}{font_0}Prince Arion!
Do you still not see?!
<!-- lit: Prince Arion! Do you {neutral} still not understand?! -->
{wait_press}
**ArionCh09:** {scroll_all}
{font_0}Say no more!
Have at you, Seliph!
Face Gungnir!{wait_press}
<!-- lit: Say nothing more! Here I come, Seliph. Try to take [ARC] this Gungnir! -->

### Battle Travant

#### `TravantBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Travant
{font_0}Ha ha ha!
Rebel rabble,
I am Travant!‖

Remember it well:
a gift for your grave!
<!-- lit: [RUD] Hahaha, small fry {contempt} of the rebel army, I [ARC] am Travant!
‖ As a souvenir for the underworld, remember it well! -->
{wait_press}

## Deaths

### Death Arion

#### `DeathQuote/Gen2EnemyNPC/ArionCh09`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Arion
{font_0}Wh-what…? No…
Ngh… Altena…
<!-- lit: Wh-what… such a thing… [gritted] What bitter regret… Altena… -->
{pause 200}\

### Death Distler

#### `DeathQuote/Gen2EnemyNPC/Distler`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueDistler
{font_0}King Travant…
…forgive me…
<!-- lit: Travant-sama… …your forgiveness [HON]… -->
{pause 200}\

### Death Hannibal

#### `DeathQuote/Gen2EnemyNPC/Hannibal`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Hannibal
Live on, my son…
<!-- lit: My son… survive… -->
{pause 200}\

### Death Judah

#### `DeathQuote/Gen2EnemyNPC/Judah`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Judah1
{font_0}Heh heh…
When our lord rises,
…you will all…{pause 200}\
<!-- lit: Hahaha… Once Loptyr-sama achieves [HON] his resurrection… the likes of you {direct} lot… -->

### Death Cnut

#### `DeathQuote/Gen2EnemyNPC/Cnut`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueCnut
{font_0}Lord Hannibal…
forgive me…
<!-- lit: [POL] Hannibal-sama… please forgive [HON] me. -->
{pause 200}\

### Death Musar

#### `DeathQuote/Gen2EnemyNPC/Musar`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMusar
{font_0}Long live Grannvale!
<!-- lit: The Grannvale Empire… long live! -->
{pause 200}\

### Death Travant

#### `DeathQuote/Gen2EnemyNPC/TravantCh09`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Travant
{font_0}Thracia…
my beloved land…
<!-- lit: O Thracia… my beloved [ARC] land… [groan] -->
{pause 200}\

## Unused

#### `UnusedAltenaArionBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@left ArionCh09
@right Altena
**ArionCh09:** {font_0}Altena,
hold nothing back.
I could ask no more.\
<!-- lit: Altena, come at me without holding back. If I can fight you {direct}, that is my dearest wish too. -->
**Altena:** {pause 16}Must we, Brother?!
<!-- lit: Elder brother {-ue}, is it no good no matter what?! -->
{wait_press}
**ArionCh09:** {scroll_all}
Unseemly, Altena.
Fight like a knight!
<!-- lit: That is unsightly, Altena. If you {direct} too are a knight, fight cleanly. -->
**Altena:** {pause 16}{font_0}Ngh… Brother…
<!-- lit: [gritted] …Elder brother {-ue}… -->
{wait_press}

#### `UnusedAltenaArionDeathQuote`
<!-- box: map/default (232px, 3 rows) -->

@right Arion
{font_0}Altena… How strong you are…
I… Altena…
<!-- lit: Altena, you have grown strong… I {masculine}… Altena… -->
{wait_press}
