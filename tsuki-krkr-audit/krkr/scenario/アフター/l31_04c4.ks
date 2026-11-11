; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"瑞穂は洋服がわからなかった\"|\"１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/L32_01A.ks" target="*MAIN"]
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
[qlie tag="savefilter" arg="1"]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun34a.png"]
[facehide]
[playbgm storage="data1/音楽/bgm42.ogg"]
だけどやりすぎたという気がしなくもない。これだけ本格的なエス……行為は初めてだ。ショーの後といい、マンチェスターのホテルといい、何かを準備する時間がなかったというのもあるけれど。
[p]
[voice storage="data13/ボイス/v_asa31759.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ただあの……これらの道具は、やはりルナ様が……？」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data13/ボイス/v_lun31615.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「探偵だろうとなんだろうと、他人に依頼して、この桜小路ルナの弱味を作るわけにはいかない」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data13/ボイス/v_asa31760.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「な、なるほど……さすがはルナ様、行動が慎重なのですね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
僕に任せるつもりはないと言っていたし……これは仕方のないことなのかな。
[p]
[voice storage="data13/ボイス/v_lun31616.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに私が朝日のために使う道具を他の人間に選ばせるわけがないじゃないか。これを朝日にどうしよう、こっちはああしようと思うだけで、それはもうこの上なく楽しい時間だった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
そっちが本命なのではないでしょうか。いずれ僕も連れていかれそうですね。反応を見るために。
[p]
[voice storage="data13/ボイス/v_lun31617.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それじゃあ朝日、いじめさせてくれ。朝日のかわいい声を聞きたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31761.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……ただ、あの」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31618.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31762.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「恥ずかしいことや、手が動かせないのは耐えられます。ですが、ルナ様のお顔が見られないというのは……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31619.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それも含めて罰だと言うことだ。君が私のことを大好きだということをよく理解した上でのお仕置きだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31763.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。私はルナ様のことが大好きです。あなたのお顔が見られないというのは、何よりも辛いことかもしれません……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31620.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何よりもなのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31764.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。これで声も聞けなくなったら、耐えられないかもしれません。ルナ様が側にいてくださるというだけで、私はとても幸せな気持ちになれます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31621.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私もだ。一ヵ月も離されていたんだ。いずれ社会に出ればそういったことも覚悟しなくてはいけないが、今は一日だって君と離れていたくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31765.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
はい。幸せです。今こうして、あなたと触れあえる日々が。
[p]
[voice storage="data13/ボイス/v_lun31622.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも今は罰は罰として受けてもらう。それも君の愛情を信頼しているからこその罰だ。後で目隠しは外すから心配しないで欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31766.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31623.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに今は何も見えない方がいいんじゃないか？　この格好を自らの目で確かめては、さすがに恥ずかしい思いをするだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31767.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……はい。ルナ様の前で、このような姿を見せていると思うだけで」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
スカートは捲くられ、制服に待ち針で止められている。服飾生ならではのアイテムだ。そして下着も脱がされ、主人の前に全てを曝けだしている。ルナ様の言うとおり、自分がどのような姿をしているか知らないのは幸福なのかもしれない。そしてお尻にも……何か硬いものが当たっている。救いなのは、以前の時よりもサイズが大きくはなさそうだということだ。だけど何よりも怖いのは……この状況の結末を僕は知ってしまっていることだ。前回は痛みもあり、途中には未知の結末に対する恐怖しかなかった。だけど今はその時に覚えた快感が、僅かながらも記憶に残ってしまっている。まさか、期待をしてはいけないと思う。だけど心のどこかで、あの時は喜びを覚えたのだと僅かながらに思いだそうとしている自分がいる。そんなつもりはない、と思いたい。僕はまだ何を知らないままでいたかった。そんな言い訳が許されない現実の中にいるというのに。
[p]
[voice storage="data13/ボイス/v_lun31624.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。大きくなっている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
ルナ様の嬉しそうな声が聞こえた。とても返事ができず、俯くことしかできなかった。
[p]
[voice storage="data13/ボイス/v_lun31625.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
ルナ様は前回で色々学んでしまったらしい。ごし、と握ったものを擦りはじめた。
[p]
[voice storage="data13/ボイス/v_lun31626.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「始めよう。私は朝日が耐えられなくなる瞬間を見たい。抵抗してくれて構わない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
ごしごしと扱かれはじめた。今はまだ快感がないものの、動くことも許されず、このままではルナ様の手で果てさせられてしまうのは明らかだった。別にそれが嫌なわけじゃない。だけど僕には羞恥があり、恐怖もあり、何の抵抗もなしに受けいれてしまうことはどうしてもできなかった。
[p]
[voice storage="data13/ボイス/v_asa31768.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う……うっ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31627.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？　抵抗もして欲しいが、素直に声を出してくれても構わない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31769.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「声、は……出ません。以前のように、出せと言われない限り」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31628.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは屈辱だ。私は朝日に声をあげさせたいのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31770.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「他の方は出るものなのでしょうか……そんな感覚は全くしません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31629.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。だがそれはそれでいい。これから私たちの営みが行われる度に、色々なことを試していくつもりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
基本的に僕がされる側だということですね。ですがいずれその時が来れば、きんとすることはいたしましょう。
[p]
[voice storage="data13/ボイス/v_lun31630.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふ、この上の方を擦られると気持ちいいんだろう？　あれからまた色々と調べたんだ。今度は時間がゆっくりとあったからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31771.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よく……わかりません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31631.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「知識としてわからなくてもいい。今されている感想をそのまま述べてくれればいいじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31772.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それもわかりません……私もまだ慣れていないもので」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31632.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分の身体なのにわからないなんてことがあるか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31773.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当です。擦られているのはわかりますが、特にそれ自体で今のところ快感を覚えるような状態ではありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31633.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。私の手が甘いということか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
それは多少ながら、彼女のプライドを傷付けたらしい。一旦、手が止まった。
[p]
[voice storage="data13/ボイス/v_asa31774.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31634.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。君には見えないだろうがこんなものを用意した。どうやらこれを付けるだけで、何倍も気持ちよくなるらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31775.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/lun34b.png"]
[voice storage="data13/ボイス/v_asa31776.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「え？　え？」何がどろりとした液体が、僕の先端にかけられたのだということだけが伝わってきた。これは……何か滑りをよくするためのもの？　そんなものを付けられている……。
[p]
[voice storage="data13/ボイス/v_lun31635.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なくなっては困るから、たくさん用意したんだ。まずはこれで君がどんな感触を受けるのか試そう」
[p]
[voice storage="data13/ボイス/v_asa31777.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あのルナ様……これは液体でしょうか？　私の身体はお好きにしていただいて構わないのですが、ベッドが汚れてしまわないかだけが心配です」
[p]
[voice storage="data13/ボイス/v_lun31636.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だって汚れたら、君が洗ってくれるじゃないか」ごもっともです。他の誰にもバレることはありませんね。
[p]
[voice storage="data13/ボイス/v_asa31778.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが今晩寝るときに……」
[p]
[voice storage="data13/ボイス/v_lun31637.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「新しいシーツを使うからいい。というより君には緊張感というものが足りないな」
[p]
[voice storage="data13/ボイス/v_lun31638.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろう？　これでも変わらないのか？」ぐちゅり、という音を立てて、ルナ様の手が僕の先端を握りつぶした。その瞬間、不覚にもびくんと身体を跳ねさせてしまった。とんでもない快感が僕を襲った。とても耐えられるものじゃないとすぐに理解した。
[p]
[voice storage="data13/ボイス/v_asa31779.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様……」これはいけません、と言おうとした。だけどそれが通じないこともよくわかっていた。
[p]
[voice storage="data13/ボイス/v_lun31639.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[voice storage="data13/ボイス/v_asa31780.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data13/ボイス/v_lun31640.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい」とんでもない情報を掴まれてしまった。これは耐えられない系の快感だ。それも相当の。それを今ここでルナ様に告げたところで、手加減はしてくれるだろうか。情報を伝えて許しを乞うか。知らないままにしておき、なんとか耐えれば飽きてくれるだろうか。そのどちらにするべきか答えが決まらないまま、ルナ様は再び僕の先端に液体を垂らした。
[p]
[voice storage="data13/ボイス/v_lun31641.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当に耐えられるものなのか、まずは思い切りやって確かめてみよう」絶望的な宣告だった。これはいけない、許しを乞うべきだと思った時にはもう遅かった。
[p]
[voice storage="data13/ボイス/v_asa31781.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様っ――」
[p]
[voice storage="data13/ボイス/v_lun31642.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほらほらほらほらほらほらほら」
[p]
[voice storage="data13/ボイス/v_asa31782.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あぎゅうううううっ！？　んぐっ、あっ、んくっ……！」変な声が出た。意識したんじゃない、喋ろうとしたところで思い切り擦られたから、おかしな息が漏れてしまったんだ。
[p]
[voice storage="data13/ボイス/v_lun31643.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、すごいな。なんだか楽しい。ものすごくいやらしいっぽい音が出てる」
[p]
[voice storage="data13/ボイス/v_asa31783.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ、くっ……んんんっ……！」
[p]
[voice storage="data13/ボイス/v_lun31644.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。もしかして我慢しているのだろうか？　残念だが、足に思い切り力が入っていると見てわかる。その上、私の握っているものが耐え切れないかのように跳ねている」
[p]
[voice storage="data13/ボイス/v_lun31645.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とても楽しい。なんだ？　こうして先端がいいのか？　先端をぐちゅぐちゅにして、力いっぱい握られるのがいいのか？　言ってくれないとわからない」
[p]
[voice storage="data13/ボイス/v_asa31784.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ、くうっ、んっ……！　んうっ、んっ、はッ、ふはっ……はあっ、はッ、ふあっ……」駄目だ。声こそ出ないものの、力を入れるために呼吸を止めないといけないのに、あまりの快感に息を長く止めていられない。息が乱れる。荒くなる。そうなればルナ様に愉しまれてしまうとわかっているのに、抗える術がない。
[p]
[voice storage="data13/ボイス/v_lun31646.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。これは出そうなのを我慢しているのか？　私の手の中でびくんびくんと跳ねている。心から愛しい」
[p]
[voice storage="data13/ボイス/v_lun31647.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これをしたかった。抗えずに私の手により爆発して、どうしようもない快感の中、情けなさと悔しさで項垂れている君の頬を両手で包んで愛でたかった」知ってますけどドＳですね！
[p]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa31785.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ、ふッ、くうっ……うう、うっ……くっ、はあっ……うくっ、んッ……ふうっ……！」駄目だ、このままじゃ本当に保たない。ルナ様の言うとおり、抵抗むなしく彼女の手の中で爆発させられ、屈服させられたところを愛でられる。だけどどうしようもなかった。迫りくる爆発の予感は、僕の恐れる感覚をこの身にもたらそうと、容赦なく身体の中から押しあげてくる。こんなこと続けられたら……もう１分も保たないっ……。
[p]
[voice storage="data13/ボイス/v_lun31648.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふ、ここで止めだ。こっちも刺してやれ」
[p]
[voice storage="data13/ボイス/v_asa31786.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んぐううっ！？　い、いたっ……少し、痛いですルナ様……」
[p]
[voice storage="data13/ボイス/v_lun31649.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ。そういうものなのか。前回より遥かに小さいから大丈夫かと思ったが、やはり何か滑りこませるための何かは必要か」
[p]
[voice storage="data13/ボイス/v_lun31650.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では痛みを与えてしまったわけだし、舐めて……」
[p]
[voice storage="data13/ボイス/v_asa31787.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そこをルナ様に舐めさせるくらいなら、私はここで逃げだします」
[p]
[voice storage="data13/ボイス/v_lun31651.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「え、本気か？　以前にも舐めたじゃないか」
[p]
[voice storage="data13/ボイス/v_asa31788.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「絶対駄目です。それだけは駄目です」
[p]
[voice storage="data13/ボイス/v_lun31652.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わ、わかった。それではローションもあるしこれにしておく」前ならともかく、ルナ様にそんな汚い部分を舐めさせるなんて絶対できない。前回のことは実のところ相当反省していた。だけど気持ち的に立ち直りはしたものの、それが滑りこんでくると、たちまち僕は勢いをなくしていった。
[p]
[voice storage="data13/ボイス/v_asa31789.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひっ！？」
[p]
[voice storage="data13/ボイス/v_lun31653.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、君の身体の中へ道具が入っていく。これは楽しい」
[p]
[voice storage="data13/ボイス/v_asa31790.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、お許しくださいルナ様……力が、抜けていくようです……」
[p]
[voice storage="data13/ボイス/v_lun31654.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいことじゃないか。さ、続きをしよう」身体の中へ何かを埋めこまれたまま、再びごしごしと扱かれはじめた。僕の身体を完全に弄ばれている。それは以前と違う感覚だった。前回はルナ様も言っていた通り本来より大きいものを入れたため、痛みの方が大きかったのかもしれない。だけど今回の感覚は違う。道具の入った後ろから握られた先端までを芯で貫かれ、それを擦られているような感覚だ。これまでと違い、先端を擦られて快感を覚える度に力が抜けていく。中腰の状態を支えるのもやっとという状態だった。そしてとうとう僕の意思に関わらず、それは口から漏れてしまった。
[p]
[voice storage="data13/ボイス/v_asa31791.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、んぅっ……あ、んくっ……ひっ！　あっ、ふあっ、はっ……」
[p]
[voice storage="data13/ボイス/v_asa31792.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あふっ……ひっ、あ、ひゃうっ……！　あっ、はっ……ふあ、あっ、ああっ……」
[p]
[voice storage="data13/ボイス/v_lun31655.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。声、出てるじゃないか」絶望的な宣告だった。それだけは指摘しないで欲しいと思ったのに、ルナ様は当然のように事実を述べてしまった。
[p]
[voice storage="data13/ボイス/v_lun31656.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「かわいい声だ。これが聞きたかった。これでもう、心は完全に女の子だな」ぶんぶんと首を振る。だけど後ろから挿しこまれて扱かれると、抵抗できない声が漏れる。
[p]
[voice storage="data13/ボイス/v_lun31657.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま君は女だ。身体は男のままでいい。これであの日の私の願いが叶った。不純な関係を求めようじゃないか」ずぶり、ずぶりと挿しこまれ、握られた先端からはぐちゅりぐちゅりと摩擦の音がする。
[p]
[voice storage="data13/ボイス/v_asa31793.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふっ、あふっ、ひあっ……ルナ、様ぁ……あっ、ふあっ、あっ、ああっ……」
[p]
[voice storage="data13/ボイス/v_lun31658.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、それじゃあ朝日の望みを叶えようか」
[p]
[voice storage="data13/ボイス/v_asa31794.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[voice storage="data13/ボイス/v_lun31659.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の顔が見たいと言っていたな？　それじゃ目隠しを取ろうか」
[p]
[voice storage="data13/ボイス/v_asa31795.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっ、あっ……今は駄目、です……ルナ様っ」
[p]
[voice storage="data13/ボイス/v_lun31660.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「断る」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun34c.png"]
先端を擦りつづけながら、ルナ様は僕の目隠しを取った。背後にいるから目を合わせることはない。
[p]
[voice storage="data13/ボイス/v_lun31661.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、私の目を見ろ」だけどそう言われてしまえば、僕は逆らうことができない。首をできるだけ後ろに向け、ルナ様と目を合わせた。もはや屈する道しか残されていなかった。その美しいまでの緋色にあてられて、僕は力無げに目を逸らしてしまった。
[p]
[voice storage="data13/ボイス/v_lun31662.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よーし、朝日が可愛くなった。これで私は大満足だ。大変に気分がいい」
[p]
[voice storage="data13/ボイス/v_asa31796.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はいっ……んっ！　んんっ！　くふっ……」
[p]
[voice storage="data13/ボイス/v_lun31663.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、何を我慢しようとしているんだ。君は私に屈したんだろう？　それならば私の言うことを聞いてもらわなくては困る」
[p]
[voice storage="data13/ボイス/v_asa31797.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なっ、なにをすれば……んっ！　良い、でしょうか……？」
[p]
[voice storage="data13/ボイス/v_lun31664.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まずは認めてもらおう。君はいま女の子だな？」
[p]
[voice storage="data13/ボイス/v_asa31798.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっ、いえ、私は……」
[p]
[voice storage="data13/ボイス/v_lun31665.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は女の子がいい」
[p]
[voice storage="data13/ボイス/v_asa31799.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はいっ……いま、だけはルナ様のお望み通りに……自分の心を、女とします……」
[p]
[voice storage="data13/ボイス/v_lun31666.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあ声を我慢する必要はないな？　君が我慢している理由は『男は声を漏らさない』というたったそれだけの固定概念だろう。そんなもの失くせ。私は朝日の声が聞きたい」
[p]
[voice storage="data13/ボイス/v_asa31800.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、意識はしませんが、出てしまうなら……我慢はしないように……ひうっ！？」その返事をした途端、ルナ様の両手の動きが早くなった。身体を前後に貫く芯が震え、僕の全身をどうしようもない快感が襲う。駄目だ、もう抗えない。今はもう、いつかのあの日の、女のままでいいと思ってしまった自分でいるしかないんだ。
[p]
[voice storage="data13/ボイス/v_asa31801.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ、あふっ、あっ……ひあっ、あっ、ああっ、やっ……」
[p]
[voice storage="data13/ボイス/v_asa31802.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はふっ、ふっ、あっ……ああ、ああぁ……ルナ様ぁ、あまり、激しくは……」
[p]
[voice storage="data13/ボイス/v_lun31667.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、優しくする。だから私は朝日の声が聞きたい」
[p]
[voice storage="data13/ボイス/v_asa31803.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふあっ、はッ、ああっ……あ、ひぅ、あっ……あ、あうっ……んっ！　ああっ、あっ、ふあっ……」
[p]
[voice storage="data13/ボイス/v_asa31804.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ぁ、あ、ふああっ……あうっ、あっ、ふッ……ああっ、あっ、やっ……ああ、あっ、ううっ……あっ」ここまで来たら割りきればいいのに、それでも自分が男なんだと考えてしまう自分が恨めしかった。
[p]
[voice storage="data13/ボイス/v_asa31805.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、はっ、あああっ、あっ、やっ、ルナ様っ、あっ、ああっ、あっ、ふああっ！」
[p]
[voice storage="data13/ボイス/v_asa31806.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やうっ、はッ、はあっ、あああっ……ああ、あっ、ルナ様っ、ルナ様あっ……ああっ、幸せ、です……」
[p]
[voice storage="data13/ボイス/v_asa31807.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の手で、こうして扱っていただくのは……幸せです、ルナ様……好きです……ああっ、あっ、ふあっ……」
[p]
[voice storage="data13/ボイス/v_lun31668.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「かわいい。ものすごくかわいい。私の朝日は、誰がなんと言おうと世界一かわいい」ルナ様の手が高速になってきた。僕ももう耐えられない。恐らくあと少しで完全に屈することになるんだろう。でもそれが嫌じゃない。ルナ様のためなら抵抗は消えた。早く彼女を喜ばせてあげたい。
[p]
[voice storage="data13/ボイス/v_asa31808.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、あっ、ああっ、ふっ、ひあっ……ああっ、あっ、んんっ、くっ、はっ……」
[p]
[voice storage="data13/ボイス/v_asa31809.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……ああっ、お慕いしております……ルナ様、ああっ、はッ、んっ……ルナ、ルナ様……大好きです……ルナ様……」
[p]
[voice storage="data13/ボイス/v_asa31810.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああああっ！　あっ、もうっ……出て、しまいます……ルナ様、愛しています……ああっ、はッ、はあああっ……！」
[p]
[voice storage="data13/ボイス/v_lun31669.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。大変かわいい。もう果てそうなんだな？」
[p]
[voice storage="data13/ボイス/v_asa31811.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はい……もう、果てそうです、保ちません……ふああっ」
[p]
[voice storage="data13/ボイス/v_lun31670.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気持ち良かったか？　私の手で扱われて、いっぱい感じてしまったのか？」
[p]
[voice storage="data13/ボイス/v_asa31812.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はいっ……こん、なの、気持ちよすぎて、自分が怖いくらいです……こんなの、もう求めたりできません……んっ、はあっ、あああっ」
[p]
[voice storage="data13/ボイス/v_lun31671.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい。それじゃあ最後の瞬間はどうすればいいか、わかっているな？」僕は頷いた。彼女はいつも、僕のその瞬間を自分で決めたいと思っているからだ。
[p]
[voice storage="data13/ボイス/v_asa31813.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルっ、ルナ様――」
[p]
[voice storage="data13/ボイス/v_lun31672.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「イけ」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun34d.png"]
[fx kind="effect" motion="フラッシュ点滅"]
[voice storage="data13/ボイス/v_asa31814.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　ふあひっ……ふあっ、ひあああああああっ！　ふああああああ――っ！」道具を最奥まで挿しこまれ、先端を潰されるかのように強く握られ、だらしない声をあげて僕は射精した。以前とは段違いの快感だった。出しても出しても止まらないと錯覚するような射精が断続的に続き、その度に僕は身体を震わせる。ルナ様の手は、まだ僕の先端を扱いていた。その快楽へ屈するかのように僕は膝をついた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[faceimg show="true"]
[voice storage="data13/ボイス/v_lun31673.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「よーし、よくがんばった。朝日は正真正銘、私の愛しい従者だ。これで一度裏切った罰を終える」
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="0" gy1="30" gz1="0"]
[playse storage="data5/効果音/se020.ogg" channel="2"]
[voice storage="data13/ボイス/v_asa31815.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はい……ありがとうございます、お優しいルナ様。ですが申し訳ありません、私ももう疲れて……満足にお礼を言うことも適いません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31674.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、こんな行為の後だ、他のことに気を回すな。君はいま、私の愛に包まれた充足感に満たされていてくれればそれでいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31816.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
なんという愛情に溢れた人だろう。僕の主人は本当に優しい。
[p]
[voice storage="data13/ボイス/v_lun31675.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は本当にかわいいな。途中、かなり悪ふざけが過ぎたところもあったが、怒ってはいないだろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31817.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、愛の営みの最中のことですから……それに、いま思うと、そこまで嫌でもありませんでしたし」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31676.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、そうなのか？　女と見做されて嫌じゃなかったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31818.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いつか、それでも良いと思った日もありました。お側にいられるなら、女性と思われたまま卒業しても良いと……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31819.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様に愛していただけるのなら、どんな自分になろうと構わないつもりです。たとえ世界や私自身が変わろうと、愛する人だけはルナ様だと誓います」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31677.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。私なんて主人であるにも関わらず、君と離れてはいられない身体になってしまった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
ルナ様が手を握ってくれた。僕も少しその雰囲気に浸ってはみたものの、やはりこの格好のままは間抜けだ。一度シャワーも浴びて、身体を綺麗にしてから再度愛の確認をしよう。
[p]
[voice storage="data13/ボイス/v_asa31820.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様。溢れるばかりの愛情をありがとうございます。もしまだお休みになるのではなければ、もう少しだけ愛を確かめあっても良いでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31678.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは構わないんだが、疲れてないのか、君」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31821.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「体力には自信があります。ただ、体が汚れていますから、シャワーだけは浴びてきます。その時間分だけ、デザイン画を描いてお待ちいただけないでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31679.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、しまった。朝日の初体験に次ぐほどの発想の開放が訪れたのに、もう全部忘れた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31822.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええええええええ――っ！」
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="20" gy1="20" gz1="0"]
[font size="32:32"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
そんな……ほんの少しじゃれただけで、あれだけのデザインが生まれたのに……今回の規模なら、どれほど神がかり的なデザインが生まれたのか……。
[p]
[font size="24:24"]
[voice storage="data13/ボイス/v_asa31823.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちなみに前回は大宇宙の真理でしたが、今回はどのような……？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31680.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ナスカの地上絵は解析できた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31824.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああ……なんという勿体ないことを……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ルナ様との愛の営みという目的はあったものの、デザインの発想という面でお役に立ちたいと思っていたのに……。
[p]
[voice storage="data13/ボイス/v_lun31681.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、いやすまない。朝日のかわいさに気を取られていた。完全に失念していた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31825.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31682.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31826.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだルナ様のお役に立つことはできるでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31683.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は充分私に尽くしてくれている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31827.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうではありません。ルナ様のデザインのお役に立てるなら、もう一度……その、同じように扱っていただいても構いません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31684.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……私の方は問題ないが、君は大丈夫なのか。いま相当に体力を消費しただろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31828.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。それが私たちの将来のためになるのなら、尚さら」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31685.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うーん……君がそこまで言ってくれるのならその言葉に甘えたいものだが、私はどうしても君のかわいい顔を見ていると、そちらに気を取られてしまうんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_lun31686.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「想像を最大限に開放しつつ、デザインを形にするためにはどうすればいいのだろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31829.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……私に思いつくことはできません。ルナ様が私をどう扱いたいかによるからです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
かと言って、ペンと紙を片手に僕を虐めてくださいというのも無理がある。
[p]
[voice storage="data13/ボイス/v_asa31830.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「デザインを描きながらこの行為ができれば良いのですが」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31687.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「と言っても、私の手は二つしかないしな。ん？　待てよ？　つまりは私の手が自由に動けばいいのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_lun31688.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、良い方法を思いついた。君の協力は必要になるが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31831.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、本当ですか？　はい、ルナ様のデザインのためならば、痛いことでなければこの身体を捧げます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31689.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「愛い奴。では机の前に寝転がってもらえるだろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31832.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31690.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「机の前で、私に足を向けて仰向けに寝転がってもらいたい。格好は今のままでだ。机は広い場所へ移動しよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31833.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんな、ルナ様に足を向けるなんて……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31691.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私のデザインのためだ、多少の無礼は構わない。それとも君にとっては、遠慮が勝る程度のことだと捉えているのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31834.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ……ルナ様にそう仰っていただけるのなら、無礼を承知でお言葉に従います」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
僕はルナ様の指示に従い、彼女の前で寝そべった。低い位置からルナ様を見上げたことはあるものの、こんな下からは初めてかもしれない。
[p]
[voice storage="data13/ボイス/v_lun31692.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、良し。君にはこれから、私の前で自慰行為をしてもらう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31835.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31693.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の前で行なってもらう。ここからなら、その様子も、朝日の表情も丸わかりだ。君の戸惑う様子と快感の瞬間の顔がよく見える」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31836.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えええええっ……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ルナ様の言いたいことがようやくわかった。自分の手を自由にするため、僕の手を使おうということなんだ。確かにこれならデザイン画を描きながら、彼女に愉しんでもらうことができる……けど。
[p]
[voice storage="data13/ボイス/v_asa31837.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はその行為をした経験がありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31694.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「安心しろ、私が指示を出す。この桜小路ルナが、その方法について検索しながら解説する。君は私の指示に従っていればいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31838.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。ですが、その」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31695.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、なんだろう？　私が信用できないのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31839.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います。その、とても恥ずかしく」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31696.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい。朝日、早速私の気分が盛りあがってきた。既にデザインを描きたくて溜まらなくなってきたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31840.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……とても喜ばしいことです。ルナ様の才能に、この身を捧げられるなら」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
羞恥や恐怖すら捧げると口にした。その言葉が嘘ではないと、いま証を見せよう。
[p]
[voice storage="data13/ボイス/v_asa31841.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ではまず、どのように始めれば良いでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31697.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。まずはそこへ寝転がり、自分の手で握ってもらいたい。どこを握ればいいかなどと、私の口から言わせるなよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data13/ボイス/v_asa31842.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました、ルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ルナ様の口から直接的な単語は聞きたくない。彼女の目前で足を広げ、先ほど愛の契りを放ったばかりの身体の一部を手で握った。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[facehide]
[image layer=0 page=back storage="data12/画像/ev_after/lun35a.png"]
[voice storage="data13/ボイス/v_asa31843.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「あの、このような形で……良い、でしょうか」
[p]
[voice storage="data13/ボイス/v_lun31698.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、とてもよく見える」ルナ様の声は幸せに満ちていた。ここまで愛してもらえることに喜びを覚えよう。
[p]
[voice storage="data13/ボイス/v_asa31844.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ただ、この先はどう進めればいいのかわかりません」
[p]
[voice storage="data13/ボイス/v_lun31699.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「先ほど私がしたようにすればいい。握った手を上下に動かせばいい」
[p]
[voice storage="data13/ボイス/v_asa31845.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こう……んな、感じで」一度果てたその箇所は、ルナ様に見られているためか、多少は硬さを取りもどしていた。だけどそれも恐怖で萎びそうな予感がしていた。ルナ様への為に否定はしなかったものの、本音を言えばこの行為は怖かった。女性ばかりの環境で過ごしていたものの、僕も社会へ出て色々と耳にした。この行為は同い年の男子においては、割と一般的なものらしい。明らかに日常的ではないこの行為。体力的にも生活の中で割く時間の割り合い的にも、快感以外の部分でメリットがあるとは思えない。それが恒常化するということは、それだけ強い快感なのだろう。理解をしていても止められないほどに。僕もそうなってしまうのだろうか。だとすれば怖い。ルナ様が好んでくれた己の純情を失ってしまうのではないだろうか。どうかこの行為を終えた先も、彼女の理想とする僕のままで居たいと願う。だからあまり追いつめないでください……ルナ様。
[p]
[voice storage="data13/ボイス/v_lun31700.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな不安そうな顔をするな。君が一人でそんな快楽に溺れることはない」
[p]
[voice storage="data13/ボイス/v_asa31846.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」賢い主人は、僕の考えをとうに見抜いていた。
[p]
[voice storage="data13/ボイス/v_lun31701.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何故なら、そんなことをすれば私に隠せるはずがないからだ」
[p]
[voice storage="data13/ボイス/v_lun31702.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は素直だ。後ろめたいことがあれば、すぐ顔に出る。夜に一人でその行為をして、次の日に普段通りの振る舞いで私の前へ出られるとでも？」
[p]
[voice storage="data13/ボイス/v_lun31703.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしそんなことになれば、昨日の夜に何をしたんだと朝から私につつかれるんだ。そんな羞恥に君が耐えられるはずはない」
[p]
[voice storage="data13/ボイス/v_lun31704.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんなら今ここで洗脳してやろう。今後、その行為を一人でする時は、必ず私の顔を思いだせ。それでもできるものならばやってみろ」途端に僕の手で握られたものが力をなくしていった。
[p]
[voice storage="data13/ボイス/v_lun31705.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああああ今はいい。今は考えなくてもいい。今は私との愛の時間のことだけを考えてもらいたい」
[p]
[voice storage="data13/ボイス/v_lun31706.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、これでわかっただろう。君は私がいる限り大丈夫だ。もし万が一のことがあれば、私が君を管理するよ。毎晩私に報告させるようにする」
[p]
[voice storage="data13/ボイス/v_lun31707.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それか相部屋だな。むしろ、そっちの方がいい」この人は本当に僕のことを理解してしまったいるのだなとつくづく感じた。むしろ感心するほどだった。
[p]
[voice storage="data13/ボイス/v_lun31708.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて。それでは続きを行なってもらいたい……ところだが、どうにも君の気が散ってしまったようだ」
[p]
[voice storage="data13/ボイス/v_lun31709.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では興奮させてやろう。安心しろ、君がどのような言葉に反応してくれるかはよく知っているつもりだ。そのままの状態で聞いてもらいたい……あ、足はもう少し開け」なんだろう、このとてつもなく支配されてる感。彼女の言うことに自分が逆らえるとは思えない。
[p]
[voice storage="data13/ボイス/v_lun31710.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここだけの話、私は最近、この行為に限って言うなら、君が男性で良かったと思っている」
[p]
[voice storage="data13/ボイス/v_asa31847.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[voice storage="data13/ボイス/v_lun31711.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかりやすいじゃないか。君がどのように感じて、どれだけ喜んでくれているか。文字通り手に取るように反応が伝わってくるのは楽しい」
[p]
[voice storage="data13/ボイス/v_lun31712.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の身体についているそれは、以前に少し抵抗も覚えたが、今では愛しいとばかり思うようになった。とてもかわいい。君の身体の一部ではあるが、それはもう私のものだ。そう思えば愛しい」
[p]
[voice storage="data13/ボイス/v_asa31848.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。この身体の一部であれば、それは全てルナ様のものですが」
[p]
[voice storage="data13/ボイス/v_lun31713.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何より達した瞬間の君の顔が最高だ。快楽の表れた肌の色も、快楽に抗おうとする切なげな表情も、それでも夢中になってしまい目の端に涙を浮べている様も、その全てに愛情を覚える」
[p]
[voice storage="data13/ボイス/v_lun31714.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのタイミングをこちらで決められて、しかも耐えきれず溢れてしまったことが目で確認できるなんて、圧倒的な支配感じゃないか。こちらが主であり君が従である。その証明として非常にわかりやすい」
[p]
[voice storage="data13/ボイス/v_lun31715.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「つまり君のそれは、快感を通して私と君の関係を表す非常に優秀な器官ということだ」普通ならドン引きしそうなこの話に、何故か僕の身体は反応し始めてしまっていた。
[p]
[voice storage="data13/ボイス/v_lun31716.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほら言ってみろ。それは誰のものだ？」
[p]
[voice storage="data13/ボイス/v_asa31849.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様のものです」
[p]
[voice storage="data13/ボイス/v_lun31717.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「見られていることに対する羞恥は？　それを自覚することで興奮する浅ましさは？　それらを全て手に握られる従属感は？」
[p]
[voice storage="data13/ボイス/v_asa31850.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「全てルナ様のものです」
[p]
[voice storage="data13/ボイス/v_lun31718.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「喜べ、朝日。君はいま私の願い通り、身体を反応させてくれたみたいだ。その愛が無上であることを認める」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun35b.png"]
彼女に指摘された通り、僕が握っているものはこんなことで肥大化してしまっていた。責められてはいないものの、これが言葉責めというものだろうか。ルナ様にされたように先端を擦ると、一度果てて敏感になっているせいか、すぐに快感を覚えはじめた。このまま続ければいいのだろうか。
[p]
[voice storage="data13/ボイス/v_asa31851.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ、様……少しずつ、ですが、身体が反応しているとわかります……」
[p]
[voice storage="data13/ボイス/v_lun31719.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでいい。その表情を見たかった。喜んで欲しい、いま一枚目を描き終えた」
[p]
[voice storage="data13/ボイス/v_asa31852.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ！」
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data13/ボイス/v_lun31720.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「びっくりするほど嬉しそうだな。だがやはりこのデザインも使えない、性的過ぎる」ルナ様がデザイン画の上端を摘んで僕に見せてくれた。確かに色気が全面に出ている作品だ。だけどそれ自体は応募できなくても、彼女の中に今までなかった発想が生まれる手助けとなれば、その作品の幅は格段に広がるだろう。嬉しい。僕が協力することで、ルナ様の想像に新しい一面が加わるんだ。主人の才能を開花させる。従者としてこれ以上の喜びがあるだろうか。
[p]
[voice storage="data13/ボイス/v_lun31721.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「デザイン画を見つつ嬉しそうな顔でその行為をするのは、さすがに世界中を探しても君くらいだろうな……この行為を強要した私ですら、自分の衣装に興奮する君には変態的なものを覚える」僕が従者としての喜びを覚える一方で、ルナ様はドン引きしていた。そんな勝手なところも大好きです。
[p]
[voice storage="data13/ボイス/v_asa31853.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はあっ……あ、ぁ……ルナ、様……」
[p]
[voice storage="data13/ボイス/v_lun31722.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とてもかわいい。その調子で続けてもらいたい。こちらはいま、とても手が進んでいる」
[p]
[voice storage="data13/ボイス/v_asa31854.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はいっ……！」段々と気持ちが昂ってきた。だけど僕が達すれば、ルナ様のデザインはそこまでで終わってしまう。できるだけ長い時間保たせたい。
[p]
[voice storage="data13/ボイス/v_asa31855.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ、くっ……はッ、ふあっ……はっ、ううっ……」加減して、ゆっくり……ルナ様に悟られないよう気を付けつつ……。ルナ様の目がちらりと僕の手を見た。見られるためにしていることだけど、もちろん、あまり凝視されたくはない。それと、途中で手を止めてはいけないから、一つのデザイン画が終わった頃を見計らって、最後の瞬間を迎えるようにしないと……。
[p]
[voice storage="data13/ボイス/v_lun31723.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はわかってないな」
[p]
[voice storage="data13/ボイス/v_asa31856.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……？」
[p]
[voice storage="data13/ボイス/v_lun31724.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「見られる覚悟を決めた上で達しても、最高の表情は得られないというのに。もっと浅ましくなってもらわなくては困る」
[p]
[voice storage="data13/ボイス/v_lun31725.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仕方がない、私が手伝ってやろう。ほら」
[p]
[voice storage="data13/ボイス/v_asa31857.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……」手伝うと言っても彼女の両手はいま、ふさがっている。だけどルナ様の言いたいことは、この位置関係を踏まえて、少し考えればわかることだった。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun35c.png"]
[voice storage="data13/ボイス/v_asa31858.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「なあぅっ……！？」ルナ様の足が伸びてきて、その指で僕の先端をぐいと擦った。
[p]
[voice storage="data13/ボイス/v_lun31726.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これなら手は動かしたまま君を弄ることができるな。中々に気分がいい」
[p]
[voice storage="data13/ボイス/v_asa31859.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、あっ、そんな……ルナ様……」
[p]
[voice storage="data13/ボイス/v_lun31727.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分の意思で私の愉しみをどうこうできると思ったのか？　私を手の上で転がそうとは、大した立場だな朝日」
[p]
[voice storage="data13/ボイス/v_asa31860.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんっ、な……つもりは……んっ！　んんっ！　ル、ルナ様、やめっ……はっ……」
[p]
[voice storage="data13/ボイス/v_lun31728.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう、擦るだけで充分か。充分快感が高まっていたみたいじゃないか。もうひと押しで出そうなんだろう？」
[p]
[voice storage="data13/ボイス/v_lun31729.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が見たかったのは、私の視線に抵抗を覚えつつ、それでも快感を抑える術を知らずに、己の一番恥ずかしい姿を自らの手で晒してしまう朝日だ」
[p]
[voice storage="data13/ボイス/v_lun31730.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのタイミングを自分で計ろうなどと、図々しいにも程がある。君は羞恥を私に捧げたと言ったじゃないか。君が果てるのは、君が一番困る瞬間を見定めた私が『出していい』と口にした時だ」
[p]
[voice storage="data13/ボイス/v_asa31861.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はいっ……申し訳、ありませんっ……！」
[p]
[voice storage="data13/ボイス/v_lun31731.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「罰として、しばらく力強く擦れ。もちろんまだ我慢しないと許さない」
[p]
[voice storage="data13/ボイス/v_asa31862.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、はッ、はっ……んっ、くうっ……はあっ……」
[p]
[voice storage="data13/ボイス/v_lun31732.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと罰だからな。意識して声を出してくれて構わない。無論強制はしないが」それはもちろん拒否を許さないということですね。
[p]
[voice storage="data13/ボイス/v_asa31863.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはっ、はッ、ふあっ……はあっ、んっ、くうっ……あっ、ああっ、ひうっ……あ、あぁ……」
[p]
[voice storage="data13/ボイス/v_lun31733.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いまどんな状態だ？　解説をしてもらいたい」
[p]
[voice storage="data13/ボイス/v_asa31864.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もうとても敏感になっていて……私の手の動きとルナ様の足の動きが噛みあえば、今にでも噴きだしてしまいそうなほどぎりぎりです……」
[p]
[voice storage="data13/ボイス/v_asa31865.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「き、気持ちいいです……ルナ様に触れられてから、一段と気持ちよくなりました」
[p]
[voice storage="data13/ボイス/v_lun31734a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。避けるつもりはないから、私の足にかけるように」
[p]
[voice storage="data13/ボイス/v_asa31866.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はいっ……」それが僕にとってとてつもない背徳だと気付いている。ルナ様の身体を汚したくないのに。
[p]
[voice storage="data13/ボイス/v_asa31867.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっ、無理です……んっ、ううっ、はっ……で、出て……出てしまいますっ……」
[p]
[voice storage="data13/ボイス/v_asa31868.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、お優しいルナ様、もっと、もっとルナ様のデザインの手助けをしたいと思っているのに……うぅ」
[p]
[voice storage="data13/ボイス/v_lun31735.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではそんな朝日に、何をすれば私が喜ぶか教えてやろう」
[p]
[voice storage="data13/ボイス/v_asa31869.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……？」
[p]
[voice storage="data13/ボイス/v_lun31736.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実は清純な朝日に、悪い言葉を言わせてみたかった。そのための有名な言葉をメモしておいたんだ」ルナ様はうきうきとした様子で引き出しから紙切れを取りだした。このひとは良いことも言うけれど、基本的に非常識な要求をするのが好きだから、ロクでもない予感しかしない。
[p]
[voice storage="data13/ボイス/v_lun31737.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。今から言う私の言葉を復唱するんだ。これを叫びながら果てる君を見てみたい」
[p]
[voice storage="data13/ボイス/v_lun31738.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『そんなにいっぱい中で出されたら赤ちゃん出来ちゃう』」
[p]
[voice storage="data13/ボイス/v_asa31870.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「嫌です」
[p]
[voice storage="data13/ボイス/v_lun31739.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「馬鹿な！」
[p]
[font size="36:36"]
[playse storage="data5/効果音/se810.ogg" channel="1"]
息も絶え絶えではあったけど、あくまで冷静に拒否した。僕は出す側だし、中というものがどこを指すのかわからないし、そもそも僕の体には赤ちゃんが出来ない。
[p]
[font size="24:24"]
[voice storage="data13/ボイス/v_asa31871.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いくらルナ様の頼みと言えど……んっ、ルナ様に嘘はつけません……」
[p]
[voice storage="data13/ボイス/v_lun31740.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、私はとても楽しみにしていたんだ。君が嫌がりながらこの言葉を口にして、それを私が『仕方ないな』と言いつつ、無理やり果てさせるその瞬間をだな……」
[p]
[voice storage="data13/ボイス/v_asa31872.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「嫌なものはっ……嫌ですっ……！」それだけは断固拒否した。この行為は受けれいてもいいけど、この言葉を口にするのは嫌だ。
[p]
[voice storage="data13/ボイス/v_lun31741.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、それなら嘘はやめる。『朝日ちゃんミルクが出てしまう』と言ってもらえないだろうか？」
[p]
[voice storage="data13/ボイス/v_asa31873.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それ以上品性のない言葉がルナ様の口から出てくるならっ……もうこの行為もやめますっ……」
[p]
[voice storage="data13/ボイス/v_lun31742.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「う、ううっ……朝日が、受けいれてくれない……楽しみにしていたのに……」ルナ様はがっかりしていたけど、それだけは受けつけなかった。何故なら一度認めたら、ルナ様が今後もそんな単語を用意しては、彼女の口で読みあげる危険があったためだ。これはもうすぐに終わらせてしまおう。恥ずかしい気持ちはあったけど、絶頂に向けて自らの一部を高速で扱きあげた。
[p]
[voice storage="data13/ボイス/v_asa31874.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、ふッ……はあっ……もっ……出て、しまいます……止められませんっ……」
[p]
[voice storage="data13/ボイス/v_lun31743.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっ、いつの間に！　朝日、限界まできたら教えるように」
[p]
[voice storage="data13/ボイス/v_asa31875.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっ、もうっ……あとはいつ出るかというだけでっ……ほんの少しの刺激でも与えられたらもうっ……」
[p]
[voice storage="data13/ボイス/v_lun31744.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん」ルナ様の足の指がぐりんと僕の先端を掻いた。
[p]
[fx kind="ef02" file="effect/フラッシュh2"]
[fx kind="effect" motion="フラッシュ"]
[voice storage="data13/ボイス/v_asa31876.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひゃううっ！？」
[p]
[voice storage="data13/ボイス/v_lun31745.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、今の声はかわいい……おっ」
[p]
[voice storage="data13/ボイス/v_asa31877.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひゃっ、ふあっ、はっ、止まらなっ、もうっ……！」
[p]
[fx kind="ef01" file="effect/フラッシュH"]
[fx kind="ef02" file="none"]
[image layer=0 page=back storage="data12/画像/ev_after/lun35d.png"]
[fx kind="effect" motion="フラッシュ点滅"]
[voice storage="data13/ボイス/v_asa31878.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ！　あっ、ふああああっ……あっ、あああああっ……！」ある程度意識して声は出した。人工的にならないか不安だったけど、それは乱れた呼吸と相まって、ルナ様を満足させることができたみたいだ。
[p]
[voice storage="data13/ボイス/v_lun31746.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とても大変に気分がいい。私の用意した言葉を口にしてくれなかったのは残念だが、今の声は充分すぎるほど切なさともどかしさと愛情が込められていた」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun35e.png"]
[fx kind="ef01" file="none"]
[voice storage="data13/ボイス/v_asa31879.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ひうっ！　ル、ルナ様、出した直後に弄るのは、その……おやめください」
[p]
[voice storage="data13/ボイス/v_lun31747.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああすまない、バランスが取りづらくて足が滑ったんだ」
[p]
[voice storage="data13/ボイス/v_asa31880.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……わかりました、ルナ様を信じます」一度目よりは少ないけど、ルナ様の足を僕の体から出したもので汚してしまった。だからルナ様の足も僕の先端もべとべとだ。その状態にも関わらず、ルナ様は敏感になった部分を足の先で弄る。粘性の高い液体の付いた足で敏感な箇所を弄られ、僕の先端はまだ少量の液体をびゅくびゅくと噴きだした。だけど二度目なのもあって力尽きたのか、小さく萎れていく。
[p]
[voice storage="data13/ボイス/v_asa31881.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、はあ……」
[p]
[voice storage="data13/ボイス/v_lun31748.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「疲れ果てているな。だが嬉しい。私はそんな君が見たかった。そして喜んでほしい。今までにないデザインが生まれた」
[p]
[voice storage="data13/ボイス/v_asa31882.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ……わーい」
[p]
[voice storage="data13/ボイス/v_lun31749.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さすがの君も、体力を使い切った状態ではそれが精一杯か。だけど自信作だ。君の奉仕の結果だ、礼を言う」
[p]
[voice storage="data13/ボイス/v_asa31883.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ルナ様からそのように言っていただければ、私は充分に尽くすことができたのだと思えます……」
[p]
[voice storage="data13/ボイス/v_lun31750.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ私の希望をひとつだけ聞いてくれなかったことは、心残りと言えば心残りだが……」
[p]
[voice storage="data13/ボイス/v_asa31884.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それは……申し訳ありません」本当なら主人の前なのだから、姿勢を正して謝りたかったのだけど、体に力が入らず、主人の前でぐってりとしたまま声に出してしまった。ああ情けない。いくら行為の後だからって、僕はルナ様の従者なのだから、整然としていたい。
[p]
[voice storage="data13/ボイス/v_asa31885.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……いま、体を起こします」ルナ様はそんな僕を微笑ましそうな目で見ていた。
[p]
[voice storage="data13/ボイス/v_lun31751.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最後までしようか」
[p]
[playse storage="data5/効果音/se018.ogg" channel="1" vol="50"]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="0" gy1="10" gz1="0"]
なんとか体を起こすために振りしぼろうとしていた力が、その一言で全て失われた。
[p]
[voice storage="data13/ボイス/v_asa31886.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様いまなんて……最後まで？　とは？」
[p]
[voice storage="data13/ボイス/v_lun31752.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最後と言ったら最後だ。君の体の奥に何かいけないものを挿しこみたい」
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa31887.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「で、ですが私はもう限界で……これ以上は、できません」
[p]
[voice storage="data13/ボイス/v_lun31753.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君に最後まで達してほしいと言ってるわけじゃない。私が君の中に何かを挿入したいと言ってるんだ」
[p]
[voice storage="data13/ボイス/v_lun31754.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もちろん無理は言わない。だが君が謝ってくれるというのならどうだろう」
[p]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」一日に二度はきつかったのか、出したばかりのその場所は少し痛い。疲れているという気持ちもある。だけど彼女の楽しみを一つ奪ってしまったし……この人にその手の単語を口にして欲しくない僕は、今後もそれだけは拒否し続けるだろう。精神面で譲れない部分は、身体は許してあげた方がいいのかな、と考えてしまった。それでも身体は起こせない。一度横に転がり、顎が痛くないように顔の下へ敷きながら、膝を立たせて腰を突きあげた。
[p]
[voice storage="data13/ボイス/v_lun31755.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　なんだかとてもいやらしい格好になっているが」
[p]
[voice storage="data13/ボイス/v_asa31888.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の好きにされたいです」無理はしてません。という意思を伝えられるように、はっきりとした声で言った。
[p]
[voice storage="data13/ボイス/v_lun31756.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「疲れているならそう言って欲しい」
[p]
[voice storage="data13/ボイス/v_asa31889.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ。一度目は罰、二度目はデザイン画、ルナ様は純粋に楽しんでいないのではないかと思います」
[p]
[voice storage="data13/ボイス/v_asa31890.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですから今日の営みの最後に……どうかこれで満足してください」
[p]
[voice storage="data13/ボイス/v_lun31757.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。心が満たされた」ルナ様は道具を手に取ると、僕の後側へ回った。きっとこれでまた幸せな気持ちになれる。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun36a.png"]
とはいえ僕も疲れきってる。体力はもう限界だ。体を動かせる力もない。だから自分では動けないからこそ……。
[p]
[voice storage="data13/ボイス/v_asa31891.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様に尻を向けるような真似をしている私をお許しください……」
[p]
[voice storage="data13/ボイス/v_lun31758.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうせ好きでやってると言っても罪の意識は消えないんだろう。それならこう言おう。わかった許す。全面的に許す。全てを許す」
[p]
[voice storage="data13/ボイス/v_asa31892.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様」僕はとても救われた気持ちになった。
[p]
[voice storage="data13/ボイス/v_lun31759.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「体に異物を入れられる怖さはないのか。申し訳なさとか、疲れているとか、そんなのばかりだが」
[p]
[voice storage="data13/ボイス/v_asa31893.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう経験済みのことですし」
[p]
[voice storage="data13/ボイス/v_lun31760.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあもう怖くないのか」
[p]
[voice storage="data13/ボイス/v_asa31894.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その気持ちは何度か経験してもまだ消えません。ですが、痛みや怖さを訴えても、ルナ様に遠慮を覚えさせるだけです。それは私の本意ではありません」
[p]
[voice storage="data13/ボイス/v_lun31761.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[voice storage="data13/ボイス/v_asa31895.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data13/ボイス/v_lun31762.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「来週の休みには、二人でアトリエにこもろう。今日描いたデザインを衣装にしたりするのもいいな。君の受験勉強にもなる」
[p]
[voice storage="data13/ボイス/v_asa31896.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい！　楽しみにしております、お優しいルナ様！」ああ。来週はまた素敵な一日を過ごせる。二人で衣装を作る時間を想像すると、いつか彼女から誠実だと言われた製作の日々を思いだす。それはこのひとと共にいるからこそだ。
[p]
[voice storage="data13/ボイス/v_asa31897.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様。私にはもう何の不安もありません。さあどうぞ、ルナ様のお好きなようにしてください！」
[p]
[voice storage="data13/ボイス/v_lun31763.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「う、うん。だが、なんだ。そんなに元気よく声を出されると、まるで朝日の尻と話しているような気持ちになるな」
[p]
[voice storage="data13/ボイス/v_asa31898.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やる気マンチェスターです」
[p]
[voice storage="data13/ボイス/v_lun31764.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「故郷をなんだと思っているんだ。お母様に謝れ」でもこういう時間は楽しく過ごしたいものですし。だけどルナ様が雰囲気重視派なのはわかっているから、これ以上の発言は控えた。その間に、大量に用意されたローションを垂らされたのがわかった。緊張する。力を抜かないと……。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun36b.png"]
んぐっ！
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="0" gy1="10" gz1="0"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
体内へ異物が挿入されたのがわかった。どうしても力は入ってしまうもので、自分がきついとわかってはいても拒んでしまう。それでも潤滑油でコーティングされた道具が滑りこんでくるのは止められず、僕の体はすぐに最奥まで呑みこんでしまった。
[p]
[voice storage="data13/ボイス/v_asa31899.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はあっ……ふぅ……くぅ」
[p]
[voice storage="data13/ボイス/v_lun31765.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「続けていいだろうか」
[p]
[voice storage="data13/ボイス/v_asa31900.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はい、遠慮なく……ではなく、どうか好きなようになさってください」頷くと、ずるりずるりと硬いものが体に出し入れする感触が伝わってきた。そこまで痛いわけじゃない……けど、圧迫されてお腹がずんとするくらいだ。あとはルナ様が満足するまで、楽しんでもらえればいい。
[p]
[voice storage="data13/ボイス/v_asa31901.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、くっ、ふうっ……はっ、はあっ……んっ、くうっ……」
[p]
[voice storage="data13/ボイス/v_asa31902.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んくっ、くっ……んんっ、はっ、ふうっ……はぁ、はっ、はあっ……」
[p]
[voice storage="data13/ボイス/v_asa31903.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふっ……はあーっ……はっ、ふあっ……はっ、んんっ……ふぅ……」あまり反応のないことが退屈なのか、ルナ様は時折異物を奥まで挿したまま、僕の体の他の部分を弄って遊んだりしていた。想像すると、暇潰しをしているルナ様がなんだかかわいい。僕はもう身体を完全にルナ様に預けてしまっていた。自分から動いたりもできず、されるがまま……になっていたのだけど。
[p]
[voice storage="data13/ボイス/v_asa31904.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ……はぁ、はっ……はあ、んっ……ふぅ……あ……」あれ……なん、か……。
[p]
[voice storage="data13/ボイス/v_asa31905.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ、ふうっ……はっ、ああっ、はっ……」
[p]
[voice storage="data13/ボイス/v_lun31766.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、今の声は艶があっていい」
[p]
[voice storage="data13/ボイス/v_asa31906.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……あの、なんだか……その、感覚が……」
[p]
[voice storage="data13/ボイス/v_lun31767.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気持ちいいのか？」
[p]
[voice storage="data13/ボイス/v_asa31907.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………っ」答えられなかった。なんで……そんなつもりじゃないし、こんなこと今までなかったのに。こ、このままだと……なんだか、大変なことになりそうな気がする。未知の感覚は怖い。
[p]
[voice storage="data13/ボイス/v_asa31908.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、ああっ、あっ……やっ、なんっ、はっ……ふあ、あ、あああっ……」
[p]
[voice storage="data13/ボイス/v_asa31909.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うあっ、ああっ、ルナ、様……なん、だか怖い、ですっ……腰が勝手に震えて……ああっ、やっ、あ、はっ……！」
[p]
[voice storage="data13/ボイス/v_lun31768.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君、けっこう声が出てるそ。それもかなり熱を帯びたものが」
[p]
[voice storage="data13/ボイス/v_asa31910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっ、もう……こん、な状態なのに、出そうでっ……は、あ！　ああ、あっ……あ、ふあっ……ひうっ！」
[p]
[voice storage="data13/ボイス/v_lun31769.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。これだけで満足できるようになったら非常に楽しいな」ルナ様は止めてくれる気配がなかった。繰りかえされる挿入に、力が抜けていくのに、身体が震える感覚を覚えはじめた。やっ、これっ……もしかしてよくない状況なんじゃ……？
[p]
[voice storage="data13/ボイス/v_asa31911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあっ、はっ、ふあっ、ひうっ……ひんっ！　あ、あ！　ああっ、やっ、うわっ、やっ、やあっ」
[p]
[voice storage="data13/ボイス/v_lun31770.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。かわいい」
[p]
[voice storage="data13/ボイス/v_asa31912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああああっ！　あっ、やっ、ルナ、様っ……いったん止め、あ！　ああっ！　ああああっ！　ひうううっ！」
[p]
[voice storage="data13/ボイス/v_asa31913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほんっ、と、だめ、なんですっ……で、出てしまっ……あ！　ああああっ！　なんっ、ひっ、はああっ！」
[p]
[voice storage="data13/ボイス/v_lun31771.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「出してしまって何がいけないんだ。私たちがいましているのは、そういう行為だろう？」
[p]
[voice storage="data13/ボイス/v_asa31914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、ふあっ、はッ、ぃうっ、ううっ……んっ！　はっ、あの、私っ、もうっ……あ！　ああああっ！」いけない。腰が震える。今までと違い、意識してない声が出る。僕の知らない快感が押しよせてくる。その瞬間までもう程ない。僕はルナ様に向かって、求めるように腰を突きあげてしまった。
[p]
[voice storage="data13/ボイス/v_asa31915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あああっ、ふあっ、あああっ、あっ！　ふあ、ああっ、あっ、出て、しまっ……！」
[p]
[voice storage="data13/ボイス/v_lun31772.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「達したら今日はおしまいにしよう。さ、朝日」普段通りの優しい声。ルナ様は僕に刺さった道具の尻に手の平を当て――
[p]
[voice storage="data13/ボイス/v_asa31916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああっ、あのっ、今は、ダメっ、です……いま、押しこまれたら……ああ、ルナ様っ……あああ、ひあああぅっ！」――僕の奥まで思い切り異物を押しこんだ。
[p]
[voice storage="data13/ボイス/v_lun31773.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「イけ」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun36c.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data13/ボイス/v_asa31917.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ふあああっ！　あっ！　ああああああっ……あ、ひあっ、あああああああ――っ！」身体の奥まで道具を押しこまれた僕は、液体の出る場所自体には触れられてもいないのに、声を上げるほど思い切り噴きだしてしまった。今日は二度も体験したのに。止まらない液体は、大切な僕の主人の絨毯を汚してしまった。だけどそんな理性も働かない。ただでさえ恥ずかしい体勢なのに、腰の震えは止まらず、足は硬直したかのように力が入ってしまっている。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun36d.png"]
[voice storage="data13/ボイス/v_asa31918.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ああ……あ……ふあ……」そして上半身には力が入らない。今日味わった二度の快感よりさらに上の感覚に、残り全ての体力を使ってしまった。
[p]
[voice storage="data13/ボイス/v_lun31774.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここを弄らなくても、最後まで達する場合もあるという記事を見たことはあるが……」
[p]
[voice storage="data13/ボイス/v_lun31775.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしそれが本当なら、朝日のために研究したい。これからも付きあってもらえるだろうか」これは、開けてはいけない扉だった気がする。こんな行為を覚えたら、僕を喜ばせるのが大好きなルナ様は、偶然ではなく、毎回達するようになるまで練習するだろう。耐えられない類の快感だった。抗うことすらできなかった。全身がウミウシのように柔らかくなり、その肌を全て快感を感じる器官に変えられたのかと錯覚した。怖い……だけど一度見せてしまったものを隠すわけにもいかない。
[p]
[voice storage="data13/ボイス/v_asa31919.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あなたが望まれるのなら……お手柔らかにお願いいたします、お優しいルナ様」彼女のために快楽も受けいれた。途中で言っていたように、この主人は僕の性欲さえも上手に扱ってくれる。彼女がいれば僕は堕落なんてせずに済む。この悦びも、主人に認められた時の喜びには敵わない。身も心も預けよう。事実、もう指一つ動かせなかった。そんなことをさせてはいけないのに、ルナ様が僕の汚れた体を拭いてくれている。
[p]
[voice storage="data13/ボイス/v_lun31776.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。このデザインの衣装作りを始めるのは来週からと言ったがやめだ」
[p]
[voice storage="data13/ボイス/v_asa31920.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data13/ボイス/v_lun31777.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「明日からでもいい。君が始めたければ、いつでも声を掛けてもらいたい」
[p]
[voice storage="data13/ボイス/v_asa31921.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……はい。そのように愛情を注がれて、私はいまとても心地がいいです」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
それから「見つかったらその時はその時だ。私が責任を負う」とルナ様が言ってくれたので、二人で浴室へ行って体を流しあった。ルナ様の髪を流してさしあげる時間は、本当に幸せだった。自分で洗うよりも気持ちがいいと言ってくれた。髪にタオルを巻いてアップにしてしまうと「充分朝日に見える」とはルナ様の談。いいのかなあ、これで。でも幸せな時間を過ごすことができた。ちょっと大変な思いもしたけど、僕にとっては最後にこうしてルナ様と湯船に浸かれるなら、それだけで何もかも許せるんだ。だけどメインの目的だった、ルナ様のデザイン画は――
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg04c.png"]
[faceimg show="true"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[playbgm storage="data1/音楽/bgm11.ogg" vol="100"]
[voice storage="data12/ボイス/v_yat31133.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「あ、新しいデザイン画ですか？　ふふ、とても良い出来に見えますね、少し拝見しても……」
[p]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data12/立ち絵/山吹八千代/yat_s_0_0_13.png"]
[voice storage="data12/ボイス/v_yat31134.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「な、なんだか、見ていると顔が熱くなるデザインですね。私にはちょっと、合わないかもしれません。失礼しますね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_18.png"]
[voice storage="data13/ボイス/v_asa31922.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さんがルナ様のデザインに厳しい採点をするのは珍しいですね……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[layopt layer=7 page=fore visible=false]
[voice storage="data13/ボイス/v_lun31778.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。そんなに悪いのだろうか」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data12/ボイス/v_ufj31059.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、なんですの？　デザイン画ですの？　私が見てあげますわ、オーッホッホッホ！」
[p]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_13.png"]
[voice storage="data12/ボイス/v_ufj31060.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「す、少し、体の奥が疼くような気がしますの。ごめんあばずれ」
[p]
[image layer=3 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_2_1_16.png"]
このデザインは湊が見ても「良いデザインだね！」の一言で片付けられたけれど、実力のあるひとほど顔を赤くして去っていった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
もしかして行為の結果生みだされたデザインだから、とても革新的だけど、どこか色気が滲みでてしまっているのかなあ……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
その後、そのデザインはルナ様によって「禁断の扉」と名付けられた。衣装として完成させるのは、もう少し大人になってからにするらしい。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC01"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[fx kind="ef02" show="true"]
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
[jump storage="scenario/アフター/L32_01A.ks" target="*MAIN"]
