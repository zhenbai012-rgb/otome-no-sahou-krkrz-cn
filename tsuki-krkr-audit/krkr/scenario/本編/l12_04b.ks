; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"シャイニー・ムーン\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L12_04C.ks" target="*MAIN"]
[endif]
[cm]
[endif]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[qlie tag="syssub" name="Avg_OnMovieBegin"]
[eval exp='Q.copy(Q, "snd[0]", "")']
[qop name="i" arg=""]
[qop name="l" arg="\"音楽\\ShinyMoon_Short_puls_BGM54.ogg\""]
[qop name="t" arg="0"]
[qop name="pm" arg="1"]
[qop name="vtn" arg="4"]
[qop name="v" arg="255"]
[eval exp='Q.copy(Q, "Imo_Image[0]", "")']
[qop name="i" arg=""]
[qop name="l" arg="\"画像\\effect\\L12_04B_base.b\""]
[qop name="p" arg="0,0,0"]
[qop name="draw" arg=""]
[eval exp='Q.copy(Q, "snd[0]", "")']
[qop name="p" arg=""]
[qop name="for" arg=""]
[eval exp='Q.copy(Q, "snd[0] \\?nt", "")']
[if exp="Q.ResultInt[0]>0"]
[qop name="brk" arg=""]
[endif]
[qop name="draw" arg=""]
[eval exp='Q.copy(Q, "Imo_Image[0]", "")']
[qop name="e" arg=""]
[qop name="wait" arg="5000"]
[playse storage="data5/効果音/se204.ogg" channel="1" vol="100"]
[eval exp='Q.copy(Q, "snd[0]", "")']
[qop name="vtn" arg="0"]
[qlie tag="syssub" name="Avg_OnMovieEnd"]
[eval exp='Q.copy(Q, "flog", "")']
[qop name="s" arg="\"画像\\ev\\LUN21A.bmp\",1"]
[qop name="s" arg="\"画像\\ev\\LUN21B.bmp\",1"]
[qop name="s" arg="\"画像\\ev\\LUN21C.bmp\",1"]
[qop name="s" arg="\"画像\\ev\\LUN22A.bmp\",1"]
[eval exp='Q.copy(Q, "", "")']
[image layer=0 page=back storage="data2/画像/ev/lun23a.png"]
――そこにあったのは、歓声、熱狂、万雷の拍手。その最後方で、全てが見渡せる最高の場所で、僕はこの感動を眺めていた。みんながいる。みんながいて、全員が僕たちの衣装とルナに酔いしれてる。ずっと彼女の求めていたものがこの会場中を埋めつくしていた。
[p]
[voice storage="data1/ボイス/v_miz3300.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「綺麗……ルナ、本当に綺麗」
[p]
[voice storage="data1/ボイス/v_ufj3380.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「Ｂｒａｖｏ！　完璧なウォーキングですわ！　今回ばかりはあの子を誉めてあげますわ！」
[p]
[voice storage="data1/ボイス/v_min3342.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナ最高！　ありがとう！　あの子はわしが育てた！」湊が手を叩いてる。ユルシュール様が叫んでる。瑞穂様が涙を流してる。彼女たちだけじゃない。八千代さんも名波さんも、サーシャさんも北斗さんもりそなもいる。全ての観客が、呆然とした一瞬のあとに歓声を巻きおこしていた。これまでの作品たちがどんな評価を受けてきたのか僕は知らない。だけど他と比べたりしなくていい。する必要がない。この衣装を誉めたたえてくれる沢山の歓声と拍手を僕たちはいま受けとめていた。その拍手はなかなか鳴りやまなかった。歓声の渦に打たれてぼうっとしていた僕は、しばらくしてようやく気が付いた。ルナの出番がショーの最後、大トリだったんだ。僕は夢のような出来事の中にしばらく身を浸していた。この手を叩いている人たちが賞賛を贈るのはルナに対してだ。デザイナーとして、衣装を自ら着て歩いたモデルとして、その姿は忘れられないものになるだろう。僕の存在なんて誰も知ることはない。でも、それでいい。こんな感動を味わえるなら、僕は彼女の影でいい。輝く月に寄りそう影のままがいい。この感動はなかなか醒めなかった。名残惜しそうに手を叩く音と、そこかしこから聞こえる話し声はなかなか止まない。
[p]
[image layer=12 page=fore storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
[stopse channel="1"]
[playse storage="data5/効果音/se778.ogg" channel="2" loop="true"]
仕方なく現実は夢を終わりへ導いた。担当の教員が時間の限界を覚えてマイクを手に取り舞台の脇へ立つ。
[p]
[voice storage="data1/ボイス/v_y113001.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「ただいまご来場いただいた皆様の投票を集めております。お手元のタッチパネルにチェックを入れ、送信ボタンを押してください。投票は一度きりですので、よくご確認の上での操作をお願いいたします」
[p]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
[layopt layer=12 page=fore visible=false]
投票するためのタブレットは僕の手になかった。最初から観ている客にしか渡されてないんだろう。当然と言えば当然だった。集計まではまだ時間があるみたいだ。僕は行き先を求めて、しばらくその場に立ちつくした。観客席は満員だ……立ち見がいるくらいだから、最後の最後に来た僕が座れる場所なんてなさそうだ。
[p]
[cm]
[layopt layer=0 page=back visible=false]
投票なんて無視して帰る客が大勢かと思いきや、数人が僕の脇を通っていくだけで誰も去ろうとしない。みんな、一人の女性の上に栄光が輝く瞬間を見たいんだ。
[p]
[stopse channel="2"]
前方が来賓者席、後方が生徒席みたいだ。湊たちは声を掛けられる位置にいるけど……まだ仲直りができたわけじゃないのに、僕からは声を掛けづらい。それに同級生たちもいるだろうし……髪型や服装が違うとはいえ、さすがに気付かれるだろう。十ヵ月近くも一緒にいたんだから。ここで大人しくしていよう……。
[p]
[voice storage="data1/ボイス/v_lun4652.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「せいっ」
[p]
[facehide]
[voice storage="data14/ボイス/v_yuu0671.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あうっ」
[p]
[fx kind="effect" motion="頷き"]
[faceimg show="true"]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm01.ogg"]
何の予告もなしにひざかっくんをされた。振りかえれば恋人がいた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_00.png"]
[voice storage="data1/ボイス/v_lun4652a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君にこれを与える」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_00.png"]
[voice storage="data14/ボイス/v_yuu0672.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「与えるって……なにこれ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナが首に付けてたパールのネックレスだ。何の意味があるんだろう。もしかして、スポーツの選手が優勝した時にユニフォームを観客席に投げたりする感じの意味合い？　不思議な感覚をしたひとだ。
[p]
[voice storage="data1/ボイス/v_lun4653.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「来たのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_01.png"]
[voice storage="data14/ボイス/v_yuu0673.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それは……来るよ。僕たちの未来にも関わることだし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data14/ボイス/v_yuu0674.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「というよりルナはどうしてここにいるの。いますごい歓声だったんだよ。こんなところにいたら騒ぎになるよ。その格好、目立つんだし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4654.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、すまない。でも君の顔が見えたら共に喜びたい衝動が止まらなくなった。数時間前まで愛しあっていたんだ。当然だろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_03.png"]
どうしてそんな恥ずかしいことを言うかな。僕は黙らざるを得なくなってしまった。あ、そうだ監視。僕の後ろに控えてるんだった。
[p]
[voice storage="data14/ボイス/v_yuu0675.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「このあと二人で兄のところへ話をしに行くんで、それまで報告するのは待っててください。ほら、兄も発表の準備で忙しそうですし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
と、監視役の人には断りを入れつつ。
[p]
[voice storage="data14/ボイス/v_yuu0676.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そのコサージュ、よく間に合ったね。衣装も一着作ってたんだよね？」
[p]
[voice storage="data1/ボイス/v_lun4654a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。君の衣装が完成したときに『任されたアクセサリーが間に合わなかった』じゃ話にならないからな。これらだけは最優先で仕上げた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_01.png"]
[voice storage="data1/ボイス/v_lun4654b.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それとデザインのときは意識してなかったが、月下美人の花言葉が思ったより気に入ったからどうしても用意したくなった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_00.png"]
[voice storage="data14/ボイス/v_yuu0677.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「『ただ一度だけ会いたい』だっけ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
一度きりじゃ困るけど、そのくらいどうしても会いたいと思っていたのは僕も同じだ。
[p]
[voice storage="data1/ボイス/v_lun4654c.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の目の前で言うか。優秀な君でも花言葉までは知らないだろうと思って話したのに。ちっ、黙ってれば良かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_08.png"]
ルナは文句を言いつつ僕から目を逸らしてしまった。その先には舞台がある。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_02.png"]
数分前まで立っていた自分を思いだしたのか、徐々にルナの表情は落ちつき始めた。
[p]
[voice storage="data1/ボイス/v_lun4655.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あとは結果を待つだけだな。なかなか心地いい緊張だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_00.png"]
[voice storage="data14/ボイス/v_yuu0678.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕は前半を見てないからかなり緊張してる。今までどんな作品があったのか――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y113002.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「集計が終わりましたので、当学院の理事長であるＪ・Ｐ・スタンレー氏より発表と総評を述べていただきます」
[p]
[stopbgm]
[voice storage="data14/ボイス/v_yuu0679.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「――っ！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4656.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_07.png"]
ジャン……も来てたんだ。僕の憧れた二人、ルナともう一人が同時に舞台へ上がる。あのひとの口から僕たちの未来を発表されるんだ。喜ぶとしても報われない結果になるとしても、彼の言葉なら悔やまずに済む気がした。
[p]
[voice storage="data1/ボイス/v_y113003.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「衣装を来た生徒は、全員壇上へ並んでください」
[p]
[voice storage="data14/ボイス/v_yuu0680.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data14/ボイス/v_yuu0681.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ……あれ？　ルナもあそこにいないとまずいんじゃ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4657.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう少し時間が掛かると思ってたんだ。素でまずいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_6_0_02.png"]
[layopt layer=1 page=fore visible=false]
ルナはひゅるっと身を翻して舞台の裏側へ駆けていった。え、えええっ……どうか間に合ってください……と僕が祈っている間に舞台の上では挨拶が始まっていた。
[p]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[position layer=5 page=fore left=340 top=0]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[position layer=6 page=fore left=940 top=0]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sta3001.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「あー……」
[p]
[playbgm storage="data1/音楽/bgm54.ogg"]
[voice storage="data1/ボイス/v_sta3002.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「やるじゃん日本人」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
今日も学院理事に相応しくないお道化た挨拶。その外見に反して流暢な日本語が、そのちぐはぐ感をさらに増していた。
[p]
[voice storage="data1/ボイス/v_sta3003.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「なんていうかさ、あるんだよな時々。期待せずにふらっと寄った古着屋で、ばっかみたいに安いスゲエいい服見つけちゃったみたいの」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_sta3004.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「いやごめんな、本当は期待してなかった。でも今は来てよかったと思ってるよ。昨日食ったとんかつもそんな感じだったな。あの地味めのもっさい店構えなのにやたら上手い店。なあイオン、なんて名前だっけ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[voice storage="data1/ボイス/v_aeo3209.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「進行を妨げるなスタンレー。おまえの食った夕飯のメニューなど誰も興味はない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
憧れのひとの隣に僕の恐れるひとがいる。だけど不思議といまは以前より怖くない。一度腹を括ったからだろうか。
[p]
[voice storage="data1/ボイス/v_sta3005.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「ああいや、悪い。でもさ、やっぱ違うと思うんだよな。ロクにこの子たちの面倒見てない俺じゃなくてさ。『最優秀』なんて肩書きは提出物に残らず目を通してる、イオン、おまえが発表するべきだよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_03.png"]
[voice storage="data1/ボイス/v_aeo3210.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふん」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sta3006.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「いやなんか決まった瞬間悔しそうだったし？　自分の口で言うのが嫌なら代わってやってもいいけど？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[voice storage="data1/ボイス/v_aeo3211.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「進行を妨げるな。たかが発表をするのに嫌も何もない。奴はその方が喜ぶと思っただけだ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
え？　奴？
[p]
[voice storage="data1/ボイス/v_aeo3212.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「発表しよう。フィリア・クリスマス・コレクションにおける栄えある初年度の最優秀賞に選ばれたのは――『桜小路ルナ』おまえだ！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[stopbgm]
一瞬呆けたあとに重大な発表をされた僕は、反応するのが周りよりもワンテンポ遅れた。
[p]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[playse storage="data5/効果音/se204.ogg" channel="1"]
沸きおこる喝采はルナが舞台にいたときよりも大きく僕の耳を打つ。しかしそこで祝福を受けるはずの女生徒は舞台の上にいなかった。兄の声が響いたきり、ショーの進行は止まっている。
[p]
[voice storage="data1/ボイス/v_lun4658.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「遅れました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_03.png"]
一人、舞台袖から現れた女生徒は、明らかに走ってきたとわかる息の乱れを整えつつ、兄の待つ中央へと進んだ。
[p]
[position layer=5 page=fore left=190 top=0]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[position layer=6 page=fore left=1090 top=0]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
眉を吊りあげる兄の顔を見て、舞台の上でジャンが爆笑していた。観客席では湊も爆笑していた。
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4659.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「この学院における初の栄光を授かり大変な名誉を感じています」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_00.png"]
[playbgm storage="data1/音楽/bgm54.ogg"]
そしてルナはお手本のように上品な受けこたえを述べた。それを聞いた兄の顔は多少落ちついたものの、まだ不満そうな色は隠しきれていなかった。だけど兄は個人的な不満を覚えていても、全体の進行が乱れることを嫌うひとだ。この場面では何も言わず授賞式を優先した。賞状を手に取りルナの前へ差しだす。
[p]
[voice storage="data1/ボイス/v_aeo3213.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「これは賞状とトロフィーだ。それと来年度から編成する《特別育成クラス》への進級を約束しよう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun4660.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、これは間違っています。賞状に私の名前しか記載されていません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_01.png"]
こんな場面だというのに、ルナはいちゃもんを付けはじめた。八千代さんも暗闇でもわかるほどこめかみに血管を浮かびあがらせていた。切れてしまわないかとても不安だ。お願いルナ。普通に済ませて。
[p]
[voice storage="data1/ボイス/v_lun4661.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今回はグループでの製作だったはずです。班員全員の名前か、せめて班名が記載されていないと賞状は受けとれません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_02.png"]
[voice storage="data1/ボイス/v_aeo3214.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「生意気な。最優秀賞を取りけしてやろうか」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sta3007.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「まあまあ。一度与えようとしたものを取りさげたんじゃ賞の権威が落ちるぜえ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
ジャンがルナの両肩にぽんと手をのせた。まるで保護者だ。
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
ところでジャンの手が肩にのってる今のルナが羨ましい。僕は昔から彼の手が好きだった。だというのに、ルナは自分の肩にのるジャンの手を煩わしそうに見ていた。コミュニケーションを図ろうとしてきた父親を煙たがる娘そのものだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_06.png"]
手を払わなかっただけよしとしたい。
[p]
[voice storage="data1/ボイス/v_sta3008.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「ていうか、だから、俺は言ったんだよ。『班の名前を書いた方がいいんじゃ？』って。イオンが頑なに嫌がるからさ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_sta3009.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「なんだっけ『ライジング・サン』？　俺は日本名の響きの方が好きだな。ええーと……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_08.png"]
[voice storage="data1/ボイス/v_lun4662.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『朝日』班です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_00.png"]
[voice storage="data1/ボイス/v_sta3010.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「そうそれ。じゃあイオンが嫌なら俺が書いてあげるよ。ちょっと借りるよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
ジャンは兄の手から賞状を取りあげると、マジックを持ってこさせてひょいひょいと文字を書きくわえていった。
[p]
[position layer=5 page=fore left=290 top=0]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
ルナは隣でそれを見つめていたけど、ジャンの手が進むにつれて、その表情が驚いたものに変化した。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_07.png"]
どうしたのかな……？
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
だけどそれはネガティブな意味合いではなかったみたいで、改めてジャンから渡された賞状をルナは黙って受けとっていた。その所作のひとつひとつが美しい。
[p]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
[voice storage="data1/ボイス/v_sta3011.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「じゃあ、シャープな感想はイオンにまかせて、こっちはまとめに入ろうかな。ルナ、その衣装いいよ。才能を感じる」
[p]
[position layer=5 page=fore left=240 top=0]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
[voice storage="data1/ボイス/v_sta3012.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「これから先、君みたいな子がわらわら出てくるならこの学院も安心だ。日本の服飾業界を盛りあげてやるぜくらいの気持ちで頑張ってよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun4663.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_00.png"]
煙たがりはしたものの、ルナはお父さんに逆らったりはしなかった。反抗期は済んでいたみたいだ。
[p]
[voice storage="data1/ボイス/v_sta3013.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「ま、でもその衣装はちょっとずるいよな。作ったの誰？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_08.png"]
ジャンの言葉に会場中が目を丸くした。あの兄ですら驚いた顔をしてる。
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
[voice storage="data1/ボイス/v_aeo3215.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おいスタンレー、その言い方はやめろ。まるでこの女が外部に製作を依頼したみたいじゃないか」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_sta3014.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あ。ごめんな、言い方悪かった。そんな、外部の人間とかじゃこの感じは出ないんだよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_02.png"]
[voice storage="data1/ボイス/v_sta3015.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「技術とかセンスじゃないんだよ、この味は。だからこそ、そこに技術とセンスが乗っかったときに生まれる……あー、なんだっけほら、君たちの国で言うじゃん」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
[voice storage="data1/ボイス/v_sta3016a.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「『神服』ってやつ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
ルナの袖をつまんで、僕の作った衣装をジャンがぴらぴらとめくる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_02.png"]
そのミシン目も手縫いのあともじっと見つめてる。それがとても優しい目だからわからないけど、ルナも邪魔をしたりはしなかった。
[p]
[voice storage="data1/ボイス/v_lun4664.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいだろう。私の自慢の衣装だ。本当はまあ、あと三着あったんだが」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_01.png"]
紅い瞳がじろりと兄を睨む。もちろん彼がそんなことを気にするはずもなく、ふんと鼻を鳴らしただけで謝りもしなかった。
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sta3017.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「でもさあ、ここ女子しかいないよな？　それでこの味は無理があるって。愛情てんこもりだろ。何これ姉妹？　だけど同学年だから、それも無理だよなあ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sta3018.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「どれだけ信頼しあってどれだけお互いを大事にすれば、こんな衣装が生まれるんだよ。ずるいよなあ、独り占めしないでその方法を教えてよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun4665.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「教えても何も……いま御自分で言ったでしょう？　私のことを、好きで好きで仕方ないやつがいるんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_09.png"]
あっ。まずい、ルナのことだから、誰が衣装の制作をしたか、本当のことを言いかねない。退学扱いの僕が製作に関わったことについて、こちら側の解釈としては、そもそもが兄の盗作から始まっているし、僕の処分に関してルナは受けいれるとは言ってない。だから他の生徒たちへの後ろめたさはありつつも、こちらにも言い分はあるから、衣装の出来の良し悪しを判断基準にしましょう、というのが僕のスタンスだった。だけど兄は自分が間違っているとは欠片も思ってない。僕が作ったことを口にしたら、兄は容赦なく最優秀賞を取りけしにするだろう。もちろん授賞式が終わったら、型紙を引いたのは僕だと話すつもりでいる。授賞式さえ終えてしまえば、先ほどジャンが言ったとおり、簡単に取りけしたりはできないと思う。桜屋敷の全員の苦労に報いるため、この場で賞だけは貰っておいて欲しい。だからお願い。言わないで――――そんな心配をしたけれど、ルナも今回だけは賞が欲しかったらしい。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_01.png"]
[voice storage="data1/ボイス/v_lun4666.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひとつ教えておいてあげましょう」
[p]
[voice storage="data1/ボイス/v_lun4667.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ファッションデザイナーには同性愛者が多いらしいですよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_04.png"]
製作に関わったのは遊星ではなく、あくまで「朝日」という考えのもとに行動してくれた。
[p]
[voice storage="data1/ボイス/v_sta3019.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あっはははは、女の子同士かあ。そっか、それもいいなあ。でもさ、やっぱ恋愛は健全な方がいいよ。性嗜好は問わないけど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sta3020.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「うん、クリエイターがまだ若いうちは、恋愛で馬鹿ンなった方が神作も生まれるってもんだよな。そうだイオン、俺いいこと思いついた」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[voice storage="data1/ボイス/v_aeo3216.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「思いつきで方針を変えるのはやめろと普段から言ってるだろう。実務をこなすのは俺なんだ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
にこにこ微笑むジャンの顔を見て、兄はうんざりとした目を彼に向けた。それでも兄が彼から離れないのは何故だろう。もしかしたら、僕とルナのように深い信頼関係があるのかもしれない。もっと軽い間柄かと思っていた。あの兄にも親友と呼べるひとがいるんだな。
[p]
[voice storage="data1/ボイス/v_aeo3217.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「まあどうせ俺の言葉など聞かないんだろう。いいこととやらを言ってみろ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sta3021.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「もっとさ、日本人には恋をさせた方がいいよ。来年から共学にしよう。もちろん女子クラスと男子クラスは分けるけどさ。もう一個クラス作ろう」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
ざわめく会場、溜め息をつく兄。そして舞台の上のルナは、目を大きく開いて最後方にいる僕をまっすぐに見た。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_07.png"]
[voice storage="data1/ボイス/v_sta3022.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「それで、いいよな？　うん決まった。それじゃ今年の日本校の総評に入ろう」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_sta3023.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「オシャレして、外に出て、恋をしろ。イオン、この言葉、来年から院則みたいなのに加えといてもらえる？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[voice storage="data1/ボイス/v_aeo3218.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「断る。そもそも学院長である俺に恋をするつもりがない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_sta3024.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あそ？　んじゃ次の入学式になったら俺から話すよ。みんなありがとう、今年のショーは楽しかった！　また来年、アデュー！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_06.png"]
[position layer=7 page=fore left=1064 top=634]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
総評を終えて、ジャンは舞台上から姿を消した。一分や二分でいいから話したかったけど、今から追いかけても捕まえられないだろう。彼はのんびりしてるくせに、いつも出発は慌ただしい。でもしっかりとプレゼントだけは残してくれた。共学校になれば兄に脅えず、堂々とこの学院へ通うことができる。僕が来年から、改めて彼の下で学ぶための機会を与えてくれた。舞台の上のルナはまだびっくりした顔のまま僕を見つめてる。僕は彼女に向けて手を銃型に構えてＢＡＮ！と撃ちだした。ちょっとキザだけど僕の憧れたひとの真似だ。
[p]
[playse storage="data5/効果音/se038.ogg" channel="1"]
見事に心臓を撃ちぬかれたルナは胸を押さえて笑いはじめた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_6_0_04.png"]
来年からルナの後輩だ。まだ合格したわけじゃないし、兄とも話さなくちゃいけないけど、最優秀賞の衣装を作ったんだ。自信はある。受験は二月。あの兄は僕だけに特別な試験を課すかもしれない。でも機会さえもらえれば挑むことはできる。あと二ヵ月間めいっぱい努力すれば、またルナや桜屋敷のみんなと一緒に学校へ通うことができる！
[p]
[voice storage="data14/ボイス/v_yuu0682.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナ、おめでとう！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
今まで月に影に徹していたけど、あまりの嬉しさに僕は大きな声をあげた。その声が舞台まで届いたかはわからないけど、湊もユルシュール様も瑞穂様も、その従者たちも、みんなが僕の嬉しそうな顔に気付いて振りかえった。
[p]
[cm]
[stopbgm]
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
[jump storage="scenario/本編/L12_04C.ks" target="*MAIN"]
