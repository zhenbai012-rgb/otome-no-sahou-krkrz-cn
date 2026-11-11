; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"嘘の終わり\"|\"１０月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H10_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[cm]
[playbgm storage="data1/音楽/bgm10.ogg"]
――そして、二週間後。僕がりそなと会う約束をした日曜日がやってきた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
今は、手元に男装をする用意がない。何かの間違いで、男の服を見られたらそこでばれてしまうから。一度実家に帰って、りそなに写真を撮ってもらって……早めにお屋敷に戻ってこないと。
[p]
[voice storage="data11/ボイス/v_asa1910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よし……これくらいかな」
[p]
[layopt layer=7 page=fore visible=false]
僕は外に出かけるためにカバンに物を詰める。完全に女の子とはいかないけど、持ち物が少しずつ女子に染まってしまった……。まず、瑞穂の影響でメイク道具を持ち歩くようになった。女性の気持ちを理解するように努めるうちに、僕の女装は少しずつ完成に近づいている。
[p]
[playse storage="data5/効果音/se137.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いや、近づいている……じゃなくて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
誰もつっこんでくれないので、自分でつっこんでおく。それすら忘れたら、僕はもう後戻りができない。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
エントランスに向かう途中でリビングを通ると、瑞穂の姿があった。
[p]
[voice storage="data1/ボイス/v_miz0660.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、ちょうどよかった。今、お部屋に行こうと思っていたの」
[p]
[voice storage="data1/ボイス/v_miz0661.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今日、夕方まで時間はある？　また、朝日に東京を案内して欲しいなと思って……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_04.png"]
[voice storage="data11/ボイス/v_asa1912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ごめんなさい、今日は用事があって。夕方まで戻れないと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0662.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……うん、分かった。今日はひとりで出かけようかな……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa1913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さんについていってもらったほうがいいよ。瑞穂はどうしても目立っちゃうから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0663.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなのよね……私って悪目立ちするのかな。原宿や渋谷に行くときは、周りの人たちの格好を見て合わせたほうがいいと思う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_03.png"]
周りの人たち……ってギャル率が高いから、そっち系の格好だろうか。そもそもギャルって死語かな……。
[p]
[voice storage="data11/ボイス/v_asa1914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂はどんな格好をしても目立っちゃうっていうか……本当に、アイドルみたいな顔立ちだから。スカウトの人だって声をかけてくるよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0664.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もう、それは朝日のほうって言ってるのに。人の言うことをきかない人なんて知りません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_05.png"]
[voice storage="data11/ボイス/v_asa1915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う……ご、ごめんなさい……あっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
瑞穂は初めから怒ってなくて、謝る僕を見てくすくすと楽しそうに笑う。
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[voice storage="data1/ボイス/v_miz0665.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……ごめんね、ちょっと意地悪しちゃった。こんなこと、滅多に言わないのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa1916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……瑞穂のことは怒らせちゃダメだね、って今思ったよ。すごく迫力があるから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0666.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えっ……そ、そんなに？　眉間にしわが寄っちゃってた？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_03.png"]
[voice storage="data11/ボイス/v_asa1917.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、全然」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0667.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……今度は朝日がからかったの？　もう、意地悪」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_13.png"]
こういうやりとりにも慣れてしまって、すごく心地よく感じる。女の子同士でじゃれるのは、初めはそわそわしたものだけど。
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_11.png"]
[voice storage="data1/ボイス/v_miz0668.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あまり引き止めても駄目だよね。行ってらっしゃい、気をつけてね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa1918.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、行ってきます」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[playse storage="data5/効果音/se_風と葉擦れ.ogg" channel="1"]
外に出てきてから、僕は屋敷をふと振り返った。北斗さんに忠告されてから、薄もやのような不安がある。僕は何かを見落としていないか。考えてみても答えが出ないまま、時間だけが流れてしまっている。
[p]
[voice storage="data11/ボイス/v_asa1919.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああ……ダメだ。切り替えないと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
屋敷を出て、りそなの所に着いたら……僕はひととき、『大蔵遊星』に戻る。いつの間にか僕は、その時を待ち望んですらいなかったことに気がつく。この屋敷で皆と一緒に過ごしているあいだに……僕は今までの人生で一番、尊い時間を過ごしていたんじゃないかと思う。もちろん、りそなと過ごしていた時間も同じくらいに大切だ。だから、ちゃんと兄の顔に戻らないとな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[stopse channel="1"]
[playse storage="data5/効果音/se420.ogg" channel="2"]
りそなが手配してくれた車で家に戻る。移動している最中も、誰かに偶然見られたりしていないか気になって仕方がなかった。もとは大蔵のメイドということになっているから、何ら問題は無いんだけど……心配しすぎも良くないか。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopse channel="2"]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
家に着いた僕は、久しぶりに男性の服装に着替えた。あまりに懐かしすぎて、勝手を忘れてしまっている。
[p]
[voice storage="data11/ボイス/v_yuu0266.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……はは……落ち着かないや。大丈夫かな、これで」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
服を着ても馴染めなくて笑ってしまう。僕は男として生まれてきたはずなんだけど……。
[p]
[voice storage="data1/ボイス/v_res0255.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「全体的に、兄の仕草が女性寄りになった気がします。いえ、気持ち悪いということではないですが……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0267.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え、えーと……コホン。僕、僕。僕は変わってないよ、りそな」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data1/ボイス/v_res0256.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そうですね、そこは切り替えてください。私としても、兄に再会した感をもっと味わいたいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0268.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……僕、りそなに兄さんらしいことって何かしてたっけ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0257.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……言われてみると、たいしてしてませんね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0269.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あ、あはは……僕ってもしかしなくても、物凄くふがいないんじゃ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0258.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いえ、ウソです。こうやって無理を聞いて戻ってきてくれただけでも、十分に兄らしいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0270.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕こそ、お兄様が気にしてるってこと教えてくれてありがとう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0271.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「学院でも何度か顔を合わせかけたけど、ぎりぎりでセーフだったと思う。卒業まで、何とか……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0259.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……それが、少し気になります。半年も放置していたのに、『遊星はどうしている』と突然電話をかけてきましたから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data1/ボイス/v_res0260.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄は、上の兄に顔を見られたりしませんでしたか……？　妹は、それを心配していました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0272.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……そう言われると、１００％っていう自信は持てない。でも、ばれてたら僕は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
その時点で、フィリア女学院には居られなくなる……そうならないように、お兄様と交渉するしかない。
[p]
[voice storage="data1/ボイス/v_res0261.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今更ですが……あまりにも細い糸を渡っているような気がしています。兄の資料に、学院長代理が何かで目を通してしまったら……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
衣遠兄様なら、多少のメイクや変装でごまかしていても、僕の正体を見ぬいてしまうだろう。お兄様が学院長だと知るのが、入学する前だったらしっかり対策を考えられたのに……なんていう弱音は、絶対に口にできない。
[p]
[voice storage="data1/ボイス/v_res0262.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……すみません、心配性で。衣遠兄様のことを考えると……怖くなってしまって」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data1/ボイス/v_res0263.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「情けないですね……兄に、学院に行くように言ったのは私なのに。一年したら兄の後についていくなんて、簡単に言ったりして……」りそなの手が震えている。僕が不安な顔をしていたら、彼女を安心させられない……だから、僕は笑った。
[p]
[voice storage="data11/ボイス/v_yuu0273.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「大丈夫……何とかなる。りそなは、何も心配しなくてもいいから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0264.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……お兄さま」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu0274.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そんな顔してたら、幸せが逃げちゃうよ。りそなは、いつも余裕げでいてくれないと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
涙がにじみかけた目を、りそなは顔を赤らめつつハンカチで押さえる。僕はそれを引き継いで、彼女の目もとを拭ってあげた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_10.png"]
[voice storage="data1/ボイス/v_res0265.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……余裕げという言い方は、何か生意気そうです。妹、生意気ですか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_15.png"]
[voice storage="data11/ボイス/v_yuu0275.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ううん。りそなは、僕の世界で一番かわいい妹だよ。大好きだよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0266.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_17.png"]
りそなは驚いたように僕の顔を見上げる。もちろん妹としてだけど、今の言葉にウソはなかった。
[p]
[voice storage="data1/ボイス/v_res0267.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……そんな甘い言葉で素直に喜ぶ自分が嫌です。私の扱いが簡単だと思ってませんか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_19.png"]
[voice storage="data11/ボイス/v_yuu0276.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そんなことないよ、本当に感謝してる。いつもありがとう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
りそなの髪を梳くようにして撫でる。最初は少し驚いていたりそなも、途中から僕のするがままに任せてくれた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_11.png"]
[voice storage="data1/ボイス/v_res0268.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……写真を撮るだけのつもりだったのに。今日の兄は、家族サービスが旺盛すぎませんか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_15.png"]
[voice storage="data11/ボイス/v_yuu0277.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそなに久しぶりに会えて嬉しいから。早く、一緒の学院に通えるようになるといいね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0269.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そうすると、私はルナちょむに仕えている兄を遠目に見ていることになりますが……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data1/ボイス/v_res0270.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……主人と妹で扱いの差がありすぎると、妹は不機嫌になりますよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0278.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん、心配しなくていいよ。僕はメイドだから、りそなにも『りそなお嬢様』って言うからね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0271.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それは……言われてみると、なかなか気持ちいいですね。私、Ｓなんでしょうか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
もしかしなくてもそうだと思う。ルナ様と気が合うのは、彼女と近い価値観を持ってるからだと思うから。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
僕は何枚か写真を撮って、お兄様への近況報告に使ってもらうことにした。それとは別に、りそなと二人の写真も撮っておく。
[p]
[voice storage="data1/ボイス/v_res0272.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……兄の部屋でふたりでこんなことをしていたら、仲良し兄妹みたいで恥ずかしいですね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_10.png"]
りそなはそう言いつつも、デジカメの画面に二人の写真を映して嬉しそうに見てる……ちょっと照れるな。
[p]
[voice storage="data11/ボイス/v_yuu0279.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそな、どこか行きたい？　今日は夕方まで時間をもらってるから、遊びに行けるよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0273.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「本当ですか？　でしたら、妹は兄を連れて買い物に行きたいです。流行のトレンド視察です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0280.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん、いいよ。外に出る時の服装は、どうしようか……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
女装に戻ってりそなと歩く……それも考えたけれど。せっかく男に戻れたのに、という気もする。
[p]
[voice storage="data1/ボイス/v_res0274.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……そのままがいいです。そのままだったら、男の人が声をかけてきたりもしないでしょうし」
[p]
[voice storage="data1/ボイス/v_res0275.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「女装兄は、賑やかな街に出たら３分で声をかけられます。違いますか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0281.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「う、うん……そうだね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
男のときはさすがにそんなことなかったのに、女装してから普通に声をかけられるようになってしまった……。そういうことは無しにして、りそなの買い物に付き合いたい。女装するための服を持っていって、途中でどこかで着替えてから帰ることにしよう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg27f.png"]
[playbgm storage="data1/音楽/bgm51.ogg"]
[playse storage="data5/効果音/se_都会の喧騒01.ogg" channel="1" loop="true"]
渋谷に来るのも、随分と久しぶりだ。相変わらず若者でごった返していて、活気に満ち溢れてる。
[p]
[voice storage="data1/ボイス/v_res0276.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「人が多いのは苦手ですが……兄が居ると、あまり気にならなくなります」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0282.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「良かった、やっぱり男の格好で……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
女装した僕が声をかけられてしまうなら、りそながそうならないわけがない。駅前で通りの女の子を眺めてる男性が、みんなりそなに目を留めていた。
[p]
[voice storage="data1/ボイス/v_res0277.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんなに見られるようなかっこうはしてないはずなんですが……私、浮いてますか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_13.png"]
[voice storage="data11/ボイス/v_yuu0283.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ううん、気にしないでいいよ。ほら、渋谷だったらもっと凄い人たちが歩いてるから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0278.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「比較対象が前衛的な人たちすぎますが……まあいいです。まずは９０１に行きましょう、そのあとはセンター街です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0284.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あ……りそな、手を繋いで行こうか。混雑してるから、はぐれるといけない」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0279.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……は、はい。兄がそう言うのなら、そうしてあげなくもないです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_s_0_0_12.png"]
りそなは僕の差し出した手をきゅっと握る。小さくて温かい手……こうやって歩くのは久しぶりだ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_12.png"]
[voice storage="data1/ボイス/v_res0280.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……あの、私の体温高くないですか。汗ばんできたら遠慮なく外してください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_13.png"]
[voice storage="data11/ボイス/v_yuu0285.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あはは……そんなこと、気にしないよ。兄妹なんだから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0281.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「何か兄がやたらと優しいです……どうしたんですか。長い間女装していて、反動が一気にきたんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
確かにこの格好をしているうちは、男らしく、兄さんらしくありたいって気持ちはあった。夕方になれば、もう一度小倉朝日に戻らなきゃいけないから。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg27g.png"]
[stopse channel="1"]
僕はりそなが行きたいところに全てついていった。買ったものは宅配便で家に送ってもらって、身軽になった後で最後に喫茶店に入ることにした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg28g.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
りそなの学校での話や、今興味を持ってるファッションの話を聞いて、僕の考えを話す。何気ない時間だけど、それこそが僕らに必要なものだった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data1/ボイス/v_res0282.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「その子は友達の友達が富豪だから、大蔵なんて目じゃないとか言ってました」
[p]
[voice storage="data1/ボイス/v_res0283.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それで、私は言ってあげたんです。『あなたはいるかどうかも分からない誰かに頼るんですか？』って」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu0286.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あはは……友だちの友だちが本当に居るのかは分からないしね。でも、あまり辛辣にしちゃだめだよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0284.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい、分かってます。私が大蔵というだけでケンカを売ってくるなら、それなりに対応するというだけです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
[voice storage="data1/ボイス/v_res0285.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……まあそのわりに、うちの長兄をテレビや雑誌で見て目をつけて、『紹介してくれない？』と言ってきたりもしますが。なんなんでしょうか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0287.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そういうこと、今もあるんだね……僕もどこから聞きつけてきたのか知らないけど、いっぱい言われたな」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0286.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私たちと長兄の関係を把握せずに言われても困ります。恩は確かに感じていますが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
仲が良いというわけじゃない。むしろ僕らのお兄様に対しての感情のほとんどは、畏怖で占められている。
[p]
[voice storage="data11/ボイス/v_yuu0288.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……りそなは、結婚がどうとかいう話をされてたりしない？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0287.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「なんとか避けられています。そのために私、こういう格好をしてる面もありますし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
[voice storage="data1/ボイス/v_res0288.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いざとなったら家出して、ルナちょむにお世話になろうと思っています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
ルナ様なら、りそなのすることを助けてくれると思う。彼女がとても情に厚いことは、近くにいてよく分かっているから。
[p]
[voice storage="data11/ボイス/v_yuu0289.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「色々と状況は変わってきたけど……悩んでることがあったら、僕に迷わず相談するんだよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0289.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……兄に会えないことが悩みだったので、それは今日で解消しました。優秀な兄ぶりでしたよ」
[p]
[voice storage="data11/ボイス/v_yuu0290.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そっか……良かった。僕、ちゃんと男として振る舞えるか心配だったから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0290.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「エクセレントと言ってもいいです。撫でてあげましょうか？　さっき、私にしたみたいに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu0291.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そ、それは……人前では恥ずかしいかな」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
悪戯っぽく笑うりそな。いつの間にか、こんな女の子らしい顔もするようになったんだな……。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data1/ボイス/v_res0291.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃあ、次回までとっておきます。手帳に書き込みました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0292.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「う……ま、まあ大丈夫だけど。その普通にするだけだよね？」
[p]
[voice storage="data1/ボイス/v_res0292.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……膝枕もしますが、なにか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_11.png"]
僕は今日、そんなに理想の兄に近かったんだろうか……それは嬉しいけど、妹とはいえこの歳で膝枕っていうのは、どうなのかなと思ってしまった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
喫茶店の会計を済ませて、外に出る。そして、りそなと一緒にタクシー乗り場に向かう途中……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg27g.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
[voice storage="data11/ボイス/v_yuu0293.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「ん……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0293.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「電話ですか？　出てもいいですよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
りそなに言われて、僕は携帯を取り出す。そして、発信者の名前を見た。――大蔵衣遠。どうして、このタイミングで……。
[p]
[stopbgm]
[playse storage="data5/効果音/se828.ogg" channel="2" loop="true"]
僕の表情を見て、りそなが何が起きたのかを察する。僕は空元気で微笑んでから、通話のボタンに触れた。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_yuu0294.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……もしもし。遊星です」
[p]
[voice storage="data1/ボイス/v_aeo0077.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン……お前に連絡する手段など、残しておく意味も無いかと思っていたが。なぜ俺の不在に留守をしていいと思えるのか。理解に苦しむ」
[p]
[layopt layer=6 page=fore visible=false]
[playbgm storage="data1/音楽/bgm32.ogg"]
[stopse channel="1"]
第一声から、お兄様は容赦なかった。言い返すひとことだけで、全身の力が必要なほどに威圧される。
[p]
[voice storage="data11/ボイス/v_yuu0295.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それは……僕にも、したいことがあるから……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_aeo0078.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「したいこと？　お前は俺と同じようにデザインを志し、そして挫折した。それでお前の『したいこと』は、終わりじゃなかったのか」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
僕は諦めてない……諦められなかった。けれどそれを口に出せば、それで終わってしまう。
[p]
[voice storage="data1/ボイス/v_aeo0079.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……まあいい。お前にはしてやられたよ……放置しておけば大蔵のパーツとして機能しているかと思えば、自分から家を出たそうだな」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0080.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「妹の口止めもあったようだが、人の口に完全に戸は立てられん。まして大蔵に仕える連中に、俺の言うことに逆らう奴などいない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0081.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その前提を、くぐり抜けられるとでも思っていたのか……いつまでもそんな茶番を続けていられると、夢でも見たのか？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
――血の気が、砂のようにざぁっ、と音を立てて引いていく。氷を飲み込んだような感覚……身体の中心から、痛みを伴う冷たさが広がっていく。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg27g.png"]
[playse storage="data5/効果音/se_都会の喧騒02.ogg" channel="1" vol="100" loop="true" time="1000"]
行き交う人の中で、僕は何も答えることが出来ずにいる。そんな僕を見るりそなの顔には、少なからず怯えがあった。
[p]
[voice storage="data1/ボイス/v_aeo0082.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……半年も感知せずにいたんだ、俺もまだ甘いということだろう。お前に関心が無いから気が付かなかった、などと言うつもりもない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0083.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえが何を考えて、俺の懐に潜り込んできたのかくらいはわかる。おまえはスタンレーのデザインに惹かれていたな……真似事のようなこともしていたはずだ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0084.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺がスタンレーの代わりに学院長代理を務めると知った時は、どう思った？　生きた心地がしなかったはずだ。違うか？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0296.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……お兄様、僕は……僕はまだ、この道を……」
[p]
[voice storage="data1/ボイス/v_aeo0085.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「分かっている。分かってるからこそ、俺はお前に絶望を突きつけてやる」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_aeo0086.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「お前は俺の言うことさえ聞いていればいい。俺が興味を無くしたのなら、それだけの価値の玩具として存在していればいいんだ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0087.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……壊れた人形にふさわしい遊びをしてやろう。お前たちは、ショーに出ることは出来ない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0297.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「っ……それは、それだけはやめてくださいっ！　ショーは僕だけじゃなく、みんなの……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_aeo0088.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だから俺は言っているんだよ……愚かな弟よ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0089.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「山吹から報告を受けて聞いた。お前のグループはふたつに分かれていて、『小倉朝日』は花之宮の娘のデザインで、モデルとしてショーに出ると」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0298.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……どうして、そこまで……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_aeo0090.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「聞いたからだよ。俺はショーに出る全てのグループの情報に目を通した。その上で、桜小路ルナのグループはどうなっているかと山吹に尋ねた」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0091.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そう言われて答えない道理があると思うか？　残念ながら、無いんだよ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
お兄様はどこかの段階で僕の正体に気づき……そして、一つ一つ駒を進め始めていた。それはきっと、今も。けれど僕は、この場から逃げるという選択さえ出来ない……りそなが居るから。
[p]
[voice storage="data1/ボイス/v_aeo0092.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「文化祭で警報が鳴ったのは、お前にとっては不運だったな。俺があの時出先から戻った理由……それは、俺も中継を見ていたからなんだよ。片手間にな」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0093.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「警報が鳴り始めて、俺は画面に目を向けた。するとどうだ……俺の弟と、看護師姿の女が声を張っているじゃないか」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0094.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「お前の姿だけなら、まだ見逃してやれたかもな……だが、声はいただけない。普段は演技をしているんだろうが、張った声を誤魔化すのは至難の業だ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg17a.png"]
[image layer=13 page=fore storage="data2/画像/effect/黒帯.png"]
[image layer=12 page=fore storage="data2/画像/effect/ノイズ_上乗.png"]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
……あの時。僕らの前で、保護者と生徒たちに頭を下げた時には……お兄様は、もう気づいていたんだ。
[p]
[voice storage="data1/ボイス/v_aeo0095.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「『これで、文化祭は閉会とさせていだたきますが……その前に』」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0096.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「『校舎の上層階から、避難を誘導してくれた生徒がいた。何でも……看護士の格好をしていたそうだが。まあ、仮装か何かだったのでしょう』」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0097.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「『パニックを起こした生徒の中で冷静さを失わず、皆の避難を誘導してくれた。生徒、教職員を代表して、私から謝辞を述べさせていただきたい』」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg27g.png"]
……映像を見ていてなお、お兄様はあんな言い方をした……僕に、気づかせないために。いや……もし『テレビ局の中継で見た』と言われていても。僕は何も疑問に思わないままに過ごしていただろう。
[p]
[voice storage="data1/ボイス/v_aeo0098.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「あれから俺は、花之宮の娘とお前の関係を調べさせた。随分と親しくしているそうだな」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0099.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……それは同時に、あの娘が今のお前にとって最大の弱みであることを意味する……そうだな？」
[p]
[voice storage="data11/ボイス/v_yuu0299.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「何を……何をするつもりなんですか、お兄様……っ！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_aeo0100.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だから言ったろう、俺は不出来な玩具で遊んでるだけだ。お前が身分不相応に欲しがったものを、全て奪ってやる」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo0101.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そのために俺は、腰を上げる必要さえない。お前も知っているんだろう……？　花之宮瑞穂が、どうして実家を離れて東京に来たのかを」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
――舞踊の家元……その血筋を残すために、結婚をさせられそうになって。彼女はそれを拒否して舞踊の道をあきらめた。その理由を突き詰めるのなら……『男性に対して不信感を持っている』。その一点に行き着く。
[p]
[voice storage="data1/ボイス/v_aeo0102.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……そろそろだな。あまりくだらんウソは好かんが、俺を責める資格はお前にはない。お前もまた、ウソをついてたんだからな……はははははっ……！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[playse storage="data5/効果音/se642.ogg" channel="1"]
哄笑とともに通話が切れる。電話を持つ手に力が入らず、僕は力なく腕を下げて、顔を上げて目の前を見る。
[p]
[cm]
[layopt layer=0 page=back visible=false]
[stopbgm]
[stopse channel="1"]
――どうしてお兄様の電話を、ここで受けてしまったのか。どうしてもっと早く、女性の姿に戻らなかったのか……。時が止まったように、何も聞こえなくなる。目に映るものを否定する言葉で、頭の中が埋められていく。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz09a.png"]
[layopt layer=0 page=back visible=false]
[playse storage="data5/効果音/se_都会の喧騒02.ogg" channel="1" loop="true"]
行き交う人の中に、彼女が立っていた。紛れもなく瑞穂が、僕のことを見つめていた。その目は僕を映していても、それを認めたがっていないように見えた。彼女は小さく首を振って、唇を震わせる。
[p]
[position layer=11 page=fore left=200 top=600]
[image layer=11 page=fore storage="data2/画像/ev/miz09a.png"]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0669.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そんな……そんなこと……」
[p]
[position layer=11 page=fore left=600 top=600]
[image layer=11 page=fore storage="data2/画像/ev/miz09a.png"]
[facehide]
瑞穂と僕の間だけ、人波の中で空隙ができる。僕はまだ、喉が引き攣れて声を出すことも出来ない。
[p]
[voice storage="data1/ボイス/v_miz0670.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「髪が……格好も……でも、どう見たって……」
[p]
[layopt layer=11 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
身体の感覚が、まるでなかった。足が地面についていることすら分からないほど、現実味というものが失せていた。……夢であってほしい。ただ、ひたすらそう願っていた……この場所から、彼女の視線から逃げ出したかった。
[p]
[voice storage="data1/ボイス/v_miz0671.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日……朝日なの……？」そうであってはならない。言ってしまえば、僕は……。
[p]
[stopse channel="1"]
……けれど瑞穂はもう、理解してしまっている。男の格好をしても、僕が『小倉朝日』であることを。りそなのことを伺う力さえ残っていない。向かい合う僕らを怪訝な顔をして見る人たちを、気にする気持ちさえ湧いてこない。
[p]
[voice storage="data1/ボイス/v_miz0672.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……違うよね？　そんなことないよね……だって、朝日は……」
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data11/ボイス/v_yuu0300.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「っ……」
[p]
[layopt layer=13 page=fore visible=false]
[position layer=11 page=fore left=600 top=240]
[image layer=11 page=fore storage="data2/画像/ev/miz09a.png"]
女の子のはずなのに。そうやって唇が動いたのを見て、僕は思わず顔を伏せた。……どこか、油断していたんだ。りそなのために……それ以上に、僕自身のために、少しでも長く男に戻っていたかった。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
どれだけ贅沢なことを考えていたんだろう。女子しか学べないところで学ばせてもらって……それで男の自分も大切にしたいなんて。そうやって驕っていた僕は、瑞穂の前に正体を晒して……ルナ様の家に来てから、ここに至るまでの全てが。後悔という感情で、埋め尽くされてしまおうとしている。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz09b.png"]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0673.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……お願い……違うって、そう言ってくれるだけでいい。言って……あなたは、小倉朝日じゃないって」……そう言って、ウソを続けることが出来るだろうか。僕には、お兄様を責める資格なんてありはしない。初めから、間違っていた。間違っていても夢を追いかけることが正しいと思った……でも、それは。もう、続けることの出来ない嘘。
[p]
[voice storage="data11/ボイス/v_yuu0301.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……僕は……小倉朝日です。あなたが知っている……」
[p]
[voice storage="data1/ボイス/v_miz0674.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……っ」
[p]
[layopt layer=13 page=fore visible=false]
[position layer=11 page=fore left=600 top=240]
[image layer=11 page=fore storage="data2/画像/ev/miz09c.png"]
彼女の目が見開く。知らない人を見るような色が、見る見るその顔に広がっていく。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz09c.png"]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0675.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どうして……っ？」傷つけたいなんて、思っていなかった。彼女を守りたいと、そう思っていた。小倉朝日としてでもいい。親友と呼ばれたことを、彼女をそう呼べることを、心から嬉しいと思った。……彼女に好意を抱く自分を律しようとしながら。恋をしている相手の傍に居られることの幸福を、甘受し続けた。それがすべて、彼女にとって耐え難い裏切りに変わると知りながら。
[p]
[voice storage="data1/ボイス/v_miz0676.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「親友になってくれるって言ったときも……私のこと、内心で笑っていたの？　あなたのこと、女の子だと思って接する私をっ……！」
[p]
[voice storage="data11/ボイス/v_yuu0302.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……笑ったことなんてない。僕は……」
[p]
[cm]
[cm]
[fx kind="effect" motion="フラッシュ" pri="600"]
[voice storage="data1/ボイス/v_miz0677.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「嘘をつかないでっ！　私が……私が男の人が苦手だって言った時も、優しい顔なんかして……っ」
[p]
[voice storage="data1/ボイス/v_miz0678.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「全部……全部、嘘だったんじゃない！　私と出会ってからのこと、全部……っ！」もし知られてしまったら。その時はどれだけ責められても足りないだろうと思っていた。彼女は初めから、僕に優しい笑顔を向けてくれた。友だちになろうと言ってくれた。……そうやって過ごしたこの半年の時間。積み重ねた思い出が、砂のように崩れていく。覚悟をしていたはずなのに。大切な人に責められる痛みは……声すら出ないほどのものだった。
[p]
[voice storage="data1/ボイス/v_miz0679.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あなたをアイドルにしたいって言った時は、どう思っていたの……？」
[p]
[image layer=11 page=fore storage="data2/画像/ev/miz09b.png"]
[layopt layer=13 page=fore visible=false]
[voice storage="data11/ボイス/v_yuu0303.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「最初は……突拍子の無いことを言うと思った。でも、僕は……あなたの期待に応えたいと思ったんだ」
[p]
[voice storage="data1/ボイス/v_miz0680.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日の顔をして、そんなことを言わないで。聞きたくない……」
[p]
[voice storage="data11/ボイス/v_yuu0304.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……ごめん、瑞穂」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz09c.png"]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0681.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の名前を呼ばないで……あなたは、朝日なんかじゃない……！」言葉をかけることさえ、今の僕には許されていない。僕は今まで、ずっと嘘をついていたんだから。……瑞穂に認められないのなら……朝日という名前に、どれほどの価値が残るだろう。夢を追うために作った名前が、いつの間にか別の価値を持つようになっていた。瑞穂に親友として認められたことで。
[p]
[cm]
[fx kind="effect" file="effect/フラッシュ" motion="フラッシュ点滅"]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz01a.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz01a.png"]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz04a.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz04a.png"]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=13 page=fore storage="data2/画像/ev/miz06a.png"]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
……けれど、もう、取り返しがつかない。嘘をつくのなら、最後までそうしているべきだった。そうすれば、彼女を傷つけずに済んだ……。
[p]
[image layer=13 page=fore storage="data2/画像/bg/bg_bl.png"]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz09b.png"]
でも、本当に僕はそうしたかったのか。どこかで、自分が本当は男だっていうことを、気づいて欲しがっていたんじゃないのか。彼女が男性を苦手にしていると聞いた時に……正体を明かして、嫌われることが怖いと思った。……それなら、嘘が露見するまでに、彼女を傷つけてしまわないように。もっと早くに離れるべきじゃ無かったのか……。
[p]
[voice storage="data1/ボイス/v_miz0682.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あなたのことは……私は、誰にも言わない」
[p]
[voice storage="data1/ボイス/v_miz0683.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも……あなたとはもう、普通の顔をして話せそうにありません」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg27g.png"]
[layopt layer=13 page=fore visible=false]
[faceimg show="true"]
俯いていた瑞穂が、顔を上げる……その目は初め、僕を他人として見るように努力しているように見えた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_09.png"]
……けれど。その表情が崩れて。瞳が潤んで、涙がぽろぽろとこぼれて夕日の中で軌跡を残す。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_06.png"]
[voice storage="data1/ボイス/v_miz0684.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……っ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_06.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se706a.ogg" channel="1"]
瑞穂は泣いている顔を見せないように走り去っていく。なのに僕は、彼女の名前を呼ぶことも出来ない。
[p]
[voice storage="data1/ボイス/v_res0294.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……お兄さま……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
妹に心配をかけちゃいけないと思った。でも僕にはもう、彼女を安心させるために笑うだけの力さえ残っていなかった。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0305.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……ごめん。りそな……情けないところ、見せちゃったね……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0295.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「強がらないでください。私だって少なからず、ショックを受けてます……兄はそれ以上のはずです」
[p]
[voice storage="data11/ボイス/v_yuu0306.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……そうかもしれない」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
立ち尽くす僕に、憐れむような視線を……あるいは、好奇の視線を向けてくる人たち。無理もない、と思うと自嘲めいた感情が湧いた。
[p]
[voice storage="data11/ボイス/v_yuu0307.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
もう、あの屋敷には居られなくなる……瑞穂に知られてなお、皆に隠し通すなんてことは出来ない。……瑞穂がそんな僕を、どんな目で見るのか。今はそれが、一番怖くて……。
[p]
[voice storage="data1/ボイス/v_res0296.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……気休めを言っているかもしれませんが。私からも働きかけます……兄は、元の格好をして桜屋敷に戻ってください」
[p]
[voice storage="data1/ボイス/v_res0297.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむに許してもらえるか……それが一つの関門になりますが。もう誤魔化せないのなら、認めてもらうしかないんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0308.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……そうだ。りそなの言うとおりだね」肯定しながらも、僕は望みがすでにないと分かっていた。どうやっても認められるわけがないから、僕は自分の正体を偽ったんだ……。
[p]
[voice storage="data1/ボイス/v_res0298.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……さっきの電話は……衣遠兄様からですか……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
僕は頷きを返す。りそなは唇をかんで、悔しさを顔に出した。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[voice storage="data1/ボイス/v_res0299.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私が兄を家に呼ぶことも……その期日も。全部、衣遠兄様は知っていて……」……そして、瑞穂が今日ここに来るように仕向けた。それでも偶然が重ならなければ、瑞穂が僕の姿を見つけることは無かっただろう。けれど……今日、お兄様の思惑の通りになってしまった。もう、昨日までに時間を巻き戻すことは出来ない。
[p]
[voice storage="data11/ボイス/v_yuu0309.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそなは悪くないよ。お兄様は僕の正体を知っていて……僕に、罰を下そうとしていた」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0310.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「もし、今日僕の正体がばれなかったとしても……お兄様が知っているなら、いずれはこうなってたんだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res0300.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……私は……悔しいです。どうしていつも無関心なのに、こんな時だけ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0311.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「衣遠兄様は、僕のことで遊んでるって言っていた。全部、思いつきなんだ……お兄様にとっては」泣いているりそなを送って、僕は重い足を引きずってタクシーに向かう。妹を、日が暮れる前に家まで送ってあげないといけない。けれど頭の中は別の考えで埋め尽くされている。正体を告げた時に、屋敷の皆がどんな顔をするか……。
[p]
[layopt layer=2 page=fore visible=false]
……でも、逃げることは出来ない。結果として屋敷に居られなくなっても……もう、嘘は終わってしまったから。
[p]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/H10_02B.ks" target="*MAIN"]
