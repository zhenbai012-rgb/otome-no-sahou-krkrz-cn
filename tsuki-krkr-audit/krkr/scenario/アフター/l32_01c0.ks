; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"シリーズ最終作・完全虚勢ゴッドリソナ\"|\"２月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[eval exp="1"]
[jump target="*SecneBack"]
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
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data12/ボイス/v_res31094.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「やはり不合格、ですか……」ルナの部屋で、りそなはまだ起きていた。二人でオンラインゲームの話などをしていたらしい。きっとルナが気を使って、服飾の話は避けてくれたんだ。面接を前にリラックスさせようとしてくれていたんだろう。
[p]
[voice storage="data13/ボイス/v_asa31504.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「違うよ、不合格じゃないんだ。面接で加点があれば、合格にしてくれるって言ってた」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data13/ボイス/v_asa31505.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あのお兄様がそこまで言ったんだよ？　すごいことだよ。以前なら絶対に認めようとしなかった、技術の部分であと一歩のところまで迫ったんだから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
それが気休めにしかならないとわかってはいたけど、なんとか勇気づけようと力強く励ました。
[p]
[voice storage="data12/ボイス/v_res31095.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「逆ですよ、もう不合格のようなものです。私は面接で減点される可能性を考えつつ、今日の試験に挑みました」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_res31096.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それだけの技術で納得させなければ、上の兄が私の言葉に耳を傾けるわけがないと……面接なんて、自分の評価を下げるために行くようなものだと思っていました」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
う、りそなはかなり弱気になってる……だけどそれは、僕が一番理解してあげられることだった。今でこそ多少は打ち解けたものの、あの兄を恐れる気持ちは僕たち兄妹が共有していたものだ。どんな無茶な質問や、揚げ足取りが待っているかわからない。意に沿わないことを口にすれば、一般の面接者の何倍もの不況を買うだろう。
[p]
[voice storage="data13/ボイス/v_asa31506.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これからシミュレーションしよう。面接の練習をしようよ。大丈夫、ルナに面接官の役をやってもらおう。きっとお兄様と同じくらい意地の悪い質問をしてくれるよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31334.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どういう意味だ」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data13/ボイス/v_asa31507.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も桜小路家の面接に来た時はとても緊張していたんだ。あの時のルナは突然おかしな質問をしてくるから困ったなあ。さ、やってみよう」
[p]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31335.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「面接の練習は最後でいい。それよりも、りそな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data12/ボイス/v_res31097.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい、なんでしょう」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_lun31336.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実は私も気になっていたことがあるんだ。もしかすると、あの学院長代理が求めているものと一致しているのかもしれない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data13/ボイス/v_asa31508.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31337.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まずはそこをはっきりさせようと思うんだが、少し真面目な話をしてもいいだろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data13/ボイス/v_asa31509.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「良かったね、りそな。お兄様の考えることと近い発想をするルナが居てくれて」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31338.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「真面目な話をすると言ってるだろう。余計な言葉は挟まなくていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
叱られてしまった。
[p]
[voice storage="data12/ボイス/v_lun31339.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本音を言うと、りそな、君と勉強などに関して真面目な話をするつもりはあまりなかったんだ。基本はネット上での友人だし、だからこそ遠からず浅からず、今の関係を続けてこられたという面もある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31340.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お互い説教されたり、自分の考えを否定されるのが大嫌いな者同士だからな。まあへらへらとやっていこうというのが、私と君のスタンスだったのだと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data12/ボイス/v_lun31341.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが君には昨年末に助けてもらった恩があるし、私自身、先輩後輩として、一緒に学院へ通いたいと思っている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_lun31342.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでも君が私の口からは聞きたくないというのなら止めよう。どうだろう、私からの耳の痛くなりそうな忠告を聞いてもらえないか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_res31098.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
りそなは即効で頷いた。ルナの目をまっすぐに見ることはできないけど、それでも下からちらちらと様子を窺っていた。
[p]
[voice storage="data12/ボイス/v_res31099.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「むしろ感謝します。今回は私だってどうしても合格したいので、心に傷を負ったって構いません。どうか厳しいことを、この私に言ってあげてください」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_lun31343.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。頼ってくれてありがとう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_04.png"]
脅えるりそなに対して、ルナは優雅な微笑みで応えた。まるでどこかの国のお姫様みたいだ。というよりも、この二人の会話はとても様になって見えた。お姫様の姉妹が、教訓を授けるために城の一室で話をしているみたいだ。いや、ルナと結ばれるつもりの僕を繋いで、二人は本当の姉妹になるんだ。白の姫と黒の姫。どちらも僕にとって大切な、二人のお姫様だった。だけどりそな、ルナの言葉は時として本当にきっついから覚悟してね。本当に。
[p]
[voice storage="data12/ボイス/v_lun31344.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそながフィリアを進学先として選んだのは、私や夫がいるからだと聞いている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data13/ボイス/v_asa31510.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それなら三年間通えると思ったんだよね？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31100.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はあ。学院内でべったりするつもりはないんですが、なんていうかこう、いるだけでありがたいというかですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
[voice storage="data12/ボイス/v_lun31345.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは別に問題ない、というか勝手に頼る分には興味ないんだが、学院へ通う目的はそれだけか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31346.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「服飾に対して取りくんでみようという気持ちが少しでもあるのかが気になっていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_res31101.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あー……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
りそなが斜めに傾いた。考えたことはあったみたいだ。
[p]
[voice storage="data13/ボイス/v_asa31511.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ないの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31102.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_01.png"]
もうちょっと考える余地があるのかと思っていたら即答だった。
[p]
[voice storage="data13/ボイス/v_asa31512.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、少しも？　本当にないの？　ほんの欠片も？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31103.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「しつこいですね。いや、欠片くらいならあると思いますよ。で、欠片があったからといって何なんですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
本当だ。欠片があったところで、お兄様が納得してくれるとは思えない。
[p]
[voice storage="data13/ボイス/v_asa31513.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そっかあ……りそなが学院へ通いたいと言ってること自体が嬉しくて、その理由はあまり深く考えたことなかった」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31347.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや考えてあげろ。大切なことだろう。むしろ一番近くで聞いてたんだから、君が気付いてあげろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data12/ボイス/v_lun31348.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『志のない者は必要ない』とか普通に言う学院長代理だ。登校できるようになることが目的です、なんて言ったら、その意思に反するのはわかっていたことだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31514.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でもこう言ってしまうと何だけど、ルナやユルシュール様、それと僕もそうだと言いたいけど、この道で必ず何かを成し遂げるという意思を持って入学したひとは全体で見れば少ない側だと思うよ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31349.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それはわかっている。湊や、瑞穂もまあそうか。それぞれの事情を抱えてフィリアに来たことは問題ないと思っている。実際、彼女たちが勉強を疎かにしたことはないしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31350.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だがあれだけのアホな演説をかます学院長代理殿の妹が、教室で自己紹介を求められた時に『不登校を直すために入学しました』で良いと思うのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
確かに良くないなあ。
[p]
[voice storage="data12/ボイス/v_lun31351.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ好意的に見れば、自分がそういう性格だからこそ、逆差別を受けないようにあらかじめ配慮しているつもりなのかもしれないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_lun31352.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仮に服飾生としての目標が曖昧でも、技術さえあれば文句を言う人間はいない。意思か技術か、どちらかがなければ妹が苦しむことになる……そこまで考えているとするのは買い被りが過ぎるとは思うが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31353.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただあの男、ブラコンだろう。シスコンの気があってもおかしくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
りそなが少し引いていた。ドン引きじゃないのは、あの兄に限ってシスコンということはないだろうと言いたいのかもしれない。
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
[voice storage="data13/ボイス/v_asa31515.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど無いものは仕方ないから、それなりの理由をでっち上げよう。面接なんてそんなものだよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31354.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そんなものかもしれないな。ただし、あの学院長代理殿に看破されないだけの理由を用意しなければいけないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
うーん、難しい。僕だったら、あの人に嘘を見抜かれない自信がない。
[p]
[voice storage="data12/ボイス/v_res31104.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「えー……じゃあ絶望的じゃないですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31516.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ぜ、絶望的だと言えちゃうほど服飾に興味がないんだ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31105.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いえ？　たとえば自分の好きなジャンルの服なら作ってみたいとは思いますよ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_lun31355.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなものでいい。その好きなジャンルの服についての話を君の言う上の兄の前で存分にぶち撒けてくればいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data12/ボイス/v_lun31356.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「好きな服のブランドなら三つか四つは並べられるだろう。今から調べたりしなくていい。いま欲しい服、来季の欲しい服について存分に語ってこい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31357.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分がそのブランドに務めた場合を想定して、夢物語を語ってこい。着たい服の話だけをしてこい。多分あの男よりも君の方がその道には詳しい。それならもっともらしく聞こえる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31358.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「服飾の仕事をしたい理由をでっち上げるんだろう？　嘘というものは、事実を一割混ぜるだけで嘘を付いているという自覚が薄くなる。それなら学院長代理殿を騙せるかもしれないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_res31106.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そういうものですか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31359.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は下の兄のどこが好きだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data12/ボイス/v_res31107.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は？　なんですかいきなり。まあ言葉で表せるものでもないんですが、好きになっちゃったものは仕方ないといったところでしょうかでへへ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_07.png"]
[voice storage="data12/ボイス/v_lun31360.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では下の兄のかっこいいと思う点はどこだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_res31108.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「かっこいいと思ったことはありませんね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data13/ボイス/v_asa31517.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「傷付いたよ？」
[p]
[voice storage="data12/ボイス/v_res31109.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「でも強いて言えば、人を疑ったり騙したりしないことでしょうか。下の兄の美しい心は、私が最も憧れる部分でもあります」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_00.png"]
[voice storage="data13/ボイス/v_asa31518.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそな……ありがとう。ちょっと胸にじんときた」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31110.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「抱いてもいいですよ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_04.png"]
[voice storage="data12/ボイス/v_lun31361.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では次に、上の兄のどこが好きだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data12/ボイス/v_res31111.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「は？　いえあの、ごめんなさい。好きになれる要素がないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_07.png"]
[voice storage="data12/ボイス/v_lun31362.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では上の兄のかっこいいと思う部分はどこだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_res31112.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ないです。強いて言える部分もないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_05.png"]
[voice storage="data13/ボイス/v_asa31519.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様を誉めるなら、外見は普通にかっこいいと思うよ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31363.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data12/ボイス/v_res31113.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ないですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_09.png"]
断定された。背も高いし顔もいいし、一体兄の何が駄目だと言うんだろう。
[p]
[voice storage="data13/ボイス/v_asa31520.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあ外見は人の好みに拠るってことでいいけど、それ以外でも、僕なら何個でもお兄様のかっこいい部分を言えるよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31364.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言わなくていい、いまここで話してる議題は、学院長代理殿を出来る限り褒めてみようの会じゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data12/ボイス/v_lun31365.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそな、わかっただろう。完全なる嘘は通用しないが、強いて言える嘘にはひとの心を動かすだけの力がある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data12/ボイス/v_lun31366.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「強引に捻りだした『大蔵遊星のかっこいい点』については、たとえ嘘でも、本人は気持ちよさそうに聞いていただろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data13/ボイス/v_asa31521.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、嘘じゃないよね？　りそなの本音だったよね？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31367.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「完全な嘘と少し真実の混じった嘘の差は大きい。強いて言える好きなブランドがあるなら、徹底してゴスロリについてだけ語れ。言ってることがヤバければヤバいだけ、あの男は君の愛を認める」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data12/ボイス/v_res31114.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そ、そんな簡単にいくものでしょうか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_lun31368.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今から付け焼刃で好きなものをでっち上げるよりも、遥かに合格の可能性は高くなるだろう。というより簡単じゃない。好きなものを好きというのは難しいものだぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data12/ボイス/v_lun31369.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実際、好きなものをどれだけ好きか語る時に、大抵は相手に引かれないことを意識して喋るだろう。その殻を破れ。気持ち悪い人になれ。ネット上で語るのを想定して喋れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data12/ボイス/v_lun31370.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ、りそなが一番気持ち悪いのは私の夫について語る時だな。ゴスロリを彼だと思って好きなだけ語れ。きっとそれなら伝わる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_04.png"]
[voice storage="data12/ボイス/v_res31115.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「えー、ゴスロリになら抱かれてもいいとか、ゴスロリとなら結婚してあげますとか言うんですか。ええ確かに気持ち悪いですね。なるほど、これか」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
僕への好意は特に否定しないみたいだけど、ここは喜ぶべきところなんだろうか。
[p]
[voice storage="data12/ボイス/v_res31116.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「でもゴスロリのために、ルナちょむみたいにアトリエで引きこもったり、兄のように性別変えてまで入学するかっていうと、そこまでの気持ちはないですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_lun31371.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それ面白いな。いっそ男子部へ放りこもう。とても面白いことになりそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data12/ボイス/v_res31117.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「い、嫌ですよ。あ、でも、兄の隣の席限定なら考えないこともないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_05.png"]
[voice storage="data12/ボイス/v_lun31372.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「兄の隣か。案外それなら認めてくれるかもしれないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_res31118.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「えっ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_07.png"]
男子部？　女子部に比べて人数が不足してるから枠があるとか？
[p]
[voice storage="data13/ボイス/v_asa31522.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそなはズボンでも似合うと思うよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31373.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんのフォローだ。違う、兄と言っても君じゃない。りそなが言うところの上の兄だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[voice storage="data12/ボイス/v_lun31374.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院長室であの男の隣に机を並べて勉強しますと、そこまでの覚悟を見せたら認めてくれるかもしれないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data12/ボイス/v_res31119.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いいいいいやですよ。上の兄が認めるわけないと思いますけど、それでも嫌ですよ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_05.png"]
[voice storage="data12/ボイス/v_lun31375.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。あの男は擦り寄ってくる人間には案外甘そうだと思ったんだが、駄目か。まあ学院長代理でもなくなると言っていたしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data12/ボイス/v_lun31376.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なら学院長代理ではなく、適当なお嬢様のメイドになってでも入学すると脅したらどうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31377.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大蔵家の人間がメイドになるような真似をあの男は許さないだろう。それでも四月からなら、あの男は手出しできないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_lun31378.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここで落とすならそのくらいのことはしてやるぞ、という気概を見せろ。何しろうちの旦那はそれをやったんだ。このめんどくさい私の下で、約一年間をメイドとして過ごしたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data12/ボイス/v_lun31379.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『私を落とすとヤバいことになるぞ』という空気を匂わせろ。一瞬でも怯んだら負けだ。何しろ相手は頭のネジが一本飛んでる人間だ。自分もネジを飛ばせ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data12/ボイス/v_res31120.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それで本当にやれって言われたらどうしましょう」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[voice storage="data12/ボイス/v_lun31380.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の金の力で、紅葉を特別待遇の生徒として一年生からやり直させる。金さえ積めばなんとかなる。私はまた新しいメイドでも探すよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31381.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「つまり君は、メイドのメイドとなるわけだな。性別を変えるよりはマシだと思うが、その程度の苦労をしてでも入学したいという気持ちはあるんだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_04.png"]
[voice storage="data12/ボイス/v_res31121.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ん、むむむ……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_05.png"]
[voice storage="data12/ボイス/v_lun31382.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の兄は女装とメイドの二重苦に耐えたぞ？　その半分で音を上げるつもりか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data13/ボイス/v_asa31523.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ、あまり脅さないで。そこまで追いこまなくても、他にも方法があるかもしれないし」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31122.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「い、いえ、現状の策としてはそれでいきましょう」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31524.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、本気で？　じゃあメイドやるの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res31123.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ま、万が一の場合はやります。血の繋がった母を騙してでもやってみせます」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_05.png"]
[voice storage="data12/ボイス/v_lun31383.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よく言った。君のサイズの当家のメイド服を用意して待っていよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_04.png"]
[voice storage="data12/ボイス/v_res31124.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いえあの、学院にメイドとして通うことになっても、このお屋敷でメイドをするわけではありませんからね？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_09.png"]
[voice storage="data12/ボイス/v_lun31384.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそながメイドになったら何をさせようかな……まずは朝日と並べて、性的なポーズを取らせよう。とてもわくわくする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data12/ボイス/v_res31125.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「え、ちょ、なんですかこの変態的発想。ドン引きなんですが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[voice storage="data12/ボイス/v_lun31385.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その気の強いところが好感度高しだ。楽しみにしている、フフフ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_14.png"]
[voice storage="data12/ボイス/v_res31126.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あの……ほんと、別れろとまでは言いませんが、付き合い方は考えた方がいいですよ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data13/ボイス/v_asa31525.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。だけどルナは素敵なひとだから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
今だって、りそなの入学のために、色々と打てる手を考えてくれたしね。とりあえず一つの打開策が見つかり、りそなは少し気が楽になったみたいだ。だけど他にも方法はないか、最後まで頭を使おうと眠くなるまで三人で話しあうことにした。
[p]
[voice storage="data12/ボイス/v_lun31386.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼がシスコンだという確証があれば、露骨な贈り物をして態度を軟化させるという手もあるんだがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[voice storage="data12/ボイス/v_res31127.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いえ……それはないと思いますよ。いや本当にないんです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_06.png"]
「私と兄は違うんです」「あの人は妹より弟が好きな変態なんです」と、りそなは力説していた。でも僕はお兄様が変態だなんてことはないと思うよ。
[p]
[voice storage="data12/ボイス/v_lun31387.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だったらいっそのこと、愛する弟がバレンタインのチョコレートでも差しだして頼めば、少しは基準が甘くなるんじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[voice storage="data12/ボイス/v_res31128.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ありえそうで怖いですね……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31526.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありえないよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
この人たちの頭の中はどうなっているんだろう。いくらなんでも、お兄様はそこまで甘い人じゃない。
[p]
[voice storage="data12/ボイス/v_res31129.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あ……というか明日……いえもう今日ですよ。バレンタインなんですよね。準備はしていたのに、素で忘れてました」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_07.png"]
[voice storage="data12/ボイス/v_lun31388.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。ブラコンの君にしては奇跡的なことだな。それほど受験に意識が向いていたのだから、立派じゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data12/ボイス/v_res31130.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いやいやこれが中々どうしましょう。愛情込めた手作りチョコを作る予定だったのに、このままでは間に合いません」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_03.png"]
[voice storage="data12/ボイス/v_res31131.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今から部屋へ戻って作ってきますね。明日、面接が終わったら、帰りにまたこちらへ寄らせてください」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_02.png"]
[voice storage="data12/ボイス/v_lun31389.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「は？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_07.png"]
[voice storage="data12/ボイス/v_res31132.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃ、一旦帰ります。見送りはいいです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31390.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや君、明日面接だろう。この時間に帰って、着いた時間からお菓子を作るって、それは本気でやめておけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_06.png"]
[voice storage="data12/ボイス/v_res31133.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「だって今からじゃないと本気で間に合わないんですよ。明日になったら下の兄と私の合格祝いで、一晩中こちらのお屋敷でご厄介になる予定ですから」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_08.png"]
[voice storage="data12/ボイス/v_lun31391.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　受かるのが前提になっている？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data12/ボイス/v_res31134.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい、受かります。なんかこう、私にしては珍しくポジティブ思考に切り替わってますから。いい流れなんじゃないかなーと思うんですよね。私が前向きになるなんて珍しいから、きっと大丈夫です」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_04.png"]
[voice storage="data12/ボイス/v_res31135.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今から部屋で一人になって、面接で何を話すか頭の中をまとめてきます。なんて、まあ、そこまで真剣になってると思われるのは癪なので、チョコ作ることにしておきます」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_0_00.png"]
話しながら、りそなは荷物をまとめ始めた。わざわざ運んできてもらったのにすみませんと、僕にお詫びをしてくれた。いいのに。
[p]
[voice storage="data12/ボイス/v_res31136.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃ、話に乗ってくれてありがとうございました。明後日は土曜日じゃないですか。明日は一晩中ルナちょむの部屋で語りあかしますから。覚悟キメといてください」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_1_00.png"]
[voice storage="data12/ボイス/v_lun31392.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった。君の好きな激辛スナックでも用意してお待ちしておこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_04.png"]
[voice storage="data12/ボイス/v_res31137.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いいですか、私がいないのは今夜だけですよ。今夜だけですからね。ではハッピーバレンタイン」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_5_1_01.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[layopt layer=5 page=fore visible=false]
深夜にも関わらず、僕ではないお世話係を迎えにこさせて、りそなは車の発進音を残して帰っていった。
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data12/ボイス/v_lun31393.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……やたら今夜『だけ』を強調していたが、私たちに気でも使ったつもりか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
ルナは呆れ顔だった。僕も少しだけりそなを心配する気持ちはある。でも。
[p]
[voice storage="data13/ボイス/v_asa31527.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「気を使う形になったのは偶然で、やっぱり本人の言ってた通り、一人で真剣に面接のことを考えたかったんじゃないかな？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
それなら光はある気がする。お兄様も一筋縄じゃいかない人だけど、その自分を相手に堂々と渡りあうことができれば、りそなの本気がどの程度のものかわかってくれるんじゃないかと思う。もし喜んでくれるなら、りそなが合格した暁には、僕からもお兄様に贈り物をした方がいいのかな。ネクタイだったりすれば使ってもらえるかもしれない。あ、というか僕もルナに用意してるんだ。偶然とはいえ、せっかくりそなが気を利かしてくれたなら、いま渡してしまおう。でも空気が完全に恋愛のものとなってしまう前に。
[p]
[voice storage="data13/ボイス/v_asa31528.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ。せっかく二人きりになったから、確かめておきたいことがあるんだけど、いい？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31394.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだろう。愛の深さでも確かめたいのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31529.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはもう分かりきってるからいいよ。それより先月にお願いしたこと。観桜会の案内のことだけど、お兄様以外に届いてるひとはいた？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31395.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああ、本家の観桜会か。そうだな、私からではなく、ユーシェや瑞穂を通して確かめてもらったが……参加の返事をした常子さんや勝子さんの話によると、やはり案内は届いているらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data13/ボイス/v_asa31530.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……そうなんだ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
お兄様の杞憂であって欲しいと願ったけど、桜小路のご両親は、ルナが参加することを本当に快く思っていないのだろうか。単に不備や手違いがあったのだと思いたい。だけどいくら関西や海外の人間だからと言って、娘と同じ学院へ通っているユルシュール様や瑞穂様に招待状が届いていないのもどうなんだろう。ああ駄目だ、少し不安要素があるとネガティブになるのはよくない。
[p]
[voice storage="data12/ボイス/v_lun31396.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「常子さんや勝子さんの話では、毎年、案内状の後に、正式な日程が送られてくるらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31397.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「確認するのはその日程の連絡がなかった時でいい。焦る必要はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data13/ボイス/v_asa31531.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ルナの口調に動揺は見られなかった。彼女は両親との関係は割りきっていると明言している。だけど本家の話になると、普段はまっすぐに強い僕の恋人が、どうしても寂しそうに見えるのは何故だろう。僕の受け止め方がいけないのだろうか。もし案内状が来ていなければこうなることは覚悟していたけど、二人とも言葉を失ってしまった。できれば次の話題に移りたい空気だ。その手頃な話は元から用意してあった。すぐ明るい気持ちに切り替えよう。
[p]
[voice storage="data13/ボイス/v_asa31532.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうだルナ。実はルナに渡したいものがあるんだ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31398.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「渡したいもの？　ああもしかして、バレンタインの贈り物とかそういうものか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data13/ボイス/v_asa31533.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。せっかくの記念日だから、乗っておこうと思って」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31399.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さすがヨーロッパ出身だな。バレンタインの贈り物は、男性からが標準のお国柄か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31534.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ううん。意識がナチュラルに朝日の状態だった」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31400.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大丈夫か君」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31535.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「実はさっき作ったばかりなんだけど、受け取ってもらえるかな。深夜だし、食べるのは明日でもいいから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31401.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー。いや、というかだな。ちょっと待ってもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_06.png"]
キッチンへ向かおうとする僕をルナは引きとめた。
[p]

*SecneBack
[qlie tag="branch1" arg=""]
[qlie tag="branchjmp" arg=""]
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
[jump storage="scenario/アフター/L32_01C1.ks" target="*MAIN"]
