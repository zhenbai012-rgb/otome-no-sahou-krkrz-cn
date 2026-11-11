; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"こどもシュール\"|\"１０月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U10_01C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg23c.png"]
お掃除終わり、後始末終わり。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
今日も一日お疲れ様でした。森羅万象のあらゆるものに挨拶をしつつ頭を下げる。朝日としての活動はこれでおしまい。後は、遊星としてユーシェの部屋へ行くところだけど……。んー。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg31d.png"]
[msgshow]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut015.png"]
今日は朝日のままもう一働きすることにした。
[p]
[layopt layer=12 page=fore visible=false]
ユーシェの部屋を訪ねるに当たって、飲み物を作り、それと一緒に果物を剥いていくことにした。美容に厳しいユーシェだから夜食は好まないかもしれないけど、そのときは僕とサーシャさんで食べよう。頑張ってるユーシェのために何かしたい。恋人の喜んでくれる顔を想像して、彼女の部屋へ向かった。
[p]
[layopt layer=12 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_04.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_01.png"]
[voice storage="data11/ボイス/v_yuu0864.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こんばんは、お邪魔します」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_sbj3147.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「いらっしゃい、王子様」
[p]
[msgshow]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3958.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、どうしてメイド服なんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"]
[voice storage="data11/ボイス/v_yuu0865.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？　あ、そっか」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
ここ最近の僕は、朝日としての一日が終わると、仕事着を脱いでここへ来ることが増えていた。ハウスキーパーではなくボーイフレンドとして招いているのだから当然、とユーシェにはわりと好評だったのだけど。
[p]
[voice storage="data11/ボイス/v_yuu0866.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、うん。今日は自分の部屋に寄らないで、そのまま来ちゃった」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
僕の答えに、ユーシェはちょっと不服そうだった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj3959.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それと、ウィッグも外して──」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
──ほしいです、と言いよどむユーシェに、僕は人口頭皮を掻きながら弁解した。
[p]
[voice storage="data11/ボイス/v_yuu0867.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うーん、できればこのままがいいんだけど……実はこのウィッグ、けっこう固めてあってね。着けたり外したりは意外と手間なんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data11/ボイス/v_yuu0868.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「急いでたりして適当にピンで止めるだけのときもあるけど、そういう状態だと、外れやしないかって気が気じゃないんだよね」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data11/ボイス/v_yuu0869.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「夜遅くでも廊下で誰かと会う可能性はあるし、だから、ここに来るときでも当面はこの格好かな」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_sbj3148.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ほとぼりが冷めるまではって感じだね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
サーシャさんは元々性別を隠してないひとだから、僕の苦労を大変とも思わずにくすくす笑っていた。
[p]
[voice storage="data1/ボイス/v_sbj3149.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でも部屋へ戻らずまっすぐ来たにしては、少しここへ着くのが遅かったね、お嬢様がお待ちかねだったよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3960.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「別に待ちかねてなんていません。来てくれるとわかっているのだから、焦ったりはしません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_08.png"]
[voice storage="data11/ボイス/v_yuu0870.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめんね、ユーシェ。キッチンで果物と飲み物を用意してて」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3961.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わあ、ありがとう。サーシャ見て？　私の恋人は、こんなに優しくて気が利くひとです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_0_04.png"]
さすが欧米。自分の恋人に対して、謙遜やその手の感情は全くないらしい。わざわざ席を立って僕の手を握りに来てくれた。
[p]
[voice storage="data1/ボイス/v_sbj3150.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。遊星くんはよく出来た子です」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_sbj3151.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でもよく出来すぎて、うちのお嬢様が甘えてしまわないか心配だ……こうして彼の優しさにずるずると甘え、やがて堕落し、今はまだ保っていたスタイルもやがてはコエルシュール＝フトール＝ジャンメール……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
[voice storage="data1/ボイス/v_ufj3962.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「柿でも食べて黙るといいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_09.png"]
サーシャさんの口の中へオレンジ色の果実が突っこまれた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_08.png"]
[playse storage="data5/効果音/se008.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3152a.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「トレ美アン……！　このエキゾチックな味わい、まさにジャパニーズ・フルーツの代表格……！」
[p]
[image layer=1 page=fore storage="data9/立ち絵/サーシャ/sbj_s_1_0_15.png"]
[voice storage="data1/ボイス/v_ufj3963.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私のために遊星さんが剥いてきてくれたのですから、全部食べるんじゃないですよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
ユーシェは使用人に厳命しつつ椅子の上へ戻った。机の上にはデザイン画が十数枚ほど。
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
[layopt layer=2 page=fore visible=false]
今日はまた、夕食後の時間だけでよくこんなに描いたなあ……あ、授業の分も含まれてるのかな？
[p]
[voice storage="data1/ボイス/v_ufj3964.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「早速見ていただいていいです？　私はその間に次の一枚を描きすすめておきます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
[voice storage="data11/ボイス/v_yuu0871.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。今日はどんなデザインがあるのか、楽しませてもらうよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
僕は椅子を借りて、ユーシェのデザイン画を一枚ずつめくっていった。ユーシェはなんていうか、わかりやすいな……出来が悪いと思ったら最初の方に持ってくる。でも本当なら、少しでも出来が悪いと思ったときはひとの目に付かないところへ封印するだろうから、全てのデザインを見せるのは相当信頼してくれてる証拠だ。というわけで最後の一枚が本命……ん、これはいい……んじゃないかな？ルナ様の衣装と並んだときのことを考えてみる。あの衣装と並んだときに見劣りはしないんじゃないだろうか。後は縫製の方で頑張ればなんとか……ん？
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_03.png"]
わ。
[p]
[font size="36:72"]
[playse storage="data5/効果音/se309.ogg" channel="1" vol="200"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
ふと顔を上げたらユーシェが間近まで迫ってきていた。そして僕に気付かれたことを知ると、またすぐに席へ戻っていった。
[p]
[font size="24:24"]
その後はまた黙々と手を動かしはじめた。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data11/ボイス/v_yuu0872.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ。この最後のやつ、いいんじゃないかな」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3965.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいです。今回のデザインはどれも使いません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[faceimg file="ユルシュール/UFJ_F_5_1_01"]
[voice storage="data11/ボイス/v_yuu0873.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？　本当にいいと思うよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
僕は自分が認めた一枚を両手で持ちユーシェのもとへ歩みよった。
[p]
[voice storage="data11/ボイス/v_yuu0874.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ？　このデザインじゃ駄目かな？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3966.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「駄目です。使わないといいました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data11/ボイス/v_yuu0875.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ショー用のデザインを始めてから、その中でも一番じゃないかな」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
二度は言わないとばかりにユーシェは返事をしなかった。その表情は淡々としてるけど、眉間に僅かだけの溝ができている。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
ここしばらく、僕に対してのユーシェの態度は明るいものばかりだったから、こんな風に機嫌の悪くなったユーシェを見るのは久しぶりの気がした。
[p]
[voice storage="data11/ボイス/v_yuu0876.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、もしかして見た瞬間のリアクションが小さかったのかな。ごめん、どうしたらイメージ通りの衣装ができるか考えてたんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3967.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうじゃありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data11/ボイス/v_yuu0877.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあ一度打ちあわせだけでもしてみようよ。もしかしたら良くなる部分の提案ができるかもしれないし、そうすればもっといいデザインになるかも？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3968.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん。私は使わないと二度言いましたよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
あ……空気が良くないな。これ以上この衣装を勧めたら、ユーシェが爆発しそうだ。いまこの衣装の話はできなそうだから、機嫌が良くなるのを待って、頃合いを見て話すことにしよう。でも少しほっとした。ユーシェは恋愛の方で僕にだだ甘だけど、それがデザインにまで及ぶことがなくて良かった。ただ、うん。デザインに限らず、創作物に他人が言及することはとてもデリケートな問題だから、ユーシェの頭の中がデザイナー脳になってるとすれば、きっと今はとても危険な状態だ。
[p]
[voice storage="data11/ボイス/v_yuu0878.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあここまでの分は終わりにしよう。僕も今からデザインを始めるから、ユーシェの続きができたら教えて」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3969.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いま一枚できました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_01.png"]
[voice storage="data11/ボイス/v_yuu0879.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、じゃあ見せてもらうね。うん、これもいいと思う」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data11/ボイス/v_yuu0880.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
あ、機嫌悪そう。なんだか負の連鎖が続いてる予感。言葉で誉めても引いても駄目なのがひしひしと伝わってくる。それならいっそのこと全軍撤退しよう。
[p]
[voice storage="data11/ボイス/v_yuu0881.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……今日はやめておこうか。僕は部屋へ戻るから、明日また見に来てもいい？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3970.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ここに居てほしいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data11/ボイス/v_yuu0882.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3971.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まだ帰らないでいただきたいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data11/ボイス/v_yuu0883.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、それはもちろん……じゃあもう少し」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
浮かせた腰を再び椅子に落とす。うーん、ユーシェ的には僕に帰ってほしいのかと思ったけど、ひとの心を読むのは難しい。大人しく自分のデザイン画を描こうと思い、手の中にあったユーシェの作品を彼女に差しだした。
[p]
[voice storage="data11/ボイス/v_yuu0884.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これ、ありがとう。それと、もし僕の態度に悪いところがあったのならごめん」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
ユーシェは少し俯きがちに僕が差しだしたものを受けとった。だけど目は逸らしている。
[p]
[voice storage="data11/ボイス/v_yuu0885.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど充分にいいデザインだなと思ったんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
その言葉を口にした瞬間、ユーシェがその手を強く握りしめた。持っていたデザイン画がみしゃりと潰れる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[stopbgm]
[playse storage="data9/効果音/se620.ogg" channel="1"]
その目の端には涙が滲んでいた。
[p]
[voice storage="data1/ボイス/v_ufj3972.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「充分じゃ駄目です……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data11/ボイス/v_yuu0886.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3973.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「充分じゃ、駄目なんです……その程度なら、今までにだって何度もあったんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_ufj3974.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だけどそれで三度も及ばなかったんです。今回は『充分に』じゃいけないんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data11/ボイス/v_yuu0887.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そう……うん、今までがそうだったって言うなら、ユーシェの納得がいくまで描くべきだと思う」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
こくんとユーシェが頷いた。このメンタルの状態で続けられるかな？
[p]
[layopt layer=2 page=fore visible=false]
実際、なかなか手を動かそうとしない。僕の頭もとても創作ができる状態じゃないし……うーん。よし。それならいっそのこと、腹を割って話しあおう。
[p]
[voice storage="data11/ボイス/v_yuu0888.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ。デザインは明日以降にして、今日はもう諦めてもいい？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3975.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"]
[voice storage="data11/ボイス/v_yuu0889.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今後も今日と同じことが起こるなら、僕の意見の出し方をここで話しあっておくのも近道かなと思うんだ。僕の意見を大切だと思ってくれるならユーシェの気持ちを聞きたい」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3976.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「大切もなにもこの作品は、私と遊星さん二人のものです。お互いが認めたものでなければ舞台へ出す意味がありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data11/ボイス/v_yuu0890.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあ聞くけど、このデザイン画はどうして駄目だったの？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
僕は先に見せてもらった束の中から、一番良かったと思ったものを取りだした。
[p]
[voice storage="data11/ボイス/v_yuu0891.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「このデザインについては感想すら言えなかったから。『いいんじゃないかな』って言ったきりで」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
それの何が気に障ったのかはわからないけど、ユーシェには大切な理由があるはずなんだ。
[p]
[voice storage="data11/ボイス/v_yuu0892.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「一番最後に用意しておくくらいだから、僕が見るまで自信はあったんだよね？　どうしてそれが駄目になったのか聞きたい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
ユーシェはすぐには答えず悩むような仕草を見せた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
葛藤してる様子だ。もしかしたら彼女らしからぬ「言っていいものか」なんてことを考えてるのかもしれない。
[p]
[voice storage="data11/ボイス/v_yuu0893.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ。僕たちの為に、思うところがあるなら言ってほしい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
僕は重ねてお願いした。
[p]
[voice storage="data11/ボイス/v_yuu0894.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もしそこで僕が怒られても、今後、意見を言うときに遠慮したりしないから。ね？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3977.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だって！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
数度の懇願のあと、ユーシェはようやく僕にデザイナーとしての顔を見せてくれた。
[p]
[voice storage="data1/ボイス/v_ufj3978.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんの目です！」
[p]
[voice storage="data11/ボイス/v_yuu0895.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「目？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3979.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうです。以前に言ったでしょう？　私がルナとの決定的な差に気付いた理由のひとつは、その作品を見たときの教師の目だったと言いました」
[p]
[voice storage="data1/ボイス/v_ufj3980.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それ以来、私の作品を見たときに、相手の目がどのように反応するか確認してしまうようになったんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_01.png"]
[voice storage="data1/ボイス/v_ufj3981.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな自分が卑屈で、嫌だと思うのに……だけど何よりその反応を信じてしまう自分がいるんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data11/ボイス/v_yuu0896.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、わかった。じゃあ次も頑張ろう」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3982.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[stopbgm]
ユーシェの本音が聞けて良かった。言われてみれば、僕も皆に時間の心配をされて、急がなくちゃと考えてた。急いでも納得できるものじゃなければ意味がない。今回はそういう衣装だった。
[p]
[voice storage="data11/ボイス/v_yuu0897.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕には待ってることしかできないけど、ユーシェの次のデザインも楽しみにしてる」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3983.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それだけですか？　私の、その、卑屈な部分とか……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data11/ボイス/v_yuu0898.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「自分の作品を見たときの反応を気にするのなんて当たり前だよ。だけどそれでも自分を卑屈だと思うなら、僕にはもう話したからいいやって思えばいいんじゃないかな」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data11/ボイス/v_yuu0899.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今はいい作品を生みだすことを一番先に考えよう。それと大丈夫」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data11/ボイス/v_yuu0900.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いま聞いても僕は全然気にならなかった。ユーシェのことを変わらず好きだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3984.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「う……でもなんだか、私が慰めてもらってるような気になります」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_12.png"]
[voice storage="data11/ボイス/v_yuu0901.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それでユーシェが良いデザインを生みだせるなら、今はなんだって受けいれよう。大丈夫、何があってもお互いの気持ちは、きっと変わらないよ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_13.png"]
ユーシェは黙って僕の袖を握った。子どもみたいだ。その頭をよしよしと撫でる。これじゃ本当に兄妹みたいだな……。
[p]
[voice storage="data1/ボイス/v_sbj3153.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あらやだ」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_07"]
数秒ほどユーシェの頭を撫でて喋らずにいたら、部屋の中にいたサーシャさんが口に手を当てて驚いていた。
[p]
[voice storage="data1/ボイス/v_sbj3154.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「気付いたら柿を全部食べちゃった！　あらやだ！　あらやだ！」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_09"]
[voice storage="data1/ボイス/v_sbj3155.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ちょっと川崎市まで行って買ってこようかな。全部食べるなって言われたのに、このままじゃお美置きされちゃう！」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_05"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
サーシャさんは突然一人で話しはじめたと思ったら、外へ出てからドアに鍵を掛けて柿を買いに出かけてしまった。サーシャさんって、僕とユーシェに進展して欲しいと思ってるのかな。
[p]
[voice storage="data1/ボイス/v_ufj3985.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_5_1_11.png"]
[voice storage="data11/ボイス/v_yuu0902.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3986.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もう少し慰めてください……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_12.png"]
[voice storage="data11/ボイス/v_yuu0903.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。これでどう？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
言葉で慰めようにも、話したいことはもうほとんど言葉にしてしまったから、態度で示すことにしてユーシェを両腕で抱きしめた。
[p]
[voice storage="data1/ボイス/v_ufj3987.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっと……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_13.png"]
額と目蓋にキスをする。その涙の跡を舌を伸ばして舐めとった。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_16.png"]
[voice storage="data1/ボイス/v_ufj3988.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_13.png"]
[voice storage="data11/ボイス/v_yuu0904.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3989.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「苛立ったりしてごめんなさい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_13.png"]
[voice storage="data11/ボイス/v_yuu0905.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕の反応も悪かったから仕方ないよ。僕も自分のデザインに期待通りの反応が返ってこなかったときの寂しさっていうか、悔しさというか……何度もあったから」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data11/ボイス/v_yuu0906.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でも遠慮しないで欲しい。僕に気を使うより今は作品が大切だし」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3990.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう。本当にごめんなさい。でも……苛立ってはいても、遊星さんがいなくなったら気持ちがもっと悪い方へいってしまうとわかっていて……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_18.png"]
[voice storage="data1/ボイス/v_ufj3991.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だから引きとめてしまいました。デザインを描きおえたら、素直になって、たくさん謝って……遊星さんが許してくれるなら、たくさん甘えさせてもらおうと思ったんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_16.png"]
[voice storage="data11/ボイス/v_yuu0907.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いいよ。甘えて。ユーシェに甘えられるの好きだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3992.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあ……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_11.png"]
ユーシェは僕を見上げて、自分の頬を無防備に晒してみせた。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_11.png"]
[voice storage="data1/ボイス/v_ufj3993.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「キス……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_12.png"]
[voice storage="data11/ボイス/v_yuu0908.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_ufj3994.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「口にも」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_13.png"]
[voice storage="data11/ボイス/v_yuu0909.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「んっ」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_16.png"]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_yuu0910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェは本当にキスが好きだね」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3995.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。どんどん甘えたくなるんです。だからもっと下にも」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_13.png"]
[voice storage="data11/ボイス/v_yuu0911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、下？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
唇の下……というとここしか思いつかなくて、あごにキスをした。
[p]
[voice storage="data1/ボイス/v_ufj3996.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっと下へ」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_18.png"]
[voice storage="data11/ボイス/v_yuu0912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もっと下……？」
[p]
[faceimg file="朝日/ASA_F_5_0_19"]
乞われるがままに受けいれて、ユーシェの細い首筋に唇で触れた。
[p]
[voice storage="data1/ボイス/v_ufj3997.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はっ……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_16.png"]
ぶるりとユーシェが体を震わせる。漏れる吐息も体をよじるその仕草も、どちらも女性らしく官能的だ。
[p]
[voice storage="data1/ボイス/v_ufj3998.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっ……と下……ううん、そのあたりを……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_12.png"]
[voice storage="data11/ボイス/v_yuu0913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
[voice storage="data1/ボイス/v_ufj3999.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はッ……はっ、ふッ……は、ぁ、あっ……」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_16.png"]
[voice storage="data1/ボイス/v_ufj4000.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっ、と、して……ください……私、もう……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_13.png"]
ユーシェの手が僕の背中を握りしめた。もどかしげに指が動いている。
[p]
[voice storage="data1/ボイス/v_ufj4001.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_16.png"]
[voice storage="data1/ボイス/v_ufj4002.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_13.png"]
[voice storage="data11/ボイス/v_yuu0914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj4003.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっと慰めてくださいと言ったら……この気持ちを最後まで鎮めてくれますか？」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_1_13.png"]
[voice storage="data11/ボイス/v_yuu0915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。ユーシェに従う」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
姫君に仕える従者のように。僕は彼女への従属を申しでた。
[p]
[voice storage="data1/ボイス/v_ufj4004.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、遊星さんは[ruby text="ジェントルマン"]英国紳士[/ruby]なのに、リードはしてくれないんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_18.png"]
くすくすとユーシェが笑う。その冗談に軽いジョークで返してあげたかったけど、僕は神妙な面持ちで事実を告白した。
[p]
[voice storage="data11/ボイス/v_yuu0916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「実はぼんやりとした知識はあるんだけど、この先をどう進めればいいのか習ってなくて」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_ufj4005.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふうん？　遊星さんは家事でも服飾でも知識が豊富なのに、そういう一般的なことは知らないんですね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_12.png"]
ユーシェは意外そうに目をきょとんとさせた。男で知らないのってやっぱり特殊なのかな……。
[p]
[voice storage="data11/ボイス/v_yuu0917.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もしユーシェの理想と違ってたらごめん。これからはきちんと学んでおく」
[p]
[faceimg file="朝日/ASA_F_5_0_21"]
[voice storage="data1/ボイス/v_ufj4006.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、お気になさらずとも大丈夫です。そういうことでしたら、私が進めてあげます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_18.png"]
ユーシェは本当に積極的だった。よろしくお願いします。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg10d.png"]
[playse storage="data5/効果音/se1014.ogg" channel="1"]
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
[jump storage="scenario/本編/U10_01C.ks" target="*MAIN"]
