; engine include skipped: AVG/header.s

*MAIN
[qlie tag="savefilter" arg="0"]
[savepoint arg="0"]
[scenetitle arg="\"夜想曲\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.ResultStr[0] + "_skip"']
[jump storage="scenario/本編/L99_01A.ks" target="*MAIN"]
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
しばらく眠っていたらしい。目が覚めたのは、単に眠りが浅かっただけなんだと思う。ただ掛け布団を着ているのに寒いな、と思った。おかしいな、ルナがいるはずだ。元々狭いベッドなのに、こんなに寒いわけがない……。次にまだ目を開いていない内から眩しいなと思った。こんな深夜に明かり……？
[p]
[cm]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
明かりの差す方へ顔を向けるとルナが窓際に椅子を置いて座っていた。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun24a.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
まだ僕には気付いてない様子だった。窓の外を見上げている。明かりはそこから入ってきたんだろうか。でも月に明かりがそこまで強いとは思えないけど……。というより何が驚いたって、窓を開けてる……？
[p]
[voice storage="data14/ボイス/v_yuu0824.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ……寒いかも」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun24b.png"]
[voice storage="data1/ボイス/v_lun4943.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、起きたのか」声を掛けるとすぐに返事をしてくれた。でも窓は閉めてくれない。
[p]
[voice storage="data14/ボイス/v_yuu0825.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「寒くない？　十二月なのに」
[p]
[voice storage="data1/ボイス/v_lun4944.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない。昼に興奮した分の残り火を冷ましていたんだ。もう少しだけでいいからこのままにさせてくれ」
[p]
[voice storage="data14/ボイス/v_yuu0826.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ん……いいよ」本当は少し寒いけど、ルナがそう望むなら。
[p]
[voice storage="data14/ボイス/v_yuu0827.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「月を見てるの？」
[p]
[voice storage="data1/ボイス/v_lun4945.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いやなんとなく空を見ていた。でも目についてしまうから、やはり月を見ているのかもな」
[p]
[voice storage="data14/ボイス/v_yuu0828.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「よく見える？」
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun24a.png"]
[voice storage="data1/ボイス/v_lun4946.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少し雲が邪魔だ。ああでも、今は綺麗に見えるな」ルナが空の方へ意識を戻した。まだ窓は閉めてくれそうもない。黙ってると寒いし、せめて話相手にはなってもらおうかな。
[p]
[voice storage="data14/ボイス/v_yuu0829.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「何を考えてたの？」
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun24b.png"]
[voice storage="data1/ボイス/v_lun4947.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああ……別のことを考えようとしていたんだが、どうしても今日の……もう昨日かな、昼間のことを思いだして困っているところなんだ」
[p]
[voice storage="data1/ボイス/v_lun4948.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ショーの景色を頭に浮かべると、今でも体の中がじんわりと熱くなってくるんだ。頭と体を冷やしているのに、全く意味がないな」
[p]
[voice storage="data14/ボイス/v_yuu0830.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それだけ熱い出来事だったんだよ。僕もしばらくは忘れられないと思う。夢で見る度に喜べそう」
[p]
[voice storage="data1/ボイス/v_lun4949.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それが私にとってよくないなと思ったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0831.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4950.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い方は悪いが、ショーと言っても学院内の規模だろう？　そこで最優秀と言っても、世界的なコンテストと比べて知名度があるわけじゃない」
[p]
[voice storage="data1/ボイス/v_lun4951.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「このまま満足していると、次の目標に気持ちがなかなか移ってくれないんじゃないかと思ったんだ」
[p]
[voice storage="data1/ボイス/v_lun4952.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちの最終目標はプロのデザイナーになり、自分たちの店を出すことだ。少しでも時間を無駄にすることはできない」
[p]
[voice storage="data1/ボイス/v_lun4953.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ということを自分に問いただしていた」さすが……というか、ルナと言えばルナらしい。
[p]
[voice storage="data1/ボイス/v_lun4954.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、もし聞いていて嫌な思いをしたならすまない。せっかくの喜びに水をさすつもりはないんだ。ただ私が、自分の心配をしているだけだ」
[p]
[voice storage="data1/ボイス/v_lun4955.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それもあって君を起こさないでいたんだ。何も今日くらい、と自分でも思うからな」
[p]
[voice storage="data14/ボイス/v_yuu0832.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ううん。そういう気持ちでいることは大切だと思うよ。少し見習わなきゃと思うくらい」僕はどうしても受動的で、ルナの行動待ちみたいなところがある。デザインがなければ服を作れないって理由はあるにしても。
[p]
[voice storage="data14/ボイス/v_yuu0833.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それに、そこまで真面目なルナが、ここまで引っぱっちゃうくらい昨日のことは嬉しかったんだと思うと、頑張った甲斐があったと思える」
[p]
[voice storage="data1/ボイス/v_lun4956.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、昨日のことは特別だった。私が何かの『賞』をきちんともらったのは初めてだからな」
[p]
[voice storage="data1/ボイス/v_lun4957.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかも君との共同の作品となると嬉しさもより強くなる。抑えきれなくなってくる。だから余計に困るんだが」ルナは自重気味に小さく笑った。だけどそれは否定的な笑みじゃない。
[p]
[voice storage="data1/ボイス/v_lun4958.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その喜びを抱えつつ、昨日のことを引きずらないようにするため……明日からまた新しいデザインに励もうと思う」
[p]
[voice storage="data1/ボイス/v_lun4959.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのためには君の協力が不可欠だ。これからも力を貸してほしい」
[p]
[voice storage="data14/ボイス/v_yuu0834.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もちろん。だけど僕が力になれるのはデザインが決まってからで、ルナが苦労して描いてる間は何もできないよ？」
[p]
[voice storage="data1/ボイス/v_lun4960.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は忘れたのか？　私は朝日を弄ると創作意欲が増すと言ったじゃないか」
[p]
[voice storage="data14/ボイス/v_yuu0835.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ……それ、まだ続いてたんだ。じゃあルナと二人きりのときも朝日でいろってこと？」
[p]
[voice storage="data1/ボイス/v_lun4961.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「デザイン画を描くときだけでいい。でもそのときは色んなことをさせてもらうと思う。私のデザインのためだけに」
[p]
[voice storage="data14/ボイス/v_yuu0836.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うんいいよ……でもお手柔らかに」
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun24c.png"]
苦笑いを浮かべる僕を見て、ルナは楽しそうに微笑んだ。もしかしたら、今も僕の困る顔を見て良いデザインの一つか二つ浮かんでるかもしれない。そんな意地悪なお姫様だけど、いまこうして見ている笑顔は天使としかいいようがない。困ったひとに惚れちゃったなあ。でも大好きだ。
[p]
[voice storage="data1/ボイス/v_lun4962.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君がいないと私は駄目なんだ、全てにおいてそうだ」
[p]
[voice storage="data1/ボイス/v_lun4963.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その代わり、君が支えてくれるなら強く大きく輝いてやる。この業界で私という光が大きくなれば、いずれ君も自然と輝くだろう」
[p]
[voice storage="data1/ボイス/v_lun4964.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私ばかりが太陽として表に出てしまうが、今こうして見ていても月は充分に美しい。太陽と月のような関係でいて欲しい」
[p]
[voice storage="data14/ボイス/v_yuu0837.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もちろんそのつもりだけど、太陽と月なら逆だよ？　朝日の僕が月で、月を意味するルナが太陽ってことになるから」
[p]
[voice storage="data1/ボイス/v_lun4965.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「たとえ話に茶々を入れるな」声は不満気だったけど、ルナの顔は笑っていた。その笑顔を見ていたら、寒いのはどうでもよくなってきた。でも風邪を引いたら困るから布団を体に巻きつける。
[p]
[voice storage="data14/ボイス/v_yuu0838.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も月を見たくなっちゃった。隣に行くね」
[p]
[voice storage="data1/ボイス/v_lun4966.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だったら布団を脱いだらどうだ。簀巻きみたいな格好だぞ」
[p]
[voice storage="data14/ボイス/v_yuu0839.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だって寒いから。よかったらルナも一緒に丸まって温まろう？」
[p]
[voice storage="data1/ボイス/v_lun4967.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ全く、冬の夜空を見て少しだけ浸っていたのに台無しだ。仕方ない、月を見ながら抱きあおう」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
僕たちは月に見守られるなか抱きしめあった。冬の空気の中、体を寄せあうことで存在を確かめあうかのように。お互いを深く求めあい、月明かりが雲に隠れるまで、僕たちは微笑みながら抱きあい続けた。
[p]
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
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/L99_01A.ks" target="*MAIN"]
