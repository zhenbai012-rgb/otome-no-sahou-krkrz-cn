; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"愛されるために生まれた少女\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U12_02D.ks" target="*MAIN"]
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
[position layer=0 page=back left=360 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data11/ボイス/v_asa4136.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「最高だよ！」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa4137.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ですよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
言いなおした。思わず普段通りの声が出てしまったからだ。
[p]
[voice storage="data1/ボイス/v_ufj4253.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「当然ですわっ……この程度、問題ありませんわっ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_09.png"]
「ですわ」になってる。この時点で、相当がんばったんだなとわかる。今はまだ心臓の動きが速くてへとへとなんだね。お疲れ様。控え室は出番を終えて喜んだり、笑いあったり、ユーシェのように疲れて休んでるひとがいたり、わりと女子校に夢を持っている男性には見せられない混沌（カオス）な状態になっていた。その中でもユーシェは……たったいま、純白の天使のように舞台を歩いていた女の子には、とても見えないだろうなあ。歩きやすいよう、動きやすいように、その飾りつけや壊れやすいパーツをサーシャさんと外していく。ユーシェはぐったりと椅子に寄りかかりながら渡されたペットボトルの水を飲んでいた。スイス製のやつだ。
[p]
[voice storage="data1/ボイス/v_ufj4254.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふうっ、全く……この、程度っ。この、わた、私にかかればっ……なん、な、なんてこと、ありませんわねっ！」ガクガクだ。
[p]
[voice storage="data11/ボイス/v_asa4138.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェって、人前で歓声を受けるのは慣れてるのかと思ってた。地元では優秀な生徒だったみたいだし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4255.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その言い方だと、私がこの程度でっ……こたえているかのような、言い方ですわねっ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
うん。ガクガクだからね。
[p]
[voice storage="data1/ボイス/v_ufj4256.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、まあ私は全然こたえていませんけど……モデルを務めたのは初めてです。ああいうものなのかと思いました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_09.png"]
あ、直ってきた。
[p]
[voice storage="data1/ボイス/v_ufj4257.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「後でビデオを観て研究し直しますけど、次があればもっと上手にできるはずです。誰でも一回目が慣れないのは仕方ありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
[voice storage="data1/ボイス/v_ufj4258.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……ほんの少しは緊張しましたし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_12.png"]
[voice storage="data11/ボイス/v_asa4139.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、緊張しぃって感じじゃないよね、ユーシェは。でもちょっとプレッシャーみたいなものはあったのかも」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa4140.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「観客に対する緊張じゃなくて、今まで頑張ってきた分の思いとかそういう、思い入れっていうの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4259.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんなセンチな気持ちになった覚えはありません。ま、仮に、ほんのちょっとはあったとしても……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_00.png"]
ユーシェがちょいちょいと僕を手招きするので、なんだろうと顔を近付けた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_6_0_00.png"]
[voice storage="data1/ボイス/v_ufj4260.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ここじゃ言えませんから、後でお屋敷で話しましょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_6_0_08.png"]
[voice storage="data11/ボイス/v_asa4141.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
どんなにカッコ付けてたくさんの男性を魅了してきても、やっぱりユーシェは甘えたがりの恋人だった。
[p]
[voice storage="data1/ボイス/v_lun5261.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ……うわっ、なんだこの子。ぐったりしてる」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj4261.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「してません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_6_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
さすがユーシェ。ルナ様にはだいぶ本音を見せてると言っても、引きしめるところは引きしめるらしい。一瞬だ。
[p]
[voice storage="data1/ボイス/v_lun5262.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まずはおめでとう。中々の歓声だったな」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4262.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そちらこそ。素晴らしい盛りあがりでした。私がいなければ一番だったと思います」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_00.png"]
[voice storage="data1/ボイス/v_lun5263.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういえばユーシェは、卑猥な足を見せて歓声を得ることにだけは成功していたな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4263.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「違います！　あれはそういうポージングをしただけです！　そもそも卑猥じゃありません！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_05.png"]
[voice storage="data1/ボイス/v_lun5264.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いやいやあの足のお陰で歓声だけは一番だったかもしれない。まあその一瞬だけで、終始盛りあがっていたのは私の衣装だが」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4264.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、前座としては良い出来でした。舞台を温めておくということをよく知っていますね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
他の休んでいる生徒さんたちが、本気で心配した目をしながら僕たちを見ていた。はい、ごめんなさい。僕たちのクラスだとこれは日常です。
[p]
[voice storage="data1/ボイス/v_lun5265.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「全くひとが労いにきてやれば……君はショーの後でも変わらないな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4265.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「労いにきたなら最初から言えばいいんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_01.png"]
[voice storage="data11/ボイス/v_asa4142.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は最初から言ってました。おめでとうございます、って。先に絡んだのはユルシュール様です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4266.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……あなたは所詮、ルナのメイドですね。信用できません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
[voice storage="data1/ボイス/v_ufj4267.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……もっとも、もうすぐ私の物になっていただきますけど？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_00.png"]
ユーシェはまだ自信を崩さなかった。「最優秀賞を取れば朝日はくれてやる」。その言葉をルナ様に突きつける。
[p]
[voice storage="data1/ボイス/v_lun5266.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……最優秀賞は私だ。それは譲らない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
ルナ様は動じなかった。ふうと小さな息を吐く。だけどその後に、彼女にしては珍しい、からりとした笑顔を浮かべた。
[p]
[voice storage="data1/ボイス/v_lun5267.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最優秀賞は私だ。だがユーシェ、楽しかった。久しぶりに全力で遊んだ気がした」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4268.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊びではありません。こっちは真剣なんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_05.png"]
[voice storage="data1/ボイス/v_lun5268.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私だって真剣だ。だがなかなか真剣をぶつけ合う相手もいないからな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_lun5269.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君というライバルを持って、私は幸せ者だ。今だから話すが、君がスイスから留学して来ると言ってくれた時、共に服飾を学ぶ相手として、これほど頼もしいひとはいないと思ったよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4269.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ん……なんです？　まるで私がこれから死ぬみたいに最後の挨拶を……それともルナが死ぬんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
[voice storage="data1/ボイス/v_lun5270.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「違う、少し浸りたくなった。そんなシリアスな気持ちになるくらい感動しているし、ユーシェの衣装は素晴らしかった」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4270.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうなんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_01.png"]
[voice storage="data1/ボイス/v_lun5271.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。やはり私の先輩だな。競い甲斐のある相手だ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
ルナ様に賞賛されて、今のユーシェはどういう気持ちなんだろう。きっと複雑な心境なんだろうな。自分では相手を上の位置へ置いていたのに、相手は対等に扱ってくれていたんだから。
[p]
[voice storage="data1/ボイス/v_lun5272.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これからもお互い、より良い衣装を作っていこう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4271.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「当然です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_00.png"]
ユーシェはそのまま数秒黙った。これ以上は話すこともないと思ったのか、ルナ様は瑞穂様のもとへ戻りかけた。
[p]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_01.png"]
[voice storage="data1/ボイス/v_ufj4272.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あの。ルナ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
[voice storage="data1/ボイス/v_lun5273.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
振りかえりかけたルナ様は、引きとめる声に足を止めた。だけどその声を掛けた相手は、目線を逸らしている。
[p]
[voice storage="data1/ボイス/v_ufj4273.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「昔、あなたが見せてくれた……デザイン画ですけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_06.png"]
[voice storage="data1/ボイス/v_lun5274.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああ、ものすごく懐かしいな。どうしていまその話を？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4274.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ちょっと思いだしたんです。ちょっと思いだしただけなんですけど……教師たちにとても評判が良かったなと思ったんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_05.png"]
ルナ様は自分のデザイン画がスイスの学校の教師に見せられたと聞いたのは初めてのはずだ。だけど彼女は少し驚いた顔を見せただけだった。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4275.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「彼らは間違ってなかったんですね。成長したルナは、今では幾つもの優れたデザインを生みだせる実力を身に付けたのですから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_08.png"]
[voice storage="data1/ボイス/v_lun5275.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、そうか。懐かしいな……少し気恥ずかしい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
この話は、ユーシェがルナ様に対して劣等感を持ちはじめたきっかけだった。それを打ちあけられたいま、ユーシェもルナ様に対して、少しだけ対等に近付けたのかもしれない。
[p]
[voice storage="data1/ボイス/v_lun5276.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。気恥ずかしいが、見てもらったものが誉められると嬉しいものだな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_lun5277.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。さてこれから結果発表だ。準備ができ次第、瑞穂は先に向かわせる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4276.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、私もすぐに舞台へ向かいます」照れくさがっていたユーシェも、ルナ様に爽やかな笑顔を向けていた。
[p]
[layopt layer=3 page=fore visible=false]
元から仲は良かったけど、この二人の友情は、これからはもっと深くなりそうな気がする。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
ユーシェを取りまく全てが正の方向へ進んでいく。
[p]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
この舞台へ立つまでに色んなことがあったけど、無理をしてでも参加できて良かった。あとは結果発表だ。ここまで来たらユーシェに勝たせてあげたい。僕の中で最も輝いていたのは間違いなくユーシェで、僕にとってはその事実だけが絶対だ。だとしても、やっぱり彼女には、多くのひとからの栄光と賞賛が贈られてほしいと思った。
[p]
[cm]
[stopbgm]
[position layer=0 page=back left=640 top=540]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
[layopt layer=2 page=fore visible=false]
舞台の上には、今日の参加者たちが各々の衣装を着て一列に並んでいた。
[p]
[playbgm storage="data1/音楽/bgm54.ogg"]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
彼女たちの前に立ったのは、世界的デザイナーでもある大蔵衣遠。今回は厳粛な場でないせいか、女生徒からの声援も多かった。観客の期待も高まっている。
[p]
[voice storage="data1/ボイス/v_aeo3325.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「生徒諸君、今日は中々楽しめた――正直に言えば、最初は期待をしていなかった」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3326.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが、中には目を見張るべき作品があった！　このような作品が今後も生まれ！　才能ある人材が、世に出やすい環境が作られることを願う――さて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
兄がマイクを掴んだ。発表をするつもりだ。
[p]
[voice storage="data1/ボイス/v_aeo3327.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今回は来場者からの票と、我々審査員の票を集計し、独自な計算法で総合点を決めた。無論、我々審査員の点数が高いものの、そこは了承していただきたい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3328.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「得票数が一位と二位の作品は僅差であり、その作品は並んでいたこともあり、非常に鬼気迫る対決に見えたと俺は思う。実際に観ていた者はみな同じ気持ちだろう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3329.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その票数は最後まで並んでいたため、俺の一票が決着をつけた」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
あ……。
[p]
[stopbgm]
[playse storage="data5/効果音/se134.ogg" channel="1"]
それは駄目だ。兄がどちらに投票するか、僕はすでに知ってしまっている。やはりいざ現実となると怖いもので、憧れた三年間の学院生活が音を立てて崩れていく。
[p]
[voice storage="data1/ボイス/v_aeo3330.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フィリア・クリスマス・コレクション、初年度に選ばれた最優秀作品は――」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
兄の手が上がった。まっすぐに立てた手を、雷のように振りおろす。
[p]
[voice storage="data1/ボイス/v_aeo3331.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ユルシュール＝フルール＝ジャンメール！　おまえの作品だ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[playbgm storage="data1/音楽/bgm54.ogg"]
[playse storage="data5/効果音/se204.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4277.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ……」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
本人も兄の票が決着と聞いて、覚悟はしていたらしい。状況が理解できていない顔だった。
[p]
[voice storage="data1/ボイス/v_ufj4278.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ……え？」
[p]
[voice storage="data1/ボイス/v_aeo3332.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「何をしている、おまえの勝利だ。早く賞状を取りに来い」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj4279.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
あの大胆なウォーキングをしたモデルとは思えない足取りで、ユーシェが静かに壇上を歩んでいく。やがて兄の前に立つと、目の前に差しだされた賞状を見て目をぱちくりとさせた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
[voice storage="data1/ボイス/v_aeo3333.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうした。受けとれ。何ら恥じることはない。おまえは勝者だ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3334.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「才能ある人間には勝利する権利がある。おまえはその才能で栄光を勝ちとった。これは誰もが認める結果だ。許されない勝利ではない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3335.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「誇れ！　素晴らしい服だった！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[playse storage="data5/効果音/se204.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4280.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あっ……」
[p]
[cm]
[layopt layer=0 page=back visible=false]
[position layer=2 page=fore left=0 top=1700]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_04.png"]
[stopbgm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/ev/ufj10a.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj4281.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう……ございます」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
ユーシェは強がれなかった。こんな大事な場面で、多くのひとの目の前で、隠していた本音を曝けだしてしまった。泣き虫で甘えたがりな僕の彼女は、いまとても素直な少女の顔を見せていた。
[p]
[layopt layer=0 page=back visible=false]
[voice storage="data1/ボイス/v_ufj4282.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう、ございます……光栄、ですっ」嫌悪していた兄の前で泣くことは悔しいだろうと思う。他にもルナ様や湊、瑞穂様も、まだその涙を見せてないひとの前で拭っても拭っても溢れてくる大粒の涙をこぼしている。本当は余裕を見せたいはずなのに。それでも全てのひとへの感謝が止まらず、ユーシェは顔を手で覆う。
[p]
[voice storage="data1/ボイス/v_ufj4283.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うぐっ、くっ……申し訳、ありませんっ……少々、お待ちください」
[p]
[voice storage="data1/ボイス/v_aeo3336.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ちっ、おまえは才能があるものの、精神的に成長するべきだ。俺は涙を流す女が嫌いだ」
[p]
[voice storage="data1/ボイス/v_aeo3337.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが今日は他にも素晴らしい衣装があった。それらの中で最も優れていると認められ、感動を覚えない奴を俺は優秀だとは認めない」
[p]
[voice storage="data1/ボイス/v_aeo3338.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今日だけはおまえの感動が止むまで俺はこの姿勢のまま待とう！　それが俺の才能に対する敬意だ！」
[p]
[voice storage="data1/ボイス/v_ufj4284.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「くっ……ううっ、くっ……ありがとう、ございますっ……！」おかしいな。僕が見たかったのは、栄光に輝いて、最高の笑顔で笑うユーシェだった。それでも今のユーシェも最高に綺麗だと思える。だけどこの後は……泣きやんだら、その時は笑って欲しいと思った。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[playse storage="data5/効果音/se204.ogg" channel="1"]
[layopt layer=11 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_08.png"]
やがて、まだ涙はこぼれていたものの、それが小粒になった頃、ユーシェはようやく賞状を受けとった。
[p]
[playbgm storage="data1/音楽/bgm54.ogg"]
[stopse channel="1"]
兄は教員から時間を示されていたものの、ふンと鼻を鳴らして、再びマイクを握った。
[p]
[voice storage="data1/ボイス/v_aeo3339.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ジャンメール家の末妹、才能ある少女。おまえには聞きたいことがある」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj4285.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_07.png"]
[voice storage="data1/ボイス/v_aeo3340.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「正直に言おう。俺はおまえのデザインは気に入ったが、最初はそれでも票を入れないつもりでいた」
[p]
[voice storage="data1/ボイス/v_aeo3341.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがこの花……たったこれだけの間に枯れてしまったが」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
兄はショーの途中で床へ落ちた花弁をユーシェに見せた。一瞬の輝きののち、萎れてしまった白い花が指に挟まれている。
[p]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data12/画像/cutin/cut001.png"]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3342.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「これはスイスの国花、エーデルワイスだな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3343.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「花を衣装と認めない輩はいるかもしれないが、俺は違う。この世のありとあらゆるものは、人間が着られるものならば、それは衣服として認められるべきだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_aeo3344.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「何より、この花は美しい。これが造花ならば俺は感動を受けなかっただろうが、生きたこの花には、明らかな輝きを放った生命力があった」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
ユーシェは困っていた。兄の話を聞き、気まずそうに頷いている。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_03.png"]
[voice storage="data1/ボイス/v_aeo3345.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがこの花は夏の花だ。どうやって手に入れた？　科学者の知りあいでもいたか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4286.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは……」ユーシェの目が観客席に漂う。兄も察したようで、同じように周囲をぐるりと見渡した。
[p]
[voice storage="data1/ボイス/v_aeo3346.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「小倉朝日、おまえだろう。出てこい」僕だ。あくまで影の協力者である僕が、あんな華やかな舞台へ呼ばれていいんだろうか。
[p]
[voice storage="data1/ボイス/v_aeo3347.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「何をしている。時間が押している、早く来い」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
だけど兄から叱られてしまった。怒らせても怖いので、僕は恐る恐る壇上にのぼった。
[p]
[voice storage="data1/ボイス/v_aeo3348.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今の話は聞いていただろう。ジャンメール家の末妹に代わり、説明しろ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4143.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
一応、観客全員が聞いてるから……マイクで説明しないといけないんだろうなあ。
[p]
[playse storage="data5/効果音/se608.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4144.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まず前提として、この花は『セイヨウウスユキソウ』……一般に『エーデルワイス』と呼ばれている花ではありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
観客席がざわめいた。唯一、説明がなくても見抜いたユーシェだけは、困った表情をしている。
[p]
[voice storage="data11/ボイス/v_asa4145.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この花は同じ科の『ウスユキソウ』という花で、高山地帯ならスイス以外にも咲いています。日本にもあります。ただ、時期は同じ夏ですから、高山地帯でも季節が逆になる南米から取りよせました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
観客席がさらに大きくざわめいた。兄だけは一人で納得している。
[p]
[voice storage="data11/ボイス/v_asa4146.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「たった一日……いえ、ほんの数分間のことですから、エーデルワイスを連想させるものとして使いました。彼女にはこれが似合うと思ったんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3349.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど、よくわかった。その工夫は認めよう」
[p]
[voice storage="data1/ボイス/v_aeo3350.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ただ念の為に言っておく。繰りかえしになるが、これはジャンメール家の末妹のデザインが優れていた故に、この感動を起こしたものだ。同じことをやってもただのお遊びにしかならない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
同じことはできません。というのが大半の意見だと思うけど、兄はそれができてしまうひとなので、観客席の心の声には最後まで気付かなかった。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
僕の説明が終わると式は再開し、兄は発表を続けた。僕はここにいていいものか迷ったけど、兄が舞台袖で待てというから、言われた通りの場所で立っていた。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3351.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「では最後に最優秀賞を取った感想を述べてもらう。ユルシュール＝フルール＝ジャンメール、前へ出ろ」
[p]
[layopt layer=4 page=fore visible=false]
もうユーシェは泣きやんでいて、賞状とトロフィーを片手にマイクを受けとった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_6_0_08.png"]
兄は僕の隣へやってきた。何の罰を受けるのかと思って脅えたけど、いまの兄からは威圧感を覚えなかった。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3352.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg20b.png"]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4147.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ひっ」
[p]
[layopt layer=1 page=fore visible=false]
兄は容赦なく本名で呼んできた。袖には誰もいないとは言え、怖すぎる。
[p]
[voice storage="data11/ボイス/v_asa4148.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。なんでしょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3353.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「勝負の件だ。これで、おまえが三年間この学院へ通うことを許す。周りにバレた時は……俺が揉みけしてやるからすぐに知らせろ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4149.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
どういう風の吹きまわしだろう。兄の優しさは逆に恐ろしかった。
[p]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「…………」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4150.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa4151.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、衣遠兄さま」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3354.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なんだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4152.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひとつだけ質問を許していただけるでしょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3355.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「くだらないことでなければ、勝利の褒美として答えよう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4153.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お兄様はユーシェには票を入れないと仰られていました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa4154.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それがどうして心変わりしたのでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3356.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふン、その程度もわからないのか。弟よ、理由は三つある。ひとつはおまえの仕掛けを見て素直に感心したこと」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4155.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_aeo3357.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「二つ目は、区から来た来賓客の審査員の一部が、ジャンメール家の末妹を認めつつも『日本人であるから』桜小路に票を入れたこと。俺は国籍などに拘る愚物が嫌いだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
そんなことがあったんだ。じゃあ本当のところは、さらに票を獲得してたんだ……すごいよユーシェ。
[p]
[voice storage="data1/ボイス/v_aeo3358.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「最後に、実際によくできた衣装だったということだ。それがなければ確実に桜小路に入れていた」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4156.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しい衣遠兄さま」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
でも結局はそれに尽きると思う。ユーシェの衣装が素晴らしかったから。それが一番の理由だ。
[p]
[voice storage="data1/ボイス/v_aeo3359.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「あの縫製はおまえがしたと思っていいな？　[ruby text="パターン"]型紙[/ruby]もおまえらしいな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4157.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3360.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「悪くなかった。おまえを卒業後に使うことも視野に入れておこう。その為にこの学院で才能を伸ばせ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4158.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「兄さまの下で……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
意外な提案だった。一度は捨てられた僕のことをもう一度使おうとしてくれるなんて。
[p]
[voice storage="data11/ボイス/v_asa4159.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。衣遠兄様に認めていただいたことを嬉しく思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3361.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふン。まだ認めたわけではない、せいぜいその腕を磨け」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[stopse channel="1"]
それでも兄が僕の隣に立ってくれるなんてことは今までなかったから、口には出せないけれど、今こうしていることを嬉しく思った。
[p]
[voice storage="data1/ボイス/v_aeo3362.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ジャンメール家に送りこみ、繋がりを得るという使い途もあるがな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa4160.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、そ、それは……あ、ユーシェが喋ろうとしています。聞いてあげてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[stopbgm]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
壇上ではユーシェがマイクを握り、観客席の前でスピーチを始めようとしていた。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
ユーシェは、少し照れくさそうに、でも嬉しそうにしている。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj10b.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
今までずっと憧れてきた栄光の舞台。その中心で、彼女はまっすぐに前を見た。
[p]
[voice storage="data1/ボイス/v_ufj4287.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「最優秀賞をいただき、ありがとうございます。まだ感動をしています」
[p]
[voice storage="data1/ボイス/v_ufj4288.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この受賞はもちろん私ひとりの力ではありません。多くのひとに支えられています。そのひとたちにも心からお礼を伝えたいと思います」観客席からは口笛や歓声。ユーシェはその見た目もあって、人気みたいだ。
[p]
[playse storage="data5/効果音/se_ショー_大拍手01.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4289.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ただ、せっかくの受賞に水を差すようですが、私は学院長の言っていたように才能のある人間ではありません」その発言は隣のひとを刺激しそうで怖かったけど、兄は黙って話を聞いていた。
[p]
[voice storage="data1/ボイス/v_ufj4290.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私には才能のあるライバルがいます。私は彼女と何度か競い、一度も勝てずにいました。その人が多くの人から認められはじめた頃、置いていかれる自分に不安を覚えたこともありました」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj4291.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが今日、初めて彼女より私の衣装が認められ、自分のやってきたことが正しいのだと自信を持つことができました」
[p]
[voice storage="data1/ボイス/v_ufj4291a.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これでようやく彼女と同じ舞台に立てた気持ちでいます。私のライバルは才能の豊かな人です。これからも素晴らしいデザインを生みだして、私を何度も驚かせてくれると思います」
[p]
[voice storage="data1/ボイス/v_ufj4292.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「才能のない私は、これからも何度も何度も彼女に挑もうと思います。その度に悔しい思いをするでしょうが、何枚でもデザイン画を描きつづけます。ひとが努力と呼ぶことを、しつづけようと思います」
[p]
[voice storage="data1/ボイス/v_ufj4293.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だってそれだけが、才能のない私が輝くことのできた、唯一の理由だからです」
[p]
[cm]
[cm]
[stopbgm]
[playse storage="data5/効果音/se_拍手_ホール01.ogg" channel="1"]
[layopt layer=13 page=fore visible=false]
[stopse channel="1"]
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
[jump storage="scenario/本編/U12_02D.ks" target="*MAIN"]
