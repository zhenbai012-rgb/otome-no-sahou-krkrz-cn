; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"君を守りたい\"|\"１０月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y10_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_10月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=0 top=600]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
湊に対してのクラスメイトの風当たりが強くなっていることは、１０月に入ってからは桜屋敷のみんなが認識するところとなっていた。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
登校して学園のエントランスに向かうまででも、生徒たちの視線が痛い。湊もそれを実感しているはずだけれど……。
[p]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
教室に近づくほど周囲の空気が険悪になっていく気さえする。僕は湊のことを案じて、ついに声をかけた。
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4427.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様……」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_min6303.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん？　なに、そんな暗い顔して。幸せが逃げちゃうよ？」
[p]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[position layer=2 page=fore left=$right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun6486.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……いよいよ、気に食わないな。そろそろ実力行使に出るべきなのか？　私は」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_ufj6440.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「気にしたら負けというのが日本の流儀かと思っていましたけど、無視すると逆につけ上がるというケースみたいですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_nan6107.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……原因が分かれば、そいつを生かしておかないのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj6042.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「気持ちは分かるけど、まだ押さえたほうがいいよ。証拠を掴んだら、拷問具の準備をしても許されるけれど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_hok6016.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君にも正義の心はあるんだな。私も正々堂々としない姑息な人間には、神の雷を落とすことも必要だと思っている」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz6036.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も……友達を傷つける人は、許しておけない。湊、あなたのことは私が守るから」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_1_05"]
[voice storage="data1/ボイス/v_min6304.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは……みんな、ありがと。でもホント、大丈夫だから。我慢してたらおさまるよ、きっと」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
そうやって気丈に笑う湊を見ていて、僕は自分の無力に拳を握らずに居られなかった。
[p]
[layopt layer=3 page=fore visible=false]
子供じみた誹謗中傷なんて、なりふり構わずにやめさせたい。けれど……湊と僕が仲良くすることが、みんなを怒らせてる原因だとしたら。僕は湊と、もっと距離を置いておくべきだったんだろうか。そんなこと、考えたくもない。僕は湊のことが好きで……せっかく自覚したこの大切な気持ちを、無かったことになんて出来ない……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
僕は湊を守るために、何が出来るのか。考えていると、授業はあまり耳に入ってこない……けれど、そうしたら入学した意味がなくなる。
[p]
[msgshow]
……ルナ様のことを見守って。授業に集中しながらもどこか元気のない湊の横顔を見て……クラスメイトたちを見回して。授業中でさえ、湊のことを見て何か言っている子がいる。怒るなんてことはずっと忘れていたのに、僕は人を憎んでしまっている……。幸せであるということは、笑うということだ。笑わなきゃいけない……湊も、そしてみんなも。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=0 top=720]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
一時限目が終わったあと、僕はルナ様に断りを入れてお手洗いに行かせてもらった。
[p]
[msgshow]
少し個室でひとりになって頭を冷やしたい……目の奥が熱くなるほどの怒りで、冷静でいることも難しくなってきてる。どうして湊が苦しまなきゃいけないんだろう……湊が僕と仲良くすることが、そんなにいけないことなんだろうか。
[p]
[position layer=0 page=back left=$centerx top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[image layer=11 page=fore storage="data2/画像/effect/黒帯.png"]
頭を抱えそうになったとき、トイレにクラスの女子たちが入ってきた。そして、鏡に向かいながら話を始める。
[p]
[voice storage="data1/ボイス/v_y066003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｆ[/font][r]「柳ヶ瀬運輸の倒産は間近みたいよ」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa4428.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……！」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_y076003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｇ[/font][r]「えっ、それって……もしかしなくても、やりすぎたんじゃない？」
[p]
[voice storage="data1/ボイス/v_y066004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｆ[/font][r]「だから、ちょっとやばいんじゃないかって……あの子たち、大げさに親に吹き込んじゃってたみたいでさぁ」
[p]
[playbgm storage="data1/音楽/bgm31.ogg" vol="100"]
[voice storage="data1/ボイス/v_y066005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｆ[/font][r]「うちの娘が不愉快な思いをさせられた程度で、取り引き打ち切りとか……大人げないよね。柳ヶ瀬運輸、これまでは贔屓にしてたくせにさ」
[p]
[voice storage="data1/ボイス/v_y076004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｇ[/font][r]「うわー、親ばか……そんなことで会社潰されたらたまんないよね、せっかく大きくなったとこなのに」胸が痛いほど、心臓が脈を打ってる……そんなことがあっていいのか、ありえるのかという、やるせない気持ちが広がっていく。
[p]
[playse storage="data5/効果音/se159.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_y066006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｆ[/font][r]「龍造寺さんたちも、そこまで親を煽らなくてもいいのにね」
[p]
[voice storage="data11/ボイス/v_asa4429.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……！？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
湊を攻撃していた人たちの名前が、ついに僕の耳に入る。僕は思わず声を上げて、トイレのドアを開けて外に出た。
[p]
[voice storage="data11/ボイス/v_asa4430.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……どういうことですか？　私の身分で伺うことではないかもしれませんが聞かせてください。お願いします」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y066007.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｆ[/font][r]「い、今のは……その……わ、私たちは全然知らないから。龍造寺さんたちが柳ヶ瀬さんが男と遊び呆けてるとか、そういうこと言うから……」
[p]
[voice storage="data1/ボイス/v_y076005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｇ[/font][r]「うちらは親に言ってないけど、他の子たちが結構チクっちゃって……ほ、ほんと関係ないから！」ルナ様のメイドの僕に話を聞かれた……そのことで、女の子たちは動揺しきっていた。……何ていうことなんだ。クラスメイトたちの告げ口で、湊の実家の会社が危なくなるなんて……どう考えても、常軌を逸してしまってる。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
教室に戻ってくると、湊と名波さんの姿がなかった。ルナ様たちの様子を見れば、どういうことなのか、話さなくても理解できてしまう。
[p]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[voice storage="data1/ボイス/v_lun6487.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……湊は気分が悪いそうだ。保健室で休んでから授業に戻る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_ufj6441.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「無理もありませんわ、こんな空気の中では……深呼吸することすら不快ですもの」
[p]
[voice storage="data1/ボイス/v_miz6037.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……どうしたの？　顔が真っ青になってる」
[p]
[voice storage="data11/ボイス/v_asa4431.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ルナ様に、ご相談したいことがあります」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_lun6488.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……なんだ。話しにくいことなら、こっちに来て話せ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
ルナ様は座ったまま髪をかきあげ、形のいい耳を見せてくれる。僕は彼女の傍らに近づき、耳元でさっきの出来事を説明した。
[p]
[voice storage="data11/ボイス/v_asa4432.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……湊お嬢様のご実家、柳ヶ瀬運輸の状況が芳しくありません。その原因を作ったのは……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
[faceimg file="朝日/ASA_F_0_0_12"]
告げ口をしているようだけど、事実なら仕方ない……理由を知った今、もう湊への誹謗中傷は止めさせなければいけない。
[p]
[voice storage="data1/ボイス/v_lun6489.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……子供が子供なら、親も親だな。感情で動くなど、ひとつの企業を率いる者のすることか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
ルナ様が怒りを口にする……それが聞こえていたのか、クラスメイトたちが驚いたようにこちらを見た。
[p]
[voice storage="data1/ボイス/v_y046003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「な、なんで桜小路にバレてるわけ？　チクったの誰だよ……ちょ、出て来いよ！」
[p]
[voice storage="data1/ボイス/v_y056003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「ま、まずいって……うちらがやったって知られたら、桜小路にうちらの家まで……っ」龍造寺さんと円城時さん……いつも仲が良く二人で行動していた彼女たちこそが、湊を攻撃していた主犯だった。……どうしてそんなことを。やりきれない気持ちを感じても、今は唇を噛むことしかできない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_05.png"]
[voice storage="data1/ボイス/v_lun6490.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何が起きていたのか……湊に対してお前たちが何をしたのか。全て話してもらう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_05.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj6442.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「次の授業は、幸い自習ですし……十分過ぎるほど時間はありますわね」
[p]
[voice storage="data1/ボイス/v_y046004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「うちら何にもしてないし、勝手にうちのパパが……」
[p]
[voice storage="data1/ボイス/v_y056004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「そ、そうだよね、そこまでしてって頼んでないし。柳ヶ瀬運輸が潰れようが、そんなの知ったことじゃ……」
[p]
[voice storage="data1/ボイス/v_lun6491.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い訳は後でしてくれるか。私はもう、あまり冷静で居られそうにないんだ……怒るなんて馬鹿らしいことなのにな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz6038.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……私も。どうして人にやさしくできないの？　あげつらって、憎しんで、蔑んで……そんなことばかりして楽しむくらいなら、頭上に浮かぶ雲でも眺めていればいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj6443.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そのほうがよっぽど有意義なことに、違いはありませんわね……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data1/ボイス/v_sbj6043.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「……クラスのお嬢様方に、事情を聞きましょうか。そうしないと始まらないわ」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_01"]
サーシャさんが言うと、北斗さんも何も言わないままに、薄く目を開く。その気迫のこもった視線を受けて、隠し事の出来る生徒はいなかった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[cm]
[position layer=0 page=back left=0 top=720]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
８月に、龍造寺さんたちは僕……男の姿に戻った僕と、湊が一緒に外出しているところを見た。
[p]
[msgshow]
男と遊んでるなんて生意気だと思った。龍造寺さんと円城寺さんは、元から湊や、湊と仲良くしてる僕らのことが気に入らなかったらしい。成り金が自分たちと同じ学園に入ってきて、自分たち以上に青春を謳歌している。そんなふうに一方的に妬んでいた彼女たちは……父親に、あらぬことを吹き込んだ。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_lun6492.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでも飽き足らず、クラスの半数を巻き込んで……柳ヶ瀬運輸は、大手の取り引き先を一気に失った」
[p]
[msgshow]
[voice storage="data1/ボイス/v_lun6493.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そして……経営状態が悪化し、倒産の危機に瀕している。そんなことを話して、お前らは笑っていたのか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_y046005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「だ、だから……うちらそんなことになるなんて思ってなくて……」
[p]
[voice storage="data1/ボイス/v_y056005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「だいたい桜小路だって調子乗ってたっしょ？　うちらのこと見下して、それで……」
[p]
[voice storage="data1/ボイス/v_miz6039.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなことは、湊の家のことには関係ないのに……ひどいことを……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj6444.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……私も家の力なんて借りたくありませんけれど、あなたたちに同じ事をしてあげましょうか？　それくらいには、私は湊のことを大切に思っています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data1/ボイス/v_y046006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「っ……ごめんって言ってるじゃん！　何でうちらが全部悪いみたいに言うの！？」
[p]
[voice storage="data1/ボイス/v_y056006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「そうだよ、柳ヶ瀬がこんなとこ来るから悪いんじゃん！　うちらとは住む世界が……、」言ってはいけないこと……この教室で、みんなが耳にする形で、口にされてはいけないこと。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
……それを言ってしまった彼女を。僕は今、どうしても許すことが出来なかった。
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa4433.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いい加減にしてくださいっ！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_0_0_10"]
みんなの動きが止まる……ルナ様も、ユルシュール様も、瑞穂様も。僕はそれに構わず、今の身分にはそぐわないと知りながら、もう我慢することができなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_07.png"]
[voice storage="data11/ボイス/v_asa4434.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様は、皆さんと同じ……服飾が勉強したくてここに来た。それに、家柄や資格が関係あるんですか！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[faceimg file="朝日/ASA_F_0_0_09"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data11/ボイス/v_asa4435.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういう人たちの集まる学園かもしれない……けれど。そうやって仲間を排除することに力を使って、学べることがどこにあるっていうんですか」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data11/ボイス/v_asa4436.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……もう、やめてください。傷つけられて、傷つけて……みんな、笑えなくなって……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[faceimg file="朝日/ASA_F_0_0_12"]
[voice storage="data11/ボイス/v_asa4437.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……夢を見る権利は誰にだってある。それを、あなたたちが奪うことは出来ない……！」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_y046007.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[voice storage="data1/ボイス/v_y056007.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「……あ、あの子が悪いんじゃん。なんか男連れで楽しそうにして……そういうとこ、見せつけられる気持ちとかあんたにわかるの？」そう言われて、僕は気がつく。どうしてこんなに憤っているのか……それは。湊をこんな状況にしてしまった原因は……僕だっていうことが、分かっていたから。僕が男の姿で湊と歩いたから、龍造寺さんたちの不興を買った……それで、柳ヶ瀬運輸が大変なことになっていることにも気づかなかった。
[p]
[voice storage="data1/ボイス/v_lun6494.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日も湊とは親しい……私は友人と、自分の従者の誇りを守るためにも、目には目をという報復を考えなければならない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_y046008.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「っ……そ、それだけは……パパに迷惑がかかるようなことだけは……」
[p]
[voice storage="data1/ボイス/v_y056008.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「…………」ルナ様の『報復』という言葉を聞いたところで、二人が完全に戦意をなくす……二人は、桜小路の力が自分たちの家よりも大きいと理解してる。もちろん、ルナ様と桜小路の本家の力は同一じゃない。けれど何も知らない龍造寺さんたちは、完全に桜小路を敵に回すことへの恐怖で震えあがっていた。
[p]
[voice storage="data1/ボイス/v_lun6495.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊にそこまでした以上、自分たちが同じ目に遭っても文句はないな？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_y046009.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「ひっ……」
[p]
[voice storage="data1/ボイス/v_miz6040.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もこれほどの怒りを覚えたことはありません。及ばずながら実家に報告します」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj6445.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「以下同文ですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
桜小路、花之宮、ジャンメール家……３つの家を前にして、龍造寺さんたちの顔が蒼白になる。同じように柳ヶ瀬運輸の経営悪化に加担した人たちも一緒だ。我先にとルナ様たちの前に出て、許しを請おうとする……。
[p]
[voice storage="data1/ボイス/v_y046010.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「ご、ごめんなさい……それだけは勘弁して！　もし桜小路に圧力かけられたりしたら、うちなんて……っ」
[p]
[voice storage="data1/ボイス/v_y056009.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「なんでもするから、ほんとマジ反省したから。うちと取り引きをやめるとか、そういうのだけは……っ」
[p]
[voice storage="data1/ボイス/v_lun6496.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……そこまで言うくらいなら、初めからやるな。取り返しのつかないこともあるんだぞ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_miz6041.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当に……柳ヶ瀬運輸が、窮地を乗りきれるといいのだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_06.png"]
[voice storage="data1/ボイス/v_ufj6446.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この中に、柳ヶ瀬運輸の状況に詳しい人は居ますの？　潰そうとしていたのですから、見ている人は居るはずですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
龍造寺さんと円城時さんは、勿論分かってるようだった……その表情に、明るい要素は欠片もうかがえない。
[p]
[playse storage="data5/効果音/se305.ogg" channel="1"]
――そのとき、教室の扉が開く。そこには、血の気の引いた顔で、息を切らせた湊の姿があった。
[p]
[voice storage="data1/ボイス/v_lun6497.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_03.png"]
[voice storage="data1/ボイス/v_min6305.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ルナぁ……どうしよう……私、どうしたら……っ」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_06.png"]
[stopse channel="1"]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_0_1_06.png"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
ほとんど泣いているのと変わらないような声で言って、湊はふらっとバランスを崩す。僕は一も二もなく駆け寄って、湊の身体を支えた。教室の入り口には、焦燥しきっている名波さんの姿がある……僕と湊の姿を見て、彼女は唇をかみしめて目をそらした。
[p]
[voice storage="data1/ボイス/v_lun6498.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした……何があった？　落ち着いて話してくれ」
[p]
[fx kind="effect" file="none"]
[faceimg file="ルナ/LUN_F_0_0_05"]
[voice storage="data1/ボイス/v_min6306.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うちが……うちの会社が……」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz6042.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんな、まさか……！」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_0_05"]
[voice storage="data1/ボイス/v_ufj6447.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[faceimg file="ユルシュール/UFJ_F_0_0_06"]
湊が皆まで言わなくても、僕らは理解せざるを得なかった……龍造寺さんたちの悪戯が、取り返しのつかない事態を招いてしまったことを。
[p]
[voice storage="data1/ボイス/v_min6307.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うちの会社が、倒産して……債権者のひとが、いっぱい家に来てるって……実家から、連絡が……」
[p]
[voice storage="data11/ボイス/v_asa4438.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……大丈夫です、湊お嬢様。私がいます……みんなだって……っ」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
簡単に解決することが出来る問題じゃなかった……けれど今は気休めでも、湊の心を落ち着けてあげたかった。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_min6308.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……はっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png"]
[voice storage="data1/ボイス/v_min6309.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわぁ……私、取り乱しちゃってた？　ごめんなさい、お騒がせだったよね。私のことは気にせずに、みんな……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_lun6499.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういうわけにもいかない……柳ヶ瀬運輸を倒産に追いやったのは……」
[p]
[faceimg file="ルナ/LUN_F_0_0_05"]
ルナ様ははっきりと言えずにいる……けれど、湊は事情を察したようだった。クラスのほとんどが、湊への後ろめたさと、あまりの出来事に青ざめている。
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_06.png"]
[voice storage="data1/ボイス/v_y046011.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「……なに？　私たちが責任取れとか言うの？　無理言わないでよ、私たちだけでしたことじゃないんだし」
[p]
[voice storage="data1/ボイス/v_y056010.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「そ、そうだよ。こんなくらいで潰れちゃうんだし、遅かれ早かれ……ひっ！」
[p]
[image layer=11 page=fore storage="data2/画像/effect/フラッシュ.png"]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se518.ogg" channel="1"]
龍造寺さんたちが憎まれ口を言う途中で、サーシャさんと北斗さんが前に出る。その眼光は、刺し貫かれそうなほどに鋭かった。
[p]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok6017.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……お嬢様方、それ以上は何も言わないでおいていただけますか」
[p]
[voice storage="data1/ボイス/v_sbj6044.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あなたたちは、取り返しのつかないことをした……例え遊びだったとしても。その意味が分かっているの？」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[stopse channel="1"]
二人の気迫を前にして、誰も動くことも、声を出すことも出来ずにいる……その緊張を破ったのは、湊だった。
[p]
[voice storage="data1/ボイス/v_min6310.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……はぁ。お父さんとお母さんに迷惑かけて……私、スーパー親不孝だ……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_06.png"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[voice storage="data11/ボイス/v_asa4439.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことない……湊お嬢様は、何も悪くありません。私が軽率なことをしなければ……」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_min6311.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何があったのかまだ把握できてないけど、それは後で聞かせて。私、実家に連絡取ってくるから……さっきは電話、途中で切れちゃったし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_06.png"]
[voice storage="data1/ボイス/v_nan6108.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……湊お嬢様、七愛は……七愛は……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_04"]
[voice storage="data1/ボイス/v_min6312.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛も行こう。みんなも一緒に来てくれる……？　私、一回ここから出ていったほうがいいと思うから」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_06.png"]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se305.ogg" channel="1"]
湊の言葉に、誰もが今更に胸の痛みを覚えているようだった……でも、もう全てが遅い。
[p]
[voice storage="data1/ボイス/v_lun6500.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……湊に何かあったら、私は君たちを許さない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
赤い瞳に燃えるような怒りを宿して、ルナ様は龍造寺さんと円城寺さんを正面から睨みすえる。二人はもはや言葉もなく、小さく手と唇を震わせていた。
[p]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg18b.png"]
[layopt layer=3 page=fore visible=false]
サロンで湊は携帯電話を使って、実家に連絡をする……何度か試みて、ようやく通じた。
[p]
[msgshow]
[voice storage="data1/ボイス/v_min6313.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お母さん……うん、私は大丈夫。ああ……謝ったりすることないよ、お母さんたちは何も悪くないよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_0_00"]
[voice storage="data1/ボイス/v_nan6109.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「っ……く……うぅっ……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_02"]
湊の気丈な声を聞いて、名波さんが口元を覆い隠して泣く。騒ぎを聞いてやってきた八千代さんが、彼女の肩を撫でてあげていた。
[p]
[voice storage="data1/ボイス/v_min6314.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それよりも大丈夫なの？　お願いだから無事でいてね、私が行くまで待っててね……えっ……」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_1_06"]
湊が驚きの声を上げてから、ルナ様に電話を渡す。代わって欲しいと言われたらしい。
[p]
[voice storage="data1/ボイス/v_lun6501.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はい、お電話を代わりました……桜小路です。いえ、私の方こそ力が及ばず……申し訳ありません」
[p]
[faceimg file="ルナ/LUN_F_0_0_06"]
[voice storage="data1/ボイス/v_lun6502.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……そうですか……はい、湊にはそう伝えておきます。いえ、本当にお気になさらずに。私も出来るだけのことをします」
[p]
[faceimg file="ルナ/LUN_F_0_0_01"]
[voice storage="data1/ボイス/v_lun6503.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は湊のことを引きうけます……七愛も。お母様も、どうかご自愛ください」
[p]
[faceimg file="ルナ/LUN_F_0_0_06"]
ルナ様が言って、もう一度湊に電話を代わった。
[p]
[voice storage="data1/ボイス/v_min6315.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うん……分かった。くれぐれも無理しないで、お母さん」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_2_06"]
母と娘の挨拶を交わして、通話が終わる……湊の目から、溢れた涙がぽろぽろと頬を伝って落ちる。
[p]
[voice storage="data1/ボイス/v_min6316.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……こんな時まで私のこと心配してくれて……じ、自分たちだってぜんぜん、平気じゃないのに。私だけ帰ってこなくていいとか、ありえなくない……？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_06.png"]
[voice storage="data11/ボイス/v_asa4440.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……今、ご実家に戻るよりは……少し落ち着いてからが良いと思います。ルナ様、そういうことですよね……？」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data1/ボイス/v_lun6504.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ……しかし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_08.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_miz6043.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……クラスメイトのことなんて気にしなくていい。湊には、私たちがいるわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_05.png"]
[voice storage="data1/ボイス/v_ufj6448.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが……湊、今は少し休んだ方がいいですわ。これから授業に出るのは、あまりに……」
[p]
[voice storage="data1/ボイス/v_min6317.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　私は全然平気だよ、お母さんにも、これからも学校に行けって言われてるし……ほんと、大丈夫……」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_06.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_nan6110.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……お嬢様、ご無理はなさらないで。私が家まで付き添います」
[p]
[voice storage="data1/ボイス/v_lun6505.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちは湊が明日来たときのために、クラスメイトたちと話をしておく……湊は、今日は休め」
[p]
[faceimg file="ルナ/LUN_F_0_0_08"]
[voice storage="data1/ボイス/v_min6318.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……たはは。みんな、心配性なんだから。私は大丈夫だよ、起こったことは何とかするしかないしね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_min6319.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日はみんなのお言葉に甘えて、早退させてもらうね……あっ……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_06.png"]
[voice storage="data1/ボイス/v_nan6111.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様っ……！」
[p]
[position layer=1 page=fore left=0 top=760]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_06.png"]
[position layer=2 page=fore left=650 top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
やはり、湊は一人で歩けないほどに憔悴している……名波さんが湊に駆け寄って肩を貸すと、湊はそれでも、顔を上げて笑って見せた。
[p]
[voice storage="data1/ボイス/v_min6320.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私の家のこと、あまり気にしすぎないで……みんなには、笑ってて欲しいから。じゃあ、また家でね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_04.png"]
[voice storage="data1/ボイス/v_nan6112.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「失礼いたします」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat6026.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「学園の前までハイヤーに迎えに来させます。屋敷に戻ったら、私に一報を……いいですね、七愛さん」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[faceimg file="山吹八千代/YAT_F_1_0_00"]
名波さんは頷きを返すと、湊を支えたままで、学園のエントランスへと歩いていく。……こんな状況でも、湊は最後まで笑っていた。僕は何もできない自分への憤りのあまりに、手のひらに爪が食い込むほどに拳をきつく握りしめていた。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg01m.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
その日の夜。夕食のあと、僕はルナ様の部屋で、ショーの衣装の制作を進めようとしていた。
[p]
[msgshow]
湊は夕食の席には姿を見せたけれど、やはり心ここにあらずで、みんなが言葉をかけてもあいまいに相槌を打つだけだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[voice storage="data11/ボイス/v_asa4441.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「っ……」
[p]
[msgshow]
[faceimg file="朝日/ASA_F_5_0_13"]
型紙に合わせて切り抜いた布を、仮留めして縫う……まち針を打つときに、僕は自分の指を刺してしまった。薄皮一枚とはいかず、血がかすかに滲んでいる。こんなミスをしたのは久しぶりだった。
[p]
[voice storage="data1/ボイス/v_lun6506.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「作業に身が入らないのなら、君は邪魔だ。出ていけ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa4442.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、ルナ様……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
集中するので、作業を続けさせて欲しい……今は、そう言えなかった。僕の心のほとんどを、湊のことが占めているからだ。
[p]
[voice storage="data1/ボイス/v_lun6507.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊が心配ならそう言え。しばらく朝日の手はいらない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun6508.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……パターンができている以上、縫製は自分たちでもできる。湊の話を聞いてやれ」
[p]
[voice storage="data11/ボイス/v_asa4443.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun6509.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少し暇をやるだけだ。ずっと使い物にならなかったら許さないからな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
服を作る作業が手につかないようじゃ、僕はルナ様の傍に居る資格が無い。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
湊はどうしているだろう……これから、どうなるんだろう。そんなことを考えてばかりいるより、彼女の顔をひと目見て、言葉を交わしたい。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[stopbgm]
僕はルナ様の部屋を辞して、湊の部屋に向かう。彼女の部屋の前に立つと、小さく物音が聞こえてくる。
[p]
[msgshow]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4444.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様……私です。朝日です」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6321.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……朝日？　どうしたの、こんな夜中に」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_02"]
[voice storage="data11/ボイス/v_asa4445.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お嬢様と話がしたくて……すみません、急に」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min6322.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……いいよ、入ってきて」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_01"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
内側から、ドアが少し開いて招き入れられる。僕は少し緊張しながら、湊の部屋に足を踏み入れた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
湊は大きめのバッグを出してきて、中に荷物を詰めている……それを見て、僕の頭に一つの考えがよぎった。
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4446.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊……どこに行くの？　こんな、大荷物で……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min6323.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、やっぱり一旦実家に帰るよ。ここに居てもお父さん、お母さんは何も教えてくれないしね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data1/ボイス/v_min6324.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「帰ってみたら全部分かると思う。私がまだ、こっちで学校に行ってていいのかどうか……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa4447.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……分かった。何かあったら、僕に言って。頼ってほしいんだ、湊に」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_min6325.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、だから何が起きてるのか帰ってみないとわからないから。もしかしたら、大したことないかもだし」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data1/ボイス/v_min6326.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ってこともないよね、うちが倒産したってニュースになってたし。テレビに映ったうちの実家、ほんとにてんやわんやだよ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_06.png"]
倒産は多くの場合、不渡りが生じた時に起こる……ここ数ヶ月で、柳ヶ瀬運輸はそれほど資金繰りが悪化していたということになる。
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_06.png"]
大口の取引先がいくつも柳ヶ瀬運輸をボイコットすれば、こんな事態は簡単に起こりうる……初めは小さな悪意でも、雪だるま式に膨らんでしまった……。
[p]
[voice storage="data11/ボイス/v_asa4448.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こんな時に話すことじゃないけど、湊のことを放っておけなくなってる。自分にできる全てのことをしても守りたい」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_min6327.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_17.png"]
湊が僕の名前を呼ぶ……朝日じゃなくて、遊星を見る目で見てくれる。僕らはどちらともなく、少しずつ距離を近づけていく。湊の細い肩に手を置いて、真近で宝石のような瞳を見つめる。
[p]
[voice storage="data1/ボイス/v_min6328.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ、もし嫌じゃなければ一つだけお願い…」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_12.png"]
[voice storage="data11/ボイス/v_asa4449.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なに？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6329.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「キス……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_11.png"]
[stopbgm]
そのふたつの文字の意味が理解できると……僕はいつものように狼狽したりはせずに。出来る限り今の想いが伝わるように、微笑んで……湊の艶やかで、花のような香りのする髪に触れた。
[p]
[voice storage="data1/ボイス/v_min6330.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……だめ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_13.png"]
[voice storage="data11/ボイス/v_asa4450.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ダメじゃない。嬉しいよ、湊」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/min09a.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
僕は湊に近づいて、彼女の目を真近で覗きこむ。はにかむような、恥じらうような……。
[p]
[msgshow]
初めて出会った頃の、幼い面影がほんの少しだけ残っている……けれど僕らはもう、あの頃と同じ子供じゃない。
[p]
[voice storage="data1/ボイス/v_min6331.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……女の子の格好でキスしていいの？」
[p]
[voice storage="data11/ボイス/v_asa4451.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……今は。でも、いつかは……」男として……湊が子供の頃に好きになってくれた僕自身で。彼女の想いに応えたいと、そう思う。吐息がかかることさえ、湊は恥じらう仕草を見せる。僕はそんな彼女を愛おしいと思いながら、少しずつ唇を近づけていく。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min09b.png"]
[voice storage="data1/ボイス/v_min6332.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んっ……」やがて唇が触れ合う。湊の唇は信じられないくらいに柔らかくて……唇同士が触れ合う感触は、あまりにも甘美で。
[p]
[voice storage="data1/ボイス/v_min6333.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ふむ……んむ。ちゅっ……」触れ合うだけで満足できなくなって、僕らは拙く唇を吸い合い始める。幸福が身体中に広がっていくみたいで……それまでに感じていた悲愴を、ひととき忘れる。せめて、キスをしている時くらいは……初めて、恋人としての誓いを交わす間くらいは。ただ、互いの存在の優しさだけで全てを浸していたい。
[p]
[voice storage="data1/ボイス/v_min6334.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ちゅっ」もう一度吸いあったあと、僕らはようやく唇を離す。しばらく湊は目を開けずに、頬を紅潮させて恍惚とした顔を見せてくれていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min09c.png"]
[voice storage="data1/ボイス/v_min6335.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ほんとにしてくれると思わなかった。言ってみるもんだね」
[p]
[voice storage="data11/ボイス/v_asa4452.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……守りたいって言うのは、好きっていうのと同じだから」
[p]
[voice storage="data1/ボイス/v_min6336.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好きって言った……？　今」
[p]
[voice storage="data11/ボイス/v_asa4453.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……言ったよ。そうじゃなかったら、キスなんてしない」
[p]
[voice storage="data1/ボイス/v_min6337.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ルナと、主人と従者のちゅーとかしてない？」
[p]
[voice storage="data11/ボイス/v_asa4454.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「してないよ。僕らは、表面上は女性同士だからね」
[p]
[voice storage="data1/ボイス/v_min6338.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「表面とかいって……男の子だったら、ルナみたいに可愛い子、意識しないわけないのに」それは……彼女の言うとおりかもしれない。ルナ様を初めて見た時から、彼女を評する言葉はひとつしかない……とても、綺麗な女の子だと思う。……でも、僕は湊のことだけを見つめている。そうなったのは、湊が僕をずっと見ていてくれたからだ。
[p]
[voice storage="data11/ボイス/v_asa4455.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これからも……キスは、湊としかしない。約束するよ」
[p]
[voice storage="data1/ボイス/v_min6339.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私もゆうちょ以外とは絶対やだ。ゆうちょが他の子に取られたらとか、夢に何度も見るくらい……不安で……」
[p]
[voice storage="data11/ボイス/v_asa4456.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……答えを言うのが遅くてごめん。もっと早く、気がついていたら良かった」
[p]
[voice storage="data1/ボイス/v_min6340.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん……いいよ。だってこうやってキスしてくれたから」
[p]
[voice storage="data1/ボイス/v_min6341.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好きだって言ってくれたから……これからは、そういう夢を見られると思う。いいよね？」
[p]
[voice storage="data11/ボイス/v_asa4457.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……僕も湊の夢を見られるといいな。いや、それなりに見てるんだけどね」
[p]
[voice storage="data1/ボイス/v_min6342.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……えっちな夢だったりして。お姉さん怒んないから言ってみ？」今のところ、そんなに具体的な夢は見られてない……僕はそういう行為を想像したり、あまりすることが無かったから。……この数カ月、女性として暮らしてきたからだろうか。僕は湊との、心の繋がりから大事にしたいと思ってる。
[p]
[voice storage="data1/ボイス/v_min6343.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私はね……結構見るよ。ゆうちょの出てくる夢」けれど……こんなことまで言われてしまったら。夢の話をしているのに、目を覚まさずにはいられなくなる。
[p]
[voice storage="data11/ボイス/v_asa4458.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……どんな夢か、って聞いてもいいかな」
[p]
[voice storage="data1/ボイス/v_min6344.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょが女の子に幻想とか抱いてないって分かったら……教えてあげてもいいよ。そのうちね……」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min09d.png"]
話しているうちに、僕はいつから二度目のキスをしようかということで頭がいっぱいになっていた。キスの甘美さ……真近で見つめ合いながら交わす睦言が、湊が欲しいという気持ちを強めていく。
[p]
[voice storage="data1/ボイス/v_min6345.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んっ……ふぁ……あむ。ちゅっ……んふっ、ゆうちょ……っ、んむぅっ……」抱きしめるほどに衝動が強まる。彼女の胸の膨らみが僕の胸に当たる……そこにあるのは、ブラに覆われた借り物の胸だけれど。狂おしいほど愛おしいと感じながら、湊を傷つけてしまわないようにという抑えが働く……本当は壊れるくらいに抱きしめたいのに。
[p]
[voice storage="data11/ボイス/v_asa4459.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちゅっ……湊……舌を出してみて……」
[p]
[voice storage="data1/ボイス/v_min6346.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んふぁっ……れろっ……んむ。れろっ……ちゅっ……あむ……ふむんむ……」小さく可愛い舌を恐る恐る伸ばしてくれる湊。僕は舌先を触れ合わせてから、絡め合わせるようにして、そのまま唇を重ねる。……フレンチキスって言うんだっけ、こういうの。フレンチという響きは可愛らしいけれど、それは情熱的な愛欲の口づけを意味する。
[p]
[voice storage="data1/ボイス/v_min6347.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あむぅっ……んむ……ん、んふっ……ちゅっ。ん、んぅぅっ…」湊の頬から首筋まで手を這わせて、そのまま後ろ髪に手櫛を通すようにしながら引き寄せる。唇だけじゃ飽き足りず、彼女の身体を愛撫してあげたくなる……けれど。僕は手を離して、長い口づけを終わりにする。このまま進みたいという気持ちと……湊を取り巻く状況を天秤にかけた結果だった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
僕らはキスを終えたあと、ベッドに座って寄り添う。湊は僕にもたれかかって、胸が当たることにも構わず、寄りすがるようにしてくれた。
[p]
[msgshow]
[voice storage="data1/ボイス/v_min6348.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ、どうしてやめちゃったの……？　キス、あんまり好きじゃない？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_13.png"]
[voice storage="data11/ボイス/v_asa4460.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん……このまま行くと、止められそうになかったから」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_min6349.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そっか……男の子だもんね。ああいうことすると……したくなっちゃうよね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_0_17.png"]
湊の手が僕のスカートの、太腿の上のあたりを撫でる。それだけでも、抑えている部分が膨張してずきずきと快楽と痛みに苛まれる。
[p]
[voice storage="data11/ボイス/v_asa4461.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今はそれどころじゃないけど、帰ってきたら大切なことを話そう……伝えたいことが、まだいっぱいあるんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min6350.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私も。ゆうちょから好きになってもらうためにきっと帰ってくる」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_2_10.png"]
そう言う湊の手を握って引き寄せると、膝枕をしているような姿勢になる。そのまま湊は、じっと動かずに穏やかな息を立て始めた。
[p]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/布～すれる音.ogg" channel="1"]
……こんなに好きになってしまったら、離れることが寂しくなる。それでも……湊が両親に会いたいという気持ちは、とてもよく分かる。だから、僕は湊を待ってる……彼女が戻ってきたとき、状況を好転させる方法を考えておかないといけない。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
……倒産した柳ヶ瀬運輸をどうするのか。方法は既にいくつかは思いついている。
[p]
[msgshow]
世の中に、どうにも出来ないことなんてない。今回もきっとそうなんだと、今は信じるしかなかった。
[p]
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
[jump storage="scenario/本編/Y10_02A.ks" target="*MAIN"]
