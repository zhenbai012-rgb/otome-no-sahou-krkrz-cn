; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"名前を呼んで\"|\"８月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H08_03A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
僕は気絶してしまった北斗さんの身体を拭いて、服を着せて……他に行くところがないので、自分の部屋に運んできた。
[p]
[voice storage="data1/ボイス/v_hok0121.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「すぅ……すぅ……」うちわを出してきて扇ぎ続けていると、だんだんと北斗さんの顔の赤みが引いてきた。これだけ落ち着いてきたら大丈夫かな……でも、僕の正体がバレてしまってる。北斗さんに言われたら、僕は……正体を明かすしかない。浮かれすぎていたんだ、と反省してももう遅い。
[p]
[voice storage="data1/ボイス/v_hok0122.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ん……んん……」ベッドの上で身体を起こすと、北斗さんはしばらくぼうっとしてからこちらを見やった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa1637.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さん、良かった……気分はどうですか？」
[p]
[faceimg file="朝日/ASA_F_4_0_07"]
[voice storage="data1/ボイス/v_hok0123.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……朝日？　私は一体……」
[p]
[voice storage="data1/ボイス/v_hok0124.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日が来るまでお湯に浸かろうと決めて、１時間を超えたところまでは覚えていますが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_06.png"]
１時間も……なんて忍耐力だろう。けれど倒れてしまったのは、のぼせたのも原因の一つだったようだ。
[p]
[voice storage="data1/ボイス/v_hok0125.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日の部屋から返事が無かったところで、諦めるべきでしたね。瑞穂様にならって、裸の付き合いで親睦を深めたかったのですが」
[p]
[voice storage="data11/ボイス/v_asa1638.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、なかなか出てこられなくて」
[p]
[faceimg file="朝日/ASA_F_4_0_11"]
[voice storage="data1/ボイス/v_hok0126.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いえ……私が勝手に遊び心を起こして待っていただけですから。気に病むことはありません」
[p]
[voice storage="data11/ボイス/v_asa1639.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あの、さっきのことは……謝っても、謝りきれないことをしたと思っています」
[p]
[faceimg file="朝日/ASA_F_4_0_30"]
僕は深く頭を下げる。今は、ただこうするしか方法がない。
[p]
[voice storage="data1/ボイス/v_hok0127.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「い、いえ……気に病むことはありませんよ。私の方こそ、お礼を言うべき立場です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_07.png"]
[voice storage="data1/ボイス/v_hok0128.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「のぼせてしまった私を助けてくださるなど……あなたの細腕に宿る力は、戦士にも匹敵しますね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/北斗/hok_s_1_0_04.png"]
北斗さんは笑顔でお礼を言ってくれる。その表情と言葉には、一片の陰りも感じさせない。もしかして……そんな都合のいいことがあるのか。りそなが言ってた通り、奇跡は起こりうるものなのか。
[p]
[voice storage="data11/ボイス/v_asa1640.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私のこと、怒っていませんか？」
[p]
[faceimg file="朝日/ASA_F_4_0_04"]
[voice storage="data1/ボイス/v_hok0129.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「感謝こそすれ、怒るなどあるわけがありません。私はそんなに理不尽に見えますか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_07.png"]
これは……そんなことがあるのか。もう、このお屋敷から出ていくところまで想像してたのに……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa1641.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「良かった……本当に」
[p]
[faceimg file="朝日/ASA_F_4_0_03"]
僕はへなへなと膝から崩れ落ちる。張り詰めていた糸がぷっつり切れて、安堵感が全身に広がった。
[p]
[voice storage="data1/ボイス/v_hok0130.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……しかし、何でしょう。呪文のように頭に残っているんです……『神の短い朝日』という言葉が」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_06.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data1/ボイス/v_hok0131.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「神が短い間だけ朝日をもたらす……意味深ですね。私も預言を授かることが出来たのでしょうか」
[p]
[voice storage="data11/ボイス/v_asa1642.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……北斗さん、本当に覚えてないんですか？」
[p]
[faceimg file="朝日/ASA_F_4_0_16"]
[voice storage="data1/ボイス/v_hok0132.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その言葉以外には……そうですね、戦士としての誇り……トマホーク。槍。羽飾り……うっ、頭が痛い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_05.png"]
[voice storage="data11/ボイス/v_asa1643.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、思い出さないほうが良いです。忘れた方がいいこともありますから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_06.png"]
[faceimg file="朝日/ASA_F_4_0_15"]
[voice storage="data1/ボイス/v_hok0133.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……のぼせたところを助けてもらったということは……朝日に見苦しいものを見せてしまったということですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_06.png"]
[voice storage="data1/ボイス/v_hok0134.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「どうか忘れていただけますか。もしくは、朝日の胸一つに納めておいてください」
[p]
[voice storage="data11/ボイス/v_asa1644.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……分かりました。誰にも言いません」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
もし思い出していたら、ここで僕は北斗さんに……それは怖いから考えないでおこう。
[p]
[cm]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0407.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、まだ起きていますか？　北斗も部屋にいないようなのですが」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_0_01"]
[voice storage="data1/ボイス/v_hok0135.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「はっ……お嬢様、少々お待ち下さい。今扉を開けます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
[stopse channel="1"]
北斗さんは声を張って返事をして、瑞穂様を部屋に迎え入れる。その姿を見て、北斗さんは何も言わずに笑った。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0408.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「北斗……こんな夜分にどうしたの？　もしかして、あなたも朝日と……？」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_2_08.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_hok0136.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「申し訳ありません、どうしても外せない用事がありまして。私はこれにて失礼致します」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz0409.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……待って北斗、まだ話は……」
[p]
[cm]
[position layer=11 page=fore left=1600 top=560]
[image layer=11 page=fore storage="data2/画像/cutin/cut007.png"]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_07.png"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
瑞穂様が呼び止めるけれど、北斗さんは部屋を出ていってしまう。残された瑞穂様は、後ろ手に持っていた枕を僕に見せてくれた。
[p]
[position layer=11 page=fore left=640 top=0]
[image layer=11 page=fore storage="data2/画像/cutin/cut014.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0410.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい、取り込み中だった？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa1645.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫ですよ、北斗さんとの話は終わるところだったので」
[p]
[faceimg file="朝日/ASA_F_4_0_00"]
[voice storage="data1/ボイス/v_miz0411.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった。朝日が迷惑でなければだけど……また一緒に寝てもいい？」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa1646.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……そのために、こんなに遅くまで起きていてくれたんですか？」
[p]
[layopt layer=11 page=fore visible=false]
[faceimg file="朝日/ASA_F_4_0_00"]
[voice storage="data1/ボイス/v_miz0412.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それだけの価値があります。朝日の隣で寝ると、すごく落ち着くので」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_00.png"]
[voice storage="data1/ボイス/v_miz0413.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ひとりで寝られない、っていうことじゃないのよ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_5_1_11.png"]
そう言う瑞穂様を、僕は少なからず可愛いと感じていたけど……努めて表に出さないように心がけた。色んなことのありすぎる一日だったけど、無事に乗り切れた……今の心境なら、一緒に寝ても落ち着いていられるだろう。
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[playbgm storage="data1/音楽/bgm41.ogg" vol="100"]
瑞穂様が僕の布団に入ってきて、嬉しそうにしている。整った顔がすぐ近くに来ると、どうしても胸が早まってしまう……。
[p]
[voice storage="data1/ボイス/v_miz0414.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……心配していたの。プールの後、朝日の元気がなかったから」
[p]
[facehide]
[voice storage="data1/ボイス/v_miz0415.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも、嫌われていなくて良かった……私たち、まだ親友になったばかりだものね」
[p]
[voice storage="data11/ボイス/v_asa1647.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私が瑞穂を嫌うなんて、あるわけないです。私の事情で、心配をかけてしまいましたね」
[p]
[voice storage="data1/ボイス/v_miz0416.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日にそうやって呼んでもらうたびに、自分の名前が好きになる。不思議ね」けれど僕は、まだ心のなかでは『瑞穂様』と呼んでいる……他の人たちがいるとき、呼び捨てにしてしまわないように。ユルシュール様は特に身分の意識が強い。メイドの僕が瑞穂様を呼び捨てにしたら、親友という関係でも咎めるだろう。
[p]
[voice storage="data1/ボイス/v_miz0417.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私ね、みんなより帰省が遅いことを嬉しいと思っていたの。朝日と一緒にいられる時間が増えるから」
[p]
[voice storage="data1/ボイス/v_miz0418.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなふうに言ったら、みんなに悪いから……内緒にしておいてね」
[p]
[voice storage="data11/ボイス/v_asa1648.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。でも、みんながいなくて退屈ではないですか？」
[p]
[voice storage="data1/ボイス/v_miz0419.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「皆が居る時は皆と居る時の私。朝日といるときは、また違う私だから……そういうものでしょう？」
[p]
[voice storage="data1/ボイス/v_miz0420.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あなたと居る時間は、私にとって特別なのよ。ルナやユーシェ、湊と一緒にいる時も楽しいけれど」僕もまた、いけないことをしているという罪悪感よりも……彼女の笑顔を見て感じる嬉しさが勝っている。
[p]
[voice storage="data11/ボイス/v_asa1649.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も瑞穂と居ると楽しいです。今日のプールも、今こうしている間も」
[p]
[voice storage="data1/ボイス/v_miz0421.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……少し恥ずかしかったけど、いい思い出になったね。今度は私が、朝日を助ける番が来ないかな」もし水着が取れたら、その時点で本当のゲームオーバーだ……だから、僕は紐で結ぶ水着は着られない。
[p]
[voice storage="data11/ボイス/v_asa1650.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「初めてお会いした時、瑞穂は私を助けてくれた。今でも昨日のことのように覚えています」
[p]
[voice storage="data1/ボイス/v_miz0422.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日は私のこと、変な人だと思った？　急に友達になろうなんて言って」
[p]
[voice storage="data11/ボイス/v_asa1651.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないですよ。少し驚きましたけど……」
[p]
[voice storage="data11/ボイス/v_asa1652.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私、友達はそんなに多くないですから……嬉しかったです。必要としてもらえるって、素敵なことですね」
[p]
[voice storage="data1/ボイス/v_miz0423.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……本当に最初からそう思っていたの？　あんなにびっくりしていたのに」
[p]
[voice storage="data11/ボイス/v_asa1653.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それは……ええと。段々そう思うようになってきて……」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04c.png"]
[voice storage="data1/ボイス/v_miz0424.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「勇気を出して言って良かった。気持ちは、言わないと伝わらないから」
[p]
[voice storage="data11/ボイス/v_asa1654.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私もそれくらい勇気があれば、と思うことはあります」
[p]
[voice storage="data1/ボイス/v_miz0425.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日も何か、言いたくても言えないことがあったりするの？」
[p]
[voice storage="data11/ボイス/v_asa1655.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……言えないことですので、言えません」
[p]
[voice storage="data1/ボイス/v_miz0426.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんな意地悪を言って……私だけに教えて、秘密は絶対に守るから」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04b.png"]
[voice storage="data11/ボイス/v_asa1656.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ……それだけはダメです。申し訳ありません」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[voice storage="data1/ボイス/v_miz0427.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そこまで言うのなら、今のところは引き下がってあげる。でも、いつか必ず教えてね」
[p]
[voice storage="data11/ボイス/v_asa1657.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……そ、それはどうでしょう」
[p]
[voice storage="data1/ボイス/v_miz0428.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなに凄い秘密なの……？　でも、そうね。人には、触れてほしくない部分もあるもの……」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[voice storage="data1/ボイス/v_miz0429.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が話したいと思えるくらい、立派な人になりたいな……」
[p]
[voice storage="data11/ボイス/v_asa1658.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……私が未熟だからいけないんです。ですから……」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04d.png"]
話せる時まで待っていて欲しい……なんて言えない。迷う内に、瑞穂様は目を閉じていた。
[p]
[voice storage="data1/ボイス/v_miz0430.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……おやすみなさい……朝日」少し前から眠気を我慢していたのか、その目が開くことはない。美しい寝顔を見せて、瑞穂様は寝息を立て始める。
[p]
[voice storage="data1/ボイス/v_miz0431.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……すぅ……すぅ……」
[p]
[voice storage="data11/ボイス/v_asa1659.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おやすみなさい、瑞穂」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
ずっと見続けていたいという気持ちを押さえて、僕は上を向いて目を閉じる。僕の秘密を知りたい……その彼女の想いに答えれば、きっと傷つけることになる。ここからは、もう距離を縮めることは出来ないけれど。僕は今のまま、瑞穂様の傍に居られればいい……そう、密かに誓った。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H08_03A.ks" target="*MAIN"]
