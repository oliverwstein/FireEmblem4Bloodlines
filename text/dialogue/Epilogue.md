# Epilogue

<!-- folder: Epilogue -->

## The Throne Room: Belhalla
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Belhalla`: {asmc rlASMCSetBelhallaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Seliph
<!-- trigger: Seliph is alive at the end; the variant by who else lives and whom Seliph married -->

#### `Epilogue/Seliph_JuliaDead`
<!-- direction: Variant: Julia dead -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}

#### `Epilogue/Piece_Seliph_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right OldLewyn
<!-- direction: Seliph on the left, Old Lewyn on the right. -->
{font_0}セリスよ､よくやった
よく苦しみにたえてここまで来たな
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** レヴィン､戦いは勝利に終わったけど
世界は荒れ果ててしまった
私達はこれからどうすればいいのだろう\
<!-- lit: TODO -->
**OldLewyn:** {pause 32}荒れ果てた国々を立て直すためには
すべての人が力を合わせて
苦労をわかちあわねばならない{pause 96}{scroll_all}

そのためにはリーダーが必要だ
聖戦士の血を引く者は､
それぞれの国に戻り王となる{pause 96}{scroll}

そして､みなで協力しあい
だれもが幸せになれる
新しい世界を築くのだ{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** 新しい世界･･･
<!-- lit: TODO -->
**OldLewyn:** {pause 32}{font_0}そうだ､そしてセリスよ､
おまえはこのグランベルの王となるのだ
{pause 96}{scroll_all}

おまえには､グランベル王として
この世界のすべてをみちびく
責任があるのだぞ{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** 私がグランベルの王に！？
<!-- lit: TODO -->

#### `Epilogue/Piece_Seliph_JuliaDead`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}そうだ
グランベル王家の血を受け継ぐ者は､
もはや､おまえとユリアだけしかいない{pause 96}{scroll_all}

だがそのユリアは戦いの中に消えた
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ユリア･･･守ると約束したのに･･･
私の責任だ･･･
<!-- lit: TODO -->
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
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}はい･･･
わか⅛りました､レヴィン王
{pause 96}{scroll}

ユリアにつぐなうためにも
この力の限り､やってみます
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Seliph_JuliaDead_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaDead}{asmc rlASMCEpilogueSeliphLoverCallJuliaDead}
<!-- direction: Variant: Julia dead, married -->

#### `Epilogue/Seliph_JuliaAlive`
<!-- direction: Variant: Julia alive -->

{set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{scroll}

{close_box}{unload_portrait}{pause 32}\
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaAlive`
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
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}はい･･･
わか⅛りました､レヴィン王
<!-- direction: Loads on the left. -->
この力の限り､やってみます\
<!-- lit: TODO -->

<!-- speaker: Old Lewyn -->
{right}{pause 32}{font_0}ユリア､
<!-- lit: TODO -->
{pause 96}{scroll_all}

{left}{close_box}{unload_portrait}
@left JuliaHand
{right}おまえもいいな？
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Julia -->
**JuliaHand:** {font_0}はい､わたしも
セリス様･･･
いえ､にいさまをお助けしたい{pause 96}{scroll}

たとえどんなに辛くても
わたしは逃げたりしません･･･
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Seliph_JuliaAlive_WithLover`: {set_text dialogueEpilogue_Piece_Seliph_Start}{set_text dialogueEpilogue_Piece_Seliph_JuliaAlive}{asmc rlASMCEpilogueSeliphLoverCallJuliaAlive}
<!-- direction: Variant: Julia alive, married -->

#### `Epilogue/Lover_Seliph_JuliaAlive_All`
<!-- direction: The spouse's reply: Julia alive, any spouse -->

{scroll}

<!-- direction: Seliph's lover enters on right (Julia alive). -->
<!-- speaker: Julia -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}様､
セリス兄様をたすけてあげてね
<!-- lit: TODO -->
<!-- speaker: Seliph's Lover -->
{right}{pause 32}{font_0}はい､喜んで！
でも､ユリア様は･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Julia -->
{font_0}わたしは･･･､
シグルド様へのつぐないをします
{pause 96}{scroll}

それが､ディアドラ母様の､
願いだったから･･･
<!-- lit: TODO -->
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Lover_Seliph_JuliaDead_Noble`
<!-- direction: The spouse's reply: Julia dead, a noble-spoken spouse -->

{scroll}

<!-- direction: Seliph's noble lover enters on right (Julia dead). -->
<!-- speaker: Lover (noble) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいのです
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: TODO -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Lover_Seliph_JuliaDead_Peppy`
<!-- direction: The spouse's reply: Julia dead, a spirited spouse -->

{scroll}

<!-- direction: Seliph's peppy lover enters on right (Julia dead). -->
<!-- speaker: Lover (peppy) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいの
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: TODO -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

### Belhalla: The End

#### `Epilogue/BelhallaEnd`
<!-- speaker: Lewyn -->

{scroll}

{right}{pause 32}{font_0}そろそろ､みんなが戦地から
戻る頃だな
{pause 96}{scroll}

セリス､おまえの王としての初仕事だ
みんなにねぎらいの言葉をかけてやれ
{pause 96}\

<!-- lit: TODO -->

## The Throne Room: Isaach
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Isaach`: {asmc rlASMCSetIsaachEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Shannan
<!-- trigger: Shannan is alive at the end; the variant by who else lives and whom Shannan married -->

#### `Epilogue/Shannan`

{set_text dialogueEpilogue_Piece_Shannan_Start}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Piece_Shannan_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Shannan
<!-- direction: Seliph on the left, Shannan on the right. -->
{font_0}セリスよ､私は国へ帰る
イザークの民が待っているからな
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}シャナン､あなたには
なんと礼を言えばよいのかわからない
{pause 96}{scroll}

ずっと私を守り続けてくれた
感謝しています
<!-- lit: TODO -->
**Shannan:** {pause 32}私はおまえの父､
シグルド公に助けられ､
ディアドラ様にかわいがっていただいた{pause 96}{scroll_all}

しか⅛し､私の過ちで､
ディアドラ様を失ってしまった
その日のことは今でも忘れられない{pause 96}{scroll}

セリスよ､
わびねばならないのは私の方だ
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}いえ､あなたと
イザークの人達のおかげで
私は生きてこられたのです{pause 96}{scroll}

イザークは私のふるさと､
決して､忘れたりはしません
<!-- lit: TODO -->
**Shannan:** {pause 32}{font_0}その言葉をきけば､
イザークの者達も喜ぶだろう
<!-- lit: TODO -->
{pause 96}{scroll_all}

#### `Epilogue/Piece_Shannan_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{left}{font_0}シャナン､私はあなたを兄と思っている
どうかいつまでも忘れないでいてほしい
<!-- lit: TODO -->
<!-- speaker: Shannan -->
{right}{pause 32}私はセリス王に剣をささげた
私は生涯､忘れはしない･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Shannan_WithLover`
<!-- direction: Variant: married -->

{set_text dialogueEpilogue_Piece_Shannan_Start}{asmc rlASMCEpilogueShannanLoverCall}{set_text dialogueEpilogue_Piece_Shannan_End}

#### `Epilogue/Lover_Shannan_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

<!-- speaker: Lover (noble) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様は､
まるで弟にでも話してるみたい
セリス様はグランベル王なのですよ\
<!-- lit: TODO -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lover (noble) -->
{left}{font_0}ごめんなさい･･･
シャナン様はセリス様と
離ればなれになるのが辛いのですね{pause 96}{scroll}

すみません､
いやなことをいってしまって･･･
<!-- lit: TODO -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}シャナン様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Lover_Shannan_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

<!-- speaker: Lover (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様ったら､
まるで弟にでも話してるみたい
セリス様はグランベル王なのにね\
<!-- lit: TODO -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lover (peppy) -->
{left}{font_0}あ､シャナン様ったら､怒ってる
そうか､離ればなれになるのが辛いんだ
{pause 96}{scroll}

ごめんなさい､
やなこといっちゃって･･･
<!-- lit: TODO -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}シャナン様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

### Scathach
<!-- trigger: Scathach is alive at the end; the variant by who else lives and whom Scathach married -->

#### `Epilogue/Scathach_ShannanDead`
<!-- direction: Variant: Shannan dead -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanDead}

#### `Epilogue/Piece_Scathach_ShannanDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Scathach
<!-- direction: Seliph on the left, Scathach on the right. -->
{font_0}セリス様､私は国へ戻ります
亡くなられたシャナン王に代わり
私がイザーク国を守らねばなりません{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうだね､スカサハ
シャナン王亡き今となっては
イザーク王家にはきみしかいない{pause 96}{scroll}

どうかイザークの人々を頼む
<!-- lit: TODO -->
**Scathach:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Scathach_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}
<!-- direction: Variant: Shannan dead, married -->

#### `Epilogue/Scathach_ShannanAlive`
<!-- direction: Variant: Shannan alive -->

{set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}

#### `Epilogue/Piece_Scathach_ShannanAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Scathach
<!-- direction: Seliph on the left, Scathach on the right. -->
{font_0}セリス様､私も王とともに国へ戻ります
シャナン様をお助けして､
イザーク国を再建したいのです{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうだね､スカサハ
シャナン王にはきみが必要だ
{pause 96}{scroll}

亡くなったきみの母上､
アイラ様のためにも
イザークの人々を助けてほしい\
<!-- lit: TODO -->
**Scathach:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Scathach_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Scathach_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}
<!-- direction: Variant: Shannan alive, married -->

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_All`
<!-- direction: The spouse's reply: Shannan alive, any spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそうね､
国に戻れるのがそんなにいいの
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}､あたりまえさ
自分の育った国だもの
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}そう･･･私よりも？
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}ね､{unit2_name}､
私も､いっしょに行っていい？
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}イザークに？　きみが？
一緒に来てくれると言うのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}うん･･･
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}､ありがとう
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanAlive_MuirneLana`
<!-- direction: The spouse's reply: Shannan alive, Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそう､
でもきもちはわかるわ
やっと国に帰れるんだものね\
<!-- lit: TODO -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}ああ､{unit1_name}だってそうだろ
イザークは俺達が育った国だからな
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}ええ･･･
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{unit1_name}{font_0}は一緒に帰ってくれるだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}うん･･･そのつもりだけど
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}よかった､それをきいて安心したよ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_JeanneNanna`
<!-- direction: The spouse's reply: Shannan dead, Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は悲しそうね･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: TODO -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
本気なのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: TODO -->
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Noble`
<!-- direction: The spouse's reply: Shannan dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: TODO -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (noble) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
本気なのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: TODO -->
{right}{pause 96}\

#### `Epilogue/Lover_DalvinScathach_ShannanDead_Peppy`
<!-- direction: The spouse's reply: Shannan dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないの\
<!-- lit: TODO -->

<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (peppy) -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: TODO -->
<!-- speaker: Dalvin / Scáthach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
いっしょに来てくれるのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うん､{unit2_name}がいいのなら･･･
<!-- lit: TODO -->
{pause 96}\

### Dalvin
<!-- trigger: Dalvin is alive at the end; the variant by who else lives and whom Dalvin married -->

#### `Epilogue/Dalvin_ShannanDead`
<!-- direction: Variant: Shannan dead -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}

#### `Epilogue/Piece_Dalvin_ShannanDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Dalvin
<!-- direction: Seliph on the left, Dalvin on the right. -->
{font_0}セリス様､私は国へ戻ります
{pause 96}{scroll}

亡くなられたシャナン王に代わり､
われらがイザーク国を
守らねばなりません{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうだね､ロドルバン
シャナン王は亡くなり､
イザーク王家の血は絶えてしまった{pause 96}{scroll}

私もできるだけのことはするが､
それまではきみたちが
イザークを守るんだ\
<!-- lit: TODO -->
**Dalvin:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Dalvin_ShannanDead_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanDead}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanDead}
<!-- direction: Variant: Shannan dead, married -->

#### `Epilogue/Dalvin_ShannanAlive`
<!-- direction: Variant: Shannan alive -->

{set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}

#### `Epilogue/Piece_Dalvin_ShannanAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Dalvin
<!-- direction: Seliph on the left, Dalvin on the right. -->
{font_0}セリス様､私も王とともに国へ戻ります
シャナン様をお助けして､
イザーク国を再建したいのです{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうだね､ロドルバン
シャナン王にはきみが必要だ
{pause 96}{scroll}

力を合わせて
イザークの人々を助けてほしい
<!-- lit: TODO -->
**Dalvin:** {pause 32}{font_0}はい､この命にかけても！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Dalvin_ShannanAlive_WithLover`: {set_text dialogueEpilogue_Piece_Dalvin_ShannanAlive}{asmc rlASMCEpilogueScathachDalvinLoverCallShannanAlive}
<!-- direction: Variant: Shannan alive, married -->

### Larcei
<!-- trigger: Larcei is alive at the end; the variant by who else lives and whom Larcei married -->

#### `Epilogue/Larcei_ShannanDead`
<!-- direction: Variant: Shannan dead -->

@left Seliph
@right Larcei
{font_0}セリス様､私は国へ戻ります
亡くなられたシャナン王に代わり
私がイザーク国を守ります{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうだね､ラクチェ
イザーク王家に残ったのは
きみだけになってしまった{pause 96}{scroll}

イザークの人々にとっては
きみだけが頼りなんだ
どうか彼らを守ってほしい\
<!-- lit: TODO -->
**Larcei:** {pause 32}{font_0}はい､セリス様､この命にかけても！
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Piece_CreidneLarcei_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{unit2_name}{font_0}･･･
いつの日か､また会えると信じている
どうか元気で･･･{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/CreidneLarcei_LoverDead`
<!-- direction: Variant: spouse dead -->

@left Seliph
<!-- speaker: Creidne / Larcei -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も国に帰ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit1_name}{font_0}はかわいそうなことをした
許してほしい
<!-- lit: TODO -->
<!-- speaker: Creidne / Larcei -->
{right}{pause 15}{font_0}いえ､それは私の罪です
彼を守れなかった･･･私は生涯､
彼を忘れることはできません･･･{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Larcei_ShannanAlive_ScathachDead`
<!-- direction: Variant: Shannan alive, Scathach dead -->

@left Seliph
@right Larcei
{font_0}セリス様､私も王と一緒に国に帰ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}さみしいだろうが､がんばってほしい
スカサハのことは･･･
<!-- lit: TODO -->
**Larcei:** {pause 32}{font_0}いえ､わかっています
私は･･･兄を誇りに思います･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/CreidneLarcei_ShannanAlive_BrotherAlive`
<!-- direction: Variant: Shannan alive, Brother alive -->

@left Seliph
<!-- speaker: Creidne / Larcei -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も兄とともに国に帰ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {set_text dialogueEpilogue_Piece_CreidneLarcei_End}

### Creidne
<!-- trigger: Creidne is alive at the end; the variant by who else lives and whom Creidne married -->

#### `Epilogue/Creidne_LoverDead`
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_CreidneLarcei_LoverDead}

#### `Epilogue/Creidne_ShannanAlive_DalvinDead`
<!-- direction: Variant: Shannan alive, Dalvin dead -->

@left Seliph
@right Creidne
{font_0}セリス様､私も王と一緒に国に帰ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ロドルバンはかわいそうなことをした
許してほしい
<!-- lit: TODO -->
**Creidne:** {pause 32}{font_0}いえ､兄は本望だったと思います
私は･･･兄を誇りに思います･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{set_text dialogueEpilogue_Piece_CreidneLarcei_End}

#### `Epilogue/Creidne_ShannanAlive_DalvinAlive`
<!-- direction: Variant: Shannan alive, Dalvin alive -->

{set_text dialogueEpilogue_CreidneLarcei_ShannanAlive_BrotherAlive}

### Deimne
<!-- trigger: Deimne is alive at the end; the variant by who else lives and whom Deimne married -->

#### `Epilogue/Deimne_MuirneDead`
<!-- direction: Variant: Muirne dead -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneDead}

#### `Epilogue/Piece_Deimne_MuirneDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Deimne
<!-- direction: Seliph on the left, Deimne on the right. -->
{font_0}セリス様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ディムナ､きみもイザークへ･･･
<!-- lit: TODO -->
**Deimne:** {pause 32}{font_0}はい､いろ⅛いろとお世話になりました
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}マナのことはすまなかった
許してほしい･･･
<!-- lit: TODO -->
**Deimne:** {pause 32}{font_0}それは･･･私の責任です
マナは､セリス様を･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､わかってる
ディムナ､また会おう
いつの日か､きっと･･･\
<!-- lit: TODO -->
**Deimne:** {pause 32}{font_0}はい！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Deimne_MuirneDead_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneDead}{asmc rlASMCEpilogueDeimneLoverCallMuirneDead}
<!-- direction: Variant: Muirne dead, married -->

#### `Epilogue/Deimne_MuirneAlive`
<!-- direction: Variant: Muirne alive -->

{set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}

#### `Epilogue/Piece_Deimne_MuirneAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Deimne
<!-- direction: Seliph on the left, Deimne on the right. -->
{font_0}セリス様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ディムナ､きみもイザークへ･･･
<!-- lit: TODO -->
**Deimne:** {pause 32}{font_0}はい､いろ⅛いろとお世話になりました
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}いや､私こそ感謝してる
ありがとう
<!-- lit: TODO -->
**Deimne:** {pause 32}{font_0}セリス様､どうかお元気で！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Deimne_MuirneAlive_WithLover`: {set_text dialogueEpilogue_Piece_Deimne_MuirneAlive}{asmc rlASMCEpilogueDeimneLoverCallMuirneAlive}
<!-- direction: Variant: Muirne alive, married -->

#### `Epilogue/Lover_Deimne_MuirneAlive_All`
<!-- direction: The spouse's reply: Muirne alive, any spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}ふーん､そうなの･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (all) -->
{font_0}えっ､いいの！？
私も連れていってくれるの
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん！　きみさえよければ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneAlive_CreidneLarcei`
<!-- direction: The spouse's reply: Muirne alive, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}はイザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだけど{unit1_name}は？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
私は･･･どうするかな･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}･･･ぼくは{unit1_name}と一緒に帰りたい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}どうして？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}もちろん､きみが好きだから！！
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なに､ばかな事を言ってるのよ！
でも､まあいいわ
一緒にかえってあげる{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_Deimne_MuirneAlive_LindaTine`
<!-- direction: The spouse's reply: Muirne alive, Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}ふーん､そうなの･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}えっ､いいの！？
私も連れていってくれるの･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん！　きみさえよければ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_CreidneLarcei`
<!-- direction: The spouse's reply: Muirne dead, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}はイザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだけど{unit1_name}は？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
私は･･･どうするかな･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}･･･ぼくは{unit1_name}と一緒に帰りたい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　きみが好きだから！！
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なに､ばかな事を言ってるのよ！
でも､まあいいわ
一緒に帰ってあげる{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_Deimne_MuirneDead_Noble`
<!-- direction: The spouse's reply: Muirne dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ふーん､そうなの･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　ぼくはきみが･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}ごめんなさい､わかってる
私も行くわ､イザークへ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Deimne_MuirneDead_Peppy`
<!-- direction: The spouse's reply: Muirne dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}うん､そのつもりだ･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}ふーん､そうなの･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
ぼくと一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}もしか⅛して､{child_sibling_name}の代わり？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！　ぼくはきみが･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}ごめん､わかってるの
私も行くわ､イザークへ
<!-- lit: TODO -->
{pause 96}\

### Muirne
<!-- trigger: Muirne is alive at the end; the variant by who else lives and whom Muirne married -->

#### `Epilogue/Muirne_LoverDead`
<!-- direction: Variant: spouse dead -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､ごめん
<!-- lit: TODO -->
**Muirne:** {pause 32}{font_0}え･･････？
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{unit1_name}{font_0}を死なせてしまって･･･
でも彼は､きっときみを見守っている
だから､元気を出して\
<!-- lit: TODO -->
**Muirne:** {pause 32}{font_0}はい､セリス様･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Muirne_DeimneDead`
<!-- direction: Variant: Deimne dead -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､きみまで･･･
<!-- lit: TODO -->
**Muirne:** {pause 32}私にはイザークしか
帰れるところがありません
さみしいけど､しかたないもの{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}マナ､ごめん･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Muirne_DeimneAlive`
<!-- direction: Variant: Deimne alive -->

@left Seliph
@right Muirne
<!-- direction: Seliph on the left, Muirne on the right. -->
{font_0}セリス様､
いろ⅛いろとお世話になりました
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･､きみまで･･･
<!-- lit: TODO -->
**Muirne:** {pause 32}私にはイザークしか
帰れるところがないもの
{pause 96}{scroll_all}

ディムナ兄さんと一緒に
イザークの復興を助けます
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}マナ･･･
<!-- lit: TODO -->
{pause 96}\

### Isaach: The End

#### `Epilogue/IsaachEnd_Multiple`
<!-- direction: Variant: Multiple -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{font_0}イザークの者達よ､{set_text dialogueEpilogue_Piece_IsaachEnd_End}
<!-- lit: TODO -->

#### `Epilogue/Piece_IsaachEnd_Start`
<!-- direction: Spliced into the ending above -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}では､別れの時だ
<!-- lit: TODO -->

#### `Epilogue/Piece_Region_Start`
<!-- direction: Spliced into the ending above -->

{scroll_all}

{left}{close_box}{unload_portrait}

#### `Epilogue/Piece_IsaachEnd_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
元気でくらせよ！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/IsaachEnd_Solo`
<!-- direction: Variant: Solo -->

{set_text dialogueEpilogue_Piece_IsaachEnd_Start}{set_text dialogueEpilogue_Piece_IsaachEnd_End}

## The Throne Room: New Thracia
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/NewThracia`: {asmc rlASMCSetNewThraciaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Leif
<!-- trigger: Leif is alive at the end; the variant by who else lives and whom Leif married -->

#### `Epilogue/Leif_AltenaDead`
<!-- direction: Variant: Altena dead -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}それは､わが姉､アルテナへの
せめてものつぐないです
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Piece_Leif_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Leif
<!-- direction: Seliph on the left, Leif on the right. -->
{font_0}セリス様､お世話になりました
私はレンスターに戻ります
{pause 96}{scroll}

戦火に焼かれたトラキア半島の国々を
再建したいのです
<!-- lit: TODO -->
{pause 96}{scroll}

#### `Epilogue/Piece_Leif_End`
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
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}はい､セリス様もどうかお元気で
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}かつて､わが父､シグルドと､
きみの父上､キュアン王子は
生死を分かち合った親友だった{pause 96}{scroll}

リーフ王子､
私たちもそうありたいと願っています
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}はい！　わたくしも！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Leif_AltenaDead_WithLover`
<!-- direction: Variant: Altena dead, married -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}それは､わが姉､アルテナへの
せめてものつぐないです
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaDead}\

#### `Epilogue/Leif_AltenaAlive`
<!-- direction: Variant: Altena alive -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}わが姉､アルテナも
そのことを望んでいます
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Leif_End}

#### `Epilogue/Leif_AltenaAlive_WithLover`
<!-- direction: Variant: Altena alive, married -->

<!-- speaker: Leif -->
{set_text dialogueEpilogue_Piece_Leif_Start}{font_0}わが姉､アルテナも
そのことを望んでいます
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Leif_End}{asmc rlASMCEpilogueLeifLoverCallAltenaAlive}\

#### `Epilogue/Lover_Leif_AltenaAlive_CreidneLarcei`
<!-- direction: The spouse's reply: Altena alive, Creidne or Larcei -->

{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまうのですか･･･
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}え？　私が行ってもよいのですか！？
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}は､はい･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Leif_AltenaDead_CreidneLarcei`
<!-- direction: The spouse's reply: Altena dead, Creidne or Larcei -->

{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまうのですか･･･
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}え？　私が行ってもよいのですか！？
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}亡くなった姉上に代わって
私をたすけてほしい
きみの力が必要なんだ{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Creidne / Larcei -->
{font_0}は､はい･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Leif_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまわれるのですか
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}え？　よいのですか！？
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}は､はい！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Leif_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ様､行っちゃうの
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}えっ？　あたしも行っていいの！？
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}わっ､リーフ様っ､うれしい！！
<!-- lit: TODO -->
{pause 96}\

### Altena
<!-- trigger: Altena is alive at the end; the variant by who else lives and whom Altena married -->

#### `Epilogue/Altena_LeifDead_ArionDead`
<!-- direction: Variant: Leif dead, Arion dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Altena_LeifDead}{font_0}アリオーンの事は･･･
<!-- lit: TODO -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それは･･･
もう･･･終わったことです･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Altena_LeifDead`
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
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
{pause 96}{scroll}

リーフ王子を失った今､
統一トラキア王国の運命は
あなたに委ねられている{pause 96}{scroll}

大変だとは思うが､
どうか､がんばってほしい
<!-- lit: TODO -->
**Altena:** {pause 32}{font_0}はい､セリス様もどうかお元気で
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Altena_LeifDead_ArionAlive`
<!-- direction: Variant: Leif dead, Arion alive -->

{set_text dialogueEpilogue_Piece_Altena_LeifDead}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

#### `Epilogue/Piece_Altena_ArionAlive`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{font_0}アリオーンも力になってくれればいいが･･･
<!-- lit: TODO -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それは･･･
今はまだ無理です
でも､いつか､時がたてば･･･{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Altena_LeifAlive_ArionDead`
<!-- direction: Variant: Leif alive, Arion dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{font_0}アリオーンの事は､残念でした･･･
あなたは､彼を愛していたのでしょう
<!-- lit: TODO -->
<!-- speaker: Altena -->
{right}{pause 32}{font_0}それはもう言わないで！
もう･･･終わったことです･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Altena_LeifAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Altena
<!-- direction: Seliph on the left, Altena on the right. -->
**Seliph:** {font_0}アルテナ王女･･･
あなたもトラキアへ･･･
<!-- lit: TODO -->
**Altena:** {pause 32}{font_0}はい､リーフ王を助けて､
トラキアの統一をなしとげてみます
{pause 96}{scroll_all}

それが､私を育ててくれた
トラバント王や､アリオーンへの､
せめてもの罪滅ぼしです{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** 

#### `Epilogue/Altena_LeifAlive_ArionAlive`
<!-- direction: Variant: Leif alive, Arion alive -->

{set_text dialogueEpilogue_Piece_Altena_LeifAlive}{set_text dialogueEpilogue_Piece_Altena_ArionAlive}

### Finn
<!-- trigger: Finn is alive at the end; the variant by who else lives and whom Finn married -->

#### `Epilogue/Finn_LeifDead`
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
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そんなに自分を責めないでください
私まで辛くなります
{pause 96}{scroll}

フィンどの､トラキアを頼みます
どうか人々を助けて下さい
<!-- lit: TODO -->
<!-- speaker: Finn -->
{right}{pause 32}{font_0}はい､それこそがキュアン様､
リーフ様へのつぐないです
この力の限り尽くしてみます{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Piece_Finn`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right AdultFinn
<!-- direction: Seliph on the left, Adult Finn on the right. -->
<!-- speaker: Finn -->
{font_0}セリス様､私も国へ戻ります
どうか､お元気で
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** 騎士フィン､ありがとう
あなたには父上と私と､
二代にわたって､助けていただきました{pause 96}{scroll}

本当に､なんと礼を言えばよいのか･･･
<!-- lit: TODO -->
**AdultFinn:** {pause 32}\

#### `Epilogue/Finn_LeifAlive`
<!-- direction: Variant: Leif alive -->

<!-- speaker: Finn -->
{set_text dialogueEpilogue_Piece_Finn}私は､レンスター王国の騎士として
主君への忠誠を果たしただけ､
騎士として当然の事をしたまでです{pause 96}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{font_0}フィンどの､トラキアを頼みます
リーフ王子を助けて
トラキアの平和をかなえてください\
<!-- lit: TODO -->

<!-- speaker: Finn -->
{right}{pause 32}{font_0}はい､それこそが
キュアン様の願いでした
この力の限り尽くしてみます{pause 96}\
<!-- lit: TODO -->

### Hannibal
<!-- trigger: Hannibal is alive at the end; the variant by who else lives and whom Hannibal married -->

#### `Epilogue/Hannibal_CharlotDead`
<!-- direction: Variant: Charlot dead -->

<!-- speaker: Hannibal -->
{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}シャルロー{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}
<!-- lit: TODO -->

#### `Epilogue/Piece_Hannibal_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Hannibal
<!-- direction: Seliph on the left, Hannibal on the right. -->
{font_0}セリス王よ､世話になった
私もこれで失礼する
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ハンニバル将軍
あなたもトラキアへ？
<!-- lit: TODO -->
**Hannibal:** {pause 32}\

#### `Epilogue/Piece_Hannibal_CharlotCoirpreDead`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Hannibal -->
{font_0}のいないトラキアなど
帰りたくはないが､
民のことを思うとそうもいくまい{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{font_0}おきもちは､おさっしします･･･
いろ⅛いろとありがとう
どうかお元気で･･･{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Hannibal_CharlotAlive`
<!-- direction: Variant: Charlot alive -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

#### `Epilogue/Piece_Hannibal_CharlotCoirpreAlive`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Hannibal -->
{font_0}うむ､民が待っているのでな
トラキアを救わねばならん
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうですね､トラキアの再建には
将軍のお力が必要です
どうか､若い彼らを助けて下さい{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Hannibal_CoirpreDead`
<!-- direction: Variant: Coirpre dead -->

<!-- speaker: Hannibal -->
{set_text dialogueEpilogue_Piece_Hannibal_Start}{font_0}コープル{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreDead}
<!-- lit: TODO -->

#### `Epilogue/Hannibal_CoirpreAlive`
<!-- direction: Variant: Coirpre alive -->

{set_text dialogueEpilogue_Piece_Hannibal_Start}{set_text dialogueEpilogue_Piece_Hannibal_CharlotCoirpreAlive}

### Charlot
<!-- trigger: Charlot is alive at the end; the variant by who else lives and whom Charlot married -->

#### `Epilogue/CharlotCoirpre_HannibalDead`
<!-- direction: Variant: Hannibal dead -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}

#### `Epilogue/Piece_CharlotCoirpre_HannibalDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､きみまで行くのか？
でも､どうして？
ハンニバル将軍はもう･･･\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}わかっています､でも､トラキアは
父さんが愛した国だから･･･
{pause 96}{scroll_all}

ぼくだって､
父さんの遺志を継ぎたいんだ！
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
{unit2_name}､すまない
私が悪かった･･･\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}いえ､セリス様
ぼくだってもう子供じゃないから
わかっています{pause 96}{scroll_all}

父さんのことは悲しいけど
誰もうらんでなどいません
ぼくこそ､ごめんなさい{pause 96}\
<!-- lit: TODO -->

- `Epilogue/CharlotCoirpre_HannibalDead_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalDead}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalDead}
<!-- direction: Variant: Hannibal dead, married -->

#### `Epilogue/CharlotCoirpre_HannibalAlive`
<!-- direction: Variant: Hannibal alive -->

{set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}

#### `Epilogue/Piece_CharlotCoirpre_HannibalAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､
きみも将軍と一緒に帰るのか
<!-- lit: TODO -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}はい､父さんと一緒に
トラキアを再建します
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか
でも少しうらやましいな
{unit2_name}は幸せだよ\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}はい､父さんはぼくの誇りです
血はつながっていなくても
ぼくはハンニバルの子供です{pause 96}\
<!-- lit: TODO -->

- `Epilogue/CharlotCoirpre_HannibalAlive_WithLover`: {set_text dialogueEpilogue_Piece_CharlotCoirpre_HannibalAlive}{asmc rlASMCEpilogueCharlotCoirpreLoverCallHannibalAlive}
<!-- direction: Variant: Hannibal alive, married -->

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_CreidneLarcei`
<!-- direction: The spouse's reply: Hannibal alive, Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたのねえさんになってあげる\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_JeanneNanna`
<!-- direction: The spouse's reply: Hannibal alive, Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたのお姉さんになってあげるわ\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_LindaTine`
<!-- direction: The spouse's reply: Hannibal alive, Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは
私があなたの姉さんになってあげるわ\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_MuirneLana`
<!-- direction: The spouse's reply: Hannibal alive, Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は可愛いね
これからは､私があなたの
ねえさんになってあげます\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわか⅛ります
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalAlive_Peppy`
<!-- direction: The spouse's reply: Hannibal alive, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}って可愛いね
これからは､私がお姉さんになって
あげるからね\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うふっ､やっぱり子供なんだ
でもいいのよ､今にわかるからねっ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_CreidneLarcei`
<!-- direction: The spouse's reply: Hannibal dead, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
あなたは男でしょう
{pause 96}{scroll}

大丈夫よ､
これからは私が面倒をみてあげる
<!-- lit: TODO -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわかるから
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Noble`
<!-- direction: The spouse's reply: Hannibal dead, a noble-spoken spouse -->

{scroll}

<!-- speaker: Unit1 (noble) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
あなたは男でしょう
{pause 96}{scroll}

大丈夫よ､
これからは私が面倒をみてあげます
<!-- lit: TODO -->
<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (noble) -->
{font_0}やっぱり{unit2_name}は子供ね
でもいいのよ､今にわか⅛ります
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_CharlotCoirpre_HannibalDead_Peppy`
<!-- direction: The spouse's reply: Hannibal dead, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして
{pause 96}{scroll}

大丈夫よ､
これからは私が側にいてあげる
あなたのお姉さんになってあげるからね\
<!-- lit: TODO -->

<!-- speaker: Charlot / Coirpre -->
{right}{pause 32}{font_0}え､{unit1_name}さんが？
でも､どうして？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}もう､やっぱり子供なんだから！
でも､そこが可愛いんだけどね
いいのよ､今にわかるからねっ{pause 96}\
<!-- lit: TODO -->

### Asaello
<!-- trigger: Asaello is alive at the end; the variant by who else lives and whom Asaello married -->

#### `Epilogue/Asaello_DaisyDead`
<!-- direction: Variant: Daisy dead -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyDead}

#### `Epilogue/Piece_Asaello_DaisyDead`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}すまない･･･その上デイジーまで･･･
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}あんたのせいじゃねぇよ
俺が悪かったんだ
{pause 96}{scroll_all}

国に帰ってデイジーを弔う､
あいつを両親がいるところへ
連れていってやるんだ{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{font_0}アサエロ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Asaello_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Asaello
<!-- direction: Seliph on the left, Asaello on the right. -->
{font_0}セリス､俺も国に帰る
世話になったな
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}アサエロはコノートの出身だったね
<!-- lit: TODO -->
**Asaello:** {pause 32}{font_0}ああ､
コノートのまずしい猟師の子だった
両親は戦争に巻き込まれて死んだがな{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}

- `Epilogue/Asaello_DaisyDead_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyDead}{asmc rlASMCEpilogueAsaelloLoverCallDaisyDead}
<!-- direction: Variant: Daisy dead, married -->

#### `Epilogue/Asaello_DaisyAlive`
<!-- direction: Variant: Daisy alive -->

{set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}

#### `Epilogue/Piece_Asaello_DaisyAlive`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Asaello_Start}{font_0}そうだったのか･･･
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}俺は王とか貴族とかいうの
大きらいだけど､おまえは好きだぜ
がんばれよな､セリス{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{font_0}ありがとう､アサエロ
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Asaello_DaisyAlive_WithLover`: {set_text dialogueEpilogue_Piece_Asaello_DaisyAlive}{asmc rlASMCEpilogueAsaelloLoverCallDaisyAlive}
<!-- direction: Variant: Daisy alive, married -->

#### `Epilogue/Lover_Asaello_DaisyAlive_CreidneLarcei`
<!-- direction: The spouse's reply: Daisy alive, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いんでしょう
でもがまんしなさいね\
<!-- lit: TODO -->

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､そんな事は
おまえに言われなくてもわかっているよ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}なによ､その言い方
人がせっかく心配してあげているのに！
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だから
大きなお世話だと言っているんだよ
{pause 96}{scroll_all}

おまえに男のきもちなんて
わかるものか！
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{font_0}そうなの､いいわ
私は一緒に行かない
{unit2_name}は一人で帰って！！\
<!-- lit: TODO -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}おいおい､本気なのか？･･･
ごめんっ､俺が悪かった
謝るから許してくれ！{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ふんっ･･･
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}･･･きげんをなおしてくれよ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ､
私に二度と口答えしないって誓える？
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}あ､ああ･･･誓うからさぁ･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ､いいわ､許してあげる
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}ふぅ～､たすかったぜ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_JeanneNanna`
<!-- direction: The spouse's reply: Daisy alive, Jeanne or Nanna -->

{scroll}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
私が一緒にいてもだめなの？
やっぱり､さみしい？
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}ふふっ､{unit2_name}ったら･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_LindaTine`
<!-- direction: The spouse's reply: Daisy alive, Linda or Tine -->

{scroll}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
私が一緒にいてもだめなの？
やっぱり､さみしい？
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (linda / Tine) -->
{unit2_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyAlive_MuirneLana`
<!-- direction: The spouse's reply: Daisy alive, Muirne or Lana -->

{scroll}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}は
セリス様と別れるのが辛いのね
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そ､そんな訳じゃないさ！
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
私が一緒にいてもだめなの？
やっぱり､さみしいですか？
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}だからちがうって！
俺は{unit1_name}さえいてくれれば
それでじゅうぶんさ！{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_Asaello_DaisyAlive_Peppy`
<!-- direction: The spouse's reply: Daisy alive, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}ってば､
ほんとはセリス様とはなれるのが
さみしいのよね{pause 96}{scroll}

大丈夫よ､私がついていてあげるから
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (peppy) -->
{font_0}ふふっ､てれかくしして､
かわいいヤツ
ま､だから好きなんだけどね\
<!-- lit: TODO -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}おいおい､もうかんべんしてくれよ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_CreidneLarcei`
<!-- direction: The spouse's reply: Daisy dead, Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､元気をだして､
あなたにはそんな顔はにあわないわ
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､
それはわかってるけどさ
俺だって泣きたいときはあるんだ{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}じゃあ泣きなさいよ
でも､そんなことで
{child_sibling_name}は喜んでくれるの{pause 96}{scroll}

いつまでも落ち込んでいるなんて
男らしくないわよ！
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}･･･
おまえは強いな､
やっぱり俺がほれただけのことはあるぜ{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_Asaello_DaisyDead_Noble`
<!-- direction: The spouse's reply: Daisy dead, a noble-spoken spouse -->

{scroll}

<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}･･･
元気をだして･･･
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}そうだな･･･
いつまでも悔やんでばか⅛りじゃ
しかたないしな{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (noble) -->
私では
{child_sibling_name}の代わりにはなれない？
<!-- lit: TODO -->
<!-- speaker: Asaello -->
{right}{pause 32}{font_0}バカを言うなよ
{unit1_name}は俺の宝物なんだぜ！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Asaello_DaisyDead_Peppy`
<!-- direction: The spouse's reply: Daisy dead, a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}ってば､
なに一人でカッコつけてるの
元気を出しなさいよ､私がいるじゃない\
<!-- lit: TODO -->

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Unit1 (peppy) -->
{font_0}ふふっ､
その方が{unit2_name}らしくていいよ
がんばろうよ､{child_sibling_name}のためにもね\
<!-- lit: TODO -->

<!-- speaker: Asaello -->
{right}{pause 32}{font_0}ああ､そうだな
{unit1_name}､ありがとな
<!-- lit: TODO -->
{pause 96}\

### Daisy
<!-- trigger: Daisy is alive at the end; the variant by who else lives and whom Daisy married -->

#### `Epilogue/Daisy_LoverDead`
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

#### `Epilogue/Piece_DaisyPatty_LoverDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}？　泣いてるの？
<!-- lit: TODO -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}{font_0}うん､泣いてるよ
シクシク･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{unit1_name}{font_0}のことが
そんなに好きだったの
<!-- lit: TODO -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}好きだったよ､本気で愛してたの
セリス様､あたし､どうしたらいいの？
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}それは･･･私にもわからないよ
でもね､{unit2_name}､
強く生きていこうよ{pause 96}{scroll}

悲しいことはいっぱいあるけど､
負けてはだめだ
<!-- lit: TODO -->
<!-- speaker: Daisy / Patty -->
{right}{pause 32}{font_0}うん･･･がんばってみる･･･
でも､一つだけお願いがあるの
{pause 96}{scroll_all}

セリス様のむねで思いきり泣きたい
いいでしょ
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}･･･{unit2_name}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Daisy_AsaelloDead`
<!-- direction: Variant: Asaello dead -->

@left Seliph
@right Daisy
**Seliph:** {font_0}デイジー？　きみも？
<!-- lit: TODO -->
**Daisy:** {pause 32}{font_0}うん､つまんないけど､
他には帰るとこないし､
お兄ちゃんもいないし･･･{set_text dialogueEpilogue_Piece_Daisy_End}
<!-- lit: TODO -->

#### `Epilogue/Piece_Daisy_End`
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}コノートに帰ったら楽しいこともあるさ
でも､盗みはだめだよ
<!-- lit: TODO -->
<!-- speaker: Daisy -->
{right}{pause 32}{font_0}もおっ､セリス様ったらひどい
盗賊からは足をあらいました
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ははは､ごめん､ごめん､
じゃあね､デイジー､元気で
<!-- lit: TODO -->
<!-- speaker: Daisy -->
{right}{pause 32}{font_0}セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Daisy_AsaelloAlive`
<!-- direction: Variant: Asaello alive -->

@left Seliph
@right Daisy
**Seliph:** {font_0}デイジー？　きみも？
<!-- lit: TODO -->
**Daisy:** {pause 32}{font_0}うん､つまんないけど
他には行くとこないし､
お兄ちゃんと一緒に帰る{set_text dialogueEpilogue_Piece_Daisy_End}
<!-- lit: TODO -->

### New Thracia: The End

#### `Epilogue/NewThraciaEnd_Multiple`
<!-- direction: Variant: Multiple -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}トラキア半島の者達よ､
おまえたちの任務は重い
<!-- lit: TODO -->
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

#### `Epilogue/Piece_NewThraciaEnd_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
憎しみあう人々を一つにまとめ
平和な国を築きあげよ{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/NewThraciaEnd_Solo`
<!-- direction: Variant: Solo -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}おまえの任務は重い
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_NewThraciaEnd_End}

## The Throne Room: Agustria
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Agustria`: {asmc rlASMCSetAgustriaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ares
<!-- trigger: Ares is alive at the end; the variant by who else lives and whom Ares married -->

#### `Epilogue/Ares`

{set_text dialogueEpilogue_Piece_Ares}

#### `Epilogue/Piece_Ares`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Ares
<!-- direction: Seliph on the left, Ares on the right. -->
{font_0}セリス
おまえには大きな借りができた
俺は生涯､忘れはしない{pause 96}{scroll}
<!-- lit: TODO -->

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
<!-- lit: TODO -->
**Ares:** {pause 32}{font_0}それは俺とて同じ､セリス王よ､
アグストリアの統一と平和は､
わが父の願いでもあった{pause 96}{scroll_all}

俺は､父の遺志を継ぎ
アグストリアを再建する
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Ares_WithLover`: {set_text dialogueEpilogue_Piece_Ares}{asmc rlASMCEpilogueAresLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Ares_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{font_0}ええ､もちろん
私もアグストリアの再建を手伝います
{pause 96}{scroll}

戦火に焼け出された
子供や老人達をたすけ､
だれもが住みやすい国を作りましょう\
<!-- lit: TODO -->

<!-- speaker: Ares -->
{right}{pause 32}{font_0}そうだな
おまえとなら､がんばれそうだ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Ares_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Unit1 (noble) -->
{left}{font_0}はい､もちろんです
私もアグストリアの再建を手伝います
{pause 96}{scroll}

戦火に焼け出された
子供や老人達をたすけ､
だれもが住みやすい国を作りましょう\
<!-- lit: TODO -->

<!-- speaker: Ares -->
{right}{pause 32}{font_0}そうだな
おまえとなら､がんばれそうだ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Ares_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- speaker: Ares -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{right}{font_0}そのためには､
{unit1_name}､おまえの力が必要だ
俺をたすけてほしい{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Unit1 (peppy) -->
{left}{font_0}うん､まか⅛しといて
あたしもアグストリアの再建を
手伝うからね{scroll}

みんなで協力して
だれもが住みやすい国を作りましょ
<!-- lit: TODO -->
<!-- speaker: Ares -->
{right}{pause 32}{font_0}ふふっ･･･そうだな
おまえとならがんばれそうだ
<!-- lit: TODO -->
{pause 96}\

### Lene
<!-- trigger: Lene is alive at the end; the variant by who else lives and whom Lene married -->

#### `Epilogue/LayleaLene_LoverDead`
<!-- direction: Variant: spouse dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: TODO -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
それに{unit1_name}も死んじゃったし､
アグストリアに行く･･･{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}そうか･･･でも､元気だして､
きっといいことあるよ
<!-- lit: TODO -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}うん､あたしには踊りがあるしね
今までだって一人だったし､
これからだって一人で生きて行けます{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{unit2_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LayleaLene_AresDead`
<!-- direction: Variant: Ares dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: TODO -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
アレス様､死んじゃったけど､
アグストリアに行くつもり･･･{set_text dialogueEpilogue_Piece_LayleaLene_End}
<!-- lit: TODO -->

#### `Epilogue/Piece_LayleaLene_End`
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･でも､元気だして､
ステキな人が見つかるさ
{unit2_name}はかわいいもの\
<!-- lit: TODO -->

<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}ふふっ､セリス様
なぐさめてくれてるんだ
{pause 96}{scroll_all}

でもね､いいの
あたしには踊りがあるし･･･
{pause 96}{scroll}

今までだって一人だった
これからだって一人で生きて行けます
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit2_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LayleaLene_AresAlive`
<!-- direction: Variant: Ares alive -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
**Seliph:** {unit2_name}{font_0}､きみは･･･
<!-- lit: TODO -->
<!-- speaker: Laylea / Lene -->
{right}{pause 32}{font_0}あたしには祖国なんてないし､
アグストリアに行ってみる･･･
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_LayleaLene_End}

### Diarmuid
<!-- trigger: Diarmuid is alive at the end; the variant by who else lives and whom Diarmuid married -->

#### `Epilogue/Diarmuid_AresDead`
<!-- direction: Variant: Ares dead -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresDead}

#### `Epilogue/Piece_Diarmuid_AresDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Diarmuid
<!-- direction: Seliph on the left, Diarmuid on the right. -->
{font_0}セリス様､
私はアグストリアにまいります
{pause 96}{scroll}

アレス王子に代わって
私が国を再建します
<!-- lit: TODO -->
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Piece_DiarmuidNanna_Mother`
<!-- direction: Spliced into the ending above -->

{scroll}

<!-- speaker: Seliph -->
{left}{unit2_name}{font_0}が？
そうか､きみの母上は
ノディオン王の妹姫だったね{right}{pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}
<!-- lit: TODO -->

#### `Epilogue/Piece_DiarmuidNanna_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Diarmuid / Nanna -->
{font_0}はい､わが母ラケシスは
エルトシャン王の妹､
そして､誰よりも王をしたっておりました{pause 96}{scroll_all}

私は母とエルトシャン王の遺志を継ぎ､
アグストリアの統一のために､
<!-- lit: TODO -->

- `Epilogue/Diarmuid_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresDead}{asmc rlASMCEpilogueDiarmuidLoverCallAresDead}
<!-- direction: Variant: Ares dead, married -->

#### `Epilogue/Diarmuid_AresAlive`
<!-- direction: Variant: Ares alive -->

{set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}

#### `Epilogue/Piece_Diarmuid_AresAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Diarmuid
<!-- direction: Seliph on the left, Diarmuid on the right. -->
{font_0}セリス様､私もアレス王子と共に
アグストリアへまいります
{pause 96}{scroll}

王子と力を合わせて､
国を再建いたします
<!-- lit: TODO -->
{pause 96}{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: TODO -->

- `Epilogue/Diarmuid_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Diarmuid_AresAlive}{asmc rlASMCEpilogueDiarmuidLoverCallAresAlive}
<!-- direction: Variant: Ares alive, married -->

#### `Epilogue/Lover_Diarmuid_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- direction: (lover) enters on right. -->
<!-- speaker: Unit1 (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドとともにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: TODO -->

<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい･･･ありがとうございます
でも､少し恥ずか⅛しいです
<!-- lit: TODO -->
{pause 96}{scroll_all}

<!-- speaker: Seliph -->
{left}{font_0}デルムッドと{unit1_name}ならおにあいだよ
どうか､幸せにね
<!-- lit: TODO -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい､セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Diarmuid_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- direction: Diarmuid's peppy lover enters on right. -->
<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドと一緒に行きます！
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: TODO -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}あはは､ちょっとテレちゃうね
でも･･･うれしいです！
<!-- lit: TODO -->
{pause 96}{scroll_all}

<!-- speaker: Seliph -->
{left}{font_0}デルムッドと{unit1_name}ならおにあいだよ
どうか､幸せにね
<!-- lit: TODO -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

### Tristan
<!-- trigger: Tristan is alive at the end; the variant by who else lives and whom Tristan married -->

#### `Epilogue/Tristan_AresDead`
<!-- direction: Variant: Ares dead -->

{set_text dialogueEpilogue_Piece_Tristan_AresDead}

#### `Epilogue/Piece_Tristan_AresDead`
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
<!-- lit: TODO -->
**Tristan:** {pause 32}{font_0}はっ！　それが王のご命令とあらば
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Tristan_AresDead_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresDead}{asmc rlASMCEpilogueTristanLoverCallAresDead}
<!-- direction: Variant: Ares dead, married -->

#### `Epilogue/Tristan_AresAlive`
<!-- direction: Variant: Ares alive -->

{set_text dialogueEpilogue_Piece_Tristan_AresAlive}

#### `Epilogue/Piece_Tristan_AresAlive`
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
<!-- lit: TODO -->
**Tristan:** {pause 32}{font_0}アグストリアはわが祖国
王のお許しがいただけるのなら
喜んでまいります！{pause 96}\
<!-- lit: TODO -->

- `Epilogue/Tristan_AresAlive_WithLover`: {set_text dialogueEpilogue_Piece_Tristan_AresAlive}{asmc rlASMCEpilogueTristanLoverCallAresAlive}
<!-- direction: Variant: Ares alive, married -->

#### `Epilogue/Lover_Tristan_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: TODO -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}え？　セリス様､
ごぞんじだったのですか
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}それは二人を見ていればわかるさ
幸せにね､{unit1_name}\
<!-- lit: TODO -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい！　ありがとうございます
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Tristan_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: TODO -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}ええーっ　セリス様､知っていたの！
キャーッ､はずか⅛しいっ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ふふっ､
それは二人を見ていればわかるよ
幸せにね､{unit1_name}\
<!-- lit: TODO -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　ありがとうございます！！
<!-- lit: TODO -->
{pause 96}\

### Nanna
<!-- trigger: Nanna is alive at the end; the variant by who else lives and whom Nanna married -->

#### `Epilogue/Nanna_AresDead`
<!-- direction: Variant: Ares dead -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私はアグストリアにまいります
{pause 96}{scroll}

亡くなられたアレス様に代わって
私が国を再建したいのです
<!-- lit: TODO -->
{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_DiarmuidNanna_Mother}この生涯をささげたいのです{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Nanna_LoverDead`
<!-- direction: Variant: spouse dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}ナンナ､元気を出して
アグストリアにはきみが必要なんだ\
<!-- lit: TODO -->

<!-- speaker: Nanna -->
{right}{pause 32}{font_0}はい､私も王を助けて
人々のために力を尽くします
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_JeanneNanna_LoverDead`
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
<!-- lit: TODO -->

**Seliph:** {font_0}そうか､辛いだろうけど仕方ないしね
<!-- lit: TODO -->

#### `Epilogue/Nanna_AresAlive_DiarmuidDead`
<!-- direction: Variant: Ares alive, Diarmuid dead -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私もアグストリアにまいります
さみしいけれど､しかたありません･･･{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうか･･･でも､元気を出して､
アレス王を助けてほしい
<!-- lit: TODO -->
**Nanna:** {pause 32}{set_text dialogueEpilogue_Piece_DiarmuidNanna_End}この生涯をささげるつもりでいます{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Nanna_AresAlive_DiarmuidAlive`
<!-- direction: Variant: Ares alive, Diarmuid alive -->

@left Seliph
@right Nanna
<!-- direction: Seliph on the left, Nanna on the right. -->
{font_0}セリス様､
私もアグストリアにまいります
{pause 96}{scroll}

兄とともに､
祖国の統一をめざして､がんばります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ナンナは
レンスターには戻らないのか･･･
<!-- lit: TODO -->
**Nanna:** {pause 32}{font_0}はい･･･レンスターには
もう何も思い残すことはありません･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか･･･
ナンナ､元気で､
きみの幸せを願っている\
<!-- lit: TODO -->
**Nanna:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

### Jeanne
<!-- trigger: Jeanne is alive at the end; the variant by who else lives and whom Jeanne married -->

#### `Epilogue/Jeanne_LoverDead`
<!-- direction: Variant: spouse dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_JeanneNanna_LoverDead}{font_0}ジャンヌ､元気を出して
{pause 96}{scroll}

アグストリアで
新しい人生を見つけてほしい
<!-- lit: TODO -->
<!-- speaker: Jeanne -->
{right}{pause 32}{font_0}はい､セリス様
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Jeanne_TristanDead`
<!-- direction: Variant: Tristan dead -->

@left Seliph
@right Jeanne
{font_0}セリス様､
私もアグストリアにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ジャンヌが？
あっ･･･そうか､きみたち兄妹は
アグストリアの出身だったね\
<!-- lit: TODO -->
**Jeanne:** {pause 32}{font_0}はい､父はノディオンの騎士でした
ラケシス王女に仕えて戦死したそうです
名をイーヴと言います{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}そうか､きみは両親を前の戦いでなくし
そして今度は兄のトリスタンまで･･･
本当にすまないと思っている\
<!-- lit: TODO -->
**Jeanne:** {pause 32}{font_0}いいえ､セリス様
それはもう良いのです
でも一つだけお願いがあります{pause 96}{scroll_all}

どうか､戦争のない世界を･･･
それができるのはセリス様だけです
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Jeanne_TristanAlive`
<!-- direction: Variant: Tristan alive -->

@left Seliph
@right Jeanne
{font_0}セリス様､私も兄とともに
アグストリアにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ジャンヌは
レンスターには戻らないのか･･･
<!-- lit: TODO -->
**Jeanne:** {pause 32}{font_0}はい･･･レンスターには
もう何も思い残すことはありません･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そうか･･･
ジャンヌ､元気で､
きみの幸せを願っている\
<!-- lit: TODO -->
**Jeanne:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

### Agustria: The End

#### `Epilogue/AgustriaEnd_Multiple`
<!-- direction: Variant: Multiple -->
<!-- speaker: Seliph -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start}{nl}
{font_0}どうかみなで力を合わせて
がんばってほしい{pause 96}{scroll}

{set_text dialogueEpilogue_Piece_AgustriaEnd_End}おまえたちの手中にあるのだ
{pause 96}\

<!-- lit: TODO -->

#### `Epilogue/Piece_AgustriaEnd_Start`
<!-- direction: Spliced into the ending above -->

{set_text dialogueEpilogue_Piece_Region_Start}
@right OldLewyn
<!-- direction: Old Lewyn on the right. -->
{font_0}アグストリアはまだ内乱の
さなかにあるときく
{pause 96}{scroll}

困難な仕事だが､\
<!-- lit: TODO -->

#### `Epilogue/Piece_AgustriaEnd_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{font_0}アグストリアの未来は
<!-- lit: TODO -->

#### `Epilogue/AgustriaEnd_Solo`
<!-- direction: Variant: Solo -->
<!-- speaker: Seliph -->

{set_text dialogueEpilogue_Piece_AgustriaEnd_Start}{font_0}がんばってほしい
{set_text dialogueEpilogue_Piece_AgustriaEnd_End}おまえの手中にあるのだ{pause 96}\

<!-- lit: TODO -->

## The Throne Room: Verdane
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Verdane`: {asmc rlASMCSetVerdaneEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Jamke's Son
<!-- trigger: Jamke's Son is alive at the end; the variant by who else lives and whom Jamke's married -->

#### `Epilogue/JamkeSon`

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/Piece_JamkeChild`
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Jamke's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私はヴェルダンにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ヴェルダンへ？
そうか､君の父上はジャムカ王子だったね
きもちはわかるよ{pause 96}{scroll}

ヴェルダンは王家が滅亡してから
荒れ果てて､
今では山賊が支配しているという\
<!-- lit: TODO -->

<!-- speaker: Jamke's Child -->
{right}{pause 32}{font_0}はい､私一人でどれほどの事ができるか
わか⅛りませんが､とにかく､
山賊たちの好きにはさせておけません{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}うん､ヴェルダンは
私の両親がめぐり会った国､
そして､私の母が生まれた国でもある{pause 96}{scroll}

{unit2_name}､私からもお願いする
どうか､人々を救ってほしい
<!-- lit: TODO -->
<!-- speaker: Jamke's Child -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/JamkeSon_WithLover`: {set_text dialogueEpilogue_Piece_JamkeChild}{asmc rlASMCEpilogueJamkeSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_JamkeSon_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Creidne / Larcei -->
{left}{font_0}バカを言わないで！
私もイザークの{unit1_name}とまで
言われた戦士{pause 96}{scroll}

あなた一人を行かせるわけには
いきません！
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ははは､そうだったな
{unit1_name}が
山賊なんかを恐れるはずがない{pause 96}{scroll_all}

悪かった､一緒に行こう
きみがいてくれれば私も心強いよ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_JamkeSon_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lover (noble) -->
{left}待っているだけなんていやです
{pause 96}{scroll}

私たち､一度でも別れたら
もう二度と会えなくなるかも
しれないでしょう{pause 96}{scroll}

私､シグルド様とディアドラ様の
ようになるのはいやです！
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ごめん､わかったよ､{unit1_name}
一緒に行こう､ヴェルダンへ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_JamkeSon_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私も行く
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}だめだよ{unit1_name}
戦いはまだまだ続く､危険なんだ
{pause 96}{scroll_all}

きっと迎えに来るから､
それまで待っていてほしい
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lover (peppy) -->
{left}{font_0}いやよ､おいてきぼりなんて､
ぜったい一緒に行くからね！
<!-- lit: TODO -->
<!-- speaker: Jamke's Son -->
{right}{pause 32}{font_0}ごめん､わかったよ{unit1_name}
一緒に行こう､ヴェルダンへ
<!-- lit: TODO -->
{pause 96}\

### Jamke's Daughter
<!-- trigger: Jamke's Daughter is alive at the end; the variant by who else lives and whom Jamke's married -->

#### `Epilogue/JamkeDaughter_BrotherDead`
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_JamkeChild}

#### `Epilogue/JamkeDaughter_BrotherAlive`
<!-- direction: Variant: Brother alive -->

@left Seliph
<!-- speaker: Jamke's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も{child_sibling_name}と一緒に
ヴェルダンにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか､{unit2_name}も･･･
<!-- lit: TODO -->
<!-- speaker: Jamke's Daughter -->
{right}{pause 32}{font_0}はい､{child_sibling_name}と一緒に､
父上の愛した国を再建します
{pause 96}{scroll_all}

山賊なんか､
みんな追い出してやります！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/JamkeDaughter_BrotherAlive_LoverDead`
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
<!-- speaker: Jamke's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私も{child_sibling_name}と一緒に
ヴェルダンにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか､{unit1_name}のことは
残念だったね
<!-- lit: TODO -->
<!-- speaker: Jamke's Daughter -->
{right}{pause 32}{font_0}もういいんです､
彼のことを忘れるためにも
ヴェルダンで働きます{pause 96}{scroll_all}

{child_sibling_name}をたすけて､
父上の愛した国を再建します
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Yngvi
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Yngvi`: {asmc rlASMCSetYngviEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Febal
<!-- trigger: Febal is alive at the end; the variant by who else lives and whom Febal married -->

#### `Epilogue/Febal`

{set_text dialogueEpilogue_Piece_Febal}

#### `Epilogue/Piece_Febal`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Febal
<!-- direction: Seliph on the left, Febal on the right. -->
{font_0}セリス様､
では私たちはユングヴィへ戻ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､ファバルがユングヴィを
継いでくれるのは心強いよ
<!-- lit: TODO -->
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
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Febal_WithLover`: {set_text dialogueEpilogue_Piece_Febal}{asmc rlASMCEpilogueFebalLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Febal_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}もうっ､許さないわよ！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Febal_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}もうっ､知らないから！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Febal_MuirneLana`
<!-- direction: The spouse's reply: Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{font_0}まさか･･･忘れたんじゃないでしょうね
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Muirne / Lana -->
{font_0}もうっ､知りません！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Febal_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ファバル､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}え？　･･･なんだっけ？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}まさか･･･忘れたんじゃないよね
<!-- lit: TODO -->
<!-- speaker: Febal -->
{right}{pause 32}{font_0}あ､じょ､冗談さ
そんな恐い顔をするなよ､ごめん
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}もうっ､知らない！
<!-- lit: TODO -->
{pause 96}\

### Patty
<!-- trigger: Patty is alive at the end; the variant by who else lives and whom Patty married -->

#### `Epilogue/Patty_FebalDead`
<!-- direction: Variant: Febal dead -->

@left Seliph
@right Patty
<!-- direction: Seliph on the left, Patty on the right. -->
{font_0}セリス様､
あたしユングヴィに戻るね
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}パティがユングヴィを継ぐんだってね
･･･大丈夫？
<!-- lit: TODO -->
**Patty:** {pause 32}{font_0}あれ？　セリス様､
なんだか不安そうですね
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}そういう訳じゃないんだけど
ちょっとね･･･
<!-- lit: TODO -->
**Patty:** {pause 32}大丈夫ですよ
私だってブリギッドの娘
{pause 96}{scroll_all}

こう見えても､
やるときゃ､やるんだから
セリス様､見ていて下さいね{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Patty_FebalAlive`
<!-- direction: Variant: Febal alive -->

@left Seliph
@right Patty
<!-- direction: Seliph on the left, Patty on the right. -->
**Seliph:** {font_0}パティ？　きみも？
<!-- lit: TODO -->
**Patty:** {pause 32}{font_0}うん､つまんないけど､
他には行くとこないし､
お兄ちゃんと一緒に行く{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}ユングヴィに帰ったら
楽しいこともあるさ
{pause 96}{scroll}

でも､もう盗みはだめだよ
パティは公女なんだから
<!-- lit: TODO -->
**Patty:** {pause 32}{font_0}もおっ､セリス様ったらひどい
盗賊からは足をあらいました
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ははは､ごめん､ごめん､
じゃあね､パティ､元気で
<!-- lit: TODO -->
**Patty:** {pause 32}{font_0}はい､セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Patty_LoverDead`
<!-- direction: Variant: spouse dead -->

{set_text dialogueEpilogue_Piece_DaisyPatty_LoverDead}

### Lester
<!-- trigger: Lester is alive at the end; the variant by who else lives and whom Lester married -->

#### `Epilogue/Lester_BrigidChildrenDead`
<!-- direction: Variant: Brigid Children dead -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}

#### `Epilogue/Piece_Lester_BrigidChildrenDead`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lester
<!-- direction: Seliph on the left, Lester on the right. -->
{font_0}セリス様､
では私はユングヴィへ戻ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､レスターがユングヴィを
継いでくれるのは心強いよ
<!-- lit: TODO -->
**Lester:** {pause 32}{font_0}ホントはブリギッド公女の子供達が
継ぐのが筋だけど､仕方ありません
{pause 96}{scroll_all}

エーディン母さんに代わって､
私がユングヴィを再建します
{pause 96}{scroll}

そして
グランベル王となられたセリス様に､
忠誠を誓います{pause 96}\
<!-- lit: TODO -->

- `Epilogue/Lester_BrigidChildrenDead_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenDead}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenDead}
<!-- direction: Variant: Brigid Children dead, married -->

#### `Epilogue/Lester_BrigidChildrenAlive`
<!-- direction: Variant: Brigid Children alive -->

{set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}

#### `Epilogue/Piece_Lester_BrigidChildrenAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lester
<!-- direction: Seliph on the left, Lester on the right. -->
{font_0}セリス様､
では私もユングヴィへ戻ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､きみの力は必要だ
いろ⅛いろと助けてやってほしい
<!-- lit: TODO -->
**Lester:** {pause 32}{font_0}はい､私たちはいとこ同士､
仲の良かった母達のように
私たちも助け合って行きます{pause 96}\
<!-- lit: TODO -->

- `Epilogue/Lester_BrigidChildrenAlive_WithLover`: {set_text dialogueEpilogue_Piece_Lester_BrigidChildrenAlive}{asmc rlASMCEpilogueLesterLoverCallBrigidChildrenAlive}
<!-- direction: Variant: Brigid Children alive, married -->

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Noble`
<!-- direction: The spouse's reply: Brigid Children alive, a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}も･･･
レスターと仲良くね
<!-- lit: TODO -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､セリス様
これか⅛らもよろしくおねがいします
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenAlive_Peppy`
<!-- direction: The spouse's reply: Brigid Children alive, a spirited spouse -->

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}も･･･
レスターと仲良くね
<!-- lit: TODO -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､セリス様
またあそびに来るからねっ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Noble`
<!-- direction: The spouse's reply: Brigid Children dead, a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}レスター､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Lester -->
{right}{pause 32}{font_0}もちろん､おぼえてるよ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}よろしい､それでこそレスターね
<!-- lit: TODO -->
<!-- speaker: Lester -->
{right}{pause 32}{unit1_name}{font_0}は恐いからね
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}あっ､言ったわね､ふふっ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Lester_BrigidChildrenDead_Peppy`
<!-- direction: The spouse's reply: Brigid Children dead, a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}レスター､じゃ､私への誓いは？
<!-- lit: TODO -->
<!-- speaker: Lester -->
{right}{pause 32}{font_0}もちろん､おぼえてるよ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}よろしい､それでこそレスターね
<!-- lit: TODO -->
<!-- speaker: Lester -->
{right}{pause 32}{unit1_name}{font_0}は恐いからね
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}あっ､ひどい！
そんなこと言うのなら
もう知らない､ふんっ！{pause 96}\
<!-- lit: TODO -->

### Lana
<!-- trigger: Lana is alive at the end; the variant by who else lives and whom Lana married -->

#### `Epilogue/Lana_YngviChildrenDead`
<!-- direction: Variant: Yngvi Children dead -->

@left Seliph
@right Lana
**Seliph:** {font_0}ラナ･･･
君がユングヴィを継ぐことになるなんて
<!-- lit: TODO -->
**Lana:** {pause 32}{font_0}はい･･･私もこんなことになるとは
思ってもみませんでした
{pause 96}{scroll_all}

でも､セリスのお側でお役に立てるなら
うれしいと思っています
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ラナとはずっと一緒に育ってきたから
･･･でも､運命って不思議だね
<!-- lit: TODO -->
**Lana:** {pause 32}{font_0}ええ･･･本当に
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LoverDead`
<!-- direction: Variant: Yngvi Children alive, spouse dead -->

@left Seliph
@right Lana
**Seliph:** {font_0}ラナ､まさかこんな事になるなんて･･･
<!-- lit: TODO -->
**Lana:** {pause 32}{font_0}ごめんなさい
でも私は{unit1_name}を
愛してしまいました{pause 96}{scroll_all}

今は彼の事以外はかんがえられません
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そうか･･･
それでユングヴィに帰るのか･･･
<!-- lit: TODO -->
**Lana:** {pause 32}{font_0}はい､さようなら､セリス様･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterDead`
<!-- direction: Variant: Yngvi Children alive, Lester dead -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}ラナは怒ってるんだろう
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Lana_End}

#### `Epilogue/Piece_Lana_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Lana
<!-- direction: Seliph on the left, Lana on the right. -->
**Seliph:** {font_0}ラナ･･･ごめん･･･
<!-- lit: TODO -->
**Lana:** {pause 32}{font_0}･･･････
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}

#### `Epilogue/Piece_Lana_End`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Lana -->
{right}{pause 32}{font_0}だってセリス様は･･･
でも､もういいの
{pause 96}{scroll_all}

私はユングヴィへ帰ります
さようなら､セリス様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ラナ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lana_YngviChildrenAlive_LesterAlive`
<!-- direction: Variant: Yngvi Children alive, Lester alive -->

<!-- speaker: Seliph -->
{set_text dialogueEpilogue_Piece_Lana_Start}{font_0}ラナは怒ってるってレスターが言ってた
<!-- lit: TODO -->
{set_text dialogueEpilogue_Piece_Lana_End}

## The Throne Room: Frisia
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Frisia`: {asmc rlASMCSetFrisiaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Arthur
<!-- trigger: Arthur is alive at the end; the variant by who else lives and whom Arthur married -->

#### `Epilogue/AmidArthur`

{set_text dialogueEpilogue_Piece_AmidArthur}

#### `Epilogue/Piece_AmidArthur`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}､きみはフリージだったね
<!-- lit: TODO -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{font_0}はい､レプトール､
ブルーム親子は許せませんが､
フリージ公国の民には罪はないのです{pause 96}{scroll_all}

私は亡くなった母に代わって､
フリージの民を導かねばなりません
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}そして､それができるのは
きみだけなんだ
{pause 96}{scroll}

憎しみからはなにも生まれない
{unit2_name}､私たちはいつまでも友達だよ
<!-- lit: TODO -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/AmidArthur_WithLover`: {set_text dialogueEpilogue_Piece_AmidArthur}{asmc rlASMCEpilogueAmidArthurLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_AmidArthur_NobleA`
<!-- direction: The spouse's reply: a noble-spoken spouse (A) -->

{left}{scroll_all}

<!-- direction: (lover) appears on left. -->
<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もういいでしょう
セリス様もおつかれのようだから
<!-- lit: TODO -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}､そうだな
わかった､行こうか
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}ではセリス様､私たちはまいります
どうか､お元気で･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_AmidArthur_NobleB`
<!-- direction: The spouse's reply: a noble-spoken spouse (B) -->

{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もういいでしょう
セリス様もおつかれのようだから
<!-- lit: TODO -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}､そうだな
わかった､行こうか
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}ではセリス様､私たちは行きます
どうか､お元気で･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_AmidArthur_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､もう行こうよ
退屈しちゃった
<!-- lit: TODO -->
<!-- speaker: Amid / Arthur -->
{right}{pause 32}{unit1_name}{font_0}は相変わらずだな
わかった､行こうか
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (lover) -->
{right}{close_box}{unload_portrait}{left}{pause 32}{font_0}じゃあね､セリス様､
ばいばい･･･
<!-- lit: TODO -->
{pause 96}\

### Tine
<!-- trigger: Tine is alive at the end; the variant by who else lives and whom Tine married -->

#### `Epilogue/LindaTine_BrotherDead`
<!-- direction: Variant: Brother dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}がフリージを継ぐのか･･･
ごめん､辛い思いをさせてしまう
<!-- lit: TODO -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}ううん､母さんのためだもの
私､できるだけのことはやってみる
でもセリス様､助けて下さいね{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}ああ､もちろんさ
手をつないで行こうよ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive`
<!-- direction: Variant: Brother alive -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}も{child_sibling_name}と一緒に行くのか
<!-- lit: TODO -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}私､{child_sibling_name}兄様のお手伝いをしたいの
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は{child_sibling_name}にべったりだものね
<!-- lit: TODO -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}だって･･･､
にいさまのこと好きなんだもの･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LindaTine_BrotherAlive_LoverDead`
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Linda/Tine enters on right. -->
**Seliph:** {unit2_name}{font_0}も{child_sibling_name}と一緒に行くのか
{unit1_name}のことはもう忘れられた？
<!-- lit: TODO -->
<!-- speaker: Linda / Tine -->
{right}{pause 32}{font_0}ううん､まだダメみたい
でも私､がんばります
{pause 96}{scroll_all}

ステキな兄さんにもめぐり会えたし､
いっしょにがんばってみます
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Dozel
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Dozel`: {asmc rlASMCSetDozelEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Lex's Son
<!-- trigger: Lex's Son is alive at the end; the variant by who else lives and whom Lex's married -->

#### `Epilogue/LexSon`

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/Piece_LexChild`
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Lex's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様
私はドズルに戻ります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}の父上はレックス公だったね
ドズルの人々も､
きみの帰りを待っているだろう\
<!-- lit: TODO -->

<!-- speaker: Lex's Child -->
{right}{pause 32}{font_0}はい､ランゴバルト､ダナンの両名は
わがドズル家の名をけがし､
民を苦しめました{pause 96}{scroll_all}

私は､亡き父上にかわって
ドズル公国を再建せねばなりません
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}うん､頼むよ
そして､これか⅛らも私の力になってほしい
<!-- lit: TODO -->
<!-- speaker: Lex's Child -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/LexSon_WithLover`: {set_text dialogueEpilogue_Piece_LexChild}{asmc rlASMCEpilogueLexSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_LexSon_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだなの､
はやく行きましょう！
<!-- lit: TODO -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}一人で行かせるのは可哀想だから
一緒に行ってあげる
ありがたいと思いなさい\
<!-- lit: TODO -->

<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}ちぇ､これだからなぁ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_LexSon_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだですか､
もうそろそろ行かないと･･･
<!-- lit: TODO -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
私も一緒に行きます
あなたの事が心配だから･･･
<!-- lit: TODO -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}そうか､ありがとう{unit1_name}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_LexSon_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､まだぁ？
早くいこっ
<!-- lit: TODO -->
<!-- speaker: Lex's Son -->
{right}{pause 32}{unit1_name}{font_0}？
なんできみが？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}一人にするの､かわいそうだから
一緒に行ってあげるの
ありがたいと思いなさい\
<!-- lit: TODO -->

<!-- speaker: Lex's Son -->
{right}{pause 32}{font_0}ちぇ､これだからなぁ･･･
<!-- lit: TODO -->
{pause 96}\

### Lex's Daughter
<!-- trigger: Lex's Daughter is alive at the end; the variant by who else lives and whom Lex's married -->

#### `Epilogue/LexDaughter_BrotherDead`
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_LexChild}

#### `Epilogue/LexDaughter_BrotherAlive`
<!-- direction: Variant: Brother alive -->

@left Seliph
<!-- speaker: Lex's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私もドズルへまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}も､そうか･･･
でも､たまには
バーハラにあそびに来てほしい\
<!-- lit: TODO -->

<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい､ありがとうございます
街の復興をなしえたら､きっと･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､じゃあ{unit2_name}､元気でね
<!-- lit: TODO -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LexDaughter_BrotherAlive_LoverDead`
<!-- direction: Variant: Brother alive, spouse dead -->

@left Seliph
<!-- direction: Lex's daughter enters on right. -->
<!-- speaker: Lex's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様､私もドズルへまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}も､そうか･･･
さみしいだろうけど､気を落とさないで
<!-- lit: TODO -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい､{unit1_name}も
きっと私を見守ってくれてます
私､負けたりなんか⅛しません{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}うん､それでこそ{unit2_name}だ
じゃあ､元気でね
<!-- lit: TODO -->
<!-- speaker: Lex's Daughter -->
{right}{pause 32}{font_0}はい！　セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

### Iuchar
<!-- trigger: Iuchar is alive at the end; the variant by who else lives and whom Iuchar married -->

#### `Epilogue/Iuchar`

{set_text dialogueEpilogue_Piece_Iuchar}

#### `Epilogue/Piece_Iuchar`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Iuchar
<!-- direction: Seliph on the left, Iuchar on the right. -->
{font_0}セリス王よ､世話になったな
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハン王子､ドズルを頼みます
<!-- lit: TODO -->
**Iuchar:** {pause 32}国に帰るのは辛いことだが
父や兄の罪をつぐなわねばならぬ
民は私を許してくれるだろうか{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}あなたの力があったから
この戦いを勝ち得たのです
{pause 96}{scroll}

人々は知っています
あなたの優しさを､誰よりも
<!-- lit: TODO -->
**Iuchar:** {pause 32}{font_0}セリス王､感謝する
どうかドズルを許してほしい
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}もちろんです､ヨハン王子
グランベルと世界のために､
私に力をか⅛してください\
<!-- lit: TODO -->
**Iuchar:** {pause 32}{font_0}むろんだ､セリス王
ドズル公国はグランベル王家に
永遠の忠誠を誓うと約束しよう{pause 96}\
<!-- lit: TODO -->

- `Epilogue/Iuchar_WithLover`: {set_text dialogueEpilogue_Piece_Iuchar}{asmc rlASMCEpilogueIucharLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Iuchar_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンっ､また感激しちゃってる､
まあ､それがあなたの
いいところなんだけどね\
<!-- lit: TODO -->

<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Creidne / Larcei -->
{font_0}ふふっ､わかっているわよ
私､ヨハン､好きよ
<!-- lit: TODO -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　{unit1_name}私はなんて幸せなんだ！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Iuchar_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンは感激しているのね
ふふっ､あなたらしいわ
<!-- lit: TODO -->
<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (noble) -->
{font_0}わかっています
あなたのきもちは･･･
<!-- lit: TODO -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　{unit1_name}
私はなんて幸せなんだ！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Iuchar_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ヨハンっ､また感激しちゃってる､
まあ､それがあなたの
いいところなんだけどね\
<!-- lit: TODO -->

<!-- speaker: Iuchar -->
{right}{pause 32}{unit1_name}{font_0}､私は･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover (peppy) -->
{font_0}ふふっ､わかっているわよ
私､ヨハン､好きよ
<!-- lit: TODO -->
<!-- speaker: Iuchar -->
{right}{pause 32}{font_0}ああ！　･･･{unit1_name}！
<!-- lit: TODO -->
{pause 96}\

### Iucharba
<!-- trigger: Iucharba is alive at the end; the variant by who else lives and whom Iucharba married -->

#### `Epilogue/Iucharba`

{set_text dialogueEpilogue_Piece_Iucharba}

#### `Epilogue/Piece_Iucharba`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Iucharba
<!-- direction: Seliph on the left, Iucharba on the right. -->
{font_0}セリスよ､世話になった
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハルヴァ王子､ドズルを頼みます
<!-- lit: TODO -->
**Iucharba:** {pause 32}国に帰るのは辛いが
オヤジのつぐないがある
{pause 96}{scroll_all}

まあ､やってみるさ
おまえには感謝してるぜ
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}ヨハルヴァ王子は不思議な人だ
自分の優しさを語ろうとしない
<!-- lit: TODO -->
**Iucharba:** {pause 32}{font_0}ふっ､よせやい
そんな言葉は俺にはにあわねぇ
{pause 96}{scroll_all}

まっ､セリスがんばりなよ
じゃあな､あばよ
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Iucharba_WithLover`: {set_text dialogueEpilogue_Piece_Iucharba}{asmc rlASMCEpilogueIucharbaLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Iucharba_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll_all}

<!-- speaker: Lover (noble) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､
ヨハルヴァはてれているの
この人は不器用だから･･･{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{font_0}ははは､わかっているさ
{unit1_name}も､元気でね
ヨハルヴァを頼むよ\
<!-- lit: TODO -->

<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､こんなひと､
ほうってはおけません
私がしっか⅛り見守ります{pause 96}{scroll_all}

では､セリス様もお元気で
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Iucharba_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll_all}

<!-- speaker: Lover (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､
ヨハルヴァはてれているの
この人はシャイだから･･･{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{font_0}ははは､わかっているさ
{unit1_name}も､元気でね
ヨハルヴァを頼むよ\
<!-- lit: TODO -->

<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､こんなひと､
ほうってはおけないもの
私がしっか⅛り見守ってあげる{pause 96}{scroll_all}

では､セリス様も元気でねっ
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Edda
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Edda`: {asmc rlASMCSetEddaEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Claude's Son
<!-- trigger: Claude's Son is alive at the end; the variant by who else lives and whom Claude's married -->

#### `Epilogue/ClaudeSon`

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/Piece_ClaudeChild`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}はエッダに帰るのか
<!-- lit: TODO -->
<!-- speaker: Claude's Child -->
{right}{pause 32}{font_0}はい､父クロードの遺志を継ぎ
エッダ公国を復興させます
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}エッダ教団の力は大きい
どうかグランベルと世界のために､
聖なるいのりを唱えてほしい\
<!-- lit: TODO -->

<!-- speaker: Claude's Child -->
{right}{pause 32}{font_0}はい､セリス様！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/ClaudeSon_WithLover`: {set_text dialogueEpilogue_Piece_ClaudeChild}{asmc rlASMCEpilogueClaudeSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_ClaudeSon_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､子供達は私にまかせて
あの子たちの母代わりとなって
立派に育ててみせるわ\
<!-- lit: TODO -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ふふっ､心配しないで
私は孤児達を
自分の子供だと思っています！{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_ClaudeSon_JeanneNanna`
<!-- direction: The spouse's reply: Jeanne or Nanna -->

{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}様､私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせますから\
<!-- lit: TODO -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{unit2_name}{font_0}､心配しないで
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_ClaudeSon_LindaTine`
<!-- direction: The spouse's reply: Linda or Tine -->

{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせます\
<!-- lit: TODO -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{unit2_name}{font_0}､心配しないで
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_ClaudeSon_MuirneLana`
<!-- direction: The spouse's reply: Muirne or Lana -->

{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}様､私は孤児達を救います
あの子たちの母代わりとなって
立派に育ててみせますから\
<!-- lit: TODO -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
心配しないで･･･
私はあの子たちを
自分の子供だと思っています{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_ClaudeSon_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}あたしは孤児達をたすけるわ
あの子たちの母代わりとなって
立派に育ててみせるから\
<!-- lit: TODO -->

<!-- speaker: Claude's Son -->
{right}{pause 32}{unit1_name}{font_0}･･･大丈夫？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{unit2_name}{font_0}､心配しないでよ
あたしだって､やるときには
やるんだからねっ{pause 96}\
<!-- lit: TODO -->

### Claude's Daughter
<!-- trigger: Claude's Daughter is alive at the end; the variant by who else lives and whom Claude's married -->

#### `Epilogue/ClaudeDaughter_BrotherDead`
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_ClaudeChild}

#### `Epilogue/ClaudeDaughter_BrotherAlive`
<!-- direction: Variant: Brother alive -->

{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}

#### `Epilogue/Piece_ClaudeDaughter_BrotherAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}もエッダに･･･
<!-- lit: TODO -->
<!-- speaker: Claude's Daughter -->
{right}{pause 32}{font_0}はい､エッダの修道院で
戦いに倒れた人々を弔いたいのです
<!-- lit: TODO -->

#### `Epilogue/Piece_ClaudeDaughter_End`
<!-- direction: Spliced into the ending above -->

{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか､{unit2_name}らしいね
私からも礼を言う､ありがとう
<!-- lit: TODO -->
<!-- speaker: Claude's Daughter -->
{right}{pause 32}{font_0}セリス様も､どうか､お元気で･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/ClaudeDaughter_BrotherAlive_LoverDead`
<!-- direction: Variant: Brother alive, spouse dead -->

<!-- speaker: Claude's Daughter -->
{set_text dialogueEpilogue_Piece_ClaudeDaughter_BrotherAlive}{font_0}もちろん､{unit1_name}の事も･･･{set_text dialogueEpilogue_Piece_ClaudeDaughter_End}
<!-- lit: TODO -->

## The Throne Room: Velthomer
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Velthomer`: {asmc rlASMCSetVelthomerEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Azel's Son
<!-- trigger: Azel's Son is alive at the end; the variant by who else lives and whom Azel's married -->

#### `Epilogue/AzelSon`

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/Piece_AzelChild`
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Azel's Child -->
{right}{open_box}{load_unit2_portrait}{font_0}セリス様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}､きみには
一番辛い役目を押しつけてしまった
すまないと思ってる\
<!-- lit: TODO -->

<!-- speaker: Azel's Child -->
{right}{pause 32}{font_0}いえ､
ヴェルトマー公爵家の生き残りとして､
{pause 96}{scroll_all}

一族がおか⅛した罪を
つぐなわねばなりません
{pause 96}{scroll}

それはわが父､
アゼル公の願いでもあります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}､私はもう
アルヴィス卿をうらんではいない
{pause 96}{scroll}

彼は運命に押しつぶされた哀れな人だ
手厚く弔ってあげてほしい
<!-- lit: TODO -->
<!-- speaker: Azel's Child -->
{right}{pause 32}{font_0}セリス様･･･
ありがとうございます
{pause 96}{scroll_all}

私は､このヴェルトマー家の
｢炎の紋章｣こそが⅛｢正義のしるしだ｣と
世の中の人々に言われるよう､{pause 96}{scroll}

がんばっていきたいと思います
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/AzelSon_WithLover`: {set_text dialogueEpilogue_Piece_AzelChild}{asmc rlASMCEpilogueAzelSonLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_AzelSon_CreidneLarcei`
<!-- direction: The spouse's reply: Creidne or Larcei -->

{scroll}

<!-- speaker: Unit1 (creidne / Larcei) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: TODO -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (creidne / Larcei) -->
{font_0}ええ､あなたを一人では行かせない
{pause 96}{scroll}

私たち二人なら､
どんなに辛いことがあっても､
乗りこえて行けるわ{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_AzelSon_JeanneNanna`
<!-- direction: The spouse's reply: Jeanne or Nanna -->

{scroll}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: TODO -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (jeanne / Nanna) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょう{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_AzelSon_LindaTine`
<!-- direction: The spouse's reply: Linda or Tine -->

{scroll}

<!-- speaker: Unit1 (linda / Tine) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: TODO -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (linda / Tine) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょ{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_AzelSon_MuirneLana`
<!-- direction: The spouse's reply: Muirne or Lana -->

{scroll}

<!-- speaker: Unit1 (muirne / Lana) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: TODO -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (muirne / Lana) -->
{font_0}ええ､あなたを一人では行かせません
私たち二人なら､どんなに辛いことでも
がまんできるはずです！{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Lover_AzelSon_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- speaker: Unit1 (peppy) -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､私もヴェルトマーに行く
<!-- lit: TODO -->
<!-- speaker: Azel's Son -->
{right}{pause 32}{unit1_name}{font_0}が？･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Unit1 (peppy) -->
{font_0}うん､あなた一人を行かせない！
私たち二人なら､どんなに辛いことでも
がまんできるでしょ！{pause 96}\
<!-- lit: TODO -->

### Azel's Daughter
<!-- trigger: Azel's Daughter is alive at the end; the variant by who else lives and whom Azel's married -->

#### `Epilogue/AzelDaughter_BrotherDead`
<!-- direction: Variant: Brother dead -->

{set_text dialogueEpilogue_Piece_AzelChild}

#### `Epilogue/AzelDaughter_BrotherAlive`
<!-- direction: Variant: Brother alive -->

{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{pause 96}{scroll}

<!-- speaker: Seliph -->
{font_0}でも､ヴェルトマー公国は
きみたち二人の手にかかっている
がんばって再建してほしい\
<!-- lit: TODO -->

<!-- speaker: Azel's Daughter -->
{right}{pause 32}はい､おまかせ下さい
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_AzelDaughter_BrotherAlive`
<!-- direction: Spliced into the ending above -->

@left Seliph
{right}{open_box}{load_unit2_portrait}\
<!-- direction: Seliph on the left. -->
**Seliph:** {unit2_name}{font_0}もヴェルトマーだね
どうか元気でね
<!-- lit: TODO -->
<!-- speaker: Azel's Daughter -->
{right}{pause 32}{font_0}はい､でもさみしくなったら
バーハラに遊びに来てもいいですか？
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}もちろんさ､いつでもおいでよ
<!-- lit: TODO -->

#### `Epilogue/AzelDaughter_BrotherAlive_LoverDead`
<!-- direction: Variant: Brother alive, spouse dead -->

<!-- speaker: Azel's Daughter -->
{set_text dialogueEpilogue_Piece_AzelDaughter_BrotherAlive}{right}{pause 32}{unit1_name}{font_0}､死んじゃったし､
ちょっと悲しいの
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}きもちはわかるよ､でも元気を出して
{pause 96}{scroll}

ヴェルトマーは
きみたちの手にかかっている､
二人でがんばってほしい\
<!-- lit: TODO -->

<!-- speaker: Azel's Daughter -->
{right}{pause 32}{font_0}はい､おまかせ下さい
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Chalphy
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Chalphy`: {asmc rlASMCSetChalphyEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Oifey
<!-- trigger: Oifey is alive at the end; the variant by who else lives and whom Oifey married -->

#### `Epilogue/Oifey`

{set_text dialogueEpilogue_Piece_Oifey}

#### `Epilogue/Piece_Oifey`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Oifey
<!-- direction: Seliph on the left, Oifey on the right. -->
{font_0}ではセリス様､
私はシアルフィにまいります
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}えっ､なぜだオイフェ！？
私にはあなたが必要だ
{pause 96}{scroll}

ずっと私のそばにいてくれるものと
思っていた！
<!-- lit: TODO -->
**Oifey:** {pause 32}{font_0}いえ､セリス様
あなたはもう立派にやって行けます
{pause 96}{scroll_all}

それに､私はセリス様に代わって
シアルフィ公国を守らねばなりません
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}シアルフィ･･･そうだった
確かにオイフェの言うとおりだ
{pause 96}{scroll}

私が公国を継げない以上､
公爵家の血につながるあなたしか､
シアルフィには残されていない{pause 96}{scroll}

残念だけどあきらめるしかないのか･･･
<!-- lit: TODO -->
**Oifey:** {pause 32}{font_0}ご安心下さい､
私はシアルフィから
セリス様をお守りします{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}オイフェ
あなたは父をしらない私にとって､
まさに､父上そのものだった{pause 96}{scroll}

私に軍略をおしえ､
騎士としての行いをおしえ､
そして優しさをおしえてくれた{pause 96}{scroll}

あなたには感謝の言葉すら
思いうかばない･･･
<!-- lit: TODO -->
**Oifey:** {pause 32}{font_0}セリス様･･･､
私はあなたの父上にご恩があるのです{pause 96}{scroll_all}

シグルド様は孤児となった私を引き取り
弟のように可愛がってくださいました
{pause 96}{scroll}

それなのに私は･･･
シグルド様の最期も見とどけられず
･･･おろかものでした{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}オイフェ･･･泣かないでよ･･･
ぼくだって･･･
<!-- lit: TODO -->
**Oifey:** {pause 32}{font_0}はっ･･･申し訳ありません
では､セリス様･･･どうか･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}うん､オイフェも元気でね･･･
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/Oifey_WithLover`: {set_text dialogueEpilogue_Piece_Oifey}{asmc rlASMCEpilogueOifeyLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Oifey_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{scroll}

<!-- direction: Oifey's noble lover enters on right. -->
<!-- speaker: Lover (noble) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､オイフェ様のことは
私におまかせ下さい！
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そうか･･･{unit1_name}も
シアルフィに行ってくれるのか
<!-- lit: TODO -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい､オイフェ様には休息が必要です
しばらくは､
しずかに休ませてあげたいのです{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{font_0}そうだね､きみの言うとおりだ
{unit1_name}､オイフェを頼んだよ
<!-- lit: TODO -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Oifey_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{scroll}

<!-- direction: Oifey's peppy lover enters on right. -->
<!-- speaker: Lover (peppy) -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､オイフェ様のことは
あたしにまかせて下さい！
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}そうか･･･{unit1_name}も
シアルフィに行ってくれるのか
<!-- lit: TODO -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}うん､オイフェ様には休息が必要だから､
しばらくは､
しずかに休ませてあげたいの{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{font_0}そうだね､きみの言うとおりだ
{unit1_name}､オイフェを頼んだよ
<!-- lit: TODO -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}{font_0}はい！　セリス様！！
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Silesse
<!-- trigger: The Final Chapter's ending, in the throne room -->
<!-- setting: INT. BELHALLA — THE CLOISTER (backdrop) -->

- `Epilogue/Silesse`: {asmc rlASMCSetSilesseEpilogue}{asmc rlASMCLoadEpilogueDialogue}

### Ced
<!-- trigger: Ced is alive at the end; the variant by who else lives and whom Ced married -->

#### `Epilogue/HawkCed`

{set_text dialogueEpilogue_Piece_HawkCed}

#### `Epilogue/Piece_HawkCed`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Ced
<!-- speaker: Ced / Hawk -->
{font_0}セリス様､おそくなりましたが
我々も失礼します
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {unit2_name}{font_0}はシレジアに帰るのか
<!-- lit: TODO -->
<!-- speaker: Ced / Hawk -->
**Ced:** {pause 32}{font_0}はい､国には大勢の人々が待っています
{pause 96}{scroll_all}

私も彼らと共に
シレジアの復興に
力を尽くすつもりでいます{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {font_0}そうか､
きみの力があればシレジアは安心だね
では､元気で､勇者{unit2_name}\
<!-- lit: TODO -->
<!-- speaker: Ced / Hawk -->
**Ced:** {pause 32}はい､セリス様も！
<!-- lit: TODO -->
{pause 96}\

- `Epilogue/HawkCed_WithLover`: {set_text dialogueEpilogue_Piece_HawkCed}{asmc rlASMCEpilogueCedLoverCall}
<!-- direction: Variant: married -->

#### `Epilogue/Lover_Ced_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

{left}{scroll_all}

<!-- direction: (lover) enters on right. -->
<!-- speaker: Seliph -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}あれ？　{unit1_name}､
きみも行くのか？
<!-- lit: TODO -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}ええ､{unit2_name}様と･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･おめでとう
二人の幸せをいのってるよ
<!-- lit: TODO -->
<!-- speaker: Unit1 (noble) -->
{right}{pause 32}{font_0}はい､ありがとうございます
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_Ced_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

{left}{scroll_all}

<!-- speaker: Seliph -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{font_0}あれ？
{unit1_name}､きみも行くのか？
<!-- lit: TODO -->
<!-- speaker: Unit1 (peppy) -->
{right}{pause 32}{font_0}うん､{unit2_name}様と･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}そうか･･･おめでとう
二人の幸せをいのってるよ
<!-- lit: TODO -->
<!-- speaker: Unit1 (peppy) -->
{right}{pause 32}{font_0}ありがとう､セリス様
<!-- lit: TODO -->
{pause 96}\

### Fee
<!-- trigger: Fee is alive at the end; the variant by who else lives and whom Fee married -->

#### `Epilogue/HerminaFee_LoverDead`
<!-- direction: Variant: spouse dead -->

<!-- speaker: Fee / Hermina -->
{set_text dialogueEpilogue_HerminaFee_LoverDead_Start}元気じゃない･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{unit1_name}{font_0}のこと？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
{right}{pause 32}{font_0}うん･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}ごめん､{unit2_name}を悲しませて
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
{right}{pause 32}{font_0}いいえ､
セリス様が悪いわけじゃありません
ごめんなさい､私､もう行きます･･･{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{pause 12}{right}{close_box}{unload_portrait}{pause 24}{left}{unit2_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/HerminaFee_LoverDead_Start`
<!-- direction: Spliced into the ending above -->

@left Seliph
@right Fee
**Seliph:** {unit2_name}{font_0}もシレジアに帰るんだろう？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}はい･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ペガサスのマーニャは元気？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}元気です･･･
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は？
<!-- lit: TODO -->
**Fee:** {pause 32}\

#### `Epilogue/HerminaFee`

@left Seliph
@right Fee
**Seliph:** {unit2_name}{font_0}もシレジアに帰るんだろう？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}はいっ
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ペガサスのマーニャは元気？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}元気だよ
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{unit2_name}{font_0}は？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}もち､元気だよ
<!-- lit: TODO -->
{pause 96}\
**Seliph:** {scroll_all}
{font_0}ははは､{unit2_name}らしいや
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}あたしから元気を取り上げたら
なにも残んないって､
セリス様･･･言いたいんでしょ{pause 96}\
<!-- lit: TODO -->
**Seliph:** {scroll_all}
{font_0}あれっ､なぜわかった？
<!-- lit: TODO -->
<!-- speaker: Fee / Hermina -->
**Fee:** {pause 32}{font_0}もぉー､ひどいんだから
じゃあ､さよならっ
セリス様も､元気でね！{pause 96}\
<!-- lit: TODO -->

### Lewyn's Son
<!-- trigger: Lewyn's Son is alive at the end; the variant by who else lives and whom Lewyn's married -->

#### `Epilogue/LewynSon_SisterDead`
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
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだろ､{unit2_name}\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}･･･父上･･････
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_LewynSon_Start2`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Lewyn's Son -->
{set_text dialogueEpilogue_Piece_LewynSon_Start1}{font_0}はい､父上は私の誇りです
私も早く､父上のような人になりたいと
願っています{pause 96}\
<!-- lit: TODO -->

#### `Epilogue/Piece_LewynSon_Start1`
<!-- direction: Spliced into the ending above -->

@left Seliph
<!-- direction: Seliph on the left. -->
<!-- speaker: Lewyn's Son -->
{right}{open_box}{load_unit2_portrait}{font_0}ではセリス様
私も父上と共に､シレジアに帰ります
いろ⅛いろとお世話になりました{pause 96}{scroll}
<!-- lit: TODO -->

**Seliph:** {unit2_name}{font_0}はいいね
レヴィンのような父親が
いてくれるん⅛だもの{right}{pause 32}\
<!-- lit: TODO -->

#### `Epilogue/Piece_LewynSon_NoLover`
<!-- direction: Spliced into the ending above -->

<!-- speaker: Old Lewyn -->
{unit2_name}{font_0}､私はシレジアへは行かぬ
シレジアはおまえが治めよ\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}えっ､どうしてですか､父上！
もう戦いは終わったのです
一緒に国へお戻り下さい！！{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Old Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: TODO -->
{right}{pause 32}\

#### `Epilogue/LewynSon_SisterDead_WithLover`
<!-- direction: Variant: Sister dead, married -->

{set_text dialogueEpilogue_Piece_LewynSon_Start2}{scroll_all}

{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{asmc rlASMCEpilogueLewynSonLoverCall}{left}{scroll_all}

{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{unit1_name}{font_0}､{unit2_name}を頼ん⅛だぞ
私はシレジアへは行かぬ
シレジアはおまえ達二人で治めよ\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Son -->
{pause 32}{right}{close_box}{unload_portrait}{open_box}{load_unit2_portrait}{font_0}えっ､どうしてですか､父上！
もう戦いは終わったのです
一緒に国へお戻り下さい！！{pause 96}\
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: TODO -->
<!-- speaker: Lewyn's Son -->
{right}{pause 32}私にはわか⅛りません
シレジアには父上が必要なのです
{pause 96}{scroll_all}

どうか､どうかお願いです
シレジアにお戻り下さい！
<!-- lit: TODO -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだな､{unit2_name}\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Son -->
{pause 32}{right}{font_0}･･･父上･･････
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive`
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
<!-- lit: TODO -->

<!-- speaker: Lewyn -->
**OldLewyn:** {font_0}くどいぞ､{unit2_name}
私をこまらせるな
{pause 96}{scroll}

おまえはもう気付いているはずだ
そうだろ､{unit2_name}\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Son -->
{right}{pause 32}{font_0}･･･父上･･････
<!-- lit: TODO -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LewynSon_SisterAlive_WithLover`
<!-- direction: Variant: Sister alive, married -->

{set_text dialogueEpilogue_LewynSon_SisterDead_WithLover}{left}{scroll_all}

<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_LewynSon_Noble`
<!-- direction: The spouse's reply: a noble-spoken spouse -->

<!-- speaker: Lover (noble) -->
{font_0}セリス様､
わたしも{unit2_name}とともに
シレジアにまいります{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{unit1_name}も？･･･
そうか､それはよかった
{pause 96}{scroll}

{unit2_name}と力をあわせ
シレジアの人々をたすけてほしい
<!-- lit: TODO -->
<!-- speaker: Lover (noble) -->
{right}{pause 32}はい､セリス様！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Lover_LewynSon_Peppy`
<!-- direction: The spouse's reply: a spirited spouse -->

<!-- speaker: Lover (peppy) -->
{font_0}セリス様､
わたしも{unit2_name}と一緒に
シレジアに行きます{pause 96}{scroll}
<!-- lit: TODO -->

<!-- speaker: Seliph -->
{left}{unit1_name}も？･･･
そうか､それはよかった
{pause 96}{scroll}

{unit2_name}と力をあわせ
シレジアの人々をたすけてほしい
<!-- lit: TODO -->
<!-- speaker: Lover (peppy) -->
{right}{pause 32}うん､あたし､がんばりますっ
<!-- lit: TODO -->
{pause 96}\

### Lewyn's Daughter
<!-- trigger: Lewyn's Daughter is alive at the end; the variant by who else lives and whom Lewyn's married -->

#### `Epilogue/LewynDaughter_Priority`
<!-- direction: Variant: ruling -->

@left Seliph
<!-- speaker: Lewyn's Daughter -->
{right}{open_box}{load_unit2_portrait}{font_0}ではセリス様
私も父上と共に､シレジアに帰ります
いろ⅛いろとお世話になりました{pause 96}{scroll}
<!-- lit: TODO -->

{left}{close_box}{unload_portrait}
@left OldLewyn
<!-- speaker: Lewyn -->
{unit2_name}{font_0}､私はシレジアへは行かぬ
シレジアはおまえが治めよ\
<!-- lit: TODO -->

<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}えっ､どうして
もう戦いは終わったのでしょう
一緒に国へお戻り下さい！！{pause 96}\
<!-- lit: TODO -->
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}いや､私の役目は終わったのだ
{pause 96}{scroll}

他の国々がそうであるように
シレジアもまた
生まれ変わらねばならない{pause 96}{scroll}

そのためには､
おまえのような若い力が必要だ
<!-- lit: TODO -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}わたしには､わか⅛りません
シレジアには･･･いえ､
わたしには､父上が必要なのです{pause 96}{scroll_all}

どうか､どうか､お願いです
わたしと共にシレジアにお戻り下さい！
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
**OldLewyn:** {unit2_name}{font_0}･･･頼む･･･
これ以上､私を困らせないでくれ･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}･･･お父さま･･････
<!-- lit: TODO -->
{pause 96}\
**OldLewyn:** {scroll_all}
<!-- speaker: Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/LewynDaughter_NoPriority`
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
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lewyn -->
{left}{unit2_name}{font_0}､･･･頼む･･･
これ以上､私を困らせないでくれ･･･
<!-- lit: TODO -->
<!-- speaker: Lewyn's Daughter -->
{right}{pause 32}{font_0}･･･お父さま･･････
<!-- lit: TODO -->
{pause 96}{set_text dialogueEpilogue_Piece_LewynDaughter_NoPriority_End}

#### `Epilogue/Piece_LewynDaughter_NoPriority_End`
<!-- direction: Spliced into the ending above -->

{left}{scroll_all}

<!-- speaker: Old Lewyn -->
{font_0}･･･もはや､話すことはない
行け！　シレジアを頼ん⅛だぞ･･･
<!-- lit: TODO -->
{pause 96}\

## The Throne Room: Lewyn's Farewell
<!-- trigger: The Final Chapter's ending, after the regions -->

#### `Epilogue/Ending`

{set_speed 6}{set_text_sound $03}\
@left Seliph
@right OldLewyn
<!-- direction: Lewyn speaks first, though Seliph is on the left. -->
{font_0}･･･ではセリスよ､名残は惜しいが
私も旅立つとしよう
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}レヴィン･･･ありがとう･･･､
あなたは､私たち幼い者を
ずっと見守っていてくれた{pause 96}{scroll}

本当に､感謝しています
<!-- lit: TODO -->
**OldLewyn:** {pause 32}私は､みずからの務めを果たしたまで
私は風､暖かい光を導く風
{pause 96}{scroll_all}

そして光は､
おまえ達一人一人の心の中にある
<!-- lit: TODO -->
{pause 96}{scroll}

**Seliph:** {font_0}はい､わかっています
竜族は人間世界に関与することを
恐れているとききました{pause 96}{scroll}

でも､あなたは､その掟を破ってまで
われらを導いてくれた
{pause 96}{scroll}

私たちは､この大地があるかぎり､
あなたのご恩を忘れません
<!-- lit: TODO -->
{pause 96}{scroll}

レヴィン･･･いや･･･
はるかなる異国の戦士､
風のフォルセティよ･･･{pause 192}\
<!-- lit: TODO -->

## The World Map
<!-- trigger: After the throne room: the epilogue world map -->

### New Thracia
<!-- direction: Fade in on the map; the camera pans to New Thracia; **the united peninsula lights up**. -->

#### `EpilogueWorldMap/WorldMap_NewThracia_Inherited`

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
<!-- lit: TODO -->
<!-- note: The closing lines of the script, after all pieces. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifNoLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceLeifLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndInherited}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndCheckLeifAndAltenaAlive}トラキア半島に生まれた新しい国､
その名を､新トラキア王国といった｡
<!-- lit: TODO -->

<!-- note: No portrait. -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}リーフの恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Finn`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}槍騎士フィン{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Hannibal`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ハンニバル将軍{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpre`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}若き司祭{unit1_name}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_CharlotCoirpreLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Asaello`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}弓戦士アサエロ{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_AsaelloLover`

{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}
{font_0}その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_Daisy`

{nl}
<!-- note: No lover piece for Daisy in this scene. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}足をあらった盗賊デイジー{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndInherited`

{font_0}たちも協力して
新しい国の建設に力を尽くした｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndLeifAndAltenaAlive`

{wm_load_portrait WM_PortraitSlot1, PortraitAltena}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}アルテナは､王となったリーフの願いで､
旧トラキア領の復興を託された｡{pause 20}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}
{font_0}そして彼女は自分をいつくしみ､
育ててくれたこのトラキアの大地を
生涯､愛し続けたという｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_NewThracia_NoInheritors`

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
<!-- lit: TODO -->
<!-- note: The closing lines of the script. -->
{asmc rlASMCEpilogueWorldMapNewThraciaPieceStart}{asmc rlASMCEpilogueWorldMapNewThraciaPieceFinn}{asmc rlASMCEpilogueWorldMapNewThraciaPieceHannibal}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpre}{asmc rlASMCEpilogueWorldMapNewThraciaPieceCharlotCoirpreLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaello}{asmc rlASMCEpilogueWorldMapNewThraciaPieceAsaelloLover}{asmc rlASMCEpilogueWorldMapNewThraciaPieceDaisy}{asmc rlASMCEpilogueWorldMapNewThraciaPieceEndNoInheritors}この後､トラキア半島は
グランベル王国トラキア地方として､
平和な時代を迎えることになる｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Piece_NewThracia_EndNoInheritors`

{font_0}たちに､
この国の未来を託したのである｡
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Piece_NewThracia_Start`: {font_0}そして､
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Piece_NewThracia_LeifNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Isaach
<!-- direction: The camera pans north; **Isaach lights up**. -->

#### `EpilogueWorldMap/WorldMap_Isaach_Inherited`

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
<!-- lit: TODO -->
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
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvin`

{nl}
<!-- note: Only the name. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvinLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_ScathachDalvinLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_LarceiCreidne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Deimne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ディムナ{asmc rlASMCEpilogueWorldMapIsaachPieceDeimneLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_DeimneLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_Muirne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}マナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_NoInheritors`

{font_0}イザークは王位を継ぐべき
<!-- lit: TODO -->
<!-- note: No portrait. -->
{wm_highlight WMH_Isaach}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsSubstitutes}{asmc rlASMCEpilogueWorldMapIsaachPieceNoInheritorsChildren}{wm_clear_highlight}{font_0}この国を第二の祖国と信じる
セリスにとって､
人々の悲しみはこらえようもなかった｡
人々はセリスに願った｡
この国を見捨てないでと
彼にすがったのである｡
セリスは人々の願いをきき入れて､{asmc rlASMCEpilogueWorldMapIsaachPieceScathachDalvin}{asmc rlASMCEpilogueWorldMapIsaachPieceLarceiCreidne}{asmc rlASMCEpilogueWorldMapIsaachPieceDeimne}{asmc rlASMCEpilogueWorldMapIsaachPieceMuirne}{asmc rlASMCEpilogueWorldMapIsaachPieceEndNoInheritors}
<!-- lit: TODO -->
<!-- note: The last lines of the script. -->
この国を統治した｡
そして､まずしかったこの国に
善政をしき､やがて､
大陸中央と変わらぬほどの豊かさを
もたらすことになるのである｡
のちにイザークは
グランベル王国の一地方として､
セリスと共に生きる道を選ぶのである｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsSubstitutes`

{font_0}シャナン王子を失い､絶望の中にあった｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Isaach_Piece_NoInheritorsChildren`

<!-- note: The checks are on the unit state of Scathach, not on the children as a group. -->
{font_0}シャナン王子､スカサハ､ラクチェたちの
すべてを失い､絶望の中にあった｡
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_EndInherited`: {font_0}などとともに
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_EndNoInheritors`: {font_0}などの協力を得て､
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Isaach_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Augustria
<!-- direction: The camera pans west; **Augustria lights up**. -->

#### `EpilogueWorldMap/WorldMapAgustria`

{font_0}アグストリアは内乱のあと
{wm_highlight WMH_Agustria}{font_0}グランベルに併合されて
きびしい圧政のもとにあった｡
<!-- lit: TODO -->
{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapAgustriaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapAgustriaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMap_Agustria_Inherited`

{font_0}それゆえに､新しい統一国家の建設は
人々すべての願いであり､
その願いは英雄エルトシャンの
ノディオン王家に託されていた｡
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}人々は{unit1_name}の帰国を
熱狂して迎えた｡{asmc rlASMCEpilogueWorldMapAgustriaPieceRulerNoLover}
それは､{unit1_name}の中に
若き日のエルトシャン王の姿を
見いだしたからである｡{asmc rlASMCEpilogueWorldMapAgustriaPieceStart}{asmc rlASMCEpilogueWorldMapAgustriaPieceRulersLover}{asmc rlASMCEpilogueWorldMapAgustriaPieceLayleaLene}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristan}{asmc rlASMCEpilogueWorldMapAgustriaPieceNannaJeanne}{asmc rlASMCEpilogueWorldMapAgustriaPieceEnd}
<!-- lit: TODO -->
<!-- note: The end of the script, after the pieces. -->
やがてアグストリアは
{unit1_name}王のもと
グランベルの最も有力なパートナーとして
空前の発展をとげるのである｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_Start`

{nl}
{unit1_name}{font_0}は､ともに帰国した\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_LayleaLene`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristan`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}騎士{unit1_name}{asmc rlASMCEpilogueWorldMapAgustriaPieceDiarmuidTristanLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_DiarmuidTristanLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_NannaJeanne`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_Piece_End`

{font_0}などとともに､
統一アグストリアの再建に力を尽くす｡\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Agustria_NoInheritors`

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
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Agustria_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Verdane
<!-- direction: The camera pans south; **Verdane lights up**. -->

#### `EpilogueWorldMap/WorldMapVerdane`

{font_0}ヴェルダン王国は
{wm_highlight WMH_Verdane}帝国の圧政下においても､
ほとんどかえりみられる事なく
打ち捨てられていたという｡
{wm_clear_highlight}各部族は争いをくり返し
治安はみだれ､
盗賊団があばれ回っていた｡
<!-- lit: TODO -->
<!-- note: After the Inherited/NoInheritors text. -->
{asmc rlASMCEpilogueWorldMapVerdaneCheckNoInheritors}{asmc rlASMCEpilogueWorldMapVerdaneCheckInherited}森と湖の国ヴェルダン
その美しい緑はシグルドのいのり､
そのすきとおった水は
ディアドラの涙だと
この国の人達は信じている･･･｡
<!-- lit: TODO -->
{scroll}

#### `EpilogueWorldMap/WorldMap_Verdane_Inherited`

{font_0}そんな中で､
英雄ジャムカ王子の血を引く
<!-- lit: TODO -->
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
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Verdane_NoInheritors`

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
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Verdane_Piece_JamkeSonNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Silesse
<!-- direction: The camera pans northeast; **Silesse lights up**. -->

#### `EpilogueWorldMap/WorldMap_Silesse_Inherited`

長らく帝国の支配下にあったシレジアでは､
{wm_highlight WMH_Silesse}{pause 2}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}帰国した{unit1_name}が王位につき､
荒れ果てた国土の復興に力を注いでいた｡
<!-- lit: TODO -->
<!-- note: The close of the script, after the pieces. -->
{asmc rlASMCEpilogueWorldMapSilessePieceRulerNoLover}{wm_clear_highlight}{pause 10}{asmc rlASMCEpilogueWorldMapSilessePieceStart}{asmc rlASMCEpilogueWorldMapSilessePieceRulersLover}{asmc rlASMCEpilogueWorldMapSilessePieceRulersSister}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawk}{asmc rlASMCEpilogueWorldMapSilessePieceFeeHermina}{asmc rlASMCEpilogueWorldMapSilessePieceEnd}美しい大地と､平和を愛する人々｡
レヴィンがその命をかけて守ろうとした
シレジア王国は､ここにようやく､
完成されようとしていた｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_RulersSister`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}王女{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawk`

{nl}
<!-- direction: Both portraits then fade out. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}風の魔道士{unit1_name}{asmc rlASMCEpilogueWorldMapSilessePieceCedHawkLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_CedHawkLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_FeeHermina`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}天馬騎士{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_Piece_End`

{font_0}たちの､
希望に満ちた笑顔があった｡
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Silesse_NoInheritors`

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
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Silesse_Piece_Start`: {font_0}そのかたわらには､
<!-- lit: TODO -->

- `EpilogueWorldMap/WorldMap_Silesse_Piece_RulerNoLover`: {pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}

### Grannvale
<!-- direction: The camera pans south to Grannvale. -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Start`

<!-- note: The opening of the list. -->
{font_0}そしてグランベルには{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelChildren}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIuchar}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharba}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRuler}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersSister}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLester}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLana}{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifey}{clear_wmm WMM_Slot6}
<!-- lit: TODO -->
{font_0}が､それぞれ戻り
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_Ruler`

{nl}
{wmm [180, 12], WMM_Slot6, WMM_VelthomerChP}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヴェルトマーに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceVelthomerAzelSonLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelSonLover`

{nl}
<!-- note: This formula is the same in every "…RulersLover" piece below. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Velthomer_AzelChildren`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_Ruler`

{clear_wmm WMM_Slot6}
{wmm [76, 20], WMM_Slot6, WMM_Frisia}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}フリージに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceFrisiaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Frisia_RulersSister`

{nl}
<!-- note: Arthur's sister (Tine/Linda). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_Ruler`

{clear_wmm WMM_Slot6}
{wmm [190, 100], WMM_Slot6, WMM_Edda}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}エッダに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceEddaRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Edda_RulersSister`

{nl}
<!-- note: Claude's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Ruler`

{clear_wmm WMM_Slot6}
{wmm [116, 52], WMM_Slot6, WMM_Dozel}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ドズルに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_RulersSister`

{nl}
<!-- note: Lex's daughter. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iuchar`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハン{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_Iucharba`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ヨハルヴァ{asmc rlASMCEpilogueWorldMapGrannvalePieceDozelIucharbaLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Dozel_IucharbaLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Ruler`

{clear_wmm WMM_Slot6}
{wmm [52, 148], WMM_Slot6, WMM_Yngvi}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}ユングヴィに{unit1_name}{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviRulersLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_RulersSister`

{nl}
<!-- note: Febal's sister (Patty). -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､{unit1_name}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lester`

{nl}
<!-- note: Name written directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}レスター{asmc rlASMCEpilogueWorldMapGrannvalePieceYngviLesterLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_LesterLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Yngvi_Lana`

{nl}
<!-- note: Name directly. -->
{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}そして､ラナ{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_Oifey`

{clear_wmm WMM_Slot6}
{wmm [124, 132], WMM_Slot6, WMM_Chalphy}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}シアルフィに聖騎士オイフェ{asmc rlASMCEpilogueWorldMapGrannvalePieceChalphyOifeyLover}{pause 40}{wm_fade_out_portrait WM_PortraitSlot1}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_Chalphy_OifeyLover`

{nl}
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}{font_0}と､その恋人{unit1_name}\
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMapGrannvale`

<!-- direction: Belhalla is marked; then Seliph's portrait fades in and **Grannvale lights up**. -->
{pause 2}{asmc rlASMCEpilogueWorldMapGrannvalePieceStart}{pause 20}{wmm [140, 28], WMM_Slot6, WMM_Belhalla}{pause 20}{font_0}グランベル王国のバーハラ王朝には､
{wm_load_portrait WM_PortraitSlot1, PortraitSeliph}{clear_wmm WMM_Slot6}{pause 20}{wm_fade_in_portrait WM_PortraitSlot1, [152, 28]}{font_0}セリス皇子が国民の圧倒的な支持によって
{wm_highlight WMH_Grannvale}国王として正式に迎えられた｡
王となったセリスは国の復興と
{wm_clear_highlight}大陸の平和に力を注ぎ
差別や支配のない､
豊かな世界の実現をめざした｡
<!-- lit: TODO -->
<!-- note: The last text of the sequence. -->
{asmc rlASMCEpilogueWorldMapGrannvalePiecePrepareQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceSoloQueen}{asmc rlASMCEpilogueWorldMapGrannvalePieceQueenAndJulia}{asmc rlASMCEpilogueWorldMapGrannvalePieceNoQueenAndJulia}のちの人は言う
ユグドラルの歴史に聖王ありき
その名はセリス･･･と
<!-- lit: TODO -->
{pause 40}{asmc rlASMCEpilogueCheckQuickCredits}{pause 60}{pause 60}{asmc rlASMCEpilogueCheckCredits}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}{pause 64}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_PrepareQueen`

{font_0}そして､そのかたわらには､
<!-- lit: TODO -->

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_SoloQueen`

{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿があった｡
<!-- lit: TODO -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_QueenAndJulia`

<!-- direction: Both portraits then fade out. -->
{font_0}いつも寄りそうようにして微笑む
{pause 20}{wm_fade_in_portrait WM_PortraitSlot2, [104, 60]}王妃{unit1_name}の姿と
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [56, 44]}皇女ユリアの姿があった｡
<!-- lit: TODO -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot2}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMap_Grannvale_Piece_NoQueenAndJulia`

<!-- direction: Julia's portrait fades out after a pause. -->
暖かな眼差しでセリスを見守る
{wm_load_portrait WM_PortraitSlot3, PortraitDialogueJuliaHand}{pause 20}{wm_fade_in_portrait WM_PortraitSlot3, [72, 44]}皇女ユリアの姿があった｡
<!-- lit: TODO -->
{pause 40}{wm_fade_out_portrait WM_PortraitSlot3}{pause 40}\

#### `EpilogueWorldMap/WorldMapIsaach`

{asmc rlASMCEpilogueWorldMapIsaachCheckNoInheritors}{asmc rlASMCEpilogueWorldMapIsaachCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapNewThracia`

{asmc rlASMCEpilogueWorldMapNewThraciaCheckNoInheritors}{asmc rlASMCEpilogueWorldMapNewThraciaCheckInherited}{scroll}

#### `EpilogueWorldMap/WorldMapSilesse`

{asmc rlASMCEpilogueWorldMapSilesseCheckNoInheritors}{asmc rlASMCEpilogueWorldMapSilesseCheckInherited}{scroll}

## The Credits and the Play Record
<!-- trigger: After the world map: the full credits (rank A), the play record and ranking -->

#### `Epilogue/Credits8DC964`

<!-- speaker: Credits -->
{font_0}･･･かくして
二十年にもおよぶ長く苦しい戦いは､
ようやく終わりを告げた
{nl}
そして世界は･･･
<!-- lit: TODO -->

#### `Epilogue/Credits8DC9A6`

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
<!-- lit: TODO -->
{nl}
{nl}
{pause 60}
{nl}
{nl}
{nl}

#### `Epilogue/Credits8DC9FF`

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
<!-- lit: TODO -->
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

#### `Epilogue/Credits8DCC24`

{font_0}　{unit1_name}
<!-- speaker: Credits -->
　　　{number1}勝　{number2}敗
<!-- lit: TODO -->
{nl}

- `Epilogue/Credits8DCC39`: ¼{font_0}
<!-- lit: TODO -->

- `Epilogue/Credits8DCC3D`: ¼¼{font_0}
<!-- lit: TODO -->

- `Epilogue/Credits8DCC42`: ¼{font_0}
<!-- lit: TODO -->

- `Epilogue/Credits8DCC46`: ½¼¼{font_0}
<!-- lit: TODO -->

- `Epilogue/Credits8DCC4C`: ½¼¼　{font_0}
<!-- lit: TODO -->

- `Epilogue/Credits8DCC54`: ½¼¼　　{font_0}
<!-- lit: TODO -->

#### `Epilogue/Credits8DCC5D`

{side $01}{clear}

{font_0}　　　{unit1_name}
{pause 90}\
<!-- lit: TODO -->

#### `Epilogue/Credits8DCC6B`

{side $01}{clear}

{font_0}　　　{unit1_name}
<!-- speaker: Credits -->
　　　セリスと共に国々の復興をたすけた
<!-- lit: TODO -->
{pause 90}\

#### `Epilogue/Credits8DCC94`

{side $01}{clear}

{font_0}　　　{unit1_name}
<!-- speaker: Credits -->
　　　たのしく暮らした
<!-- lit: TODO -->
{pause 90}\

## Engine Helpers
<!-- trigger: Not text: scripts the engine calls to keep its place -->

#### `Epilogue/PullDialogueStack`

{scroll_all}

{stack_eof}
{no_eof}

- `EpilogueWorldMap/WorldMap_WaitFrame`: {pause 1}

## Unused
<!-- trigger: Not played -->

#### `Epilogue/Piece_Asaello_DaisyDead_WithLover_Unused`

<!-- speaker: Asaello -->
{right}{pause 32}{unit1_name}{font_0}､おまえなぁ･･･
まっ､いいか
おまえでもいないよかマシだしな{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

#### `Epilogue/Piece_Deimne_MuirneAlive_WithLover_Unused`

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ディムナ､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ああ､俺の国だから･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ふーん､そうなんだ･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
俺と一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}うん･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Deimne_MuirneDead_WithLover_Unused`

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}ディムナ､イザークへ帰るの？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ああ､俺の国だから･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ふーん､そうなんだ･･･
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{unit1_name}{font_0}､たのみがある
俺と一緒に来てほしい
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}もしか⅛して､マナの代わり？
<!-- lit: TODO -->
<!-- speaker: Deimne -->
{right}{pause 32}{font_0}ちがう！
俺はきみが･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ごめん､わかってる
私も行くわ､イザークへ
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Diarmuid_WithLover_Unused`

{scroll}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様
私もデルムッドと共にまいります
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{unit1_name}{font_0}が？
あ､そうだったのか
知らなかったよ､おめでとう\
<!-- lit: TODO -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい･･･ありがとうございます
でも､少し恥ずか⅛しいな
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}デルムッドはいいヤツさ
どうか､幸せにね
<!-- lit: TODO -->
<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい､セリス様も･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Leif_WithLover_Unused`

{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}リーフ王子､行ってしまわれるのですか
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{unit1_name}{font_0}､一緒に来てくれるのだろう
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}え？　よいのですか！？
<!-- lit: TODO -->
<!-- speaker: Leif -->
{right}{pause 32}{font_0}もちろんさ､私をたすけてほしい
きみの力が必要なんだ
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}は､はい！！
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanAlive_WithLover_Unused`

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､うれしそうね､
国に戻れるのがそんなにいいの
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}､あたりまえさ
自分の育った国だもの
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}そう･･･私よりも？
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}え･･･？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ね､{unit2_name}､
私も､いっしょに行っていい？
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}イザークに？　きみが？
一緒に来てくれると言うのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}うん･･･
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}､ありがとう
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Scathach_ShannanDead_WithLover_Unused`

{left}{scroll_all}

<!-- speaker: Lover -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{unit2_name}{font_0}､悲しそう･･･
シャナン様のことを
まだ忘れられないのね\
<!-- lit: TODO -->

<!-- speaker: Scathach -->
{right}{pause 32}{font_0}それは無理だよ
あの方は俺達兄妹にとっては父親も同じ､
忘れられるものか{pause 96}{left}{scroll_all}
<!-- lit: TODO -->

<!-- speaker: Lover -->
{font_0}そう･･･私が側にいてもだめ？
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{font_0}え？　･･･{unit1_name}､
いっしょに来てくれるのか？
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}ええ､{unit2_name}がいいのなら･･･
<!-- lit: TODO -->
<!-- speaker: Scathach -->
{right}{pause 32}{unit1_name}{font_0}･･･
<!-- lit: TODO -->
{pause 96}\

#### `Epilogue/Piece_Seliph_JuliaAlive_WithLover_Unused`

{scroll}

<!-- speaker: Julia -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}様､
セリス兄様を助けてあげてね
<!-- lit: TODO -->
<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい､喜んで！
でも､ユリア様は･･･
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Julia -->
{font_0}わたしは･･･､
シグルド様へのつぐないをします
{pause 96}{scroll}

それが､ディアドラ母様の､
願いだったから･･･
<!-- lit: TODO -->
{pause 96}{scroll}

{close_box}{unload_portrait}{right}{close_box}{unload_portrait}{pause 32}\
@right OldLewyn
@left Seliph

#### `Epilogue/Piece_Seliph_JuliaDead_WithLover_Unused`

{scroll}

<!-- speaker: Lover -->
{right}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}セリス様､私もお役に立てるなら
どんなことだってします
{pause 96}{scroll}

ユリア様の代わりはできないけど
セリス様のお力になりたいのです
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Seliph -->
{left}{font_0}ありがとう､{unit1_name}
今は､きみだけが心の支えだ
<!-- lit: TODO -->
{pause 96}{scroll}

{right}{close_box}{unload_portrait}
@right OldLewyn

#### `Epilogue/Piece_Shannan_WithLover_Unused`

<!-- speaker: Lover -->
{left}{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{font_0}シャナン様ったら､
まるで弟にでも話してるみたい
セリス様はグランベル王なのにね\
<!-- lit: TODO -->

<!-- speaker: Shannan -->
{right}{pause 32}{unit1_name}{font_0}か･･･､そうだな
これからはセリス王と呼ばなければな
{pause 96}{scroll_all}

それとも
国王陛下とでも言った方がよいか
<!-- lit: TODO -->
{pause 96}{scroll}

<!-- speaker: Lover -->
{left}{font_0}あ､シャナン様ったら､怒ってる
そうか､離ればなれになるのが辛いんだ
{pause 96}{scroll}

ごめんなさい､
やなこといっちゃって･･･
<!-- lit: TODO -->
<!-- speaker: Shannan -->
{right}{pause 32}{font_0}フッ､いいさ
おまえにはうそはつけない
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Lover -->
{font_0}シャナン様･･･
<!-- lit: TODO -->
{pause 96}{scroll}

{close_box}{unload_portrait}
@left Seliph

#### `Epilogue/Piece_Tristan_WithLover_Unused`

{scroll_all}

<!-- speaker: Seliph -->
{close_box}{unload_portrait}{open_box}{load_unit1_portrait}{left}{unit1_name}{font_0}､
きみもトリスタンと一緒に行けばいい
二人を引き離すなんて私にはできないよ\
<!-- lit: TODO -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}え？　セリス様､
ごぞんじだったのですか
<!-- lit: TODO -->
{pause 96}{left}{scroll_all}

<!-- speaker: Seliph -->
{font_0}それは二人を見ていればわかるさ
幸せにね､{unit1_name}\
<!-- lit: TODO -->

<!-- speaker: Lover -->
{right}{pause 32}{font_0}はい！　ありがとうございます
<!-- lit: TODO -->
{pause 96}\
