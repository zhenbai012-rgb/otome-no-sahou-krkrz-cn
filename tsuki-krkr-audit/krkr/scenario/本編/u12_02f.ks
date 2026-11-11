; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"神前にて\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.ResultStr[0] + "_skip"']
[jump storage="scenario/本編/U99_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg13d.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
僕たちは少し恥ずかしい経験をした後、疲れてはいたけど身なりだけは整えて二人で壁に寄りかかった。それから徐々に体を寄りそわせて座っていたら、明かりは自動的に消えてしまった。それでもまだ僕たちは教室にいた。見回りも来ないし、ここにいても警備員は来ない。屋敷へ戻れば何の気兼ねもなく一緒にいられるし、みんなも心配して待っている。それがわかっていても、腰を中々上げなかった。どうしてだろう。だるい、とか動きたくないわけじゃない。隣にユーシェがいる。これからもずっと側にいてくれるのに、どうしてここに……。
[p]
[voice storage="data11/ボイス/v_yuu1289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
[voice storage="data1/ボイス/v_ufj4324.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん？」
[p]
[voice storage="data11/ボイス/v_yuu1290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「思いあたったかも？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4325.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何をです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_07.png"]
[voice storage="data11/ボイス/v_yuu1291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この教室から動きたくない理由」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
ユーシェは僕の腕に頭を載せつつ、不思議そうに首を傾げた。何のことだと思っているんだろう。
[p]
[voice storage="data11/ボイス/v_yuu1292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェが今日、この学院で一つ目の願いを叶えて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4326.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。夢が叶いました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_00.png"]
[voice storage="data11/ボイス/v_yuu1293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「その嬉しさが残ってるから、今日っていう日が終わって欲しくない……」
[p]
[voice storage="data11/ボイス/v_yuu1294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ううん、ショー自体が僕の中ではまだ続いてるのかも。ずっとここにいれば、終わらないんじゃないかって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
その一日が終わって欲しくない感覚。無駄な抵抗だとわかっていても、それでも明日になるまでここにいたいのかもしれない。
[p]
[voice storage="data11/ボイス/v_yuu1295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今日という日が輝きすぎてたんだ、きっと。こんなに素敵な感動、今までにはなかったから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4327.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その気持ちは賛成できますし、今日という日が輝かしいのは確かですけど、一日が終わらなければいいというのは……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_03.png"]
[voice storage="data11/ボイス/v_yuu1296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「逃げ、かな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4328.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ、逃げでもないと思います。余韻に浸ること自体は誰でもありますし……こうして腕に抱きついているのも、遊星さんのぬくもりの余韻です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_02.png"]
ぎゅ、と抱きしめられた。というかさっきのことを思いださせられるとやや恥ずかしい。
[p]
[voice storage="data1/ボイス/v_ufj4329.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ただ、余韻に浸る前に、もう少し私との将来に期待して欲しいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
[voice storage="data11/ボイス/v_yuu1297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェとの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4330.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうです。私は今日だけでなく、これからいっそう輝くつもりです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_00.png"]
[voice storage="data1/ボイス/v_ufj4331.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今回以上に、苦しい思いも努力もするでしょうけど……遊星さんと共に困難を乗りこえ、励ましあえば、今日よりももっと輝かしい一日が過ごせると思います」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
[voice storage="data1/ボイス/v_ufj4332.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これからもっと舞台を大きくして……楽しみです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu1298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうだね、それは楽しみかも。その時もユーシェがモデルを務めるのかな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4333.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あれはもう、私がやる必要はないからしばらくいいです……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_18.png"]
本音を言えば、ユーシェが衣装を来て歩いてるところをもう一度見たいから、モデルを務めて欲しいけど、それは自分のデザインができたときにお願いしよう。
[p]
[voice storage="data11/ボイス/v_yuu1299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わかった。じゃあ名残惜しいけど、次に期待して今日は屋敷へ戻ろうか……あ、そうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4334.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうしました？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
[voice storage="data11/ボイス/v_yuu1300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「せっかくだから、ショーの締めに、ここで誓いを立てておこうと思って。これからもユーシェを支えることを約束する」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4335.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誓いって……どこでですか？」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「教壇を祭壇に見立てて」教室の前方。そこへ僕はユーシェと一緒に移動して、仮の祭壇を挟んで正面から向かいあった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj19a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data11/ボイス/v_yuu1302.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これでどう？　けっこう雰囲気出てない？」
[p]
[voice storage="data1/ボイス/v_ufj4336.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、なかなか雰囲気はいいですけど……でもこれって」結婚式ですよね？　と言いたげにユーシェは真面目な顔をした。もう少し軽いものだよ、という意味で微笑んでみせる。
[p]
[voice storage="data11/ボイス/v_yuu1303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大蔵遊星は、ユルシュール＝フルール＝ジャンメールが意地を張る時も、強がる時も」
[p]
[voice storage="data1/ボイス/v_ufj4337.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、おかしいです。普通の宣誓と違う気がします」
[p]
[voice storage="data11/ボイス/v_yuu1304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「泣いている時も、甘えてくる時も」
[p]
[voice storage="data1/ボイス/v_ufj4338.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「待ってほしいです、おかしいです。そんな言葉は普通宣誓にありません。もっと別の時はないんですか」
[p]
[voice storage="data11/ボイス/v_yuu1305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「不安になっている時も、もうなんか沈んじゃってどうしようもない時も」
[p]
[voice storage="data1/ボイス/v_ufj4339.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「酷いですあんまりです。あんまりそういう意地悪なことを言われると、もう一度甘えたくなるからやめてください」
[p]
[voice storage="data11/ボイス/v_yuu1306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「前を向いている時も、堂々と歩いている時も」
[p]
[voice storage="data11/ボイス/v_yuu1307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「夢に向かって歩いている時も、努力が実って誰からも認められた時も」
[p]
[voice storage="data11/ボイス/v_yuu1308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「誰よりも輝いている時も側で支えることを誓います」
[p]
[voice storage="data1/ボイス/v_ufj4340.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ん……お遊びでも嬉しいものですね。最後の方は胸がときめきました」ユーシェは頬を赤く染めながら、こほんと一度咳をした。
[p]
[voice storage="data1/ボイス/v_ufj4341.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それなら次は私から誓いを立てます。ユルシュール＝フルール＝ジャンメールは、大蔵遊星が私のことを愛してくれる時も、愛してたくて仕方ない時も、愛が溢れて仕方ない時も」
[p]
[voice storage="data11/ボイス/v_yuu1309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕もうユーシェのこと大好きなんだね」
[p]
[voice storage="data1/ボイス/v_ufj4342.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私を抱いてる時もキスしてる時も、今日みたいに激しいことをしてしまった時も」
[p]
[voice storage="data11/ボイス/v_yuu1310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん」
[p]
[voice storage="data1/ボイス/v_ufj4343.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あと私の手でかわいらしい声をあげてしまった時も」
[p]
[voice storage="data11/ボイス/v_yuu1311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめんなさい許してください」
[p]
[voice storage="data1/ボイス/v_ufj4344.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どんな時でも信じて頼ることを誓います」何故か僕の時は性的なネタが多かった気がする。ユーシェの中で僕は、そういうことが好きなイメージなんだろうか。
[p]
[voice storage="data11/ボイス/v_yuu1312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でもこれでなんとなく、僕たちのフィリコレが締まった気がする」これなら気持ちよく桜屋敷へ帰れる。だけど教壇から移動しようとしたら、ユーシェに袖を掴まれた。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_ufj4345.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「待ってほしいです。まだ一番大切なことを済ませていません」
[p]
[voice storage="data11/ボイス/v_yuu1313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「というと？」
[p]
[voice storage="data1/ボイス/v_ufj4346.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「指輪の交換です」
[p]
[voice storage="data11/ボイス/v_yuu1314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはごめん……用意してない」
[p]
[voice storage="data1/ボイス/v_ufj4347.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ……エーデルワイスを用意してくれた遊星さんだから、実はそこまで準備してるのかとちょっぴり期待してました」そこは少しがっかりだったらしい。ユーシェは残念そうな顔をした。
[p]
[voice storage="data1/ボイス/v_ufj4348.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、でもいいです。もうひとつの方は小道具などいりません」
[p]
[voice storage="data11/ボイス/v_yuu1315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「というと、ユーシェの好きなこと？」
[p]
[voice storage="data1/ボイス/v_ufj4349.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はいそうです。この儀式をフィリコレの締めにしましょう」ユーシェはもう照れもしなかった。そっと手を伸ばして僕との触れあいを求める。
[p]
[voice storage="data1/ボイス/v_ufj4350.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誓いのキスを」
[p]
[voice storage="data11/ボイス/v_yuu1316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj19b.png"]
彼女が一番輝いたその夜、僕たちは自分たちの祭壇で永遠の愛を誓いあった。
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
[jump storage="scenario/本編/U99_01A.ks" target="*MAIN"]
