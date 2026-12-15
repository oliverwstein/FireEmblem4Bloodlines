# Epilogue

<!-- folder: Epilogue -->

## The Throne Room: Belhalla
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Belhalla`: {asmc rlASMCSetBelhallaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Seliph
<!-- trigger: Seliph is alive at the end; the variant by who else lives and whom Seliph married -->

#### `Epilogue/Seliph_JuliaDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Julia dead -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}

#### `Epilogue/Piece_Seliph_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left, Old Lewyn on the right. -->
{font_0}セリスよ､よくやった
よく苦しみにたえてここまで来たな
<!-- lit: Seliph, you did well / You endured suffering well to come this far -->
{pause 96}{scroll}

**Seliph:** レヴィン､戦いは勝利に終わったけど
世界は荒れ果ててしまった
私達はこれからどうすればいいのだろう\
<!-- lit: Lewyn, the battle ended in victory, though / the world has fallen into ruin / What should we do from now on, I wonder -->
**OldLewyn:** {pause 32}荒れ果てた国々を立て直すためには
すべての人が力を合わせて
苦労をわかちあわねばならない{pause 96}{scroll_all}

そのためにはリーダーが必要だ
聖戦士の血を引く者は､
それぞれの国に戻り王となる{pause 96}{scroll}

そして､みなで協力しあい
だれもが幸せになれる
新しい世界を築くのだ{pause 96}{scroll}
<!-- lit: In order to rebuild the ruined countries / all people must join strengths / and share the hardships / For that, leaders are necessary / Those who draw the blood of the Crusaders / return to their respective countries and become kings / And, all cooperating together, / where everyone can become happy, / you build a new world -->

**Seliph:** 新しい世界･･･
<!-- lit: A new world... -->
**OldLewyn:** {pause 32}{font_0}そうだ､そしてセリスよ､
おまえはこのグランベルの王となるのだ
{pause 96}{scroll_all}

おまえには､グランベル王として
この世界のすべてをみちびく
責任があるのだぞ{pause 96}{scroll}
<!-- lit: That's right, and Seliph, / you are to become the king of this Grannvale / You have, as King of Grannvale, / the responsibility to guide / all of this world -->

**Seliph:** 私がグランベルの王に！？
<!-- lit: I, as King of Grannvale!? -->

#### `Epilogue/Piece_Seliph_JuliaDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}そうだ
グランベル王家の血を受け継ぐ者は､
もはや､おまえとユリアだけしかいない{pause 96}{scroll_all}

だがそのユリアは戦いの中に消えた
<!-- lit: That's right / Those who inherit the blood of the Grannvale royal house are / now, only you and Julia / Yet that Julia vanished amid the battle -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ユリア･･･守ると約束したのに･･･
私の責任だ･･･
<!-- lit: Julia... even though I promised to protect you... / It is my responsibility... -->
<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}セリスよ､
ユリアの死をむだにしてはならぬ
{pause 96}{scroll_all}

あの子は､
悲惨な運命にもたえて､戦い続けた
{pause 96}{scroll}

それは､自らのあやまちになやみ
死んでいった母､ディアドラの心を
受け継いだからだ{pause 96}{scroll}

セリスよ､わかるな
おまえは､失われた者達の遺志を
継がねばならぬ{pause 96}{scroll}

人々は､おまえを見守っている
彼らが求めた光を忘れてはならない
<!-- lit: Seliph, / you must not let Julia's death be in vain / That child, / enduring even a tragic fate, kept fighting / That is because she inherited the heart / of her mother Deirdre, who suffered over her own mistake / and died / Seliph, you understand, right / You must inherit the dying wills / of those who were lost / The people are watching over you / You must not forget the light they sought -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}はい･･･
わか⅛りました､レヴィン王
{pause 96}{scroll}

ユリアにつぐなうためにも
この力の限り､やってみます
<!-- lit: Yes... / I understand, King Lewyn / In order to atone to Julia too, / to the limit of this strength, I will try doing it -->
{pause 96}\

- `Epilogue/Seliph_JuliaDead_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}{asmc rlASMCEpilogueSeliphLoverCallJuliaDead}
<!-- direction: Variant: Julia dead, married -->

#### `Epilogue/Seliph_JuliaAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Julia alive -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{scroll}

{close_box}{unload_portrait}{pause 32}\
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}そうだ
グランベル王家の血を受け継ぐ者は､
もはや､おまえたちだけだ{pause 96}{scroll_all}

おまえは､ユリアとともに
失われた者達の遺志を継がねばならぬ
{pause 96}{scroll}

人々は､おまえを見守っている
彼らが求めた光を忘れてはならない
<!-- lit: That's right / Those who inherit the blood of the Grannvale royal house are / now, only you two / You, together with Julia, / must inherit the dying wills of those who were lost / The people are watching over you / You must not forget the light they sought -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}はい･･･
わか⅛りました､レヴィン王
<!-- direction: Loads on the left. -->
この力の限り､やってみます\
<!-- lit: Yes... / I understand, King Lewyn / To the limit of this strength, I will try doing it -->

<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}ユリア､
{pause 96}{scroll_all}

{left}{close_box}{unload_portrait}
@left JuliaHand
{right}おまえもいいな？
<!-- lit: Julia, / you are okay with it too, right? -->
{pause 96}{scroll}

<!-- speaker: Julia -->
**JuliaHand:** {font_0}はい､わたしも
セリス様･･･
いえ､にいさまをお助けしたい{pause 96}{scroll}

たとえどんなに辛くても
わたしは逃げたりしません･･･
<!-- lit: Yes, I too / Lord Seliph... / no, I want to help Elder Brother / Even no matter how painful it may be / I will not run away... -->
{pause 96}\

- `Epilogue/Seliph_JuliaAlive_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{asmc rlASMCEpilogueSeliphLoverCallJuliaAlive}
<!-- direction: Variant: Julia alive, married -->

#### `Epilogue/Lover_Seliph_JuliaAlive_All`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Julia alive, any spouse -->

{scroll}

<!-- direction: Seliph's lover enters on right (Julia alive). -->
<!-- speaker: Julia -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}様､
セリス兄様をたすけてあげてね
<!-- lit: Lady [Unit1], / please help Brother Seliph, okay? -->
<!-- speaker: Seliph's Lover -->
{right}{pause 32}{font_0}はい､喜んで！
でも､ユリア様は･･･
<!-- lit: Yes, gladly! / But, Lady Julia... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Julia -->
{font_0}わたしは･･･､
シグルド様へのつぐないをします
{pause 96}{scroll}

それが､ディアドラ母様の､
願いだったから･･･
<!-- lit: I... / will make atonement to Lord Sigurd. / Because that was / Mother Deirdre's wish... -->
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Lover_Seliph_JuliaDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Julia dead, a noble-spoken spouse -->

{scroll}

<!-- direction: Seliph's noble lover enters on right (Julia dead). -->
<!-- speaker: Lover (noble) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいのです
<!-- lit: Lord Seliph, if I too can be of service, / I will do anything at all. / I cannot take Lady Julia's place, but / I want to be your strength, Lord Seliph. -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: Thank you, [Unit1]. / Right now, only you are the pillar of my heart. -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Lover_Seliph_JuliaDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Julia dead, a spirited spouse -->

{scroll}

<!-- direction: Seliph's peppy lover enters on right (Julia dead). -->
<!-- speaker: Lover (peppy) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいの
<!-- lit: Lord Seliph, if I too can be of service, / I will do anything at all. / I cannot take Lady Julia's place, but / I want to be your strength, Lord Seliph. -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: Thank you, [Unit1]. / Right now, only you are the pillar of my heart. -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

### Belhalla: The End

#### `Epilogue/BelhallaEnd`
<!-- box: map/default (224px, 3 rows) -->
<!-- speaker: Lewyn -->

{scroll}

{right}{pause 32}{font_0}そろそろ､みんなが戦地から
戻る頃だな
{pause 96}{scroll}

セリス､おまえの王としての初仕事だ
みんなにねぎらいの言葉をかけてやれ
{pause 96}\

<!-- lit: It's about time everyone from the battlefields / is returning, isn't it. / Seliph, it's your first job as king. / Speak words of appreciation to everyone. -->

## The Throne Room: Isaach
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Isaach`: {asmc rlASMCSetIsaachEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Shannan
<!-- trigger: Shannan is alive at the end; the variant by who else lives and whom Shannan married -->

#### `Epilogue/Shannan`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Shannan_Start}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Piece_Shannan_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Shannan
<!-- direction: Seliph on the left, Shannan on the right. -->
{font_0}セリスよ､私は国へ帰る
イザークの民が待っているからな
<!-- lit: Seliph, I am returning to my country / Because the people of Isaach are waiting, you know -->
{pause 96}{scroll}

**Seliph:** {font_0}シャナン､あなたには
なんと礼を言えばよいのかわからない
{pause 96}{scroll}

ずっと私を守り続けてくれた
感謝しています
<!-- lit: Shannan, to you / I don't know what words of thanks to say / You kept protecting me the whole time / I am grateful -->
**Shannan:** {pause 32}私はおまえの父､
シグルド公に助けられ､
ディアドラ様にかわいがっていただいた{pause 96}{scroll_all}

しか⅛し､私の過ちで､
ディアドラ様を失ってしまった
その日のことは今でも忘れられない{pause 96}{scroll}

セリスよ､
わびねばならないのは私の方だ
<!-- lit: I was helped by your father, / Duke Sigurd, / and was cherished by Lady Deirdre / However, through my mistake, / I ended up losing Lady Deirdre / Even now I cannot forget that day / Seliph, / the one who must apologize is me -->
{pause 96}{scroll}

**Seliph:** {font_0}いえ､あなたと
イザークの人達のおかげで
私は生きてこられたのです{pause 96}{scroll}

イザークは私のふるさと､
決して､忘れたりはしません
<!-- lit: No, thanks to you and / the people of Isaach / I was able to live on to this point / Isaach is my hometown, / I will never forget it -->
**Shannan:** {pause 32}{font_0}その言葉をきけば､
イザークの者達も喜ぶだろう
<!-- lit: If they hear those words, / the people of Isaach too will surely rejoice -->
{pause 96}{scroll_all}

#### `Epilogue/Piece_Shannan_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{left}{font_0}シャナン､私はあなたを兄と思っている
どうかいつまでも忘れないでいてほしい
<!-- lit: Shannan, I think of you as an elder brother / Please, I want you to never forget -->
<!-- speaker: Shannan -->
{right}{pause 32}私はセリス王に剣をささげた
私は生涯､忘れはしない･･･
<!-- lit: I dedicated my sword to King Seliph / For my whole life, I will not forget... -->
{pause 96}\

#### `Epilogue/Shannan_WithLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: married -->

{set_text dialogueEpilogue_Piece_Shannan_Start}{asmc rlASMCEpilogueShannanLoverCall}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Lover_Shannan_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

<!-- speaker: Lover (noble) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様は､
まるで弟にでも話してるみたい
セリス様はグランベル王なのですよ\
<!-- lit: Lord Shannan, / it's just like you're talking to a little brother. / Lord Seliph is the King of Grannvale, you know. -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: [Unit1], huh..., that's true. / From now on I'll have to call him King Seliph, won't I? / Or else / would it be better to say something like His Majesty the King? -->
{pause 96}{scroll}

<!-- speaker: Lover (noble) -->
{left}{font_0}ごめんなさい･･･
シャナン様はセリス様と
離ればなれになるのが辛いのですね{pause 96}{scroll}

すみません､
いやなことをいってしまって･･･
<!-- lit: I'm sorry... / Lord Shannan, it's painful for you / to be separated from Lord Seliph, isn't it? Excuse me, / for having said something unpleasant... -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: Heh, it's fine. / I can't lie to you. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}シャナン様･･･
<!-- lit: Lord Shannan... -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Lover_Shannan_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

<!-- speaker: Lover (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様ったら､
まるで弟にでも話してるみたい
セリス様はグランベル王なのにね\
<!-- lit: Honestly, Lord Shannan, / it's just like you're talking to a little brother, / even though Lord Seliph is the King of Grannvale. -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: [Unit1], huh..., that's true. / From now on I'll have to call him King Seliph, won't I? / Or else / would it be better to say something like His Majesty the King? -->
{pause 96}{scroll}

<!-- speaker: Lover (peppy) -->
{left}{font_0}あ､シャナン様ったら､怒ってる
そうか､離ればなれになるのが辛いんだ
{pause 96}{scroll}

ごめんなさい､
やなこといっちゃって･･･
<!-- lit: Ah, Lord Shannan, you're angry. / I see, it's painful to be separated from him. / I'm sorry, / for saying something unpleasant... -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: Heh, it's fine. / I can't lie to you. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}シャナン様･･･
<!-- lit: Lord Shannan... -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

### Scathach
<!-- trigger: Scathach is alive at the end; the variant by who else lives and whom Scathach married -->

#### `Epilogue/Scathach_ShannanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan dead -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanDead}

#### `Epilogue/Piece_Scathach_ShannanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Scathach
<!-- direction: Seliph on the left, Scathach on the right. -->
{font_0}セリス様､私は国へ戻ります
亡くなられたシャナン王に代わり
私がイザーク国を守らねばなりません{pause 96}{scroll}
<!-- lit: Lord Seliph, I am returning to my country / In place of the late King Shannan / I must protect the country of Isaach -->

**Seliph:** {font_0}そうだね､スカサハ
シャナン王亡き今となっては
イザーク王家にはきみしかいない{pause 96}{scroll}

どうかイザークの人々を頼む
<!-- lit: That's right, Scathach / Now that King Shannan is gone / there is only you left in the Isaach royal house / Please, I entrust the people of Isaach to you -->
**Scathach:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: Yes, even staking this life! -->
{pause 96}\

- `Epilogue/Scathach_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}
<!-- direction: Variant: Shannan dead, married -->

#### `Epilogue/Scathach_ShannanAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}

#### `Epilogue/Piece_Scathach_ShannanAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Scathach
<!-- direction: Seliph on the left, Scathach on the right. -->
{font_0}セリス様､私も王とともに国へ戻ります
シャナン様をお助けして､
イザーク国を再建したいのです{pause 96}{scroll}
<!-- lit: Lord Seliph, I too will return to the country together with the king / Assisting Lord Shannan, / I want to rebuild the country of Isaach -->

**Seliph:** {font_0}そうだね､スカサハ
シャナン王にはきみが必要だ
{pause 96}{scroll}

亡くなったきみの母上､
アイラ様のためにも
イザークの人々を助けてほしい\
<!-- lit: That's right, Scathach / King Shannan needs you / For the sake of your late mother, / Lady Ayra, too, / I want you to help the people of Isaach -->
**Scathach:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: Yes, even staking this life! -->
{pause 96}\

- `Epilogue/Scathach_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}
<!-- direction: Variant: Shannan alive, married -->

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_All`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Shannan alive, any spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそうね､
国に戻れるのがそんなにいいの
<!-- lit: [Unit2], you look happy. / Is being able to return to your country that nice? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}､あたりまえさ
自分の育った国だもの
<!-- lit: [Unit1], of course! / It's the country where I grew up, after all. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}そう･･･私よりも？
<!-- lit: Oh... Even more than me? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？･･･
<!-- lit: Eh?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}ね､{unit2_name}､
私も､いっしょに行っていい？
<!-- lit: Hey, [Unit2], / can I go together with you too? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}イザークに？　きみが？
一緒に来てくれると言うのか？
<!-- lit: To Isaach? You? / Are you saying you'll come with me? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}うん･･･
<!-- lit: Yeah... -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}､ありがとう
<!-- lit: [Unit1], thank you. -->
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Shannan alive, Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそう､
でもきもちはわかるわ
やっと国に帰れるんだものね\
<!-- lit: [Unit2], you look happy, / but I understand how you feel. / Because you can finally return to your country, right? -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}ああ､{unit1_name}だってそうだろ
イザークは俺達が育った国だからな
<!-- lit: Yeah, [Unit1] feels the same, right? / Because Isaach is the country where we grew up. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}ええ･･･
<!-- lit: Yes... -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}は一緒に帰ってくれるだろう
<!-- lit: [Unit1] will return together with me, won't you? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}うん･･･そのつもりだけど
<!-- lit: Yeah... that's my intention, though. -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}よかった､それをきいて安心したよ
<!-- lit: I'm glad, I'm relieved to hear that. -->
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_JeanneNanna`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Shannan dead, Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は悲しそうね･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: [Unit2] looks sad... / You still can't forget / about Lord Shannan, can you. -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: That's impossible. / To us siblings, he was the same as a father— / how could I forget him? -->

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: I see... Even with me by your side, is it no good? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
本気なのか？
<!-- lit: Eh? ...[Unit1], / are you serious? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: Yes, if [Unit2] is okay with it... -->
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Shannan dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: [Unit2], you look sad... / You still can't forget / about Lord Shannan, can you. -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: That's impossible. / To us siblings, he was the same as a father— / how could I forget him? -->

<!-- speaker: Unit1 (noble) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: I see... Even with me by your side, is it no good? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
本気なのか？
<!-- lit: Eh? ...[Unit1], / are you serious? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: Yes, if [Unit2] is okay with it... -->
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Shannan dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないの\
<!-- lit: [Unit2], you look sad... / You still can't forget / about Lord Shannan? -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: That's impossible. / To us siblings, he was the same as a father— / how could I forget him? -->

<!-- speaker: Unit1 (peppy) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: I see... Even with me by your side, is it no good? -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
いっしょに来てくれるのか？
<!-- lit: Eh? ...[Unit1], / will you come together with me? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うん､{unit2_name}がいいのなら･･･
<!-- lit: Yeah, if [Unit2] is okay with it... -->
{pause 96}\

### Dalvin
<!-- trigger: Dalvin is alive at the end; the variant by who else lives and whom Dalvin married -->

#### `Epilogue/Dalvin_ShannanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan dead -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}

#### `Epilogue/Piece_Dalvin_ShannanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Dalvin
<!-- direction: Seliph on the left, Dalvin on the right. -->
{font_0}セリス様､私は国へ戻ります
{pause 96}{scroll}

亡くなられたシャナン王に代わり､
われらがイザーク国を
守らねばなりません{pause 96}{scroll}
<!-- lit: Lord Seliph, I am returning to my country / In place of the late King Shannan, / our country of Isaach / we must protect -->

**Seliph:** {font_0}そうだね､ロドルバン
シャナン王は亡くなり､
イザーク王家の血は絶えてしまった{pause 96}{scroll}

私もできるだけのことはするが､
それまではきみたちが
イザークを守るんだ\
<!-- lit: That's right, Dalvin / King Shannan passed away, / and the blood of Isaach's royal house has died out / I too will do what I can, though, / until then you all / are to protect Isaach -->
**Dalvin:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: Yes, even staking this life! -->
{pause 96}\

- `Epilogue/Dalvin_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}
<!-- direction: Variant: Shannan dead, married -->

#### `Epilogue/Dalvin_ShannanAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}

#### `Epilogue/Piece_Dalvin_ShannanAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Dalvin
<!-- direction: Seliph on the left, Dalvin on the right. -->
{font_0}セリス様､私も王とともに国へ戻ります
シャナン様をお助けして､
イザーク国を再建したいのです{pause 96}{scroll}
<!-- lit: Lord Seliph, I too will return to the country together with the king / Assisting Lord Shannan, / I want to rebuild the country of Isaach -->

**Seliph:** {font_0}そうだね､ロドルバン
シャナン王にはきみが必要だ
{pause 96}{scroll}

力を合わせて
イザークの人々を助けてほしい
<!-- lit: That's right, Dalvin / King Shannan needs you / Joining strengths, / I want you to help the people of Isaach -->
**Dalvin:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: Yes, even staking this life! -->
{pause 96}\

- `Epilogue/Dalvin_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}
<!-- direction: Variant: Shannan alive, married -->

### Larcei
<!-- trigger: Larcei is alive at the end; the variant by who else lives and whom Larcei married -->

#### `Epilogue/Larcei_ShannanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan dead -->

@left Seliph
@right Larcei
{font_0}セリス様､私は国へ戻ります
亡くなられたシャナン王に代わり
私がイザーク国を守ります{pause 96}{scroll}
<!-- lit: Lord Seliph, I am returning to my country. / In place of the late King Shannan, / I will protect the country of Isaach. -->

**Seliph:** {font_0}そうだね､ラクチェ
イザーク王家に残ったのは
きみだけになってしまった{pause 96}{scroll}

イザークの人々にとっては
きみだけが頼りなんだ
どうか彼らを守ってほしい\
<!-- lit: That's right, Larcei. / The one left in the Isaach royal family / has become only you. / For the people of Isaach, / only you are their reliance. / Please, I want you to protect them. -->
**Larcei:** {pause 32}{font_0}はい､セリス様､この命にかけても！
<!-- lit: Yes, Lord Seliph, even staking this life! -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Piece_CreidneLarcei_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{unit2_name}{font_0}･･･
いつの日か､また会えると信じている
どうか元気で･･･{pause 96}\
<!-- lit: {unit2_name}... / Someday, I believe we will meet again / Please be well... -->

#### `Epilogue/CreidneLarcei_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

@left Seliph
<!-- speaker: Creidne / Larcei -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も国に帰ります
<!-- lit: Lord Seliph, I too am returning to my country. -->
{pause 96}{scroll}

**Seliph:** {unit1_name}{font_0}はかわいそうなことをした
許してほしい
<!-- lit: ...suffered a pitiful fate. / I want you to forgive me. -->
<!-- speaker: Creidne / Larcei -->
{right}{pause 15}{font_0}いえ､それは私の罪です
彼を守れなかった･･･私は生涯､
彼を忘れることはできません･･･{pause 96}\
<!-- lit: No, that is my sin. / I could not protect him... For my whole life, I / cannot forget him... -->
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Larcei_ShannanAlive_ScathachDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive, Scathach dead -->

@left Seliph
@right Larcei
{font_0}セリス様､私も王と一緒に国に帰ります
<!-- lit: Lord Seliph, I too am returning to our country together with the king. -->
{pause 96}{scroll}

**Seliph:** {font_0}さみしいだろうが､がんばってほしい
スカサハのことは･･･
<!-- lit: It will probably be lonely, but I want you to do your best. / About Scáthach... -->
**Larcei:** {pause 32}{font_0}いえ､わかっています
私は･･･兄を誇りに思います･･･
<!-- lit: No, I understand. / I... am proud of my brother... -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/CreidneLarcei_ShannanAlive_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive, Brother alive -->

@left Seliph
<!-- speaker: Creidne / Larcei -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も兄とともに国に帰ります
<!-- lit: Lord Seliph, I too am returning to our country together with my brother. -->
{pause 96}{scroll}

**Seliph:** {set_text dialogueEpilogue_Piece_CreidneLarcei_End}

### Creidne
<!-- trigger: Creidne is alive at the end; the variant by who else lives and whom Creidne married -->

#### `Epilogue/Creidne_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_CreidneLarcei_LoverDead}

#### `Epilogue/Creidne_ShannanAlive_DalvinDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive, Dalvin dead -->

@left Seliph
@right Creidne
{font_0}セリス様､私も王と一緒に国に帰ります
<!-- lit: Lord Seliph, I too am returning to our country together with the king. -->
{pause 96}{scroll}

**Seliph:** {font_0}ロドルバンはかわいそうなことをした
許してほしい
<!-- lit: Dalvin suffered a pitiful fate. / I want you to forgive me. -->
**Creidne:** {pause 32}{font_0}いえ､兄は本望だったと思います
私は･･･兄を誇りに思います･･･
<!-- lit: No, I think my brother was content with his fate. / I... am proud of my brother... -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Creidne_ShannanAlive_DalvinAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Shannan alive, Dalvin alive -->

{set_text dialogueEpilogue_CreidneLarcei_ShannanAlive_BrotherAlive}

### Deimne
<!-- trigger: Deimne is alive at the end; the variant by who else lives and whom Deimne married -->

#### `Epilogue/Deimne_MuirneDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Muirne dead -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneDead}

#### `Epilogue/Piece_Deimne_MuirneDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Deimne
<!-- direction: Seliph on the left, Deimne on the right. -->
{font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
{pause 96}{scroll}

**Seliph:** {font_0}ディムナ､きみもイザークへ･･･
<!-- lit: Deimne, you too to Isaach... -->
**Deimne:** {pause 32}{font_0}はい､いろ⅛いろとお世話になりました
<!-- lit: Yes, I have been variously looked after by you -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}マナのことはすまなかった
許してほしい･･･
<!-- lit: About Mana, I'm sorry / I want you to forgive me... -->
**Deimne:** {pause 32}{font_0}それは･･･私の責任です
マナは､セリス様を･･･
<!-- lit: That is... my responsibility / Mana, Lord Seliph... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､わかってる
ディムナ､また会おう
いつの日か､きっと･･･\
<!-- lit: Yeah, I understand / Deimne, let's meet again / Someday, surely... -->
**Deimne:** {pause 32}{font_0}はい！
<!-- lit: Yes! -->
{pause 96}\

- `Epilogue/Deimne_MuirneDead_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneDead}{asmc rlASMCEpilogueDeimneLoverCallMuirneDead}
<!-- direction: Variant: Muirne dead, married -->

#### `Epilogue/Deimne_MuirneAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Muirne alive -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}

#### `Epilogue/Piece_Deimne_MuirneAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Deimne
<!-- direction: Seliph on the left, Deimne on the right. -->
{font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
{pause 96}{scroll}

**Seliph:** {font_0}ディムナ､きみもイザークへ･･･
<!-- lit: Deimne, you too to Isaach... -->
**Deimne:** {pause 32}{font_0}はい､いろ⅛いろとお世話になりました
<!-- lit: Yes, I have been variously looked after by you -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}いや､私こそ感謝してる
ありがとう
<!-- lit: No, I'm the one who is grateful / Thank you -->
**Deimne:** {pause 32}{font_0}セリス様､どうかお元気で！
<!-- lit: Lord Seliph, please be well! -->
{pause 96}\

- `Epilogue/Deimne_MuirneAlive_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}{asmc rlASMCEpilogueDeimneLoverCallMuirneAlive}
<!-- direction: Variant: Muirne alive, married -->

#### `Epilogue/Lover_Deimne_MuirneAlive_All`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne alive, any spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: [Unit2], are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: Yeah, that's my intention... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}ふーん､そうなの･･･
<!-- lit: Hmm, is that so... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: [Unit1], I have a favor to ask. / I want you to come together with me. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}えっ､いいの！？
私も連れていってくれるの
<!-- lit: Eh, really?! / You'll take me along too? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん！　きみさえよければ
<!-- lit: Yeah! As long as you're okay with it. -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneAlive_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne alive, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}はイザークへ帰るの？
<!-- lit: Is [Unit2] returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだけど{unit1_name}は？
<!-- lit: Yeah, that's my intention, but what about [Unit1]? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
私は･･･どうするかな･･･
<!-- lit: I... wonder what I'll do... -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}･･･ぼくは{unit1_name}と一緒に帰りたい
<!-- lit: ...I want to return together with [Unit1]. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}どうして？
<!-- lit: Why? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}もちろん､きみが好きだから！！
<!-- lit: Of course, because I love you!! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なに､ばかな事を言ってるのよ！
でも､まあいいわ
一緒にかえってあげる{pause 96}\
<!-- lit: What stupid things are you saying! / But, well, fine. / I'll go home with you. -->

#### `Epilogue/Lover_Deimne_MuirneAlive_LindaTine`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne alive, Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: [Unit2], are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: Yeah, that's my intention... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}ふーん､そうなの･･･
<!-- lit: Hmm, is that so... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: [Unit1], I have a favor to ask. / I want you to come together with me. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}えっ､いいの！？
私も連れていってくれるの･･･
<!-- lit: Eh, really?! / You'll take me along too... -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん！　きみさえよければ
<!-- lit: Yeah! As long as you're okay with it. -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne dead, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}はイザークへ帰るの？
<!-- lit: Is [Unit2] returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだけど{unit1_name}は？
<!-- lit: Yeah, that's my intention, but what about [Unit1]? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
私は･･･どうするかな･･･
<!-- lit: I... wonder what I'll do... -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}･･･ぼくは{unit1_name}と一緒に帰りたい
<!-- lit: ...I want to return together with [Unit1]. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: Could it be, as a replacement for [sibling]? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　きみが好きだから！！
<!-- lit: That's wrong! Because I love you!! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なに､ばかな事を言ってるのよ！
でも､まあいいわ
一緒に帰ってあげる{pause 96}\
<!-- lit: What stupid things are you saying! / But, well, fine. / I'll go home with you. -->

#### `Epilogue/Lover_Deimne_MuirneDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: [Unit2], are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: Yeah, that's my intention... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ふーん､そうなの･･･
<!-- lit: Hmm, is that so... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: [Unit1], I have a favor to ask. / I want you to come together with me. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: Could it be, as a replacement for [sibling]? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　ぼくはきみが･･･
<!-- lit: That's wrong! I [love] you... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ごめんなさい､わかってる
私も行くわ､イザークへ
<!-- lit: I'm sorry, I understand. / I'll go too, to Isaach. -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: [Unit2], are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: Yeah, that's my intention... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}ふーん､そうなの･･･
<!-- lit: Hmm, is that so... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: [Unit1], I have a favor to ask. / I want you to come together with me. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: Could it be, as a replacement for [sibling]? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　ぼくはきみが･･･
<!-- lit: That's wrong! I [love] you... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}ごめん､わかってるの
私も行くわ､イザークへ
<!-- lit: Sorry, I understand. / I'll go too, to Isaach. -->
{pause 96}\

### Muirne
<!-- trigger: Muirne is alive at the end; the variant by who else lives and whom Muirne married -->

#### `Epilogue/Muirne_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: Lord Seliph, / I have been variously looked after by you -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､ごめん
<!-- lit: Mana..., sorry -->
**Muirne:** {pause 32}{font_0}え･･････？
<!-- lit: Huh......? -->
{pause 96}\
**Seliph:** {scroll_all}
{unit1_name}{font_0}を死なせてしまって･･･
でも彼は､きっときみを見守っている
だから､元気を出して\
<!-- lit: Having let {unit1_name} die... / But he is surely watching over you / So, bring out your spirits -->
**Muirne:** {pause 32}{font_0}はい､セリス様･･･
<!-- lit: Yes, Lord Seliph... -->
{pause 96}\

#### `Epilogue/Muirne_DeimneDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Deimne dead -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: Lord Seliph, / I have been variously looked after by you -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､きみまで･･･
<!-- lit: Mana..., even you... -->
**Muirne:** {pause 32}私にはイザークしか
帰れるところがありません
さみしいけど､しかたないもの{pause 96}\
<!-- lit: For me, only Isaach / is a place I can return to / It's lonely, though, it can't be helped, after all -->
**Seliph:** {scroll_all}
{font_0}マナ､ごめん･･･
<!-- lit: Mana, sorry... -->
{pause 96}\

#### `Epilogue/Muirne_DeimneAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Deimne alive -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: Lord Seliph, / I have been variously looked after by you -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､きみまで･･･
<!-- lit: Mana..., even you... -->
**Muirne:** {pause 32}私にはイザークしか
帰れるところがないもの
{pause 96}{scroll_all}

ディムナ兄さんと一緒に
イザークの復興を助けます
<!-- lit: For me, only Isaach / is a place I can return to, after all / Together with brother Deimne / I will help Isaach's reconstruction -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･
<!-- lit: Mana... -->
{pause 96}\

### Isaach: The End

#### `Epilogue/IsaachEnd_Multiple`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Multiple -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{font_0}イザークの者達よ､{set_text dialogueEpilogue_Piece_IsaachEnd_End}
<!-- lit: People of Isaach, -->

#### `Epilogue/Piece_IsaachEnd_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}では､別れの時だ
<!-- lit: Well then, it is the time of parting -->

#### `Epilogue/Piece_Region_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{scroll_all}

{left}{close_box}{unload_portrait}

#### `Epilogue/Piece_IsaachEnd_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
元気でくらせよ！
<!-- lit: Live in good health! -->
{pause 96}\

#### `Epilogue/IsaachEnd_Solo`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Solo -->

{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{set_text dialogueEpilogue_Piece_IsaachEnd_End}

## The Throne Room: New Thracia
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/NewThracia`: {asmc rlASMCSetNewThraciaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Leif
<!-- trigger: Leif is alive at the end; the variant by who else lives and whom Leif married -->

#### `Epilogue/Leif_AltenaDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Altena dead -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}それは､わが姉､アルテナへの
せめてものつぐないです
<!-- lit: That is, to my older sister Altena, / at least a small atonement. -->
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Piece_Leif_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Leif
<!-- direction: Seliph on the left, Leif on the right. -->
{font_0}セリス様､お世話になりました
私はレンスターに戻ります
{pause 96}{scroll}

戦火に焼かれたトラキア半島の国々を
再建したいのです
<!-- lit: Lord Seliph, I have been in your care / I am returning to Leinster / The countries of the Thracia Peninsula burned in the fires of war / I want to rebuild them -->
{pause 96}{scroll}

#### `Epilogue/Piece_Leif_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そうか･･･
トラキアが滅亡した今､
{pause 96}{scroll}

きみは､統一トラキア王国の王として､
重大な責任を負っている
{pause 96}{scroll}

大変だとは思うが､
どうか､がんばってほしい
<!-- lit: Is that so... / Now that Thracia has fallen, / you, as king of the United Kingdom of Thracia, / bear a grave responsibility / I think it will be hard, though, / please, I want you to do your best -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}はい､セリス様もどうかお元気で
<!-- lit: Yes, Lord Seliph too, please be well -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}かつて､わが父､シグルドと､
きみの父上､キュアン王子は
生死を分かち合った親友だった{pause 96}{scroll}

リーフ王子､
私たちもそうありたいと願っています
<!-- lit: Once, my father, Sigurd, and / your father, Prince Quan, were / close friends who shared life and death / Prince Leif, / I wish that we too may be like that -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}はい！　わたくしも！！
<!-- lit: Yes! I too!! -->
{pause 96}\

#### `Epilogue/Leif_AltenaDead_WithLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Altena dead, married -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}それは､わが姉､アルテナへの
せめてものつぐないです
<!-- lit: That is, to my older sister Altena, / at least a small atonement. -->
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaDead}\

#### `Epilogue/Leif_AltenaAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Altena alive -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}わが姉､アルテナも
そのことを望んでいます
<!-- lit: My older sister Altena as well / wishes for that. -->
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Leif_AltenaAlive_WithLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Altena alive, married -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}わが姉､アルテナも
そのことを望んでいます
<!-- lit: My older sister Altena as well / wishes for that. -->
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaAlive}\

#### `Epilogue/Lover_Leif_AltenaAlive_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Altena alive, Creidne or Larcei -->

{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまうのですか･･･
<!-- lit: Prince Leif, are you going away...? -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: [Unit1], you'll come with me, won't you? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}え？　私が行ってもよいのですか！？
<!-- lit: Huh? Is it all right for me to go!? -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: Of course, I want you to help me. / I need your strength. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}は､はい･･･
<!-- lit: Y-yes... -->
{pause 96}\

#### `Epilogue/Lover_Leif_AltenaDead_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Altena dead, Creidne or Larcei -->

{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまうのですか･･･
<!-- lit: Prince Leif, are you going away...? -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: [Unit1], you'll come with me, won't you? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}え？　私が行ってもよいのですか！？
<!-- lit: Huh? Is it all right for me to go!? -->
<!-- speaker: Leif -->
{right}{pause 32}亡くなった姉上に代わって
私をたすけてほしい
きみの力が必要なんだ{pause 96}{left}{scroll_all}
<!-- lit: In place of my late elder sister, / I want you to help me. / I need your strength. -->

<!-- speaker: Creidne / Larcei -->
{font_0}は､はい･･･
<!-- lit: Y-yes... -->
{pause 96}\

#### `Epilogue/Lover_Leif_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまわれるのですか
<!-- lit: Prince Leif, are you going away? -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: [Unit1], you'll come with me, won't you? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}え？　よいのですか！？
<!-- lit: Huh? Is it all right!? -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: Of course, I want you to help me. / I need your strength. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}は､はい！！
<!-- lit: Y-yes!! -->
{pause 96}\

#### `Epilogue/Lover_Leif_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ様､行っちゃうの
<!-- lit: Lord Leif, are you leaving? -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: [Unit1], you'll come with me, won't you? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}えっ？　あたしも行っていいの！？
<!-- lit: Huh? Is it okay for me to go too!? -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: Of course, I want you to help me. / I need your strength. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}わっ､リーフ様っ､うれしい！！
<!-- lit: Wah, Lord Leif, I'm so happy!! -->
{pause 96}\

### Altena
<!-- trigger: Altena is alive at the end; the variant by who else lives and whom Altena married -->

#### `Epilogue/Altena_LeifDead_ArionDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif dead, Arion dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Altena_LeifDead}{font_0}アリオーンの事は･･･
<!-- lit: About Arion... -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それは･･･
もう･･･終わったことです･･･
<!-- lit: That is... / already... a finished matter... -->
{pause 96}\

#### `Epilogue/Piece_Altena_LeifDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Altena
<!-- direction: Seliph on the left, Altena on the right. -->
{font_0}セリス様､お世話になりました
私はレンスターに戻ります
{pause 96}{scroll}

戦火に焼かれたトラキア半島の国々を
ほおってはおけません
{pause 96}{scroll}

弟のリーフに代わって
私がレンスターを再建します
<!-- lit: Lord Seliph, I have been in your care / I am returning to Leinster / The countries of the Thracia Peninsula burned in the fires of war / I cannot leave them unattended / In place of my younger brother Leif / I will rebuild Leinster -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
{pause 96}{scroll}

リーフ王子を失った今､
統一トラキア王国の運命は
あなたに委ねられている{pause 96}{scroll}

大変だとは思うが､
どうか､がんばってほしい
<!-- lit: Is that so... / Now that we have lost Prince Leif, / the fate of the United Kingdom of Thracia / is entrusted to you / I think it will be hard, though, / please, I want you to do your best -->
**Altena:** {pause 32}{font_0}はい､セリス様もどうかお元気で
<!-- lit: Yes, Lord Seliph too, please be well -->
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Altena_LeifDead_ArionAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif dead, Arion alive -->

{set_text dialogueEpilogue_Piece_Altena_LeifDead}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

#### `Epilogue/Piece_Altena_ArionAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{font_0}アリオーンも力になってくれればいいが･･･
<!-- lit: It would be good if Arion too would become strength [for you]... -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それは･･･
今はまだ無理です
でも､いつか､時がたてば･･･{pause 96}\
<!-- lit: That is... / right now it is still impossible / But, someday, if time passes... -->

#### `Epilogue/Altena_LeifAlive_ArionDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif alive, Arion dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{font_0}アリオーンの事は､残念でした･･･
あなたは､彼を愛していたのでしょう
<!-- lit: About Arion, it was regrettable... / You loved him, didn't you. -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それはもう言わないで！
もう･･･終わったことです･･･
<!-- lit: Don't say that anymore! / It's already... a finished matter... -->
{pause 96}\

#### `Epilogue/Piece_Altena_LeifAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Altena
<!-- direction: Seliph on the left, Altena on the right. -->
**Seliph:** {font_0}アルテナ王女･･･
あなたもトラキアへ･･･
<!-- lit: Princess Altena... / you too to Thracia... -->
**Altena:** {pause 32}{font_0}はい､リーフ王を助けて､
トラキアの統一をなしとげてみます
{pause 96}{scroll_all}

それが､私を育ててくれた
トラバント王や､アリオーンへの､
せめてもの罪滅ぼしです{pause 96}{scroll}
<!-- lit: Yes, helping King Leif, / I will try to accomplish the unification of Thracia / That is, toward King Travant and Arion / who raised me, / at least a small atonement for my sins -->

**Seliph:** 

#### `Epilogue/Altena_LeifAlive_ArionAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif alive, Arion alive -->

{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

### Finn
<!-- trigger: Finn is alive at the end; the variant by who else lives and whom Finn married -->

#### `Epilogue/Finn_LeifDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif dead -->

<!-- speaker: Finn -->
{set_text dialogueEpilogue_Piece_Finn}騎士が主君への義務を果たすのは
当然のこと
{pause 96}{scroll_all}

でも私は､
リーフ王子を守ることができなかった
{pause 96}{scroll}

そうおっしゃられては､
私が恥ずか⅛しくなります
<!-- lit: For a knight to fulfill his duty to his lord is / a natural thing. / But I / could not protect Prince Leif. / When you speak like that, / I feel ashamed. -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そんなに自分を責めないでください
私まで辛くなります
{pause 96}{scroll}

フィンどの､トラキアを頼みます
どうか人々を助けて下さい
<!-- lit: Please don't blame yourself so much. / Even I become pained. / Sir Finn, I entrust Thracia to you. / Please help the people. -->
<!-- speaker: Finn -->
{right}{pause 32}{font_0}はい､それこそがキュアン様､
リーフ様へのつぐないです
この力の限り尽くしてみます{pause 96}\
<!-- lit: Yes, that very thing / is my atonement to Lord Quan and Lord Leif. / I will strive to the limit of this strength. -->

#### `Epilogue/Piece_Finn`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right AdultFinn
<!-- direction: Seliph on the left, Adult Finn on the right. -->
<!-- speaker: Finn -->
{font_0}セリス様､私も国へ戻ります
どうか､お元気で
<!-- lit: Lord Seliph, I too am returning to my country / Please, be well -->
{pause 96}{scroll}

**Seliph:** 騎士フィン､ありがとう
あなたには父上と私と､
二代にわたって､助けていただきました{pause 96}{scroll}

本当に､なんと礼を言えばよいのか･･･
<!-- lit: Knight Finn, thank you / By you, my father and I, / across two generations, we have been helped / Truly, what words of thanks should I say... -->
**AdultFinn:** {pause 32}\

#### `Epilogue/Finn_LeifAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Leif alive -->

<!-- speaker: Finn -->
{set_text dialogueEpilogue_Piece_Finn}私は､レンスター王国の騎士として
主君への忠誠を果たしただけ､
騎士として当然の事をしたまでです{pause 96}{scroll_all}
<!-- lit: As a knight of the Kingdom of Leinster, I / only fulfilled my loyalty to my lord; / I merely did what is natural as a knight. -->

<!-- speaker: Seliph -->
{left}{font_0}フィンどの､トラキアを頼みます
リーフ王子を助けて
トラキアの平和をかなえてください\
<!-- lit: Sir Finn, I entrust Thracia to you. / Aid Prince Leif and / please bring about peace in Thracia. -->

<!-- speaker: Finn -->
{right}{pause 32}{font_0}はい､それこそが
キュアン様の願いでした
この力の限り尽くしてみます{pause 96}\
<!-- lit: Yes, that very thing / was Lord Quan's wish. / I will strive to the limit of this strength. -->

### Hannibal
<!-- trigger: Hannibal is alive at the end; the variant by who else lives and whom Hannibal married -->

#### `Epilogue/Hannibal_CharlotDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Charlot dead -->

<!-- speaker: Hannibal -->
{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}シャルロー{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}
<!-- lit: Charlot -->

#### `Epilogue/Piece_Hannibal_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Hannibal
<!-- direction: Seliph on the left, Hannibal on the right. -->
{font_0}セリス王よ､世話になった
私もこれで失礼する
<!-- lit: King Seliph, I have been in your care / I too will take my leave with this -->
{pause 96}{scroll}

**Seliph:** {font_0}ハンニバル将軍
あなたもトラキアへ？
<!-- lit: General Hannibal / you too to Thracia? -->
**Hannibal:** {pause 32}\

#### `Epilogue/Piece_Hannibal_CharlotCoirpreDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Hannibal -->
{font_0}のいないトラキアなど
帰りたくはないが､
民のことを思うとそうもいくまい{pause 96}{left}{scroll_all}
<!-- lit: A Thracia without {child_name Charlot/Coirpre}, / I don't want to return to, though / when I think of the people, that won't do either -->

<!-- speaker: Seliph -->
{font_0}おきもちは､おさっしします･･･
いろ⅛いろとありがとう
どうかお元気で･･･{pause 96}\
<!-- lit: Your feelings, I sympathize with... / Thank you for everything / Please be well... -->

#### `Epilogue/Hannibal_CharlotAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Charlot alive -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

#### `Epilogue/Piece_Hannibal_CharlotCoirpreAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Hannibal -->
{font_0}うむ､民が待っているのでな
トラキアを救わねばならん
<!-- lit: Mm, because the people are waiting / I must save Thracia -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうですね､トラキアの再建には
将軍のお力が必要です
どうか､若い彼らを助けて下さい{pause 96}\
<!-- lit: That is so, for Thracia's reconstruction / the general's strength is necessary / Please, help those young ones -->

#### `Epilogue/Hannibal_CoirpreDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Coirpre dead -->

<!-- speaker: Hannibal -->
{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}コープル{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}
<!-- lit: Coirpre -->

#### `Epilogue/Hannibal_CoirpreAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Coirpre alive -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

### Charlot
<!-- trigger: Charlot is alive at the end; the variant by who else lives and whom Charlot married -->

#### `Epilogue/CharlotCoirpre_HannibalDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Hannibal dead -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}

#### `Epilogue/Piece_CharlotCoirpre_HannibalDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､きみまで行くのか？
でも､どうして？
ハンニバル将軍はもう･･･\
<!-- lit: {unit2_name}, even you are going? / But, why? / General Hannibal is already... -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}わかっています､でも､トラキアは
父さんが愛した国だから･･･
{pause 96}{scroll_all}

ぼくだって､
父さんの遺志を継ぎたいんだ！
<!-- lit: I know, but, Thracia is / the country Dad loved, so... / Even I, / I want to inherit Dad's dying will! -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
{unit2_name}､すまない
私が悪かった･･･\
<!-- lit: Is that so... / {unit2_name}, I'm sorry / I was in the wrong... -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}いえ､セリス様
ぼくだってもう子供じゃないから
わかっています{pause 96}{scroll_all}

父さんのことは悲しいけど
誰もうらんでなどいません
ぼくこそ､ごめんなさい{pause 96}\
<!-- lit: No, Lord Seliph / Even I am not a child anymore, so / I understand / About Dad it's sad, though / I don't hold a grudge against anyone or anything / I'm the one who is sorry -->

- `Epilogue/CharlotCoirpre_HannibalDead_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalDead}
<!-- direction: Variant: Hannibal dead, married -->

#### `Epilogue/CharlotCoirpre_HannibalAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Hannibal alive -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}

#### `Epilogue/Piece_CharlotCoirpre_HannibalAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､
きみも将軍と一緒に帰るのか
<!-- lit: {unit2_name}, / are you too going back together with the general -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}はい､父さんと一緒に
トラキアを再建します
<!-- lit: Yes, together with Dad / I will rebuild Thracia -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか
でも少しうらやましいな
{unit2_name}は幸せだよ\
<!-- lit: Is that so / But I'm a little envious / {unit2_name}, you're fortunate -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}はい､父さんはぼくの誇りです
血はつながっていなくても
ぼくはハンニバルの子供です{pause 96}\
<!-- lit: Yes, Dad is my pride / Even if we aren't connected by blood / I am Hannibal's child -->

- `Epilogue/CharlotCoirpre_HannibalAlive_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalAlive}
<!-- direction: Variant: Hannibal alive, married -->

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal alive, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたのねえさんになってあげる\
<!-- lit: [Unit2] is cute, isn't he. / From now on, / I'll become your older sister for you. -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, because you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_JeanneNanna`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal alive, Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたのお姉さんになってあげるわ\
<!-- lit: [Unit2] is cute, isn't he. / From now on, / I'll become your older sister for you. -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, because you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_LindaTine`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal alive, Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたの姉さんになってあげるわ\
<!-- lit: [Unit2] is cute, isn't he. / From now on, / I'll become your older sister for you. -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, because you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal alive, Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは､私があなたの
ねえさんになってあげます\
<!-- lit: [Unit2] is cute, isn't he. / From now on, I'll / become your older sister for you. -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわか⅛ります
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal alive, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}って可愛いね
これからは､私がお姉さんになって
あげるからね\
<!-- lit: [Unit2] is cute, isn't he. / From now on, I'll become your older sister / for you, okay? -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？
<!-- lit: Eh, [Unit1]-san? / But, why? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うふっ､やっぱり子供なんだ
でもいいのよ､今にわかるからねっ
<!-- lit: Teehee, he really is a child. / But it's fine, because you'll understand soon enough! -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal dead, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
あなたは男でしょう
{pause 96}{scroll}

大丈夫よ､
これからは私が面倒をみてあげる
<!-- lit: [Unit2], cheer up. / You're a man, aren't you? / It's okay, / from now on I'll take care of you. -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, because you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal dead, a noble-spoken spouse -->

{scroll}

<!-- speaker: Unit1 (noble) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
あなたは男でしょう
{pause 96}{scroll}

大丈夫よ､
これからは私が面倒をみてあげます
<!-- lit: [Unit2], cheer up. / You're a man, aren't you? / It's okay, / from now on I'll take care of you. -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわか⅛ります
<!-- lit: [Unit2] really is a child, isn't he. / But it's fine, you'll understand soon enough. -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Hannibal dead, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
{pause 96}{scroll}

大丈夫よ､
これからは私が側にいてあげる
あなたのお姉さんになってあげるからね\
<!-- lit: [Unit2], cheer up. / It's okay, / from now on I'll stay by your side. / I'll become your older sister for you, okay? -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: Eh, [Unit1]-san? / But, why?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}もう､やっぱり子供なんだから！
でも､そこが可愛いんだけどね
いいのよ､今にわかるからねっ{pause 96}\
<!-- lit: Honestly, you really are a child! / But that's what's cute about you, though. / It's fine, because you'll understand soon enough! -->

### Asaello
<!-- trigger: Asaello is alive at the end; the variant by who else lives and whom Asaello married -->

#### `Epilogue/Asaello_DaisyDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Daisy dead -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyDead}

#### `Epilogue/Piece_Asaello_DaisyDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}すまない･･･その上デイジーまで･･･
<!-- lit: I'm sorry... on top of that, even Daisy... -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}あんたのせいじゃねぇよ
俺が悪かったんだ
{pause 96}{scroll_all}

国に帰ってデイジーを弔う､
あいつを両親がいるところへ
連れていってやるんだ{pause 96}{scroll}
<!-- lit: It's not your fault / It was my fault / I'll return to my country and mourn Daisy, / to where our parents are / I'll take her there -->

<!-- speaker: Seliph -->
{left}{font_0}アサエロ･･･
<!-- lit: Asaello... -->
{pause 96}\

#### `Epilogue/Piece_Asaello_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Asaello
<!-- direction: Seliph on the left, Asaello on the right. -->
{font_0}セリス､俺も国に帰る
世話になったな
<!-- lit: Seliph, I'm going back to my country too / I've been in your care -->
{pause 96}{scroll}

**Seliph:** {font_0}アサエロはコノートの出身だったね
<!-- lit: Asaello, you were from Connacht, weren't you -->
**Asaello:** {pause 32}{font_0}ああ､
コノートのまずしい猟師の子だった
両親は戦争に巻き込まれて死んだがな{pause 96}\
<!-- lit: Yeah, / I was the child of a poor hunter in Connacht / My parents got caught up in the war and died, though -->
**Seliph:** {scroll_all}

- `Epilogue/Asaello_DaisyDead_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyDead}{asmc rlASMCEpilogueAsaelloLoverCallDaisyDead}
<!-- direction: Variant: Daisy dead, married -->

#### `Epilogue/Asaello_DaisyAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Daisy alive -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}

#### `Epilogue/Piece_Asaello_DaisyAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}そうだったのか･･･
<!-- lit: So that's how it was... -->
<!-- speaker: Asaello -->
{right}{pause 32}俺は王とか貴族とかいうの
大きらいだけど､おまえは好きだぜ
がんばれよな､セリス{pause 96}{left}{scroll_all}
<!-- lit: Things like kings and nobles / I hate them a lot, though, I like you / Do your best, Seliph -->

<!-- speaker: Seliph -->
{font_0}ありがとう､アサエロ
<!-- lit: Thank you, Asaello -->
{pause 96}\

- `Epilogue/Asaello_DaisyAlive_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}{asmc rlASMCEpilogueAsaelloLoverCallDaisyAlive}
<!-- direction: Variant: Daisy alive, married -->

#### `Epilogue/Lover_Asaello_DaisyAlive_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy alive, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いんでしょう
でもがまんしなさいね\
<!-- lit: [Unit2] / finds it painful to part with Lord Seliph, right? / But endure it, okay? -->

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､そんな事は
おまえに言われなくてもわかっているよ
<!-- lit: [Unit1], that sort of thing / I know without being told by you! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なによ､その言い方
人がせっかく心配してあげているのに！
<!-- lit: What is that way of speaking?! / When I'm going out of my way to worry about you! -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だから
大きなお世話だと言っているんだよ
{pause 96}{scroll_all}

おまえに男のきもちなんて
わかるものか！
<!-- lit: That's why / I'm saying it's none of your business! / As if you could understand / a man's feelings! -->
{pause 96}{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{font_0}そうなの､いいわ
私は一緒に行かない
{unit2_name}は一人で帰って！！\
<!-- lit: Is that so? Fine! / I won't go with you. / [Unit2] can go home alone!! -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}おいおい､本気なのか？･･･
ごめんっ､俺が悪かった
謝るから許してくれ！{pause 96}{left}{scroll_all}
<!-- lit: Hey, hey, are you serious?... / Sorry, I was in the wrong. / I'll apologize, so forgive me! -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ふんっ･･･
<!-- lit: Humph... -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}･･･きげんをなおしてくれよ
<!-- lit: ...Please cheer back up / stop being mad at me. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ､
私に二度と口答えしないって誓える？
<!-- lit: Then, / can you swear that you'll never talk back to me again? -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}あ､ああ･･･誓うからさぁ･･･
<!-- lit: Y-yeah... I swear, so... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ､いいわ､許してあげる
<!-- lit: Then, fine, I forgive you. -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}ふぅ～､たすかったぜ･･･
<!-- lit: Phew~, I'm saved... -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_JeanneNanna`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy alive, Jeanne or Nanna -->

{scroll}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: [Unit2] / finds it painful to part with Lord Seliph, doesn't he. -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: Th-that's not it at all! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
私が一緒にいてもだめなの？
やっぱり､さみしい？
<!-- lit: Even with me together with you, is it no good? / Are you lonely after all? -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}{left}{scroll_all}
<!-- lit: That's why I'm saying you're wrong! / As long as [Unit1] is here for me, / that's enough! -->

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}ふふっ､{unit2_name}ったら･･･
<!-- lit: Hehe, [Unit2]... -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_LindaTine`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy alive, Linda or Tine -->

{scroll}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: [Unit2] / finds it painful to part with Lord Seliph, doesn't he. -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: Th-that's not it at all! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
私が一緒にいてもだめなの？
やっぱり､さみしい？
<!-- lit: Even with me together with you, is it no good? / Are you lonely after all? -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}{left}{scroll_all}
<!-- lit: That's why I'm saying you're wrong! / As long as [Unit1] is here for me, / that's enough! -->

<!-- speaker: Unit1 (linda / Tine) -->
{unit2_name}{font_0}･･･
<!-- lit: [Unit2]... -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy alive, Muirne or Lana -->

{scroll}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: [Unit2] / finds it painful to part with Lord Seliph, doesn't he. -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: Th-that's not it at all! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
私が一緒にいてもだめなの？
やっぱり､さみしいですか？
<!-- lit: Even with me together with you, is it no good? / Are you lonely after all? -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}\
<!-- lit: That's why I'm saying you're wrong! / As long as [Unit1] is here for me, / that's enough! -->

#### `Epilogue/Lover_Asaello_DaisyAlive_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy alive, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}ってば､
ほんとはセリス様とはなれるのが
さみしいのよね{pause 96}{scroll}

大丈夫よ､私がついていてあげるから
<!-- lit: [Unit2], / really, parting from Lord Seliph / makes you lonely, right? / It's okay, because I'll stay right by your side. -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: [Unit1], you really... / Well, whatever. / Even you is better than not having anyone around. -->

<!-- speaker: Unit1 (peppy) -->
{font_0}ふふっ､てれかくしして､
かわいいヤツ
ま､だから好きなんだけどね\
<!-- lit: Hehe, hiding your embarrassment, / what a cute guy. / Well, that's why I love you though. -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}おいおい､もうかんべんしてくれよ
<!-- lit: Hey, hey, give me a break already! -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy dead, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして､
あなたにはそんな顔はにあわないわ
<!-- lit: [Unit2], cheer up, / that kind of face doesn't suit you. -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､
それはわかってるけどさ
俺だって泣きたいときはあるんだ{pause 96}{left}{scroll_all}
<!-- lit: [Unit1], / I know that, but / even I have times when I want to cry. -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ泣きなさいよ
でも､そんなことで
{child_sibling_name}は喜んでくれるの{pause 96}{scroll}

いつまでも落ち込んでいるなんて
男らしくないわよ！
<!-- lit: Then cry! / But, would [sibling] / be happy about something like that? / Staying depressed forever like this / isn't manly! -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}･･･
おまえは強いな､
やっぱり俺がほれただけのことはあるぜ{pause 96}\
<!-- lit: [Unit1]... / You're strong, / just as expected of the woman I fell for. -->

#### `Epilogue/Lover_Asaello_DaisyDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy dead, a noble-spoken spouse -->

{scroll}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}･･･
元気をだして･･･
<!-- lit: [Unit2]... / Cheer up... -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そうだな･･･
いつまでも悔やんでばか⅛りじゃ
しかたないしな{pause 96}{left}{scroll_all}
<!-- lit: That's right... / Just regretting forever / won't do any good, after all. -->

<!-- speaker: Unit1 (noble) -->
私では
{child_sibling_name}の代わりにはなれない？
<!-- lit: Can I not / take [sibling]'s place? -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}バカを言うなよ
{unit1_name}は俺の宝物なんだぜ！
<!-- lit: Don't say something stupid! / [Unit1] is my treasure! -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Daisy dead, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}ってば､
なに一人でカッコつけてるの
元気を出しなさいよ､私がいるじゃない\
<!-- lit: [Unit2], / why are you trying to act cool all by yourself? / Cheer up, you have me, don't you! -->

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: [Unit1], you really... / Well, whatever. / Even you is better than not having anyone around. -->

<!-- speaker: Unit1 (peppy) -->
{font_0}ふふっ､
その方が{unit2_name}らしくていいよ
がんばろうよ､{child_sibling_name}のためにもね\
<!-- lit: Hehe, / that's more like [Unit2] and better. / Let's do our best, for [sibling]'s sake too, okay? -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}ああ､そうだな
{unit1_name}､ありがとな
<!-- lit: Yeah, that's right. / [Unit1], thanks. -->
{pause 96}\

### Daisy
<!-- trigger: Daisy is alive at the end; the variant by who else lives and whom Daisy married -->

#### `Epilogue/Daisy_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

#### `Epilogue/Piece_DaisyPatty_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}？　泣いてるの？
<!-- lit: {unit2_name}? Are you crying? -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}{font_0}うん､泣いてるよ
シクシク･･･
<!-- lit: Yeah, I'm crying / *Sob sob*... -->
{pause 96}\
**Seliph:** {scroll_all}
{unit1_name}{font_0}のことが
そんなに好きだったの
<!-- lit: {unit1_name}, / you loved him that much -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}好きだったよ､本気で愛してたの
セリス様､あたし､どうしたらいいの？
<!-- lit: I loved him, I truly loved him / Lord Seliph, I, what should I do? -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}それは･･･私にもわからないよ
でもね､{unit2_name}､
強く生きていこうよ{pause 96}{scroll}

悲しいことはいっぱいあるけど､
負けてはだめだ
<!-- lit: That... even I don't know / But you know, {unit2_name}, / let's go on living strongly / There are lots of sad things, though, / you must not lose [to them] -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}{font_0}うん･･･がんばってみる･･･
でも､一つだけお願いがあるの
{pause 96}{scroll_all}

セリス様のむねで思いきり泣きたい
いいでしょ
<!-- lit: Yeah... I'll try doing my best... / But, I have just one request / I want to cry to my heart's content on Lord Seliph's chest / That's okay, right -->
{pause 96}{scroll}

**Seliph:** {font_0}･･･{unit2_name}･･･
<!-- lit: ...{unit2_name}... -->
{pause 96}\

#### `Epilogue/Daisy_AsaelloDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Asaello dead -->

@left Seliph
@right Daisy
**Seliph:** {font_0}デイジー？　きみも？
<!-- lit: Daisy? You too? -->
**Daisy:** {pause 32}{font_0}うん､つまんないけど､
他には帰るとこないし､
お兄ちゃんもいないし･･･{set_text dialogueEpilogue_Piece_Daisy_End}
<!-- lit: Yeah, it's boring, but / there's nowhere else to go back to, and / my big brother isn't here either... -->

#### `Epilogue/Piece_Daisy_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}コノートに帰ったら楽しいこともあるさ
でも､盗みはだめだよ
<!-- lit: Once you return to Connacht there will be fun things too / But, stealing is no good -->
<!-- speaker: Daisy -->
{right}{pause 32}{font_0}もおっ､セリス様ったらひどい
盗賊からは足をあらいました
<!-- lit: Jeez, Lord Seliph, you're mean / I have washed my feet from being a thief -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ははは､ごめん､ごめん､
じゃあね､デイジー､元気で
<!-- lit: Hahaha, sorry, sorry, / see you, Daisy, be well -->
<!-- speaker: Daisy -->
{right}{pause 32}{font_0}セリス様も･･･
<!-- lit: Lord Seliph too... -->
{pause 96}\

#### `Epilogue/Daisy_AsaelloAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Asaello alive -->

@left Seliph
@right Daisy
**Seliph:** {font_0}デイジー？　きみも？
<!-- lit: Daisy? You too? -->
**Daisy:** {pause 32}{font_0}うん､つまんないけど
他には行くとこないし､
お兄ちゃんと一緒に帰る{set_text dialogueEpilogue_Piece_Daisy_End}
<!-- lit: Yeah, it's boring, but / there's nowhere else to go, and / I'm going back together with my big brother. -->

### New Thracia: The End

#### `Epilogue/NewThraciaEnd_Multiple`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Multiple -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}トラキア半島の者達よ､
おまえたちの任務は重い
<!-- lit: People of the Thracia Peninsula, / your duty is heavy -->
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

#### `Epilogue/Piece_NewThraciaEnd_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
憎しみあう人々を一つにまとめ
平和な国を築きあげよ{pause 96}\
<!-- lit: Unite the people who hate one another into one / and build up a peaceful country -->

#### `Epilogue/NewThraciaEnd_Solo`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Solo -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}おまえの任務は重い
<!-- lit: Your duty is heavy -->
{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

## The Throne Room: Agustria
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Agustria`: {asmc rlASMCSetAgustriaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ares
<!-- trigger: Ares is alive at the end; the variant by who else lives and whom Ares married -->

#### `Epilogue/Ares`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Ares}

#### `Epilogue/Piece_Ares`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Ares
<!-- direction: Seliph on the left, Ares on the right. -->
{font_0}セリス
おまえには大きな借りができた
俺は生涯､忘れはしない{pause 96}{scroll}
<!-- lit: Seliph / I have incurred a great debt to you / For my whole life, I will not forget -->

**Seliph:** {font_0}いえ､アレス王子
私は､あなたとめぐり会えて幸せだった
{pause 96}{scroll}

あなたのお父上とわが父は
無二の親友だった
{pause 96}{scroll}

不幸な出来事はあったが､
それでも信じあえたときいています
{pause 96}{scroll}

アレス王子､
父上たちが果たせなかったゆめを
われらが実現しましょう{pause 96}{scroll}

あなたと二人､手を取り合って､
この世界をみちびいて行きたいのです
<!-- lit: No, Prince Ares / I was happy to have met you by chance / Your father and my father were / peerless close friends / There were unfortunate events, but / even so I hear they could trust each other / Prince Ares, / the dream our fathers could not fulfill / let us realize it / The two of us together, joining hands, / I want to go on guiding this world -->
**Ares:** {pause 32}{font_0}それは俺とて同じ､セリス王よ､
アグストリアの統一と平和は､
わが父の願いでもあった{pause 96}{scroll_all}

俺は､父の遺志を継ぎ
アグストリアを再建する
<!-- lit: That is the same for me too, King Seliph, / Augustria's unification and peace were / also my father's wish / I will inherit my father's dying will / and rebuild Augustria -->
{pause 96}\

- `Epilogue/Ares_WithLover`: {set_text dialogueEpilogue_Piece_Ares}{asmc rlASMCEpilogueAresLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Ares_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: For that purpose, / [Unit1], I need your strength. / I want you to help me. -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{font_0}ええ､もちろん
私もアグストリアの再建を手伝います
{pause 96}{scroll}

戦火に焼け出された
子供や老人達をたすけ､
だれもが住みやすい国を作りましょう\
<!-- lit: Yes, of course. / I too will help with Augustria's reconstruction. / Helping the children and elderly burnt out by the fires of war, / let's build a country that is easy for everyone to live in. -->

<!-- speaker: Ares -->
{right}{pause 32}{font_0}そうだな
おまえとなら､がんばれそうだ
<!-- lit: That's right. / If it's with you, it feels like I can give it my all. -->
{pause 96}\

#### `Epilogue/Lover_Ares_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: For that purpose, / [Unit1], I need your strength. / I want you to help me. -->

<!-- speaker: Unit1 (noble) -->
{left}{font_0}はい､もちろんです
私もアグストリアの再建を手伝います
{pause 96}{scroll}

戦火に焼け出された
子供や老人達をたすけ､
だれもが住みやすい国を作りましょう\
<!-- lit: Yes, of course. / I too will help with Augustria's reconstruction. / Helping the children and elderly burnt out by the fires of war, / let's build a country that is easy for everyone to live in. -->

<!-- speaker: Ares -->
{right}{pause 32}{font_0}そうだな
おまえとなら､がんばれそうだ
<!-- lit: That's right. / If it's with you, it feels like I can give it my all. -->
{pause 96}\

#### `Epilogue/Lover_Ares_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: For that purpose, / [Unit1], I need your strength. / I want you to help me. -->

<!-- speaker: Unit1 (peppy) -->
{left}{font_0}うん､まか⅛しといて
あたしもアグストリアの再建を
手伝うからね{scroll}

みんなで協力して
だれもが住みやすい国を作りましょ
<!-- lit: Yeah, leave it to me! / I'll help with Augustria's reconstruction too, okay? / Let's all cooperate and / make a country that is easy for everyone to live in! -->
<!-- speaker: Ares -->
{right}{pause 32}{font_0}ふふっ･･･そうだな
おまえとならがんばれそうだ
<!-- lit: Heh... that's right. / If it's with you, it feels like I can give it my all. -->
{pause 96}\

### Lene
<!-- trigger: Lene is alive at the end; the variant by who else lives and whom Lene married -->

#### `Epilogue/LayleaLene_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: ..., you... -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
それに{unit1_name}も死んじゃったし､
アグストリアに行く･･･{pause 96}\
<!-- lit: I don't have a homeland or anything, and / besides, ... died too, and / I'm going to Augustria... -->
**Seliph:** {scroll_all}
{font_0}そうか･･･でも､元気だして､
きっといいことあるよ
<!-- lit: I see... But cheer up; / surely something good will happen. -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}うん､あたしには踊りがあるしね
今までだって一人だったし､
これからだって一人で生きて行けます{pause 96}\
<!-- lit: Yeah, I have dancing, after all. / Even up until now I was alone, and / from now on too I can go on living alone. -->
**Seliph:** {scroll_all}
{unit2_name}{font_0}･･･
<!-- lit: ... -->
{pause 96}\

#### `Epilogue/LayleaLene_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: ..., you... -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
アレス様､死んじゃったけど､
アグストリアに行くつもり･･･{set_text dialogueEpilogue_Piece_LayleaLene_End}
<!-- lit: I don't have a homeland or anything, and / Lord Ares died, though, / I intend to go to Augustria... -->

#### `Epilogue/Piece_LayleaLene_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･でも､元気だして､
ステキな人が見つかるさ
{unit2_name}はかわいいもの\
<!-- lit: Is that so... but, cheer up, / you'll surely find a wonderful person / Because {unit2_name} is cute, after all -->

<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}ふふっ､セリス様
なぐさめてくれてるんだ
{pause 96}{scroll_all}

でもね､いいの
あたしには踊りがあるし･･･
{pause 96}{scroll}

今までだって一人だった
これからだって一人で生きて行けます
<!-- lit: Hehe, Lord Seliph / you're comforting me, aren't you / But you know, it's fine / I have dancing, and... / Up until now too I was alone / From now on too I can go on living alone -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit2_name}{font_0}･･･
<!-- lit: {unit2_name}... -->
{pause 96}\

#### `Epilogue/LayleaLene_AresAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares alive -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: ..., you... -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
アグストリアに行ってみる･･･
<!-- lit: I don't have a homeland or anything, and / I'll try going to Augustria... -->
{set_text dialogueEpilogue_Piece_LayleaLene_End}

### Diarmuid
<!-- trigger: Diarmuid is alive at the end; the variant by who else lives and whom Diarmuid married -->

#### `Epilogue/Diarmuid_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares dead -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresDead}

#### `Epilogue/Piece_Diarmuid_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Diarmuid
<!-- direction: Seliph on the left, Diarmuid on the right. -->
{font_0}セリス様､
私はアグストリアにまいります
{pause 96}{scroll}

アレス王子に代わって
私が国を再建します
<!-- lit: Lord Seliph, / I will go to Augustria / In place of Prince Ares / I will rebuild the country -->
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: I intend to dedicate this lifetime -->

#### `Epilogue/Piece_DiarmuidNanna_Mother`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{scroll}

<!-- speaker: Seliph -->
{left}{unit2_name}{font_0}が？
そうか､きみの母上は
ノディオン王の妹姫だったね{right}{pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}
<!-- lit: {unit2_name} [is]? / Is that so, your mother was / the younger-sister princess of the King of Nordion, wasn't she -->

#### `Epilogue/Piece_DiarmuidNanna_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Diarmuid / Nanna -->
{font_0}はい､わが母ラケシスは
エルトシャン王の妹､
そして､誰よりも王をしたっておりました{pause 96}{scroll_all}

私は母とエルトシャン王の遺志を継ぎ､
アグストリアの統一のために､
<!-- lit: Yes, my mother Lachesis was / King Eldigan's younger sister, / and, more than anyone, she adored the king / I will inherit my mother's and King Eldigan's dying will, / for the unification of Augustria, -->

- `Epilogue/Diarmuid_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresDead}{asmc rlASMCEpilogueDiarmuidLoverCallAresDead}
<!-- direction: Variant: Ares dead, married -->

#### `Epilogue/Diarmuid_AresAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares alive -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}

#### `Epilogue/Piece_Diarmuid_AresAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Diarmuid
<!-- direction: Seliph on the left, Diarmuid on the right. -->
{font_0}セリス様､私もアレス王子と共に
アグストリアへまいります
{pause 96}{scroll}

王子と力を合わせて､
国を再建いたします
<!-- lit: Lord Seliph, I too together with Prince Ares / will go to Augustria / Joining strength with the prince, / I will rebuild the country -->
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: I intend to dedicate this lifetime -->

- `Epilogue/Diarmuid_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}{asmc rlASMCEpilogueDiarmuidLoverCallAresAlive}
<!-- direction: Variant: Ares alive, married -->

#### `Epilogue/Lover_Diarmuid_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- direction: (lover) enters on right. -->
<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドとともにまいります
<!-- lit: Lord Seliph, / I too am going together with Diarmuid. -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: [Unit1] is? / Ah, was that how it was? / I didn't know, congratulations! -->

<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい･･･ありがとうございます
でも､少し恥ずか⅛しいです
<!-- lit: Yes... thank you very much. / But, I'm a little embarrassed. -->
{pause 96}{scroll_all}

<!-- speaker: Seliph -->
{left}{font_0}デルムッドと{unit1_name}ならおにあいだよ
どうか､幸せにね
<!-- lit: Diarmuid and [Unit1] are a great match. / Please, be happy. -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい､セリス様も･･･
<!-- lit: Yes, Lord Seliph too... -->
{pause 96}\

#### `Epilogue/Lover_Diarmuid_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- direction: Diarmuid's peppy lover enters on right. -->
<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドと一緒に行きます！
<!-- lit: Lord Seliph, / I too am going together with Diarmuid! -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: [Unit1] is? / Ah, is that how it was? / I didn't know, congratulations. -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}あはは､ちょっとテレちゃうね
でも･･･うれしいです！
<!-- lit: Ahaha, it makes me a little shy, doesn't it? / But... I'm happy! -->
{pause 96}{scroll_all}

<!-- speaker: Seliph -->
{left}{font_0}デルムッドと{unit1_name}ならおにあいだよ
どうか､幸せにね
<!-- lit: With Diarmuid, [Unit1] is a great match. / Please, be happy. -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: Yes! Lord Seliph too... -->
{pause 96}\

### Tristan
<!-- trigger: Tristan is alive at the end; the variant by who else lives and whom Tristan married -->

#### `Epilogue/Tristan_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares dead -->

{set_text dialogueEpilogue_Piece_Tristan_AresDead}

#### `Epilogue/Piece_Tristan_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Tristan
<!-- direction: Seliph on the left, Tristan on the right. -->
**Seliph:** {font_0}トリスタン､きみには申し訳ないが､
アグストリアに行ってほしい
{pause 96}{scroll}

アグトリアの王家は滅亡し
国は戦火の中にある
{pause 96}{scroll}

私もいずれ行くつもりだが
それまでは､きみに守ってほしいのだ
<!-- lit: Tristan, I'm sorry to you, though, / I want you to go to Augustria / The royal house of Ag[us]tria has fallen / and the country is in the midst of war's fires / I too intend to go eventually, though / until then, I want you to protect it -->
**Tristan:** {pause 32}{font_0}はっ！　それが王のご命令とあらば
<!-- lit: Yes! If that be the king's command -->
{pause 96}\

- `Epilogue/Tristan_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresDead}{asmc rlASMCEpilogueTristanLoverCallAresDead}
<!-- direction: Variant: Ares dead, married -->

#### `Epilogue/Tristan_AresAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares alive -->

{set_text dialogueEpilogue_Piece_Tristan_AresAlive}

#### `Epilogue/Piece_Tristan_AresAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Tristan
<!-- direction: Seliph on the left, Tristan on the right. -->
**Seliph:** {font_0}トリスタン､きみにはすまないが､
アグストリアに行ってほしい
{pause 96}{scroll}

アレス王子を助けて､
いまだ戦火の中にあるアグストリアを
救ってほしいのだ\
<!-- lit: Tristan, I'm sorry to ask this of you, though, / I want you to go to Augustria / Helping Prince Ares, / Augustria, which is still in the midst of war's fires, / I want you to save it -->
**Tristan:** {pause 32}{font_0}アグストリアはわが祖国
王のお許しがいただけるのなら
喜んでまいります！{pause 96}\
<!-- lit: Augustria is my homeland / If I can receive the king's permission / I will gladly go! -->

- `Epilogue/Tristan_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresAlive}{asmc rlASMCEpilogueTristanLoverCallAresAlive}
<!-- direction: Variant: Ares alive, married -->

#### `Epilogue/Lover_Tristan_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: [Unit1], / you should go together with Tristan too. / I couldn't possibly tear the two of you apart. -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}え？　セリス様､
ごぞんじだったのですか
<!-- lit: Huh? Lord Seliph, / did you know? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}それは二人を見ていればわかるさ
幸せにね､{unit1_name}\
<!-- lit: You can tell just by watching the two of you. / Be happy, [Unit1]. -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい！　ありがとうございます
<!-- lit: Yes! Thank you very much. -->
{pause 96}\

#### `Epilogue/Lover_Tristan_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: [Unit1], / you should go together with Tristan too. / I couldn't possibly tear the two of you apart. -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}ええーっ　セリス様､知っていたの！
キャーッ､はずか⅛しいっ
<!-- lit: Whaaat, Lord Seliph, you knew!? / Kyaa, how embarrassing! -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ふふっ､
それは二人を見ていればわかるよ
幸せにね､{unit1_name}\
<!-- lit: Fufu, / you can tell just by watching the two of you. / Be happy, [Unit1]. -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　ありがとうございます！！
<!-- lit: Yes! Thank you very much!! -->
{pause 96}\

### Nanna
<!-- trigger: Nanna is alive at the end; the variant by who else lives and whom Nanna married -->

#### `Epilogue/Nanna_AresDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares dead -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私はアグストリアにまいります
{pause 96}{scroll}

亡くなられたアレス様に代わって
私が国を再建したいのです
<!-- lit: Lord Seliph, / I will go to Augustria / In place of the late Lord Ares / I want to rebuild the country -->
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげたいのです{pause 96}\
<!-- lit: I want to dedicate this lifetime -->

#### `Epilogue/Nanna_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}ナンナ､元気を出して
アグストリアにはきみが必要なんだ\
<!-- lit: Nanna, bring out your spirits / Augustria needs you -->

<!-- speaker: Nanna -->
{right}{pause 32}{font_0}はい､私も王を助けて
人々のために力を尽くします
<!-- lit: Yes, I too, helping the king, / will exhaust my strength for the people -->
{pause 96}\

#### `Epilogue/Piece_JeanneNanna_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Jeanne / Nanna -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､
私もアグストリアにまいります
{pause 96}{scroll}

{unit1_name}のことは
忘れられそうにないけど
いつまでも泣いてはいられません{pause 96}{scroll}
<!-- lit: Lord Seliph, / I too will go to Augustria / About {unit1_name}, / it doesn't seem like I'll be able to forget, though / I cannot keep crying forever -->

**Seliph:** {font_0}そうか､辛いだろうけど仕方ないしね
<!-- lit: Is that so, it must be painful, though, it can't be helped, right -->

#### `Epilogue/Nanna_AresAlive_DiarmuidDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares alive, Diarmuid dead -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私もアグストリアにまいります
さみしいけれど､しかたありません･･･{pause 96}{scroll}
<!-- lit: Lord Seliph, / I too will go to Augustria / It's lonely, though, it cannot be helped... -->

**Seliph:** {font_0}そうか･･･でも､元気を出して､
アレス王を助けてほしい
<!-- lit: Is that so... but, bring out your spirits, / I want you to help King Ares -->
**Nanna:** {pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: I intend to dedicate this lifetime -->

#### `Epilogue/Nanna_AresAlive_DiarmuidAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Ares alive, Diarmuid alive -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私もアグストリアにまいります
{pause 96}{scroll}

兄とともに､
祖国の統一をめざして､がんばります
<!-- lit: Lord Seliph, / I too will go to Augustria / Together with my elder brother, / aiming for the unification of our homeland, I will do my best -->
{pause 96}{scroll}

**Seliph:** {font_0}ナンナは
レンスターには戻らないのか･･･
<!-- lit: Nanna, / you are not returning to Leinster...? -->
**Nanna:** {pause 32}{font_0}はい･･･レンスターには
もう何も思い残すことはありません･･･
<!-- lit: Yes... in Leinster / there is no longer anything I leave behind with regret... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか･･･
ナンナ､元気で､
きみの幸せを願っている\
<!-- lit: Is that so... / Nanna, be well, / I am wishing for your happiness -->
**Nanna:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: Yes, Lord Seliph too... -->
{pause 96}\

### Jeanne
<!-- trigger: Jeanne is alive at the end; the variant by who else lives and whom Jeanne married -->

#### `Epilogue/Jeanne_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}ジャンヌ､元気を出して
{pause 96}{scroll}

アグストリアで
新しい人生を見つけてほしい
<!-- lit: Jeanne, cheer up, and / in Augustria / I want you to find a new life. -->
<!-- speaker: Jeanne -->
{right}{pause 32}{font_0}はい､セリス様
<!-- lit: Yes, Lord Seliph. -->
{pause 96}\

#### `Epilogue/Jeanne_TristanDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Tristan dead -->

@left Seliph
@right Jeanne
{font_0}セリス様､
私もアグストリアにまいります
<!-- lit: Lord Seliph, / I too am going to Augustria. -->
{pause 96}{scroll}

**Seliph:** {font_0}ジャンヌが？
あっ･･･そうか､きみたち兄妹は
アグストリアの出身だったね\
<!-- lit: Jeanne? / Ah... right, you brother and sister / were from Augustria, weren't you. -->
**Jeanne:** {pause 32}{font_0}はい､父はノディオンの騎士でした
ラケシス王女に仕えて戦死したそうです
名をイーヴと言います{pause 96}\
<!-- lit: Yes, my father was a knight of Nordion. / It is said he served Princess Lachesis and died in battle. / His name was Eve. -->
**Seliph:** {scroll_all}
{font_0}そうか､きみは両親を前の戦いでなくし
そして今度は兄のトリスタンまで･･･
本当にすまないと思っている\
<!-- lit: I see; you lost both parents in the previous war, / and now even your brother Tristan... / I truly feel sorry. -->
**Jeanne:** {pause 32}{font_0}いいえ､セリス様
それはもう良いのです
でも一つだけお願いがあります{pause 96}{scroll_all}

どうか､戦争のない世界を･･･
それができるのはセリス様だけです
<!-- lit: No, Lord Seliph, / that is alright now. / But I have just one request: / please, a world without war... / The only one who can do that is Lord Seliph. -->
{pause 96}\

#### `Epilogue/Jeanne_TristanAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Tristan alive -->

@left Seliph
@right Jeanne
{font_0}セリス様､私も兄とともに
アグストリアにまいります
<!-- lit: Lord Seliph, I too together with my older brother / am going to Augustria. -->
{pause 96}{scroll}

**Seliph:** {font_0}ジャンヌは
レンスターには戻らないのか･･･
<!-- lit: Jeanne, / you aren't returning to Leinster...? -->
**Jeanne:** {pause 32}{font_0}はい･･･レンスターには
もう何も思い残すことはありません･･･
<!-- lit: Yes... in Leinster, / there is nothing left for me to regret leaving behind... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか･･･
ジャンヌ､元気で､
きみの幸せを願っている\
<!-- lit: I see... / Jeanne, be well; / I pray for your happiness. -->
**Jeanne:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: Yes, Lord Seliph as well... -->
{pause 96}\

### Agustria: The End

#### `Epilogue/AgustriaEnd_Multiple`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Multiple -->
<!-- speaker: Seliph -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start}{nl}
{font_0}どうかみなで力を合わせて
がんばってほしい{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_AgustriaEnd_End}おまえたちの手中にあるのだ
{pause 96}\

<!-- lit: Please, everyone, join forces together and / do your best. / It lies in your hands. -->

#### `Epilogue/Piece_AgustriaEnd_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}アグストリアはまだ内乱の
さなかにあるときく
{pause 96}{scroll}

困難な仕事だが､\
<!-- lit: I hear Augustria is still in the midst / of civil war / It is a difficult task, but, -->

#### `Epilogue/Piece_AgustriaEnd_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{font_0}アグストリアの未来は
<!-- lit: Augustria's future is -->

#### `Epilogue/AgustriaEnd_Solo`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Solo -->
<!-- speaker: Seliph -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start}{font_0}がんばってほしい
{set_text dialogueEpilogue_Piece_AgustriaEnd_End}おまえの手中にあるのだ{pause 96}\

<!-- lit: I want you to do your best. / It lies in your hands. -->

## The Throne Room: Verdane
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Verdane`: {asmc rlASMCSetVerdaneEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Jamke's Son
<!-- trigger: Jamke's Son is alive at the end; the variant by who else lives and whom Jamke's married -->

#### `Epilogue/JamkeSon`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/Piece_JamkeChild`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Jamke's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私はヴェルダンにまいります
<!-- lit: Lord Seliph, I am going to Verdane -->
{pause 96}{scroll}

**Seliph:** {font_0}ヴェルダンへ？
そうか､君の父上はジャムカ王子だったね
きもちはわかるよ{pause 96}{scroll}

ヴェルダンは王家が滅亡してから
荒れ果てて､
今では山賊が支配しているという\
<!-- lit: To Verdane? / I see, your father was Prince Jamke, wasn't he / I understand your feelings / Verdane, since the royal house fell, / has fallen into ruin, / and they say bandits rule it now -->

<!-- speaker: Jamke's Child -->
{right}{pause 32}{font_0}はい､私一人でどれほどの事ができるか
わか⅛りませんが､とにかく､
山賊たちの好きにはさせておけません{pause 96}\
<!-- lit: Yes, how much I can do alone / I don't know, but anyway, / I cannot let the bandits have their way -->
**Seliph:** {scroll_all}
{font_0}うん､ヴェルダンは
私の両親がめぐり会った国､
そして､私の母が生まれた国でもある{pause 96}{scroll}

{unit2_name}､私からもお願いする
どうか､人々を救ってほしい
<!-- lit: Yeah, Verdane is / the country where my parents met by chance, / and, it is also the country where my mother was born / {unit2_name}, from me too I ask / please, I want you to save the people -->
<!-- speaker: Jamke's Child -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: Yes, Lord Seliph! -->
{pause 96}\

- `Epilogue/JamkeSon_WithLover`: {set_text dialogueEpilogue_Piece_JamkeChild}{asmc rlASMCEpilogueJamkeSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_JamkeSon_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: [Unit2], I'm going too. -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: No, [Unit1]. / The fighting will still go on, it's dangerous. / Because I'll surely come to get you, / I want you to wait until then. -->
{pause 96}{scroll}

<!-- speaker: Creidne / Larcei -->
{left}{font_0}バカを言わないで！
私もイザークの{unit1_name}とまで
言われた戦士{pause 96}{scroll}

あなた一人を行かせるわけには
いきません！
<!-- lit: Don't talk nonsense! / I too am a warrior called [Unit1] of Isaach. / I cannot let you go alone! -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ははは､そうだったな
{unit1_name}が
山賊なんかを恐れるはずがない{pause 96}{scroll_all}

悪かった､一緒に行こう
きみがいてくれれば私も心強いよ
<!-- lit: Hahaha, that's right. / There's no way [Unit1] / would fear mere bandits. My bad, let's go together. / If you're there for me, I'll feel reassured too. -->
{pause 96}\

#### `Epilogue/Lover_JamkeSon_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: [Unit2], I'm going too. -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: No, [Unit1]. / The fighting will still go on, it's dangerous. / Because I'll surely come to get you, / I want you to wait until then. -->
{pause 96}{scroll}

<!-- speaker: Lover (noble) -->
{left}待っているだけなんていやです
{pause 96}{scroll}

私たち､一度でも別れたら
もう二度と会えなくなるかも
しれないでしょう{pause 96}{scroll}

私､シグルド様とディアドラ様の
ようになるのはいやです！
<!-- lit: Just waiting is hateful/unacceptable. / If we part even once, / we might never be able to meet again, / right? I don't want to end up like Lord Sigurd and Lady Deirdre! -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ごめん､わかったよ､{unit1_name}
一緒に行こう､ヴェルダンへ
<!-- lit: Sorry, I understand, [Unit1]. / Let's go together, to Verdane. -->
{pause 96}\

#### `Epilogue/Lover_JamkeSon_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: [Unit2], I'm going too. -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: No, [Unit1]. / The fighting will still go on, it's dangerous. / Because I'll surely come to get you, / I want you to wait until then. -->
{pause 96}{scroll}

<!-- speaker: Lover (peppy) -->
{left}{font_0}いやよ､おいてきぼりなんて､
ぜったい一緒に行くからね！
<!-- lit: No way, being left behind and all! / I'm definitely going with you! -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ごめん､わかったよ{unit1_name}
一緒に行こう､ヴェルダンへ
<!-- lit: Sorry, I understand, [Unit1]. / Let's go together, to Verdane. -->
{pause 96}\

### Jamke's Daughter
<!-- trigger: Jamke's Daughter is alive at the end; the variant by who else lives and whom Jamke's married -->

#### `Epilogue/JamkeDaughter_BrotherDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/JamkeDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive -->

@left Seliph
<!-- speaker: Jamke's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も{child_sibling_name}と一緒に
ヴェルダンにまいります
<!-- lit: Lord Seliph, I too together with ... / am going to Verdane. -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか､{unit2_name}も･･･
<!-- lit: I see, ... too... -->
<!-- speaker: Jamke's Daughter -->
{right}{pause 32}{font_0}はい､{child_sibling_name}と一緒に､
父上の愛した国を再建します
{pause 96}{scroll_all}

山賊なんか､
みんな追い出してやります！
<!-- lit: Yes, together with ..., / I will rebuild the country Father loved. / As for bandits and the like, / I'll drive them all out! -->
{pause 96}\

#### `Epilogue/JamkeDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
<!-- speaker: Jamke's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も{child_sibling_name}と一緒に
ヴェルダンにまいります
<!-- lit: Lord Seliph, I too together with ... / am going to Verdane. -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか､{unit1_name}のことは
残念だったね
<!-- lit: I see; about ..., / it was regrettable, wasn't it. -->
<!-- speaker: Jamke's Daughter -->
{right}{pause 32}{font_0}もういいんです､
彼のことを忘れるためにも
ヴェルダンで働きます{pause 96}{scroll_all}

{child_sibling_name}をたすけて､
父上の愛した国を再建します
<!-- lit: It's alright now; / also in order to forget about him, / I will work in Verdane. / Assisting ..., / I will rebuild the country Father loved. -->
{pause 96}\

## The Throne Room: Yngvi
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Yngvi`: {asmc rlASMCSetYngviEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Febal
<!-- trigger: Febal is alive at the end; the variant by who else lives and whom Febal married -->

#### `Epilogue/Febal`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Febal}

#### `Epilogue/Piece_Febal`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Febal
<!-- direction: Seliph on the left, Febal on the right. -->
{font_0}セリス様､
では私たちはユングヴィへ戻ります
<!-- lit: Lord Seliph, / well then we will return to Yngvi -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､ファバルがユングヴィを
継いでくれるのは心強いよ
<!-- lit: Yeah, that Febal will inherit / Yngvi is reassuring -->
**Febal:** {pause 32}{font_0}おれ･･･いや､私も､
まさか､思ってもみませんでした
{pause 96}{scroll_all}

でも､母さんがユングヴィ公国の
ブリギッド公女と知って､
{pause 96}{scroll}

自分のなすべきことが､
やっとわかったのです
{pause 96}{scroll}

セリス様に従います
この聖なる弓に誓って！
<!-- lit: I... no, I too, / never, I hadn't even imagined it / But, learning that Mom was Duchy Yngvi's / Duchess Brigid, / what I myself ought to do, / I finally understood / I will follow Lord Seliph / Swearing on this holy bow! -->
{pause 96}\

- `Epilogue/Febal_WithLover`: {set_text dialogueEpilogue_Piece_Febal}{asmc rlASMCEpilogueFebalLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Febal_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: Febal, then, what about your vow to me? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: Huh? ...What was it again? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: Don't tell me... you haven't forgotten, have you? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: Ah, j-joking! / Don't make such a scary face, sorry. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}もうっ､許さないわよ！
<!-- lit: Jeez, I won't forgive you! -->
{pause 96}\

#### `Epilogue/Lover_Febal_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: Febal, then, what about your vow to me? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: Huh? ...What was it again? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: Don't tell me... you haven't forgotten, have you? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: Ah, j-joking! / Don't make such a scary face, sorry. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}もうっ､知らないから！
<!-- lit: Jeez, I don't care anymore! -->
{pause 96}\

#### `Epilogue/Lover_Febal_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: Febal, then, what about your vow to me? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: Huh? ...What was it again? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: Don't tell me... you haven't forgotten, have you? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: Ah, j-joking! / Don't make such a scary face, sorry. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{font_0}もうっ､知りません！
<!-- lit: Jeez, I don't care anymore! -->
{pause 96}\

#### `Epilogue/Lover_Febal_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: Febal, then, what about your vow to me? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: Huh? ...What was it again? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}まさか･･･忘れたんじゃないよね
<!-- lit: Don't tell me... you haven't forgotten, right? -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: Ah, j-joking! / Don't make such a scary face, sorry. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}もうっ､知らない！
<!-- lit: Jeez, I don't care! -->
{pause 96}\

### Patty
<!-- trigger: Patty is alive at the end; the variant by who else lives and whom Patty married -->

#### `Epilogue/Patty_FebalDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Febal dead -->

@left Seliph
@right Patty
<!-- direction: Seliph on the left, Patty on the right. -->
{font_0}セリス様､
あたしユングヴィに戻るね
<!-- lit: Lord Seliph, / I'm returning to Yngvi, okay -->
{pause 96}{scroll}

**Seliph:** {font_0}パティがユングヴィを継ぐんだってね
･･･大丈夫？
<!-- lit: I hear Patty is going to inherit Yngvi / ...Are you okay? -->
**Patty:** {pause 32}{font_0}あれ？　セリス様､
なんだか不安そうですね
<!-- lit: Huh? Lord Seliph, / you somehow look uneasy -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そういう訳じゃないんだけど
ちょっとね･･･
<!-- lit: It's not that sort of thing, though / just a little... -->
**Patty:** {pause 32}大丈夫ですよ
私だってブリギッドの娘
{pause 96}{scroll_all}

こう見えても､
やるときゃ､やるんだから
セリス様､見ていて下さいね{pause 96}\
<!-- lit: It's all right / Even I am Brigid's daughter / Even looking like this, / when it's time to do it, I do it, so / Lord Seliph, please be watching, okay -->

#### `Epilogue/Patty_FebalAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Febal alive -->

@left Seliph
@right Patty
<!-- direction: Seliph on the left, Patty on the right. -->
**Seliph:** {font_0}パティ？　きみも？
<!-- lit: Patty? You too? -->
**Patty:** {pause 32}{font_0}うん､つまんないけど､
他には行くとこないし､
お兄ちゃんと一緒に行く{pause 96}\
<!-- lit: Yeah, it's boring, though, / there's nowhere else to go, and / I'll go together with big brother -->
**Seliph:** {scroll_all}
{font_0}ユングヴィに帰ったら
楽しいこともあるさ
{pause 96}{scroll}

でも､もう盗みはだめだよ
パティは公女なんだから
<!-- lit: Once you return to Yngvi / there will be fun things too / But, stealing is no good anymore / Because Patty is a duke's daughter -->
**Patty:** {pause 32}{font_0}もおっ､セリス様ったらひどい
盗賊からは足をあらいました
<!-- lit: Jeez, Lord Seliph, you're mean / I have washed my feet from being a thief -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ははは､ごめん､ごめん､
じゃあね､パティ､元気で
<!-- lit: Hahaha, sorry, sorry, / see you, Patty, be well -->
**Patty:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: Yes, Lord Seliph too... -->
{pause 96}\

#### `Epilogue/Patty_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

### Lester
<!-- trigger: Lester is alive at the end; the variant by who else lives and whom Lester married -->

#### `Epilogue/Lester_BrigidChildrenDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brigid Children dead -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}

#### `Epilogue/Piece_Lester_BrigidChildrenDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lester
<!-- direction: Seliph on the left, Lester on the right. -->
{font_0}セリス様､
では私はユングヴィへ戻ります
<!-- lit: Lord Seliph, / well then I will return to Yngvi -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､レスターがユングヴィを
継いでくれるのは心強いよ
<!-- lit: Yeah, that Lester will inherit / Yngvi is reassuring -->
**Lester:** {pause 32}{font_0}ホントはブリギッド公女の子供達が
継ぐのが筋だけど､仕方ありません
{pause 96}{scroll_all}

エーディン母さんに代わって､
私がユングヴィを再建します
{pause 96}{scroll}

そして
グランベル王となられたセリス様に､
忠誠を誓います{pause 96}\
<!-- lit: Properly speaking, Lady Brigid's children / inheriting is the logical order, though, it cannot be helped / In place of Mother Edain, / I will rebuild Yngvi / And / to Lord Seliph who has become King of Grannvale, / I swear loyalty -->

- `Epilogue/Lester_BrigidChildrenDead_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenDead}
<!-- direction: Variant: Brigid Children dead, married -->

#### `Epilogue/Lester_BrigidChildrenAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brigid Children alive -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}

#### `Epilogue/Piece_Lester_BrigidChildrenAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lester
<!-- direction: Seliph on the left, Lester on the right. -->
{font_0}セリス様､
では私もユングヴィへ戻ります
<!-- lit: Lord Seliph, / well then I too will return to Yngvi -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､きみの力は必要だ
いろ⅛いろと助けてやってほしい
<!-- lit: Yeah, your strength is necessary / I want you to help them out in various ways -->
**Lester:** {pause 32}{font_0}はい､私たちはいとこ同士､
仲の良かった母達のように
私たちも助け合って行きます{pause 96}\
<!-- lit: Yes, we are cousins, / like our mothers who were on good terms / we too will go on helping each other -->

- `Epilogue/Lester_BrigidChildrenAlive_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenAlive}
<!-- direction: Variant: Brigid Children alive, married -->

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Brigid Children alive, a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}も･･･
レスターと仲良くね
<!-- lit: [Unit1] too... / Get along well with Lester, okay? -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､セリス様
これか⅛らもよろしくおねがいします
<!-- lit: Yes, Lord Seliph. / Please continue to look kindly upon us from here on too. -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Brigid Children alive, a spirited spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}も･･･
レスターと仲良くね
<!-- lit: [Unit1] too... / Get along well with Lester, okay? -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､セリス様
またあそびに来るからねっ
<!-- lit: Yeah, Lord Seliph! / I'll come visit/play again, okay! -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Brigid Children dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}レスター､じゃ､私への誓いは？
<!-- lit: Lester, then, what about your vow to me? -->
<!-- speaker: Lester -->
{right}{pause 32}{font_0}もちろん､おぼえてるよ
<!-- lit: Of course, I remember it. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}よろしい､それでこそレスターね
<!-- lit: Good, that's just like Lester. -->
<!-- speaker: Lester -->
{right}{pause 32}{unit1_name}{font_0}は恐いからね
<!-- lit: Because [Unit1] is scary, you know. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}あっ､言ったわね､ふふっ･･･
<!-- lit: Ah, you just said it, fufu... -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Brigid Children dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}レスター､じゃ､私への誓いは？
<!-- lit: Lester, then, what about your vow to me? -->
<!-- speaker: Lester -->
{right}{pause 32}{font_0}もちろん､おぼえてるよ
<!-- lit: Of course, I remember it. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}よろしい､それでこそレスターね
<!-- lit: Good, that's just like Lester. -->
<!-- speaker: Lester -->
{right}{pause 32}{unit1_name}{font_0}は恐いからね
<!-- lit: Because [Unit1] is scary, you know. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}あっ､ひどい！
そんなこと言うのなら
もう知らない､ふんっ！{pause 96}\
<!-- lit: Ah, how mean! / If you're going to say things like that, / I don't care anymore, hmph! -->

### Lana
<!-- trigger: Lana is alive at the end; the variant by who else lives and whom Lana married -->

#### `Epilogue/Lana_YngviChildrenDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Yngvi Children dead -->

@left Seliph
@right Lana
**Seliph:** {font_0}ラナ･･･
君がユングヴィを継ぐことになるなんて
<!-- lit: Lana... / that you would end up inheriting Yngvi... -->
**Lana:** {pause 32}{font_0}はい･･･私もこんなことになるとは
思ってもみませんでした
{pause 96}{scroll_all}

でも､セリスのお側でお役に立てるなら
うれしいと思っています
<!-- lit: Yes... I too never even imagined / it would turn out like this. / But if I can be of use at Seliph's side, / I feel happy. -->
{pause 96}{scroll}

**Seliph:** {font_0}ラナとはずっと一緒に育ってきたから
･･･でも､運命って不思議だね
<!-- lit: Because I grew up together with Lana the whole time... / ...but destiny is mysterious, isn't it. -->
**Lana:** {pause 32}{font_0}ええ･･･本当に
<!-- lit: Yes... truly. -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Yngvi Children alive, spouse dead -->

@left Seliph
@right Lana
**Seliph:** {font_0}ラナ､まさかこんな事になるなんて･･･
<!-- lit: Lana, that it would come to something like this... -->
**Lana:** {pause 32}{font_0}ごめんなさい
でも私は{unit1_name}を
愛してしまいました{pause 96}{scroll_all}

今は彼の事以外はかんがえられません
<!-- lit: I'm sorry. / But I / ended up loving .... / Right now I cannot think of anything other than him. -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
それでユングヴィに帰るのか･･･
<!-- lit: I see... / So that's why you're returning to Yngvi... -->
**Lana:** {pause 32}{font_0}はい､さようなら､セリス様･･･
<!-- lit: Yes, goodbye, Lord Seliph... -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Yngvi Children alive, Lester dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}ラナは怒ってるんだろう
<!-- lit: Lana is probably angry, isn't she. -->
{set_text dialogueEpilogue_Piece_Lana_End}

#### `Epilogue/Piece_Lana_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lana
<!-- direction: Seliph on the left, Lana on the right. -->
**Seliph:** {font_0}ラナ･･･ごめん･･･
<!-- lit: Lana... sorry... -->
**Lana:** {pause 32}{font_0}･･･････
<!-- lit: ....... -->
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Piece_Lana_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Lana -->
{right}{pause 32}{font_0}だってセリス様は･･･
でも､もういいの
{pause 96}{scroll_all}

私はユングヴィへ帰ります
さようなら､セリス様･･･
<!-- lit: Because Lord Seliph is... / But, it's okay now / I am returning to Yngvi / Farewell, Lord Seliph... -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ラナ･･･
<!-- lit: Lana... -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Yngvi Children alive, Lester alive -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}ラナは怒ってるってレスターが言ってた
<!-- lit: Lester was saying that Lana is angry. -->
{set_text dialogueEpilogue_Piece_Lana_End}

## The Throne Room: Frisia
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Frisia`: {asmc rlASMCSetFrisiaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Arthur
<!-- trigger: Arthur is alive at the end; the variant by who else lives and whom Arthur married -->

#### `Epilogue/AmidArthur`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AmidArthur}

#### `Epilogue/Piece_AmidArthur`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､きみはフリージだったね
<!-- lit: {unit2_name}, you were [from] Frisia, weren't you -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{font_0}はい､レプトール､
ブルーム親子は許せませんが､
フリージ公国の民には罪はないのです{pause 96}{scroll_all}

私は亡くなった母に代わって､
フリージの民を導かねばなりません
<!-- lit: Yes, Reptor / and Bloom father-and-son I cannot forgive, but / the people of Duchy Frisia have no sin / In place of my deceased mother, / I must guide the people of Frisia -->
{pause 96}{scroll}

**Seliph:** {font_0}そして､それができるのは
きみだけなんだ
{pause 96}{scroll}

憎しみからはなにも生まれない
{unit2_name}､私たちはいつまでも友達だよ
<!-- lit: And, the one who can do that is / only you / Nothing is born from hatred / {unit2_name}, we are friends forever -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: Yes, Lord Seliph! -->
{pause 96}\

- `Epilogue/AmidArthur_WithLover`: {set_text dialogueEpilogue_Piece_AmidArthur}{asmc rlASMCEpilogueAmidArthurLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_AmidArthur_NobleA`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse (A) -->

{left}{scroll_all}

<!-- direction: (lover) appears on left. -->
<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もういいでしょう
セリス様もおつかれのようだから
<!-- lit: [Unit2], that's enough now, isn't it? / Because Lord Seliph also looks tired. -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}､そうだな
わかった､行こうか
<!-- lit: [Unit1], that's right. / Understood, shall we go? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}ではセリス様､私たちはまいります
どうか､お元気で･･･
<!-- lit: Then Lord Seliph, we will take our leave. / Please, be well... -->
{pause 96}\

#### `Epilogue/Lover_AmidArthur_NobleB`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse (B) -->

{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もういいでしょう
セリス様もおつかれのようだから
<!-- lit: [Unit2], that's enough now, isn't it? / Because Lord Seliph also looks tired. -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}､そうだな
わかった､行こうか
<!-- lit: [Unit1], that's right. / Understood, shall we go? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}ではセリス様､私たちは行きます
どうか､お元気で･･･
<!-- lit: Then Lord Seliph, we are going. / Please, be well... -->
{pause 96}\

#### `Epilogue/Lover_AmidArthur_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もう行こうよ
退屈しちゃった
<!-- lit: [Unit2], let's go already. / I've gotten bored. -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}は相変わらずだな
わかった､行こうか
<!-- lit: [Unit1] is the same as ever. / Understood, shall we go? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}じゃあね､セリス様､
ばいばい･･･
<!-- lit: See ya, Lord Seliph, / bye-bye... -->
{pause 96}\

### Tine
<!-- trigger: Tine is alive at the end; the variant by who else lives and whom Tine married -->

#### `Epilogue/LindaTine_BrotherDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}がフリージを継ぐのか･･･
ごめん､辛い思いをさせてしまう
<!-- lit: [Unit2] is inheriting Frisia... / I'm sorry, I'm making you go through painful feelings. -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}ううん､母さんのためだもの
私､できるだけのことはやってみる
でもセリス様､助けて下さいね{pause 96}\
<!-- lit: No, it's for Mother's sake after all. / I'll try to do everything I can. / But Lord Seliph, please help me, okay? -->
**Seliph:** {scroll_all}
{font_0}ああ､もちろんさ
手をつないで行こうよ
<!-- lit: Yeah, of course. / Let's go hand in hand. -->
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}も{child_sibling_name}と一緒に行くのか
<!-- lit: [Unit2] is also going together with [sibling]? -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}私､{child_sibling_name}兄様のお手伝いをしたいの
<!-- lit: I want to help [sibling]-niisama. -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は{child_sibling_name}にべったりだものね
<!-- lit: [Unit2] really clings to [sibling], doesn't she. -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}だって･･･､
にいさまのこと好きなんだもの･･･
<!-- lit: Because..., / I love niisama after all... -->
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}も{child_sibling_name}と一緒に行くのか
{unit1_name}のことはもう忘れられた？
<!-- lit: [Unit2] is also going together with [sibling]? / Have you been able to forget about [Unit1] yet? -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}ううん､まだダメみたい
でも私､がんばります
{pause 96}{scroll_all}

ステキな兄さんにもめぐり会えたし､
いっしょにがんばってみます
<!-- lit: No, it seems I still can't. / But I will do my best. / I was also able to meet a wonderful older brother, and / I'll try doing my best together with him. -->
{pause 96}\

## The Throne Room: Dozel
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Dozel`: {asmc rlASMCSetDozelEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Lex's Son
<!-- trigger: Lex's Son is alive at the end; the variant by who else lives and whom Lex's married -->

#### `Epilogue/LexSon`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/Piece_LexChild`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Lex's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様
私はドズルに戻ります
<!-- lit: Lord Seliph / I am returning to Dozel -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}の父上はレックス公だったね
ドズルの人々も､
きみの帰りを待っているだろう\
<!-- lit: {unit2_name}'s father was Duke Lex, wasn't he / The people of Dozel too, / must be waiting for your return -->

<!-- speaker: Lex's Child -->
{right}{pause 32}{font_0}はい､ランゴバルト､ダナンの両名は
わがドズル家の名をけがし､
民を苦しめました{pause 96}{scroll_all}

私は､亡き父上にかわって
ドズル公国を再建せねばなりません
<!-- lit: Yes, the two, Lombard and Danann, / stained the name of our House Dozel, / and tormented the people / I, in place of my late father, / must rebuild Duchy Dozel -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､頼むよ
そして､これか⅛らも私の力になってほしい
<!-- lit: Yeah, I'm counting on you / And, from now on too I want you to become my strength -->
<!-- speaker: Lex's Child -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: Yes! Lord Seliph!! -->
{pause 96}\

- `Epilogue/LexSon_WithLover`: {set_text dialogueEpilogue_Piece_LexChild}{asmc rlASMCEpilogueLexSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_LexSon_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだなの､
はやく行きましょう！
<!-- lit: [Unit2], aren't you ready yet? / Let's go quickly! -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: [Unit1]? / Why are you here? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}一人で行かせるのは可哀想だから
一緒に行ってあげる
ありがたいと思いなさい\
<!-- lit: Because letting you go alone is pitiful, / I'll go with you. / Be grateful! -->

<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}ちぇ､これだからなぁ･･･
<!-- lit: Tch, this is why, man... -->
{pause 96}\

#### `Epilogue/Lover_LexSon_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだですか､
もうそろそろ行かないと･･･
<!-- lit: [Unit2], aren't you ready yet? / We really ought to get going soon... -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: [Unit1]? / Why are you here? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
私も一緒に行きます
あなたの事が心配だから･･･
<!-- lit: I'm going with you too. / Because I'm worried about you... -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}そうか､ありがとう{unit1_name}･･･
<!-- lit: I see, thank you, [Unit1]... -->
{pause 96}\

#### `Epilogue/Lover_LexSon_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだぁ？
早くいこっ
<!-- lit: [Unit2], not yet? / Let's go already! -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: [Unit1]? / Why are you here? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}一人にするの､かわいそうだから
一緒に行ってあげるの
ありがたいと思いなさい\
<!-- lit: Because leaving you alone is pitiful, / I'll go with you. / Be grateful! -->

<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}ちぇ､これだからなぁ･･･
<!-- lit: Tch, this is why, man... -->
{pause 96}\

### Lex's Daughter
<!-- trigger: Lex's Daughter is alive at the end; the variant by who else lives and whom Lex's married -->

#### `Epilogue/LexDaughter_BrotherDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/LexDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive -->

@left Seliph
<!-- speaker: Lex's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私もドズルへまいります
<!-- lit: Lord Seliph, I too am going to Dozel. -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}も､そうか･･･
でも､たまには
バーハラにあそびに来てほしい\
<!-- lit: ... too, I see... / But once in a while / I want you to come visit Belhalla. -->

<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい､ありがとうございます
街の復興をなしえたら､きっと･･･
<!-- lit: Yes, thank you very much. / Once we accomplish the reconstruction of the town, surely... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､じゃあ{unit2_name}､元気でね
<!-- lit: Yeah, well then, ..., take care. -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: Yes! Lord Seliph as well... -->
{pause 96}\

#### `Epilogue/LexDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
<!-- direction: Lex's daughter enters on right. -->
<!-- speaker: Lex's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私もドズルへまいります
<!-- lit: Lord Seliph, I too am going to Dozel. -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}も､そうか･･･
さみしいだろうけど､気を落とさないで
<!-- lit: [Unit2] too, is that so... / It must be lonely, but don't lose heart. -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい､{unit1_name}も
きっと私を見守ってくれてます
私､負けたりなんか⅛しません{pause 96}\
<!-- lit: Yes, [Unit1] too / is surely watching over me. / I won't be defeated or anything like that. -->
**Seliph:** {scroll_all}
{font_0}うん､それでこそ{unit2_name}だ
じゃあ､元気でね
<!-- lit: Yeah, that's just like [Unit2]. / Well then, take care. -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: Yes! Lord Seliph too... -->
{pause 96}\

### Iuchar
<!-- trigger: Iuchar is alive at the end; the variant by who else lives and whom Iuchar married -->

#### `Epilogue/Iuchar`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Iuchar}

#### `Epilogue/Piece_Iuchar`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Iuchar
<!-- direction: Seliph on the left, Iuchar on the right. -->
{font_0}セリス王よ､世話になったな
<!-- lit: King Seliph, I have been in your care -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハン王子､ドズルを頼みます
<!-- lit: Prince Iuchar, I entrust Dozel to you -->
**Iuchar:** {pause 32}国に帰るのは辛いことだが
父や兄の罪をつぐなわねばならぬ
民は私を許してくれるだろうか{pause 96}\
<!-- lit: Returning to my country is a painful thing, though / I must atone for my father's and elder brother's sins / Will the people forgive me, I wonder -->
**Seliph:** {scroll_all}
{font_0}あなたの力があったから
この戦いを勝ち得たのです
{pause 96}{scroll}

人々は知っています
あなたの優しさを､誰よりも
<!-- lit: Because there was your strength / we were able to win this battle / The people know / your kindness, more than anyone -->
**Iuchar:** {pause 32}{font_0}セリス王､感謝する
どうかドズルを許してほしい
<!-- lit: King Seliph, I am grateful / Please, I want you to forgive Dozel -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}もちろんです､ヨハン王子
グランベルと世界のために､
私に力をか⅛してください\
<!-- lit: Of course, Prince Iuchar / For Grannvale and the world, / please lend me your strength -->
**Iuchar:** {pause 32}{font_0}むろんだ､セリス王
ドズル公国はグランベル王家に
永遠の忠誠を誓うと約束しよう{pause 96}\
<!-- lit: Of course, King Seliph / I will promise that Duchy Dozel / swears eternal loyalty to the Grannvale royal house -->

- `Epilogue/Iuchar_WithLover`: {set_text dialogueEpilogue_Piece_Iuchar}{asmc rlASMCEpilogueIucharLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Iuchar_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンっ､また感激しちゃってる､
まあ､それがあなたの
いいところなんだけどね\
<!-- lit: Iuchar, getting all moved again, / well, that's your / good point, though. -->

<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: [Unit1], I... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}ふふっ､わかっているわよ
私､ヨハン､好きよ
<!-- lit: Fufu, I know. / I like you, Iuchar. -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　{unit1_name}私はなんて幸せなんだ！！
<!-- lit: Ah! [Unit1], how happy I am!! -->
{pause 96}\

#### `Epilogue/Lover_Iuchar_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンは感激しているのね
ふふっ､あなたらしいわ
<!-- lit: Iuchar, you're deeply moved, aren't you? / Fufu, that's so like you. -->
<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: [Unit1], I... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}わかっています
あなたのきもちは･･･
<!-- lit: I understand / your feelings... -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　{unit1_name}
私はなんて幸せなんだ！！
<!-- lit: Ah! [Unit1] / How happy I am!! -->
{pause 96}\

#### `Epilogue/Lover_Iuchar_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンっ､また感激しちゃってる､
まあ､それがあなたの
いいところなんだけどね\
<!-- lit: Iuchar, getting all moved again, / well, that's your / good point, though. -->

<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: [Unit1], I... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}ふふっ､わかっているわよ
私､ヨハン､好きよ
<!-- lit: Fufu, I know. / I like you, Iuchar. -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　･･･{unit1_name}！
<!-- lit: Ah! ...[Unit1]! -->
{pause 96}\

### Iucharba
<!-- trigger: Iucharba is alive at the end; the variant by who else lives and whom Iucharba married -->

#### `Epilogue/Iucharba`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Iucharba}

#### `Epilogue/Piece_Iucharba`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Iucharba
<!-- direction: Seliph on the left, Iucharba on the right. -->
{font_0}セリスよ､世話になった
<!-- lit: Seliph, I have been in your care -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハルヴァ王子､ドズルを頼みます
<!-- lit: Prince Iucharba, I entrust Dozel to you -->
**Iucharba:** {pause 32}国に帰るのは辛いが
オヤジのつぐないがある
{pause 96}{scroll_all}

まあ､やってみるさ
おまえには感謝してるぜ
<!-- lit: Returning to my country is painful, though / there's my old man's atonement / Well, I'll give it a try / I'm grateful to you -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハルヴァ王子は不思議な人だ
自分の優しさを語ろうとしない
<!-- lit: Prince Iucharba is a mysterious person / You don't try to speak of your own kindness -->
**Iucharba:** {pause 32}{font_0}ふっ､よせやい
そんな言葉は俺にはにあわねぇ
{pause 96}{scroll_all}

まっ､セリスがんばりなよ
じゃあな､あばよ
<!-- lit: Hmph, knock it off / Words like that don't suit me / Well, Seliph, do your best / See ya, farewell -->
{pause 96}\

- `Epilogue/Iucharba_WithLover`: {set_text dialogueEpilogue_Piece_Iucharba}{asmc rlASMCEpilogueIucharbaLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Iucharba_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､
ヨハルヴァはてれているの
この人は不器用だから･･･{pause 96}{scroll}
<!-- lit: Lord Seliph, / Iucharba is shy/embarrassed. / Because this person is clumsy... -->

<!-- speaker: Seliph -->
{left}{font_0}ははは､わかっているさ
{unit1_name}も､元気でね
ヨハルヴァを頼むよ\
<!-- lit: Hahaha, I know. / [Unit1] too, take care. / I'm counting on you for Iucharba. -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､こんなひと､
ほうってはおけません
私がしっか⅛り見守ります{pause 96}{scroll_all}

では､セリス様もお元気で
<!-- lit: Yes, a person like this, / I cannot leave him alone. / I will watch over him firmly. Well then, Lord Seliph, take care too. -->
{pause 96}\

#### `Epilogue/Lover_Iucharba_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､
ヨハルヴァはてれているの
この人はシャイだから･･･{pause 96}{scroll}
<!-- lit: Lord Seliph, / Iucharba is shy/embarrassed. / Because this person is shy... -->

<!-- speaker: Seliph -->
{left}{font_0}ははは､わかっているさ
{unit1_name}も､元気でね
ヨハルヴァを頼むよ\
<!-- lit: Hahaha, I know. / [Unit1] too, take care. / I'm counting on you for Iucharba. -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､こんなひと､
ほうってはおけないもの
私がしっか⅛り見守ってあげる{pause 96}{scroll_all}

では､セリス様も元気でねっ
<!-- lit: Yeah, a person like this, / I just can't leave him alone. / I'll watch over him firmly for him. Well then, Lord Seliph, take care too! -->
{pause 96}\

## The Throne Room: Edda
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Edda`: {asmc rlASMCSetEddaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Claude's Son
<!-- trigger: Claude's Son is alive at the end; the variant by who else lives and whom Claude's married -->

#### `Epilogue/ClaudeSon`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/Piece_ClaudeChild`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}はエッダに帰るのか
<!-- lit: {unit2_name}, are you returning to Edda -->
<!-- speaker: Claude's Child -->
{right}{pause 32}{font_0}はい､父クロードの遺志を継ぎ
エッダ公国を復興させます
<!-- lit: Yes, inheriting Father Claude's dying will / I will restore Duchy Edda -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}エッダ教団の力は大きい
どうかグランベルと世界のために､
聖なるいのりを唱えてほしい\
<!-- lit: The power of the Order of Edda is great / Please, for Grannvale and the world, / I want you to chant holy prayers -->

<!-- speaker: Claude's Child -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: Yes, Lord Seliph! -->
{pause 96}\

- `Epilogue/ClaudeSon_WithLover`: {set_text dialogueEpilogue_Piece_ClaudeChild}{asmc rlASMCEpilogueClaudeSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_ClaudeSon_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､子供達は私にまかせて
あの子たちの母代わりとなって
立派に育ててみせるわ\
<!-- lit: [Unit2], leave the children to me. / Becoming a substitute mother for those kids, / I'll raise them splendidly. -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: [Unit1]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ふふっ､心配しないで
私は孤児達を
自分の子供だと思っています！{pause 96}\
<!-- lit: Hehe, don't worry. / I think of the orphans / as my own children! -->

#### `Epilogue/Lover_ClaudeSon_JeanneNanna`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}様､私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせますから\
<!-- lit: Lord [Unit2], I will save the orphans. / Becoming a substitute mother for those kids, / I will raise them splendidly. -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: [Unit1]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{unit2_name}{font_0}､心配しないで
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: [Unit2], don't worry. / I think of those kids / as my own children. -->

#### `Epilogue/Lover_ClaudeSon_LindaTine`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせます\
<!-- lit: I will save the orphans. / Becoming a substitute mother for those kids, / I will raise them splendidly. -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: [Unit1]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{unit2_name}{font_0}､心配しないで
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: [Unit2], don't worry. / I think of those kids / as my own children. -->

#### `Epilogue/Lover_ClaudeSon_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}様､私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせますから\
<!-- lit: Lord [Unit2], I will save the orphans. / Becoming a substitute mother for those kids, / I will raise them splendidly. -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: [Unit1]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
心配しないで･･･
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: Don't worry... / I think of those kids / as my own children. -->

#### `Epilogue/Lover_ClaudeSon_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}あたしは孤児達をたすけるわ
あの子たちの母代わりとなって
立派に育ててみせるから\
<!-- lit: I'll help the orphans. / Becoming a substitute mother for those kids, / I'll raise them splendidly! -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･大丈夫？
<!-- lit: [Unit1]... Are you sure you'll be okay? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{unit2_name}{font_0}､心配しないでよ
あたしだって､やるときには
やるんだからねっ{pause 96}\
<!-- lit: [Unit2], don't worry! / Even I, when it's time to do it, / get it done, you know! -->

### Claude's Daughter
<!-- trigger: Claude's Daughter is alive at the end; the variant by who else lives and whom Claude's married -->

#### `Epilogue/ClaudeDaughter_BrotherDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/ClaudeDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive -->

{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}

#### `Epilogue/Piece_ClaudeDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}もエッダに･･･
<!-- lit: {unit2_name}, you too to Edda... -->
<!-- speaker: Claude's Daughter -->
{right}{pause 32}{font_0}はい､エッダの修道院で
戦いに倒れた人々を弔いたいのです
<!-- lit: Yes, at the monastery of Edda / I want to mourn the people who fell in battle -->

#### `Epilogue/Piece_ClaudeDaughter_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか､{unit2_name}らしいね
私からも礼を言う､ありがとう
<!-- lit: Is that so, that's like you, {unit2_name} / From me too I offer thanks, thank you -->
<!-- speaker: Claude's Daughter -->
{right}{pause 32}{font_0}セリス様も､どうか､お元気で･･･
<!-- lit: Lord Seliph too, please, be well... -->
{pause 96}\

#### `Epilogue/ClaudeDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive, spouse dead -->

<!-- speaker: Claude's Daughter -->
{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}{font_0}もちろん､{unit1_name}の事も･･･{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}
<!-- lit: Of course, about ... as well... -->

## The Throne Room: Velthomer
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Velthomer`: {asmc rlASMCSetVelthomerEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Azel's Son
<!-- trigger: Azel's Son is alive at the end; the variant by who else lives and whom Azel's married -->

#### `Epilogue/AzelSon`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/Piece_AzelChild`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Azel's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様･･･
<!-- lit: Lord Seliph... -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}､きみには
一番辛い役目を押しつけてしまった
すまないと思ってる\
<!-- lit: {unit2_name}, onto you / I ended up forcing the hardest role / I feel sorry -->

<!-- speaker: Azel's Child -->
{right}{pause 32}{font_0}いえ､
ヴェルトマー公爵家の生き残りとして､
{pause 96}{scroll_all}

一族がおか⅛した罪を
つぐなわねばなりません
{pause 96}{scroll}

それはわが父､
アゼル公の願いでもあります
<!-- lit: No, / as a survivor of the House of Duke Velthomer, / the sin our clan committed / we must atone for / That is also the wish / of my father, Duke Azel -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}､私はもう
アルヴィス卿をうらんではいない
{pause 96}{scroll}

彼は運命に押しつぶされた哀れな人だ
手厚く弔ってあげてほしい
<!-- lit: {unit2_name}, I no longer / hold a grudge against Lord Arvis / He is a pitiful person crushed by fate / I want you to mourn him warmly -->
<!-- speaker: Azel's Child -->
{right}{pause 32}{font_0}セリス様･･･
ありがとうございます
{pause 96}{scroll_all}

私は､このヴェルトマー家の
｢炎の紋章｣こそが⅛｢正義のしるしだ｣と
世の中の人々に言われるよう､{pause 96}{scroll}

がんばっていきたいと思います
<!-- lit: Lord Seliph... / thank you / I, so that this House Velthomer's / "Crest of Flame" itself is called "the sign of justice" / by the people of the world, / think I want to keep doing my best -->
{pause 96}\

- `Epilogue/AzelSon_WithLover`: {set_text dialogueEpilogue_Piece_AzelChild}{asmc rlASMCEpilogueAzelSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_AzelSon_CreidneLarcei`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: [Unit2], I'm going to Velthomer too. -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: [Unit1] is?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ええ､あなたを一人では行かせない
{pause 96}{scroll}

私たち二人なら､
どんなに辛いことがあっても､
乗りこえて行けるわ{pause 96}\
<!-- lit: Yes, I won't let you go alone. / If it's the two of us, / no matter how painful things may be, / we can overcome them and go on. -->

#### `Epilogue/Lover_AzelSon_JeanneNanna`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Jeanne or Nanna -->

{scroll}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: [Unit2], I'm going to Velthomer too. -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: [Unit1] is?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょう{pause 96}\
<!-- lit: Yeah, I won't let you go alone! / If it's the two of us, no matter how painful a thing it is, / we'll surely be able to endure it. -->

#### `Epilogue/Lover_AzelSon_LindaTine`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Linda or Tine -->

{scroll}

<!-- speaker: Unit1 (linda / Tine) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: [Unit2], I'm going to Velthomer too. -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: [Unit1] is?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょ{pause 96}\
<!-- lit: Yeah, I won't let you go alone! / If it's the two of us, no matter how painful a thing it is, / we'll be able to endure it, right? -->

#### `Epilogue/Lover_AzelSon_MuirneLana`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: Muirne or Lana -->

{scroll}

<!-- speaker: Unit1 (muirne / Lana) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: [Unit2], I'm going to Velthomer too. -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: [Unit1] is?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}ええ､あなたを一人では行かせません
私たち二人なら､どんなに辛いことでも
がまんできるはずです！{pause 96}\
<!-- lit: Yes, I will not let you go alone. / If it's the two of us, no matter how painful a thing it is, / we ought to be able to endure it! -->

#### `Epilogue/Lover_AzelSon_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: [Unit2], I'm going to Velthomer too. -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: [Unit1] is?... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょ！{pause 96}\
<!-- lit: Yeah, I won't let you go alone! / If it's the two of us, no matter how painful a thing it is, / we can endure it, right?! -->

### Azel's Daughter
<!-- trigger: Azel's Daughter is alive at the end; the variant by who else lives and whom Azel's married -->

#### `Epilogue/AzelDaughter_BrotherDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/AzelDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive -->

{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{pause 96}{scroll}

<!-- speaker: Seliph -->
{font_0}でも､ヴェルトマー公国は
きみたち二人の手にかかっている
がんばって再建してほしい\
<!-- lit: But the Duchy of Velthomer / rests in the hands of the two of you. / I want you to do your best and rebuild it. -->

<!-- speaker: Azel's Daughter -->
{right}{pause 32}はい､おまかせ下さい
<!-- lit: Yes, please leave it to us. -->
{pause 96}\

#### `Epilogue/Piece_AzelDaughter_BrotherAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}もヴェルトマーだね
どうか元気でね
<!-- lit: {unit2_name}, you're [going to] Velthomer too, aren't you / Please be well, okay -->
<!-- speaker: Azel's Daughter -->
{right}{pause 32}{font_0}はい､でもさみしくなったら
バーハラに遊びに来てもいいですか？
<!-- lit: Yes, but if I get lonely / may I come visit Belhalla? -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}もちろんさ､いつでもおいでよ
<!-- lit: Of course, come anytime -->

#### `Epilogue/AzelDaughter_BrotherAlive_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Brother alive, spouse dead -->

<!-- speaker: Azel's Daughter -->
{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{right}{pause 32}{unit1_name}{font_0}､死んじゃったし､
ちょっと悲しいの
<!-- lit: ...died, and / I'm a little sad. -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}きもちはわかるよ､でも元気を出して
{pause 96}{scroll}

ヴェルトマーは
きみたちの手にかかっている､
二人でがんばってほしい\
<!-- lit: I understand how you feel, but cheer up. / Velthomer / rests in your hands, / I want the two of you to do your best. -->

<!-- speaker: Azel's Daughter -->
{right}{pause 32}{font_0}はい､おまかせ下さい
<!-- lit: Yes, please leave it to us. -->
{pause 96}\

## The Throne Room: Chalphy
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Chalphy`: {asmc rlASMCSetChalphyEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Oifey
<!-- trigger: Oifey is alive at the end; the variant by who else lives and whom Oifey married -->

#### `Epilogue/Oifey`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_Oifey}

#### `Epilogue/Piece_Oifey`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Oifey
<!-- direction: Seliph on the left, Oifey on the right. -->
{font_0}ではセリス様､
私はシアルフィにまいります
<!-- lit: Well then, Lord Seliph, / I will go to Chalphy -->
{pause 96}{scroll}

**Seliph:** {font_0}えっ､なぜだオイフェ！？
私にはあなたが必要だ
{pause 96}{scroll}

ずっと私のそばにいてくれるものと
思っていた！
<!-- lit: Huh, why, Oifey!? / I need you / I thought that you would stay by my side / forever! -->
**Oifey:** {pause 32}{font_0}いえ､セリス様
あなたはもう立派にやって行けます
{pause 96}{scroll_all}

それに､私はセリス様に代わって
シアルフィ公国を守らねばなりません
<!-- lit: No, Lord Seliph / You can already get along splendidly / Besides, I, in place of Lord Seliph, / must protect Duchy Chalphy -->
{pause 96}{scroll}

**Seliph:** {font_0}シアルフィ･･･そうだった
確かにオイフェの言うとおりだ
{pause 96}{scroll}

私が公国を継げない以上､
公爵家の血につながるあなたしか､
シアルフィには残されていない{pause 96}{scroll}

残念だけどあきらめるしかないのか･･･
<!-- lit: Chalphy... that's right / Certainly it is just as Oifey says / Since I cannot inherit the duchy, / only you who are connected to the ducal house's blood / are left for Chalphy / It's regrettable, though, I have no choice but to give up... -->
**Oifey:** {pause 32}{font_0}ご安心下さい､
私はシアルフィから
セリス様をお守りします{pause 96}\
<!-- lit: Please be at ease, / I, from Chalphy, / will protect Lord Seliph -->
**Seliph:** {scroll_all}
{font_0}オイフェ
あなたは父をしらない私にとって､
まさに､父上そのものだった{pause 96}{scroll}

私に軍略をおしえ､
騎士としての行いをおしえ､
そして優しさをおしえてくれた{pause 96}{scroll}

あなたには感謝の言葉すら
思いうかばない･･･
<!-- lit: Oifey / For me who did not know my father, / you were truly Father himself / Teaching me military strategy, / teaching me conduct as a knight, / and teaching me kindness / To you, even words of gratitude / do not come to mind... -->
**Oifey:** {pause 32}{font_0}セリス様･･･､
私はあなたの父上にご恩があるのです{pause 96}{scroll_all}

シグルド様は孤児となった私を引き取り
弟のように可愛がってくださいました
{pause 96}{scroll}

それなのに私は･･･
シグルド様の最期も見とどけられず
･･･おろかものでした{pause 96}{scroll}
<!-- lit: Lord Seliph..., / I owe a debt of gratitude to your father / Lord Sigurd took me in when I became an orphan / and cherished me like a younger brother / Despite that, I... / could not even see Lord Sigurd's final moments / ...I was a fool -->

**Seliph:** {font_0}オイフェ･･･泣かないでよ･･･
ぼくだって･･･
<!-- lit: Oifey... don't cry... / Even I... -->
**Oifey:** {pause 32}{font_0}はっ･･･申し訳ありません
では､セリス様･･･どうか･･･
<!-- lit: Ah... I apologize / Well then, Lord Seliph... please... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､オイフェも元気でね･･･
<!-- lit: Yeah, Oifey too, be well... -->
{pause 96}\

- `Epilogue/Oifey_WithLover`: {set_text dialogueEpilogue_Piece_Oifey}{asmc rlASMCEpilogueOifeyLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Oifey_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- direction: Oifey's noble lover enters on right. -->
<!-- speaker: Lover (noble) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､オイフェ様のことは
私におまかせ下さい！
<!-- lit: Lord Seliph, as for Lord Oifey, / please leave him to me! -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そうか･･･{unit1_name}も
シアルフィに行ってくれるのか
<!-- lit: I see... [Unit1] too / will go to Chalphy for us? -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､オイフェ様には休息が必要です
しばらくは､
しずかに休ませてあげたいのです{pause 96}{left}{scroll_all}
<!-- lit: Yes, Lord Oifey needs rest. / For a while, / I want to let him rest quietly. -->

<!-- speaker: Seliph -->
{font_0}そうだね､きみの言うとおりだ
{unit1_name}､オイフェを頼んだよ
<!-- lit: That's right, it's just as you say. / [Unit1], I'm counting on you for Oifey. -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: Yes! Lord Seliph!! -->
{pause 96}\

#### `Epilogue/Lover_Oifey_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- direction: Oifey's peppy lover enters on right. -->
<!-- speaker: Lover (peppy) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､オイフェ様のことは
あたしにまかせて下さい！
<!-- lit: Lord Seliph, as for Lord Oifey, / please leave him to me! -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そうか･･･{unit1_name}も
シアルフィに行ってくれるのか
<!-- lit: I see... [Unit1] too / will go to Chalphy for us? -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､オイフェ様には休息が必要だから､
しばらくは､
しずかに休ませてあげたいの{pause 96}{left}{scroll_all}
<!-- lit: Yeah, because Lord Oifey needs rest, / for a while, / I want to let him rest quietly. -->

<!-- speaker: Seliph -->
{font_0}そうだね､きみの言うとおりだ
{unit1_name}､オイフェを頼んだよ
<!-- lit: That's right, it's just as you say. / [Unit1], I'm counting on you for Oifey. -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: Yes! Lord Seliph!! -->
{pause 96}\

## The Throne Room: Silesse
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Silesse`: {asmc rlASMCSetSilesseEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ced
<!-- trigger: Ced is alive at the end; the variant by who else lives and whom Ced married -->

#### `Epilogue/HawkCed`
<!-- box: map/default (224px, 3 rows) -->

{set_text dialogueEpilogue_Piece_HawkCed}

#### `Epilogue/Piece_HawkCed`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Ced
<!-- speaker: Ced / Hawk -->
{font_0}セリス様､おそくなりましたが
我々も失礼します
<!-- lit: Lord Seliph, it has become late, though / we too will take our leave -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}はシレジアに帰るのか
<!-- lit: {unit2_name}, are you returning to Silesse -->
<!-- speaker: Ced / Hawk -->
**Ced:** {pause 32}{font_0}はい､国には大勢の人々が待っています
{pause 96}{scroll_all}

私も彼らと共に
シレジアの復興に
力を尽くすつもりでいます{pause 96}{scroll}
<!-- lit: Yes, in the country many people are waiting / I too together with them / for Silesse's reconstruction / intend to exhaust my strength -->

**Seliph:** {font_0}そうか､
きみの力があればシレジアは安心だね
では､元気で､勇者{unit2_name}\
<!-- lit: Is that so, / if Silesse has your strength, it is safe, isn't it / Well then, be well, Hero {unit2_name} -->
<!-- speaker: Ced / Hawk -->
**Ced:** {pause 32}はい､セリス様も！
<!-- lit: Yes, Lord Seliph too! -->
{pause 96}\

- `Epilogue/HawkCed_WithLover`: {set_text dialogueEpilogue_Piece_HawkCed}{asmc rlASMCEpilogueCedLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Ced_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- direction: (lover) enters on right. -->
<!-- speaker: Seliph -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}あれ？　{unit1_name}､
きみも行くのか？
<!-- lit: Huh? [Unit1], / are you going too? -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}ええ､{unit2_name}様と･･･
<!-- lit: Yes, with Lord [Unit2]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･おめでとう
二人の幸せをいのってるよ
<!-- lit: I see... Congratulations. / I'm praying for the two of you to be happy. -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい､ありがとうございます
<!-- lit: Yes, thank you very much. -->
{pause 96}\

#### `Epilogue/Lover_Ced_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Seliph -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}あれ？
{unit1_name}､きみも行くのか？
<!-- lit: Huh? / [Unit1], are you going too? -->
<!-- speaker: Unit1 (peppy) -->
{right}{pause 32}{font_0}うん､{unit2_name}様と･･･
<!-- lit: Yeah, with Lord [Unit2]... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･おめでとう
二人の幸せをいのってるよ
<!-- lit: I see... Congratulations. / I'm praying for the two of you to be happy. -->
<!-- speaker: Unit1 (peppy) -->
{right}{pause 32}{font_0}ありがとう､セリス様
<!-- lit: Thank you, Lord Seliph. -->
{pause 96}\

### Fee
<!-- trigger: Fee is alive at the end; the variant by who else lives and whom Fee married -->

#### `Epilogue/HerminaFee_LoverDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: spouse dead -->

<!-- speaker: Fee / Hermina -->
{set_text dialogueEpilogue_HerminaFee_LoverDead_Start}元気じゃない･･･
<!-- lit: I'm not doing well... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{unit1_name}{font_0}のこと？
<!-- lit: Is it about ...? -->
<!-- speaker: Fee / Hermina -->
{right}{pause 32}{font_0}うん･･･
<!-- lit: Yeah... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ごめん､{unit2_name}を悲しませて
<!-- lit: Sorry, for making ... sad. -->
<!-- speaker: Fee / Hermina -->
{right}{pause 32}{font_0}いいえ､
セリス様が悪いわけじゃありません
ごめんなさい､私､もう行きます･･･{pause 96}{left}{scroll_all}
<!-- lit: No, / it's not that Lord Seliph is at fault. / I'm sorry, I'll be going now... -->

<!-- speaker: Seliph -->
{pause 12}{right}{close_box}{unload_portrait}{pause 24}{left}{unit2_name}{font_0}･･･
<!-- lit: ... -->
{pause 96}\

#### `Epilogue/HerminaFee_LoverDead_Start`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Fee
**Seliph:** {unit2_name}{font_0}もシレジアに帰るんだろう？
<!-- lit: ...is returning to Silesse too, right? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}はい･･･
<!-- lit: Yes... -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ペガサスのマーニャは元気？
<!-- lit: Is your pegasus Mahnya doing well? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}元気です･･･
<!-- lit: She's doing well... -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は？
<!-- lit: And [you]? -->
**Fee:** {pause 32}\

#### `Epilogue/HerminaFee`
<!-- box: map/default (224px, 3 rows) -->

@left Seliph
@right Fee
**Seliph:** {unit2_name}{font_0}もシレジアに帰るんだろう？
<!-- lit: ...is returning to Silesse too, right? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}はいっ
<!-- lit: Yes! -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ペガサスのマーニャは元気？
<!-- lit: Is your pegasus Mahnya doing well? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}元気だよ
<!-- lit: She's doing well! -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は？
<!-- lit: And [you]? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}もち､元気だよ
<!-- lit: Of course I'm doing well! -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ははは､{unit2_name}らしいや
<!-- lit: Hahaha, that's so like [you]. -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}あたしから元気を取り上げたら
なにも残んないって､
セリス様･･･言いたいんでしょ{pause 96}\
<!-- lit: If you took away my energy, / nothing would be left— / Lord Seliph... that's what you want to say, isn't it. -->
**Seliph:** {scroll_all}
{font_0}あれっ､なぜわかった？
<!-- lit: Huh, how did you know? -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}もぉー､ひどいんだから
じゃあ､さよならっ
セリス様も､元気でね！{pause 96}\
<!-- lit: Jeez, you're so mean! / Well then, goodbye! / Lord Seliph, you stay well too! -->

### Lewyn's Son
<!-- trigger: Lewyn's Son is alive at the end; the variant by who else lives and whom Lewyn's married -->

#### `Epilogue/LewynSon_SisterDead`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Sister dead -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{left}{scroll_all}

{close_box}{unload_portrait}{pause 32}\
@left OldLewyn
<!-- speaker: Lewyn's Son -->
{set_text dialogueEpilogue_Piece_LewynSon_NoLover}私にはわか⅛りません
シレジアには父上が必要なのです
{pause 96}{scroll_all}

どうか､どうか､お願いです
シレジアにお戻り下さい！
<!-- lit: I don't understand! / Silesse needs Father! / Please, please, I beg you, / return to Silesse! -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだろ､{unit2_name}\
<!-- lit: You're being persistent, .... / Don't trouble me. / You should already have noticed, / right, ...? -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}･･･父上･･････
<!-- lit: ...Father...... -->
{pause 96}\

#### `Epilogue/Piece_LewynSon_Start2`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Lewyn's Son -->
{set_text dialogueEpilogue_Piece_LewynSon_Start1}{font_0}はい､父上は私の誇りです
私も早く､父上のような人になりたいと
願っています{pause 96}\
<!-- lit: Yes, Father is my pride / I too soon, to become a person like Father / am wishing -->

#### `Epilogue/Piece_LewynSon_Start1`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Lewyn's Son -->
{right}{open_box}{load_unit2_portrait}{font_0}ではセリス様
私も父上と共に､シレジアに帰ります
いろ⅛いろとお世話になりました{pause 96}{scroll}
<!-- lit: Well then, Lord Seliph / I too together with Father will return to Silesse / I have been variously looked after by you -->

**Seliph:** {unit2_name}{font_0}はいいね
レヴィンのような父親が
いてくれるん⅛だもの{right}{pause 32}\
<!-- lit: {unit2_name}, you're fortunate / having a father like Lewyn / there for you, after all -->

#### `Epilogue/Piece_LewynSon_NoLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{unit2_name}{font_0}､私はシレジアへは行かぬ
シレジアはおまえが治めよ\
<!-- lit: {unit2_name}, I will not go to Silesse / Rule Silesse yourself -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}えっ､どうしてですか､父上！
もう戦いは終わったのです
一緒に国へお戻り下さい！！{pause 96}{left}{scroll_all}
<!-- lit: Huh, why, Father! / The war is already over / Please return to the country together with me!! -->

<!-- speaker: Old Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: No, my role has ended / Just as the other countries are / Silesse too / must be reborn / For that, / young strength like yours is necessary -->
{right}{pause 32}\

#### `Epilogue/LewynSon_SisterDead_WithLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Sister dead, married -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{asmc rlASMCEpilogueLewynSonLoverCall}{left}{scroll_all}

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{unit1_name}{font_0}､{unit2_name}を頼ん⅛だぞ
私はシレジアへは行かぬ
シレジアはおまえ達二人で治めよ\
<!-- lit: ..., I leave ... to you. / I am not going to Silesse. / You two rule Silesse together. -->

<!-- speaker: Lewyn's Son -->
{pause 32}{right}{close_box}{unload_portrait}{open_box}{load_unit2_portrait}{font_0}えっ､どうしてですか､父上！
もう戦いは終わったのです
一緒に国へお戻り下さい！！{pause 96}\
<!-- lit: Huh, why is that, Father! / The war is already over! / Please return to our country together with us!! -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: No, my role is finished. / Just as the other countries are, / Silesse as well / must be reborn. / For that purpose, / young strength like yours is needed. -->
<!-- speaker: Lewyn's Son -->
{right}{pause 32}私にはわか⅛りません
シレジアには父上が必要なのです
{pause 96}{scroll_all}

どうか､どうかお願いです
シレジアにお戻り下さい！
<!-- lit: I don't understand! / Silesse needs Father! / Please, please I beg you, / return to Silesse! -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだな､{unit2_name}\
<!-- lit: You're being persistent, .... / Don't trouble me. / You should already have noticed, / isn't that so, ... -->

<!-- speaker: Lewyn's Son -->
{pause 32}{right}{font_0}･･･父上･･････
<!-- lit: ...Father...... -->
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Sister alive -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{left}{scroll_all}

{close_box}{unload_portrait}{pause 32}\
@left OldLewyn
<!-- speaker: Lewyn's Son -->
{set_text dialogueEpilogue_Piece_LewynSon_NoLover}私にはわか⅛りません
シレジアには父上が必要なのです
{pause 96}{scroll_all}

どうか､どうか､お願いです
シレジアにお戻り下さい！
{pause 96}{scroll}
<!-- lit: I don't understand! / Silesse needs Father! / Please, please, I beg you, / return to Silesse! -->

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだろ､{unit2_name}\
<!-- lit: You're being persistent, .... / Don't trouble me. / You should already have noticed, / right, ...? -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}･･･父上･･････
<!-- lit: ...Father...... -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: ...There is nothing left to speak of. / Go! I leave Silesse to you... -->
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive_WithLover`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: Sister alive, married -->

{set_text dialogueEpilogue_LewynSon_SisterDead_WithLover}{left}{scroll_all}

<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: ...There is nothing left to speak of. / Go! I leave Silesse to you... -->
{pause 96}\

#### `Epilogue/Lover_LewynSon_Noble`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a noble-spoken spouse -->

<!-- speaker: Lover (noble) -->
{font_0}セリス様､
わたしも{unit2_name}とともに
シレジアにまいります{pause 96}{scroll}
<!-- lit: Lord Seliph, / I too am going to Silesse / together with [Unit2]. -->

<!-- speaker: Seliph -->
{left}{unit1_name}も？･･･
そうか､それはよかった
{pause 96}{scroll}

{unit2_name}と力をあわせ
シレジアの人々をたすけてほしい
<!-- lit: [Unit1] too?... / I see, that's good. / Join forces with [Unit2], / and please help the people of Silesse. -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}はい､セリス様！
<!-- lit: Yes, Lord Seliph! -->
{pause 96}\

#### `Epilogue/Lover_LewynSon_Peppy`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: The spouse's reply: a spirited spouse -->

<!-- speaker: Lover (peppy) -->
{font_0}セリス様､
わたしも{unit2_name}と一緒に
シレジアに行きます{pause 96}{scroll}
<!-- lit: Lord Seliph, / I too am going to Silesse / together with [Unit2]. -->

<!-- speaker: Seliph -->
{left}{unit1_name}も？･･･
そうか､それはよかった
{pause 96}{scroll}

{unit2_name}と力をあわせ
シレジアの人々をたすけてほしい
<!-- lit: [Unit1] too?... / I see, that's good. / Join forces with [Unit2], / and please help the people of Silesse. -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}うん､あたし､がんばりますっ
<!-- lit: Yeah, I'll do my best! -->
{pause 96}\

### Lewyn's Daughter
<!-- trigger: Lewyn's Daughter is alive at the end; the variant by who else lives and whom Lewyn's married -->

#### `Epilogue/LewynDaughter_Priority`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: ruling -->

@left Seliph
<!-- speaker: Lewyn's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}ではセリス様
私も父上と共に､シレジアに帰ります
いろ⅛いろとお世話になりました{pause 96}{scroll}
<!-- lit: Well then, Lord Seliph, / I too, together with Father, am returning to Silesse. / Thank you for all your many kindnesses. -->

{left}{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{unit2_name}{font_0}､私はシレジアへは行かぬ
シレジアはおまえが治めよ\
<!-- lit: ..., I am not going to Silesse. / You rule Silesse. -->

<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}えっ､どうして
もう戦いは終わったのでしょう
一緒に国へお戻り下さい！！{pause 96}\
<!-- lit: Huh, why?! / The war is already over, isn't it! / Please return to our country together with me!! -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: No, my role is finished. / Just as the other countries are, / Silesse as well / must be reborn. / For that purpose, / young strength like yours is needed. -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}わたしには､わか⅛りません
シレジアには･･･いえ､
わたしには､父上が必要なのです{pause 96}{scroll_all}

どうか､どうか､お願いです
わたしと共にシレジアにお戻り下さい！
<!-- lit: I don't understand! / Silesse... no, / I need Father! / Please, please, I beg you, / return to Silesse together with me! -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
**OldLewyn:** {unit2_name}{font_0}･･･頼む･･･
これ以上､私を困らせないでくれ･･･
<!-- lit: ...Please... / Don't trouble me any further than this... -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}･･･お父さま･･････
<!-- lit: ...Father...... -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: ...There is nothing left to speak of. / Go! I leave Silesse to you... -->
{pause 96}\

#### `Epilogue/LewynDaughter_NoPriority`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Variant: not ruling -->

{right}{scroll_all}

<!-- speaker: Lewyn's Daughter -->
{close_box}{unload_portrait}{open_box}{load_unit2_portrait}待ってよ､
それはいったいどういうこと！？
{pause 96}{scroll}

お父さまは
また私たちを見捨てるとおっしゃるの！
{pause 96}{scroll}

そんなの許せない！
どういうことなのか説明して下さい！
<!-- lit: Wait! / What on earth does that mean!? / Father, / are you saying you'll abandon us again?! / I can't forgive something like that! / Please explain what this means! -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
{left}{unit2_name}{font_0}､･･･頼む･･･
これ以上､私を困らせないでくれ･･･
<!-- lit: ..., ...please... / Don't trouble me any further than this... -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}･･･お父さま･･････
<!-- lit: ...Father...... -->
{pause 96}{set_text dialogueEpilogue_Piece_LewynDaughter_NoPriority_End}

#### `Epilogue/Piece_LewynDaughter_NoPriority_End`
<!-- box: map/default (224px, 3 rows) -->
<!-- direction: Spliced into the ending above -->

{left}{scroll_all}

<!-- speaker: Old Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: ...There is no longer anything to talk about / Go! I'm counting on you for Silesse... -->
{pause 96}\

## The Throne Room: Lewyn's Farewell
<!-- trigger: The Final Chapter's ending, after the regions -->

#### `Epilogue/Ending`
<!-- box: DIALOGUE_WITH_BG (240px, 3 rows) -->

{set_speed 6}{set_text_sound $03}\
@left Seliph
@right OldLewyn
<!-- direction: Lewyn speaks first, though Seliph is on the left. -->
{font_0}･･･ではセリスよ､名残は惜しいが
私も旅立つとしよう
<!-- lit: ...Well then, Seliph, though the parting is hard, I too will set out. -->
{pause 96}{scroll}

**Seliph:** {font_0}レヴィン･･･ありがとう･･･､
あなたは､私たち幼い者を
ずっと見守っていてくれた{pause 96}{scroll}

本当に､感謝しています
<!-- lit: Lewyn... thank you... You have watched over us, the young ones, all along. Truly, I am grateful. -->
**OldLewyn:** {pause 32}私は､みずからの務めを果たしたまで
私は風､暖かい光を導く風
{pause 96}{scroll_all}

そして光は､
おまえ達一人一人の心の中にある
<!-- lit: I only did my own duty. I am the wind, the wind that leads the warm light. And the light is in the heart of each and every one of you. -->
{pause 96}{scroll}

**Seliph:** {font_0}はい､わかっています
竜族は人間世界に関与することを
恐れているとききました{pause 96}{scroll}

でも､あなたは､その掟を破ってまで
われらを導いてくれた
{pause 96}{scroll}

私たちは､この大地があるかぎり､
あなたのご恩を忘れません
<!-- lit: Yes, I understand. I have heard that the dragon tribe fears getting involved in the human world. But you, going so far as to break that law, guided us. As long as this land exists, we will not forget your kindness. -->
{pause 96}{scroll}

レヴィン･･･いや･･･
はるかなる異国の戦士､
風のフォルセティよ･･･{pause 192}\
<!-- lit: Lewyn... no... warrior of a far-off foreign land, Forseti of the wind... -->

## The World Map
<!-- trigger: After the throne room: the epilogue world map -->

### New Thracia
<!-- direction: Fade in on the map; the camera pans to New Thracia; **the united peninsula lights up**. -->

#### `EpilogueWorldMap/WorldMap_NewThracia_Inherited`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: The highlight clears, and the new king's portrait fades in as he is named. -->
{font_0}トラキア半島は統一された｡
{wm_highlight WMH_UnifiedThracia}{font_0}かつては多くの小国が乱立し
戦いにあけくれたこの地方も､
レンスター王国の再興と
トラキア王国の滅亡によって､
ようやく平和が訪れたのである｡
{wm_clear_highlight}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}新しい国の初代国王には､
{unit1_name}が人々の熱い希望によって
選ばれた｡
<!-- lit: The Thracian peninsula was unified. This region, which once had many small states standing up in disorder and spent its days in war, at last had peace come, through the revival of the Kingdom of Leinster and the fall of the Kingdom of Thracia. As the first king of the new country, [name₁] was chosen by the people's ardent hope. -->
<!-- note: The closing lines of the script, after all pieces. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}トラキア半島に生まれた新しい国､
その名を､新トラキア王国といった｡
<!-- lit: The new country born on the Thracian peninsula: its name was the Kingdom of New Thracia. -->

<!-- note: No portrait. -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}リーフの恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Leif's lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Finn`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}槍騎士フィン{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Lance Knight Finn, -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Hannibal`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ハンニバル将軍{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: General Hannibal, -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpre`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}若き司祭{unit1_name}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: The young priest [name₁], -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpreLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: Their lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Asaello`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}弓戦士アサエロ{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Bow-warrior Asaello, -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_AsaelloLover`
<!-- box: world-map (240px, 2 rows) -->

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}その恋人{unit1_name}\
<!-- lit: His lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Daisy`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: No lover piece for Daisy in this scene. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}足をあらった盗賊デイジー{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: The thief Daisy, who washed her feet, -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndInherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}たちも協力して
新しい国の建設に力を尽くした｡
<!-- lit: And the others too cooperated, and gave their strength to building the new country. -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`
<!-- box: world-map (240px, 2 rows) -->

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}アルテナは､王となったリーフの願いで､
旧トラキア領の復興を託された｡{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}そして彼女は自分をいつくしみ､
育ててくれたこのトラキアの大地を
生涯､愛し続けたという｡
<!-- lit: Altena, at the wish of Leif who had become king, was entrusted with the restoration of the former Thracian territory. And she is said to have kept loving, all her life, this land of Thracia that had cherished and raised her. -->

#### `EpilogueWorldMap/WorldMap_NewThracia_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: No portraits until the pieces. -->
{font_0}トラキア半島は､その後を継ぐべき
{wm_highlight WMH_UnifiedThracia}{font_0}リーフ王子とアルテナ王女を失い､
統一の機会を失った｡
{wm_clear_highlight}{pause 10}人々はセリスに救いを求め､
グランベル王国と
統合される事を望んだ｡
セリスが王妃エスリンの甥であり､
また､この地方の解放者として
人々から信頼されていたからである｡
セリスはこの願いをきき入れる｡
<!-- lit: The Thracian peninsula, having lost Prince Leif and Princess Altena who were to succeed to it, lost its chance at unification. The people sought salvation from Seliph and wished to be merged with the Kingdom of Grannvale. It was because Seliph was the nephew of Queen Ethlyn and was also trusted by the people as this region's liberator. Seliph accepts the wish. -->
<!-- note: The closing lines of the script. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}この後､トラキア半島は
グランベル王国トラキア地方として､
平和な時代を迎えることになる｡
<!-- lit: After this, the Thracian peninsula, as the Thracia region of the Kingdom of Grannvale, will come to meet an era of peace. -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndNoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}たちに､
この国の未来を託したのである｡
<!-- lit: He entrusted the future of this country to them and the others. -->

- `EpilogueWorldMap/WorldMap_Piece_NewThracia_Start`: {font_0}そして､
<!-- lit: And then, -->

- `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Isaach
<!-- direction: The camera pans north; **Isaach lights up**. -->

#### `EpilogueWorldMap/WorldMap_Isaach_Inherited`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: The highlight clears, and the new king's portrait fades in before his name. -->
{font_0}イザーク王国は､いちはやく
{wm_highlight WMH_Isaach}帝国の圧政から解放されたが
王位継承者不在のまま､
人々は不安な日々を送っていた｡
{wm_clear_highlight}{font_0}それゆえに
解放戦争の勝利と
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{font_0}の帰国は､
{asmc rlASMCEpilogueWorldMapIsaachPieceRulerNoLover}イザーク国民を歓喜させた｡
王位についた{unit1_name}は{asmc rlASMCEpilogueWorldMapIsaachPieceRulersLover}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndInherited}
<!-- lit: Isaach was freed earliest from the Empire's oppression, but with no successor to the throne the people spent anxious days. Therefore the victory of the Liberation War and [name₁]'s return home made the citizens of Isaach rejoice. [name₁], who took the throne, ... -->
<!-- note: The rest of the script after the pieces. No highlight or portrait. -->
国の復興につとめ､
また他の国々との交流を進んで行い
豊かな国作りをめざした｡
かつては東方の蛮土とよばれた
イザークであったが､
{unit1_name}王の治世のもと
空前の発展をとげ､
やがて､他の国々に勝るとも劣らない
一大強国に生まれ変わるのである｡
<!-- lit: He worked at the restoration of the country, and also eagerly carried out exchange with other countries and aimed at building a rich country. Isaach, which was once called the barbarian land of the East, under the reign of King [name₁] achieved unprecedented development and before long is reborn as one great power no less than other countries. -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Their lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvin`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Only the name. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: [name₁] -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvinLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: That one's lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_LarceiCreidne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Deimne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ディムナ{asmc rlASMCEpilogueWorldMapIsaachPieceDeimneLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Deimne -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_DeimneLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: That one's lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Muirne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}マナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Muirne -->

#### `EpilogueWorldMap/WorldMap_Isaach_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

{font_0}イザークは王位を継ぐべき
<!-- lit: Isaach, the one who ought to inherit the throne, -->
<!-- note: No portrait. -->
{wm_highlight WMH_Isaach}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}{font_0}この国を第二の祖国と信じる
セリスにとって､
人々の悲しみはこらえようもなかった｡
人々はセリスに願った｡
この国を見捨てないでと
彼にすがったのである｡
セリスは人々の願いをきき入れて､{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors}
<!-- lit: For Seliph, who believed this country to be a second homeland, the people's sorrow was beyond bearing. The people begged Seliph: they clung to him, saying "do not abandon this country". Seliph, heeding the people's wish, ... -->
<!-- note: The last lines of the script. -->
この国を統治した｡
そして､まずしかったこの国に
善政をしき､やがて､
大陸中央と変わらぬほどの豊かさを
もたらすことになるのである｡
のちにイザークは
グランベル王国の一地方として､
セリスと共に生きる道を選ぶのである｡
<!-- lit: He ruled this country. And then he laid down good government for this once-poor country and before long will bring a wealth no different from the centre of the continent. Later Isaach, as one region of the Kingdom of Grannvale, chooses the road of living together with Seliph. -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsSubstitutes`
<!-- box: world-map (240px, 2 rows) -->

{font_0}シャナン王子を失い､絶望の中にあった｡
<!-- lit: having lost Prince Shannan, was in despair. -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsChildren`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: The checks are on the unit state of Scathach, not on the children as a group. -->
{font_0}シャナン王子､スカサハ､ラクチェたちの
すべてを失い､絶望の中にあった｡
<!-- lit: having lost all of Prince Shannan, Scathach, Larcei and the others, was in despair. -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_EndInherited`: {font_0}などとともに
<!-- lit: Along with the likes of -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_EndNoInheritors`: {font_0}などの協力を得て､
<!-- lit: Having gained the cooperation of the likes of -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Augustria
<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `EpilogueWorldMap/WorldMapAgustria`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}アグストリアは内乱のあと
{wm_highlight WMH_Agustria}{font_0}グランベルに併合されて
きびしい圧政のもとにあった｡
<!-- lit: After the civil war, Augustria had been annexed by Grannvale and was under harsh oppression. -->
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMap_Agustria_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}それゆえに､新しい統一国家の建設は
人々すべての願いであり､
その願いは英雄エルトシャンの
ノディオン王家に託されていた｡
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}人々は{unit1_name}の帰国を
熱狂して迎えた｡{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
それは､{unit1_name}の中に
若き日のエルトシャン王の姿を
見いだしたからである｡{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
<!-- lit: Therefore the building of a new unified state was the wish of all the people, and that wish had been entrusted to the Nodion royal house of the hero Eltshan. The people welcomed [name₁]'s return home with fervour. That was because they found in [name₁] the figure of King Eltshan in his youth. -->
<!-- note: The end of the script, after the pieces. -->
やがてアグストリアは
{unit1_name}王のもと
グランベルの最も有力なパートナーとして
空前の発展をとげるのである｡
<!-- lit: Before long, Augustria, under King [name₁], as Grannvale's most powerful partner, will achieve unprecedented development. -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{unit1_name}{font_0}は､ともに帰国した\
<!-- lit: [name₁] returned home together with -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: lover [name₁], -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_LayleaLene`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristan`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}騎士{unit1_name}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristanLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Knight [name₁] -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristanLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: that one's lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_NannaJeanne`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: [name₁] -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{font_0}などとともに､
統一アグストリアの再建に力を尽くす｡\
<!-- lit: together with the likes of them, he exerts his strength on rebuilding a unified Augustria. -->

#### `EpilogueWorldMap/WorldMap_Agustria_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: No portrait or highlight. No pieces are called from this script. -->
{font_0}ゆえに､解放軍の勝利は
アグストリア国民を歓喜させ
セリス王の統治下に入ることを
自ら望んだ｡
彼らの心にはかつて征服者として
君臨しながらも､
自分たちに優しく接してくれた
シグルド公子の思い出があった｡
その子であるセリスにならば
自分たちの国を託しても良いと
かんがえたのである｡
やがて人々の願いは実現する｡
アグストリアは
グランベル連合王国の一国家として､
聖王セリスのもとで
おだやかな時代を迎えることとなる｡
<!-- lit: Therefore the Liberation Army's victory made the citizens of Augustria rejoice, and they themselves wished to come under King Seliph's rule. In their hearts was the memory of Prince Sigurd, who, though he had reigned as a conqueror, had dealt with them kindly. If it were Seliph, his child, they thought it would be good to entrust their own country to him. Before long the people's wish is realized. Augustria, as a state of the United Kingdom of Grannvale, under the Holy King Seliph, will come to meet a calm era. -->

- `EpilogueWorldMap/WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Verdane
<!-- direction: The camera pans south; **Verdane lights up**. -->

#### `EpilogueWorldMap/WorldMapVerdane`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{font_0}ヴェルダン王国は
{wm_highlight WMH_Verdane}帝国の圧政下においても､
ほとんどかえりみられる事なく
打ち捨てられていたという｡
{wm_clear_highlight}各部族は争いをくり返し
治安はみだれ､
盗賊団があばれ回っていた｡
<!-- lit: The Kingdom of Verdane, even under the Empire's oppression, is said to have been almost never looked after, left cast aside. Each tribe repeated its strife, public order was disturbed, and bands of bandits were rampaging. -->
<!-- note: After the Inherited/NoInheritors text. -->
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}森と湖の国ヴェルダン
その美しい緑はシグルドのいのり､
そのすきとおった水は
ディアドラの涙だと
この国の人達は信じている･･･｡
<!-- lit: Verdane, land of forest and lakes: its beautiful green is Sigurd's prayer, its transparent water is Deirdre's tears, the people of this country believe. -->
{scroll}

#### `EpilogueWorldMap/WorldMap_Verdane_Inherited`
<!-- box: world-map (240px, 2 rows) -->

{font_0}そんな中で､
英雄ジャムカ王子の血を引く
<!-- lit: Amid all that, [name₁], who carries the blood of the hero Prince Jamke, -->
<!-- note: The rest of the script after the pieces. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonNoLover}{asmc rlASMCEpilogueWorldMapVerdanePieceJamkeSonLover}{asmc rlASMCEpilogueWorldMapVerdaneLoadRuler}{font_0}の帰国は､
人々を勇気づけ､多くの若者たちが
{unit1_name}のもとに集った｡
ヴェルダンの統一戦争は
１年を待たずして終結し､
{unit1_name}は王位についた｡
{unit1_name}はグランベル､
アグストリアの協力を得て国を復興し､
祖父バトゥが作り上げた
ヴェルダンを再び取り戻したのである｡
<!-- lit: ...'s return gave the people courage, and many young people gathered to [name₁]. Verdane's war of unification ended without waiting one year, and [name₁] took the throne. [name₁], gaining the cooperation of Grannvale and Augustria, restored the country and took back again the Verdane that his/her grandfather Batu built up. -->

#### `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: and his lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Verdane_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: No portrait or highlight. -->
聖戦の後､セリスは一軍を率いて遠征し
この国の治安を回復した｡
人々は､セリスが
ディアドラの子と知って歓喜した｡
ディアドラは
ヴェルダンの民にとって伝説の人､
いまや聖女と言われていた｡
ヴェルダンの民は
セリスの直接統治を願った｡
セリスも母が生まれ育ったこの国に
深い愛着を持っていた｡
ヴェルダンはグランベルに統合され､
以後､王国領ヴェルダンと呼ばれた｡
<!-- lit: After the Holy War Seliph led an army on an expedition and restored order in this country. The people rejoiced on learning that Seliph was Deirdre's child. Deirdre was for the Verdane people a person of legend, and was now called a holy woman. The Verdane people wished for Seliph's direct rule. Seliph too had a deep attachment to this country where his mother was born and raised. Verdane was merged into Grannvale, and thereafter was called the Royal Domain of Verdane. -->

- `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Silesse
<!-- direction: The camera pans northeast; **Silesse lights up**. -->

#### `EpilogueWorldMap/WorldMap_Silesse_Inherited`
<!-- box: world-map (240px, 2 rows) -->

長らく帝国の支配下にあったシレジアでは､
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}帰国した{unit1_name}が王位につき､
荒れ果てた国土の復興に力を注いでいた｡
<!-- lit: In Silesse, which had long been under the Empire's rule, [name₁], who had returned home, took the throne and was pouring effort into the restoration of the ruined land. -->
<!-- note: The close of the script, after the pieces. -->
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHermina}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}美しい大地と､平和を愛する人々｡
レヴィンがその命をかけて守ろうとした
シレジア王国は､ここにようやく､
完成されようとしていた｡
<!-- lit: A beautiful land and a people who love peace. The Kingdom of Silesse, which Lewyn tried to protect by staking his life, was here at last about to be completed. -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: that lover, [name₁], -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}王女{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: Princess [name₁], -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawk`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- direction: Both portraits then fade out. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}風の魔道士{unit1_name}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawkLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: The wind mage [name₁] -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawkLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: that one's lover [name₁] -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_FeeHermina`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}天馬騎士{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: The Pegasus Knight [name₁], -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_End`
<!-- box: world-map (240px, 2 rows) -->

{font_0}たちの､
希望に満ちた笑顔があった｡
<!-- lit: there were smiling faces of them and the others, full of hope. -->

#### `EpilogueWorldMap/WorldMap_Silesse_NoInheritors`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: No portrait. -->
長らく帝国の支配下にあったシレジアでは
{wm_highlight WMH_Silesse}住民による蜂起が相次ぎ､
聖戦の勝利の後
ようやく王国全土が解放された｡
だが､すでに王位を継ぐ者はなく､
人々はセリス王に
グランベルへの統合を願い出た｡
美しい大地と､平和を愛する人々｡
セリスは､父が愛したシレジアを愛し､
荒れ果てた国土の復興に全力をつくした｡
{wm_clear_highlight}{pause 10}{font_0}それは､
父と運命を共にしたレヴィン王子と､
そして､彼の遺志を継ぐべく､
この世界へとどまった
異国の戦士､フォルセティへの､
せめてものつぐないであったのだろうか
<!-- lit: In Silesse, long under the Empire's rule, uprisings by the residents followed one after another, and after the Holy War's victory the whole kingdom was at last liberated. But there was already no one to inherit the throne, and the people petitioned King Seliph for merger with Grannvale. A beautiful land and a people who love peace. Seliph loved the Silesse his father loved, and exerted all his strength on the restoration of the ruined land. Was that, perhaps, the least of amends toward Prince Lewyn, who shared his father's fate, and toward Forseti, a warrior from a foreign land who stayed in this world to carry on Lewyn's will? -->

- `EpilogueWorldMap/WorldMap_Silesse_Piece_Start`: {font_0}そのかたわらには､
<!-- lit: At his side, -->

- `EpilogueWorldMap/WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Grannvale
<!-- direction: The camera pans south to Grannvale. -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Start`
<!-- box: world-map (240px, 2 rows) -->

<!-- note: The opening of the list. -->
{font_0}そしてグランベルには{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
<!-- lit: And in Grannvale -->
{font_0}が､それぞれ戻り
<!-- lit: ...each returned, -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヴェルトマーに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Velthomer, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelSonLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: This formula is the same in every "…RulersLover" piece below. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelChildren`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}フリージに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Frisia, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Arthur's sister (Tine/Linda). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}エッダに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Edda, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Claude's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ドズルに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Dozel, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Lex's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iuchar`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハン{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Iuchar -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iucharba`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハルヴァ{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbaLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Iucharba -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharbaLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Ruler`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ユングヴィに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Yngvi, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersSister`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Febal's sister (Patty). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lester`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Name written directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}レスター{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLesterLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: Lester -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_LesterLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lana`
<!-- box: world-map (240px, 2 rows) -->

{nl}
<!-- note: Name directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､ラナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: And then Lana -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_Oifey`
<!-- box: world-map (240px, 2 rows) -->

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}シアルフィに聖騎士オイフェ{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeyLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: In Chalphy, the Holy Knight Oifey -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_OifeyLover`
<!-- box: world-map (240px, 2 rows) -->

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: and his lover, [name₁] -->

#### `EpilogueWorldMap/WorldMapGrannvale`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

<!-- direction: Belhalla is marked; then Seliph's portrait fades in and **Grannvale lights up**. -->
{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}グランベル王国のバーハラ王朝には､
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}セリス皇子が国民の圧倒的な支持によって
{wm_highlight WMH_Grannvale}国王として正式に迎えられた｡
王となったセリスは国の復興と
{wm_clear_highlight}大陸の平和に力を注ぎ
差別や支配のない､
豊かな世界の実現をめざした｡
<!-- lit: In the Belhalla dynasty of the Kingdom of Grannvale, Prince Seliph was formally welcomed as king by the overwhelming support of the citizens. Seliph, who had become king, poured his strength into the restoration of the country and the peace of the continent, and aimed at the realization of a rich world without discrimination or domination. -->
<!-- note: The last text of the sequence. -->
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}のちの人は言う
ユグドラルの歴史に聖王ありき
その名はセリス･･･と
<!-- lit: Later people say: in the history of Yggdrasil there was a holy king, and his name was Seliph. -->
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_PrepareQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}そして､そのかたわらには､
<!-- lit: And at his side, -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_SoloQueen`
<!-- box: world-map (240px, 2 rows) -->

{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿があった｡
<!-- lit: there was the figure of Queen [name₁], always smiling as if nestling close. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_QueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Both portraits then fade out. -->
{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿と
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}皇女ユリアの姿があった｡
<!-- lit: there was the figure of Queen [name₁], always smiling as if nestling close, and the figure of Princess Julia, who watched over Seliph with a gentle gaze. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_NoQueenAndJulia`
<!-- box: world-map (240px, 2 rows) -->

<!-- direction: Julia's portrait fades out after a pause. -->
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}皇女ユリアの姿があった｡
<!-- lit: there was the figure of Princess Julia, who watched over Seliph with a gentle gaze. -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMapIsaach`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapNewThracia`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapSilesse`
<!-- box: WM_DIALOGUE (240px, 2 rows) -->

{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

## The Credits and the Play Record
<!-- trigger: After the world map: the full credits (rank A), the play record and ranking -->

#### `Epilogue/Credits8DC964`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Credits -->
{font_0}･･･かくして
二十年にもおよぶ長く苦しい戦いは､
ようやく終わりを告げた
{nl}
そして世界は･･･
<!-- lit: ...Thus, / the long, bitter war spanning twenty years / at last announced its end. / / And the world... -->

#### `Epilogue/Credits8DC9A6`
<!-- box: map/default (224px, 3 rows) -->

{nl}
{nl}
{nl}
{nl}
<!-- speaker: Credits -->
人の悲しみがわかる優しさと
{nl}
{nl}
{pause 60}人の悲しみを救える勇気と
{nl}
{nl}
{pause 60}人の悲しみに打ち勝つ力を
<!-- lit: Gentleness that understands people's sorrow, / courage that can save people's sorrow, / and strength to overcome people's sorrow. -->
{nl}
{nl}
{pause 60}
{nl}
{nl}
{nl}

#### `Epilogue/Credits8DC9FF`
<!-- box: map/default (224px, 3 rows) -->

{nl}
{nl}
{font_0}　
<!-- speaker: Credits -->
序　章　　聖騎士誕生　　　　
{asmc rlASMCRecordTurnsPrologue}　　　　　　　{number1}ターン
第一章　　精霊の森の少女　　
{asmc rlASMCRecordTurnsChapter1}　　　　　　　{number1}ターン
第二章　　アグストリアの動乱
{asmc rlASMCRecordTurnsChapter2}　　　　　　　{number1}ターン
第三章　　獅子王エルトシャン
{asmc rlASMCRecordTurnsChapter3}　　　　　　　{number1}ターン
第四章　　空に舞う　　　　　
{asmc rlASMCRecordTurnsChapter4}　　　　　　　{number1}ターン
第五章　　運命の扉　　　　　
{asmc rlASMCRecordTurnsChapter5}　　　　　　　{number1}ターン
第六章　　光をつぐもの　　　
{asmc rlASMCRecordTurnsChapter6}　　　　　　　{number1}ターン
第七章　　砂漠をこえて　　　
{asmc rlASMCRecordTurnsChapter7}　　　　　　　{number1}ターン
第八章　　トラキアの竜騎士　
{asmc rlASMCRecordTurnsChapter8}　　　　　　　{number1}ターン
第九章　　誰がために　　　　
{asmc rlASMCRecordTurnsChapter9}　　　　　　　{number1}ターン
第十章　　光と闇と　　　　　
{asmc rlASMCRecordTurnsChapter10}　　　　　　　{number1}ターン
終¼⅛章　　最後の聖戦　　　　
{asmc rlASMCRecordTurnsFinal}　　　　　　　{number1}ターン
{nl}
合計{asmc rlASMCRecordTurnsTotal}　½{number1}ターン
<!-- lit: Prologue: Birth of the Holy Knight / turns / Chapter 1: Girl of the Spirit Forest / turns / Chapter 2: Disturbance in Augustria / turns / Chapter 3: Lion King Eldigan / turns / Chapter 4: Dancing in the Sky / turns / Chapter 5: Door of Destiny / turns / Chapter 6: Inheritors of Light / turns / Chapter 7: Crossing the Desert / turns / Chapter 8: Dragon Knights of Thracia / turns / Chapter 9: For Whose Sake / turns / Chapter 10: Light and Darkness / turns / Final Chapter: The Last Holy War / turns / Total: turns -->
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

#### `Epilogue/Credits8DC9FE`
<!-- box: map/default (224px, 3 rows) -->

#### `Epilogue/Credits8DCC24`
<!-- box: map/default (224px, 3 rows) -->

{font_0}　{unit1_name}
<!-- speaker: Credits -->
　　　{number1}勝　{number2}敗
<!-- lit: wins / losses -->
{nl}

- `Epilogue/Credits8DCC39`: ¼{font_0}
<!-- lit: [1/4-width space] -->

- `Epilogue/Credits8DCC3D`: ¼¼{font_0}
<!-- lit: [two 1/4-width spaces] -->

- `Epilogue/Credits8DCC42`: ¼{font_0}
<!-- lit: [1/4-width space] -->

- `Epilogue/Credits8DCC46`: ½¼¼{font_0}
<!-- lit: [1/2 + two 1/4-width spaces] -->

- `Epilogue/Credits8DCC4C`: ½¼¼　{font_0}
<!-- lit: [1/2 + two 1/4-width spaces + full-width space] -->

- `Epilogue/Credits8DCC54`: ½¼¼　　{font_0}
<!-- lit: [1/2 + two 1/4-width spaces + two full-width spaces] -->

#### `Epilogue/Credits8DCC5D`
<!-- box: map/default (224px, 3 rows) -->

{side $01}{clear}

{font_0}　　　{unit1_name}
{pause 90}\
<!-- lit: [Unit 1's name] -->

#### `Epilogue/Credits8DCC6B`
<!-- box: map/default (224px, 3 rows) -->

{side $01}{clear}

{font_0}　　　{unit1_name}
<!-- speaker: Credits -->
　　　セリスと共に国々の復興をたすけた
<!-- lit: Together with Seliph, [they] aided the reconstruction of the countries. -->
{pause 90}\

#### `Epilogue/Credits8DCC94`
<!-- box: map/default (224px, 3 rows) -->

{side $01}{clear}

{font_0}　　　{unit1_name}
<!-- speaker: Credits -->
　　　たのしく暮らした
<!-- lit: Lived happily. -->
{pause 90}\

## Engine Helpers
<!-- trigger: Not text: scripts the engine calls to keep its place -->

#### `Epilogue/PullDialogueStack`
<!-- box: map/default (224px, 3 rows) -->

{scroll_all}

{stack_eof}
{no_eof}

- `EpilogueWorldMap/WorldMap_WaitFrame`: {pause 1}

## Unused
<!-- trigger: Not played -->

#### `Epilogue/Piece_Asaello_DaisyDead_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: {unit1_name}, you, honestly... / well, whatever / Even you is better than not having anyone, after all -->

#### `Epilogue/Piece_Deimne_MuirneAlive_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ディムナ､イザークへ帰るの？
<!-- lit: Deimne, are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ああ､俺の国だから･･･
<!-- lit: Yeah, because it's my country... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ふーん､そうなんだ･･･
<!-- lit: Hmm, so that's how it is... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
俺と一緒に来てほしい
<!-- lit: {unit1_name}, I have a favor to ask / I want you to come together with me -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}うん･･･
<!-- lit: Yeah... -->
{pause 96}\

#### `Epilogue/Piece_Deimne_MuirneDead_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ディムナ､イザークへ帰るの？
<!-- lit: Deimne, are you returning to Isaach? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ああ､俺の国だから･･･
<!-- lit: Yeah, because it's my country... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ふーん､そうなんだ･･･
<!-- lit: Hmm, so that's how it is... -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
俺と一緒に来てほしい
<!-- lit: {unit1_name}, I have a favor to ask / I want you to come together with me -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}もしか⅛して､マナの代わり？
<!-- lit: By any chance, as a replacement for Mana? -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！
俺はきみが･･･
<!-- lit: That's wrong! / I, you... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ごめん､わかってる
私も行くわ､イザークへ
<!-- lit: Sorry, I know / I'm going too, to Isaach -->
{pause 96}\

#### `Epilogue/Piece_Diarmuid_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{scroll}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドと共にまいります
<!-- lit: Lord Seliph / I too will go together with Diarmuid -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: {unit1_name} [is]? / Ah, so that's how it was / I didn't know, congratulations -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい･･･ありがとうございます
でも､少し恥ずか⅛しいな
<!-- lit: Yes... thank you / But, it's a little embarrassing -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}デルムッドはいいヤツさ
どうか､幸せにね
<!-- lit: Diarmuid is a good guy / Please, be happy, okay -->
<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい､セリス様も･･･
<!-- lit: Yes, Lord Seliph too... -->
{pause 96}\

#### `Epilogue/Piece_Leif_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまわれるのですか
<!-- lit: Prince Leif, are you going away -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: {unit1_name}, you'll come together with me, won't you -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}え？　よいのですか！？
<!-- lit: Huh? Is it all right!? -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: Of course, I want you to help me / I need your strength -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}は､はい！！
<!-- lit: Y-yes!! -->
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanAlive_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそうね､
国に戻れるのがそんなにいいの
<!-- lit: {unit2_name}, you look happy, / is being able to return to your country that good -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}､あたりまえさ
自分の育った国だもの
<!-- lit: {unit1_name}, of course / Because it's the country I grew up in, after all -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}そう･･･私よりも？
<!-- lit: Is that so... more than me? -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}え･･･？
<!-- lit: Huh...? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ね､{unit2_name}､
私も､いっしょに行っていい？
<!-- lit: Hey, {unit2_name}, / may I too go together with you? -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}イザークに？　きみが？
一緒に来てくれると言うのか？
<!-- lit: To Isaach? You? / Are you saying you'll come together with me? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}うん･･･
<!-- lit: Yeah... -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}､ありがとう
<!-- lit: {unit1_name}, thank you -->
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanDead_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: {unit2_name}, you look sad... / Lord Shannan, / you still cannot forget him, can you -->

<!-- speaker: Scathach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: That's impossible / That person was just like a father to us brother and sister, / how could I forget him -->

<!-- speaker: Lover -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: Is that so... even if I am by your side, no good? -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
いっしょに来てくれるのか？
<!-- lit: Huh? ...{unit1_name}, / will you come together with me? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: Yes, if {unit2_name} is okay with it... -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: {unit1_name}... -->
{pause 96}\

#### `Epilogue/Piece_Seliph_JuliaAlive_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{scroll}

<!-- speaker: Julia -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}様､
セリス兄様を助けてあげてね
<!-- lit: Lady {unit1_name}, / please help Brother Seliph, okay -->
<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい､喜んで！
でも､ユリア様は･･･
<!-- lit: Yes, gladly! / But, Lady Julia is... -->
{pause 96}{left}{scroll_all}

<!-- speaker: Julia -->
{font_0}わたしは･･･､
シグルド様へのつぐないをします
{pause 96}{scroll}

それが､ディアドラ母様の､
願いだったから･･･
<!-- lit: I..., / will make atonement toward Lord Sigurd / Because that was Mother Deirdre's / wish... -->
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaDead_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{scroll}

<!-- speaker: Lover -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいのです
<!-- lit: Lord Seliph, if I too can be of service / I will do anything at all / I cannot take Lady Julia's place, though / I want to become Lord Seliph's strength -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう､{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: Thank you, {unit1_name} / Right now, only you are the support of my heart -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Piece_Shannan_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

<!-- speaker: Lover -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様ったら､
まるで弟にでも話してるみたい
セリス様はグランベル王なのにね\
<!-- lit: Honestly, Lord Shannan, / it's just like you're talking to a younger brother or something / Even though Lord Seliph is King of Grannvale, you know -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: {unit1_name}, huh..., that's right / From now on I must call him King Seliph / Or else / would it be better to say His Majesty the King or something -->
{pause 96}{scroll}

<!-- speaker: Lover -->
{left}{font_0}あ､シャナン様ったら､怒ってる
そうか､離ればなれになるのが辛いんだ
{pause 96}{scroll}

ごめんなさい､
やなこといっちゃって･･･
<!-- lit: Ah, Lord Shannan, you're angry / I see, being separated is painful for you / I'm sorry, / for saying something unpleasant... -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: Hmph, it's fine / I can't tell a lie to you -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}シャナン様･･･
<!-- lit: Lord Shannan... -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Piece_Tristan_WithLover_Unused`
<!-- box: map/default (224px, 3 rows) -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: {unit1_name}, / you too should go together with Tristan / Separating the two of you is something I cannot do -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}え？　セリス様､
ごぞんじだったのですか
<!-- lit: Huh? Lord Seliph, / did you know? -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}それは二人を見ていればわかるさ
幸せにね､{unit1_name}\
<!-- lit: That, if one watches the two of you, one can tell / Be happy, {unit1_name} -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい！　ありがとうございます
<!-- lit: Yes! Thank you very much -->
{pause 96}\
