; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"お兄ちゃんは使用人\"|\"８月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L08_01C.ks" target="*MAIN"]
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
[playse storage="data5/効果音/ミシン・電動.ogg" channel="1" loop="true"]
ぬぐぐ、ハードチュールを重ねて縫うと固い……しかもこの後ギャザーもあるのに……あっ、針が折れッ！？
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
[playse storage="data5/効果音/se515.ogg" channel="1"]
工業用ミシンの針が折れた……それじゃあどうやって縫えばいいんだろう。針が悪かったのかな。レザー用の針に変えてみた方がいいのかも。
[p]
[voice storage="data1/ボイス/v_lun3390.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おはよう、朝日。探してもいないと思ったら、朝から衣装を作ってたのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa2472.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。おはようございます、ルナ様。衣装製作と言っても、瑞穂様に試着していただかないと次へ進めないので、パニエを作っていたのですが」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3391.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仮縫いのときに使用していたやつがあるじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2473.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せっかくなので、全て手作りにしてしまった方が良いかと思いまして」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3392.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はもしかして、私よりも妥協しない性格なのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_06.png"]
やや呆れた声を出しながら、ルナ様は僕の手からパニエを取りあげていじり始めた。縫い目の線をしっかり確かめてる……ルナ様は僕が妥協しない性格だと言ったけど、目の前でこれだけチェックをされたら妥協のしようがないと思う。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data1/ボイス/v_lun3393.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっ。私は製作をしにここへ来たんじゃない。もうすぐりそなが来るのに、君がいないから呼びに来たんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[voice storage="data11/ボイス/v_asa2474.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、もうそんな時間ですか？　申し訳ありません、意識が衣装の方に集中してしまい……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
本当だ、９時半だ。りそなが来るのは１０時と言っていたのに、迎える仕度の手伝いを全くしていない。
[p]
[voice storage="data11/ボイス/v_asa2475.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、すぐに準備いたします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3394.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、お茶や紅茶の仕度はできているから問題ないんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa2476.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では八千代さんに全て任せてしまったのですね。後で謝っておきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3395.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、君は衣装製作をしていたんだから、そこに謝る必要はない。ただ一つ気になっているのは、君は私への態度と比べて、りそなに対しては割と冷淡だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2477.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3396.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これから来るというのに、あまり気にしてなかったように見える。前の雇用主だろう？　それとも、雇用関係が終わればそんなものかと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
あ、しまった。そういえば僕は、ここへ来る前はりそなに仕えていたという設定だった。実際には妹だから、どうしても肉親らしい気安さが出てしまい、ルナ様はそこが気になったみたいだ。ここで「りそなにはそうでも、ルナ様には違います」なんて言っても説得力皆無だ。だけどルナ様に不義理な人間だと思われたくない。どうしよう。
[p]
[voice storage="data11/ボイス/v_asa2478.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそな様とは、電話番号も交換していて、メールなどのやり取りも頻繁なので……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3397.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「電話？　それとメール？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
ルナ様の目が丸くなった。元雇用主と、関係が終わってもプライベートな付きあいをするのは意外だったのかもしれない。確かにお兄様が役員を務める企業を見ても、彼の部下でお兄様と個人的に仲良くしてる人の話は聞いたことがない。あの人の場合、少し特殊な気もするけど。
[p]
[voice storage="data1/ボイス/v_lun3398.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は朝日からメールをもらったことがないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa2479.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。一緒に住んでいますから、メールを送る用件があれば直接お部屋へ伺います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3399.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっともだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は仮縫いの衣装をいじりながら少しだけ黙った。だけどすぐに躊躇いがちな大きさで口を開く。
[p]
[voice storage="data1/ボイス/v_lun3400.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも君がりそなに送るメールの内容は『用件』という単語が使われるほど堅苦しい内容なのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa2480.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　いえ、他愛のない近況などですが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3401.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。ところで近況を伝えに、わざわざ部屋を訪れたりはしないな。まあ雑談をしに部屋を訪れることはあるかもしれないが、君からは特に用事もなく私の部屋へやってくることはできないしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
これは……ルナ様、メールをしてみたいのかな。僕は黙ってポケットからケータイを取りだした。ルナ様の目の前でメールを打つ。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1" loop="2"]
[voice storage="data1/ボイス/v_lun3402.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何をしている？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa2481.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。知人に近況などを伝えるメールを」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3403.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここは圏外だ、メールは送れない。大体、主人の前で断りもなく携帯電話を開くとは何事だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa2482.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3404.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代に言って注意させるところだが、すぐに客人が到着するから今日はもういい。りそなを迎えに玄関へ行くぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[layopt layer=1 page=fore visible=false]
ルナ様は一人でずんずか階段を上りはじめた。慌てて後を追いつつ、懲りずにケータイを取りだして文章を作る。
[p]
[playse storage="data5/効果音/se225.ogg" channel="1"]
[playse storage="data5/効果音/se649b.ogg" channel="2" loop="4"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
当然アトリエからは送れなかったが、階段の途中で電波は最大になった。そこでパネルの送信と書かれた部分に触れる。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3405.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、メール？　フン、どうせ仕事関係の業務的なメールだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[playse storage="data5/効果音/se649a.ogg" channel="2"]
仕方ないな、と言った体でルナ様はケータイを確認した。ここからだと何のメールを見ているのかわからないけど、僕が送ったものだとすれば内容はこうだ。
[p]
[voice storage="data11/ボイス/v_asa2483.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様への初メールです＼(^o^)／喜んでいただけたでしょうか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[facehide]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se814.ogg" channel="2"]
ルナ様はケータイをしばらく見つめていた。心持ち、頬が赤い。こういうときに肌が白いと目立って大変だな。
[p]
[image layer=1 page=fore storage="data9/立ち絵/ルナ/lun_s_3_2_10.png"]
[faceimg show="true"]
[voice storage="data1/ボイス/v_lun3406.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[voice storage="data11/ボイス/v_asa2484.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3407.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「顔文字がかわいくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa2485.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことありませんよ。大人気です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3408.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はもっとかわいい顔文字を使うんだ。後で見せてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2486.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。楽しみにしておきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
よかった、喜んでもらえたみたいだ。りそなへの不義理疑惑も解消できたし、ルナ様からのメールも楽しみで一石三鳥だ。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa2487.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「本日はこの炎暑の中、ようこそ当家へお越しくださいました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_res3010.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「どうも。久しぶりです……少しやつれましたか」
[p]
[voice storage="data11/ボイス/v_asa2488.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことはないと思いますが……ささ、ルナ様もお待ちかねです。ご案内いたしますので、どうぞこちらへ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
直接の連絡を受けたからには君が出迎えるべきだろう、とルナ様から言われ、りそなの応対は僕が任された。向かう先はルナ様の部屋。普通は応接室を使いそうなものだけど、りそなは気の置けない友人だから、自室でもいいらしい。そんなわけで階段を上が……ってたのに、後ろからぐいと襟を引っぱられた。
[p]
[fx kind="effect" motion="左右"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2489.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んぐっ！　り、りそな様、後ろから襟を掴まれると苦しいです。喉元いっぱいいっぱいです」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_l_0_0_05.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3011.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「誰もいない階段でしか話ができないからです。他のメイドさんたちに会話が聞こえても困るでしょう」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2490.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは困るけど……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3012.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あの、怖いくらいメイド業が板についてますけど、それでいいんですか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_09.png"]
[voice storage="data11/ボイス/v_asa2491.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろんよくないけど、完璧になりきれって教えてくれたのはりそなだよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3013.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ええまあそうなんですが。そうなんですが、血の繋がった兄のそんな姿は正直キモいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_08.png"]
[voice storage="data11/ボイス/v_asa2492.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなこと言われてもどうしようもないよ。だって僕はルナ様のメイドなんだし」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_07.png"]
[voice storage="data1/ボイス/v_res3014.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「い、妹の前で躊躇せずにメイドとは……どこまで染まってるんですか」
[p]
[voice storage="data11/ボイス/v_asa2493.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だってルナ様は、本当によくしてくれてるから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3015.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「心から今の環境を受けいれ始めている……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_l_0_0_05.png"]
りそなの眉間に溝が生まれた。その目がキッと細くなる。
[p]
[voice storage="data1/ボイス/v_res3016.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄は一度やはり我が家へ帰るべきです。そうでないと、心から女になってしまいます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_09.png"]
[voice storage="data11/ボイス/v_asa2494.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「心から女になりきれって言ったのはりそななんだってば」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3017.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「だったら同じ私が、今の状態は危険ですと言えば納得してくれるはずじゃないですか。一度ガス抜きをしましょう。実家で男としてのリハビリをしましょう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_l_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2495.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは無理。衣装製作が本当に忙しいんだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3018.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「嘘でしょう？　本気で帰ってこないつもりですか？」
[p]
[image layer=2 page=fore storage="data9/立ち絵/大蔵りそな/res_l_0_0_06.png"]
[voice storage="data11/ボイス/v_asa2496.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3019.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「もう長いことネトゲも放置してますよね？　ギルドの皆からも見捨てられてしまいましたよ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_09.png"]
[voice storage="data11/ボイス/v_asa2497.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、僕のアカウント消しちゃっていいよ。もうオンラインゲームは二度とやらないと思う。服を作ってる時間の方が楽しくて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_l_0_0_05.png"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[voice storage="data1/ボイス/v_res3020.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「兄が廃人を廃業しようとしている……！」
[p]
[voice storage="data11/ボイス/v_asa2498.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こふっ……りそな、力が強く……呼吸が……死んじゃう……」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se124.ogg" channel="2"]
[voice storage="data1/ボイス/v_res3021.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹、こうしてはいられないです。ルナちょむに直談判してきます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_09.png"]
[cm]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se112.ogg" channel="2"]
案内役の僕を放りすてて、りそなはとっととルナ様の部屋へ向かってしまった。まるで勝手知ったる自分の家。作法的なものを忘れて、ドアを何度もノックしてる。
[p]
[playse storage="data5/効果音/se229.ogg" channel="1" loop="true"]
やがてドアが開き、勝手に一人で入っていってしまったので、僕も慌てて階段を駆けあがった。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[stopse channel="2"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2499.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、申し訳ありません。お客様の案内の役目もこなせず……」
[p]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
空気重い。気の置けないほど仲がいいはずなのに、何故か直接会うと話をしようとしない二人だった。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2500.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……ルナ様、以前にお会いしたのは一ヵ月以上前のことですし、ご挨拶などされてはいかがでしょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3409.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「聖剣グレタカリバーを売ってくれ。世界に五本しかない剣を三本もガメてるんだろう？　もうとっくに他のプレイヤーにもバレている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
本日、りそなに対して初のお言葉がオンラインゲームの話ですか……。僕たち三人が共通してプレイしてるオンラインゲーム「　[ruby text="ウイング・クエスト・ポータブル"]Ｗ・Ｑ・Ｐ[/ruby]　」は、同じギルドのメンバーで親密度の値が高い相手だと、アイテムの譲りあいができる。
[p]
[voice storage="data1/ボイス/v_lun3410.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これ以上がめ続けると、君の評判を下げるだけだ。事実　[ruby text="ウイング・クエスト・ポータブル"]Ｗ・Ｑ・Ｐ[/ruby]　関連の掲示板で君の名前が挙げられたり、つぶやかれたりしているのを目撃している。今が譲り時だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
正確には、りそなががめていたのは五本です。先月、いらないよと言ったのに僕にニ本くれたので三本になりました。ちなみにりそなの親密度一位が僕。ルナ様が手に入れられなかったのは、きっと八千代さんに任せるのを忘れるほど、デザイン画を描くことに集中していたせいだ。ちょうどショー用のデザインを決める前日にアイテムが解放されたから。というか僕はオンラインゲームを辞めるつもりだし、ルナ様が喜んでくれるなら譲りたいんだけど……それはりそなが怒るだろうし、オンライン上だと僕とルナ様は面識がないからそれはできない。
[p]
[voice storage="data1/ボイス/v_lun3411.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「金に糸目はつけない。１０００万　[ruby text="グレードル"]Ｇ[/ruby]　でどうだろう、リアルマネーなら　[ruby text="グレードル"]Ｇ[/ruby]　の十分の一を出す」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3022.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむの生声を久しぶりに聞きました。それに免じて超特価で売ってもいいです。他人に」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun3412.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くっ、私の足元を見るとは……わかった、２０００万　[ruby text="グレードル"]Ｇ[/ruby]　出す。別のレアアイテムを付けてもいい。神槍ゲイボルグでどうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3023.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむが人に頼みごとをするとは珍しいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun3413.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頼んでない、交渉だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3024.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そうですか。でもいくら積まれたところで、売るつもりはありません」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun3414.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ああ、ＷＱＰの話でみるみる険悪に。場を取りもつのも僕の役目だ。ここは何かおいしいものでも口に入れれば、明るい話題でも生まれるんじゃないかと考えた。
[p]
[voice storage="data11/ボイス/v_asa2501.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そうだ！　ただいまお茶とお菓子をお持ちいたします！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
キッチンに、僕の故郷で設立された会社の紅茶がある。それを見れば共通の思い出が浮かんで、りそなの機嫌が直るんじゃないかと思いついた。それとルナ様の好きなピエラナイ・エルメのマカロンも用意してある。きっと二人とも笑顔をみせてくれるはずだ。そのあとで僕が楽しい話題を振ればいい。
[p]
[voice storage="data11/ボイス/v_asa2502.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すぐに用意いたしますので、少しだけお待ちくださ――」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3025.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「提案ですが、売るのではなく交換条件といきましょう。グレタカリバーをただであげますから、このひと一週間返してください」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
えっ、僕？僕の一週間分の時間は２００万円の価値かあ……ちょっと評価が過剰すぎる気がした。
[p]
[voice storage="data1/ボイス/v_lun3415.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「断る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
僕の価値が２００万円を超えた。
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3416.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は私の衣装製作に欠かせない人材だ。この人の時間を一日足りとも他人に譲るつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3026.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむの方が、私よりよほどがめついじゃないですか……三年間一緒にいるのだから、少しくらいは返してください」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun3417.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫌だ。それと勘違いしてもらっては困る、朝日は私のものだ。『返す』ではなく『貸して』くださいと言ってもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
りそなの眉がギリリと歪む。だけどルナ様に仕えている立場の僕には妹のフォローができない。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res3027.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「どこまで強欲なんですか。もはや許せません、このままでは　[ruby text="ウイング・クエスト・ポータブル"]Ｗ・Ｑ・Ｐ[/ruby]　の世界に血で血を洗う大規模な戦争が巻きおこりますよ。私の勢力とルナちょむの勢力で決闘です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data1/ボイス/v_lun3418.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「構わないが？　もっとも　[ruby text="ウイング・クエスト・ポータブル"]Ｗ・Ｑ・Ｐ[/ruby]　の世界だけで済めばいいがな。私のギルドのメンバーには警察関係者も数多くいる。彼らが本気を出せばリアル世界に干渉して、大人げない圧力をかけることも……ククク」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2503.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お二人とも紅茶はいいのですか？　お菓子もありますよ？　マカロンおいしいですよ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3028.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむは、随分と私を甘く見ているようですね。先日、私たちのギルドのオフ会がありまして、どうやら自衛隊員が数多く参加しているようです。中には幹部もいるそうで、彼らを怒らせればどうなるか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun3419.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう？　君とは仲良くやっていけそうだと思ったが、どうやら見込み違いだったようだ。いや実に楽しくなってきたじゃないか。今日から金の力にものを言わせて、有名プレイヤーの買収をするとしよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3029.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ならこちらは金の力にものを言わせて、私の味方が全体の参加者の三分の二を超えるまでに陣営を膨らませてみせましょう。質より量で圧倒してやります」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
なんだか無関係な参加者のリアル生活まで脅かすような事態になってきた。この二人、よく今まで喧嘩せずにいられたなと思う。
[p]
[voice storage="data11/ボイス/v_asa2504.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、いけません。あまりオンラインゲームに力を入れられては、衣装製作が遅れてしまいます。この際、アカウントを捨ててしまってはいかがでしょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_res3030.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「なっ！？　ルナちょむのアカウントを捨てるなんて、そんなことをしたら、私の張りあいがなくなってしまうじゃないですか。馬鹿なことを言わないでください、あなたは一体誰の味方なんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[playse storage="data5/効果音/se809.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2505.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昨日から言っている通り、私はいつでもルナ様の味方です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3420.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res3031.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ああっ……」りそなは両手を目蓋に被せて天を仰いだ。どうして何度も言ってることを聞いたんだろう。
[p]
[voice storage="data1/ボイス/v_lun3421.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、よくはっきりと言った。とても清々しい気分だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2506.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。この三年間は、全ての時間をルナ様と共にできればと思っています」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
ルナ様が満足気な顔を浮かべつつ、こいこいと手招きするので側まで寄った。目の前まで立つと、腰にしゅるりと腕が巻きつく。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[playse storage="data5/効果音/se211.ogg" channel="1"]
りそなに見せつけるように、ルナ様は僕の体へ頬を寄せた。そんな子どもみたいな主人がかわいくて、僕も彼女の肩へ両手を載せた。りそなが涙目になっていて、ちょっとだけごめんなさいと思った。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun3422.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここまでのやり取りが全てままごとに思えるほどの完全勝利だな。そう、要は君が製作と休養とどちらを選ぶかのシンプルな選択だったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2507.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。今は衣装製作以外のことは考えられません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3423.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もういい朝日。いい、いいんだ。何も言うな。私に敗者をいたぶる趣味はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3032.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あの人は、いつの間に心の芯からルナちょむの使用人に……しかもそのことをまるで拒否していない」うん。最初は色々な葛藤があったけど、三年間はルナ様の使用人でいるって決めたんだ。この人は僕のご主人様。誰に聞かれても否定するつもりはないよ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res3033.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「わかりました、もういいです……この分だと、お正月も帰ってこないのでしょう。こうなれば、やはり来年になったら私も入学するしか……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data1/ボイス/v_lun3424.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いい家庭教師を紹介しよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3034.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃあいまルナちょむが抱きついてる使用人で」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun3425.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは断る。朝日に会いたければ、また遊びに来るといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3035.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いいです。しばらくはオンラインの生活もやめて、真面目に服飾の勉強します」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_asa2508.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……来たばかりなのに、もうお帰りになられるのですか。まだお茶の一杯もお出ししておりません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
帰り支度を始めていたりそなは、恨めしそうに僕たちを睨んだ。というよりも僕を見ていた。
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data1/ボイス/v_res3036.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんなイチャっぷりを見せつけられながら紅茶を飲んでも美味しくないです。むしろ世界最高級の茶葉を使って、世界最高級の[ruby text="バトラー"]執事[/ruby]が入れたお茶でも不味くなりそうです」
[p]
[voice storage="data1/ボイス/v_res3037.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「つまりそこの主従二人は、客の前で堂々とイチャつくなって話です」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa2509.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
りそなから見れば肉親が女性と抱きあってるわけで、確かにあまり見たくない光景かもしれない。僕もお兄様やお父様が見知らぬ女性と抱きあってたら気力が減退すると思う。言えないけどごめんね。
[p]
[voice storage="data1/ボイス/v_res3038.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃ、帰ります。見送りはいいです」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data1/ボイス/v_lun3426.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな水くさいことを言わないで欲しい。朝日、二人で玄関まで見送りに行くぞ。さ、抱っこしてくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_res3039.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「イチャこいてるあなた方を見たくないからいらないと言ってるんです。来るなら二人とも自分の足で歩いてください。てか来るな」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
でも結局、ルナ様は僕に抱っこされずりそなを見送った。やっぱり普通に仲がいいみたいだ。
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se234a.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3427.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしりそなは随分と君にご執心だったな。まさか不純な関係でもあるのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2510.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なななないですないです。あったら大問題です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se221.ogg" channel="2"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun3428.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ同性で恋愛をするとなると世間体はよくないな」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
いえ、近親相姦です。
[p]
[voice storage="data1/ボイス/v_lun3429.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあでも私は、他人がする分には嫌悪感を持たないから安心していい。我が国では認められてないというだけで、然るべき国で籍を入れるなら何の問題もない。マサチューセッツ州では同性で結婚ができるらしいぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2511.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ですが現在その予定はありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="2"]
同性婚は認められても、近親婚を認める国はありませんので。ただ、結婚はさておき、りそなが僕のことを気に入ってくれてることは知ってる。後でフォローのメールだけは入れておこう。
[p]
[voice storage="data11/ボイス/v_asa2512.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでは、アトリエに戻ります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3430.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああそうだな……っと少し待て」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2513.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3431.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さっきは悪ふざけで過剰なスキンシップをしてすまなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2514.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……いえ、そんなことは」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
あるのかな？というより、今までにも似たようなことはあった気がするけど、どうして今だけ？　言われてみれば、普段よりも密着度が高かった気はするけど。なんだろう。改めて意識すると、ルナ様から抱きしめられたという事実が意外だ。水着のときも驚いたけど、肌が触れる、見えるのに抵抗がある人なのに。
[p]
[voice storage="data1/ボイス/v_lun3432.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「不快だったか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2515.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。そんなことはありません。本当です、嫌じゃないです。嫌ならきちんと嫌だと言います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3433.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それならいいが、どうもりそなに対しては、私の負けず嫌いが特に酷い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2516.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんですか？　それはやはりオンライン上でライバルだからでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3434.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや今回の件に関しては、彼女が君の元雇用主だからだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2517.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3435.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君とりそながどの程度仲が良かったのか知る術はないしな。つい、私の方が朝日と仲がいいんだと見せつけたくなって、過剰なスキンシップをはかってしまった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun3436.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなことは仲がいいことの証明にはならないと、わかってはいるんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2518.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そう……だったんですか？」
[p]
[voice storage="data1/ボイス/v_lun3437.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだった。自分のものアピールしたくなった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2519.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ルナ様のもの、ですが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
というよりも、思いだすと恥ずかしいです。抱きしめられたときは、自然と意識してなかったのに。うー……ん。なんだろうこの落ちつかなさ……。
[p]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2520.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3438.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……まあその、お詫びというわけじゃないんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2521.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3439.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なにか朝日に与えたいと思うんだ。りそなの前で私をはっきり選んだことも嬉しかった。希望があれば何でも言っていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2522.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何でも……え、何でもですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3440.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嬉しそうだな。目を輝かせるほど欲しいものがあったのか。メイド長の座とか、今後の人間関係に支障が出そうなものはやめてくれよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2523.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私だけのために描いた、ルナ様のデザイン画が欲しいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3441.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何でもと言ったのにそれでいいのか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ルナ様の声には、明らかに呆れの色が混じっていた。ただ、呆れを混ぜる本体の色は、嬉しかったみたいだ。小さな息とともに、ルナ様は優しく微笑んでくれた。
[p]
[voice storage="data1/ボイス/v_lun3442.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は本当に私のデザインが好きだな。普通なら気でも使ったのかと勘繰るところだが、朝日から言われると素直に嬉しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2524.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい大好きです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
何故かルナ様は僕から一歩分遠ざかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun3443.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ『私のデザイン画が大好き』か……すまない、君の百合疑惑がまだ晴れてなかったんでな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2525.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もしかして、私がルナ様のことを好きだと言ったように受けとられて？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3444.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いちいち説明するな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2526.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3445.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「アンニュイに目を逸らすな。頬を染めるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa2527.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大人しくアトリエでルナ様をお待ちしています」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3446.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな従順な犬のように……くそ、かわいいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ルナ様は「犬がイメージから離れない」とぶつぶつ呟きながら階段を上っていった。色々な犬種があるけど、僕のイメージはなんだろう。そして犬をテーマにした服ってどんなデザインになるんだろう。
[p]
[layopt layer=1 page=fore visible=false]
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
[jump storage="scenario/本編/L08_01C.ks" target="*MAIN"]
