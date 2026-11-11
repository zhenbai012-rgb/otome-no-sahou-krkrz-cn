; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ピリシュール\"|\"１１月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_01B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_11月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
十一月……。カレンダーを見てさすがに危機を覚えた。この日数はいけない。ユーシェが今日中にデザインをあげたとしても、いち、にぃ……一ヵ月半ちょい。服のデザインにもよるけど、ドレスくらいの大物だったらわりとデッドライン。今回に限っては「最優秀賞を取れると確信できるものを作らなければ参加する意味がない！」を目標にしてきた。だからデザインは全てユーシェに任せて、どんなに残り日数で焦りを覚えても口を出さないできた。だけどさすがにこうなってくると……。しかもこちらの人数は、僕、ユーシェ、サーシャさんの三人。ルナ様の製作をした時よりも圧倒的に人数が少ない。しかもサーシャさんはあくまで「お手伝い」を表明してるし。うう……。急かしたくなかったけど、今日の内にユーシェと話してみようかなあ。でも厳しくできるか心配だ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4044.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、朝になりました。そろそろお目覚めの時間です」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おはよう。もう起きて着替えも済んでいるから安心していい。もう少ししたら朝食に向かう」
[p]
[faceimg file="ルナ/LUN_F_0_0_01"]
[voice storage="data11/ボイス/v_asa4045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、かしこまりました」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun5163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん……あ、いや待て」
[p]
[faceimg file="ルナ/LUN_F_0_0_02"]
途中から呼びとめはじめたルナ様の声を聞いて、僕はこの場から去ろうとする足を止めた。
[p]
[voice storage="data1/ボイス/v_lun5164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。今朝は二人で食事をしないか」
[p]
[faceimg file="ルナ/LUN_F_0_0_00"]
[voice storage="data11/ボイス/v_asa4046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_lun5165.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日と二人で食べたくなった。部屋で待っているから、朝食を私の分と君の分を用意して持ってきて欲しい」
[p]
[faceimg file="ルナ/LUN_F_0_0_01"]
[voice storage="data11/ボイス/v_asa4047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様がそう仰るのであれば従います」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
なんだろう？　この時期にってことはユーシェの衣装絡みかな。ルナ様も心配してくれてるんだ。口ではユーシェをコテンパンにすると言っていたけど、僕の主人は優しいなと思った。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun5166.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日と部屋で二人きりの食事というのは初めてだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa4048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お誘いいただきありがとうございます」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_lun5167.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お誘いというか、話があるから呼んだだけだ。昨日、君たちはまた夜にデザイン画を描いていただろう。その間に私の衣装が完成した」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa4049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_lun5168.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「屋敷へ持ってきて、アトリエで作業をしていたんだ。私たち三人と、七愛と北斗でささやかな打ちあげもした」
[p]
[voice storage="data1/ボイス/v_lun5169.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君たちも誘おうかと思ったが、さすがにこの状況では嫌味にしか聞こえないだろう。先週あたりからユーシェもピリピリし始めたし、君にだけ伝えておく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data11/ボイス/v_asa4050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おめでとうございます……」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5170.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「思えば君の型紙なしでは、あれほど綺麗なシルエットで完成はしなかった。礼を述べておく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data11/ボイス/v_asa4051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、ルナ様のデザインあってこそです。私の力は微々たるものです」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
そうか……ルナ様の衣装、完成したんだ。ルナ様から任されて、新しい道だと思って懸命にやって……僕にとっても思い出深い衣装だ。最後まで完成した姿をぜひこの目で見たいと思う。そんな風に思いを馳せている僕をルナ様は愛しそうな目で見つめていた。だけどその視線に気付いた瞬間、衣装製作が遅れていたときに僕を叱りつけた厳しい目になって――
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun5171.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでユーシェの衣装はどうなってる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
気にしていたことを聞いてきた。
[p]
[voice storage="data11/ボイス/v_asa4052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだデザインが仕上がっていません……」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_lun5172.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日から十一月だ。どんなデザインになるのかは知らないが、いい加減製作が間に合わない段階じゃないのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
はい。仰るとおりです。僕も自分の部屋で同じことを考えました。そして僕とルナ様、二人の考えが合致するということは、認識が正しいということだ。みんなも同じことを考えているかもしれない……時間に迫られているユーシェを除いて。
[p]
[voice storage="data1/ボイス/v_lun5173.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こう言ってはなんだが、デザインを描く側は自分の気に入ったものができない間は、縫製の手間ならなんとでもなると思って、ずっと時間を引きのばしてしまうんじゃないかと思う」想像する側と形にする側の常だ。ユーシェは理想を追わなくちゃいけないけど、僕は現実を見なくちゃいけない。僕まで一緒に夢を追ったら、そこには何も生まれない可能性すらある。
[p]
[voice storage="data1/ボイス/v_lun5174.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「縫製にしても、私が手伝わないのは二人ともわかっているだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun5175.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊や瑞穂は頼まれれば手伝いはするだろうが、それでは最初の条件は達成できなかったことになる。君たちが悔やむことになるんじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa4053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[faceimg file="朝日/ASA_F_0_0_13"]
[voice storage="data1/ボイス/v_lun5176.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「多少厳しいことを言っても、君がユーシェを監督してあげるべきだと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data11/ボイス/v_asa4054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。自分だけでは決めかねておりましたが、今日の間に時間を見計らってユルシュール様と話すことにいたします」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5177.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「デザイナーを目指すのかパタンナーを目指すのかは知らないが、君は基本的に優しすぎる。時には嫌われることも辞さないほどの厳しさを持たなければ良い作品はできないぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun5178.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これだけ遅れているからにはそのつもりでやっているんだろうが、中途半端なものを出すくらいなら舞台には出ない方がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_lun5179.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最悪、今回は諦めるという選択肢も現実味を帯びてくると覚えておけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa4055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
同い年で服飾を学んでる時間は僕の方が長いはずなのに、ひとの上に立ってるひとの言葉は説得力が違うなと思った。
[p]
[voice storage="data1/ボイス/v_lun5180.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、それとわかっているだろうが、私が君にこんなことを言ったのはユーシェに話すなよ。これはあくまでユーシェとは関係ないところで交わされた私と君の雑談だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa4056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
そしてユーシェへの気遣いも忘れない。ルナ様が優しいのはわかっていたけど、もしかしてこのひとは、僕の思ってた以上に親切で友達想いのひとなんじゃないのかな。
[p]
[voice storage="data11/ボイス/v_asa4057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。ユルシュール様もデザインだけはひとの手を借りず頑張っているようですから、最後まで自力で仕上げることを私も望みます」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
ふう。これで間に合わなかったら「僕はなんの為にいたの？」って自分でも思う。ユーシェに頑張ってもらわないと。いつ話そうかな……機会があるといいけど。ん？少し考え事をしていたら、ルナ様が僕のことをじっと見つめていた。
[p]
[voice storage="data11/ボイス/v_asa4058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんでしょう？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5181.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、いや。私の前ではユーシェを普段通りに呼んでもいいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data11/ボイス/v_asa4059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
そっか、ルナ様は僕たちが付きあってることを知ってた。でも人前では様付けが慣れてるから、なんだか今さら普段通りには呼びにくい。
[p]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun5182.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そ、そういえばだな」
[p]
[voice storage="data11/ボイス/v_asa4060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_lun5183.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いやその……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
なんだろう？　こんなにはっきりしないルナ様は初めてかもしれない。僕相手にルナ様が口ごもることってなんだろう？
[p]
[voice storage="data1/ボイス/v_lun5184.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ええとだな……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data1/ボイス/v_lun5185.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、君とユーシェは付きあってるじゃないか……付きあってるんだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa4061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5186.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ということは二人で出かけたり、手を握ったり……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data1/ボイス/v_lun5187.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やはりキ、キスとかはしたりするのか――んんッ！」
[p]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_s_0_0_11.png"]
[voice storage="data11/ボイス/v_asa4062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
キス程度でこれだけ動揺してるルナ様に「未遂ですけど初体験の寸前までいきました」なんて言ったらどんなことになるんだろう。
[p]
[voice storage="data11/ボイス/v_asa4063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様もわりと恋愛に興味がおありなんですね」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_lun5188.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分の恋愛には全くないんだが。私も年頃の乙女だからな、どんなことをするのか興味はある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
同じ質問をユーシェに聞いたりもするのかな……その場合彼女はどう答えるんだろう。ルナ様より先に進んで得意がるのかな。それとも女同士だから、あまり多くのことは話せないのかな？放課後にファーストフードの店にでも入って、恋愛話をしてるルナ様とユーシェの姿が想像できない……そういう普通に女学生してる二人も見てみたいと思うんだけどな。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se217.ogg" channel="1"]
[fx kind="effect" file="effect/effect01" motion="振動" value1="5" value2="5" shake="1" shake="1"]
[voice storage="data1/ボイス/v_y013014.ogg"]
[font color="#99ccff"]女生徒Ａ[/font][r]「あっ、申し訳ありません」
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
[voice storage="data1/ボイス/v_ufj4007.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「気を付けていただけます？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_y013015.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「も、申し訳ありません。前を見ずに歩いていました」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_sbj3156.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、よくなくてよ？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4008.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……そうでしたか。こちらこそ言いすぎました、許していただきたいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data11/ボイス/v_asa4064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_04.png"]
[voice storage="data1/ボイス/v_min3436.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっほろユーシェ、休憩だよーん。息抜きでもどうだい？」
[p]
[voice storage="data1/ボイス/v_ufj4009.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、ごめんなさい。いまとても忙しいんです」
[p]
[voice storage="data1/ボイス/v_min3437.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ジュースだけでも買ってきてあげよっか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4010.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ大丈夫です……あの、ごめんなさい。本当に一分でも惜しいんです。集中させていただけません？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_min3438.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うんごめん。ちょっと空気読めなかった。がんばってね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_sbj3157.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ごめんなさいねえ、湊さま」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_03"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_min3439.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは、怒られちったい」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa4065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
だいぶ気が立ってる。やっぱりユーシェも時間がないとわかってるみたいだ。それでも僕と二人のときは普段通りのユーシェだからそこまで心配してなかった。改めて見るとメンタル面がボロボロだ。そういうところも僕が支えてあげたかったのに、苛立たせたくないと思って、ついその話題を避けてきてしまった。
[p]
[voice storage="data1/ボイス/v_miz3364.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちょっとわかるなあ」
[p]
[position layer=4 page=fore left=$c_right top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa4066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_miz3365.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も『きもの創造コンクール』の締め切り間近は今のユーシェみたいだった。すごくピリピリしてて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min3440.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ええー！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_07.png"]
[voice storage="data11/ボイス/v_asa4067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様が？　想像できません」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_miz3366.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「せっかく心配してくれる周りのひとたちの誰からも話しかけられたくなくなって、きもののデザインを考えること以外に使う時間が本当に煩わしくて。夕食を食べる時間さえもったいないと思ってた」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_01.png"]
[voice storage="data1/ボイス/v_min3441.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは嘘だあ、私たちを驚かせようとして。機嫌悪い瑞穂なんて存在するわけないよ、都市伝説だよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_04.png"]
[voice storage="data1/ボイス/v_miz3367.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「北斗にも八つ当たりしちゃったよね？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_02.png"]
[voice storage="data1/ボイス/v_hok3059.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「はい。あまりに遅くまで起きているので、そろそろお休みくださいとお願いしたら、こんな焦るばかりの気持ちのままで寝られるわけがないとお叱りを受けました」
[p]
[faceimg file="北斗/HOK_F_0_0_00"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_min3442.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あばばば瑞穂でもそんなこと言うんだ……都市伝説は事実だったんだ。怖いよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun5189.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいことじゃないか。本来、製作中はそのくらい神経を尖らせていて当然なんだ。無論、全てが終われば迷惑を掛けた相手へのフォローは必須だな」嘘です。ルナ様がフォローなどされるとは思えません。
[p]
[position layer=3 page=fore left=240 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[position layer=4 page=fore left=1040 top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_02.png"]
[voice storage="data1/ボイス/v_lun5190.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はそういうヒリついた空気を求めてこの学校へ入ったのに、みんなのんびりと暮らしてばかりだ。一年に一度は、クラス全員が殺気立っている日があってもいいくらいだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_08.png"]
[voice storage="data1/ボイス/v_min3443.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やだよそんなの、楽しくやろうよ。平和が一番。ラブ＆ピース、イェイ！」
[p]
[voice storage="data1/ボイス/v_miz3368.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、基本は仲良くできるのが一番だもんね。この苦しい時期を超えたら、みんなでユーシェを労ってあげよう？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
このままじゃユーシェの人間関係に多くのひびが入ったり、最悪嫌われてしまう……と思ってたけど、この三人に関しては全く問題ないみたいだ。良い友人がいてよかったね、ユーシェ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/asa03b.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
とはいえ、あの三人は特別ユーシェに対して優しいだけで。
[p]
[voice storage="data1/ボイス/v_y013016.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「なんなんですか、あのスイス人！　ただのお笑いキャラかと思っていたら、プリプリカリカリ……何をそんなに切羽詰ってるのか知らないけど、あの髪の毛掴んでまっすぐに伸ばしてやりたい！」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data1/ボイス/v_y023012.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「桜小路さんの取り巻きじゃなければ、あんな女ハブよハブ！　無駄に大きな胸して、白人だからって何なんですかあれ？　針でつついて割ってやろうかしら！」ああ……やっぱりこうなってしまった。恋人の悪口は聞きたくなかった。だけど多分にユーシェが苛立っていることが原因だから、いま表にいる彼女たちを一方的に責めるわけにもいかない。要はデザインが完成すればいいんだけど……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa4068.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data1/ボイス/v_ufj4011.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日。なんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
ユーシェは僕に対してだけは機嫌の悪そうな素振りを見せなかった。愛情を感じられるのは嬉しいけど、恋人ばかり優先になってしまうのもちょっと困る。これって贅沢な悩みなのかな？
[p]
[voice storage="data1/ボイス/v_ufj4012.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa4069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ごめんなさい。今日の昼食ですが、製作についての話し合いをしたいとお願いし、皆様と別行動にしていただきました。私と一緒にサロンへ来ていただいてもよろしいですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_07"]
[voice storage="data1/ボイス/v_ufj4013.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日とですか？　ええ、そんな誘いならもちろんご一緒します。嬉しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
本当、こうしてると天使そのものの笑顔なんだけどな。もちろん僕だってユーシェと二人きりになれる時間は嬉しい。だけど今はルナ様が言っていた通り、厳しく接しないといけない時だ。本当、その役目が自分には向いていないとよくわかる。好きなひとの為、と自分に何度も言いきかせた。大丈夫、ユーシェは僕を嫌いになったりはしない。愛だろ、愛っ！
[p]
[playse storage="data5/効果音/se001.ogg" channel="1" loop="2"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_sbj3158.ogg"]
[font color="#99ccff"]サーシャ[/font][r]「んー……んふん？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj4014.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ？　どうしたんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
サロンへ入ってユーシェと向かいあってみたものの、何故かサーシャさんは廊下に立っているままだった。
[p]
[voice storage="data1/ボイス/v_sbj3159.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「んー……男の子の顔になってる子がいるじゃない？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_03"]
[voice storage="data1/ボイス/v_ufj4015.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日のことです？」
[p]
[voice storage="data1/ボイス/v_sbj3160.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ええ。せっかくいい顔してるのに、逃げ道を用意しちゃうのもよくないなって思うのよ」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_00"]
[voice storage="data1/ボイス/v_sbj3161.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「かと言って逃げ道を塞いじゃうのもよくないのよね。だから私は外で待ってるわぁん」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_03"]
[voice storage="data1/ボイス/v_ufj4016.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言っている意味がよくわかりませんね……朝日はわかります？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa4070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、なんとなくは」
[p]
[faceimg file="朝日/ASA_F_0_0_02"]
ユーシェがサーシャさんに甘えないよう、自分の存在をこの場から消した。だけどユーシェが落ちこんでしまった時に何の支えもなかったら、それこそ追いつめられてしまうかもしれない。サーシャさんは僕が何を話そうと、その後カバーできるだけの環境を整えてくれたんだ。
[p]
[voice storage="data1/ボイス/v_ufj4017.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、もしかして……気を利かせたつもりなんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
何も知らないユーシェはユーシェで、とてもポジティブな勘違いをしていた。
[p]
[voice storage="data1/ボイス/v_ufj4018.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「別にここで二人きりになりたいとまでは……あ、でも、学院でこういう機会は滅多にないかもしれません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4019.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですね、ここなら遊星さんと呼べます。遊星さんに甘えられるなら嬉しいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_ufj4020.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「学校でなんて照れてしまいますけど、このくらい大胆なこともたまにはいいかもしれません。どう思います？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_09.png"]
ユーシェは僕と二人きりになれたことが心から嬉しいみたいで、ほっとした安らぎの顔を見せていた。この安心しきった顔を曇らせないといけないなんて想像するだけで辛い。本当は抱きしめてあげたい。僕に自分は弱い人間だと打ちあけてくれた恋人に、どこまでも甘えさせてあげたい。でもそれ以上に、栄光の舞台に立つという目的を見失わせたくない！攻撃的にならないように。甘えられる余地を残さないように。ごくんと唾を呑みこんで、笑顔と真顔の中間を意識しながらユーシェの目をまっすぐに見た。
[p]
[voice storage="data1/ボイス/v_ufj4021.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data11/ボイス/v_yuu0983.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ。今日から十一月なんだ」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[stopbgm]
[voice storage="data11/ボイス/v_yuu0984.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「フィリコレまで一ヵ月半しかないけど、このままじゃ衣装が完成しないよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_07.png"]
[faceimg file="朝日/ASA_F_0_0_09"]
僕の言葉に、ユーシェはその蒼い瞳を丸く大きく見開いた。
[p]
[voice storage="data11/ボイス/v_yuu0985.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これまでのことは良いデザインができるまでの過程だったと捉えよう」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data11/ボイス/v_yuu0986.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「どうすればいいかをここで考えよう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[faceimg file="朝日/ASA_F_0_0_09"]
自分自身わかっていて、苛立って、何度も自問自答したはずのユーシェが、僕を怒鳴ることも考えられた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
だけどユーシェは、長い睫毛を伏せ目がちにして、自らの非を認めた憂いのある表情を浮かべていた。
[p]
[voice storage="data1/ボイス/v_ufj4022.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ごめんなさい」
[p]
[voice storage="data1/ボイス/v_ufj4023.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「自分でも、どうしていいかわからないんです。寝て覚めて日付を見る度に、遊星さんを待たせていることを思いだして、最近は朝がいつも苦しいです」
[p]
[voice storage="data1/ボイス/v_ufj4024.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だけど最初からルナに敵う実力がないのか、それともこの先に私が彼女と同等以上のデザインを生みだせるのか、それすらもわからないんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data11/ボイス/v_yuu0987.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「デザインは良くなってる」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu0988.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「昨日見せてもらったデザイン画も衣装にすればきっと綺麗だと思う。でも」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4025.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。わかっています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
ルナ様には敵わない。
[p]
[voice storage="data1/ボイス/v_ufj4026.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……私も、十一月になった今日が選択の日だと思っていました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data11/ボイス/v_yuu0989.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4027.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「敵わないのがわかっているデザインで衣装を作り駄目元で挑むのか、それともいっそ諦めてしまうのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj4028.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私がデザインを生みだせない以上、そのどちらかを選ぶしかないのはわかっていたんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_ufj4029.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「敗北を認めるしかない怖さで苛立ち、脅えを隠すために遊星さんに甘えて……そうして誤魔化してきても、時間が限界だということはわかっていたんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0990.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ……」
[p]
[faceimg file="朝日/ASA_F_0_0_12"]
これがたとえば縫製の技術を見せるデザインで挑んだり、ギミックのある服を作り、インパクトで勝負する方法も考えられる。だけどルナ様の衣装を作ったのは僕なんだ。それも時間のある時期に丁寧に作った。同じ人間が作るんじゃ、それを勝負の肝にすることはできない。ギミックにしても、今から考えたものじゃ子どものお遊び程度になってしまう。ひとの意表を衝くということは、緻密な計算と技術の検証が必要だ。
[p]
[voice storage="data1/ボイス/v_ufj4030.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「相手が大きすぎるんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_ufj4031.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それでもここまで諦めずにきたのは、遊星さんと良い衣装を作りたいからです。共に二人で喜びあいたかったからです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj4032.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「一度だけルナに挑めるかもしれないと思ったあのデザインが、また生みだせるのではないかと思ってしまったからです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
結局は投票で選ばれず、使われなかったあのデザイン……。だけど確かにあの時はルナ様に匹敵する衣装のイメージができた。実際、僕だってどうしても一票入れたくて、それが原因でユーシェから怒られたほどだった。それならやっぱりユーシェに才能がないわけじゃない。でもそこに拘りつづければ、今のユーシェと考えが全く変わらないことになる……。
[p]
[voice storage="data11/ボイス/v_yuu0991.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それなら……諦めてしまうくらいなら」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_ufj4033.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0992.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「みんなを頼ってみたらどうかな」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
ユーシェの目が再び丸くなった。だけどまたすぐに悲しげに伏せっていく。
[p]
[voice storage="data11/ボイス/v_yuu0993.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「本当に、あと一歩だと思うんだ。何かアドバイスを求めることで、僕たちにはなかった発想が生まれるかもしれない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data11/ボイス/v_yuu0994.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「諦めるくらいなら、プライドは捨てて頼りになるみんなに聞いてみようよ。ルナ様は駄目でも、湊や瑞穂様が……」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_ufj4034.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも衣装製作に参加してもらうことになるのですよね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
ユーシェは辛そうな声で僕に尋ねた。きっと彼女自身、悩みに悩んだことだったのかもしれない。
[p]
[voice storage="data1/ボイス/v_ufj4035.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言葉でも技術でも、製作に参加していただくことには変わりがないでしょう？　ルナの出した条件は『自分たちの人員は割かない』というものです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj4036.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「プライドはいりません。ここまで来て格好を付けようとも思いません。茨の道で傷付くのも、泥水の中を泳ぐのも、最後に栄光の舞台へ立てるのなら覚悟ができるつもりです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_ufj4037.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもその栄光にひと欠片の傷が付いてしまうのなら、私たちが勝負を挑む意味はあるんですか？　美しい衣装が作りたいだけなら、十二月のショーに拘る必要がないでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_0_06.png"]
[playse storage="data5/効果音/se122.ogg" channel="1"]
僕が厳しくできたのはここまでだった。か細いユーシェの体を強く抱きしめる。
[p]
[voice storage="data1/ボイス/v_ufj4038.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんと勝利の喜びを分かちあうことが、私にとっては最優秀賞よりも大切なことなんです」
[p]
[voice storage="data1/ボイス/v_ufj4039.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もしそこに後ろめたさが少しでもあれば、何の意味もないことなんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_06.png"]
[voice storage="data1/ボイス/v_ufj4040.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「せめて最初の条件が違っていれば……いいえ、いまそれを言っても仕方がないのもわかっているんです……」こんなぼろぼろの精神状態で、それでも毎晩挫けずに、これまでと劣らないデザインを生みだし続けてきたユーシェの辛さと苦悩を知った。
[p]
[stopse channel="1"]
それでも諦めきれない僕は、彼女を戦いの場へ突きだすという選択を取った。
[p]
[voice storage="data11/ボイス/v_yuu0995.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェが今日を選択の日と考えていたなら」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
もし最後の夜にユーシェの中へ神が降りてきてくれれば、全てが祝福に変わるかもしれない。
[p]
[voice storage="data11/ボイス/v_yuu0996.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まだ今日の夜があるよ。頑張ってみよう」
[p]
[faceimg file="朝日/ASA_F_0_0_07"]
[voice storage="data1/ボイス/v_ufj4041.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
恋人を神頼みで戦いに赴かせる。僕はなんて酷い男なんだろう。
[p]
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
[jump storage="scenario/本編/U11_01B.ks" target="*MAIN"]
