; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"真夜中の訪問者\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H12_02C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg03c.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
外では雪が降り続いているけれど、屋敷の中にいると熱気を感じる。いつもの活気が戻ってきたからだろう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31c.png"]
帰ってきたみんなと、夕食の席を囲む。元気になった瑞穂を、誰もが気構えすることなく受け入れていた。
[p]
[voice storage="data1/ボイス/v_lun1157.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー、それじゃ、なんだ。みんな、お疲れ様」
[p]
[position layer=1 page=fore left=780 top=740]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[position layer=2 page=fore left=490 top=740]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min1041.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お疲れ様ー！　瑞穂、最高だったよー！　さっきも言ったけどまた言うね！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0655.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いろいろと肩の荷が降りましたわね……傍から見れば仲直りしたいってわかりますのに、二人とも意地っ張りなんですから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_04.png"]
[voice storage="data1/ボイス/v_miz0725.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェ……あまり言わないで、自分が一番良く分かっていますから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_13.png"]
[voice storage="data1/ボイス/v_sbj0138.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「素直になるのが一番ね。さらに本音を打ち明けやすくなるように、とっておきのワインを開けましょうか」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_lun1158.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は飲めないから、八千代とでも飲んだらどうだ。七愛も強そうだな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_09.png"]
[voice storage="data1/ボイス/v_yat0259.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そうですね、クリスマスは仕事がありますし……今のうちに、少しはお祝い気分を味わっておきましょうか」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_nan0198.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……メイド長が若干やさぐれてる。そういうことなら、私はお酌をする」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min1042.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は泣いちゃいそうだからそういうのはいいや。誰が泣くって言った？　何時何分何秒？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_09.png"]
[voice storage="data1/ボイス/v_ufj0656.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「情緒がちょっと不安定ですわね……何をそんなに気に病んでいるんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_13.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_18.png"]
[voice storage="data1/ボイス/v_min1043.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私の気持ちを理解したかったら、十年前くらいにタイムスリップすればいいと思うよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_06.png"]
[voice storage="data1/ボイス/v_ufj0657.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……というか遊星さんのことですの？　ああ、分かりましたわ……湊が何を考えているのか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_09.png"]
[voice storage="data1/ボイス/v_min1044.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が何を考えてるっていうのさー！　もー怒った、ケーキ食べてやる！　やけ食いしてやる！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_09.png"]
[voice storage="data1/ボイス/v_lun1159.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちょいちょい湊のテンションがおかしくなるな……食べ過ぎると、年明けの身体測定で泣くことになるぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_06.png"]
[voice storage="data1/ボイス/v_sbj0139.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ルナお嬢様は冷静ですね……朝日を取られてしまうことに、思うところがあったりしないのですか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
僕と瑞穂は一瞬視線を交わしてから、ルナ様の様子をうかがう……すると、小さく嘆息されてしまった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_12.png"]
[voice storage="data1/ボイス/v_lun1160.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が私の付き人をやめるというなら言いたいことの一つもあるが、そうでもないって言ってるからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_09.png"]
[voice storage="data11/ボイス/v_asa2042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、卒業までお仕えさせていただきます」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_11.png"]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj0140.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「両手に花どころじゃ済まないね……これは。でも朝日、遊びでうちのお嬢様に手を出したら、その時は手袋を君に投げつけることになるよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_15.png"]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0658.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……とりあえずルナの方が危ないのではないでしょうか。そろそろアトリエに入れてあげようとか言っていませんでしたか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun1161.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん。まあそのときは瑞穂には我慢してもらうことになるな。一回中にこもると、一段落するまで出て来る気にならないし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_17.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_miz0726.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、ええ……でもルナ、朝日とその……主人と従者の関係を超えるようなことは……ね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_17.png"]
[voice storage="data1/ボイス/v_lun1162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……一つ間違うとそういうこともあったかもしれないと思うと、何か腹立たしいな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
[voice storage="data1/ボイス/v_min1045.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんと、女装なんかしてるからモテるんだよ。そろそろ脱いでりそなと同じ髪型にしてこい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]
[voice storage="data11/ボイス/v_asa2043.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えーと……そうしたら、背の高いりそなみたいになると思うよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分が女顔だっていうのを開き直ってるのか。たくましいやつだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_10.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data1/ボイス/v_nan0199.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……その妹さんは、正真正銘の女性？　そういうことなら、敬意を持って接することができそう」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0264.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様にとっては、義理の妹……ということになるのでしょうか。仲良くなれると良いですね」
[p]
[image layer=6 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data1/ボイス/v_miz0727.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ほ、北斗……そういうお話は、まだ気が早いです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_19.png"]
[voice storage="data1/ボイス/v_yat0260.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あらあら……それは婚約ということですか？　近頃はスピード婚がはやっているって言いますものね」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[position layer=6 page=fore left=$c_right top=0]
[image layer=6 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0659.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……顔が笑っているのに八千代が何か怖いのは気のせいですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_08.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_07.png"]
[voice storage="data1/ボイス/v_sbj0141.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「心配はいりませんよ、春は誰にでも訪れるものです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
八千代さんはこの中では最年長だからな……恋愛の話も聞いたことがないし、そのあたりはちょっと気になるところだ。
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0261.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……久しぶりに小倉さんにメイドの心得を指導したい気分です。八つ当たりじゃないですよ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun1164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほどほどにしてやれよ、嫁入り前の身体なんだから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data11/ボイス/v_asa2044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、怖いこと言わないでくださいっっ！！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
桜屋敷の食卓は、完全に以前の活気を取り戻した……いや、ある意味以前よりもみんな元気になってる。これだけみんなに釘を刺されると、瑞穂となかなか二人きりにはなるのは難しそうだ……焦らずに機会を待ったほうが良さそうだな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
屋敷の中で最後にお風呂に入らせてもらって、掃除も終わった。今日までの疲れはあるけど、不思議と眠気を感じない……瑞穂とのことがあって、幾らでも元気が湧いてくる感じがする。……もうすぐクリスマスか。屋敷の皆でパーティをするのかな……瑞穂と二人で過ごすっていうのは、彼女もいろいろと気にしそうだ。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
[playse storage="data5/効果音/se_電灯スイッチ.ogg" channel="1"]
ともすれば瑞穂との距離をもっと近づけたいと思ってしまう……あまりそういうのを態度に出すと、瑞穂は乗り気がしないんじゃないだろうか。少しずつ、急がなくてもいい。瑞穂の傍にいられるだけで、十分幸せなのだから。
[p]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
布団の中に入ると、電気毛布でほんのり暖まっていた……けれど雪が降ったあとで、少し肌寒い。こんなときこそ、瑞穂が傍に居てくれたら。彼女と一緒に眠ったときの、あの温かさを思い出してしまう。……異性だと分かったあとでは、一緒に寝たりは出来ないだろうな。恥ずかしさが違うだろうし。
[p]
[playse storage="data5/効果音/se228.ogg" channel="1" vol="30"]
[voice storage="data11/ボイス/v_asa2045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
そんなことを考えているうちに、控えめなノックの音が聞こえてくる。心臓が、途端に早鐘を打ち始めた。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
僕は動揺を見せないように、急がずにベッドを抜け出す。そしてドアに近づくとき、声が聞こえた。
[p]
[voice storage="data1/ボイス/v_miz0728.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……もう寝ちゃった……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa2046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……いえ、起きてます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm41.ogg"]
ドアを開けて、瑞穂を部屋に招き入れる。明かりの点いていない部屋の中で、彼女はすごく緊張しているように見えた。
[p]
[voice storage="data1/ボイス/v_miz0729.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……今、寝るところだったの？」
[p]
[voice storage="data11/ボイス/v_asa2047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。まだ寝付けそうになかったですけど、明日も早いですから」
[p]
[voice storage="data1/ボイス/v_miz0730.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……そうよね。明日も早いし、早く休んだほうがいいよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data11/ボイス/v_asa2048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂お嬢様も、寝付けないんですか？」
[p]
[voice storage="data1/ボイス/v_miz0731.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……改めてお願いしようと思って。そんなに丁寧じゃなくて、前みたいに……親友みたいにしたいなって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_11.png"]
電灯をつけていない部屋の中。カーテンを通した淡い月の光だけが、瑞穂の紅潮した顔を浮かび上がらせる。
[p]
[voice storage="data11/ボイス/v_asa2049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「良かった……私も、瑞穂をもう一度、名前だけで呼びたいなって思ってたから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0732.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……いいの？　私、我がままばかり言って……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa2050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も我がままを言ってたから。子供だったって、反省してる」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂のことをひとりの女の子として見てるのに。それを言わないのも、我がままだよね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0733.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日が朝日のままでいてくれて、嬉しかった。私と一緒にいた時間は、嘘じゃないってことだから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_10.png"]
[voice storage="data1/ボイス/v_miz0734.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男の人だってわかっても……思い出してみても、全然嫌じゃなかった。一緒に寝たことも、採寸をされたことも。町を、腕を組んで歩いたことも」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_04.png"]
[voice storage="data1/ボイス/v_miz0735.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……お風呂のときのことも。いつからか、湊の様子が変だった理由に気づいて、なるほどって思っちゃった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_13.png"]
湊はそれほど時間をおかず、僕の正体に気づいたから……それは、周りのみんなには、彼女の様子が変わったように見えてたんだろう。
[p]
[voice storage="data1/ボイス/v_miz0736.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あのとき……他の女の子と、朝日が男の人のかっこうをして歩いてるのを見て。生まれて初めて、何も考えられないくらい心が乱れたの」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_1_06.png"]
[voice storage="data1/ボイス/v_miz0737.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「頭の中はどうしてって言葉でいっぱいで……朝日のことが、世界で一番大嫌いになりそうになった」
[p]
[voice storage="data1/ボイス/v_miz0738.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……嫉妬してたんだよね、きっと。あの子と手をつないでる朝日が、楽しそうだったから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_13.png"]
でも、あの時一緒にいたのは妹のりそなだ。それは、ドア越しに伝えていたから……瑞穂は少し申し訳なさそうに笑った。
[p]
[voice storage="data1/ボイス/v_miz0739.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「妹さんを大事にするって、素敵なことなのに……ごめんなさい、ひどい勘違いをして」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa2052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそなは、瑞穂と話したがってたよ。あの子は勘が良くて、私の好きな人が瑞穂だって気づいていたから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0740.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなんだ……私、ヒステリーだと思われたかな。今度、ちゃんと会って謝らないと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_16.png"]
[voice storage="data11/ボイス/v_asa2053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの子なら大丈夫だよ、きっと」りそなは人の気持ちがよく分かる子だ。昔から、周りの人達に、どう自分が大蔵であることを見せようかを考えてきたから。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]
……りそなも、フィリア学院に入れたら……その時は。この屋敷で一緒に暮らせたらいい。
[p]
[voice storage="data1/ボイス/v_miz0741.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……みんなでまた、一緒にお買い物に行きたいね。りそなちゃんに似合う服を選んであげたりしたい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa2054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそなも服には独自の美学があるから……瑞穂はゴスパンク系とか興味ある？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0742.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「すごく可愛いと思う。朝日にも似合うと思うよ、そういう服」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_14.png"]
[voice storage="data1/ボイス/v_miz0743.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「美人姉妹で、合わせて衣装を着るのもいいと思う。私は写真を撮ってあげる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_09.png"]
……そうか。瑞穂は女装してる僕のことを好きになってくれたから、顔立ちの似てるりそなも同じくらい好感を持ってくれてるんだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_04.png"]
[voice storage="data11/ボイス/v_asa2055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのときは、三人揃って撮ってもらったほうがいいよ。瑞穂は、私のアイドルだから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0744.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、私も一緒に……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_0_04.png"]
[voice storage="data1/ボイス/v_miz0745.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……えっ？　わ、私はアイドルなんてそんな……ステージの上に立つときも、すごく緊張してたし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_17.png"]
アイドルに必要なのは度胸と恥じらい。相反するようだけど、僕はそういうものだと思っている。
[p]
[voice storage="data11/ボイス/v_asa2056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は瑞穂のことをアイドルにしたいな。瑞穂には、ひとつのホールをいっぱいにした人たちを、魅了するだけの力があるんだから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0746.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そ、それはちょっと。だって、朝日が衣装を着て欲しいみたいだったから……サイズだって、私に合わせて作ってあったし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_18.png"]
[voice storage="data1/ボイス/v_miz0747.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日と仲直りしたかったから……必死だった。だって私、もう帰る家がなくなっちゃったから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_13.png"]
[voice storage="data11/ボイス/v_asa2057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、それって、もしかして実家で何かあったの？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
北斗さんもそんなことを言ってた……実家に帰れないくらいのことって、一体何があったんだろう。
[p]
[voice storage="data1/ボイス/v_miz0748.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……その……私が文化祭でテレビに映ってしまったこと、実家に知られていたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_08.png"]
[voice storage="data1/ボイス/v_miz0749.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あんな格好をさせるために学院に行かせたんじゃないとか、桜小路の娘の悪影響を受けたとか……そんなことを次々に言われて、なんだか嫌になってきちゃって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[voice storage="data1/ボイス/v_miz0750.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あげくのはてに結婚相手は見つけておいたから、この見合い写真から選べなんて言われて。それまではおとなしく聞いていたんだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa2058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……また、爆発しちゃった？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
なんとなく想像ができて言うと、瑞穂……日頃はお淑やかでおっとりしているけど、溜め込んだものを一気に解放してしまうタイプなんだな。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_13.png"]
[voice storage="data1/ボイス/v_miz0751.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私には好きな人がいます。その人と一緒に生きていきます……って言って、飛び出してきちゃった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_11.png"]
[voice storage="data1/ボイス/v_miz0752.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ばかだよね……朝日に酷いこと言って、許してくれる保証もなかったのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_06.png"]
[voice storage="data1/ボイス/v_miz0753.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……でも、びっくりしちゃった。朝日が大蔵の人だって分かってから、追手が来なくなったの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_04.png"]
[voice storage="data1/ボイス/v_miz0754.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の家も、かなり大きい方だと思うんだけど……やっぱりすごいね、朝日は」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_2_00.png"]
僕やりそなの立ち位置は、大蔵の人間でありながら、あまり表に出てはいけない……言うならば、ルナ様の状況にも近いものがある。けれど『大蔵の血を引いてる』ということは、僕と瑞穂にとってプラスに働いたみたいだ……自分の生まれにこんなに感謝するのは、生まれて初めてだ。
[p]
[voice storage="data1/ボイス/v_miz0755.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも……私は朝日が大蔵の人じゃなくてもいい。そんなこと、関係ない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_13.png"]
[voice storage="data1/ボイス/v_miz0756.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……私は、朝日のことが大好き。男の人としても、親友としても」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_13.png"]
そこまで言われて……何もせずに彼女と眠って、次の朝を迎えられるほど。僕は、抑えのきくほうじゃなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_11.png"]
……いや。生まれて初めて、焦がれるほどに思ってる……瑞穂が欲しい。自分だけのものにしたい。
[p]
[voice storage="data11/ボイス/v_asa2059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……さっき、思い出しても全然嫌じゃなかったって言ったね。それは、キスをしそうになったことも？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_5_0_11.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0757.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_5_2_18.png"]
瑞穂は言葉に出来ないくらい恥ずかしがってる。僕はそんな彼女が愛おしく感じて、自分から歩み寄ってその肩に手を置いた。
[p]
[stopbgm]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06a.png"]
[layopt layer=1 page=fore visible=false]
[facehide]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_miz0758.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日……」
[p]
[voice storage="data11/ボイス/v_asa2060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……目を閉じて、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz0759.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、って言ったほうがいい……かな……？」
[p]
[voice storage="data11/ボイス/v_asa2061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん。今から『僕』って言うと、瑞穂がびっくりしちゃうと思って」
[p]
[voice storage="data1/ボイス/v_miz0760.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」瑞穂は返事をしないけど、否定もしてない……男性が苦手な彼女が、僕だけは特別に見てくれるとしても。それでもいきなり男らしくするのは違うと思った。僕は朝日として、彼女を抱きたいと思った……客観的に見たら、女の子の気持ちで、男の身体で抱くっていう、倒錯したものに見えるかもしれないけど。僕らは僕らで、他の誰かに倣うことはない。僕はこの装いのままで瑞穂を求める……それが一番、自然な姿だと思えるから。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06b.png"]
[voice storage="data1/ボイス/v_miz0761.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ん……」瑞穂の唇をそっと塞ぐ。かすかな吐息がこぼれて、僕の聴覚を愛撫する。……柔らかいけれど、いっぱい話したからか少し湿り気を欲しがってる。僕は瑞穂の唇に優しく吸いついて、しっとりと湿らせた。
[p]
[voice storage="data1/ボイス/v_miz0762.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ちゅっ。ん……んぅっ……はぁっ……あむ……」苦しくないように息継ぎをはさみながら、瑞穂の唇を求めて、甘美な感触を味わう。……キスってこんなに夢中になるくらい、気持ちがいいものなんだ。唇に心地よさを感じるなんて、初めての感覚だった。
[p]
[voice storage="data1/ボイス/v_miz0763.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅっ……ん、んむっ……ちゅっ。ちゅっ……ん、んんっ……」
[p]
[voice storage="data11/ボイス/v_asa2062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちゅっ……んむ。はむ……んくっ。んむっ……ちゅ……」少しずつ触れ合うことへの緊張がなくなっていく。僕が唇を吸うと、瑞穂がそれにぎこちなくも応えてくれる。僕は瑞穂に口を開いてもらって、舌を少し差し入れてみる。すると、瑞穂も恐る恐る、舌を伸ばしてきてくれた。
[p]
[voice storage="data1/ボイス/v_miz0764.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……ちゅ……んむ。ふむ……んっ……んくっ……」舌先を触れ合わせるうちに、互いの唾液が混ざり合う。瑞穂が喉を鳴らすのを恥ずかしがってるのか、薄く開いた目が潤んでいた。
[p]
[voice storage="data11/ボイス/v_asa2063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……ごめんね、瑞穂。あまり加減できなくて……」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06c.png"]
少し苦しい思いをさせたかなと思って尋ねると、瑞穂は真っ赤な顔で笑った。
[p]
[voice storage="data1/ボイス/v_miz0765.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……私も夢中になってた。キスって、すごいんだね」
[p]
[voice storage="data11/ボイス/v_asa2064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うん。私もそう思う」
[p]
[voice storage="data1/ボイス/v_miz0766.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……朝日、女の子みたい。でも、違うんだよね……」
[p]
[voice storage="data11/ボイス/v_asa2065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっぱり変かな……でも、『僕』っていうのはしたくないんだ。今は」
[p]
[voice storage="data1/ボイス/v_miz0767.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……今のはちょっと、頼れそうな感じがしたかも。そういうふうなら、私は……」
[p]
[voice storage="data11/ボイス/v_asa2066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うん。出来るだけ優しくするよ。胸がドキドキして仕方ないけど……」そう言うと、瑞穂はそっと手を伸ばして、膨らみのある僕の胸に触れる。
[p]
[voice storage="data1/ボイス/v_miz0768.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった……私だけじゃなかったんだ」
[p]
[voice storage="data11/ボイス/v_asa2067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、瑞穂……」瑞穂が僕の手を引いて、自分の胸元に持っていく。ブラに収まった凄く大きな膨らみ……そこに手を宛がうと、ふにゅ、と柔らかく受け止められた。……鼓動が伝わってくる。それにしても何て感触だろう……服の上からなのに、感激して声も出ない。
[p]
[voice storage="data11/ボイス/v_asa2068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……色んな意味ですごいね、瑞穂は」
[p]
[voice storage="data1/ボイス/v_miz0769.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こんなにドキドキさせてるのは……朝日だってこと、わかってる？」
[p]
[voice storage="data11/ボイス/v_asa2069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……嬉しいよ、すごく」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06b.png"]
[voice storage="data1/ボイス/v_miz0770.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ん……ちゅっ。ん……んむっ……っ、はぁっ……あっ、んふっ……んむ……っ」愛おしいという以外に、何も考えられなくなる。夢中で口づけを交わしながら、僕は瑞穂の華奢な肩を抱く。そして、そっとベッドへと導いていく。最後は彼女を、柔らかいマットの上に、押し倒すような姿勢で横たえた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" file="none"]
[stopbgm]
[stopse channel="1"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H12_02C.ks" target="*MAIN"]
