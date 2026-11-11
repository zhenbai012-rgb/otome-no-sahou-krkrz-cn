; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"桜小路が陽を照らす\"|\"３月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C03_01B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_03月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data11/ボイス/v_asa0043.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「じゃあ行ってくる」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_res0106.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい。せいぜい正体バレしないように気を付けてください。来年になったら私も追いかけますので」今日から僕は、ルナ様の元で暮らすことになった。本格的な使用人生活の始まりだ。八千代さんが先輩として付きっきりで指導してくれる期間はたった一週間。それ以降は、学院の講師としての準備があって、四六時中ルナ様の面倒を見るわけにはいかないらしい。それまでに家事全般は不足なくこなせるようにならないと。八千代さんがいなくなったら、お客様の対応も僕が引きうけるわけだし。
[p]
[voice storage="data11/ボイス/v_asa0044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「紹介してくれた、りそなの顔を潰さないように努力しないと」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_res0107.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はあ。妹、ルナちょむとはネット上の付き合いがメインなので、面子とか気にしたことはないですけど」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそなは友達が少ないんだから、ルナ様と仲良くすればいいのに。向こうはりそなのこと気に入ってると思うよ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_res0108.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹の前では様付けをしなくていいのに……身も心もすっかり使用人ですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa0046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0109.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まさか『家事を頑張らなきゃ！』とか『お客様には丁寧な対応をしないと！』なんて考えてませんよね？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_asa0047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ナチュラルに考えてた……ごめん」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_res0110.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹に謝らなくても。本来の目的を見失わないよう、頑張ってください」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg25a.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
そうなんだ。りそなの言う通り、僕は使用人になるため、このハイセンスな道を女の子の格好で歩いてるわけじゃないんだ。
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm12.ogg"]
[playse storage="data5/効果音/se717.ogg" channel="1" loop="true"]
目的を忘れないようにしなくちゃいけない。どんな職種でもいいから、僕は服飾に携わる仕事をしたい。販売員……で終わるのはちょっと困るけど。夢を大きく持つなら、この辺りにもお店を出したいな。ヒルズの中……ううん、路面店がいい。その近くに住んで、自分のアトリエを持ったり……この、日本でも一、二を争うファッションの中心地で。
[p]
[stopse channel="1"]
って、そうだった。ここはオシャレな場所だ。歩いてる人たちはみんな、服も、靴も、鞄も、身に付けてるものの一つ一つに気を使ってる。そんな中、ウィッグを着けて化粧までして、女の子の格好してる僕……周りの人と目が合わせられない。脅えてる自分は、まるで初めて東京へ出てきた地方の女の子だ。ラプォーレの前あたりには、奇抜な格好をしている人がそこそこ居るけど、彼らは個性的なだけで、ガチの女装なんてしてる人はいない。それか、ドラァグクイーンと見間違えるほどの派手な格好をしてる男性か。その個性的な子たちも、いま歩いてるヒルズの付近まで来ると姿を消していき、モード、コンサバ、ナチュラル系のファッションをした人が増えた。今の僕は浮きまくってる。はっきり言えばヘンタイだ。りそなは違和感がないと言ってたし、これからは三年間も女性として過ごさなくちゃいけないんだから、こんな初日でバレる程度なら最初から無理だったってことだ。だから僕は、開きなおって堂々とすべきだろう。だけど不安が消えない。本当に大丈夫だろうか。この人混みの中でもし女装だとバレたら、ものすごく恥ずかしいことになる。青山の方へ近づくにつれ、どんどんいたたまれなくなってきた。うぅ、みんな、見ないでください。僕のことを見ないでください。ああ恥ずかしい、すごく恥ずかしい。恥ずかしさが限界を超えて、身体が熱くなってきた。火照って、頭が、くらくらする。
[p]
[position layer=11 page=fore left=1600 top=0]
[image layer=11 page=fore storage="data2/画像/cutin/cut007.png"]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_x060001.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「すいません！　僕『ファット』って雑誌の者なんですけど、今度、女の子のファッション特集やるんで、スナップ写真撮らせて……あ、あれ？」
[p]
[voice storage="data11/ボイス/v_asa0048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　ぼく……私、ですか？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
うわあ、うっかり僕って言っちゃった。どうしよう、逃げた方がいいのかな。この人オシャレっぽいし、男だとバレたら、絶対キモいやつだって思われる。
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_x060002.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「え、なにこの子、素朴なのにレベル高けー……あ、仕事いいからさ。ちょっとメシでもどう？　てか雑誌モデルとか興味ある？」
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ないです……ていうか、あの」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
頭がぼーっとして、なに話してるか、話せてるか、よくわからないです。
[p]
[voice storage="data1/ボイス/v_x060003.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「キミ顔赤いよ？　休んだ方がよくない？　そこ知りあいのカフェだからさ、ちょっと休憩しよう？」あ……会話なんてしたら、絶対にボロが出る。性別が明らかになる。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
手首を握られた。こんな街中で、ヘンタイだって暴露されるのは嫌だ――
[p]
[voice storage="data1/ボイス/v_miz0001.ogg"]
[cm]
[font color="#99ccff"]声[/font][r]「お待ちください」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa0050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data2/画像/ev/miz01a.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
誰？
[p]
[msgshow]
[voice storage="data1/ボイス/v_hok0001.ogg"]
[cm]
[font color="#99ccff"]スーツ[/font][r]「ナンパでしょうか？」
[p]
[voice storage="data1/ボイス/v_x060004.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「え？　あっ、いや全然！　俺、仕事中だし」
[p]
[voice storage="data1/ボイス/v_hok0002.ogg"]
[cm]
[font color="#99ccff"]スーツ[/font][r]「そうですか。ですが、及び腰の女性の腕を握っていては、そう誤解されても仕方ありませんね」
[p]
[voice storage="data1/ボイス/v_x060005.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「うわ、ごめん！」
[p]
[voice storage="data1/ボイス/v_hok0003.ogg"]
[cm]
[font color="#99ccff"]スーツ[/font][r]「お仕事へ戻られた方が良いのでは？　彼女は私が介抱いたします」
[p]
[voice storage="data1/ボイス/v_x060006.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「え、お姉さんは誰？　てか何者？」
[p]
[voice storage="data1/ボイス/v_hok0004.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「誇り高きブラックホーク族の一員、杉村北斗です」
[p]
[voice storage="data1/ボイス/v_x060007.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「いやいや。いやいやいや。あんたばりばり日本人だよね」
[p]
[voice storage="data1/ボイス/v_hok0005.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「我らは誇り高き一族です。嘘付きません」
[p]
[voice storage="data1/ボイス/v_x060008.ogg"]
[cm]
[font color="#99ccff"]オシャレ髭[/font][r]「あー……あ、そうだね。そんじゃ後はお願いします。そっちの子もまたね」
[p]
[voice storage="data11/ボイス/v_asa0051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg25a.png"]
[layopt layer=11 page=fore visible=false]
[position layer=1 page=fore left=890 top=740]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_05.png"]
[position layer=2 page=fore left=390 top=740]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
雑誌社の人は、何度か僕のことを振りかえりながら仕事に戻っていった。
[p]
[voice storage="data1/ボイス/v_miz0002.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「ごめんなさい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_06.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_06"]
[voice storage="data11/ボイス/v_asa0052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[voice storage="data1/ボイス/v_miz0003.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「本当は、声を掛けた時よりも、少し前から見ていたのです。ただ、相手の方が男性でしたから、中々止めに入る勇気が出ませんでした。ご無事ですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_03.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_03"]
[voice storage="data11/ボイス/v_asa0053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……何かされたわけではないので」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0004.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「私は男性が苦手で、話し掛けられるだけで怖いと感じてしまうので……あなたも怖い思いをしているのではないかと」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_06.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_06"]
そこまで言いかけて、僕を助けてくれた女性は、はっとした表情を見せた。
[p]
[voice storage="data1/ボイス/v_miz0005.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「それとも、私はなにか勘違いをしていますか？　お話の邪魔をしたのでしょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_07.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_07"]
[voice storage="data11/ボイス/v_asa0054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、そんなことないです！　困っていたから助かりました。怖いと思っている男性相手に、声を掛けてまで救っていただいて……本当にありがとうございます。相当の勇気がいったでしょう？」
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0006.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「はい。とても怖かったです。だけど脅えている女性を見捨てるのはもっと怖いことだと思いました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_00"]
どうやら純真な人みたいだ。嘘や人を騙したりする類の人ではないらしい。
[p]
[voice storage="data11/ボイス/v_asa0055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっと、そっちの……杉村さん？　も、ありがとうございます」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_hok0006.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「北斗とお呼びください。おや、火照りが大分取れましたね。先程までは、熱があるのかと心配になるくらい顔が赤かったのですが」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それはただ恥ずかしかっただけです。ごめんなさい、身体の事情とか、そんなのじゃないです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
体は全然平気なんだ。恥ずかしいから体が熱くなっていただけで、優しいひとと話したら気持ちが落ちついて楽になった。この人たちの目は不審者や変質者を見るときのものじゃない。よほど偏見がない人なら別だけど、これだけ間近で会話しても気付かれてなければ、女として見られてると信じていいみたいだ。ちょっと自信……とは違うか、安心してきた。
[p]
[voice storage="data1/ボイス/v_hok0007.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「水を用意していたのですが、必要ありませんか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いただきます……あの、でも、ここまでしていただいたなら、何かお礼をしないと……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0007.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「お礼ですか？　それなら私とお友達になってください」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_04"]
[voice storage="data11/ボイス/v_asa0058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0008.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「私は東京で暮らすために関西から来たのですが、まだ着いたばかりで右も左もわかりません。これも何かの縁だと思って、こちらでの最初の友人になっていただけませんか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0009.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「この土地で、気兼ねをしなくて良い、一からの友人が欲しいと考えていたんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_00"]
[voice storage="data1/ボイス/v_miz0010.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「このような道端で見知らぬ方と知りあう機会など、滅多にはありませんから。きっと私たちの間に、良い縁があるのではないかと思うのですが」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_04"]
[voice storage="data11/ボイス/v_asa0059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「友達？　はい。私で良ければ、ですけど」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0011.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった！　私は花之宮瑞穂といいます。瑞穂で構いません。北斗、名刺をお渡しして」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
あ、しまった……連絡先を渡されても、僕からは連絡できない。この格好で何度も会ったら、バレるリスクを高めるだけだ。
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_m_0_0_04.png"]
助けてもらった恩返しができればと思ったけど、友人になりたいと言われた時点で断っておくべきだった。でもここで去ったら失礼だし……受けとらないわけにはいかない。一度か二度会うくらいなら、いいかな。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。えと、私は小倉朝日です。名刺は……持ってなくて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
幸いだったのは、ここで嘘をつかずに済んだことだ。大蔵遊星名義の名刺は家に置いてきたし、今の名前のものは作ってない。
[p]
[voice storage="data1/ボイス/v_miz0012.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「構いません、もうお顔もお名前も覚えました。あさひさん、ですね。旭日の旗を象徴するような、我が国の女性に相応しい素敵なお名前ですね。あさひさんと呼んでも良いでしょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa0061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、もちろんです。ただ、漢字はそっちの旭じゃないです。朝昼夜の朝に、一日二日の日を使います」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0013.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それでは日章旗をお名前とされているのですね。とても素晴らしいことだと思います」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
うーん、実名じゃないから誉められても素直に喜べない。自分の名前に星が入ってるから、星といえば太陽かなって感覚で適当に付けただけだし。
[p]
[voice storage="data1/ボイス/v_miz0014.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「このあと私たちは、青山で人と会う約束があるんです。予定の時間にはまだしばらく余裕があるので、こうして東京を散策していたところなんです。もしご都合がよければ、朝日さんもご一緒にいかがですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa0062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ！　いえその、私はこのあとお仕事の……アルバイトの面接があって。ごめんなさい、今日は駄目なんです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz0015.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうですか、残念です……ではまた今度、ご一緒していただけますか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa0063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
助けてもらった手前、否定の返事ができない……バレたら困るので、自分からお誘いできる機会はあまりないと思います。ごめんなさい……。
[p]
[voice storage="data1/ボイス/v_miz0016.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お待ちしていますから、お気軽に電話くださいね。この名刺に書いてある番号は私個人のものですから、いつ連絡していただいても構いません。とても楽しみにしています」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
ただ話すための電話は……あまりできないだろうなあ。もし偶然この格好でお会いすることがあれば、その時は友人として振舞わせてもらいます。
[p]
[voice storage="data1/ボイス/v_hok0008.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様、小倉様には時間の都合がございます。そろそろお別れいたしましょう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz0017.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。非常に残念ですが、お仕事では仕方ありませんね。またお会いしましょう？　東京での大切な、大切な、初めてのお友達ですから。ごきげんよう、朝日さん」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_hok0009.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お身体にはくれぐれもお気をつけて。あなたに大地の神のご加護があらんことを。ポゥ！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。またの機会に。助けていただいて、本当にありがとうございました」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
立ったまま見送ってくれている。本当に良い人たちだった。だけどお会いできるのは、あと一度か二度のつもりです。さようなら瑞穂さん！　できれば男としてお会いしたかったです！
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg26a.png"]
瑞穂さんに助けていただいた分、予定よりも行動が遅れてしまった。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
その時間を取りもどすため、普段の１．５倍の速さで歩きつづけてかれこれ１０分。ちょっと疲れてきた。でもその甲斐があって、余裕を保ったまま、ルナ様のお屋敷の近くまで来ることができた。さて、どうしよう……これからルナ様のお屋敷に着いたとして、荷物を部屋へ置いたら、すぐに仕事が始まる感じかなあ。使用人なんだから、初日はお休みだなんて期待しちゃいけないよね。ずっと歩きっぱなしだし、緊張もしたし、適当なお店へ入って、軽く休憩してからルナ様のもとへ向かおう。そんな風に方針を決めて「店員さんの目ができるだけ悪そうな……お爺ちゃんお婆ちゃんのやってるお店なんてないかな」なんて、呑気に考えつつ歩きはじめたときだった。
[p]
[cm]
[font color="#99ccff"]犬[/font][r]「ォオーン！」
[p]
[playse storage="data5/効果音/se822.ogg" channel="1"]
ん？
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[cm]
[font color="#99ccff"]犬[/font][r]「オ・ォーン！」
[p]
[playse storage="data5/効果音/se823.ogg" channel="1"]
あれ？　あれれ？
[p]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
前へ進もうとすると腰が引っ張られる。なんだろう、この感覚……。
[p]
[layopt layer=4 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/ev/asa02a.png"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
うわあ！
[p]
[font size="36:36"]
[msgshow]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
腰から下がスースーすると思ったら……めめめめくられてる！？
[p]
[font size="24:24"]
[cm]
[font color="#99ccff"]犬[/font][r]「ヴァオ゛オオォォ――！！」
[p]
[font size="36:36"]
[fx kind="effect" file="effect/effect01" motion="振動" value0="300" value1="50" value2="50" shake="1" shake="1"]
[playse storage="data5/効果音/se823.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちょ、ええっ……えええっ！？」
[p]
[font size="24:24"]
[cm]
[position layer=11 page=fore left=1920 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg26a.png"]
[fx kind="effect" file="effect/e画面移動" motion="全体移動" speed="400" value0="-1280"]
[fx kind="effect" file="effect/e画面移動" motion="全体移動" speed="400" value0="1280" value3="-1280"]
[fx kind="effect" motion="全体移動" speed="400" value0="-1280" value3="0"]
[fx kind="effect" motion="全体移動" speed="400" value0="1280" value3="-1280"]
思わず二度見した。だけど僕のスカートを咥えた犬が、必死に背伸びしようとしている現実は変わらなかった。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
一度目が合ったら、途端に強烈な力が加わった。このままスカートを引っ張りあげられたら、爪先立ちになって転んでしまう。
[p]
[voice storage="data11/ボイス/v_asa0066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあああっ！　あの、誰か！　助けてくださいっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
周囲に助けを求めるも、その犬は思ったより大きくて、さらに凶暴な顔付きをしていた。助けに近寄ろうとしてくれた男性会社員（推定４０歳）が、一睨みで追いかえされた。
[p]
[playse storage="data5/効果音/se823.ogg" channel="1"]
[playse storage="data5/効果音/se125.ogg" channel="2"]
ああああ……いま後ろから見たら、僕のパンツ丸見え――ていうか前も危ない！慌てて押さえたものの、背中側は犬の力が凄くてびくともしない。トランクスじゃなくて、女性用の下着を穿いてて良かっ――良くない！　全然良くない！　男としても女としても恥ずかしい！
[p]
[playse storage="data5/効果音/se215.ogg" channel="1"]
この世に男として生を受けて、まさかスカートめくりされて、しかもそれを押さえる日が来ることになるとは思わなかった。その上、相手は犬。
[p]
[cm]
[font color="#99ccff"]犬[/font][r]「シュルあァー！　ヴォォワああァー！　ブシュロワわあああ――！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se823.ogg" channel="1"]
[stopse channel="2"]
うわああああ！　幼い頃、通りすがりの女の子が男の子にスカートをめくられているのを見かけた時は、他人事のように思っていた。でもようやくわかった。これは本当に恥ずかしい。将来僕に息子ができたら、絶対に女の子のスカートはめくっちゃいけないと厳しく躾けよう。何があっても、それだけは徹底的に教えよう。犬が最大限に身体を伸ばしたせいで、僕はもはや爪先だけで体を支えていた。いつ前に転んでもおかしくないけど、そうなったらスカートが破れて下半身が丸出しだ。
[p]
[fx kind="effect" file="effect/effect01" motion="振動継続" value1="10" value2="-10" shake="1" shake="1"]
[cm]
[font color="#99ccff"]犬[/font][r]「フシュるるるるるヴァあ゛あ゛あぁああ゛ぁぁ――！！」
[p]
[voice storage="data11/ボイス/v_asa0067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひっ！」
[p]
[font size="36:36"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
しかも恐ろしいことに、その犬は前足で僕の下着をわっしと掴んだ。わかっててやってるんじゃないかと疑いたくなるほど、彼（絶対オスだ）の爪は正確に下着の両端に引っかかっていた。
[p]
[font size="24:24"]
こんな公衆の面前でお尻丸出しって……そそそそそれだけは駄目えええええええー！動物相手に暴力はいけないと思って我慢してきたけど、これはもう許容範囲を超えてる。こうなったら本気で戦うしかない！
[p]
[voice storage="data11/ボイス/v_asa0068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いい加減にっ……！」
[p]
[fx kind="effect" file="none"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj0001.ogg"]
[cm]
[font color="#99ccff"]声[/font][r]「そこまでですわ！」
[p]
[font size="29:29"]
[stopbgm]
えっ？　そこまで……？
[p]
[font size="24:24"]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj01a.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data1/ボイス/v_ufj0002.ogg"]
[font color="#99ccff"]女性[/font][r]「モトカレ、何をしていますの！？　冗談では済まされませんわよ！」
[p]
[msgshow]
どうやら飼い主みたいだ。彼女がリードを引っ張ると、犬は大人しく僕のスカートから口を離した。
[p]
[voice storage="data1/ボイス/v_ufj0003.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「大丈夫ですの？　私のペットが迷惑を掛けてしまって、申し訳ありませんわ」
[p]
[voice storage="data11/ボイス/v_asa0069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます……日本語お上手ですね」綺麗なブロンドだ。天然なんだろうな。その女性の天使のような外貌を目にして、僕の頭は急速に落ちついていった。外見からは想像もできない堪能な日本語に違和感を覚えるより、会話ができるという安心感が先だった。
[p]
[voice storage="data1/ボイス/v_ufj0004.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「洋服は平気ですの？　汚れてはいませんの？　破れていたら新しいものに買い直させていただきますわ。この通りにはショップも数多くありますし、見せてごらんください」日本語の発音は上手いけど、使い方は微妙に間違ってる。ただこのままでも意味は通じるから、下手に教えたり、余計な真似はしない方がいいかな。ブロンドの女性は僕の穿いているスカートを調べ、やがて苦々しそうな表情を浮かべた。
[p]
[voice storage="data1/ボイス/v_ufj0005.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「ああ、やっぱり……貴女のスカートに歯型の穴が空いてしまっていますわ。サーシャ！」
[p]
[voice storage="data1/ボイス/v_sbj0001.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg26a.png"]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
わ、また綺麗な人が出てきた……青山で外国人を見かけるのは珍しいことじゃないけど、この二人の肌、髪、そして瞳の色の美しさは、今日見た中でも抜群だ。
[p]
[cm]
[voice storage="data1/ボイス/v_sbj0002.ogg"]
[font color="#99ccff"]サーシャ[/font][r]「この度は、美しい私の美始末でモトカレのリードを手放してしまい、大変な迷惑をお掛けしちゃったわね。美しい顔でおわ美するわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
この人も日本語が上手いけど、やっぱりどこかおかしい。
[p]
[voice storage="data1/ボイス/v_ufj0006.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「サーシャ。謝罪は主人である私がします。これから彼女への償いについて決めますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_02.png"]
[faceimg file="ユルシュール/UFJ_F_2_0_02"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[position layer=1 page=fore left=790 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
[position layer=2 page=fore left=490 top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
彼女たちは小声で囁きあった後、申し訳なさそうな顔を僕に向けてきた。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj0007.ogg"]
[font color="#99ccff"]女性[/font][r]「今から私たちが付き添い、貴女に似合う最高のスカートを弁償いたしますわ。それで許していただけますの？」
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[faceimg file="ユルシュール/UFJ_F_2_0_03"]
[voice storage="data11/ボイス/v_asa0070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「弁償していただけるんですか？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_16.png"]
[voice storage="data1/ボイス/v_ufj0008.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「ええ。このスカートを買ったお店に、連れていっていただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
[faceimg file="ユルシュール/UFJ_F_2_0_01"]
[voice storage="data11/ボイス/v_asa0071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……このスカートは、私の持ち物ではないんです。妹の洋服を借りていて……だから、買ったお店まではわかりません」
[p]
[image layer=4 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_01.png"]
[voice storage="data1/ボイス/v_ufj0009.ogg"]
[cm]
[font color="#99ccff"]女性[/font][r]「そうなんですの？　それならなおさら弁償しなくてはなりませんわね。連絡先を教えていただけないかしら。こちらからも名刺を渡しておきます。受けとりたまえ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_07.png"]
[faceimg file="ユルシュール/UFJ_F_2_0_07"]
[voice storage="data11/ボイス/v_asa0072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「語尾だけ急に男らしくなりましたね。えっと、私は小倉朝日と言います。名刺はいま持ちあわせていないので、後ほどこちらからご連絡いたします」
[p]
[image layer=4 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_06.png"]
受け取った名刺には仏語で名前が記されていた。「Ｕｒｓｕｌｅ＝Ｆｌｅｕｒ＝Ｊｅａｎｍａｉｒｅ」――ユルシュール＝フルール＝ジャンメール。
[p]
[voice storage="data1/ボイス/v_ufj0010.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それと、弁償とは別に、今回の件のお詫びをしなくてはなりませんわね。お時間はありますの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data11/ボイス/v_asa0073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、時間ですか……あ、あああーっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/朝日/asa_s_2_0_15.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj0011.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ、なんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[voice storage="data11/ボイス/v_asa0074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの、ごめんなさい！　よく考えたら私、いまから新しい勤め先へ行くところで……時計を見たら、もう時間がギリギリでした！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_13.png"]
[voice storage="data1/ボイス/v_ufj0012.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そのようなご都合がありますのね。わかりました、引きとめている場合ではありませんわね。すぐに向かうといいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data11/ボイス/v_asa0075.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい！　また後日お会いいたしましょう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/朝日/asa_s_2_0_08.png"]
[voice storage="data1/ボイス/v_ufj0013.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、最後にもう一度」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
慌ただしく去ろうと体の向きを変えた間際、まるで日本人のように深々と頭を下げるユルシュールさんが見えた。
[p]
[voice storage="data11/ボイス/v_asa0076.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_16.png"]
[voice storage="data1/ボイス/v_ufj0014.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「大切なスカートを傷付けてしまい、本当に申し訳ありませんでしたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0015.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「少し触れただけで、貴女の妹がどれほど丁寧に使っていたかがわかりましたの。心よりお詫びいたしますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
天使のような容貌をした女性が、美しい姿勢で頭を下げている。その姿は僕だけではなく、周りの通行人も見とれるほど可憐だった。
[p]
[voice storage="data1/ボイス/v_ufj0016.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「また、お会いできますわよね？　お詫びさせていただきたいんですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_08.png"]
[voice storage="data11/ボイス/v_asa0077.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、お願いします。また連絡させてもらいます」
[p]
[image layer=4 page=fore storage="data3/立ち絵/朝日/asa_s_2_0_08.png"]
ふっと流れる柔らかい空気。それを感じとったのか、彼女の側にいたもう一人の女性も頭を下げた。
[p]
[voice storage="data1/ボイス/v_sbj0003.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「美しい私からも深くおわ美するわ。私よりも不細工なモトカレ、貴方もお謝りなさい」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
ずっと気になってたけど、モトカレって犬の名前なのかな。そんな仏語聞いたことないけど、まさか日本語じゃないよね。あれ？　そういえばモトカレはどこに……あっ。
[p]
[playse storage="data5/効果音/se823.ogg" channel="1"]
僕が自分を襲った犬を目で探した一瞬の出来事だった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=11 page=fore storage="data2/画像/ev/ufj01b.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[font color="#99ccff"]モトカレ[/font][r]「ぶしゅルルルルルルルゥ！」
[p]
[font size="36:36"]
[msgshow]
[playse storage="data5/効果音/se823.ogg" channel="1"]
モトカレはあろうことか、己の主人のスカートを背後からめくりあげていた。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_ufj0017.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「は……」
[p]
[stopse channel="1"]
唖然。ぼくもかのじょも、サーシャさんも。
[p]
[voice storage="data1/ボイス/v_ufj0018.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですのこれは――っ！？」
[p]
[font size="36:36"]
[fx kind="effect" file="effect/effect01" motion="振動継続" value1="50" value2="-50" shake="1" shake="1"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
ユルシュールさんが叫ぶ。だけどとき既に遅し、彼女はさっきの僕よろしく爪先立ちにさせられていた。
[p]
[font size="24:24"]
[fx kind="effect" file="effect/effect01" motion="def"]
[voice storage="data1/ボイス/v_ufj0019.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ででっ、ですのですのですわ、ですわですわですの――っ！？」混乱してるんですね。僕も同じ目に遭ったからよくわかります。ですのとですわしか言わないユルシュールさんが何を言いたいのかは、さっぱりわかりませんが！
[p]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se127.ogg" channel="1"]
[cm]
[font color="#99ccff"]モトカレ[/font][r]「フオオオォォーッ！」
[p]
[font size="36:36"]
[voice storage="data1/ボイス/v_ufj0020.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やああっ！？　ここここっ、こけっ、こけてしまいますわっ！　たす、助けえーっ！？」
[p]
[font size="24:24"]
[fx kind="effect" file="effect/effect01" motion="振動" value0="1000" value1="30" value2="30" shake="1" shake="1"]
驚いたときも咄嗟に出るってことは、そうとう日本語を身に付けてるんだな。なんて感心してる場合じゃなくて！何故かサーシャさんが止めようとしないせいで、とうとうモトカレはユルシュールさんの下着の端へ前足を掛けた。
[p]
[fx kind="effect" file="effect/effect01" motion="振動継続" value1="10" value2="-10" shake="1" shake="1"]
[voice storage="data1/ボイス/v_ufj0021.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ひっ！　モトカレ、何をしようとしていますのっ！？　ははは、はな、離さないと餌抜きですわよ！」
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[playse storage="data5/効果音/se1009.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0078.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「貴女のご主人様が襲われてますけど、助けなくていいんですか！？　私はまた襲われる危険性があるので無理です！」
[p]
[voice storage="data1/ボイス/v_sbj0006a.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「この美しい顔に傷が付いては一大美でしょう？」
[p]
[voice storage="data1/ボイス/v_ufj0022.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私を守ることが貴女の仕事ですわよ！　早く助けなさ――あっ、ああああっ！？」
[p]
[fx kind="effect" file="none"]
[layopt layer=11 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
そしてユルシュールさんは脱げるのを防ごうとするあまり、手前につんのめって、下着を腿の付け根までずり下ろしながら転倒した。僕に出来たことは、彼女の体の上へ被さって、周囲の視線から彼女の痴態を隠すことだけだった。
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[cm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
[layopt layer=0 page=back visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C03_01B.ks" target="*MAIN"]
