; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"トップ・オブ・メイド\"|\"１２月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y12_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_12月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
僕らがメイド喫茶に勤務し始めて、２週間が過ぎた。勤務先には電車で移動する必要があるけれど、時間的には大学の学食や、工場に通うのと大差はなかった。僕はメイド服を着ると、水を得た魚みたいに身体が動いてしまって……すぐに仕事に慣れ、新しい職場に馴染むことができていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
休みの日は湊と合わせてもらうことが出来た。６日勤務で１日休みなら、メイド喫茶の休日と被る……シフトも同じ時間で大丈夫だった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg21a.png"]
メイド喫茶にはじゃんけんだとか、オムライスに絵を描くとか、コーヒーを目の前で入れるというサービスがある。人気のあるメイドさんは、そういう時によく指名される。その指名回数が貼りだされて、下位の人は発破をかけられたりする。僕の順位はというと……。
[p]
[voice storage="data1/ボイス/v_min6978.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちくしょー、またしてもトップをゆうちょに取られた……私、また三位だよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_05.png"]
[voice storage="data1/ボイス/v_min6979.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「元トップの嬉野さんが、『小倉さんには負けたわ』って言ってたよ。すっごいいい顔してたよ」」
[p]
[voice storage="data14/ボイス/v_yuu1625.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「嬉野さんの接客技術は凄いと思うんだけど……どうして僕が一位なんだろうね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_min6980.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわっ、天然だ。天然で一位を取ったことをアピールしてる……トップの余裕を感じるよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_08.png"]
[voice storage="data14/ボイス/v_yuu1626.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ご、ごめん……本当に不思議だっただけなんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[voice storage="data1/ボイス/v_min6981.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「女として自信なくすなー。ゆうちょは指名されすぎて、最近疲れてすぐ寝ちゃうし。ふんだりけったりだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_09.png"]
そうは言っても、ほぼ毎日仲良くしてるんだけど……前は二時間とか平気でエッチしていたけど、最近は自重気味になったというだけだ。しかし湊は拗ねてしまったみたいで、体操座りで向こうを向いてしまった……何ともせつない。
[p]
[voice storage="data14/ボイス/v_yuu1627.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今日はお休みだから、元気だよ。しばらく出来なかった分、いっぱい頑張るから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data14/ボイス/v_yuu1628.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊の食べたいものを作るし、何でもするよ。だからこっちを向いて」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
必死にお願いしてみると、湊のリボンが反応するみたいにぴくぴく動く……そして。
[p]
[voice storage="data1/ボイス/v_min6982.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……なんてね。ゆうちょに負けるなら全然気にしないよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
振り返った湊は、そのまま僕の膝の上に身体を預けるようにして甘えてくる……まるで大きなネコみたいだ。
[p]
[voice storage="data1/ボイス/v_min6983.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド喫茶って、来るお客さんの目がきらきらしてるよね。男の人だけじゃなくて、女の子同士のお客さんとかも来るし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data14/ボイス/v_yuu1629.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……そうだね。想像してたのとはちょっと違ってた」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
あまりに出来すぎた話で、最初は身構えていたけど……仕事を始めて一時間で、僕の心配は消えていた。
[p]
[voice storage="data1/ボイス/v_min6984.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「店長さん、『小倉朝日』って名前だけで、もうひとつの店をやってけるくらいだって言ってたよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data1/ボイス/v_min6985.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それで、嬉野さんを１号店のトップに置いて、ゆうちょを２号店のトップにするのもいいって言ってた」
[p]
[voice storage="data1/ボイス/v_min6986.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一つの店にスターがふたりいると、人気の食い合いになっちゃうから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
確かに、それは少し感じていた……うちの店の集客は日々良くなっていたけど、席数が足りなくて、待ち人数が多いと帰ってしまう人も多い。
[p]
[voice storage="data1/ボイス/v_min6987.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「２号店は、メイド喫茶の本場で勝負するために、東京で出店したいらしいよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min6988.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「資金があれば、すぐにでもお店を出せるんだけどね。私達が頑張れば、そのうち実現するのかなあ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]
[voice storage="data14/ボイス/v_yuu1630.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。それくらいの気持ちで仕事をすれば、広橋さんが雇ってくれた恩にも報いられると思うよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
こっちで暮らし始めて感じるのは、他人との繋がりにどれくらい支えられているかということ……どれだけ有難いものかということだ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
メイド喫茶に勤務し始めたのも、ひとつの繋がり……大切にしたいし、可能性があるのなら模索したい。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
その日の夜、明日に備えて休もうかというところで、瑞穂お嬢様から電話がかかってきた。
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm04.ogg"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_miz6073.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう、メイド喫茶で仕事を……メイド喫茶？」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_00"]
[voice storage="data14/ボイス/v_yuu1631.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「恥ずかしながら、少し前から勤めさせていただいています。湊と二人で」
[p]
[voice storage="data1/ボイス/v_miz6074.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どこのお店？　可愛い制服のところ？」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_09"]
あれ……瑞穂お嬢様の食いつきがいいな。アイドル好きは、確かにメイド喫茶好きに通じるものがあるけど……お気に入りの人を贔屓にするという意味で。
[p]
[voice storage="data14/ボイス/v_yuu1632.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こちらでは人気のあるお店で……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
僕は店名を教える。すると、瑞穂お嬢様も知っているみたいで、『ああ』と感嘆混じりの返事をした。
[p]
[voice storage="data1/ボイス/v_miz6075.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あのお店の制服を朝日が……居ても立っても居られないわ、お店ごと買います」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_0_05"]
[voice storage="data14/ボイス/v_yuu1633.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「す、すみません……私、桜屋敷に居た頃のメイド服を着て勤務してるんです」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[voice storage="data1/ボイス/v_miz6076.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなの？　だったら朝日だけ、すごく本格的なメイドさんってことにならない？」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_07"]
[voice storage="data14/ボイス/v_yuu1634.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊もそうです。私と湊の制服、すごく評判がいいんですよ。本物の面目躍如ですね」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_06"]
[voice storage="data14/ボイス/v_yuu1635.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この制服で、東京に二号店を作ろうっていう話も出てるんですが…」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_07"]
[voice storage="data1/ボイス/v_miz6077.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え？　作れない理由が何かあるの？　朝日のお店、そんなに繁盛してるのに」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_0_03"]
[voice storage="data14/ボイス/v_yuu1636.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まだ、それだけの資金がないんです。もう少し時間がかかりそうですね……それで、瑞穂様。お嬢様がたの近況は……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
話題を変えようとしたけど、瑞穂お嬢様が全然返事をしない……どうしたんだろう、と思った瞬間。
[p]
[voice storage="data1/ボイス/v_miz6078.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が出資します！メイド喫茶大好きです！」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_19"]
[playse storage="data5/効果音/se813.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu1637.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え……えぇっ、み、瑞穂お嬢様、それは……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_15"]
[voice storage="data1/ボイス/v_miz6079.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「東京は確かにメイド喫茶の激戦地だけど、朝日と湊が居れば勝てるわ。いえ、もう勝ったわ」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_0_05"]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu1638.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「か、過去形ですか……でも、そんなに大金を……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[voice storage="data1/ボイス/v_miz6080.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お金のことは心配しないで、何とかするから。朝日が出ていってから、何か出来ないかとずっと考えてたの」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_05"]
[voice storage="data1/ボイス/v_miz6081.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お店を出したら、朝日を店長にしましょう。それだけ人気があれば、カリスマ店長として一気に有名になると思う」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_1_04"]
[voice storage="data1/ボイス/v_miz6082.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「店長さんの連絡先を教えてください、すぐに相談します。さあ、さあっ」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_5_0_05"]
[voice storage="data14/ボイス/v_yuu1639.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「は、はい……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
瑞穂お嬢様の熱意に押され、僕は広橋店長の電話番号を教えた。男性だと言うと、北斗さんに代理で通話させると言っていた……彼女の男性嫌いは相変わらずだ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
数日後には、花之宮家とうちの店との間で提携契約が結ばれ、姉妹店が東京に出店することになっていた。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg21b.png"]
急な展開だけど、本当のことだ……前々から言われていたとおり、僕は二号店の店長として、東京に行くように言われている。
[p]
[cm]
[playbgm storage="data1/音楽/bgm14.ogg"]
湊は両親のことを考えて、こっちに残る必要がある……そう思っていた。けれど……。
[p]
[playse storage="data5/効果音/se649.ogg" channel="1"]
しばらく連絡のなかった湊のお父さんから、電話がかかってきた。湊は急いで電話に出る。
[p]
[voice storage="data1/ボイス/v_min6989.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お父さん……うん、私は大丈夫。ゆうちょと二人で、元気にやってる」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6990.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゃんと暮らしていけてるよ。お父さんのおかげで、町のみんなも良くしてくれたし……」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data1/ボイス/v_min6991.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……えっ！？　ほ、本当に……？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
[stopse channel="1"]
湊が驚いたような声を上げる……何があったんだろう。彼女は目を見開いて、その瞳を潤ませている。
[p]
[voice storage="data1/ボイス/v_min6992.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……良かった……ほんとに良かった。お父さんのことも、みんなが助けてくれたんだ……」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_06"]
その言葉を聞いて、僕は頭上にかかっていた薄い雲が、晴れていくように感じていた。……僕の軽率な行為で始まってしまった、湊の家の長い苦しみ……それが、今終わろうとしてる。
[p]
[voice storage="data1/ボイス/v_min6993.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「借金いっぱい……大丈夫、私たちも協力する。お父さんお母さんに、産んでもらった恩返しだよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_04"]
[voice storage="data1/ボイス/v_min6994.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……そのために、ゆうちょと一緒にもう一度東京に行きたい」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
湊は僕の方を見やりつつ言う……僕は胸がいっぱいで、ただ頷くことしかできない。彼女に手招きされ、僕は受話器を分けあって、湊のお父さんの元気そうな声を聞いた。
[p]
[voice storage="data1/ボイス/v_min6995.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お父さん、ゆうちょもここに居るよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_00"]
[voice storage="data1/ボイス/v_x156010.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「おう、お父さんたちも頑張るから。遊星くん、また夏にでもこっちに来てくれよ」
[p]
[voice storage="data1/ボイス/v_x156011.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「その時は、お父さんって呼んでもらっても一向に構わんよ。あ、今はどっちかっていうとビッグダディがマイブームな」
[p]
[voice storage="data14/ボイス/v_yuu1640.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……お父さんが一番喜ぶ呼び方を、考えておきます」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
お父さんがうれしそうに笑う気配がして、電話が切れる。湊は電話を大事そうに握って、こぼれた涙を拭った。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6996.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……もうちょっと、こっちで暮らすことになると思ってたのに。２ヶ月も経ってないよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"]
[voice storage="data14/ボイス/v_yuu1641.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……でも、本当に良かった。お父さんのことも、僕らのことも」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[stopse channel="1"]
僕らはもう一度夢を追いかけられる……東京で。何も、諦める必要なんてなかったんだ。この町で色んな人にお世話になった……明日は、お礼を言って回ろう。そして、約束しよう……僕らはここで受けた恩を忘れない。また会いにくるって。
[p]
[voice storage="data14/ボイス/v_yuu1642.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……湊」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
僕は湊と見つめ合う……どうするかは、もう決まっている。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_10.png"]
[voice storage="data1/ボイス/v_min6997.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「帰ろう！　東京へ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_0_14.png"]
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
[jump storage="scenario/本編/Y12_02A.ks" target="*MAIN"]
