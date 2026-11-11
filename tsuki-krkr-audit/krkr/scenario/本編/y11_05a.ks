; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"新婚びんびん？　物語\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y11_06A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg21a.png"]
[cm]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data1/ボイス/v_min6710.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝だー！　おはよー！」
[p]
[voice storage="data14/ボイス/v_yuu1501.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「おはよう湊、もうお弁当出来てるよ。朝食はパンを焼こうか、それともご飯を……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6711.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私の方が遅かった！　だんなさま早い！　早起きすぎ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_07.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu1502.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……お屋敷と同じタイミングで起きたら、やたら余裕があって。湊はゆっくり着替えて」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min6712.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……だんなさまってどさくさ紛れに言ったけど、それについてのコメントは？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_11.png"]
[voice storage="data14/ボイス/v_yuu1503.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「みんなに湊を奥さんだって紹介出来る日が楽しみだよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6713.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、模範解答だ。私のツッコミを許さない気だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_15.png"]
[voice storage="data14/ボイス/v_yuu1504.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まあまあ。それで、パンにする？　それともご飯？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6714.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー、そだねえ。せっかくもらってきたし、パンにしようかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data14/ボイス/v_yuu1505.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「バゲットは硬いからどうしようかなと思ったんだけど、レンジにトースター機能もついてるんだね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6715.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「庶民のレンジは色んな機能が詰め込んであるからね。さー、着替えよー」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
湊は張り切って、着替えを持って脱衣所に入っていく。うーん、何だかドキドキするな……屋敷でも何度か、『着替えるから後ろ向いてて』と言われたことはあったけど。
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se211.ogg" channel="1"]
……とりあえずパンを焼こう。と思っても、僕の聴覚が恐ろしく鋭敏に、かすかな衣擦れの音を聞き取る。
[p]
[voice storage="data1/ボイス/v_min6716.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ、覗いたりしてないよねー？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_05"]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu1506.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「しししてないよ、ちゃんとこっちで待ってるよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_35"]
[voice storage="data1/ボイス/v_min6717.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは、言ってみただけー。ゆうちょ、いつまでもピュアだね」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_04"]
ついに大人の階段を登ったといえるのに、確かに僕は……湊に異性を意識するだけで、未だに緊張している。……僕はどんどん彼女を好きになっている。結ばれても、二人で暮らしてもなお、恋しさが募るばかりだ。
[p]
[voice storage="data1/ボイス/v_min6718.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あい、おまたせー。洗濯ものはどうしよっか、私たち留守になっちゃうし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
そうだな……女の子の下着を夕方まで放置していたら、ちょっと危険かもしれない。この町がいい人ばかりといっても、全員が知り合いじゃないし。
[p]
[voice storage="data1/ボイス/v_min6719.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだ、ゆうちょのパンツで防御しとこう。男らしいパンツっていっぱい持ってる？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data14/ボイス/v_yuu1507.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「比較的シンプルなのしか無いけど……トランクスなら、湊の下着は隠せそうだね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6720.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だね。部屋の中に干してもいいけど、天気がいいと外に干したいよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data14/ボイス/v_yuu1508.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、そうだね。僕ので防犯効果があるといいけど……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
僕はいったんベランダに出て、すでに干してあった湊の衣類を、僕の服で隠した。二階の部屋だけど、こうしておくに越したことはない。
[p]
[voice storage="data1/ボイス/v_min6721.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー、ゆうちょが居てくれて良かった。頼れる旦那さまって感じだよね、こうして見ると」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data14/ボイス/v_yuu1509.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「困ったことがあったらすぐ相談するんだよ、だいたい解決出来ると思うから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_min6722.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やーんもー、頼り甲斐ありすぎー。ご飯まで作ってくれるし。当たり前みたいに洗濯してるし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_14.png"]
[voice storage="data1/ボイス/v_min6723.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「これはもう、私も頑張って稼がないとだね。ゆうちょをヒモにする勢いで」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
ヒモか……というか専業主夫か。向いているかもしれないと思ったけど、今は汗をかいて働きたい。
[p]
[voice storage="data14/ボイス/v_yuu1510.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「仕事は、商工会の人が紹介してくれるんだよね。早めに出た方がいいかな」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6724.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、７時になったら出よう。はー、でも外寒そうだね。ちゃんと着てってね、ゆうちょ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_07.png"]
僕らはひとしきり話してから、席について食事を始める。昨日貰った食材で作った朝食は、お屋敷のものと大きな差はなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg22f.png"]
僕と湊は戸締りをしてアパートを出ると、その足で商店街にある商工会の事務所に向かった。
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm53.ogg"]
[voice storage="data1/ボイス/v_x026012.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「やあ、柳ヶ瀬さんとこのお嬢さんだね。お父さんから話は聞いてるよ」
[p]
[voice storage="data1/ボイス/v_x026013.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「確か夏祭りのときに、東京で勉強してるって聞いたけど。地元でゆっくりしたくなったんかい？」
[p]
[voice storage="data1/ボイス/v_min6725.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「は、はい……いろいろありまして。しばらく、この町でお世話になります」
[p]
[voice storage="data1/ボイス/v_x026014.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「いつでも帰ってきてええからね、最近若い人は都会に出てくばっかやから。うちの娘も、大阪の方に出とるよ」それが地元民の素なのだろう、少し訛りのある口調で世間話をしながら、商工会の会長さんはいくつかの資料を出してくれる。
[p]
[voice storage="data1/ボイス/v_x026015.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「印刷工場の仕事と、大学の学食の仕事があるんだけど。話に聞くぶんには、学食のほうが大変みたいだね。大きいごはんの釜を運んだりするからね」
[p]
[voice storage="data1/ボイス/v_min6726.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆう……じゃなくて、遊星はどっちがいいと思う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_01.png"]
さすがにこういう場で愛称は礼儀に反するからな……けれど湊の言う『遊星』ってすごく新鮮だ。名前を呼ばれただけでドキッとする。
[p]
[voice storage="data14/ボイス/v_yuu1511.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあ、僕が学食のほうにしよう」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6727.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、じゃあ私は工場にします。男女は関係ないですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_x026016.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「両方とも、男女同じくらいの比率の職場だよ。今回の募集では、特に指定はされてないね」
[p]
[voice storage="data14/ボイス/v_yuu1512.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとうございます。面接などは……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_x026017.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「ああ、大丈夫大丈夫。即戦力ってことでの募集だから。今日だけ時給が下がるってこともないしね」東京のバイトは結構試用期間というのがあると聞いたけど、地方は良心的だな……今は千円の違いでもありがたい。
[p]
[voice storage="data1/ボイス/v_x026018.ogg"]
[cm]
[font color="#99ccff"]中年男性＠商工会会長[/font][r]「それにしても二人共、べっぴんさんだね。これは評判になりそうだ」
[p]
[voice storage="data1/ボイス/v_min6728.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは……おじさんたら、お上手ですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
僕も男だと分かってるはずなのに、それでも別嬪さんと言われてしまった……湊も分かっていて、悪戯っぽく僕を見やって笑っていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[layopt layer=1 page=fore visible=false]
僕は大学の学食に行って、三角巾と割烹着を着て、大量の野菜の皮を剥いたり、米を研いだりといった仕込みを担当することになった。
[p]
[msgshow]
[voice storage="data1/ボイス/v_y116006.ogg"]
[cm]
[font color="#99ccff"]中年女性＠おばさん[/font][r]「あらー、あんた手際いいわね。こういう仕事、前にもしてたの？」
[p]
[voice storage="data14/ボイス/v_yuu1513.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、ご主人様の食事を作る仕事を……あっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
サラリとご主人様と言ってしまった……変に思われないかな、と思ったけれど。
[p]
[voice storage="data1/ボイス/v_y116007.ogg"]
[cm]
[font color="#99ccff"]中年女性＠おばさん[/font][r]「ほんと大したもんよ、普通は新人さんだと倍くらい時間かかるもんね。仕込み終わったら、別の仕事も教えていい？　人出が足んなくてね」
[p]
[voice storage="data14/ボイス/v_yuu1514.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はいっ、何でもやります。ぜひ教えてください」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_y116008.ogg"]
[cm]
[font color="#99ccff"]中年女性＠おばさん[/font][r]「……怒らないでほしいんだけど、大蔵くんって男の子よね？　こんな綺麗な子見たことないわ、東京でスカウトとかされなかった？」
[p]
[voice storage="data14/ボイス/v_yuu1515.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……そんなことないですよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
そんなこんなで、僕は職場の人たちにも受け入れられ、夕方まで一日忙しく働いて、帰途についた。
[p]
[msgshow]
色々と思っても見なかった出来事はあったけど……家に帰ってからの湊との報告会で、いろいろ話したいと思う。給料が振り込みになるまでは、日当を現金で受け取る。封筒の重みを感じながら、僕は家の近くまでバスに揺られた。
[p]
[playse storage="data5/効果音/se412.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg22g.png"]
商店街でバスを降りたところで、湊からメールがあった。『お疲れ様。買い物してるから、そのへんで見つけて』とのことだった。
[p]
[voice storage="data1/ボイス/v_min6729.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、ゆうちょ、お疲れ様ー！　メールでは聞いてたけど、どうだった？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
昼休みに『うまくやっていけそう』とメールはしてあった。終わったあとも、その感想は変わってない……むしろ。
[p]
[voice storage="data14/ボイス/v_yuu1516.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、いい職場だったよ。先輩方も良くしてくれたし」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_min6730.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それがねえ……ゆうちょ、やっぱりすごいよ。もう、商店街でも評判になっちゃってる」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data14/ボイス/v_yuu1517.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え……ぼ、僕のことが？　どうして？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_16"]
[voice storage="data1/ボイス/v_min6731.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「商工会から紹介したから、会長さんが私たちの仕事ぶりを気にしててね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[voice storage="data1/ボイス/v_min6732.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大学に電話して聞いちゃったんだって、ゆうちょがしっかりやってるかどうか」
[p]
[voice storage="data1/ボイス/v_min6733.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そしたら、もう天井知らずにゆうちょのこと褒めちぎってたって。すごい子が来た、って、商工会に来る人全部に言ってるらしいよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data14/ボイス/v_yuu1518.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そうなんだ……普通に仕事をしてただけなんだけど、褒めてもらえたのは嬉しいな」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_min6734.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょにとって当たり前のことが、周りの人にはすごいことなんだよね。私も鼻が高いよ」
[p]
[voice storage="data1/ボイス/v_min6735.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それで、またこんなにもらっちゃった。半分は自分で買ったんだけどね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data14/ボイス/v_yuu1519.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「た、食べきれるかな……もう冷蔵庫いっぱいだし」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_min6736.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「仕事始めのご祝儀だと思って受け取ってきたけど、お父さんたちにお裾分けしたいくらいだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
僕たちは二人共、そんなに食べるほうじゃない……生活にはまったく問題がなく、２日で安定してしまったようだ。
[p]
[voice storage="data14/ボイス/v_yuu1520.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうだ、お給料は湊に預けておくよ。しばらくは現金で受け取ってくるから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6737.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え……いいの？　ゆうちょ、欲しいものとかないの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[voice storage="data14/ボイス/v_yuu1521.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、今のところはないよ。湊は女の子だから、いろいろ入り用だと思うし……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6738.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ねえ、どうしてそんなに人間が出来てるの？　全然非のうちどころがないよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]
[voice storage="data14/ボイス/v_yuu1522.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなことはないよ、普通だよ。昔からレディ・ファーストなんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6739.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……右よし、左よし。荷物よし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"]
湊はきょろきょろと周りを見回してから、持っていた買い物袋を降ろして僕に向かって身構える……そして。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_10.png"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu1523.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わっ……み、湊、こんな町中で……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_35"]
湊は思い切り、僕の胸に飛び込んできた。一歩後ずさるだけでなんとか受け止める。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min6740.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいの、誰も見てないって確認して抱きついたから。ゆうちょ、だーいすき。かっこいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_0_14.png"]
[voice storage="data14/ボイス/v_yuu1524.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「っ……湊……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_18"]
無邪気にそんなふうに言われると、何というか……愛しくてしょうがなくなる。けれどここじゃ、いちゃついているといずれ見咎められてしまう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_10.png"]
僕は湊の背中を撫でて落ち着いてもらう。そして、湊が置いた荷物を変わりに持った。
[p]
[voice storage="data1/ボイス/v_min6741.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……はー、このへんに誰もいない公園とかないかな。抱きついてくるくる回るやつがやりたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu1525.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そういうことなら、探してみようか。湊のリクエストには答えたいし」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6742.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとに？　よーし、ゆうちょのことくるくる回しちゃうよ。ジャイアントスイング的に」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data14/ボイス/v_yuu1526.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ、回されるのは僕なの？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_16"]
[voice storage="data1/ボイス/v_min6743.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一本勝負だよ、勝ったほうが今夜の主導権を握るんだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_08.png"]
[voice storage="data1/ボイス/v_min6744.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……なんて勢いで言ってみたけど、毎日は大変だよね。ごめん、今のは冗談」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_13.png"]
湊が恥じらいを取り戻したところで、逆に悪戯心が湧いてくる……僕は耳を塞いで、拙い演技をした。
[p]
[voice storage="data14/ボイス/v_yuu1527.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……えっ？　今なんて言ったの？　聞こえなかったよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6745.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……き、聞こえてなかったんならそれでいいよ。たはは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_13.png"]
ということは……今夜も……想像しただけで未だにぼーっとしてしまう。昨日が初めてだったっていうのに……こんな頻度でいいんだろうか。湊もはっきりとは言わないけど、期待するような目を僕に向けていた。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
[layopt layer=1 page=fore visible=false]
夕食の時間に、僕らは二人でお互いの仕事場について詳しく報告し合った。
[p]
[msgshow]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_min6746.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「印刷工場って持ち場がいろいろあるんだけど、私は刷り上がりを検品する仕事をしたんだよ」
[p]
[cm]
[voice storage="data14/ボイス/v_yuu1528.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「印刷物がきれいに出来てるかどうか、チェックする仕事だね。どうだった？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[voice storage="data1/ボイス/v_min6747.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、だいたい綺麗にできてるんだけど、たまーに紙ががたついてたり、落丁してるのがあったりしてね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_01.png"]
[voice storage="data1/ボイス/v_min6748.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「めくるときも慎重にやらなきゃいけなくて、最初は時間かかったけど、わりとすぐ慣れたよ」
[p]
[voice storage="data14/ボイス/v_yuu1529.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊は注意力があるから、そういう仕事は向いてるね」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_06"]
[voice storage="data1/ボイス/v_min6749.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ていうか、服を作るのもミリ単位のずれが命取りじゃん。そういうのには敏感なんだよね、うちらは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
そういうことか……学院で勉強したことが、少なからず役に立っているんだ。僕はメイドとして働いたことが、学食での仕事に直結してる。東京での日々が、ここでの生活の礎になってくれている……。
[p]
[voice storage="data1/ボイス/v_min6750.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょの仕事ぶりは、すっごい評判だったんだよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
[voice storage="data14/ボイス/v_yuu1530.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まだ初日だしこれからだよ、最初だけと思われても困るし」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[voice storage="data1/ボイス/v_min6751.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「学生さんからも評判良かったみたいだよ、あの学食の異常な美人誰？って」
[p]
[voice storage="data14/ボイス/v_yuu1531.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「男だよ！？」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[faceimg file="大蔵遊星/ASA_F_4_1_17"]
[playse storage="data5/効果音/se136.ogg" channel="1"]
湊の話によると、学食に男子学生から何件か、今日から働き始めた僕について問い合わせがあったようだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min6752.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「三角巾に割烹着だったら仕方ないよね。ゆうちょ、顔だけ見たらどう見ても女の子だし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data14/ボイス/v_yuu1532.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうか……三角巾だと女性に見えるかもしれないね。って、それはそれでショックだよ……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_14"]
[voice storage="data1/ボイス/v_min6753.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何言ってんの、それだけ綺麗だから女装とか出来るんじゃん。一種の才能だよ、そこまできたら」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
[voice storage="data1/ボイス/v_min6754.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「女装が懐かしくなったりしたら、たまにはしてもいいよ。なんちゃって」
[p]
[voice storage="data14/ボイス/v_yuu1533.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……そうそうすることは無いと思いたいな」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
学食に女装して通勤したら、どんなことに……いや、冗談でも考えるべきじゃないな、そんなことは。
[p]
[voice storage="data14/ボイス/v_yuu1534.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊も……その、美人だから。工場で騒ぎになったりしなかった？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_04"]
[voice storage="data1/ボイス/v_min6755.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、それなんだけど……どうしようか迷ったけど、捨てるのもしのびなくて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data14/ボイス/v_yuu1535.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_01"]
湊は持って帰ってきていた荷物の一つ、紙袋を持ってくる。そして、中から取り出したのは……大量の封筒だった。
[p]
[voice storage="data1/ボイス/v_min6756.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「その場で捨てちゃうことも出来ないから、持って帰ってきたんだけど……申し訳ないけど、読む気はないんだよね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data14/ボイス/v_yuu1536.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それって、もしかして……全部ラブレター？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_04"]
湊は困ったように笑って頷く。１０通じゃきかない……湊、初日からものすごい人気だったんだ。
[p]
[voice storage="data1/ボイス/v_min6757.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お昼休みにいきなり渡されたのが最初で、お仕事終わって帰るときにはこんなになってて……」
[p]
[voice storage="data1/ボイス/v_min6758.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「仕事中にこんなの書いてるなんてダメだと思うから、読まないけどね。来週の燃えるゴミの日に出しといてね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
１０人以上の恋心を、僕の手で葬るのか……いや、僕がするべきことだな。少し申し訳ないけど、きっぱりと捨てさせてもらおう。
[p]
[voice storage="data1/ボイス/v_min6759.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それで終わりかと思ったら、商店街で買い物するときに……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_03.png"]
[voice storage="data14/ボイス/v_yuu1537.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ええっ……ま、町でも声をかけられたとか？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_16"]
[voice storage="data1/ボイス/v_min6760.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは……驚くよね。私だって驚いたよ、ていうか正直言ってちょっと引いたよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
湊はまたも、困ったように頬をかいて頷く。
[p]
[voice storage="data1/ボイス/v_min6761.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が帰ってきたっていうの商店街で評判になってて、昔の同級生の人たちがね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[voice storage="data1/ボイス/v_min6762.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「全然話したことないような人まで、買い物してるときに声かけてきて。みんな、前から好きだったとかそんなこと言うんだよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data1/ボイス/v_min6763.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いきなり言われても困るし、私にはゆうちょがいるし。全部断ってきたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
あっけらかんと言う湊。僕は安心すると同時に、すごい女の子を恋人にしてしまったな……と感嘆する。
[p]
[voice storage="data1/ボイス/v_min6764.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しゃべったことある人もいたけど、私って親しみやすいけど、社長令嬢で高嶺の花的な存在だったんだって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[voice storage="data1/ボイス/v_min6765.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛もいつもそばに付いててガードしてくれてたしね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_00.png"]
[voice storage="data1/ボイス/v_min6766.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも会社が倒産したって聞いて、七愛もいなくて……チャンスだとか、そんなふうに思ったみたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data1/ボイス/v_min6767.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやいや、私にはだんなさまが居るしって言いたくなっちゃって、実際言っちゃったんだけどね」
[p]
[voice storage="data14/ボイス/v_yuu1538.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「言っちゃったんだ……それは、一発でとどめになりそうだね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_13.png"]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[voice storage="data1/ボイス/v_min6768.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それが、全然諦めてくれなくて……ゆうちょの写真見せても、女の子とルームシェアしてるとか、都合よく勘違いされちゃってさ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
……これほど男らしい写真を撮りたいと思ったことはなかった。僕には今、奇跡の一枚が必要だ。
[p]
[voice storage="data1/ボイス/v_min6769.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「とにかくアドレス聞きたいとか、そういうこと言う人もいたけど。仕事に出るとき携帯持ってないとか、そういう言い訳で切り抜けてきちゃった」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
持ってるんだけどね、と湊はカバンから携帯電話を取り出す。お茶目な仕草に微笑みながら、心底からの安心と、深い感謝を覚える。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_09.png"]
[voice storage="data1/ボイス/v_min6770.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「家まで聞きだそうとするから、早めに終わったのに時間潰すしかなかったよ。商店街の人達にも、内緒にしといてってお願いしといたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data1/ボイス/v_min6771.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好きになってもらえるのは嬉しいけど……ううん、こうなったらね、申し訳ないけど必要ないものって言わなきゃいけないよね」湊は紙袋をそのまま玄関先に出す。そして、申し訳ないという言葉通りに手紙に両手を合わせた。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min6772.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがとう、みんなの気持ちは無駄にしないからね。いや、この時点で無駄にしてるけど」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data14/ボイス/v_yuu1539.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ありがとう、湊」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
僕のことだけを見ていてくれる。その迷いのない気持ちが、すごく嬉しかった。
[p]
[voice storage="data1/ボイス/v_min6773.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ラブレター捨ててありがとうっていうのも……それで嬉しいって思う私も、ひどいよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_03.png"]
[voice storage="data14/ボイス/v_yuu1540.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……でも、仕方がない」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_09"]
[voice storage="data1/ボイス/v_min6774.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ、焼き餅焼いてくれてる。えへへ、なんか嬉しい。独占欲とかあるのかなって思ってたから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_14.png"]
少し前までは言われるままに生きていた僕には……独占欲なんて、ありえない感情だったけれど。……今になって、名波さんの気持ちが分かる。自分の好きな人が、誰かに心を奪われるなんて……想像するだけで、胸が張り裂けそうになる。
[p]
[voice storage="data14/ボイス/v_yuu1541.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「独占欲……僕にも、あるみたいだよ。ずっと、僕だけの湊で居て欲しい」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_09"]
[voice storage="data1/ボイス/v_min6775.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ……そ、そんな、情熱的な。ゆうちょ、ごはん食べて元気出ちゃった？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_17.png"]
[voice storage="data14/ボイス/v_yuu1542.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん。湊、お風呂に入ってきていいよ」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_20"]
[voice storage="data1/ボイス/v_min6776.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……一緒に入ろうよ、せっかくだから。ね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_14.png"]
[voice storage="data1/ボイス/v_min6777.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昨日みたいに、布団が凄いことになっちゃったらその……困るし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_19.png"]
話してるうちに、お互いに気持ちが高まってしまって……お風呂から上がってきたらしようとか、どうやって切り出そうとか、そんなことを考えてた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_10.png"]
桜屋敷で、お風呂に湊と瑞穂が無邪気に入ってきてしまったころが懐かしい。あの時とは全然違う気持ちで、混浴することになりそうだ……。
[p]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/Y11_06A.ks" target="*MAIN"]
