# Chapter 2

## The World Map

#### `WorldMap1`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{left}{font_0}Verdane has fallen.‖

{wm_load_portrait WM_PortraitSlot1, PortraitSigurd}{wm_fade_in_portrait WM_PortraitSlot1, [160, 32]}{font_0}Belhalla has made Sigurd
lord of Evans,‖

and Sigurd has made
Deirdre his wife.‖

{wm_fade_out_portrait WM_PortraitSlot1}\

#### `WorldMap2`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}But {wm_highlight WMH_Agustria}{font_0}Augustria is in turmoil.‖

{font_0}Its lords condemn Grannvale’s
subjugation of Verdane.‖

#### `WorldMap3`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Wise King Imcka,
ever the peacemaker,‖

has been slain
by an unknown hand.‖

His eldest son, {wm_load_portrait WM_PortraitSlot2, PortraitChagallCh03}{wm_fade_in_portrait WM_PortraitSlot2, [168, 36]}{font_0}Prince Chagall,
now wears the crown,‖

in Augustria,
the League of Lords.‖

With Grannvale’s army still
far to the east, in Isaach,‖

#### `WorldMap4`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}Chagall orders his lords
to invade Verdane.{wm_load_portrait WM_PortraitSlot1, PortraitMacbeth}{wm_fade_in_portrait WM_PortraitSlot1, [44, 8]}{pause 24}{wm_load_portrait WM_PortraitSlot3, PortraitBordo}{wm_fade_in_portrait WM_PortraitSlot3, [56, 80]}{pause 24}{wm_load_portrait WM_PortraitSlot4, PortraitEldiganCh01}{wm_fade_in_portrait WM_PortraitSlot4, [117, 96]}{pause 24}{wm_load_portrait WM_PortraitSlot5, PortraitClement}{wm_fade_in_portrait WM_PortraitSlot5, [184, 48]}{pause 4}‖

{font_0}Once more Sigurd,
the warden of Evans,‖

finds himself
on the battlefield.{wait_press}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot3}{wm_fade_out_portrait WM_PortraitSlot4}{wm_fade_out_portrait WM_PortraitSlot5}{scroll}

## The Opening: Nordion, Augusta, Heirhein, Evans

### Nordion: Eldigan Takes Leave

#### `Opening1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right Lachesis
**EldiganCh01:** {font_0}Lachesis,{pause 4} I ride for Augusta.
I’ll ask King Chagall to forsake
this foolish call to arms.{pause 16}\
**Lachesis:** Wait, Brother!
King Chagall laid his hand
even on his own father.‖‖

Your words will not reach him.
They will only put you in danger!
‖

**EldiganCh01:** Lachesis, guard your tongue.
I’ve heard that rumor too—
that he slew the former king.‖

But there is no proof. If I press
my counsel humbly,
the king will surely understand.\
**Lachesis:** {pause 12}But…
{wait_press}
**EldiganCh01:** {scroll_all}
Say no more.
‖

Should disaster fall, I leave
within these walls the three men
I trust above all others.‖

Come, Lachesis, don’t grieve so.
I’ll return to you—I swear it.
I won’t die and leave you.\
**Lachesis:** {pause 16}Brother Eld…
{wait_press}

### Augusta: Eldigan Before Chagall

#### `Opening2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left EldiganCh01
@right ChagallCh03
**EldiganCh01:** {font_0}Your Majesty, I beg you,
do not raise your banners.
‖

Your royal father wished to live
at peace with Grannvale.
‖

War brings sorrow to the people
and will stain even
Your Majesty’s good name.‖

Above all else,
there must not be war!
**ChagallCh03:** {pause 16}Eldigan of Nordion. You leaned
on my father’s favor to thwart
me at every turn.‖‖

Well… my father is dead,
and now I am lord and master
of all Augustria.‖

You’ve made a fool of me
long enough. Now you’ll pay.
Guards! Toss him in the dungeon!‖

**EldiganCh01:** W-wait! Your Majesty…!
‖

{close_box}{unload_portrait}{play_sfx2b $E2}{pause 90}{play_song $09}{pause 60}{play_song $63}{pause 25}\
**ChagallCh03:** Hmph. That Eldigan—an eyesore.
Dispatch Bordo of Heirhein
to take Castle Nordion.‖

Once that is done, our whole
host marches on Grannvale.
‖

{left}
@left PortraitDialogueManfroy
…Your Majesty,
at last you are resolved.
**ChagallCh03:** {pause 16}Manfroy. As you suggested,
I slew my father with
this very hand.‖‖

There is no turning back now.
We can win this, can’t we?
‖

**Manfroy:** Grannvale trusts its pact
with Augustria, and has sent
its whole host to Isaach.‖

Strike now, and victory is yours.
**ChagallCh03:** {pause 16}Mm, yes…
Once Grannvale is brought low,
Augustria shall rule the world.‖‖

Then I shall be emperor, eh?
‖

**Manfroy:** Ho ho ho…
Pray dream on, Your Majesty…
{wait_press}

### Nordion: Lachesis and Eve

#### `Opening3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Yves1
@right Lachesis
**Yves1:** {font_0}Lady Lachesis!
King Eldigan has been seized
in Augusta!\
**Lachesis:** {pause 16}What? My brother?!
Oh… this is just why
I tried to stop him…{wait_press}
**Yves1:** {scroll_all}
Princess, there is more
to fear. We must keep watch
on our neighbor, Heirhein.‖

Once they learn the king is gone,
they may strike at any hour.‖

They still nurse their grudge
over the battle in Verdane—
Prince Elliot above all…\
**Lachesis:** {pause 16}Elliot’s only cross
because I won’t bend
to his will.‖‖

I can’t bear that preening fop!
I could never love a man
unless he were like Brother Eld.‖

So I’ll be no man’s wife…
‖

**Yves1:** …That is well and good, but
the king’s own Cross Knights
lie north at Fortress Sylvale,‖

and only a handful of soldiers
remain within these walls.‖

My two brothers and I will shield
you with all our might, but please
steel yourself for the worst.\
**Lachesis:** {pause 16}I know.
Yves, you have my thanks.
Do not be rash. You must not die.‖‖

And tell Evor and Alva
that Lachesis is sorry.
‖

**Yves1:** Words too gracious, Princess.
‖

…Yet King Eldigan chose us
himself, and charged us
with your safekeeping.‖

We too are Holy Knights
of proud Nordion. On our lives,
we will guard you to the end!{wait_press}

### Heirhein: Bordo and Elliot

#### `Opening4`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Bordo
@right ElliotCh02
**Bordo:** {font_0}What? That fool Eldigan crossed
His Majesty, and was tossed
into the dungeon?!‖

Good! Elliot! Now’s our chance—
storm Nordion while he’s gone,
and make Eldigan weep!\
**ElliotCh02:** {pause 16}As you command, Father.
{wait_press}

### Evans: Sigurd and Deirdre

#### `Opening5`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, terrible news!
Lord Eldigan is held in Augusta,
and Nordion is under siege!‖

Princess Lachesis has written,
begging our aid.
**Sigurd:** {pause 16}Eldigan?!
A man of such merit…
‖‖

Very well.
We march for Nordion at once.
‖

Lachesis, at least, I must
protect—even at the cost
of my own life.‖

Eldigan never said so,
but his sister has always
been his dear princess.‖

Were he to lose Lachesis,
how bitterly he would grieve…
‖

@swap left Deirdre
Lord Sigurd,
is it war again?
**Sigurd:** {pause 16}Deirdre, forgive me.
Yet I stand deep
in Eldigan’s debt.‖‖

His sister is afraid,
and I cannot forsake her.
‖

**Deirdre:** Yes, I understand.
I will not stop you.
But I must go with you.\
**Sigurd:** {pause 16}What? No, that will not do.
I do not want you in danger.
{wait_press}
**Deirdre:** {scroll_all}
Lord Sigurd, you gave your word
you would never let me go.
I am… afraid…‖

…I feel that if we part,
I shall never see you again…
Please, let me stay at your side…\
**Sigurd:** {pause 16}Forgive me… so I did.
Come, then—we go together.
But you must not leave my side.{wait_press}
**Deirdre:** {scroll_all}
Yes, Lord Sigurd!
{wait_press}

## Elliot Marches on Nordion

#### `ElliotCharge`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right ElliotCh02
{font_0}Princess Lachesis of Nordion.
That insolent wench.
‖

Time and again she’s made
a fool of me…
but watch me now.‖

Ringed round by such a host,
even proud Lachesis
won’t dare say no.‖

I’ll drag her back to Heirhein
and make her mine—
by force, if need be.{wait_press}

## Philip Holds Heirhein

#### `PhilipDefend`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Philip
Our duty is to hold this wall!
Do not be led astray—
{pause 8}hold your posts to the death!{wait_press}

## Anphony's Brigands

#### `AnphonyBrigandsSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Macbeth
{font_0}So—Heirhein has raised
its banners at last.
‖

Good. As arranged, loose
the hired brigands upon
the villages.‖

Under the late king, we dared
not lay a hand on them—
but Lord Chagall is easily fooled.‖

Wring every last coin from those
villages and haul it home!
{wait_press}

## Mackily Waits

#### `MackilyWorried`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Clement
{font_0}Heirhein marches on Nordion?
Hmm… which side turns
the greater profit…‖

Time enough to choose
once the issue is plain.
Move not a single man.‖

We wait, and watch.{wait_press}

## Sigurd and Lachesis

#### `SigurdLachesisTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lachesis
@right Sigurd
**Lachesis:** {font_0}Lord Sigurd!
You came to our aid.
For a while I feared…\
**Sigurd:** {pause 16}Lachesis, I am glad
you are safe.
Is Eldigan still held?!{wait_press}
**Lachesis:** {scroll_all}
Yes, my brother is still held…
Every lord of Augustria
is now our enemy.‖

Lord Sigurd,
please, lend me your strength.
‖

Whatever the price,
I must free my brother!
**Sigurd:** {pause 16}I know.
I am loath to march into
another land, but I must.‖‖

Grannvale’s king has given
his consent. He already knew
Prince Chagall slew his father,‖

King Imcka, and stood ready
to strike against Grannvale.
‖

His Majesty declared that
freeing Eldigan, a peacemaker,
serves Grannvale as well,‖

and laid that charge on me.
Lachesis, I will rescue him…
have no fear.{wait_press}

## Heirhein Taken

#### `HeirheinSeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Heirhein
is ours at last.
What are your orders now?\
**Sigurd:** {pause 16}The nearest danger has passed.
‖‖

But Eldigan still lies
captive in Augusta.
And besides…‖

**YoungOifey:** Besides?
**Sigurd:** {pause 16}Word says brigands are raiding
the settlers’ forest villages.
If I can, I mean to save them.{wait_press}
**YoungOifey:** {scroll_all}
Indeed, my lord. Aiding them
will prove we haven’t come
as invaders.‖

If that’s settled, then
let’s ride at once.
‖

If we dawdle now,
we’ll be too late!
{wait_press}

## Lewyn and Silvia

#### `LewynSilviaSpawn`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Lewyn
@right Civilian2
**Lewyn:** Chief, what’s all the racket?
What’s going on?
**Civilian2:** {pause 16}Oh, the wandering minstrel.
You’d best pack up and run—
brigands are coming!{wait_press}
**Lewyn:** {scroll_all}
Brigands? Won’t Augustria’s
army look after you?
**Civilian2:** {pause 16}This land’s in civil war.
They’ve no time to spare
for the likes of us.‖‖

Worse, they say the man
pulling the brigands’ strings‖

is the King of Anphony himself!
‖

**Lewyn:** What a rotten business. Right,
I’ll pop out and sweep
the lot of them away.‖

Just see you reward me
handsomely when I’m back.
**Civilian2:** {pause 16}There you go, spinning tall tales
again. If you’re running, run.
‖‖

We’ve no time on our hands
for the likes of you.
‖

**Lewyn:** Tch. Not a soul trusts me.
Ah, well…
{right}{unload_portrait}{close_box}{play_sfx2b $E0}{pause 30}{play_song $47}{pause 16}\
@right Silvia
Hey, Lewyn!
Where’re you off to, leaving
me behind?!{wait_press}
**Lewyn:** {scroll_all}
Ugh, Silvia!
She caught me.
**Silvia:** {pause 16}What’s the idea? Toy with a girl
all you like, then toss her aside
once you’re done with her?!{wait_press}
**Lewyn:** {scroll_all}
Hey, watch how that sounds!
‖

We met in this village and shared
a meal, what, two or three
times—that’s all!‖

You’re a traveling dancer;
I’m a wandering minstrel.
That’s the whole of it.\
**Silvia:** {pause 16}But you told me
I was pretty.
And I… I was so glad…{wait_press}
**Lewyn:** {scroll_all}
That’s just a habit of mine,
nothing more…
Hey, hey—don’t cry here.‖

Look, half the village is staring.
All right, all right, come along.
‖

Mind you, things’ll get rough.
You up for that?
**Silvia:** {play_sfx2b $E0}{pause 30}{play_song $73}{pause 16}You bet!
I love it when things get rough!
{wait_press}
**Lewyn:** {scroll_all}
Tch. Tears one breath,
laughs the next.
Just like a child…\
**Silvia:** {pause 16}Did you say something?
{wait_press}
**Lewyn:** {scroll_all}
Not a thing! Come on, let’s go!
{wait_press}

## Erinys Reaches Augusta

#### `ErinysGroupArrive`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Erinys
{font_0}Oh, there’s Augusta Castle.
Come on, everyone—let’s
take a little rest.‖

Down in town we might hear
some word of Prince Lewyn.
{wait_press}

## Anphony Musters

### Chagall and Macbeth

#### `AnphonySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right Macbeth
**ChagallCh03:** {font_0}You fool! While you indulged
your greed, Heirhein fell!
‖

How will you answer
for this blunder, Macbeth?!
**Macbeth:** {pause 12}N-no!
Mercy, Lord Chagall!
‖‖

I will at once dispatch
Waltz and his sellswords!
{wait_press}

### Waltz and Beowulf

#### `AnphonySpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Waltz
@right Beowulf
**Waltz:** {font_0}Tch. Orders to ride.
Ah, well—can’t be helped.
‖

No sense rushing in, though.
We’ll hold right here and watch
till the clash begins.‖

Hey, Beowulf. What about you?
**Beowulf:** {pause 16}My heart’s not in this one.
I’ve no stomach for Macbeth.
It’s time I found a new master.{wait_press}
**Waltz:** {scroll_all}
Suit yourself. We sellswords
serve whoever we please.
‖

Allies today, foes tomorrow—
that’s half the sport, isn’t it?
**Beowulf:** {pause 16}True enough.
Still, I’d hate to cross you—
I’d stand no chance at all.{wait_press}
**Waltz:** {scroll_all}
Heh. No man can best me—
not in all the wide world…
{wait_press}

## Waltz Charges

#### `WaltzCharge`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Waltz
{font_0}Right, lads—this is it!
Not one step back!
Show them a sellsword’s steel!{wait_press}

## Hiring Beowulf

### Hiring Beowulf: With the Money

#### `BeowulfTalkSuccess`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** Want to hire me?
Then hand over 10,000 gold.
‖

…Right, all counted.
I’ll earn every coin of it.
{wait_press}

### Hiring Beowulf: Without Money

#### `BeowulfTalkNoMoney`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@left Beowulf
{right}{open_box}{load_slot_portrait}\
**Beowulf:** If you want to hire me,
hand over 10,000 gold.
No coin, no bargain.{wait_press}

## Anphony Taken: The Envoy from Belhalla

#### `AnphonySeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, Lord Firat
has arrived from Belhalla.
‖

@swap left OldEmissary
**Sigurd:** Why, Lord Firat.
You are most welcome.
‖

**OldEmissary:** Sir Sigurd, so it has come to
open war with Augustria at last.
How goes the fighting?\
**Sigurd:** {pause 16}We hold our ground,
but it is hard going.
{wait_press}
**OldEmissary:** {scroll_all}
By the way, Sir Sigurd,
this is hard to explain, but…
**Sigurd:** {pause 16}Yes? What is it?
{wait_press}
**OldEmissary:** {scroll_all}
At court, ill rumors
run about your name.
‖

They say you are leagued with
Prince Quan of Leinster and
King Eldigan to raise rebellion,‖

and to that end you even
shelter the prince of Isaach…
**Sigurd:** {pause 16}What? Absurd!
Who would say such a thing…
{wait_press}
**OldEmissary:** {scroll_all}
Duke Reptor, and Lord Lombard.
**Sigurd:** {pause 16}I see… Those two lords
hate my father, but even so,
what a bitter slander…{wait_press}
**OldEmissary:** {scroll_all}
They envy Lord Byron, for
Prince Kurth leans on him
above all others.‖

Once the prince is king,
those two will lose their places.
They fear it, no doubt.‖

In any case,
you would do well to take care.
**Sigurd:** {pause 16}I shall. And Lord Firat,
is the war in Isaach
not yet ended?{wait_press}
**OldEmissary:** {scroll_all}
By all reports, it is near done.
Your father and His Highness
will soon return in triumph.\
**Sigurd:** {pause 16}That Prince Kurth is safe
is the best of news.
But he has no queen.‖‖

Should ill befall him, the royal
blood would fail—as my father
has always feared.‖

**OldEmissary:** Indeed. We too have long urged
him to take a wife, yet…
**Sigurd:** {pause 16}Is there some reason?
{wait_press}
**OldEmissary:** {scroll_all}
Hm… This is a tale only a few
at court know…
‖

Long ago, the prince loved
a certain lady deeply, and even
now he cannot forget her.\
**Sigurd:** {pause 16}Why could they not
be wed?
{wait_press}
**OldEmissary:** {scroll_all}
That…
To you I will tell all.
Some twenty years ago,{play_sfx2b $E4}{wait_press}{play_song $62}{pause 15}{scroll}

the prince fell in love
with the Duke of Velthomer’s
fair wife… another man’s wife.‖

The duke had a roving eye
and kept many mistresses.
The prince, an upright man,‖

felt only pity at first, I think,
but in time the two came
to love one another deeply…‖

Then the duke, mad with rage,
took his own life, leaving
a letter cursing them both.‖

Unable to bear it, his lady too
vanished from sight. Her name
was… Sigyn, I believe.\
**Sigurd:** {pause 16}…Can such a thing be…
Then Lord Arvis’s mother…
{wait_press}
**OldEmissary:** {scroll_all}
Just so.
Lord Arvis was but seven or so.‖

To lose both parents at once…
The poor boy.\
**Sigurd:** {pause 16}I see…
All the same, I pity the prince.
And the lady, too…{wait_press}
**OldEmissary:** {scroll_all}
Ah, I have spoken idle words.
Court gossip is no concern
to a man of arms like you.‖

{font_0}Pray forget it.
This war with Augustria
will run a long while yet.‖

I look forward to the day
of your triumphant return.
{wait_press}

## Mackily Turns; Chagall Deceives Erinys

### Clement

#### `MackilySpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right Clement
{font_0}What? Even Anphony has fallen?
Hmm… so they do mean
to conquer all Augustria.‖

Then there is no choice but war.
Man the ballistae!
‖

Grannvale’s host must not
reach Augusta!
{wait_press}

### Erinys and Chagall

#### `MackilySpawn2`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Erinys
@right ChagallCh03
**Erinys:** {font_0}King Chagall,
how long must we wait?
‖

We must find Prince Lewyn
without a moment’s delay.
‖

We remain in this castle only
because you said you knew
where the prince lies.\
**ChagallCh03:** {pause 16}Ah, forgive me.
But now, at last, we know.
‖‖

They say Prince Lewyn is held
by Grannvale’s army. They have
invaded our land,‖

and seize innocent folk
at their whim, putting them
to death, it seems.‖

They hold the prince at Evans,
their stronghold, soon to die.
Make haste, or he is lost!‖

**Erinys:** Wh-what…
Understood. I ride for Evans
at once to free the prince.‖

Queen Rahna of Silesse bade us
avoid foreign strife,
but it cannot be helped.‖

We will strike Grannvale’s
host wherever we find it.
**ChagallCh03:** {pause 16}Oho, I could ask
for nothing better!
I am counting on you.{wait_press}
**Erinys:** {scroll_all}
Then, by your leave…
{wait_press}

### Chagall Alone

#### `MackilySpawn3`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@right ChagallCh03
{font_0}Heh. She’s gone… stupid woman.
Send out Augusta’s knights too!
We settle this in one stroke!{wait_press}

## Lewyn and Erinys

#### `LewynErinysTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Lewyn
@right Erinys
**Lewyn:** {font_0}Erinys?!
What are you doing here?
**Erinys:** {pause 16}What? You are… surely not…
Prince Lewyn?
In such garb—why?!{wait_press}
**Lewyn:** {scroll_all}
Oh, these clothes?
I’m a wandering minstrel now.
Suits me, doesn’t it?\
**Erinys:** {pause 16}…But why…
‖‖

…I heard you were held
prisoner in Evans, and came
flying here in haste…‖

**Lewyn:** Me, a prisoner in Evans?
Who told you that tale?
**Erinys:** {pause 16}King Chagall of Augusta…
{wait_press}
**Lewyn:** {scroll_all}
Aha.
Erinys, you’ve been had.
‖

An honest heart’s fine, but
you can’t go through life
acting like that.‖

Mind, I’d hate to see you
grow worldly like Silvia…
**Erinys:** {pause 16}Lord Lewyn, who is Silvia…?
{wait_press}
**Lewyn:** {scroll_all}
Ah, well… never mind.
Anyway, why are you here?
**Erinys:** {pause 16}Why, to bring you
home to Silesse, of course.
‖‖

It is near two years since you
left without a word, and Queen
Rahna is sick with grief.‖

I beg you to return with me.
‖

**Lewyn:** If I return, by my father’s will
I must take the throne.
‖

My uncles will never stand
for it. One wrong step and
it’s civil war, just like here.‖

And it’s the folk who suffer
most. Let whoever wants
the crown take it.‖

I like my free life as it is.
Rule? Not for me.
‖

My uncles are welcome
to the whole thing.
**Erinys:** {pause 16}That cannot be. Silesse’s royal
house bears the blood of
Forseti, god of the wind.‖‖

And you alone, my prince,
have inherited that power.
‖

None but you can carry on
the royal line, and all the
people pray for it.‖

Lord Lewyn…
Lady Rahna was weeping.
Please… please come home.‖

**Lewyn:** Erinys…
No need for you to weep too.
‖

Give me a break.
I can’t stand up to tears.
‖

All right.
Let me think a little longer.
Once I decide, I’ll go to Mother.\
**Erinys:** {pause 16}Then until you return,
let me stay at your side.
‖‖

I will send my riders home
with word that you are safe.
{wait_press}{play_sfx2b $E4}{scroll}

**Lewyn:** No use saying no, is there?
All right.
{play_song $73}‖

I’ll ride with Lord Sigurd
a while. We get on, somehow—
and his camp’s full of beauties.‖

Make friends with them.
They might rub a little
polish onto you.\
**Erinys:** {pause 16}…Yes, my prince.
{wait_press}
**Lewyn:** {scroll_all}
Hey, hey—I’m only teasing.
Don’t take it to heart.
‖

You’re far too earnest, Erinys.
…You’re as pretty as anyone.
You’re fine just as you are.\
**Erinys:** {pause 16}Y-yes… I mean, no…
{wait_press}

## Mackily Taken

#### `MackilySeized`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Sigurd
@right YoungOifey
**Sigurd:** {font_0}Good. Mackily is taken.
Next is the royal city, Augusta.
**YoungOifey:** {pause 16}Yes, Lord Sigurd.
Word is a great host still
waits in Augusta.‖‖

Please take care.
‖

**Sigurd:** Indeed. Knowing Chagall,
who can tell what he plots…
{wait_press}

## Augusta: Chagall, Manfroy and Sandima

### The Plot Behind the War

#### `AgustiSpawn1`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left ChagallCh03
@right Zane
**ChagallCh03:** {font_0}What? Even Mackily has fallen?!
Zane, there is no help for it.
Lead out every man we have!\
**Zane:** {pause 16}Sire, but…
{wait_press}
**ChagallCh03:** {scroll_all}
No back-talk! Go, at once!
@swap right PortraitDialogueManfroy
Chagall, this is unseemly.
You have not lost yet.
{wait_press}
**ChagallCh03:** {scroll_all}
You—Manfroy!
‖

Grr… I did as you bade me,
and look at this ruin!
What will you do now?!\
**Manfroy:** {pause 16}Heh heh heh. I said no more
than that if the king stood in
your path, you should slay him.‖‖

All else sprang from your
own ambition. Is it not so?
‖

**ChagallCh03:** Damn it… I never dreamed
Sigurd’s host was this strong…
‖

Manfroy, tell me.
What am I to do?
**Manfroy:** {pause 16}There is still a way.
‖‖

At the pinch, make use of that
whelp you hold in the dungeon—
Eldigan.‖

Even Sigurd could scarce
refuse his word.
‖

Go make your apologies to him
while yet you may.
‖

**ChagallCh03:** Y-yes, of course.
Eldigan will come to my aid.
Very well, I’ll do it.‖

{unload_portrait}{close_box}
**Manfroy:** {play_sfx2b $E0}{pause 30}{play_song $7A}{pause 80}Heh. The fool…
‖

@left Sandima
Hierophant Manfroy,
I witnessed Prince Kurth’s
slaying with my own eyes.\
**Manfroy:** {pause 16}Good. They dance to our tune
as merrily as we could wish.
‖‖

Of Naga’s blood, our sworn foe,
only that dotard remains—
his end is but a matter of time.‖

Once the dark god wakes again,
the world is ours…
‖

**Sandima:** Has Lord Arvis consented
to Your Grace’s offer?
**Manfroy:** {pause 16}He can scarce refuse.
Loptous’s blood runs in his veins.
‖‖

Should that come to light, he
would be seized and burned at
the stake as kin of the dark god.‖

Could a man of his pride
endure such shame?
‖

**Sandima:** Then he will betray the king,
and crown himself emperor…
**Manfroy:** {pause 16}Yes… yet that will not suffice.
‖‖

For Loptous to be born anew,
we need Arvis—and one more:
…that woman’s daughter…{wait_press}{play_sfx2b $E0}\

### Zane Rides Out

#### `AgustiSpawn2`
<!-- box: DIALOGUE (232px, 3 rows) -->

@right Zane
Ride out!
Count it an honor to die
for your homeland!{wait_press}

## Augusta Taken

### The Knight Ring

#### `EndingKnightRing`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Yves1
@right Lachesis
**Yves1:** {font_0}Lady Lachesis, we return now
to Nordion, but there is a gift
we would leave with you.‖

This is a Knight Ring.
By its magic, even one who is
no knight may strike and ride on.‖

It will surely serve you well.
Now, Princess, fare you well!{wait_press}

### Eldigan's Terms

#### `Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left YoungOifey
@right Sigurd
**YoungOifey:** {font_0}Lord Sigurd, King Chagall
is gravely hurt, but he lives.
The palace priests tend him.\
**Sigurd:** {pause 16}I heard someone bore the king
off the field. Who on earth
could it have been?{wait_press}{left}{scroll_all}

@swap left EldiganCh01
It was I, Sigurd.
…I rescued the king.
He is the last of Augusta’s blood.‖

Whatever sort of man he be,
he is still my liege lord.
I cannot let him die.\
**Sigurd:** {pause 16}Eldigan?!
You are safe!
‖‖

Thank Heaven. Word came you
were seized, and I have been
searching for you.‖

**EldiganCh01:** Aye, I managed.
But Sigurd, what is this?
‖

Your host holds Augusta,
the royal city,
‖

and word runs that Grannvale
has sent clerks to every castle,
as though we were its vassals.‖

Has Grannvale occupied Augustria
while my back was turned?
‖

Sigurd, answer me well—
or not even you will I spare!
**Sigurd:** {pause 16}Forgive me, Eldigan.
It sits no better with me
than it does with you.‖‖

Yet every lord of Augustria
save you took arms against us—
that much is fact.‖

So the king commanded me
to hold this land a while
and keep the peace.‖

Eldigan,
I beg you—wait one year.
‖

In one year peace will return,
and our bond with Augustria
will be mended.‖

Then we return home.
The king himself gave his word.
‖

**EldiganCh01:** I see… If you swear so far,
I can only trust you.
Very well… one year.‖

Till then I will guard
King Chagall at Madino,
in the north.‖

My Cross Knights lie quartered
at Sylvale’s fort even now,
‖

and should I choose,
they could rout Grannvale’s host
at any hour.‖

Break your word, and I too
will fight in earnest!
Mark me well, Sigurd!\
**Sigurd:** {pause 16}Of course. I will not betray you.
Trust me, Eldigan.
{wait_press}

## Talks

### Talk Dew-Lachesis

#### `DewLachesisTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Dew
@right Lachesis
**Dew:** {font_0}Miss Lachesis, there you are!
I found a neat sword, and I
want you to have it!\
**Lachesis:** {pause 16}My, what an unusual blade.
I’ve never seen its like…
{wait_press}
**Dew:** {scroll_all}
It’s a thief’s sword, sort of.
Give the bad lot a thrashing!
**Lachesis:** {pause 16}How kind… but may I truly
take it? Won’t you use it
yourself, Dew?{wait_press}
**Dew:** {scroll_all}
Aw, don’t sweat it!
Wouldn’t do much good in
my hands anyway…‖

Heh. Still, it’s a handy blade!
See you around!
{wait_press}

### Talk Deirdre-Ethlyn

#### `DeirdreEthlynTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Ethlyn
@right Deirdre
**Ethlyn:** {font_0}Lady Deirdre, are you unhurt?
Brother has been so worried
for you, dear sister.\
**Deirdre:** {pause 16}Lady Ethlyn…
Thank you.
I am quite well.‖‖

To be at Lord Sigurd’s side
is joy enough for me.
‖

**Ethlyn:** My brother is fortunate
to be loved by one so gentle.\
**Deirdre:** {pause 16}Lady Ethlyn,
there is a gift I would offer.
Please, take this.{wait_press}
**Ethlyn:** {scroll_all}
Why… a Light Brand?
You would give something
so precious to me?\
**Deirdre:** {pause 16}Yes. I hope it may serve you.
{wait_press}
**Ethlyn:** {scroll_all}
Thank you, Lady Deirdre!
I shall hold it as my treasure!
{wait_press}

### Talk Quan-Finn

#### `QuanFinnTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Quan
@right Finn
**Quan:** {font_0}Finn, in this war we face
Augustria’s knights—not the
barbarians of Verdane.‖

With our old arms, a hard
fight cannot be escaped.
Take this lance.\
**Finn:** {pause 16}A Brave Lance…
am I truly worthy of it?
{wait_press}
**Quan:** {scroll_all}
You are more than my squire;
you are a knight Leinster
cannot lose in this war.‖

It is little enough I can do
for you now, but take it.
**Finn:** {pause 16}You have my thanks,
Lord Quan.
{wait_press}

### Talk Sigurd-Lewyn

#### `SigurdLewynTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Sigurd
@right Lewyn
**Sigurd:** {font_0}You are Lewyn?
I hear you saved the village.
You have my thanks.‖

They called you a minstrel;
I did not expect magic.
**Lewyn:** {pause 16}{font_0}Magic’s all part of the act.
So you’re Lord Sigurd.
‖‖

Marching into another land
just to make war—you must
have time on your hands.‖

**Sigurd:** {font_0}You seem angry.
**Lewyn:** {pause 16}Of course I am! Spare a thought
for folk who work this land.
‖‖

Play at war all you like,
but we’re the ones
who pay for it!‖

**Sigurd:** {font_0}Forgive me. You speak truly.
I have done the people of
this land a great wrong.\
**Lewyn:** {pause 16}Smooth words come cheap.
If you truly mean it, why not
pack up and go home now?{wait_press}
**Sigurd:** {scroll_all}
{font_0}Yes… very well.
I will speak with the others.
**Lewyn:** {pause 16}{font_0}Hey, hey—you’re serious?
{wait_press}
**Sigurd:** {scroll_all}
{font_0}Of course.
I have weighed it long enough.
Your words decide it.‖

I will end this war,
and treat with King Chagall.
**Lewyn:** {pause 16}{font_0}Nothing you say will reach him.
‖‖

Pull Grannvale’s host back,
and he’ll execute every soul
who aided you, one by one.‖

Could you live with that?
‖

**Sigurd:** {font_0}That… but…
**Lewyn:** {pause 16}{font_0}Ha ha. Enough, then.
You’re the man I took you for.
Count me in to aid you too.{wait_press}
**Sigurd:** {scroll_all}
{font_0}Wait—who on earth are you…
**Lewyn:** {pause 16}Just a traveler… a minstrel.
{wait_press}

### The Sentry in the Mountains

#### `MountainArmorTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

{left}{load_unit1_portrait}\
@right Soldier2
{font_0}Yaawn… Alone on a mountain.
What a rotten post.
‖

Sure, just up ahead waits
our pride, the ballista…
{wait_press}Hm! Someone’s there!{play_sfx2b $C0}{pause 15}{left}{unload_portrait}
**Soldier2:** {scroll}
Just my imagination…
{wait_press}

### Talk Beowulf-Lachesis

#### `BeowulfLachesisTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Beowulf
@right Lachesis
**Beowulf:** {font_0}Well, well. So you’re
the princess of Nordion.
**Lachesis:** {pause 16}How rude! Who are you?!
{wait_press}
**Beowulf:** {scroll_all}
{font_0}Oh, pardon me.
Name’s Beowulf—a sellsword.
**Lachesis:** {pause 16}{font_0}And what business
do you have with me?
{wait_press}
**Beowulf:** {scroll_all}
{font_0}Just one word to say.
War’s no game.
‖

A fledgling like you
fluttering underfoot is
trouble for the rest of us.‖

If you’re a princess, act it—
sit quiet in your castle.
**Lachesis:** {pause 16}{font_0}Why, you have no right
to speak to me so!
Mind your own affairs!{wait_press}
**Beowulf:** {scroll_all}
{font_0}Heh. Eldigan’s sister, all right.
No shortage of spirit, at least.
**Lachesis:** {pause 16}{font_0}What? …You know my brother?
{wait_press}
**Beowulf:** {scroll_all}
{font_0}Aye, we go back a long way.
He asked me to mind you—
that’s why I’m meddling.\
**Lachesis:** {pause 16}{font_0}Oh, I see…
Forgive me.
{wait_press}
**Beowulf:** {scroll_all}
{font_0}Never mind it.
Come—I’ll teach you a trick
or two. For Eldigan’s sake.\
**Lachesis:** {pause 16}{font_0}Yes, please!
{wait_press}

### Talk Alec-Silvia

#### `AlecSilviaTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Alec
@right Silvia
**Alec:** {font_0}Oh, so you’re Silvia.
Well, now—you’re cute.
**Silvia:** {pause 16}{font_0}Huh. I figured everyone around
was a stuffed shirt, but
at least one of you is normal.{wait_press}
**Alec:** {scroll_all}
{font_0}You bet. I’m the only one.
I’m fond of girls like you.
**Silvia:** {pause 16}{font_0}Thanks!
{wait_press}
**Alec:** {scroll_all}
{font_0}When we have some free time,
let’s talk proper. All right?
**Silvia:** {pause 16}{font_0}Sure! I’ll show you my dance.
‖‖

A special one I’ve never shown
a soul. Makes me blush a little,
but for you, I’ll dance it.‖

**Alec:** {font_0}R-really… Well, I’ll be
looking forward to it…
{wait_press}

### Talk Silvia-Sigurd

#### `SilviaSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Silvia
@right Sigurd
**Silvia:** {font_0}Oh! It’s Lord Sigurd!
**Sigurd:** {pause 16}{font_0}Hm? A dancer?
This is a battlefield.
Go back to the castle.{wait_press}
**Silvia:** {scroll_all}
{font_0}Don’t you know who I am?
I’m Silvia! But you can
call me Silvi!\
**Sigurd:** {pause 16}{font_0}…Forgive me, but I have no
time to mind children.
Be a good girl and go home.{wait_press}
**Silvia:** {scroll_all}
{font_0}Hmph…
Calling a woman of my charms
a child.‖

Maybe Lord Sigurd’s a bit
of a bore after all…
**Sigurd:** {pause 16}{font_0}Hey, I can hear you.
{wait_press}
**Silvia:** {scroll_all}
{font_0}Ah, suit yourself.
I’m a battlefield flower,
and I’ll fall in style!\
**Sigurd:** {pause 16}{font_0}This girl… I give up.
{wait_press}

### Talk Erinys-Sigurd

#### `ErinysSigurdTalk`
<!-- box: DIALOGUE (232px, 3 rows) -->

@left Erinys
@right Sigurd
**Erinys:** {font_0}Are you Lord Sigurd?
**Sigurd:** {pause 16}{font_0}I am. And you?
{wait_press}
**Erinys:** {scroll_all}
{font_0}I am Erinys, knight of Silesse.
To guard Prince Lewyn,
I will ride with you a while.\
**Sigurd:** {pause 16}{font_0}Prince Lewyn?
What are you talking about?
{wait_press}
**Erinys:** {scroll_all}
{font_0}Lord Lewyn is the rightful
heir of Silesse’s royal house,
‖

who bears the power of Ced,
Crusader of the wind.
**Sigurd:** {pause 16}{font_0}What—that Lewyn?!
I felt there was more to him,
but not a prince of Silesse!‖‖

But why become a bard…?
‖

**Erinys:** {font_0}There are reasons, but it is
not my place to tell them.
Please leave him be a while.\
**Sigurd:** {pause 16}{font_0}Understood.
I will treat him as before.
‖‖

Well, Erinys, a pegasus knight
at our side is a great boon.
I count upon you.‖

**Erinys:** {font_0}Yes! Leave it to me!
{wait_press}

## Events

### Arden Finds a Ring

#### `ArdenPursuitRing`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Arden
{font_0}…Ah, it’s lonely…
Here I am, tough and strong,
and they all laugh at me…‖

If I could only strike twice
like Alec, I’d pull my weight
a bit more…‖

Then maybe even I’d find
a sweetheart…
Ah, well… a man’s lot is hard.‖

Hm? What’s this old ring?
Looks like a magic one.
Let’s try it on…‖

Hm… mmm…!
Wh-what’s this feeling?!
Whoa—now I can strike twice…{wait_press}

### Chulainn in the Arena

#### `ChulainnRecruitment`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

@left Chulainn
{right}{open_box}{load_slot_portrait}\
**Chulainn:** {font_0}…To best me, who had never
once known defeat…
Who on earth are you?‖

There was fire in your blade.
You fight for something
you believe in.‖

Till now I fought for gold alone.
…But watching you, even that
rings hollow.‖

If you will have me, I would
fight beside you. Let this sword
serve some greater cause.{wait_press}

## Villages and Civilians

### Village (Bargain Band)

#### `VillageBargainBand`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungWoman
Thank you for saving us.
Take this—it’s dear to me.
‖

Pretty bracelet, isn’t it?
Wear it, and the shopkeepers
will cut you a fair deal.{wait_press}

### Village 1: Clement's Staff

#### `Village1`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Beware the lord of Mackily,
Father Clement.
‖

He wields a holy staff
called the Sleep staff.
‖

Go near him carelessly,
and he’ll put you to sleep—
you won’t stir a finger.{wait_press}

### Village 2: The Late King

#### `Village2`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Augustria’s late king was
a fine lord. With his sudden
death, we’re all at a loss.‖

With only Prince Chagall to
follow him, this realm hasn’t
long to stand, I fear.‖

If only Lord Eldigan
could be our king…
{wait_press}

### Village 3: Eldigan Is Too Honest

#### `Village3`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}King Eldigan’s too upright.
That’s how the likes of
King Chagall snared him…‖

Please—
save Lord Eldigan.
{wait_press}

### Village 4: The Witch Hunts

#### `Village4`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianYoungMan
Is it true the kin of the dark
god Loptous still live?
‖

In big towns like Augusta
and Mackily, every year
folk are burned at the stake‖

in the name of witch-hunting.
Not a crime to their names—
it’s a foul business!{wait_press}

### Village 5: Macbeth

#### `Village5`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}Macbeth, the lord of Anphony,
is a dirty swindler.
He’s bled us dry for years.‖

He ought to drop dead!
{wait_press}

### Village 6: Mystletainn

#### `Village6`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right Civilian2
{font_0}King Eldigan of Nordion
comes of Hodr the Bold,
one of the Twelve Crusaders.‖

His demon sword Mystletainn,
with Chalphy’s Tyrfing
and Isaach’s Balmung,‖

ranks among the mightiest
blades in all the world.{wait_press}

### Village 7: Gossip

#### `Village7`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
{font_0}Hey, you—what do you think?
‖

King Eldigan of Nordion and
his sister, Princess Lachesis—
aren’t they a bit too close?‖

We talk of it all the time.
Eh? Time on our hands?
Well, pardon me!{wait_press}

### Village 8: War

#### `Village8`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianWoman
War’s a hateful thing.
Always the women and children
left to weep.‖

Go home to your sweetheart,
for her sake.{wait_press}

### Village (Armorslayer)

#### `VillageArmorslayer`
<!-- box: macroMapDialogue (232px, 3 rows) -->

@right CivilianOldMan
{font_0}Oh-ho, well met!
Take this blade for your pains.
‖

It’s called an Armorslayer—
a wondrous sword that cleaves
through the hardest plate.‖

If you’ve no use for it, sell it
at a pawnshop. It’ll fetch
a handsome price.{wait_press}

## Battle Quotes

### Battle Lewyn-Erinys

#### `LewynErinysBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Erinys
{font_0}Prince Lewyn?!
No, it cannot be…
{wait_press}

### Battle Erinys-Chagall

#### `ErinysChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Erinys
**ChagallCh03:** {font_0}Heh heh. You…
Caught on at last,
stupid woman!\
**Erinys:** {pause 16}{font_0}Chagall! How dare
you deceive me!
Prepare yourself!{wait_press}

### Battle Lachesis-Chagall

#### `LachesisChagallBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ChagallCh03
@right Lachesis
**ChagallCh03:** {font_0}Eldigan’s sister…
You turn your blade
on me?\
**Lachesis:** {pause 16}{font_0}You are no king!
Give back my brother!
{wait_press}

### Battle Lachesis-Elliot

#### `LachesisElliotBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left ElliotCh02
@right Lachesis
**ElliotCh02:** {font_0}Princess Lachesis,
give in. Be my wife,
and keep your life.\
**Lachesis:** {pause 16}{font_0}Keep back! Vile cur!
‖

I would sooner die
than be your wife!{wait_press}

### Battle Beowulf-Waltz

#### `BeowulfWaltzBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Waltz
@right Beowulf
**Waltz:** {font_0}Heh. Beowulf.
Too green to face me.
**Beowulf:** {pause 16}{font_0}True… but I’m hired.
Orders are orders…
{wait_press}

### Battle Lewyn-Macbeth

#### `LewynMacbethBattleQuote`
<!-- box: SET_PRECOMBAT_DIALOGUE (160px, 3 rows) -->

@left Macbeth
@right Lewyn
**Macbeth:** {font_0}Wh-what are you…
**Lewyn:** {pause 16}{font_0}So you’re Macbeth?
Unfit to be a king.
Give it up…{wait_press}

### Battle Elliot

#### `ElliotBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ElliotCh02
{font_0}Gah… Grannvale,
here?!
‖

Then I’ll sweep
the lot of you away!
{wait_press}

### Battle Philip

#### `PhilipBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Philip
{font_0}Grannvale…
While I draw breath,
Heirhein stands!{wait_press}

### Battle Bordo

#### `BordoBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Bordo
{font_0}Grannvale’s host?!
Useless, every
last one of them!‖

I’ll face you myself!
{wait_press}

### Battle Macbeth

#### `MacbethBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Macbeth
{font_0}N-no… Grannvale?!
Curse those rogues—
after all I paid them!‖

Ugh… then I must
face you myself!
{wait_press}

### Battle Waltz

#### `WaltzBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Waltz
{font_0}Just work.
No hard feelings.
{wait_press}

### Battle Beowulf

#### `BeowulfBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Beowulf
{font_0}I hold no grudge,
but a man must live.
{wait_press}

### Battle Clement

#### `ClementBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Clement
{font_0}Curse you, invaders!
If it comes to this,
I face you myself!{wait_press}

### Battle Zane

#### `ZaneBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Zane
{font_0}Damn you, Grannvale…
On a soldier’s pride,
I end you all!{wait_press}

### Battle Erinys

#### `ErinysBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right Erinys
{font_0}Knights of Grannvale,
return Prince Lewyn!
{wait_press}

### Battle Chagall

#### `ChagallBattleQuote`
<!-- box: SET_BATTLE_OR_DEATH_QUOTE (160px, 3 rows) -->

@right ChagallCh03
{font_0}Tch… Think me weak?
As if the likes of you
could bring me low!{wait_press}

## Deaths

### Death Elliot

#### `DeathQuote/Gen1EnemyNPC/ElliotCh02`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ElliotCh01
{font_0}Damn it… why always
Eldigan… only him…{pause 200}\

### Death Philip

#### `DeathQuote/Gen1EnemyNPC/Philip`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Philip
{font_0}Lord Bordo…
forgive me…{pause 200}\

### Death Bordo

#### `DeathQuote/Gen1EnemyNPC/Bordo`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Bordo
{font_0}Gah… My castle…{wait_press}

### Death Macbeth

#### `DeathQuote/Gen1EnemyNPC/Macbeth`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Macbeth
{font_0}Guh… why me…{pause 200}\

### Death Waltz

#### `DeathQuote/Gen1EnemyNPC/Waltz`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Waltz
{font_0}N-no… someone
could best me…{pause 200}\

### Death Beowulf

#### `DeathQuote/Gen1EnemyNPC/Beowulf`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Beowulf
{font_0}Ugh… just my luck…{pause 200}\

### Death Clement

#### `DeathQuote/Gen1EnemyNPC/Clement`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Clement
{font_0}Ngh… Remember this…{pause 200}\

### Death Erinys

#### `DeathQuote/Gen1EnemyNPC/Erinys`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Erinys
{font_0}Ah… Lady Rahna…
forgive me…{pause 200}\

### Death Zane

#### `DeathQuote/Gen1EnemyNPC/Zane`
<!-- box: battle/death quote (160px, 3 rows) -->

@right Zane
{font_0}Ngh… So this is
the end of Augustria…{pause 200}\

### Death Chagall

#### `DeathQuote/Gen1EnemyNPC/ChagallCh02`
<!-- box: battle/death quote (160px, 3 rows) -->

@right ChagallCh03
{font_0}Ugh… w-wait…
my life, at least…{pause 200}\
