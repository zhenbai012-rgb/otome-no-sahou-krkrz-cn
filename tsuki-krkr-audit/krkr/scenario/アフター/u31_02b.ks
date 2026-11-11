; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"彼女は二挺拳銃\"|\"８月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/U32_01A.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg10c.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data12/ボイス/v_ufj33092.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さん、覚悟してください」
[p]
[faceimg file="ユルシュール/UFJ_F_3_0_08"]
[cm]
僕のスカートの中からユーシェの声が聞こえた。なんだか変な気分だ。彼女はごそごそと僕のタイツと下着を下ろしている。手で押さえようとしたら払われた。明らかに普通は立場が逆だ。
[p]
[voice storage="data12/ボイス/v_ufj33093.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私は遊星さんが性的なことに興味を持ってくれればと思い、今日は自分から積極的に動こうと思います」
[p]
[faceimg file="ユルシュール/UFJ_F_3_1_00"]
[voice storage="data13/ボイス/v_asa33055.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェは普段から積極的だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[cm]
この手の行為はなんだかんだで月に一度は求められるけど、その日はデザイン画が描けなくなるので、僕はもう少し頻度を減らしてもいいんじゃないかなと思っていた。
[p]
[voice storage="data12/ボイス/v_ufj33094.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんは消極的すぎます。何故ですか？　気持ちよくないんですか？」
[p]
[faceimg file="ユルシュール/UFJ_F_3_1_03"]
[voice storage="data13/ボイス/v_asa33056.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「気持ちいいとは思うよ。僕だって求めたくなる時はあるし」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data12/ボイス/v_ufj33095.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「本当です！？　じゃあ何故その時に言ってくれないんですか？」
[p]
[faceimg file="ユルシュール/UFJ_F_3_0_14"]
[voice storage="data13/ボイス/v_asa33057.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「だってここはお屋敷の中だし、誰に聞こえるかわからないんだよ。そもそもルナ様から借りてる部屋であって、なんだか罪悪感みたいなものもあるし」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data13/ボイス/v_asa33058.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それといつ誰が来るかもわからないよね。サーシャさんもそうだし、ルナ様だって物音がすれば尋ねて来るかも」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data12/ボイス/v_ufj33096.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「理性的な回答は結構です！」
[p]
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[cm]
怒られた。
[p]
[voice storage="data12/ボイス/v_ufj33097.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もっと遊星さんから欲望を剥きだしにして求められたいのに……どうしてわかってくれないんですか」
[p]
[faceimg file="ユルシュール/UFJ_F_3_0_06"]
[voice storage="data13/ボイス/v_asa33059.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うーん、言われて剥きだしにできるものかはわからないけど……」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data12/ボイス/v_ufj33098.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんは愛の営みに対して保守的すぎます……」
[p]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[cm]
守りに入ってしまうのは、僕の元からの性格でもあるかもしれない。
[p]
[voice storage="data12/ボイス/v_ufj33099.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「日本人は昔からそういう気質らしいですね。サムライ然り。ナデシコ然り。もっともそれが遊星さんの篤実で真面目で真っ直ぐな性格を育てたのなら、嫌いではありません」
[p]
[faceimg file="ユルシュール/UFJ_F_3_1_01"]
[voice storage="data13/ボイス/v_asa33060.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ。僕、マンチェスター育ちだよ。サムライよりイギリス紳士って言われたい」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data12/ボイス/v_ufj33100.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ムキーッ！」
[p]
[fx kind="ef01" file="effect/effect01" motion="振動" shake="1" shake="1"]
[faceimg file="ユルシュール/UFJ_F_3_1_05"]
[cm]
いいこと言ってたのに邪魔してしまったみたいだ。
[p]
[voice storage="data12/ボイス/v_ufj33101.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふう。何度かしてもまだ抵抗はありますが、遊星さんの身体だと思えば――」
[p]
[faceimg file="ユルシュール/UFJ_F_3_0_03"]
[cm]
[fx kind="ef01" file="none"]
[facehide]
[qlie tag="savefilter" arg="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data12/ボイス/v_ufj33102.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「――あむっ」
[p]
[voice storage="data13/ボイス/v_asa33061.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ」
[p]
[playse storage="data5/効果音/se207.ogg" channel="1" vol="50"]
[cm]
滑らかな感触を覚えて、思わずスカートを捲ってみれば、ユーシェが貴族としてはあるまじき行為をしていた。
[p]
[voice storage="data13/ボイス/v_asa33062.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「う……そ、それするの？」
[p]
[voice storage="data12/ボイス/v_ufj33103.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んー、むー、むー」口に含んでいるから喋れませんと言いたいんだろう。ユーシェは首を横に振った。
[p]
[voice storage="data12/ボイス/v_ufj33104.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んちゅ……ちゅ、んちゅっ……れろっ」
[p]
[stopse channel="1"]
[cm]
その間にもユーシェは僕の体の一部に舌を絡めながら這わせる。本音を言えば「これ」は苦手だった。どうも僕は一方的に「されている」側が苦手みたいで、奉仕されるより相手に尽くしたい気持ちが申し訳なさを生んでしまう。
[p]
[voice storage="data12/ボイス/v_ufj33105.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「れろっ、ちゅる……れろ、れろぉ……れろ、れろっ……んちゅ」
[p]
[voice storage="data12/ボイス/v_ufj33106.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「れろれろ……んん、んちゅっ……ちゅぱぁ……れろ、ちゅっ……れちゅっ」
[p]
[voice storage="data13/ボイス/v_asa33063.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユ、ユーシェ……その、僕も、しようか？」ふるふると首が横に動く。お互いに、というのは拒否された。
[p]
[voice storage="data12/ボイス/v_ufj33107.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「れろっ、れろ、ちゅるっ……れろ、れろ、れろぉ……ちゅ、んちゅっ、ちゅっ」
[p]
[voice storage="data12/ボイス/v_ufj33108.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅるぅ……ん、ちゅぱっ、れろっ……んちゅ、ん、んうっ……ちゅう、れろんっ……」
[p]
[voice storage="data13/ボイス/v_asa33064.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ん……ふっ、んんっ……」この絡みつくような快感も苦手だ。抑えたい性欲が無理やり搾りだされるような気がして、そんなものを吐きだす自分が恐ろしくなる。
[p]
[voice storage="data12/ボイス/v_ufj33109.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んぶっ、ちゅっ、んじゅるっ……んちゅ、ちゅっ、れろっ、んっ……じゅぽ、じゅるっ……んちゅ、ちゅうぅ」
[p]
[voice storage="data12/ボイス/v_ufj33110.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅっぽ！　じゅぷっ、んちゅうぅ……ちゅぱ、ちゅぱっ、んちゅ……ちゅっ！　んちゅ、んじゅるる……んぐっ」
[p]
[voice storage="data12/ボイス/v_ufj33111.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「けほっ、けほ……ん、んんむぅ……」
[p]
[voice storage="data13/ボイス/v_asa33065.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユ、ユーシェ？　きついなら少し休んでもいいよ？」言ってから気付いた。消極的な姿勢はやめてくださいと注意されたばかりなのに、どうして僕は気を使ってしまうんだろう。
[p]
[voice storage="data12/ボイス/v_ufj33112.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そこまで私に気を使ってくれるのなら、ウィッグを外していただけません……？」
[p]
[voice storage="data13/ボイス/v_asa33066.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え、これ？」意外な提案だった。何故そんなことを求めるんだろう。
[p]
[voice storage="data13/ボイス/v_asa33067.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「どうして？　だって外すと、後で付けるのにも時間が掛かるし……」
[p]
[voice storage="data12/ボイス/v_ufj33113.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私は普段の遊星さんが好きです。このままではまるで、女性と行為に及んでいるみたいです」
[p]
[voice storage="data13/ボイス/v_asa33068.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「大切なのは外見じゃなくて中身だと思うんだ。僕はどんな格好でもユーシェのことが好きだよ」正直に言えばウィッグを付け直すのは割と面倒なので、僕は適当な言い逃れをした。
[p]
[voice storage="data12/ボイス/v_ufj33114.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そういうものですか……？　まあいいです。大切なのは遊星さんに性欲を持ってもらうことです。というわけで、ここから激しくいきます」
[p]
[voice storage="data13/ボイス/v_asa33069.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えっ」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32b.png"]
[voice storage="data12/ボイス/v_ufj33115.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅぽっ……んじゅっ、じゅぱっ、じゅるるうっ！」
[p]
[voice storage="data13/ボイス/v_asa33070.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ……！　ん、ふうッ……！」ユーシェの手が僕の棒の部分を固く握った。そのまま上下に手が動きはじめる。こうされてしまうと、いよいよ快感が抑えることができなくて、自分を見失いそうな感覚に快感とは別の意味で身体が震える。
[p]
[voice storage="data13/ボイス/v_asa33071.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「やっ、あん、まり……強くは……」
[p]
[voice storage="data12/ボイス/v_ufj33116.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んじゅっ！　じゅるっ！　んじゅっ……じゅぽ！　じゅぱっ、じゅぷるっ……ちゅ、じゅうっ！」
[p]
[voice storage="data12/ボイス/v_ufj33117.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅぷ！　じゅるっ、んじゅっ、ちゅっ……れろ、れろぉ、んちゅっ、れろっ、じゅぱっ！」全然言うことを聞いてくれない。むしろ動きが激しくなった。
[p]
[voice storage="data12/ボイス/v_ufj33118.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んん……んふふ」
[p]
[voice storage="data13/ボイス/v_asa33072.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あっ……」おまけにユーシェの手が、僕の触れられたくない部分に伸びてきた。僕の根本にある袋の部分。その細い指がいやらしく動き、官能的な部分をくすぐるように弄りまわす。
[p]
[voice storage="data13/ボイス/v_asa33073.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「う、ううっ……それ、嫌かも……んんっ！」そこを弄られるのは、射精するためとは違い、性欲を刺激するための行動だ。つまり本来ならなくても良いもので、脳が溶かされるようなこの快感は、自分の無垢な部分を削られていくみたいでひどく怖い。だけどその快感を否定したことも、彼女に身体を預けている今の状態では失策でしかなかった。
[p]
[voice storage="data12/ボイス/v_ufj33119.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んふ？　んふふふ……」ユーシェがわざと唾液を根本に垂らした。僕の触れられたくない部分に、ぬるりとそれが塗りつけられる。彼女の指も唾液でべとべとになり、そのぬめりが淫靡に光っている。やめてと僕が言う前に、快感を増幅させる粘液がたっぷり付いた状態で掻きまわされた。
[p]
[voice storage="data13/ボイス/v_asa33074.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ひっ！　あっ、やっ、んんっ……ふうッ、はっ、やっ……んっ！」
[p]
[voice storage="data12/ボイス/v_ufj33120.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅぶっ！　じゅるっ、んじゅっ、ちゅっ……んじゅっ、ちゅっ、んじゅ！　ちゅっ、んちゅううぅ……」
[p]
[voice storage="data12/ボイス/v_ufj33121.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅるるっ、んちゅっ、ちゅう……はッ、はあっ、んっ、じゅるぅ……ちゅぱっ！　じゅるっ！　んちゅっ！」
[p]
[voice storage="data13/ボイス/v_asa33075.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「やっ、待って……！　もう、そんな風にされたら、すぐっ……！」だけどユーシェは待ってくれない。より強く手を握り、先端を口で愛撫する。
[p]
[voice storage="data12/ボイス/v_ufj33122.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んじゅっ！　じゅぷっ！　じゅぽっ！　じゅるっ！　んジュルッ！　んじゅっ！」
[p]
[voice storage="data12/ボイス/v_ufj33123.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅぱっ！　じゅぽっ！　じゅるるっ、んじゅっ！　じゅっぱ！　じゅぽっ！　じゅるるぅ……じゅるっ！」
[p]
[voice storage="data12/ボイス/v_ufj33124.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅっぷ、れろっ、れろれろ……んむっ、じゅうっ！　じゅるッ！　じゅるッ……じゅぽ！　じゅぽっ！」
[p]
[voice storage="data13/ボイス/v_asa33076.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はあっ、はッ、あっ……やっ、んんんッ……はッ、はああっ！」思わず足を外側へ開く。恋人の前でだらしのない格好をしようとしているのに、より快楽を求められる体勢を求めて、情けなくも膝を開いてしまう。
[p]
[voice storage="data12/ボイス/v_ufj33125.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んじゅるっ！　じゅるじゅる……じゅぷっ！　ちゅうっ、ちゅっ！　んちゅ、じゅるるっ……！」ユーシェの頭を抱えたい。でもそれだけは超えてはいけない一線となって、快楽だけを求めてしまいそうな自分の中に、一点の理性を保たせることができた。
[p]
[voice storage="data13/ボイス/v_asa33077.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「で、出るっ……ごめんっ、出そっ……で、出ちゃうっ……！」
[p]
[voice storage="data12/ボイス/v_ufj33126.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んじゅっ！　じゅるっ！　じゅっぱ！　じゅぽっ！　じゅぶっ、じゅぶるるっ、じゅぶんっ！」
[p]
[voice storage="data12/ボイス/v_ufj33127.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゅっぽ！　れろッ、れろんっ……んじゅっ！　じゅぽっ！　じゅぽっ！　じゅぽんっ……じゅぶるうっ！」
[p]
[voice storage="data13/ボイス/v_asa33078.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ！　やっ、はッ……あ、あああああっ！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32c.png"]
[fx kind="ef01" file="effect/フラッシュH"]
[voice storage="data13/ボイス/v_asa33079.ogg"]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、ああああああ――っ……はあッ！」
[p]
[voice storage="data12/ボイス/v_ufj33128.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んぶッ！？　んぐっ、ん、んぐ……んぐ、んぐっ、ごく……ごくん」
[p]
[voice storage="data13/ボイス/v_asa33080.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はッ、はあっ、はっ……はぁ……あ、はあっ……ああ……」
[p]
[fx kind="ef01" file="none"]
[cm]
ユーシェの……口の中へ、出しちゃった……。ぐったりと全身から力が抜ける。何が嫌だと言えば、この時のどうしようもない倦怠感が僕は嫌いだった。前向きな活力と、その後の行動の意思を奪われるような虚脱感……家事も、デザイン画も、今日はもういい……と思う自分が生まれてしまうことが嫌だった。だけど、どうしようもなく気持ちがいい……荒い息を吐きながら、ユーシェの手を握った。
[p]
[voice storage="data13/ボイス/v_asa33081.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ありがとう……えっと、すごく気持ち良かった……」懸命に奉仕してくれた彼女に礼を述べる。少し強引ではあったものの、ユーシェが僕のためを思ってしてくれたことだ。
[p]
[voice storage="data13/ボイス/v_asa33082.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「でも、今日はここまでだね……僕の方からはユーシェに全然してあげられなくてごめん……」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj32d.png"]
[voice storage="data12/ボイス/v_ufj33129.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んちゅう……」
[p]
[voice storage="data13/ボイス/v_asa33083.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「！？」
[p]
[font size="40:40"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[cm]
びっくりした。何故ならユーシェが、出したばかりの僕のその箇所を吸いはじめたから。
[p]
[font size="24:24"]
[cm]
あの舌が絡みついてくるような、滑らかな快感に襲われる。呑みこまれる自分を想像して、ぶんぶんと首を横に振った。
[p]
[voice storage="data13/ボイス/v_asa33084.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユ、ユーシェ？　今日はもうしてもらったから、これ以上は……」
[p]
[voice storage="data12/ボイス/v_ufj33130.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あとひと押しの気がします……遊星さんが、愛情のままに私を求めてくれそうな気配が、先ほどしました……」ぎくりとした。確かに僕は求めてしまいそうになった。ユーシェの頭を抱えて「もっと強く」とねだってしまいそうになった。それがバレている。このままだと、ユーシェの狙い通りに求めてしまう。お互いに一個の性欲の塊となって、融けあうような身体の交わりを重ねてしまう。
[p]
[voice storage="data12/ボイス/v_ufj33131.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んちゅ、んちゅう……れろっ」艶かしい感触は、僕の身体の芯を溶かしていく。このままだと理性が壊れてしまいそうで……。
[p]
[voice storage="data12/ボイス/v_ufj33132.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んちゅっ、ちゅっ、れろぉ……ちゅ、ちゅうっ……んふふふ」うう、見透かされてる気がする……こうなっては、ユーシェの狙いを回避する方法は一つに思われた。
[p]
[voice storage="data13/ボイス/v_asa33085.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユ、ユーシェ」
[p]
[voice storage="data12/ボイス/v_ufj33133.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「なんです？」
[p]
[voice storage="data13/ボイス/v_asa33086.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「僕から、していい？　ユーシェの身体に挿れたい」
[p]
[voice storage="data12/ボイス/v_ufj33134.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「えっ……本当です！？」主導権を僕が握り、乱れすぎた行為に及ばないこと。それが理性を保ちつつ、愛の行為を全うする方法だと考えた。
[p]
[voice storage="data12/ボイス/v_ufj33135.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんの方から私の身体を求めてくれるなんて嬉しいです。どういう風にしてくれます？　できれば遊星さんの顔が見える形がいいです」顔は、見られたくないなあ。恋人の要望ではあったけど、ユーシェの背中側に回った。もちろん文句を言われたけど、恥ずかしいからとごめんなさいさせてもらった。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33a.png"]
[voice storage="data12/ボイス/v_ufj33136.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「よく考えたら、これは私の方が恥ずかしい気がします……」そこに気付かれてしまった。
[p]
[voice storage="data12/ボイス/v_ufj33137.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ！　しかもこのままではキスができません！」
[p]
[playse storage="data5/効果音/se131.ogg" channel="2"]
[voice storage="data13/ボイス/v_asa33087.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「いまちょっとだらしない顔してるから。ごめんね」
[p]
[voice storage="data12/ボイス/v_ufj33138.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ゆ、遊星さんのだらしない顔……？」快楽で蕩けたところに、ユーシェの甘い言葉で誘われたら、自分が陥落してしまう予感がする。だからこの形を選んだ。
[p]
[voice storage="data12/ボイス/v_ufj33139.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あの真面目な遊星さんの乱れる顔なら見たいですっ」
[p]
[voice storage="data13/ボイス/v_asa33088.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェの前ではもうちょっと紳士でいさせて」メイドの格好をした紳士もないだろうけど、僕はまだ夢見がちなお年ごろだった。それじゃ……紳士なら、いきなりだなんて乱暴な真似は避けないと。
[p]
[voice storage="data13/ボイス/v_asa33089.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ、いきます」
[p]
[voice storage="data12/ボイス/v_ufj33140.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ……遊星さんが、自分からその気に」ユーシェに口でしてもらったから、ある程度の硬さは保ててる。彼女の入り口を目で確認しながら、自分の先端を押しあてた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33b.png"]
[voice storage="data12/ボイス/v_ufj33141.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んんッ……」唾液が潤滑油になり、ユーシェの体を楽々と割いていく。すぐに根本まで見えなくなった。
[p]
[voice storage="data13/ボイス/v_asa33090.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ぜ、全部入ってる……これから動くよ」
[p]
[voice storage="data12/ボイス/v_ufj33142.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんとずっと繋がったままでいるのにも憧れますけど……」
[p]
[voice storage="data13/ボイス/v_asa33091.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それは心地いいだろうけど、時間にキリがないと思うよ。それにこのまま朝を迎えたら、夏とはいえ風邪を引きそう」
[p]
[voice storage="data12/ボイス/v_ufj33143.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「こんな時でも健康の心配ですか。遊星さんは冷静ですね」
[p]
[voice storage="data13/ボイス/v_asa33092.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「紳士だからね」くすりと笑われた。ちょっとは本気だったのに、ひどい。それなら英国紳士のリードを見せてあげよう。ユーシェに「とても良かったです」と言ってもらえることを目指して、彼女の中で往復を始めた。
[p]
[voice storage="data12/ボイス/v_ufj33144.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ！　んんッ……ふっ……」
[p]
[voice storage="data12/ボイス/v_ufj33145.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はッ、んぅ……んっ！　んんっ、はッ、ああっ……ん、んうっ！」甘い声が漏れはじめた。ここまでは僕がユーシェにしてもらうばかりだったから、ようやくユーシェに尽くせている思いだ。
[p]
[voice storage="data12/ボイス/v_ufj33146.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あッ、やっ……んっ、はあっ、ふッ……はっ、ああっ、んっ……んんッ、ふふっ……」
[p]
[voice storage="data13/ボイス/v_asa33093.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「わ、笑ってる……？」
[p]
[voice storage="data12/ボイス/v_ufj33147.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……好きな人にしてもらっていると思うと、気持ちよくなってくるので……ふふっ」今日はなんだかユーシェに余裕があるなあ。普段は僕だってもう少し余裕があったと思うんだけどな。でも拗ねて乱暴にならないよう、ゆっくりと、彼女の呼吸に合わせて挿入のリズムをとる。
[p]
[voice storage="data12/ボイス/v_ufj33148.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……んッ、んっ、はっ……はあっ、んっ……あっ！　ああッ、あっ……」
[p]
[voice storage="data12/ボイス/v_ufj33149.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああッ、あっ……うっ、んんっ……んっ、んっ！　んんっ、はッ、あっ、あああっ！」
[p]
[voice storage="data12/ボイス/v_ufj33150.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あんっ！　あ、はッ……んっ……ふッ、くうっ……んんんっ！　あんっ！　あっ！　あぁ……」いい調子だ。ユーシェの息遣いと、僕のリズムが合ってきてる。徐々にこちらの快感も高まってきた。時折、ユーシェが自ら快感を求めたのか、腰を押しつけるように動く時がある。この誤差がある程度で、僕はきちんと恋人のリードができている。
[p]
[voice storage="data12/ボイス/v_ufj33151.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「やっ、ふッ、くっ……んんっ……んっ！　んっ、はッ……あ、ああッ、あんっ……や！　うッ、くぅ……」
[p]
[voice storage="data12/ボイス/v_ufj33152.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ、ふあっ、あっ、んっ！　いい、ですっ……あっ、はッ、感じ、られます……んっ！　はあっ、ふあっ、はあっ……」
[p]
[voice storage="data12/ボイス/v_ufj33153.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「気持ちいい、です……ふふッ、私の呼吸に合わせようとして動いているのが、かわいい……」
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[cm]
見抜かれてる！やはり努力は普段からの経験がものを言う。付け焼刃で結果を出そうなんて、思い上がりでしかないことを僕はよく学んだ。ユーシェに喜んでもらえるのなら、座学だけでもこの手の行為の勉強をしようかなあ。
[p]
[voice storage="data12/ボイス/v_ufj33154.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んッ、ふっ、んんっ……くっ、はあっ、はっ、あっ……んっ！　あっ、はッ……」
[p]
[stopse channel="1"]
[voice storage="data12/ボイス/v_ufj33155.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はあっ、あっ……はンっ！　あんっ！　あっ、ああッ、くっ……あ、ああっ！　あんっ！」
[p]
[voice storage="data13/ボイス/v_asa33094.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はッ……ユーシェ……その、もう、出そうかも……」英国紳士は勝手に果てない。一人で満足してはいけないと思い、ユーシェに自分の状況を伝えた。
[p]
[voice storage="data12/ボイス/v_ufj33156.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ、ああっ、はッ、んくっ……はいっ、どうぞ……私の方は、いつでも……」
[p]
[voice storage="data12/ボイス/v_ufj33157.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んんッ、んっ……はっ、ああっ！　あっ、ふあっ、あっ、はッ……はあっ、ああっ」
[p]
[voice storage="data12/ボイス/v_ufj33158.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああッ、やっ、はっ……んっ、くっ、ああっ、んあっ、あっ、ああっ……あっ、やっ、ぅあっ、あっ、ああっ！」
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[voice storage="data13/ボイス/v_asa33095.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ、くっ……で、出るっ……！」今日二度目の純粋の消失。僕はユーシェの中から引きぬくと、その背中に搾りだされた快感を迸らせた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33c.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data12/ボイス/v_ufj33159.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あっ、はあっ……！　あっ、んんっ、はッ……はっ、はあっ、はっ、はあッ……」
[p]
[voice storage="data13/ボイス/v_asa33096.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んッ、くうっ……んっ、ううっ、はあッ……はっ、くうっ……んっ、んんっ……」最初は勢いよく飛びだしたものの、その後はぽたぽたと、残滓のような液体がユーシェの体へ垂れていった。気持ちいい……んだけど、一度目に比べると、刹那的な快感のようだった気もする。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj33d.png"]
[voice storage="data12/ボイス/v_ufj33160.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふふっ……遊星さん、まだどこか遠慮してました……？」
[p]
[voice storage="data13/ボイス/v_asa33097.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そ、そういうのもわかるものなの？」ドキリとした。してる側はユーシェがどんな気持ちかわからないのに、こちらの考えてることだけ筒抜けなら、僕に余裕なんてないじゃないか。
[p]
[voice storage="data12/ボイス/v_ufj33161.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「わかるというほどのものではありませんけど、以前に心行くまで求めあった時は、もっと夢中になって動いていた気がします……あの、ショーの日の教室での時間などです」
[p]
[voice storage="data12/ボイス/v_ufj33162.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「何か恐る恐るというか、探り探りというか……何度も肌を重ねているのにです」
[p]
[voice storage="data13/ボイス/v_asa33098.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。この行為を求めて、浸っている自分を想像すると、怖くなる時があって……いつもではないんだけど、たまに自分が堕落してしまいそうで」それが遠慮というなら、一度目と二度目の快感の差は、その結果が如実に出た形なんだろうか。この行為の基本は、どれだけ没頭できるものなのかという部分かもしれない。ユーシェに恋人として誠意を見せるのなら、快楽だけを求めるべきなんだろうか。
[p]
[voice storage="data13/ボイス/v_asa33099.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もし愛情が足りないと思われたのならごめん」
[p]
[voice storage="data12/ボイス/v_ufj33163.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「謝らなくてもいいです。今日は私の方から遊星さんを巻きこんだようなものでした」
[p]
[voice storage="data13/ボイス/v_asa33100.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そんなことないよ。こういうのはお互いの気持ちだよ。うん、体を触れあわせるのは、恋人だなって気持ちになるよ」
[p]
[voice storage="data12/ボイス/v_ufj33164.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「恋人にフォローを入れてくれる遊星さんが大好きです。さ、今から愛しあいましょう」
[p]
[voice storage="data13/ボイス/v_asa33101.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「今から！？」三度目は無理だよ？　という意思を伝えようと、首を高速で横に動かした。そんな僕を見たユーシェはころころと笑っていた。
[p]
[voice storage="data12/ボイス/v_ufj33165.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんの頭がその方面で一色になっています。私が一番求めるものは何だと思いますか？」
[p]
[voice storage="data13/ボイス/v_asa33102.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、もしかして……キス？」
[p]
[voice storage="data12/ボイス/v_ufj33166.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうです。せっかくこれだけ触れあっているのに、全然キスをしていません」
[p]
[cm]
[faceimg show="true"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg10c.png"]
ぷうと顔を膨らませるユーシェが想像できたので、僕の恋人の輪郭を崩したままにしてはいけないと、体の向きを変えた。僕の顔が真正面に来ると、ユーシェは喜んでキスをした。何度も何度も優しいキスも熱いキスも繰りかえした。この分なら、ルナ様のことは一度忘れることができたかな？
[p]
[voice storage="data13/ボイス/v_asa33103.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「これで明日からはデザインが沢山描けそうだね」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data12/ボイス/v_ufj33167.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そのことを言うのはやめてください。今は現実逃避していたいんです」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[voice storage="data13/ボイス/v_asa33104.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あれ？　『情熱』をテーマにしたデザインを想像したいと言ってたよね？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data12/ボイス/v_ufj33168.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「卑猥な服になりそうなのでやめました。次のテーマは『キス』にします」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data13/ボイス/v_asa33105.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それは……いま自分がしたいことを口にしてるだけだね」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
言ってることは間違ってなかったと思うけど、キスで口を塞がれたから何も言えなくなった。
[p]
[layopt layer=2 page=fore visible=false]
[cm]
本当に大丈夫かなあ、フィリコレのデザイン。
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
[layopt layer=base page=fore visible=false]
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
[jump storage="scenario/アフター/U32_01A.ks" target="*MAIN"]
