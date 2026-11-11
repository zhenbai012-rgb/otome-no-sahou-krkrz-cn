; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"秘密のメイクアップ\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H09_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[playse storage="data5/効果音/se_鈴虫.ogg" channel="1" vol="100" time="1000"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[stopse channel="1"]
夕食の後、ルナ様の部屋で側仕えをする。お茶を入れたり、必要なものを取ってきたりっていう仕事だ。
[p]
[voice storage="data1/ボイス/v_lun0896.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ふぁ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa1725.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、もうお休みになられますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun0897.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「主人のあくびを観察していたのか……悪いメイドだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_lun0898.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあいい、君と遊んでいる気力もない。私は風呂に入ってくる。今日の仕事は終わりでいいぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa1726.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun0899.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……君は八千代と違って、私の風呂上りの下着を見繕ったりしないな。そうしろと言われたのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa1727.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……あ、は、はいっ……そんなこと、私には恐れ多くてっ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_lun0900.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか……まあそのくらい良いんだがな。私はその程度には君のことを信頼しているぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ルナ様が信頼してくれてる……それに答えなきゃ。でもした、下着なんて……。湊に正体がばれてから、僕はなるべく洗濯以外の仕事を希望してる。この屋敷に来た時はさんざん見たけど、最近は全然だった。自分の下着とはやっぱりわけが違う。聖なるものというか……いや、それじゃまさにヘンタイだ。
[p]
[voice storage="data1/ボイス/v_lun0901.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？　顔が赤くなってるようだが……同性の下着くらいで恥ずかしがるのか、君は。乙女か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa1728.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、乙女です……（見せかけ上は）」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_lun0902.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふむ……まあ、そうだろうな。君に経験があったら、世の中の清純派という言葉の意味が完全に崩壊する」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa1729.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……褒められているのかどうか、私には判断しかねます」
[p]
[faceimg file="朝日/ASA_F_5_0_21"]
[voice storage="data1/ボイス/v_lun0903.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「褒めているに決まってる。私の個人的な好みだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
ということは、僕は経験がなくて良かったんだな……童貞であり、処女だし。そんな自虐的なことを考えている場合じゃない。
[p]
[voice storage="data11/ボイス/v_asa1730.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お嬢様が下着をお選びになっているときに、同室しているわけには参りません。失礼致します」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun0904.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「新しいものが届いたから、合っているか見てもらいたかったんだが……仕方ない、八千代に言うか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
八千代さんが居てくれて良かった……と同時に、少し勿体無く感じてしまう。僕はルナ様の下着姿を想像しないように、スカートの裾をつまんで一礼して退出した。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[playse storage="data5/効果音/se248.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1731.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はぁ……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
なんとか凌げたけど……信頼が深まるほど騙さなきゃいけなくなる。そのことを分かっているつもりで、僕はまだ分かっていないんだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0472.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……朝日、ここに居たのね。部屋に居ないから探していたのよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data11/ボイス/v_asa1732.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0473.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『様』はつけなくていいのに……と言いたいところだけど、みんなの手前もあるものね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_03.png"]
ここだと、ユルシュール様が通り過ぎることもありうる。メイドの僕が瑞穂を呼び捨てにしていたら、きっと聞き咎めるだろう。
[p]
[voice storage="data1/ボイス/v_miz0474.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、今ルナのお手伝いが終わったところ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa1733.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。これからルナ様はご入浴されます。お嬢様も一緒に入られますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0475.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それも良い提案なのだけど……お風呂は後にするわ。今、朝日としたいことがあるから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_12.png"]
[voice storage="data11/ボイス/v_asa1734.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これからメイクを……ということですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
すぐに思い当たって言うと、瑞穂様は微笑みつつ頷いた。
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_3_1_04.png"]
[voice storage="data1/ボイス/v_miz0476.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お風呂に入る前がメイクの練習に一番いいから。道具も持ってきてあるのよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_08.png"]
瑞穂様はプロが使うような、黒い大きなメイクボックスを出してきていた。
[p]
[voice storage="data1/ボイス/v_miz0477.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お仕事で疲れているなら、無理にとは言わないけど……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_06.png"]
[voice storage="data11/ボイス/v_asa1735.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、まだ全然元気ですよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_miz0478.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。朝日の部屋に行ってもいい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_14.png"]
[cm]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_12.png"]
[playse storage="data5/効果音/se828a.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1736.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ……お嬢様に、夜分に私の部屋にいらしていただくわけには……」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
部屋に行ってもいい？　っていう言葉で思い切り心を動かしてしまうくらいは、どうか許して欲しい。何に許しを乞うているのか……自分の良心だろうか。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
僕は瑞穂様の部屋に招いてもらった。どのみち、夜分で失礼なことに変わりはないけど……待ち望んでた彼女に、つれないことは言えない。メイクしてる時でもバレないウィッグ……のはずなんだけど。やっぱり緊張する……。僕は座っているように言われて、瑞穂様はボックスを開けて支度を始めた。
[p]
[voice storage="data1/ボイス/v_miz0479.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は肌のきめがいつも整っているから……乳液と下地はこれにしようかな」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_00.png"]
[voice storage="data11/ボイス/v_asa1737.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂も、色々使い分けているんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0480.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね、好きなブランドの新しいものはひと通り試しているわ……ファンデーションはもう少し明るめがよさそうね」瑞穂様はカラーパターンを見ながら、僕の肌に合う化粧品を選んでいく。まるでプロのメイキャップアーティストみたいだな……。
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_02.png"]
[voice storage="data1/ボイス/v_miz0481.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、髪を上げてもらっていい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_00.png"]
いよいよだ……僕はヘッドドレスを外して、恐る恐る前髪を上げていく。外したヘッドドレスを瑞穂様は大事そうに預かると、僕の顔をじっと見て……だ、ダメだったのかな……。
[p]
[voice storage="data1/ボイス/v_miz0482.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……おでこを出しても可愛い。そうじゃないかとは思ってたんだけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_14.png"]
[faceimg file="花之宮瑞穂/MIZ_F_3_1_10"]
良かった……けど、気を抜いちゃいけない。瑞穂様が心ゆくまでメイクをするまで、僕は完璧な女の子に……そう、アイドルの卵の気持ちにならなければ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/miz07a.png"]
おでこを全開にしたまま、僕は瑞穂様のするがままに任せる。まず、彼女は下地というのを肌に塗り始めた。次はファンデーション……りそなの部屋でファンデーションのコンパクトを見たことがあるけど、自分がするとは夢にも思っていなかった。
[p]
[voice storage="data1/ボイス/v_miz0483.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日はどうやって保湿しているの？」
[p]
[facehide]
[voice storage="data11/ボイス/v_asa1738.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えーと……パックをしてます。化粧水を浸したもので」ほんとはしてもしなくても変わらないんだけど……と言ったらりそなに怒られたものだ。女装するなら、三日に一度くらいはしておけと。
[p]
[voice storage="data1/ボイス/v_miz0484.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それだけで、こんなに綺麗な肌になるなんて……すごいね、朝日は」
[p]
[voice storage="data11/ボイス/v_asa1739.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます」素直にお礼を言う。瑞穂様のほうが綺麗だと思うけど、それを言ったら褒め合いになるから。男としての僕には、これほどに仲良くなれた同性はいない。そう思うと、親友という言葉の重みが大きくなる。
[p]
[image layer=0 page=back storage="data2/画像/ev/miz07b.png"]
[voice storage="data1/ボイス/v_miz0485.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ちょっと待ってね、朝日。今私は……もしかして、とても凄いことを……」
[p]
[voice storage="data11/ボイス/v_asa1740.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……み、瑞穂……？」瑞穂様は集中し始めて、僕の言うことが聞こえなくなってるみたいだった。顔がすごく赤らんでいて、ぽーっとしてる……そんな瑞穂様を間近でずっと見ていると……。
[p]
[voice storage="data1/ボイス/v_miz0486.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……目を閉じて……」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa1741.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あっ、は、はいっ」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
一瞬、何のことを言われてるのかと思った……目を閉じないとまぶたに塗れないじゃないか。……しかし、目を閉じてメイクをされるっていうのは……間近で瑞穂様の吐息を感じて、凄くドキドキする。
[p]
[voice storage="data1/ボイス/v_miz0487.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……こんなになるなんて……朝日、あなたっていう人は……」
[p]
[voice storage="data11/ボイス/v_asa1742.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「す、すみません……何か無作法があったでしょうか」
[p]
[voice storage="data1/ボイス/v_miz0488.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どうしてもっと早く……ううん、焦っちゃだめ。完璧に仕上げなきゃ……」……メイクをされてるのに、瑞穂様は興奮なされているような……い、いいんだろうか。
[p]
[voice storage="data11/ボイス/v_asa1743.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……北斗さんに、このことは……」
[p]
[voice storage="data1/ボイス/v_miz0489.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ええ、言っておいたわ。朝日にお化粧をするために、二時間ほどかかるって」２時間……長いのか短いのか分からないけど。優しく肌を滑るブラシがくすぐったいし、目を閉じてると落ち着かない……。
[p]
[voice storage="data1/ボイス/v_miz0490.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、動いちゃだめよ……ここは繊細なところだから」
[p]
[voice storage="data11/ボイス/v_asa1744.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……（こくこく）」僕はそれから彫像のように動かなくなり、瑞穂様の指示に従順なメイクモデルとなった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
どれくらい時間が経っただろう。ファンデーション、コンシーラーを塗ったあとには目尻にシャドーを、そして頬にチークを入れて……。
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa1745.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……んむ……」
[p]
[faceimg file="朝日/ASA_F_5_0_13" show="true"]
グロスを塗られた時に、僕は自分の中に残っていた男性の部分が、また一つ失われていくように感じた。
[p]
[voice storage="data1/ボイス/v_miz0491.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「このグロスは私も使ったことがあるんだけど……朝日はもっと似合うわ」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_3_0_14"]
ブラシタイプのリップグロス。つまりそれは、瑞穂様の唇が……もう、僕は思考すべきじゃないのかもしれない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/ev/miz07b.png"]
[voice storage="data1/ボイス/v_miz0492.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」
[p]
[facehide]
[playbgm storage="data1/音楽/bgm12.ogg"]
これで完成した……のかな。さっきから瑞穂様が動かないけど……。
[p]
[voice storage="data11/ボイス/v_asa1746.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ど、どうしたの？　瑞穂」喋ってもいいのか迷ったけれど、ずっとこうしているわけにもいかないので恐る恐る尋ねてみる。すると……。
[p]
[voice storage="data1/ボイス/v_miz0493.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ふぁっ」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa1747.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふ、ふぁ……？」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz07c.png"]
[image layer=11 page=fore storage="data2/画像/effect/白加算.png"]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0494.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は今、アイドルの誕生を目の当たりにしているのね……」
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1748.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなに凄いんですか……？」鏡を見せてもらいたい気もするけど……瑞穂様がここまで言うってことは……。
[p]
[stopse channel="1"]
……自分が女の子として可愛いとか思ってしまったら、さすがに超えてはいけない一線を超えてる気がする。でも僕は瑞穂様の親友で、女の子で……女の子が可愛くなりたいと思うことに、何も問題はなくて……。
[p]
[voice storage="data1/ボイス/v_miz0495.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁ……こんなに近くで見ていられることが幸せすぎて……」
[p]
[voice storage="data11/ボイス/v_asa1749.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「喜んでもらえて良かったけど……瑞穂、そろそろお風呂に入らないと。遅くなっちゃいますよ」
[p]
[voice storage="data1/ボイス/v_miz0496.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「すぐに落としてしまったら勿体無いわ。この後は私の用意した服に着替えて、ポートレート撮影をするのよ」
[p]
[voice storage="data11/ボイス/v_asa1750.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「しゃ、写真ですか……？」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
[voice storage="data1/ボイス/v_miz0497.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アイドルはいつカメラを向けられても笑顔でないと。時にはウィンクも必要です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_14.png"]
[faceimg show="true"]
まるでアイドル学校の先生みたいに、瑞穂様が言う。アイドル学校ってあるのかな……。
[p]
[voice storage="data11/ボイス/v_asa1751.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、ウィンク……私、全然したことないです。下手ですよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_miz0498.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「では、私がお手本を見せます。鏡を前にして、何度も訓練した成果を見せてあげる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_14.png"]
そんな訓練をしているってことは……やっぱり、そうなんだ。瑞穂様自身が、アイドルに憧れてる。その夢を、僕に託してくれてるっていうことなのか。彼女の家のことを考えたら、アイドルを目指すなんてきっと許してはもらえないから。
[p]
[voice storage="data1/ボイス/v_miz0499.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「すぅ……はぁ……見ていてね、朝日。私じゃあんまり、可愛くないと思うけど……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_02.png"]
[voice storage="data1/ボイス/v_miz0500.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あなたのハートにドキュン☆」
[p]
[fx kind="effect" file="effect/effect01" motion="フラッシュ"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_08.png"]
[playse storage="data5/効果音/se132.ogg" channel="1"]
……何てことだろう、凄く可愛い。死語かもしれないけど、僕のハートはおもうさま撃ちぬかれてしまった。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se105.ogg" channel="2"]
しかし……敢えて言うなら、時代を遡るノスタルジーというか、そういうのを感じるセリフだ。
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz0501.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……や、やっぱりだめだよね。こんなの見せられても、呆れちゃうよね……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_08.png"]
[voice storage="data11/ボイス/v_asa1752.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなことないよ。あんまり可愛かったから、ぼーっとしちゃった」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_miz0502.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えぅっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_17.png"]
[voice storage="data11/ボイス/v_asa1753.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えう？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_miz0503.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい……嬉しくて変な声が出ただけ。気にしないで」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_19.png"]
びっくりすると可愛い声を出すというのも、非常にアイドル的だ。僕なんかよりずっと才能がある。
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_13.png"]
[voice storage="data1/ボイス/v_miz0504.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい、次は朝日の番。自分なりに考えてやってみて？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_00.png"]
そうだ……そういう話だったんだっけ。見事にハートを撃ちぬかれて、何をしてるのか忘れてた。
[p]
[voice storage="data11/ボイス/v_asa1754.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっと……セリフはつけなきゃだめ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_miz0505.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「実は、朝日のセリフはあらかじめ考えてあるの。『みんなの心に朝日がさんさん、小倉朝日です☆』」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1755.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_34"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
あまりに恥ずかしいセリフ過ぎて、こっちが変な声を出しそうになる。朝日がさんさん……その発想はなかった。
[p]
[voice storage="data11/ボイス/v_asa1756.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……最近のアイドルより、昔のアイドルが好きだったりする？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0506.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え……どうして？　ＫＹＴ４８のＣＤも全部持ってるし、モノクロハートＶのメンバーのブログも全部見てるよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_07.png"]
[voice storage="data11/ボイス/v_asa1757.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうなんだ……じゃあ、私の気のせいだったみたい」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0507.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ、朝日も興味があるの？　私の部屋に来たら、色々見せてあげられるけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1758.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええ……ということで、決め台詞はまた今度……」
[p]
[faceimg file="朝日/ASA_F_5_0_21"]
[voice storage="data1/ボイス/v_miz0508.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「プロデューサーは私、アイドルは朝日。あなたの売り出し方は私が決めるのよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_08.png"]
絶対に言え、とそういうことか。僕も女（装してる人）だ、羞恥心など捨ててしまおう。
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_00.png"]
[voice storage="data11/ボイス/v_asa1759.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あなたの心に朝日がさんさん、小倉朝日です☆」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_miz0509.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……こうして見てみると、それでは『えへぺろ』に勝てそうにないわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_02.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1760.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だったら言わせないでくださいっっ！！」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_35"]
[voice storage="data1/ボイス/v_miz0510.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい……ふふっ、朝日に怒られちゃった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_13.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0511.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「他にも色々考えてあるのよ。『朝日の名前、今まで何度ノートに書いただろう』とか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_01.png"]
[voice storage="data11/ボイス/v_asa1761.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは決め台詞じゃなくて、キャッチフレーズです……」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_miz0512.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『国民のみなさんの妹、小倉朝日です』とか。『Ｉ　Ｍｙ　Ｍｅ　小倉朝日です』とか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
アイドルらしいといえばそうだけど、取り敢えず彼女のセンスは全体的に懐かしい。最先端のアイドルが好きなのに、どうしてこんなことに……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
結局僕は覚悟が出来ず、お風呂で落としてしまうまでメイクを落とした自分を見なかった。
[p]
[voice storage="data1/ボイス/v_miz0513.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「少しくらい見てくれればいいのに。すごく可愛いんだから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_06.png"]
あの流れで断ることも出来ず、またも瑞穂様とお風呂に入ってしまった……段々と、引き返せなくなりつつある。
[p]
[voice storage="data1/ボイス/v_miz0514.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……でも、楽しかった。こんなに楽しいこと、とても一回じゃ足りないわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1762.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「駄目ですよ、衣装にも力を入れないと。ルナ様に勝てないです」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_miz0515.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……そうだったわね。朝日に試着してもらうだけじゃなくて、みんなに見てもらうために頑張らないと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_06.png"]
[voice storage="data1/ボイス/v_miz0516.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今だけは、独り占めさせておいてね。朝日の可愛い姿を」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_10.png"]
[voice storage="data11/ボイス/v_asa1763.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……は、はい……」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
瑞穂様の言うことは、僕の琴線に触れ過ぎる……ときめきすぎで、胸が持たない。
[p]
[voice storage="data1/ボイス/v_miz0517.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「じゃあ……お休みなさい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_13.png"]
[voice storage="data11/ボイス/v_asa1764.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おやすみ、瑞穂」
[p]
[faceimg file="朝日/ASA_F_5_0_25"]
[voice storage="data1/ボイス/v_miz0518.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……」瑞穂様は何か言いたそうにこちらを見ている。もしかして……。
[p]
[voice storage="data11/ボイス/v_asa1765.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂、一緒に寝たい？」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_miz0519.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、ううん……大丈夫。あんまり我がままを言うと、朝日を困らせてしまうもの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_11.png"]
[voice storage="data1/ボイス/v_miz0520.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「北斗が許してくれているからといって、あまり自由に振る舞うのも……実家への報告の時、困ると思うし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_12.png"]
[voice storage="data11/ボイス/v_asa1766.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……分かりました。じゃあ、また瑞穂の気が向いたらですね」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
[voice storage="data1/ボイス/v_miz0521.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。近いうちにお邪魔するね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_04.png"]
瑞穂様は微笑んで、手を小さく振ってから部屋に戻っていった。
[p]
[layopt layer=2 page=fore visible=false]
やんごとなき家の出なのに彼女は壁を感じさせない。北斗さんが彼女を敬う振る舞いを見る限り、花之宮は厳格な家のはずだ。……生まれた家で歩く道が決まるわけじゃない。自分で決めた道を信じて歩く瑞穂様を……いや。僕はそんな瑞穂のことを、改めてすごいと思った。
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
[jump storage="scenario/本編/H09_02A.ks" target="*MAIN"]
