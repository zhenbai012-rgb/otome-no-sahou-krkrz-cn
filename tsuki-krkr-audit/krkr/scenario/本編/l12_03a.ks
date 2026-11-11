; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"いま会いたい一番のひと\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L12_03B.ks" target="*MAIN"]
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
前略。
[p]
[playbgm storage="data1/音楽/bgm34.ogg"]
十二月も末に近付いて参りましたが、イギリスにはもう雪が降ったでしょうか。かれこれ一ヵ月近くも外出していないので人から伝えきいた話ですが、どうやらこちらは寒いようです。雪こそ降っていませんが、マフラーや手袋などの防寒具は必須とのことでした。いつか二人で体を温めあった寒い日のことを思いだします。僕が側にいなくては凍えてしまうのではないかと心配になります。いまあなたは一人で震えていませんか？あなたに会って話したいことが沢山あります。伝えたかったことも沢山あります。泣きたくなるほどの愛情も、叫びたくなるほどの激情も抱えています。また、会いたいです。あなたはいま、ぼくに会いたいと願ってくれますか？ぼくと過ごしたあの日に帰りたいと思ってくれていますか？…………。
[p]
[stopbgm]
嘘です。
[p]
[playbgm storage="data1/音楽/bgm40.ogg"]
僕は、ひどい嘘をつきました。ごめんなさい。何度あやまっても足りないかもしれません。ぼくがいま一番に会いたいのはあなたではないんです。ぼくがいま、一番に話したいのはあなたではないんです。あなたに会うことはもう叶わないのだから、もしも願いが叶うのなら、ぼくはなにを差しおいてもあなたとの再会を望まなければなりません。でも、違うんです。どうしても、ぼくは彼女に会いたいんです。泣きたくなるほどの愛情も、叫びたくなるほどの激情も、いまはすべて彼女のために捧げる感情なのです。また、会いたいです。ぼくは彼女に会いたい。彼女が一人で震えているのなら、いますぐに駆けつけて抱きしめたい。もう過去に戻りたいなんて思いません。たとえあなたに感謝の言葉を告げられるとしても、彼女と離れることになった一ヵ月前に戻れるとしても、ぼくは時間を戻したいなんて思いません。だから明日の彼女にいますぐ会いたい。会って、ぼくはいま幸せですと告げたい。あなたの笑顔はぼくの世界を変えてくれました。過去が変わり世界は輝き、生まれてきて幸せだと感じました。彼女の笑顔は世界をまた新しく変えてくれました。明日が変わり未来は煌き、生きていて幸せだと感じています。彼女はぼくを「必要だ」と言ってくれました。お互いを求めあう間柄とはなんて素敵な関係でしょう。あなたはぼくの幼い頃に、誰かのために何かをしようとしたぼくの行いを「とても良いこと」だと言ってくれました。その教えはきっと正しかったんです。彼女のためにと願ったぼくは、いまとても幸せな気持ちでいられるからです。だからぼくは今すぐ彼女のもとへ行かなければなりません。気丈ではあっても、まだまだ世間に不慣れな彼女を支えてあげなければいけません。彼女がもし弱っているのなら、泣いているのなら、ぼくはいますぐにでも「良いこと」をしたい。彼女に会いたい。すぐにでも駆けつけたい。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
僕はいまルナ様に会いたい！ありがとうお母さん！　僕は幸せです！だからなんの衒いもなく一番の願いを言います。会いたい。ルナ様に会いたい。僕の大好きなひとにもう一度会いたい。大好きです、愛しています。また二人で未来を目指す日を夢見させてください。舞台は世界です。夢なら大きな方がいいでしょう？　笑ってくれて構いません。僕もめいっぱい笑います。あなたの側で、あなたと笑いながら、沢山の服を作りながら生きていきたい。好きです。ルナ様のことが好きです……。愛しています……。
[p]
[voice storage="data1/ボイス/v_lun4354.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ＠[/font][r]「私も愛してる」
[p]
[stopbgm]
愛してます……僕も……。愛して……。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun09a.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data14/ボイス/v_yuu0538.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナさま……？」
[p]
[voice storage="data1/ボイス/v_lun4355.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほら、また会っただろう？」
[p]
[voice storage="data1/ボイス/v_lun4356.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「絶対、会えると思ってたんだ。約束したからな。私は君との約束は破らないんだ」
[p]
[voice storage="data14/ボイス/v_yuu0539.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様……」頭がなにか柔らかいものの上にのせられている。これはルナ様の体……？
[p]
[voice storage="data1/ボイス/v_lun4357.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも君の方はひとつ約束を破っている。体を大切にしろと言ったのに、少しやつれているじゃないか」からかうようにルナ様が僕を責める。でもその手はとても優しく額の上を撫でていった。たまらなく心地良い。
[p]
[voice storage="data14/ボイス/v_yuu0540.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様……どうしてここに……」
[p]
[voice storage="data1/ボイス/v_lun4358.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が前日になったら衣装をこの部屋まで取りに来てほしいと言ったんだろう」
[p]
[voice storage="data14/ボイス/v_yuu0541.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「言いました……でも、ルナ様本人が来てくれるなんて、思いませんでした」
[p]
[voice storage="data1/ボイス/v_lun4359.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私以外に誰が来るんだ。君もいま、私に会いたいと言ってくれていたじゃないか」
[p]
[voice storage="data14/ボイス/v_yuu0542.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「寝言を……言っていましたか？」
[p]
[voice storage="data1/ボイス/v_lun4360.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言っていた。恥ずかしいほど愛情を訴えてくれていた」聞かれてたんだ。自分が口に出していたのも驚いたけど、それ以上に本人に聞かれてとても恥ずかしい。何度も、愛してるって……言った気がする。しばらく羞恥に戸惑って喋れなかった。ルナ様はそんな僕を上から見下ろして、楽しそうにしていた。だけど羞恥の心は僕の意識をはっきりとさせ、現実の世界に残っている大切な問題を思いださせた。
[p]
[voice storage="data14/ボイス/v_yuu0543.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_lun4361.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？」
[p]
[voice storage="data14/ボイス/v_yuu0544.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「衣装が……まだ完成していないんです。あと一つだけですけど工程が残っていて……僕は途中で寝てしまって……しかも、縫っている最中だったのに」千鳥がけの裾始末。縫い方としてはまつり縫いよりも手間の掛かる千鳥がけを選んでしまったから、ルナ様に待ってもらうことになる。一時間掛けても終わる作業じゃない。
[p]
[voice storage="data1/ボイス/v_lun4362.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「終わった」
[p]
[voice storage="data14/ボイス/v_yuu0545.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4363.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「終わったんだ。君が三時間ほど眠っている間に、私が最後の裾の始末を終えた」三時間？　そんなに自分が寝ていたことにも驚いたけど、じゃあルナ様はその間ずっと僕を起こさずに手縫いをして？
[p]
[voice storage="data14/ボイス/v_yuu0546.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様に、そんな手間と時間の掛かることを……」
[p]
[voice storage="data1/ボイス/v_lun4364.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が自分でやろうとしていたことだろう？　そのうえ君は、ただ終わらせようとしていたんじゃない」
[p]
[voice storage="data1/ボイス/v_lun4365a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まつり縫いでは、裾を靴で踏んでしまったときに引っかかる可能性がある。そう考えたから、自分の手間よりも私のことを優先して、より大変な千鳥がけを選んだんだろう？」
[p]
[voice storage="data1/ボイス/v_lun4366.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こんな状況でも着る人間のことを……私のことを考えて、手間を惜しまなかったんだろう？」ルナ様の手が頬に当たった。親指の先が唇の端に当たっている。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun09b.png"]
[voice storage="data1/ボイス/v_lun4367.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は相変わらずだな」
[p]
[voice storage="data1/ボイス/v_lun4368.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私のためなら手抜きなんてしない。妥協なんて覚えない。諦めようとしない」
[p]
[voice storage="data1/ボイス/v_lun4369.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の作った衣装を見ればわかる。ほんの少しも疑う余地のないほど、私に対する誠意と愛情が込められていた」
[p]
[voice storage="data14/ボイス/v_yuu0547.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いいえルナ様こそ……いつも僕に感謝して……僕を必要としてくれました」
[p]
[voice storage="data14/ボイス/v_yuu0548.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そのひとのためにどれほど尽くそうとしても、ルナ様に喜んでいただけたときの顔を思うと、苦労が苦労でなくなり、結局は自分のためになることばかりです」
[p]
[voice storage="data14/ボイス/v_yuu0549.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これでは誠意ではありません、もっとルナ様のために……尽くさせてください」
[p]
[voice storage="data1/ボイス/v_lun4370.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いつか自分の愛で潰れるぞ？」
[p]
[voice storage="data14/ボイス/v_yuu0550.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大丈夫です。ルナ様は僕をコントロールするのがお上手ですから」
[p]
[voice storage="data1/ボイス/v_lun4371.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん」頬がつねるように引っぱられた。でもそれは故意ではなく、手に力が入ってしまっただけみたいだ。
[p]
[voice storage="data1/ボイス/v_lun4372.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は本当に私のことが好きだな」
[p]
[voice storage="data14/ボイス/v_yuu0551.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、大好きです。お慕いしています」
[p]
[voice storage="data1/ボイス/v_lun4373.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も好きだ」
[p]
[voice storage="data14/ボイス/v_yuu0552.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「愛しています」
[p]
[voice storage="data1/ボイス/v_lun4374.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も愛してる」
[p]
[voice storage="data1/ボイス/v_lun4375.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「会いたかった」
[p]
[voice storage="data14/ボイス/v_yuu0553.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も……たった一ヵ月の間を何年の別れにも思い……」
[p]
[voice storage="data14/ボイス/v_yuu0554.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「また会えるとわかっているのに……ずっと、ずっとお会いしたいと願っていました……！」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun09c.png"]
[voice storage="data1/ボイス/v_lun4376.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう……！」
[p]
[voice storage="data14/ボイス/v_yuu0555.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様……！」その手を握った。彼女も握りかえしてくれた。
[p]
[voice storage="data14/ボイス/v_yuu0556.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「また会えるとわかっていたから……ずっと笑っているつもりだったのに、会いたいと思ったときに声を聞けないと、苦しくなってしまう気持ちが切なくて……」
[p]
[voice storage="data14/ボイス/v_yuu0557.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お会いできて幸せです……僕はあなたのことが好きです……！」
[p]
[voice storage="data1/ボイス/v_lun4377.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も好きだ……大好きなんだ君が……いつでも側にいてほしいんだ、君に……！」
[p]
[voice storage="data1/ボイス/v_lun4378.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「愛しているんだ……愛しているから……！」
[p]
[voice storage="data14/ボイス/v_yuu0558.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様……！」
[p]
[voice storage="data1/ボイス/v_lun4379.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今は……君の主人じゃない。そのままで愛してくれていい……！」
[p]
[voice storage="data14/ボイス/v_yuu0559.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ……」
[p]
[voice storage="data14/ボイス/v_yuu0560.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナっ！」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg32d.png"]
名前を呼んだことで愛情は膨れあがり、抑えきれなくなった僕たちはお互いの体を抱きしめた。めいっぱいの力で抱きしめあった。口付けを何度も交わしあった。求めあう気持ちは、僕たちをより深い行為へと導いていった。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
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
[jump storage="scenario/本編/L12_03B.ks" target="*MAIN"]
