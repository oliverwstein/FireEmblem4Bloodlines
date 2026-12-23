# Epilogue

<!-- folder: Epilogue -->

## The Throne Room: Belhalla

- `Epilogue/Belhalla`: {asmc rlASMCSetBelhallaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Seliph

#### `Epilogue/Seliph_JuliaDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}

#### `Epilogue/Piece_Seliph_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right OldLewyn
{font_0}Well done, Seliph. You bore
much sorrow to come so far.
{pause 96}{scroll}

**Seliph:** Lewyn, we have won the war,
but the world lies in ruin.
What must we do now?\
**OldLewyn:** {pause 32}To raise these ruined realms,
every soul must join hands
and share the burden.{pause 96}{scroll_all}

For that, they need leaders.
Each heir of Crusader blood
must return home to rule,{pause 96}{scroll}

and, working as one,
build a new world
where all may live in peace.{pause 96}{scroll}

**Seliph:** A new world…
**OldLewyn:** {pause 32}{font_0}Indeed. And you, Seliph,
shall be King of Grannvale.
{pause 96}{scroll_all}

As King of Grannvale,
yours is the charge
to guide all this world.{pause 96}{scroll}

**Seliph:** I—King of Grannvale?!

#### `Epilogue/Piece_Seliph_JuliaDead`
<!-- box: map/default (232px, 3 rows) -->

{right}{pause 32}{font_0}Yes. None remained of
Grannvale’s royal blood
save you and Julia.{pause 96}{scroll_all}

Yet Julia vanished in the war.
{pause 96}{scroll}

{left}{font_0}Julia… I swore to protect her…
It is my fault…
{right}{pause 32}{font_0}Seliph, let not Julia’s death
be in vain.
{pause 96}{scroll_all}

She bore a cruel fate
and fought on to the end.
{pause 96}{scroll}

For in her lived the heart of
Deirdre, who died grieving
her own mistake.{pause 96}{scroll}

You understand, Seliph: you
must carry on the will of
all who were lost.{pause 96}{scroll}

The people watch over you.
Never forget the light
they sought.{pause 96}{scroll}

{left}{font_0}Yes… I understand, King Lewyn.
{pause 96}{scroll}

To make amends to Julia too,
I will give all my strength.
{pause 96}\

- `Epilogue/Seliph_JuliaDead_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}{asmc rlASMCEpilogueSeliphLoverCallJuliaDead}

#### `Epilogue/Seliph_JuliaAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{scroll}

{close_box}{unload_portrait}{pause 32}\
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaAlive`
<!-- box: map/default (232px, 3 rows) -->

{right}{pause 32}{font_0}Yes. None remain of
Grannvale’s royal blood
save the two of you.{pause 96}{scroll_all}

Beside Julia, you must carry
on the will of the fallen.
{pause 96}{scroll}

The people watch over you.
Never forget the light
they sought.{pause 96}{scroll}

{left}{font_0}Yes… I understand, King Lewyn.
I will give all my strength.
{right}{pause 32}{font_0}Julia,
{pause 96}{scroll_all}

{left}{close_box}{unload_portrait}
@left JuliaHand
{right}are you willing as well?
{pause 96}{scroll}

**JuliaHand:** {font_0}Yes. I wish to aid Lord
Seliph… no, my brother.
{pause 96}{scroll}

However hard the road may be,
I will not run away…
{pause 96}\

- `Epilogue/Seliph_JuliaAlive_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{asmc rlASMCEpilogueSeliphLoverCallJuliaAlive}

#### `Epilogue/Lover_Seliph_JuliaAlive_All`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}Lady {unit1_name},
please aid Brother Seliph.
{right}{pause 32}{font_0}Yes, gladly!
But what of you, Lady Julia?…
{pause 96}{left}{scroll_all}

{font_0}I…
I will make amends to
Lord Sigurd.{pause 96}{scroll}

For that was
Mother Deirdre’s wish…
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Lover_Seliph_JuliaDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, if I may be of
use, I will do anything.
{pause 96}{scroll}

I cannot replace Lady Julia,
but let me be your strength.
{pause 96}{scroll}

{left}{font_0}Thank you, {unit1_name}.
You alone sustain me now.
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Lover_Seliph_JuliaDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, if I can help,
I’ll do anything at all.
{pause 96}{scroll}

I can’t replace Lady Julia,
but I want to stand by you.
{pause 96}{scroll}

{left}{font_0}Thank you, {unit1_name}.
You alone sustain me now.
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

### Belhalla: The End

#### `Epilogue/BelhallaEnd`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{pause 32}{font_0}It is nearly time for the others
to return from the field.
{pause 96}{scroll}

Seliph, your first duty as king:
give them all your thanks.
{pause 96}\

## The Throne Room: Isaach

- `Epilogue/Isaach`: {asmc rlASMCSetIsaachEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Shannan

#### `Epilogue/Shannan`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Shannan_Start}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Piece_Shannan_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Shannan
{font_0}Seliph, I am going home.
Isaach’s people wait for me.
{pause 96}{scroll}

**Seliph:** {font_0}Shannan, I know not how to
thank you.
{pause 96}{scroll}

All those years you kept me.
I owe you everything.
**Shannan:** {pause 32}Your father, Lord Sigurd,
saved me, and Lady Deirdre
cherished me.{pause 96}{scroll_all}

But by my fault, Lady Deirdre
was lost. I cannot forget
that hour.{pause 96}{scroll}

Seliph—it is I who must
beg your pardon.
{pause 96}{scroll}

**Seliph:** {font_0}No. Only through you and
Isaach’s folk am I alive today.
{pause 96}{scroll}

Isaach is my home.
I will never forget it.
**Shannan:** {pause 32}{font_0}Hear those words, and Isaach’s
people will rejoice.
{pause 96}{scroll_all}

#### `Epilogue/Piece_Shannan_End`
<!-- box: map/default (232px, 3 rows) -->

{left}{font_0}Shannan, you are a brother
to me. Never forget that.
{right}{pause 32}I pledged my sword
to King Seliph. So long as I live,
I will not forget…{pause 96}\

#### `Epilogue/Shannan_WithLover`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Shannan_Start}{asmc rlASMCEpilogueShannanLoverCall}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Lover_Shannan_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Shannan, you speak
as though to a little brother.
Seliph is King of Grannvale.{right}{pause 32}{unit1_name}{font_0}… True enough.
From now on, I must call him
King Seliph.{pause 96}{scroll_all}

Or would “Your Majesty”
be more fitting?
{pause 96}{scroll}

{left}{font_0}Forgive me…
It pains you to part from
Lord Seliph, does it not?{pause 96}{scroll}

I am sorry…
That was cruel of me to say…
{right}{pause 32}{font_0}Heh… Never mind it.
I cannot lie to you.
{pause 96}{left}{scroll_all}

{font_0}Lord Shannan…
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Lover_Shannan_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Honestly, Lord Shannan—
you talk like he’s your kid
brother, and he’s King now!{right}{pause 32}{unit1_name}{font_0}… True enough.
From now on, I must call him
King Seliph.{pause 96}{scroll_all}

Or would “Your Majesty”
be more fitting?
{pause 96}{scroll}

{left}{font_0}Oh, you’re mad at me—
I see… It really hurts to
part from him, doesn’t it?{pause 96}{scroll}

I’m sorry…
I shouldn’t have said that…
{right}{pause 32}{font_0}Heh… Never mind it.
I cannot lie to you.
{pause 96}{left}{scroll_all}

{font_0}Lord Shannan…
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

### Scathach

#### `Epilogue/Scathach_ShannanDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanDead}

#### `Epilogue/Piece_Scathach_ShannanDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Scathach
{font_0}Lord Seliph, I am going home.
In late King Shannan’s stead,
I must defend Isaach.{pause 96}{scroll}

**Seliph:** {font_0}Yes, Scathach. With Shannan
gone, none remains of Isaach’s
royal line save you.{pause 96}{scroll}

I trust Isaach’s people to you.
**Scathach:** {pause 32}{font_0}Yes—on my life!
{pause 96}\

- `Epilogue/Scathach_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}

#### `Epilogue/Scathach_ShannanAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}

#### `Epilogue/Piece_Scathach_ShannanAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Scathach
{font_0}Lord Seliph, I go home with
the king to aid Lord Shannan
and rebuild Isaach.{pause 96}{scroll}

**Seliph:** {font_0}Yes, Scathach.
King Shannan needs you.
{pause 96}{scroll}

For your late mother Ayra’s
sake too, aid the folk
of Isaach.\
**Scathach:** {pause 32}{font_0}Yes—on my life!
{pause 96}\

- `Epilogue/Scathach_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_All`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You look happy, {unit2_name}.
Does going home please you
so much?{right}{pause 32}{font_0}Of course it does, {unit1_name}.
It’s the land where I grew up.
{pause 96}{left}{scroll_all}

{font_0}I see… More than me?
{right}{pause 32}{font_0}Eh?…
{pause 96}{left}{scroll_all}

{font_0}Say, {unit2_name}—
may I come along with you?
{right}{pause 32}{font_0}To Isaach? You?
You’d come with me?
{pause 96}{left}{scroll_all}

{font_0}Yes…
{right}{pause 32}{font_0}Thank you, {unit1_name}.
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You look happy, {unit2_name}—
though I understand why.
We can finally go home.{right}{pause 32}{font_0}Yeah, you too, {unit1_name}.
Isaach is where we grew up,
after all.{pause 96}{left}{scroll_all}

{font_0}Yes…
{right}{pause 32}{font_0}You’ll come home with me,
won’t you, {unit1_name}?
{pause 96}{left}{scroll_all}

{font_0}Yes… I mean to.
{right}{pause 32}{font_0}Good. That puts my mind
at ease.
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_JeanneNanna`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You look sad, {unit2_name}…
You still cannot let go of
Lord Shannan, can you?{right}{pause 32}{font_0}How could I? He was like a
father to my sister and me.
I’ll never forget him.{pause 96}{left}{scroll_all}

{font_0}I see… Am I not enough
beside you?
{right}{pause 32}{font_0}Eh?… {unit1_name},
do you mean that?
{pause 96}{left}{scroll_all}

{font_0}Yes—if you’ll have me,
{unit2_name}…
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You look sad, {unit2_name}…
You still cannot let go of
Lord Shannan, can you?{right}{pause 32}{font_0}How could I? He was like a
father to my sister and me.
I’ll never forget him.{pause 96}{left}{scroll_all}

{font_0}I see… Am I not enough
beside you?
{right}{pause 32}{font_0}Eh?… {unit1_name},
do you mean that?
{pause 96}{left}{scroll_all}

{font_0}Yes—if you’ll have me,
{unit2_name}…
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You look sad, {unit2_name}…
You still can’t let go of
Lord Shannan?{right}{pause 32}{font_0}How could I? He was like a
father to my sister and me.
I’ll never forget him.{pause 96}{left}{scroll_all}

{font_0}I see… Am I not enough
beside you?
{right}{pause 32}{font_0}Eh?… {unit1_name},
you’ll come with me?
{pause 96}{left}{scroll_all}

{font_0}Yeah—if you’ll have me,
{unit2_name}…
{pause 96}\

### Dalvin

#### `Epilogue/Dalvin_ShannanDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}

#### `Epilogue/Piece_Dalvin_ShannanDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Dalvin
{font_0}Lord Seliph, I am going home.
{pause 96}{scroll}

In late King Shannan’s stead,
we must defend Isaach
ourselves.{pause 96}{scroll}

**Seliph:** {font_0}Yes, Dalvin. With King Shannan
gone, Isaach’s royal line
has perished.{pause 96}{scroll}

I will do all I can—until
then, I trust Isaach’s defense
to you.\
**Dalvin:** {pause 32}{font_0}Yes—on my life!
{pause 96}\

- `Epilogue/Dalvin_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}

#### `Epilogue/Dalvin_ShannanAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}

#### `Epilogue/Piece_Dalvin_ShannanAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Dalvin
{font_0}Lord Seliph, I go home with
the king to aid Lord Shannan
and rebuild Isaach.{pause 96}{scroll}

**Seliph:** {font_0}Yes, Dalvin.
King Shannan needs you.
{pause 96}{scroll}

Stand together and help
the people of Isaach.
**Dalvin:** {pause 32}{font_0}Yes—on my life!
{pause 96}\

- `Epilogue/Dalvin_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}

### Larcei

#### `Epilogue/Larcei_ShannanDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Larcei
{font_0}Lord Seliph, I am going home.
In late King Shannan’s stead,
I will defend Isaach.{pause 96}{scroll}

**Seliph:** {font_0}Yes, Larcei. None remains
of Isaach’s royal line
save you.{pause 96}{scroll}

Isaach’s people have only you
to lean on. Please, guard them.
**Larcei:** {pause 32}{font_0}Yes, Lord Seliph—on my life!
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Piece_CreidneLarcei_End`
<!-- box: map/default (232px, 3 rows) -->

{unit2_name}{font_0}… I believe we will
meet again one day.
Be well…{pause 96}\

#### `Epilogue/CreidneLarcei_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I am going home.
{pause 96}{scroll}

**Seliph:** {font_0}I am sorry for {unit1_name}.
Forgive me…
{right}{pause 15}{font_0}No, the fault is mine.
I could not save him… Never
will I forget him…{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Larcei_ShannanAlive_ScathachDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Larcei
{font_0}Lord Seliph, I go home with
the king.
{pause 96}{scroll}

**Seliph:** {font_0}Hard as it will be, stay
strong. About Scathach…
**Larcei:** {pause 32}{font_0}No, I understand.
I am… proud of my brother…
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/CreidneLarcei_ShannanAlive_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go home with
my brother.
{pause 96}{scroll}

**Seliph:** {set_text dialogueEpilogue_Piece_CreidneLarcei_End}

### Creidne

#### `Epilogue/Creidne_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_CreidneLarcei_LoverDead}

#### `Epilogue/Creidne_ShannanAlive_DalvinDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Creidne
{font_0}Lord Seliph, I go home with
the king.
{pause 96}{scroll}

**Seliph:** {font_0}I am sorry about Dalvin.
Forgive me…
**Creidne:** {pause 32}{font_0}No—he died without regret.
I am… proud of my brother…
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Creidne_ShannanAlive_DalvinAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_CreidneLarcei_ShannanAlive_BrotherAlive}

### Deimne

#### `Epilogue/Deimne_MuirneDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneDead}

#### `Epilogue/Piece_Deimne_MuirneDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Deimne
{font_0}Lord Seliph…
{pause 96}{scroll}

**Seliph:** {font_0}Deimne, you go to Isaach too…
**Deimne:** {pause 32}{font_0}Yes. Thank you for everything.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}I’m so sorry about Muirne.
Forgive me…
**Deimne:** {pause 32}{font_0}That… was my fault.
Muirne, she… Lord Seliph…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Yes, I know.
We’ll meet again, Deimne—
one day, surely…\
**Deimne:** {pause 32}{font_0}Yes!
{pause 96}\

- `Epilogue/Deimne_MuirneDead_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneDead}{asmc rlASMCEpilogueDeimneLoverCallMuirneDead}

#### `Epilogue/Deimne_MuirneAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}

#### `Epilogue/Piece_Deimne_MuirneAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Deimne
{font_0}Lord Seliph…
{pause 96}{scroll}

**Seliph:** {font_0}Deimne, you go to Isaach too…
**Deimne:** {pause 32}{font_0}Yes. Thank you for everything.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}No, I’m the one who owes
you thanks.
**Deimne:** {pause 32}{font_0}Be well, Lord Seliph!
{pause 96}\

- `Epilogue/Deimne_MuirneAlive_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}{asmc rlASMCEpilogueDeimneLoverCallMuirneAlive}

#### `Epilogue/Lover_Deimne_MuirneAlive_All`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to…
{pause 96}{left}{scroll_all}

{font_0}Oh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
I want you to come with me.
{pause 96}{left}{scroll_all}

{font_0}Oh—truly?!
You’ll take me with you?
{right}{pause 32}{font_0}Yeah! If you’ll come.
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneAlive_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to.
What about you, {unit1_name}?
{pause 96}{left}{scroll_all}

Me?… I wonder what I’ll do…
{right}{pause 32}{font_0}…I want to go home with you,
{unit1_name}.
{pause 96}{left}{scroll_all}

{font_0}Why?
{right}{pause 32}{font_0}Because I love you, of course!
{pause 96}{left}{scroll_all}

{font_0}What foolishness are you
spouting?! …Oh, all right.
I’ll go home with you.{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneAlive_LindaTine`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to…
{pause 96}{left}{scroll_all}

{font_0}Oh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
I want you to come with me.
{pause 96}{left}{scroll_all}

{font_0}Oh—truly?!
You’ll take me with you?…
{right}{pause 32}{font_0}Yeah! If you’ll come.
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to.
What about you, {unit1_name}?
{pause 96}{left}{scroll_all}

Me?… I wonder what I’ll do…
{right}{pause 32}{font_0}…I want to go home with you,
{unit1_name}.
{pause 96}{left}{scroll_all}

{font_0}Wait—am I just filling in
for {child_sibling_name}?
{right}{pause 32}{font_0}No! It’s because I love you!
{pause 96}{left}{scroll_all}

{font_0}What foolishness are you
spouting?! …Oh, all right.
I’ll go home with you.{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to…
{pause 96}{left}{scroll_all}

{font_0}Oh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
I want you to come with me.
{pause 96}{left}{scroll_all}

{font_0}Wait—to take
{child_sibling_name}’s place?
{right}{pause 32}{font_0}No! I—it’s you I…
{pause 96}{left}{scroll_all}

{font_0}I’m sorry. I know.
I’ll come too—to Isaach.
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going back to Isaach,
{unit2_name}?
{right}{pause 32}{font_0}Yeah, I mean to…
{pause 96}{left}{scroll_all}

{font_0}Oh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
I want you to come with me.
{pause 96}{left}{scroll_all}

{font_0}Wait—to take
{child_sibling_name}’s place?
{right}{pause 32}{font_0}No! I—it’s you I…
{pause 96}{left}{scroll_all}

{font_0}Sorry, I know.
I’ll come too—to Isaach.
{pause 96}\

### Muirne

#### `Epilogue/Muirne_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Muirne
{font_0}Lord Seliph, thank you for
everything.
{pause 96}{scroll}

**Seliph:** {font_0}Muirne… I’m sorry.
**Muirne:** {pause 32}{font_0}Eh…?
{pause 96}\
**Seliph:** {scroll_all}
I let {unit1_name} die…
Surely he watches over you.
So keep heart.\
**Muirne:** {pause 32}{font_0}Yes, Lord Seliph…
{pause 96}\

#### `Epilogue/Muirne_DeimneDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Muirne
{font_0}Lord Seliph, thank you for
everything.
{pause 96}{scroll}

**Seliph:** {font_0}Muirne… you too…
**Muirne:** {pause 32}Isaach is the only home I have.
It’s lonely, but I must go…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}I’m sorry, Muirne…
{pause 96}\

#### `Epilogue/Muirne_DeimneAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Muirne
{font_0}Lord Seliph, thank you for
everything.
{pause 96}{scroll}

**Seliph:** {font_0}Muirne… you too…
**Muirne:** {pause 32}Isaach is the only home I have.
{pause 96}{scroll_all}

With big brother Deimne, I’ll
help rebuild Isaach.
{pause 96}{scroll}

**Seliph:** {font_0}Muirne…
{pause 96}\

### Isaach: The End

#### `Epilogue/IsaachEnd_Multiple`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{font_0}Folk of Isaach—
{set_text dialogueEpilogue_Piece_IsaachEnd_End}

#### `Epilogue/Piece_IsaachEnd_Start`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
{font_0}Now comes the hour of parting.

#### `Epilogue/Piece_Region_Start`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{left}{close_box}{unload_portrait}

#### `Epilogue/Piece_IsaachEnd_End`
<!-- box: map/default (232px, 3 rows) -->

Fare you well!
{pause 96}\

#### `Epilogue/IsaachEnd_Solo`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{set_text dialogueEpilogue_Piece_IsaachEnd_End}

## The Throne Room: New Thracia

- `Epilogue/NewThracia`: {asmc rlASMCSetNewThraciaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Leif

#### `Epilogue/Leif_AltenaDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}It is the least amends I owe
my sister Altena.
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Piece_Leif_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Leif
{font_0}Lord Seliph, I thank you
for everything. I am going
home to Leinster.{pause 96}{scroll}

I mean to rebuild the war-torn
realms of Thracia.
{pause 96}{scroll}

#### `Epilogue/Piece_Leif_End`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{scroll}

{left}{font_0}I see… Now that old Thracia
has fallen,
{pause 96}{scroll}

a heavy charge rests on you
as King of united Thracia.
{pause 96}{scroll}

Hard though it will be,
I pray you see it through.
{right}{pause 32}{font_0}Yes. Be well, Lord Seliph.
{pause 96}{left}{scroll_all}

{font_0}Long ago, my father Sigurd
and your father, Prince Quan,
were friends in life and death.{pause 96}{scroll}

Prince Leif, I pray that we
may be the same.
{right}{pause 32}{font_0}Yes! With all my heart!
{pause 96}\

#### `Epilogue/Leif_AltenaDead_WithLover`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}It is the least amends I owe
my sister Altena.
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaDead}\

#### `Epilogue/Leif_AltenaAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}My sister Altena wishes
the same.
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Leif_AltenaAlive_WithLover`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}My sister Altena wishes
the same.
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaAlive}\

#### `Epilogue/Lover_Leif_AltenaAlive_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Prince Leif… You’re leaving?…
{right}{pause 32}{unit1_name}{font_0}, you are coming
with me, are you not?
{pause 96}{left}{scroll_all}

{font_0}Eh? May I truly come?!
{right}{pause 32}{font_0}Of course. Lend me your aid—
I need your strength.
{pause 96}{left}{scroll_all}

{font_0}Y-yes…
{pause 96}\

#### `Epilogue/Lover_Leif_AltenaDead_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Prince Leif… You’re leaving?…
{right}{pause 32}{unit1_name}{font_0}, you are coming
with me, are you not?
{pause 96}{left}{scroll_all}

{font_0}Eh? May I truly come?!
{right}{pause 32}In my late sister’s stead,
lend me your aid.
I need your strength.{pause 96}{left}{scroll_all}

{font_0}Y-yes…
{pause 96}\

#### `Epilogue/Lover_Leif_Noble`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Prince Leif, are you leaving?
{right}{pause 32}{unit1_name}{font_0}, you are coming
with me, are you not?
{pause 96}{left}{scroll_all}

{font_0}Oh—may I truly?!
{right}{pause 32}{font_0}Of course. Lend me your aid—
I need your strength.
{pause 96}{left}{scroll_all}

{font_0}Y-yes!
{pause 96}\

#### `Epilogue/Lover_Leif_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Leif, you’re leaving?
{right}{pause 32}{unit1_name}{font_0}, you are coming
with me, are you not?
{pause 96}{left}{scroll_all}

{font_0}Eh? I can come along too?!
{right}{pause 32}{font_0}Of course. Lend me your aid—
I need your strength.
{pause 96}{left}{scroll_all}

{font_0}Oh, Lord Leif—I’m so happy!
{pause 96}\

### Altena

#### `Epilogue/Altena_LeifDead_ArionDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Altena_LeifDead}{font_0}About Arion…
{right}{pause 32}{font_0}That is…
all over now…
{pause 96}\

#### `Epilogue/Piece_Altena_LeifDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Altena
{font_0}Lord Seliph, I thank you
for everything. I am going
home to Leinster.{pause 96}{scroll}

I cannot leave the war-torn
lands of Thracia as they are.
{pause 96}{scroll}

In my brother Leif’s stead,
I will rebuild Leinster.
{pause 96}{scroll}

**Seliph:** {font_0}I see…
{pause 96}{scroll}

Now that Prince Leif is gone,
the fate of united Thracia
rests in your hands.{pause 96}{scroll}

Hard though it will be,
I pray you see it through.
**Altena:** {pause 32}{font_0}Yes. Be well, Lord Seliph.
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Altena_LeifDead_ArionAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Altena_LeifDead}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

#### `Epilogue/Piece_Altena_ArionAlive`
<!-- box: map/default (232px, 3 rows) -->

{font_0}If only Arion would lend
his strength as well…
{right}{pause 32}{font_0}Not yet—it is too soon.
Yet in time, perhaps…
{pause 96}\

#### `Epilogue/Altena_LeifAlive_ArionDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{font_0}I am sorry about Arion…
You loved him, did you not?
{right}{pause 32}{font_0}Speak of him no more!
It is… all over now…
{pause 96}\

#### `Epilogue/Piece_Altena_LeifAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Altena
**Seliph:** {font_0}Princess Altena…
You too return to Thracia…
**Altena:** {pause 32}{font_0}Yes. I mean to aid King Leif
and see Thracia made one.
{pause 96}{scroll_all}

It is the least amends I owe
King Travant, who raised me,
and Arion as well.{pause 96}{scroll}

**Seliph:** 

#### `Epilogue/Altena_LeifAlive_ArionAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

### Finn

#### `Epilogue/Finn_LeifDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Finn}A knight’s duty to his liege
is no more than he must do.
{pause 96}{scroll_all}

Yet I could not guard
Prince Leif.
{pause 96}{scroll}

Your praise only puts me
to shame.
{pause 96}{scroll}

{left}{font_0}Do not blame yourself so—
it grieves me too.
{pause 96}{scroll}

Sir Finn, I trust Thracia to
you. Please, aid its people.
{right}{pause 32}{font_0}Yes. That shall be my amends
to Lord Quan and Lord Leif.
I will give it all my strength.{pause 96}\

#### `Epilogue/Piece_Finn`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right AdultFinn
{font_0}Lord Seliph, I too return
home. May you stay well.
{pause 96}{scroll}

**Seliph:** Sir Finn, I thank you.
Through two generations, you
aided my father and me alike.{pause 96}{scroll}

I know not how to thank you…
**AdultFinn:** {pause 32}\

#### `Epilogue/Finn_LeifAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Finn}As a knight of Leinster, I only
kept faith with my liege—
no more than a knight must do.{pause 96}{scroll_all}

{left}{font_0}Sir Finn, I trust Thracia to
you. Aid Prince Leif and bring
peace to Thracia.{right}{pause 32}{font_0}Yes. That was Lord Quan’s
wish. I will give it all my
strength.{pause 96}\

### Hannibal

#### `Epilogue/Hannibal_CharlotDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}Charlot{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}

#### `Epilogue/Piece_Hannibal_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Hannibal
{font_0}King Seliph, I am in your debt.
I take my leave as well.
{pause 96}{scroll}

**Seliph:** {font_0}General Hannibal—
you return to Thracia too?
**Hannibal:** {pause 32}\

#### `Epilogue/Piece_Hannibal_CharlotCoirpreDead`
<!-- box: map/default (232px, 3 rows) -->

{font_0} is gone…
I have no heart for Thracia,
yet for the people I must go.{pause 96}{left}{scroll_all}

{font_0}I feel for your grief…
Thank you for all you have
done. Please be well…{pause 96}\

#### `Epilogue/Hannibal_CharlotAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

#### `Epilogue/Piece_Hannibal_CharlotCoirpreAlive`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Hm. The people wait.
I must deliver Thracia.
{pause 96}{left}{scroll_all}

{font_0}Indeed. Thracia needs your
strength to rebuild. Please,
guide the young ones.{pause 96}\

#### `Epilogue/Hannibal_CoirpreDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}Coirpre{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}

#### `Epilogue/Hannibal_CoirpreAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

### Charlot

#### `Epilogue/CharlotCoirpre_HannibalDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}

#### `Epilogue/Piece_CharlotCoirpre_HannibalDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you’re going too?
But why? General Hannibal
is gone…{right}{pause 32}{font_0}I know. But Thracia is
the land Father loved…
{pause 96}{scroll_all}

I want to carry on
Father’s will too!
{pause 96}{scroll}

**Seliph:** {font_0}I see… Forgive me, {unit2_name}.
I spoke without thinking…
{right}{pause 32}{font_0}No, Lord Seliph. I’m not
a child anymore. I understand.
{pause 96}{scroll_all}

I grieve for Father, but I
hold no grudge against anyone.
I’m the one who’s sorry.{pause 96}\

- `Epilogue/CharlotCoirpre_HannibalDead_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalDead}

#### `Epilogue/CharlotCoirpre_HannibalAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}

#### `Epilogue/Piece_CharlotCoirpre_HannibalAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you’re going home
with the general too?
{right}{pause 32}{font_0}Yes! Father and I will
rebuild Thracia together.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}I see. I envy you a little.
You’re fortunate, {unit2_name}.
{right}{pause 32}{font_0}Yes—Father is my pride.
Blood or no blood, I am
Hannibal’s son.{pause 96}\

- `Epilogue/CharlotCoirpre_HannibalAlive_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalAlive}

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You’re sweet, {unit2_name}.
From now on, I’ll be
your big sister.{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you’ll understand
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_JeanneNanna`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You’re sweet, {unit2_name}.
From now on, I’ll be
an elder sister to you.{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you’ll understand
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_LindaTine`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You’re sweet, {unit2_name}.
From now on, I’ll be
your big sister.{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you’ll understand
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You are sweet, {unit2_name}.
From now on, I will be
an elder sister to you.{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you will know
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Aren’t you sweet, {unit2_name}!
From now on, I’ll be
your big sister, okay?{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?
{pause 96}{left}{scroll_all}

{font_0}Ha—still such a kid!
Never mind, you’ll understand
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Keep heart, {unit2_name}.
You’re a man, aren’t you?
{pause 96}{scroll}

Don’t worry—from now on,
I’ll look after you.
{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you’ll understand
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Keep heart, {unit2_name}.
You are a man, are you not?
{pause 96}{scroll}

Do not worry—from now on,
I will look after you.
{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Still a child, {unit2_name}.
Never mind—you will know
soon enough.{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Cheer up, {unit2_name}.
{pause 96}{scroll}

Don’t worry—I’ll stay right
by your side from now on,
and be your big sister!{right}{pause 32}{font_0}Eh—you, {unit1_name}?
Wait, why?…
{pause 96}{left}{scroll_all}

{font_0}Oh, you really are a kid!
That’s what makes you sweet.
You’ll understand soon enough.{pause 96}\

### Asaello

#### `Epilogue/Asaello_DaisyDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyDead}

#### `Epilogue/Piece_Asaello_DaisyDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}I’m sorry… and Daisy too…
{right}{pause 32}{font_0}Not your fault.
That’s all on me.
{pause 96}{scroll_all}

I’m going home to bury Daisy—
take her back where our
parents lie.{pause 96}{scroll}

{left}{font_0}Asaello…
{pause 96}\

#### `Epilogue/Piece_Asaello_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Asaello
{font_0}Seliph, I’m heading home too.
Thanks for everything.
{pause 96}{scroll}

**Seliph:** {font_0}Connacht is your home,
isn’t it, Asaello?
**Asaello:** {pause 32}{font_0}Yeah. Born to poor hunters
there. Caught up in the war,
both my parents died.{pause 96}\
**Seliph:** {scroll_all}

- `Epilogue/Asaello_DaisyDead_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyDead}{asmc rlASMCEpilogueAsaelloLoverCallDaisyDead}

#### `Epilogue/Asaello_DaisyAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}

#### `Epilogue/Piece_Asaello_DaisyAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}So that was it…
{right}{pause 32}I can’t stand kings and lords,
but I like you well enough.
Give it your all, Seliph.{pause 96}{left}{scroll_all}

{font_0}Thank you, Asaello.
{pause 96}\

- `Epilogue/Asaello_DaisyAlive_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}{asmc rlASMCEpilogueAsaelloLoverCallDaisyAlive}

#### `Epilogue/Lover_Asaello_DaisyAlive_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}It hurts to leave Lord Seliph,
doesn’t it, {unit2_name}?
Still, bear up.{right}{pause 32}{unit1_name}{font_0}, I know that
without you telling me.
{pause 96}{left}{scroll_all}

{font_0}What’s with that tone?
Here I was worrying about you!
{right}{pause 32}{font_0}And I’m telling you
to mind your own business!
{pause 96}{scroll_all}

What would you know
about how a man feels?!
{pause 96}{scroll}

{left}{font_0}Oh, really? Fine, then.
I’m not coming with you.
Go home alone, {unit2_name}!{right}{pause 32}{font_0}Whoa, hold on—you mean it?…
Sorry, I messed up.
I’m begging you, forgive me!{pause 96}{left}{scroll_all}

{font_0}Hmph…
{right}{pause 32}{unit1_name}{font_0}… Come on, let it go.
{pause 96}{left}{scroll_all}

{font_0}Then swear you’ll never
talk back to me again.
{right}{pause 32}{font_0}Y-yeah… I swear it…
{pause 96}{left}{scroll_all}

{font_0}Fine, then. You’re forgiven.
{right}{pause 32}{font_0}Phew… Saved my skin…
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_JeanneNanna`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}It hurts to part from
Lord Seliph, doesn’t it,
{unit2_name}?{right}{pause 32}{font_0}Th-that’s not it at all!
{pause 96}{left}{scroll_all}

Am I not enough beside you?
Are you still lonely?
{right}{pause 32}{font_0}I told you, that’s not it!
As long as I have {unit1_name},
that’s more than enough!{pause 96}{left}{scroll_all}

{font_0}Honestly, {unit2_name}…
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_LindaTine`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}It hurts to part from
Lord Seliph, doesn’t it,
{unit2_name}?{right}{pause 32}{font_0}Th-that’s not it at all!
{pause 96}{left}{scroll_all}

Am I not enough beside you?
Are you still lonely?
{right}{pause 32}{font_0}I told you, that’s not it!
As long as I have {unit1_name},
that’s more than enough!{pause 96}{left}{scroll_all}

{unit2_name}{font_0}…
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}It hurts to part from
Lord Seliph, doesn’t it,
{unit2_name}?{right}{pause 32}{font_0}Th-that’s not it at all!
{pause 96}{left}{scroll_all}

Am I not enough beside you?
Are you still lonely, then?
{right}{pause 32}{font_0}I told you, that’s not it!
As long as I have {unit1_name},
that’s more than enough!{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Come on, {unit2_name}—
you’re really sad to leave
Lord Seliph, aren’t you?{pause 96}{scroll}

Don’t worry—I’m right here.
{right}{pause 32}{unit1_name}{font_0}, you…
Ah, whatever.
Better you than nobody.{pause 96}{left}{scroll_all}

{font_0}Ha—hiding your blush?
How sweet. Well, that’s why
I love you, anyway.{right}{pause 32}{font_0}Hey, give me a break already!
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Chin up, {unit2_name}.
That face doesn’t suit you.
{right}{pause 32}{font_0}I know that, {unit1_name},
but even I feel like crying
sometimes.{pause 96}{left}{scroll_all}

{font_0}Then cry, if you want.
Still, do you think that would
make {child_sibling_name} happy?{pause 96}{scroll}

Moping forever isn’t very
manly of you!
{right}{pause 32}{unit1_name}{font_0}… You’re tough.
No wonder I fell for you.
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}…
Please, keep heart…
{right}{pause 32}{font_0}Yeah… No use sitting around
mourning forever, I guess.
{pause 96}{left}{scroll_all}

Can I not take
{child_sibling_name}’s place?
{right}{pause 32}{font_0}Don’t talk nonsense!
{unit1_name}, you’re my treasure!
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Hey, {unit2_name}, quit brooding
like some lone wolf!
Cheer up—you’ve got me!{right}{pause 32}{unit1_name}{font_0}, you…
Ah, whatever.
Better you than nobody.{pause 96}{left}{scroll_all}

{font_0}Ha, that’s more like you,
{unit2_name}! Let’s do our best—
for {child_sibling_name}’s sake too.{right}{pause 32}{font_0}Yeah, you’re right.
Thanks, {unit1_name}.
{pause 96}\

### Daisy

#### `Epilogue/Daisy_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

#### `Epilogue/Piece_DaisyPatty_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}? Are you crying?
{right}{pause 32}{font_0}Yeah… I’m crying.
I can’t stop…
{pause 96}\
**Seliph:** {scroll_all}
Did you love {unit1_name}
so very much?
{right}{pause 32}I did. I truly loved him.
Lord Seliph, what do I do now?
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Even I don’t know…
Yet live on, {unit2_name}—
be strong.{pause 96}{scroll}

There is so much sorrow,
but we must not give in.
{right}{pause 32}{font_0}Yeah… I’ll try…
Just let me ask one thing.
{pause 96}{scroll_all}

Let me cry my heart out
against your chest.
Is that all right?{pause 96}{scroll}

**Seliph:** {font_0}…{unit2_name}…
{pause 96}\

#### `Epilogue/Daisy_AsaelloDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Daisy
**Seliph:** {font_0}Daisy? You too?
**Daisy:** {pause 32}{font_0}Yeah. It won’t be much fun,
but I’ve nowhere else to go…
and big brother’s gone…{set_text dialogueEpilogue_Piece_Daisy_End}

#### `Epilogue/Piece_Daisy_End`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{font_0}You’ll find good days back
in Connacht. No thieving, now!
{right}{pause 32}{font_0}Hey, that’s mean, Lord Seliph!
I washed my hands of thieving!
{pause 96}{left}{scroll_all}

{font_0}Ha ha, sorry, sorry.
Be well, Daisy.
{right}{pause 32}{font_0}You too, Lord Seliph…
{pause 96}\

#### `Epilogue/Daisy_AsaelloAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Daisy
**Seliph:** {font_0}Daisy? You too?
**Daisy:** {pause 32}{font_0}Yeah. It won’t be much fun,
but I’ve nowhere else to go,
so I’m off with big brother.{set_text dialogueEpilogue_Piece_Daisy_End}

### New Thracia: The End

#### `Epilogue/NewThraciaEnd_Multiple`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
{font_0}Folk of the Thracian Peninsula,
heavy is the charge upon you.
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

#### `Epilogue/Piece_NewThraciaEnd_End`
<!-- box: map/default (232px, 3 rows) -->

Bind a bitter people into one,
and raise a realm of peace.{pause 96}\

#### `Epilogue/NewThraciaEnd_Solo`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
{font_0}Heavy is the charge upon you.
{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

## The Throne Room: Agustria

- `Epilogue/Agustria`: {asmc rlASMCSetAgustriaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ares

#### `Epilogue/Ares`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Ares}

#### `Epilogue/Piece_Ares`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Ares
{font_0}Seliph. I owe you a great debt.
So long as I live,
I will not forget it.{pause 96}{scroll}

**Seliph:** {font_0}No, Prince Ares—I am the one
blessed to have met you.
{pause 96}{scroll}

Your father and mine were
dearest friends, beyond all
others.{pause 96}{scroll}

Though tragedy came between
them, I am told they kept
faith to the end.{pause 96}{scroll}

Prince Ares, let us fulfill
our fathers’ unfulfilled dream.
{pause 96}{scroll}

Hand in hand with you,
I would guide this world.
**Ares:** {pause 32}{font_0}I feel the same, King Seliph.
A united, peaceful Augustria
was my father’s dream too.{pause 96}{scroll_all}

I will carry on his will
and rebuild Augustria.
{pause 96}\

- `Epilogue/Ares_WithLover`: {set_text dialogueEpilogue_Piece_Ares}{asmc rlASMCEpilogueAresLoverCall}

#### `Epilogue/Lover_Ares_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}To that end, {unit1_name},
I need your strength.
Lend me your aid.{pause 96}{scroll}

{left}{font_0}Yes, of course.
I’ll help rebuild Augustria too.
{pause 96}{scroll}

We’ll aid the children and old
folk burnt out by war, and build
a realm fit for all to live in.{right}{pause 32}{font_0}True. With you beside me,
I believe I can.
{pause 96}\

#### `Epilogue/Lover_Ares_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}To that end, {unit1_name},
I need your strength.
Lend me your aid.{pause 96}{scroll}

{left}{font_0}Yes, of course. I will
help rebuild Augustria too.
{pause 96}{scroll}

We will aid the children and
elders left homeless by war,
and build a home for all.{right}{pause 32}{font_0}True. With you beside me,
I believe I can.
{pause 96}\

#### `Epilogue/Lover_Ares_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}To that end, {unit1_name},
I need your strength.
Lend me your aid.{pause 96}{scroll}

{left}{font_0}Yeah, leave it to me!
I’ll help rebuild Augustria too.
{scroll}

If we all pull together, we can
build a land fit for everyone!
{right}{pause 32}{font_0}Heh… True. With you,
I believe I can.
{pause 96}\

### Lene

#### `Epilogue/LayleaLene_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, what of you…
{right}{pause 32}{font_0}I’ve no home of my own, and
now {unit1_name}’s gone too…
I’m going to Augustria.{pause 96}\
**Seliph:** {scroll_all}
{font_0}Keep heart—better days
will come.
{right}{pause 32}{font_0}Sure. I’ve got my dancing.
I’ve always been alone—I can
go on living alone.{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}…
{pause 96}\

#### `Epilogue/LayleaLene_AresDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, what of you…
{right}{pause 32}{font_0}I’ve no home of my own, and
Lord Ares is gone, but I mean
to go to Augustria…{set_text dialogueEpilogue_Piece_LayleaLene_End}

#### `Epilogue/Piece_LayleaLene_End`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{font_0}Chin up, {unit2_name}. Lovely
as you are, someone will come.
{right}{pause 32}{font_0}Hee hee. Trying to cheer me
up, Lord Seliph?
{pause 96}{scroll_all}

It’s fine, really.
I still have my dancing…
{pause 96}{scroll}

I’ve always been alone.
I can go on living alone.
{pause 96}{scroll}

{left}{unit2_name}{font_0}…
{pause 96}\

#### `Epilogue/LayleaLene_AresAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, what of you…
{right}{pause 32}{font_0}I’ve no home of my own, so
I think I’ll try Augustria…
{set_text dialogueEpilogue_Piece_LayleaLene_End}

### Diarmuid

#### `Epilogue/Diarmuid_AresDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresDead}

#### `Epilogue/Piece_Diarmuid_AresDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Diarmuid
{font_0}Lord Seliph, I am bound
for Augustria.
{pause 96}{scroll}

In Prince Ares’s stead,
I will rebuild the realm.
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}I will give my whole life.{pause 96}\

#### `Epilogue/Piece_DiarmuidNanna_Mother`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{unit2_name}{font_0}? Ah—your mother
was Nordion’s princess,
King Eldigan’s sister.{right}{pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}

#### `Epilogue/Piece_DiarmuidNanna_End`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Yes. My mother Lachesis was
King Eldigan’s sister, and
loved him beyond all others.{pause 96}{scroll_all}

I will carry on their will.
To unite our homeland

- `Epilogue/Diarmuid_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresDead}{asmc rlASMCEpilogueDiarmuidLoverCallAresDead}

#### `Epilogue/Diarmuid_AresAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}

#### `Epilogue/Piece_Diarmuid_AresAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Diarmuid
{font_0}Lord Seliph, I go to Augustria
with Prince Ares.
{pause 96}{scroll}

Together we will rebuild
the realm.
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}I will give my whole life.{pause 96}\

- `Epilogue/Diarmuid_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}{asmc rlASMCEpilogueDiarmuidLoverCallAresAlive}

#### `Epilogue/Lover_Diarmuid_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph,
I am going with Diarmuid too.
{pause 96}{scroll}

{left}{font_0}You, {unit1_name}? Ah, I see…
I had not known.
My congratulations.{right}{pause 32}{font_0}Yes… Thank you.
Though it makes me blush…
{pause 96}{scroll_all}

{left}{font_0}You and Diarmuid make a
fine match, {unit1_name}.
Be happy together.{right}{pause 32}{font_0}Yes—and you too, Lord Seliph…
{pause 96}\

#### `Epilogue/Lover_Diarmuid_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph!
I’m going with Diarmuid too!
{pause 96}{scroll}

{left}{font_0}You, {unit1_name}? Ah, I see…
I had not known.
My congratulations.{right}{pause 32}{font_0}Ha ha, you’ll make me blush!
Still… I’m really happy!
{pause 96}{scroll_all}

{left}{font_0}You and Diarmuid make a
fine match, {unit1_name}.
Be happy together.{right}{pause 32}{font_0}Yes! And you too, Lord Seliph…
{pause 96}\

### Tristan

#### `Epilogue/Tristan_AresDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Tristan_AresDead}

#### `Epilogue/Piece_Tristan_AresDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Tristan
**Seliph:** {font_0}Tristan, forgive me, but I must
ask you to go to Augustria.
{pause 96}{scroll}

Its royal house has fallen,
and war still burns across
the land.{pause 96}{scroll}

In time I mean to ride there
myself—until then, guard it.
**Tristan:** {pause 32}{font_0}Sir! As my king commands!
{pause 96}\

- `Epilogue/Tristan_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresDead}{asmc rlASMCEpilogueTristanLoverCallAresDead}

#### `Epilogue/Tristan_AresAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Tristan_AresAlive}

#### `Epilogue/Piece_Tristan_AresAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Tristan
**Seliph:** {font_0}Tristan, forgive me, but I must
ask you to go to Augustria.
{pause 96}{scroll}

Aid Prince Ares, and deliver
Augustria from the strife
that burns there still.\
**Tristan:** {pause 32}{font_0}Augustria is my homeland.
With my king’s leave,
I go gladly!{pause 96}\

- `Epilogue/Tristan_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresAlive}{asmc rlASMCEpilogueTristanLoverCallAresAlive}

#### `Epilogue/Lover_Tristan_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}, you should go
with Tristan as well.
I could not bear to part you.{right}{pause 32}{font_0}Oh—Lord Seliph,
you knew about us?
{pause 96}{left}{scroll_all}

{font_0}Anyone who sees you two
together can tell.
Be happy, {unit1_name}.{right}{pause 32}{font_0}Yes! Thank you so much!
{pause 96}\

#### `Epilogue/Lover_Tristan_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}, you should go
with Tristan as well.
I could not bear to part you.{right}{pause 32}{font_0}Wha—Lord Seliph, you knew?!
Oh, how embarrassing!
{pause 96}{left}{scroll_all}

{font_0}Heh… Anyone who sees you
two together can tell.
Be happy, {unit1_name}.{right}{pause 32}{font_0}Yes! Thank you so much!
{pause 96}\

### Nanna

#### `Epilogue/Nanna_AresDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Nanna
{font_0}Lord Seliph, I am bound
for Augustria.
{pause 96}{scroll}

In late Lord Ares’s stead,
I wish to rebuild the realm.
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}I will give my whole life.{pause 96}\

#### `Epilogue/Nanna_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}Keep heart, Nanna.
Augustria needs you.
{right}{pause 32}{font_0}Yes. I will aid the king
and serve the people.
{pause 96}\

#### `Epilogue/Piece_JeanneNanna_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to
Augustria as well.
{pause 96}{scroll}

I do not think I can ever
forget {unit1_name}, but I cannot
go on weeping forever.{pause 96}{scroll}

**Seliph:** {font_0}Hard as it is, you are right.

#### `Epilogue/Nanna_AresAlive_DiarmuidDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Nanna
{font_0}Lord Seliph, I go to Augustria
as well. Lonely though it is,
there is no help for it…{pause 96}{scroll}

**Seliph:** {font_0}Keep heart, Nanna.
Aid King Ares.
**Nanna:** {pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}I will give my whole life.{pause 96}\

#### `Epilogue/Nanna_AresAlive_DiarmuidAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Nanna
{font_0}Lord Seliph, I go to Augustria
as well.
{pause 96}{scroll}

Beside my brother, I will strive
to unite our homeland.
{pause 96}{scroll}

**Seliph:** {font_0}You will not return to
Leinster, Nanna?
**Nanna:** {pause 32}{font_0}No… Nothing binds me to
Leinster anymore…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}I see… Be well, Nanna.
I wish you every happiness.
**Nanna:** {pause 32}{font_0}You too, Lord Seliph…
{pause 96}\

### Jeanne

#### `Epilogue/Jeanne_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}Keep heart, Jeanne.
{pause 96}{scroll}

May you find a new life
in Augustria.
{right}{pause 32}{font_0}Yes, Lord Seliph.
{pause 96}\

#### `Epilogue/Jeanne_TristanDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Jeanne
{font_0}Lord Seliph, I am bound
for Augustria as well.
{pause 96}{scroll}

**Seliph:** {font_0}You, Jeanne? Ah—you and your
brother came from Augustria,
did you not?\
**Jeanne:** {pause 32}{font_0}Yes. My father, Yves, was a
knight of Nordion, slain
in Lady Lachesis’s service.{pause 96}\
**Seliph:** {scroll_all}
{font_0}You lost your parents in the
last war, and now Tristan too…
I am truly sorry.\
**Jeanne:** {pause 32}{font_0}No, Lord Seliph, say no more.
Only let me ask one thing:
{pause 96}{scroll_all}

build a world without war…
None but you can do it.
{pause 96}\

#### `Epilogue/Jeanne_TristanAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Jeanne
{font_0}Lord Seliph, I go to Augustria
with my brother.
{pause 96}{scroll}

**Seliph:** {font_0}You won’t go back to Leinster,
Jeanne?
**Jeanne:** {pause 32}{font_0}No… Nothing binds me to
Leinster anymore…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}I see… Be well, Jeanne.
I wish you every happiness.
**Jeanne:** {pause 32}{font_0}You too, Lord Seliph…
{pause 96}\

### Agustria: The End

#### `Epilogue/AgustriaEnd_Multiple`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start}{nl}
{font_0}work as one and
see it through.{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_AgustriaEnd_End}in your hands.
{pause 96}\

#### `Epilogue/Piece_AgustriaEnd_Start`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
{font_0}I hear civil strife still
rages in Augustria.
{pause 96}{scroll}

It will be hard, but\

#### `Epilogue/Piece_AgustriaEnd_End`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Augustria’s future lies

#### `Epilogue/AgustriaEnd_Solo`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start} {font_0}see it through.
{set_text dialogueEpilogue_Piece_AgustriaEnd_End}in your hands.{pause 96}\

## The Throne Room: Verdane

- `Epilogue/Verdane`: {asmc rlASMCSetVerdaneEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Jamke's Son

#### `Epilogue/JamkeSon`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/Piece_JamkeChild`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to Verdane.
{pause 96}{scroll}

**Seliph:** {font_0}To Verdane? Ah—your father
was Prince Jamke. I see.
{pause 96}{scroll}

Since its royal house fell,
Verdane lies in ruin, overrun
by brigands, so I hear.{right}{pause 32}{font_0}I know not what one person
can do, but I cannot leave it
to the brigands’ mercy.{pause 96}\
**Seliph:** {scroll_all}
{font_0}Verdane is where my parents
met, and where my mother
was born.{pause 96}{scroll}

{unit2_name}, I ask this too:
please, save its people.
{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

- `Epilogue/JamkeSon_WithLover`: {set_text dialogueEpilogue_Piece_JamkeChild}{asmc rlASMCEpilogueJamkeSonLoverCall}

#### `Epilogue/Lover_JamkeSon_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I’m coming too.
{right}{pause 32}{font_0}No, {unit1_name}—
the fighting isn’t over yet.
It’s too dangerous.{pause 96}{scroll_all}

I’ll come back for you, I swear.
Just wait for me until then.
{pause 96}{scroll}

{left}{font_0}Don’t talk nonsense!
I’m {unit1_name} of Isaach—
a warrior in my own right!{pause 96}{scroll}

I won’t let you go
off on your own!
{right}{pause 32}{font_0}Ha ha, right you are.
As if {unit1_name} would ever
fear a pack of brigands.{pause 96}{scroll_all}

My mistake—come with me.
I’m glad to have you along.
{pause 96}\

#### `Epilogue/Lover_JamkeSon_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I am coming too.
{right}{pause 32}{font_0}No, {unit1_name}—
the fighting is not over yet.
It is too dangerous.{pause 96}{scroll_all}

I swear I will come for you.
Please wait until then.
{pause 96}{scroll}

{left}I cannot bear to merely wait.
{pause 96}{scroll}

If we part even once,
we might never see each
other again…{pause 96}{scroll}

I will not end up like
Lord Sigurd and Lady Deirdre!
{right}{pause 32}{font_0}Forgive me… I understand,
{unit1_name}. Let us go
together—to Verdane.{pause 96}\

#### `Epilogue/Lover_JamkeSon_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I’m coming too.
{right}{pause 32}{font_0}No, {unit1_name}—
the fighting isn’t over yet.
It’s too dangerous.{pause 96}{scroll_all}

I swear I’ll come for you.
Just wait for me until then.
{pause 96}{scroll}

{left}{font_0}No way! I’m not getting left
behind—I’m coming with you!
{right}{pause 32}{font_0}Sorry, I get it, {unit1_name}.
Come on—let’s go to Verdane.
{pause 96}\

### Jamke's Daughter

#### `Epilogue/JamkeDaughter_BrotherDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/JamkeDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to Verdane
with {child_sibling_name}.
{pause 96}{scroll}

**Seliph:** {font_0}You too, {unit2_name}…
{right}{pause 32}{font_0}Yes. With {child_sibling_name}, I will
rebuild the land Father loved.
{pause 96}{scroll_all}

We will drive out every last
brigand!
{pause 96}\

#### `Epilogue/JamkeDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to Verdane
with {child_sibling_name}.
{pause 96}{scroll}

**Seliph:** {font_0}I am sorry about {unit1_name}.
{right}{pause 32}{font_0}It is all right. To forget
him too, I will throw myself
into Verdane’s work.{pause 96}{scroll_all}

I will aid {child_sibling_name} and
rebuild the land Father loved.
{pause 96}\

## The Throne Room: Yngvi

- `Epilogue/Yngvi`: {asmc rlASMCSetYngviEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Febal

#### `Epilogue/Febal`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Febal}

#### `Epilogue/Piece_Febal`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Febal
{font_0}Lord Seliph, we are heading
back to Yngvi now.
{pause 96}{scroll}

**Seliph:** {font_0}Good. Knowing Yngvi is in
your hands gives me heart.
**Febal:** {pause 32}{font_0}I—no, even I never dreamed
it would come to this.
{pause 96}{scroll_all}

But learning Mother was Lady
Brigid of Yngvi, I saw at last
what I was meant to do.{pause 96}{scroll}

I swear my service to you,
Lord Seliph—by this holy bow!
{pause 96}\

- `Epilogue/Febal_WithLover`: {set_text dialogueEpilogue_Piece_Febal}{asmc rlASMCEpilogueFebalLoverCall}

#### `Epilogue/Lover_Febal_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Febal—what about your vow
to me?
{right}{pause 32}{font_0}Eh? …What vow was that?
{pause 96}{left}{scroll_all}

{font_0}Surely… you haven’t
forgotten it?
{right}{pause 32}{font_0}H-hey, I’m joking!
Don’t glare like that—sorry!
{pause 96}{left}{scroll_all}

{font_0}Oh, I’ll never forgive you!
{pause 96}\

#### `Epilogue/Lover_Febal_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Febal—what about your vow
to me?
{right}{pause 32}{font_0}Eh? …What vow was that?
{pause 96}{left}{scroll_all}

{font_0}Surely… you haven’t
forgotten it?
{right}{pause 32}{font_0}H-hey, I’m joking!
Don’t glare like that—sorry!
{pause 96}{left}{scroll_all}

{font_0}Honestly—suit yourself, then!
{pause 96}\

#### `Epilogue/Lover_Febal_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Febal—what about your vow
to me?
{right}{pause 32}{font_0}Eh? …What vow was that?
{pause 96}{left}{scroll_all}

{font_0}Surely… you have not
forgotten it?
{right}{pause 32}{font_0}H-hey, I’m joking!
Don’t glare like that—sorry!
{pause 96}{left}{scroll_all}

{font_0}Really—I will hear no more!
{pause 96}\

#### `Epilogue/Lover_Febal_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Febal—what about your vow
to me?
{right}{pause 32}{font_0}Eh? …What vow was that?
{pause 96}{left}{scroll_all}

{font_0}Wait… don’t tell me you
forgot?!
{right}{pause 32}{font_0}H-hey, I’m joking!
Don’t glare like that—sorry!
{pause 96}{left}{scroll_all}

{font_0}Ugh—I don’t want to hear it!
{pause 96}\

### Patty

#### `Epilogue/Patty_FebalDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Patty
{font_0}Lord Seliph, I’m heading
home to Yngvi.
{pause 96}{scroll}

**Seliph:** {font_0}So you’re inheriting Yngvi,
Patty… Will you be all right?
**Patty:** {pause 32}{font_0}Hey, you sound so worried,
Lord Seliph.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Not worried, exactly, just…
a little…
**Patty:** {pause 32}I’ll be fine! I’m Brigid’s
daughter, after all.
{pause 96}{scroll_all}

Laugh if you like, I deliver
when it counts. Just watch me,
Lord Seliph!{pause 96}\

#### `Epilogue/Patty_FebalAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Patty
**Seliph:** {font_0}Patty? You too?
**Patty:** {pause 32}{font_0}Yeah. It won’t be much fun,
but I’ve nowhere else to go,
so I’m off with big brother.{pause 96}\
**Seliph:** {scroll_all}
{font_0}You’ll find good days back
in Yngvi.
{pause 96}{scroll}

No more thieving, though—
you’re a lady of Yngvi now.
**Patty:** {pause 32}{font_0}Hey, that’s mean, Lord Seliph!
I washed my hands of thieving!
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Ha ha, sorry, sorry.
Be well, Patty.
**Patty:** {pause 32}{font_0}You too, Lord Seliph…
{pause 96}\

#### `Epilogue/Patty_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

### Lester

#### `Epilogue/Lester_BrigidChildrenDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}

#### `Epilogue/Piece_Lester_BrigidChildrenDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Lester
{font_0}Lord Seliph, I return
to Yngvi now.
{pause 96}{scroll}

**Seliph:** {font_0}Good. Knowing Yngvi is in
your hands gives me heart.
**Lester:** {pause 32}{font_0}Lady Brigid’s children had
the first claim, but there is
no help for it now.{pause 96}{scroll_all}

In Mother Edain’s stead,
I will rebuild Yngvi.
{pause 96}{scroll}

And to you, King of Grannvale,
I swear my fealty.
{pause 96}\

- `Epilogue/Lester_BrigidChildrenDead_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenDead}

#### `Epilogue/Lester_BrigidChildrenAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}

#### `Epilogue/Piece_Lester_BrigidChildrenAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Lester
{font_0}Lord Seliph, I return
to Yngvi too.
{pause 96}{scroll}

**Seliph:** {font_0}Yes, they’ll need your help.
Look out for them.
**Lester:** {pause 32}{font_0}We’re cousins, after all.
We’ll help each other, just
as our mothers did.{pause 96}\

- `Epilogue/Lester_BrigidChildrenAlive_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenAlive}

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}…
Be good to Lester.
{right}{pause 32}{font_0}Yes, Lord Seliph.
Keep us in your thoughts.
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}…
Be good to Lester.
{right}{pause 32}{font_0}Sure thing, Lord Seliph!
I’ll come visit again soon!
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lester—what about your vow
to me?
{right}{pause 32}{font_0}Of course I remember it.
{pause 96}{left}{scroll_all}

{font_0}Good—that is my Lester.
{right}{pause 32}{font_0}Because you’re scary,
{unit1_name}.
{pause 96}{left}{scroll_all}

{font_0}Oh—you’ve got nerve! Heh…
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lester—what about your vow
to me?
{right}{pause 32}{font_0}Of course I remember it.
{pause 96}{left}{scroll_all}

{font_0}Good—that’s my Lester!
{right}{pause 32}{font_0}Because you’re scary,
{unit1_name}.
{pause 96}{left}{scroll_all}

{font_0}Hey, that’s mean!
If you’re going to talk like
that, forget you! Hmph!{pause 96}\

### Lana

#### `Epilogue/Lana_YngviChildrenDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Lana
**Seliph:** {font_0}Lana… To think you are the
one to inherit Yngvi.
**Lana:** {pause 32}{font_0}Yes… I never dreamed of it
myself.
{pause 96}{scroll_all}

But if I can serve at your
side, Seliph, I am glad.
{pause 96}{scroll}

**Seliph:** {font_0}We grew up together, Lana…
Strange are fate’s turns.
**Lana:** {pause 32}{font_0}Yes… truly.
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Lana
**Seliph:** {font_0}Lana… Who dreamed it would
come to this…
**Lana:** {pause 32}{font_0}Forgive me. But I came to
love {unit1_name}.
{pause 96}{scroll_all}

Now I can think of nothing
else save him.
{pause 96}{scroll}

**Seliph:** {font_0}I see… And so you go home
to Yngvi…
**Lana:** {pause 32}{font_0}Yes. Farewell, Lord Seliph…
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}You’re angry with me,
aren’t you?
{set_text dialogueEpilogue_Piece_Lana_End}

#### `Epilogue/Piece_Lana_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Lana
**Seliph:** {font_0}Lana… I’m sorry…
**Lana:** {pause 32}{font_0}…
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Piece_Lana_End`
<!-- box: map/default (232px, 3 rows) -->

{right}{pause 32}{font_0}Because you…
No—never mind it now.
{pause 96}{scroll_all}

I am going home to Yngvi.
Farewell, Lord Seliph…
{pause 96}{scroll}

{left}{font_0}Lana…
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}Lester said you’re angry
with me.
{set_text dialogueEpilogue_Piece_Lana_End}

## The Throne Room: Frisia

- `Epilogue/Frisia`: {asmc rlASMCSetFrisiaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Arthur

#### `Epilogue/AmidArthur`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AmidArthur}

#### `Epilogue/Piece_AmidArthur`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you are bound
for Frisia, are you not?
{right}{pause 32}{font_0}Yes. Reptor and Bloom I can
never forgive, but Frisia’s
people bear no guilt.{pause 96}{scroll_all}

In my late mother’s stead,
I must guide the folk of Frisia.
{pause 96}{scroll}

**Seliph:** {font_0}And none but you can do it.
{pause 96}{scroll}

Nothing is born of hatred.
{unit2_name}, we will be friends
forever.{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

- `Epilogue/AmidArthur_WithLover`: {set_text dialogueEpilogue_Piece_AmidArthur}{asmc rlASMCEpilogueAmidArthurLoverCall}

#### `Epilogue/Lover_AmidArthur_NobleA`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, that is enough.
Lord Seliph looks weary.
{right}{pause 32}{unit1_name}{font_0}, you’re right.
Very well—shall we go?
{pause 96}{left}{scroll_all}

{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}Then we shall take our leave,
Lord Seliph. Please stay well…
{pause 96}\

#### `Epilogue/Lover_AmidArthur_NobleB`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, let’s leave it there.
Lord Seliph must be tired.
{right}{pause 32}{unit1_name}{font_0}, you’re right.
Very well—shall we go?
{pause 96}{left}{scroll_all}

{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}Then we’ll be going,
Lord Seliph. Stay well…
{pause 96}\

#### `Epilogue/Lover_AmidArthur_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Come on, {unit2_name}, let’s go!
I’m bored already.
{right}{pause 32}{font_0}You never change, {unit1_name}.
All right, let’s go.
{pause 96}{left}{scroll_all}

{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}See you, Lord Seliph!
Take care…
{pause 96}\

### Tine

#### `Epilogue/LindaTine_BrotherDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you inherit Frisia…
Forgive me for so heavy a load.
{right}{pause 32}{font_0}No, it is for Mother’s sake.
I will do all I can—but help
me too, Lord Seliph.{pause 96}\
**Seliph:** {scroll_all}
{font_0}Of course. We will walk
hand in hand.
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you go with
{child_sibling_name} too?
{right}{pause 32}Yes. I wish to help Brother
{child_sibling_name}.
{pause 96}\
**Seliph:** {scroll_all}
You never leave {child_sibling_name}’s
side, do you?
{right}{pause 32}{font_0}Well… I love my brother…
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you go with
{child_sibling_name}? Have you made
your peace over {unit1_name}?{right}{pause 32}{font_0}No, not yet…
Still, I will do my best.
{pause 96}{scroll_all}

I found a wonderful brother—
we will carry on together.
{pause 96}\

## The Throne Room: Dozel

- `Epilogue/Dozel`: {asmc rlASMCSetDozelEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Lex's Son

#### `Epilogue/LexSon`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/Piece_LexChild`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I return to Dozel.
{pause 96}{scroll}

**Seliph:** {font_0}Lord Lex was your father.
The people of Dozel surely
wait for you.{right}{pause 32}{font_0}Yes. Lombard and Danann
stained House Dozel’s name
and made the people suffer.{pause 96}{scroll_all}

In my late father’s stead,
I must rebuild the duchy.
{pause 96}{scroll}

**Seliph:** {font_0}I trust it to you.
Lend me your strength still.
{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

- `Epilogue/LexSon_WithLover`: {set_text dialogueEpilogue_Piece_LexChild}{asmc rlASMCEpilogueLexSonLoverCall}

#### `Epilogue/Lover_LexSon_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Still not ready, {unit2_name}?
Come on—let’s go!
{right}{pause 32}{unit1_name}{font_0}?
What are you doing here?
{pause 96}{left}{scroll_all}

{font_0}I couldn’t watch you go
alone, so I’m coming too.
You’d better be grateful!{right}{pause 32}{font_0}Tch—always like this…
{pause 96}\

#### `Epilogue/Lover_LexSon_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Are you ready, {unit2_name}?
We ought to be going soon…
{right}{pause 32}{unit1_name}{font_0}?
Why are you coming?
{pause 96}{left}{scroll_all}

I am coming with you too.
Because I worry about you…
{right}{pause 32}{font_0}I see… Thank you, {unit1_name}…
{pause 96}\

#### `Epilogue/Lover_LexSon_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Not ready yet, {unit2_name}?
Come on, hurry up!
{right}{pause 32}{unit1_name}{font_0}?
What are you doing here?
{pause 96}{left}{scroll_all}

{font_0}Leaving you alone felt too
sad, so I’m coming with you!
You’d better be grateful!{right}{pause 32}{font_0}Tch—always like this…
{pause 96}\

### Lex's Daughter

#### `Epilogue/LexDaughter_BrotherDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/LexDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to Dozel too.
{pause 96}{scroll}

**Seliph:** {font_0}You too, {unit2_name}…
Come visit Belhalla now and
again, won’t you?{right}{pause 32}{font_0}Yes, thank you. Once our town
is rebuilt, surely…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Be well, {unit2_name}.
{right}{pause 32}{font_0}Yes! You too, Lord Seliph…
{pause 96}\

#### `Epilogue/LexDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph, I go to Dozel too.
{pause 96}{scroll}

**Seliph:** {font_0}You too, {unit2_name}…
Lonely as it is, keep heart.
{right}{pause 32}{font_0}Yes. {unit1_name} watches over me
still. I will not give in.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}That is the {unit2_name} I know.
Be well.
{right}{pause 32}{font_0}Yes! You too, Lord Seliph…
{pause 96}\

### Iuchar

#### `Epilogue/Iuchar`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Iuchar}

#### `Epilogue/Piece_Iuchar`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Iuchar
{font_0}King Seliph, I am in your debt.
{pause 96}{scroll}

**Seliph:** {font_0}Prince Iuchar, I trust Dozel
to you.
**Iuchar:** {pause 32}Going home is bitter, yet I
must atone for Father and my
brothers. Will they pardon me?{pause 96}\
**Seliph:** {scroll_all}
{font_0}Only with your strength did
we win this war.
{pause 96}{scroll}

The people know your kindness
better than anyone.
**Iuchar:** {pause 32}{font_0}My thanks, King Seliph.
Pray, forgive House Dozel.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Of course, Prince Iuchar.
For Grannvale and the world,
lend me your strength.\
**Iuchar:** {pause 32}{font_0}Gladly, King Seliph. House
Dozel pledges eternal fealty
to Grannvale’s crown.{pause 96}\

- `Epilogue/Iuchar_WithLover`: {set_text dialogueEpilogue_Piece_Iuchar}{asmc rlASMCEpilogueIucharLoverCall}

#### `Epilogue/Lover_Iuchar_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Iuchar, carried away again—
though I suppose that’s what
I like about you.{right}{pause 32}{unit1_name}{font_0}, I…
{pause 96}{left}{scroll_all}

{font_0}Heh, I already know.
I love you too, Iuchar.
{right}{pause 32}{font_0}Ah, {unit1_name}!
What a blessed man I am!
{pause 96}\

#### `Epilogue/Lover_Iuchar_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}You are moved, Iuchar.
Heh… That is just like you.
{right}{pause 32}{unit1_name}{font_0}, I…
{pause 96}{left}{scroll_all}

{font_0}I know.
I know what is in your heart…
{right}{pause 32}{font_0}Ah, {unit1_name}!
What a blessed man I am!
{pause 96}\

#### `Epilogue/Lover_Iuchar_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Iuchar, getting teary again!
Well, I guess that’s what’s
sweet about you.{right}{pause 32}{unit1_name}{font_0}, I…
{pause 96}{left}{scroll_all}

{font_0}Ha, I know, I know.
I love you, Iuchar.
{right}{pause 32}{font_0}Ah! …{unit1_name}!
{pause 96}\

### Iucharba

#### `Epilogue/Iucharba`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Iucharba}

#### `Epilogue/Piece_Iucharba`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Iucharba
{font_0}Seliph, thanks for everything.
{pause 96}{scroll}

**Seliph:** {font_0}Prince Iucharba, I trust
Dozel to you.
**Iucharba:** {pause 32}Going home won’t be easy,
but I’ve got my old man’s
sins to pay for.{pause 96}{scroll_all}

Ah well, I’ll give it a shot.
I owe you one.
{pause 96}{scroll}

**Seliph:** {font_0}You’re an odd one, Iucharba—
never willing to show your
own kindness.\
**Iucharba:** {pause 32}{font_0}Heh, cut it out.
Fancy words don’t suit me.
{pause 96}{scroll_all}

Keep at it, Seliph.
See you around.
{pause 96}\

- `Epilogue/Iucharba_WithLover`: {set_text dialogueEpilogue_Piece_Iucharba}{asmc rlASMCEpilogueIucharbaLoverCall}

#### `Epilogue/Lover_Iucharba_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, Iucharba is
only shy. He is clumsy with
his words…{pause 96}{scroll}

{left}{font_0}Ha ha ha, I know that well.
Stay well, {unit1_name}.
Look after Iucharba for me.{right}{pause 32}{font_0}Yes—I cannot leave him to
fend for himself. I will
watch over him closely.{pause 96}{scroll_all}

Farewell, Lord Seliph.
Please stay well.
{pause 96}\

#### `Epilogue/Lover_Iucharba_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, Iucharba’s just
embarrassed. That’s how
he is…{pause 96}{scroll}

{left}{font_0}Ha ha ha, I know that well.
Stay well, {unit1_name}.
Look after Iucharba for me.{right}{pause 32}{font_0}Sure thing! I can’t leave
someone like him on his own.
I’ll keep a sharp eye on him!{pause 96}{scroll_all}

Stay well too, Lord Seliph!
{pause 96}\

## The Throne Room: Edda

- `Epilogue/Edda`: {asmc rlASMCSetEddaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Claude's Son

#### `Epilogue/ClaudeSon`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/Piece_ClaudeChild`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you return to Edda?
{right}{pause 32}{font_0}Yes. I will carry on Father
Claude’s will and restore Edda.
{pause 96}\
**Seliph:** {scroll_all}
{font_0}House Edda’s faith runs deep.
Offer up holy prayers for
Grannvale and all the world.{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

- `Epilogue/ClaudeSon_WithLover`: {set_text dialogueEpilogue_Piece_ClaudeChild}{asmc rlASMCEpilogueClaudeSonLoverCall}

#### `Epilogue/Lover_ClaudeSon_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Leave the children to me,
{unit2_name}. I’ll be their mother
and raise them up right.{right}{pause 32}{unit1_name}{font_0}…
{pause 96}{left}{scroll_all}

{font_0}Ha, don’t you worry.
I think of those orphans
as my own children!{pause 96}\

#### `Epilogue/Lover_ClaudeSon_JeanneNanna`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord {unit2_name}, I will save
the orphans. I will be a mother
to them and raise them well.{right}{pause 32}{unit1_name}{font_0}…
{pause 96}{left}{scroll_all}

{font_0}Don’t worry, {unit2_name}.
I think of those children
as my very own.{pause 96}\

#### `Epilogue/Lover_ClaudeSon_LindaTine`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}I will save the orphans.
I’ll be a mother to them
and raise them up well.{right}{pause 32}{unit1_name}{font_0}…
{pause 96}{left}{scroll_all}

{font_0}Don’t worry, {unit2_name}.
I think of those children
as my very own.{pause 96}\

#### `Epilogue/Lover_ClaudeSon_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord {unit2_name}, I will save
the orphans. I will be a mother
to them and raise them well.{right}{pause 32}{unit1_name}{font_0}…
{pause 96}{left}{scroll_all}

{font_0}Please do not worry…
I think of those children
as my very own.{pause 96}\

#### `Epilogue/Lover_ClaudeSon_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}I’ll save those orphans!
I’ll be a mother to them
and raise them up right.{right}{pause 32}{unit1_name}{font_0}… Will you manage?
{pause 96}{left}{scroll_all}

{font_0}Don’t worry, {unit2_name}!
When it counts, I come
through every time!{pause 96}\

### Claude's Daughter

#### `Epilogue/ClaudeDaughter_BrotherDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/ClaudeDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}

#### `Epilogue/Piece_ClaudeDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you go to Edda too…
{right}{pause 32}{font_0}Yes. At Edda’s abbey, I wish
to pray for all who fell.

#### `Epilogue/Piece_ClaudeDaughter_End`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{font_0}That is just like you, {unit2_name}.
You have my thanks as well.
{right}{pause 32}{font_0}Be well, Lord Seliph…
{pause 96}\

#### `Epilogue/ClaudeDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}
{font_0}For {unit1_name} too, of course…{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}

## The Throne Room: Velthomer

- `Epilogue/Velthomer`: {asmc rlASMCSetVelthomerEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Azel's Son

#### `Epilogue/AzelSon`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/Piece_AzelChild`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Lord Seliph…
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}, I have laid the
hardest task upon you.
I am sorry for it.{right}{pause 32}{font_0}No. I am the last heir
of House Velthomer.
{pause 96}{scroll_all}

I must atone for its sins.
{pause 96}{scroll}

That too was the wish of
my father, Lord Azel.
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}, I no longer hold
hatred toward Lord Arvis.
{pause 96}{scroll}

He was a sad man, crushed
by fate. See that he is laid
to rest with honor.{right}{pause 32}{font_0}Lord Seliph… Thank you.
{pause 96}{scroll_all}

I will strive until the world
once more names Velthomer’s
“Fire Emblem”{pause 96}{scroll}

a crest of justice.
{pause 96}\

- `Epilogue/AzelSon_WithLover`: {set_text dialogueEpilogue_Piece_AzelChild}{asmc rlASMCEpilogueAzelSonLoverCall}

#### `Epilogue/Lover_AzelSon_CreidneLarcei`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I’m coming
to Velthomer too.
{right}{pause 32}{font_0}You, {unit1_name}?…
{pause 96}{left}{scroll_all}

{font_0}Yes. I won’t let you go alone.
{pause 96}{scroll}

The two of us together can
weather any hardship
that comes our way.{pause 96}\

#### `Epilogue/Lover_AzelSon_JeanneNanna`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I will come
to Velthomer too.
{right}{pause 32}{font_0}You, {unit1_name}?…
{pause 96}{left}{scroll_all}

{font_0}Yes—I won’t let you go alone!
Together, I’m sure we can
endure any hardship.{pause 96}\

#### `Epilogue/Lover_AzelSon_LindaTine`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I’m coming
to Velthomer too.
{right}{pause 32}{font_0}You, {unit1_name}?…
{pause 96}{left}{scroll_all}

{font_0}Yes—I won’t let you go alone!
Together, we can bear
any hardship, can’t we?{pause 96}\

#### `Epilogue/Lover_AzelSon_MuirneLana`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I will come
to Velthomer too.
{right}{pause 32}{font_0}You, {unit1_name}?…
{pause 96}{left}{scroll_all}

{font_0}Yes. I will not let you go alone.
Together, surely we can
endure any hardship!{pause 96}\

#### `Epilogue/Lover_AzelSon_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, I’m coming
to Velthomer too!
{right}{pause 32}{font_0}You, {unit1_name}?…
{pause 96}{left}{scroll_all}

{font_0}Yep—I won’t let you go alone!
With the two of us together,
we can handle anything!{pause 96}\

### Azel's Daughter

#### `Epilogue/AzelDaughter_BrotherDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/AzelDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{pause 96}{scroll}

{font_0}But the fate of Velthomer
rests with you two.
Rebuild it well.{right}{pause 32}Yes—leave it to us.
{pause 96}\

#### `Epilogue/Piece_AzelDaughter_BrotherAlive`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}, you go to Velthomer
too. Stay well.
{right}{pause 32}{font_0}Yes. But if I grow lonely,
may I come visit you in
Belhalla?{pause 96}\
**Seliph:** {scroll_all}
{font_0}Of course. Come anytime.

#### `Epilogue/AzelDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{right}{pause 32}{font_0}With {unit1_name} gone,
I feel a little lonely…
{pause 96}{left}{scroll_all}

{font_0}I know. Still, keep heart.
{pause 96}{scroll}

Velthomer is in your hands—
do your best together.
{right}{pause 32}{font_0}Yes—leave it to us.
{pause 96}\

## The Throne Room: Chalphy

- `Epilogue/Chalphy`: {asmc rlASMCSetChalphyEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Oifey

#### `Epilogue/Oifey`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Oifey}

#### `Epilogue/Piece_Oifey`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Oifey
{font_0}Then, Lord Seliph,
I take my leave for Chalphy.
{pause 96}{scroll}

**Seliph:** {font_0}What—why, Oifey?!
I need you here!
{pause 96}{scroll}

I thought you would stay
at my side always!
**Oifey:** {pause 32}{font_0}No, Lord Seliph. You stand
well enough on your own now.
{pause 96}{scroll_all}

And in your stead, I must
watch over House Chalphy.
{pause 96}{scroll}

**Seliph:** {font_0}Chalphy… Of course.
You are right, Oifey.
{pause 96}{scroll}

Since I cannot take the duchy,
none of Chalphy’s blood
remains save you.{pause 96}{scroll}

Sad as it is, I must accept it…
**Oifey:** {pause 32}{font_0}Be at ease, my lord.
From Chalphy, I will guard
you still.{pause 96}\
**Seliph:** {scroll_all}
{font_0}Oifey… I never knew Father,
but you were a father to me
in every way.{pause 96}{scroll}

You taught me war,
you taught me knighthood,
and you taught me kindness.{pause 96}{scroll}

Words fail to thank you…
**Oifey:** {pause 32}{font_0}Lord Seliph… I owed a debt
to your father.{pause 96}{scroll_all}

I was an orphan. Lord Sigurd
took me in and cherished me
like a younger brother.{pause 96}{scroll}

And yet I… I could not even
stand beside him at his end…
What a fool I was…{pause 96}{scroll}

**Seliph:** {font_0}Oifey… Please, don’t cry…
Or I’ll…
**Oifey:** {pause 32}{font_0}Ah—forgive me.
Then, Lord Seliph… please…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Yes… Be well, Oifey…
{pause 96}\

- `Epilogue/Oifey_WithLover`: {set_text dialogueEpilogue_Piece_Oifey}{asmc rlASMCEpilogueOifeyLoverCall}

#### `Epilogue/Lover_Oifey_Noble`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, leave Lord Oifey
in my care!
{pause 96}{scroll}

{left}{font_0}I see… You are going to
Chalphy too, {unit1_name}?
{right}{pause 32}{font_0}Yes. Lord Oifey needs rest.
For a little while, I want
to let him rest in quiet.{pause 96}{left}{scroll_all}

{font_0}Yes, you are quite right.
{unit1_name}, look after Oifey.
{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

#### `Epilogue/Lover_Oifey_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, leave Lord Oifey
to me!
{pause 96}{scroll}

{left}{font_0}I see… You are going to
Chalphy too, {unit1_name}?
{right}{pause 32}{font_0}Yeah—Lord Oifey needs rest.
For a while, I want to let
him rest in peace and quiet.{pause 96}{left}{scroll_all}

{font_0}Yes, you are quite right.
{unit1_name}, look after Oifey.
{right}{pause 32}{font_0}Yes, Lord Seliph!
{pause 96}\

## The Throne Room: Silesse

- `Epilogue/Silesse`: {asmc rlASMCSetSilesseEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ced

#### `Epilogue/HawkCed`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_HawkCed}

#### `Epilogue/Piece_HawkCed`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Ced
{font_0}Forgive the late farewell,
Lord Seliph. We too take
our leave.{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}, back to Silesse?
**Ced:** {pause 32}{font_0}Yes. Many folk wait for us
at home.{pause 96}{scroll_all}

Beside them, I mean to give
all I have to rebuild Silesse.
{pause 96}{scroll}

**Seliph:** {font_0}With your strength, Silesse
is safe. Farewell, then,
{unit2_name} the Brave.\
**Ced:** {pause 32}Be well, Lord Seliph!
{pause 96}\

- `Epilogue/HawkCed_WithLover`: {set_text dialogueEpilogue_Piece_HawkCed}{asmc rlASMCEpilogueCedLoverCall}

#### `Epilogue/Lover_Ced_Noble`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}Oh? {unit1_name},
are you going as well?
{right}{pause 32}{font_0}Yes—with Lord {unit2_name}…
{pause 96}{left}{scroll_all}

{font_0}I see… My congratulations.
I pray for your happiness.
{right}{pause 32}{font_0}Yes—thank you, Lord Seliph.
{pause 96}\

#### `Epilogue/Lover_Ced_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}Oh?
{unit1_name}, are you going too?
{right}{pause 32}{font_0}Yeah—with Lord {unit2_name}…
{pause 96}{left}{scroll_all}

{font_0}I see… My congratulations.
I pray for your happiness.
{right}{pause 32}{font_0}Thanks, Lord Seliph!
{pause 96}\

### Fee

#### `Epilogue/HerminaFee_LoverDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_HerminaFee_LoverDead_Start}Not well…
{pause 96}{left}{scroll_all}

Is it {unit1_name}?
{right}{pause 32}{font_0}Yes…
{pause 96}{left}{scroll_all}

{font_0}I’m sorry I brought you grief.
{right}{pause 32}{font_0}No, Lord Seliph, it is not
your fault. Forgive me—
I must go now…{pause 96}{left}{scroll_all}

{pause 12}{right}{close_box}{unload_portrait}{pause 24}{left}{unit2_name}{font_0}…
{pause 96}\

#### `Epilogue/HerminaFee_LoverDead_Start`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {font_0}Going home to Silesse too,
{unit2_name}?
**Fee:** {pause 32}{font_0}Yes…
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Is Manya well?
**Fee:** {pause 32}She is well…
{pause 96}\
**Seliph:** {scroll_all}
And you, {unit2_name}?
**Fee:** {pause 32}\

#### `Epilogue/HerminaFee`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {font_0}Going home to Silesse too,
{unit2_name}?
**Fee:** {pause 32}{font_0}Yes!
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Is Manya well?
**Fee:** {pause 32}Lively as ever!
{pause 96}\
**Seliph:** {scroll_all}
And you, {unit2_name}?
**Fee:** {pause 32}{font_0}Lively as ever, of course!
{pause 96}\
**Seliph:** {scroll_all}
{font_0}Ha ha. Just like you, {unit2_name}.
**Fee:** {pause 32}{font_0}You mean, if I weren’t lively,
there’d be nothing left of me,
right, Lord Seliph?{pause 96}\
**Seliph:** {scroll_all}
{font_0}Whoa—how’d you guess?
**Fee:** {pause 32}{font_0}Honestly, how rude!
Well, goodbye then—
be well, Lord Seliph!{pause 96}\

### Lewyn's Son

#### `Epilogue/LewynSon_SisterDead`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{left}{scroll_all}

{close_box}{unload_portrait}{pause 32}\
@left OldLewyn
{set_text dialogueEpilogue_Piece_LewynSon_NoLover}I do not understand!
Silesse needs you, Father!
{pause 96}{scroll_all}

I beg you, please—
come home to Silesse!
{pause 96}{scroll}

**OldLewyn:** {font_0}Enough, {unit2_name}.
Do not trouble me.
{pause 96}{scroll}

You already know, do you not?
Is it not so, {unit2_name}?
{right}{pause 32}{font_0}…Father…
{pause 96}\

#### `Epilogue/Piece_LewynSon_Start2`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LewynSon_Start1}{font_0}Yes—Father is my pride.
My wish is to grow into
a man like him.{pause 96}\

#### `Epilogue/Piece_LewynSon_Start1`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Then, Lord Seliph, I go home
to Silesse with my father.
Thank you for everything.{pause 96}{scroll}

**Seliph:** {font_0}You are fortunate, {unit2_name},
to have a father like Lewyn.
{right}{pause 32}\

#### `Epilogue/Piece_LewynSon_NoLover`
<!-- box: map/default (232px, 3 rows) -->

{unit2_name}{font_0}, I will not go to
Silesse. You must rule it.
{right}{pause 32}{font_0}What? Why, Father?!
The war is over! Please,
come home with us!{pause 96}{left}{scroll_all}

{font_0}No. My part is played.
{pause 96}{scroll}

Like every other realm,
Silesse too must be born anew.
{pause 96}{scroll}

For that, it needs young
strength like yours.
{right}{pause 32}\

#### `Epilogue/LewynSon_SisterDead_WithLover`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{asmc rlASMCEpilogueLewynSonLoverCall}{left}{scroll_all}

{close_box}{unload_portrait}
@left OldLewyn
{unit1_name}{font_0}, I entrust
{unit2_name} to you. Rule Silesse
together, without me.{pause 32}{right}{close_box}{unload_portrait}{open_box}{load_unit2_portrait}{font_0}What? Why, Father?!
The war is over! Please,
come home with us!{pause 96}\
**OldLewyn:** {scroll_all}
{font_0}No. My part is played.
{pause 96}{scroll}

Like every other realm,
Silesse too must be born anew.
{pause 96}{scroll}

For that, it needs young
strength like yours.
{right}{pause 32}I do not understand!
Silesse needs you, Father!
{pause 96}{scroll_all}

I beg you, please—
come home to Silesse!
{pause 96}\
**OldLewyn:** {scroll_all}
{font_0}Enough, {unit2_name}.
Do not trouble me.
{pause 96}{scroll}

You already know, do you not?
Is it not so, {unit2_name}?
{pause 32}{right}{font_0}…Father…
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{left}{scroll_all}

{close_box}{unload_portrait}{pause 32}\
@left OldLewyn
{set_text dialogueEpilogue_Piece_LewynSon_NoLover}I do not understand!
Silesse needs you, Father!
{pause 96}{scroll_all}

I beg you, please—
come home to Silesse!
{pause 96}{scroll}

**OldLewyn:** {font_0}Enough, {unit2_name}.
Do not trouble me.
{pause 96}{scroll}

You already know, do you not?
Is it not so, {unit2_name}?
{right}{pause 32}{font_0}…Father…
{pause 96}\
**OldLewyn:** {scroll_all}
{font_0}…There is nothing more to say.
Go! I trust Silesse to you…
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive_WithLover`
<!-- box: map/default (232px, 3 rows) -->

{set_text dialogueEpilogue_LewynSon_SisterDead_WithLover}{left}{scroll_all}

{font_0}…There is nothing more to say.
Go! I trust Silesse to you…
{pause 96}\

#### `Epilogue/Lover_LewynSon_Noble`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Lord Seliph,
I too am going to Silesse
with {unit2_name}.{pause 96}{scroll}

{left}You too, {unit1_name}?…
I am glad to hear it.
{pause 96}{scroll}

Join your strength with
{unit2_name}’s, and aid
the people of Silesse.{right}{pause 32}Yes, Lord Seliph!
{pause 96}\

#### `Epilogue/Lover_LewynSon_Peppy`
<!-- box: map/default (232px, 3 rows) -->

{font_0}Lord Seliph,
I’m going to Silesse
with {unit2_name} too.{pause 96}{scroll}

{left}You too, {unit1_name}?…
I am glad to hear it.
{pause 96}{scroll}

Join your strength with
{unit2_name}’s, and aid
the people of Silesse.{right}{pause 32}Yes—I’ll give it my all!
{pause 96}\

### Lewyn's Daughter

#### `Epilogue/LewynDaughter_Priority`
<!-- box: map/default (232px, 3 rows) -->

@left Seliph
{right}{open_box}{load_unit2_portrait}{font_0}Then, Lord Seliph, I go home
to Silesse with my father.
Thank you for everything.{pause 96}{scroll}

{left}{close_box}{unload_portrait}
@left OldLewyn
{unit2_name}{font_0}, I will not go to
Silesse. You must rule it.
{right}{pause 32}{font_0}What? Why?! The war is over!
Please, come home with me!
{pause 96}\
**OldLewyn:** {scroll_all}
{font_0}No. My part is played.
{pause 96}{scroll}

Like every other realm,
Silesse too must be born anew.
{pause 96}{scroll}

For that, it needs young
strength like yours.
{right}{pause 32}I do not understand!
Silesse—no, I need you,
Father!{pause 96}{scroll_all}

I beg you, please—
come home to Silesse with me!
{pause 96}{scroll}

**OldLewyn:** {unit2_name}{font_0}… Please…
Do not trouble me further…
{right}{pause 32}{font_0}…Father…
{pause 96}\
**OldLewyn:** {scroll_all}
{font_0}…There is nothing more to say.
Go! I trust Silesse to you…
{pause 96}\

#### `Epilogue/LewynDaughter_NoPriority`
<!-- box: map/default (232px, 3 rows) -->

{right}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit2_portrait}Wait! What do you mean?!
{pause 96}{scroll}

Are you saying you mean to
forsake us all over again?!
{pause 96}{scroll}

I cannot forgive that!
Tell me what this means!
{pause 96}{scroll}

{left}{unit2_name}{font_0}… Please…
Do not trouble me further…
{right}{pause 32}{font_0}…Father…
{pause 96}{set_text dialogueEpilogue_Piece_LewynDaughter_NoPriority_End}

#### `Epilogue/Piece_LewynDaughter_NoPriority_End`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{font_0}…There is nothing more to say.
Go! I trust Silesse to you…
{pause 96}\

## The Throne Room: Lewyn's Farewell

#### `Epilogue/Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_speed 6}{set_text_sound $03}\
@left Seliph
@right OldLewyn
{font_0}…Now, Seliph,
loath as I am to part,
I too must take my leave.{pause 96}{scroll}

**Seliph:** {font_0}Lewyn… Thank you.
You watched over us in our youth
all this long while.{pause 96}{scroll}

From my heart, I thank you.
**OldLewyn:** {pause 32}I only fulfilled my charge.
I am the wind—the wind that
guides the warm light.{pause 96}{scroll_all}

And the light lies in the heart
of every one of you.
{pause 96}{scroll}

**Seliph:** {font_0}Yes, I know.
I have heard the dragons fear
to meddle in the mortal world.{pause 96}{scroll}

But you broke even that law
to guide our way.
{pause 96}{scroll}

So long as this earth endures,
we will never forget the debt
we owe you.{pause 96}{scroll}

Lewyn… No…
warrior of a distant land,
Forseti of the Wind…{pause 192}\

## The World Map

### New Thracia

#### `EpilogueWorldMap/WorldMap_NewThracia_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}The Thracian Peninsula
was made one.
{wm_highlight WMH_UnifiedThracia}{font_0}Long divided into rival realms
and worn by endless strife,
the land found peace at last
with Leinster’s restoration
and old Thracia’s fall.
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}By the ardent wish of the people,
{unit1_name} was chosen first
sovereign of the new realm.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}This new kingdom born upon
the peninsula was named
the New Kingdom of Thracia.

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}Leif’s beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Finn`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Finn, the lance knight,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Hannibal`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}General Hannibal,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpre`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}young priest {unit1_name},{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpreLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Asaello`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Asaello the bowman,{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_AsaelloLover`
<!-- box: world-map (240px, 2 rows) -->

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Daisy`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Daisy, thief no more,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndInherited`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}who joined forces to raise
this new realm from the dust.

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`
<!-- box: world-map (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}At King Leif’s bidding, Altena
took up the rebuilding of
the old Thracian south.{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}And all her days, men say,
she cherished the harsh Thracian
earth that had raised her.

#### `EpilogueWorldMap/WorldMap_NewThracia_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Having lost both Prince Leif
{wm_highlight WMH_UnifiedThracia}{font_0}and Princess Altena, its rightful
heirs, the Thracian Peninsula
lost its chance to stand as one.
{wm_clear_highlight}{pause 10}Turning to Seliph for deliverance,
its people asked to be joined
to the Kingdom of Grannvale.
For Seliph was Queen Ethlyn’s
nephew, trusted by all as
the liberator of their land.
Seliph heeded their plea.
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}Thereafter, as Grannvale’s
Thracian march, the peninsula
entered an age of peace.

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndNoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}into whose keeping Seliph
placed the future of the land.

- `EpilogueWorldMap/WorldMap_Piece_NewThracia_Start`: {font_0}Beside the throne stood
- `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Isaach

#### `EpilogueWorldMap/WorldMap_Isaach_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}First of all lands to throw off
{wm_highlight WMH_Isaach}imperial rule, Isaach still lived
in anxious days with none to
claim its throne.
{wm_clear_highlight}{font_0}So victory in the Holy War
and the homecoming of
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{font_0}
{asmc rlASMCEpilogueWorldMapIsaachPieceRulerNoLover}filled Isaach with rejoicing.
Ascending the throne, {unit1_name}
labored to rebuild the land.{asmc rlASMCEpilogueWorldMapIsaachPieceRulersLover}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndInherited}
Opening roads to other realms,
Isaach sought lasting plenty.
Once scorned as a wild frontier
of the east, Isaach blossomed
under {unit1_name}’s reign,
reborn at last as a great power
yielding to none in Jugdral.

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}His beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvin`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvinLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_LarceiCreidne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Deimne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Deimne,{asmc rlASMCEpilogueWorldMapIsaachPieceDeimneLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_DeimneLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}with his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Muirne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Muirne,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Isaach_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Having lost
{wm_highlight WMH_Isaach}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}{font_0}To Seliph, who held Isaach as
his second homeland, its people’s
grief was hard to bear.
They clung to him and begged
that he not forsake them.
Seliph heeded their plea
and took up the rule of Isaach.{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors}
By just governance he brought
to this poor land a wealth
to rival Jugdral’s heartland.
In time, Isaach chose its path
as a province of Grannvale,
walking beside Seliph ever after.

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsSubstitutes`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Prince Shannan, Isaach lay in
despair, lacking an heir.

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsChildren`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Prince Shannan, Scathach, and
Larcei alike, Isaach lay in
despair, lacking an heir.

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_EndInherited`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}and the people as one
labored to raise the realm.\

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_EndNoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}and the people as one
lent their strength to his rule.\

- `EpilogueWorldMap/WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Augustria

#### `EpilogueWorldMap/WorldMapAgustria`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{font_0}After its civil war, Augustria
{wm_highlight WMH_Agustria}{font_0}was annexed by Grannvale
and fell under harsh tyranny.
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMap_Agustria_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Hence the hope of one united
realm lived in every heart,
entrusted to House Nordion,
line of the hero Eldigan.
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}The people hailed {unit1_name}’s
homecoming with wild joy.{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
For in {unit1_name} they beheld
the very image of
King Eldigan in his youth.{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
Under {unit1_name}’s rule, Augustria
grew into Grannvale’s truest
ally, rising to prosperity
never known before.

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

{nl}
Home with {unit1_name} came\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_LayleaLene`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristan`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the knight {unit1_name},{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristanLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristanLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_NannaJeanne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}to labor side by side
for a united Augustria.\

#### `EpilogueWorldMap/WorldMap_Agustria_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Thus the Liberation Army’s
triumph brought Augustria joy,
and its people freely asked to
enter under King Seliph’s rule.
For in their hearts still lived
the memory of Lord Sigurd—
a conqueror in name, yet gentle
to the folk he governed.
To his son Seliph, they felt,
they might safely trust their
country’s fate.
So their wish was granted:
joined to the United Kingdom
of Grannvale, Augustria
entered a calm age
under King Seliph.

- `EpilogueWorldMap/WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Verdane

#### `EpilogueWorldMap/WorldMapVerdane`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{font_0}Even under imperial rule,
{wm_highlight WMH_Verdane}the Kingdom of Verdane was
all but forsaken and left
to ruin.
{wm_clear_highlight}Warring clans tore the land,
order collapsed, and brigands
roamed unchecked.
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}Verdane, land of wood and lake—
its fair green is Sigurd’s prayer,
its clear water Deirdre’s tears,
so its people believe…
{scroll}

#### `EpilogueWorldMap/WorldMap_Verdane_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Amid such ruin, the return
of {unit1_name}, heir to the blood
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}of heroic Prince Jamke,{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler}{font_0}
gave heart to the people, and
youths rallied to {unit1_name}.
Verdane’s war of union ended
before a year was out, and
{unit1_name} ascended the throne.
Aided by Grannvale
and Augustria, {unit1_name}
rebuilt the realm,
winning back the Verdane
that old King Batu once built.

#### `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Verdane_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

After the Holy War, Seliph led
an army west to restore peace
to the troubled land.
Learning he was Deirdre’s son,
the folk of Verdane rejoiced;
to them, Deirdre was legend—
a saint in living memory.
They begged for Seliph’s direct
rule, and Seliph too held deep
love for his mother’s land.
Joined to Grannvale, Verdane
was known thereafter as
the Royal March of Verdane.

- `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Silesse

#### `EpilogueWorldMap/WorldMap_Silesse_Inherited`
<!-- box: world-map (240px, 2 rows) -->

Long held under imperial yoke,
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Silesse welcomed {unit1_name} home
to the throne, to restore
its ravaged lands.
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHermina}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}Fair earth, and a people
who loved peace.
The Silesse Prince Lewyn gave
his life to defend was at last
made whole.

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}his beloved, {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}Princess {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawk`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the wind mage {unit1_name},{asmc rlASMCEpilogueWorldMapSilessePieceCedHawkLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawkLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_FeeHermina`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}the pegasus knight {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{font_0}bright of face
and full of hope.

#### `EpilogueWorldMap/WorldMap_Silesse_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

Long held under imperial yoke,
{wm_highlight WMH_Silesse}Silesse rose up town by town,
and after victory in the Holy War
all Silesse stood free at last.
Yet with no heir left to wear
its crown, the people asked
King Seliph to join them
to Grannvale.
Fair earth, and a people
who loved peace.
Seliph loved the Silesse his
father had loved, and poured all
his strength into restoring
its ruined lands.
{wm_clear_highlight}{pause 10}{font_0}Perhaps it was the least amends
he could make to Prince Lewyn,
who shared his father’s fate—
and to Forseti, warrior of a
distant land, who stayed in this
world to carry on his will…

- `EpilogueWorldMap/WorldMap_Silesse_Piece_Start`: {font_0}And beside the throne stood
- `EpilogueWorldMap/WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Grannvale

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

{font_0}Home to Grannvale’s duchies
returned its heirs:{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
{nl}
{font_0}each taking up the charge
of their ancestral house.

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Velthomer, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelChildren`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Frisia, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Edda, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Dozel, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iuchar`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iuchar,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iucharba`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Iucharba,{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbaLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharbaLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Yngvi, {unit1_name},{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and {unit1_name},{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lester`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}with Lester,{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLesterLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_LesterLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lana`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}and Lana,{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_Oifey`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}to Chalphy, Holy Knight Oifey,{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeyLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_OifeyLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}and his beloved, {unit1_name},\

#### `EpilogueWorldMap/WorldMapGrannvale`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}In Belhalla, royal seat
of Grannvale,
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}Prince Seliph was acclaimed
{wm_highlight WMH_Grannvale}and crowned king by the will
of all the realm.
As king, Seliph bent his strength
{wm_clear_highlight}to healing the land and securing
peace across the continent,
striving for a world of plenty,
free of bondage and scorn.
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}{set_speed 5}Men of later ages say:
In Jugdral’s chronicle there lived
a Holy King,
and his name was Seliph…
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_PrepareQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}And ever at his side

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_SoloQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_QueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

{font_0}stood Queen {unit1_name},
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}smiling gently beside him,
and Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_NoQueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

stood Princess Julia,
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}watching over Seliph
with warm eyes.
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMapIsaach`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapNewThracia`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapSilesse`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{set_speed 2}{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

## The Credits and the Play Record

#### `Epilogue/Credits8DC964`
<!-- box: map/default (232px, 3 rows) -->

{font_0}…And thus,
the long, bitter war of
twenty years at last came to
an end.
{nl}
And the world…

#### `Epilogue/Credits8DC9A6`
<!-- box: map/default (232px, 3 rows) -->

{nl}
{nl}
{nl}
{nl}
Kindness… to know the
sorrow of men.
{nl}
{nl}
{pause 60}Valor… to relieve the
sorrow of men.
{nl}
{nl}
{pause 60}Power… to prevail over the
sorrow of men.
{nl}
{nl}
{pause 60}
{nl}
{nl}
{nl}

#### `Epilogue/Credits8DC9FF`
<!-- box: map/default (232px, 3 rows) -->

{nl}
{nl}
{font_0} 
Prologue:
  Behold, a Holy Knight Is Born
{asmc rlASMCRecordTurnsPrologue}        {number1} turns
Chapter One:
  The Maiden of the Spirit Wood
{asmc rlASMCRecordTurnsChapter1}        {number1} turns
Chapter Two:
  Upheaval in Augustria
{asmc rlASMCRecordTurnsChapter2}        {number1} turns
Chapter Three:
  Eldigan, Lion-Hearted King
{asmc rlASMCRecordTurnsChapter3}        {number1} turns
Chapter Four:
  To Dance Upon the Open Sky
{asmc rlASMCRecordTurnsChapter4}        {number1} turns
Chapter Five:
  The Door of Fate
  Is Opened Wide
{asmc rlASMCRecordTurnsChapter5}        {number1} turns
Chapter Six:
  Those Born to Carry
  On the Light
{asmc rlASMCRecordTurnsChapter6}        {number1} turns
Chapter Seven:
  Across the Desert, Ever On
{asmc rlASMCRecordTurnsChapter7}        {number1} turns
Chapter Eight:
  The Dragon Knights
  of Thracia Ride
{asmc rlASMCRecordTurnsChapter8}        {number1} turns
Chapter Nine:
  For Whom Now Tolls
  the Battle Bell
{asmc rlASMCRecordTurnsChapter9}        {number1} turns
Chapter Ten:
  Of Light, and Dark,
  and All Between
{asmc rlASMCRecordTurnsChapter10}        {number1} turns
Final Chapter:
  The Last of All the Holy Wars
{asmc rlASMCRecordTurnsFinal}        {number1} turns
{nl}
Total: {asmc rlASMCRecordTurnsTotal} {number1} turns
{nl}
{nl}
{nl}
{nl}
{nl}
{asmc rlASMCRecordStartGeneration1}{asmc rlASMCRecordNextGeneration1Unit}
{nl}
{nl}
{asmc rlASMCRecordStartGeneration2}{asmc rlASMCRecordNextGeneration2Unit}
{nl}
{nl}
{nl}
{nl}
{nl}
{nl}

#### `Epilogue/Credits8DCC24`
<!-- box: map/default (232px, 3 rows) -->

{font_0}  {unit1_name}
    {number1} wins, {number2} losses
{nl}

#### `Epilogue/Credits8DCC6B`
<!-- box: map/default (232px, 3 rows) -->

{side $01}{clear}

{font_0}   {unit1_name}
   Helped Seliph rebuild
   the realms.
{pause 90}\

#### `Epilogue/Credits8DCC94`
<!-- box: map/default (232px, 3 rows) -->

{side $01}{clear}

{font_0}   {unit1_name}
   Lived a joyful life.
{pause 90}\

## Engine Helpers

#### `Epilogue/PullDialogueStack`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{stack_eof}
{no_eof}

- `EpilogueWorldMap/WorldMap_WaitFrame`: {pause 1}

## Unused

#### `Epilogue/Piece_Asaello_DaisyDead_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{right}{pause 32}{unit1_name}{font_0}, honestly…
Ah, whatever. Better you
around than nobody.{pause 96}{left}{scroll_all}

#### `Epilogue/Piece_Deimne_MuirneAlive_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going home to Isaach, Deimne?
{right}{pause 32}{font_0}Yeah. It’s my homeland…
{pause 96}{left}{scroll_all}

{font_0}Huh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
Come with me.
{pause 96}{left}{scroll_all}

{font_0}Yes…
{pause 96}\

#### `Epilogue/Piece_Deimne_MuirneDead_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Going home to Isaach, Deimne?
{right}{pause 32}{font_0}Yeah. It’s my homeland…
{pause 96}{left}{scroll_all}

{font_0}Huh… I see…
{right}{pause 32}{unit1_name}{font_0}, I’ve a favor to ask.
Come with me.
{pause 96}{left}{scroll_all}

{font_0}In Muirne’s place?
{right}{pause 32}{font_0}No! It’s you I—
{pause 96}{left}{scroll_all}

{font_0}Sorry—I know.
I’ll go with you to Isaach.
{pause 96}\

#### `Epilogue/Piece_Diarmuid_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, I go with
Diarmuid as well.
{pause 96}{scroll}

{left}{unit1_name}{font_0}? Oh, so that’s it!
I had no idea. My blessings!
{right}{pause 32}{font_0}Thank you…
Though it’s a bit embarrassing.
{pause 96}{left}{scroll_all}

{font_0}Diarmuid is a good man.
Be happy together.
{right}{pause 32}{font_0}Yes. You too, Lord Seliph…
{pause 96}\

#### `Epilogue/Piece_Leif_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{pause 96}{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Prince Leif, you are leaving?
{right}{pause 32}{unit1_name}{font_0}, you will come
with me, will you not?{pause 96}{left}{scroll_all}

{font_0}What? Truly?!
{right}{pause 32}{font_0}Of course. Help me—
I need your strength.
{pause 96}{left}{scroll_all}

{font_0}Y-yes!
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanAlive_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, you look happy—
so glad to go home?
{right}{pause 32}{unit1_name}{font_0}, of course.
It’s where I grew up.
{pause 96}{left}{scroll_all}

{font_0}More than being with me?
{right}{pause 32}{font_0}What…?
{pause 96}{left}{scroll_all}

{font_0}Say, {unit2_name}—
may I come with you?
{right}{pause 32}{font_0}To Isaach? You mean it?
{pause 96}{left}{scroll_all}

{font_0}Yes…
{right}{pause 32}{font_0}Thank you, {unit1_name}.
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanDead_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{left}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}, you look so sad…
Still thinking of Lord Shannan?
{right}{pause 32}{font_0}I can’t help it. He was like
a father to us—how could I
ever forget?{pause 96}{left}{scroll_all}

{font_0}Even with me beside you?
{right}{pause 32}{font_0}What? {unit1_name}—
you’ll come with me?
{pause 96}{left}{scroll_all}

{font_0}Yes—if you want me,
{unit2_name}…
{right}{pause 32}{unit1_name}{font_0}…
{pause 96}\

#### `Epilogue/Piece_Seliph_JuliaAlive_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}Lady {unit1_name}, please watch
over Brother Seliph.
{right}{pause 32}{font_0}Gladly! Yet what of you,
Lady Julia…
{pause 96}{left}{scroll_all}

{font_0}I… will make amends
to Lord Sigurd.
{pause 96}{scroll}

For that was Mother Deirdre’s
wish…
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaDead_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{scroll}

{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Seliph, if I can be of
any help, I will do anything.
{pause 96}{scroll}

I cannot take Lady Julia’s
place, yet I wish to be
your strength.{pause 96}{scroll}

{left}{font_0}Thank you, {unit1_name}.
Now you alone uphold me.
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Piece_Shannan_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}Lord Shannan, you talk to him
like a little brother—and him
King of Grannvale!{right}{pause 32}{unit1_name}{font_0}… True enough.
I suppose it must be King
Seliph from now on.{pause 96}{scroll_all}

Or perhaps Your Majesty
would suit him better?
{pause 96}{scroll}

{left}{font_0}Oh, you’re cross—it hurts to
part with him, doesn’t it?
{pause 96}{scroll}

I’m sorry I teased you…
{right}{pause 32}{font_0}Heh. No matter.
Nothing gets past you.
{pause 96}{left}{scroll_all}

{font_0}Lord Shannan…
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Piece_Tristan_WithLover_Unused`
<!-- box: map/default (232px, 3 rows) -->

{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}, you may go with
Tristan too. I could never
bear to part the two of you.{right}{pause 32}{font_0}What? Lord Seliph, you knew?
{pause 96}{left}{scroll_all}

{font_0}Anyone can see it in your eyes.
Be happy, {unit1_name}.
{right}{pause 32}{font_0}Yes! Thank you!
{pause 96}\
