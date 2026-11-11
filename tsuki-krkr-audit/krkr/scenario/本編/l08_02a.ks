; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"実は３０分以上待っていたの巻\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L08_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
もはや意地を張るべきじゃないのでは。
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
そう思ったのは、接着芯を切る時にメイド服の袖口がとても邪魔だったからだ。生地が広くなればなるほど、メイド服はとても邪魔。本当なら半袖Ｔシャツに短パンで作業したい。折しも季節は夏。薄着になっていい季節。気温に関しては、アトリエの空調はルナ様が画材を多く置いてるから、こっちがこだわれば徹底的に好みの設定ができる。それと薄着になれば性別がバレる危険性も増すから今の格好の方が都合はいい。でもやっぱり縫製には邪魔だなあメイド服。僕は衣装製作に集中しなくちゃいけないし、部屋着に着替えても問題はないはず。だけどルナ様の付き人としては、彼女との立場を示すため、常にこの格好で側にいたい……。間違えた。やっぱり着替えよう。よく考えたら、僕は本物のメイドじゃなかった。いつからこの格好にプライドまで持ってたんだろう。もしかして心のどこかで、卒業してもメイドでいたいと思ってるのかな……対等な立場じゃなくてもいいから、ルナ様から時々からかわれたりしながらも、彼女の役に立つことで大切にしてもらえるなら……。でも僕が男である以上、それは叶わない夢だ。もっと現実を見よう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
すぐに部屋へ戻って着替えてきた。多少は動きやすい格好に……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data1/ボイス/v_ufj3191.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あら、朝日……だいぶやつれていますけど、どうしましたの」
[p]
[voice storage="data11/ボイス/v_asa2579.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ユルシュール様。お出かけですか？」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3192.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。瑞穂も湊も今日まで帰省ですわよね？　サーシャも買い物に行かせてしまったから一人で退屈なのですわ。散歩でもしようと思いましたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2580.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は誘っていただけないのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3193.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誘いましたわ。でも裏地が綺麗に縫えないと苦戦していて、それどころじゃありませんでしたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data11/ボイス/v_asa2581.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああ。きのう私が頼んだところです。裏地は慣れてないと縫いにくいですよね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3194.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ショーなのですから、裏側は適当でいいのに……そこまで観客に見られることはありませんわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa2582.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもショー用の衣装は、新規のものでも提出物扱いですよ。審査員に教員が参加してる以上、完成度も評価の対象となってしまうのではないでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3195.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「面倒ですわね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
そう。兄は、誰も気にしないようないやらしい部分を調べたがる面倒な人なんです。ハウススクーリングのときの僕の製作物も、鬼のペルティーニ先生が良しとした作品でさえ、角の処理が分厚い、バイアスの柄が１ｍｍズレてる、裏地の直線縫いが曲がってると散々だった。でもそのお陰で、技術は格段に上がった。ある程度は自信もついたし、時間がある間は丁寧に作業できる。兄が審査員を務めるだろうことを想定すれば、彼が気にする箇所もわかってる。
[p]
[voice storage="data1/ボイス/v_ufj3196.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも今は朝日も製作はお休みなのですわよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data11/ボイス/v_asa2583.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　いえ、今からアトリエに向かうところでした」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3197.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうなんですの？　普段と格好が違うから、てっきりルナに言いつけられて買い物にでも行くのかと思いましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa2584.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、これは……メイド服は縫製のときに邪魔だったもので。あとは気分転換も含めて着替えました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3198.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、気分転換なら私の散歩に付きあっていただきたいですわ。体調は優れなさそうですけど、小一時間カフェで話す程度なら問題ないですわよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2585.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……いえ、体調は問題ありませんが……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3199.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「庭園でのお茶会なら人数が多いときの方が良いと思いましたの。今日は近所のカフェで寛ぎますわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2586.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさんはまだ戻られないのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3200.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「欲しい鞄の新作が出たから、並ばせに行かせましたの。直接購入できないか交渉したのですけど、あのブランドの社長とデザイナーは頑固で……仕方ないから、センスを信頼できるサーシャに任せたのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data1/ボイス/v_ufj3201.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「戻ってくるまで暇なんですの。付きあっていただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data11/ボイス/v_asa2587.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そう……ですね。はい、ユルシュール様のお誘いですし、お供いたします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3202.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当ですの？　言ってみるものですわね、朝日と二人きりでカフェなんて絶好の勧誘タイムですわ。楽しみですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
[voice storage="data11/ボイス/v_asa2588.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、あの、勧誘されるのは困ります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3203.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいから行きますわよ。もちろんお茶代は私が持ちますから、好きなものを頼むといいですわ。嬉しいですわ。楽しみですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
期待に応えられないから勧誘されるのは困るけど、ユルシュール様がこんなに楽しそうにしてくれるなら一緒に出かけられてよかった。喜んでるときは本当に普通の女の子だな、ユルシュール様って。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg26a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_06.png"]
[voice storage="data1/ボイス/v_ufj3204.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「[ruby text="あ"]暑[/ruby]っついですわ、苦しみですわ……朝日を連れだしたのは失敗だったかもしれませんわね……」
[p]
[voice storage="data11/ボイス/v_asa2589.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、大丈夫です……暑さはお気になさらず」
[p]
[voice storage="data1/ボイス/v_ufj3205.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですの……ただこれは、体調が悪くても万全でも、辛いことに変わりはありませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa2590.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですね……なつはあついです。早くカフェに急ぎましょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3206b.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これだから日本は……私の故郷ジュネーヴでは、この季節でももう少し過ごしやすいですわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa2591.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね……スイスは涼しそうなイメージがあります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3207.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日もスイスに興味を持ちましたの？　良いところですわよ、一度来てみればいいと思いますわよ。今度、私と一緒に帰省するのはどうかしら、オホホホ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2592.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分にそこまでの価値があるかはさておき、拉致されて監禁されそうな気がします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3208.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、パスポートを奪って帰れないようにするだけですわ。朝日には好きで当家へ仕えていただかなければ意味がありませんもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
それでもパスポートを奪われたら何もできません。
[p]
[voice storage="data11/ボイス/v_asa2593.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こうして話していると、スイスへ戻りたくなりませんか？　ユルシュール様はなぜ帰省しなかったのでしょうか。湊様も瑞穂様もご実家へ帰られたのに」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3209.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私ですの？　まあ一言で済ませてしまうと、あまり家族と仲がよくありませんの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data11/ボイス/v_asa2594.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3210.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「天使のように愛らしい私は、お爺様から溺愛されて育ちましたの。私も素直に甘えましたから、日本へ来たことも含めて、兄妹の中では家財を使って一番好き勝手にしているのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data1/ボイス/v_ufj3211.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あまり兄や姉に良い顔をされないのも、まあ当然ですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[voice storage="data1/ボイス/v_ufj3212.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも仕方ありませんわよね。私が一番美しく生まれ、一番可愛らしい性格だったんですもの。天使の祝福が私に与えられた以上、愛されることを自ら拒否する理由はありませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
すごい。ものすごい自分全肯定。ある意味ルナ様以上。僕も……いや誰でも自分のことをこんな風に愛せたら、毎日がとても楽しいだろうなと思う。ユルシュール様のように、外見に説得力がなければただのイタイ子だけど。
[p]
[voice storage="data1/ボイス/v_ufj3213.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあ天は二物を与えないという言葉は、日本人のくせによく言ったものですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data11/ボイス/v_asa2595.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　ユルシュール様でも上手くいかないことはあるのですか？　デザインの才能もあり、日本語も堪能なのに」
[p]
[voice storage="data1/ボイス/v_ufj3214.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……ええ、一人で全てができるとは思っていませんわ。差し当たっていま欲しいものは優秀なパタンナーですわ。言いたいこと、わかりますわよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_09.png"]
[voice storage="data11/ボイス/v_asa2596.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい、私はルナ様の従者なので」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3215.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホホ、よろしくてよ。以前にも言いましたけど、ルナに義理を尽くすところも好感度高いのですわ。ところで朝日、お茶の前に少しだけ買い物に付きあっていただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
小一時間って言ってたけど、思ったより長くなるのかも。衣装製作、今日の目標まで進められるかなあ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_06.png"]
[voice storage="data1/ボイス/v_ufj3216.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「思ったより買い物をしてしまいましたわ。サーシャに迎えに来させるべきだったかしら」
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data11/ボイス/v_asa2597.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この程度の荷物なら私一人で問題ありません。何なりとお申し付けください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3217.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……でもおかしいですわね？　朝日の服を買ってあげようと思ったのに、どうして私の服ばかりになってしまったんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
それは贈り物を受けとってしまうと、ユルシュール様に恩が生まれてしまうからです。
[p]
[voice storage="data1/ボイス/v_ufj3218.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日？　欲しいものがあれば、いつでも私にねだればいいですわ。将来への投資と思えば、金額に糸目はつけませんの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
将来の投資ってもろに言ってる……。
[p]
[voice storage="data11/ボイス/v_asa2598.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、私にはルナ様が……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3219.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日には物欲もありませんの？　一体どこから攻めればいいのか悩みますわ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
諦めるという選択肢はないみたいで、むしろ手を握られて「離しませんわ」とアピールされた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_04.png"]
こんな会話をカフェでもしたから、ちょっぴり遅くなっちゃった……けど頑張れば挽回できる、かな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa2599.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ただいま戻りました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2600.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　あれ、ルナ様……」
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3479.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日！？」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_02.png"]
[voice storage="data1/ボイス/v_ufj3220.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、なんですのルナですの？　裏地は縫いおわりましたの？」
[p]
[voice storage="data1/ボイス/v_lun3480.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「縫いおわったからアトリエに向かったところだ。朝日がいると思ったからな……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2601.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、では私を探していたのですね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
続けて、申し訳ありませんと謝罪の言葉を述べようとした――ら、その前にルナ様の目がキッと強くなった。
[p]
[voice storage="data1/ボイス/v_lun3481.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、探していた。君が真面目に製作をしていると思っていたからな。まさかユーシェとふらふら遊びに出ているとは思わなかったが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa2602.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_07.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3482.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私ももう少し、ゆっくり進めればよかったのかな。怠け者の使用人が私の作業の終わりを待っているのではないかと心配して、無駄に急いでしまった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
え、あれ？　もしかして、製作をさぼって遊んでいたと思われてる？
[p]
[voice storage="data11/ボイス/v_asa2603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの……申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3221.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですの？　刺のある言い方ですわね。朝日が責められているんですの？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_05.png"]
隣に並ぶユルシュール様は、握っていた手の持ち方を変えた。何故か指同士が絡みあうような、親密度の高い握り方だった。
[p]
[voice storage="data1/ボイス/v_ufj3222.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ、かわいそうな朝日……あれほど普段から真面目にやっているのに、少し出かけただけで怒られてしまうなんて酷いですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_06.png"]
[voice storage="data1/ボイス/v_lun3483.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少しじゃないだろう。私は３０分前にアトリエを訪れたんだ。そのときには誰もいなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_ufj3223.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「たった３０分で叱られたのでは、朝日はおちおち休憩もとれませんわね」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_03.png"]
普段のルナ様なら軽く言い返せる嫌味の気がした……んだけど、今日は珍しくユルシュール様の挑発に眉を釣りあげた。
[p]
[voice storage="data1/ボイス/v_lun3484.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日だけじゃない。私だって縫っているのに、ユーシェは何をしてるんだ。チームの一員として手伝ってくれる約束だろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3224.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、手伝っていますわよ？　だからといって、睡眠も取らずに、体を削って働くとは誰も言ってませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_00.png"]
[voice storage="data1/ボイス/v_ufj3225.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「一日の内、授業の時間に当たる六時間も製作に費やしていますのよ。それも休暇中の時間を使って。まさかこれ以上手伝えというのではありませんわよね？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_02.png"]
[voice storage="data1/ボイス/v_lun3485.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは……ユーシェの言うことも一理あるが、朝日はだな……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_ufj3226.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何を言っていますの！？　朝日こそ、毎日、私たちの倍は製作に努めていますわよ？　ルナも知らないわけではないでしょう？　あなたどうしてしまったんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data11/ボイス/v_asa2604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、いいんですユルシュール様。これからは、より一層の努力をいたします」
[p]
[voice storage="data1/ボイス/v_ufj3227.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナの言っていることはおかしいですわ。朝日が毎日アトリエに篭っているから、完成まで三ヵ月はかかりそうな衣装の製作が、倍の速度で進んでいますのよ？」それは……だけど、僕の側から言えることではないし、たったいま遊びに出ていたことには変わりないし……でもそれを言えば、誘ったユルシュール様とルナ様が喧嘩しそうだしどうすれば……。と思ってルナ様の様子を覗えば、小さくぷるぷると手が震えていた。
[p]
[voice storage="data1/ボイス/v_lun3486.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data1/ボイス/v_ufj3228.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「は？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_07.png"]
[voice storage="data1/ボイス/v_lun3487.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい、よくそこまで喋るな。君なんか喋るシュールだ。そんなこと、朝日の努力を私が知らないわけないだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_ufj3229.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だったら……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[voice storage="data1/ボイス/v_lun3488.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だったらユーシェこそ、朝日を連れだすな。朝日が私を誘わずに、自分から遊びに出たいなんて言うはずないだろう。どうせユーシェが勝手に連れだしたんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_ufj3230.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、私が誘いましたけど……え、なんですの？　一時間借りるだけでもいけませんの？　朝日と出かけるときは、いちいちルナの許可が必要なんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3489.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[cm]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_3_1_07.png"]
[voice storage="data1/ボイス/v_ufj3231.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「そうなんですの！？」
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
僕もびっくりした。声にこそ出さなかったけど、隣で大きな口を開けたユルシュール様と同じ程度には驚いていた。
[p]
[voice storage="data1/ボイス/v_ufj3232.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え……それはおかしくありませんの？　朝日の役目には、私たちのお世話もありましたわよね？　それと朝日にも自由と人権というものがありますのよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3490.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日にはいま、製作のため家事を休ませている。つまり君たちの世話も一時解除だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data1/ボイス/v_lun3491.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと朝日は、私の衣装製作を好きでやっていると言ってくれたんだ。だから部外者のユーシェに朝日の自由をどうこう言われる筋合いはない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_ufj3233.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ……あなた、どうしてしまいましたの？　もう少し聞き分けが良いというか、傲慢ではあっても、その中に今までは優しさがありましたわよ？　少し朝日を酷使し過ぎではありませんの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
ふう、とユルシュール様は溜め息を吐き、僕の手を引いて、肩をくっつけてきた。かわいそうな朝日、と小声で添えられた。
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_06.png"]
そのとき、僕はルナ様が心配で彼女を見ていた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_15.png"]
そしたらびっくり。いつも淡々としていたルナ様が、みるみる肩を怒らせてその顔を真っ赤に――わあ。
[p]
[cm]
ユルシュール様は何も気付いてないらしく（たぶん）、僕と体をより密着させる。
[p]
[playse storage="data5/効果音/se102.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3234.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですわ、こんな使用人の気持ちを考えない主よりも、思いやりがあって朝日を大切にする私のもとへ来た方が――」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_04.png"]
[voice storage="data1/ボイス/v_lun3492.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[voice storage="data1/ボイス/v_ufj3235.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「は？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_02.png"]
[voice storage="data1/ボイス/v_lun3493.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい。喋るな口を開くないま以上朝日にくっつくな」
[p]
[fx kind="effect" motion="頷き"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_05.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
ずん、とルナ様が足を前に踏みだした。小さな体が、鉄の塊に化けたかのような一歩だった。
[p]
[voice storage="data1/ボイス/v_lun3494.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は私の従者だ。ユーシェの荷物を持たせるな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_05.png"]
[voice storage="data1/ボイス/v_lun3495.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が毎日毎日、自分を酷使して私に尽くしてくれているとユーシェもいま言ったじゃないか。そんな朝日を荷物持ちに使ったりするな。もっと大切に扱え、馬鹿」はっと気付いて手にぶら下げた荷物を見る。もちろん離すわけにはいかないけど、ルナ様は僕がユルシュール様の荷物を持っていることに怒ってる……？　今までそんなことは何度もあったのに。
[p]
[voice storage="data1/ボイス/v_lun3496.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかも荷物を持たせた反対側の手はなんだ。どうして朝日の手を握ってるんだ。それは私のだ。私の手だ。離せ。今すぐに手を離せ。私の衣装を作ってくれる、その大切な手を今すぐ離せ、馬鹿」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_05.png"]
[stopse channel="1"]
まるで子どもの言い分に、僕はただただぽかんとしていた。そのせいで、ユルシュール様がより強く握ってきたときも、特に手を離そうとはしなかった。
[p]
[playse storage="data5/効果音/se103.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3236.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ずいぶん勝手な言い草ですわね。帰って来たときは、勝手に出かけるな、ふらふら遊ぶなと朝日を責めていたくせに」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_05.png"]
[voice storage="data1/ボイス/v_lun3497.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい。それは言葉のあやだ。何度も見に来たのに、朝日がアトリエにいないから……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_05.png"]
[stopse channel="2"]
見に来た？　何度も？　３０分前と今の二回かと思ってたら、それ以外にも何度か確かめにアトリエへ？あ……その間、ユルシュール様と季節のデザートをのんびり食べてた……。
[p]
[voice storage="data1/ボイス/v_ufj3237.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あらそうですの？　ごめんあそばせ、朝日は私とメロンのケーキを楽しんでいたものですから。オホホホホホ」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_09.png"]
ユルシュール様、酷い！　いまそんなこと言わなくても！
[p]
[image layer=2 page=fore storage="data9/立ち絵/ルナ/lun_m_3_0_07.png"]
[playse storage="data5/効果音/se812.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっ、申し訳ありません！　ルナ様のお気持ちも知らず、私は、その」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3498.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日！」
[p]
[font size="29:29"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_05.png"]
それまで挑発されても大声は出さなかったのに、ルナ様が語気を荒くして僕の名前を呼んだ。
[p]
[font size="24:24"]
でもそれは怒っているような声じゃない。それどころか、ルナ様は恥ずかしげに視線を斜め下へ逸らした。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3499.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「裏地、縫ったんだ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_02.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3500.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「裏地、綺麗に縫えたんだ。だから朝日に見て欲しかったんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3501.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これなら朝日の役に立つと思う……だから、早くアトリエまで見に来てくれ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_0_06.png"]
[voice storage="data11/ボイス/v_asa2607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3502.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言いすぎて悪かった。待ってる……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[layopt layer=2 page=fore visible=false]
それ以上は怒っているのか、恥ずかしいのか、それとも言いたいことを言って素直になったのか、ルナ様は地下のアトリエにふらりと消えてしまった。
[p]
[voice storage="data11/ボイス/v_asa2608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
なんていじらしい……。全力で申し訳ありませんでしたと土下座したくなった。タイミングの問題、ではあるんだけど、出かけることを最初にきちんと言っておけばよかった。あ、でも、雨降って……じゃないけど、素直なルナ様が見られてちょっと嬉しい……。なんて、しばらくルナ様のことを考えて呆けていたら、隣から笑い声の息が漏れる音が聞こえた。
[p]
[cm]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_04.png"]
[voice storage="data1/ボイス/v_ufj3238.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「オホッ、オホホホホホホ！　今日のルナは挑発しがいがありましたわ！」
[p]
喜んでいた。それはもう艶々した顔で。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_00.png"]
[voice storage="data1/ボイス/v_ufj3239.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あんなルナが見られるなら、もう少し朝日を私に付きあわせても面白そうですわね」
[p]
[position layer=1 page=fore left=640 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_00.png"]
[voice storage="data11/ボイス/v_asa2609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……いえその、申し訳ありません。ケーキをごちそういただいたにも関わらず恐縮ですが、荷物をユルシュール様のお部屋へ届けたら……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3240.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわね。早く行ってあげた方が良いと思いますわよ。私も途中から、ルナがどこまで昔のように戻るのか、楽しんでしまいましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3241.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「昔のルナは、あのくらい素直でしたわよ？　その辺りのことを話してあげても良いのですけど、今からまた小一時間ほどルナを待たせてしまいますわよ。よろしくて？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ。そうでした。申し訳ありません、お荷物を運ばせてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3242.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当ならルナの目の前で朝日を勧誘して、からかって遊びたいところですけど……何事も一歩ずつですものね。夕飯のときに引っこまれても困りますし、今日はこの辺で許してあげますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_00.png"]
[voice storage="data11/ボイス/v_asa2612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お礼を言うことでもないのですが……ありがとうございます、お優しいユルシュール様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3243.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その代わり、スイスに来る件は前向きに考えていただけますわね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_04.png"]
[voice storage="data11/ボイス/v_asa2613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無理です。申し訳ありません、ユルシュール様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
だってそんなの、ルナ様をアトリエで待たせてるだけでも申し訳ないのに、スイスへなんて行ったら滅多に会えなくなる。
[p]
[layopt layer=1 page=fore visible=false]
ルナ様が今みたいに寂しがってくれるならお側にいたい。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
[voice storage="data11/ボイス/v_asa2614.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、お待たせいたしました。遅くなりまして申し訳ありません」
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun3503.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「１２分待った」ルナ様が拗ねてる。こんな一面を見せてくれるとは思わなかったから、申し訳ない気持ち以上に、胸がむず痒くて心地いい。
[p]
[voice storage="data11/ボイス/v_asa2615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が縫った裏地を見せていただいてよろしいですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3504.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん」差しだされた。その縫いあわせた部分を確かめる。
[p]
[voice storage="data11/ボイス/v_asa2616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「綺麗な直線ですね。私もこのレベルで仕上げられるよう、ルナ様を見習わなくてはいけません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3505.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の技術が君に敵うわけがないだろう。世辞が過ぎる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本音です。ルナ様に誓って嘘はつきません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3506.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではビギナーズラックというやつだ。私には縫製の経験が少ないからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。何度もやり直した中に優れた仕上がりを見つけ、そのやり方を何度も経験することで、技術は向上するものだと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も本職の方々に比べれば子どものようなものです。卒業までに、ルナ様と磨きあっていければ良いなと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3507.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2620.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それにつけても、この縫い目は綺麗だと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3508.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「たった一箇所の出来を何度も誉めるな。逆に恥ずかしい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2621.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私に誉められたのでは喜べませんか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3509.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや……ありがとう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
そっぽを向きながらではあるけど、ルナ様は喜んでくれた。そんなルナ様を見られることが僕も嬉しい。
[p]
[voice storage="data11/ボイス/v_asa2622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様自らのお手が加えられたと思うだけで、衣装の格も上がるというものです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3510.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大げさだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。大げさに感動しました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[cm]
[fx kind="effect" motion="左右"]
ぐい。と裾を引っぱられた。その隣へ腰を下ろす。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3511.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「またユーシェにスイスへ来いと勧誘されたのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2624.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ですがお断りしました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3512.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当然だ。それより君の心が動いてないかの方が心配だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2625.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「勿体ないお話ではありますが、今はルナ様の側にいることしか考えられません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2626.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだ自分の技術が、ルナ様のお役に立てるかどうかもわかりません。私もお側へ置いていただくために必死です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3513.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君がいい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2627.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3514.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「たとえ性格が気に入っていても、私は実力で評価する。だから努力しろ。向上しろ。卒業しても私と共にいられるための苦労をしろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data1/ボイス/v_lun3515.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は、ずっと君がいい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2628.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様のパートナーであり続けられるようにいたします。そのためにも衣装の出来は、びしびし厳しい目でチェックしてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3516.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
ルナ様はまだ完成していない衣装を手に取った。うんうんと何度か頷いたあと、裾を指さして僕に見せる。
[p]
[voice storage="data1/ボイス/v_lun3517.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それじゃ早速言わせてもらう。ここのまつり縫いの部分で僅かに布がつっている。やり直せ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_02.png"]
[voice storage="data11/ボイス/v_asa2629.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。かしこまりました、ルナ様」ルナ様の指示を受けて、僕は衣装製作を始めた。無言のままルナ様と二人きりでミシンを走らせる時間は、言葉では表せないほど幸せなひとときだった。
[p]
[layopt layer=2 page=fore visible=false]
[cm]
[stopbgm]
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
[jump storage="scenario/本編/L08_02B.ks" target="*MAIN"]
