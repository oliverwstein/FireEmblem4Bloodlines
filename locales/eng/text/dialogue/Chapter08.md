# Chapter 8

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}The Thracian Peninsula
has two faces.{wait_press}{wm_highlight WMH_Munster}{scroll}

In the north, small kingdoms
share the broad grasslands;{wm_clear_highlight}‖
<!-- lit: The Thracian Peninsula has two faces. The northern peninsula, on rich great grasslands, many small kingdoms stand separately, -->

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

in the south, among steep peaks
{wm_highlight WMH_Thracia}and barren soil, lies Thracia,‖

the kingdom famed
for its dragon knights.‖
<!-- lit: The southern peninsula, with steep mountains and barren land, has the Kingdom of Thracia, known for its dragon knights. -->

Thracia, savage in valor,
{wait_press}{wm_clear_highlight}{scroll}

{wmm [148, 100], WMM_Slot6, WMM_ThraciaToMunster}has struck again and again
at the fertile north,{wait_press}{clear_wmm WMM_Slot6}{scroll}
<!-- lit: Thracia, known for its reckless valor, in order to get hold of the rich land of the north, has repeated invasions many times since the past, but -->

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{wmm [132, 28], WMM_Slot0, WMM_LeinsterCh08}{font_0}but the royal house of Leinster
has thrown it back each time.‖
<!-- lit: Through the resistance of the Leinster royal house, it has repeatedly failed. -->

It crushed Leinster in Aed,
{clear_wmm WMM_Slot0}{font_0}and its dream seemed won,‖
<!-- lit: Having annihilated the Leinster army in the Aed Desert, at last its ambition seemed to have been achieved, but -->

{wm_load_portrait WM_PortraitSlot1, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot1, [72, 48]}{font_0}but Prince Bloom of Frisia
took it with a great host,‖

and North Thracia it became,
ruled by the Empire.{wm_fade_out_portrait WM_PortraitSlot1}‖
<!-- lit: Young Lord Bloom of the house of Frisia, with a great army, overcame this region,
‖ and from then on, as the Kingdom of North Thracia, it was placed under the Empire's rule. -->

{font_0}Ten years and more went by.
Even ambitious King Travant‖

could lift no hand
against the Empire’s might,‖
<!-- lit: Ten-odd years from then, even King Travant, a grasping man,
‖ before the Empire's military might, having no way of laying a hand on it at all, -->

and a strange peace held.
<!-- lit: a strange peace was maintained. -->
‖

But when the Liberation Army
took Ulster, the royal city,‖

it upset the delicate balance
of the land.‖
<!-- lit: But the Liberation Army's overcoming of the royal capital Ulster
‖ gave a change to this region's delicate balance. -->

{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{wm_fade_in_portrait WM_PortraitSlot1, [64, 8]}{pause 2}{wmm [108, 92], WMM_Slot0, WMM_UlsterCh08}{pause 4}{font_0}Ulster Castle and Leinster
{pause 4}{wmm [132, 28], WMM_Slot6, WMM_LeinsterCh08}{pause 4}{font_0}were held by Seliph’s army;{pause 4}{clear_wmm WMM_Slot0}{clear_wmm WMM_Slot6}‖
<!-- lit: Ulster Castle and Leinster Castle are ruled by Seliph's Liberation Army, and -->

{wm_load_portrait WM_PortraitSlot2, PortraitDialogueBloom}{wm_fade_in_portrait WM_PortraitSlot2, [192, 24]}{pause 2}{wmm [188, 20], WMM_Slot0, WMM_Connacht}{font_0}in Connacht, King Bloom,
who fled Ulster, raised men;{clear_wmm WMM_Slot0}‖
<!-- lit: at Connacht Castle King Bloom, who has fled from Ulster, gathers troops, and -->

{wm_load_portrait WM_PortraitSlot3, PortraitDialogueIshtar}{wm_fade_in_portrait WM_PortraitSlot3, [128, 40]}{pause 2}{wmm [172, 68], WMM_Slot0, WMM_Munster}{font_0}in Munster, Princess Ishtar,
called the Thunder Goddess,{clear_wmm WMM_Slot0}‖
<!-- lit: at Munster Castle Princess Ishtar, known by the epithet of the thunder goddess, -->

{font_0}stood guard against Thracia;
<!-- lit: firms up the defense against Thracia, -->
‖

{wm_load_portrait WM_PortraitSlot4, PortraitDialogueTravant}{wm_fade_in_portrait WM_PortraitSlot4, [184, 96]}{pause 2}{wmm [164, 116], WMM_Slot0, WMM_Meath}{font_0}and in Meath, Thracia’s own,
King Travant,{clear_wmm WMM_Slot0}‖

with Maikov at the front line,
kept an eerie silence.‖
<!-- lit: in Meath, in Thracian territory, the reigning king Travant,
‖ together with General Maikov, the front-line commander, was keeping an eerie silence. -->

The people had but one wish:
‖

that this land might return
to Leinster’s royal house.‖
<!-- lit: The people's wish is only one:
‖ that this region return once more to the rule of the Leinster royal house. -->

And the curtain rose on war.
<!-- lit: And so, the curtain of battle rose. -->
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
<!-- lit: [RUD] Damn, those rebel army fellows, getting so full of themselves.
‖ [PLN] Banba, you {direct} lot too running back, I misjudged you. -->
**Banba:** {pause 16}Yes, my lord. I have no excuse.
But you need worry no longer.
‖‖

Even now, General Muhano’s
legions march on Ulster,
‖

and General Ove’s knights
ride for Leinster.
We three ride out this very hour.‖
<!-- lit: [POL] Yes, sir! I am sorry [HON]. But you need not worry [HON] any longer.
‖ Already, General Muhano's legion is toward Ulster,
‖ General Ove's knightly order is advancing toward Leinster, and we too will sortie [HON] from now. -->

**Bloom:** Good… I count on you.
And what of King Travant?
Has Thracia sent no relief yet?\
<!-- lit: I see… I am counting on you. By the way, King Travant of Thracia, what has he done; is he still not coming to our relief? -->
**Banba:** {pause 16}None, my lord. We have asked
again and again, but…
<!-- lit: [POL] Yes, I have been sending out requests for reinforcements many times, but… -->
{wait_press}
**Bloom:** {scroll_all}
Hmph… The cur.
What game is he playing?
<!-- lit: [gritted] … That fellow, what on earth is his intention? -->
**Banba:** {pause 16}King Travant is ambitious.
I think it unwise to trust him…
<!-- lit: [POL] King Travant is a grasping man. To trust him is dangerous, I think… -->
{wait_press}
**Bloom:** {scroll_all}
True enough.
We need no help from him
to crush the rebels.‖

Banba, Fotla, Eriu, ride out!
This time, bring me their heads!
<!-- lit: That's so. Even without borrowing that fellow's strength, overcoming the rebel army can be done.
‖ Banba, Fotla, Eriu, go out. This time for certain, bring back their {contempt} heads! -->
**Banba:** {pause 16}Yes, my lord! Without fail!
<!-- lit: Yes, sir! Without fail [ARC]! -->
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
<!-- lit: [POL] [Ced/Hawk]-sama, on earth when will Munster return to our hands?
‖ Tormented by King Bloom's rule, we are already at our limit! -->
**Ced:** {pause 16}You must not give up hope.
Lord Seliph’s Liberation Army
is nearly at our gates.‖‖

Tell everyone to hold on
a little longer.
‖

Freedom will come. I swear it.
Please, believe me!
<!-- lit: [POL] You must not throw away hope. Seliph-sama's Liberation Army has come right up close.
‖ Please tell everyone it is only a little more endurance.
‖ Freedom will surely come. Please believe in me! -->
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
<!-- lit: [POL] Father {-ue}, King Bloom has come seeking relief.
‖ It seems the Empire has had Leinster Castle and Ulster Castle taken by the rebel army. -->
**Travant:** {pause 16}This Seliph, they call him.
Sigurd’s whelp…
‖‖

So hard pressed by a mere child?
Bloom is in his dotage.
Arion, leave them be.‖
<!-- lit: Seliph or whatever he's called, Sigurd's little brat?
‖ To struggle against an opponent like that child, has Bloom grown decrepit too? Arion, leave them {contempt} alone, and the like. -->

Set Empire against rebel.
When both are spent,
Thracia strikes.‖
<!-- lit: Having the imperial army and the rebel army fight, at the point where both have weakened, our Thracian army strikes. -->

**Arion:** As I feared…
I thought it might be so.
Father, you still cannot forget…\
<!-- lit: As I thought… I had been thinking it might be so. Father {-ue}, still that time's matter… -->
**Travant:** {pause 16}Forget it? Never!
‖‖

I buried Leinster’s knights
in the desert. The peninsula
was mine at last, I thought,‖

and then that dog Bloom stole it.
That fury burns in me still.
<!-- lit: [CAS] As if I'd forget it!
‖ Having buried the Leinster knightly order in the desert, I thought I had at last been able to accomplish the overcoming of the Thracian Peninsula,
‖ and that fellow Bloom, he grabbed it [ARC]. The anger of that time, even now I do not forget [ARC]. -->
‖

**Arion:** We have not the strength
to face Grannvale head-on.
…I know your heart, Father.\
<!-- lit: We do not have the strength to the extent of fighting Grannvale head-on… [POL] Father {-ue}'s feelings [HON], I understand [HON]. -->
**Travant:** {pause 16}One peninsula: our dearest wish.
To save our people from want,
we must have the fertile north.‖‖

Men called us hyenas.
‖

Yet still we sold our spears
in other kingdoms’ wars. We had
no other way to live.‖
<!-- lit: The unification of the Thracian Peninsula is our cherished wish. In order to save the people from poverty, the rich land of the north is necessary.
‖ That we were scorned as hyenas,
‖ and even so, hired by other countries, have fought, was because there was no other way to live. -->

Arion, I have borne it long.
But now is the hour to rise.
‖

Know that Thracia’s fate
rides on this one battle.
<!-- lit: Arion, I have endured for a long time. But now is the very time to rise.
‖ Think that Thracia's fate is decided by this one battle. -->
‖

**Arion:** Yes, Father…
<!-- lit: Yes, sir… -->
{wait_press}

### Ulster: Lewyn and Seliph

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}Seliph, I smell a storm coming.
Are Leinster’s defenses sound?
<!-- lit: Seliph, somehow the course of the clouds is suspicious {idiom: situation looks bad}. Is Leinster's defense all right? -->
**Seliph:** {pause 16}I cannot say they are enough.
Should we send it aid?
<!-- lit: [POL] I cannot by any means say it is sufficient. Ought we to send reinforcements? -->
{wait_press}
**OldLewyn:** {scroll_all}
Hm. Bloom in Connacht will not
sit idle with folded arms.
‖

And Munster’s people, I hear,
are crying out for help.
We had best march soon.\
<!-- lit: Yes; King Bloom of Connacht too will probably not stay with his arms folded {idiom: idle} as things are.
‖ Besides, the citizens of Munster too are said [SAY] to be seeking help. Military action is better early. -->
**Seliph:** {pause 16}I understand.
We march at once.
<!-- lit: [POL] Understood. Let us sortie [HON] at once. -->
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
<!-- lit: Do not fear the likes of the rebel army! Take Ulster Castle back.
‖ Those who do not obey [ARC] orders, their heads are cut off. Understood? Slaughter them {contempt} to the last! -->

#### `OveCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right DialogueOve
{font_0}Good. All is ready.
We ride hard for Leinster!
Do not lag behind Muhano!{wait_press}
<!-- lit: Good, preparations are complete. As far as Leinster, in one go we will ride through. Do not fall behind General Muhano's unit! -->

#### `BanbaCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Banba
{font_0}Here we go at last.
Fotla, Eriu, let’s ride.
And this time, don’t foul it up!{wait_press}
<!-- lit: [CAS] At last it's time, isn't it. Fotla, Eriu, we're going. {feminine} This time for certain, don't you botch it. -->

### Febal and Asaello

#### `FebalAsaello_Spawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Febal
@right Bloom
**Febal:** {font_0}King Bloom. What do you want?
<!-- lit: King Bloom, do you have some business with me? -->
**Bloom:** {pause 16}Ah, {child_name Febal}! You have come.
I have been waiting.
<!-- lit: Oh! [Febal/Asaello], you did well to come. I was waiting [ARC] for you. -->
{wait_press}
**Febal:** {scroll_all}
I’m a busy man.
Whatever it is, spit it out!
<!-- lit: I am busy. If you have business, say it quickly! -->
**Bloom:** {pause 16}Ngh… Well… It is only this.
I have a little job for you.
<!-- lit: [groan] … No… it is nothing else, but I would like to ask you for a bit of work. -->
{wait_press}
**Febal:** {scroll_all}
A job…?
<!-- lit: Work…? -->
**Bloom:** {pause 16}Yes. Lend me a hand
in putting down the rebels.
<!-- lit: Yes. To the suppression of the rebel army, I want you to lend a hand. -->
{wait_press}
**Febal:** {scroll_all}
No… I’m a hired bow,
but I don’t do dirty work.
<!-- lit: I refuse… I am a sellsword, but dirty work I do not do. -->
**Bloom:** {pause 16}But you want gold, do you not?
I hear you keep many orphans.
‖‖

And they say your sister steals,
for want of money.
Will you let her stay a thief?‖
<!-- lit: But you {direct} want money, don't you. I heard you look after many orphans.
‖ Your {direct} sister too, wanting money, is committing theft, isn't it said? Is it all right, having made your sister a thief? -->

**Febal:** {child_name Patty}…
pushes herself for the kids…
Gold… Yeah. I need it…\
<!-- lit: [CAS] [Patty/Daisy] is… straining herself for the children… Money… I certainly want it… -->
**Bloom:** {pause 16}Then why hesitate? Bring me
Seliph’s head, and name a price.
Your sister will be glad of it.{wait_press}
<!-- lit: Then there should be nothing to hesitate over. If you take Seliph's head for me, I will give money as much as you like; your sister too will probably be glad. -->
**Febal:** {scroll_all}
…Fine.
It’s a fool’s game, but so be it…
Just this once, I’ll help you…{wait_press}
<!-- lit: … Understood. It is a foolish thing, but it cannot be helped… Just this once I will help you out… -->

### Ishtar

#### `IshtarSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Ishtar
@right Bloom
**Ishtar:** Father, you sent for me.
What is it you wish?
<!-- lit: [POL] Father {-ue}, I hear [SAY] you have summoned [HON] me; what business [HON] is it? -->
**Bloom:** {pause 16}Ah, Ishtar, you are here at last.
The Liberation Army is coming.
I need your power. Protect me.{wait_press}
<!-- lit: Oh! Ishtar, you have finally come. The Liberation Army is coming to attack. I want your {direct} strength; protect me [ARC]. -->
**Ishtar:** {scroll_all}
Father, this is not like you.
Why such alarm
over a rabble of rebels?\
<!-- lit: [POL] I cannot even think these are Father {-ue}'s words [HON]. Over the likes of the rebel army, what are you [HON] flustered about? -->
**Bloom:** {pause 16}But your brother Ishtore
has fallen already,
and I have lost {child_name Tine} as well.‖‖

Banba and her sisters are no use.
Nothing is left me now
but to borrow your strength.‖
<!-- lit: But, you see, already your {direct} elder brother Ishtore too has been struck down, and moreover, even [Tine/Linda] I have lost.
‖ The three Banba sisters too are not to be counted on [ARC]. From here on, your {direct} strength, there is nothing but to borrow. -->

**Ishtar:** Very well. Then,
grant me Mjolnir.
‖

With that in hand,
I will destroy them all, alone.
<!-- lit: [POL] Understood. Then, please give [HON] me Mjolnir.
‖ If there is only that, even I alone will show you I annihilate the enemy. -->
**Bloom:** {pause 16}Wh-what? Mjolnir?!
Hmm… Very well… Take it…
But see that you do not fail me.{wait_press}
<!-- lit: Wh-what? Mjolnir, you say…?! [torn] Yes, understood… take it and go… However, do it without mistake. -->
**Ishtar:** {scroll_all}
I know. Leave it to me.
<!-- lit: [POL] I understand. Please leave it to me [HON]. -->
{wait_press}

### Ishtar Is Taken Away

#### `IshtarLeave`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julius
@right Ishtar
**Julius:** {font_0}Ishtar.
Come back with me to Belhalla.
You shall not die in this place.\
<!-- lit: Ishtar, return to Belhalla together with me. You {direct} must not die [ARC] in a place like this. -->
**Ishtar:** {pause 16}Ah… Lord Julius…
But why…?
<!-- lit: Ah! Julius-sama… but, why… -->
{wait_press}
**Julius:** {scroll_all}
I need you.
Be my strength.
<!-- lit: To me, you {direct} are necessary. Become my strength. -->
**Ishtar:** {pause 16}Y-yes! Gladly… Lord Julius.
<!-- lit: Y-yes! Gladly… Julius-sama. -->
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
<!-- lit: [CAS] Big brother {-chan}?! In a place like this, what are you doing? {feminine}
‖ Surely you aren't being hired by Bloom, are you?! -->
**Febal:** {pause 16}{child_name Patty}?
Why are you with the rebels?!
<!-- lit: [Patty/Daisy]? You {direct} yourself, why in the rebel army?! -->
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
<!-- lit: [CAS] Of course, to save everyone. Everyone, joining strength, will beat King Bloom. {feminine}
‖ Big brother {-chan}, did you forget? The children's parents were killed by the imperial army.
‖ Cooperating with that imperial army, of all things—big brother {-chan}, what on earth are you thinking?! -->
**Febal:** {pause 16}{child_name Patty}… I’m sorry.
You’re right.
I… I must’ve lost my head.{wait_press}
<!-- lit: [Patty/Daisy]… I'm sorry. It's just as you {direct} say. I… [CAS] had gone wrong somehow. -->
**Patty:** {scroll_all}
Anyone can say sorry.
If you mean it, then help us!
We’ll win back the peace!\
<!-- lit: If it is only remorse, anyone can do it. If you think it is bad, big brother {-chan} too, cooperate with us! Everyone, we will take back peace! {feminine} -->
**Febal:** {pause 16}All right, {child_name Patty}.
But you’ve changed, somehow…
<!-- lit: Got it, [Patty/Daisy]. [CAS] But you {direct}, somehow you've changed, huh… -->
{wait_press}
**Patty:** {scroll_all}
Hee hee… Maybe I have…
<!-- lit: [CAS] [amused] … Well, kind of… -->
{wait_press}

## Connacht Seized

#### `ConnachtSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left OldLewyn
@right Seliph
**OldLewyn:** {font_0}It seems the Empire is finished.
Hearing Connacht had fallen,
the last of its soldiers fled.\
<!-- lit: It seems the Empire's forces have collapsed. The common soldiers who remained too, hearing of Connacht's fall, seem to have fled in defeat. -->
**Seliph:** {pause 16}Then Munster, too,
will soon be free.
<!-- lit: [POL] Then Munster's liberation too can be realized soon, right? -->
{wait_press}
**OldLewyn:** {scroll_all}
Would that it were so.
The trouble is Thracia…
<!-- lit: It would be good if that were so, but. The problem is Thracia… -->
**Seliph:** {pause 16}But Thracia holds to neutrality.
I cannot think it means us harm.
<!-- lit: [POL] But Thracia is maintaining neutrality. I cannot think it would be hostile to us, though… -->
{wait_press}
**OldLewyn:** {scroll_all}
You say so because you do not
know King Travant. He murdered
Prince Leif’s parents and sister,‖

by means beneath any knight.
Keep your guard up.
That man is plotting something…{wait_press}
<!-- lit: You {direct} can say such a thing because you do not know King Travant. Prince Leif had his parents and elder sister killed by Travant
‖ and moreover by a base method unbecoming [ARC] of a knight. Do not let down your guard [ARC]; that fellow is surely plotting something… -->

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
<!-- lit: [smug] … Bloom has died, has he? The Empire's forces have been swept away with this.
‖ Good, now is the chance. As a start, we take Munster.
‖ Altena, together with Coulter, capture Munster by assault.
‖ If there is anyone who raises a hand against us, even for citizens no quarter is needed [ARC]. Slaughter them to the last! -->
**Altena:** {pause 16}Wait, Father, I beg you!
I would gladly fight the Empire,
but to kill the helpless? Why?‖‖

We and the Liberation Army
should be allies. Why fight?!
<!-- lit: [POL] Please wait [HON], Father {-ue}! If the enemy is the Empire I will gladly fight, but killing powerless people and the like is a meaningless thing.
‖ With the Liberation Army we should be able to cooperate with each other. Why must [ARC] we fight?! -->
‖

**Travant:** Altena! Would you preach to me?
You will do as I say.
I will have no talking back!\
<!-- lit: Altena! Do you intend to preach to me [ARC]? You {direct} need only do as I say. I will not permit talking back! -->
**Altena:** {pause 16}But…
<!-- lit: But… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Arion
Altena, do as Father says.
He and I must return home
to make ready for the next war.‖

Only you can hold the front.
<!-- lit: Altena, do as Father {-ue} says [HON]. Father {-ue} and I must return to the country to prepare for the next battle.
‖ To defend the front line, there is only you {direct}. -->
**Altena:** {pause 16}Brother… Very well…
<!-- lit: Elder brother {-ue}… I understand [POL]… -->
{wait_press}{left}{scroll_all}

{close_box}{unload_portrait}
@left Travant
Then stop dawdling! Go!
<!-- lit: If you understand, don't dawdle! Go!! -->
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
<!-- lit: That Altena {chiding}, has she sortied at last… What a strong-spirited daughter.
‖ That one's mother too was a steadfast woman. Blood cannot be contended with {idiom: blood will tell}. -->
**Arion:** {pause 16}Father, Altena means no harm.
Please, be lenient with her.
<!-- lit: [POL] Father {-ue}, Altena has no ill intent. Please turn a large eye to it {idiom: overlook it}. -->
{wait_press}
**Travant:** {scroll_all}
I know that!
Arion, we return to Thracia.
‖

We will lead a great host
and take the peninsula at a blow.
‖

Maikov.
<!-- lit: I know [ARC]! Arion, we are returning to the Thracian main castle.
‖ Leading a great army, in one go we will overcome the peninsula.
‖ Maikov, -->
{right}{close_box}{unload_portrait}
@right DialogueMaikov
**Travant:** Hold Meath with Altena
to the death, until we return!\
<!-- lit: Meath Castle, to you {direct} I entrust. Together with Altena, until we return, hold it to the death! -->
**Maikov:** {pause 16}Yes, sire. As you command.
<!-- lit: [POL] Yes, sir! Understood [HON]. -->
{wait_press}

### Munster's Civilians

#### `MeathSpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Civilian2
@right Ced
**Civilian2:** Lord {child_name Ced}, terrible news!
Thracia’s dragon knights are out
of Meath, and coming this way!\
<!-- lit: [POL] [Ced/Hawk]-sama, it is serious! From Meath's castle, Thracia's dragon knightly order has come out. It is heading toward this castle. -->
**Ced:** {pause 16}What? We have only just won
the town back from the Empire,
and now Thracia?!‖‖

So King Travant shows
his true colors at last!
<!-- lit: Eh? Even though we had at last taken the town back from the Empire's rule, this time it's Thracia?!
‖ Has King Travant at last shown his true nature? -->
‖

**Civilian2:** The Liberation Army is still
across the river.
What on earth are we to do?\
<!-- lit: [POL] The Liberation Army has not yet crossed the river. What on earth should we do, I wonder? -->
**Ced:** {pause 16}All of you, flee to Connacht.
For a while, at least,
I can hold them off alone.{wait_press}{left}{scroll_all}
<!-- lit: [POL] Please flee to Connacht, you {neutral} all. For a while, alone, I will hold the enemy back. -->

{close_box}{unload_portrait}
@left CivilianYoungWoman
Lord {child_name Ced}, you can’t!
Hold them off alone? That’s…
You’ll be killed!\
<!-- lit: [POL] [Ced/Hawk]-sama, that is impossible. Holding them back alone, such a thing… In that case you {neutral} will die. -->
**Ced:** {pause 16}I knew the cost from the first.
But don’t worry.
They won’t take me so easily.‖‖

Now, there is no time.
Go, quickly!
<!-- lit: I was prepared from the first. But there is no need to worry. I won't be done in so readily, you know.
‖ [POL] Now, there is no more time. Please go quickly! -->
‖

**CivilianYoungWoman:** Lord {child_name Ced}…
<!-- lit: [Ced/Hawk]-sama… -->
{wait_press}

### Coulter Against Altena

#### `CoulterCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Coulter
@right Altena
**Coulter:** {font_0}Lady Altena, what is wrong?
Munster Castle lies before us.
Let us attack at once.\
<!-- lit: [POL] Altena-sama, what has happened [HON]? Munster Castle is before our eyes. Let us begin the attack at once. -->
**Altena:** {pause 16}Hold, Coulter…
Are these not mere townsfolk?
There is no need to kill them.‖‖

I will persuade them to yield.
Give me time!
<!-- lit: Wait, Coulter… the opponent is only citizens, is it not? There is probably no need [ARC] even to kill.
‖ I will speak so that they surrender. Wait a little! -->
‖

**Coulter:** That I cannot do.
The king’s orders were firm:
‖

whatever Lady Altena may say,
I am not to slacken the attack.
<!-- lit: [POL] It will not go that way. I have been firmly told by the reigning king,
‖ however Altena-sama may say [HON], not to loosen [ARC] the hand of attack. -->
**Altena:** {pause 16}I am in command here.
Do you refuse my orders?!
<!-- lit: The commander is I. Are you saying you cannot [ARC] obey my orders?! -->
{wait_press}
**Coulter:** {scroll_all}
These are my men.
If it displeases Lady Altena,
she may stay here and watch.‖

We will go alone.
All troops, charge!
Kill them all!\
<!-- lit: [POL] This is my unit. If Altena-sama dislikes [HON] it, please stay here and watch.
‖ [PLN] We alone will go [HON]. The entire army, charge! We will slaughter them {contempt} to the last! -->
**Altena:** {pause 16}W-wait! Coulter!
<!-- lit: W-wait! Coulter!! -->
{wait_press}

## Seliph and Ced

#### `Seliph_CedHawkTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Ced
**Seliph:** {child_name Ced} the Brave,
I thank you for saving Munster.
<!-- lit: [POL] Hero [Ced/Hawk], having helped the citizens, I say my thanks. -->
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
<!-- lit: [POL] Seliph-sama… I was waiting. All along, for this time to come.
‖ Seliph-sama, please save [HON] the world. Many of the people are in despair.
‖ Even here in Munster, many children were captured and sent to the god-hall of Miletos.
‖ I… could not save the children. I am not a hero or the like. I am just a coward… -->

**Seliph:** {child_name Ced}, that is not so.
Even I can do nothing alone.
‖

We came this far
on everyone’s strength.
‖

{child_name Ced} the Brave, I need you.
Please, lend me your strength.
<!-- lit: [Ced/Hawk], that is wrong. Even I can do nothing alone.
‖ [POL] Having everyone's strength, we have come this far.
‖ [PLN] Hero [Ced/Hawk], I want your {neutral} strength. [POL] Please give [HON] me strength. -->
**Ced:** {pause 16}Yes, Lord Seliph…
I will follow wherever you go!
<!-- lit: [POL] Yes, Seliph-sama… I will go together with you [HON] however far! -->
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
<!-- lit: The rebel army has arrived at Munster Castle, you say? [groan] … Altena-sama, what on earth is she doing [HON]!
‖ It cannot be helped. All forces, strengthen your defense. Until Travant-sama returns [HON], hold this castle to the death!! -->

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
<!-- lit: Lewyn, the Thracian army is completely different from the opponents we have fought until now.
‖ For what purpose do they, becoming so desperate to that extent, fight, I wonder? -->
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
<!-- lit: Thracia is an unblessed country.
‖ Most of the country is steep mountains, and crops can hardly be harvested, and even getting on by eating is not easy.
‖ So the men go off to the battlefield as sellswords, and the women too must [ARC] take up hard work.
‖ King Travant is without doubt a base man, but he is not fighting only for his own sake.
‖ That Thracia's common soldiers swear fealty to the king is because they believe that he, above all, will save them. -->

**Seliph:** I see…
So that is why they fight so…
<!-- lit: I see… So that is why they, to that extent… -->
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
<!-- lit: However, even so, it is not that it is good to invade other countries.
‖ Travant's justice is something belonging only to Thracia,
‖ and to the people of the northern peninsula who live in peace, he is an invader to be hated.
‖ Seliph, I know it is painful, but there is no way we can loosen our hand here and now.
‖ Destroying the Thracian royal house, we make a peaceful country where all the people of this region can help one another.
‖ That is the mission given to us. -->
{wait_press}

### Ending: Altena

#### `EndingAltena`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Altena
{font_0}Meath has fallen too?!
Was I… wrong…?
Brother…{wait_press}
<!-- lit: Even Meath has fallen?! Was I… mistaken…? Elder brother {-ue}… -->

## Talks

### Talk Ced-Seliph: Ced and Lewyn

#### `CedSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ced
@right Seliph
**Ced:** {font_0}Ah, Lord Seliph?!
…And the man at your side…
<!-- lit: Ah, Seliph-sama!? … The person [HON] beside you {neutral} [HON]… -->
**Seliph:** {pause 16}{font_0}Hello, Ced.
This is Lewyn, my strategist.
<!-- lit: Hey, Ced. He is Lewyn, my strategist, you see. -->
{wait_press}
**Ced:** {scroll_all}
{font_0}Lewyn… So it is you, Father…
<!-- lit: [POL] Lewyn… was it Father {-ue} after all…? -->
{right}{close_box}{unload_portrait}{pause 24}\
@right OldLewyn
{font_0}Ced. So you have guessed.
It has been a long time.
Are you well?{wait_press}
<!-- lit: Ced, it seems you have noticed. It has been a long time, hasn't it. Are you well? -->
**Ced:** {scroll_all}
“Are you well?” Is that all?!
I searched for you for years!
‖

Do you know how many years
it has been since you left?!
<!-- lit: [POL] It is not a matter of "are you well"!! I had been searching all along.
‖ Since you left [HON] the country, how many years do you think it has been already?! -->
**OldLewyn:** {pause 16}{font_0}How long has it been, I wonder…
And Erinys? Is she well?
<!-- lit: Now that you mention it, I wonder how many years it has been already. Is Erinys well? -->
{wait_press}
**Ced:** {scroll_all}
{font_0}What kind of man are you…
Mother is dead!
‖

I set out to find you, Father,
so that you might see her once,
just once, before she died.\
<!-- lit: [POL] A person such as you {neutral}… Mother {-ue} has died!
‖ Before she passed away [HON], somehow wanting you to meet [HON] her even for a glance, I set out on a journey to search for Father {-ue}. -->
**OldLewyn:** {pause 16}{font_0}I see… Erinys…
I did her wrong…
<!-- lit: I see… Erinys… That was a pitiable thing I did… -->
{wait_press}
**Ced:** {scroll_all}
Father, you are a cold man.
You hear that Mother is dead,
and shed not a single tear…\
<!-- lit: Father {-ue}, you {neutral} are a cold person. Even hearing of Mother {-ue}'s death, not a single tear do you shed [HON]… -->
**OldLewyn:** {pause 16}{font_0}…
<!-- lit: … -->
{wait_press}
**Ced:** {scroll_all}
{font_0}Fee resents you too.
She has sworn, it seems,
never to speak to you first.‖

Surely you know she is here.
Why will you not speak to her?
<!-- lit: [POL] Fee too was resenting you {neutral}. She seemed to have decided not to speak of her own accord.
‖ Father {-ue} is aware [HON], surely. Why is it that you do not call out to her? -->
**OldLewyn:** {pause 16}{font_0}Ced, I have no wife, no child.
That is my decision.
You must accept it as well…{wait_press}
<!-- lit: Ced, I have neither wife nor child. I decided so. You too, be with that intention… -->
**Ced:** {scroll_all}
Father…?!
<!-- lit: Father {-ue}…!? -->
{wait_press}

### Talk Fee-Ced; Hermina-Hawk

#### `FeeCedTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Fee
@right Ced
**Fee:** {font_0}Ced…
Big brother Ced, it’s you!
<!-- lit: [CAS] Ced… It's big brother {-chan} Ced, isn't it! -->
**Ced:** {pause 16}{font_0}You… Fee?!
What has happened?
Why are you here?{wait_press}
<!-- lit: You {direct}… are you Fee!? What happened! Why are you here? -->
**Fee:** {scroll_all}
{font_0}I came to find you, big brother!
You left Silesse
and never came back!\
<!-- lit: [CAS] I came to look for big brother {-chan}. Because, since you left Silesse, you haven't come back! {feminine} -->
**Ced:** {pause 16}{font_0}Forgive me…
While I searched for Father,
I drifted here, to Munster.‖‖

The people here suffered so,
I could not leave them…
<!-- lit: I'm sorry… While searching for Father {-ue}, I drifted ashore in Munster, but
‖ the people of this country were so pitiable that I became unable to go back… -->
‖

**Fee:** {font_0}That’s just like you…
It’s all right.
I love you for it, big brother.\
<!-- lit: Like big brother {-chan}, isn't it… It's fine, I, because I love such a big brother {-chan} very much. {feminine} -->
**Ced:** {pause 16}{font_0}So you have joined Lord Seliph?
<!-- lit: Did you {direct} join the Liberation Army? -->
{wait_press}
**Fee:** {scroll_all}
{font_0}Uh-huh. To help Lord Seliph.
<!-- lit: [CAS] Yeah, wanting to be a strength to Seliph-sama. -->
**Ced:** {pause 16}{font_0}I see…
Truly, you are Mother’s child…
‖‖

You cannot see people suffer
and leave them be.
<!-- lit: I see… As expected, you {direct} too are Mother {-ue}'s child…
‖ When you see a person in trouble, you seem unable to leave them alone. -->
‖

**Fee:** {font_0}Look who’s talking…
But poor Mother Erinys…
I will never forgive Father!\
<!-- lit: Even big brother {-chan}, being like that… But Mother {-sama} Erinys is pitiful. I can't forgive Father {-sama}! -->
**Ced:** {pause 16}Father… He is a strange man.
What can he be thinking…?
<!-- lit: Father {-ue}, huh… that person is a strange person. What on earth is he thinking… -->
{wait_press}

#### `HerminaHawkTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Hermina
@right Hawk
**Hermina:** {font_0}Big brother…
Big brother Hawk, it’s you!
<!-- lit: [CAS] Big brother {-chan}… It's big brother {-chan} Hawk, isn't it! -->
**Hawk:** {pause 16}{font_0}You… Hermina?!
What happened?
What are you doing here?{wait_press}
<!-- lit: You {direct}… are you Hermina!? What happened! Why in a place like this? -->
**Hermina:** {scroll_all}
{font_0}I came to find you, big brother!
You left Silesse
and never came back!\
<!-- lit: [CAS] I came to look for big brother {-chan}. Because, since you left Silesse, you haven't come back! {feminine} -->
**Hawk:** {pause 16}{font_0}Sorry…
I went looking for my old man
and washed up here in Munster.‖‖

The people here had it so bad,
I just couldn’t leave…
<!-- lit: [CAS] I'm sorry… While searching for the old man, I drifted ashore in the country of Munster, but
‖ the people of this country were so pitiable that I became unable to go back… -->
‖

**Hermina:** {font_0}That’s just like you…
It’s all right.
I love you for it, big brother.\
<!-- lit: Like big brother {-chan}, isn't it… It's fine, I, because I love such a big brother {-chan} very much. {feminine} -->
**Hawk:** {pause 16}{font_0}So you joined Seliph’s army?
<!-- lit: Did you {direct} join the Liberation Army? -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}Uh-huh. To help Lord Seliph.
<!-- lit: [CAS] Yeah, wanting to be a strength to Seliph-sama. -->
**Hawk:** {pause 16}{font_0}I see… You always looked up
to Lord Sigurd, even as a kid.
<!-- lit: [CAS] I see… Hermina, from when she was small, she was longing for Sigurd-sama, wasn't she. -->
{wait_press}
**Hermina:** {scroll_all}
{font_0}Uh-huh. You know, I always
dreamed of being a Pegasus
Knight, like Lady Erinys.‖

Watch me, big brother.
I’m going to do my best!
<!-- lit: Yeah, you know, becoming an Air Knight like Erinys-sama was my dream. {feminine}
‖ Big brother {-chan}, watch me, okay. I'll do my best, you know! -->
{wait_press}

### Talk Arthur-Fee

#### `ArthurAmid_FeeHerminaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Arthur
@right Fee
**Arthur:** {child_name Fee}{font_0}, be careful.
Just because you can fly
doesn’t mean you can go alone.\
<!-- lit: [CAS] [Fee/Hermina], be careful. Just because you can fly in the sky, going alone is no good. -->
**Fee:** {pause 16}{font_0}Why, {child_name Arthur},
are you worried about me?
<!-- lit: [CAS] Oh, [Arthur/Amid]. Are you worrying about me? {feminine} -->
{wait_press}
**Arthur:** {scroll_all}
{font_0}W-well… yeah…
<!-- lit: W-well, I guess… -->
**Fee:** {pause 16}{font_0}Hmm…
‖‖

{child_name Arthur}, I thought
you didn’t care about anyone.
So you do have a kind side.‖

I like you a little better now.
<!-- lit: [CAS] Hmm…
‖ That [Arthur/Amid], I'd been thinking he was a person with no interest in others, and yet he has a gentle side too.
‖ I ended up thinking better of him, only a little. -->
‖

**Arthur:** {child_name Fee}{font_0}, you’re special…
<!-- lit: Because [Fee/Hermina] is special, you see… -->
**Fee:** {pause 16}{font_0}Huh…?
<!-- lit: Huh…? -->
{wait_press}
**Arthur:** {scroll_all}
{font_0}Anyway, don’t be reckless!
See you…
<!-- lit: Anyway, don't do anything too dangerous! See you… -->
**Fee:** {pause 16}{child_name Arthur}{font_0}…
<!-- lit: [Arthur/Amid]… -->
{wait_press}

### Talk Febal-Seliph

#### `FebalAsaello_SeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Febal
@right Seliph
**Febal:** {font_0}Prince Seliph, I was wrong.
Forgive me.
<!-- lit: Imperial Prince Seliph, I am sorry. Forgive me. -->
**Seliph:** {pause 16}{child_name Febal}{font_0}, is it?
{child_name Patty} told me all about it.
‖‖

You had your reasons, I know.
I don’t hold it against you.
<!-- lit: You are [Febal/Asaello], aren't you. I heard the story from [Patty/Daisy].
‖ It seems there were various circumstances. I am not minding it. -->
‖

**Febal:** {font_0}No, I was wrong.
Hiring out to the Empire…
What a fool I was. I’m ashamed.‖

Prince Seliph,
I swear I’ll make it up to you.
<!-- lit: No, I was mistaken. To be hired by the Empire, of all things—what a foolish thing… I am ashamed.
‖ Imperial Prince Seliph, I will make amends for this, mind you. -->
**Seliph:** {pause 16}{font_0}Thank you, {child_name Febal}.
I’m counting on you.
<!-- lit: Thank you, [Febal/Asaello]. I'm counting on you. -->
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
<!-- lit: [POL] Prince Leif, we have a duty to protect this region.
‖ It will probably be a hard fight, but please endure it [HON]. -->
**Leif:** {pause 16}{font_0}I know.
I have dreamed of this day
for so long.‖‖

To free the people from Bloom
and bring the peninsula peace
was my late father’s will, too.‖

Should I pass like morning dew
on the field of battle,
I’d have no regrets.‖
<!-- lit: I know, you know. I have been dreaming, all along, of this day coming.
‖ Saving the people from King Bloom's oppressive rule and taking back peace to the Thracian Peninsula is also my late Father {-ue}'s dying will.
‖ Even if I vanish as the dew of the battlefield {idiom: die in battle}, I have no regrets, you know. -->

**AdultFinn:** {font_0}Lord Leif!
‖

You will be king one day.
Such a man must never
speak so rashly!\
<!-- lit: [POL] Leif-sama,
‖ a person who is, in time, even to become king, saying such a rash thing, must not do so! -->
**Leif:** {pause 16}{font_0}You’re right. I’m sorry.
With the Empire hunting us,
you guarded me and raised me.‖‖

You went without, yourself,
so I would never go hungry.
‖

Only now do I begin to see
how hard that must have been.
Finn, I’m truly grateful.‖
<!-- lit: That's right, I'm sorry. You {direct}, amid the Empire's severe pursuit, protected and raised me when I was young.
‖ Even if you did not eat yourself, you did not let me feel hungry.
‖ How hard a thing that was, only now, at last, I understand. Finn, I am truly grateful. -->

**AdultFinn:** {font_0}Lord Leif, your father dreamed
all his life of making one
this war-torn peninsula.‖

Please, carry on his will.
None but you can do it now,
my prince.{wait_press}
<!-- lit: [POL] Leif-sama, the unification of the Thracian Peninsula, spent in the turmoil of war, was what your father [HON] made his lifelong dream [HON].
‖ Please inherit [HON] your father's dying will [HON]. The one who can do that, now, there is none but the prince [HON]. -->

### Talk Julia-Seliph

#### `JuliaSeliphTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Julia
@right Seliph
**Julia:** {font_0}Lord Seliph…
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{font_0}Julia? What’s wrong?
<!-- lit: Julia? What happened? -->
{wait_press}
**Julia:** {scroll_all}
{font_0}I am afraid, somehow.
I feel something evil
drifting in the air here.\
<!-- lit: [POL] Somehow I am frightened. Around here, I feel that an evil presence is drifting. -->
**Seliph:** {pause 16}{font_0}What? What do you mean?
<!-- lit: Eh? What do you mean? -->
{wait_press}{play_sfx2b $F7}\
**Julia:** {scroll_all}
{set_speed 8}{font_0}…Seliph, beware…
Ishtar is a dreadful foe…
You must not fight her…‖
<!-- lit: … Seliph, be careful… Ishtar is a fearsome enemy… [POL] You must not fight… -->

{set_speed DS_Options}\
**Seliph:** {font_0}Julia?! …What is it?!
<!-- lit: Julia!? … What happened!! -->
{play_sfx2b $E8}{wait_press}
**Julia:** {scroll_all}
{font_0}Oh… I… What did I just…?
<!-- lit: Ah… I… what on earth did I… -->
**Seliph:** {pause 16}{font_0}Julia… you are…
<!-- lit: Julia… you {familiar}… -->
{wait_press}

### Talk Muirne-Seliph: Adjacent

#### `MuirneSeliphAdjacent`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Muirne
@right Seliph
**Muirne:** {font_0}Lord Seliph…
<!-- lit: Seliph-sama… -->
**Seliph:** {pause 16}{font_0}Oh, Muirne. What’s wrong?
<!-- lit: Ah, Muirne, what's the matter? -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph, I’m scared.
When we left Isaach,
I talked so big…‖

But watching everyone fight,
I can’t help thinking
that someone will die…\
<!-- lit: [POL] Seliph-sama, I'm scared. When leaving Isaach, I said grand-sounding things, but
‖ [CAS] watching everyone fighting, before long, I wonder if someone might end up dying… -->
**Seliph:** {pause 16}{font_0}Muirne…
<!-- lit: Muirne… -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph,
did you see that woman mage?
She vanished in a blink.‖

Some evil is at work, I think,
something we cannot imagine.
<!-- lit: [POL] Seliph-sama, did you see that woman mage? That person, in an instant, her figure vanished.
‖ I feel as if some evil power, such as even we cannot imagine, is at work. -->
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
<!-- lit: … Muirne, to tell the truth, I too am scared. To the extent that there are even nights I can't sleep from fear…
‖ If possible, rather, if I could run away from this world, I think so. But you know, Muirne, I won't run away.
‖ The people of Ulster and Connacht, you {familiar} saw them, didn't you?
‖ When we liberated the towns, everyone shed tears and was happy for us. That is how terrible the Empire's rule was.
‖ We cannot leave the world as it is. We have a duty to save the people. -->
‖

**Muirne:** {font_0}…Forgive me for worrying you,
Lord Seliph. I’m all right now.
I’ll do my best too.‖

Don’t push yourself, please.
If you die, it’s all for nothing…
<!-- lit: … Seliph-sama, I'm sorry. [POL] Having made you worry, I'm all right now. I will do my best too.
‖ But please absolutely don't push yourself, okay. Because dying would accomplish nothing… -->
**Seliph:** {pause 16}{font_0}Thank you, Muirne.
I need you…
<!-- lit: Thank you, Muirne. To me, you {familiar} are necessary… -->
{wait_press}
**Muirne:** {scroll_all}
{font_0}Lord Seliph…
<!-- lit: Seliph-sama… -->
{wait_press}

### Talk Nanna-Ares

#### `NannaAresTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Nanna
@right Ares
**Nanna:** {font_0}Are you Ares?
<!-- lit: Are you {neutral} Ares? -->
**Ares:** {pause 16}{font_0}Yeah. What do you want?
<!-- lit: Yeah, that's so, but do you have some business with me? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}I have heard that you are
King Eldigan’s son. Is it true?
<!-- lit: [POL] I heard that you {neutral} are King Eldigan's child, but is it true? -->
**Ares:** {pause 16}{font_0}It is. Why do you ask?
<!-- lit: That's so, but why do you ask such a thing? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}Oh, then it is true!
I am Nanna, child of Lachesis,
King Eldigan’s sister!\
<!-- lit: [POL] Ah! As I thought, it was true! I am Nanna, the child of Lachesis, King Eldigan's younger sister! -->
**Ares:** {pause 16}{font_0}Wh-what?!
You’re my aunt’s daughter?!
<!-- lit: Wh-what?! You say you are my aunt {-ue}'s child?! -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}Yes. Mother never stopped
worrying about you.
‖

I believe she came to Leinster
to look for you.
<!-- lit: [POL] Yes, Mother was worried about you {neutral} all along.
‖ Even coming to Leinster seems to have been in order to search for you {neutral}. -->
**Ares:** {pause 16}My father saw that war
was coming to Augustria.
‖‖

He left my sickly mother,
and me, a child, in Leinster
with her kin. So I’m told.‖

But the Empire’s army
came to Leinster too,
and my mother died in the war…‖
<!-- lit: My Father {-ue}, foreseeing [HON] that Augustria would go into turmoil of war,
‖ entrusted [HON] my sickly mother and young me to her family home in Leinster, I hear [SAY].
‖ But that Leinster too, being invaded by the imperial army, amid the fires of war Mother {-ue} died… -->

**Nanna:** {font_0}And so, Javarro…?
<!-- lit: And so, to Javarro? -->
**Ares:** {pause 16}{font_0}Yeah. He took me in,
and raised me. I’ve ridden with
his sellswords ever since.{wait_press}
<!-- lit: Yeah, that fellow picked me up and raised me. I, together with that fellow's sellsword legion, have walked about across the world. -->
**Nanna:** {scroll_all}
{font_0}And so she never found you…
Ares, Mother Lachesis
left something in my keeping.\
<!-- lit: That's why she couldn't meet you… Ares, there is something I have been keeping in trust from Mother {-sama} Lachesis. {feminine} -->
**Ares:** {pause 16}{font_0}Hm? …Wh-what’s this?
…My father’s?!
<!-- lit: Hm? … Th-this is? … Father {-ue}'s!? -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}Yes. A letter to you
from King Eldigan.
<!-- lit: That's right, it is a letter addressed to you {neutral} from King Eldigan. -->
**Ares:** {pause 16}{font_0}…! …This is…
<!-- lit: ! … Wh-what… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}You see now, do you not?
King Eldigan trusted
Lord Sigurd to the very end.‖

I think they were true friends.
<!-- lit: See, you understood, didn't you. King Eldigan trusted [HON] Sigurd-sama to the very end. {feminine}
‖ I think the two [HON] were true close friends. -->
**Ares:** {pause 16}{font_0}So that’s how it was…
Seems I… was wrong…
<!-- lit: So that's how it was… I… seem to have been mistaken… -->
{wait_press}
**Nanna:** {scroll_all}
{font_0}Ares, protect Lord Seliph.
He needs your strength!
<!-- lit: Ares, protect Seliph-sama {as a favor}. Your {neutral} strength is necessary! {feminine} -->
**Ares:** {pause 16}{font_0}…All right, Nanna.
‖‖

I’ll teach you the sword.
Watch me well, and learn.
<!-- lit: … All right, Nanna.
‖ To you {direct}, I will teach the sword. My strength, you should look at it closely. -->
{wait_press}

### Talk Seliph-Tine

#### `Seliph_TineLindaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Seliph
@right Tine
**Seliph:** {child_name Tine}{font_0},
do you know
Princess Ishtar?\
<!-- lit: [Tine/Linda], do you {familiar} know Princess Ishtar? -->
**Tine:** {pause 16}{font_0}Yes. Lady Ishtar
was as kind to me
as to a little sister.{wait_press}
<!-- lit: [POL] Yes, Ishtar-sama treated me fondly [HON] like a younger sister. -->
**Seliph:** {scroll_all}
And the boy who came for her…
{play_sfx2b $E1}who could he be?
<!-- lit: Who could the boy who came to meet her be, I wonder? -->
**Tine:** {pause 16}{font_0}Most likely… Prince Julius.
<!-- lit: [POL] Probably… it is Imperial Prince Julius. -->
{wait_press}{play_song $83}\
**Seliph:** {scroll_all}
{font_0}What? Prince Julius?!
<!-- lit: Eh, Imperial Prince Julius, you say?! -->
**Tine:** {pause 16}{font_0}Yes. The two are in love.
That is why Lady Ishtar…
<!-- lit: [POL] Yes, the two of them love each other [HON]. So, Ishtar-sama… -->
{wait_press}
**Seliph:** {scroll_all}
{font_0}You know Prince Julius?
<!-- lit: Do you {familiar} know Imperial Prince Julius? -->
**Tine:** {pause 16}{font_0}I met him several times
in the capital, at Belhalla.
How can I describe him…‖‖

He has a strange power
to draw people to him, and…
an icy coldness. He is terrible.‖

As if he were not human…
<!-- lit: [POL] I met [HON] him several times in the capital of Belhalla. How should I say it…
‖ He is a fearsome person [HON] who has a strange power that attracts people, and… a coldness like ice.
‖ As if he were not human… -->
{wait_press}

## Events

### Amid in the Tree

#### `AmidOnTree`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Amid
**CivilianYoungMan:** {font_0}Oh! A person! I’m saved!
<!-- lit: Oh, a human! I'm saved!! -->
**Amid:** {pause 16}{font_0}What is the matter?
<!-- lit: [POL] What happened? -->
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
<!-- lit: [CAS] If I tell it, it gets long, but; various things happened, you see.
‖ While I was lost on the road, a girl called Linda of the Liberation Army helped me, but
‖ shamefully, once again I am lost on the road like this. -->
**Amid:** {pause 16}{font_0}I see. Linda is my sister.
My name is Amid.
Let me help you, if I can.{wait_press}
<!-- lit: [POL] Is that so. Linda is my younger sister. I am Amid. If there is something I can do, let me help you [HON]. -->
**CivilianYoungMan:** {scroll_all}
{font_0}So you’re
little Linda’s big brother!
‖

Ha ha ha! To meet you here…
{pause 16}…I’m hopeless…
<!-- lit: [CAS] Then, you {blunt}, are Linda-chan's elder brother {-san}, is that it?!
‖ Hahaha! To meet in a place like this… how pathetic… -->
**Amid:** {pause 16}{font_0}Do not lose heart. All is well.
Come with me for a while.
If foes appear, hide behind me.{wait_press}
<!-- lit: [POL] Don't be so down, it's all right now. For a while, let us go together with me. If an enemy appears, please hide behind me. -->
**CivilianYoungMan:** {scroll_all}
{font_0}…You’re a good man…
Brother and sister both…
<!-- lit: … You {blunt}, you are a good person… And what's more, brother and sister both… -->
**Amid:** {pause 16}We all need help sometimes.
<!-- lit: [POL] When in trouble, it is mutual {idiom: we help one another}. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}…A good man. A good man…
‖

Here, you take a charm too.
Truth is, I kept a spare,
just in case… heh heh.\
<!-- lit: [CAS] … You're a good person, you {blunt} are a good person…
‖ To you {blunt} too, I'll give this charm. In fact, for the time of "just in case," I was carrying one more… [cheeky] -->
**Amid:** {pause 16}{font_0}Is that so?
Then I accept it gratefully.
<!-- lit: [POL] Is that so. I will accept it gratefully. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}All right! When I get home,
Anna and I are going to have
children as fine as you two!\
<!-- lit: [CAS] All right! When I too go home, together with Anna, I'll make children like you {blunt} two! -->
**Amid:** {pause 16}{font_0}First, there is this mountain.
Come, let us go.
<!-- lit: [POL] Before that, we must cross this mountain, mustn't we. Come, let's go. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{right}{close_box}{unload_portrait}
**CivilianYoungMan:** {font_0}Hey, wait for me!
My Move’s not much, you know!
<!-- lit: [CAS] Wait a moment! I don't have much movement, you know! -->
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
<!-- lit: [CAS] Whew, we've come quite high up, haven't we. Where is big brother {-chan}, I wonder? Manya, are you all right? Can you still fly? {feminine}
‖ To you {direct}, the name of my aunt {-sama}, who is called the hero of Silesse, is attached, after all. With only this much, you won't give in, right?
‖ When it becomes peaceful, let's go back to Silesse together, okay.
‖ Or else… [amused] shall I go as a bride to some nice person's place, or something?
‖ Either way, we have to try a little more! -->
{wait_press}

### Leif Near the Mountain

#### `LeifNearMountain`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Leif
{font_0}Hm? …Who is she?
A dragon knight of Thracia!
…But her eyes are so sad…{wait_press}
<!-- lit: Hm? … What can be seen over there is a female dragon knight of Thracia! … But somehow she has sad eyes… -->

### Linda in the Tree

#### `LindaOnTree`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Linda
**CivilianYoungMan:** {font_0}Oh! A person! I’m saved!
<!-- lit: Oh, a human! I'm saved!! -->
**Linda:** {pause 16}{font_0}What happened?
<!-- lit: What happened? -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Well, I set off to join the
Liberation Army, and got lost…
‖

And you? What brings you
up into these mountains?
<!-- lit: [CAS] Ah, thinking of getting myself added to the Liberation Army, I set out on a journey, but ended up lost…
‖ You {blunt}, why in the middle of mountains like this? -->
**Linda:** {pause 16}{font_0}I fight beside Lord Seliph,
for peace.
<!-- lit: [CAS] I, together with Seliph-sama, am fighting for peace, you know. {feminine} -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Then you’re with Lord Seliph!
Ha ha ha! Of all the places
to find the Liberation Army…‖

I’m ashamed to say it,
but I got cold feet.
I was about to head back home.‖

And my Anna must be worried…
<!-- lit: [CAS] Then you {blunt} are a person of the Liberation Army, is that it?! Hahaha! In a place like this, to be able to meet the Liberation Army…
‖ It's a pathetic story, but, having lost my nerve, I was just thinking of going back to the village.
‖ And my sweetheart Anna is probably worried too… -->
**Linda:** {pause 16}{font_0}I see…
I wish you could fight with us…
<!-- lit: I see… It would have been good if we could have fought together, but… -->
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
<!-- lit: [CAS] Well, I'm a ballista, so I can barely move,
‖ even if I'd been taken in as a companion, I'd only have dragged your feet {idiom: held you back}, probably.
‖ That's right, will you tell me your {blunt} name? -->
**Linda:** {pause 16}{font_0}I am Linda.
<!-- lit: I'm Linda. -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}Linda?
I’ve heard that name before…
‖

Oh, never mind.
Here, take this charm.
I won’t be needing it now.\
<!-- lit: Linda? A name I've heard somewhere…
‖ [CAS] Well, fine, to you {blunt} I'll give this charm. I don't need it anymore, you see. -->
**Linda:** {pause 16}{font_0}Thank you…
<!-- lit: Thank you… -->
{wait_press}
**CivilianYoungMan:** {scroll_all}
{font_0}So long. Stay strong, now.
May Naga watch over you!
<!-- lit: [CAS] See you; do your best. May [ARC] Naga's blessing be upon you {blunt}! -->
{wait_press}

## Villages and Civilians

### Rescue 1

#### `CivilianRescued1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Lord Seliph’s Liberation Army?
You’ve come at last!
<!-- lit: Seliph-sama's Liberation Army? Have you finally come for us!! -->
{wait_press}

#### `CivilianRescued2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Bless you! I’m saved!
<!-- lit: I'm grateful, I'm saved! -->
{wait_press}

#### `CivilianRescued3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
{font_0}Long live Lord Seliph!
<!-- lit: Seliph-sama, long live~! -->
{wait_press}

#### `CivilianRescued4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Oh, brave warrior…
Thank you so much!
<!-- lit: [POL] Ah, warrior-sama… thank you very much! -->
{wait_press}

#### `CivilianRescued5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}Please, I beg you.
Save Lord {child_name Ced}!
<!-- lit: [POL] Please. Please save [HON] [Ced/Hawk]-sama. -->
{wait_press}

#### `CivilianRescued6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
{font_0}The dragon knights are coming!
Please, take care…
<!-- lit: [POL] Thracia's dragon knights are coming to attack. Please, be careful [HON]… -->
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
<!-- lit: At Munster's castle too, the inhabitants are planning a rebellion, I hear [SAY].
‖ The leader is a young mage called [Ced/Hawk]; he seems to be a Silessean, but he is very much adored by the people.
‖ But Munster is being targeted by Thracia too, so, will it be all right? -->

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
<!-- lit: [POL] Thracia has been aiming at this region since long ago.
‖ Each time, the Leinster royal house took the holy lance Gae Bolg in hand and protected us.
‖ But that Gae Bolg, with Quan-sama and Ethlyn-sama,
‖ and together with the life of Altena-sama, vanished into the Aed Desert… -->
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
<!-- lit: [POL] Thracia and Leinster were one country in the old days.
‖ [PLN] But, from some time or other, they came to hate one another… Why can't they live on friendly terms, I wonder? {feminine} -->

### Village 3: Asaello

#### `Village3Asaello`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left CivilianYoungMan
@right Asaello
**CivilianYoungMan:** {font_0}Aah! It’s Asaello,
Connacht’s hired blade!
Run for your lives!‖
<!-- lit: [CAS] Waaah! Connacht's hitman {slangy loanword} Asaello has come! Everyone, run away! -->

{close_box}{unload_portrait}{pause 16}\
**Asaello:** …
<!-- lit: … -->
‖

{left}
@left CivilianSmallGirl
…
<!-- lit: … -->
**Asaello:** {pause 16}What…? Won’t you run?
<!-- lit: What's wrong… you {direct}, aren't you running away? -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
…Mister, you have sad eyes…
<!-- lit: [CAS] … Big brother {-chan}, you have sad eyes, huh… -->
**Asaello:** {pause 16}…I…
<!-- lit: … I… -->
{wait_press}
**CivilianSmallGirl:** {scroll_all}
Here, these nuts are for you!
We all picked them together.
‖

Eat them, you’ll get strong!
So cheer up, okay?
<!-- lit: [CAS] Here, I'll give you this! They're nuts we all gathered, you know.
‖ If you eat them, strength will surely well up! Hey, cheer up! -->
**Asaello:** {pause 16}…Thanks.
<!-- lit: … Thank you. -->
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
<!-- lit: The Kingdom of Thracia is a country founded by the dragon knight Dain [ARC].
‖ He, taking the lance of heaven Gungnir in hand, fought the demon king.
‖ The Holy Knight Njörun, who is the ancestor of the Kingdom of Leinster, is said [SAY] to be Dain's younger sister, but… -->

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
<!-- lit: [POL] Ah! Thank you very much.
‖ Ever since I heard rumors of the Liberation Army, I have been waiting all along for this day to come. Seliph-sama is our light of hope!
‖ In thanks, I offer [HON] you this Power Ring. Please do take it [HON]. -->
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
<!-- lit: [gloating] Coming as far as such a place, you {direct} too are one of odd tastes, aren't you [ARC].
‖ Well, since you went to the trouble of coming [ARC], I'll give you something good.
‖ This is, you see, called a Thief Band; a mysterious armband [ARC] that gives you a thief's abilities.
‖ [gloating] Treasure it well [ARC]. -->
{wait_press}

## Battle Quotes

### Battle Banba

#### `BanbaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}Take this! Elfire!
<!-- lit: Take this! Elfire!! -->
{wait_press}

### Battle Banba: Triangle Attack

#### `BanbaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Banba
{font_0}Fotla, Eriu,
this time for sure!
Triangle Attack!{wait_press}
<!-- lit: Fotla, Eriu, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Bloom

#### `BloomBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bloom
{font_0}Ngh… What is this?
How can this be?
You will pay for this!{wait_press}
<!-- lit: [gritted] … What on earth has happened with this! You {contempt} lot… I will not forgive you! -->

### Battle Coulter

#### `CoulterBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Coulter
{font_0}Heh heh heh…
Sorry. You must die.
<!-- lit: [smug] … Sorry, but I'll have you die. -->
{wait_press}

### Battle Eriu

#### `EriuBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}Take this! Elthunder!
<!-- lit: Take this! Elthunder!! -->
{wait_press}

### Battle Eriu: Triangle Attack

#### `EriuTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Eriu
{font_0}Banba, Fotla,
this time for sure!
Triangle Attack!{wait_press}
<!-- lit: Banba, Fotla, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Febal

#### `FebalAsaello_BattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
{font_0}Sorry…
It’s for the money…
<!-- lit: Sorry… This too is for the money… -->
{wait_press}

### Battle Febal-Bloom

#### `FebalAsaello_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Febal
**BloomCh07:** {font_0}Y-you! {child_name Febal}!
Traitor! You dare?!
<!-- lit: Y-you {contempt} are [Febal/Asaello]! Curse you! You betrayed me!! -->
**Febal:** {pause 16}{font_0}Sorry. Thought again.
Help you? Not likely.
Too bad. Now you die.{wait_press}
<!-- lit: [CAS] Sorry, you know, now that I think it over carefully, lending a hand to you {blunt} is out of the question. Sorry, but I'll have you die. -->
**BloomCh07:** {scroll_all}
{font_0}Curse you…
every last one…
<!-- lit: [gritted] … every single one of them… -->
{wait_press}

### Battle Fotla

#### `FotlaBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}Take this! Elwind!
<!-- lit: Take this! Elwind!! -->
{wait_press}

### Battle Fotla: Triangle Attack

#### `FotlaTriangleAttack`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Fotla
{font_0}Banba, Eriu,
this time for sure!
Triangle Attack!{wait_press}
<!-- lit: Banba, Eriu, this time for sure we're going! {feminine} Triangle Attack!! -->

### Battle Ishtar

#### `IshtarBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Ishtar
{font_0}Forgive me… Now die!
Mjolnir!
<!-- lit: Sorry… I'll have you die! Mjolnir!! -->
{wait_press}

### Battle Maikov

#### `MaikovBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMaikov
{font_0}This land is ours.
We will never let
your kind take it!{wait_press}
<!-- lit: This land is ours. [CAS] As if it'd be taken by you {contempt} lot! -->

### Battle Muhano

#### `MuhanoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueMuhano
{font_0}Ngh… Rebel dogs…
<!-- lit: [gritted] … Those rebel army {disparaging}… -->
{wait_press}

### Battle Ove

#### `OveBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right DialogueOve
{font_0}Not bad at all.
But it ends here!
<!-- lit: Not bad. But even that ends here! -->
{wait_press}

### Battle Patty-Febal

#### `PattyDaisy_FebalAsaelloBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Febal
{font_0}Huh? {child_name Patty}…?
Nah. Couldn’t be.
<!-- lit: [CAS] Huh? [Patty/Daisy]… I mean, such a thing isn't the case, right? -->
{wait_press}

### Battle Seliph-Bloom

#### `SeliphBloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Seliph
**BloomCh07:** {font_0}Y-you are Sigurd’s…
Boy, you die here!
<!-- lit: Y-you {contempt}, Sigurd's… Brat, you {contempt} alone I will not leave alive! -->
**Seliph:** {pause 16}{font_0}Those are my words,
King Bloom. You are
trapped. Give up.{wait_press}
<!-- lit: King Bloom, those are my words. You can no longer escape; give up. -->
**BloomCh07:** {scroll_all}
{font_0}D-damn you, boy!
You die with me!
<!-- lit: [RUD] D-damn… Don't spout nonsense, brat! In this extremity, you {contempt} too are my traveling companion {idiom: dragged down with me}! -->
{wait_press}

### Battle Tine-Bloom

#### `TineLinda_BloomBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left BloomCh07
@right Tine
**BloomCh07:** {child_name Tine}{font_0}… Ingrate!
<!-- lit: [Tine/Linda], is it… You ungrateful wretch! -->
**Tine:** {pause 16}{font_0}It was you who drove
Mother to her death!
Never say you forgot!{wait_press}
<!-- lit: [POL] But the one who drove Mother {-sama} to her death is you {neutral}. I will not let you say that you forgot! -->
**BloomCh07:** {scroll_all}
{font_0}Ngh… Curse you…
<!-- lit: [gritted] Damn… -->
{wait_press}

### Battle Tine-Ishtar

#### `TineLinda_IshtarBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left IshtarCh08
@right Tine
**IshtarCh08:** {font_0}Why, it’s {child_name Tine}.
Why fight for them?
<!-- lit: Oh, you {neutral} are [Tine/Linda], aren't you. Why with the enemy? -->
**Tine:** {pause 16}{font_0}Sister Ishtar?!
I… I am sorry…
<!-- lit: Elder sister {-sama} Ishtar?! I-I'm sorry… -->
{wait_press}
**IshtarCh08:** {scroll_all}
{font_0}So. A traitor…
I misjudged you,
{child_name Tine}!{wait_press}
<!-- lit: So… you betrayed, huh… I misjudged you, [Tine/Linda]! {feminine} -->

## Deaths

### Death Banba

#### `DeathQuote/Gen2EnemyNPC/BanbaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Banba
{font_0}Ah… I am undone…
Fotla… Eriu…
<!-- lit: Ah, bitter regret… Fotla, Eriu… -->
{pause 200}\

### Death Bloom

#### `DeathQuote/Gen2EnemyNPC/BloomCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bloom
{font_0}Ngh… I am undone…
<!-- lit: [groan] … Bitter regret… -->
{pause 200}\

### Death Coulter

#### `DeathQuote/Gen2EnemyNPC/Coulter`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Coulter
{font_0}Glory to Thracia!
…Guh.
<!-- lit: May [ARC] glory be upon Thracia! … [groan] -->
{pause 200}\

### Death Eriu

#### `DeathQuote/Gen2EnemyNPC/EriuCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Eriu
{font_0}Banba… Fotla…
This is the end…
<!-- lit: Banba, Fotla… This is as far as it goes… -->
{pause 200}\

### Death Fotla

#### `DeathQuote/Gen2EnemyNPC/FotlaCh08`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Fotla
{font_0}Ngh… Rebel dogs…
<!-- lit: [gritted] … The rebel army {disparaging}… -->
{pause 200}\

### Death Maikov

#### `DeathQuote/Gen2EnemyNPC/Maikov`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMaikov
{font_0}Long live Thracia!
…Guh.
<!-- lit: Long live Thracia! … [groan] -->
{pause 200}\

### Death Muhano

#### `DeathQuote/Gen2EnemyNPC/Muhano`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueMuhano
{font_0}That we should fall
so easily…
Forgive us, my king…{pause 200}\
<!-- lit: That we, even so easily, should be defeated… King Bloom, grant [ARC] your pardon [HON]… -->

### Death Ove

#### `DeathQuote/Gen2EnemyNPC/Ove`
<!-- box: battle/death quote (160px, 3 rows) -->

@right DialogueOve
{font_0}Im-impossible…
<!-- lit: A-absurd… -->
{pause 200}\

## Unused

#### `PlaceholderTitle`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Chapter 8
<!-- lit: Chapter 8 -->
{no_eof}

#### `UnusedPattyFebalBattleQuote`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Febal
{font_0}W-wait, {child_name PortraitPatty}!
It’s me, your brother!
Don’t be rash!{wait_press}
<!-- lit: [CAS] Wa-wait, hey, [Patty/Daisy]! I am big brother {-chan}! Don't act rashly!! -->
