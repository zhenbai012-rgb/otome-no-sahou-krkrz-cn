; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"負けられない戦いが、そこにはある\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U07_03B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
ん……。ノックの音……まだ騒々しくはないけど、徐々に音が大きくなり、叩く間隔が小さくなってきてる。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
ということは、起きてるか確かめてるんじゃなくて、僕を起こそうとしてる……僕を起こそうとする人なんて……。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1" loop="2"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
八千代さんっ！？
[p]
[font size="29:29"]
[playse storage="data5/効果音/se207.ogg" channel="2"]
眠気と布団がふっ飛んだ。八千代さんが来たってことはいま何時！？　もしかしてヤバい！？
[p]
[font size="24:24"]
と思って手にした時計が示す時刻は６時１２分。起きようと思っていたのは７時。そういえば今の僕は、家事をお休みさせてもらっているんだった。きのう寝る前に見た時間は３時５６分。もう少し寝たいかも……と思いはするけど、焦ったせいで完全に目が覚めてしまったし、ドアの前では誰かが僕を起こそうとしてる。
[p]
[voice storage="data11/ボイス/v_asa3669.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いまドアを開きますので、少々お待ちください」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_01"]
ウィッグと下着をつけて支度をする。なんだか、これに慣れちゃってる自分も嫌だなあ。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3670.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お待たせいたしました。まだ寝ていたもので、大変失礼いたしました」
[p]
[faceimg file="朝日/ASA_F_4_0_09"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data1/ボイス/v_ufj3591.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日と別れたのが二時間前なのですから、まだ寝ていて当然ですわ」
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data11/ボイス/v_asa3671.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ユルシュール様？　おはようございます」
[p]
[faceimg file="朝日/ASA_F_4_0_16"]
寝起きの僕に対して、既に完璧なまでの身支度を整えているユルシュール様。一体いつ寝て、いつ起きたんだろう。そしてその美肌の秘密はなんだろう。
[p]
[voice storage="data11/ボイス/v_asa3672.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ。お、お客様の前で寝起きの顔を……申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_4_0_15"]
[voice storage="data1/ボイス/v_ufj3592.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私と二人きりなら気を使わなくても良いですわよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_02.png"]
ユルシュール様はずんと部屋へ入ってきたかと思うと、僕と正面で向かいあって、後ろを見ないままドアを閉めた。
[p]
[voice storage="data1/ボイス/v_ufj3593.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それにしても……今まできちんと見たことがありませんでしたけど、朝日の部屋は狭いですわね。元々住んでいた部屋は、この何倍もあったのですわよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa3673.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。でも、無理を言ってここへ住まわせていただいているのですから、今の部屋に不満を感じたことはありません」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3594.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「服飾に対して健気ですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_08.png"]
本棚に並ぶ背表紙を幾つか抜きだして読んでみたり、部屋の中をきょろきょろと見回してみたり、ユルシュール様は僕の部屋に興味を持ったみたいだった。その視線の先がある箇所で留まった。慌てて着替えたせいで気付かなかったらしく、閉じた引き出しから女性ものの下着がはみ出ていた。
[p]
[voice storage="data11/ボイス/v_asa3674.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うわあぁあぁあ」
[p]
[faceimg file="朝日/ASA_F_4_0_33"]
慌てて開いて、しまって、閉じる。これだけ恥ずかしい思いをしたのは久しぶりだ。性別がバレた時よりも恥ずかしい。そんな僕の様子を気味悪がったりせずに、ユルシュール様はころころと笑って眺めてくれていた。
[p]
[voice storage="data1/ボイス/v_ufj3595.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はサーシャと共に暮らしているのですから、その程度のことは慣れていますわよ？　二人で下着を買いに行くこともありますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa3675.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうですか。ありがとうございます。あの、色々と救われました」
[p]
[faceimg file="朝日/ASA_F_4_0_23"]
これが湊だったら、さすがに顔を引きつらせていると思う。ユルシュール様の付き人がサーシャさんで本当に良かった。
[p]
[voice storage="data1/ボイス/v_ufj3596.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「慌てる朝日は見ていて楽しいですの。オホホホ、可愛らしいですわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa3676.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「男性として、可愛らしいと言われるのは少し……抵抗があります。特にこの姿だと」
[p]
[faceimg file="朝日/ASA_F_4_0_04"]
[voice storage="data1/ボイス/v_ufj3597.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この屋敷内では朝日として扱って欲しいと言ったのは貴方ですわよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa3677.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。受けいれます。お誉めいただき、ありがとうございます」
[p]
[faceimg file="朝日/ASA_F_4_0_03"]
とても恥ずかしいですが。しょんぼりする僕を見て、ユルシュール様はまだにこにこと笑っていた。というかユルシュール様、すごく機嫌が良いみたいだな……。
[p]
[voice storage="data11/ボイス/v_asa3678.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでご用件はどのようなものでしょう？」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3598.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、そうでしたわ。今から学校へ行くので、朝日を誘いに来たのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa3679.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は」
[p]
[faceimg file="朝日/ASA_F_4_0_05"]
学校へ行くのになぜ僕を？　と思って、きっと表情にも出たのだけど、ユルシュール様は気付かなかった。ええと、どうしよう。やんわりと断りたいけど、当然付いてくるものだと思ってるっぽいから、はっきり言った方がいいのかも。
[p]
[voice storage="data11/ボイス/v_asa3680.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、使用人の僕が、ルナ様を残して家を出るわけにはいきません」
[p]
[faceimg file="朝日/ASA_F_4_0_04"]
[voice storage="data1/ボイス/v_ufj3599.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、今回は使用人の立場を忘れて、対等な立場でデザインをしても許されているのですわよね？　それなら先に出ようと文句はないはずですわ」
[p]
[voice storage="data11/ボイス/v_asa3681.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはデザインについてと、その作業をする環境についてのみ許されていることです。私生活の部分でルナ様を無視することはできません」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3600.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私が一緒に来てと言っているのですわ。なにか問題ありますの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data11/ボイス/v_asa3682.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。僕はルナ様の付き人なので」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"]
[faceimg file="朝日/ASA_F_4_0_01"]
それまで機嫌の良かったユルシュール様の顔にムッとしたものが加わった。さもありなん。
[p]
[voice storage="data1/ボイス/v_ufj3601.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうせルナは、北斗の車で行くのでしょう？　朝日は関係ありませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa3683.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、許可もなく勝手に行動するわけにはいきません。ルナ様に、他のお嬢様と同行するため、別行動をしたいと申しでるわけにもいきません」
[p]
[faceimg file="朝日/ASA_F_4_0_04"]
[voice storage="data1/ボイス/v_ufj3602.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナに対して忠実ですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
いよいよ機嫌が悪くなってきた。きちんと理由を言えば、普段はこんな我儘を言う人じゃないんだけどな。
[p]
[voice storage="data11/ボイス/v_asa3684.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、気になっていたのですが、どうしてこんなに朝早く出るのでしょう。皆様はこれから朝食をとり、それから出かけると思います。一緒に出かけるのではいけないのですか？」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_12.png"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」あれ？てっきり怒ってるのかと思いきや、ユルシュール様の頬に僅かな赤みが加わった。
[p]
[voice storage="data1/ボイス/v_ufj3603.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日にだから話しますわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_12.png"]
[voice storage="data11/ボイス/v_asa3685.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3604.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊や瑞穂には申し訳ありませんけど、私はルナだけを見て、あの子と真剣に勝負をするつもりでいますのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_ufj3605.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「勝負の場へ着くまで、ルナと仲良く会話なんてできませんわ。そんな緊張している顔をあの子に見られたくありませんもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
あ、なるほど。この人はルナ様に対して、いつでも余裕を見せていなくてはいけないんだった。
[p]
[voice storage="data11/ボイス/v_asa3686.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それなら僕に気を使わず、向かっていただいても構いません」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3606.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもせっかく朝日と二人でデザイン画を描きあげたのですわ。勝負の場にも二人で挑みたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
[voice storage="data1/ボイス/v_ufj3607.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日と、一緒にいたいのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_12.png"]
ユルシュール様……アドバイスにもならない感想を述べていただけの僕を、そこまで評価してくれていたのですね。
[p]
[voice storage="data11/ボイス/v_asa3687.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもごめんなさいやっぱりルナ様に怒られるので無理です」
[p]
[faceimg file="朝日/ASA_F_4_0_03"]
深々と頭を下げたら、途端にユルシュール様が耳まで顔を真っ赤にした。これは照れてるんじゃなくて、うん、怒ってるだけだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"]
[voice storage="data1/ボイス/v_ufj3608.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……」
[p]
[voice storage="data11/ボイス/v_asa3688.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_4_0_01"]
[voice storage="data1/ボイス/v_ufj3609.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「将来、貴方が私に仕えることになった時、今日のことはしっかりとお仕置きしますから、楽しみにしているといいですわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_15.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"]
ですから将来まで使用人を続けるつもりはないんです。
[p]
[position layer=1 page=fore left=190 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_15.png" opacity=00]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se235a.ogg" channel="1"]
なんてことを言える空気でもなく、プライドの高いお嬢様はドアを閉じて怒ったまま出ていってしまった。ごめんなさい、ユルシュール様。
[p]
[stopbgm]
はあ、緊張してるはずなのに、悪いことしたなあ……でもユルシュール様と話していたから、そろそろ僕もルナ様を起こしに行かないと。そんなわけで仕度を始めようと部屋の中を振りかえった瞬間だった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg02a.png"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_12.png" opacity=$FF]
何故か僕の部屋の窓の外でユルシュール様が立っていた。
[p]
[voice storage="data11/ボイス/v_asa3689.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、ユルシュール様……何故そこに？　というかこの短時間で、一度お屋敷を出て、窓の外まで回りこんだのですか？」
[p]
[faceimg file="朝日/ASA_F_4_0_15"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_ufj3610.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「さ、さっきはああ言ってしまいましたけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_13.png"]
僕の質問には答えず、ユルシュール様の方は小さく震えていた。
[p]
[voice storage="data1/ボイス/v_ufj3611.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日には感謝していますわ。ルナと顔を合わせられないことも本当ですけど、それとは別に、朝日には外で朝食をごちそうして、教室でお礼を言うつもりだったんですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_16.png"]
[voice storage="data1/ボイス/v_ufj3612.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「怒ったりして申し訳ありませんわ。そ、それではいってきますわっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_19.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[layopt layer=1 page=fore visible=false]
そこまで一気に喋ると、両側で髪を結わえた金の髪は窓の前から駆けさってしまった。一言を挟む余地もなかった。一緒に行けなくて本当にごめんなさい、ユルシュール様……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_01.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[position layer=6 page=fore left=140 top=0]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3329.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェは？」
[p]
[voice storage="data1/ボイス/v_lun4981.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学校へ向かったらしい。朝早くに、制服を着て出かけるところをうちのメイドが見かけたとのことだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3330.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どうして一人で？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun4982.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは知らない。まあ大方、今日がデザインを決める日だから、私たちとの馴れ合いを好まなかったんだろう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
はい。その通りです。
[p]
[voice storage="data1/ボイス/v_miz3331.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェが余裕を見せないなんて珍しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_03.png"]
[voice storage="data1/ボイス/v_lun4983.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それだけ今回は真剣なんだろう。私はユーシェのそういう真面目なところが好きだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
今日もルナ様はナチュラルに上から目線だった。まるで緊張していない手つきで、食後の紅茶を口へ運ぶ。
[p]
[voice storage="data1/ボイス/v_lun4984.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、ただユーシェを見掛けたという使用人が気になることを言っていたな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_lun4985.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェは泣いてるのか怒ってるのか微妙な表情で顔を赤くし、肩を怒らせながら早足で歩いていったらしい。付いていくサーシャが大変そうだったと言っていた」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
それは……僕を連れて三人で行く気満々だったのですね。ユルシュール様、本当に申し訳ありません。
[p]
[voice storage="data1/ボイス/v_lun4986.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はユーシェの態度に心当たりはあるのか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa3690.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ないでちゅよ！？」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data1/ボイス/v_lun4987.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、ああそうか……考え事でもしていたのか？　突然話を振って悪かった」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_07.png"]
ルナ様を超えるために、二人で努力をしてました。とは言えなかった。ユルシュール様はがんばってる自分を見せたくないみたいだし。
[p]
[voice storage="data1/ボイス/v_lun4988.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういえば、朝日も気合いが入っていた割には余裕があるな。ショーの衣装のデザインを決めるから、もう少し暴走気味な朝日を期待していたんだが」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3691.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はいそれは……なんとか、納得いくものができました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
ユルシュール様の作品が。自分の作品ではないです。
[p]
[voice storage="data1/ボイス/v_miz3332.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「納得いくものができた？　わあ、それは楽しみ。朝日の描いたデザインを早く見てみたい」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa3692.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　あ、いや、私のデザインはそれほど期待するものでもないと言いますか。あ、あ、でも納得はいっているので努力はしたと言いますか」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun4989.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自信あるのかないのかどっちなんだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa3693.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ある……はずです」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun4990.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「既に自信なさそうなんだが……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
でもユルシュール様のデザインには自信があります。それはもう、本当に。それだけに、ルナ様への罪悪感が割とある。
[p]
[image layer=6 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
裏切っているわけではないし、本人が「デザイナーとして立候補するからには、私がいるからと言って遠慮をするな。妙な気の使い方をしたら蒸し焼き」と言っていた。僕は蒸し焼きにされるのは嫌だ。だからと言って「ルナ様に勝つため、ユルシュール様に協力しました」なんてことは口にできるはずもないので、お詫びの印として腕に縒りをかけてデザートを用意した。
[p]
[voice storage="data11/ボイス/v_asa3694.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サクランボのゼリーをご用意しました。朝のデザートにいかがでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_lun4991.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、私だけにか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[voice storage="data1/ボイス/v_miz3333.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わ、すごくおいしそう。私も少しもらってもいい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4992.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「駄目だ。私はサクランボが大好きなんだ。朝日、随分気が利くな。どうしたんだ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_07.png"]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa3695.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様への愛情を込めてみました。自信作です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_03.png"]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun4993.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「顔がつやっつやしてるな。そうなんだ、朝日が自信あるときはそんな表情だ。デザートのときはこの表情と考えれば、デザインの方には自信がないのか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa3696.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ある……はずです」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun4994.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「煮えきらないな……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
二人で納得できるものを作りあげたんだ。あれが採用されれば、努力次第でルナ様のようにデザインができるという希望が生まれる。自信を持っていこう。うん。
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3613.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あっ」
[p]
[voice storage="data1/ボイス/v_ufj3614.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「皆さん、ようやく来ましたのね。オホホホ、早くこのデザインを見せてさしあげたいと楽しみに待っていましたのよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
ユルシュール様は、一足先に待っていた教室でデザイン画を描いていたみたいだ。普段通りに見えないこともないけど、その態度に緊張の一端が覗いている気がするのは、僕が彼女の内側を聞いてしまっているせいなのかな。
[p]
[voice storage="data1/ボイス/v_lun4995.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなに自信作ができたのか。それは楽しみだな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
対して、天然で緊張感が全くないルナ様。恐れながら、もう少し固くなっていただいてもいいです。
[p]
[position layer=4 page=fore left=890 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[voice storage="data1/ボイス/v_lun4996.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではさっそく始めよう。待ちくたびれていたようだし、ユーシェのデザインから見ようか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_ufj3615.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「望むところですわ。では私からはこれを」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_lun4997.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[cm]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut021.png"]
紅い瞳が見開かれた。
[p]
[layopt layer=12 page=fore visible=false]
最初の一枚目に目を落としたときは、反応もさほどではなかった。想定の範囲内。ユーシェがこの程度には出来るやつなのは知っている。そんな冷静な表情だった。しかし二枚目、三枚目へと視線が移ったとき、ルナ様は偽らず感嘆を漏らした。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun4998.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これは、素晴らしいな。テーマは花と湖、ユーシェの故郷ジュネーヴか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
三枚のデザイン画を並べ、一つの作品群として少し離れた位置から俯瞰している。
[p]
[voice storage="data1/ボイス/v_ufj3616.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その通りですわ。説明もなしによくわかりましたわね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3697.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、随分と驚かれているようですね」
[p]
[voice storage="data1/ボイス/v_lun4999.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それだけよくできている。このデザイン画の中に、ユーシェの思うジュネーヴがよく表現されていて、衣装の中にドラマがある。エレガントの一言に尽きるな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
そうは言うルナ様だけど、たった三枚の作品群から、しかも一瞥した瞬間に、デザイナーの秘めた[ruby text="テーマ"]主題[/ruby]を見抜いたルナ様の服飾的審美眼も流石だと思う。
[p]
[voice storage="data1/ボイス/v_ufj3617.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、随分と批評家然としたことを仰りますわね。デザインを語るなら、私に実力で勝ってからにしていただきたいですわ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_lun5000.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん。そうか、すまない。感想を述べただけのつもりだったんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
ルナ様がユルシュール様に対して素直だ。それだけこのデザインを認めたということなんだと思う。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
続いて湊、瑞穂様がデザインを見せたものの、ルナ様が褒めたこともあって僕たちの作品の印象は強かった。どうしても「いいね」「よくできてる」の感想に留まっている。もちろん、僕の作品も。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[position layer=1 page=fore left=140 top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_01.png"]
[position layer=2 page=fore left=465 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[position layer=3 page=fore left=815 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_01.png"]
[position layer=4 page=fore left=1140 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data1/ボイス/v_lun5001.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「最後は私か……今回はクワルツ賞と違い、学校のコンテストだということを考慮したんだ。前衛的だったり個性を主張し過ぎるよりも、観客に受けいれられやすい土壌で自分を出すことに意識を向けてみた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun5002.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日がいれば、型紙や縫製にも期待できるだろう。教員からも評価されやすいよう、基礎的な部分を踏まえつつ、ちょっとした応用が目に付くような作品を心掛けた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut019.png"]
ん、これは……さすがというか。
[p]
[layopt layer=12 page=fore visible=false]
ルナ様のデザイン画には華がある。それは彼女の描く生の線に不思議な魅力が備わっているのもあるし、何百枚の中の一枚のはずなのに安定感がある。ユルシュール様もすぐに惹きこまれたみたいで、ぐっと息を呑みこんだ。でもすぐに持ちなおして、微笑みを浮かべてみせる。
[p]
[layopt layer=12 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data1/ボイス/v_ufj3618.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、さすがは私のライバルですわ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_lun5003.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。では投票しようか。従者はそれぞれ主人に入れるだろうから、デザインを出したこの五人で意見を出しあおう。遠慮は厳禁だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
[voice storage="data1/ボイス/v_lun5004.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「我が強いと思われようと、私は自分の作品に自信がある。だから私の衣装に票を入れる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
決定するための方法はシンプルながら多数決。一番言い訳を許されないやり方ではあるけど、一番結果がわかりやすく、各人の意思もはっきり見える。ショーでも審査員と観客の投票で優勝が決まるから、これが一番の決定方だと思う。そして明らかに優れているルナ様とユルシュール様のデザイン画。この二つに関しては、個人の好み次第で票が分かれると思う。好みで言えば、僕はどうしても思い入れの強いユルシュール様のデザインに気持ちが向いてしまう。きっと彼女も自分の作品に票を入れるだろうから、湊か瑞穂様次第で――
[p]
[voice storage="data1/ボイス/v_lun5005.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なかなか意見が出ないな。湊はどうだ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_min3377.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うーん、このレベルの作品に私の意見を混ぜていいものかわからないけど、ぱっと見で受けた印象でそのまま選ぶならルナかな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_02.png"]
えっ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
僕よりも先に湊が票を入れた。ルナ様本人の票と合わせて、これで二票目だ。数の有利はなくなった。
[p]
[voice storage="data1/ボイス/v_miz3334.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も、ルナのものに入れます。本当に、個人的な好みなんですけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_03.png"]
[stopbgm]
あ……。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
もしかしたらユルシュール様のものが選ばれるかもしれないと思っていた微かな興奮は、僕の想像より遥かに呆気無く消えさった。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
せめて、もっと躊躇ったり、選ぶのに時間が掛かったりすると思ってた。そんな、わかりやすいほどの差はなかったはずだ。ユルシュール様の顔が見られない。いま目を向けたら、まるで二人が協力し合っていたとバレてしまうみたいで。だからいま僕は普段通りでいなくちゃいけない。ルナ様の衣装で決定した時、僕ならなんて言うだろう？　「おめでとうございますルナ様」？　「それでは皆で力を合わせて製作を頑張りましょう」？どちらにしても、これ以上は多数決を続ける意味がない。誰かがユルシュール様の投票を促す前に、ここで決議を終わらせよう。
[p]
[voice storage="data11/ボイス/v_asa3698.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[playse storage="data5/効果音/se224.ogg" channel="1" vol="200"]
[voice storage="data1/ボイス/v_lun5006.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa3699.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[playse storage="data5/効果音/se224.ogg" channel="1" loop="2"]
あれ？　なんだか悔しさが湧いてきた。
[p]
[voice storage="data11/ボイス/v_asa3700.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様のデザインに票を入れます」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
どうして。発言の意図を自分に問いただしたかったけど、その時点で、一度出た言葉は引っこみがつかないこともわかっていた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]
心臓がばくばく言ってる。ああそうだ。すぐにわかった。僕は、ユルシュール様のデザインに、どうしても一票を入れたかった。だけどその後に、残酷な質問が待っていることもわかっていたから抑えようとしたのに。言葉を発した瞬間にルナ様から声を掛けられて、何を発言していいかの取捨選択が咄嗟だったから誤ってしまった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_07.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
彼女のことを考えずに、自分の言いたいことを口にしてすっきりしてしまった。避けるべきだった質問がルナ様の口から発せられる。
[p]
[voice storage="data1/ボイス/v_lun5007.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はこう言ってるが、ユーシェはどう思う？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
もう結果の決まった票決に対して、ユルシュール様は自らの口で決着をつけなければならない。
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[voice storage="data1/ボイス/v_ufj3619.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナのものを選びますわ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
そしてその真意はともかく、ユルシュール様はチームの和が乱れない最良の答えを口にした。
[p]
[voice storage="data1/ボイス/v_lun5008.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、ありがとう。光栄に思う。多数決が済んだ以上、朝日にも納得をして参加をしてもらいたいんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[voice storage="data11/ボイス/v_asa3701.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……それは、もちろんです。全力を尽くします。自分の意見が通らなかったからと言って、不貞腐れるような真似はいたしません」
[p]
[faceimg file="朝日/ASA_F_1_0_11"]
[voice storage="data1/ボイス/v_lun5009.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では心を入れかえて、気持ちよく製作をして欲しい。朝日は型紙製作、縫製と実作業面で中心になってもらう。製作期間中はチームのために尽くして欲しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa3702.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_1_0_13"]
[voice storage="data1/ボイス/v_min3378.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「っしゃ、頑張ろう！　私はできること少ないけど、なんかこう色々丁寧にやるよ！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_miz3335.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も朝日に色々と学ばせてもらうつもりで参加してみる。それと、手縫いには自信があるから任せて。よろしくね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa3703.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。よろしくお願いします」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
湊や瑞穂様から声を掛けてもらったけど、申し訳ないことに半分程度しか頭へ入ってこなかった。だってユルシュール様が気になって仕方なかったんだ。だけど彼女はルナ様へ票を入れた時から黙りこんでいて、最後まで僕と目を合わせてくれなかった。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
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
[jump storage="scenario/本編/U07_03B.ks" target="*MAIN"]
