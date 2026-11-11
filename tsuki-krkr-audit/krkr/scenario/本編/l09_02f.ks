; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"フライドチキン\"|\"９月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L09_03A.ks" target="*MAIN"]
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
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
今日の夕食は豪勢だった。
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
ルナ様的に、仕事を代わってもらったことに対するお礼のつもりらしい。その内容も、休暇中だった有名中華料理店の一流料理人を呼んで、求められた材料を揃えて、屋敷のキッチンで調理させるという豪気なものだった。ルナ様が馳走を振る舞うとみんなに言ったときは、てっきり自分が作るのかと思ったから困ったなと思っていた。だって文化祭が終わってからずっと動揺してるし、泣いたり大きな声を出したり……あとはルナ様を想う気持ちが止まらなかったりで疲れてた。でも他のひとに任せてくれるなら楽でいいな。僕もおいしいものが食べられるかもしれないし。それと一流料理人の技術が見られるのも嬉しい。まあ……それとは別に、見てて一番嬉しいのは、いつになく楽しそうなルナ様の顔だったりするんだけど。
[p]
[position layer=1 page=fore left=465 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[position layer=2 page=fore left=690 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[position layer=3 page=fore left=1140 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[position layer=4 page=fore left=140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_00.png"]
[voice storage="data1/ボイス/v_miz3240.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今日はルナの隣に座らせて。たまにはこのくらいの距離で食事をするのも、悪くないと思わない？」
[p]
[voice storage="data1/ボイス/v_lun3729.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「思わない。なんだこれ。肩が触れてるんだが。これでどうやって食事をしろと」
[p]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[playse storage="data5/効果音/se101.ogg" channel="1"]
[position layer=2 page=fore left=690 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[voice storage="data1/ボイス/v_miz3241.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いつも朝日とばかりくっついていたから。今日はルナにおかずを食べさせてあげる。『あーん』してあげるからね？」
[p]
[position layer=2 page=fore left=690 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[voice storage="data1/ボイス/v_lun3730.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まるで私が瑞穂に食べさせてほしいかのような言い草だが、わかった、理解をしてもらえないのならはっきりと言う。うざい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3242.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふふ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_08.png"]
[voice storage="data1/ボイス/v_lun3731.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだその、私は全部わかってますよ顔は……腹立たしいことこの上ないな。花之宮家の当主を呼んでこい、どうしてこんな育て方をしたのかについて説教してやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[cm]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[voice storage="data1/ボイス/v_min3248.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかったよ、私も反対側から挟めばいいんでしょ」
[p]
[position layer=4 page=fore left=240 top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3732.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「二人ともさすが関西圏の人間だな。私の言葉がまるで通じないから会話が成りたたない。ちょっと待て、両側から肩をくっつけられると腕がまるで動かせない。やめろ、動けない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data1/ボイス/v_miz3243.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「大丈夫、腕が動かせなくても、私たちが食べさせてあげるから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_02.png"]
[voice storage="data1/ボイス/v_min3249.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はい、あーん！　小龍包！」
[p]
[position layer=4 page=fore left=290 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_02.png"]
[voice storage="data1/ボイス/v_hok3016.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ポゥ！？」
[p]
[layopt layer=5 page=fore visible=false]
[stopse channel="1"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[voice storage="data1/ボイス/v_lun3733.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「やめろ、やめ、熱っ！　わかった、私がなにか悪いことをしたなら本気で謝る。だから小龍包はやめ……やめろ馬鹿、箸で割るなって。熱い！　これはもしかして私が気付いてないだけで、君たちは怒ってるのか！？」
[p]
[playse storage="data5/効果音/se142.ogg" channel="2"]
[playse storage="data5/効果音/se141.ogg" channel="1"]
[cm]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[position layer=4 page=fore left=240 top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[voice storage="data1/ボイス/v_ufj3306.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「怒ってはいませんわ。ただ、ルナが一度教室を出てから、戻ってくるまでの出来事に関する説明が一切ないので、少し冷たいんじゃありません？と思っているだけですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
[voice storage="data1/ボイス/v_lun3734.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから朝日と、少しシリアスな話をしたんだ。会話の内容まで説明するのは許してくれ。私たちも乙女なんだ。シリアスな話をしたときの心の内を明かせというのは辛すぎる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopse channel="2"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_19.png"]
[playse storage="data5/効果音/se153.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_miz3244.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「やああああああああぁんもぅ！」
[p]
[font size="36:36"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3735.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「肩をくっつけたまま身体を振るな！」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[voice storage="data1/ボイス/v_miz3245.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だって文化祭中に二人きりで真面目な話をしただなんて、まるでアイドルの舞台裏ドキュメンタリーＤＶＤみたい！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_14.png"]
[voice storage="data1/ボイス/v_miz3246.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「女同士の熱い友情なんてもう素敵すぎて……混ざりたい！　でも無関係な位置からも見ていたい！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_19.png"]
[voice storage="data1/ボイス/v_hok3017.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様、飛ばしすぎです。少々はしたないのでお控えください」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3736.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「北斗、もっと言ってやれ。この恥ずかしい会話をさっさと終わらせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_02.png"]
[voice storage="data1/ボイス/v_min3250.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナが恥ずかしがるなんて珍しいね！　すんごくかわいいよ、はい小龍包まる一個あげちゃう」
[p]
[position layer=4 page=fore left=290 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_02.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[playse storage="data5/効果音/se141.ogg" channel="1"]
[playse storage="data5/効果音/se142.ogg" channel="2"]
[voice storage="data1/ボイス/v_lun3737.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「熱い！　さっきからなんなんだ君たちの異常に高いテンションは。本当にもう許してくれ」
[p]
[voice storage="data1/ボイス/v_ufj3307.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「仕方ありませんわ、私たち全員、ルナの帰りを待っていて気が気ではなかったのですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[cm]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[position layer=4 page=fore left=240 top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[voice storage="data1/ボイス/v_lun3738.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんでだ。おかしい。私のことより目の前の文化祭に集中しろ。君たち全員来店してくれた客に謝れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_ufj3308.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「照れくさそうに帰ってくる二人を見たときの気持ちの上がり具合はなんとも言えませんでしたわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz3247.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当。朝日と目を合わせられないルナはとっても可愛かった。私もそんな体験してみたい」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[voice storage="data1/ボイス/v_lun3739.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頼むから……許してくれ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa2852.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ははー……」
[p]
[layopt layer=7 page=fore visible=false]
ルナ様が困ってる。他のお嬢様方はシフトの穴埋めをしてくれたり、心情的にも応援をしてくれたわけだから、怒るに怒れないでいる。普段なら自分がイジられたりすれば部屋へ戻ってしまうのに、今日はきちんと我慢して付きあってる。そんなルナ様を見てるのも嬉しい。
[p]
[voice storage="data1/ボイス/v_lun3740.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
あ、目が合った。
[p]
[voice storage="data11/ボイス/v_asa2853.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
目を逸らされた！
[p]
[font size="29:29"]
[playse storage="data5/効果音/se809.ogg" channel="1"]
ルナ様……どうしてだろう、目を合わせてもらえなかった。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_miz3248.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いいなあ、私もルナみたいに朝日と真面目な話をして、意見をぶつけあいたい。そのあと手を握ってお互いを認めあったり」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_02.png"]
[voice storage="data1/ボイス/v_lun3741.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなこれぞ青春みたいな真似はしない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data1/ボイス/v_miz3249.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「最後には抱きしめあったり」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_09.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_11.png"]
ルナ様は真面目だなあ。ここで黙っちゃうと抱きしめあってたとバレてしまうので、嘘でもいいから普段のように毒づいてください。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3250.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日とならキスしてもいいのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_11.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_15.png"]
[voice storage="data1/ボイス/v_lun3742.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……！」
[p]
ルナ様はど真面目だなあ。口にした小龍包を噴きだしかけてる。だけど今のは僕も思わず顔を伏せてしまったので、ルナ様は悪くないと思います。あと顔が熱いです。
[p]
[voice storage="data11/ボイス/v_asa2854.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あつい　かお」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_miz3251.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が照れてくれる。嬉しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_14.png"]
[voice storage="data11/ボイス/v_asa2855.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ。瑞穂様、からかうのはおやめください」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
それとありがとうございます。照れていたのはルナ様に対してなんですが、このまま否定しなければ僕の不審な態度をごまかせそうなんで、もうなんでもいいです。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_12.png"]
[voice storage="data1/ボイス/v_ufj3309.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「最近の瑞穂は少し本音気味で怖いですわ。個人の性的指向を否定するつもりはありませんけど、身内のような人間が女性同士でキスをしている場面はあまり見たくありませんわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[playse storage="data5/効果音/se314.ogg" channel="1"]
わあ。ルナ様が机を叩いた。でもそこで怒るとキスしてたのがバレるからやめてください。
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_lun3743.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「サーシャに謝れ！」
[p]
[cm]
[position layer=12 page=fore left=465 top=0]
[image layer=12 page=fore storage="effect/集中線1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_15.png"]
[playse storage="data5/効果音/se127.ogg" channel="1"]
キレたのをごまかすために罪を他人へなすりつけた！
[p]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se809.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3310.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャは性別的に『女』ですわよ。そしてサーシャの想い人は男性ですわよ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data1/ボイス/v_lun3744.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はそんな平面的な話をしているんじゃない。ユーシェ、君はスイス人だろう。欧州の恋愛観はもっと雄大で非常に進歩している。保守的な恋愛観などクリエイターを目指す我々には不要だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_11.png"]
もうやめてください。言い訳がましくなるほど、なにかを疑われても仕方なくなってきます。だってさっきから、サーシャさんが僕とルナ様を見比べてにやにやしてますし。だけどルナ様があんな風に否定するってことは、僕とのキスをなかったことにしたり、意識してないってことは……ないんだろうな。
[p]
[stopse channel="1"]
そう思うと、こっちもなんだか落ちつかない。この気持ちはなんだろう。
[p]
[stopse channel="2"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_01.png"]
[voice storage="data1/ボイス/v_min3251.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んんー……？」
[p]
[position layer=4 page=fore left=140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_01.png"]
あ。湊も僕のこと見てる。もっとしっかり前を見ないと怪しまれる。ただ、ルナ様は最後まで自分から僕と目を合わせようとしなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
でも何が間違ってるって、実は同性同士のキスじゃないってことなんだけど。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_00.png"]
[position layer=2 page=fore left=815 top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_00.png"]
そのあとは、喋れば喋るほどイジられることに気付いたルナ様が黙ってしまった。話題の中心は文化祭の出来事へ移り、その場にいなかった僕とルナ様は聞き手に回った。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg23a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
長風呂してしまった。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
普段から長い方ではあるんだけど、今日はいつにも増して長く浸かっていた。考え事が多かったから。昼間の出来事を振りかえっていたのもあるけど、主題はむしろこれからのこと。ルナ様に自分の性別を打ちあけなくちゃいけない。なんとなく普段の倍以上も身体を洗ってた。磨いてどうなるものでもないけど、大切な話のときは身を清めて、心も浄めて……みたいな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04d.png"]
普段なら浴室の帰りは、ここを通過して自分の部屋へ戻るんだけど……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se225.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg06d.png"]
今日は階段をやや重い足取りで上がる。あのときは勢いで言えそうだったけど、いざ改まって打ちあけるとなるとキツいなあ……。大丈夫。僕はルナ様を信頼してる。ルナ様からも同じだけの信頼をいただいてる。二人の心は同じ。
[p]
[stopse channel="1"]
自分の場合に置きかえれば大丈夫だってわかるはずだ。たとえルナ様が男だったとしても、僕の心は変わらな――けっこう変わるかなあ。
[p]
[playse storage="data5/効果音/se826.ogg" channel="2"]
いや変わらない！　一瞬でも失礼なことを考えた僕を許してください。何があっても、ルナ様のために誠心誠意お仕えすることを誓います。
[p]
[stopse channel="2"]
[playse storage="data5/効果音/se221.ogg" channel="1"]
余計なことを考えたせいで足取りが二倍に重くなったけど、ここで逃げるなんて許されない。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2856.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、よろしいでしょうか。朝日です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3745.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日か。ドアは開いてる」
[p]
[layopt layer=1 page=fore visible=false]
[cm]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2857.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「夜分に申し訳ありません、失礼いたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
ルナ様はベッドに入っていなかった。何か書きものをしていたみたいで、机の上にＡ４用紙と画材が散らばってる。
[p]
[stopse channel="1"]
あれ？　画材？　あれはもしかして、文章じゃなくてデザイン画？普段なら美麗な衣装が描かれているはずの場所には、蛇がのたうち回ったような、少なくとも日本語ではない文字列が並んでいた。キリル文字のようで、サンスクリットも連想させ、楔形文字のような……。
[p]
[voice storage="data1/ボイス/v_lun3746.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2858.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ。デザイン画を描いていらしたのかと思ったのですが、違うようなので」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3747.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、君の言う通り、ここに座った直後はデザインをするつもりでいた。だがどうにも頭の中がまとまらないから、適当に落書きをしていた結果がこれだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
あ、本当に意味のない文字の羅列だったんだ。というか文字ですらない。
[p]
[voice storage="data1/ボイス/v_lun3748.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こんなことは初めてだ。今までは、机に向かえばデザインの世界へ没頭することができたのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
ルナ様……。僕も同じです。今日のことを振りかえり、これからのことを考えると、きっと今は他のことなんて手につかなくなります。
[p]
[voice storage="data1/ボイス/v_lun3749.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それで、用件は？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2859.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ルナ様と二人きりでお話ができればと思い、お邪魔いたしました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_asa2860.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
即答の多いルナ様にしては珍しい。なにか考えてるみたいだ。
[p]
[voice storage="data11/ボイス/v_asa2861.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もしご都合が悪ければ出直します」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3750.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「都合が悪い……と言えば悪いが、それだと君が本当に帰ってしまうからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2862.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「明日に改めた方が良いでしょうか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3751.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしかしたら来るかなとは思っていた。来たら来たで仕方ないとは思っていたが、君なら私が二人きりで話すのを避けていたことくらい気付いているだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2863.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「避けないでくださいよ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3752.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、悪い。明日になれば、もう少し気持ちが落ちつくと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2864.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お互いに昼間の温度を体に残したままの方が話しやすいかと思い、今日の内にお訪ねいたしました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
目を逸らされた。そうやって避けられると、僕までルナ様をまっすぐに見られなくなる。
[p]
[voice storage="data11/ボイス/v_asa2865.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のお側へ行ってもよろしいでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3753.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……そうだな、話があるなら……あ、いや待て」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
ルナ様はすっくと立ちあがり、静かな足取りでベッドまで移動すると、すとんと小さく腰掛けた。その位置が、ベッドの中心から一人分ずれている。
[p]
[voice storage="data1/ボイス/v_lun3754.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「隣に座って話そう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2866.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
返事は普通にできたけど、なんだか隣に並ぶだけで緊張する……。ルナ様の右側に腰掛ける。その瞬間、ルナ様と自分の肩が２度ほど高くなったのがわかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3755.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんの用だ？」
[p]
[voice storage="data11/ボイス/v_asa2867.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね、まず……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕は男です。その告白をしにきた。だけど、万が一拒否されたときのことを考えると、他に聞いておきたかったことを尋ねてしまいたい。
[p]
[voice storage="data11/ボイス/v_asa2868.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今日は色々とありましたが、今は幸せな気持ちでいます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3756.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2869.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その幸せな気持ちの最中に聞くのは野暮かと思いましたが、どうしても気になるので聞かせてください。昼に訪ねてきたあの女性から言われたことは気にしていないのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3757.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ん……そうだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
ルナ様の顔の彩度が一気に落ちた。当然だと思う。何も良い気分のときにこんな話をしなくても、と思う。だけど僕が気付いていないだけで、ルナ様の心はまだ傷付いているかもしれない。
[p]
[voice storage="data11/ボイス/v_asa2870.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「結局、追いかえしたという結果だけで、途中のことは聞いていませんでした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa2871.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「辛い思いをして突きはなしたのだと思いますが、吐きだしたいことがあればぶつけてください。全て受けとめるつもりです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa2872.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今の私は、ルナ様からそれほどの信頼を得ていると自惚れているつもりです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3758.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
そ、とルナ様の指が僕の手に触れた。お互いの中指の先が重なりあう。
[p]
[voice storage="data1/ボイス/v_lun3759.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自惚れじゃない。今の君から求められれば、全ての過去を話しても良いと思えるだけの信頼をしている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2873.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
中指に軽く力が加わった。そのくすぐったさが心地良かった。
[p]
[voice storage="data1/ボイス/v_lun3760.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当に疲れた。辛かったというよりも、疲れたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3761.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼女の話に耳を貸すつもりはなかったが、彼女を置いて教室へ戻れば、次はどこへ現れるかわからないだろう。私に縋っても無駄だと教えるために、最後まで全く動じずに話を聞いてやる必要があった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3762.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「勝手にべらべらと桜小路家を出てからの顛末、その惨めさ、私といた頃の華やかさを語られると、さすがに気が滅入った。同情したんじゃない。ひたすら哀れだったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2874.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、やはりルナ様がお優しいからです。私ならうんざりとしてしまうかもしれません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3763.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君こそ、その手の負の感情を見せたことがないだろう。ああでも、きっと君のそんなところにも救われたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2875.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私のですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3764.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そう。君は私の前だといつも笑っているだろう。だから私も自然と笑っていた。君の顔を思いうかべたら、自然と笑顔になっていたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3765.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はみんなの助けを借りたー……湊も、ユーシェも、瑞穂の顔も思いうかべた。七愛も、サーシャも、北斗も。一人一人の使用人の顔も。当然、八千代の顔も大きな力になった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3766.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも最後に浮かんでいたのは君だった。そんな私の顔を見て、彼女は頼みこむのを諦めたよ。それまで土下座もされたし、足に縋りつきもされた。見捨てられれば、命が危ういとも言っていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3767.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど彼女が諦めたのは、私が朝日の顔を思いうかべているときだった。きっと私は勝ったんだ。君の笑顔を借りて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
気付けば、僕たちの手は自然と絡みあっていた。指と指の隙間を埋めあい、しっかりとした力で握りあっていた。
[p]
[voice storage="data1/ボイス/v_lun3768.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「諦めた途端、彼女は一転して私に罵声を浴びせてきた。それこそ誰でも思いつく単語の限りを並べたんじゃないか。わざわざ君に聞かせるつもりはないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3769.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「殺してやる、とも言われた。今にも掴みかかってきそうな顔をしていたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2876.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3770.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「平気だ。そこまで覚悟のある相手なら、最初から二人きりになったりはしない。多少の暴力は覚悟していたが、それもなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2877.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、危ない真似はおやめください。もしそのお体に傷の一つでも付けば……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3771.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さすがに丸腰じゃない。非常用ボタンの付いた通報装置は持ってる。二、三発は覚悟していたという意味だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2878.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでも、逆上すれば何をするかわかりません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3772.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪かった。自分でけじめを付けたい気持ちがあったんだ。私が罵られるところを君に聞かれたくない気持ちもあったしな。許せ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
こつんと肩に何かがぶつかった。ルナ様が軽く頭を僕の腕にのせたからだ。
[p]
[voice storage="data1/ボイス/v_lun3773.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼女はしばらくは未練がましそうに残っていたが、私が動揺していないのを見るとやや放心気味に帰っていった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3774.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その後は君が言っていた通り、少々罪悪感と戦ったりもした。でもこれだけは言っておくが、私はそこまで甘いわけじゃない。君が言うほどなんでもかんでも救いたいなんて思ってない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3775.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「子どもの頃とは考え方も感じ方も変わってるんだ。あれだけ好き勝手された相手に大金を要求され、それを断ったからと言って気にかけるような甘ちゃんでもない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3776.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、その後の暮らしを思えば多少気の毒にはなるが、それも最初から自業自得だ。働きさえすれば死ぬわけじゃない。私が手を差しのべてやる義理はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2879.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3777.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当だ。君は私が、それだけの気持ちの切り替えもできないと思っているのか。そんなに慈善事業がしたければ、とっくに今とは別のことをしてる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3778.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私には彼女よりも守らなくちゃいけないものが沢山あるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
この分なら本当に大丈夫そうだ。まだ落ちこんでるんじゃないかという僕の危惧は、取り越し苦労だったみたいだ。
[p]
[voice storage="data1/ボイス/v_lun3779.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、だから大切なものは何があっても守りたいと思う……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2880.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3780.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。君は身体上の理由で、卒業まで一緒にいられないかもしれないと言っていたが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
きたっ！
[p]
[font size="29:29"]
[font size="24:24"]
[playse storage="data5/効果音/se134a.ogg" channel="1" loop="true"]
とうとうこの瞬間がやってきた。言わないと。僕は男だって。
[p]
[voice storage="data1/ボイス/v_lun3781.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「先に聞いておくが、病気か何かか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2881.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ……体は至って健康です。ここ数年、病気に罹ったことはありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3782.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というと、実は身体上の理由ではなく、金銭の問題だったりするのか？　こういうのはよくないのかもしれないが、私は君だったら、ある程度の大きな額でも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2882.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちちち違います！　家族に借金もありませんし、自分の身の丈にあった生活をしているつもりです。金銭面で不自由を感じたことはありません」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa2883.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それに金銭の問題は、どんな信頼関係だろうと壊す恐れがあります。労働の正当な対価はいただいていますから、それ以外のお金の貸し借りをルナ様との間に持ちこみたくありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3783.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか……よかった、君がそう言ってくれるひとで。私も金が絡むことで人が変わる瞬間を何度か見てきたからな。安心した」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3784.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、そのどちらでもないとすると、私には想像もつかない問題を抱えているのだろうが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2884.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。実はその話をしに今日は来ました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3785.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。でもそれは君の都合だ。私の都合も聞いてくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2885.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3786.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、実は『身体上の理由』という部分が怖い。急を要することならすぐに聞いてやりたいが、卒業まで引きのばせる問題ならちょっと待て。覚悟を決めるのに時間が欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2886.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
ルナ様がとてつもなく弱気なこと言ってる……。どころか、歳相応の普通の女の子になっちゃってる……ルナ様……。
[p]
[voice storage="data1/ボイス/v_lun3787.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「他ならぬ君の問題だから、私だって何でも受けいれたいと思っているんだ。ただ『何でも』の想定をして、色んな覚悟を決めておきたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3788.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「たとえば実は君がサーシャと同じ悩みを抱えていて、将来は男になりたい、体も男にしてしまいたいと思っているパターンなども考えたんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
んぐっ！か、かなりニアピンです……男になりたいどころか、男の体です。
[p]
[voice storage="data1/ボイス/v_lun3789.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が男になるなんて問題だったら、今日明日にでも受けいれるというのはちょっと難しいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[playse storage="data5/効果音/se158.ogg" channel="1" loop="true"]
全力でアウト――！！
[p]
[font size="36:36"]
[voice storage="data1/ボイス/v_lun3790.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「数日は立ち直れないかもしれない。こんなにかわいい私の朝日の体が、胸毛や脛毛で穢れたり、あまつさえ筋肉で逞しくなるなんて考えたくもない」
[p]
[font size="24:24"]
[stopse channel="1"]
あ、危なかった……あわわわわわ、いくら強固な信頼関係を結んだと言っても限度があった。よかった、言わなくて。この問題に触れるのは少し早かったんだ。
[p]
[voice storage="data1/ボイス/v_lun3791.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あとは、君の中に多重の人格が潜んでいるとかな。あるいはどこかの国で養成されたＳＰとか。突拍子もないことを色々考えた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
いえ、男という発想をした時点でビンゴです。あんまり突拍子なくないです。
[p]
[voice storage="data1/ボイス/v_lun3792.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、そのレベルの問題でも、受けいれるようになりたいと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2887.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3793.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君を失いたくない。君がいてくれて良かった。朝日が私の下へ来てくれた幸せを、いまとても噛みしめている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3794.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はこの気持ちに水を差したくない。だから君の都合もあると思うが、もうしばらく抱えている問題を話すのを待ってほしい。そうだな、できれば……ショーが終わるまでは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2888.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。ルナ様にそう仰っていただけるなら、私から異存は特にありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3795.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頼む。せっかく覚悟をして訪ねて来てくれたのだろうが、今は幸せな気分に浸っていたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3796.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひとを信じられることが、これほど幸せだと感じたことは久しくなかったからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2889.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
う、うん。ルナ様の言うとおりだ。何でもかんでも急ぎすぎればいいってものでもない。思いきり核心を突かれたけど、それだって時間が経てば受けいれてくれると言ってるんだ。今は全てを打ちあけられていないとしても、いずれ来るその日を信じて待っていよう。
[p]
[voice storage="data1/ボイス/v_lun3797.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2890.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3798.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日も、私と同じ気持ちを少しでも感じてくれていると嬉しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2891.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、もちろんです。ルナ様にそこまで言っていただけて、心から幸せです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3799.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
ルナ様が顔を僕と逆側に向けたと思ったら、それまで握っていた手がはらりと解けていった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
あれ？　割と良い会話をしていたと思ったけど、どうして手を離して……。
[p]
[voice storage="data1/ボイス/v_lun3800.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これは念の為に聞いておくが。いやあくまで念の為なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3801.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の問題というのは、女性ながらに女性しか愛せないということではないよな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2892.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あぃうっ……！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3802.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「違う！　そうだと決めつけてるんじゃない！　確認をしているだけだ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
だけどルナ様は目を合わせてくれなかった。そっぽを向いたまま大きな声を続ける。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3803.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなことで動揺されると、まるで私が図星をついたみたいじゃないか。違うなら落ちついて違うと言えばいいんだ。馬鹿じゃないのか、全く」
[p]
[stopse channel="1"]
確かに僕も動揺していますが、ルナ様も顔が真っ赤です。というよりも、まるで自分がそのことを責められているような気になった。正直なところ、使用人の身ではあるけど、少しだけ言いかえしたくなった。だって……。
[p]
[voice storage="data11/ボイス/v_asa2893.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3804.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2894.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は、そう仰られますが、私は……その」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3805.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ。今さら遠慮する必要もないだろう。言いたいことがあるならはっきり言え」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2895.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では、はっきりと言います。ルナ様は私が不純な気持ちでいるかのように仰られますが、昼間にキスをしたのはルナ様からでした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3806.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「――……～っっっ！！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[playse storage="data5/効果音/se138.ogg" channel="1"]
ルナ様が腰から上を大きく捩った。腰の骨が心配になるほど、その身体を不思議な体勢に捻っていた。もちろん僕がいる側とは真逆の方向に。
[p]
[voice storage="data1/ボイス/v_lun3807.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はなんてことを言うんだ、主人に対して心配りというものがないのか。自分の発言に気を使え、少しは遠慮というものを覚えろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2896.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「言っていることが数秒前と１８０度リバーシです。ルナ様は遠慮するなと仰られました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3808.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい馬鹿。私がその話をずっと避けていたのは気付いていただろう。もうこの話は嫌だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2897.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも私、初めてだったんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ばふん！　とうとうルナ様がベッドへ横倒しになった。これ以上体を捻るのは、人間の可動域的に無理だったんだろう。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se217.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3809.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んッ、くっ……そ、それは悪いことをした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2898.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ全く。初めての相手がルナ様で、よかったと思っています」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3810.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……～～～っっ！！！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
ばふん！　ばふん！　横倒しになったルナ様が跳ねる。取りみだすとはこういうことだと、体で表現してくれていた。
[p]
[fx kind="effect" motion="頷き２"]
[playse storage="data5/効果音/se217.ogg" channel="1" loop="2"]
[voice storage="data11/ボイス/v_asa2899.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様も初めてでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3811.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はい、そうだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2900.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「後悔はされていませんか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3812.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「していない。後悔するくらいなら最初からしない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2901.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よかった……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
まだこっちは向いてくれないし、腕は震えてるけど、ルナ様は腕を使ってゆっくりと上半身を起こした。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2902.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3813.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2903.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうして、私にキスしたのでしょう？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕はずばりルナ様の真意を聞いてみた。
[p]
[voice storage="data1/ボイス/v_lun3814.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうしても何も女性同士の心愛のキスだ。主従としてなんの問題もない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2904.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「問題ないのでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3815.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ない。それとも君は、なにか特別な感情でも持ったというのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2905.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3816.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「は？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
僕が違う答えをすると思っていたらしい。ルナ様がようやく僕の顔を見てくれた。
[p]
[voice storage="data11/ボイス/v_asa2906.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「先ほども言いましたが、嬉しかったです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
赤い瞳がぱちくりと開き、その瞳孔までがよく見えた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2907.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「思いだすと胸が昂ぶり熱くなります。こんな気持ちは初めてです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
目の前の顔が瞳と同じくらい赤くなった。肌が白いせいで、相変わらず顔色が他のひとよりもわかりやすいというかわいそうなひとだ。だけどそんなところも愛しいです。
[p]
[voice storage="data11/ボイス/v_asa2908.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし、望んでいいならもう一度――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[playse storage="data5/効果音/se002.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2909.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぶっ！」
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ぶん！と何かが飛んできた。ルナ様の手の平だった。攻撃的な類のものではなく、僕の口を塞ぐためだけのスタンプだ。まったく痛くないけど、その小さな手が顔のど真ん中に貼りついた。
[p]
[voice storage="data1/ボイス/v_lun3817.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういう不純な関係は求めない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_15.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「むぐ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3818.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はもう部屋へ戻れ。明日になれば少しは頭も冷えるだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_12.png"]
僕は求めすぎたみたいだ。もう一度というのは欲張りだった。こくりと頷いたら手が剥がれた。言葉に従うことをわかりやすく示すため、ベッドから立ちあがって深々と頭を下げる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_12.png"]
[voice storage="data11/ボイス/v_asa2911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「贅沢が過ぎました。お許しいただきありがとうございます、お優しいルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕が丁寧に頭を下げたことで、ルナ様も主人モードに戻ったみたいだ。まだ仄かな熱量は残っているものの、その肌色は普段と大差ない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa2912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「夜分に失礼いたしました。明日の朝、いつもの時間に伺います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3819.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おやすみ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa2913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おやすみなさいませ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg06d.png"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
ドアを閉じると、体の中の熱が部屋の中へ吸いこまれていくかのように穏やかな気持ちになった。でも愛情の強さは変わらない。興奮に似た熱情がゆっくりと溶け、じんとした愛しさに変わっていくのを感じる。ルナ様が愛しい。ドアは閉じているのに、僕はその正面に体を向けて突ったっていた。中にいるひとのことを想うと、いつまでも、一晩中でもここで立っていたい錯覚にとらわれる。これは忠誠？　奉仕の心？　いや違う。それは今までだって持っていた。この半年で生まれ育った、秘めた想いが胸の中を占めていく。すぐに自覚した。僕はルナ様が好きです。愛しくて憧れて、恋しています最初は彼女の才能への憧れかと思ってた。長い時間を共に過ごして生まれた思慕の心かと思ってた。だけどそれらを含めて、今はあなたのことが好きです。抱きしめたときの感触が忘れられません。本当は、まだ少しだけここにいたい。でも彼女がドアを開けて、その顔を見てしまえば愛しくて触れたくなる。
[p]
[voice storage="data11/ボイス/v_asa2914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おやすみなさいませ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
部屋の中で口にした言葉をもう一度繰りかえした。明日の朝も会えることを期待しながら。
[p]
[position layer=1 page=fore left=1600 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[position layer=1 page=fore left=1240 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
と思ってたら、本当に本人が出てきた。それもドアを僅かだけ開いて、そこから覗きこむように。
[p]
[voice storage="data11/ボイス/v_asa2915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3820.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひとつ、言いわすれた。オランダでも同性同士で結婚できるらしいぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_12.png"]
[voice storage="data11/ボイス/v_asa2916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　それはどういう……」
[p]
[position layer=1 page=fore left=1600 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_12.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se235a.ogg" channel="2"]
[playse storage="data5/効果音/se112.ogg" channel="1"]
僕の質問に、返事どころか、言葉が届いているかも怪しい早さで、ルナ様はその姿を消してしまった。いつもあれだけ冷静だったのに。普段の言動を思いだすと、自然に笑みがこぼれて抑えきれなかった。
[p]
[voice storage="data11/ボイス/v_asa2917.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……お慕いしています」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ドアの真ん前にいれば届く程度の声で呟いた。だからきっと、今の言葉はルナ様に届いてはいないだろう。それをいいことに、僕は同じ言葉を何度かドアに向かって発した。おそらくルナ様はもうベッドの中だ。だからこの声も届かないだろう、きっと。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[layopt layer=13 page=fore visible=false]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[layopt layer=13 page=fore visible=false]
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
[jump storage="scenario/本編/L09_03A.ks" target="*MAIN"]
