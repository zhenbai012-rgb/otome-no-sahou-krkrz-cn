; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"それでも婚活パーティーには行かない\"|\"１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/L31_04C0.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
[cm]
[voice storage="data12/ボイス/v_y4031029.ogg"]
[font color="#99ccff"]メイドＡ[/font][r]「そういえば朝日の実家って結構ないい家なんだよね」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？　ええ、そうですね。今はほとんど関わっていないので、実家と言っていいのかもわかりませんが」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data13/ボイス/v_y4131027.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「どゆこと？　複雑な事情でもあるの？」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data13/ボイス/v_asa31307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんです。お世辞にも仲が良いとは言えない状態で……あ、自分では全く気にしていないのですが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y4031030.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「そっかぁ、うちのお嬢様とご実家の関係と似たような感じかあ。ごめんね、余計なこと聞いちゃって」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131028.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「合コン頼みたいってだけで聞いていいものじゃなかったね」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_y4031031.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ちょ、合コンとか言わない。いいとこの御曹司みたいな人と出会いが欲しいだけだって」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あー……ごめんなさい。そういう知りあいはいないんです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_y4131029.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「だよねえ。ごめんごめん、こっちも期待してたわけじゃないから。ほんと全然してない。マジちょっとしかしてない。ネタっぽく聞いてみただけだよ、ねえ？」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_y4031032.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「うう……私たち最後の希望が……」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131030.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「うわこのひと本気だったよ。後輩におぶさる気満々じゃん」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data13/ボイス/v_asa31309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いい人がいたら紹介しますね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y4031033.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「お願いね！　この仕事してると出会いないからね！」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131031.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「だから本気すぎるって。そんながっついてたんじゃ、いざ紹介されても相手の方が引くって」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data13/ボイス/v_asa31310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
麗らかな午前の掃除の時間。僕たちは適度にこなしつつ、時折、雑談に興じながら過ごしていた。
[p]
[voice storage="data12/ボイス/v_y4031034.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ああ……あの顔良し家事良しの八千代さんですら、彼氏がいる素振りの一つも見せないのを見てると、本格的な悩みになってのしかかってくるなあ……」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131032.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「え、八千代さんの場合、結婚どころか、恋愛する気もないんじゃない？　仕事の鬼みたいなものでしょ？　あれだけ美人なら声掛けられたことだって何回もあるでしょ」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_y4031035.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「だったらこっちに断った良物件まわしてくれてもいいのに」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それほど出会いを求めるのなら、ルナ様の部下の方はいかがですか？　私も数回しかお会いしたことはありませんが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_y4131033.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「だってあのひとゲイじゃん」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data13/ボイス/v_asa31312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもかなり有能な方みたいですよ。ほとんど経営は任せきりですし、業績もこのご時世に上がる一方ですし」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y4031036.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「いやだからゲイじゃん。うちら眼中ないじゃん」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131034.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「しかもマッチョ型がタイプじゃん。うちら論外じゃん」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_iyo31066.ogg"]
[cm]
[font color="#99ccff"]八十島壱与[/font][r]「え、なんです？　なぜ小倉先輩は私のこと見つめる乙女なんです？」
[p]
[layopt layer=7 page=fore visible=false]
マッチョ型の男性が好み……もしかすると、八十島さんみたいな女性なら付きあえるのかもしれないと思った。
[p]
[voice storage="data12/ボイス/v_y4031037.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あ！　御曹司じゃなくてもさ、朝日の実家で務めてる将来有望な若手とかいない？」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131035.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「だから実家には事情があるって言ってるのに、このひとは」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data13/ボイス/v_asa31313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね、その辺は私ではなく妹なら……彼女の今の付き人も年齢給以上の収入がある方ですし」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y4031038.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「え、詳しく聞かせて。年収がいくらだって？」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data12/ボイス/v_res31035.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「や、大蔵の関係者はお勧めしませんよ。癖があるのばかりですから」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_y4031039.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ひえっ！」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、りそな。いらっしゃい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだ、先輩に紹介できる素敵な男性の知りあいはいない？　条件は、顔が良くて、背が高くて、年収もあって……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y4031040.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「い、いいっていいって！　あ、あははは……ちょっと雑談の延長で話が盛りあがっちゃいまして。ほんの冗談なんです、お気になさらないでください」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131036.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「めっちゃがっついてたじゃん」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_iyo31067.ogg"]
[cm]
[font color="#99ccff"]八十島壱与[/font][r]「目に冗談の色は全くありませんでした」
[p]
[voice storage="data12/ボイス/v_y4031041.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「うるさい。ほら、お菓子とお紅茶の用意するよ」
[p]
[faceimg file="その他/FAC_0017"]
先輩方は僕たちを残してキッチンへ向かっていった。
[p]
[voice storage="data13/ボイス/v_asa31316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「遠慮しなくてもいいのに」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31036.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いやするでしょう。何を普通の感覚で、先輩に男の人を紹介して欲しいとか言ってるんですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa31317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、駄目だった？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31037.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「駄目ですよ。そんなことをしたら、友情以上の責任的な何かが発生するじゃないですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_res31038.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「たとえば今の先輩にとってあまり良い話ではなかった時に、あなたと職場で気まずくならないとも限らないけどいいんですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうなのかなあ。普通に『合いませんでした、残念だったね』じゃ駄目かな？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31039.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「現実はそんなに簡単なものではないんです。上手くいけばいいですが、駄目だった場合は、紹介した側への申し訳なさで、その話に二度と触れてはいけないような、微妙な磁場が形成されるものです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data12/ボイス/v_res31040.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「特に中途半端に進んでやっぱり合わなかった、なんてことになった場合は、終わらせたいのにこちらへ気を使って終わらせられないという、誰も得をしない展開になるわけです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_res31041.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「しかも後輩の妹の紹介の男性とかなんですかそれ。ぶっちゃけ紹介された側も私との関係に困りますよ。直接仲がいいわけでもないのに、強制的な友情が発生するわけですから」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
鍋島さんあたりなら、あっけらかんと「駄目だった、はっはー」で済みそうな気がするけど、そういうものでもないのかなあ。
[p]
[voice storage="data12/ボイス/v_res31042.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それにこちらの側としても、私の紹介ともなれば、大蔵の関係者は断れないじゃないですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa31319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そっちはわかる気がする。ごもっともだね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31043.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「下の兄はアレですね。人間関係の機微がわからないわけでもないし、人付き合いも苦手ではないし、社会経験がないわけでもありませんが、恋愛が関わった場合のめんどくささに関しては鈍感ですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data13/ボイス/v_asa31320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはあるかも。周りで恋愛が発生する環境がなかったからなあ。大蔵家の使用人だった頃も、乱れた性生活のもつれとかはあったけど」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31044.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それはもう恋愛沙汰ではなく、裁判沙汰ですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この前までいたのも女子校だから、恋愛が発生する機会はないよね。同級生たちも、今の先輩みたいに、恋がしたい、男の人と知りあいたいとは言ってたけど……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31045.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ああめんどくさい。想像するだけでげんなりします。そういう、恋に期待して紹介するだのされただの的な何かは、爽やかな青春を送る権利のある積極性と社交性と努力家の人間同士でやってればいいんです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
りそなは青春に恨みでもあるんだろうか。でもこの質問をしたら「私の青春は大蔵家に潰されたので」と返事がきそうだから言わない。
[p]
[voice storage="data13/ボイス/v_asa31322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「というよりも、りそなはどこでそんな男女の機微を学んだの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31046.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「主に少女漫画と乙女ゲーです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
漫画なんだ。
[p]
[voice storage="data12/ボイス/v_res31047.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あーでもよく考えたら、あなたは普通の人生を送っていれば、積極性も社交性もあるし、努力もする人でしたね。なんですかリア充じゃないですか。まったく腹立たしい」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data13/ボイス/v_asa31323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそなも積極性を持って、外へ出ればいいんじゃないかなあ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31048.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「簡単に言いますけど、私がもっとも必要として、もっとも手に入れるために苦労してるものですね、それ。どちらかというと、妹、逆の性質の人間ですから」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data12/ボイス/v_res31049.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「とはいえそんな私が、下の兄のために積極性を持って、こうして会いに来る努力をしてるわけです。恋は人を変えますね。最後には報われるといいのですが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data13/ボイス/v_asa31324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕にとってのルナみたいに、素敵な人がりそなの前にも現れるといいね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data12/ボイス/v_res31050.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「すみませーん、こちらのお屋敷にツッコミ用のハリセンありませんかー。お馬鹿に付けるお薬でもいいです」
[p]
そんなこと言われても、僕にはもう恋人がいるんだから仕方がない。憧れてくれるのは嬉しいけど、そもそも僕とは兄妹なんだし、りそなの下にも早く王子様が現れてくれるといいなあ。
[p]
[voice storage="data13/ボイス/v_asa31325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、というより立ち話してたら疲れちゃうよね。一緒にリビングかアトリエに行こう。あ、そうだ言い忘れてた。りそなもアトリエを使っていいってルナから鍵を預かってたんだ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31051.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「え、ほんとですか。なんか悪いですね、ありがたいですが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
りそなもすっかり桜屋敷に馴染んできた。後は受験さえ通れば、来年からより桜屋敷での毎日が楽しくなりそうだなあ。
[p]
[voice storage="data12/ボイス/v_y4031042.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あーさひっ」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、鍋島さん。紅茶の準備をさせてしまってすみません、本来ならそれも私の役目なのに」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
あれ？　でも紅茶もお菓子も持ってない？
[p]
[voice storage="data12/ボイス/v_y4031043.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ああそっちはいいの。それより朝日にお客さん」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私にですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
りそな以外に……誰だろう？　ちょっと思いあたらない。というより鍋島さんがなんだか嬉しそう？
[p]
[voice storage="data12/ボイス/v_y4031044.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日。イケメン社長の知りあいいるんじゃん。後でよろしく頼むね！」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_asa31328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
イケメンの社長……そんな知りあいいるはずないのに。ああっ！　一人いた！　えっ、でもこんな場所へ来るわけ……ままままさか！？
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="10" gy1="0" gz1="0"]
[stopbgm]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data12/ボイス/v_aeo31001.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜屋敷の諸君、お邪魔しよう。大蔵衣遠だ」
[p]
[position layer=8 page=fore left=940 top=0]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[playbgm storage="data1/音楽/bgm05.ogg"]
お兄様っ！？
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="20" gy1="20" gz1="0"]
[font size="32:32"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[playse storage="data5/効果音/se814.ogg" channel="2"]
腰を抜かしそうなほどびっくりした。思わず時計を確かめるも、フィリア女学院なら一時間目が終わりそうな程度のまだまだ長閑な時間帯。そんな時間にどうしてこの人が。
[p]
[font size="24:24"]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
はっと気が付いて隣にいる妹の様子を窺った。案の定、恐るべき長男の登場に固まっている。
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data12/ボイス/v_aeo31002.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえたちとはショーの日に顔を合わせて以来になる。久しいな、弟よ。そして愚かなる妹よ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa31329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お久しぶりでございます、衣遠兄様。突然のことなので驚きました。なぜお兄様がこの桜屋敷に？」
[p]
[voice storage="data12/ボイス/v_aeo31003.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ヨーロッパでの仕事が一段落し、昨日日本へ帰ってきたところだ。これから学院へ向かおうと思っていたが、距離が近い故、弟の顔でも見てやるかと先に立ちよった」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「私の顔を見に寄ってくれたのですか？　ありがとうございます、お兄様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
そこまでは嬉しさを隠せず話せたものの、お礼を口にした直後に、僕はようやく自分の格好に気が付いた。
[p]
[voice storage="data13/ボイス/v_asa31331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お、お兄様とお話するのに、この格好はありませんでした。すぐに着替えて参ります」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31004.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「構わない、そのままでいい。わざわざ着替えるだけの時間も無駄だ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa31333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですが……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31005.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「構わないと言っている。この大蔵衣遠、視覚からの情報如きで人間の本質を見誤るほど愚かではない。それとも俺と話す時間を短くするための言い訳だろうか？」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そのようなつもりはありません。ではお恥ずかしい限りですが、この格好のままお相手いたします」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31006.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ところで愚かなる妹よ。貴様はここで何をしている」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data12/ボイス/v_res31052.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は、はい。来る二月の受験に備えて、下の兄から勉強を教わっていました」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31007.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン、愚かなる存在が無駄な足掻きを……だが貴様には協力をしてもらう事案もある。しばし俺に付きあってもらおう」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31008.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「では遊星よ。話をするのに適した場所へ案内してもらおうか」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa31335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、それではご案内いたします……えっ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
お兄様とりそなを誘導しようとした矢先、柱の陰から僕たちを覗く三つの影に気が付いた。
[p]
[voice storage="data12/ボイス/v_y4031045.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「いいわあ……あれはいいわあ、将来……」
[p]
[faceimg file="その他/FAC_0017"]
[voice storage="data13/ボイス/v_y4131037.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「私はタイプじゃないなあ。いい男なのは認めるけど、イケメンだけに性格悪そう？　あと恋愛を省みなそう」
[p]
[faceimg file="その他/FAC_0018"]
[voice storage="data12/ボイス/v_iyo31068.ogg"]
[cm]
[font color="#99ccff"]八十島壱与[/font][r]「私はありだと思います。もう少し筋肉があれば尚いいけど……フフ、新たな恋に目覚める予感！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31336.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様……視線が気になるようでしたら申し訳ありません。皆、良い人たちなのです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31009.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「構わない。弟が世話になっている、多少の無礼は許そう」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
どころかお兄様は、先輩方にピエラナイ・マルコラナイのお菓子を渡していた。紳士的な彼らしい気遣いだ。りそなといい、僕の家族が桜屋敷の皆さんと馴染んでくれて嬉しい。
[p]
[layopt layer=8 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=5 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[playbgm storage="data1/音楽/bgm34.ogg"]
[voice storage="data12/ボイス/v_aeo31010.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「さてそれでは、まず尋ねておこう。以前の別れ際に、その才能を伸ばすための努力を怠るなと言ったはずだ」
[p]
[position layer=8 page=fore left=$center top=0]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31337.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31011.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが先ほどの様子を見ているに、どうやらこの屋敷では人並みの生活を享受しているようだ。怠惰を貪るほど淪落するには少々早すぎるのではないか、弟よ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa31338.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今の私の姿がそのように見えるのでしたら、お兄様の期待に陰を落としたことをお詫びいたします」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31339.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですが、私としても、あの日の約束を違えたと思われるわけにはいきません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31340.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「来月の受験を前にして、学院長であるお兄様に現在の能力を見ていただくのは、些か不公平な気もいたしましたが、お付き合いいただきたい場所があります。しばしお時間をいただけないでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31012.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう。そこまで言うからには自信があるようだ。いいだろう、案内してもらおう」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=8 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
ルナの許可は得ていないけれど、僕の誇りの問題だと言えば、彼女はきっと許してくれるだろう。そこに広げたままにしてあった、型紙、そして衣装をお兄様に差しだした。強い自信はあったけれど、多少の不安が残っていたことは否めない。だけど彼は、いつか才能がないと僕を罵った同じ口から、満足そうな微笑みと共に、ほうと感心の息を漏らしてくれた。
[p]
[voice storage="data12/ボイス/v_aeo31013.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「悪くない出来だ。おまえが努力を怠っていたと睨んだのは、どうやら俺の認識不足が原因のようだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
体にぶるりと震えが走った。あの兄が、僕の書いたもの、作品を誉めてくれている。
[p]
[voice storage="data12/ボイス/v_aeo31014.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「才能があるのなら、その使い方は個々で決めればいい。俺が日がな休む間もなくデザインを生みだそうと足掻いているのは、下地がない故に万の鍛錬を必要とするためだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31341.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様に才能の下地がないなどということは……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31015.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「現に苦労している。家事と両立させているおまえの真似など、俺には考えられない。これは皮肉ではない、おまえの内にある大蔵の才能の一端が、この方面に開花したのだろうよ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31342.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……それが土台になっているのかはわかりませんが、愛する人と夢を叶えるための未来を思えば、次々に良いラインを引くための線が浮かんでくるのです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この衣装を見たその人が喜んでくれるのかと思うと、より良いものを作りたいと欲求が湧いて参ります。気付けば時間を忘れているほどです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31344.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですがその為に、愛する人の住む場所、私たちと共に住まう人々、そして自分の生活を守ろうと日々を過ごさなければならないと思うのです。青臭いとは思いますが、それが私の力となります」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31345.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「何か目指すものがなければ作品を生みだせないようでは、プロになど到底なれないとわかってはいるのですが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31016.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それでいい。何故ならおまえは仕事に就くのではない、これからの三年間を学ぶために使うからだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_aeo31017.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今の時点でプロと同じ能力、精神力を身に着けているのなら、そもそも学院へ通う必要がない。すぐにでも現場へ出ればいい。だがまだ未熟故に教育を受けるのだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo31018.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が見込みあると判断するラインさえ超えていれば、それ以上を今は求めない。いいだろう、このまま二月まで勉強を怠るな」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31019.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「幾つか合格として認められないものもあった。おまえは日によって出来の良し悪しに大きな差があるようだ、気を抜くことは許されない。もっとも、出来の悪いものでもあと一息といったところだが」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
兄がその手にしたものを机に置くのを見て、ほっと安心することができた。
[p]
[voice storage="data12/ボイス/v_aeo31020.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いつか桜小路から人を見る目がないと言われたが、それもあながち間違いではないようだ。どうやら俺は学院長として不適格なのかもしれない」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31346.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そのようなことを仰らないでください。私はお兄様が学院長を務めるフィリア学院へ通うつもりでいるのです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31021.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「事実を否定する必要はあるまいよ。俺はおまえを無能と罵った。俺に才能がなければ、おまえにも罵る権利がある」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data13/ボイス/v_asa31347.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「感謝すべき兄を罵るような真似はいたしません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31022.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン、悪い気はしない。おまえはそのままでいろ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
技術だけでなく、僕そのものを認めてもらえるのは感激の極みだった。小倉朝日ではなく大蔵遊星という男が、ようやくあの地下のワイン蔵から外へ出られた気がした。これがきっと、心が晴れるという気持ちだ。
[p]
[voice storage="data13/ボイス/v_asa31348.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとうございます、お兄様。これで二月の試験に向けて、自信を付けることができました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31349.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それではお兄様、続けてりそなの作品も見ていただけないでしょうか。こつこつとやってはいたようですが、本格的に始めたのがこの一ヵ月だと思えば、私に劣らず立派なものだと思いますが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31023.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？　それはどこにある？　俺の周りには見当たらないが」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data13/ボイス/v_asa31350.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「たったいま点検していただいた作品の幾つかは、この妹の引いた型紙です。お兄様の目が歪まなかったことを見ると、最低限のラインは超えているように思えましたが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31024.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そこの妹がこの内の幾つかを？」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
怪訝な兄の声に、りそなはびくりと小さく跳ねた。気の毒なことに脅えてる。
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
だけどその畏怖の対象は、りそなが恐れているような感情を彼女に対して向けなかった。
[p]
[cm]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31025.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど、道理で出来に良し悪しがあるわけだ。フン、妹よ」
[p]
[position layer=8 page=fore left=940 top=0]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_res31053.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は、はい」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data12/ボイス/v_aeo31026.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺としたことが、迂闊にもおまえの能力を認めてしまうとはな。クク、これでは言い訳が許されない」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo31027.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえに家事の予定はないだろう。この分なら、残り一ヵ月をみっちりと学べば、合格ラインに届くやもしれない」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data12/ボイス/v_aeo31028.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「このレベルなら、おまえを入学させたとて、俺が恥をかくこともあるまいよ。せいぜい励め」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_res31054.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はっ、はい！　ありがとうございます……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
もし認められなかったらどうしようとは思ったけど、僕から見て充分な出来だったし、お兄様に確認してもらって良かった。
[p]
[voice storage="data13/ボイス/v_asa31351.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとうございます、お優しい衣遠兄様。兄妹ともども気を抜かないようにいたしますが、今の段階では及第点をいただき、安心いたしました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31029.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「入学をさせることが目的ではない。常にその先を目指せ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_res31055.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
これは少し兄妹らしい会話じゃないだろうか。そう思ったら、今度は団欒の場を儲けたくなった。
[p]
[voice storage="data13/ボイス/v_asa31352.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様。お兄様さえ良ろしければ、続きは応接室でいかがでしょうか。飲み物なども用意いたします」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31030.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん、そうだな……いや、もうしばらくはここでいい。地下ならこの屋敷のメイドにまで話が聞こえなくて済む」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa31353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「は？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31031.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「実のところ、理由もなくこの時間に訪れたわけではない。桜小路のいない間におまえと話す必要があったためだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31354.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「私と、ですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31032.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路家の観桜会のことだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
あ……この前、ルナが言ってた……。
[p]
[image layer=11 page=fore storage="data13/画像/bg/bg57as.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
桜小路本邸での観桜会。毎年参加を拒否していたその会へ出席し、彼女の両親に僕の紹介をするという。
[p]
[voice storage="data13/ボイス/v_asa31355.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様のもとにも招待状が送られていたのですか？」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31033.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「大蔵家の関係者には毎年送られてきている。もっとも参加するのは、一家の代表として顔を出す俺か、俺のいない時に渋々と行く母親くらいのものだがな」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data12/ボイス/v_aeo31034.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「この妹は桜小路に義理立てでもしているのか、あの母から言いつけられても断るくらいだ。今となっては、ほぼ俺の従属下にあるそれなりの名家だ。あまり粗末に扱ってもらっては困るのだがな……ククク」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
ルナの両親のことだ。兄の話を聞いていると、その将来を案じる心も湧いてくる。だけどそれは彼女自身が口にした通り、助けを求められない限りは、こちらから関わろうとする意思はない。ルナがそう決めたことなんだ。
[p]
[voice storage="data12/ボイス/v_aeo31035.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「特に今回は、フィリア・クリスマス・コレクションにおいて桜小路を最優秀賞に選んだことを逆恨みのように思われている」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data12/ボイス/v_aeo31036.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「こちらとしては切ってしまっても構わないのだが、面倒を見ておいた方が何かと都合が良さそうだ。おまえたちと付きあっていく上ではな」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
仲直りはしたものの、一筋縄ではいかないのがこの兄だった。とはいえ以前と比べて、その顔に浮かぶ笑みが、悪巧みをしているものから、悪戯程度のものになったという違いがある。
[p]
[voice storage="data12/ボイス/v_aeo31037.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その、ショーの一件もあった為に、今回は書簡を送りかえすだけではなく、直接電話で参加を伝えることにした」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_aeo31038.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ところが漫然と会話を進めていくうちに、桜小路の父が嫌味混じりに面白いことを言うじゃないか」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo31039.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が最優秀賞などを与えてしまったために、娘が勘違いをして、我々に得意げな顔を見せにやって来ようとしているのではないかと」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31356.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「は？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31040.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今までは日陰者らしく身の程を弁えていたのに、我々のせいで調子に乗った娘が、これからは桜小路家の集まりへ何かと顔を出しに来るのではないかと、本気で心配しているようだった」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
それは……。ルナの両親に向けて悪い感情は持ちたくない。だけど頭を抱えたくなった。
[p]
[voice storage="data12/ボイス/v_res31056.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「え、実は妹、ルナちょむのご両親がどんな方だったかあまり記憶にないんですけど、もしかしてアレでアホでアイタタタな方々ですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
そして僕が反省している隣で、りそなが言いたいことを言ってしまっていた。
[p]
[voice storage="data12/ボイス/v_aeo31041.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ククク、そう責めてやるな。力のない人間が、力のある者を恐れるのは、至極真っ当な感情だ。自らの持ち得ぬ才能を前にした場合の感動は、敬意か恐怖かの二つしかない」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31042.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえたちから見た桜小路は信頼に値するのだろうが、手を震わせながら斜陽の一家を支える凡庸な男にしてみれば、己の過去に後ろめたい気持ちがある以上、泣きながら吠えるしか打つ手が残されていない」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_aeo31043.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「りそな、おまえにはわかるはずだ。一家の権力に執着するあまり周りの見えなくなった人間が、どれほど狭量で、どれほど無様に生きなければならないのかをな」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
兄に尋ねられたりそなは、目を僅かに伏せるだけで返事をしなかった。今の言葉に思い当たる節でもあったのだろうか。
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_1_06.png"]
[voice storage="data12/ボイス/v_aeo31044.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうやら今年は桜小路が観桜会に参加するみたいじゃないか」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_aeo31045.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それがあの父親の言うとおり本当に桜小路家への挑戦か、それとは逆に学院で認められたことを両親に誉めてもらいたいのか、それとも人に頼まれて断れなくなったのかは知らないが」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31046.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が確かめたいことは、おまえがそれに同行するか否かだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31357.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、同行いたします。というよりも、それが目的となります」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31047.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう。目的とはなんだ？」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31358.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「私が大蔵家の人間だからです。四月から学院へ通う以上、お兄様のもとで使用人をしていた頃と違い、私は大蔵家の人間として世間に存在を知られることとなります」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31359.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「自分たちから吹聴して回るつもりはありませんが、もし人から尋ねられることがあれば、私たちは交際していることを隠すつもりはありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31360.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですから前もって、桜小路家のご両親とは話をしておきたいと思ったのです。それが一般の家庭ならともかく、我々の場合は家族間の交際にまで影響が及びます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31048.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど……だがあの両親は桜小路を招待するつもりはないように思える」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_1_01.png"]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31361.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31049.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「先ほど話した通り、桜小路が観桜会に参加することを両親は快く思っていないようだ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data12/ボイス/v_aeo31050.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺は電話で参加を告げたため、招待状を送りかえすより返事のタイミングが早かっただけかもしれないが、こちらには詳細が記された案内が送られてきている」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa31362.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「当家には……まだ送られてきておりません。私が知らないだけかもしれませんが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31051.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「招待状が送られてきたのは二週間も前のことだろう？　すぐに返事を出したのであれば、そちらにも同じ案内が届いても良い頃のはずだが」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa31363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31052.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もっとも観桜会は開花状況が例年と大きく違う場合、日程が変動する可能性もある」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo31053.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「他に招待されている人間がいるなら、確かめてみることだな。おまえたちの教室にも一人は招待されている人間がいるだろう」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31364.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そう……ですね。もうしばらく待って、それでも案内が届かなければ確かめてみます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
最初から参加させるつもりがなければ招待状なんて送ってこないはずだ。だから遅れているだけだと思いたい。こちらから早めにせっつきすぎると、本家とは仲が良くない以上、嫌な顔をされるかもしれない。こちらとしてはあまり悪い印象を与えたくないので、お兄様の言うとおり、招待状が送られていそうな他の家の人間に確認を取ってから動くことにした。
[p]
[voice storage="data12/ボイス/v_aeo31054.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「出欠の確認が取れ次第、俺にも必ず連絡を入れてもらおう。良いだろうか」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa31365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。かしこまりました、衣遠兄様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですが何故、この話はルナのいない場所で話す必要があったのでしょうか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo31055.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「奴の両親の言葉をそのまま伝えるわけにもいくまいよ」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data13/ボイス/v_asa31367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そう……ですね。私の恋人に気を使っていただきありがとうございます、お優しい衣遠兄様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
衣遠兄様も僕とルナの交際を認めてくれている。その上、こうして観桜会の件を気にして忠告をしに来てくれるなんて、ありがたい話だ。
[p]
[voice storage="data12/ボイス/v_aeo31056.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「では今度こそ場所を移すとしよう。茶でも飲みつつ、兄妹水入らずで話をしようじゃないか。なあ、りそな？　ククク」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_res31057.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は、はい……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
僕はお兄様と話せるのが嬉しいけど、りそなからすればしんどいみたいだ。だけどこれからお兄様の学院へ通うんだから、仲良くしておいた方がいいと思うよ。がんばれ、りそな。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC01"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[fx kind="ef02" show="true"]
[cm]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[camera clear="def"]
[facehide]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef01" clear="def"]
[fx kind="ef02" clear="def"]
[fx kind="effect" clear="def"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
[layopt layer=9 page=fore visible=false]
[layopt layer=10 page=fore visible=false]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/L31_04C0.ks" target="*MAIN"]
