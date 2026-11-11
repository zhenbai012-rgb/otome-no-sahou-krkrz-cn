; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"長兄の雪解け\"|\"始業式当日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/HAAS06.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
――そして、お兄様と約束していた期日……僕にとって学院に入ってから何度目かの、運命の日がやってきた。これからも通い続けられるかどうかという意味では、今日でここに来るのも最後になってしまうかもしれない。けれど、結果がどうなったとしても……、
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
車を降りて、トランクケースに入れた衣装を運び出す。エントランスに入ったところで、隣を歩く瑞穂が僕の様子をうかがう……そして。
[p]
[voice storage="data12/ボイス/v_miz34355.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どっちに転んでもいいって思ってる？　頑張ったから、それでいいって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa34258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん。こんな時でも私は、瑞穂に頼りっぱなしだなと思って……情けないな」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data12/ボイス/v_miz34356.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「持ちつ持たれつだと思う。私、本番には強いほうだから。朝日は、クリスマスの時みたいに見ていて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data12/ボイス/v_hok34158.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ここまで来たら、望む結果を手に入れなければ。私は嫌だな、何年も経った後に、朝日が学院を出て行ったことを思い出すなんて」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[position layer=7 page=fore left=$c_right top=0]
[image layer=7 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa34259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。私も……まだ、出て行きたくないです。ここに居たい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun34061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふっ……いいな、それ。君がそう言わないと、何も始まらないからな」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[layopt layer=7 page=fore visible=false]
[voice storage="data12/ボイス/v_ufj34032.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「男性だってみんなに知らせた途端、卒倒する生徒が数名だったら大丈夫だと思いますわ。多数決です」
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_02.png"]
[voice storage="data12/ボイス/v_nan34014.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「最近、少し貧血気味で……不慮の事故で、ちょうど倒れるように時間の計算をしているわけでもない」
[p]
[layopt layer=8 page=fore visible=false]
[voice storage="data12/ボイス/v_min34028.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やー、それはやらかしだよ。七愛、私よりひじきとか昆布とか好きじゃん。鉄分みなぎってるじゃん」
[p]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_02.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_nan34015.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様に私の食生活を把握されているなんて……もっと把握してください。いいえ、七愛を掌握してください」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data12/ボイス/v_min34029.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちなみに私はほうれん草とか好きだよ。鉄分たっぷりー」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
会話が通じてないけど、名波さんは幸せそうだ。友達想いって素敵なことだよね。
[p]
[voice storage="data12/ボイス/v_yat34026.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「卒倒しなくても、ショックで顔面蒼白になる人もいそうですが……箱入りお嬢様を侮ってはいけませんよ」
[p]
[layopt layer=9 page=fore visible=false]
[voice storage="data12/ボイス/v_sbj34033.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ひとりずつに、遊星くんが男性の魅力を教えてあげるとか……それはもっと違う問題が発生するわね」
[p]
[layopt layer=10 page=fore visible=false]
[voice storage="data12/ボイス/v_miz34357.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「不純異性交遊は私が嫌なので、させられません」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_05.png"]
[layopt layer=4 page=fore visible=false]
僕らは純粋だからね、って言って突っ込まれる展開にするべきなのかな。それとも瑞穂は、僕との付き合いを同性交遊だと思っていたりして……。
[p]
[voice storage="data12/ボイス/v_lun34062.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実は女装してる男がもう一人混じっていて、朝日が逆に襲われたらどうする。ひとたまりもないぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[voice storage="data12/ボイス/v_ufj34033.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは当家のメイド……いえ、何でもないですわ。というか、考えてみたらあなたも問題大アリですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data12/ボイス/v_sbj34034.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「私はいいのよ、イオンの眼中に入ってないから。あいつ、私を見ると目が潰れちゃうのよ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
そういえばそうだなぁ……サーシャさん、お兄様と旧知の仲なのに、普通に看過されてる。やっぱり僕だけなんだ、現実と戦わなきゃいけないのは。
[p]
[voice storage="data12/ボイス/v_sbj34035.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そんな、ずるいって顔で見ないでくれる？　それとも、羨望の眼差しと受け取っていいの？」
[p]
[voice storage="data12/ボイス/v_hok34159.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いや、今ばかりは君を見ていて気が楽になった。もし朝日が罰せられるようなら、君を生贄に差し出せば、女生徒たちの怒りは解消されるだろう」
[p]
[image layer=7 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data12/ボイス/v_sbj34036.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「嫌よ、面倒だから。私がしたいと思うことをして何が悪いの？」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa34260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、全然良いと思います。私も、したいようにした結果が今なんですから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_min34030.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁ……いい人過ぎるよ、朝日。お兄ちゃんの弱みでも握っちゃえば、色々面白いことにもなったのに」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo34055.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「何か言ったか？　俺の名前が聞こえたようだが」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[layopt layer=0 page=back visible=false]
[stopbgm]
[playse storage="data12/効果音/se505.ogg" channel="1"]
そうですよね、朝だから通りがかることもありますよね。僕はお兄様に向き直り、慌ててぺこりとお辞儀をした。
[p]
[voice storage="data12/ボイス/v_aeo34056.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン……それがお前の選択か。雌犬の根性が、芯まで染み付いているようだな」
[p]
[layopt layer=0 page=back visible=false]
[layopt layer=5 page=fore visible=false]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data13/ボイス/v_asa34261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はこれからも、このままの私で、学院に通うつもりですから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_aeo34057.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それを決めるのはお前ではない。下らん弁解をするようなら、俺はいつでも幕を引き、結論を下す」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo34058.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「始業式の場で、お前たち二人に時間を与える。俺が呼ぶまで、ホール前の廊下で待機しておけ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
お兄様はそれだけ言って、学院長室に向かって歩いていく。それを見送っている瑞穂の目には、澄み切った静かな意志が宿っていた。
[p]
[layopt layer=5 page=fore visible=false]
[playbgm storage="data1/音楽/bgm14.ogg"]
弓を持って的を見据えるときの瑞穂の瞳と同じ……見ていると、吸い込まれそうになる。
[p]
[voice storage="data12/ボイス/v_miz34358.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男の人の服を作ったのは初めてだけど……ちゃんと出来てると思う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
一緒に作っている間もずっと、瑞穂はそれを気にしていた。メンズの服に関心が無かった瑞穂が、自分が着るために作る……何もかも初めての試みだ。
[p]
[voice storage="data13/ボイス/v_asa34262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も、瑞穂の作ったスーツを着てみたいなと思った。それくらい、良いものだと思う」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34359.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「なにいっているの。カッティングから縫製まで、朝日がしてくれたんじゃない……これ私じゃなくほとんど朝日が作ったのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
ショーのための華美なものでなければ、僕はそれほど作るのに苦労しなかった。ルナ様の許しを得て、残りの休みをフルに使うことも出来たし……。瑞穂が男性のことを、本当に理解しようとする第一歩は……それが、男性物の洋服をデザインすることだった。僕のことを学院の皆に認めてもらえるかも大事だけれど、それより瑞穂の服を皆に見て欲しい。楽天的とは自覚していても、そう思わずにいられなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm32.ogg" vol="100"]
僕らは更衣室を借りて、瑞穂の着付けをした。彼女のサラシを巻いたのは僕で、その姿をルナ様や、他のお嬢様方も見てはいない。始業式が終わった後、お兄様は小ホールに生徒たちを移動させる。僕は瑞穂と一緒に、外の廊下で呼ばれるのを待っていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=960 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[fx kind="ef01" file="effect/黒帯"]
生徒の入室が済んだところで、お兄様が登壇して挨拶を始める。遅れて緊張が訪れ、隣にいる瑞穂の手が小さく震える。僕はその手を握って、ホールの中の様子に耳を傾ける。心臓の鼓動が、運命の時までのカウントダウンを数え始める。
[p]
[voice storage="data12/ボイス/v_aeo34059.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「休暇の間に十分に英気を養ったことだと思うが、春のコレクションで結果を残す人間は、すでにこの休みから動き始めていることだろう」
[p]
[layopt layer=0 page=back visible=false]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo34060.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「衆人が瞠目に値するものは、他人が寝ている間に生まれる。停滞は許されない。常に一秒前の自分を上回り続けなければならない」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
入学時の挨拶の苛烈さで、お兄様は生徒たちの父兄から多くの苦情を受けた。そのため、式の挨拶では、お兄様は最初ほどの熱弁を振るわれることはなくなった。けれど、同じだけ『よくぞ言ってくれた』という意見もあったそうだ。生徒の保護者の中には、自分の娘に足りないものは、禁欲的な向上心であると思う人たちがいた。結果としてお兄様の立場は盤石で、教師たちの揺るぎない信頼を得ている……八千代さんとしては見ていて複雑みたいだけれど。
[p]
[voice storage="data12/ボイス/v_aeo34061.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「さて……俺の訓示など、多少は目が開いてきたお前たちには必要がなくなってきた頃だろう」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo34062.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ここで、一つ知らせなければならないことがある。前回のフィリア・クリスマス・コレクションにおいて、最高評価を受けたグループの生徒だが……」
[p]
[voice storage="data12/ボイス/v_aeo34063.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「説明は当人たちに引き継ぐとしよう。小倉、花之宮。入室しろ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef01" show="false"]
[layopt layer=5 page=fore visible=false]
[position layer=0 page=back left=960 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[voice storage="data13/ボイス/v_asa34263.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「失礼します」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34360.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「失礼します」
[p]
[layopt layer=1 page=fore visible=false]
[facehide]
お兄様に呼ばれてすぐに、僕は先に入室する。その後に続く瑞穂の姿を見て、生徒たちがざわめき立つ。
[p]
[voice storage="data12/ボイス/v_y3534001.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ａ[/font][r]「花之宮さん……どうしたの、あの服装」
[p]
[faceimg file="その他/FAC_0019W"]
[stopbgm]
[voice storage="data12/ボイス/v_y3634001.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｂ[/font][r]「男性ものの服……？」
[p]
[faceimg file="その他/FAC_0020W"]
[voice storage="data12/ボイス/v_y3534002.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ａ[/font][r]「それと、小倉さん……桜小路さんのメイドなのに、どうして……」
[p]
[faceimg file="その他/FAC_0019W"]
壇上に立った僕と瑞穂に、生徒たちの視線が集中する。入学当時の僕なら、目立たないように……その一心で、この視線を受けて耐えることは出来なかった。……けれど、時間が流れて、何もかもが変わって。ここに来て９ヶ月経った今、僕は正面から、この学院の門を叩こうとしている。八千代さんから受け取ったマイクを握り、スイッチを入れる。そして、深く息を吸った後で口を開いた。
[p]
[voice storage="data13/ボイス/v_asa34264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「改めまして、ご挨拶させていただきます。私は……小倉朝日と名乗っていた者です」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
一瞬で空気が変わる。顔面蒼白ということは無いけれど、事情を知る知人以外は、何を言っているのか分からないという顔をしていた。
[p]
[voice storage="data13/ボイス/v_asa34265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当の名前は、大蔵遊星と言います。ゆえあって、女性の服装で、今まで学院に通っていました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="v_y2634002"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「そ、それって……もしかして……」
[p]
[faceimg file="その他/FAC_0019W"]
[voice storage="v_y2734002"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「小倉さんが……お、男……それに、大蔵……？」
[p]
[faceimg file="その他/FAC_0020W"]
[voice storage="v_y2934001"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「ちょっ……マジ？　学院長代理とおんなじ苗字って……それ以前に、なんでメイドやってんの？」
[p]
[voice storage="v_y3034001"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「ありえなさすぎ……あれが男って、あたしら立場ないじゃん。ってゆーか冗談でしょ？」お嬢様にあるまじき言葉遣いの方々が、率直な意見を言ってくれる……本当にその通りだと思うけれど、後には引けない。秘密にするべきだったのに、今度は男だと証明するために力を尽くさなければいけない。僕にできることは……。
[p]
[voice storage="data12/ボイス/v_miz34361.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その続きは……私から話します」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_01.png"]
ウィッグを取るべきかと考えたところで、瑞穂が僕からマイクを受け取る。ずっと沈黙していた彼女の声は、少しも震えてはいなかった。
[p]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=6 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz33a.png"]
[facehide]
あの大きな胸を平らにつぶして、髪を結んで……瑞穂は男性物のスーツを、違和感なく着こなしている。瑞穂を知っている人ほど、そのギャップに言葉を無くしている……実際に見たのが初めてのルナ様たちは、まだ驚きがおさまらないようだった。
[p]
[voice storage="data12/ボイス/v_miz34362.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「突然こんな格好をして出てきて、何事かと思われたことだと思います。奇抜なことをして申し訳ありません」
[p]
[voice storage="data12/ボイス/v_miz34363.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は……生まれて初めて、男装というものをして、人の前に出ました。それは、どうしてもこの場を借りて、皆さんに伝えたいことがあるからです」瑞穂が何を言うのか……生徒たちは全く予想がついていないようだった。ただ目の前に立つ男装をした少女を見つめ、その言動に注目する。僕も、お兄様も、同席しているジャンでさえ、それは同じだった。彼は僕と目を合わせると、口角を上げて笑ってみせる……昔から、悪戯好きな人だ。
[p]
[voice storage="data12/ボイス/v_miz34364.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は子供の頃から、男性に苦手意識を持っていました。初めは、女生徒だけの学院で服飾を学ぶことが出来ると聞いて、フィリア女学院に入学を決めました」
[p]
[voice storage="data12/ボイス/v_miz34365.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男性は無神経で、女性のことを理解しようとしない、一方的に考えを押し付ける人たちばかりだと思っていましたから、女性だけの学院は私にとって理想の場所でした」
[p]
[voice storage="data12/ボイス/v_miz34366.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「けれど、私は間違った思い込みをしていました。私は一部の人を見ただけで、すっかり男性というものが、近づくことさえ躊躇われるものだと思ってしまった……」瑞穂の言葉に、何人かの生徒が反応を示す。同じような経験をしたことがあるというのが、顔を見るだけで伝わってくる。
[p]
[voice storage="data12/ボイス/v_miz34367.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「女性のことを理解しようと努力する男の人は、沢山います。女性より、女性らしくなれる人だって……」
[p]
[voice storage="data12/ボイス/v_miz34368.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それが、ここにいる朝日でした。朝日が私に教えてくれたんです……女性らしいということは、女性だけの特権じゃない」
[p]
[voice storage="data12/ボイス/v_miz34369.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「これからの時代を彩るにふさわしい女性の服を作る。そのために女装までして、彼女は……いえ。彼は、ここにやってきたんです」瑞穂の言葉を聞いて、僕の姿を見て……そうした後に生徒が見せる表情はさまざまだった。学院の規則としては間違っている……けれど。その『けれど』こそが、僕が縋るべき最後の光……僕が居てもいいと、追い出す必要はないのかもしれないと、一人でも多く思ってもらわないといけない。全員が、僕が男だというだけで否定する目で見ていない。どういうことなのか、と興味を持ってくれている。それだけで、僕は自分が女装をしてここに入学したこと、女性として振舞おうと努力したこと……それが、一つも無駄なことではなかったのだと感じられた。
[p]
[voice storage="data12/ボイス/v_miz34370.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「初めから『彼女』ではなく『彼』と知っていたら、私は……情けないですが、受け入れられなかったと思います。女性として振る舞う朝日には、親友になりたいと言ったのに……」
[p]
[voice storage="data12/ボイス/v_miz34371.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分の負い目を理由に特例を許して欲しいということが、どれほど勝手なことかは分かっています」
[p]
[voice storage="data12/ボイス/v_miz34372.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ですが、私は……自分と同じように男性が苦手でこの学院に来た人に、恥を承知で言います」
[p]
[voice storage="data12/ボイス/v_miz34373.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「男の人にだって、女の子と変わらない、可愛らしい人はいますと」シンとホールが静まり返る。生徒たちは僕を見たあと、自分の胸元に視線を落とす。誰もかれもが、絵に描いたようにまったく同じ反応を見せていた。
[p]
[voice storage="data12/ボイス/v_miz34374.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「見てわかるとおり、朝日は例外的な存在です。けれど服飾という芸術の一端を志す私たちが、『例外』を避けることがあってはいけないと思います」
[p]
[voice storage="data12/ボイス/v_miz34375.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だから私も、自分の中で例外だと思っていたことを、理解する努力をしようと思います」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz33b.png"]
[voice storage="data12/ボイス/v_miz34376.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今は……男性の格好をするのはとても恥ずかしいですが、誇らしい気持ちでもいます。こうすることで、少しでも大切な人に近づくことが出来た気がするから」本当なら、僕は男だと知れた時点で学院を去らなければならない。けれど、そうしたくはない。
[p]
[stopbgm]
『例外』という言葉だけが、僕に道を与えてくれる。瑞穂は道理が通らないと知りながら、みんなの心を動かすために、作ったことのない男物の服を作った……。すべての理屈を超えて、ただ、僕のために。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=$centerx top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[faceimg show="true"]
ずっと直立して聞いていたお兄様が、そこで前に出た。そして、生徒たちを前にして話し始める。
[p]
[voice storage="data12/ボイス/v_aeo34064.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「男に女の服を着せること、男が女の服を着ること自体は、咎められることではない」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo34065.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フィリア女学院は、世界各地のいずれにおいても女子校だ。しかし教師としては、男も在籍している……男が存在すること自体は、入学する令嬢も非とは思っていない」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data12/ボイス/v_aeo34066.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば、結論は一つだ。君たちが小倉朝日を受け入れるのか否か。学院側も熟慮した上で、この結論に達した」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa34266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
予想もしていないことだった。お兄様は、僕らの手で女生徒を説得しろと言った……助力しようなんて、一言だって言ってはいないし、態度にも出していなかった。ジャンだって僕を見てる。おどけるようにお兄様を指差して、肩を竦めて……けれど。
[p]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[image layer=7 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
始まりを僕に示してくれた人たちが、もう一度扉を開けてくれる。嘘のような本当が訪れると、感激を通り越して、僕は何も考えられなくなっていく……。
[p]
[image layer=7 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[facehide]
[layopt layer=5 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz33b.png"]
お兄様の発言で、オセロゲームがひっくり返されていく。白と黒のせめぎあう盤上が、綺麗に白へと塗り変わっていく……。瑞穂はその勢いを逃さなかった。お兄様の言葉がまだ皆に影響力を残しているうちに、皆に問いかける。
[p]
[voice storage="data12/ボイス/v_miz34377.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「改めてお願いします。これからも朝日が、同じ学院で一緒に学ぶことを許していただけないでしょうか」初めは迷いがあった。生徒たちの沈黙が長く続いてしまったら、それが答えに変わってしまう……しかし。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se203.ogg" channel="1"]
――数秒も沈黙を我慢出来ない人たち。僕らの大切な人は、みんなそういう人たちだった。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
ルナ様が、ユルシュール様が、湊が……それぞれの表情で、手を叩き始める。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
あの名波さんさえも、湊の視線を受けて、散発的に手をたたき始める。サーシャさんもそれを後押しするように、楽しそうに拍手をする。
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
そして八千代さんが、先生の列の中にいながらも、手を叩き始めようとしたとき……生徒たち全員に波及して、ホールを波打つような拍手の音が包み込む。
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa34267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
僕は遅れて理解する。多くの人に受け入れられている……存在を、肯定されてる。
[p]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se_拍手_ホール01.ogg" channel="1"]
みんなの後押しもあった……お兄様までが、僕の側に立ってくれた。夢のような出来事は現実としてそこにあって、僕の五感の全てに響いてくる。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz33b.png"]
――そして僕の一番大切な人が、僕を必要だと言ってくれた。全てを賭けて、共に壇上に立って。結果がどちらでもいいなんて、そんなことはなかった。僕はここに居たかった……焦がれるほど、求めていた。みんなの傍に居続けること。ジャンの作った学院で、これからも一緒に学び続けることを。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=$centerx top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[faceimg show="true"]
お兄様が前に出ると、続いていた拍手が収まる。一瞬だけ僕を見た兄様の表情からは、どんな思いでいるのかは読み取れなかった。
[p]
[stopse channel="1"]
[voice storage="data12/ボイス/v_aeo34067.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「実質上、生徒の投票による結論が下った。そこに居る『小倉朝日』には、このまま学院への在籍を許そう」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[layopt layer=9 page=fore visible=false]
[stopse channel="1"]
お兄さまがそう言えば、この空間に、彼の意向に背いて告げ口をするような人はいない……僕は本当に『小倉朝日』になり、『大蔵遊星』は、お兄さまの管轄下に置かれる。それでいいんだと思う。僕はお兄様とジャンの作った学校に入ったんだから……お兄様は、僕の師事する先生なんだ。今なら、恐れ多くもそうやって言うことが出来る。
[p]
[voice storage="data12/ボイス/v_aeo34068.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「しかし、完全に共学化はしない……女性服を着るモデルとして通用する容姿を持つ者に、特例で入学を許す」
[p]
[voice storage="data12/ボイス/v_aeo34069.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「合格水準は小倉朝日でいい。俺が審査して、資格ありと見なした者は入れてやる」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_sta34001.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「へえ、面白いな。イオンの弟より女装が似合う日本人がいたら見てみたい。向こうじゃ美少年ってのも子供の時分までが限界で、モデルになるまで持たないからな」
[p]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[position layer=9 page=fore left=$c_right top=0]
[image layer=9 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
[voice storage="data12/ボイス/v_sta34002.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「アサヒは身長高いほうだし、そのまま俺の服のモデルもいけそうだ。イオン、学院に残すならたまには俺に貸してよ」
[p]
[image layer=9 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data12/ボイス/v_aeo34070.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン……ブーツで上げ底をして多少高く見えるだけだ。小賢しいことをする……道理で見誤るわけだ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
お兄様とジャンが、みんなの前だということにも構わずオープンなやり取りをする。僕以上に、席にいるみんなが反応していた。
[p]
[voice storage="data12/ボイス/v_min34031.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あれ？　お兄ちゃん嬉しそう……弟が上げ底履くと、兄って嬉しいの？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=9 page=fore visible=false]
[voice storage="data12/ボイス/v_ufj34034.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、なかなか鋭いですわね。多分……学院長代理は、サーシャの同類なのです」
[p]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[voice storage="data12/ボイス/v_sbj34037.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ちょっ、やめてよお嬢様！　私をあんなツンデレ男と一緒にしないでもらえる！？」
[p]
[voice storage="data12/ボイス/v_lun34063.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ツンデレって言ってしまうと何か軽いな。あの兄はいったい何を考えてるんだ？　気難しいブラコンっていう言葉で片付けるか、そろそろ。それともヤンデレか」
[p]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[voice storage="data12/ボイス/v_nan34016.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「気難しいブラコン……チッ。男のツンデレほどウザいものはない。女装する男はその次に嫌い」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data12/ボイス/v_hok34160.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「まあ、とにかく……瑞穂お嬢様の説得も通じたようだし。朝日は学院に留まることが出来そうだね、生徒のみんなには正体を知られてしまったけれど」
[p]
[faceimg file="北斗/HOK_F_0_0_00"]
[image layer=7 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
僕はまだ、お兄さまが折れてくれたことが信じられずに、ジャンと話す彼の横顔を見つめた。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[position layer=6 page=fore left=$c_left top=0]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[image layer=7 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[layopt layer=9 page=fore visible=false]
許可を得ず視線を向けるだけでお叱りを受けると思っていたけれど、それは違った。お兄さまは信じられないことに、僕の方を見て笑った。それは、僕がクリスマスコレクションでお兄さまに笑顔を見せたことへの意趣返しなのだろう。けれど今は、僕らは二人とも笑っている。
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_aeo34071.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴重な時間を、愚弟のために取らせたことを詫びよう。来週は俺が直々に指導をする……教師に聞いて、授業を受ける準備を済ませておけ。以上だ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_sta34003.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「おっ、それは俺聞いてなかった。ええ、マジで？　イオンが先生？　君が泣くまで教えるのをやめないって？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_08.png"]
[voice storage="data12/ボイス/v_aeo34072.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「学院長……生徒の前だ。悪ふざけも程々にしておけ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
心底楽しそうにからかうジャンをあしらいつつ、お兄様はホールを出て行く。
[p]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
ジャンは扉が締まる前に、僕に向けて横ピースをしてみせた。彼こそを、[ruby text="すてきな人"]ファンキー[/ruby]というんだと思う。
[p]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz33b.png"]
[facehide]
全てが無事に済んだことで、瑞穂は平たくした胸を押さえて安堵していた。そして、マイクを握って、伝えたいもうひとつのことを告げる。
[p]
[voice storage="data12/ボイス/v_miz34378.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「皆さん、本当にありがとうございます……ご厚情に感謝します」
[p]
[voice storage="data12/ボイス/v_y3534003.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ａ[/font][r]「小倉さんが男性だったというのは驚きですけれど……宦官？　みたいなものなのですか？」
[p]
[voice storage="data12/ボイス/v_y3634002.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｂ[/font][r]「オスカル様じゃない？　あっ、それは逆だった。ええと、女装してる有名人って誰かいたかしら……」
[p]
[voice storage="data12/ボイス/v_y3734001.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｃ[/font][r]「そこにいる朝日さんがこれから有名になるんじゃない？　悔しいけれど、私の股関節と同じくらいには綺麗だから」
[p]
[voice storage="data12/ボイス/v_y3834001.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｄ[/font][r]「ちょ、マジで？　女装した男とか居たら、パパが心配しちゃうじゃん。毎日仕事帰りに迎えに来ちゃうじゃん」
[p]
[voice storage="data12/ボイス/v_y3934001.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｅ[/font][r]「うちのお兄ちゃんに言ったら、男が居るとこに行くなって言われちゃうよ……あー、どうしよ」見かけに反して、お転婆なお嬢様ほど家の締め付けが厳しいようだった。そして江里口さん、成松さん、ケメ子さんは意外に、あまり動揺していない。股関節ってどういうことだろう。
[p]
[voice storage="data12/ボイス/v_y3534004.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ａ[/font][r]「それよりも、学院長代理の弟さんって……ルナ様のメイドとばかり思っていたけれど、ご自分がそんなステータスを持っていらしたなんて」
[p]
[voice storage="data12/ボイス/v_y3634003.ogg"]
[cm]
[font color="#99ccff"]女子生徒Ｂ[/font][r]「これから、ますます学院生活が楽しくなりそうですわね……成松重工です」そして大蔵の名前に反応して、僕を見る目ががらりと変わってしまう。いけない、これからますます女の子らしくしないと……完璧に、より女性らしくだ。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=$centerx top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[faceimg show="true"]
[voice storage="data13/ボイス/v_asa34268.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「皆さん、ありがとうございます。これからも女性としてよろしくお願いします」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data12/ボイス/v_min34032.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、それを本人が言っちゃうの？　世間ではそれを、開き直りって言う可能性があるよ？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_ufj34035.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「胸を張れば、どんな生き方でも誇れるものに変わりますわ。方法こそ異なっていても目的は異ならないと、かの作家も言っています」
[p]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_lun34064.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェは結構朝日に肩入れするな……まあ、今さら知的を装ってアピールしても遅いけどな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_03.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_ufj34036.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何とでもおっしゃいませ。私は変わらず、朝日をメイドとして欲しいと思っているだけですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
彼女はいつもの調子だけれど、とても素敵なことを言ってくれた……僕が目的のために女装したことを、ありのままに肯定してくれていた。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data12/ボイス/v_yat34027.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんのことを、改めてよろしくお願いします。これからも桜小路さんのメイドとして通学しますので、今までと変わらず接してあげてください。それでは、解散とします」
[p]
[position layer=9 page=fore left=$center top=0]
[image layer=9 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
八千代さんの言葉を受けて、ホールから生徒たちが出て行く。僕らもその後に続いて、懐かしい教室に向かい、連れ立って歩き出した。
[p]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=9 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[playbgm storage="data1/音楽/bgm13.ogg" vol="100"]
始業式の日は授業がないので、昼下がりには桜屋敷に戻ってきた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
僕が正体を明かすことは、事前にりそなにも知らせていた。人の多い学院には来られなかったけれど、桜屋敷に赴いて顔を見せてくれた。
[p]
[voice storage="data12/ボイス/v_res34001.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「お久しぶりです。その、色々と迷惑をかけて……」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa34269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「来てくれてありがとう、りそな。外に出るのは、前に私と出たとき以来だよね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34002.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ええ……上の兄のマークが緩んだので、用事があると言って車を出してもらいました。運転手には目を丸くされましたが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data12/ボイス/v_res34003.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄たちの大事な時ですので、と言うだけで、偉人を見る目で見られました。簡単すぎて逆に申し訳ないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa34270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私のことはみんな気にしていないと思うけど……りそなが衣遠兄様を気遣うのは、みんな嬉しいだろうね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34004.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「けっ、って感じですね。みんな上の兄の機嫌を取るのにご執心です。私は下の兄にご執心ですが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data13/ボイス/v_asa34271.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、ありがとう。でもみんなの前で言うと、少し勘違いされそうかな」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
二人にしてもらっているけど、もうすぐ様子を見に来ると思う……ほら、ルナ様たちの足音が聞こえてきた。
[p]
[voice storage="data12/ボイス/v_res34005.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「勘違いではなくて……はぁ。何ですかその顔。もう人の夫の顔ですか？　それとも妻ですか。あはははは」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa34272.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん……どちらかというと……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34006.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「自嘲を自分で笑うことほど、負け犬らしい行動もないですね。自分で送り出したので、自業自得ですが」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data12/ボイス/v_res34007.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……まあいいです。兄に、ちゃんとおめでとうを言いたかったので……あと、妹、小姑になろうと思うんですけどっていう話をですね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
りそながそこまで言ったところで、ルナ様たちが入ってきた。どこまで聞いていらっしゃったのかが少し気になる。
[p]
[voice storage="data12/ボイス/v_lun34065.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「小姑か、便利な言葉を教えてもらったな。朝日、私もそれでいいから。ああ、何も言わなくていい」
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa34273.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「反論は許していただけないのですね……分かりました。でも小姑よりいい言葉を使いたいです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_min34033.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えーと……じゃあ、都合のいい女？」
[p]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_sbj34038.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ああ、お嬢様方が不穏なことを言い出してる……いいわね、この背徳的な空気。朝日、倒錯の世界がすぐそこに口を開けて待ってるわよ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa34274.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「な、何のことでしょう……？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34008.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「スルースキルを身につけましたね、下の兄。いいですよ、生存率を上げるには非常に重要です。ルナちょむに食べられないように、適度にスルーしてあげてください」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data12/ボイス/v_lun34066.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「人聞きの悪いことを言うな。朝日がつれなくても、無理やり押し倒したりしないから安心しろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data12/ボイス/v_min34034.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「む、無理やり……ルナが、朝日に？　あれ、ちょっと待って、あんまり違和感ないよ？　あれれー？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_17.png"]
[voice storage="data12/ボイス/v_lun34067.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、君はやっぱり、実は女じゃないか？　自分を男だと思い込んでいるだけだったりしないか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_08.png"]
[voice storage="data13/ボイス/v_asa34275.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうなんでしょう？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_nan34017.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「不快指数が限界を超えた。メイド長、変態メイド、男装メイド。七愛は破廉恥な小倉さんに対するお仕置きを提案する」
[p]
[image layer=8 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data12/ボイス/v_sbj34039.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ついに私が朝日を責める時が……朝日は男装と女装、どっちの私がいい？　美しすぎて甲乙つけがたいだろうけど」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data12/ボイス/v_yat34028.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「朝日さんがついてないふりをしてルナ様をかどわかす前に、切っちゃいましょうか」
[p]
[image layer=9 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data12/ボイス/v_lun34068.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「や、八千代……大丈夫だ、私だってちゃんとわかってる。そんな世間知らずなお嬢様みたいに、簡単に騙されたりはしないぞ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/ルナ/lun_s_0_2_19.png"]
[voice storage="data12/ボイス/v_res34009.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「下の兄が手術をしてしまうのは困りますね……代わりにアスパラガスを差し出すので許してください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_min34035.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「へ？　なんでアスパラガス？　あんな細かったり、白かったりするの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data12/ボイス/v_res34010.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「えっ、違うんですか？　あの泥棒猫……いえ、瑞穂さんに聞いたら教えてくれますかね？　妹、兄の個人情報は全部知っておきたいんです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
りそながあんまりなことを言うので、みんなが目を見開く。湊は優しいから、代表として慌てていた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_07.png"]
[voice storage="data12/ボイス/v_min34036.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「す、すごいこと言ったよこの子。ていうかすごいことしか言ってないよ。もしかしてグレた？　お兄ちゃん取られて拗ねちゃったとか？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa34276.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ダメだよりそな、そんなこと言っちゃ。私は別に盗難されてないから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
諭してみたけれど、りそなはむっとして見返してくる。妹の強がりを受け止めるのも、兄の義務だ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_15.png"]
[voice storage="data12/ボイス/v_res34011.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「元はといえば、妹はそんなつもりでフィリア女学院に入れたわけじゃないです」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
あれ、さっきは自業自得って言っていたような……妹の心は秋の空というけれど、今は冬だ。うん、我ながらよくわからない。
[p]
[voice storage="data12/ボイス/v_res34012.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「なので下の兄は責任をもって、妹の面倒を一生見てください。最愛の下の兄に裏切られて傷つき、私は一歩も部屋から出られません」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
出られないのは元からじゃないかな……って、それを放っておいた僕はなんて酷い兄だ。りそなは、今日はすごく頑張ってここまで出てきてくれたんだ……。そうだ、りそなも桜屋敷に来たらいいんだ。お兄さまの許しを得られたら……今のお兄さまなら分かってくれる、そんな気がする。
[p]
[voice storage="data12/ボイス/v_lun34069.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「妹って立場は意外にいいな、家族だったら煩わしいことを考えなくていいし……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data12/ボイス/v_lun34070.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ、朝日を私の養子にしよう。それで婿にやったことにすればいい。いや、貸しただけにしよう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_04.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_07.png"]
[voice storage="data12/ボイス/v_min34037.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「これは……ルナもちょっと様子がおかしくない？　朝日がだんだん惜しくなってきちゃったとか？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data12/ボイス/v_ufj34037.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当、人間たらしですわね。誰もかれも、朝日のことで一喜一憂する……そういう喜劇のような人生も、飽きが無くて面白いかもしれません」
[p]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[layopt layer=5 page=fore visible=false]
[voice storage="data12/ボイス/v_sbj34040.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様がさっきから含蓄のあるようなことを……これはお熱があるわね。朝日、脳に効くお薬を手配して」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data12/ボイス/v_ufj34038.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、私だって劇を見たりしますし、ちょっと格好つけたくもなりますわ！　脳ってなんですの脳って！」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[playse storage="data5/効果音/se107.ogg" channel="1"]
[voice storage="data12/ボイス/v_min34038.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあまあ、ふたりとも。あんまり騒いでたら、ずっと朝日が行けなくなっちゃうよ？」
[p]
[fx kind="effect" file="effect/effect01"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_res34013.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そうですね……お騒がせしました、下の兄」
[p]
[layopt layer=3 page=fore visible=false]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_res34014.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ああ、そうでした……瑞穂さんに、無駄に胸でかいですねって伝えてください。一字一句違わずに、できるだけゲスい顔で言うんですよ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
この子、一回見ただけでそこに注目してたのか……でも僕は知ってる。実はうちの妹も、とても健やかに発育してる。喜ばしい限りだと思う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[voice storage="data12/ボイス/v_res34015.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あ、あの……どうして怒らないんですか？　少しくらい怒ってくれないと、妹は立つ瀬がありません」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_13.png"]
[voice storage="data13/ボイス/v_asa34277.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あとでりそなとはゆっくり話したいな……色々と。瑞穂も一緒にね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34016.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「うっ……な、何ですか。私が陰で正直なことを言うので、咎めているんですか。やめてください、下の兄に怒られたら、上の兄に蔑まれるより凹みます」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_09.png"]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data12/ボイス/v_lun34071.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「メイド服で兄の顔をするな、姉の顔をしろ。それくらい徹底してもらった方が、こちらも落ち着く」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_08.png"]
[voice storage="data12/ボイス/v_res34017.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょ……ルナちょむ、私の前でそれは無いです。下の姉でもいいですけど、どちらかといえば下の兄の方がいいので」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data12/ボイス/v_lun34072.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い直そうとしてそのまま言うな……まあいいや、私たちはりそなともう少し話してるから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_06.png"]
[voice storage="data12/ボイス/v_ufj34039.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「夕食の時間までは瑞穂の部屋の前には近づきませんわ。いえ、何をなさるのかびた一文知りませんけれど」
[p]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data12/ボイス/v_sbj34041.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様は本当に知らないから、深読みは無用よ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa34278.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええ、ですよね。ユルシュール様のお耳には、びた一文世俗のことは入っておりませんよね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_res34018.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「んん……下の兄、女の人に慣れすぎですね。妹の知らないすまし顔をするのは、半年に一回くらいにしてください」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data12/ボイス/v_min34039.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「外国の人がびた一文って言うの、初めて見た。ユーシェ、意外に勉強してるんだね」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data12/ボイス/v_ufj34040.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、最近読んだ本では、東京人は昔、テヤンデエ、ベラボウメ、スットコドッコイという挨拶をしていたと知りましたわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data12/ボイス/v_res34019.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ああ、このひとがルナちょむの言っていた、頭が空っぽで下半身が緩く、スタイルだけはいい金髪女ですね。その通りすぎてびっくりしました」
[p]
[image layer=5 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data12/ボイス/v_ufj34041.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ……ひ、人の知らないところで何を吹き込んでるんですの！　名誉毀損ですわ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_07.png"]
[voice storage="data12/ボイス/v_lun34073.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の言うとおりじゃないか、スットコドッコイ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[voice storage="data12/ボイス/v_ufj34042.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「むきぃぃーーーっ！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=3 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_0_0_15.png"]
[playse storage="data5/効果音/se105.ogg" channel="1"]
ルナ様が正しい用法で使われると、ちゃんとユルシュール様には意味が通じていた。日本語って凄いな。
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[stopse channel="1"]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
僕は話のきりのいいところで席を辞して、瑞穂の部屋に向かう。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
りそなは瑞穂に焼き餅を焼いちゃってるみたいだ……他のみんなも。こうなると、気づかないふりはできない。ユルシュール様の言った通りなんだと。僕がみんなの中心だなんてこと、考えたことがなかった。気がつけばそうなっていて、感謝は尽きず、笑顔は絶えない。人生をひとつの舞台劇だとするならば、僕はみんなと共に舞台に立ち続けることで、いつかあの言葉を迷いなく口にすることが出来るのだろう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
『ああ楽しかった！』
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
瑞穂の部屋に行く途中で、ぷるぷると携帯電話が震えた。ポケットから取り出すと、メールが届いている。
[p]
[voice storage="data13/ボイス/v_yus34097.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あれ？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[layopt layer=6 page=fore visible=false]
見知らぬアドレスからのメール。開いてみると、文面にはこう書かれていた。『Subject:　愚弟へ』『お前が絶望し、くだらんことを考えないように、今回限りは温情をくれてやった』『しかし、次に俺を出し抜こうとすれば、その時は容赦するつもりはない。俺はお前が思っている通りの人間で、何も変化してはいない』『必要な時が来れば呼び寄せる。花之宮の娘とは表面上は恋人として過ごせ。利用する価値はなくはない』お兄様らしいけれど、それを僕は心の中でちゃんと訂正する。表面だけじゃなく、内面までの真実だ。『メイドとして紛れ込むというのは、貴様には似合いの振舞いだ。今後も続けろ、男装での通学は許さん』
[p]
[voice storage="data13/ボイス/v_asa34279.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お兄様まで男装っていうんですね……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
僕はお兄様と、これからうまくやっていけそうな気がする。だけど……女装がそんなにお気に召すなんて。
[p]
[voice storage="data12/ボイス/v_hok34161.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ああ、やっと来てくれた。朝日、お嬢様が部屋でお待ちだよ」
[p]
[position layer=7 page=fore left=$center top=0]
[image layer=7 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
メールを見てるうちに、瑞穂の部屋から北斗さんが出てくる。僕はメールの返信は保留して、携帯電話をしまった。
[p]
[voice storage="data13/ボイス/v_asa34280.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、妹が来ていて……部屋に入ってもいいですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34162.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「付き人とはいえ、私も出来ないことがある。君の手で、元の瑞穂様に戻してあげてほしい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data13/ボイス/v_asa34281.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……ま、まだ着替えてなかったんですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34163.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君が来るのを待っていたからね。瑞穂様の頑張りを、労ってあげて。それは君にしか出来ないことだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[layopt layer=7 page=fore visible=false]
[playse storage="data5/効果音/se227.ogg" channel="1"]
北斗さんは言って、階下に降りていく……僕は少し緊張しながら、瑞穂の部屋のドアをノックした。
[p]
[voice storage="data12/ボイス/v_miz34379.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。朝日、入って」
[p]
[layopt layer=1 page=fore visible=false]
[facehide]
[voice storage="data13/ボイス/v_asa34282.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、開けるよ……」
[p]
[faceimg show="true"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopbgm]
[stopse channel="1"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg11a.png"]
ドアを開けて中に入ると、瑞穂は床の間にいて、僕に背を向けて座っていた。男装の後ろ姿を見ていると、本当に別人みたいに見える……言っていいものかと思っていたけど、とても良く似合っていると思う。
[p]
[voice storage="data13/ボイス/v_asa34283.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……今日は、本当にありがとう」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_miz34380.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私がしたことなんて大したことはなくて……みんな、朝日が頑張ってるのを見ていたから。一緒に勉強したいと思ってくれたんだと思う」
[p]
[facehide]
瑞穂は振り返るのが恥ずかしいみたいで、そのままで話す。ちゃんと聞こえているけれど……今の彼女の姿を、正面から見てみたい。
[p]
[faceimg show="true"]
すぐ後ろまで近づいて、僕は瑞穂の肩に手を置く。それでも驚いていないみたいだったから、手を前に回して、首元に顔を埋めた。男装はとても暑いっていうけれど、瑞穂はあまり汗をかいていなくて、いつもの彼女の良い匂いがする。甘く、それでいて清々しい香り。
[p]
[voice storage="data13/ボイス/v_asa34284.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「デザインの時点で、着やすいように工夫が凝らしてあったよね。男の人が着た時のことを真剣に考えて」ラペルの曲線にこだわり、ズボンのテンションを軽減する切れ込みを入れ、上衿のパーツを分けずに一枚で曲線に切り抜いた。全部、瑞穂の指示通りだ。
[p]
[voice storage="data12/ボイス/v_miz34381.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんが着た時に、着心地のいい服を作ろうと思って。あとは、サイズを私に合わせて……」
[p]
[facehide]
[voice storage="data13/ボイス/v_asa34285.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……それで、ぴったりだった。でもやっぱり、瑞穂は女の子だよね。男装してる女の子……」
[p]
[faceimg show="true"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34382.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「異性の装いをするのって、凄く難しい……そういう努力を否定しちゃいけないよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_02.png"]
[facehide]
[voice storage="data13/ボイス/v_asa34286.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂が頑張ってくれたから、それはみんなに伝わってると思う。僕自身は、女装してる変な人だと思われてると思うけど」
[p]
[faceimg show="true"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34383.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の方が変だと思う。少しでも、あなたの気持ちを分かりたくて……同じ気持ちで、あの場所に立ちたくて……あっ……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_06.png"]
[facehide]
抱きしめているうちに、愛おしさが溢れた。そうなると分かっていながら、瑞穂に寄り添って、その体温を感じたかった。時々は、二人の時間を大事にしたい。日々の合間を縫うように与えられる時間の中で、重ねあわせ、気持ちを織り上げていきたい……。
[p]
[voice storage="data13/ボイス/v_asa34287.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は……今、瑞穂が何を考えてるのかを知りたい。私に、どうして欲しい？」
[p]
[faceimg show="true"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34384.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が……女性だっていうことを、確かめて欲しい……かも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_13.png"]
[facehide]
こんなに胸をきつく押さえつけて、男物の服に身を包んで。ずっと気を張って、男性らしく振舞おうとした瑞穂に……心からの感謝を込めて、触れて。確かめてあげたい。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[facehide]

*REPLAY01
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr!=\"\""]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[fx kind="ef01" file="effect/黒帯" show="false"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[facehide]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[layopt layer=9 page=fore visible=false]
[layopt layer=10 page=fore visible=false]
[playse storage="data5/効果音/se234.ogg" channel="1" vol="0" loop="false" time="800"]
[endif]
[qlie tag="savefilter" arg="1"]
瑞穂の乳房を押さえて平坦に見せるには、サラシを巻いた上からさらにテープで固めなければいけなかった。
[p]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100"]
[voice storage="data13/ボイス/v_asa34288.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんね……こんなにきつくして。早く解いてあげれば良かった……」
[p]
[voice storage="data12/ボイス/v_miz34385.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん……平気。ああ……だけど、少し緩めただけで、息が楽になる感じ……はぁ……」テープを丁寧に剥がし終えると、一段階締め付けが緩む。ピンで止めただけのサラシでは、瑞穂の胸の膨らみは半分ほどしか隠せていなかった。後の行為を考えて、僕はここでズボンを脱いでもらった。女の子が男物のズボンを脱ぐのって、なかなか見られる光景じゃない。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz39a.png"]
三箇所で止めた安全ピンを外すと、僕は瑞穂のサラシを緩め始めた。上下の端を止めて、バストトップを隠し、順に膨らみを押さえていく……つまり。
[p]
[voice storage="data13/ボイス/v_asa34289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、こんなふうになるんだね。あぁ……少し赤くなっちゃってる」開放された胸が、瑞穂の呼吸に合わせて上下に揺れる。あれだけ押さえつけられても瑞穂の胸はけなげで、いつもと同じ張りを感じさせた。
[p]
[voice storage="data13/ボイス/v_asa34290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん、こんな時に……」こくん、と小さく喉が鳴ってしまう。瑞穂は何も言わずに、僕の手を引いて、自分の胸に触れさせた。
[p]
[voice storage="data12/ボイス/v_miz34386.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日の手、冷たくて気持ちいい……もっと触って？」
[p]
[voice storage="data13/ボイス/v_asa34291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……瑞穂、痛くない？」締めつけられていた胸は、どんなふうに感じるんだろう……僕は痛くさせないように、乳房を包み込むようにしてふにふにと触る。
[p]
[voice storage="data12/ボイス/v_miz34387.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……ん、んん……ちょっと……いつもより感じやすくなってるかも……」
[p]
[voice storage="data13/ボイス/v_asa34292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんだ……」開放された胸が感じやすいというのは、何となく分かるような気がする。僕の手は心地よい温度みたいで、結構冷たいと思うのに、瑞穂はいっぱい触って欲しがる。
[p]
[voice storage="data12/ボイス/v_miz34388.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「火照りが収まる感じ……でも、また熱くなって……女の子のかっこうで触ってもらうと、すごくいけないことをしてるみたい……」
[p]
[voice storage="data13/ボイス/v_asa34293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうだよね……私も、いいのかなって思ってた」
[p]
[voice storage="data12/ボイス/v_miz34389.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも、ダメなことじゃないって、凄く不思議な気分。きっと遊星さんだけね、女の子をこんな気持ちにさせられるのは……んぅっ……」
[p]
[voice storage="data13/ボイス/v_asa34294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂、旅館でのときに言ってたよね？　女の子の格好でもしてみたいって」
[p]
[voice storage="data12/ボイス/v_miz34390.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは……あの時はぽーっとしてて、何を言ってるかも覚えてなくて……恥ずかしい……」
[p]
[voice storage="data13/ボイス/v_asa34295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「女の子の時もキスしそうになったしね……瑞穂はちょっと、そういう趣味もあるんだ」
[p]
[voice storage="data12/ボイス/v_miz34391.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんな意地悪言わないで。遊星さんが悪いのよ……男の子でも女の子でも、魅力的で……あっ、だめ……んぁぁっ……！」十分に乳房を冷やしてあげたところで、僕はきゅっと乳首をつまむ。瑞穂はぴくんと反応して、耳を蕩かすような吐息を漏らした。……女物の下着でも、今は押さえることはしてない。既に薄い布地がふくらんできて、スカートを恥ずかしい部分が押し上げてしまう。
[p]
[voice storage="data12/ボイス/v_miz34392.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……朝日……だめよそんなところ、女の子なのに……はしたなく大きくして……」
[p]
[voice storage="data13/ボイス/v_asa34296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「遊星さんじゃなくなっちゃった……いいのかな、そんなに曖昧で」
[p]
[voice storage="data12/ボイス/v_miz34393.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だってスカートを穿いてるんだもの。今の朝日は女の子……はぁんっ……」あんまり敏感に反応してくれるので、段々僕は……いや。私は愛撫まで意地悪にしたくなって、瑞穂の胸に手を添える。そして、彼女の顔を見上げながら、ちろちろと舌を伸ばして……ついに、ぺろりと先を舐める。
[p]
[voice storage="data12/ボイス/v_miz34394.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「くふぅっ……だ、だめ……朝日はそんな、じらすような子じゃ……っ、あっ、あぁ……」
[p]
[voice storage="data13/ボイス/v_asa34297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちゅっ……どっちの方が気持ちいい？　ちゅっ……こっち？　それとも……はむ……」
[p]
[voice storage="data12/ボイス/v_miz34395.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぅぅっ……そ、そんなの……どっちも……んぁっ……ぁぁ……」優しく舌を使って乳首を舐めて、私は交互に瑞穂の反応を見る。瑞穂は親指を口元に当てて、声を何とか抑えようとしていた。
[p]
[voice storage="data12/ボイス/v_miz34396.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が吸ってくれるなら、どこでも気持ちいい……」
[p]
[voice storage="data13/ボイス/v_asa34298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……私も、瑞穂の色んなところを吸ってあげたい。いっぱいキスしたい……」
[p]
[voice storage="data12/ボイス/v_miz34397.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こういうこと、段々好きになってきた……？　朝日、楽しそう……」
[p]
[voice storage="data13/ボイス/v_asa34299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「初めからすごく楽しいよ。あ……ええと、初めは緊張してたけど。好きな人とするなら、こういうことは嫌いじゃないみたい」恋人同士のすることがあまりよく分かっていなかった、というのが正直なところだけど……初めに瑞穂と結ばれた日も、私は迷いなく望んで、言うなれば楽しんでいた。自然な心の動きを感じ取って、求め合う。それは恋をしているということの一環で、切っても切り離すことは出来ない……。
[p]
[voice storage="data13/ボイス/v_asa34300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……そろそろ、脱がせてあげるね」
[p]
[voice storage="data12/ボイス/v_miz34398.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……あっ、やっぱりだめ……恥ずかしい……」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz39b.png"]
瑞穂は言葉ではそう言っていても、自分から腰を浮かせて脱がせやすくしてくれる。ここだけは女性物の下着を、するすると引き下ろしていく。薄っすらと蜜をにじませた瑞穂のそこを、しなやかな太腿に手をかけて足を開き、彼女の様子を見ながら近づいていく。
[p]
[voice storage="data12/ボイス/v_miz34399.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今までで一番エッチな顔してる。そんなに私が感じてるところを見るの、好き？」
[p]
[voice storage="data13/ボイス/v_asa34301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はっ。私、瑞穂に対してだけはちょっとだけＳになれるのかもしれない」
[p]
[voice storage="data12/ボイス/v_miz34400.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、そうよね……弱いって言ってるのに触るし……私が気持ちいいって思ってると、嬉しそうにするもの」
[p]
[voice storage="data13/ボイス/v_asa34302.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だって、あんまり可愛いから」
[p]
[voice storage="data12/ボイス/v_miz34401.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぅっ……む、胸にくるから急に言うのはやめてね、可愛いとか。私なんかより、朝日のほうが可愛い……」
[p]
[voice storage="data13/ボイス/v_asa34303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、瑞穂のほうが可愛い」
[p]
[voice storage="data12/ボイス/v_miz34402.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日のほうが……ふぁっ……だ、だめ、急に舐めちゃ……ふぅぅっ……ぁぁ……」
[p]
[voice storage="data13/ボイス/v_asa34304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほら、こんなに可愛い……ちゅっ。れろっ……瑞穂のここ、いっぱい濡れてきてる……れろっ」
[p]
[voice storage="data12/ボイス/v_miz34403.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぅ……い、言わないで……朝日のせいなんだから……あっ、だめ……そこは……っ」瑞穂の可憐な花びらを舌と口を使って愛したあと、人差し指とお母さん指で、左右にくいっと開く。艶かしい膣口が見えて、奥から愛蜜がこぼれてくる。
[p]
[voice storage="data12/ボイス/v_miz34404.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「恥ずかしい……そんなに開いて見ないで……」
[p]
[voice storage="data13/ボイス/v_asa34305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ここも恥ずかしそうにひくひくしてる。瑞穂、恥ずかしいほうが気持ちいいの？」
[p]
[voice storage="data12/ボイス/v_miz34405.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぅぅっ……あ、朝日、あまりいじめないで……あぁっ……んん……」私はそっと瑞穂の花弁に中指を添えて、くちゅっと沈み込ませる。愛液にまみれた膣肉を分けて、少しずつ、ゆっくり奥までほぐしていく。
[p]
[voice storage="data12/ボイス/v_miz34406.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぁぁっ……あぁ……朝日、上手……あぅぅっ……」
[p]
[voice storage="data13/ボイス/v_asa34306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「気持ちいい……？」
[p]
[voice storage="data12/ボイス/v_miz34407.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、ぁぁ……うん……気持ちいい……そうやってくちゅくちゅってされると……」
[p]
[voice storage="data13/ボイス/v_asa34307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっぱい濡れてきてるから……ほら、もうこんなに……」瑞穂の中から一旦指を抜くと、とろりとした愛液が指の間で糸を引く。瑞穂の白い太腿を撫でながら、私はそれを口元に運んで、丁寧に舐めとった。
[p]
[voice storage="data13/ボイス/v_asa34308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂のここの味……くせになりそう。こればかりは、私にまねできないところだよね」
[p]
[voice storage="data12/ボイス/v_miz34408.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日も濡れたりするから、そんなことないと思う。美味しくないから、なめなくていいよ……？」
[p]
[voice storage="data13/ボイス/v_asa34309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、何言ってるの。どれだけ舐めてても飽きないくらいだよ？」
[p]
[voice storage="data12/ボイス/v_miz34409.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だからって、そんなにされたら、私……っ、あぁ……！」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz39c.png"]
瑞穂の脚をひろげて、花弁に唇を付けて吸いたてる。後から後から愛液がにじんできて、それを舐めとりながら、膣内に指を抜き差しし始める。
[p]
[voice storage="data12/ボイス/v_miz34410.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぅっ……うぅんっ……くぅ……だ、だめ……もういっちゃう……いっちゃうからっ……」
[p]
[voice storage="data13/ボイス/v_asa34310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んん……一回目は、口でいかせてあげる。我慢しなくていいよ……」
[p]
[voice storage="data12/ボイス/v_miz34411.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぅぅっ……朝日……朝日にしてあげたいのに……」
[p]
[voice storage="data13/ボイス/v_asa34311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は……見たらわかるけど、もう十分元気だから。それより、今の瑞穂に感じてほしいな……ちゅっ……」男装を解いたばかりの瑞穂に、私は今までにない魅力を感じていた。瑞穂が服装を変えるたびに、新鮮な気持ちになる……そういう気質なのかもしれない。それはコスチュームプレイというのかもしれないと思ったけど、瑞穂にとっての私も同じで、服が違うと全然違う気分になる。つまり、とても気が合ってるってことだと思う。服を作るたびに……というのは少し行き過ぎだけど、このためだけに服を作ってもいいと思ってしまう。……そう、次は。私が作りたいのは……と考えたところで、遅れて気がつく。無心に愛撫を続けているうちに、瑞穂が髪をはらりと乱し、のけぞって震え始めていた。
[p]
[voice storage="data12/ボイス/v_miz34412.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ぁっ、ぁ……いく……いく……朝日……そのまま……」
[p]
[voice storage="data13/ボイス/v_asa34312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……いっていいよ、瑞穂……ぺろっ……れろっ……ちゅるる……はむっ」最後はクリトリスの皮を剥きながら、痛々しいほど膨らんでる豆を唇で挟んで、同時に膣内に指二本を入れる。
[p]
[voice storage="data12/ボイス/v_miz34413.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅぅっ……くぅ……気持ちいい……朝日……あさひっ……あぁ……っ！」
[p]
[fx kind="ef02" file="effect/フラッシュH"]
瑞穂のお腹に力が入って、ついに絶頂が始まる。びくびくっ、と彼女の身体が震えて、胸を張るようにして反り返り、秘洞に入れた指が不規則に締め付けられる。
[p]
[voice storage="data12/ボイス/v_miz34414.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ……ぁ……あぁ……いっちゃった……」
[p]
[voice storage="data13/ボイス/v_asa34313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっぱり可愛い。瑞穂さえよかったら、もっと見てみたいな」
[p]
[voice storage="data12/ボイス/v_miz34415.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、そんな……一回いっちゃっただけでも、そうとう……気を失いそうなくらいなのに……」
[p]
[fx kind="ef02" show="false"]
[voice storage="data13/ボイス/v_asa34314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もそういう瑞穂を見てると、ぽーっとしてきて……理性って、簡単に崩壊しちゃうんだね」
[p]
[voice storage="data12/ボイス/v_miz34416.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そのわりに、感じるところばかり……正確にしてくるんだもの……気が休まるひまがないくらい……」そう聞かされて、私はちょっぴり反省する。そんなに容赦なくされたら、私も泣きが入ってしまうと思うから。
[p]
[voice storage="data12/ボイス/v_miz34417.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも、気持ちよかった。次は私が朝日におかえししてあげる……」
[p]
[voice storage="data13/ボイス/v_asa34315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……こういうことも、持ちつ持たれつだから。って、それはちょっと違うかな……？」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg11a.png"]
瑞穂はくすっと笑って、私を畳の上に寝かせる。男装している彼女が背中に手を回して横たえてくれると、何か逆転している気分になった。
[p]
[voice storage="data12/ボイス/v_miz34418.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「スカート……脱がせてあげた方がいいよね？　それとも、めくっただけでいい？」
[p]
[voice storage="data13/ボイス/v_asa34316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「脱ぐとなると、ほとんど全部脱いじゃうみたいなものだから……大丈夫、洗濯は自分でするから」
[p]
[voice storage="data12/ボイス/v_miz34419.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「じゃ、じゃあ、めくるね……あぁ……朝日の脚、すっごくきれい……」脱がされる時のえも言われぬ気持ちは、女装してる時の方が大きかった。女性物の下着を瑞穂に見られ、やんちゃにはみ出してしまっている男性の部分を見られる……。
[p]
[voice storage="data12/ボイス/v_miz34420.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もう、頭を出しちゃってる。かわいい……こんなに濡れて……」
[p]
[voice storage="data13/ボイス/v_asa34317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぅぅっ……ご、ごめんなさい。さっきは好き勝手して……」早くも白旗を上げてしまう。瑞穂は顔を真っ赤にしながらも、楽しそうに下着を脱がせてくれた。そして、白魚のような指を惜しげもなく性器に触れさせ、上を向かせる。
[p]
[voice storage="data13/ボイス/v_asa34318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……っ」
[p]
[voice storage="data12/ボイス/v_miz34421.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、こんなに硬くしてるのは……私の中にはいりたい、っていうこと？」
[p]
[voice storage="data13/ボイス/v_asa34319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……入れてほしい……瑞穂の中に……」
[p]
[voice storage="data12/ボイス/v_miz34422.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……これから入れてあげる。朝日はじっとしてて……あぁ……っ！」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz40a.png"]
[voice storage="data13/ボイス/v_asa34320.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「んぁ……ぁぁ……あったかい……瑞穂の中……すごく……」瑞穂は私のものを自分の入り口に宛がい、ゆっくり腰を落としていく。指で慣らした肉洞は容易にぬぶぬぶと肉棒を受け入れていく。
[p]
[voice storage="data12/ボイス/v_miz34423.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぁ……朝日が私の中に入ってきてる……お腹の中、広がっちゃう……っ」
[p]
[voice storage="data13/ボイス/v_asa34321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんね……大きくて……ふぁぁっ……く……うぅ……」
[p]
[voice storage="data12/ボイス/v_miz34424.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅぅっ……ぅん……朝日、わかる……？　私の奥に当たってるの……」瑞穂が最後まで腰を落とし、全部が中に入る。膣内の根本と半ば、奥の方は吸い付くみたいにして、私のはしたない肉棒を余すところなく愛でてくれる。
[p]
[voice storage="data13/ボイス/v_asa34322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほんとは私も、瑞穂と一緒にいきそうなくらいで……もう、限界っていうか……」
[p]
[voice storage="data12/ボイス/v_miz34425.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだったのね……朝日、そんなに興奮して……んんっ。ゆっくり動くね……」
[p]
[voice storage="data13/ボイス/v_asa34323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……あぁ……気持ちいい……ありがとう、瑞穂……はぅっ……うぅんっ……くぅ……！」瑞穂がゆっくり腰を使い始めると、きゅうきゅうと締めつけてくる柔襞と私のものが、じゅぶっ、じゅぶっと音を立ててこすれあう。すぐにいきそうになって、思わず瑞穂のお尻に手を回してきゅっと掴む。瑞穂は私が射精しそうだとわかると、少し休憩して、奥まで受け入れたままで髪を後ろに払った。
[p]
[voice storage="data12/ボイス/v_miz34426.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、もういっちゃいそう？　我慢しなくていいよ……？」
[p]
[voice storage="data13/ボイス/v_asa34324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんね……瑞穂の中、凄く良くて……いつも、我慢するのに必死……あぁ……」
[p]
[voice storage="data12/ボイス/v_miz34427.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もうちょっとだけ、一緒に頑張って……私も凄く気持ちいいから、そんなにもたないの……」
[p]
[voice storage="data13/ボイス/v_asa34325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……頑張ってみる。動いて……瑞穂……あぅぅっ……くぅ……！」瑞穂は私の頬に触れながら、膝を使って腰を上下に動かし始める。私は手を伸ばして、下から彼女の胸に触れて愛撫し始めた。
[p]
[voice storage="data12/ボイス/v_miz34428.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、あぅっ……うぅんっ……もっと触って……朝日……はぁぁっ……！」触るだけじゃなくて、瑞穂に少し身体を前に倒してもらい、乳房に口をつける。そうしながら腰を数度自分から動かすと、瑞穂の動きが止まる。
[p]
[voice storage="data12/ボイス/v_miz34429.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はっ、ぁっ、あぁ……凄い……朝日が動くと、私……全然だめ……っ、はぅっ……んぅ……」乳房を揺らしながら、瑞穂は私の縦の動きを受けとめる。瑞穂の身体は熱くなり、しっとりと汗ばんで、手のひらにきめ細かな肌が吸い付く。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz40b.png"]
[voice storage="data12/ボイス/v_miz34430.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなにされたら……またいっちゃう……私の方が先に……あぁっ、だめ……だめよ……」次は私をいかせたい、って瑞穂は思ってくれてる。私はそんなこと、気にしないのに……今になっても律儀な子だ。
[p]
[voice storage="data13/ボイス/v_asa34326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいよ……じゃあ、一緒にね。旅館の時と同じように……んぁっ、ぁぁ……いくよ……」
[p]
[voice storage="data12/ボイス/v_miz34431.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい……っ、ご主人様……私の……私の大事な……あっ、あんっ……あぅぅっ……！」膨らみを入れたままの私の胸に触れて、瑞穂は自分への愛撫のお返しをする。感覚はないのに、瑞穂の気持ちが心に届く。
[p]
[voice storage="data12/ボイス/v_miz34432.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日の胸……本物みたい……っ、やわらかい……」
[p]
[voice storage="data13/ボイス/v_asa34327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂の胸も柔らかいよ……っ、あぁ、いく……瑞穂の中、熱くて……とろけるみたいで……」
[p]
[voice storage="data12/ボイス/v_miz34433.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……うんっ、良かった……私のなか、気に入って……もらえてっ……」言葉は心に響き、身体に影響を与える。瑞穂の中の締め付けかたが変わって、受け入れた私のものを感じさせるためだけに、断続的に絞り上げるような動きを始める。
[p]
[voice storage="data12/ボイス/v_miz34434.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いって……朝日もいって……そうしたら、私も……あぁっ……！」瑞穂の声が、ずっと寸前でとどまり続けていた感覚の枷を外してくれる。熱いものが下半身から、瑞穂と繋がっている私のものへと注ぎ込まれていく。
[p]
[voice storage="data13/ボイス/v_asa34328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いくよ……瑞穂、少し腰を上げて……っ」
[p]
[voice storage="data12/ボイス/v_miz34435.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、あんっ……んぅ……あぁ……いく……いくぅぅぅっ……！」瑞穂の太腿の下に手を回して、少し浮かせるようにしてから腰を突き動かす。本当なら、私のものをちゃんと避妊具に入れてするべきで……これで避妊をしているというつもりもないけれど。好きな人と一つになることで、その先にあるものを意識する。けれどまだ、それは先の話で……未来に出会うだろう彼か彼女には、もう少し待っていてほしい。
[p]
[voice storage="data13/ボイス/v_asa34329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぁ……あぁ……っ、わ、私……私……いく……いくっ……！」
[p]
[voice storage="data12/ボイス/v_miz34436.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あさひ……あぁぁっ……！」
[p]
[fx kind="ef02" file="effect/フラッシュH" show="true"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz40c.png"]
[fx kind="ef02" show="false"]
瑞穂が先に達して、気が遠くなるくらいの締め付けが始まる。快楽の頂きを見た瑞穂はひくん、と一度大きく身体を震わせて、乳房が両方そろって上下に波打つ。絶頂のあとで、締め付けが緩み始めるまで堪えぬいてから腰を引く。開いたままの陰唇に肉棒をこすりつけると、そこで射精が始まり、白い熱情がほとばしった。
[p]
[voice storage="data12/ボイス/v_miz34437.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ……ぁぁ……すごい……持ち上げられちゃって……かけられて……」
[p]
[voice storage="data13/ボイス/v_asa34330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん……その、瑞穂が上に乗ってるから、こうするしかないと思って……くっ……」何度かの大きな震えがきて、それで射精が終わったかと思ったけれど、最後の最後に勢い良く飛び散る。瑞穂はそれを受けて甘い吐息を漏らすと、ぺたんと腰を下ろした。
[p]
[voice storage="data12/ボイス/v_miz34438.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁ……はぁ……ちょっと待って……少し休ませて……腰がぬけちゃった……」
[p]
[voice storage="data13/ボイス/v_asa34331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……でも、垂れてきちゃうね……」かなりの熱量を身体から外に出したから、凄い脱力感がある……もうしばらく出ないくらいだ。瑞穂の身体にかかった白濁液の量を見て、これを自分で出したことに驚いてしまう。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz40d.png"]
[voice storage="data12/ボイス/v_miz34439.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日でもしちゃった……これで遊星さんも朝日も、私の恋人ね……」瑞穂の言ってたように『私、いっちゃいます』とは言えなかったけど、確かに朝日として彼女を抱いた。
[p]
[voice storage="data12/ボイス/v_miz34440.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の前以外では、『そういう朝日』になっちゃだめよ……？」
[p]
[voice storage="data13/ボイス/v_asa34332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、大丈夫。私はめったに、女の人をそういう対象として見ないから」
[p]
[voice storage="data12/ボイス/v_miz34441.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった。だって……恋人になっても関心を持ってもらえなかったら、ちょっとさみしいし……」
[p]
[voice storage="data13/ボイス/v_asa34333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……関心っていうか。私、瑞穂に色んな服を着てほしいな。そうしたら、毎回新鮮な気持ちで……」
[p]
[voice storage="data12/ボイス/v_miz34442.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「コスチュームプレイっていうの……？　朝日、そういうのが好きだったのね……」そう言われると恥ずかしいけど、男の人ならそういう人は少なくないんじゃないかと思う。
[p]
[voice storage="data12/ボイス/v_miz34443.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もね……遊星さんが朝日になってするの、凄く……良かったかも……」
[p]
[voice storage="data13/ボイス/v_asa34334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「また、瑞穂に男装してもらってしようかな。その時は私、もっと女の子らしくした方がいいのかな？」
[p]
[voice storage="data12/ボイス/v_miz34444.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんは、両方の自分が好きになれたのね。とてもいいと思う……また、一緒に服を買いに行きましょう。女の子どうしでも、デートっていうしね」
[p]
[voice storage="data13/ボイス/v_asa34335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「たまには、遊星の姿で連れ出してもいいよね？」
[p]
[voice storage="data12/ボイス/v_miz34445.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その場合、女の子の時より２倍くらい緊張しちゃうと思うけど。最初のうちは、大目に見てね……」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[qlie tag="savefilter" arg="0"]
[image layer=0 page=back storage="data2/画像/bg/bg11a.png"]
どちらが言うわけでもなく、私が身体を起こすと瑞穂が髪をかきあげながらキスしてくれる。幸福感を味わいながら、今は二人の時間の余韻に浸った。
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
[jump storage="scenario/アフター/HAAS06.ks" target="*MAIN"]
