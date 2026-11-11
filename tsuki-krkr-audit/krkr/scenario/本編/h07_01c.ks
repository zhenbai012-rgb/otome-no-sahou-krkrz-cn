; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"好きこそものの上手なれ\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H07_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg11b.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
それから僕は、瑞穂様の部屋で作業の手伝いをすることにした。
[p]
[voice storage="data11/ボイス/v_asa1430.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様、お茶をお持ちしました」
[p]
[faceimg file="朝日/ASA_F_2_0_07"]
居るだけでは落ち着かなくて、お世話をしたくなる……我ながら、メイドの心得が身体に染み付いてしまっていた。
[p]
[voice storage="data1/ボイス/v_miz0267.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。居てもらうだけで十分ありがたいのに、給仕まで……感謝してもし尽くせないわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa1431.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何かしていた方が落ち着くので、お気になさらないでください。私は課題を進めながら、側に控えさせていただきます」
[p]
[faceimg file="朝日/ASA_F_2_0_06"]
[voice storage="data1/ボイス/v_miz0268.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……本当に完璧ね、朝日は。アイドルはみんなの理想、優等生であるべき……というのは、私の単なる好みなんだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
僕を見る瑞穂様の目が、何だかうるうるしてくる……今までも仲良くしてきたけど、それ以上になりつつある。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_19.png"]
女の子同士でこれ以上仲良くなると、世間で言う百合になるんだろうか。いや、何を不純なことを考えてるんだ……良くない、そんな考えは。
[p]
[voice storage="data11/ボイス/v_asa1432.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それを言ったら、瑞穂様もそうですよ。お優しくて、成績も優秀で……武道まで修めておいでになる」
[p]
[faceimg file="朝日/ASA_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0269.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「家で言われるままにしていたら、自然にこうなってたのよ。習い事をさせてくれた両親に、感謝はしているけれど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_00.png"]
[voice storage="data1/ボイス/v_miz0270.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「生まれる家によって、必然的に求められるものがある。朝日もそうでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa1433.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。でも個人が努力をするかしないかは、その人次第です」
[p]
[faceimg file="朝日/ASA_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0271.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そうね。初めから諦めていたら始まらないもの……朝日、デザインを見てもらってもいい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[playse storage="data5/効果音/se_絵を描く音01.ogg" channel="2"]
瑞穂様は話しながら描き進めていた絵を、僕に見せてくれた。地の画力が凄く高い……色鉛筆で彩色しているけど、淡い塗り方が何とも雅だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_04.png"]
[playse storage="data5/効果音/se654.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz0272.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「パソコンで塗る環境もあるけど、私には紙に描いて塗るほうが合っているみたい。古い考えだと思う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1434.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、そんなことはないと思います。デジタルでもアナログでも、得意なやり方のほうが躍動感が出ますし」
[p]
[faceimg file="朝日/ASA_F_2_0_07"]
[voice storage="data11/ボイス/v_asa1435.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それに……常にアナログで描いていたら、サインを求められたりした時に困らずに済みますし」
[p]
[faceimg file="朝日/ASA_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0273.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「サイン……あ、あの。朝日は、私がデビュー出来ると思ってくれているの？　デザイナーとして」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_09.png"]
[voice storage="data11/ボイス/v_asa1436.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「当然です。皆さん、それだけの才能を持っていらっしゃいます」
[p]
[faceimg file="朝日/ASA_F_2_0_06"]
[voice storage="data11/ボイス/v_asa1437.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それに……瑞穂様は、お美しいですから。きっと、周りの人が放っておきません。自動的にスターになってしまいますよ」
[p]
[faceimg file="朝日/ASA_F_2_0_06"]
[voice storage="data1/ボイス/v_miz0274.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……わ、私は自分がアイドルになりたいわけじゃなくて。あなたが理想的だと言っているのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_19.png"]
というか、みんな揃って反則的に可愛いからな……美人すぎるデザイナーさん、と言われて然るべきだ。
[p]
[playse storage="data5/効果音/se_絵を描く音01.ogg" channel="2"]
[voice storage="data1/ボイス/v_miz0275.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「このデザインの服を、朝日に着てもらう……考えただけで胸がときめきます。だからこそ、ひとつも心残りは作りたくないんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_14.png"]
瑞穂様がずいっと絵を見せてくる。僕は私情を抜きにして、客観的にこのデザインを判断するべきだろう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_10.png"]
[playse storage="data5/効果音/se654.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa1438.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「和装をベースにしたアイドル衣装……華やかですね。でも……」
[p]
[faceimg file="朝日/ASA_F_2_0_07"]
[stopse channel="1"]
きもののコンクールでは瑞穂様の服は斬新に映るけれど、学園のショーでは状況は逆になる。他のグループのきらびやかなデザインの中で、和装がバリエーションの一つで終わってはいけない。強烈な印象を残さないと……。
[p]
[voice storage="data1/ボイス/v_miz0276.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日には清楚な服が似合うと思いますが、アイドルには躍動感も必要です。それを両立することが、ひとつのテーマになります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_10.png"]
[voice storage="data11/ボイス/v_asa1439.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「躍動感……瑞穂様は、歌って踊れるアイドルが好きなんですね」
[p]
[faceimg file="朝日/ASA_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0277.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もう一つ必要な要素は……天性の愛嬌って言うのかしら。人に愛されるには、ふとしたときの笑顔が自然である必要があります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_10.png"]
[voice storage="data11/ボイス/v_asa1440.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……私、それは苦手かもしれないです」
[p]
[faceimg file="朝日/ASA_F_2_0_05"]
もしかしたらこれで、僕をアイドル化する計画から逃れられるかな……と思ったけど。瑞穂様は笑顔を崩さない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_10.png"]
[voice storage="data1/ボイス/v_miz0278.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私と一緒にいるときの朝日の笑顔は、自然体で魅力的よ。心配はいらないわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1441.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……何がなんでも私にアイドル衣装を着せるつもりですね」
[p]
[faceimg file="朝日/ASA_F_2_0_30"]
[voice storage="data1/ボイス/v_miz0279.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ、そう考えただけで次々にアイデアが湧いてきて……もう一枚仕上がりそう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[playse storage="data5/効果音/se_絵を描く音01.ogg" channel="2"]
[voice storage="data11/ボイス/v_asa1442.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……もうですか？」話しながら、瑞穂様は絶え間なく手を動かしているけど……こんなに早いなんて。さっき見せてもらったものとも全然違う。
[p]
[playse storage="data5/効果音/se654.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz0280.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が来てくれてから、５枚仕上げているわ。ある程度納得いくものだけ見せようと思って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_00.png"]
[stopse channel="1"]
プレッシャーを与えないように、僕もじっと見てるわけじゃないけど……２枚どころか、５枚も。……そして、試行錯誤の中で徐々に洗練されていくのが分かる。このままいけば、瑞穂様はきっと……。
[p]
[voice storage="data11/ボイス/v_asa1443.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私は正直を言って、今のルナ様は、４人の中でも抜きん出ていると思っていました」
[p]
[faceimg file="朝日/ASA_F_2_0_03"]
[voice storage="data1/ボイス/v_miz0281.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……ルナはきっと、名のあるデザイナーになるでしょう。この学院の中でも、比肩する人はいません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_00.png"]
[voice storage="data1/ボイス/v_miz0282.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「けれど、そんな人と競争出来ることを嬉しく思うわ。久しぶりに、誰かに本気で負けたくないと思っているの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_04.png"]
[voice storage="data1/ボイス/v_miz0283.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナは親友ですが、今だけはライバルです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_00.png"]
[voice storage="data11/ボイス/v_asa1444.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。負けず嫌いであることが、デザイナーの素養のひとつだと思います」
[p]
[faceimg file="朝日/ASA_F_2_0_06"]
僕にはそういう要素が欠けている……彼女たちを見ていて、そういうことを思い知らされる。天才が身を削りあっているその場所に、僕も居場所を作ることができているのなら……羨むよりも、得るものの方が大きいと思える。
[p]
[voice storage="data1/ボイス/v_miz0284.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あと一枚書いたら、朝日の写真を撮らせてね。資料として、ある程度まとまった数が欲しいから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_04.png"]
[voice storage="data11/ボイス/v_asa1445.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい。私の写真で良かったら、何枚でも……」
[p]
[faceimg file="朝日/ASA_F_2_0_23"]
[voice storage="data1/ボイス/v_miz0285.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだ……若い人達のあいだではやりだという、きらびやかな写真を撮る機械を知ってる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_01.png"]
ゲームセンターとかに置いてあるやつのことか。僕も話に聞くだけで、実際に触ってみたことはなかった……りそなは女子校の友達と撮ったと言ってたかな。
[p]
[voice storage="data1/ボイス/v_miz0286.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「一度、お友達と一緒に撮ってみたかったんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_00.png"]
[voice storage="data11/ボイス/v_asa1446.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も興味はありますが、なかなか触れる機会がなくて……」
[p]
[faceimg file="朝日/ASA_F_2_0_02"]
[voice storage="data1/ボイス/v_miz0287.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かったら、私と一緒に撮りにいかない？　前に案内をしてもらったときに、幾つか見つけていたんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1447.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました。では、デザインを見せ合う日のあと、本格的に夏休みが始まってからにいたしますか？」
[p]
[faceimg file="朝日/ASA_F_2_0_00"]
[voice storage="data1/ボイス/v_miz0288.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……でも、ルナに悪いわね。朝日をそんなふうに連れ回してしまったら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_02.png"]
[voice storage="data11/ボイス/v_asa1448.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「夏休みの間に、お休みをもらう日もあると思いますから。その時に参りましょう」
[p]
[faceimg file="朝日/ASA_F_2_0_06"]
[voice storage="data1/ボイス/v_miz0289.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……今年の夏は、楽しみなことがいっぱいありそう。心置きなく羽根を伸ばせるようにしたいわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_04.png"]
瑞穂様は言って、静かに集中を始める。僕は彼女の集中を乱さないように心がけることにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
夕食を終えたあとは、ルナ様のお付きに戻る。ルナ様は流石で、僕がいないうちに凄い枚数のデザインを上げていた。
[p]
[voice storage="data1/ボイス/v_lun0755.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やたらと機嫌がいいな、朝日。どうした？　瑞穂がそれほど良くしてくれたのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1449.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……そんなに顔に出てますか？　私」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun0756.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なかなか分かりやすいぞ。懐柔されたとしてもすぐに暇をやるつもりはないがな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data11/ボイス/v_asa1450.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫です、私は卒業するまでルナ様のメイドですよ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_lun0757.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それも上から目線のようで何か腹立たしいな。わかった、ベッドに寝転べ。足を置く台にしてやる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1451.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「淑女の発想ではない気もしますが……かしこまりました」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_lun0758.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、素直が一番だ。変なところを見たら、女同士といえど不敬罪を適用するからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ベッドに寝そべると、ルナ様は僕の腰のあたりに細い脚を乗せてくる。足を高いところに置く体勢が楽なのかな……。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0759.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「座りっぱなしでいると肩だけでなく、足も固まってしまうからな……そう、この凹凸がいいんだ」
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1452.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、そんなふうになさらなくても。マッサージをいたしましょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0760.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「い、いや。君はやたらと上手いらしいからな……何か、主人としての尊厳を試されることになる気がする」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
ユルシュール様は喜んでくれたけど、ルナ様がマッサージで蕩けてるところは想像出来ないな……見てみたい、という悪戯心も沸くけど、その後が怖い。
[p]
[voice storage="data1/ボイス/v_lun0761.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はな、一人でも集中出来たぞ。私は君を適度に呼び出して、用件を申し付けるくらいが丁度いいのかもしれないな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data11/ボイス/v_asa1453.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ルナ様。お休みが取れましたら、夏休みのうちに一日ほど瑞穂様と外出してもよろしいでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_lun0762.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君らはやたらとウマが合うな……瑞穂も、何がそんなに気に入ったのやら」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[voice storage="data1/ボイス/v_lun0763.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあいいだろう、私もりそなを家に呼んで遊ぶつもりだからな。君がいると出来ないことも色々と……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa1454.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええっ……りそな様と、何をなさるおつもりなんですか？」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se136.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0764.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「か、勘違いするな。私にはそういう趣味はないし、りそなもそうだ。単にネットゲームを別の部屋でやる、そういうオフ会だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_19.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1455.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほっ……よかった。でも、ゲームはほどほどにお願いいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun0765.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしなんだ……その、番犬のような目は。りそなと君の関係を改めて知りたくなったな」
[p]
[layopt layer=2 page=fore visible=false]
実の兄です……というか、僕そんなすごい顔してたのか。りそなはブラコンだけど、僕もたいがいシスコンだからな。
[p]
[voice storage="data1/ボイス/v_lun0766.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さあ、洗いざらい吐け。私はそれを聞いたら寝るからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa1456.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、大蔵家に仕えていた私にとっては、りそな様がその……不純同性交遊をされているとなったら、見逃すわけにはまいりません」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_lun0767.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは誤解だったわけだが……君、普通に失礼だな。よし分かった、踏んでやろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1457.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「る、ルナ様……はしたないです。そんな格好で踏んだら、スカートの裾が……」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_lun0768.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君のような駄メイドに見られたところで大して痛手はない……ってなんだ君。今度は顔が真っ赤になったぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
ま、まずい……普通に男性として反応してしまった。ベッドの上でルナ様と一緒にいるのは、非常に危険だ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_15.png"]
[voice storage="data11/ボイス/v_asa1458.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そろそろお時間ですので、私はそろそろ……失礼いたしまーすっ！」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0769.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「あっ、こら……逃げるな！　いかなる命令を受けても逃げることはするなと、八千代に教わらなかったのかっ！」
[p]
[layopt layer=2 page=fore visible=false]
[stopse channel="1"]
そう言われてもなお、僕は逃げの一手しかなかった……気がついたら鼻血が出てしまっていたから。
[p]
[playse storage="data5/効果音/se708.ogg" channel="1"]
僕の正体は簡単にばれてしまいかねないんだってこと、忘れちゃいけない。とりあえず氷水で鼻を冷やそう……出来ればついでに頭も。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H07_02A.ks" target="*MAIN"]
