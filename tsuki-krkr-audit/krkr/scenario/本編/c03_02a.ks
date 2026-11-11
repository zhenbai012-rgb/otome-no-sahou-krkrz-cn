; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"安い女じゃありませんの\"|\"３月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C03_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
桜屋敷へ来てからの一週間は早かった。覚えることも多いし、慣れないことを手探りでこなしていく毎日は楽しいし、時間が経つのも早い。早い一日を七回繰りかえしてたら、仕事がパターン化する時間帯も見えてきた。タイムスケジュールさえ体に染みこんでくれれば、毎日がとてもスムーズになりそう。これなら気付けば一週間が過ぎていて、それも四回繰りかえせば一ヵ月、さらにそれを十二回で一年。イレギュラーさえなければ、案外淡々と日々を過ごせそうな気がしてきた。そう思っていた頃にイレギュラーがやってきた。八千代さんは学院の業務が忙しくなり、僕に一々仕事を教えている余裕がなくなってきたからだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
ようやく八千代さんとのコンビに慣れはじめてきたのに。こうなってくるともう腹を括るしかない。
[p]
[voice storage="data1/ボイス/v_yat0079.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「入学式を二週間後に控え、家を留守にしてしまいがちなことは心苦しい限りです。今日の会議も、夜遅くまで掛かるでしょう。私が家事を見る時間はないと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[voice storage="data1/ボイス/v_yat0080.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「学校が始まってしまえば、より私が関われる時間は減ると思います。今の内に各担当部署のリーダー同士が、スムーズに連携をとれる体制を作りあげてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa0175.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。畏まりました」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0081.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それと、我が屋敷でお預かりしているお客様方には、格別の気を配ること。特に小倉さん。くれぐれも失礼のないよう、皆様のお世話をお願いします。では、いってきます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「畏まりました。気を付けて、いってらっしゃいませ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[layopt layer=1 page=fore visible=false]
八千代さんは、今日も講師陣の打ち合わせだ。そうなると、全体の長がいなくなるのと同時に、ルナ様の御付きみたいな扱いの僕は直接の上司が居なくなることになる。この部署は今月の始めまでが八千代さん、今では僕の役目だ。つまり上司もその上の管理職もいない僕は、誰にも指示の確認ができないし、責任も一人で負わなくちゃいけない。今まで言われたことだけをやってきたけど、これからは自分で仕事を探さないと。重圧を肩に感じつつ、廊下の隅で人知れず固く拳を握った。正直、ルナ様付きってことで、メイドの先輩方は僕に聞こえる場所で悪口を言ったりはしない。でも本音を言えば、ルナ様に気に入られ、他のお嬢様方と仲良くしてるぽっと出の僕に、いい感情は持ってないはずだ。だから皆さんから気に入ってもらえるよう、積極的に会話へ参加して、その上で仕事面でも僕を認めてもらわないと。よ、ようし頑張るぞ。女の子社会は気に入られるまでが大変だって聞いてるけど、笑顔と勇気を友達にして嫌われないように努力するぞ。それじゃ早速お仕事ゴー。お嬢様が部屋から出てくるまでの僕は、いわば遊撃軍。手の足りない部署があれば、さりげなく加わって先輩と会話するぞ！
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
うー、久しぶりの水場仕事は疲れた。
[p]
[cm]
いや水場仕事で疲れたんじゃなくて、水場が広すぎたんだ。トイレが二十畳程あったのは予想外だった。しかもトイレ掃除は単独作業……うーん、先輩と仲良くするという最初の目的からは少しズレてしまったような。
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[voice storage="data1/ボイス/v_y120001.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「小倉さん」あ、ちょうど手が空いた時に声を掛けてもらえた。ようし頑張るぞ。
[p]
[voice storage="data11/ボイス/v_asa0177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「鍋島さん。はい、なんでしょう。ちょうどいま手は空いております」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_y120002.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ん？　ああそう？　それじゃ丁度良かった、ちょっと庭の方まで来て」
[p]
[voice storage="data11/ボイス/v_asa0178.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。何でもやります」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y120003.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「助かるわ。お庭でお嬢様のお客様のお二人がお茶会してるのよ」
[p]
[voice storage="data1/ボイス/v_y120004.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ほら皆様変わってらっしゃる……ううん、個性的な方だから、話し慣れてる小倉さんが傍に付いていた方がいいと思って。ほら、家事は単純作業で済むけど、お嬢様方のお側に控えるのは気を使うじゃない？」
[p]
[voice storage="data1/ボイス/v_y120005.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あ、あそこよ。お茶とかお菓子を希望されたら私たちに言ってくれればいいから。それじゃ頑張って。よろしくね」先輩と会話がしたかったのに、僕は単独の仕事を申しつけられた。
[p]
[playse storage="data5/効果音/se745.ogg" channel="1"]
[playse storage="data5/効果音/se705.ogg" channel="2"]
僕からすればお嬢様方とお話するのは楽しいんだけどな。でも困ってるみたいだったし、先輩から仕事を与えてもらえるなら喜んで引きうけよう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg02a.png"]
[voice storage="data11/ボイス/v_asa0179.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、瑞穂様。ご歓談中に失礼いたします。これより先は私がお世話させていただきますので、必要なものがございましたら、なんなりとご用命ください」
[p]
[cm]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_miz0058.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日さん！」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
[position layer=4 page=fore left=140 top=740]
[image layer=4 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[position layer=5 page=fore left=1140 top=740]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[stopse channel="1"]
[stopse channel="2"]
わっ。み、瑞穂様は相変わらず僕のことを気に入ってくれてるなあ。全方位型で優しい方だから、屋敷内でのメイドの評判はとても良い。ただ僕は、自分がどうしてここまで気に入ってもらえてるか分からず、けっこう戸惑ってたりする。
[p]
[voice storage="data1/ボイス/v_miz0059.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「必要なものは朝日さんです。さ、隣へ座って下さい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa0180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、無理です。そんなところを他の使用人に見られたら、後で私が怒られます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_hok0016.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「この屋敷内では、お嬢様が小倉さんを格別気に入られていることは周知の事実と化していますから、それほど問題はないように思えますが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、北斗さんも立っているのに、私だけユルシュール様や瑞穂様に混じって座るなんてできません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj0071.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですわよ瑞穂。ルナのメイドなど空気玉座でもさせておけば良いですわ」
[p]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_02.png"]
玉座……。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、ユルシュール様。何故ルナ様のことをそれほど嫌いな振りをなさるのでしょうか。日頃のお二人の会話を聞いていると、仲が良いように思えますが」
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_05.png"]
[voice storage="data1/ボイス/v_ufj0072.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「仲良くなどありませんわ」
[p]
[playse storage="data5/効果音/se510.ogg" channel="1"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_19.png"]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_19.png"]
カップを叩きつけた際に飛び散った紅茶を、サーシャさんがハンカチで拭いていた。だけど拭いている途中で水滴に映った自分の顔に気づき、頬を赤らめて見とれていた。
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_19.png"]
[voice storage="data1/ボイス/v_ufj0073.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「デザインの実力は、ええ、認めていますとも。ですが、ルナから、私がどれだけからかわれてきたとお思いですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
[voice storage="data11/ボイス/v_asa0183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……私の主人がご迷惑をお掛けして、申し訳ありません……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj0074.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら、随分と素直ですのね。そこまで深刻な表情で謝らなくともよろしくてよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
いえ、深刻にもなります。事実が発覚する前に「モトカレ」たちの名前だけは、変えてもらわないといけない。
[p]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj0075.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナがひねくれ始めた頃に、美味しいからと言って食べさせられた倦怠期の生臭さは今でも忘れませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
[voice storage="data11/ボイス/v_asa0184.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「明太子ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
確かに倦怠期も生臭い場合がありますけども。スイス人に予備知識なしで明太子を食べさせたり……ルナ様酷い。
[p]
[voice storage="data1/ボイス/v_ufj0076.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この手の嫌がらせを挙げればキリがありませんわ。日本で買い物をした後は『ごちそうさまでした』と大声で言うものだと聞かされて恥をかいたり、新幹線に乗る時は靴を脱ぐものと言われて裸足で乗車させられたり」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj0077.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「特に許せないのは、初対面の男性への挨拶は『二万でどう？』と教えられたことですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_05.png"]
[voice storage="data11/ボイス/v_asa0186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うわあああ申し訳ありませーん！　そこまでくると縁を切ってもおかしくないレベルだと思いますが、それでも友人関係は続けられたのですね。しかもホームステイまで」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[playse storage="data5/効果音/se809.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj0078.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だから言いましたわよね？　デザインの実力だけは認めているのですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
[voice storage="data1/ボイス/v_ufj0079.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナを悔しがらせるには、彼女が一番熱を上げている、服飾のデザインで上をいくしかないのですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_ufj0080.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「とは言っても、デザインは優劣が付けにくいもの……ですからルナが応募するコンクールに作品を送り、私があの子より上位に入賞することで、ぎょふんを振りかけてあげるつもりですわ。オーッホッホッホ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
大変だ、魚粉なんてかけられたらルナ様が香ばしくなってしまう。
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
いや違うか。きっと「ぎゃふん」と言いたかったんですね。また微妙に分かりづらい日本語の間違え方をして……ここぞという大切な場面で、この手の間違いをしなければいいなあ。
[p]
[voice storage="data1/ボイス/v_ufj0081.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それと昔のルナを知っていれば、どんな嫌がらせをされても、あの子を心から嫌いにはなれませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa0187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_miz0060.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そういえば、ルナにはお茶会を断られてしまいましたが、そろそろデザイン画は描き終わった頃でしょうか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa0188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ルナ様はデザイン画を描いている最中でしたか」
[p]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj0082.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんな昼間から努力をしなくてはならないなんて、才能の無い人は大変ですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[image layer=4 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz0061.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日さん。一度、ルナの様子を確かめてきていただけませんか？　一度断られていますし、アトリエにいたら誘わなくても構いませんから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data11/ボイス/v_asa0189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、畏まりました。一段落ついているようでしたら、お誘いしてみます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
先輩メイドの百武さんに代わりを頼んで、ルナ様の部屋へ向かうことにした。それにしても、デザイン画を優先して他のお嬢様方のお誘いを断るなんて……ルナ様らしいけど、協調性を大切にしたいって言ってたから心配だなあ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
[voice storage="data11/ボイス/v_asa0190.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「失礼いたします」
[p]
[cm]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
あれ？　いない？もしかしてデザイン画を描き終えて、お二人の所へ向かったのかな。いや、ここまでの道で入れ違いになることなんてそうそうないと思う……ということは別の場所？　デザイン画を描いてるわけだから、瑞穂様も言っていた……。アトリエだ。
[p]
[playse storage="data5/効果音/se131.ogg" channel="1"]
それに気付いた時、僅かながら胸にときめくものを感じた。ここへ来て何日か経つけど、僕はまだルナ様のアトリエに入ったことがない。デザイン専用の部屋を持つなんて、どれほど素敵なことだろう。一度、興味本位でお兄様のアトリエに足を踏みいれたときは「才能を見せていない内は足を踏みいれるな」と言われて追いだされた。その場所を持っているルナ様が羨ましくて、何度か入り口の前を行き来したことがあるから、どこにあるかは知っている。瑞穂様はアトリエにいたら声を掛けなくていいと言っていたけど……一応、様子を見るだけならいいよね。少し早足になりながら廊下を滑るように進んだ。
[p]
[playse storage="data5/効果音/se705.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[stopbgm]
[stopse channel="1"]
アトリエの場所は地下。周囲の雑音を全て遮断するという意味では最適だと思う。
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm13.ogg"]
ルナ様がここへ篭ってる時は、食事か入浴の時間以外に声を掛けてはいけない決まりらしい。でも今はお客様からの要望もあったし、お邪魔してもいいよね。ルナ様、自分の世界に入りこんでいたらごめんなさい！　でも僕はアトリエの中を見たいです！
[p]
[playse storage="data5/効果音/se618.ogg" channel="1"]
期待半分、怖さ半分でルナ様との通信機を鳴らした。
[p]
[voice storage="data1/ボイス/v_lun0134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……誰だ」
[p]
[layopt layer=1 page=fore visible=false]
[stopbgm]
怖い！
[p]
[font size="36:36"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
ど、どどどどうしよう。ルナ様は集中してたんだ。「アトリエを見たいから」なんて理由で、邪魔をしていいわけなかった。
[p]
[font size="24:24"]
[playse storage="data5/効果音/se134a.ogg" channel="1" loop="true"]
でもインターホンを鳴らしてしまった以上、このまま逃げ出すわけにはいかない。ありったけの勇気を振りしぼって声を出した。
[p]
[voice storage="data11/ボイス/v_asa0191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「朝日です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_lun0135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、朝日か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[stopse channel="1"]
あ、あれ？　叱られると思ったのに、ルナ様の声が柔らかくなった？
[p]
[voice storage="data1/ボイス/v_lun0136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういえば朝日にはまだ話してなかったか。インターホン越しに説明するのもなんだし、中まで入ってこい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
えっ！　アトリエの中を見せてもらえる？　棚から完熟マンゴー的なラッキーだ。
[p]
[playse storage="data5/効果音/se815.ogg" channel="1"]
邪魔をして申し訳ない気持ちはあるけど、心がうきうきしたからスキップ気味で階段を下った。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[playse storage="data5/効果音/se225.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
わあ……！
[p]
[cm]
[stopse channel="1"]
そこは夢みたいな空間だった。デザインの世界へ没頭するためだけに創られた空間。今までルナ様が集中していたことを示すように、室内に静かな熱気が残っている。整理整頓された彼女の自室とは対照的に、部屋の中が雑然として散らかっている。道具も出しっ放しだし、ノートやデザイン画がそこら中に散らばって……とても居心地がいい。きっとこのアトリエが生まれてから、ルナ様の作業に最適な環境へ、日々成長と変化を繰りかえしていったんだろうな。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　どうした嬉しそうな顔して？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、感動しています。ルナ様のアトリエの中を見てみたかったので」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだったのか？　私に言えば、見せる程度のことはいつでもしてやったのに。そんなに感動することか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「感激しています。とても素敵だなって……こんなアトリエに憧れていました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
いつか僕がアトリエを作るときは、いま見ている光景を思いだしながら設計しよう。ここに入ったときから、立っているだけで驚くほど意欲が湧いてくるんだから。
[p]
[voice storage="data1/ボイス/v_lun0139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私のデザインの場を誉められて悪い気はしないな。というよりも気分がいい。ま、立っているのもなんだし、そこへ座れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああーっ！？　これっ、これはルナ様のデザイン画ですか？　拝見してもよろしいでしょうか！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=0 page=back visible=false]
ルナ様が勧めてくれた椅子を無視して、僕はアトリエの中を跳ねまわった。
[p]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[voice storage="data1/ボイス/v_lun0140.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、ああ構わないが……大丈夫か、朝日。だいぶ興奮しているようだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[faceimg file="ルナ/LUN_F_2_0_08"]
[voice storage="data11/ボイス/v_asa0195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、興奮してます。すごい……こんなに、沢山の枚数を描きあげるなんて」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
部屋の中には大量のデザイン画が積みかさねられていた。このアトリエの中に、千枚、いや数千枚あるかもしれない。ちなみに僕がハウススクーリングで描いた枚数は、恐らくこの半分にも満たない。ルナ様は、僕より後から学びはじめたのにこれだけの数を描けるなんて……。そして内容はと言えば、課題として提出するために、頭を絞って捻りだした僕のデザインとは質そのものが違う。どれもこれも新しい挑戦に満ちていることが、僕にだってわかる。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「２０００年を過ぎてから、リメイクの時代と言われ続けてるこの業界で、あらゆるジャンル・角度からデザインへ繋げて新しいものを作ろうという気持ちが伝わってきます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data11/ボイス/v_asa0197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のデザイン画はエレガントでエスプリが効いていて、芸術的になりすぎず、漫画的にはなりすぎず、とても惹きつけられますね。ディテールが多いのにデコラティブになりすぎず、かと思えばクラシカルに……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
そもそも絵が上手いという土台がしっかりしてるんだろうけど、色使いや線がどこか儚げで、とても綺麗だ。
[p]
[voice storage="data11/ボイス/v_asa0198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すごいなあ。ユルシュール様が絶賛していた理由がわかりました。素晴らしいです。ずっとルナ様のデザインを見てみたかったので、嬉しいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか……それで、感動しているところに水を差すようで悪いんだが、そこへ重ねてあるものは全て、コンテスト用に描いたが気に入らず没にした作品だぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一日に二十枚描いて、五日で百枚溜まって、納得できるものが一枚あるか無いかだ。そんなに何枚も完成品があるわけないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
え……ここに積んであるデザインの、どれを見ても、僕のコンテストに応募した作品より優れてるデザイン画なのに。いくら服の好みは人ぞれぞれだと言っても、曲がりなりにも数年間学んだ僕にはわかる。スポーツのプレイヤーで言えば、全国区と地方のエースくらいの差がある。
[p]
[voice storage="data1/ボイス/v_lun0143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おい？　どうした急に、この世が終わりと告げられたような顔して。おい。おーい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
僕でさえ、鬼のペルティーニ先生から「そこそこ使えるものもあるじゃないか」と言われたのに。それでもお兄様の目に留まることはなく、単独デザイナーとしての希望は諦めかけた。
[p]
[layopt layer=1 page=fore visible=false]
そして、それが正解だったと思わされた。その時に夢を捨てなかったとしても、今この場で絶望的な実力差を思い知らされたから――
[p]
[voice storage="data1/ボイス/v_lun0144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。今日の下着は白か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わああああああ――っ！！！」
[p]
[font size="36:36"]
[fx kind="effect" file="effect/effect01" motion="振動継続" shake="1" shake="1"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se157.ogg" channel="2" loop="true"]
[font size="24:24"]
ルナ様が後ろからスカートをめくって覗いていた。前からじゃなくて本当に良かった。
[p]
[fx kind="effect" file="none"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun0145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「人のデザインを見て絶望的な顔をするな。気分が悪い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちちち違います違います！　悪い方ではなく、ルナ様のデザインが素晴らしすぎて、自分の及ばなさに愕然としていたところです！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0146.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ、誉めてくれてたのか。まあ、そんなのは今さらだが、気分はいいな。いいぞ、朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0147.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で。愕然として朝日はどうする。私に及ばないのは分かったが、それならデザインの道は諦めるのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0148.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「デザインに限らず、私の才能に潰された連中はごまんと見てきたから、それはそれでいい。だが私の付き人だけは三年間務めてくれよ。入学まで時間がないんだ。別の人間を探してる余裕はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぃぇ、そのぅ……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0149.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その代わり、私に付いてくれば朝日の実力も引きあげてやる。学べるところがあれば、好きなだけ学べ。朝日の気持ち次第だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
そうだった。一度挫折して、それでも学びたくてこんな姿をしてまで、もう一度やってみようと決めたんだった。こういう人がいる世界を夢見て足を踏み入れようとしたんだ。
[p]
[voice storage="data11/ボイス/v_asa0204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0150.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[voice storage="data11/ボイス/v_asa0205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。落ちこんでいる暇があれば、一枚でも多くデザイン画を描きます。ルナ様の側で学びたいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0151.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よし、素直だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
ルナ様は厳しいけど優しい。僕は手の中の紙束を握りしめて感謝した。
[p]
[voice storage="data1/ボイス/v_lun0152.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。イライラしていたが、誉められて気分が良くなった。何の使いか知らないが、ここへ来たのが朝日で良かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0153.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、私がアトリエに入っている時は、余程のことがない限り声を掛けないようにして欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0154.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頭の中で浮かんでいたイメージに、雑音が入ることほど苛立つものもないからな。朝日は入ったばかりで、まだ知らなかったと思うが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ。食事と入浴、または大切な用件がある場合を除いて、ルナ様がアトリエに入ったら声を掛けるなと、鍋島さんから厳しく言われていました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0155.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa0207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
やっちゃった……嘘をつくわけにはいかないけど、もう少し言い方を考えれば良かった気がする。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0156.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これはこれは面白いことを仰る。ここ最近では最大級のビッグニュースだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0157.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で？　言い付けられているからには、さぞかし大切な要件があったんだろう？　ほら言ってみろ。緊急を要することだと困る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
恐怖を煽るようにゆっくりとした口調で話しながら、何故かルナ様は手元にあった定規を掴んだ。あの、何に使うかわからない分、その道具をチョイス理由を考えるととても怖いです。
[p]
[playse storage="data5/効果音/se1012.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様と瑞穂様の茶会に侍っていたのですが、ルナ様にも声を掛けてほしいとのご要望でしたので」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0158.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ、ユーシェと瑞穂に頼まれたのか。真っ当な用事じゃないか、それなら脅えなくても良かったものを」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
僕は無罪で放免された。ルナ様が目の前に居なければ、全身で安堵を表現したかった。
[p]
[voice storage="data1/ボイス/v_lun0159.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もし『アトリエを見たいだけ』なんて理由だったら、朝日の尻が赤くなるまでこの定規を使って叩いていたところだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「セクハラです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0160.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日もデザイナーを志すならわかるだろう？　集中していた時に水を差される絶望感を」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0161.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「身体で分からせておいた方が、今後の間違いが起こらないかと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0212.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「で、では、一発だけお受けいたします」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「冗談だ。そこまで自分を追いこむな……あ、いや」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「せっかくだからセクハラだけはしておくか。朝日の困った顔は想像力を掻きたてるんだ。ギリギリまでスカートをめくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「とても変態的です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあ水着に着替えてデッサンの練習のモデルでも務めてもらおうか。これならスカートを捲るより健全だと思うが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
僕はスカートを下着の見えない際までたくし上げた。胸は偽物だから、上半身を要求されると困る。
[p]
[voice storage="data1/ボイス/v_lun0165.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の足は細いな。余計な肉付きがなくて、まるで特別綺麗な男の足みたいだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことありませんよ！？」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se315.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0166.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「な、なんだ？　『男』の部分が気に触ったのか？　すまない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
危ない……下半身を見せるのも充分危なかった。腕よりも足を見せる方が男だとバレやすいのかもしれない。
[p]
[voice storage="data11/ボイス/v_asa0216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、もうスカートを下ろしても良いでしょうか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0167.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「一瞬だけ触ってみていいか。えい」
[p]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0217.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぅわあっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se310.ogg" channel="1"]
はっ。しまった、素のままの悲鳴が出ちゃった。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0168.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お、おお……見かけによらず男らしい声をあげるんだな。悪かった、悪戯が過ぎた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
僕は黙って首を横に振りつつ、スカートを握っていた手を離した。恥ずかしさで火が出そうなほど体が熱いのに、性別がバレる恐怖で背すじが冷たいという、とても不安定な体の状態だった。
[p]
[voice storage="data11/ボイス/v_asa0218.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……ユルシュール様と瑞穂様がお待ちなので、そろそろ……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0169.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、茶会か。そろそろ、というより一時間ほど前にも声を掛けられたんだがな。その時に断ったはずだが？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0219.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「休憩を入れる頃合いかと思いまして」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0170.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「休憩か。なるほど時間的には丁度良いのかもな。ただ、やはり止めておく。嫌いなんだ、太陽の下へ出るのが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0220.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
そうか、ルナ様の肌は、長時間の太陽光を浴びることに耐えられないのかもしれない。今日の天気を思いだすと、よく晴れていて三月にしては気温も高い。下手をすれば染みとして残るか、最悪、火傷してしまうかもしれない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
瑞穂様が事情を知らないなんてことはないだろうから、ルナ様には屋根のある場所で、日差しを避けながらの参加を望んでいたのかもしれない。でも本人が断れば、重ねて誘うつもりはなかったんだろう。それを僕は参加すること前提で話してしまった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
太陽光の下で会話する友人を見ながら、離れた日陰でお茶を飲むルナ様の気持ちを考えると、どんな気持ちだろう。僕の配慮が足りなかった。
[p]
[fx kind="effect" file="effect/effect01" motion="フラッシュ" speed="300"]
[playse storage="data5/効果音/se107.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0221.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あいたァ゛っ！」
[p]
[font size="29:29"]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
う、また素の声を出しちゃった……気を付けないと。でも。
[p]
[font size="24:24"]
[voice storage="data11/ボイス/v_asa0222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう、おデコ痛いです……どうして定規で。デザインを邪魔したことは、てっきり許していただけたものだと思っていました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0171.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「アトリエに入ってきたことは許した。それとは別の件だ。今なにか、おかしな同情をしただろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
見透かされている。だけど認めるわけにもいかず、僕は曖昧に目を逸らした。
[p]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0172.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「曖昧に目を逸らすな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[fx kind="effect" file="effect/effect01" motion="フラッシュ" speed="300"]
[playse storage="data5/効果音/se107.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひゃんっ！」
[p]
[font size="29:29"]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
またおデコを叩かれた。真っ赤になってるかもしれない。でも今回の悲鳴は女の子っぽかったと思う。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_lun0173.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、正直に言え。食べ物の好き嫌いはあるか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。何でもおいしく食べることが信条ですが、タコと納豆だけは駄目です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0174.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「納豆が駄目だと？　フン、あんなに美味しいものを食べられないとは。朝の納豆を楽しめないと人生の半分は損したことになる。かわいそうな奴め」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうですか。では、食べられるように努力いたします」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0175.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま、そもそも食べたいと思わないから、かわいそうな奴だと思われても別にいいやと思っただろう。正直に答えろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、はい。思いました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0176.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さてここで思いだせ。朝日は太陽の下へ出るのが嫌だと言った私をどう思った。嘘をつくのは許さないが、沈黙という回答は許可してやる。その場合スカートをめくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0227.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
ルナ様の言いたいことがわかっていた僕は、罪悪感も手伝って、下着の見えないギリギリの位置までスカートをめくった。
[p]
[voice storage="data1/ボイス/v_lun0177.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「かわいいな。うん、その姿に免じて今回は許してやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0178.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが同情するとはそういうことだと覚えておけ。私にとって太陽光は納豆と同じだ。あんな臭い発酵大豆と同じ価値の光を浴びられなかったところで、かわいそうだと言われる筋合いがない。それと私も納豆は嫌いだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0228.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの。何発でも定規をお受けいたします」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0179.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまで自分を追いこまなくていいと言っただろう。何故かな、朝日のことは嫌いにならないよ。他の奴なら引きそうなことでも、私の言葉を真面目に捉えようとする素直さが気に入っているのかもしれない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
恥ずかしいけど嬉しかった。罪悪感の生まれた時に、嫌いじゃないと言ってもらえたからだろうか。って、完全に使用人思考になってる！　ルナ様への感謝は嘘じゃないけど、これじゃいけない！
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0180.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というわけで、定規はもう使わないからスカートを下ろしていい。何かの拍子に叩かれて赤くなった足を見られて、ＳＭでもしていたのかと思われても困るしな。そろそろユーシェや瑞穂のもとへ戻れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun0181.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、いや待て。朝日が来てから３０分も経っていたのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0229.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、もうそんなに！？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0182.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「随分時間のかかる言伝になってしまったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[stopse channel="1"]
留守をお願いした先輩に迷惑を掛けてしまった。駄目な後輩だと思われてしまう。
[p]
[voice storage="data1/ボイス/v_lun0183.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そう困った顔をするな。引き止めたのは私で、用事を言いつけたと伝えておくよ。ここから内線で連絡しておこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
ありがとうございます、お優しいルナ様……新人使用人の僕の立場を察してくれるなんて。
[p]
[voice storage="data1/ボイス/v_lun0184.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああもしもし。うん、私だ。連絡が遅くなってすまない、朝日には別の用事を任せて出かけさせた。それと、今日はデザイン画に集中したいと、ユーシェや瑞穂に伝えておいてくれ」
[p]
[layopt layer=1 page=fore visible=false]
ルナ様は必要なことだけを伝えると、すぐ受話器を置いて、僕に向きなおった。
[p]
[playse storage="data5/効果音/se645.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0185.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ朝日を庇ったわけじゃない。本当に頼みたい用事があるんだ。製図用紙が切れたから、渋谷の『マルカン』へ行って買ってきてくれ。注文したんじゃ遅い。直接行ってほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0230.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「製図用紙……あ、ルナ様はデザイン画を描いていたわけではなく、実際に服を作るつもりだったのですか」
[p]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut004.png"]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
ルナ様ばかり見てて気付かなかったけど、机の上には型紙が載ってる。だから定規が手元にあったんだ。
[p]
[layopt layer=12 page=fore visible=false]
[cm]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0186.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「学校が始まれば、自分で服を縫う授業もあるだろう。今の内に練習しておこうと思ったんだ。いつも縫製は別の者に任せていたからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0231.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのために私がいるのでは？　デザイナーに縫製の技術は必要ありません」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0187.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫌だ。入学したら、他の、何でも使用人任せの嬢ちゃんたちと一緒にされたくない。授業で学ぶことは全て自分でやることにした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0188.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今までは[ruby text="パターン"]型紙[/ruby]を引くことも、八千代に任せてばかりでほとんどやってなかったからな。デザイナーとパタンナーの仕事は別だとふんぞり返って甘えていた。正直、反省している」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
衣装製作において、型紙を引くことはデザインと同じくらい重要なことだ。想像力に加えて、経験や細かい数字とのやり取りの才能も必要になる。
[p]
[voice storage="data1/ボイス/v_lun0189.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が来た時も、[ruby text="パターン"]型紙[/ruby]が上手く引けなくてイライラしていた時だったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
あ、そうだったんだ。ルナ様の機嫌が悪いことに気付いてはいたけど、てっきり集中しているのを邪魔されたから怒ってるのかと思ってた。僕が来る以前から、作業が上手くいかなくてイラついてたんだ。確かに苦戦してる感じだなあ……ルナ様のデザインはディテールが多いし。
[p]
[voice storage="data11/ボイス/v_asa0232.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「型紙を書くのが苦手だと、このデザインを形にするのは難しいと思います。これなら立体裁断の方がいいのではないでしょうか。身頃はかなりタイトで密着いたしますし、袖の付け根にパフもありますし……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
あれ？
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
いま僕おかしなこと言ったかな。ルナ様がむっつりと口を閉じてる。
[p]
[voice storage="data1/ボイス/v_lun0190.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……苦手なんだよ」
[p]
[voice storage="data11/ボイス/v_asa0233.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「苦手？　と言いますと？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0191.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから苦手なんだ。[ruby text="ドレーピング"]立体裁断[/ruby]は」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0234.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
ええっ。
[p]
[playse storage="data5/効果音/se1009.ogg" channel="1"]
立体裁断は確かに難しい技術ではあるけど、自信家のルナ様のことだから、簡単に身に付けてるものだと思ってた。ちなみに僕が鬼のペルティーニ先生から、一番認めてもらった科目だ。へへ。
[p]
[voice storage="data1/ボイス/v_lun0192.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0235.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ。誰しも苦手な分野の一つや二つはあると思います」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0193.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだその、明らかに気休めでしかないフォローの入れ方は。ていうか朝日、君うれしそうだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0236.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ。そんなつもりはありません。全然、喜んでなんていません」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun0194.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頬が赤い上に、にこにこしてるのが丸分かりだぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0237.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなことないです。ただあの、ルナ様も私と同じ人間なのだなと思っただけで。少し自信も回復しました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playse storage="data5/効果音/se031.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0195.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……っ！」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
あ。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
ど、どうしよう、地雷踏んじゃったっぽい。一度は机に置いた定規をルナ様がわっしと握ってる。
[p]
[voice storage="data1/ボイス/v_lun0196.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では自信のついた朝日に、身体で[ruby text="ドレーピング"]立体裁断[/ruby]を教えてもらおうかな。ボディの代わりに、君の身体を使おうか。脱げ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa0238.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえその、だって立体裁断ってボディに針が刺さるじゃないですか。無理です痛いです、血が出ます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data11/ボイス/v_asa0239.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、そうでした！　私は先ほどルナ様から仰せつけられた製図用紙を買いに行かないと！　では、いってまいります！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0197.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ行ってこい。そして帰ってきたら[ruby text="ドレーピング"]立体裁断[/ruby]の授業の始まりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
どうしよう。帰ってくるまでに、許してもらえる方法を考えないといけないなあ……。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C03_02B.ks" target="*MAIN"]
