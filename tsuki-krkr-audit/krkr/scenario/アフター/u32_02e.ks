; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"恋をしましょう\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/U32_03A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
それから僕たちは、体力が尽きるまで抱きついて、ずっと転がっていた。一時間くらいはじゃれ合っていたと思う。だけどそもそも始まりが遅いのもあって、我に返ったときは相当遅い時間だった。そろそろ部屋へ帰ろう、と僕から声を掛けたものの、ユーシェはまだ甘えたいらしく、シーツを離そうとしなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[facehide]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36a.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data12/ボイス/v_ufj33375.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「やる気ー……」
[p]
[voice storage="data12/ボイス/v_ufj33376.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「出ませんわー……」元に戻っちゃった。僕と愛しあうまで、やる気と前向きさに満ちていたのに……どうしてこうなってしまったんだろう。
[p]
[voice storage="data13/ボイス/v_asa33363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「やる気出ないってデザインのことも？　それは困るなあ」
[p]
[voice storage="data12/ボイス/v_ufj33377.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ、想像力はむしろ活発に湧いています。部屋まで歩きたくないというだけです」
[p]
[voice storage="data13/ボイス/v_asa33364.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それも充分問題だよ」
[p]
[voice storage="data12/ボイス/v_ufj33378.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「仕方ないんです。あんなに激しく愛しあった後では、遊星さんといざ離れる時が来れば、やる気がなくなるのは当然のことです」
[p]
[voice storage="data13/ボイス/v_asa33365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはもう、今後愛しあうのはやめた方がいいと言ってるのと同じだよ？」
[p]
[voice storage="data12/ボイス/v_ufj33379.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「死んでしまいます……」ユーシェはさめざめと泣く振りをした。大げさではあるけど、ユーシェの言葉だと説得力があるから不思議だ。食料ではなく、心の飢え死にの場合は医学的な名称が存在するんだろうか。
[p]
[voice storage="data13/ボイス/v_asa33366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェのやる気が出るのなら、今は何度だってキスしてあげる」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36b.png"]
[voice storage="data12/ボイス/v_ufj33380.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「本当ですか？」まだ名前のない医学的な心の病はすぐに治った。「治療法：恋人のキス」。中々ロマンに溢れた病気だ。
[p]
[voice storage="data12/ボイス/v_ufj33381.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもそうなると、部屋まで付いてきてもらう必要があります。そうでないと、途中で力尽きて行き倒れてしまいます」
[p]
[voice storage="data13/ボイス/v_asa33367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「さ、桜屋敷の廊下でキスしたりはしないよ？　というよりできないよ」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36a.png"]
[voice storage="data12/ボイス/v_ufj33382.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それでは私にどうやって部屋まで戻れと言うんですか。朝になったら冷たくなっていますよ」無理難題にも程がある。今後、僕の部屋でユーシェと愛しあうのはやめよう。
[p]
[voice storage="data12/ボイス/v_ufj33383.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はあ。ただでさえ、一年半後に素晴らしい未来をぶら下げられているんです。そんな楽しみを卒業まで待たなくてはいけないこの胸の切なさで、毎秒毎分毎時間キスしたいほどです」
[p]
[voice storage="data13/ボイス/v_asa33368.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そうだよ。さっきも言ったけど、卒業したあとのことを考えれば、いつだって元気が出たりしない？」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36b.png"]
[voice storage="data12/ボイス/v_ufj33384.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ん……それは憧れるのですけど、まだ先のお話です。それと私は我慢ができない子なので、遊星さんと共に暮らせる日のことを考えると、居ても立ってもいられなくなってしまうんです」
[p]
[voice storage="data12/ボイス/v_ufj33385.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「同じ寝室を与えられれば、こうやって別れる瞬間のことを考えずに済みます。ああ。愛しのひとと同じベッドで眠り、明日の朝を共に迎えられるなんて素敵です」
[p]
[voice storage="data13/ボイス/v_asa33369.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど今日はここで寝たら駄目だよ？　疲れてるから、八千代さんよりも早く起きられる自信がないし、見つかったら言い訳が利かないよ」
[p]
[voice storage="data12/ボイス/v_ufj33386.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うう、瑞穂のことさえなければ、女性同士のカップルだと明かしてしまってもいいのに」
[p]
[voice storage="data13/ボイス/v_asa33370.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それを明かしたところで、同じ部屋で朝まで過ごしていい理由には全くならないかな」
[p]
[voice storage="data12/ボイス/v_ufj33387.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「となると、やはり卒業するまで待つしかありませんか」ユーシェは駄々を引っこめてくれた。これなら体力さえ回復すれば、部屋へ戻ろうとしてくれるだろう。だけど僕だって、ユーシェと同じ朝を迎えたいという気持ちはある。夏休みにスイスへ行った時も、ジャンメール家のお屋敷の中で別々に過ごしたから、次の冬休みまで我慢かな。
[p]
[voice storage="data12/ボイス/v_ufj33388.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも本当に楽しみです」
[p]
[voice storage="data13/ボイス/v_asa33371.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ん？」
[p]
[voice storage="data12/ボイス/v_ufj33389.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は祖父に甘えてばかりで、家族とはそれほど仲良くしているわけではありませんでした」
[p]
[voice storage="data13/ボイス/v_asa33372.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕が居た時は、ユーシェは家族と普通に話してたけどなあ。ご両親や兄弟の対応も普通だったよ」
[p]
[voice storage="data12/ボイス/v_ufj33390.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「別に仲が悪いわけではありません。仲良くもないだけです。だから家族だけの時は、あまり会話もしませんね」
[p]
[voice storage="data12/ボイス/v_ufj33391.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんは大蔵家の人間だから、全員が特に丁寧な対応をしただけです」
[p]
[voice storage="data13/ボイス/v_asa33373.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなものだよ。僕だって家族の中でも、妹のりそなとしか会話なんてしないよ」特殊な環境なのは、この際問題にしないとしても。
[p]
[voice storage="data12/ボイス/v_ufj33392.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はもっと明るい家がいいです。遊星さんとの家庭は、家族みんなが笑顔で会話する、温かい一家を築くつもりです」
[p]
[voice storage="data13/ボイス/v_asa33374.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「随分と先の話になりそうだね」
[p]
[voice storage="data12/ボイス/v_ufj33393.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですからその予行練習として、スイスでは私のお屋敷で仲良く暮らしましょう。毎日が楽しくなりそうです」
[p]
[voice storage="data13/ボイス/v_asa33375.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それなんだけど、ジャンメール家のお屋敷に住むのが前提なの？　スイスへ行くにしても、二人で暮らした方が何かと気兼ねしなくて済むと思うんだ」
[p]
[voice storage="data12/ボイス/v_ufj33394.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあ大学だったりお仕事だったり、進路にもよると思いますけど、お祖父様が遊星さんのことを相当気に入っているようですから、むしろ屋敷へ来いと言われるものだと思っていました」僕の何をそれほど気に入ったのだろう。と疑問が浮かんだけど、答えはわかりやすかった。人間の評価は、自分の親しい人からの伝聞に一番左右されやすい。つまりはお兄様とユーシェが、ジャンメール伯に僕の人間像を誉めちぎって伝えてくれたんだ。だとすれば、他の家族の目が最初は厳しいだろうけど、甘えてしまっていいのかな。本音を言えば「お爺ちゃん」なんて呼べるひとが自分の家族となるのは、とても憧れる。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36c.png"]
[voice storage="data12/ボイス/v_ufj33395.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん？」
[p]
[voice storage="data13/ボイス/v_asa33376.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、ごめん。話を聞いていたら、楽しみになってきたんだ」
[p]
[voice storage="data12/ボイス/v_ufj33396.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「楽しみ？　遊星さんが？　それなら明るい未来しかありません」
[p]
[voice storage="data13/ボイス/v_asa33377.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕もそう思う。だけどもっと未来を明るくするためには、ただご厄介になるんじゃなくて、立派なお土産をぶら下げて凱旋したいね」
[p]
[voice storage="data12/ボイス/v_ufj33397.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それはつまり――」
[p]
[voice storage="data13/ボイス/v_asa33378.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。他にも色々あるけど、今はまず目先のもの」フィリコレで最優秀賞を取ろう。そこまで言わなくても伝わっているだろうから、微笑みながら頷いた。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj36b.png"]
[voice storage="data12/ボイス/v_ufj33398.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかりました」そして明るい未来という目標が、彼女にとっては何よりも力となった。
[p]
[voice storage="data12/ボイス/v_ufj33399.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん、やる気が出てきました。明日からまた、フィリコレの衣装のデザインに励みます」
[p]
[voice storage="data12/ボイス/v_ufj33400.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だけど今日も、ぼんやりと考えたデザインに何かひとつだけ足りない要素があります」
[p]
[voice storage="data12/ボイス/v_ufj33401.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きっと、明るい未来を見ているだけでは駄目です。フィリコレで勝負をするには……私の最高のライバルであるあの子に勝つための大切な要素は、久しく遠ざかっていた、勝利の栄光を手にした喜びの記憶です」
[p]
[voice storage="data13/ボイス/v_asa33379.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。そのためにコンクールへ出場の準備もしてる。しばらくアトリエに篭って衣装を作るから、二週間後を楽しみにしていて」
[p]
[voice storage="data13/ボイス/v_asa33380.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「優勝なんて簡単なことじゃないはずだけど、ユーシェのデザインはとても素敵だったから、自信があるんだ」
[p]
[voice storage="data12/ボイス/v_ufj33402.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。自信過剰な遊星さんも素敵です」負けたらその時はその時で考えればいいや。一度勝利してるとは言え、あのルナ様に挑むんだ。その時々の全力で挑めることを重ねよう。
[p]
[cm]
[faceimg show="true"]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
話が終わったと思ったのか、ユーシェはベッドから起きあがり、髪を結びはじめた。
[p]
[voice storage="data12/ボイス/v_ufj33403.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「さ、それでは遊星さんにやる気も引きだしていただけましたし、後はシャワーを浴びて部屋で寝るだけです」
[p]
[layopt layer=2 page=fore visible=false]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data12/ボイス/v_ufj33404.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え、このあと私は一人で浴室まで行って、一人で部屋まで戻らなくてはいけないんですか？　えっ？」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data13/ボイス/v_asa33381.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お風呂場までは僕が送るよ。でも体力を使ったあとに、女装しなおすのはやっぱり面倒だね」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[voice storage="data12/ボイス/v_ufj33405.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ……私はいつも部屋の中から見送っていたのに、遊星さんはそんな苦労をしていたのですね……これからは場所も気を付けましょう」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
うん。だからお屋敷の中はやめよう。とは思うけど、代替案は特に思いつかなかった。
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
[jump storage="scenario/アフター/U32_03A.ks" target="*MAIN"]
