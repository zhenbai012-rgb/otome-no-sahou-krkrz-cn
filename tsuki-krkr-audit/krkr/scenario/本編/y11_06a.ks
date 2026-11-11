; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"湯けむりと艶姿\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y11_07A.ks" target="*MAIN"]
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
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg21c.png"]
[cm]
[playbgm storage="data1/音楽/bgm41.ogg"]
先に湊に入ってもらって、僕は後から服を脱ぎ始める……脱衣所は、ひとりずつしか入れない広さだからだ。
[p]
[voice storage="data1/ボイス/v_min6778.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ゆうちょー、まーだー？　風邪ひいちゃうよー」
[p]
[voice storage="data14/ボイス/v_yuu1543.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もう準備できたよ……えーと、タオルは巻いたほうがいい？」
[p]
[voice storage="data1/ボイス/v_min6779.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……どうせすぐ取っちゃうし、いいんじゃなーい？」いいんじゃなーい？　と言われても……すぐ取っちゃうのか。
[p]
[playse storage="data5/効果音/se854.ogg" channel="1"]
[cm]
もう、これくらいで恥ずかしがる関係じゃないし……と開き直ろうとしつつも、僕は前を隠して風呂場に入った。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[stopse channel="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min17a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[qlie tag="savefilter" arg="1"]
二人で背中を流し合って、浴槽に浸かろう……というところで。僕は湊に文字通りつかまってしまった。
[p]
[voice storage="data11/ボイス/v_yuu1544.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……嬉しいんだけど、不安になるよ。こんなことばかりしてていいのかな？」
[p]
[voice storage="data1/ボイス/v_min6780.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あー、そんな意地悪言って。さっき洗ってる時から、おっきくしてたくせに」
[p]
[voice storage="data1/ボイス/v_min6781.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「この子は正直なのに、ゆうちょは素直じゃないよね。ねー、困った旦那様だね」湊が僕の恥ずかしいところに話しかけている……そして返事をせずにいると、ちょん、と指先でつつかれた。
[p]
[voice storage="data11/ボイス/v_yuu1545.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ひぅっ……」
[p]
[voice storage="data1/ボイス/v_min6782.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「わ、ゆうちょの声がかわいい……そんなツボついちゃった？　つんつん」
[p]
[voice storage="data11/ボイス/v_yuu1546.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くぅ……そ、そのあたりはちょっと……あっ、く……」爪が綺麗に切られた指先で、裏の筋の部分を的確につついてくる……その都度快感が広がり、僕は風呂椅子に座ったままでのけぞった。さっき自分で洗ったから、綺麗ではあるんだけど……明るいところで見られるとまだ恥ずかしい。
[p]
[voice storage="data1/ボイス/v_min6783.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「これが昨日、入ってたんだよね……信じらんない。こんな太くておっきくて……」
[p]
[voice storage="data11/ボイス/v_yuu1547.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、あんまり言われると……その……くっ……」
[p]
[voice storage="data1/ボイス/v_min6784.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……最初は変な形だと思ったけど、こうして見るとかわいいよね。いい子いい子……」湊は愛おしげに僕のものを撫でてくれる……エッチなんだけど、それでいて可愛らしい仕草だ。こうしてると、仕事の疲れも忘れてしまう。僕もこういう行為が好きだと認めざるをえない。
[p]
[voice storage="data1/ボイス/v_min6785.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「じゃあ、口でするね。一回出しちゃってもいいよ……あむっ」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min17b.png"]
湊は口をいっぱいに開けて僕のものをくわえる。やはり、辛うじて入るくらいの太さだった。
[p]
[msgshow]
[voice storage="data1/ボイス/v_min6786.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んぐ……ふむ。ちゅっ……ちゅぷっ……ちゅっ、んむっ……ふぁ……っ」
[p]
[voice storage="data1/ボイス/v_min6787.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……ゆうちょ、気持ちいい？」
[p]
[voice storage="data11/ボイス/v_yuu1548.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ……ご、ごめん。あんまり良いから、浸っちゃってた……」
[p]
[voice storage="data1/ボイス/v_min6788.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ん……気持ちいいならいいよ、べつに。ぺろっ……もうえっちな汁がでてきた……」湊の身体を洗ってあげたときに、僕はかなり興奮してしまっていた……湊から口でしてくれると言ったとき、感激していたのは言うまでもない。
[p]
[voice storage="data11/ボイス/v_yuu1549.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くっ……う……うぅっ……上手になったね、湊……もういきそうだよ……」
[p]
[voice storage="data1/ボイス/v_min6789.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ちゅっ……ちゅっ……もう……？　ゆうちょ、早くない？」
[p]
[voice storage="data11/ボイス/v_yuu1550.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もうちょっと我慢しないとだめかな……くぁっ……！」湊は僕の弱音に愛撫の手を緩めるどころか、ふたたび大きく口を開けて、僕のものをを半ばまで含む。そして、手を床について支えて、ゆっくりあごを上下させ始めた。
[p]
[voice storage="data1/ボイス/v_min6790.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁ……んっ、んぐ……ちゅっ。ちゅぷっ……ふむむ……んむっ……ちゅぷっ……」生暖かい口内で、感じる部分に余すところ無く粘膜が触れる……湊は口の端から涎がこぼれてしまうほど、熱心にディープスロートを続けてくれた。
[p]
[voice storage="data1/ボイス/v_min6791.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んぐ……ふむ。んくっ……んむぅっ……ふぁっ。あごが疲れちゃった……」開放されるまでに僕は一度達しかけて、辛うじて踏みとどまった……けれど、湊の手は僕を休ませず、根本から先へとにゅるにゅるとしごいてくる。
[p]
[voice storage="data11/ボイス/v_yuu1551.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ぁ……あぁ……い、いく……ほんとにいく……」
[p]
[voice storage="data1/ボイス/v_min6792.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ん……出してもいいよ。いっぱい我慢して、えらいね……あむっ……ちゅっ……」がちがちにいきり立った肉棒をしごきながら、先端にしゃぶりつき、舐めて愛撫する……その波状の快楽に、ついに射精を抑制する意志がへし折られる。
[p]
[voice storage="data11/ボイス/v_yuu1552.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くぁ……あぅっ……く……うぁぁっ……！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min17c.png"]
[voice storage="data1/ボイス/v_min6793.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ……」
[p]
[cm]
熱いものが下半身を駆け抜けて、肉棒の先から勢い良く吐き出される。湊は薄く目を見開いて、その瞬間を凝視していた。
[p]
[voice storage="data1/ボイス/v_min6794.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「出てる……すごい、びくびくって……きゃっ……」
[p]
[voice storage="data11/ボイス/v_yuu1553.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くっ……はぁっ、はぁっ……」湊の言葉に応えるように、沈静化しかけた僕の肉棒が不意打ちで精液を放つ。湊の言うとおりしばらくビクビクと震えて、ようやく脈動はおさまった。
[p]
[voice storage="data1/ボイス/v_min6795.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……お風呂でよかったね、やっぱり。口で受けないと飛んじゃう」
[p]
[voice storage="data11/ボイス/v_yuu1554.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あはは……いつも、ありがとう……」脱力感の中で、湊のいつもの苦労をねぎらう。顔にかかったりすることは少なくないし、湊はそれを見越して口で受けてくれることもあった。
[p]
[voice storage="data1/ボイス/v_min6796.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……次は口で受けてあげようかな。まだ出るよね、これ」
[p]
[voice storage="data11/ボイス/v_yuu1555.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「す、すぐには無理だよ……もうちょっと落ち着いてから……」
[p]
[voice storage="data1/ボイス/v_min6797.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そうかなあ……まだおっきいんだけど。いっちゃった後って、しばらくだめなんだっけ」……ダメっていうこともないんだけど、いいのかな。こんな、精液にまみれてしまったものを舐めてもらうなんて。お風呂でしてるんだから、一回綺麗にしてから……ということでどうだろう。少し時間をおけば、僕も回復するし……と考えている間もなかった。
[p]
[voice storage="data1/ボイス/v_min6798.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……いいや、もう。待ってるのめんどくさいし」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min17d.png"]
[voice storage="data1/ボイス/v_min6799.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁ……あむっ。んむ……ふむむ。ちゅっ……ちゅぷっ……」
[p]
[msgshow]
[voice storage="data11/ボイス/v_yuu1556.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「み、湊……早い……もうちょっと考えさせて……うぁぁっ……」精液に濡れた僕のものを、湊が再び口に含んでしまう。容易に慣れる味ではないと思うんだけど……彼女は、全然構わないようだった。
[p]
[voice storage="data1/ボイス/v_min6800.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふむんむ……んむむ。ちゅっ……んくっ……」のどを鳴らして、精液と一緒につばを飲み込む……大丈夫だろうか。けれど僕の心配をよそに、湊の眉が一瞬寄っただけで、口での愛撫が中断されることはなかった。
[p]
[voice storage="data1/ボイス/v_min6801.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「なんとも言えない味……でもこれくらい飲めなかったら、愛情が疑われるよね。あむっ……」
[p]
[voice storage="data11/ボイス/v_yuu1557.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くぅ……い、いや、気持ちは嬉しいけど、出しちゃっても……いいと、思うよ……」湊が頭を動かすたびに、ぬるぬると肉棒が口腔の中でこすられて息が止まりそうな快感が走る。彼女に愛されていることを疑いようもない。
[p]
[voice storage="data1/ボイス/v_min6802.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んむ……んっ……んぐっ……けほっ、けほっ……の、喉突いちゃった……」
[p]
[voice storage="data11/ボイス/v_yuu1558.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ご、ごめん……もう綺麗にしてもらったから、そろそろ……」すごく気持ちいいんだけど、口でばかりしてもらうのも悪いかな……と思い始めていた。というより、正直に言ってすぐにでも湊の中に入れたい。
[p]
[voice storage="data1/ボイス/v_min6803.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……ちょっと物足りないから、最後までする……あむっ。ちゅっ……じゅぷっ……ちゅぷっ……」湊の口の中に、僕のものがふたたび出入りし始める。時折歯が当たってひやりとするけど、それを差し引いても十分過ぎるほど気持ちがいい。
[p]
[voice storage="data11/ボイス/v_yuu1559.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ……み、湊……もう……もう我慢できない……っ」湊の肩に触れて訴える。湊は頷いて、僕の肉棒の根本を握って支えながら、最後のスパートを始めた。
[p]
[voice storage="data1/ボイス/v_min6804.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふむっ……んむっ。ちゅっ、ちゅぷっ……ちゅぅぅっ……んくっ……じゅぷっ……ちゅぷっ……」湊が口をすぼめるようにして吸い付いてくれた瞬間、快楽が限界を越える……そして何度かストロークされたところで、その瞬間が訪れた。
[p]
[voice storage="data11/ボイス/v_yuu1560.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「い……いく……っ！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min17e.png"]
快楽にしびれきり、ぬめる粘膜に余すところ無く愛撫された肉棒の先から、熱い精液が迸り出る。
[p]
[msgshow]
[voice storage="data1/ボイス/v_min6805.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「…………」湊は何も言わずに、僕の射精を受け止めてくれる……苦しそうでも、驚いている様子もない。
[p]
[voice storage="data11/ボイス/v_yuu1561.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……湊……大丈夫……？」
[p]
[voice storage="data1/ボイス/v_min6806.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んん……んくっ……」さっきも飲んだのに、今のも全部……湊の喉が何度か動いて、嚥下されていくのがわかる。
[p]
[voice storage="data1/ボイス/v_min6807.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……ちゅぅぅっ」
[p]
[voice storage="data11/ボイス/v_yuu1562.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……っ、あぁ……」湊は最後の一滴まで絞り尽くすみたいに吸い付いてくる……その瞬間、全身に突き抜けるくらいの、ぞわっという快感が広がった。目の前に白く火花が散るほどの快楽……まだ僕が知らないことが、僕の身体には沢山ある。それを湊が引き出してくれる……男女の行為は、本当に奥が深い。
[p]
[voice storage="data11/ボイス/v_yuu1563.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ありがとう、湊……まだ、元気は残ってる？」
[p]
[voice storage="data1/ボイス/v_min6808.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……んむ……」湊が頷いてくれると同時に、二度も果てた僕のものが息を吹き返し、硬さを増し始める……。もしかして僕も湊も、絶倫なんじゃないだろうか……それとも、若さゆえか。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30h.png"]
一緒にお風呂場に入って、どれくらい時間が経っただろう……口でしてもらってる間に、もう１５分は過ぎただろうか。
[p]
[msgshow]
[cm]
どういう姿勢ですればいいのか……と考えたあげく、湊にお風呂のふちに手を突いてもらって、お尻を向けてもらうことにした。
[p]
[voice storage="data11/ボイス/v_yuu1564.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「湊、もう少し足を開いて……あっ……」足を開いた途端に、ぽたぽたと愛液が垂れ落ちる……湊も気づいていて、恥ずかしそうに後ろを伺った。
[p]
[voice storage="data1/ボイス/v_min6809.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……ゆうちょが可愛い声出すからだよ。責任……取ってね……」この場合の責任っていうのは……そうだな、考えるまでもない。僕はなお硬さを増したものを、すでに濡れている湊の陰裂に当てた。
[p]
[voice storage="data11/ボイス/v_yuu1565.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あっ……」にゅる、と卑劣の上を肉棒が滑って、その上の小さな穴に触れる。
[p]
[voice storage="data1/ボイス/v_min6810.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あっ、ちょっ……そ、そこ違う……」
[p]
[voice storage="data11/ボイス/v_yuu1566.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ごめん、滑っちゃって……でも、何だか入りそうな気がするね」
[p]
[voice storage="data1/ボイス/v_min6811.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ちょちょちょっ……ほ、ほんとに入れたいなら止めないけど……」
[p]
[voice storage="data1/ボイス/v_min6812.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ、やっぱだめ。だめだめだめ……それはだめ……」入れてもいいのか……と一瞬誘惑されたけど、まだチャレンジするには早い。僕の常識において、お尻は性交で使用する部分じゃない。……でも、可愛いおしりだな。そんなことを真剣に考えながら、僕は膣口を指で広げて、今度はずれないように肉棒に手を添える。
[p]
[voice storage="data11/ボイス/v_yuu1567.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「入れるよ……湊。力を抜いて……」
[p]
[voice storage="data1/ボイス/v_min6813.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「う、うん……あ……っ」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18a.png"]
湊のくびれた腰に手をかけ、一気に引き寄せるようにしながら、僕は一番奥まで湊の膣内に肉棒を押し入れた。
[p]
[cm]
[voice storage="data1/ボイス/v_min6814.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「はぁぁっ……あぁっ……は、入ってくる……ゆうちょの……っ」
[p]
[voice storage="data11/ボイス/v_yuu1568.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くっ……や、やっぱり締まるね……凄く……」最初に入るときは緊張からか、痛いくらいぎゅうぎゅうに締め付けてくる……動くのが怖いくらい気持ちがいい。
[p]
[voice storage="data1/ボイス/v_min6815.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……お腹の奥、当たってる……ゆうちょ、入れるの上手になってるね」
[p]
[voice storage="data11/ボイス/v_yuu1569.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「確かに当たってるね……ちょうど届くところに……」これが湊の子宮だろうか……きのうより肌と肌の密着感があって、僕の骨盤が湊のお尻をたわませるくらいに押し付けられている。
[p]
[voice storage="data1/ボイス/v_min6816.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「い、痛くなくなるとやばいね……ほんと気持ちいい……」
[p]
[voice storage="data11/ボイス/v_yuu1570.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……僕もいいよ、湊。ゆっくり動くね……」湊の形のいいお尻に手をついて、ゆっくりと腰を引く。膣内は十分に潤っていて、肉棒が抜けた部分が愛液に濡れ光っている。
[p]
[voice storage="data1/ボイス/v_min6817.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「くぅっ……うっ……うぅっ……んっ、んん……んぁっ……」腰を引いて、そして入れる。一番奥に入ってぐりぐりと腰を押し付けるようにすると、湊はくぐもった声を漏らす。もっと感じさせてあげたいけど……急ぐと、こちらがすぐにいってしまう。肉襞が絡み付いて、男性器の敏感な部分を耐えず刺激し続けていた。
[p]
[voice storage="data1/ボイス/v_min6818.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「どうしよう……すっごい気持ちいい……」
[p]
[voice storage="data11/ボイス/v_yuu1571.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「良かった……まだ痛いかなって、少し心配だったから」きのう、一度は湊をいかせてあげられたと思う……今日もそうしてあげたい。僕が２回いったんだから、湊も……女の子は一度に何回くらいいけるんだろう。寡聞にして知らないけど、複数回いけるようなら……。
[p]
[voice storage="data1/ボイス/v_min6819.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁっ、あぁっ……もっと早くして……私、全然っ……平気……はぅっ、今の……今のとこ、いい……っ」湊の膣内のお腹のほう……肉棒の裏筋にこすれる、ざらついた部分。そこが感じるみたいだ。そこを狙って、時折緩急をつけて腰を動かす。
[p]
[voice storage="data1/ボイス/v_min6820.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あっ……あぁっ……だめ……い、いくっ……くぅぅ……」湊はいきかけて身体をそらせたのに、我慢してしまう……どうしたんだろう。僕は彼女の腰を撫でつつ、動きを緩めて尋ねてみた。……と言っても、浴室にはパンパンと腰がぶつかる音が絶え間なく続き、濡れた肉の立てる淫靡な水音が響いている……こんなに良かったら、とても止められない。
[p]
[voice storage="data11/ボイス/v_yuu1572.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「湊……どうしたの？　さっき、いきそうになってたのに……」
[p]
[voice storage="data1/ボイス/v_min6821.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「うぅっ、くぅ……ゆ、ゆうちょに早いって言っといて……私が３分でいっちゃうとか……っ、あぅぅっ……」湊は今もいきそうになるのを我慢しながら話してる……僕はそれでも容赦せずにピストン運動を続ける。
[p]
[voice storage="data11/ボイス/v_yuu1573.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……我慢せずにいってくれたほうが嬉しいな……じゃあ、こういうのはどう……？」
[p]
[voice storage="data1/ボイス/v_min6822.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ど、どうって……はぅっ……くぅぅ……こ、この人全然容赦ない……っ、はぁぁっ……！」湊は入れてるときに胸を触られるのが良いって分かってる……僕は手を伸ばして、片方の乳房を揉んで乳首をつまみながら、出来る限り律動を速くした。
[p]
[voice storage="data11/ボイス/v_yuu1574.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「何度でもいっていいよ……湊……っ」
[p]
[voice storage="data1/ボイス/v_min6823.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あぅぅっ……うぅんっ……あっ、あぁ……いい……気持ちいい、ゆうちょっ……」僕は身体を倒して湊の背中にキスをしてから、腰を動かすことに集中する。湊の白い双臀に指を食い込ませて、一心にピストンを続け……
[p]
[voice storage="data1/ボイス/v_min6824.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁっ……あぁ……はぁぁっ……んんっ……！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[cm]
[voice storage="data11/ボイス/v_yuu1575.ogg"]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くっ……」
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18a.png"]
[cm]
湊が身体を反らして、耐えかねたような声を出す。その瞬間、奥まで入れたものが根本から先まで、今までにないほどの膣圧で締め付けられる。まるで射精を導くようにきゅぅぅ、と吸い込まれるように感じる……辛うじて耐えると、筋肉が弛緩して僕の半身が解放される。
[p]
[voice storage="data1/ボイス/v_min6825.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……い、いかされた……途中から意地になって、我慢してたのに……」
[p]
[voice storage="data11/ボイス/v_yuu1576.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そっか……すごいね、湊。こんなに我慢できるなんて……」僕の勝ちだね……と言ったら、湊はさらに負けん気を起こしてしまう。愛を交わすときは、どこまでも素直にならないと意味がない。
[p]
[voice storage="data1/ボイス/v_min6826.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「これから、いっぱいいかされそう……ゆうちょより多くなっちゃう……」いった回数がってことかな……数えてたとしたら、僕はもう１０回以上は彼女の手でいかされている。……これで２回めだから、まだまだ追いつかなさそうだ。もっと頑張らないとな。
[p]
[voice storage="data11/ボイス/v_yuu1577.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……そろそろ、動いても大丈夫かな？」
[p]
[voice storage="data1/ボイス/v_min6827.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「う、うん……ゆっくりね。いったばかりで結構……うっ、またそんな奥まで……」ちょっと余裕が戻ってきたな……うん、何回いかせてあげられるかどうか頑張ってみよう。僕はそんなことを考えつつ、湊の腰に手を添えて律動を再会した。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18a.png"]
[voice storage="data1/ボイス/v_min6828.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ、あのっ……ま、またいきそう……やばいやばい、ほんとやばい……」
[p]
[cm]
湊は五分くらいでいってしまう状態になってしまっていて、僕がいきそうになる前にいくことを何度か繰り返していた……気持ちはいいけど、そろそろ腰が……。
[p]
[voice storage="data1/ボイス/v_min6829.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁぁっ、い、いく……待って待って……今度いったらもう……もうっ……」
[p]
[voice storage="data11/ボイス/v_yuu1578.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「これで……もう４回めくらいかな……っ」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18b.png"]
[voice storage="data1/ボイス/v_min6830.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……はぁぁっ……あぁっ……い、いくぅぅっ……！」
[p]
[msgshow]
[fx kind="effect" file="effect/フラッシュh2"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18a.png"]
湊の中がきゅうっと締め付けてくる……僕は動くのをやめて、彼女の腰を撫でていたわりつつ、落ち着くのを待つ。
[p]
[msgshow]
[cm]
一度絶頂に達するのも相当の体力を使ってる……そろそろ僕もいかないと。湊には、５分以上我慢してもらわないとな……。
[p]
[voice storage="data1/ボイス/v_min6831.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「はぁっ、はぁっ……もうおかしくなりそう……エッチってこんなすごいんだ……」
[p]
[voice storage="data11/ボイス/v_yuu1579.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……ずっと続けてても飽きないくらいだけど……そろそろ、一緒にいけるように頑張ってみようか」
[p]
[voice storage="data1/ボイス/v_min6832.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「う……わ、私いきすぎだよね……わかってはいるんだけど、全然我慢できない……」
[p]
[voice storage="data11/ボイス/v_yuu1580.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もうちょっとだけ我慢できたら、僕もいけると思う。さあ、いくよ……っ」
[p]
[voice storage="data1/ボイス/v_min6833.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ゆ、ゆうちょが……あんっ、体育会系のりに……なってる……っ、くぅぅっ……うぅっ……」急に官能が押し寄せてしまわないように、僕はつとめてゆっくり動き始める。にゅるにゅると奥まで肉棒が達して、亀頭を残して抜くことを繰り返す。
[p]
[voice storage="data1/ボイス/v_min6834.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「くぅぅ……あ、あの……それ、普通に気持ちいいんだけど……っ、はぅぅ……っ！」湊の感じる部分には、普通に当たってしまう……ここを狙うと、湊はさっきだと本当にすぐいってしまった。
[p]
[voice storage="data1/ボイス/v_min6835.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あっ……うぅっ、くぅ……いく……いやいや、いっちゃだめなんだって……っ、はぁぁんっ……！」ぶんぶんと首を振りながら、湊は僕の突き入れに耐え続けている……おかげで、次第に僕も射精を意識し始める。
[p]
[voice storage="data11/ボイス/v_yuu1581.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もう少しでいきそうだよ……頑張って、湊」
[p]
[voice storage="data1/ボイス/v_min6836.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「うぅ……ひつじが一匹、ひつじが二匹……はぁっ……くぅぅっ……ひ、ひつじが一匹……あぁぁっ……」３つ数えるのすら無理なんだな……可愛い。僕はサディスティックになりつつあるな……よくない傾向だ。
[p]
[voice storage="data1/ボイス/v_min6837.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「もう……もういいよね……私、頑張ったよね……っ、あぁっ……くぅぅっ……い、いく……」きゅっ、きゅっと断続的に湊の膣内が締まり始める。その中を何度か貫くと、快感が一気に堰を切ってふくれ上がった。肉棒が痺れて、いうことを聞かなくなる……射精を堪えるという意志が、熱い白濁の衝動に押し流される。
[p]
[voice storage="data11/ボイス/v_yuu1582.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ……僕も……僕もいくよ、湊っ……！」
[p]
[voice storage="data1/ボイス/v_min6838.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ふぁっ、あぁ……っ、もう……もうだめぇぇっ……！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18c.png"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[voice storage="data11/ボイス/v_yuu1583.ogg"]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「くぁぁっ……！」
[p]
[voice storage="data1/ボイス/v_min6839.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「くはぁっ……ぁぁ……」
[p]
[layopt layer=13 page=fore visible=false]
[cm]
二人同時に身体を震わせて、絶頂に達する。僕は一度目の脈動の後で腰を引き抜き、少し赤くなったお尻に肉棒を押し付け……そこで射精が始まる。
[p]
[voice storage="data1/ボイス/v_min6840.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「はぁっ、はぁっ……いっぱい出てる……ゆうちょのが……」半刻も湊と繋がり続けているあいだに、精液が再びつくられてたみたいだ……本能に嘘はつけない。
[p]
[voice storage="data11/ボイス/v_yuu1584.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……ありがとう、我慢してくれて。いっぱいいかせてごめんね」
[p]
[voice storage="data1/ボイス/v_min6841.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……ごめんってことは……ないけど……うぅ、もうぐったり……」長い間同じ姿勢をとり続けて疲れてるんだろう……僕は労りの気持ちを込めて、彼女のお尻を撫でる。……いや、お尻じゃなくて腰だろう普通。こんなことしてたらまたすぐに僕は、性懲りもなく……。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/min18d.png"]
[voice storage="data1/ボイス/v_min6842.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……なんか完全に負けた気分……ゆうちょに全部持っていかれた……」
[p]
[msgshow]
[voice storage="data11/ボイス/v_yuu1585.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はは……そんなことないよ。僕は湊にはかなわないよ」
[p]
[voice storage="data1/ボイス/v_min6843.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「うぅ……その言い方もなんかなぐさめられてるみたいでやだ……」
[p]
[voice storage="data1/ボイス/v_min6844.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「私だけしてるうちは、かわいいゆうちょだったのに……」お屋敷にいる間は僕は愛撫だけで、湊は口と手で何度もしてくれた……おかげでげっそりもしたけど、今思い出しても初々しい気持ちになる。……エッチしたから一皮剥けたのかな、文字通り。ああ、僕の思考はもうだめだ……朝が来たら切り替えないと。
[p]
[voice storage="data1/ボイス/v_min6845.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「……絶対仕返ししてやる。負けっぱなしの私じゃないんだから……ぐぅ、力が出ない」
[p]
[voice storage="data11/ボイス/v_yuu1586.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あはは……それじゃ僕たち、なんだか戦ってるみたいだね」
[p]
[voice storage="data1/ボイス/v_min6846.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「毎日が勝負だよ、ほんとに。男と女の、プライドをかけた……はぁ、気持ちよかった。今夜はよく寝られそう」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se650.ogg" channel="1"]
それが最終的な総括なら、何も問題はないな……とりあえず僕はシャワーのお湯を出して、湊の身体を綺麗にしてあげようと思った。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30h.png"]
[qlie tag="savefilter" arg="0"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/Y11_07A.ks" target="*MAIN"]
