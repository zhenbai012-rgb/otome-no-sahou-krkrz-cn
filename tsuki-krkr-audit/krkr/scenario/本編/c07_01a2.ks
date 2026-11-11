; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"紳士淑女の水遊び\"|\"７月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/C07_02A.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=465 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[position layer=3 page=fore left=1140 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[position layer=5 page=fore left=815 top=740]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[position layer=6 page=fore left=140 top=740]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_01.png"]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm13.ogg"]
[endif]
[eval exp="0"]
[voice storage="data11/ボイス/v_asa1267.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「私はルナ様の側に――」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3131.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「駄目だ。みんなと同行だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
最後まで言わせてもらえなかった。さすがルナ様、僕がなんて答えるかわかってたみたいだ。
[p]
[voice storage="data11/ボイス/v_asa1268.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そこを重ねてお願いしたいのですが、私をルナ様のお世話に――」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3132.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「重ねるな。お願いするな。駄目だと言ったら駄目だ。私の言うことが聞けないのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
取りつく島もない。ルナ様は譲るつもりがないみたいだ。
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
だけどＧＷの時と違うのは、僕は呆れられていない。前回は話をしようともしなかったルナ様が、説得しようとしてくれている。そんなところを見たら、ますます彼女を一人にできなくなる。このままじゃ堂々巡りだ。僕は軽い頓智をしてみることにした。
[p]
[voice storage="data11/ボイス/v_asa1269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3133.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
ルナ様の目から疑いの光は消えてない。「同じことを繰りかえすなよ？」と言いたげに、訝しげな表情をしている。
[p]
[voice storage="data1/ボイス/v_lun3134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それはプールへ行くということか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、出かけてまいります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
「どこに」とは言ってない。だから季節のタルトを買って戻ってきても嘘はついてない。
[p]
[voice storage="data1/ボイス/v_lun3135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おかしいな。一人で出かけるみたいな口ぶりだが？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa1271.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ皆様と出かけます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
駅まではご一緒いたします。目的地は違うので別れますが。
[p]
[voice storage="data1/ボイス/v_lun3136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の命令に従うと言え」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1272.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様の命に従います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
一番最初の。季節のタルトを買ってくるという命令に従います。この時点で、完全にルナ様の側へ残るつもりになっていた。理由として、プールへ向かうより屋敷に残った方が、性別がバレる危険性がなく、安全だということがまず一つ。
[p]
[cm]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/ev/lun02b.png"]
だけど一番の本音は、ルナ様を一人にしたくない。同じことをすれば以前よりも怒られるのはわかっていて、しかも前回はルナ様の恩情で許してもらえたようなものなのに。けど、それがわかっていても、彼女の側で何かの役に立って、喜んで、微笑んでもらいたい。
[p]
[cm]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[layopt layer=12 page=fore visible=false]
たとえ一瞬でも、ルナ様が僕を必要だと思った時は、側へ居られるようにしたい。あのＧＷに二人でお互いの作った料理を食べてからは、そんな思いが強くなっていた。
[p]
[voice storage="data1/ボイス/v_lun3137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は難しい顔をしている。そしてしばらく悩んだ末に、新しい命令を僕に下した。
[p]
[voice storage="data1/ボイス/v_lun3138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「季節のタルトはもういいから、湊とユーシェと瑞穂とプールまで同行し、三人と心行くまで遊んだ後でお茶を嗜んできて欲しい。それが済むまでは屋敷へ一歩たりとも足を踏みいれないように」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
僕の頓智は完膚なきまでにバレていた。ぐうの音も出ない。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1273.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のお側にいさせてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やはり戻ってくるつもりだったのか。もしそれをしたとして……いやたった今もそうだ、君は客人の前で主人を辱めているんだぞ。私は使用人に言うことも聞かせられない無能な人間だと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_06.png"]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]
[voice storage="data1/ボイス/v_min3069.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そそそそそんなこと思ってないよ！？」
[p]
[voice storage="data1/ボイス/v_lun3140.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊がそう思うと言っているわけじゃない。今後のことも踏まえて、同じ様なことをされると私が恥ずかしいと言ってるんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj3138.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その気持ちはわかりますわ。人前で使用人に逆らわれては、私たちの立つ瀬がありませんものね。これは普段から桜小路家の教育がなっていないことにもなりますわよ、オホホホ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[position layer=5 page=fore left=1040 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[voice storage="data1/ボイス/v_min3070.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんでユーシェはそゆことゆーかな！　そりゃ私は、貴族社会的なうんたらかんたらはよくわかってないけどさーっ」
[p]
湊はユルシュール様の髪の毛のロール部分を握ってぶんがぶんが上下させた。痛くはないみたいだけど、シュールな光景だった。
[p]
[position layer=5 page=fore left=815 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[voice storage="data1/ボイス/v_lun3141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと同行を断った彼女たちにも失礼だろう。それはどう責任を取るつもりだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data1/ボイス/v_min3071.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、や、それも失礼とかないよ！？　ほら朝日には朝日の仕事があるだろうって思うだけで！　てか私、大切な人の側にいてあげたいっていう朝日の気持ちはわかる気がするよ？」
[p]
[voice storage="data1/ボイス/v_lun3142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「優先すべきは使用人の気持ちよりも当家の面子、それと私の意思だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_miz3140.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？　それじゃあ朝日の気持ちを聞いてみるだけでもどう？　ルナの意思が変わるかもしれないし」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun3143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の気持ちが、私の意思に影響するとは思えないが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
そう。この場合、優先すべきは主であるルナ様の意思であって、僕の気持ちはそれに準ずるものでなくてはいけない。
[p]
[voice storage="data1/ボイス/v_lun3144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあでも、聞こう。普段は素直で健気な朝日が、なぜ意地を張る必要があるのかは私も気になっていた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
あれ？　意外だ。誰の聞く耳も持たずに屋敷から追いだされるかと思ってたら、本音を聞いてもらえる機会が生まれた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
手料理のこと、デザイン画のこと、衣装製作の思い出、一緒にいたい理由は幾つかある。だけどここで大切なのは、細かい理由ではなく、ルナ様に僕がこの屋敷へ残ってもいいと思わせる一言だ。そのための文章を浮かべては消し、添削しながら整えていくと、最後に残ったのはシンプルな言葉のみだった。
[p]
[voice storage="data1/ボイス/v_lun3145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、君はどうして私の側にいたいんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa1274.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のことが好きだからです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_15.png"]
[voice storage="data1/ボイス/v_lun3146.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……っ」
[p]
この時まで、ルナ様の健康の事情を気の毒だと思ったことはなかった。でもいま見たものは、その肌の白さが、僅かな紅潮を人の何倍も赤面してるように見せてしまう事実で、僕は彼女を初めて気の毒だなと思った。
[p]
[voice storage="data1/ボイス/v_miz3141.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わあ、真っ直ぐ。私も朝日から、今の通りに言われてみたい」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_14.png"]
[voice storage="data1/ボイス/v_ufj3139.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これ、言われた側は相当恥ずかしいですわね。朝日は本当に一途ですわ。ますますスイスに連れて帰りたくなりましたわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
[voice storage="data1/ボイス/v_min3072.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、好き？　あれ？　大切だからとかじゃなくて、す、好き？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa1275.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　いやあのもちろん、不純な意味ではないです！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_15.png"]
[voice storage="data1/ボイス/v_lun3147.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「あああ当たり前だ。そんな意味を持っていまの発言をしたのなら、今すぐここから出ていけ！」
[p]
出ていけ。その言語だけで、自分でも意外なほど僕は萎れてしまった。
[p]
[voice storage="data11/ボイス/v_asa1276.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はルナ様の質問に答えました。今日はお側にいてもいいでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3148.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「客人の前でそんな情けない顔をするな。私の付き人なのだから、もっと堂々とする努力をしろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1277.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
ルナ様の手を強く握った。突然のことに、さすがのルナ様も目を丸くしていた。
[p]
[cm]
[position layer=2 page=fore left=515 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_3_0_07.png"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1278.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「どうかルナ様を一人にさせないでください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
そうしろと言われたから堂々としたけど、少しオーバーヒート気味だったかもしれない。僕とルナ様の周囲、そしてその外側の空気には、明らかな温度差が発生していた。
[p]
[voice storage="data1/ボイス/v_ufj3140.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですのこの茶番劇」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[cm]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
[voice storage="data1/ボイス/v_miz3142.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうですか？　私は朝日が、今みたいに純粋な気持ちを口にできる人だから友人として選びました。彼女が嘘をつくとは思えないでしょう？」
[p]
[position layer=5 page=fore left=915 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[position layer=6 page=fore left=90 top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
外野の声を聞いて、ルナ様は耳まで赤く肌を染めた。やはり気の毒になるほど、その白い肌は彼女の感情を露骨に人前へ晒す。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ルナ/lun_l_3_0_17.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3149.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、君は……どこまで私に恥をかかせれば」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ルナ/lun_l_3_0_18.png"]
[voice storage="data11/ボイス/v_asa1279.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。ですがルナ様の質問に答えなければと思い、私が意地を張った理由を話しました。これが本音です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
ぶん！と大きく腕を振って手を払われた。というよりも、その気になれば握りつづけられる程度のか弱い力だったけど、ルナ様の意思を尊重して僕から手を離した。
[p]
[cm]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_18.png"]
[playse storage="data5/効果音/se023.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3150.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、もういい。七愛、サーシャ、北斗！　恥ずかしい話だが、うちの使用人はこの通り役に立たない。面目ないが、今日の彼女たちの外出は君たちに付き添いを任せる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_06.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa1280.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3151.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は普段通りに家事をすればいい。それが君の願いだったんだろう？　彼女たちを見送ったら、風呂掃除でもしていろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_lun3152.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はデザイン画に集中するから、間違っても声を掛けるな。彼女たちが戻ってくるまで、アトリエから出るつもりはない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1281.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいルナ様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[stopse channel="1"]
[layopt layer=2 page=fore visible=false]
たった一日をルナ様の側で過ごすだけで、大変なことになるんだなとわかった。さすがに今後は控えよう。というよりこれだけ意地を張ったら、二度と同じ役目は言いつけられないだろうなあ。桜小路家のメイドとしては失格かもしれない。
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[position layer=6 page=fore left=$left top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa1282.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そういえば皆様にも謝らなくてはいけません。私の我儘に付きあわせてしまって申し訳ありません。本当は、私とルナ様の間で解決しなければならない問題でしたのに」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3143.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、私が好きな朝日の新しい一面が見られたからいい。お陰でもっと仲良くできそうだから」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_ufj3141.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「瑞穂は甘いですわね。せっかく私たちが遊ぼうと言っているのに、客人を無視してルナを優先するとは失礼ですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data11/ボイス/v_asa1283.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj3142.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも、あのルナが顔を赤くしているところを見られたから許しますわ。それでも気が済まないなら、私に仕えるというのはどうかしら」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
[voice storage="data11/ボイス/v_asa1284.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj3143.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら残念ですわ。でも本当に、ルナが僅かでも顔を赤くして、人の好意に戸惑うなんて久しぶりに見ましたわ。そのために協力すると言ったのは以前の私ですし、今回だけは許してあげますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data1/ボイス/v_ufj3144.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その代わり、次の時は私に付きあいなさい。いいですわね？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa1285.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
瑞穂様とユルシュール様には許してもらえた。あとは湊だけ……。
[p]
[voice storage="data1/ボイス/v_min3073.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好き……好き、好きって……なんじゃらほい……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa1286.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえその、恋愛的な意味ではありませんよ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3074.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんと？　ルナってほら男の子に興味なさそうだし、意外と女の子でもすんなりオッケーしちゃうんじゃないかなーって……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[voice storage="data11/ボイス/v_asa1287.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「考えすぎです湊様。ルナ様はノーマルのはずです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
というよりも、僕と女の子が付きあう場合は問題なくノーマルな関係なんだけど。だけどそれをルナ様が知っても、恋愛関係に発展しない気がするのはどうしてだろう。主人と使用人、だからかな。いっそ性別よりも、そっちの壁の方が高い気さえする。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg23b.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
やった、綺麗。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
一時間かけてみっちり掃除した。この広さだからまだまだ出来ることはあるけど、普段の倍は床を輝かせた自信がある。お風呂掃除なら、この冬仕様メイド服を着ながら涼しく続けることができる。今ごろ外の庭で暑い思いをしてるだろう鍋島さんや百武さんのことを思うと、ちょっぴり申し訳ない気分。ようし、先輩たちのためにも掃除するところがないくらいぴっかぴかにする！　擦って磨いて汚れも全部取りはらう！途中から楽しくなってきた僕は、モップを構えて裸足で全力駆けした。どうして人間は裸足になって駆けると、それだけで心が少年時代へ戻るんだろう。しかも今なら男に戻っても誰も見てない。たまには男らしい動きをしないと、いつか元に戻ったとき、女の子の仕草が抜けずに気色悪い人になっちゃうかもしれない。そーれ、上段回し蹴りっ。
[p]
[position layer=11 page=fore left=1920 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg23b.png"]
[position layer=1 page=fore left=1920 top=0]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[stopbgm]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[cm]
[layopt layer=11 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[position layer=1 page=fore left=640 top=0]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat3004.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、こんなところに居たんですか」
[p]
[voice storage="data11/ボイス/v_asa1288.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひいゃあああああ！」
[p]
[font size="36:36"]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[playse storage="data5/効果音/se149.ogg" channel="2"]
即座にスカートを押さえた。我ながら週刊少年的なラブコメの風が吹いた瞬間みたいだった。
[p]
[font size="24:24"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat3005.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……なんですか、人の声を聞くなり悲鳴をあげないでください。まあ随分かわいらしい声でしたね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat3006.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「え、どうして落ちこんでるんですか。嫌味に聞こえたかもしれませんが、かわいらしかったのは嘘じゃありませんよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[stopse channel="2"]
かわいい……かわいい悲鳴を……またしてもナチュラルに……。
[p]
[voice storage="data1/ボイス/v_yat3007.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ、それでかわいらしいのは良いことだと思いますが、それだけで何でも許されると思ったら大間違いです。お嬢様が怒っておいでですよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……それはその、私の我儘で」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3008.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんの我儘で、買い物をさぼってお風呂掃除をしていたんですか？　どうしてそんな[ruby text="いきさつ"]経緯[/ruby]になったのか、説明してください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
買い物って、もしかして季節のタルトのこと？　それ以外に心当たりがない。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「季節のタルトを買いに出ようとしたら、ルナ様に止められて、お風呂掃除を言いつけられました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3009.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「は？　ああ、それじゃあ……お嬢様は他の誰かが買い物へ出たと勘違いされていたんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat3010.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いえ、それもありませんね。『朝日に頼んだはずのタルトはまだか？』とはっきり尋ねられました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えええっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
なんでだろう、情報が錯綜してる。僕と八千代さんの会話が噛みあってない。そんな、だって本当に「風呂掃除でもしていろ」ってルナ様から言われて……はっ！　もしかして僕が我儘いったことに対するパワハラ兼お仕置き的な？
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違うんです、本当にルナ様から直接そう言われて……途中経過は色々あったのですけど」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3011.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「どうも、小倉さんがお嬢様に遊ばれている気がします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3012.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「おかしいと思います。小倉さんに買い物をやめる理由がありませんし、ここで掃除をしていることも、他のメイドたちに確認すれば、誰が指示したかはすぐにわかることです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat3013.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんが、調べればすぐにバレるような嘘をつくとも思えません。数ヵ月共に生活していれば、それほど頭の悪い方ではないとわかります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さんっ……ありがとうございます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
このお屋敷に八千代さんがいて本当によかった……あ、だからメイド長なんだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat3014.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「とはいえ、お嬢様から言いつけられた以上は、買い物に行っていただきます。季節のタルトは午前中に売りきれることもある人気商品です。急いでください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい、かしこまりました！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3015.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私から、仕事を理由に困らせるような遊びは、私の指示にも支障が出るのでおやめくださいと伝えておきます。小倉さんも気を悪くしないでください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa1298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、気にしていません。お気遣いありがとうございます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
八千代さんは優しいな。さすがルナ様に手料理を振る舞われてるだけのことはある。すぐに道具を片付けて、お店へ向かうことになった。この分だと急いだ方が良さそうだし、ウィッグを外してる余裕はない、かな。
[p]
[layopt layer=1 page=fore visible=false]
[cm]
[stopbgm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg26a.png"]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se765.ogg" channel="1"]
なつっ。
[p]
[playse storage="data5/効果音/se814.ogg" channel="2"]
あつがなついのを忘れてた。私服に着替えたからメイド服よりはマシだけど、それでも外を歩いてると汗が止まらない。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
この気温の中でタルトがくたびれてしまわないといいけど……でもこれを涼しい部屋の中で紅茶と一緒に食べたら、さぞおいしいだろうなあ。数が心配だったけど、まだまだ残ってて良かった。こっそり自分の分も買っちゃった。ルナ様のものと分けて、冷蔵庫の中へ隠して後で休憩中に食べよう。
[p]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
わあ、ケータイ。
[p]
[stopse channel="2"]
不埒なことを考えていたから、必要以上にびっくりした。というかこのケータイ、仕事用だから番号知ってるのは桜屋敷の関係者だけなんだけど……。さてどなたでしょう。はい、ルナ様。もしかして帰りが遅いとお叱りかもしれない。だって自分のタルトを選ぶのに、５分くらいかかってしまったから。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、朝日です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3153.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ルナだ。いまどこにいる？」
[p]
[layopt layer=2 page=fore visible=false]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「プププ・ラ・ダの近くです。５分もすればお屋敷へ到着いたしますので、あと少しだけお待ちください、ルナ様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3154.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、もうそんなところか。帰ってくるのが早いな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
あれ？　僕の帰りが遅くて痺れを切らしたんじゃない？
[p]
[voice storage="data1/ボイス/v_lun3155.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、少し寄り道をしてから戻ってきてもらいたい。買ってきてもらいたいものがある」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何なりと。ただタルトが傷んでしまいますので、２０分以上かかる場所でのお買い物でしたら、一度お屋敷へ戻って冷蔵庫へ閉まってから向かいます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3156.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いやその辺でいい。水着を買ってきて欲しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1302.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3157.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「水着とは水泳をする時に着用する衣服だ。私たちの授業で習う機会はないが、いずれデザイナーとして大成したら、水着のデザインをする機会がくるかもしれない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「水着という単語は知っています。あの、ルナ様の？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3158.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の水着は私がいなければサイズがわからないだろう。君のものだ。必ず買ってくるように」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。それがルナ様のご命令であれば」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
水着？　みんなとプールへ行くのは断ったはずだけど、もしかして今から向かえってことなのかな？しばらく時間が経ったら、僕が逆らったことを腹立たしく思ったのかな……もう一度みんなの元へ向かえと言われたら、次は三度目、今度こそルナ様に反対することはできない。
[p]
[voice storage="data11/ボイス/v_asa1305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は水着を買って、屋敷へ戻ればいいのでしょうか」
[p]
[voice storage="data1/ボイス/v_lun3159.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。いま言った通り、私も自分のブランドを持てば水着のデザインをする時が来るかもしれない。そう思い立ったらすぐにでも描きたくなって、モデルが欲しくなった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、モデル？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
どうやら僕は、ルナ様の側にいてもいいみたいだ。
[p]
[voice storage="data1/ボイス/v_lun3160.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「想像力を膨らませるために、できるだけ水着を着せるのに近い状態がいい。既製品を着ていると影響を受けそうだし、本当は全裸が好ましいんだが、それは君が嫌だろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。全裸はとても嫌です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
道端なのを忘れていた。すれ違った足の長い男性が「全裸」という言葉に反応して僕を振りかえり、もう一度僕を見ながら去っていった。
[p]
[voice storage="data1/ボイス/v_lun3161.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今回は水着で我慢しよう。いい加減なものは選ぶなよ、意欲が萎える。自分で似合うと思うものを選び、屋敷へ戻って着替えたら浴室で待っていろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よ、浴室？　そんな場所でデザインをされるのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は構わない。机さえあれば場所は気にしない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「アトリエは地下だし、屋敷内は空調が効いている。君が寒くないならそれでもいいが、まあ途中で湊や瑞穂が戻ってきて、騒がれるよりは目立たない場所の方がいいだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
あ、確かに他のお嬢様方に見つかると色々言われそうだ。特に瑞穂様は、僕に水着を着せたがっていたし。
[p]
[voice storage="data11/ボイス/v_asa1309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました。それがルナ様のためになるのであれば」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
本当は、タルトを届ける時に会えるかもしれないと思って期待してたんだ。アトリエに篭ると言っていたルナ様とは、夕食の時まで会えないと思っていたから。それなのにルナ様のデザインの役にまで立てるのなら、場所も格好も気にしない。女性用水着にはまだ少し抵抗があるけど、ルナ様と仲直りできるならと思って、自分がとびきりかわいいと思うものを買った。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg23a.png"]
[voice storage="data11/ボイス/v_asa1310.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様？　水着に着替えて参りましたー……」
[p]
[facehide]
もうルナ様が浴室へ来ているかと思えばもぬけの殻。着替えて待っていろと言われたから、先に浴室へ来ちゃったけど……アトリエか部屋へ寄って、ルナ様に声を掛けてから来るべきだったかな？んー……もう少し待って、それでも来なければ屋敷内へ戻ろう。そんなわけで待ちぼうけを食らってたら、おかしなことに気が付いた。浴槽に水が張ってある。僕が掃除した時は、水はなかったはずなのに。これだけ大量に使うと、水道代を気にする八千代さんに叱られるかもしれない。誰だろう……。
[p]
[playse storage="data5/効果音/se756.ogg" channel="2"]
もし水の出所が開放されていれば、止めなくちゃいけない。そう思って浴槽へ近付いたのは我ながら迂闊だった。
[p]
[playse storage="data5/効果音/se710.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ええええいっ！」
[p]
[font size="36:36"]
[voice storage="data11/ボイス/v_asa1311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[font size="24:24"]
普段なら、まず出さないであろうルナ様の大声。毎日聞いているにも関わらず、主人の声だと気付くのが遅れた。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se006.ogg" channel="1"]
[stopse channel="2"]
頭で認識できた時には、その意外さに気を取られ、まるで腰の入ってない素人タックルを真後ろからもろに受けてしまっていた。
[p]
[cm]
[voice storage="data11/ボイス/v_asa1312.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「あれっ」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[playse storage="data5/効果音/se023.ogg" channel="1"]
足場も悪かった。自ら入魂の出来栄えと誇った輝かんばかりの床。ぴっかぴかに磨いたタイルに足を滑らせて、そのまま浴槽の中へ転倒した。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg23a.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data11/ボイス/v_asa1313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あああぁぁーっ！」
[p]
[font size="29:29"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se753.ogg" channel="1"]
[cm]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
ぷはあっ！
[p]
[cm]
[font size="24:24"]
[image layer=12 page=fore storage="data2/画像/ev/lun03a.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[playse storage="data5/効果音/se756.ogg" channel="2"]
ひどい……浴槽の中に思い切り押したおされた。というか少し冷たい……これはお湯じゃなくて、むしろ水？驚きはしたけど、追撃がないからすぐ冷静になれた。五感を使って状況を把握しようと試みる。だけどその途中で邪魔になったのは、一番情報量が多い視覚からの認識だった。
[p]
[stopse channel="1"]
ルナ様……が、水着？
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun3165.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ふん」真正面に僕を見下ろしながら、ルナ様は満足そうな息を漏らした。
[p]
[voice storage="data1/ボイス/v_lun3166.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「驚いたか？」
[p]
[voice storage="data11/ボイス/v_asa1314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……けっこう、驚きました」
[p]
[voice storage="data1/ボイス/v_lun3167.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあ成功だ」
[p]
[voice storage="data11/ボイス/v_asa1315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「成功なんですか？」
[p]
[voice storage="data1/ボイス/v_lun3168.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お仕置きだからな」
[p]
[voice storage="data11/ボイス/v_asa1316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これはお仕置きだったんですか？」
[p]
[voice storage="data1/ボイス/v_lun3169.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。君は私が買い物の件で嘘を付いたと八千代にチクっただろう。お陰で、実務に支障のある方法で朝日をからかうのはやめてくださいと怒られた」
[p]
[cm]
[layopt layer=12 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
あ、八千代さん本当に直訴してくれたんだ……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg23b.png"]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1317.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ですがそれでお仕置きという結果になるのでは、八千代さんのお話の意味がないのでは？」
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/ev/lun03a.png"]
[voice storage="data1/ボイス/v_lun3170.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、それは違う。君がチクらなければ八千代にはバレない」やっぱり直訴の意味がなかった……。
[p]
[voice storage="data1/ボイス/v_lun3171.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というわけで、私を売ったお仕置きだ。朝日には、もっと従順になってもらわなくては困る」
[p]
[voice storage="data11/ボイス/v_asa1318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それだけのために、わざわざ浴槽に水を張ったんですか？」別に怒ってはないけど、この手の悪戯はとても困る。今回は無事だったけど、ウィッグが外れるかもしれないし、パレオとはいえ濡れれば体に密着するわけで、下半身のラインがとても危険だ。そんな意味もあったから、少し強めに抗議しようとした。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/ev/lun03b.png"]
だけど目の前の表情が変わるのを見て言葉を忘れた。ルナ様が、まるで子ども同士がじゃれ合うときのような、楽しげな、優しい微笑みを浮かべている。
[p]
[voice storage="data1/ボイス/v_lun3172.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「浴槽に水を張ったのはお仕置きのためだけじゃない。朝日と遊びたかったんだ」
[p]
[voice storage="data11/ボイス/v_asa1319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun3173.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日があんまり私に構うから、せっかく忘れかけていた、子どもの頃にしてみたかった遊びを思いだした。私は水の中で遊んだことがないんだ」
[p]
[voice storage="data11/ボイス/v_asa1320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「水の中……プール、ですか。ルナ様がその気になれば、プライベートプールを作ることもできるのに」
[p]
[voice storage="data1/ボイス/v_lun3174.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一人で遊ぶのはつまらないだろう。二人で遊んだら泳げないのがバレるじゃないか」
[p]
[voice storage="data11/ボイス/v_asa1321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は泳げないんですか？」
[p]
[image layer=12 page=fore storage="data2/画像/ev/lun03a.png"]
[playse storage="data5/効果音/se757.ogg" channel="1"]
ごぼっ。ちょ、頭押さえつけないでくださ……苦しっ……！　今のは僕が悪かったですけども！
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se755.ogg" channel="2"]
[voice storage="data1/ボイス/v_lun3175.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一度も経験がないと言っただろう。教わった上でできなければ、私に非があると認めてもいい。だが何も教わってない内から泳げないことを責めるのは間違っている」
[p]
[voice storage="data11/ボイス/v_asa1322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました、失言です。ごめんなさい、許してください」
[p]
[voice storage="data1/ボイス/v_lun3176.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちなみに朝日は泳げるのか？」
[p]
[voice storage="data11/ボイス/v_asa1323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。スイミング教室で教わる程度の泳ぎ方なら一通り」
[p]
[image layer=12 page=fore storage="data2/画像/ev/lun03b.png"]
[voice storage="data1/ボイス/v_lun3177.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。じゃあたくさん教わることができるな。みんなが帰ってくるまで遊ぼう」くすりと笑うルナ様の顔は、初めて外出した日の窓ガラスに写っていた自分の顔に似てる。
[p]
[voice storage="data11/ボイス/v_asa1324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「このためだけに水着を買われたのですか？」
[p]
[voice storage="data1/ボイス/v_lun3178.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　そうだ。最新の水着を自分で買ってきた。一人で外出するのは久しぶりだったし、余程珍しかったんだろうな。何人かのメイドに声を掛けられた。もちろん八千代と朝日には内緒にさせたが」ルナ様が、苦手な太陽の下へ出てまで買い物に出た？ああそうか、サイズを確かめなくちゃいけないから、自分で行かざるを得なかったんだ。
[p]
[voice storage="data1/ボイス/v_lun3179.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから朝日にバレないよう、風呂掃除を命じたんだ。掃除するのに時間が掛かって、外の様子がわかりにくい場所……ベストチョイスだったろう？」
[p]
[voice storage="data1/ボイス/v_lun3180.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その後は、浴槽に水を張ってもバレないよう、買い物へ行かせたのも完璧だった。朝日が帰ってきて私の部屋へ来ないか心配だったが、君は素直だからな。待ってろと言えば浴室にいると思った。正解だったな」
[p]
[voice storage="data11/ボイス/v_asa1325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……想像もつきませんでした。ルナ様が、こんな準備をしていたなんて」
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun3181.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「アハハ、やった」立場を忘れた、純粋すぎる乙女の笑顔。それを見た僕の胸に、熱い昂ぶりが込みあげてきた。普通、こんな笑顔を見れば、それだけで明るい気持ちになるはずだ。だけど何故か顔が熱い。自分の潤目を隠すには、顔を水の中へ沈めればいいから簡単だった。でも、だって、今のルナ様の笑顔は、ただこの瞬間が楽しかっただけのものじゃない。これは何年分もの、僕も含めて周りが騙されるほどの、それこそ本人ですらそう思いこんでいたほどの。今日の湊の誘いにも興味がない素振りをしていたルナ様の、きっと、ずっと抱えていた、子どもように遊びたかった気持ちが、ほんのほんの、ちょっとだけの油断で表に出てしまった笑顔なんだ。
[p]
[voice storage="data11/ボイス/v_asa1326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun3182.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa1327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「楽しいです」
[p]
[voice storage="data1/ボイス/v_lun3183.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も楽しい」
[p]
[voice storage="data11/ボイス/v_asa1328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「抱きついてもよろしいでしょうか」
[p]
[voice storage="data1/ボイス/v_lun3184.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういう不純な関係は求めない」ごぼぼっ。せっかく感動しかけてたのに沈められた。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se757.ogg" channel="1"]
[playse storage="data5/効果音/se755.ogg" channel="2"]
でもさっきから潤目が止まらないから、いっそ頭ごと沈めてもらった方が楽だと思った。ウィッグだけはしっかり押さえないといけないけど。
[p]
[voice storage="data11/ボイス/v_asa1329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもあの、不純とかそういうことではなく、本当に嬉しいんです。ルナ様から遊びに誘われたことが」
[p]
[voice storage="data1/ボイス/v_lun3185.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いきなり突きとばされたのに怒ってないのか？」
[p]
[voice storage="data11/ボイス/v_asa1330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「最初は困りますと思いました。でも今となっては、それさえも嬉しく思っています」
[p]
[voice storage="data1/ボイス/v_lun3186.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も嬉しかったんだ」ルナ様の手が僕の頬に触れる。耳たぶへ微かに当たる小指がくすぐったかった。
[p]
[voice storage="data1/ボイス/v_lun3187.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は以前に叱られたことを二度も繰りかえした」
[p]
[stopse channel="1"]
[stopse channel="2"]
それまで優しく頬を撫でてくれていたルナ様の手に、むにりとつねって捻られた。でも自分が悪いので我慢した。
[p]
[fx kind="effect" motion="左右"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3188.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が頭の悪い人じゃないことはわかっている。それなのにそんな馬鹿な真似をして、その理由が私を一人にしたくないから、それだけだったと知ったときはやはり……」今度はこつん、と額がぶつかった。いつの間にか、額、鼻先、頬、僕の顔のほとんどがルナ様に包まれている。
[p]
[voice storage="data1/ボイス/v_lun3189.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が私を大切に想ってくれる嬉しさは、私が主人としての対面を気にする理性に勝った」
[p]
[stopse channel="1"]
[cm]
[image layer=12 page=fore storage="data2/画像/ev/lun03c.png"]
[voice storage="data1/ボイス/v_lun3190.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪かった。認めるよ。君が側にいたいと言ってくれて嬉しかった。私も今日は、君と二人きりで遊んでいたい」
[p]
[voice storage="data11/ボイス/v_asa1331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[voice storage="data1/ボイス/v_lun3191.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど今日で二度目だ。次はもう駄目だ。今後、私が別の人間への同行を命じたときは、必ず従うこと」
[p]
[voice storage="data11/ボイス/v_asa1332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3192.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その代わり、私も自分が一人になりそうな時は、他の者に同行を命じて、君は屋敷へ残すようにする。つまりそれでも命じた時はよっぽどのことだから言うことを聞いてくれ」
[p]
[voice storage="data11/ボイス/v_asa1333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様に逆らいはいたしません」
[p]
[voice storage="data1/ボイス/v_lun3193.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう君の性格はよくわかった。不器用なほど一途に尽くしてくれるんだな。はいはい、私のことが大好き。それでいいな？」
[p]
[voice storage="data11/ボイス/v_asa1334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ルナ様が大好きです」
[p]
[playse storage="data5/効果音/se754.ogg" channel="1"]
思い切り水を浴びせかけられた。ルナ様が自分で言ったのに。酷い。
[p]
[voice storage="data1/ボイス/v_lun3194.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ノリで言っただけなのにマジレスするな……あの、君、本当にそっちの趣味はないだろうな？」
[p]
[voice storage="data11/ボイス/v_asa1335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありません。えっと、ないはずです」
[p]
[voice storage="data1/ボイス/v_lun3195.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「可能性を残すな……」でも僕、男だから、この場合は何が間違っていることになるんだろう。とはいえ、どんなにルナ様を慕っていても恋愛とは別物だと思う。僕も恋愛ってしたことないから、自信を持っては言えないけど、主人に対してそこまで節操なしではないはずだ。
[p]
[stopse channel="1"]
[image layer=12 page=fore storage="data2/画像/ev/lun03b.png"]
[voice storage="data1/ボイス/v_lun3196.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、そういえばまだ感想を聞いてなかったな」
[p]
[voice storage="data11/ボイス/v_asa1336.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　なんの感想ですか？」
[p]
[voice storage="data1/ボイス/v_lun3197.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「水着。私が人前でこれほど肌を晒したのは子どものころ以来だ。突きとばした勢いでごまかしたが、今だって実は相当恥ずかしいと思ってる。人生でほぼ初めて着たんだが、どう思う」
[p]
[voice storage="data11/ボイス/v_asa1337.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、初めて……」そうだった。そういえばルナ様は、人前に肌を晒すのが嫌いな人だった。そんな人が、僕だけのために初めての水着姿を見せてくれた？
[p]
[voice storage="data11/ボイス/v_asa1338.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ……」
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3198.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……朝日、顔が赤いんだが……」
[p]
[voice storage="data11/ボイス/v_asa1339.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえあの、とてもよくお似合いです。素敵です。語彙が少なくて恐縮ですが、とてもかわいいと思います、よ？」
[p]
[voice storage="data1/ボイス/v_lun3199.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだそのユーシェばりの不自由な日本語。おい、君、本当に大丈夫か？　本当に不純な気持ちはないな？　私たちは女同士だぞ？」
[p]
[voice storage="data11/ボイス/v_asa1340.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかっています。大丈夫です。その一線は超えません」
[p]
[voice storage="data1/ボイス/v_lun3200.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。ありがとう、世辞でも嬉しい。それから、朝日もかわいいと思う」
[p]
[fx kind="effect" motion="フラッシュ" mulcolor="$FF0030"]
[playse storage="data5/効果音/se141.ogg" channel="1"]
あれっ！
[p]
[font size="29:29"]
[playse storage="data5/効果音/se142.ogg" channel="2"]
ななななんで「可愛い」なんて単語で喜んでる？　僕？　これ喜んじゃいけないとこだから！　あ、あれえ？　あれえー？
[p]
[font size="24:24"]
[image layer=12 page=fore storage="data2/画像/ev/lun03a.png"]
[voice storage="data1/ボイス/v_lun3201.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「不純な関係は……」
[p]
[voice storage="data11/ボイス/v_asa1341.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、わかっております……」でも何故か顔の距離は近い僕たちだった。というか今さらだけど、この体勢は恥ずかしいです。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C07_02A.ks" target="*MAIN"]
