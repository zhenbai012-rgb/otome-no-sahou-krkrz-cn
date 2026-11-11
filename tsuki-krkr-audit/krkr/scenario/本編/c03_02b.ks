; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ミラクル☆ミナトン\"|\"３月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C03_02C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg27a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
[playse storage="data5/効果音/se777.ogg" channel="1" vol="30" loop="true"]
最近は買い物にも出なかったから、こうして人の集まる場所へ出るのは久しぶりだった。ルナ様が表に出ようとしないから、彼女付きの僕は自然と外出の機会が少なくなる。ただ、それを抜きにしても、買い物に行かされるのは出来るだけ避けてきた。男だとバレたら困るのが一番の理由だけど、女装したまま街を歩くのはかなり恥ずかしい。特にこういう人の集まる場所だと、心配になる。屋敷では今のところ奇跡的にバレてないけど、それはきっと「女だ」という先入観があるからだ。こんな街中だといつバレてもおかしくない。立ってるだけでスカートの中が冷や汗で凄いことに。膝もかくかく震えてる。ていうか泣きそう。実は横断歩道を待っているさっきから、後ろにいる肩から手首までタトゥーの入ったスキンヘッドの人が僕を見てることに気付いていて、とても怖い。その隣のいかつい体付きの坊主頭の人も見てる。その隣も。
[p]
[stopse channel="1"]
きっと女装癖のある男がキモくてムカついてるんですね。ごめんなさいごめんなさい。買い物したらすぐ帰るので、裏に連れていったり、この場で引きずり回して正体バラすとかはやめてください。女性も怖い。同性の振りをしてる偽物なんて一目で判別がつくかもしれないし。でも男性も怖い。人の目が怖い。お願いです。見ないでください。すごく恥ずかしい。
[p]
[voice storage="data1/ボイス/v_res0111.ogg"]
[cm]
[font color="#99ccff"]女の子[/font][r]「あの」
[p]
[voice storage="data11/ボイス/v_asa0240.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se134.ogg" channel="1"]
コココ声カケラレタ！？　ととととうとう僕の正体が白日の下に！　違うんです理由があるんですせめて訳を聞いてください！
[p]
[voice storage="data1/ボイス/v_res0112.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「何をそんなにビクついてるんですか。見てる妹の方が不安になりました」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa0241.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……りそな？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0113.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんなにオドオドしてると、本日東京デビューの山奥から上京してきた女の子みたいですよ。まあ、田舎の学生にしてはレベルが高すぎますか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data1/ボイス/v_res0114.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まあそれはいいです。ただこのままだと、さっきから隙を窺っている男性陣に声を掛けられそうなので、妹が付き添ってあげます」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0242.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、声掛けられる！？　やっぱり目立ってた？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res0115.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「とても。あどけなさを残しつつも、泥臭さがないどころかハイソな空気が漂う、正統派美少女風の顔。見た目ハイレベルなのに、声を掛ければ少女漫画的なドラマが始まるのではないかと期待してしまう謎の純朴感」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data1/ボイス/v_res0116.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それなのに、同性から見ても、いっそ守ってあげたくなるような清潔さ。ここで信号待ちを始めてから、ハイエナたちが我も我もと集まってきたでしょう、雲霞の如く」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よくわかんない。だって後ろなんて、怖くて振りむけないし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0117.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「では妹が守ってあげます。さ、青になったから行きましょう。脇目もふらず直進しますよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっ？　あれっ？」
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
りそなは、ずんずんずんずん進んでいった。それに釣られて、僕もぐいぐいぐいぐい引っぱられていった。りそなの言葉が気になってちらりと後ろを振り返ったら、いかつい男の人たちが僕を見て微笑みかけてくれた。
[p]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
[voice storage="data1/ボイス/v_res0118.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「絶対に微笑み返さないでくださいね。手でも振ろうものなら、妹、ここへあなたを置いていきます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_l_0_0_05.png"]
いま一人にされるのはとても困るから、僕はりそなに引きずられるまま歩きつづけた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg29a.png"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data1/ボイス/v_res0119.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「それにしても、怖いほど女になってきましたね。もはや仕草や外見上では、判別が不可能なレベルです」
[p]
[cm]
[voice storage="data11/ボイス/v_asa0245.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0120.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私から提案しておいてなんですが、怖いほどに作戦がハマりました。恐らくルナちょむの家でも、平穏な日々を過ごしていることでしょう」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0246.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、うん。ルナ様はすごく良くしてくれてるよ。この分なら三年間、なんとかなるんじゃないかな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0121.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……うわあ。自然にルナ様とか言いましたよ、今」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa0247.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だって仕方ないよ。今はルナ様の元でメイドをやってるわけだし、ボロが出ないよう、自分の頭の中へ使用人であることを刷りこんだんだから。家でのんびりしてるりそなと違って、これでも色んな苦労があったんだよ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0122.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「また無礼ですねこの兄。ええまあ、苦労はしたでしょうし、無事で何よりですが。無事なら妹にメールの一つでも送ってきたらどうですか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data1/ボイス/v_res0123.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむとは時々話すから近況は聞いていましたが、それでも少しは気を使いなさい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0248.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん。新人だから毎日が忙しくて。りそなのことを忘れてたわけじゃないよ。すごく感謝してる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0124.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「言葉だけじゃなく、態度で返して欲しいものですね。ただ、今の兄を見ていると、重度のブラコンの妹ですら、自分の気持ちがわからなくなるレベルです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0249.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「気持ちがわからなくなる？　一緒に歩いてて気持ち悪いとか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0125.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「逆です。こんな姉がいたらいいなと、兄が居ることを忘れてしまいそうになる不安感です。肉親の私が気持ち悪さを全く覚えない時点で、あなたの存在は非常に危ういです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa0250.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うーん？　僕は自分のことだから、周りからどう見えるかまではわからないけど」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0126.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「その顔で僕とか言わないでください。違和感アリアリです。兄をかわいいとは言いたくありませんが、目の前の朝日お姉ちゃんはかわいいんです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
僕も妹にかわいいなんて言われると違和感しかないよ。
[p]
[voice storage="data1/ボイス/v_res0127.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はあ。こうなってくると、兄への恋心のみで服飾の勉強を始めた妹のモチベが最底辺に……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_asa0251.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、服飾の勉強？　りそなが？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0128.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あ、そうです。来年は妹もフィリア女学院を受験しますから。まあ落ちたら、金の力でセレブ組へ入学しますが」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data1/ボイス/v_res0129.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「だから今日は勉強道具として、裁縫道具や生地を買いに来たんです。ルナちょむの用事もあると思いますが、買い物が終わるまでは妹に付きあってください」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0252.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、僕も最初からここへ来るつもりだったんだ。製図用紙のお使いを頼まれてて」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0130.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あれま。それはまた偶然ですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa0253.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそなが買い物してる間に、こっちの用事も済ませておくよ。そのあと軽くお茶でもしよう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_res0131.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いいですね。ルナちょむには、しばらく朝日を借りますと私から連絡を入れておきます」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[layopt layer=1 page=fore visible=false]
各々の買い物を済ませるために、僕たちは一旦そこで別れた。まずは製図用紙を買ってからの方がいいかな。でも布屋へ来るのも久しぶりだし、ちょっと生地も見たい。しかもこの階、いい生地がある売り場だ。あ、このギャバ、質感がいいなあ。色もいい。これを使ってジャケット……いや、スカートを作りたいかも。お屋敷で着る女性ものの服が少ないし。こっちのフラノもいい。これはシャツかな。うーん、メーター２９８０円かあ。いい生地だなあ。買いたいなあ。でも欲しいなあ。だけど高いなあ。
[p]
[voice storage="data1/ボイス/v_x070001.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「あの、すみませんね。この生地出しますんで、ちょっとどいてもらってもいいですか」
[p]
[voice storage="data11/ボイス/v_asa0254.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ごめんなさい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[faceimg file="朝日/ASA_F_2_0_02"]
僕が見てたギャバが、店員さんに取り出されて裁断台へ運ばれていった。色も欲しいと思ってた生地だ。いいなあ……僕も生地買いたいなあ。
[p]
[voice storage="data1/ボイス/v_x070002.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「はい、お嬢さんお待たせ」
[p]
[voice storage="data1/ボイス/v_min0001.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「運んでもらっちゃってすみません。私、力なら自信あったんですけど。実家が運送会社やってるんです」
[p]
[layopt layer=2 page=fore visible=false]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
[voice storage="data1/ボイス/v_x070003.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「はは、お父さんの仕事が運送会社でも、君の力の強さには関係ないと思うなあ」
[p]
[voice storage="data1/ボイス/v_min0002.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「ですよねー！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
元気な子だ。後ろ姿だと僕と同い年くらい？それなのにメーター３０００円近くする生地を買うなんて、金銭的に余裕のある家庭なのかもしれない。着てる服もよく聞くブランドのものだし、鞄もかわいい。なんて、お金を持ってるかどうかに目を付けるのは、僕が汚い大人になってしまったからなのかもしれない。気を付けよう。
[p]
[voice storage="data1/ボイス/v_x070004.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「で、何ｍ切りましょうか？　うちは１０ｃｍから切りますよ」
[p]
[voice storage="data1/ボイス/v_min0003.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「えっと、何ｍだっけ……ちょっと待ってください、メモしてきたんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_02"]
学生さんっぽいな。どこかの服飾学校の生徒かな？
[p]
[voice storage="data1/ボイス/v_min0004.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「え、あの、ジャケットって裁断する時、何ｍくらいあれば足りますか？　えと、大体でいいんですけど」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_03"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_x070005.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「切る長さは作るジャケットのデザインによって変わるなあ。それとこれは、１５０ｃｍ巾だからね。長さだけじゃなくて、幅も間違えないようにね」
[p]
[voice storage="data1/ボイス/v_min0005.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「あああそっか、そうですよね。あ、メモ見つかりました。大丈夫です１６０ｃｍ巾って書いてあります。え？　１６０？　１０ｃｍ違う？　どど、どうしましょう。でも１０ｃｍくらいなら平気だったり？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
[voice storage="data1/ボイス/v_x070006a.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「小さなパーツをとっていったりすると、ほんの１０ｃｍ幅がないだけでも生地が足りなかったりするよ。その時になってまた買いに来るのも面倒でしょう」
[p]
[voice storage="data1/ボイス/v_min0006.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「そっかそですね、わかりました。じゃあ決まりました。この布を３ｍ……あ、縫い代分入ってる？　これ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data1/ボイス/v_x070007.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「縫い代の部分が被って、ほんの少しだけ足りないなんてこともよくあるなあ」
[p]
[voice storage="data1/ボイス/v_min0007.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「ああああの、やっぱり３．２ｍでお願いします」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_03"]
はは。わかるなあ。僕も学校へ通ってた頃、どのくらい切ればいいのかわからなくて、何度も余分に生地を買った覚えがある。昔の自分を見てるようで微笑ましい。彼女は服飾を始めたばかりなんだと思う。それだけに、いきなり高い生地を買うなんて勇気あるなあとも思う。けっこう失敗するよ？
[p]
[voice storage="data1/ボイス/v_x070008.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「はいじゃあこれ３．２ｍ。会計は一階のレジでしてね」
[p]
[voice storage="data1/ボイス/v_min0008.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「ありがとうございます。あ、でもその前に、生地を棚へ戻してきます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data1/ボイス/v_x070009.ogg"]
[cm]
[font color="#99ccff"]老店員[/font][r]「ああ、いいよいいよ。そこへ置いといてくれれば、私たちがやりますよ」
[p]
[voice storage="data1/ボイス/v_min0009.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「いやいや、任せてください！　私こう見えて、ものを運ぶのは得意です！　実家が運送会社なんです！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
実家の業種は、彼女の筋力に影響を与えないと思うなあ。なんてことを思いながら女の子の様子を見ていたら、彼女は何種類か生地を買っていたのか、ギャバの生地を肩に掛けつつ、二本の筒を持って歩きだした。ちなみに一本の筒に付き、まだまだ生地は残っていた。それを見た僕と店員のお爺さんは同時に駆けだした。だって、筒の長さは１５０ｃｍ。その重さは推定で２０ｋｇ以上ある。
[p]
[stopbgm]
[playse storage="data5/効果音/se220.ogg" channel="1"]
そして僕と、恐らく店員さんも思いうかべた映像通りに、女の子の体は傾いた。もちろん後ろ側へ。
[p]
[voice storage="data11/ボイス/v_asa0255.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちょっ……無理だよ！？」
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[faceimg file="朝日/ASA_F_2_0_15"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[voice storage="data1/ボイス/v_min0010.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「え？　あ……えええっ！？　あっ、あれっ？　体傾いてるううぅ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
狭い店内でぐらりと傾く女の子。このままだと筒の重さに潰されて、頭を打ってしまうかもしれない。
[p]
[voice storage="data1/ボイス/v_min0011.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「あっ、ああっ、やばっ……このままじゃこけこけこけ――はっ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_05"]
[voice storage="data1/ボイス/v_min0012.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「そこの人ォォー！　私はいいから生地を抱きとめるんだ！　汚さないように！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_05.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_2_05"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0256.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[faceimg file="朝日/ASA_F_2_0_16"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
こんな状況じゃ咄嗟に頭なんて回らない。だけど女の子の声のお陰で、彼女を抱きとめたら共倒れになる未来が見えた。だから言われたとおり――僕は必死に生地を抱きとめた！
[p]
[cm]
[cm]
[fx kind="effect" file="effect/effect01" motion="フラッシュ" speed="300"]
[playse storage="data5/効果音/se073.ogg" channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[voice storage="data11/ボイス/v_asa0257.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「きゃっち！　成功！」
[p]
[cm]
[font size="29:29"]
[fx kind="effect" file="effect/effect01" motion="振動" value0="500" value1="50" value2="50" shake="1" shake="1"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[faceimg file="朝日/ASA_F_2_0_10"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data1/ボイス/v_x070010.ogg"]
[font color="#99ccff"]老店員[/font][r]「儂もじゃああー！」
[p]
[font size="36:36"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0013.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「よくやったー！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[playse storage="data5/効果音/se204a.ogg" channel="1"]
僕と店員さんは言われた使命を果たした。だけどそのせいで、当然のように床へ叩きつけられる小さなお尻。
[p]
[font size="24:24"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[fx kind="effect" motion="振動" value0="500" value1="50" value2="50" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0014.ogg"]
[font color="#99ccff"]女性客[/font][r]「ぁいっっったああああ――ぃ！！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_05"]
[stopbgm]
静かな店内で大きな騒ぎを起こした女の子は、大きな音を立てながらすっ転んで、大きな声で悲鳴をあげた。だけど生地の重さがなくなった分、彼女が後頭部を打つようなことはなかった。
[p]
[voice storage="data11/ボイス/v_asa0258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、大丈夫ですか？」
[p]
[faceimg file="朝日/ASA_F_2_0_16"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data2/画像/ev/min01a.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_min0015.ogg"]
[font color="#99ccff"]女性客[/font][r]「いやあ平気平気。生地が無事で良かった、たはは。たっはっは」
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm02.ogg"]
[stopse channel="1"]
目の前で尻餅をついている女の子は、照れくさそうに笑っていた。正面から見ても、やっぱり年は僕と同じくらい。一見すると上品な、人好きのする顔を惜しげもなく崩して笑顔を浮かべてる。整った顔に愛嬌をたっぷり乗せた、見てる側の気持ちが温かくなるような顔をしていた。
[p]
[voice storage="data1/ボイス/v_min0016.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「喜ぼうよ」
[p]
[voice storage="data11/ボイス/v_asa0259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_min0017.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「ぼーっとしてるから。もっと無事だったことを喜ぼうよ」
[p]
[voice storage="data11/ボイス/v_asa0260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、無事……なのかな？　お尻打ったみたいだけど平気？」
[p]
[voice storage="data1/ボイス/v_min0018.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「平気！　私、小さい頃からよくすっ転んでたから、お尻は頑丈なんだ」何度打ってもお尻は頑丈にならないよ。そう思った瞬間、僕も釣られたように笑ってしまった。
[p]
[voice storage="data11/ボイス/v_asa0261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そっか。大きな怪我がなくて良かったね」
[p]
[voice storage="data1/ボイス/v_min0019.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「うん良かった！　助けてくれてありがと！」いわゆる「日本的な女性らしさ」って言うと瑞穂様が思い浮かぶけど、この子の明るい表情も、とても女の子らしいと言える。全力で輝いてる笑顔だった。
[p]
[voice storage="data1/ボイス/v_min0020.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「キミかわいいね」
[p]
[voice storage="data11/ボイス/v_asa0262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　かわいいって？」
[p]
[voice storage="data1/ボイス/v_min0021.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「うん。なんかすごく『ザ・おんなのこ！』って感じ。私もお尻打ってる場合じゃないや、見習わなきゃ」
[p]
[voice storage="data11/ボイス/v_asa0263.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、逆だよ？　いまキミのこと見てて、女の子らしいと思ってた」
[p]
[voice storage="data1/ボイス/v_min0022.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「あはは、こんな美少女に女の子らしいって言われた。あ、いま何も考えずに言っちゃったけど、キミ相当に正統派美少女だと思うよ。可愛がりたい。手とか握りたい」
[p]
[voice storage="data1/ボイス/v_min0023.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「あ、そだ。悪いけど手、貸してもらっていい？」
[p]
[cm]
伸びてきた手をぎゅっと握る。そのとき目の前の女の子の顔を見ていたせいで、思わず全力で引っぱり上げてしまった。
[p]
[msgshow]
[image layer=11 page=fore storage="data2/画像/ev/min01b.png"]
[fx kind="effect" file="effect/effect01" motion="振動" value0="500" value1="80" value2="80" shake="1" shake="1"]
[layopt layer=11 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_0_07.png"]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min0024.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「わっ！」
[p]
[font size="36:36"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
[voice storage="data11/ボイス/v_asa0264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うわっ」
[p]
[font size="24:24"]
[image layer=3 page=fore storage="data3/立ち絵/朝日/asa_s_2_0_15.png"]
[faceimg file="朝日/ASA_F_2_0_15"]
間近まで迫った女の子の顔。頬の産毛が触れるほどの距離に少し驚いた。
[p]
[voice storage="data11/ボイス/v_asa0265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_16.png"]
[faceimg file="朝日/ASA_F_2_0_16"]
あれ、なんだろう。この懐かしい感覚。この子、どこかで会ったこと……ある？
[p]
[voice storage="data1/ボイス/v_min0025.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「あれ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_01.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
[voice storage="data11/ボイス/v_asa0266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　な、なに？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_01.png"]
[faceimg file="朝日/ASA_F_2_0_01"]
[voice storage="data1/ボイス/v_min0026.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「いやキミ、すごくかわいいんだけど、なんだろう、美少女特有の近寄りがたさがない。ていうかむしろ親近感を覚える……ううんそれどころか、どこかで見たことあるような？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_03.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_03"]
[voice storage="data1/ボイス/v_min0027.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「私と会ったことある？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_01.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
この子と……いや、記憶にない。だけど僕も懐かしい感じはした。もしかして一度くらい会話したことがあるのかもしれない。だけど少なくともここ最近ではないはずだ。これだけ顔が整っている子なら印象に残ると思う。最近じゃないってことは、昔に会ってるってことじゃ……昔の僕ってことは、つまり今と性別が違うわけで……。
[p]
[voice storage="data1/ボイス/v_res0132.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あ」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min0028.ogg"]
[cm]
[font color="#99ccff"]女性客[/font][r]「ん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_02.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_02"]
誰か僕たちの顔を覗きこんできたと思ったらりそなだった。女の子と抱きあってる僕を見て驚いてる。
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_02.png"]
でも、うん。兄が見ず知らずの女の子と抱きあってたら、それは驚くよね。でもこれには訳があって――
[p]
[voice storage="data1/ボイス/v_res0133.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ミナトン？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0029.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「ん、ミナトン？　あれ……キミだれ？　ていうか、この子もどこかで見たことあるような？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_03"]
[voice storage="data1/ボイス/v_res0134.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あの、私です。大蔵りそなです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0030.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「大蔵……あ、ああ！　あれ、りそな！？　うーわ、久しぶり！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_04"]
えっ？　りそなは僕が抱きあってたことに驚いてるんじゃない？というより顔見知りっぽい。見たことある気がしたのは、りそなの友人として家に来たことがあったから？どちらにしても迂闊なことは喋れない。本当に会ったことがあるのか、りそなとはどういう関係なのか、しばらくは二人の会話を聞いて関係を見極めないと……。
[p]
[voice storage="data1/ボイス/v_min0031.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「こんなところでばったり会うなんてすごいね！」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data1/ボイス/v_res0135.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は、はい偶然ですが……それよりこの状況はなんですか？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0032.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「ん、この状況？　ああこの子。軽く事故ったところを助けてもらったんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
[voice storage="data1/ボイス/v_res0136.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「で、ではなく。ええと、つまり二人は初対面なのですね？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0033.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「ん？　どゆこと？　もしかして、こっちの子はりそなの知りあい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
[voice storage="data1/ボイス/v_res0137.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はいそうです。うちの使用人です」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
あ、僕の扱いはそれでいいんだ。女装癖のある兄としてじゃなく、一使用人としてやり過ごせってことだね。
[p]
[voice storage="data11/ボイス/v_asa0267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそな様のご友人でしたか。度重なる無礼をお許しください。私は先月までりそな様の下でメイドを務めておりました、小倉朝日と申します」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_06.png"]
[faceimg file="朝日/ASA_F_2_0_06"]
[voice storage="data1/ボイス/v_min0034.ogg"]
[cm]
[font color="#99ccff"]ミナトン[/font][r]「小倉朝日ちゃん。私、りそなの友だちで柳ヶ瀬」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data11/ボイス/v_asa0268.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「柳ヶ瀬様。ご挨拶いただき、ありがとうございます」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_00.png"]
[faceimg file="朝日/ASA_F_2_0_00"]
ん？　ていうかいま、覚えのある苗字が聞こえてきたよ？
[p]
[voice storage="data1/ボイス/v_min0035.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、りそなと会うのは超久しぶりなんだけどね！　あ、それで、下の名前が湊。だからミナトンでいいよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa0269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、今は別の主人に仕えているとは言え、りそな様のご友人をあだ名で呼ぶわけ、には……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_04.png"]
[faceimg file="朝日/ASA_F_2_0_04"]
え、ミナト？　ヤナガセミナト？　柳ヶ瀬湊ってそれはもしかして……。すうっと血の気の引いていく僕の耳に、駆け寄ってきたりそなが小声で囁いてくれた。
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_res0138.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「間違いありません、ミナトンです。昔、日本へ来たときに私たちの家でホームステイしてた」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=3 page=fore storage="data12/立ち絵/朝日/asa_s_2_0_06.png"]
[faceimg file="朝日/ASA_F_2_0_06"]
とてもこの場で大きな声は出せず、笑顔を浮かべながら僕は心の中で悲鳴をあげた。きゃああああああああ――！！　ぼーくーのーしーりーあーいーだー！！
[p]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[faceimg file="none"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C03_02C.ks" target="*MAIN"]
