; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕たちの明日\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L12_04A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[facehide]
それから僕はしばらく眠っていた。寝るつもりはなかった。ルナとのせっかくの時間を一秒でも無駄にしたくなかったから。でも寝不足の限界で、体力は残ってなくて、何より僕を撫でてくれるルナの手が心地良くて寝てしまった。だけど、どうしてもルナと話したかった。だからとても目蓋は重かったけど、何度かの微睡みの末にはっきりと意識を覚醒させた。この次に微睡んだときは、朝まで起きられないのを覚悟しながら……。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data1/ボイス/v_lun4614.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「これじゃあまるで私は本物の娼婦じゃないか」
[p]
[voice storage="data14/ボイス/v_yuu0640.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「娼婦？」目の前の天使が、その外見とちぐはぐなことを言うから聞きかえした。
[p]
[voice storage="data1/ボイス/v_lun4615.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「来て、抱かれて、報酬を貰って帰る。これじゃあ本当に娼婦だなと言ったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0641.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「愛があるから娼婦とは全く異なるものだと思うよ」
[p]
[voice storage="data1/ボイス/v_lun4616.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼女たちにだって愛はある。一晩の恋か、永遠の愛かの違いはあるが」
[p]
[voice storage="data14/ボイス/v_yuu0642.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でも僕たちは恋人だよ？　きちんと告白もしたのに。それじゃ恋人と娼婦はなにが違うの？」
[p]
[voice storage="data1/ボイス/v_lun4617.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「次の日の朝を共に迎えるか迎えないかの違いじゃないか」
[p]
[voice storage="data14/ボイス/v_yuu0643.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはどちらも同じだと思うけど……」
[p]
[voice storage="data1/ボイス/v_lun4618.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「対価を受けとって用事も済んだら恋人の顔をする必要がないだろう。ただしリピートの可能性がない客に限る」この話題に拘るなあ。もしかして僕が寝てたから拗ねてる？
[p]
[voice storage="data14/ボイス/v_yuu0644.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「君の寝顔を見つめていたら、眩しすぎるから目を閉じていたんだ。居眠りしてたわけじゃないさ」
[p]
[voice storage="data1/ボイス/v_lun4619.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうして急に似非イタリア人みたいになった。全く紳士的じゃない」
[p]
[voice storage="data1/ボイス/v_lun4620.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「べつに君が寝ていたから怒ってるんじゃない。娼婦というのは、ここへ潜りこむために使った方便だ」
[p]
[voice storage="data14/ボイス/v_yuu0645.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「方便？　というより潜りこむって？」
[p]
[voice storage="data1/ボイス/v_lun4621.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここへ入るために強引な手段を使った。りそなの部屋へ遊びに来た友人という体にした。まず作戦を練るにも、あいつに会わなければなんともならないと思ってな」
[p]
[voice storage="data1/ボイス/v_lun4622.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「偽名は月路桜。あの学院長代理が聞いたらすぐにバレそうだが、一日ならごまかせるだろうと思ったんだ。りそなに一発で伝わらないと意味がなかったし」
[p]
[voice storage="data1/ボイス/v_lun4623.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変だったんだぞ。さすがにこの外見じゃ怪しまれると思って、かつらを被って、カラコンまで入れて。私の苦手な化粧までしたんだ。肌の色を濃くみせるために」なるほど……それなら名前と写真程度でしかルナを知らない、管理人や付き人なら騙されるかもしれない。この特徴的な外見が逆に功を奏した。でも。
[p]
[voice storage="data14/ボイス/v_yuu0646.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ……肌に影響が残らないといいけど」
[p]
[voice storage="data1/ボイス/v_lun4624.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「パッチテストはしたし一日程度なら大丈夫だろう。それよりもこの工夫を誉めろ」
[p]
[voice storage="data14/ボイス/v_yuu0647.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、ありがとう」
[p]
[voice storage="data1/ボイス/v_lun4625.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で。りそなと一度会ったんだが、彼女は君の部屋で製作を手伝っていたみたいじゃないか。その間は彼女の部屋で待機した。ここからがわりと強引だった」
[p]
[voice storage="data14/ボイス/v_yuu0648.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「強引？」
[p]
[voice storage="data1/ボイス/v_lun4626.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそなが出かけ、私が彼女の部屋へ残るために付き人を騙した。君がイギリスへ旅立つ前に、筆おろしをさせてあげたいとりそなが交渉してくれた」
[p]
[voice storage="data14/ボイス/v_yuu0649.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ぶっ」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4627.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あと一日だし、兄には内緒で……という話だ。本人、つまり君も望んでいるみたいだし、日本の最後の思い出を作ってあげたい。私も相応の金銭さえもらえば了解している。という話で、袖の下も含めて納得させた」じゃあ僕はいま筆おろしをしていることになってるんだ。りそなの付き人さんの中で。うん、実際にしちゃったんだけど。
[p]
[voice storage="data1/ボイス/v_lun4628.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、りそなから合鍵を受けとってここへ来たというわけだ」
[p]
[voice storage="data1/ボイス/v_lun4629.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「制服はその一環として役立った。実はこれ、明日の朝まで帰れなかったら、衣装を持って直接学校へ行こうと思って持ってきたんだ」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4630.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の兄に隠したい理由として、彼の学院の生徒だから、援交がバレて退学になったら困るというのを主な理由とした。くれぐれも内密に、ということで了解してくれたよ」
[p]
[voice storage="data14/ボイス/v_yuu0650.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは……ご迷惑をお掛けしました」苦労をかけさせたことについて詫びると、ルナはくすりと小さな笑みを浮かべた。
[p]
[voice storage="data1/ボイス/v_lun4631.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こちらこそ悪かった。前もって連絡ができなくて」
[p]
[voice storage="data14/ボイス/v_yuu0651.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、ううん、全然。嬉しかった」
[p]
[voice storage="data1/ボイス/v_lun4632.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「遅くなってすまなかったな」
[p]
[voice storage="data14/ボイス/v_yuu0652.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こっちこそ何も手を打てなくてごめん。外出すると監視がつくから手紙も出せないし……ケータイは取りあげられて、ネット上の通信は全て管理されてたから。りそなも同じ」
[p]
[voice storage="data14/ボイス/v_yuu0653.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だからひたすら衣装を作ってた……ルナならなんとかして取りに来てくれると思って」
[p]
[voice storage="data1/ボイス/v_lun4633.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。間に合って良かった。一人で不安だっただろう？」
[p]
[voice storage="data14/ボイス/v_yuu0654.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「もし今回が駄目でも、次があると思ってたから。怖くなかったよ」
[p]
[voice storage="data1/ボイス/v_lun4634.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも全く連絡も取れずに一人きりは……心細かっただろう？」
[p]
[voice storage="data14/ボイス/v_yuu0655.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……うん。一度だけ、本当に一度きりだけど、もしこのまま会えなかったらどうしようって思った」
[p]
[voice storage="data1/ボイス/v_lun4635.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない」ルナは僕を両腕で抱きしめてくれた。その温かさに夢じゃないことを再確認する。
[p]
[voice storage="data1/ボイス/v_lun4636.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「手を打てなかったことを謝るのは私も同じだ。私は君と違って、間に合わなかった」
[p]
[voice storage="data14/ボイス/v_yuu0656.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「間に合わない……？」
[p]
[voice storage="data1/ボイス/v_lun4637.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。私も君の実力をあの学院長代理に認めさせようと思って、衣装を作ろうとしたんだ。サーシャに話を聞く前から」
[p]
[voice storage="data11/ボイス/v_asa3353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……？」初耳だ。名波さんはそんなことを言ってなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data1/ボイス/v_lun4638.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「君がデザイン決めのときに描いたデザイン画があっただろう？　あの衣装を作ろうとしたんだ。君がいないから私が型紙を引いて」
[p]
[faceimg file="ルナ/LUN_F_0_0_00"]
[voice storage="data1/ボイス/v_lun4639.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君のデザインで最優秀賞を取れば、あの男が君を見直すんじゃないかと思ったんだ」
[p]
[faceimg file="ルナ/LUN_F_0_0_09"]
僕と同じ考えだ……ルナは、諦めてたわけじゃなかったんだ。
[p]
[voice storage="data1/ボイス/v_lun4640.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど私は君と違って全然駄目だったな。ろくに生地の裁断までも進まなかった。私一人じゃ、仮縫いすら終わらないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_06.png"]
[faceimg file="ルナ/LUN_F_0_0_00"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_01.png"]
[position layer=4 page=fore left=$left top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"]
[voice storage="data1/ボイス/v_lun4641.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「みんなに頭を下げて頼んでも、湊もユーシェも瑞穂も君のように要領よくは進められないだろう？　あまり出来の良くない衣装になった。君の衣装とは並べられない出来だ」
[p]
[faceimg file="ルナ/LUN_F_0_0_03"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[facehide]
[voice storage="data1/ボイス/v_lun4642.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない」
[p]
[voice storage="data14/ボイス/v_yuu0657.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなこと……聞いてないよ。湊は大変だって話だし、ユルシュール様も落ちこんでいて……瑞穂様も怒ってるって」
[p]
[voice storage="data1/ボイス/v_lun4643.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「全て事実だ。湊は私たちを励ましてくれたし、ユーシェは彼女なりに解決策を考えていた。瑞穂は傷付いていたけど、決して君のことを嫌ってはいなかった」
[p]
[voice storage="data1/ボイス/v_lun4644.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから衣装を作りたいと私が頼んだときに、みんなは賛成してくれた。君をまた桜屋敷へ連れもどすために、力を貸してくれたんだ」
[p]
[voice storage="data1/ボイス/v_lun4645.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君に伝えなかったのは、期待をさせてはいけないと思ったんだ。こちらに期待を持たせることで、君の心を緩ませてはいけないと。君に一人で無理をさせて、私は酷い恋人だ」
[p]
[voice storage="data14/ボイス/v_yuu0658.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなことない……ルナの言ってることは正しい。知ってたら、甘えていたかもしれない」
[p]
[voice storage="data14/ボイス/v_yuu0659.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとう……厳しい心でいてくれてありがとう。お陰で最後までやれたよ。あと一歩届かなかったけど」
[p]
[voice storage="data1/ボイス/v_lun4646.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あんなのは届かなかったなんて言わない。君ならすぐにできたことじゃないか」
[p]
[voice storage="data1/ボイス/v_lun4647.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はやっぱり一人じゃ駄目だ。次に会うときは強くなると約束したのに、全く恥ずかしい話だ」
[p]
[voice storage="data14/ボイス/v_yuu0660.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「違うよ……」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun10b.png"]
いつの間にか、涙がこぼれ始めていた。恋人の前で男が泣くなんて、どれだけかっこ悪いんだろう。だけど、止まらない。
[p]
[voice storage="data14/ボイス/v_yuu0661.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナが僕のために頭を下げるなんて……そんなに、強くなってくれていたなんて思わなかった」
[p]
[voice storage="data14/ボイス/v_yuu0662.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとう……ルナがそこまで僕のために尽くしてくれたことが嬉しい……」
[p]
[voice storage="data1/ボイス/v_lun4648.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私だっていつも同じ気持ちだった。尽くされるとは感謝することだ」
[p]
[voice storage="data14/ボイス/v_yuu0663.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「みんなが、僕のために力を合わせてくれたことが嬉しい……」
[p]
[voice storage="data1/ボイス/v_lun4649.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「みんな君のことが好きなんだ。今でも戻ってきて欲しいと思ってる」
[p]
[voice storage="data14/ボイス/v_yuu0664.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それだけじゃない……みんな、ルナのことが好きだから……ルナが負けずにいるから手を貸してくれたんだ」涙を流すということが、これほど体力を使うことだとは思わなかった。それなのに止まらない。目蓋を開いているだけの力すら削られていく。僕はルナの腕の中で赤ん坊のように泣きつづけた。
[p]
[voice storage="data14/ボイス/v_yuu0665.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとう……」
[p]
[voice storage="data14/ボイス/v_yuu0666.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕の好きなひとが、僕と同じ気持ちでいてくれてありがとう……」
[p]
[voice storage="data14/ボイス/v_yuu0667.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕のたいせつなひとたちが、僕と同じ未来を見ててくれてありがとう……」
[p]
[voice storage="data14/ボイス/v_yuu0668.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「みんなが……僕の大好きなひとを好きでいてくれてありがとう……」
[p]
[voice storage="data1/ボイス/v_lun4650.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あとは任せておけ」
[p]
[voice storage="data1/ボイス/v_lun4651.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今度こそ、君の力になってみせる。絶対、君のしてくれたことを無駄にしない」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
赤子は安堵すれば寝てしまう。今の僕も母の腕の中で包まれた時間のように心が安らいでいた。遠い、記憶の中。きっと今なら世界の全てに感謝することができる。やがて涙も止まっていた。だけどそれが何時頃のことだったのか、僕は意識がなくなっていたから知らない。
[p]
[stopbgm]
[cm]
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
[jump storage="scenario/本編/L12_04A.ks" target="*MAIN"]
